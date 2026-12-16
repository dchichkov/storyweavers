"""Commission only the primary assignments in connection-plan.tsv, ten at a time."""
import argparse
import asyncio
from collections import Counter
from contextlib import asynccontextmanager, contextmanager
import csv
import fcntl
import json
import re
import time

from . import memory_batch as m
from . import consequence_batch as cb
from . import relay_batch as rb

b = rb.b
OUT = b.BATCHES / "village-connections"
PLAN = rb.HERE / "connection-plan.tsv"
CAP = 50.0
MEMORIES = ("witness", "owner")
DIRECTIONS = (
    "Let the witness object to a small detail and offer a reason.",
    "Start with another person asking the witness a pointed question. Give it a short, surprising answer.",
    "Let a failed attempt come in handy for once.",
    "Let a practical test or a tiny gesture carry the memory.",
    "Give two present people a quick exchange. One questions a small detail that the other resists.",
    "Let the witness be funny at their own expense.",
    "Let the witness care about someone else's inconvenience.",
    "Let a branch end in a surprising question that the next beat can actually answer.",
    "Let a private detail stay private. The witness can use it without telling it.",
    "Show a real cost of doing this the other way.",
)
REVISION = """
An actor can connect two events without carrying anything. Nobody gains new knowledge
by magic. The audience needs to hear what happened earlier, along with a specific
reason it matters to the very next action. A resemblance between two objects is too
weak. If a writing suggestion contradicts a story, follow the story. The visitor may
have been to hundreds of other stories in between. Never make an old prop appear.
Avoid stage directions about looking, glancing, nodding or pointing. Don't fill a
silence with a moral. Use lively, short dialogue. Check who did what in each branch.
Use words from the supplied list, including inflected forms, except for proper names.
Keep the source history literal. Never extend events past the ending (e.g. agreement to
wait is not evidence that someone returned). No newly invented speech from the past.
Name the assigned witness and let them act. The visitor is "you", never an existing
named character. Address by name where a bare "you" could mean two people. Do not
credit the visitor with another character's work. Stop before the decision. Ask
what loss, effort, delay or chance of being misunderstood today the earlier event
helps someone avoid. Let other characters disagree or be funny. No stock gestures.
Give each branch a different opening. Try direct speech before naming the speaker,
a sudden objection, or an action the next speaker has to deal with.
Vary conversation length. Keep real questions when someone needs an answer.
Cut generic invitations such as "What do you think?" If both branches would be
one person's speech, try two short turns in one of them. Let someone interrupt.
Write exactly THREE strings per when-ending: source key, target key, scene. The compiler
adds the decision ID. Only the outer keys in choices_by_target_key are target keys.
"""


def plan():
    with PLAN.open() as f:
        rows = list(csv.DictReader(f, delimiter="\t"))
    if len(rows) != 1728 or len({r["target"] for r in rows}) != len(rows):
        raise ValueError("Expected one primary connection per published story")
    return rows


def briefs():
    return dict(re.findall(r"^\| `([a-z0-9-]+)` \| (.*?) \|$",
                           (rb.HERE/"CONNECTIONS.md").read_text(), re.M))


def live(row):
    if row["kind"] == "gift":
        return rb.live(row["source"])
    if row["kind"] in MEMORIES:
        return m.live(row)
    return rb.HERE/"consequences"/b.filename(row["target"])


def stage(row):
    if row["stage"] == "built-in":
        return "live", None
    if row["stage"] in ("live", "review"):
        root = rb.OUT if row["kind"] == "gift" else m.OUT
        return rb.stage(root, row, published=live(row))
    return rb.stage(OUT, {"source": row["target"]}, published=live(row))


def ordered(kind):
    hints = briefs()
    rows = [j for j in plan() if j["kind"] == kind]
    rows.sort(key=lambda j: j["target"])
    # Interleave districts, keeping the plan's twelve trial questions first.
    positions = Counter()
    def rank(j):
        positions[j["district"]] += 1
        return positions[j["district"]], j["district"]
    rows.sort(key=rank)
    pilots = list(hints)
    rows.sort(key=lambda j: pilots.index(j["target"]) if j["target"] in hints else len(pilots))
    return rows


