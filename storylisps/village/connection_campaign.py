"""Advance the master plan in groups of at most ten. Use a separate editor and real replay."""
import argparse
from collections import Counter
import time
from types import SimpleNamespace

from . import connection_batch as c
from . import connection_review as editor

KINDS = (*c.MEMORIES, "gift", *c.cb.KINDS)


def report():
    costs = Counter()
    for root in (c.rb.OUT,c.m.OUT,c.OUT):
        for response in root.rglob("response.json"):
            raw=c.b.read(response)
            if raw.get("service_tier")!="flex" or not raw.get("usage"):
                raise ValueError("Check service tier and usage before continuing")
            costs["completed_usd"] += c.b.cost(raw["usage"])
            costs["responses"] += 1
            costs["prefix_hits"] += bool(raw["usage"]["input_tokens_details"]["cached_tokens"])
    by_kind={}
    for kind in KINDS:
        counts=Counter()
        for j in c.ordered(kind):
            state,p=c.stage(j)
            if state=="review":
                v=editor.ROOT/j["target"]/"verdict.json"
                state=c.b.read(v)["decision"] if v.exists() else "awaiting_editor"
            counts[state]+=1
        by_kind[kind]=dict(counts)
    return dict(by_kind=by_kind, **costs, committed_usd=c.spent(),
                live=sum(s.get("live",0) for s in by_kind.values()), vocabulary=len(editor.release.words()))


def advance(kind):
    """Each group has a writing pass, an independent continuity edit and an offline release gate."""
    ready = [j for j in c.ordered(kind) if c.stage(j)[0]=="review"
             and not (editor.ROOT/j["target"]/"verdict.json").exists()]
    if not ready and not c.run(SimpleNamespace(phase="send",kind=kind)):
        return False
    if not editor.batch(kind):
        raise ValueError("No editable drafts for "+kind)
    accepted = editor.release_checked(kind)
    if not accepted:
        raise ValueError("Inspect held drafts before the next batch of "+kind)
    return True


def prewrite(kind):
    """Keep at most two groups ready for the editor when there are spare slots."""
    while True:
        states = Counter()
        for j in c.ordered(kind):
            stage,_=c.stage(j)
            if stage=="review" and (editor.ROOT/j["target"]/"verdict.json").exists():
                stage="reviewed"
            states[stage]+=1
        if not states["write"]:
            return False
        if states["review"]<=10:
            return c.run(SimpleNamespace(phase="send",kind=kind))
        time.sleep(15)


def with_flex_backoff(kind,action=advance):
    """Only retry explicit provider rejections. Leave uncertain calls reserved."""
    from openai import RateLimitError
    for delay in (60,120,240,None):
        try:
            return action(kind)
        except RateLimitError as error:
            if delay is None or error.code != "flex_unavailable":
                raise
            # Completed peers have already passed through the replay checker.
            # Reload the ledger after waiting, without retaining the family lock.
            if action==advance:
                editor.release_checked(kind)
            print(kind,"waiting for Flex capacity",delay,"seconds",flush=True)
            time.sleep(delay)


if __name__=="__main__":
    parser=argparse.ArgumentParser(description=__doc__)
    parser.add_argument("phase",choices=("status","advance","prewrite"))
    parser.add_argument("--kinds",nargs="+",choices=KINDS)
    parser.add_argument("--rounds",type=int,default=1,choices=range(1,11))
    args=parser.parse_args()
    if args.phase!="status":
        if not args.kinds:
            parser.error("Select one or more families")
        for _ in range(args.rounds):
            for kind in args.kinds:
                if with_flex_backoff(kind,prewrite if args.phase=="prewrite" else advance):
                    print(kind,"group complete",flush=True)
    print(c.b.compact(report()))
