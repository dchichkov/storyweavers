"""Optional vocabulary experiment on the dialogue and narration of passing drafts."""
import asyncio
import json
import os
import re

from storyscenes.api_requests import cached_request

WORDS = re.compile(r"[^\W\d_]+(?:'[^\W\d_]+)*")
LITERAL = re.compile(r'"(?:[^"\\]|\\.)*"')
EDITOR = """You copyedit English dialogue and narration in a children's story game.
Every passage has some words outside our existing dictionary. Change as little as possible
to replace those word forms with natural English drawn from the dictionary. Prefer short,
precise phrases. Use the same solution consistently for repeated terms. Preserve the
meaning, voice, names, actions, quotation marks, tense, observed facts and order of events.
Keep the exact names and roles used in the title throughout the story, including
possessives. Retain words needed for a distinctive role, prop or recurring action.
Do not add introductions or explanations. Return only a JSON object with edits, a list
of {id: integer, text: complete rewritten passage}. Omit passages needing no changes.
Never include code, backslashes or ASCII double quotes within a replacement.
The word list is lowercase, one form per space. Use normal capitalization in text.
Dictionary:
"""


def forms(s):
    return set(WORDS.findall(s.lower().replace("’", "'")))


def passages(source, outside):
    # Only complete sentence strings are editable. Leave commands, field names,
    # identifiers, labels and even string escapes out of the editing request.
    return [m for m in LITERAL.finditer(source)
            if len(m[0]) > 20 and "\\" not in m[0] and m[0][-2] in ".!?”’"
            and forms(m[0]) & outside]


def title_words(text):
    return {word.removesuffix("'s") for word in forms(text) if len(word.removesuffix("'s")) > 3}


def revised(source, snippets, edits, dictionary, title=""):
    accepted = {}
    for edit in edits:
        index, new = edit["id"], edit["text"]
        if type(index) is not int or not 0 <= index < len(snippets) or not isinstance(new, str):
            continue
        old = snippets[index][0][1:-1]
        if (index in accepted or any(c in new for c in '"\\\x00') or
            not 0.55*len(old) <= len(new) <= 1.7*len(old) or
            (title_words(old) & title_words(title)) - title_words(new) or
            re.findall(r"\d+", old) != re.findall(r"\d+", new) or
            not forms(new) - dictionary < forms(old) - dictionary):
            continue
        accepted[index] = new
    for index in sorted(accepted, reverse=True):
        match = snippets[index]
        source = source[:match.start()+1] + accepted[index] + source[match.end()-1:]
    return source, len(accepted)


async def experiment(out, manifest, concurrency):
    from . import api_batch as batch
    from openai import AsyncOpenAI
    from .api_review import isolated, render_review
    folder = out / "wording"
    folder.mkdir(exist_ok=True)
    reference = out / "words.txt"
    words = set(reference.read_text().splitlines())
    prefix_file = folder / "prefix.txt"
    if not prefix_file.exists():
        prefix_file.write_text(EDITOR + " ".join(sorted(words)))
    common = prefix_file.read_text()
    before = batch.read(out / "combined.json")["audit"]
    before_routes = batch.read(out / "replays.json")
    gate = asyncio.Semaphore(concurrency)
    rows = []
    candidates = []
    key = os.getenv("OPENAI_API_KEY") or (batch.ROOT / ".API_KEY").read_text().strip()
    async with AsyncOpenAI(api_key=key, base_url="https://api.openai.com/v1",
                           timeout=1200, max_retries=0) as client:
        async def edit(job, path, check):
            slug = job["slug"]
            destination = folder / slug
            destination.mkdir(exist_ok=True)
            source = path.read_text()
            outside = set(check["audit"]["added_words"])
            snippets = passages(source, outside)
            count, usage = 0, None
            if snippets:
                payload = dict(title=before["worlds"][slug]["title"], outside=sorted(outside),
                    passages=[dict(id=i, text=m[0][1:-1]) for i, m in enumerate(snippets)])
                body = cached_request(dict(model=batch.MODEL, service_tier="flex", store=False,
                    max_output_tokens=batch.OUTPUT, reasoning=dict(effort=manifest["reasoning"]),
                    text=dict(format=dict(type="json_object"))), common, payload, "village-words-v1")
                async with gate:
                    raw = await batch.dispatch(client, out, destination, body, manifest["budget_usd"])
                usage = raw["usage"]
                edits = json.loads(batch.source_text(raw))["edits"]
                source, count = revised(source, snippets, edits, words, payload["title"])
            candidate = destination / "draft.hy"
            candidate.write_text(source)
            print(slug, count, "of", len(snippets), "passages revised", flush=True)
            return ((job, candidate), dict(slug=slug, edits=count, candidates=len(snippets),
                usage=usage, usd=batch.cost(usage) if usage else 0, sha256=batch.digest(source)))
        jobs = [t for t in batch.reviewed(out, manifest["jobs"]) if t[2]["passed"]]
        if {j["slug"] for j, _, _ in jobs} != set(before["worlds"]):
            raise ValueError("Run check on the current drafts first")
        results = [await edit(*jobs[0])]
        results.extend(await asyncio.gather(*(edit(*job) for job in jobs[1:])))
        for candidate, row in results:
            candidates.append(candidate)
            rows.append(row)
    batch.save(folder / "usage.json", rows)
    report = isolated(batch.HERE, folder, candidates, reference)
    batch.save(folder / "combined.json", report)
    if not report["passed"]:
        raise ValueError(report["error"])
    after_routes = batch.read(folder / "replays.json")
    if trace(before_routes) != trace(after_routes):
        raise ValueError("A command or a position changed in the edited draft")
    if before.get("tour_count"):
        original = batch.read(out / "tours.json")
        edited = batch.read(folder / "tours.json")
        if [r["stops"] for r in original] != [r["stops"] for r in edited]:
            raise ValueError("A sampled journey changed stops, endings or events")
    render_review(folder, candidates, report, batch.WORLDS)
    print("Words before and after:", before["dictionary_words"], report["audit"]["dictionary_words"])
    print("Editing USD:", round(sum(row["usd"] for row in rows), 6))


def trace(routes):
    return {(slug, goal): [(step["command"], step["positions"]) for step in route["steps"]]
            for slug, paths in routes.items() for goal, route in paths.items()}
