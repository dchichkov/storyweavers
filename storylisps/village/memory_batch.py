"""Persistent choices for relay_batch --memory. Only send uses Terra."""
import asyncio
from collections import Counter
import csv
import fcntl
import json
import math
import re
import subprocess

from . import relay_batch as rb

b = rb.b
OUT = b.BATCHES / "village-memories"
LIVE = rb.HERE / "memories"
SAMPLES = rb.REFERENCE / "persistence"
PILOTS = ("dovecote-flick-window", "fernwick-amin-two-projects", "alderbank-ida-example")


def replay(jobs):
    if not jobs:
        return []
    lines = "".join(b.compact(j)+"\n" for j in jobs)
    proc = subprocess.run(["hy", "-m", "storylisps.village.memory_check"],
                          cwd=b.ROOT, input=lines, text=True, capture_output=True)
    if proc.returncode:
        raise ValueError(proc.stderr[-1500:])
    rows = [json.loads(s) for s in proc.stdout.split("\n") if s]
    if len(rows) != len(jobs):
        raise ValueError("Incomplete witness replay")
    return rows


def prefix():
    return (rb.HERE/"memory_brief.txt").read_text()+"\nPreferred words\n"+" ".join(
        (rb.REFERENCE/"vocabulary-1728.txt").read_text().split())


def assignments():
    with (SAMPLES/"common-items.tsv").open() as f:
        rows = list(csv.DictReader(f, delimiter="\t"))
    for row in rows:
        if row["second"] in PILOTS:
            row["first"], row["second"] = row["second"], row["first"]
    rows.sort(key=lambda r: r["first"] not in PILOTS)
    used, targets = set(), {rb.PILOTS[0], "kingfisher-tara-story-turn",
                            "birchfield-oona-bell-cloth-bag", "birchfield-iona-bell-cloth-bag"}
    for row in rows:
        s, t = row["first"], row["second"]
        if s in used or t in targets:
            continue
        used.add(s)
        targets.add(t)
        yield dict(source=s, target=t, actor=row["owner"], item=row["object"])


def prepare():
    jobs = list(assignments())
    choices = replay(jobs)
    ready = []
    for j, card in zip(jobs, choices, strict=True):
        if "error" in card:
            raise ValueError((j, card))
        menu = card["choices_by_target_key"]
        counts = Counter(key for options in menu.values() for key in options)
        card["choices_by_target_key"] = {
            end: {k: v for k,v in options.items() if counts[k] == 1}
            for end,options in menu.items() if any(counts[k] == 1 for k in options)}
        if len(card["choices_by_target_key"]) >= 2:
            ready.append({**j, **card})
    if not set(PILOTS) <= {j["source"] for j in ready}:
        raise ValueError("Pilot missing a choice")
    common = prefix()
    manifest = dict(jobs=ready, model=b.MODEL, reasoning="medium", tier="flex", rates=b.RATES,
                    prefix_sha256=b.digest(common),
                    worlds={s:b.digest((b.WORLDS/b.filename(s)).read_text())
                            for j in ready for s in (j["source"],j["target"])})
    OUT.mkdir(parents=True, exist_ok=False)
    (OUT/"prefix.txt").write_text(common)
    b.save(OUT/"manifest.json", manifest)
    print(len(ready), "eligible memories from", len(jobs), "directed assignments")


def live(j):
    return LIVE/b.filename(j["target"])


def stage(j):
    return rb.stage(OUT, j, published=live(j))


def request(common, job, path):
    payload = dict(job)
    for side in ("source","target"):
        payload[side+"_hy"] = (b.WORLDS/b.filename(job[side])).read_text()
    if int(path.name):
        prev = path.parent/str(int(path.name)-1)
        payload["repair"] = dict(draft=(prev/"draft.hy").read_text(), error=b.read(prev/"check.json")["error"])
    return b.cached_request(dict(model=b.MODEL, service_tier="flex", store=False,
                            reasoning={"effort":"medium"}, max_output_tokens=3600),
                            common, payload, "village-memories-v1")


def check(todo):
    submissions = [dict(j, text=(p/"draft.hy").read_text()) for j,p in todo]
    for job,(_,p),result in zip(submissions,todo,replay(submissions),strict=True):
        b.save(p/"check.json", dict(sha256=b.digest(job["text"]), passed="error" not in result, **result))
        print(job["source"],result.get("error","replayed"),flush=True)


