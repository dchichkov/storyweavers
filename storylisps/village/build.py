"""Expand small authored neighborhood plans into executable Hy modules."""

import argparse
import json
import re
import tempfile
from dataclasses import dataclass, field, replace
from pathlib import Path

from .alderbank import next_block
from .expansion import expand
from .profiles import profiles


ROOT = Path(__file__).parent
FACTS = ROOT / "facts"


@dataclass
class Entity:
    kind: str
    id: str
    name: str
    district: str
    base: str
    values: dict = field(default_factory=dict)
    links: dict = field(default_factory=dict)
    slots: dict = field(default_factory=dict)
    permits: dict = field(default_factory=dict)
    seasons: dict = field(default_factory=dict)
    phases: dict = field(default_factory=dict)


def kw(value):
    return ":" + value


def keywords(values):
    return " ".join(map(kw, values))


def hy_value(value):
    if isinstance(value, bool):
        return str(value)
    if isinstance(value, int):
        return str(value)
    return kw(value) if re.fullmatch(r"[a-z][a-z0-9]*(?:-[a-z0-9]+)*", value) else json.dumps(value)


def emit(entity):
    line = [
        "(require storylisps.village.dsl [defentity])",
        f"(defentity :{entity.kind} :{entity.id}",
        f"  (named {json.dumps(entity.name, ensure_ascii=False)})",
        f"  (within :{entity.district})",
    ]
    for key, value in entity.values.items():
        line.append(f"  (value :{key} {hy_value(value)})")
    for key, ids in entity.links.items():
        if ids:
            line.append(f"  (link :{key} {keywords(ids)})")
    for key, facets in entity.slots.items():
        line.append(f"  (slot :{key} {keywords(part for pair in facets.items() for part in pair)})")
    for action, actors in entity.permits.items():
        line.append(f"  (permit :{action} {keywords(actors)})")
    rows = iter(profiles(entity.kind, entity.base, entity.seasons, entity.phases))
    baseline, row = next(rows)
    line.extend(attribute_clause("axes", list(row)))
    for (season, phase), row in [(baseline, row), *rows]:
        line.extend(attribute_clause(f"at :{season} :{phase}", list(row.values())))
    line[-1] += ")"
    source = "\n".join(line) + "\n"
    if not 2_000 <= len(source.encode("utf-8")) <= 10_240:
        raise ValueError(f"{entity.id} is outside the target file size")
    return source


def attribute_clause(head, values):
    lines = [f"  ({head}"]
    lines.extend(f"    {keywords(values[start:start + 10])}" for start in range(0, len(values), 10))
    lines[-1] += ")"
    return lines


