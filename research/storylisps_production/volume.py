"""Replay the 1,728-world volume experiment offline from the repository root.

D=storylisps/.samples/village/volume-1728
mkdir -p "$D"
hy -m storylisps.village.edition --solo --sample 24 --seed 27 --jsonl | gzip -1 > "$D/plays.jsonl.gz"
PYTHONPATH=. hy research/storylisps_production/branches.hy > "$D/branches.jsonl"
PYTHONPATH=. .venv/bin/python research/storylisps_production/volume.py
"""
from collections import Counter, defaultdict
from dataclasses import dataclass
from functools import cache
import gzip
import json
import lzma
from pathlib import Path
import random
import re

from tokenizers import Tokenizer
from storyworlds.dataset_score import DICTIONARY_BYTES, compression_retention, encode_story

RUN = Path("storylisps/.samples/village/volume-1728")
HERE = Path(__file__).parent
TOKENIZER = "training/storyworld_chat/tokenizers/storyworld-16k-production/tokenizer.json"
tokenizer = Tokenizer.from_file(TOKENIZER)
WORDS = re.compile(r"[^\W\d_]+(?:'[^\W\d_]+)*")
QUOTES = str.maketrans({'’': "'", '‘': "'", '“': '"', '”': '"'})
STATUS = ("you are at ", "you are in ", "you are on ", "you can go to ",
          "here you can see ", "you can see ", "you're carrying ", "you are carrying ",
          "you're wearing ", "you are wearing ", "you have nothing", "your pack ",
          "the story is complete.")
GENERIC = {"look", "look around", "inventory", "inv", "i"}


def prose(row):
    """Match prose-1728.json, preserving typography in the sampled narratives."""
    excluded = {q["turn"] for q in row["questions"]}
    replies = [t["reply"] for i, t in enumerate(row["turns"], 1)
               if i not in excluded and t["command"].lower().rstrip(".!?") not in GENERIC]
    for text in [row["opening"], *replies]:
        for p in text.splitlines():
            key = " ".join(p.translate(QUOTES).lower().split())
            if key and not key.startswith(STATUS):
                yield key, p.strip()


def tokens(text):
    return len(tokenizer.encode(text, add_special_tokens=False).ids)


@cache
def paragraph_tokens(text):
    return tokens(text)


@dataclass
class Play:
    world: str
    sample: int
    ending: str
    events: tuple
    choices: tuple
    effects: tuple
    paragraphs: tuple
    text: str
    length: int
    token_mass: int


def read():
    branches = {x["world"]: x for x in map(json.loads, (RUN / "branches.jsonl").open())}
    assert len(branches) == 1728
    groups = defaultdict(list)
    ids, sizes, words = {}, {}, {}
    with gzip.open(RUN / "plays.jsonl.gz", "rt") as source:
        for row in map(json.loads, source):
            w, i = row["world"], row["sample"]
            b = branches[w]
            assert i == len(groups[w]) + 1 and row["seed"] == 27
            assert row["ending"] == b["outcomes"][row["plot_resolution"]][0]
            events = tuple(sorted(row["story_events"]))
            choices = tuple(sorted(set(events).intersection(b["choices"])))
            effects = tuple(sorted(set(events).intersection(b["effects"])))
            keys, lines = zip(*prose(row))
            indices = []
            for key, p in zip(keys, lines):
                if key not in ids:
                    ix = ids[key] = len(ids)
                    sizes[ix] = paragraph_tokens(p)
                    words[ix] = len(WORDS.findall(key))
                indices.append(ids[key])
            text = "\n\n".join(lines)
            mass = sum(map(paragraph_tokens, lines))
            length = mass + (len(lines) - 1) * tokens("\n\n")
            # Paragraph boundaries cannot merge in this tokenizer. Check one in every world.
            if i == 1:
                assert length == tokens(text)
            groups[w].append(Play(w, i, row["ending"], events, choices, effects,
                                  tuple(indices), text, length, mass))
    assert groups.keys() == branches.keys() and all(len(g) == 24 for g in groups.values())
    baseline = json.loads((HERE / "prose-1728.json").read_text())
    old = baseline["exact_deduplicated_prose_24"]
    assert (len(ids), sum(words.values())) == (old["paragraphs"], old["words"])
    return groups, sizes, words


