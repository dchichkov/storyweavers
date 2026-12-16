"""Prepare, generate, audit and release village modules with the Responses API."""
from __future__ import annotations

import argparse
import asyncio
from collections import Counter
import fcntl
import hashlib
import json
import os
from pathlib import Path
import random
import re
import subprocess
import tempfile
import time
import uuid

from storyscenes.api_requests import cached_request, compact, sdk_kwargs

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[1]
WORLDS = HERE / "worlds"
SAMPLES = HERE.parent / ".samples/village"
BATCHES = SAMPLES / "api"
MODEL = "gpt-6.1-terra"
# USD per million short-context Flex tokens, 30-minute explicit writes, 2026-12-14.
RATES = dict(input=0.50, read=0.025, write=0.625, output=2.50)
OUTPUT = 17000
IDEAS = (
    "A familiar measurement gives an absurd result. Reproduce the mistake and choose what to make.",
    "Change a playground rule after a disputed turn. Play it out so the new rule changes who wins.",
    "Predict what will happen in a small experiment. Give the player two ways to test a surprising result.",
    "Two friends remember one afternoon differently. Find evidence and decide which part to tell a third person.",
    "A sound interrupts a rehearsal. Make the interruption useful or change how the audience listens.",
    "A visitor must keep a promise to two people who need the same thing at different times.",
    "Give the quieter person a turn at teaching. What the pupil tries first should change the lesson.",
    "Tell a funny story within the story. Let the listener change its ending with a physical prop.",
    "One person wants to keep a surprise. Someone else needs enough information to help.",
    "A familiar routine goes wrong. Let a small observation change the next move, with two lasting results.",
)
PROBE = """Before writing, privately simulate the two routes as a command replay. For each branch, track
the first rejected command, the exact object and its holder before and after each move,
and the answer to a delayed question just before finishing. Cross-check each command
against its pattern and actor alias, each :after against actual beat IDs, and byte length.
Return the Hy file only."""
SLUG = re.compile(r"[a-z0-9]+(?:-[a-z0-9]+)*")


def read(path):
    return json.loads(path.read_text())


def save(path, value):
    path.parent.mkdir(parents=True, exist_ok=True)
    with tempfile.NamedTemporaryFile("w", dir=path.parent, delete=False) as f:
        json.dump(value, f, ensure_ascii=False, indent=2)
        f.write("\n")
    os.replace(f.name, path)


def digest(text):
    return hashlib.sha256(text.encode()).hexdigest()


def context():
    return json.loads(subprocess.check_output(["hy", "-m", "storylisps.village.api_context"], cwd=ROOT))


def choose(catalog, count, seed, focus, reserved):
    facts, entries = catalog["facts"], catalog["entries"]
    used = {entry["focus"] for entry in entries.values()} | set(reserved)
    if focus:
        if len(set(focus)) != len(focus) or not set(focus) <= facts.keys() - used:
            raise ValueError("Duplicate, unknown, published or reserved primary fact")
        return focus
    rng = random.Random(seed)
    district = lambda key: facts[key]["district"]
    totals = Counter(district(k) for k in used if k in facts)
    pool = sorted(facts.keys() - used)
    if not 1 <= count <= len(pool):
        raise ValueError(f"Choose 1 to {len(pool)} remaining facts")
    rng.shuffle(pool)
    chosen, uses = [], Counter()
    for _ in range(count):
        def rank(k):
            return totals[district(k)], uses[facts[k]["fields"].get("use", facts[k]["kind"])]
        key = min(pool, key=rank)
        pool.remove(key)
        chosen.append(key)
        totals[district(key)] += 1
        uses[facts[key]["fields"].get("use", facts[key]["kind"])] += 1
    return chosen


