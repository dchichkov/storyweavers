"""Keep at most ten Terra requests in flight across writing, correction and copy editing."""
import asyncio
import json
import os
import time
from collections import deque
from . import api_wording as wording
from .production import b, LIMIT, OUT

# Allow a group to be in review without building up a growing queue on disk.
MAX_UNCHECKED = 12

DIRECTIONS = """Aim for 20–22 beats and about 18,000 bytes.
Use the extra space for a surprise or a test that changes a character's mind, extra
dialogue or a real optional interaction. Vary the shape of the choice. Avoid repeating
the opening, a stock agreement, or a final summary. Let the visitor do things directly
when possible. Aim for at least five changing answers. Use familiar words. All local
entities, even ones that appear late, must have a starting position. Give actors
distinct unambiguous names. Keep every reference to a beat ID exact. Check every
literal tested against w.story really occurs. Street access is an attribute, not a field.
Read the access and pronoun facts from the supplied packet before writing assertions.
Do not use a ?thing slot to capture half an actor's name. No question in a walkthrough
unless it is an exact key in :answers. Use only the three example imports and no
defclass or mutations. Do not include play-connected or an if-main block.
Let decisions change what the player can inspect, carry, find out or do later.
Choose distinctive concrete actions for this particular place. Avoid the stock
order of ask three people, choose a plan, check it and announce a result.
Use a title specific to these people or this particular incident.
Use (+ common #("next command")) to join tuples, never (+ #("only one tuple")).
Avoid possessives in command targets. For travel, use a real adjacent exit."""

REPAIR = """Fix the actual failure, checking both ordinary and optional walkthroughs and
all references. Retain the story and its length. Use only the three example imports,
no main, no defclass. Review beat prerequisites, unique plain lowercase patterns with
one ?thing (no apostrophes), simple aliases, starting positions including hidden objects,
and where each person is when addressed. The public street's access is an attribute.
Check the fact assertions using the packet. Each walkthrough ends with an action.
Return only the corrected complete Hy module."""

def next_step(job):
    """Only a failed replay can request another story. Size never enters this decision."""
    home = OUT / job["slug"]
    if (b.WORLDS / b.filename(job["slug"])).exists():
        return "done"
    for n in range(3):
        folder = home / str(n)
        if not (folder/"draft.hy").exists():
            return str(n)
        if not (folder/"check.json").exists():
            return "wait"
        check = b.read(folder/"check.json")
        if not check["passed"]:
            continue
        edit = home / f"edit{n}"
        if len(check["audit"]["added_words"]) > 1:
            if not (edit/"draft.hy").exists():
                return edit.name
            if not (edit/"check.json").exists():
                return "wait"
        return "done"
    return "manual"


def read_checked(folder):
    check = b.read(folder / "check.json")
    text = (folder / "draft.hy").read_text()
    if b.digest(text) != check["sha256"]:
        raise ValueError("Draft differs from its replay")
    return text, check


def expand_prefix(prefix):
    return (prefix.replace("roughly 4,500 output tokens", "aiming near 18,000 bytes")
            .replace("16–18", "20–22").replace("45–65 word scene", "50–75 word scene"))


