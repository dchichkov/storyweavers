"""Vocabulary and context rules used when expanding the authored village."""

from itertools import product

SEASONS = ("spring", "summer", "autumn", "winter")
PHASES = ("dawn", "morning", "noon", "afternoon", "dusk", "night")


def vocabulary(rows):
    return dict(row.split("=") for row in rows.split())


AXES = {
    "person": vocabulary("""
        hair=brown cut=short eyes=brown skin=tan build=slim height=medium gait=steady
        voice=quiet bearing=easy smile=quick hat=bare coat=light shirt=cotton trousers=denim
        shoes=boots cuffs=down scarf=none gloves=none bag=none glasses=none
        pace=easy posture=up activity=rest company=kin place=home zone=inside
        mood=calm focus=near energy=steady access=ask hand=right grip=firm reach=mid
        skill=sorting role=adult routine=flex sense=sight light=soft sleeve=long pocket=deep
    """),
    "street": vocabulary("""
        surface=tar edge=curb walk=paved verge=grass lane=two slope=low curve=bend
        sight=open sign=blue stripe=white speed=slow traffic=low noise=low use=local
        links=open crossing=flat kerb=low rail=none bench=none drain=grate
        light=soft lamp=off shade=mixed sky=wide glare=low fog=none
        wind=low water=dry grip=firm leaf=few litter=low dust=low
        snow=none ice=none mud=none heat=mild access=open parking=side sound=steps feel=calm
    """),
    "building": vocabulary("""
        wall=brick roof=slate door=wood trim=white glass=clear floor=tile
        levels=one entry=front step=low ramp=none rail=wood yard=small
        plan=open use=home keys=held bench=none window=wide eaves=low sign=none
        access=ask lock=shut staff=none crowd=low noise=low light=soft lamp=off
        shade=mixed wind=low heat=mild damp=low mat=dry roofline=flat drain=clear
        sill=dry porch=small exit=front scent=wood sound=clock bars=none shadecloth=none
    """),
    "place": vocabulary("""
        cover=open ground=paved edge=curb path=firm sign=clear seat=none
        fence=none rail=none post=wood gate=none entry=free exit=free
        width=wide slope=low step=none height=low sight=wide reach=low
        use=rest access=open queue=none crowd=low staff=none sound=low
        light=soft lamp=off shade=short air=still heat=mild dry=yes wind=low
        leaf=few snow=none ice=none mud=none water=none grit=low pollen=low
        scent=grass grip=firm
    """),
    "pet": vocabulary("""
        species=dog coat=short front=black back=tan eyes=brown tail=long
        ears=flop size=small weight=light feet=tan gait=trot sight=keen
        hearing=keen scent=keen voice=bark mood=calm pace=slow focus=kin
        sleep=light food=dry drink=water bowl=steel lead=red collar=blue
        cue=sit trick=wait play=chase toy=ball company=kin handler=known
        place=home zone=inside access=ask risk=bolt care=brush shed=low
        rest=mat temp=mild need=low noise=low
    """),
    "object": vocabulary("""
        form=flat size=small mass=light base=wood trim=gray face=plain back=plain
        hue=tan shine=matte grip=firm edge=round shape=oval mark=none icon=none
        tag=none count=one part=whole state=ready wear=low join=seam
        use=hold fit=hand reach=low move=yes loan=ask care=wipe case=none
        risk=low store=side view=clear cover=partial dust=low damp=low
        scent=wood water=none heat=mild glare=low light=soft dry=yes sound=none
    """),
}


SEASON = {
    "person": {
        "spring": "coat=rain hat=bare shoes=boots sleeve=long",
        "summer": "coat=none hat=cap shoes=shoes shirt=linen sleeve=short",
        "autumn": "coat=wool scarf=knit shoes=boots",
        "winter": "coat=down scarf=wool shoes=boots hat=knit gloves=wool sleeve=long",
    },
    "street": {
        "spring": "water=wet leaf=few fog=thin heat=cool grip=damp",
        "summer": "water=dry shade=short heat=warm dust=high glare=high",
        "autumn": "leaf=many drain=slow heat=cool grip=damp wind=high",
        "winter": "snow=thin ice=patch grip=low heat=cold shade=long",
    },
    "building": {
        "spring": "mat=damp damp=mid drain=fast sill=wet heat=cool",
        "summer": "shade=short heat=warm mat=dry sill=dry",
        "autumn": "mat=leaf drain=slow wind=high heat=cool",
        "winter": "mat=wet sill=frost heat=cool shade=long",
    },
    "place": {
        "spring": "pollen=high mud=low dry=no water=thin heat=cool",
        "summer": "shade=short heat=warm pollen=mid grit=high",
        "autumn": "leaf=many wind=high dry=no heat=cool",
        "winter": "snow=thin ice=patch grip=low heat=cold",
    },
    "pet": {
        "spring": "shed=high care=brush temp=cool",
        "summer": "shed=mid care=water temp=warm",
        "autumn": "shed=high care=wipe temp=cool",
        "winter": "shed=low care=dry temp=cold",
    },
}

