"""Assemble linked properties, routes, and possessions from district plans."""

from collections import Counter
from hashlib import sha256
from itertools import chain, cycle
import re

from .districts import DISTRICTS, WORKPLACES


def slug(name):
    return re.sub(r"[^a-z0-9]+", "-", name.lower()).strip("-")


def pick(id, axis, options):
    choices = options.split()
    return choices[sha256(f"{id}/{axis}".encode()).digest()[0] % len(choices)]


def add(entity, relation, *ids):
    targets = entity.links.setdefault(relation, [])
    targets.extend(id for id in ids if id not in targets)


def pair(left, left_relation, right, right_relation):
    add(left, left_relation, right.id)
    add(right, right_relation, left.id)


def patches(id, fields):
    return " ".join(f"{axis}={pick(id, axis, choices)}" for axis, choices in fields.items())


APPEARANCE = {
    "hair": "black brown blond auburn gray",
    "cut": "crop bob curls braid waves",
    "eyes": "brown gray green hazel blue",
    "skin": "brown beige tan fair",
    "voice": "quiet warm soft bright low",
    "gait": "steady brisk easy careful",
    "bearing": "easy poised open shy",
    "glasses": "none none none wire",
    "hand": "right right right left",
    "height": "short medium tall",
    "build": "lean slight broad stocky",
    "trousers": "denim cord twill",
    "bag": "satchel tote pouch none",
}

ACCESS = {
    "bakery": "public", "cafe": "public", "hall": "public", "kiosk": "public",
    "laundry": "public", "library": "public", "pavilion": "public", "shelter": "public",
    "shop": "public", "school": "staff", "store": "staff", "utility": "staff", "workshop": "staff",
}

HOME_SLOTS = {
    "floor": {"access": "family", "cover": "full", "height": "low"},
    "hook": {"access": "family", "cover": "full", "height": "mid"},
    "desk": {"access": "family", "cover": "full", "height": "mid"},
    "shelf": {"access": "family", "cover": "full", "height": "mid"},
    "feeding-mat": {"access": "family", "cover": "full", "height": "low"},
}

SPECIES = {
    "dog": ("lead", "strap", "nylon", "walk", "bark", "kibble"),
    "cat": ("brush", "comb", "wood", "groom", "purr", "kibble"),
    "rabbit": ("hay basket", "basket", "reed", "feed", "thump", "hay"),
    "hen": ("feed scoop", "scoop", "tin", "feed", "cluck", "grain"),
    "guinea": ("hay bowl", "bowl", "clay", "feed", "squeak", "hay"),
    "finch": ("seed scoop", "scoop", "tin", "feed", "chirp", "seed"),
    "canary": ("seed cup", "cup", "clay", "feed", "sing", "seed"),
    "fish": ("food spoon", "spoon", "wood", "feed", "none", "flake"),
}

PET_TRAITS = {
    "dog": "ears=flop gait=trot bowl=steel lead=red collar=blue cue=sit trick=wait play=chase toy=ball rest=mat",
    "cat": "ears=point gait=prowl bowl=clay lead=none collar=none cue=call trick=pounce play=stalk toy=string rest=box",
    "rabbit": "ears=long gait=hop bowl=clay lead=none collar=none cue=tap trick=none play=dash toy=tunnel rest=hutch risk=hide",
    "hen": "coat=feather ears=hidden gait=step bowl=tin lead=none collar=none cue=rattle trick=none play=scratch toy=none rest=roost risk=scatter",
    "guinea": "ears=round gait=scurry bowl=clay lead=none collar=none cue=rustle trick=none play=hide toy=tunnel rest=hutch risk=hide",
    "finch": "coat=feather ears=hidden gait=hop bowl=tin lead=none collar=none cue=rattle trick=none play=flutter toy=perch rest=perch risk=startle",
    "canary": "coat=feather ears=hidden gait=hop bowl=clay lead=none collar=none cue=call trick=none play=flutter toy=perch rest=perch risk=startle",
    "fish": "coat=scale ears=none feet=none gait=swim bowl=none lead=none collar=none cue=surface trick=none play=swim toy=none rest=weed place=tank risk=stress",
}