def menu(card):
    if "error" in card:
        raise ValueError(card["error"])
    options = card["choices_by_target_key"]
    counts = Counter(k for choices in options.values() for k in choices)
    clean = {end: {k: v for k, v in choices.items() if counts[k] == 1}
             for end, choices in options.items() if any(counts[k] == 1 for k in choices)}
    if len(clean) < 2:
        raise ValueError("Expected two distinct decision points")
    return dict(card, choices_by_target_key=clean)


GIFT_VARIANTS = (
    "A sound that changes when held the other way up.",
    "Something which makes a bet possible to settle fairly.",
    "An object someone can use with their eyes closed.",
    "A prop that makes two accounts visibly disagree.",
    "Something soft that can take the shape of another thing.",
    "An ordinary object unexpectedly plays a comic role.",
    "A tool which leaves a temporary mark or pattern.",
    "A moving part that lets a quiet person answer.",
    "Two different uses for the same length or distance.",
    "Something whose absence or shadow makes the point.",
)


def gifts(todo):
    common = rb.prefix() + """
The last batch had eight 'You accept' lines and nine 'you take out' lines. Avoid both.
Put the new thing into the pack through a character's action or a comic detail. A
receiver cannot name a stranger or quote a previous scene before being told. Preserve
both alternatives of any earlier question. Do not make everyone teach a lesson.
Avoid another paper token, slider, disc or numbered card. Keep new nouns and verbs
inside the supplied vocabulary even in their inflected forms. Make the name distinct
and easy to say. The prop suggestion is optional. The ending and witness lists are binding.
"""
    slugs = list(dict.fromkeys(j[k] for j,p in todo for k in ("source","target")))
    cards = dict(zip(slugs,rb.replay(slugs),strict=True))
    if any("error" in card for card in cards.values()):
        raise ValueError("Missing gift ending card")
    for i,(j,p) in enumerate(todo):
        job = dict(source=j["source"],target=j["target"],direction=rb.DIRECTIONS[j["detail"]],
                   suggestion=GIFT_VARIANTS[i])
        yield rb.request(common,job,cards)


def bodies(todo):
    if todo[0][0]["kind"] in cb.KINDS:
        yield from cb.bodies(todo)
        return
    if todo[0][0]["kind"] == "gift":
        yield from gifts(todo)
        return
    hints = briefs()
    common = (m.prefix().replace("Preferred words", REVISION+"\nPreferred words")
              .replace('"target-key" "choice-id"', '"target-key"')
              .replace(" and one of its listed decision IDs", ""))
    cards = m.replay([j for j, p in todo])
    for i, ((j, path), card) in enumerate(zip(todo, cards, strict=True)):
        job = {k: j[k] for k in ("source", "target", "actor")}
        job.update(menu(card), approach=DIRECTIONS[i])
        # One insertion per target path. Prefer an early choice over a final beat.
        job["choices_by_target_key"] = {k: dict([next(iter(opts.items()))])
                                        for k,opts in job["choices_by_target_key"].items()}
        if j["detail"]:
            job["item"] = j["detail"]
        if j["target"] in hints:
            job["suggestion"] = hints[j["target"]]
        body = m.request(common, job, path)
        yield body


def compile_memory(text, menu):
    """Expand a three-string branch only if it has an unambiguous insertion."""
    def expand(match):
        end = match[2]
        if end in menu and len(menu[end]) == 1:
            return match[1] + json.dumps(next(iter(menu[end]))) + " " + match[3]
        ends = [key for key,opts in menu.items() if end in opts]
        if end not in menu and len(ends) == 1:
            start = match[1][:match.start(2)-match.start()-1]
            return start + json.dumps(ends[0]) + " " + json.dumps(end) + " " + match[3]
        return match[0]
    return re.sub(r'(\(when-ending\s+"[a-z0-9-]+"\s+"([a-z0-9-]+)"\s+)("[^"\n]+"\s*\))', expand, text)


def check_memory(todo):
    for j,p in todo:
        if (p/"request.json").exists():
            payload = json.loads(b.read(p/"request.json")["body"]["input"][1]["content"])
            f = p/"draft.hy"
            text = f.read_text()
            expanded = compile_memory(text, payload["choices_by_target_key"])
            if text != expanded:
                f.write_text(expanded)
    m.check(todo)


