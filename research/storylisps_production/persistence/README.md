# What survived the walk home? · December 15, 2026

[Short scenes](scenes.txt) · [Twelve chapters](wheel-walk.txt) · [Seven agent-written branches in context](agents/paired-scenes.txt) · [Prompts and revisions](agents/PROMPTS.md) · [How to save and resume](../../../storylisps/village/README.md#persistent-sampling)

For the completed map, see [the 1,728-connection campaign](CAMPAIGN.md) and [sampled passages](walk-scenes.txt). The measurements below describe the earlier prototype.

## Two trips around the village

[Counts from both walks](comparison.json) cover two circuits of 1,728 stories at seed 27 for each policy. We require each world exactly once per circuit and compare every answer about the previous stop with its original answer. In the persistent walk we also check each recalled first-circuit solution against the transcript.

| Result | Fresh circuit | Persistent circuit |
|---|---:|---:|
| Second visits with a different ending ID | 803 | 1,727 |
| Earlier solutions recalled on return | No history | 1,728 of 1,728 |
| Previous-stop answers verified within circuits | 3,454 | 3,454 |
| Local catalog loans returned across both circuits | 35 | 34 |
| Words in second-circuit prose | 1,553,454 | 1,537,330 |
| Words in paragraphs absent from circuit one | 306,636 | 529,821 |
| Share in previously unseen paragraphs | 19.74% | 34.46% |

The persistent walk included 3,408 arrivals with an earlier encounter and 312 queries about an object seen in a different story. Five decisions used authored witness memories. Most of the village still has no authored response to a remembered event.

A changed ending ID can reflect a different solution, or the absence of an earlier imported gift. The paragraph test counts words on the second circuit whose whole paragraph never occurred on the first. We normalize case, spacing and apostrophes, excluding questions and travel. A new sentence can make an entire paragraph count. This is a measure of text reuse, not a claim that the story has a new plot.

Persistence changes several things at once. Most of the extra text comes from asking for a less visited ending, using existing branches. Delivered gifts are retired and legacy item tours run in the first circuit. The persistent sampler starts a new random stream for each circuit. This is one comparison of two policies. It does not isolate how much text was gained from the new dialogue alone.

Both initial runs stopped when borrowed shop equipment appeared twice. The visitor had carried a marker or brush away from the scene of a short loan. The continuous sampler now gives local catalog loans back to the present owner or site manager before departure. A later collision involved two different pencils. The sampler now answers the parser's clarification using the exact item ID of the uniquely matching planned beat. An ambiguous choice without such evidence still fails.

## A loan, two endings and a return

[Twenty four-world walks](visits.json), seeds 0–19, ran for three circuits each. In every walk Oona received the blue wheel, lent it and got it back once. Twelve loans crossed a circuit boundary. The shop reopened nine times while the wheel was out. In every walk the shop eventually used the returned wheel. All 56 passages while the loan was open carried the original object key exactly once. No passage after its return carried the wheel.

A separate two-story test used the same twenty seeds. After a dry boat journey Tara let Eli draw the next journey nine times. After a turn on water she allowed him one move eleven times. A [fixed-seed test](../../../storylisps/village/test_continuity.hy) changes only the earlier record and checks that the later choice changes. A separate 3 + 1 + 8 chapter save and resume produced the same JSONL bytes as an uninterrupted twelve-chapter run.

## Where more memories might fit

The [census](census.json) covers 3,542 ordinary endings. A common resident is present at the conclusion of both stories on every ordinary path in 49,488 unordered pairs, covering 1,677 stories. The stricter [owner and object list](common-items.tsv) has 122 pairs across 199 stories and 95 recurring props. A looser test counting any position produced 163 pairs. The stricter test requires the visitor to see the item or hold it, or see its holder. These are opportunities for review. They do not establish what anyone heard earlier.

The [batch driver](../../../storylisps/village/RELAYS.md#persistent-connections-written-by-terra) kept 106 assignments after selecting directions, avoiding conflicts and checking choice menus. Three agents made seven conditional scenes. One of three first drafts passed, then all three revisions. The final [rules](../../../storylisps/village/memories/) include editorial changes. The [ten-job Flex pilot](flex-10/README.md) used one prefix write and nine reads. All ten are staged after one local correction. The [connection master plan](../../../storylisps/village/CONNECTIONS.md) expands the search to recurring residents, public entrances and three-story reports.

## What still resets

Each visit has its own puzzle and local placements. Earlier observations can be queried. They do not teleport an old prop into a new room. The wheel is the first durable physical loan. An arbitrary object in the pack is not guaranteed to survive into a later circuit. Most encounters affect the visitor's recorded knowledge. Only explicit rules give a character a new line or change a decision on the basis of an earlier story.

## Reproduce offline

Run from the repository root. The census uses the ordinary ending cards produced by [relay_pilot.py](../relay_pilot.py). The long run memoizes read-only village fact files in the benchmark process. Compressed raw logs stay in `storylisps/.samples/village/continuity/`.

```sh
D=research/storylisps_production/persistence
PYTHONPATH=. hy "$D/census.hy" < storylisps/.samples/village/relay-test/cards.jsonl
PYTHONPATH=. hy "$D/visits.hy"
PYTHONPATH=. hy "$D/run.hy"
.venv/bin/python "$D/compare.py"
.venv/bin/python -m storylisps.village.relay_batch --memory pilots
hy -m unittest storylisps.village.test_continuity storylisps.village.test_edition storylisps.village.test_relay
.venv/bin/python -m unittest storylisps.village.test_memory_batch storylisps.village.test_relay_batch storylisps.village.test_api_batch
```