EVERYDAY = (
    ("satchel", "bag", "cloth", "carry"),
    ("water bottle", "bottle", "steel", "drink"),
    ("pencil", "rod", "wood", "write"),
    ("rain hat", "cap", "nylon", "wear"),
    ("notebook", "book", "paper", "record"),
    ("cloth bag", "bag", "cloth", "shop"),
    ("key ring", "ring", "steel", "unlock"),
    ("gloves", "pair", "wool", "warm"),
    ("pocket tin", "box", "tin", "keep"),
)
HOBBY = (
    ("jump rope", "cord", "cotton", "skip"),
    ("chalk box", "box", "card", "draw"),
    ("puzzle book", "book", "paper", "solve"),
    ("toy boat", "model", "wood", "float"),
    ("tally beads", "string", "wood", "count"),
    ("plant labels", "set", "wood", "name"),
)
TOOLS = {
    "baker": ("dough card", "card", "wood", "scrape"),
    "mechanic": ("pedal spanner", "rod", "steel", "turn"),
    "gardener": ("sowing dibber", "rod", "wood", "plant"),
    "carpenter": ("square", "angle", "steel", "mark"),
    "nurse": ("watch", "disc", "steel", "time"),
    "teacher": ("stamp", "block", "wood", "mark"),
    "painter": ("paint comb", "comb", "steel", "clean"),
    "tailor": ("tape measure", "tape", "cloth", "measure"),
    "turner": ("caliper", "pair", "steel", "measure"),
    "driver": ("route pad", "book", "paper", "record"),
    "florist": ("stem gauge", "rod", "wood", "measure"),
    "librarian": ("date stamp", "block", "wood", "stamp"),
    "bookbinder": ("bone folder", "blade", "bone", "fold"),
    "cook": ("measuring cup", "cup", "steel", "measure"),
    "courier": ("parcel strap", "strap", "nylon", "secure"),
    "weaver": ("thread shuttle", "shuttle", "wood", "weave"),
    "potter": ("rim sponge", "pad", "sponge", "wipe"),
    "clerk": ("receipt folder", "folder", "card", "file"),
    "retiree": ("needle case", "tube", "wood", "store"),
}

FIXTURES = (
    ("shelf", ("stock slip", "slip", "paper", "count")),
    ("oven", ("heat tile", "tile", "clay", "test")),
    ("drawer", ("index tab", "tab", "card", "index")),
    ("scale", ("check weight", "cylinder", "steel", "weigh")),
    ("press", ("press block", "block", "wood", "press")),
    ("gate", ("gate pin", "pin", "steel", "secure")),
    ("bench", ("bench brush", "brush", "wood", "sweep")),
    ("step", ("grip mat", "mat", "rubber", "grip")),
    ("board", ("notice card", "card", "card", "read")),
    ("hook", ("loop", "loop", "cotton", "hang")),
    ("crate", ("stock tag", "tag", "wood", "mark")),
    ("table", ("place marker", "tile", "clay", "mark")),
    ("rail", ("spring clip", "clip", "steel", "clip")),
    ("rack", ("rack peg", "peg", "wood", "hang")),
    ("tray", ("sorting scoop", "scoop", "wood", "sort")),
    ("counter", ("claim token", "disc", "wood", "claim")),
    ("glass", ("wipe", "cloth", "linen", "wipe")),
    ("window", ("desk bell", "bell", "brass", "ring")),
    ("tap", ("rinse cup", "cup", "tin", "rinse")),
    ("log", ("log wedge", "wedge", "wood", "brace")),
    ("lamp", ("shade ring", "ring", "steel", "hold")),
)
SITE_KITS = {
    "bakery": ("order paddle", "paddle", "wood", "serve"),
    "cafe": ("tray", "tray", "wood", "serve"),
    "hall": ("booking slate", "slate", "stone", "book"),
    "kiosk": ("change dish", "dish", "clay", "count"),
    "laundry": ("peg basket", "basket", "reed", "hang"),
    "library": ("return stamp", "block", "wood", "stamp"),
    "pavilion": ("score peg", "peg", "wood", "tally"),
    "school": ("register", "book", "paper", "count"),
    "shelter": ("route card", "card", "card", "guide"),
    "shop": ("price holder", "clip", "steel", "mark"),
    "store": ("inventory board", "board", "wood", "list"),
    "utility": ("gauge", "dial", "steel", "measure"),
    "workshop": ("bench key", "key", "steel", "adjust"),
    "home": ("doormat", "mat", "coir", "wipe"),
}


