# Connecting all 1,728 stories

[Read the six chapters](../../research/storylisps_production/relay-walk.txt) · [Browse the gifts](relays/) · [All six families](CONNECTIONS.md) · [Campaign results](../../research/storylisps_production/persistence/CAMPAIGN.md)

Run from the repository root with Hy on PATH. The first command streams a walk until Ctrl-C. The second starts at the first pilot story. The third streams one machine-readable chapter at a time, including actual commands, prose, cargo, results and the kind of connection.

```sh
hy -m storylisps.village.edition --sample --prose
hy -m storylisps.village.edition --sample 6 --start kingfisher-tara-crow-toy-boat --prose
hy -m storylisps.village.edition --sample --jsonl
```

The player stays in one linked session, carries the original object along the roads and can ask about earlier stories. Each circuit reopens the local puzzles. Previous visits, gifts, witnesses, promises, marks and reports survive. Add `--state path/to/walk.json` to resume after stopping, with the same seed, selection and published rules. Use `--fresh` to reset each circuit. A count limits the number of chapters printed. A checkpoint can contain a gift waiting for the next chapter. With a subset, only connections inside it are followed. The older independent benchmarks remain available with `--solo --sample 24` for plays per world and `--sample 10 --stops 3` for fixed tours. The separate neighborhood and checks CLIs keep their own defaults.

## What a connection does

After any ordinary solution at the source, return to the public entrance. Ask `WHAT CAN I DO?` and collect the offered gift. On the roads ask `WHERE CAN I USE WHAT I'M CARRYING?`. At the first pilot, collect the wheel on Willow Run, choose the shop display ending on Birch Walk, then `SHARE THE GIFT WITH OONA BELL`. She and Lee change how they sell the wind. Ask `WHAT DID OONA AND LEE AGREE TO DO IN THE MIDDLE OF A SALE?` before and after. At Birch Walk the player can also collect a flag for Jem.

Each [relay form](relays/kingfisher_tara_crow_toy_boat.hy) adds a pickup and a conditional follow-up action to the linked edition. The [Hy compiler](relay.hy) interprets one literal call, without importing or executing arbitrary generated code. The ordinary target story must reach the specified ending beat. Delivering the actual item changes the holder, the answer, the ending ID and the remembered solution. The underlying solution remains available. A player may leave the gift behind and play the ordinary story. When nobody can receive it, the alternate action places it at the public entrance. These are additional scenes after a particular solution. They do not rewrite the earlier puzzle or create a persistent global belief system.

## Three prompt iterations, December 15, 2026

Five Terra subagents worked on consecutive edges. These were small editorial trials with different stories. No paid API requests or comparisons of live cache performance were made.

1. **Concrete item and visible landing.** Three drafts connected the boat, wind shop, box office and bell. Requiring an item loose on the ground produced exactly that three times. Each scene could show motion. The payoff tended to be a demonstration, and the item had no new owner.
2. **Name a present recipient.** Two more agents connected the bell, the listening game and the library. They were asked for an essential detail from the first scene, a misunderstanding or a promise, and an explicit handoff to a real character. A block with one felt face makes a nearly silent tap. A small rubber bulb convinces Hal there is a dog outside the library.
3. **Change a decision and check the neighboring scenes.** The first three agents revised their drafts with the second brief, named recipients and the adjacent stories. Oona's shop acquired a middle, Jem decided to keep the list covered, and Kim tried two signals. Reading the whole chain exposed a separate problem. People holding one object were immediately asked to make or fetch another. Lee now folds the flag, and the visitor collects the block.

The [production brief](relay_brief.txt) asks what would go wrong if a generic object were substituted. Every job includes both Hy worlds and a replay of their final positions. Only people available at the entrance after **every** source ending can speak there. In 354 sources that set was empty. Three targets have no person present at any ordinary ending. Use an entrance action for those. Watch for repetitions of the same paper token, characters claiming events they missed, and comic details that vanish when the next chapter arrives.