DAY = {
    "person": {
        "dawn": "activity=rise light=dim energy=low zone=inside place=home",
        "morning": "activity=travel light=clear energy=high zone=out place=route",
        "noon": "activity=eat light=bright focus=meal energy=steady",
        "afternoon": "activity=task light=clear focus=work energy=steady",
        "dusk": "activity=return light=dim energy=low place=route zone=out",
        "night": "activity=sleep light=dark access=closed posture=rest energy=low",
    },
    "street": {
        "dawn": "light=dim lamp=on noise=low traffic=low sound=birds",
        "morning": "light=clear traffic=mid noise=mid sound=steps",
        "noon": "light=bright shade=short traffic=mid sound=voices",
        "afternoon": "light=clear traffic=high noise=high sound=tires",
        "dusk": "light=dim lamp=on traffic=mid shade=long sound=steps",
        "night": "light=dark lamp=on traffic=low noise=low sound=wind",
    },
    "building": {
        "dawn": "light=dim lamp=on noise=low",
        "morning": "light=clear lamp=off crowd=low",
        "noon": "light=bright lamp=off crowd=mid",
        "afternoon": "light=clear lamp=off noise=mid",
        "dusk": "light=dim lamp=on noise=low",
        "night": "light=dark lamp=off lock=shut crowd=none noise=low",
    },
    "place": {
        "dawn": "light=dim lamp=on crowd=low sound=birds shade=long",
        "morning": "light=clear lamp=off crowd=mid sound=steps",
        "noon": "light=bright lamp=off crowd=high sound=voices",
        "afternoon": "light=clear lamp=off crowd=mid sound=voices",
        "dusk": "light=dim lamp=on crowd=low sound=steps",
        "night": "light=dark lamp=on crowd=none sound=wind",
    },
    "pet": {
        "dawn": "sleep=light need=food pace=slow focus=kin",
        "morning": "sleep=none need=walk pace=fast focus=yard",
        "noon": "sleep=light need=low pace=slow focus=shade",
        "afternoon": "sleep=none need=play pace=fast focus=toy",
        "dusk": "sleep=light need=food pace=slow focus=kin",
        "night": "sleep=deep need=low pace=still focus=rest",
    },
    "object": {
        "dawn": "light=dim glare=low",
        "morning": "light=clear glare=low",
        "noon": "light=bright glare=mid",
        "afternoon": "light=warm glare=mid",
        "dusk": "light=dim glare=none",
        "night": "light=dark glare=none",
    },
}


def patch(row, overrides):
    unknown = overrides.keys() - row.keys()
    if unknown:
        raise ValueError(f"Unknown attributes {sorted(unknown)}")
    return row | overrides


def profiles(kind, base, seasons=None, phases=None):
    """Make explicit a baseline and each season and phase's default observation."""
    baseline = patch(AXES[kind], vocabulary(base))
    if (seasons or {}).keys() - set(SEASONS) or (phases or {}).keys() - set(PHASES):
        raise ValueError("Unknown period override")
    yield ("baseline", "any"), baseline
    for season, phase in product(SEASONS, PHASES):
        row = patch(baseline, vocabulary(SEASON.get(kind, {}).get(season, "")))
        row = patch(row, vocabulary((seasons or {}).get(season, "")))
        row = patch(row, vocabulary(DAY.get(kind, {}).get(phase, "")))
        row = patch(row, vocabulary((phases or {}).get(phase, "")))
        yield (season, phase), row


assert all(len(fields) == 40 for fields in AXES.values())