def assignment(catalog, focus, idea, probe):
    facts = catalog["facts"]
    district = facts[focus]["district"]
    ids = [focus]
    for key in ids:
        row = facts[key]
        links = row["links"]
        for rel in ("owner", "kept-at", "used-with", "home", "street", "building",
                    "stewards", "workers", "residents", "housemate", "parent", "child",
                    "sibling", "neighbor", "friends", "visits", "works-at", "places"):
            for target in links.get(rel, [])[:3]:
                if target not in ids and facts[target]["district"] == district and len(ids) < 14:
                    ids.append(target)
    # Streets, solitary pets and private households may have little outgoing linkage.
    for kind, minimum in (("street", 1), ("person", 3)):
        for key, row in facts.items():
            if sum(facts[k]["kind"] == kind for k in ids) >= minimum:
                break
            if row["kind"] == kind and row["district"] == district and key not in ids:
                ids.append(key)
    titles = [e["title"] for e in catalog["entries"].values() if e["room"] in ids]
    slug = focus if focus.startswith(district + "-") else district + "-" + focus
    if slug in catalog["entries"] or (WORLDS / filename(slug)).exists():
        slug += "-episode"
    return dict(slug=slug, primary=focus, direction=idea, nearby_titles=titles,
                facts=[facts[k] for k in ids], replay_instruction=PROBE if probe else "")


def filename(slug):
    if not SLUG.fullmatch(slug):
        raise ValueError("Invalid story slug")
    return slug.replace("-", "_") + ".hy"


def prefix(words):
    runtime = (HERE.parent / "adventures/runtime.hy").read_text()
    return "\n\n".join([(HERE / "api_brief.txt").read_text(),
        "Adventure runtime excerpt\n" + runtime[:runtime.index("  (defn activities ")],
        "Scene API\n" + (HERE / "connected.hy").read_text(),
        "Example module\n" + (WORLDS / "fernwick_sable_lead_pause.hy").read_text(),
        "Preferred vocabulary\n" + " ".join(sorted(set(words.splitlines())))])


def prepare(out, args):
    catalog = context()
    entries = catalog["entries"]
    source = args.against or SAMPLES / "published" / f"vocabulary-{len(entries)}.txt"
    if not source.is_file():
        raise ValueError("Supply --against from hy -m storylisps.village.edition_audit --word-list WORDS")
    words = source.read_text()
    if not 1 <= len(set(words.splitlines())) <= 7000:
        raise ValueError("Invalid reference vocabulary")
    reserved = set()
    for path in BATCHES.glob("*/manifest.json"):
        reserved.update(job["primary"] for job in read(path)["jobs"])
    for path in WORLDS.glob("*.hy"):
        if path.stem.replace("_", "-") not in entries and path.stem not in {"index", "links"}:
            reserved.update(re.findall(r'"([a-z][a-z0-9-]+)"', path.read_text()))
    keys = choose(catalog, args.count, args.seed, args.focus, reserved)
    jobs = []
    treatments = [i % 2 == 0 for i in range(len(keys))]
    random.Random(args.seed).shuffle(treatments)
    for i, key in enumerate(keys):
        probe = args.brief == "replay" or (args.brief == "compare" and treatments[i])
        jobs.append(assignment(catalog, key, IDEAS[i % len(IDEAS)], probe))
    if len({job["slug"] for job in jobs}) != len(keys):
        raise ValueError("Story slug collision")
    common = prefix(words)
    out.mkdir(parents=True, exist_ok=False)
    (out / "prefix.txt").write_text(common)
    (out / "words.txt").write_text(words)
    save(out / "manifest.json", dict(model=MODEL, reasoning=args.reasoning, tier="flex",
         budget_usd=args.budget, rates=RATES, seed=args.seed, base_stories=len(entries),
         prefix_sha256=digest(common), words_sha256=digest(words), jobs=jobs))
    for job in jobs:
        print(job["slug"], "replay" if job["replay_instruction"] else "baseline", job["primary"])


def request(manifest, common, job, repair=None):
    if digest(common) != manifest["prefix_sha256"]:
        raise ValueError("The frozen prompt changed")
    payload = dict(job)
    if repair:
        payload["repair"] = repair
    body = dict(model=MODEL, service_tier="flex", store=False,
                reasoning=dict(effort=manifest["reasoning"]), max_output_tokens=OUTPUT)
    return cached_request(body, common, payload, "village-v1")


def cost(usage):
    details = usage.get("input_tokens_details") or {}
    total, output = usage["input_tokens"], usage["output_tokens"]
    cached = details.get("cached_tokens", 0)
    written = details.get("cache_write_tokens")
    if written is None:
        written = total - cached  # upper bound when the API omits writes
    if not 0 <= cached <= cached + written <= total or output < 0:
        raise ValueError("Inconsistent API usage")
    return ((total - cached - written) * RATES["input"] + cached * RATES["read"]
            + written * RATES["write"] + output * RATES["output"]) / 1e6