def select(group, sizes, threshold):
    """One intact play per ending, then maximize the fresh token fraction per extra play."""
    seen, endings = set(), set()
    remaining = group.copy()
    while remaining:
        def rank(p):
            fresh = sum(sizes[i] for i in set(p.paragraphs) - seen)
            return p.ending not in endings, fresh / p.token_mass, fresh, -p.sample
        p = max(remaining, key=rank)
        unseen, ratio, *_ = rank(p)
        if not unseen and (threshold is None or ratio < threshold):
            break
        yield p
        endings.add(p.ending)
        seen.update(p.paragraphs)
        remaining.remove(p)


def compress(plays, shuffle):
    # Same string order, UTF-8 framing and XZ settings as storyworlds/compression_review.py.
    stories = [p.text for p in plays]
    if shuffle:
        stories.sort()
        random.Random(0).shuffle(stories)
    encoder = lzma.LZMACompressor(format=lzma.FORMAT_XZ, filters=[
        dict(id=lzma.FILTER_LZMA2, preset=6, dict_size=DICTIONARY_BYTES)])
    raw = packed = 0
    for story in stories:
        line = encode_story(story)
        raw += len(line)
        packed += len(encoder.compress(line))
    return raw, packed + len(encoder.flush())


def describe(plays, sizes, words):
    counts = Counter(i for p in plays for i in p.paragraphs)
    mass = sum(p.token_mass for p in plays)
    unique = sum(sizes[i] for i in counts)
    result = dict(plays=len(plays), exact_texts=len({p.text for p in plays}),
                  tokens=sum(p.length for p in plays), words=sum(words[i]*n for i,n in counts.items()),
                  paragraphs=len(counts), distinct_paragraph_tokens=unique,
                  distinct_paragraph_words=sum(words[i] for i in counts),
                  repeat_fraction=1-unique/mass, pool_coverage=unique/sum(sizes.values()))
    result["ending"] = len({(p.world, p.ending) for p in plays})
    for name in ("choices", "effects", "events"):
        result[name] = len({(p.world, p.ending, getattr(p, name)) for p in plays})
    return result


def save_selection(plays):
    """Keep a local reading copy and a shuffled XZ stream with the exact benchmark framing."""
    titles = json.loads((HERE / "audit-1728.json").read_text())["worlds"]
    with (RUN / "one-per-ending.txt").open("w", encoding="utf-8") as f:
        for p in plays:
            print(titles[p.world]["title"], f"({p.world}, {p.ending}, sample {p.sample})",
                  "", p.text, "", "", sep="\n", file=f)
    stories = sorted(p.text for p in plays)
    random.Random(0).shuffle(stories)
    filters = [dict(id=lzma.FILTER_LZMA2, preset=6, dict_size=DICTIONARY_BYTES)]
    with lzma.open(RUN / "one-per-ending.jsonl.xz", "wb", filters=filters) as f:
        for story in stories:
            f.write(encode_story(story))


def main():
    groups, sizes, words = read()
    report = {"tokenizer": TOKENIZER, "seed": 27, "worlds": len(groups), "policies": {}}
    policies = {f"first_{n}": [p for g in groups.values() for p in g[:n]]
                for n in (1, 2, 4, 8, 10, 24)}
    for label, threshold in [("endings", None), ("fresh_35", .35), ("fresh_20", .20)]:
        policies[label] = [p for g in groups.values() for p in select(g, sizes, threshold)]
    save_selection(policies["endings"])
    for label, plays in policies.items():
        result = report["policies"][label] = describe(plays, sizes, words)
        print(label, result, flush=True)
    assert report["policies"]["first_24"]["events"] == 27843
    (RUN / "counts.json").write_text(json.dumps(report, indent=2) + "\n")
    for label in ("first_1", "endings", "fresh_35", "fresh_20", "first_2", "first_4", "first_8", "first_24"):
        result = report["policies"][label]
        plays = policies[label]
        raw, grouped = compress(plays, False)
        _, shuffled = compress(plays, True)
        result.update(jsonl_bytes=raw, grouped_xz_bytes=grouped, shuffled_xz_bytes=shuffled)
        if label in {"first_1", "endings", "fresh_35", "fresh_20"}:
            result["dedup_lzma2"] = compression_retention(list({p.text for p in plays}))
        print(label, raw, grouped, shuffled, result.get("dedup_lzma2"), flush=True)
        (RUN / "progress.json").write_text(json.dumps(report, indent=2) + "\n")
    (HERE / "volume-1728.json").write_text(json.dumps(report, indent=2) + "\n")


if __name__ == "__main__":
    main()
