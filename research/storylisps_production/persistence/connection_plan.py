"""Build a planning table from ordinary Hy walkthroughs. No writes to campaign queues."""
import csv
import io
import json
import random
from collections import Counter, defaultdict
from pathlib import Path

from storylisps.village import memory_batch as m

HERE = Path(__file__).parent
PLAN = m.rb.HERE / "connection-plan.tsv"
EVIDENCE = m.b.SAMPLES / "connection-evidence.jsonl"
BOAT = "kingfisher-tara-crow-toy-boat"
BOTTLE = "birchfield-oona-bell-water-bottle"


def district(slug):
    return slug.split("-")[0]


def build():
    cards = {c["slug"]: c for c in map(json.loads, EVIDENCE.read_text().splitlines())}
    audit = m.b.read(HERE.parent / "audit-1728.json")
    worlds = audit["worlds"]
    assert len(cards) == len(worlds) == 1728 and cards.keys() == worlds.keys()
    # Stable tie breaks without putting all the numbered houses in one family.
    order = sorted(cards)
    random.Random(1728).shuffle(order)
    rank = {slug: i for i, slug in enumerate(order)}
    gifts = list(csv.DictReader(m.rb.PLAN.read_text().splitlines(), delimiter="\t"))
    old = {(r["source"], r["target"]) for r in audit["portable_handoffs"].values()}
    residents, places = defaultdict(list), defaultdict(list)
    for slug, card in cards.items():
        for actor in card["cast"]:
            residents[actor].append(slug)
        places[card["room"]].append(slug)

    rows, load, used, actors, via_used = {}, Counter(), set(), Counter(), set()
    directions, rooms = Counter(), Counter()

    def add(kind, s, t, actor="", via="", receiver="", detail="", stage="proposal"):
        assert t not in rows and s != t and (s, t) not in old
        if kind in ("owner", "witness", "promise"):
            assert actor in cards[s]["cast"] and actor in cards[t]["choices"], (s, t, actor)
            if kind != "promise":
                assert s not in used
                used.add(s)
        if kind == "report":
            assert actor in cards[s]["cast"] and actor != receiver
            assert {actor, receiver} <= set(cards[via]["cast"]) and receiver in cards[t]["choices"]
            assert len({s, via, t}) == 3 and via not in via_used
            via_used.add(via)
        if kind == "place":
            rooms[detail] += 1
            assert cards[s]["room"] == cards[t]["room"] == detail
        if kind == "gift":
            directions[detail] += 1
        rows[t] = dict(district=district(t), kind=kind, source=s, target=t, actor=actor,
                       via=via, receiver=receiver, detail=detail, stage=stage)
        load[s] += 1
        actors[actor] += 1
        actors[receiver] += 1

    # Pin the two hand-built examples and the two existing pilot batches.
    add("witness", BOAT, "kingfisher-tara-story-turn", "tara-crow", stage="built-in")
    add("promise", BOTTLE, "birchfield-oona-bell-cloth-bag", "oona-bell", stage="built-in")
    for i, j in enumerate(m.assignments()):
        add("owner", j["source"], j["target"], j["actor"], detail=j["item"],
            stage="live" if i < 3 else "review" if i < 13 else "queued")
    assert len(rows) == 108
    for i, g in enumerate(gifts[:15]):
        add("gift", g["source"], g["target"], detail=g["direction"],
            stage="live" if i < 5 else "review")

    # Thin the single gift cycle. Keep existing work, spread the other gifts out.
    districts = sorted(set(map(district, worlds)))
    for d in districts:
        local = [g for g in gifts if district(g["target"]) == d]
        for _ in range(36 - sum(g["target"] in rows and rows[g["target"]]["kind"] == "gift" for g in local)):
            def priority(g):
                s, t = g["source"], g["target"]
                return (bool(cards[t]["choices"]), directions[g["direction"]], load[s], rank[t])
            g = min((g for g in local if g["target"] not in rows and g["source"] not in rows
                     and not load[g["target"]]), key=priority)
            add("gift", g["source"], g["target"], detail=g["direction"], stage="reserve")

    def available(s, t):
        return s != t and (s, t) not in old and (s not in rows or rows[s]["source"] != t)

    def shared(t):
        for a in cards[t]["choices"]:
            for s in residents[a]:
                if available(s, t) and s not in used:
                    yield s, a

    for d in districts:
        todo = {t for t in cards if district(t) == d and t not in rows}
        # Shared public entrance, including stories without a usable speaker.
        for _ in range(12):
            t, s = min(((t, s) for t in todo for s in places[cards[t]["room"]] if available(s, t)),
                       key=lambda p: (bool(cards[p[0]]["choices"]), load[p[1]], rooms[cards[p[0]]["room"]], rank[p[0]], rank[p[1]]))
            add("place", s, t, detail=cards[t]["room"])
            todo.remove(t)

        # Two different witnesses must meet at an actual intermediate ending.
        for t in sorted(todo, key=lambda t: (len(cards[t]["choices"]), rank[t])):
            if sum(r["kind"] == "report" and r["district"] == d for r in rows.values()) == 12:
                break
            options = ((s, a, v, b) for b in cards[t]["choices"] for v in residents[b]
                       if v != t and v not in via_used for a in cards[v]["cast"] if a != b
                       for s in residents[a] if s != v and b not in cards[s]["cast"] and available(s, t))
            best = min(options, key=lambda x: (load[x[0]], actors[x[1]] + actors[x[3]], rank[x[0]], rank[x[2]], x), default=None)
            if best:
                s, a, v, b = best
                add("report", s, t, a, v, b)
                todo.remove(t)

        # Reserve the scarcer sources for the current one-memory-per-source grammar.
        promises = 12 - sum(r["kind"] == "promise" and r["district"] == d for r in rows.values())
        order = sorted(todo, key=lambda t: (sum(1 for _ in shared(t)), rank[t]))
        for t in order:
            best = min(shared(t), key=lambda x: (load[x[0]], actors[x[1]],
                       cards[x[0]]["room"] != cards[t]["room"], rank[x[0]], x), default=None)
            if not best:
                continue
            s, a = best
            add("witness", s, t, a)
            todo.remove(t)
            if len(todo) == promises:
                break
        for t in sorted(todo):
            s, a = min(((s, a) for a in cards[t]["choices"] for s in residents[a] if available(s, t)),
                       key=lambda x: (load[x[0]], actors[x[1]], rank[x[0]], x))
            add("promise", s, t, a)

    assert rows.keys() == worlds.keys()
    assert max(load.values()) <= 2
    assert max(directions.values()) - min(directions.values()) <= 4
    for d in districts:
        counts = Counter(r["kind"] for r in rows.values() if r["district"] == d)
        assert counts["owner"] + counts["witness"] == 72 and counts["gift"] == 36
        assert all(counts[k] == 12 for k in ("promise", "place", "report"))
    output = io.StringIO()
    writer = csv.DictWriter(output, fieldnames=next(iter(rows.values())), delimiter="\t", lineterminator="\n")
    writer.writeheader()
    writer.writerows(sorted(rows.values(), key=lambda r: (r["district"], r["kind"], r["target"])))
    print(Counter(r["kind"] for r in rows.values()), Counter(r["stage"] for r in rows.values()))
    print("Distinct sources", len(load), "max assignments", max(load.values()), "gift directions", directions)
    return output.getvalue()


if __name__ == "__main__":
    text = build()
    if PLAN.exists() and PLAN.read_text() != text:
        raise SystemExit("Plan changed. Review the differences before replacing the table.")
    PLAN.write_text(text)
