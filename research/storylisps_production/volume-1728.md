# How much prose does the village buy us?

2026-12-15 · **Budget 4.33 million tokens for the current village** if about 31% repeated prose is acceptable. That gives one complete play per standard ending and covers 97.3% of the distinct paragraph tokens in the sample. Taking eight ordinary plays per world reaches 97.7% coverage at nearly four times the length. The sampler is very good at finding eight ways to have the same afternoon.

## Story text and compression

| Selection | Plays | Tokens | Endings | Repeated | Covered | Raw MB | XZ grouped MB | XZ shuffled MB | Shuffled XZ / raw |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| One per world | 1,728 | 2,076,624 | 1,728 | 0.0% | 67.3% | 8.30 | 1.86 | 1.89 | 22.73% |
| Two per world | 3,456 | 4,148,019 | 2,587 | 39.7% | 81.0% | 16.58 | 2.30 | 2.30 | 13.85% |
| Selected by ending | 3,542 | 4,334,125 | 3,542 | 30.7% | 97.3% | 17.38 | 2.69 | 2.70 | 15.56% |
| Four per world | 6,912 | 8,298,779 | 3,266 | 65.7% | 92.3% | 33.18 | 2.73 | 2.71 | 8.18% |
| Eight per world | 13,824 | 16,576,224 | 3,521 | 81.8% | 97.7% | 66.28 | 3.12 | 3.10 | 4.68% |
| All 24 per world | 41,472 | 49,708,192 | 3,542 | 93.8% | 100.0% | 198.77 | 3.92 | 4.36 | 2.19% |

The [measurement script](volume.py) uses the [16K training tokenizer](../../training/storyworld_chat/tokenizers/storyworld-16k-production/tokenizer.json) without chat wrappers or special tokens. It keeps openings, dialogue and story replies, separated by blank lines. It omits player commands, recorded Q&A, inventory, look commands and standard room status lines. All runs use seed 27, the 1,728 standard solo episodes and 24 plays each. Cross-world tours, dedicated handoffs and newly generated rules are outside this estimate.

“Repeated” is the fraction of prose tokens after the first occurrence of each paragraph, folding case, whitespace and curly quotes. “Covered” measures the union of paragraphs in a selection by token weight against the full sample. Both exclude paragraph separators. Distinct paragraphs contain 3,006,677 tokens or 2,337,677 words, matching the [earlier word count](prose-1728.json). Small edits can still pass this test. Deduplicating whole stories leaves 39,440 different strings among the 41,472 plays.

The selected row keeps complete plays. Within each world, prefer unseen endings, then the highest fraction of unseen paragraph tokens, then the largest absolute gain, then the earliest sample. A further 35% freshness requirement on additional plays admits zero. Lowering it to 20% admits 48, adding 39,886 total tokens for 9,101 more distinct paragraph tokens. A random pair per world uses almost the same budget as the selection and misses 955 endings.

The [older compression review](../../storyworlds/batches/canonical_compression_20260907.report.md) packs one UTF-8 JSON string per line with XZ, LZMA2 preset 6, a 64 MiB dictionary, and sorted stories shuffled with seed 0. Grouping each world's plays together keeps related copies close even when the full corpus exceeds the dictionary. MB here means a million bytes.

The [other historical metric](../../storyworlds/dataset_score.py) divides the pooled raw LZMA2 size by the sum of individually compressed sizes after exact story deduplication. One play per world retains 57.0%, and the selected plays retain 39.2% (2.70 MB pooled against 6.89 MB independent). No model quality filter was applied. These fractions measure reuse of bytes. They cannot be multiplied into token counts to estimate the amount of learning.

## Plot variety

The [older judge](../../storyworlds/batches/canonical_set_quality_20260907.report.md) grouped ten samples per generator by problem and resolution, ignoring cosmetic changes. Here the first ten plays average **8.02** unordered event sets including the ending, **2.29** when restricted to mutually exclusive actions or actions with declared item placements, and **2.04** endings per world. Across all 24 plays those totals are 27,843, 4,178 and 3,542 respectively. The [branch export](branches.hy) counts action IDs with these properties, so an optional placement can count even when the final result is unchanged. Every count includes the world and ending. Similar plots across different worlds still count separately.

In a [manual check of 24 random worlds](ending-check-1728.md), 14 pairs changed the outcome, eight changed the method or presentation, and two mainly swapped a prop or location. I would think in terms of a few thousand local resolutions. The 27,843 figure counts many different detours on the way to them. No paid judge ran, so there is no directly comparable 0–9 score.

[Full measurements](volume-1728.json) · [Sampling and reproduction instructions](volume.py)
