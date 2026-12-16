"""From the repo root, after volume.py, run
PYTHONPATH=. .venv/bin/python research/storylisps_production/compare_volume.py
Local samples only. No paid calls.
"""
from collections import defaultdict
import ast
import gzip
import hashlib
import json
import lzma
from pathlib import Path
from types import SimpleNamespace
import random

from volume import HERE, QUOTES, RUN, WORDS, compress, prose, tokenizer

AUDIT = Path("storyworlds/batches/production_train_newcriteria_20260908")
PANEL = AUDIT / "retained_comparison/top20_luna100_20260907"
SCENES = Path("training/storyworld_chat/data/storyscenes_100_20260909/sources")
GRAMMAR = Path("grammarworlds/runs/storytelling_rounds_20261120/fresh10/free.jsonl")
RULES = Path("storyrules/examples/ten-stories.jsonl")
CANON = Path("storyworlds/batches/canonical_compression_20260907_v2")


def rows(path):
    with (gzip.open(path, "rt") if path.suffix == ".gz" else path.open()) as f:
        yield from map(json.loads, f)


def pools():
    for label, path, key in [("rules", RULES, "source"), ("grammar", GRAMMAR, "world")]:
        groups = defaultdict(list)
        for row in rows(path):
            groups[row[key]].append(row["text"])
        yield label, groups
    for label, paths in [("references", CANON.glob("*/samples.jsonl")),
                         ("scenes", SCENES.glob("*.jsonl.gz")),
                         ("production_panel", (AUDIT / "pools").glob("*.jsonl"))]:
        yield label, {str(path): [r["story"] for r in rows(path)] for path in sorted(paths)}
    groups = {}
    for item in json.loads((PANEL / "selection.json").read_text()):
        path = Path("storyworlds/batches") / item["file"].split("/storyworlds/batches/")[1]
        stories = {hashlib.sha256(r["story"].encode()).hexdigest(): r["story"] for r in rows(path)}
        groups[item["world"]] = [stories[h] for h in item["selected_story_sha256"]]
    yield "luna_panel", groups
    groups = defaultdict(list)
    for row in rows(RUN / "plays.jsonl.gz"):
        groups[row["world"]].append("\n\n".join(p for _, p in prose(row)))
    yield "village", groups


def token_lengths(stories):
    result = {}
    unique = list(dict.fromkeys(stories))
    for start in range(0, len(unique), 256):
        batch = unique[start:start+256]
        enc = tokenizer.encode_batch_fast(batch, add_special_tokens=False)
        result.update((s, len(e.ids)) for s, e in zip(batch, enc, strict=True))
    return result


def measure(stories, lengths):
    raw, xz = compress([SimpleNamespace(text=s) for s in stories], True)
    return dict(stories=len(stories), distinct=len(set(stories)), tokens=sum(lengths[s] for s in stories),
                jsonl_bytes=raw, xz_bytes=xz, xz_fraction=xz/raw)


def fresh_stories(pool, n):
    # Word windows never span stories. Compare only with previous accepted siblings.
    seen = set()
    for s in pool:
        words = WORDS.findall(s.lower().translate(QUOTES))
        windows = list(zip(*(words[j:] for j in range(n)))) or [tuple(words)]
        if sum(w in seen for w in windows) <= 0.35 * len(windows):
            yield s
            seen.update(windows)


def selection_overlap(groups):
    # The choice order in the reading copy is the order used by volume.select.
    counts = dict(all_windows=0, later_windows=0, reused=0, later_plays=0)
    for pool in groups.values():
        seen = set()
        for i, s in enumerate(pool):
            words = WORDS.findall(s.lower().translate(QUOTES))
            windows = list(zip(*(words[j:] for j in range(8))))
            counts["all_windows"] += len(windows)
            if i:
                counts["later_plays"] += 1
                counts["later_windows"] += len(windows)
                counts["reused"] += sum(w in seen for w in windows)
            seen.update(windows)
    return counts