def spent():
    return sum(b.budget_used(out) for out in (rb.OUT, m.OUT, OUT))


@contextmanager
def family_lock(kind):
    # Exclude older single-worker campaigns. New workers share the ten network
    # slots, but a given family can only have one group in progress.
    with (OUT/".lock").open("a") as global_lock, (OUT/f".{kind}.lock").open("a") as local_lock:
        fcntl.flock(global_lock, fcntl.LOCK_SH)
        fcntl.flock(local_lock, fcntl.LOCK_EX)
        yield


@asynccontextmanager
async def slot():
    while True:
        for i in range(10):
            with (OUT/f".slot-{i}").open("a") as lock:
                try:
                    fcntl.flock(lock, fcntl.LOCK_EX | fcntl.LOCK_NB)
                except BlockingIOError:
                    continue
                yield
                return
        await asyncio.sleep(.2)


def dispatch(todo, bodies, checker):
    """Caller owns a family lock. Prime only a new or expired shared prefix."""
    limit = CAP - b.budget_used(m.OUT) - b.budget_used(rb.OUT)
    keys = {body["prompt_cache_key"] for body in bodies}
    cache = OUT/"cache.json"
    stamps = b.read(cache) if cache.exists() else {}
    warm = all(time.time()-stamps.get(key,0) < 1200 for key in keys)
    started = time.time()
    asyncio.run(rb.send(OUT,todo,bodies,limit,10,checker=checker,warm=warm,slot=slot))
    with (OUT/".cache.lock").open("a") as lock:
        fcntl.flock(lock, fcntl.LOCK_EX)
        stamps = b.read(cache) if cache.exists() else {}
        stamps.update(dict.fromkeys(keys,started))
        b.save(cache,stamps)


def run(args):
    OUT.mkdir(exist_ok=True, parents=True)
    with family_lock(args.kind if args.phase != "status" else "status"):
        rows = ordered(args.kind) if args.kind else plan()
        stages = [(j, *stage(j)) for j in rows]
        print(dict(Counter(s for j,s,p in stages)), "cumulative USD", round(spent(), 6), flush=True)
        if args.phase == "status":
            return
        if args.kind not in (*MEMORIES,"gift",*cb.KINDS):
            raise ValueError("Choose a supported assignment family")
        checker = cb.check if args.kind in cb.KINDS else rb.check_batch if args.kind=="gift" else check_memory
        if args.phase == "check":
            return checker([(j,p) for j,s,p in stages if s == "check"][:10])
        todo = [(j,p) for j,s,p in stages if s == "write" and j["stage"] in ("proposal","queued","reserve")][:10]
        if not todo:
            return
        # Preserve each exact prompt over a restart, independently of later revisions.
        new = [(j,p) for j,p in todo if not (p/"request.json").exists()]
        if new:
            for (j,p), body in zip(new, bodies(new), strict=True):
                b.save(p/"request.json", dict(job=j, body=body, worlds={
                    j[k]:b.digest((b.WORLDS/b.filename(j[k])).read_text()) for k in ("source","target","via") if j[k]}))
        requests = []
        for j,p in todo:
            record = b.read(p/"request.json")
            rb.ensure_sources(record,[j])
            if j["via"] and record["worlds"][j["via"]] != b.digest((b.WORLDS/b.filename(j["via"])).read_text()):
                raise ValueError("Meeting story changed")
            body = record["body"]
            if record["job"] != j or body["model"] != b.MODEL or body["service_tier"] != "flex":
                raise ValueError("Mismatched assignment or model")
            requests.append(body)
        print("targets", *[j["target"] for j,p in todo], flush=True)
        if args.phase == "send":
            dispatch(todo,requests,checker)
            passed = [b.read(p/"check.json")["passed"] for _,p in todo]
            print("replayed", sum(passed), "/", len(todo), "cumulative USD", round(spent(),6),flush=True)
            if sum(passed) < .8 * len(todo):
                raise ValueError("Review the failing batch before proceeding")
            return True


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("phase", choices=("status","preview","send","check"))
    parser.add_argument("--kind", choices=(*MEMORIES,"gift",*cb.KINDS))
    parser.add_argument("--batches", type=int, default=1, choices=range(1, 11))
    args = parser.parse_args()
    for _ in range(args.batches):
        if not run(args):
            break
