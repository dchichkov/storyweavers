"""The first two playable blocks, beside Alderbank's meeting hall."""


def next_block(entity):
    district = "alderbank"

    def fact(kind, id, name, base, **data):
        return entity(kind, id, name, district, base, **data)

    return [
        fact("person", "mei-vale", "Mei Vale", "hair=black cut=braid eyes=brown height=short build=small role=child skill=sorting",
             values={"age": 13, "group": "child", "pronouns": "she"},
             links={"home": ["four-wren-lane"], "parent": ["nora-vale"], "grandparent": ["ida-vale"],
                    "sibling": ["kit-vale"], "owns": ["seed-tin"], "visits": ["bed-three"]},
             seasons={"spring": "coat=green", "summer": "hat=canvas", "winter": "gloves=red"},
             phases={"morning": "activity=school place=school zone=inside", "afternoon": "activity=garden place=garden zone=out"}),
        fact("street", "alder-close", "Alder Close", "surface=paved lane=one curve=end sign=green crossing=flat use=garden",
             links={"joins": ["wren-lane"], "buildings": ["six-alder-close", "alderbank-garden-shed"],
                    "places": ["bed-three", "tool-window"]},
             values={"speed-limit": 15, "surface": "paved"}),
        fact("building", "six-alder-close", "6 Alder Close", "wall=stone trim=blue roof=tile yard=wide entry=side",
             values={"number": 6, "address": "6 Alder Close", "use": "home", "access": "family", "approach": "front-path"},
             links={"street": ["alder-close"], "residents": ["salim-dari", "mina-dari"]}),
        fact("person", "salim-dari", "Salim Dari", "hair=black cut=crop skin=brown build=broad voice=warm role=parent skill=repair",
             values={"age": 44, "group": "working", "pronouns": "he", "work": "carpenter"},
             links={"home": ["six-alder-close"], "child": ["mina-dari"], "owns": ["shed-trowel"],
                    "visits": ["alderbank-garden-shed"]},
             seasons={"spring": "coat=oilskin", "winter": "hat=green"},
             phases={"morning": "activity=repair place=shed zone=inside", "afternoon": "activity=garden place=garden zone=out"}),
        fact("person", "mina-dari", "Mina Dari", "hair=black cut=bob skin=brown height=short build=small role=child skill=drawing",
             values={"age": 7, "group": "child", "pronouns": "she"},
             links={"home": ["six-alder-close"], "parent": ["salim-dari"], "visits": ["bed-three"]},
             seasons={"spring": "coat=pink", "summer": "hat=yellow", "winter": "scarf=green"},
             phases={"morning": "activity=school place=school zone=inside", "dusk": "activity=draw place=home zone=inside"}),
        fact("building", "alderbank-garden-shed", "Alderbank Garden Shed", "wall=wood roof=tin yard=wide use=shed keys=shared",
             values={"number": 12, "address": "12 Alder Close", "use": "shed", "access": "staff"},
             links={"street": ["alder-close"], "places": ["tool-window", "bed-three"], "objects": ["shed-trowel"],
                    "stewards": ["salim-dari"]},
             permits={"unlock": ["salim-dari"], "manage": ["salim-dari"]}),
        fact("place", "bed-three", "Garden Bed Three", "cover=open ground=soil path=gravel use=garden edge=wood",
             values={"access": "public", "use": "garden", "bed": 3, "setting": "outside"},
             links={"street": ["alder-close"], "building": ["alderbank-garden-shed"], "objects": ["seed-tin"]},
             slots={"dry-ledge": {"cover": "full", "access": "public"}, "bench-side": {"cover": "none", "access": "public"}}),
        fact("place", "tool-window", "Garden Tool Window", "cover=full ground=tile rail=wood use=loan access=ask",
             values={"access": "public", "use": "loan", "setting": "outside"},
             links={"street": ["alder-close"], "building": ["alderbank-garden-shed"], "objects": ["shed-trowel"]},
             slots={"rack": {"cover": "full", "access": "keeper"}, "counter": {"cover": "full", "access": "public"}}),
        fact("object", "seed-tin", "Mei's Seed Tin", "base=tin hue=green form=box shape=round mark=paint use=sow fit=hand state=shut",
             values={"portable": True, "slot": "dry-ledge", "contents": "radish", "count": 12},
             links={"owner": ["mei-vale"], "kept-at": ["bed-three"]},
             permits={"open": ["mei-vale"], "shift": ["mei-vale", "mina-dari"]},
             seasons={"spring": "state=full", "summer": "state=low", "autumn": "state=full", "winter": "state=shut"}),
        fact("object", "shed-trowel", "Salim's Trowel", "base=steel hue=silver form=scoop grip=wood use=dig state=clean size=small",
             values={"portable": True, "slot": "rack", "state": "ready"},
             links={"owner": ["salim-dari"], "kept-at": ["tool-window"]},
             permits={"lend": ["salim-dari"], "take": ["salim-dari"], "borrow": ["mei-vale"], "return": ["salim-dari", "mei-vale"]},
             seasons={"spring": "damp=high", "summer": "damp=low", "autumn": "damp=mid", "winter": "damp=low"}),
    ]