## Original gift cycle

The [connection master plan](CONNECTIONS.md) now selects 432 of these routes for gifts and assigns the other destinations different consequences. The complete cycle below remains a reserve and a standalone benchmark. The existing API queue follows that full cycle. Use the mixed plan for new commissioning.

The [assignment file](relay-plan.tsv) is one directed cycle. At the pilot cutoff five relays were live, ten more were [staged for review](../../research/storylisps_production/relay-flex-10/README.md), and 1,713 reserve-cycle routes had no draft. The mixed campaign supersedes those counts and queues. Each world sends once and receives once, in addition to the older 70 routes. The plan preserves the pilot, avoids duplicating the older directed pairs and alternates nearby stops with trips into other districts. It uses title words to suggest a connection and rotates twelve writing directions. Of the 1,728 edges, 1,157 cross a district boundary. A match by title is a proposal for the author to interpret. The last edge closes the plan. A single circuit stops short of re-entering its completed first world, so start elsewhere to exercise that edge.

| Checkpoint | Review before expanding |
|---|---|
| 5 live | Read all six chapters together, try the wrong ending and try delivery without the gift. |
| 15 live | Run ten new requests. Inspect every pair in context, actual cache reads, Flex charges, repairs and new words. Revise the brief if a prop or incident repeats. |
| 72 live | Read runs of six adjacent chapters. Look for repeated dialogue and consequences. Include a source without a common speaker and a destination without a receiver. |
| 144, then every 144 through 1,728 | Release reviewed groups, replay the chain and the original tours, check custody and memory, and track cumulative vocabulary. Keep the working dictionary at or below 6,000 forms. |
| 1,728 live | Walk the full map from two starts, checking each edge including the wraparound. Re-measure story-only tokens, compression, and the variety of consequences. |

The [pilot report](../../research/storylisps_production/relay-pilot.json) records 1,728 visited worlds, 1,727 matching earlier solutions and a new circuit at chapter 1,729. Five transitions used new relays, 65 used the older routes and 1,657 were ordinary travel. A route can be skipped when its destination was already visited. The five pilot files added four word forms to the 5,899-word baseline. [Reproduce the audit](../../research/storylisps_production/relay_pilot.py).

## Terra campaign

[The driver](relay_batch.py) uses the village Responses client and ledger. A single manifest lives under `storylisps/.samples/village/api/village-relays/`. The plan and pilot files are tracked separately from generated requests. The local campaign is already prepared. On a clean checkout run `prepare` once. It refuses to overwrite the manifest.

```sh
.venv/bin/python -m storylisps.village.relay_batch plan
.venv/bin/python -m storylisps.village.relay_batch pilots
.venv/bin/python -m storylisps.village.relay_batch prepare
.venv/bin/python -m storylisps.village.relay_batch preview --limit 10
.venv/bin/python -m storylisps.village.relay_batch status
```

Only **send** makes paid requests. Give it an explicit cumulative USD ceiling for this campaign, including earlier charges and outstanding reservations. It uses OPENAI_API_KEY or the existing local .API_KEY. Use a budget set deliberately for this run.

```sh
.venv/bin/python -m storylisps.village.relay_batch send --limit 10 --concurrency 3 --budget-usd "$RELAY_BUDGET_USD"
.venv/bin/python -m storylisps.village.relay_batch status
```

Terra medium uses Flex only. The common prefix contains the frozen brief, two examples and vocabulary, with an explicit 30-minute cache breakpoint. Per-pair text and repairs follow it. The first real job primes the batch. Subsequent jobs run in parallel. A lock serializes campaign writers. Each dispatch reserves a conservative charge using the existing village rate table. Verify the configured rates before an extended campaign. A Flex rejection can retry with backoff. An ambiguous timeout keeps its reservation and requires investigation before any reissue. Completed responses can be reused.

