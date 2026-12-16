# Ten Terra Flex connections · December 15, 2026

[Read just the ten pairs of scenes](scenes.txt) · [Read the eleven chapters](walk.txt) · [Inspect the unedited Hy](drafts/) · [Check the token counts and replay results](usage.json)

We took assignments 6–15 in the [planned cycle](../../../storylisps/village/relay-plan.tsv), immediately after the five agent pilots. Terra medium wrote each pair independently on Flex, with three simultaneous requests after the first completion and a shared 30-minute prefix. Four capacity refusals retried successfully. Ten completed in 124 seconds including backoff. All ten are staged for review. The five existing live connections are unchanged.

## Reading the sequence

The best moments give the visitor something to do that the reader can follow. The weakest explain a lesson twice. Eight pickups contain “You accept” and nine deliveries contain “you take out”. The brief requires packing and demonstrating the gift, but the runtime already tracks both. There is room to vary the language.

| Pair | Reading notes |
|---|---|
| 1 · paddle | The soft thud makes the pause audible. It repeats the felt side of a sound block two connections earlier in the pilot. The preceding scene has Sam return the pump to Ewan. Show the next turn beginning. |
| 2 · bead bar | The striped bead makes it clear why a failed second push needn't cancel the first. Kit asks about Ewan by name before the visitor introduces him. |
| 3 · door and hand | One person can see the door or the raised hand. Flipping the disc gives Pio a convincing reason to wait for an answer. |
| 4 · minute gauge | The strongest pair. A folding tab shows how eight minutes of work fit into seven. Oded loses a bet and has to improvise a greeting. |
| 5 · band | Turning the words inward gives Rami a secret. The scene ends with a plan. We never see Fia's reaction. |
| 6 · water slider | The two water levels are specific to Fia's story. Tom has just seen a single carry and return, so his sudden confusion about two trips feels forced. |
| 7 · yarn loop | Ava appears in both stories. Beth's silent roof gesture turns the loan rule into a game with a part for her. |
| 8 · second slider | Revealing KIOSK OR CORNER makes the lost choice legible. The mechanism repeats after just one intervening story. |
| 9 · witness disc | TRAY/STAY and STREET/SEAT make a good word game. The signed disc simplifies “Tray or bag?” to “TRAY”. Keep the full choice on the reverse. |
| 10 · cart clacker | “And let me finish next time” lands well. In the offer Deniz says they misheard “seat” again. In the original scene Pio misheard it and Deniz heard “street”. |

The ten drafts add 15 word forms, taking the combined dictionary from 5,903 to 5,918 if accepted. There would be 82 forms left under the 6,000 ceiling. Before scaling, give each writer the previous props and phrases to avoid, let dialogue do more of the work of accepting and using gifts, and check who knew what against the original dialogue. Three consecutive titles end in “the Lost Word”, a separate repetition in route planning. Replays test state, custody and answers. They cannot tell when somebody has acquired someone else's recollection.

## What 1,728 would cost

The [OpenAI Batch/Flex rate table](https://developers.openai.com/api/docs/pricing.md) lists Terra short-context rates per million tokens of $0.50 for ordinary input, $0.025 for cached reads, $0.625 for 30-minute writes and $2.50 for output. [Flex uses Batch prices](https://developers.openai.com/api/docs/guides/flex-processing/). These are estimates from reported usage. We did not retrieve a billing invoice.

| Reported category | Tokens | Estimated USD |
|---|---:|---:|
| Uncached input | 109,392 | 0.05469600 |
| Cached input | 87,330 | 0.00218325 |
| Cache writes | 0 | 0 |
| Output including 7,430 reasoning tokens | 10,907 | 0.02726750 |
| **Ten drafts** | | **0.08414675** |

All ten successful responses reported 8,733 cached tokens each, including the first success after two capacity refusals. The API reported no writes on successful calls. The ledger assigned zero to all four explicit Flex refusals. The average variable prompt was 42,349 UTF-8 bytes here and 42,333 across the 1,728 planned pairs, so the sample is close on input length. Reasoning, retries, and editorial work may vary considerably.

| Scenario | Estimated API spend for 1,728 |
|---|---:|
| Repeat observed average of $0.008415 per connector | $14.54 |
| Replace one prefix read per ten with a 30-minute write | $15.45 |
| Same, plus 20% extra calls at the same average cost | $18.54 |
| Every call writes a cold prefix, no revisions | $23.59 |

At the observed rate the other 1,713 unattempted assignments would cost $14.41. Five earlier pilots and these ten account for the difference. The revision allowance is a planning assumption. No repair calls were needed for mechanical validation in this small contiguous sample. The estimates exclude human review and any paid vocabulary editing.

## Replay offline

All 23 source-ending replays passed. The eleven-chapter walk delivered ten gifts and recovered all ten preceding answers. The script loads the ten saved drafts into an isolated session. No API key or publication step is needed.

```sh
D=research/storylisps_production/relay-flex-10
PYTHONPATH=. hy "$D/walk.hy" --verify
PYTHONPATH=. hy "$D/walk.hy"
PYTHONPATH=. hy "$D/walk.hy" --jsonl
```

## What does that buy in story text?

Counting only the offer and use scenes gives 1,483 whitespace-separated words across ten pairs. Joining each pair with a blank line and encoding without special tokens with the [16K training tokenizer](../../../training/storyworld_chat/tokenizers/storyworld-16k-production/tokenizer.json) gives 2,118 tokens. Extrapolating to 1,728 yields about 366,000 added story tokens before deduplication. The rest of the eleven-chapter walk was already in the village. The questions, answers and state changes have separate uses.

At [Luna Flex rates](https://developers.openai.com/api/docs/pricing.md), $14.54 buys about 58.2 million billed output tokens before input costs. Assuming one API output token per training token and no reasoning or discarded text, the connector prose would have to be used about 159 times to match that volume. An equal number of uncached input and output tokens lowers this to 132 uses. These are illustrative ratios, not measured Luna quality or tokenizer equivalence. Reusing the exact same scenes does not add fresh prose. Repricing the Terra requests at Luna rates would give $1.49 for 1,728 drafts if usage and acceptance stayed identical. No Luna requests ran.
