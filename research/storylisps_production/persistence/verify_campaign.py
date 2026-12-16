"""Offline audit of live assignments, release hashes, branches and authored text.

PYTHONPATH=. .venv/bin/python research/storylisps_production/persistence/verify_campaign.py
Use --partial during production. Only acceleration data goes into .samples.
"""
import argparse
from collections import Counter, defaultdict
from pathlib import Path
import json
import re
import subprocess
import zlib

from tokenizers import Tokenizer

from storylisps.village import connection_review as reviewer

c = reviewer.c
b = c.b
HERE = Path(__file__).resolve().parent
CACHE = b.SAMPLES / "verified-connections"
PROTOTYPES = {"alderbank-23-brook-turn-doormat", "alderbank-23-brook-turn", "alderbank-beads"}


def inventory(partial):
    jobs=[]
    receipts=defaultdict(set)
    plan={j["target"]:j for j in c.plan()}
    for path in sorted((HERE/"releases").glob("*.json")):
        rows=b.read(path)["assignments"]
        assert 1<=len(rows)<=10
        for row in rows:
            j=plan[row["target"]]
            assert (j["source"], j["kind"])==(row["source"],row["kind"])
            receipts[row["target"]].add(row["sha256"])
    counts=Counter()
    for target,j in plan.items():
        if c.stage(j)[0]!="live":
            if not partial:
                raise ValueError("Missing assignment "+target)
            continue
        counts[j["kind"]]+=1
        if j["stage"]=="built-in":
            continue
        text=c.live(j).read_text()
        if j["stage"]!="live" and target not in PROTOTYPES:
            assert b.digest(text) in receipts[target],target
        jobs.append(dict(j,text=text))
    if not partial:
        assert counts==dict(witness=758,owner=106,gift=432,place=144,promise=144,report=144)
        assert len(receipts)==1715
    return jobs,counts


def checked(jobs):
    engine=b.digest(''.join(f.read_text() for d in [b.HERE,b.HERE.parent/"adventures"]
                            for f in sorted(d.glob("*.hy"))))
    def cache(j):
        key=b.digest(engine+b.compact(j)+''.join((b.WORLDS/b.filename(j[k])).read_text()
                                                for k in ("source","target","via") if j[k]))
        return CACHE/(key+".json")
    for group,checker in [(c.MEMORIES,c.m.replay),(("gift",),c.rb.replay),(c.cb.KINDS,c.cb.replay)]:
        todo=[j for j in jobs if j["kind"] in group and not cache(j).exists()]
        for start in range(0,len(todo),24):
            batch=todo[start:start+24]
            for j,result in zip(batch,checker(batch),strict=True):
                if "error" in result:
                    raise ValueError(j["target"]+" "+result["error"])
                b.save(cache(j),result["replays"])
            print(group[0],start+len(batch),"/",len(todo),flush=True)
    for j in jobs:
        yield j,b.read(cache(j))


def analyze(jobs,counts):
    branches=Counter()
    paths=Counter()
    gift_text=[]
    phrases=defaultdict(list)
    authored=Counter()
    for j,proofs in checked(jobs):
        k=j["kind"]
        branches[k]+=len(proofs)
        if k=="gift":
            fields=dict(re.findall(r':(item|offer|use|question)\s+"([^"]+)"',j['text']))
            assert len(fields)==4
            gift_text.append([fields["item"],fields["question"]])
            phrases[k].extend([fields["offer"],fields["use"]])
            paths[k]+=len({p[0] for p in proofs})
            continue
        samples={p["source_goal"]:p for p in proofs}
        paths[k]+=len(samples)
        assert len({p["choice"] for p in proofs})>=2
        for row in samples.values():
            if "action" in row:
                phrases[k].append(row["action"])
            phrases[k].append(row["words"])
        authored[k]+=len(set(p["words"] for p in samples.values()))
    # Compare as the player types them. "A blue loop" and "the blue loop"
    # are different prose but the same custody question.
    normalized=json.loads(subprocess.check_output(
        ["hy","-c",'''(import sys json)
(import storylisps.adventures.runtime [normalize-adventure noun])
(print (json.dumps (lfor [name question] (json.load sys.stdin)
    [(noun (normalize-adventure name)) (normalize-adventure question)])))'''],
        input=json.dumps(gift_text),text=True,cwd=b.ROOT))
    props=Counter(x[0] for x in normalized)
    questions=Counter(x[1] for x in normalized)
    tok=Tokenizer.from_file(str(b.ROOT/"training/storyworld_chat/tokenizers/storyworld-16k-production/tokenizer.json"))
    forms=reviewer.release.words()
    assert len(forms)<=6000
    text={}
    for kind,lines in sorted(phrases.items()):
        beginnings=Counter(" ".join(c.rb.WORD.findall(x.lower())[:3]) for x in lines)
        tokens=sum(len(x.ids) for x in tok.encode_batch(lines,add_special_tokens=False))
        text[kind]=dict(prose_fields=len(lines),distinct_fields=len(set(lines)),tokens=tokens,
                        distinct_openings=len(beginnings),common_openings=beginnings.most_common(5))
    corpus=[x for lines in phrases.values() for x in lines]
    total=sum(row["tokens"] for row in text.values())
    return dict(live=counts,total_live=sum(counts.values()),replayed_files=len(jobs),
        replayed_branches=branches,source_outcomes=paths,distinct_payoff_lines=authored,
        duplicate_gift_questions=[x for x,n in questions.items() if n>1],
        duplicate_gift_names=[x for x,n in props.items() if n>1],combined_forms=len(forms),
        connector_prose=text,connector_tokens=total,
        packed_bytes_per_token=round(len(zlib.compress("\n\n".join(corpus).encode(),9))/total,4))


if __name__=="__main__":
    parser=argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--partial",action="store_true")
    args=parser.parse_args()
    report=analyze(*inventory(args.partial))
    if not args.partial and (report["duplicate_gift_names"] or report["duplicate_gift_questions"]):
        raise ValueError((report["duplicate_gift_names"],report["duplicate_gift_questions"]))
    destination=CACHE/"partial.json" if args.partial else HERE/"verified.json"
    b.save(destination,report)
    print(destination,report["total_live"],report["replayed_files"],report["connector_tokens"])
