"""Offline assignment, replay and publication. Only 'send' calls Terra on Flex."""
from __future__ import annotations

import argparse
import asyncio
from collections import Counter
from contextlib import nullcontext
import fcntl
import json
import ast
import math
import os
from pathlib import Path
import random
import re
import subprocess

from . import api_batch as b

HERE = b.HERE
REFERENCE = b.ROOT / "research/storylisps_production"
PUBLISHED = HERE / "relays"
PLAN = HERE / "relay-plan.tsv"
OUT = b.BATCHES / "village-relays"
PILOTS = ("kingfisher-tara-crow-toy-boat", "birchfield-iona-bell-cloth-bag",
          "eastgate-market-box-office-kit-inventory-board",
          "northmere-basin-edge-locker-claim-window-desk-bell",
          "coppermead-snap", "fernwick-sam-flint-pedal-spanner")
DIRECTIONS = dict(
    promise="Someone has to choose how to keep a promise when the obvious plan fails.",
    evidence="Settle a disputed detail using evidence the visitor actually brought.",
    joke="A joke misfires. Give the other person the last line.",
    signal="A signal means two different things. Let a listener make a better test.",
    trade="Choose which of two people gets the next turn, with a cost for the giver.",
    lesson="A failed attempt at home lets a beginner teach somebody else.",
    repair="A harmless mistake becomes the useful part of a repair or a game.",
    message="Deliver a correction that changes an agreement without undoing the earlier ending.",
    prediction="Let a child bet on a surprising outcome. Show what happens.",
    surprise="Hide a surprise from one person while giving another enough information to help.",
    memory="Show why two people recall the same event differently.",
    invitation="Help somebody join an activity on their own terms, with an unexpected rule.")
WORD = re.compile(r"[^\W\d_]+(?:'[^\W\d_]+)*")


def assignments():
    """One directed cycle. Preserve the pilot chain and avoid duplicating old edges."""
    audit = b.read(REFERENCE / "audit-1728.json")
    worlds = audit["worlds"]
    used = {(r["source"], r["target"]) for r in audit["portable_handoffs"].values()}
    rng = random.Random(1728)
    todo = sorted(set(worlds) - set(PILOTS))
    rng.shuffle(todo)
    ignore = set("the a an two of on with from for in to it at that and who one not was what".split())
    words = {s: set(WORD.findall(w["title"].lower())) - ignore for s,w in worlds.items()}
    freq = Counter(w for ws in words.values() for w in ws)
    district = {s:s.split("-")[0] for s in worlds}
    order = list(PILOTS)
    while todo:
        last = order[-1]
        # Alternate local continuations and a walk into another district.
        def rank(s):
            shared = sum(1 / freq[w] for w in sorted(words[s] & words[last]))
            return ((last,s) in used, (district[s] == district[last]) != (len(order) % 3 == 0),
                    -shared, worlds[s]["entry_room"] != worlds[last]["entry_room"])
        chosen = min(todo, key=rank)
        todo.remove(chosen)
        order.append(chosen)
    assert not used.intersection(zip(order, order[1:]+order[:1]))
    return [(s,t,list(DIRECTIONS)[i % len(DIRECTIONS)])
            for i,(s,t) in enumerate(zip(order, order[1:]+order[:1]))]


def write_plan():
    rows = assignments()
    text = "source\ttarget\tdirection\n" + "".join("\t".join(row)+"\n" for row in rows)
    if PLAN.exists() and PLAN.read_text() != text:
        raise ValueError("The existing assignment plan differs. Review it before replacement.")
    PLAN.write_text(text)
    print(len(rows), "assignments")


def jobs():
    rows = [line.split("\t") for line in PLAN.read_text().splitlines()[1:]]
    worlds = b.read(REFERENCE / "audit-1728.json")["worlds"]
    if (len(rows) != len(worlds) or {s for s,_,_ in rows} != worlds.keys()
            or any(row[1] != rows[(i+1) % len(rows)][0] for i,row in enumerate(rows))):
        raise ValueError("Expected one complete cycle through the published worlds")
    return [dict(source=s, target=t, direction=DIRECTIONS[d]) for s,t,d in rows]


def live(slug):
    return PUBLISHED / b.filename(slug)


def replay(values):
    if not values:
        return []
    data = "".join(b.compact(row)+"\n" for row in values)
    run = subprocess.run(["hy","-m","storylisps.village.relay_check"], cwd=b.ROOT,
                         text=True, input=data, capture_output=True, check=True)
    replies = [json.loads(line) for line in run.stdout.split("\n") if line]
    if len(replies) != len(values):
        raise ValueError("Short replay response")
    return replies


