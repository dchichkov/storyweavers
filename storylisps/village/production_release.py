"""Offline staging and publication of complete, replayed village batches."""
import argparse
from collections import Counter
import fcntl
import json
from pathlib import Path
import subprocess
import time

from .production import b, OUT
from .production_queue import read_checked
from .api_review import isolated, render_review

PUBLISHED = b.SAMPLES / "published"


def candidate(job):
    home = OUT/job["slug"]
    for step in ("manual", "2", "1", "0"):
        path = home/step
        if not (path/"draft.hy").exists():
            continue
        if not (path/"check.json").exists():
            return
        _, check = read_checked(path)
        if not check["passed"]:
            return
        if step != "manual" and len(check["audit"]["added_words"]) > 1:
            edit = home/("edit"+step)
            if not (edit/"check.json").exists():
                return
            _, edited = read_checked(edit)
            if edited["passed"] and set(edited["audit"]["added_words"]) < set(check["audit"]["added_words"]):
                path, check = edit, edited
        return path/"draft.hy", check


def tours(rows):
    seen, endings, unique, memories = set(), set(), set(), 0
    for trip in rows:
        stops = trip["stops"]
        unique.add(json.dumps(stops))
        for name, (ending, _) in stops:
            seen.add(name)
            endings.add((name, ending))
        answers = [t["reply"] for t in trip["turns"] if t["command"].startswith("What solved the problem")]
        if len(answers) != 2*len(stops)-1 or answers[:-1:2] != answers[1::2]:
            raise ValueError("An earlier solution changed during a visit")
        memories += len(stops)-1
    return dict(tours=len(rows), distinct=len(unique), stories_visited=len(seen),
                endings_seen=len(endings), matching_retellings=memories)


def stage(jobs, count, minimum, install):
    registry = b.WORLDS / "index.hy"
    before = registry.read_text()
    size = before.count("(StoryEntry ")
    reference = PUBLISHED/f"vocabulary-{size}.txt"
    words = set(reference.read_text().splitlines())
    selected = []
    for job in jobs:
        if (b.WORLDS/b.filename(job["slug"])).exists():
            continue
        match = candidate(job)
        if match:
            path, report = match
            added = set(report["audit"]["added_words"]) - words
            if len(words) + len(added) > 7000:
                continue
            words.update(added)
            selected.append((job,path))
            if len(selected) == count:
                break
    if len(selected) < minimum:
        return False
    flags = json.loads(subprocess.check_output(["hy","-m","storylisps.village.api_guard",
                                               *(p for _,p in selected)],cwd=b.ROOT))
    if flags:
        print("Hold for source review",flags,flush=True)
        b.save(OUT/"holds.json",flags)
        selected = [(job,p) for job,p in selected if str(p) not in flags]
    if not selected:
        return False
    total = size + len(selected)
    folder = OUT / "releases" / str(total)
    folder.mkdir(parents=True,exist_ok=True)
    print("Replaying",size,"to",total,flush=True)
    digests = {job["slug"]: b.digest(p.read_text()) for job,p in selected}
    report = isolated(b.HERE,folder,selected,reference)
    b.save(folder/"combined.json",report)
    if not report["passed"]:
        raise ValueError(report["error"])
    audit = report["audit"]
    stats = tours(b.read(folder/"tours.json"))
    stats.update(stories=total, added=len(selected), words=audit["dictionary_words"],
                 routes=sum(w["manual_routes"] for w in audit["worlds"].values()),
                 passes=dict(Counter(p.parent.name for _,p in selected)))
    if stats["words"] > 7000 or stats["stories_visited"] != len(selected):
        raise ValueError(stats)
    print(stats,flush=True)
    render_review(folder,selected,report,b.WORLDS)
    b.save(folder/"release.json",dict(stats,sha256=digests))
    if not install:
        return True
    if before != registry.read_text() or any(b.digest(p.read_text()) != digests[j["slug"]] for j,p in selected):
        raise ValueError("Sources changed during checks")
    patch = folder/"village.patch"
    subprocess.run(["git","apply","--check",patch],check=True,cwd=b.ROOT)
    subprocess.run(["git","apply",patch],check=True,cwd=b.ROOT)
    (PUBLISHED/f"vocabulary-{total}.txt").write_text((folder/"vocabulary.txt").read_text())
    print("Published",total,flush=True)
    return True


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--count",type=int,default=40)
    parser.add_argument("--install",action="store_true")
    parser.add_argument("--watch",action="store_true")
    args = parser.parse_args()
    if not 1 <= args.count <= 100 or args.watch and not args.install:
        parser.error("Use a group of 1 to 100, with --install for --watch")
    jobs = b.read(OUT/"manifest.json")["jobs"]
    with (OUT/".release-lock").open("a") as lock:
        fcntl.flock(lock,fcntl.LOCK_EX | fcntl.LOCK_NB)
        while True:
            changed = stage(jobs,args.count,args.count if args.watch else 1,args.install)
            if not args.watch or (OUT/"end-release").exists():
                break
            if not changed:
                time.sleep(30)
