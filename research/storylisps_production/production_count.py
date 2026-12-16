"""Count only base stories in the retained StoryWorlds train archive.

From the repo root use PYTHONPATH=. .venv/bin/python research/storylisps_production/production_count.py
"""
from collections import Counter, defaultdict
import hashlib
import json
from pathlib import Path
import tarfile

from compare_volume import fresh_stories, measure, token_lengths

TRAINING = Path("training/storyworld_chat")
ARCHIVE = TRAINING / "data_archives/storyworld_chat_production_20260904_corpus.tar.gz"
TOKENIZER = TRAINING / "tokenizers/storyworld-16k-production/tokenizer.json"
CHECKSUM = "3bf0324ba049e1db5a81e7238b70ee8b44028d164c82729f486e8a3e3ee72b76"


def main():
    digest = hashlib.sha256()
    seen = defaultdict(dict)
    total = Counter()
    with tarfile.open(ARCHIVE, "r|gz") as archive:
        member = next(m for m in archive if m.name.endswith("/train.jsonl"))
        for i, line in enumerate(archive.extractfile(member), 1):
            digest.update(line)
            row = json.loads(line)
            meta = row["metadata"]
            # Same eligibility as training/storyworld_chat/evaluate_export.py.
            if not (meta["task"] == "story" or
                    (meta["task"] == "multiturn" and meta["packed_tasks"][:1] == ["story"])):
                continue
            story = next(m["content"] for m in row["messages"] if m["role"] == "assistant")
            key = hashlib.sha256(story.encode()).digest()
            seen[meta["world"]].setdefault(key, story)
    assert digest.hexdigest() == CHECKSUM and i == 596966
    total.update(rows=i, worlds=len(seen), stories=sum(map(len, seen.values())),
                 distinct_texts=len(set().union(*seen.values())))
    assert (total["worlds"], total["stories"]) == (6505, 531026)
    full, capped = [], []
    kept_lengths = {}
    print("Verified archived train split.", flush=True)
    for j, pool in enumerate(seen.values(), 1):
        texts = list(pool.values())
        lengths = token_lengths(texts)
        total["tokens"] += sum(lengths.values())
        total["first_two_tokens"] += sum(lengths[s] for s in texts[:2])
        total["first_two_stories"] += len(texts[:2])
        total["first_24_stories"] += len(texts[:24])
        early = set(texts[:24])
        for s in fresh_stories(texts, 8):
            full.append(s)
            kept_lengths[s] = lengths[s]
            if s in early:
                capped.append(s)
        if j % 1000 == 0:
            print(j, total["tokens"], len(full), flush=True)
    result = dict(total, sha256=CHECKSUM, tokenizer=str(TOKENIZER),
                  screen_24=measure(capped, kept_lengths), screen_all=measure(full, kept_lengths))
    Path(__file__).with_name("production-count.json").write_text(json.dumps(result, indent=2)+"\n")
    print(result)


if __name__ == "__main__":
    main()