def prefix():
    examples = [live(s).read_text() for s in (PILOTS[0], PILOTS[4])]
    words = (REFERENCE/"vocabulary-1728.txt").read_text()
    return "\n\n".join([(HERE/"relay_brief.txt").read_text(), "Two working examples",
                        *examples, "Preferred words", " ".join(words.split())])


def prepare(out):
    out.mkdir(parents=True, exist_ok=False)
    common = prefix()
    queue = jobs()
    (out/"prefix.txt").write_text(common)
    b.save(out/"manifest.json", dict(model=b.MODEL, tier="flex", reasoning="medium",
           prefix_sha256=b.digest(common), rates=b.RATES, jobs=queue,
           worlds={j["source"]:b.digest((b.WORLDS/b.filename(j["source"])).read_text()) for j in queue}))
    print(len(queue), "planned,", sum(not live(j["source"]).exists() for j in queue), "remaining")


def request(common, job, cards, repair=None):
    payload = dict(job)
    for side in ("source","target"):
        slug = job[side]
        payload[side+"_state"] = cards[slug]
        payload[side+"_hy"] = (b.WORLDS/b.filename(slug)).read_text()
    if repair:
        payload["repair"] = repair
    return b.cached_request(dict(model=b.MODEL, service_tier="flex", store=False,
          reasoning={"effort":"medium"}, max_output_tokens=3600), common, payload, "village-relays-v3")


def load(out):
    m = b.read(out/"manifest.json")
    common = (out/"prefix.txt").read_text()
    if (b.digest(common) != m["prefix_sha256"] or m["jobs"] != jobs() or m["model"] != b.MODEL
            or m["rates"] != b.RATES or m["tier"] != "flex" or m["reasoning"] != "medium"):
        raise ValueError("Campaign inputs changed")
    return m, common


def stage(out, job, *, published=None):
    if (published if published is not None else live(job["source"])).is_file():
        return "live", None
    for i in range(3):
        path = out/job["source"]/str(i)
        if not (path/"draft.hy").exists():
            response = path/"response.json"
            if response.exists():
                try:
                    b.source_text(b.read(response))
                except ValueError:
                    return "manual", path
            elif (attempts := sorted(path.glob("attempt-*.json"))):
                if b.read(attempts[-1])["status"] != "flex_unavailable":
                    return "unresolved", path
            return ("write" if not i else "repair"), path
        check = path/"check.json"
        if not check.exists() or b.read(check)["sha256"] != b.digest((path/"draft.hy").read_text()):
            return "check", path
        if b.read(check)["passed"]:
            return "review", path
    return "manual", path


def ensure_sources(manifest, batch):
    for j in batch:
        for slug in (j["source"],j["target"]):
            if b.digest((b.WORLDS/b.filename(slug)).read_text()) != manifest["worlds"][slug]:
                raise ValueError("World changed since preparation: "+slug)


def build(out, m, common, todo):
    ensure_sources(m,[job for job,_ in todo])
    slugs = list(dict.fromkeys(s for j,_ in todo for s in (j["source"],j["target"])))
    cards = dict(zip(slugs, replay(slugs), strict=True))
    bodies = []
    for j,path in todo:
        repair = None
        if int(path.name):
            prior = path.parent/str(int(path.name)-1)
            repair = dict(draft=(prior/"draft.hy").read_text(), error=b.read(prior/"check.json")["error"])
        for s in (j["source"],j["target"]):
            if "error" in cards[s]:
                raise ValueError(s+" "+cards[s]["error"])
        bodies.append(request(common,j,cards,repair))
    return bodies


def check_batch(todo):
    values = [dict(job, text=(path/"draft.hy").read_text()) for job,path in todo]
    for job,(_,path),result in zip(values,todo,replay(values),strict=True):
        check = dict(sha256=b.digest(job["text"]), passed="error" not in result, **result)
        b.save(path/"check.json", check)
        print(job["source"],result.get("error","replayed"),flush=True)


async def send(out, todo, bodies, budget, concurrency, *, checker=None, warm=False, slot=None):
    from openai import AsyncOpenAI
    key = os.environ.get("OPENAI_API_KEY") or (b.ROOT/".API_KEY").read_text().strip()
    sem = asyncio.Semaphore(concurrency)
    async with AsyncOpenAI(api_key=key, base_url="https://api.openai.com/v1",
                           max_retries=0, timeout=1200) as client:
        async def one(pair, body):
            job,path = pair
            async with sem, (slot() if slot else nullcontext()):
                raw = await b.dispatch(client,out,path,body,budget)
                text = b.source_text(raw)
                (path/"draft.hy").write_text(text)
                print(job["source"], "cached",raw["usage"]["input_tokens_details"]["cached_tokens"],flush=True)
        # The first real job primes the shared prefix. Check successful peers even on partial failures.
        first = 0 if warm else 1
        if first:
            await one(todo[0],bodies[0])
        results = await asyncio.gather(*(one(j,r) for j,r in zip(todo[first:],bodies[first:],strict=True)),
                                       return_exceptions=True)
        (checker or check_batch)([(j,p) for j,p in todo if (p/"draft.hy").exists()])
        for result in results:
            if isinstance(result,BaseException):
                raise result