def reservation(body):
    # UTF-8 bytes bound the ordinary input tokens. Allow for message framing,
    # a cold prefix and long-context pricing even when the cache is warm.
    size = len(compact(body).encode()) + 4096
    if size > 250000:
        raise ValueError("Oversized request")
    return (size * RATES["write"] + OUTPUT * RATES["output"]) * 2 / 1e6


def budget_used(out):
    return sum(read(p)["reserved_usd"] for p in (out.parent if out.name == "rebrief" else out).rglob("attempt-*.json"))


async def dispatch(client, out, directory, body, budget, *, recover_timeout=False):
    directory.mkdir(parents=True, exist_ok=True)
    fingerprint = digest(compact(body))
    attempts = sorted(directory.glob("attempt-*.json"))
    if attempts and read(attempts[-1])["request_sha256"] != fingerprint:
        raise ValueError("Request changed since dispatch")
    if (directory / "response.json").exists():
        return read(directory / "response.json")
    previous = read(attempts[-1]) if attempts else {}
    recover = recover_timeout and previous.get("status") == "APITimeoutError"
    if attempts and previous.get("status") != "flex_unavailable" and not recover:
        raise RuntimeError("Previous dispatch unresolved or rejected. No automatic reissue.")
    for retry in range(3):
        amount = reservation(body)
        # Reserve atomically when several village families share one campaign.
        ledger = out.parent if out.name == "rebrief" else out
        with (ledger / ".budget.lock").open("a") as lock:
            fcntl.flock(lock, fcntl.LOCK_EX)
            if budget_used(out) + amount > budget:
                raise RuntimeError("Batch budget exhausted, including outstanding reservations")
            log = directory / f"attempt-{len(attempts) + retry:03d}.json"
            row = dict(request_sha256=fingerprint, started=time.time(), reserved_usd=amount,
                       status="pending", request_id=str(uuid.uuid4()))
            if recover:
                # Keep the old reservation even if the provider deduplicates the request.
                row.update(request_id=previous["request_id"], recovery_of=attempts[-1].name)
            save(log, row)
        try:
            result = await client.responses.create(**sdk_kwargs(body),
                extra_headers={"Idempotency-Key": row["request_id"]})
        except Exception as exc:
            rejected = getattr(exc, "status_code", None) == 429 and getattr(exc, "code", None) == "flex_unavailable"
            row.update(status="flex_unavailable" if rejected else type(exc).__name__,
                       error_code=getattr(exc, "code", None), http_status=getattr(exc, "status_code", None))
            if rejected:
                row["reserved_usd"] = 0
            save(log, row)
            if not rejected or retry == 2:
                raise
            await asyncio.sleep(10 * 2**retry)
            continue
        response = result.model_dump(mode="json")
        save(directory / "response.json", response)
        row.update(status=response["status"], elapsed=time.time()-row["started"])
        if response.get("usage") and response.get("service_tier") == "flex":
            row["reserved_usd"] = cost(response["usage"])
        save(log, row)
        return response


def source_text(raw):
    model = raw.get("model", "")
    if (model != MODEL and not model.startswith(MODEL + "-")) or raw.get("service_tier") != "flex":
        raise ValueError("Unexpected model or tier")
    if raw["status"] != "completed":
        raise ValueError("Incomplete response")
    text = "".join(part["text"] for item in raw["output"] if item["type"] == "message"
                   and item.get("phase") in (None, "final_answer") for part in item["content"]
                   if part["type"] == "output_text").strip()
    if text.startswith("```") and text.endswith("```"):
        text = text.split("\n", 1)[1][:-3].strip()
    if not text:
        raise ValueError("Empty source")
    return text + "\n"


