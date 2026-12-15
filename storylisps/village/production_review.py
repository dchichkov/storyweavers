"""Offline review queue for Terra village drafts. Never opens an API client."""
import argparse
from concurrent.futures import ThreadPoolExecutor
import time
from .production import OUT, b
from .api_review import isolated
from .api_wording import trace


def finish(job, draft, report):
    directory = draft.parent
    slug = job["slug"]
    sha = b.digest(draft.read_text())
    if (directory/"check.json").is_file():
        return
    if "replays" in report:
        b.save(directory/"replays.json", report.pop("replays"))
    if report["passed"] and directory.name.startswith("edit"):
        before = directory.parent / directory.name[4:] / "replays.json"
        if trace(b.read(before)) != trace(b.read(directory/"replays.json")):
            report = dict(passed=False, error="The editor changed a command or physical result")
    if report["passed"]:
        result = f'pass +{len(report["audit"]["added_words"])}'
    else:
        result = (report["error"].strip() or "Review failed").splitlines()[-1][:220]
    print(slug, directory.name, result, flush=True)
    b.save(directory/"check.json", dict(report, sha256=sha))


def review(group):
    batch = [(job, path) for job, path in group if not (path.parent/"check.json").exists()]
    if not batch:
        return
    reports = isolated(b.HERE, OUT, batch, OUT/"words.txt", individual=True)
    if "passed" in reports:
        # A compiler failure outside an individual check should never condemn its neighbors.
        if len(batch) > 1:
            middle = len(batch)//2
            review(batch[:middle])
            review(batch[middle:])
            return
        reports = {batch[0][0]["slug"]: reports}
    for job, draft in batch:
        finish(job, draft, reports[job["slug"]])


def watch(concurrency, idle):
    jobs = b.read(OUT/"manifest.json")["jobs"]
    last = time.monotonic()
    with ThreadPoolExecutor(max_workers=concurrency) as workers:
        while not (OUT/"stop-groups").exists():
            tasks = [(job, path) for job in jobs if (OUT/job["slug"]).is_dir()
                     for path in (OUT/job["slug"]).glob("*/draft.hy")
                     if not (path.parent/"check.json").exists()]
            if tasks:
                for f in [workers.submit(review, tasks[i:i+12]) for i in range(0,len(tasks),12)]:
                    f.result()
                last = time.monotonic()
            elif time.monotonic() - last >= idle:
                break
            else:
                time.sleep(4)


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--concurrency", type=int, choices=range(1, 4), default=2)
    parser.add_argument("--idle", type=int, default=0, help="Seconds to wait for further drafts")
    args = parser.parse_args()
    watch(args.concurrency, args.idle)