def selected_groups(groups):
    import re
    chosen = defaultdict(list)
    reading = (RUN / "one-per-ending.txt").read_text()
    for name, n in re.findall(r"^\(([^,]+), [^\n]+, sample (\d+)\)$", reading, re.M):
        chosen[name].append(groups[name][int(n)-1])
    assert len(chosen) == 1728 and sum(map(len, chosen.values())) == 3542
    return chosen


def panel(groups, lengths):
    samples = [pool[:24] for pool in groups.values()]
    result = dict(sources=len(samples), sources_with_24=sum(len(p)==24 for p in samples),
                  draws=sum(map(len,samples)))
    for n in (5, 8, 12):
        kept = [s for p in samples for s in fresh_stories(p, n)]
        result[str(n)] = dict(stories=len(kept), tokens=sum(lengths[s] for s in kept))
        if n == 8:
            result[str(n)].update(measure(kept, lengths))
    return result


def kernels():
    import gen6registry
    import gen7
    random.seed(777)
    wanted = set(random.Random(777).sample(range(100000), 3542))
    samples = defaultdict(list)
    errors = defaultdict(int)
    with Path("TinyStories_kernels/data00.kernels.jsonl").open() as f:
        for i, line in enumerate(f):
            if i not in wanted:
                continue
            row = json.loads(line)
            samples["original"].append(row["story"])
            src = row.get("kernel") or ""
            try:
                ast.parse(src)
                if not src.strip():
                    raise ValueError
            except (SyntaxError, ValueError):
                errors["empty_or_invalid_kernel"] += 1
                continue
            for label, render in [("gen6", gen6registry.generate_story), ("gen7", gen7.generate)]:
                try:
                    s = render(src).strip()
                except Exception as e:
                    errors[label+"_"+type(e).__name__] += 1
                    continue
                if s:
                    samples[label].append(s)
                else:
                    errors[label+"_empty"] += 1
    return dict(errors=dict(errors), **{k:measure(v,token_lengths(v)) for k,v in samples.items()})


def main():
    result = {}
    for name, groups in pools():
        stories = [s for p in groups.values() for s in p]
        lengths = token_lengths(stories)
        if name == "village":
            baseline = json.loads((HERE / "volume-1728.json").read_text())["policies"]
            assert sum(lengths[s] for s in stories) == baseline["first_24"]["tokens"]
            full = {k:baseline["first_24"][old] for k,old in [
                ("stories","plays"), ("tokens","tokens"), ("distinct","exact_texts"),
                ("jsonl_bytes","jsonl_bytes"), ("xz_bytes","shuffled_xz_bytes")]}
            full["xz_fraction"] = full["xz_bytes"]/full["jsonl_bytes"]
            with lzma.open(RUN / "one-per-ending.jsonl.xz", "rt") as f:
                selected = list(map(json.loads, f))
            assert sum(lengths[s] for s in selected) == baseline["endings"]["tokens"]
        else:
            full = measure(stories, lengths)
        counts = panel(groups, lengths)
        result[name] = dict(full=full, screen=counts,
                            dedup_tokens=sum(lengths.values()))
        if name == "village":
            result[name]["selected_overlap"] = selection_overlap(selected_groups(groups))
        if name == "scenes":
            result[name]["deduplicated"] = measure(list(lengths), lengths)
        if name == "rules":
            edited = [r["text"] for r in rows(RULES) if r["changes"]]
            result[name]["edited"] = dict(stories=len(edited), tokens=sum(lengths[s] for s in edited))
        print(name, result[name], flush=True)
        (RUN / "panels.json").write_text(json.dumps(result, indent=2)+"\n")
    result["kernel_draw"] = kernels()
    print(result["kernel_draw"])
    (HERE / "comparison-1728.json").write_text(json.dumps(result, indent=2)+"\n")


if __name__ == "__main__":
    main()
