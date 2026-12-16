# Ten village memories on Terra Flex · 2026-12-15

Ten drafts cost an estimated **$0.06881**. Nine replayed on arrival. The [Juniper reply](juniper-original.txt) omitted the decision ID on its second branch. I inserted `"choose-around"` after `"finish-around"` in a separate local revision, leaving the prose untouched. All [ten candidates](drafts/) now pass the witness, decision and outcome checks on both source endings. All ten are staged for review. No publication or paid repair took place.

## What the reader gets

[Read all twenty scenes](scenes.txt) between their actual neighboring paragraphs. The earlier line is the game's summary of the prior outcome. Only the memory line is new.

* **Keep Pip.** If Pip went round the crate and sniffed the still ball, Lee suggests a short roll. If the crate moved instead, Iona recalls Pip beside her and Lee says “We didn't need to roll it then.” The ball goes in the box. One small observation gives the two decisions different reasons.
* **Rework Aled.** The covered word and the separate notes are real. Neither makes a very good reason to trace one size of shadow. “Here you can have a larger outline without joining anything” is doing a lot of work.
* **Watch the stage directions.** The [prompt](../../../../storylisps/village/memory_brief.txt) asked for different openings and deferred the decision to the existing speaker. No scene opens with “X remembers”. Sixteen of twenty use *look*, *looks* or *looked*. Twelve contain *looks*. For another round, ask for a consequence that makes one option more attractive, and ask the writer to cut the last glance if the next paragraph already shows the response.

There are 804 new whitespace-separated words across both alternatives, 34–46 per scene. Joining each pair with a blank line and encoding separately without special tokens gives 1,121 [training tokens](../../../../training/storyworld_chat/tokenizers/storyworld-16k-production/tokenizer.json). Only one branch plays per activation. The publication vocabulary check would add one form, *shadow's*, taking the current stories, live relays and memories from 5,905 to 5,906.

## What actually changes

The [offline experiment](experiment.hy) loads the candidates in memory and disables gift routes in both conditions. Run from the repository root with `PYTHONPATH=. hy research/storylisps_production/persistence/flex-10/experiment.hy`.

* [Matched walks](pairs.jsonl) used seeds 0–19 for each of the ten pairs, starting at the earlier story. All 200 source chapters were identical across conditions. Every memory appeared once at the intended decision and led to the specified ending. **113 of 200** endings differed from the ordinary sampler. In the other 87 it would have picked that ending anyway. Both branches appeared for every pair.
* [Free order](visits.jsonl) used seeds 0–9, two circuits of the twenty worlds each, with all ten rules together. Memories fired on **47 of 100** target visits in the first circuit and **76 of 100** in the second. Of the latter, 24 drew on the previous circuit. Across both circuits, 93 of 123 recalls had intervening chapters. Clove's brush survived 31 intervening chapters in seed 6.

This deliberately dense map tests persistence. It cannot estimate how often a random chapter in the full village will contain a memory. The 200 paired walks reuse the same ten stories and seeds, so 56.5% is descriptive for this sample.

## API estimate

The first ten pending assignments ran with `relay_batch --memory send --limit 10 --concurrency 3 --budget-usd 1`, gpt-6.1-terra, medium reasoning, Flex. [API counters](usage.json) cover 49.95 seconds from first dispatch to last response. One 7,724-token prefix write and nine full reads. All ten calls completed on Flex.

| Billing category | Tokens | USD per million | Estimated USD |
|---|---:|---:|---:|
| Ordinary input | 102,760 | 0.50 | 0.0513800 |
| 30-minute write | 7,724 | 0.625 | 0.0048275 |
| Cached read | 69,516 | 0.025 | 0.0017379 |
| Output including 2,657 reasoning tokens | 4,345 | 2.50 | 0.0108625 |
| Total | | | 0.0688079 |

[Flex pricing](https://developers.openai.com/api/docs/pricing.md) applied to reported usage, before any invoice adjustments. Input totals include the reads and write. The remaining payloads average 39,303 bytes versus 40,164 in this pilot. These are the first ten eligible jobs in queue order, all with two endings.

| Scope | Same cost per draft | With 20% extra calls |
|---|---:|---:|
| 93 still unwritten | $0.64 | $0.77 |
| All 103 API assignments including this run | $0.71 | $0.85 |
| Hypothetical 1,728 comparable assignments | $11.89 | $14.27 |

The allowance assumes the same average price for revisions. Longer repairs, cold caches and editorial work can change the cost. Three earlier subagent examples plus these 103 API assignments exhaust the current 106 eligible pairs. Reaching 1,728 would require more compatible pairs or a different selection rule. The earlier [gift relay pilot](../../relay-flex-10/README.md) is a separate budget and mechanism.
