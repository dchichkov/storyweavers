"""A single Flex campaign for the unclaimed village slots. Only 'send' uses the API."""
from __future__ import annotations
import argparse
import asyncio
from collections import Counter
import fcntl
import random
import re
from . import api_batch as b

OUT = b.BATCHES / "village-production"
# Leave room for the $0.562 pilot and rounding under the user's $50 total.
LIMIT = 49.35
MOTIFS = b.IDEAS + (
    "One player can only hear the action. Change their role halfway through a round.",
    "Get a useful reply across a noisy stretch of road or miss a turn and find another way.",
    "Invent a new use for the primary fact that solves a practical difficulty for a neighbor.",
    "A child wants to play independently. Establish what they can do through a real attempt.",
    "Reconstruct whose turn was interrupted, then let the other player decide how to resume.",
    "A harmless trick takes in the wrong person. Let them design the return trick.",
    "A public announcement would give away a private detail. Choose who needs to hear what.",
    "A pet makes an unexpected choice. Change how the people prepare the next try.",
    "A mistake in a drawing turns into a map or a game. Follow the surprising route.",
    "A lost thing has two plausible owners. Test a claim and decide what to do with uncertainty.",
    "Someone misses a familiar sound. Decide if a change in sight or sound gives a better cue.",
    "A planned gift is too big to carry. Try a real arrangement, then change who travels.",
    "A detail looks different from two places. Let the visitor change a sightline and check it.",
    "Decide whether to fix something now or keep the evidence of how it broke.",
    "An older neighbor has forgotten the middle of a game. Recover it or play a new version.",
    "Two people need shelter and there is something delicate to protect. Make room by moving things.",
    "An invitation is misunderstood. Show two ways to include the person who arrived early.",
    "A spoken instruction could mean two things. Demonstrate both readings and choose the better one.",
    "A pattern goes missing after a turn or a fold. Use the difference to plan a little show.",
    "A task needs a second pair of hands. Choose between taking turns and making a support.",
    "A wet edge, wind or shade changes a plan. Test the cause rather than assuming it.",
    "A simple contest counts the wrong thing. Play the final round using a rule the players negotiate.",
    "Two errands share a deadline. Let the visitor choose what can wait and make the consequence visible.",
    "A borrowed thing is due back before its job is done. Return it and improvise, or renegotiate.",
    "Someone repeats a rumor. Walk back through what each witness could know.",
    "A child invents a shop or a journey in play. Give the visitor a part with a consequential decision.",
    "Organize a surprise welcome without blocking a public path. A late arrival changes the action.",
    "Who gets to tell the ending? Let two voices compete and give the audience a physical way to choose.",
)
TWISTS = (
    "Give one branch an unexpected cost.", "Let the visitor make a prediction and discover the result.",
    "Let the youngest participant correct an older one.", "Make one clue inspectable only briefly.",
    "Let a practical joke open the scene.", "Use a remembered promise that affects who can act.",
    "One speaker changes their mind for a reason the player uncovers.", "Begin in the middle of an attempt.",
    "Give a character a quiet, funny last line.", "Let distance or an obstruction affect what can be done.",
    "Make the two branches use different skills.", "Someone disagrees with the visitor's first idea.",
    "Make the ending turn on an object changing hands.", "An apparently worse result has a real advantage.",
)


def plan():
    catalog = b.context()
    entries = catalog["entries"]
    reserved = {}
    for path in b.WORLDS.glob("*.hy"):
        slug = path.stem.replace("_", "-")
        if slug not in entries and slug not in {"links", "index"}:
            reserved[slug] = re.search(r'anchor-facts\s+#\("([^"]+)"', path.read_text())[1]
    count = len(catalog["facts"]) - len(entries) - len(reserved)
    if count == 0:
        print(len(entries), "published,", len(reserved), "pending, no unclaimed records")
        return
    ids = b.choose(catalog, count, 1728, None, reserved.values())
    rng = random.Random(697)
    ideas = [(a, t) for a in MOTIFS for t in TWISTS]
    jobs = []
    for i, key in enumerate(ids):
        if i % len(ideas) == 0:
            rng.shuffle(ideas)
        a, t = ideas[i % len(ideas)]
        job = b.assignment(catalog, key, f"{a} {t} Adapt this suggestion freely to the primary fact.", False)
        if job["slug"] in reserved or (b.WORLDS / b.filename(job["slug"])).exists():
            raise ValueError(job["slug"])
        jobs.append(job)
    assert len({j["slug"] for j in jobs}) == count
    assert len(set(ids) | set(reserved.values()) | {e['focus'] for e in entries.values()}) == 1728
    words = (b.SAMPLES / "published" / f"vocabulary-{len(entries)}.txt").read_text()
    prefix = b.prefix(words) + """
Additional production directions. Write all dialogue in simple familiar English. Keep the title,
room prose, descriptions and replies within the supplied words wherever possible. Preserve the
names in the fact packet. Use contractions naturally. No reminders about access or rules in
prose unless the character actually has a reason to mention them. Avoid summaries that repeat
a beat. Give each path a different real result and at least one changed physical position.
For robust parsing, favor commands addressed to present people with an explicit first-name alias.
Literal pattern words contain only letters. Use a distinct phrase even for two different actors.
Do not make the walkthrough depend on the player taking a fixture, or a thing held by a person.
Use actual :reveal transfers. Keep Beat targets reachable. Use no custom imports except the example
ones. Don't use sys or add a main block. No macros or Python interop. Don't override engine behavior.
Use the given primary ID as the FIRST entry in anchor-facts. Choose a unique, vivid title."""
    OUT.mkdir(parents=True, exist_ok=False)
    (OUT / "prefix.txt").write_text(prefix)
    (OUT / "words.txt").write_text(words)
    b.save(OUT/"manifest.json", dict(model=b.MODEL, tier="flex", reasoning="medium", budget_usd=LIMIT,
           prefix_sha256=b.digest(prefix), words_sha256=b.digest(words), reserved=reserved, jobs=jobs))
    print(len(entries), "published,",len(reserved),"pending,",len(jobs),"new assignments")


def status():
    logs = [b.read(p) for p in OUT.rglob("attempt-*.json")]
    charges = [row for row in logs if row["status"] == "completed"]
    print(dict(counts=dict(Counter(r["status"] for r in logs)), spent=round(sum(r["reserved_usd"] for r in charges),5),
               committed=round(sum(r["reserved_usd"] for r in logs),5), limit=LIMIT),flush=True)


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("phase",choices=["plan","send","status"])
    parser.add_argument("--limit",type=int,default=1728)
    parser.add_argument("--concurrency",type=int,choices=range(1,11),default=8)
    parser.add_argument("--recover-timeouts", action="store_true",
                        help="Allow identical timed-out requests, retaining both reservations")
    args = parser.parse_args()
    if args.phase == "plan":
        plan()
    elif args.phase == "status":
        status()
    else:
        with (OUT/".lock").open("a") as lock:
            fcntl.flock(lock,fcntl.LOCK_EX | fcntl.LOCK_NB)
            from .production_queue import campaign
            asyncio.run(campaign(args.limit,args.concurrency,args.recover_timeouts))
            status()
