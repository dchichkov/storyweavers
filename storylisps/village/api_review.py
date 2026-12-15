"""Offline release checks. Raw API code runs only in a disposable, offline Hy tree."""
from __future__ import annotations

from concurrent.futures import ThreadPoolExecutor
import json
from pathlib import Path
import shutil
import subprocess
import tempfile

from storyscenes.authoring_api import sandbox_policy


def assess(report):
    sizes = {slug: row["source_bytes"] for slug, row in report["worlds"].items()
             if not 15000 <= row["source_bytes"] <= 25000}
    return dict(passed=True, error="", size_advisories=sizes, audit=report)


def isolated(here, directory, candidates, vocabulary, *, individual=False):
    """Copy only the engine and story data. No API client, inherited secrets or repo writes."""
    hy = shutil.which("hy")
    if not hy or not Path("/usr/bin/sandbox-exec").is_file():
        raise RuntimeError("Offline draft execution requires Hy and macOS sandbox-exec")
    with tempfile.TemporaryDirectory(prefix="village-review-") as temp:
        work = Path(temp).resolve()
        root = here.parent
        for pattern in ("*.hy", "seed.lisp", "vocabulary/v1.tsv", "historical/*.hy",
                        "adventures/*.hy", "village/*.hy", "village/facts/*/*.hy",
                        "village/checks/check_001.hy", "village/worlds/*.hy"):
            for path in root.glob(pattern):
                dest = work / "storylisps" / path.relative_to(root)
                dest.parent.mkdir(exist_ok=True, parents=True)
                shutil.copy2(path, dest)
                # Reuse only the installed runtime's own bytecode, never a draft cache.
                # Cold compilation of the entire public road graph dwarfs one replay.
                if path.suffix == ".hy" and "worlds" not in path.parts:
                    for cached in (path.parent / "__pycache__").glob(path.stem + ".cpython-*.pyc"):
                        (dest.parent / "__pycache__").mkdir(exist_ok=True)
                        shutil.copy2(cached, dest.parent / "__pycache__" / cached.name)
        for name in ("results.py", "worlds/pirates.py", "worlds/puddles.py"):
            dest = work / "storyworlds" / name
            dest.parent.mkdir(parents=True, exist_ok=True)
            shutil.copyfile(root.parent / "storyworlds" / name, dest)
        for job, path in candidates:
            dest = work / "storylisps/village/worlds" / (job["slug"].replace("-", "_") + ".hy")
            if dest.exists() or dest.parent != work / "storylisps/village/worlds":
                raise ValueError(f"Unsafe or existing draft path {dest.name}")
            shutil.copyfile(path, dest)
        shutil.copyfile(vocabulary, work / "words.txt")
        if individual:
            (work / "individual").touch()
        (work / "assignments.json").write_text(json.dumps([[j["slug"], j["primary"]] for j, _ in candidates]))
        env = dict(PATH="/usr/bin:/bin:/opt/homebrew/bin", HOME=str(work), TMPDIR=str(work),
                   PYTHONPATH=str(work), PYTHONDONTWRITEBYTECODE="1")
        result = subprocess.run(["/usr/bin/sandbox-exec", "-p", sandbox_policy(work),
                                 hy, "-m", "storylisps.village.api_replay"],
                                cwd=work, env=env, capture_output=True, text=True,
                                timeout=240 + 10*len(candidates))
        if result.returncode:
            if "sandbox_apply:" in result.stderr or "sandbox-exec:" in result.stderr:
                raise RuntimeError("Cannot start the isolated validator: " + result.stderr[-500:])
            return dict(passed=False, error=result.stderr[-3000:].replace(str(work), "<offline>"))
        report = json.loads(result.stdout)
        if individual:
            if set(report) != {j["slug"] for j, _ in candidates}:
                raise ValueError("Unexpected individual report set")
            results = {}
            for j, _ in candidates:
                slug = j["slug"]
                row = report[slug]
                if "error" in row:
                    results[slug] = dict(passed=False, error=row["error"].replace(str(work), "<offline>"))
                elif set(row["audit"]["worlds"]) == set(row["replays"]) == {slug}:
                    results[slug] = dict(assess(row["audit"]), replays=row["replays"])
                else:
                    raise ValueError("Unexpected replay set")
            return results
        if set(report["worlds"]) != {j["slug"] for j, _ in candidates}:
            raise ValueError("Unexpected audited set")
        for name in ("replays.json", "vocabulary.txt", "tours.json"):
            path = work / name
            if path.is_file() and not path.is_symlink():
                shutil.copyfile(path, directory / name)
        return assess(report)


def check_drafts(here, out, jobs, concurrency, save, digest):
    def check_one(job):
        parent = out / job["slug"]
        attempts = sorted(parent.glob("[0-9]/draft.hy"))
        if not attempts:
            return
        path = attempts[-1]
        report = isolated(here, path.parent, [(job, path)], out / "words.txt")
        if not report["passed"]:
            source = path.read_text()
            if ".attributes " in source:
                report["error"] += ("\nFact.attributes is a method. For every attribute, use "
                                    '(object.attribute "base") or (get (object.attributes) "base").')
        report["sha256"] = digest(path.read_text())
        save(path.parent / "check.json", report)
        print(job["slug"], "pass" if report["passed"] else report["error"].strip()[-320:], flush=True)

    with ThreadPoolExecutor(max_workers=concurrency) as pool:
        list(pool.map(check_one, jobs))


def render_review(directory, candidates, report, worlds):
    """Produce a reviewable patch and plain text. This never writes to the registry."""
    from difflib import unified_diff
    from io import StringIO
    registry = worlds / "index.hy"
    current = registry.read_text()
    if not current.endswith("})\n"):
        raise ValueError("Unexpected index layout")
    changes = []
    new_entries = []
    stories = []
    replay = json.loads((directory / "replays.json").read_text())
    for job, path in candidates:
        slug = job["slug"]
        row = report["audit"]["worlds"][slug]
        destination = worlds / (slug.replace("-", "_") + ".hy")
        if destination.exists():
            raise ValueError(f"Would overwrite {destination}")
        key, title, room, primary = (json.dumps(x, ensure_ascii=False)
            for x in (slug, row["title"], row["entry_room"], job["primary"]))
        new_entries.append(f"        {key} (StoryEntry {title} {room} {primary})")
        name = "storylisps/village/worlds/" + destination.name
        # Git counts LF only. A Unicode paragraph separator in dialogue is
        # part of a string, not the start of another patch line.
        changes.extend(unified_diff([], list(StringIO(path.read_text())), "/dev/null", "b/" + name))
        for goal, route in replay[slug].items():
            stories.append(f"{row['title']}  /  {goal}\n\n{route['opening']}\n\n" +
                           "\n\n".join(step["reply"] for step in route["steps"] if not step["observation"]))
    updated = current[:-3] + "\n" + "\n".join(new_entries) + "})\n"
    index = "storylisps/village/worlds/index.hy"
    changes.extend(unified_diff(list(StringIO(current)), list(StringIO(updated)), "a/" + index, "b/" + index))
    (directory / "stories.txt").write_text("\n\n\n".join(stories) + "\n")
    (directory / "village.patch").write_text("".join(changes))
