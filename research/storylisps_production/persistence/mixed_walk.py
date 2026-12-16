"""Run from the root with PYTHONPATH=. .venv/bin/python research/storylisps_production/persistence/mixed_walk.py NAME"""
from collections import Counter
import gzip
import json
from pathlib import Path
import subprocess
import sys
import statistics
import zlib
from tokenizers import Tokenizer

from storylisps.village import connection_batch as c

HERE = Path(__file__).resolve().parent


def select(rows):
    subset=[]
    for d in sorted({row["district"] for row in rows}):
        for kinds,n in [(("witness","owner"),6),(("gift",),3),(("place",),1),(("report",),1),(("promise",),1)]:
            options = [r for r in rows if r["kind"] in kinds and r["district"]==d]
            options.sort(key=lambda r: (r["stage"]!="built-in",r["stage"]!="live",r["stage"]!="review"))
            if len(options)<n:
                raise ValueError(f"Still need {n-len(options)} {d} {kinds}")
            subset.extend(options[:n])
    assert len(subset)==144
    return subset


def measure(folder,mode,job,tokenizer):
    size=len(job["selected"])
    interventions, transitions, seen, distinct = Counter(),Counter(),set(),set()
    touched=set()
    earlier={}
    new=total=changes=0
    texts=[]
    eligible, used, missed = Counter(),Counter(),Counter()
    gaps=[]
    cross=0
    with gzip.open(folder/(mode+".jsonl.gz"),"rt") as f:
        for line in f:
            row=json.loads(line)
            slug=row["world"]
            transitions[row["connection"]]+=1
            option = row.get("opportunity")
            if option:
                kind=option["kind"]
                eligible[kind]+=1
                if ("recall" if kind=="recall" else kind+"-settled") in row["changes"]:
                    used[kind]+=1
                    gaps.append(row["sample"]-option["origin"]-1)
                    cross+=option["origin"]<=size<row["sample"]
                else:
                    missed[kind]+=1
            interventions.update(row["changes"])
            if row["connection"]=="relay" or any(x in ("recall","return") or x.endswith("-settled") for x in row["changes"]):
                touched.add(slug)
            if row["sample"]<=size:
                earlier[slug]=row["resolution"]
            else:
                changes+=earlier[slug]!=row["resolution"]
            distinct.add((slug,row["resolution"]))
            for paragraph in row["story"].split("\n\n"):
                key=" ".join(paragraph.lower().replace("’","'").split())
                if row["sample"]<=size:
                    seen.add(key)
                else:
                    words=len(c.rb.WORD.findall(key))
                    new+=words*(key not in seen)
                    total+=words
            texts.append(row["story"])
    assert len(texts)==2*size
    corpus="\n\n".join(texts)
    tokens=sum(len(x.ids) for x in tokenizer.encode_batch(texts,add_special_tokens=False))
    return dict(eligible=eligible,used=used,displaced_or_declined=missed,
                cross_circuit_uses=cross,median_intervening_chapters=statistics.median(gaps) if gaps else None,
                longest_gap=max(gaps,default=None),chapters=len(texts),prior_answers_checked=size,neighbor_answers_checked=2*(size-1),
                changes=interventions,transition_types=transitions,distinct_payoff_targets=len(touched),
                distinct_ordinary_outcomes=len(distinct),changed_second_solutions=changes,
                second_visit_unseen_paragraph_words_pct=round(100*new/total,2),story_tokens=tokens,
                zlib_bytes_per_token=round(len(zlib.compress(corpus.encode(),9))/tokens,4))


def compare(folder,job,results,tok):
    matched={}
    limit=min(r["story_tokens"] for r in results.values())
    for mode in job["modes"]:
        prefix=[]
        left=limit
        mode_rows={}
        with gzip.open(folder/(mode+".jsonl.gz"),"rt") as f:
            previous=None
            for line in f:
                row=json.loads(line)
                slug=row["world"]
                key=(row["circuit"],slug)
                mode_rows[key]=(previous,row["resolution"],next(
                    t["reply"] for t in row["turns"] if t["command"]=="What solved the problem?"))
                previous=slug
                if left:
                    encoded=tok.encode(row["story"],add_special_tokens=False)
                    n=min(len(encoded.ids),left)
                    prefix.append(row["story"][:encoded.offsets[n-1][1]])
                    left-=n
        assert not left
        results[mode].update(matched_story_tokens=limit,matched_zlib_bytes_per_token=round(
            len(zlib.compress("\n\n".join(prefix).encode(),9))/limit,4))
        matched[mode]=mode_rows
    baseline=matched["baseline"]
    for mode,rows in matched.items():
        different=[k for k,v in rows.items() if v[1]!=baseline[k][1]]
        results[mode].update(changed_predecessors=sum(v[0]!=baseline[k][0] for k,v in rows.items()),
            different_solutions=len(different),different_solutions_same_predecessor=sum(
                rows[k][0]==baseline[k][0] for k in different),
            different_answers=sum(v[2]!=baseline[k][2] for k,v in rows.items()))


def main(name,freeze=None,*,assignments=None,save_to=HERE):
    folder=c.b.SAMPLES/"mixed"/name
    folder.mkdir(exist_ok=False,parents=True)
    rows=[j for j in c.plan() if c.stage(j)[0]=="live"]
    chosen=assignments or (select(rows) if name.startswith("trial") else rows)
    job=dict(seed=27,targets=[j["target"] for j in chosen],
             selected=sorted({j[k] for j in chosen for k in ("source","target","via") if j[k]}))
    if freeze:
        job=c.b.read(HERE/(freeze+".json"))["selection"]
    job["modes"]=["enabled","always","novel","baseline"] if name.startswith("trial") else ["enabled","baseline"]
    c.b.save(folder/"selection.json",job)
    subprocess.run(["hy",str(HERE/"mixed_walk.hy"),str(folder)],check=True)
    tok=Tokenizer.from_file(str(c.b.ROOT/"training/storyworld_chat/tokenizers/storyworld-16k-production/tokenizer.json"))
    result={k:measure(folder,k,job,tok) for k in job["modes"]}
    compare(folder,job,result,tok)
    c.b.save(save_to/(name+".json"),dict(selection=job,results=result))
    print(name, result["enabled"]["distinct_payoff_targets"], "payoffs from",len(job["targets"]), "assignments",flush=True)
    return job


if __name__=="__main__":
    main(*sys.argv[1:])