async def generate(out, manifest, jobs, concurrency, attempt=0):
    from openai import AsyncOpenAI
    key = os.getenv("OPENAI_API_KEY") or (ROOT / ".API_KEY").read_text().strip()
    common = (out / "prefix.txt").read_text()
    sem = asyncio.Semaphore(concurrency)
    async with AsyncOpenAI(api_key=key, base_url="https://api.openai.com/v1",
                           max_retries=0, timeout=1200) as client:
        async def one(job):
            slug = job["slug"]
            directory = out / slug / str(attempt)
            repair = None
            if attempt:
                prior = directory.parent / str(attempt-1)
                repair = dict(source=(prior / "draft.hy").read_text(),
                              diagnostics=read(prior / "check.json")["error"],
                              instruction="Correct gameplay or source errors. Keep the original size if necessary. "
                              "Each :pattern needs a unique sequence of lowercase words and one ?thing. "
                              "Use no literal quotes, apostrophes or punctuation inside rule patterns. "
                              "Check the first command is enabled and that :after steps are in order in "
                              "all walkthroughs. Update any corresponding aliases or walkthroughs. "
                              "Travel is 'go to NAME'. A street's access is an attribute. "
                              "Fact.attributes is a method, e.g. (rope.attribute \"base\").")
            body = request(manifest, common, job, repair)
            async with sem:
                raw = await dispatch(client, out, directory, body, manifest["budget_usd"])
                source = source_text(raw)
                path = directory / "draft.hy"
                if path.exists() and path.read_text() != source:
                    raise ValueError("Saved response and draft differ")
                path.write_text(source)
                usage = raw["usage"]
                print(slug, "attempt", attempt, len(source.encode()), "bytes, cached",
                      usage["input_tokens_details"]["cached_tokens"], f"${cost(usage):.4f}", flush=True)
        # A real first assignment warms the common prefix. No extra priming call.
        if not attempt:
            await one(jobs[0])
            jobs = jobs[1:]
        results = await asyncio.gather(*(one(j) for j in jobs), return_exceptions=True)
        for job, result in zip(jobs, results):
            if isinstance(result, BaseException):
                print(job["slug"], type(result).__name__, str(result).replace(key, "[redacted]")[:350], flush=True)
        if any(isinstance(r, BaseException) for r in results):
            raise RuntimeError("Some requests did not complete. Saved responses are reusable.")



def prepare_variant(out):
    """Same assignments, including treatment, new shared brief. Share the parent ledger."""
    parent = out.parent
    manifest = read(parent / "manifest.json")
    words = (parent / "words.txt").read_text()
    common = prefix(words)
    if digest(common) == manifest["prefix_sha256"]:
        raise ValueError("No change to the authoring prefix")
    out.mkdir()
    (out / "prefix.txt").write_text(common)
    (out / "words.txt").write_text(words)
    save(out / "manifest.json", dict(manifest, prefix_sha256=digest(common)))


def reviewed(out, jobs):
    for job in jobs:
        drafts = sorted((out / job["slug"]).glob("[0-9]/draft.hy"))
        if not drafts:
            continue
        path = drafts[-1]
        check = path.parent / "check.json"
        if check.exists() and read(check)["sha256"] == digest(path.read_text()):
            yield job, path, read(check)


def summary(out, manifest):
    rows = []
    for job in manifest["jobs"]:
        parent = out / job["slug"]
        row = dict(slug=job["slug"], primary=job["primary"],
                   brief="replay" if job["replay_instruction"] else "baseline", attempts=[])
        for path in sorted(parent.glob("[0-9]/response.json")):
            raw = read(path)
            usage = raw.get("usage")
            audit = path.parent / "check.json"
            draft = path.parent / "draft.hy"
            record = dict(status=raw["status"], model=raw["model"], tier=raw["service_tier"],
                          usage=usage, usd=cost(usage) if usage else None)
            if draft.exists():
                size = draft.stat().st_size
                record.update(source_bytes=size, outside_size_target=not 15000 <= size <= 25000,
                              sha256=digest(draft.read_text()))
            if audit.exists():
                report = read(audit)
                if report["sha256"] == record.get("sha256"):
                    record.update(passed=report["passed"], error=report["error"].strip().splitlines()[-1:])
                    if "audit" in report:
                        record["world"] = report["audit"]["worlds"][job["slug"]]
            row["attempts"].append(record)
        rows.append(row)
    records = [a for r in rows for a in r["attempts"] if a["usage"]]
    totals = dict(responses=len(records), estimated_usd=round(sum(a["usd"] for a in records), 7),
                  input_tokens=sum(a["usage"]["input_tokens"] for a in records),
                  cached_tokens=sum(a["usage"]["input_tokens_details"].get("cached_tokens", 0) for a in records),
                  output_tokens=sum(a["usage"]["output_tokens"] for a in records),
                  first_pass=sum(r["attempts"][0].get("passed", False) for r in rows if r["attempts"]),
                  passed=sum(r["attempts"][-1].get("passed", False) for r in rows if r["attempts"]))
    totals["campaign_spent_or_reserved_usd"] = round(budget_used(out), 7)
    save(out / "summary.json", dict(totals=totals, rows=rows))
    print(json.dumps(totals), flush=True)
    return totals