def person(entity, district, line, home):
    first, last, age, pronouns, job = line.split()
    age = int(age)
    group = "child" if age < 18 else "working" if age < 65 else "elder"
    id = slug(f"{first} {last}")
    traits = APPEARANCE.copy()
    if age < 12:
        traits |= {"height": "short", "build": "small"}
    if age >= 70:
        traits["hair"] = "white gray silver"
    colors = "blue red olive navy plum tan brown gray"
    if age < 5:
        phases = {"dawn": "activity=rest", "morning": "activity=play place=home zone=inside",
                  "noon": "activity=eat place=home zone=inside", "afternoon": "activity=nap place=home zone=inside",
                  "dusk": "activity=wash place=home zone=inside"}
    elif group == "child":
        phases = {"morning": "activity=study place=school zone=inside", "afternoon": "activity=play place=home zone=out",
                  "noon": "activity=eat place=school zone=inside", "dusk": "activity=return place=home zone=inside"}
    elif group == "elder":
        phases = {"morning": "activity=read place=home zone=inside", "afternoon": "activity=visit place=local zone=out",
                  "dusk": "activity=rest place=home zone=inside"}
    else:
        activity = TOOLS.get(job, (None, None, None, "work"))[3]
        phases = {when: f"activity={activity} place=work zone={'out' if job in ('gardener', 'courier') else 'inside'}"
                  for when in ("morning", "noon", "afternoon")}
    return entity("person", id, f"{first} {last}", district,
                  f"{patches(id, traits)} role={group} skill={TOOLS.get(job, (None, None, None, 'social'))[3]}",
                  values={"age": age, "group": group, "pronouns": pronouns, "role": job},
                  links={"home": [home.id]},
                  seasons={s: f"{axis}={pick(id, s, colors)}"
                           for s, axis in (("spring", "coat"), ("summer", "hat"), ("autumn", "scarf"), ("winter", "coat"))},
                  phases=phases)


def household_ties(people):
    adults = [p for p in people if p.values["group"] == "working"]
    children = [p for p in people if p.values["group"] == "child"]
    elders = [p for p in people if p.values["group"] == "elder"]
    # Where surnames are shared, use family ties. Other multi-adult homes are shared homes.
    for child in children:
        family = [p for p in adults if p.name.split()[-1] == child.name.split()[-1]]
        for parent in family:
            if parent.values["age"] - child.values["age"] >= 18:
                pair(parent, "child", child, "parent")
        for elder in elders:
            if any(elder.values["age"] - p.values["age"] >= 18 for p in family):
                pair(elder, "grandchild", child, "grandparent")
                for parent in family:
                    if elder.values["age"] - parent.values["age"] >= 18:
                        pair(elder, "child", parent, "parent")
        for sibling in children:
            if sibling is not child and sibling.name.split()[-1] == child.name.split()[-1]:
                add(child, "sibling", sibling.id)
    for p in people:
        add(p, "housemate", *(other.id for other in people if other is not p))


def make_object(entity, district, id, title, shape, keeper, place, *, personal=False, fixed=False):
    _, form, material, use = shape
    color = pick(id, "hue", "cream tan gray blue red green brown")
    size = "medium" if fixed else pick(id, "size", "small small medium")
    if fixed:
        position = "floor"
    elif place.values.get("use") == "home":
        if use == "feed":
            position = "feeding-mat" if form in ("bowl", "cup") else "shelf"
        elif form == "book" or use == "write":
            position = "desk"
        elif form in ("model", "bottle", "box", "tube", "set"):
            position = "shelf"
        else:
            position = "hook"
    else:
        position = "shelf" if "shelf" in place.slots else "hook" if "hook" in place.slots else "counter"
    values = {"portable": not fixed, "use": use, "state": "ready"}
    if use in ("count", "tally"):
        values |= {"count": int(pick(id, "count", "3 4 5 6 8 9 12")), "unit": "item"}
        if keeper.values.get("use") == "bakery":
            values["commodity"] = "rolls"
    storage = ""
    if position in place.slots:
        values["slot"] = position
        height = place.slots[position].get("height", "low")
        storage = f" store={'mat' if position == 'feeding-mat' else position} reach={height}"
    public = place.values.get("access") == "public"
    indoor = place.kind == "building" or place.values.get("setting") == "inside"
    seasons = {"spring": "damp=low", "summer": "heat=warm", "autumn": "dust=low", "winter": "heat=cool"} if indoor else {
        "spring": "damp=mid dry=no", "summer": "heat=warm dust=mid", "autumn": "damp=mid glare=none", "winter": "heat=cold water=frost"}
    keepers = [keeper.id] if keeper.kind == "person" else keeper.permits.get("manage", [])
    tool = entity("object", id, title, district,
                  f"form={form} size={size} base={material} hue={color} use={use} move={'no' if fixed else 'yes'} loan={'ask' if keepers else 'none'}{storage}",
                  values=values, links={"owner": [keeper.id], "kept-at": [place.id]},
                  permits={"take": [] if fixed or public else keepers, "lend": [] if fixed else keepers,
                           "shift": [] if fixed else keepers},
                  seasons=seasons)
    if keeper.kind == "person" and personal:
        add(keeper, "owns", id)
    add(place, "objects", id)
    return tool


