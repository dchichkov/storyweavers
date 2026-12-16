"""Run from the repository root after generating one full scheduling cycle.

mkdir -p storylisps/.samples/village/connectors-1728
hy -m storylisps.village.edition --sample 280 --linked --stops 3 --seed 27 --jsonl > storylisps/.samples/village/connectors-1728/cycle.jsonl
.venv/bin/python research/storylisps_production/connectors.py
"""
from collections import Counter, defaultdict
import json
from pathlib import Path

HERE = Path(__file__).parent
TOURS = Path("storylisps/.samples/village/connectors-1728/cycle.jsonl")


def main():
    audit = json.loads((HERE / "audit-1728.json").read_text())
    worlds, routes = audit["worlds"], audit["portable_handoffs"]
    endings = json.loads((HERE / "circuit-1728.json").read_text())["arrivals"]
    sources, targets = ({r[k] for r in routes.values()} for k in ("source", "target"))
    touched = sources | targets
    edges = {(r["source"], r["target"]) for r in routes.values()}
    near = defaultdict(set)
    for a, b in edges:
        near[a].add(b)
        near[b].add(a)
    sizes = Counter()
    unvisited = set(touched)
    while unvisited:
        component = [unvisited.pop()]
        for slug in component:
            adjacent = near[slug] & unvisited
            unvisited -= adjacent
            component.extend(adjacent)
        sizes[len(component)] += 1
    arrivals = {}
    novel = set()
    for name, r in routes.items():
        choices = [r, *r.get("alternate_endings", {}).values()]
        assert [c["ending"] for c in choices] == endings[name]
        for c in choices:
            key = r["target"], c["ending"]
            assert key not in arrivals
            arrivals[key] = name, set(c["effects"])
            if c["ending"] not in worlds[r["target"]]["endings"]:
                novel.add(key)
    stats = dict(worlds=len(worlds), entrances=len({w["entry_room"] for w in worlds.values()}),
                 routes=len(routes), distinct_edges=len(edges), sources=len(sources), targets=len(targets),
                 both=len(sources & targets), touched=len(touched), untouched=len(worlds)-len(touched),
                 last_touched_index=max(i for i,w in enumerate(worlds,1) if w in touched),
                 components_by_size=dict(sorted(sizes.items())),
                 district_coverage=dict(sorted(Counter(w.split("-")[0] for w in touched).items())),
                 cross_district=sum(a.split("-")[0] != b.split("-")[0] for a,b in edges),
                 outcomes=len(arrivals), extra_endings=len(novel), targets_with_extra_endings=len({w for w,_ in novel}),
                 two_outcomes=sum(len(v)==2 for v in endings.values()))
    counts = {key: Counter(extra_endings=0) for key in ("scheduled", "roaming")}
    visited, planned, used = set(), set(), set()
    for i, line in enumerate(TOURS.open(), 1):
        row = json.loads(line)
        assert i == row["sample"] and row["seed"] == 27 and len(row["stops"]) == 3
        scheduled = row.get("planned_handoff")
        assert bool(scheduled) == (i % 4 == 0)
        group = counts["scheduled" if scheduled else "roaming"]
        group["tours"] += 1
        answers = [t["reply"] for t in row["turns"] if t["command"].startswith("What solved the problem")]
        assert len(answers) == 5 and answers[::2][:2] == answers[1::2]
        group["memories_checked"] += 2
        prior, hits = set(), set()
        for slug, (ending, events) in row["stops"]:
            visited.add(slug)
            if (slug, ending) in arrivals:
                name, effects = arrivals[slug, ending]
                route = routes[name]
                if effects <= set(events):
                    assert route["source"] in prior
                    assert any(p["destination"] == slug and route["item"] in p["cargo"] for p in row["passages"])
                    hits.add(name)
                    group["extra_endings"] += int((slug, ending) in novel)
            prior.add(slug)
        group["tours_with_handoff"] += int(bool(hits))
        group["handoffs"] += len(hits)
        used.update(hits)
        if scheduled:
            assert scheduled in hits
            planned.add(scheduled)
    assert i == 280 and planned == routes.keys()
    stats["seed_27_three_stops"] = dict(**counts, visited=len(visited), distinct_routes=len(used))
    text = json.dumps(stats, indent=2) + "\n"
    (HERE / "connectors-1728.json").write_text(text)
    print(text)


if __name__ == "__main__":
    main()
