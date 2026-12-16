# How many stories, and how much new wording?

2026-12-15 · The old Storyworlds training set has the largest volume by far. The village gets **about five times as many tokens per story** in the one-per-ending selection. Its strongest property is the length of the first telling. The seven hand-written Storyworlds generators produce more variations with fresh wording per source.

## What exists today

The [production recount](production-count.json) and [cross-generator measurements](comparison-1728.json) use the same 16K production tokenizer with no chat wrappers, prompts, special tokens or Q&A. Count each exact text once in the table. “Source” means a generator, playable world or source story. The sizes are observations of particular runs. They depend on how many sources were authored and how heavily each was sampled.

| Run | Sources | Distinct texts | Story tokens | Tokens per text |
|---|---:|---:|---:|---:|
| [Storyworlds retained training split](../../storyworlds/batches/production_train_newcriteria_20260908.report.md) | 6,505 | 531,026 | 130,794,772 | 246 |
| [Storylisps, 24 plays per world](volume-1728.md) | 1,728 | 39,440 | 47,766,850 | 1,211 |
| Storylisps, one complete play per ending | 1,728 | 3,542 | 4,334,125 | 1,224 |
| [Storyscenes candidate export, both splits](../../training/storyworld_chat/data/storyscenes_100_20260909/REPORT.md) | 100 | 8,014 | 4,010,846 | 500 |
| [Seven reference Storyworlds including Puddles and Pirates](../../storyworlds/batches/canonical_compression_20260907.report.md) | 7 | 6,596 | 1,894,341 | 287 |
| [Storyworlds, Luna top-20 reference panel](../../storyworlds/batches/production_train_newcriteria_20260908.report.md#equal-size-comparison) | 50 | 5,000 | 1,457,371 | 291 |
| [Grammarworlds, revision 10 fresh free samples](../../grammarworlds/runs/storytelling_rounds_20261120/REPORT.md) | 3 | 179 | 55,539 | 310 |
| [Storyrules, ten originals plus 32 edits](../../storyrules/examples/ten-stories.jsonl) | 10 | 42 | 46,006 | 1,095 |

The Storylisps rows overlap. The 41,472 unfiltered runs yielded 49,708,192 tokens, including exact copies. The 32 edited Storyrules outputs alone contain 35,044 tokens. Storyscenes combines the candidate training and development splits for accounting only. The old training archive checksum matches the [retained split](../../training/storyworld_chat/README.md). Packing and Q&A help explain why the earlier training total is 410 million tokens.

**Similar size, different repetition.** The 8,014 distinct Storyscenes texts went from 17.82 MB to 0.41 MB in XZ. The 3,542 Storylisps selections went from 17.38 MB to 2.70 MB. This uses the [same shuffled LZMA2 settings](volume-1728.md) on story text. There are many more source worlds in the village and far fewer draws per world. Both differences affect compression.

## A common limit on repeats

I tried a strict rule for measuring each extra telling. Take up to 24 outputs per source in saved order. Keep the first and accept each subsequent text only if at most 35% of its consecutive eight-word stretches appeared in earlier accepted texts from that source. Fold case and curly quotes, and ignore punctuation except apostrophes within words. The screen keeps complete stories. It ignores reuse between sources, rewards some cosmetic substitutions, and can reject an important change confined to a single sentence.

| Run | Considered | Kept | Kept tokens | Kept per source | Tokens per source |
|---|---:|---:|---:|---:|---:|
| Reference Storyworlds | 168 | 60 | 15,677 | 8.57 | 2,240 |
| Luna panel | 1,200 | 239 | 67,920 | 4.78 | 1,358 |
| Storylisps | 41,472 | 1,788 | 2,139,320 | 1.03 | 1,238 |
| Storyscenes | 2,400 | 248 | 116,756 | 2.48 | 1,168 |
| Storyrules including originals | 42 | 10 | 10,962 | 1.00 | 1,096 |
| Grammarworlds | 72 | 8 | 2,351 | 2.67 | 784 |
| Production Storyworlds | 144,155 | 12,083 | 2,894,464 | 1.86 | 445 |

Going through **all 531,026** production stories raises the accepted pool to 12,570 stories and 3,018,486 tokens. Across the first 24 per source, the village supplies 2.78 times the accepted tokens per source of production Storyworlds. The newer Luna panel is much closer. Its 50 worlds were preselected for verification and at least 100 distinct texts. Old production and Luna archive inputs were already deduplicated. The reference sample contains only seven generators. These are descriptive comparisons with different selection histories.

The earlier village recommendation allows moderate repetition **across the whole collection**. In its 3,542 plays, 29.9% of all eight-word stretches had appeared earlier within the world. Among the 1,814 subsequent plays alone, 66.2% repeated. That explains how the stricter per-play rule can keep only 1,788 stories. The 4.33M selection covers all endings. For a low-repetition corpus I'd use the 2.14M selection. Neither is a count of unique plots.

The screen is sensitive to phrase length. Five-word and twelve-word versions keep 1,774 and 1,806 village plays, respectively. In a separate archived 100-world production panel the counts are 131 and 340. The [older semantic audit](../../storyworlds/batches/production_train_newcriteria_20260908.report.md) found just one plot group in 65 of 97 rated production worlds. The [village spot check](ending-check-1728.md) found substantially different outcomes in 14 of 24 pairs. Those evaluations used different methods and cannot be ranked as equivalent scores.

## Reconstructing existing stories

I also took 3,542 random records from the 100,000-row TinyStories data00 shard, seed 777. The originals had 681,345 tokens. Of the inputs, 672 had an empty or syntactically invalid kernel. Each renderer returned three further empty results. Gen6 produced 2,867 nonempty reconstructions with 250,490 tokens. Gen7 produced 2,867 with 159,108 tokens. This tests text yield for one pass over the same inputs. It gives no credit for alternate phrasings and checks neither narrative quality nor fidelity.

## Reproduction

Use the saved outputs listed above and the [village sampling instructions](volume.py). Run the following from the repository root. The production step streams the local archive and verifies the original training checksum. Neither step calls a model.

```sh
PYTHONPATH=. .venv/bin/python research/storylisps_production/compare_volume.py
PYTHONPATH=. .venv/bin/python research/storylisps_production/production_count.py
```

[Comparison code](compare_volume.py) · [Archive recount](production_count.py) · [Results](comparison-1728.json) · [Full production totals](production-count.json)