def make_room(entity, district, title, building, lane):
    id = f"{building.id}-{slug(title)}"
    outdoor = any(n in title.lower().split() for n in ("deck", "step", "steps", "porch", "yard", "gate", "jetty", "strip", "forecourt", "awning", "court"))
    cover = "open" if outdoor else "full"
    use = next((shape[3] for word, shape in FIXTURES if word in title.lower().split()), "wait")
    site_access = building.values["access"]
    access = "public" if outdoor else site_access
    if title in ("Flour Door", "Oven Yard", "Mill Court"):
        access = "staff"
    room = entity("place", id, title, district,
                  f"cover={cover} ground={'stone' if outdoor else 'tile'} use={use} access={access}",
                  values={"use": use, "access": access, "setting": "outside" if outdoor else "inside"},
                  slots={
                      "shelf": {"access": "keeper", "cover": "full", "height": "high"},
                      "counter": {"access": access, "cover": cover, "height": "mid"},
                      "floor": {"access": access, "cover": cover, "height": "low"},
                  })
    if not outdoor:
        room.seasons = {s: "dry=yes snow=none ice=none mud=none water=none grip=firm" for s in ("spring", "summer", "autumn", "winter")}
        if access != "public":
            room.phases = {"dawn": "crowd=none access=closed", "night": "crowd=none access=closed"}
    pair(room, "street", lane, "places")
    pair(room, "building", building, "places")
    return room


def make_building(entity, district, title, use, lane, number, id=None):
    name = title or f"{number} {lane.name}"
    id = id or f"{district}-{slug(name)}"
    access = "family" if use == "home" else ACCESS[use]
    traits = patches(id, {
        "wall": "brick brick stone wood", "roof": "slate tile tin",
        "trim": "white blue green gray cream", "step": "low none low high",
        "levels": "one one one two", "porch": "small deep none",
    })
    zones = ({phase: "lock=open access=public" for phase in ("morning", "noon", "afternoon")}
             if access == "public" and use != "shelter" else {})
    if use == "shelter":
        zones = {phase: "lock=open access=public" for phase in ("dawn", "morning", "noon", "afternoon", "dusk", "night")}
    values = {"number": number, "address": f"{number} {lane.name}", "use": use, "access": access}
    if use == "home":
        values["approach"] = "front-path"
    building = entity("building", id, name, district, f"{traits} use={use} access={access}",
                      values=values,
                      slots=({name: traits.copy() for name, traits in HOME_SLOTS.items()} if use == "home" else
                             {"floor": {"access": access, "cover": "full"},
                              "hook": {"access": access, "cover": "full"}}),
                      phases=zones)
    pair(building, "street", lane, "buildings")
    return building