async def campaign(limit, concurrency, recover_timeouts=False):
    from openai import AsyncOpenAI
    manifest = b.read(OUT/"manifest.json")
    prefix = (OUT/"prefix.txt").read_text()
    reference = (OUT/"words.txt").read_text()
    if (b.digest(reference) != manifest["words_sha256"] or manifest["budget_usd"] != LIMIT
            or b.digest(prefix) != manifest["prefix_sha256"]):
        raise ValueError("Changed budget or dictionary")
    prefix = expand_prefix(prefix)
    (OUT/"expanded-prefix.txt").write_text(prefix)
    manifest["prefix_sha256"] = b.digest(prefix)
    words = set(reference.splitlines())
    common = wording.EDITOR + " ".join(sorted(words))
    jobs = manifest["jobs"][:limit]
    key = os.getenv("OPENAI_API_KEY") or (b.ROOT/".API_KEY").read_text().strip()
    async with AsyncOpenAI(api_key=key, base_url="https://api.openai.com/v1", timeout=900, max_retries=0) as client:
        async def run(job, step):
            home = OUT/job["slug"]
            dest = home/step
            edit = step.startswith("edit")
            if edit:
                source, check = read_checked(home/step[4:])
                data = check["audit"]
                outside = set(data["added_words"])
                pieces = wording.passages(source, outside)
                title = data["worlds"][job["slug"]]["title"]
                payload = dict(title=title, outside=sorted(outside),
                    passages=[dict(id=i,text=m[0][1:-1]) for i,m in enumerate(pieces)])
                body = b.cached_request(dict(model=b.MODEL, service_tier="flex",store=False,
                    max_output_tokens=b.OUTPUT, reasoning=dict(effort=manifest["reasoning"]),
                    text=dict(format=dict(type="json_object"))),common,payload,"village-words-v1")
            else:
                repair = None
                if step != "0":
                    previous, check = read_checked(home/str(int(step)-1))
                    repair = dict(source=previous, diagnostics=check["error"], instruction=REPAIR)
                # Keep the expensive engine and vocabulary prefix unchanged across revisions.
                body = b.request(manifest, prefix, dict(job, production_guidance=DIRECTIONS), repair)
            dest.mkdir(exist_ok=True, parents=True)
            if not edit or pieces:
                raw = await b.dispatch(client, OUT, dest, body, LIMIT, recover_timeout=recover_timeouts)
                text = b.source_text(raw)
                if edit:
                    text, count = wording.revised(source, pieces, json.loads(text)["edits"], words, title)
                    b.save(dest/"changes.json", dict(accepted=count, offered=len(pieces)))
                usage = raw["usage"]
                print(job["slug"],step,len(text.encode()),"bytes",usage["input_tokens_details"]["cached_tokens"],
                      "cached",round(b.cost(usage),6),flush=True)
            else:
                text = source
            tmp = dest/"draft.part"
            tmp.write_text(text)
            tmp.replace(dest/"draft.hy")

        todo, waiting = deque(), deque()
        for j in jobs:
            step = next_step(j)
            if step == "wait":
                waiting.append(j)
            elif step not in ("done","manual"):
                todo.append((j,step))
        stop, active = False, 0
        last = time.monotonic()
        async def worker():
            nonlocal last, stop, active
            while not stop and not (OUT/"drain").exists():
                for _ in range(len(waiting)):
                    job = waiting.popleft()
                    step = next_step(job)
                    if step == "wait":
                        waiting.append(job)
                    elif step not in ("done","manual"):
                        todo.appendleft((job,step))
                        break
                if not todo or active + len(waiting) >= MAX_UNCHECKED:
                    if (not todo and not waiting) or time.monotonic()-last > 1200:
                        return
                    await asyncio.sleep(5)
                    continue
                job,step = todo.popleft()
                active += 1
                try:
                    await run(job,step)
                except Exception as exc:
                    print(job["slug"],step,type(exc).__name__,str(exc).replace(key,"[redacted]")[:300],flush=True)
                    if "budget" in str(exc) or getattr(exc,"status_code",None) in (400,401,403):
                        stop = True
                    if type(exc).__name__ in ("APITimeoutError", "APIConnectionError"):
                        stop = True
                else:
                    last = time.monotonic()
                    waiting.append(job)
                finally:
                    active -= 1
        # Warm each common block once before fanning out on a fresh campaign.
        for editing, pattern in [(False,"expanded-warm"), (True,"*/edit*/response.json")]:
            if (OUT/"drain").exists() or any(OUT.glob(pattern)):
                continue
            first = next((item for item in todo if item[1].startswith("edit") == editing), None)
            if first:
                todo.remove(first)
                await run(*first)
                if not editing:
                    (OUT/"expanded-warm").touch()
                waiting.append(first[0])
        await asyncio.gather(*(worker() for _ in range(concurrency)))