The [replay checker](relay_check.hy) plays each ordinary source ending, checks rejection before completion and after collection, follows the road hint, checks provenance, tries premature and missing-item deliveries, verifies the change in answers, tests the final holder, leaves, asks about the earlier solution, returns and checks the answer again. It also tries an automatic two-stop play. A passing draft waits in review. A failed replay takes priority on the next send, up to two repairs. Check edited drafts before sending more. A draft in manual or unresolved state needs local review. The label `review` means the mechanics passed. Read the neighboring prose as well.

```sh
.venv/bin/python -m storylisps.village.relay_batch check --limit 10
.venv/bin/python -m storylisps.village.relay_batch publish --accept fernwick-sam-flint-pedal-spanner
hy -m storylisps.village.edition --sample 8 --start kingfisher-tara-crow-toy-boat --prose
```

The publication example names the first outstanding source at the time of the pilot. Use it only after approving its text. Publishing replays the reviewed files and checks their combined vocabulary before adding them. It never overwrites a live file. Restart the sampler to load additions.

```sh
hy -m unittest storylisps.village.test_relay storylisps.village.test_edition
.venv/bin/python -m unittest storylisps.village.test_relay_batch storylisps.village.test_api_batch
```

## Persistent connections written by Terra

A gift connects two stops on the road. A [remember form](memories/dovecote_flick_brush_wait.hy) can connect two visits separated by any number of stops, including a circuit boundary. Its source ending and witness select the later decision. The text is spoken as that choice is played. A later meeting needs new evidence before it can use the same memory again. Authored cargo routes and the wheel promise have priority. See [the persistence experiments](../../research/storylisps_production/persistence/README.md) and [the authors' exact prompts](../../research/storylisps_production/persistence/agents/PROMPTS.md).

Use the same driver with `--memory` for a separate queue, cache key, ledger and publication directory. The [candidate list](../../research/storylisps_production/persistence/common-items.tsv) comes from ordinary endings. The driver picks at most one direction for each pair, one job per source and one rule per target. It checks that at least two paths have different choices where the witness is present. The first three published files cover seven outcomes. [Ten additional drafts](../../research/storylisps_production/persistence/flex-10/README.md) passed replay after one missing key was supplied locally. Those ten have since been reviewed and released in the mixed campaign. Memories are active in persistent walks only.

```sh
.venv/bin/python -m storylisps.village.relay_batch --memory pilots
.venv/bin/python -m storylisps.village.relay_batch --memory plan
# Once on a clean checkout, if the local campaign does not yet exist
.venv/bin/python -m storylisps.village.relay_batch --memory prepare
.venv/bin/python -m storylisps.village.relay_batch --memory status
.venv/bin/python -m storylisps.village.relay_batch --memory preview --limit 10
```

The prepared campaign is under `storylisps/.samples/village/api/village-memories/`. Its [brief](memory_brief.txt) precedes the shared vocabulary. Each job then supplies both Hy sources, an ending menu and the dialogue around legal decisions. Use either the local writer path or the paid path for any given assignment. Local files need to match pending jobs. Only send spends money. The cumulative limit applies to this ledger alone.

```sh
.venv/bin/python -m storylisps.village.relay_batch --memory check --drafts "$NEW_HY_DIRECTORY"
# Paid requests, if desired
.venv/bin/python -m storylisps.village.relay_batch --memory send --limit 10 --concurrency 3 --budget-usd "$MEMORY_BUDGET_USD"
```

Read the draft and adjacent paragraphs in each `SOURCE/0/check.json`. A changed draft needs another `--memory check`. Failed replays precede new assignments on the next send. Publish approved source IDs only, using `--memory publish --accept SOURCE ...`. Publishing verifies the decision, witness, actual ending, prose insertion and vocabulary, and refuses to overwrite a live file. Restart the sampler after publication. Old checkpoints retain their original rule fingerprint and will refuse an incompatible change.