def expand(entity, starting):
    records = []
    district_streets = []
    for plan in DISTRICTS:
        district = slug(plan.name)
        initial = starting if district == "alderbank" else []
        lookup = {row.id: row for row in initial}
        lanes = []
        for idx, name in enumerate(plan.streets):
            id = slug(name)
            lane = lookup.get(id) or entity("street", id, name, district, patches(id, {
                "surface": "tar tar paving", "slope": "low low rise flat", "curve": "bend straight end",
                "sign": "blue green cream", "verge": "grass gravel grass hedge",
            }), values={"surface": "paved", "speed-limit": 20 if idx < 2 else 15})
            lanes.append(lane)
        for left, right in zip(lanes, lanes[1:] + lanes[:1]):
            pair(left, "joins", right, "joins")
        district_streets.append(lanes)

        homes = [lookup[k] for k in ("four-wren-lane", "six-alder-close") if k in lookup]
        for home in homes:
            for name, traits in HOME_SLOTS.items():
                home.slots.setdefault(name, traits.copy())
        families = [[lookup[k] for k in house.links["residents"]] for house in homes]
        new_families = []
        for i, household in enumerate(plan.homes):
            lane = lanes[i % 4] if not initial else lanes[(i + 2) % 4]
            home = make_building(entity, district, None, "home", lane, 21 + i * 2)
            members = [person(entity, district, line, home) for line in household.split(" / ")]
            for resident in members:
                pair(home, "residents", resident, "home")
            homes.append(home)
            families.append(members)
            new_families.append((home, members))
        for family in families:
            household_ties(family)
        residents = list(chain.from_iterable(families))
        caretakers = [p for p in residents if p.values["group"] == "working"]
        for index, family in enumerate(families):
            pair(family[0], "neighbor", families[(index + 1) % len(families)][0], "neighbor")

        new_lanes = [lane for lane in lanes if lane.id not in lookup]
        site_groups = []
        street_added = set(lookup)
        for i, row in enumerate(plan.sites):
            name, use, titles = row.split("|")
            lane = lanes[(i + (2 if initial else 0)) % 4]
            site = make_building(entity, district, name, use, lane, 40 + 2 * i, slug(name))
            steward = caretakers[(i + (1 if initial else 0)) % len(caretakers)]
            if name == "Brook Cycle Shed":
                steward = next(person for person in caretakers if person.id == "jules-penn")
            site.permits["manage"] = [steward.id]
            add(site, "stewards", steward.id)
            add(steward, "visits", site.id)
            unit = []
            if lane.id not in street_added:
                unit.append(lane)
                street_added.add(lane.id)
            unit.append(site)
            for title in titles.split(","):
                spot = make_room(entity, district, title, site, lane)
                spec = next((shape for word, shape in FIXTURES if word in title.lower().split()),
                            ("location marker", "tag", "wood", "mark"))
                thing = make_object(entity, district, f"{spot.id}-{slug(spec[0])}", f"{title} {spec[0]}",
                                    spec, site, spot)
                add(site, "objects", thing.id)
                unit.extend((spot, thing))
            spec = SITE_KITS[use]
            unit.append(make_object(entity, district, f"{site.id}-kit-{slug(spec[0])}", f"{name} {spec[0]}",
                                    spec, site, site))
            site_groups.append(unit)

        if initial:
            lane = lanes[-1]
            place = entity("place", slug(plan.edge), plan.edge, district, "ground=wood rail=wood use=cross",
                           values={"access": "public", "use": "cross", "setting": "outside"},
                           slots={"floor": {"access": "public", "cover": "open"}})
            pair(place, "street", lane, "places")
            mark = make_object(entity, district, f"{place.id}-waymark", f"{plan.edge} waymark",
                               ("waymark", "post", "wood", "guide"), lane, place, fixed=True)
            site_groups.append([place, mark])

        household_groups = []
        roster = cycle(h for h in homes if any(p.values["group"] == "working" for p in families[homes.index(h)]))
        pets_by_home = {}
        for text in plan.pets:
            name, species = text.split()
            home = next(roster)
            family = families[homes.index(home)]
            keeper = next(p for p in family if p.values["group"] == "working")
            id = f"{district}-{slug(name)}"
            label, shape, material, use, voice, food = SPECIES[species]
            kit_id = f"{id}-{slug(label)}"
            lead = f"lead={pick(kit_id, 'hue', 'cream tan gray blue red green brown')}" if species == "dog" else ""
            pet = entity("pet", id, name, district,
                         f"species={species} voice={voice} food={food} {PET_TRAITS[species]} {lead} "
                         f"{patches(id, {'front': 'white black gray tan', 'back': 'black tan gray brown', 'mood': 'calm alert shy bold'})}",
                         values={"species": species, "age": int(pick(id, "age", "1 2 3 4 5 6")), "pronouns": "it"},
                         links={"owner": [keeper.id], "home": [home.id]})
            if species != "dog":
                pet.phases = {"morning": f"need=food focus={'surface' if species == 'fish' else 'food'} pace=slow",
                              "noon": "need=low focus=rest pace=slow", "afternoon": "need=low focus=rest pace=slow"}
            if species in ("hen", "canary", "finch"):
                pet.seasons = {season: f"care={'clean' if season != 'summer' else 'water'} shed=low"
                               for season in ("spring", "summer", "autumn", "winter")}
            if species == "fish":
                pet.seasons = {season: "care=water shed=none temp=steady"
                               for season in ("spring", "summer", "autumn", "winter")}
            equipment = make_object(entity, district, kit_id, f"{name}'s {label}",
                                    (label, shape, material, use), keeper, home)
            pair(pet, "equipment", equipment, "used-with")
            add(keeper, "pets", id)
            add(home, "pets", id)
            pets_by_home.setdefault(home.id, []).extend((pet, equipment))

        for home, family in zip(homes, families):
            unit = ([home] if home.id not in lookup else []) + [p for p in family if p.id not in lookup]
            unit += pets_by_home.get(home.id, [])
            spec = SITE_KITS["home"]
            unit.append(make_object(entity, district, f"{home.id}-doormat", f"{home.name} doormat",
                                    spec, home, home, fixed=True))
            for resident in family:
                role = resident.values.get("role", resident.values.get("work", ""))
                inventory = resident.links.get("owns", [])
                missing = 4 - sum(id != "bramble-lead" for id in inventory)
                picks = sorted(EVERYDAY, key=lambda spec: sha256(f"{resident.id}/{spec[0]}".encode()).digest())
                if resident.values["group"] == "child":
                    special = HOBBY[sha256(resident.id.encode()).digest()[0] % len(HOBBY)]
                    picks = [spec for spec in picks if spec[0] != "key ring"]
                else:
                    special = TOOLS.get(role, ("pocket ruler", "rule", "wood", "measure"))
                for spec in [special, *picks][:missing]:
                    unit.append(make_object(entity, district, f"{resident.id}-{slug(spec[0])}",
                                            f"{resident.name.split()[0]}'s {spec[0]}", spec, resident, home, personal=True))
            household_groups.append(unit)

        if initial:
            shed = lookup["alderbank-garden-shed"]
            site_kit = make_object(entity, district, f"{shed.id}-bench-key", "Garden Shed Bench Key",
                                   SITE_KITS["workshop"], shed, shed)
            site_groups.append([site_kit])
            for spot in ("alderbank-notice-board", "bed-three", "tool-window"):
                # The already authored card, tin, and trowel are the items for these spots.
                assert lookup[spot].links["objects"]
            # The tin and trowel are accounted under their personal owners. Give their
            # keepers' workspaces a second item each to keep the district totals even.
            for key in ("bed-three", "tool-window"):
                spot = lookup[key]
                tool = make_object(entity, district, f"{spot.id}-marker", f"{spot.name} marker",
                                   ("marker", "tag", "wood", "mark"), shed, spot)
                site_groups.append([tool])
            # The notice is counted as the Hall's item. The board also keeps a clip.
            board = lookup["alderbank-notice-board"]
            clip = make_object(entity, district, "alderbank-notice-board-clip", "Notice Board Spare Clip",
                               ("clip", "clip", "wood", "clip"), lookup["alderbank-hall"], board)
            site_groups.append([clip])

        unlisted_lanes = [lane for lane in new_lanes if lane.id not in street_added]
        sites = list(chain.from_iterable(site_groups))
        houses_and_cast = [row for group in household_groups for row in group if row.kind in ("building", "person")]
        property_and_pets = [row for group in household_groups for row in group if row.kind not in ("building", "person")]
        if initial:
            # Keep the six already played Alderbank batches in their published order.
            # Stage the remaining cast before their possessions and public scenes.
            boundary = next(i for i, row in enumerate(sites) if row.id == "wren-weigh-house-mill-court") + 1
            ordered = [*initial, *sites[:boundary], *houses_and_cast, *sites[boundary:],
                       *unlisted_lanes, *property_and_pets]
        else:
            ordered = [*lanes, *houses_and_cast, *(row for row in sites if row.kind != "street"),
                       *property_and_pets]
        count = Counter(row.kind for row in ordered)
        expected = {"person": 12, "street": 4, "building": 12, "place": 20, "pet": 8, "object": 88}
        if count != expected:
            raise ValueError(f"{plan.name} has {count}, expected {expected}")
        records.extend(ordered)
    for lanes, following in zip(district_streets, district_streets[1:] + district_streets[:1]):
        pair(lanes[-1], "joins", following[0], "joins")
    duplicates = [id for id, count in Counter(r.id for r in records).items() if count > 1]
    if duplicates:
        raise ValueError(f"Duplicate village IDs: {duplicates}")
    by_id = {record.id: record for record in records}
    for worker_id, site_id in WORKPLACES.items():
        worker, site = by_id[worker_id], by_id[site_id]
        if worker.kind != "person" or site.kind != "building" or site.district != worker.district:
            raise ValueError(f"Invalid local workplace: {worker_id}, {site_id}")
        pair(worker, "works-at", site, "workers")
    return records