def pilot():
    district = "alderbank"

    def fact(kind, id, name, base, **data):
        return Entity(kind, id, name, district, base, **data)

    return [
        fact("street", "wren-lane", "Wren Lane", "slope=rise sign=blue use=local rail=wood",
             values={"speed-limit": 20, "surface": "paved"},
             links={"buildings": ["four-wren-lane", "alderbank-hall"],
                    "places": ["alderbank-notice-board"]}),
        fact("building", "four-wren-lane", "4 Wren Lane", "wall=brick ramp=side keys=family trim=cream",
             values={"number": 4, "address": "4 Wren Lane", "use": "home", "access": "family", "approach": "front-path"},
             links={"street": ["wren-lane"], "residents": ["nora-vale", "kit-vale", "ida-vale"],
                    "pets": ["bramble"], "objects": ["bramble-lead"]}),
        fact("building", "alderbank-hall", "Alderbank Hall", "use=hall ramp=left porch=deep keys=staff bench=stack",
             values={"number": 8, "address": "8 Wren Lane", "use": "hall", "access": "booked"},
             links={"street": ["wren-lane"], "places": ["alderbank-notice-board"], "objects": ["alderbank-event-card"],
                    "stewards": ["ida-vale"]},
             permits={"post-notice": ["ida-vale"]}),
        fact("person", "nora-vale", "Nora Vale", "hair=black eyes=brown voice=low role=parent skill=accounts",
             values={"age": 38, "group": "working", "pronouns": "she", "work": "bookkeeper"},
             links={"home": ["four-wren-lane"], "child": ["kit-vale"], "parent": ["ida-vale"],
                    "pets": ["bramble"], "owns": ["bramble-lead"]},
             seasons={"spring": "coat=blue", "winter": "coat=plum"},
             phases={"morning": "activity=work place=home zone=inside", "dusk": "activity=walk"}),
        fact("person", "kit-vale", "Kit Vale", "hair=dark eyes=brown height=short build=small role=child skill=reading",
             values={"age": 9, "group": "child", "pronouns": "he"},
             links={"home": ["four-wren-lane"], "parent": ["nora-vale"], "grandparent": ["ida-vale"]},
             seasons={"spring": "coat=yellow", "autumn": "coat=green", "winter": "gloves=blue"},
             phases={"morning": "activity=school place=school zone=inside", "dusk": "activity=read"}),
        fact("person", "ida-vale", "Ida Vale", "hair=white cut=curls eyes=hazel glasses=wire height=short skill=mending role=elder",
             values={"age": 71, "group": "elder", "pronouns": "she", "role": "volunteer"},
             links={"home": ["four-wren-lane"], "child": ["nora-vale"], "grandchild": ["kit-vale"],
                    "tends": ["alderbank-event-card"], "visits": ["alderbank-notice-board"]},
             seasons={"spring": "coat=navy", "summer": "hat=straw", "autumn": "scarf=checked", "winter": "coat=gray"},
             phases={"dawn": "activity=tea", "afternoon": "activity=mend place=hall", "dusk": "activity=read place=home zone=inside"}),
        fact("place", "alderbank-notice-board", "Alderbank Notice Board", "cover=partial rail=ash use=noticeboard access=open",
             values={"access": "public", "use": "noticeboard", "setting": "outside"},
             links={"street": ["wren-lane"], "building": ["alderbank-hall"], "objects": ["alderbank-event-card"]},
             slots={"open-end": {"cover": "partial", "exposure": "wind", "access": "public"},
                    "covered-end": {"cover": "full", "exposure": "still", "access": "public"},
                    "cabinet": {"cover": "full", "access": "locked"}}),
        fact("pet", "bramble", "Bramble", "coat=short front=black back=tan collar=blue risk=bolt",
             values={"age": 6, "species": "dog"},
             links={"home": ["four-wren-lane"], "owner": ["nora-vale"], "equipment": ["bramble-lead"]}),
        fact("object", "bramble-lead", "Bramble's Lead", "form=strap base=nylon hue=red trim=brass use=walk wear=seam",
             values={"portable": True, "clip": "brass", "state": "unclipped"},
             links={"owner": ["nora-vale"], "kept-at": ["four-wren-lane"], "used-with": ["bramble"]},
             permits={"lend": ["nora-vale"], "attach": ["nora-vale", "kit-vale"]}),
        fact("object", "alderbank-event-card", "Hall Event Card", "base=paper hue=white mark=ink use=notice case=clip risk=wet cover=partial",
             values={"portable": True, "slot": "open-end", "event": "mending", "day": "saturday", "hour": 14, "minute": 0},
             links={"owner": ["alderbank-hall"], "kept-at": ["alderbank-notice-board"], "tended-by": ["ida-vale"]},
             permits={"shift": ["ida-vale"], "take": []},
             seasons={"spring": "risk=wet damp=mid", "summer": "risk=fade", "autumn": "risk=wind", "winter": "risk=curl"}),
    ]


def write(entities):
    changes = []
    for entity in entities:
        source = emit(entity)
        path = FACTS / entity.district / f"{entity.id}.hy"
        path.parent.mkdir(parents=True, exist_ok=True)
        exists = path.exists()
        if not exists or path.read_text(encoding="utf-8") != source:
            changes.append((exists, path, source))
    for _, path, source in sorted(changes, key=lambda change: change[0]):
        draft = tempfile.NamedTemporaryFile(mode="w", encoding="utf-8", dir=path.parent, delete=False)
        temporary = Path(draft.name)
        try:
            with draft:
                draft.write(source)
            temporary.chmod(0o644)
            temporary.replace(path)
        finally:
            temporary.unlink(missing_ok=True)


def starting_blocks():
    first = pilot()
    second = next_block(Entity)
    facts = {entity.id: entity for entity in first + second}
    facts["four-wren-lane"].links["residents"].append("mei-vale")
    facts["nora-vale"].links["child"].append("mei-vale")
    facts["ida-vale"].links["grandchild"].append("mei-vale")
    facts["kit-vale"].links["sibling"] = ["mei-vale"]
    facts["wren-lane"].links["joins"] = ["alder-close"]
    return first + second


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--through", type=int, default=1728, help="Stage a prefix of the village")
    args = parser.parse_args()
    plan = expand(Entity, starting_blocks())
    if not 20 <= args.through <= len(plan):
        parser.error(f"--through must be between 20 and {len(plan)}")
    entities = plan[:args.through]
    ids = {entity.id for entity in entities}
    existing = {path.stem for path in FACTS.glob("*/*.hy")}
    if existing - ids:
        parser.error("A later batch is already on disk")
    staged = [
        replace(entity,
                links={key: [id for id in targets if id in ids] for key, targets in entity.links.items()},
                permits={key: [id for id in actors if id in ids] for key, actors in entity.permits.items()})
        for entity in entities
    ]
    write(staged)
    print(f"Wrote {len(entities)} village modules")
    for entity in entities:
        if entity.id not in existing:
            print(entity.id)


if __name__ == "__main__":
    main()