def ingest(jobs, folder):
    known = {j["source"]:j for j in jobs}
    todo = []
    for f in sorted(folder.glob("*.hy")):
        text = f.read_text()
        match = re.match(r'\s*\(remember\s+"([a-z0-9-]+)"', text)
        if not match or match[1] not in known:
            raise ValueError(f"Unknown assignment in {f}")
        j = known[match[1]]
        state,p = stage(j)
        if state != "write" or any(p.glob("attempt-*.json")) or (p/"response.json").exists():
            raise ValueError(f"{f} is already staged or dispatched")
        p.mkdir(parents=True,exist_ok=True)
        with (p/"draft.hy").open("x") as draft:
            draft.write(text)
        todo.append((j,p))
    if not todo:
        raise ValueError("No Hy drafts found")
    check(todo)


def published_examples(jobs):
    # After the mixed campaign, resident-only rules share this directory.
    from .connection_batch import plan, MEMORIES
    by_path = {live(j):j for j in plan() if j["kind"] in MEMORIES}
    by_path.update({live(j):j for j in jobs})
    submissions = [dict(by_path[f],text=f.read_text()) for f in sorted(LIVE.glob("*.hy"))]
    return list(zip(submissions,replay(submissions),strict=True))


def examples():
    for j, result in published_examples(list(assignments())):
        print(j["source"], "→", j["target"] + "\n")
        for row in result["replays"]:
            print(row["prior"] + "\n")
            print(row["before"] + "\n")
            print(row["words"] + "\n")
            print(row["after"] + "\n")


def publish(jobs, accepted):
    by_source = {j["source"]:j for j in jobs}
    todo = []
    for name in dict.fromkeys(accepted or []):
        job = by_source[name]
        state,p = stage(job)
        if state != "review":
            raise ValueError(name+" is not ready")
        todo.append((job,p))
    if not todo:
        raise ValueError("Use --accept with the reviewed source IDs")
    check(todo)
    words = set((rb.REFERENCE/"vocabulary-1728.txt").read_text().splitlines())
    for f in rb.PUBLISHED.glob("*.hy"):
        words.update(rb.vocabulary(f.read_text()))
    def add(text):
        words.update(rb.WORD.findall(text.lower().replace("’","'")))
    for _,sample in published_examples(jobs):
        for row in sample["replays"]:
            add(row["words"])
    for j,p in todo:
        if stage(j)[0] != "review":
            raise ValueError("Replay failed")
        for row in b.read(p/"check.json")["replays"]:
            add(row["words"])
    if len(words)>6000:
        raise ValueError(f"Review vocabulary first ({len(words)} forms)")
    LIVE.mkdir(exist_ok=True)
    for j,p in todo:
        with live(j).open("x") as f:
            f.write((p/"draft.hy").read_text())
    print(len(todo),"published,",len(words),"forms in stories, relays and memory files")


def run(args):
    if args.drafts and args.phase!="check":
        raise ValueError("Use --drafts only with check")
    if args.phase=="prepare":
        return prepare()
    if args.phase=="plan":
        return print(json.dumps(list(assignments()),indent=2))
    if args.phase=="pilots":
        return examples()
    with (OUT/".lock").open("a") as lock:
        fcntl.flock(lock,fcntl.LOCK_EX|fcntl.LOCK_NB)
        manifest, common = b.read(OUT/"manifest.json"), (OUT/"prefix.txt").read_text()
        if (manifest["prefix_sha256"] != b.digest(common) or manifest["model"] != b.MODEL
                or manifest["rates"] != b.RATES or manifest["tier"]!="flex" or manifest["reasoning"]!="medium"):
            raise ValueError("Campaign settings changed")
        jobs=manifest["jobs"]
        rb.ensure_sources(manifest,jobs)
        if args.drafts:
            return ingest(jobs,args.drafts)
        if args.phase=="publish":
            return publish(jobs,args.accept)
        stages=[(j,*stage(j)) for j in jobs]
        print(dict(Counter(s for _,s,_ in stages)), "reserved USD", round(b.budget_used(OUT),6))
        if args.phase=="status":
            return
        pending=[(j,p) for j,s,p in stages if s=="check"]
        if args.phase=="check":
            return check(pending[:args.limit])
        if pending:
            raise ValueError("Check edited drafts first")
        todo=[(j,p) for kind in ("repair","write") for j,s,p in stages if s==kind][:args.limit]
        if not todo:
            return
        bodies=[request(common,j,p) for j,p in todo]
        if args.phase=="preview":
            b.save(OUT/"preview.json", bodies)
            return print(len(bodies),"prepared offline")
        if args.phase!="send" or not (args.budget_usd and math.isfinite(args.budget_usd) and args.budget_usd>0):
            raise ValueError("send requires a positive cumulative --budget-usd")
        asyncio.run(rb.send(OUT,todo,bodies,args.budget_usd,args.concurrency,checker=check))