def vocabulary(text):
    # Count prose by keyword, regardless of keyword order. Never evaluate a draft.
    fields = re.findall(r':(item|detail|offer|use|result|question|before|after)\s+("(?:[^"\\]|\\.)*")', text)
    if len(fields) != 8:
        raise ValueError("Expected eight double-quoted prose fields")
    prose = " ".join(ast.literal_eval(value) for _, value in fields)
    return set(WORD.findall(prose.lower().replace("’","'")))


def publish(out, manifest, accepted):
    choices = {j["source"]:j for j in manifest["jobs"]}
    todo = []
    for s in dict.fromkeys(accepted):
        job = choices[s]
        state, path = stage(out,job)
        if state != "review":
            raise ValueError(s+" is not ready for publication")
        todo.append((job,path))
    ensure_sources(manifest,[j for j,_ in todo])
    check_batch(todo)
    words = set((REFERENCE/"vocabulary-1728.txt").read_text().splitlines())
    for f in PUBLISHED.glob("*.hy"):
        words.update(vocabulary(f.read_text()))
    for job,path in todo:
        if stage(out,job)[0] != "review":
            raise ValueError("Replay failed")
        words.update(vocabulary((path/"draft.hy").read_text()))
    if len(words)>6000:
        raise ValueError(f"Review vocabulary first ({len(words)} forms)")
    for job,path in todo:
        with live(job["source"]).open("x") as f:
            f.write((path/"draft.hy").read_text())


def run(args):
    if getattr(args, "memory", False):
        from . import memory_batch
        return memory_batch.run(args)
    if getattr(args, "drafts", None):
        raise ValueError("--drafts requires --memory check")
    if args.phase == "plan":
        return write_plan()
    if args.phase == "pilots":
        check = replay([dict(j,text=live(j["source"]).read_text()) for j in jobs()[:5]])
        print(json.dumps(check,indent=2))
        if any("error" in row for row in check):
            raise ValueError("Pilot failed")
        return
    out = OUT
    if args.phase == "prepare":
        return prepare(out)
    with (out/".lock").open("a") as lock:
        fcntl.flock(lock,fcntl.LOCK_EX|fcntl.LOCK_NB)
        m, common = load(out)
        if args.phase=="publish":
            if not args.accept:
                raise ValueError("List reviewed sources with --accept")
            return publish(out,m,args.accept)
        stages = [(j,*stage(out,j)) for j in m["jobs"]]
        print(dict(Counter(s for _,s,_ in stages)), "reserved USD", round(b.budget_used(out),6))
        if args.phase=="status":
            return
        pending = [(j,p) for j,s,p in stages if s=="check"]
        if args.phase=="check":
            return check_batch(pending[:args.limit])
        if pending:
            raise ValueError("Run check on pending drafts first")
        todo = [(j,p) for kind in ("repair","write") for j,s,p in stages if s==kind][:args.limit]
        if not todo:
            return
        if args.phase=="send" and not (args.budget_usd and math.isfinite(args.budget_usd) and args.budget_usd>0):
            raise ValueError("send requires a positive cumulative --budget-usd")
        bodies = build(out,m,common,todo)
        if args.phase=="preview":
            b.save(out/"preview.json",bodies)
            print(len(bodies), "requests prepared offline", bodies[0]["prompt_cache_key"])
            return
        asyncio.run(send(out,todo,bodies,args.budget_usd,args.concurrency))


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("phase",choices="plan pilots prepare preview send check status publish".split())
    parser.add_argument("--limit",type=int,default=10,choices=range(1,101),metavar="1..100")
    parser.add_argument("--concurrency",type=int,choices=range(1,11),default=3)
    parser.add_argument("--budget-usd",type=float,help="Total ceiling including all previous dispatches")
    parser.add_argument("--memory", action="store_true", help="Use the persistent witness campaign")
    parser.add_argument("--drafts", type=Path, help="Import a directory of witness rules into review")
    parser.add_argument("--accept",nargs="+",metavar="SOURCE")
    run(parser.parse_args())