def check_batch(out, manifest, concurrency):
    from .api_review import check_drafts, isolated, render_review
    jobs = manifest["jobs"]
    # Invalidate the last review bundle before rechecking an edited or partial batch.
    for name in ("combined.json", "village.patch", "stories.txt", "tours.json", "replays.json", "vocabulary.txt"):
        (out / name).unlink(missing_ok=True)
    check_drafts(HERE, out, jobs, concurrency, save, digest)
    good = [(job, path) for job, path, review in reviewed(out, jobs) if review["passed"]]
    if not any(reviewed(out, jobs)):
        raise ValueError("No drafts to check. Run generate first.")
    if good:
        report = isolated(HERE, out, good, out / "words.txt")
        save(out / "combined.json", report)
        if not report["passed"]:
            raise ValueError(report["error"])
        render_review(out, good, report, WORLDS)
        print("Together:", len(good), "drafts,", report["audit"]["dictionary_words"], "forms")
    return summary(out, manifest)


def repair(out, manifest, concurrency):
    failures = [(job, path) for job, path, review in reviewed(out, manifest["jobs"])
                if not review["passed"] and int(path.parent.name) < 2]
    for attempt in (1, 2):
        jobs = [job for job, path in failures if int(path.parent.name) + 1 == attempt]
        if jobs:
            asyncio.run(generate(out, manifest, jobs, concurrency, attempt))
    return len(failures)


def main():
    p = argparse.ArgumentParser(description=__doc__)
    p.add_argument("phase", choices=["prepare", "generate", "check", "repair", "run", "summary", "wording"])
    p.add_argument("batch", help="Name under storylisps/.samples/village/api")
    p.add_argument("--rebrief", action="store_true", help="Repeat frozen jobs under a revised prefix and the same budget")
    p.add_argument("-n", "--count", type=int, default=10)
    p.add_argument("--seed", type=int, default=27)
    p.add_argument("--focus", nargs="+")
    p.add_argument("--against", type=Path)
    p.add_argument("--budget", type=float, default=10)
    p.add_argument("--reasoning", choices=["low", "medium", "high"], default="medium")
    p.add_argument("--brief", choices=["baseline", "replay", "compare"], default="baseline")
    p.add_argument("--concurrency", type=int, choices=range(1, 11), default=3)
    args = p.parse_args()
    if args.batch == "rebrief" or not SLUG.fullmatch(args.batch) or not 0 < args.budget <= 10:
        p.error("Use a lowercase hyphenated batch name and budget in (0, 10]")
    out = BATCHES / args.batch
    if args.rebrief:
        out = out / "rebrief"
    BATCHES.mkdir(parents=True, exist_ok=True)
    guard = BATCHES / (".prepare.lock" if args.phase == "prepare" else f".{args.batch}.lock")
    with guard.open("a") as lock:
        fcntl.flock(lock, fcntl.LOCK_EX | fcntl.LOCK_NB)
        if args.phase == "prepare":
            prepare_variant(out) if args.rebrief else prepare(out, args)
            return
        manifest = read(out / "manifest.json")
        for job in manifest["jobs"]:
            filename(job["slug"])
        if not 0 < manifest["budget_usd"] <= 10 or manifest["model"] != MODEL or manifest["tier"] != "flex":
            raise ValueError("Invalid campaign")
        if digest((out / "words.txt").read_text()) != manifest["words_sha256"]:
            raise ValueError("Reference vocabulary changed")
        if args.phase in {"generate", "run"}:
            asyncio.run(generate(out, manifest, manifest["jobs"], args.concurrency))
        if args.phase in {"check", "run"}:
            check_batch(out, manifest, args.concurrency)
        if args.phase in {"repair", "run"}:
            repaired = repair(out, manifest, args.concurrency)
            if args.phase == "run" and repaired:
                check_batch(out, manifest, args.concurrency)
        if args.phase == "wording":
            from .api_wording import experiment
            asyncio.run(experiment(out, manifest, args.concurrency))
        if args.phase in {"summary", "wording"}:
            summary(out, manifest)


if __name__ == "__main__":
    main()
