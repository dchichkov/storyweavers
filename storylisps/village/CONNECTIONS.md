# Village connection master plan

15 December 2026 · [All 1,728 assignments](connection-plan.tsv) · [Current runtime and API commands](RELAYS.md) · [First twelve witness briefs](#first-twelve-witness-briefs)

Give each story one primary way to pay off something that happened elsewhere. Keep the roads open, so a player can miss the earlier scene, arrive in the opposite order, or play the ordinary ending. The test for a connection is simple. **Change the earlier event. What can somebody now do, say or find out that would have been wrong before?**

In the [Pip pilot](../../research/storylisps_production/persistence/flex-10/scenes.txt), the dog came round a crate to sniff a stationary ball on one path. On the other, the people moved the crate and Pip stayed with Iona. Later, Lee can offer a short roll or put the ball away. Both choices were always possible. Now there is a reason for each. By contrast, having seen two separate notes gives Luka little reason to prefer a larger shadow. Replace that pairing if neither branch gives him a better reason.

**All 1,728 primary connections are installed.** Each of the twelve districts has 72 memories, 36 gifts, twelve promises or loans, twelve place changes and twelve reports. [Read the sampled scenes](../../research/storylisps_production/persistence/walk-scenes.txt) or [inspect the verification](../../research/storylisps_production/persistence/verified.json). Play with `hy -m storylisps.village.edition --sample --prose`. Add `--state storylisps/.samples/village/my-walk.json` to save and resume between processes.

## Original design

The [original gift cycle](relay-plan.tsv) remains a useful reserve of routes. Following it in full would make almost every arrival a delivery and give that delivery priority over a remembered choice. Use the mix below for commissioning. The mix is a design target. The table freezes the starting point. [Follow the production campaign](#production-campaign) for current coverage.

| Primary connection | Per destination district | Village | What carries over | At the start |
|---|---:|---:|---|---|
| Owner and familiar object | 5–15 | 106 | A named owner saw the object in both stories. The earlier use changes a later choice. | 3 live, 10 reviewed mechanically, 93 queued |
| Returning witness | Balance to 72 with owner | 758 | A person witnessed the earlier outcome. Change their advice, request, refusal or action. No shared object needed. | Tara is built in. The other 757 need a new assignment queue for the existing `remember` form. |
| Gift | 36 | 432 | A particular object changes hands and makes a new action possible. A question distinguishes before from after. | 5 live, 10 reviewed mechanically, 417 selected from the reserve |
| Promise or loan | 12 | 144 | Someone can accept, defer, fulfil or release a specific obligation. While it is open another plan may have to change. | Oona's wheel is built in. The other 143 need general rules. |
| Shared place | 12 | 144 | Two visits use the same public entrance. A change left there can persist, be checked, or be undone. | Candidate places only |
| Report through a third story | 12 | 144 | A witness tells a second person something they may pass on. Later the listener can act on it, correct it or ask for confirmation. | Candidate meetings only |

Each of the 12 districts has 144 destinations. The 70 older portable routes remain available outside this count. The table describes **one incoming opportunity per story**, with 1,671 distinct sources, at most two assignments per source, and all 144 residents represented as actors. Of the 432 selected gifts, 291 cross district boundaries. The twelve gift writing directions occur 35–37 times each. A gift labelled *promise* still uses the gift mechanic. Count it once.

### Reading the map

Read each [row](connection-plan.tsv) from `source` to `target`. The district belongs to the target. For a report, `actor` must actually speak to `receiver` at `via` before the receiver can use that information at the target. For other person-based rows the actor is the witness. `detail` holds an object ID, public entrance ID or gift writing direction where applicable.

The stage column freezes the December 15 starting point. At that point the two built-in rules and eight live files already played, twenty drafts awaited editorial review and 93 owner jobs had complete request menus. Reserve gifts have existing pair assignments. Proposals are leads for authors. A meeting proves opportunity, never consent, knowledge, or a good plot. The other 1,296 gift candidates stay in the original file as alternatives.

The [offline scan](../../research/storylisps_production/persistence/connection_evidence.hy) walked 3,542 endings. For person-based choices it checks presence at every ordinary source ending and at a distinguishing beat on at least two paths at the destination. For reports it separately checks both people at every ordinary middle ending, then the receiver at the destination choices. It cannot establish what anyone heard before the ending. For place rows it checks only the shared entrance. [The planner](../../research/storylisps_production/persistence/connection_plan.py) pins the existing work, avoids duplicating directed legacy routes, spreads gifts across the reserve cycle and balances source and speaker use. Its tie breaks are seeded. Authors can swap weak matches within a district, then repeat the checks.

## First twelve witness briefs

Try these before paying to expand the witness queue. Each destination below passed the existing [menu replay](memory_check.hy) with two source outcomes and two distinct target choices. Find the source and actor by target in the map. These questions are editorial hypotheses. If the previous event makes no practical difference, record why and replace the pair.

| Target | Question for the writer |
|---|---|
| `alderbank-air-sign` | Rafi tried a cloth signal or a tin and stick. Who could miss a flat sign, and who might find a standing sign in the way? |
| `birchfield-25-lime-fold-doormat` | After binding the kite or saving its pieces, can Anwar let Naji finish the story in his own way? |
| `coppermead-23-bell-green` | Lew once had a turn interrupted. Does the streak in the rain count as an interruption or part of the picture? |
| `dovecote-31-church-spinney` | Nell made room by folding a mat or moving it away. Which part of the path must stay clear when the wheel runs off? |
| `eastgate-29-east-avenue` | Bina saw a quiet check or a postponed one. What should the group wait to see before placing Titch's dish? |
| `fernwick-29-fern-road` | Beth saw a wet print make a second arrow or dry alone. Who would actually want a second mark this time? |
| `gorsewell-29-gorse-way-doormat` | Jemal and Enid agreed on sides or colours. Can Eva tell which part of the drawing they mean from her side? |
| `hazelcross-27-cross-piece-doormat` | Deniz saw Oded display the circles or hide them. Make the rubbed place embarrassing in one version and worth showing in the other. |
| `kingfisher-27-dock-end-doormat` | Eli once displayed a boat or put it away. Can he ask Zora for help without telling her what is inside today's drawing? |
| `maplefold-21-maple-drive` | Mina recorded both moves or just the final place. When the wind takes Tom's sheet, which part of the record is worth saving? |
| `northmere-29-northmere-lane` | Gita saw Kim show or conceal a pattern. Would a surprise last the whole trip with the frame uncovered? |
| `primrose-25-violet-row-doormat` | Ella stayed with Zo or walked on with her. Let them disagree about where a story can properly end. |

Give Terra the legal keys, the surrounding paragraphs, both source outcomes and the people actually present. Ask for two continuations, each impossible to swap into the other history. Leave the final choice for the existing next speaker. Try a refusal, an unanswered question, a physical test, a private joke, a disagreement and a change of mind across the batch. Let a character remember a mistake and still choose badly. Never disclose a private fact to make a link work.

Read the inserts in runs of six chapters. In the [gift batch](../../research/storylisps_production/relay-flex-10/README.md), eight pickups said “You accept” and nine deliveries said “you take out”. In the [memory batch](../../research/storylisps_production/persistence/flex-10/README.md), 16 of 20 scenes used a form of *look*. Flag a repeated prop mechanism or the same opening three times in six scenes. Ask what the other person now does differently before asking for synonyms. Keep recent examples and exclusions after the cached prefix.

## What the new rules must prove

* **Promise.** Record the parties, exact object if any, condition and status. Ask what is owed before acceptance, while open and after settlement. Let a missing object change another visit. Test refusal, a late return, a second attempted return and a save during the loan. Use [Oona's wheel](../../research/storylisps_production/persistence/wheel-walk.txt) as the reference.
* **Place.** Key the change to the public place and the act that caused it. For example, once a queue has moved, a later visitor can find the old waiting spot empty. Check that the earlier action really occurred, that a later correction supersedes it, and that the same street name elsewhere cannot trigger it. Preserve the local puzzle's initial positions.
* **Report.** Record the source event, teller, listener, permitted content and actual telling. In the Alderbank proposal, Mara and Rafi can meet at the order queue. Play it once with a message, once without telling him and once with a correction. Ask Rafi what he knows and how he knows it. If the order is reversed or the message is private, he cannot cite it. Seeing both people in the queue is insufficient.

Use small, typed Hy rules and replayable actions. Store changes only after a successful turn. Keep the ordinary branch available, avoid repeating a spent event, and include rule changes in the checkpoint fingerprint. A sampler should honour cargo and open promises first, then choose an eligible consequence. Avoid forcing a trip just to use a line. Record eligible, used and displaced opportunities separately.

## Release order and measurements

1. **Review the 20 staged pairs.** Keep the successful branches, repair or reassign weak ones, and save the before and after questions with both neighboring paragraphs. Keep the combined dictionary at or below 6,000 forms. The live union was 5,905 at the memory pilot. Recount both families together before release.
2. **Pilot the twelve briefs above.** Add explicit assignment selection and a separate versioned witness manifest before dispatch. The existing `--memory` queue contains only the 106 owner assignments. The default gift queue still takes the next rows of the full cycle. Neither command consumes this table. Preserve the earlier ledgers and require a cumulative budget for each paid campaign. Use Terra medium on Flex with the stable cached prefix.
3. **Prototype one promise, one place and one report locally.** Require a visible difference with and without the trigger, ordinary solo play, correct custody and answers, and identical resumed and uninterrupted walks. Expand each to one per district only after those tests pass.
4. **Assemble a mixed 144-destination trial.** Draw six memories, three gifts, one obligation, one place and one report per district. Count prior work toward these totals. Fernwick and Hazelcross each have four staged or live gifts, so carry one from each into the following group. Run directed tests for every branch, then let the sampler pick the order. If a connection never fires, inspect ordering, prerequisites and competition before commissioning more of its kind.
5. **Expand in reviewed groups of 144 up to 1,728.** Compare the same starts and seeds with the new group enabled and disabled. Keep the routing policy and less-visited-ending preference identical. Record changes of route separately from changes at the same decision. Check two complete circuits, including a save and resume. Publish only the reviewed rules.

Report distinct source outcomes, changed decisions and answers, holder changes, fulfilled or refused commitments, and chapter gaps including cross-circuit recalls. Count whether a different actor, action or consequence survives the swap test. For text, report new connector-only training tokens, repeated openings, unseen paragraph share and compressed bytes per token on equal-sized story-only samples. Keep the original stories out of the added-token count. Compare with the [volume benchmark](../../research/storylisps_production/volume-1728.md).

The first ten memories changed 113 of 200 paired endings. Free order on their twenty worlds gave 47 recalls in 100 first-circuit target visits and 76 in 100 second-circuit visits. These are small-map baselines. The [full-village comparison](../../research/storylisps_production/persistence/README.md) changed several policies at once. It cannot tell us the effect of a new batch alone.

At the two pilots' observed prices, the 93 outstanding owner drafts cost roughly $0.64, the 757 new witness drafts about $5.21 if usage matches owner prompts, and 417 further gifts about $3.51. That is **about $9.36 for those first drafts**. The three new rule families, revisions and review remain unpriced. These were planning estimates. The approved production campaign has a $50 ceiling.

## Rebuild the table offline

Run from the repository root. The first command after directory creation replays the published stories and can take several minutes. The planner checks the coverage and refuses to replace a different table. The table is a planning snapshot. Check the batch ledgers for current status.

```sh
mkdir -p storylisps/.samples/village
PYTHONPATH=. hy research/storylisps_production/persistence/connection_evidence.hy > storylisps/.samples/village/connection-evidence.jsonl
PYTHONPATH=. .venv/bin/python research/storylisps_production/persistence/connection_plan.py
```

## Production campaign

See the [prompt log, measurements and examples](../../research/storylisps_production/persistence/CAMPAIGN.md) and [release receipts](../../research/storylisps_production/persistence/releases/). The table above records the initial plan. For current coverage, run `.venv/bin/python -m storylisps.village.connection_campaign status`. The mixed driver selects by destination from this plan. Do not run the earlier owner-only or gift-cycle senders alongside it, since they would commission overlapping work. The [three additional rule families](consequences.hy) have [offline regression tests](test_consequences.hy). The [production ledger summary](../../research/storylisps_production/persistence/campaign-costs.json) includes the two pilots, authoring and independent editing. The private API ledger is local to the commissioning machine. A new checkout can play and verify every rule offline without it.

| Task | Command from the repository root |
|---|---|
| Verify release hashes, branch replay, parser collisions and vocabulary | `PYTHONPATH=. .venv/bin/python research/storylisps_production/persistence/verify_campaign.py` |
| Compare the published edition with the same map and new rules disabled | `PYTHONPATH=. .venv/bin/python research/storylisps_production/persistence/mixed_walk.py another-walk` |
| Check each payoff against that walk's history | `PYTHONPATH=. hy research/storylisps_production/persistence/trace_walk.hy storylisps/.samples/village/mixed/another-walk/enabled.jsonl.gz` |
| Test save and resume across processes | `PYTHONPATH=. .venv/bin/python research/storylisps_production/persistence/resume_walk.py` |

Use a new name for each comparison. The sampler keeps explicit history by default. Use `--fresh` for independent circuits. A count after `--sample` limits output without resetting the saved walk.
