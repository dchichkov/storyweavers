# Does a four-row state sketch prevent repairs?

The [previous replay comparison](results.json) tested what authors find by playing a finished draft. This comparison asks if a short state sketch, written before the Hy, catches similar mistakes before a draft first passes the normal audit.

Every draft uses the regular authoring brief. Use canonical executable village facts, roads and permissions. Target a 15–25 KB Hy source, stay within the current word list, and give both local endings distinct physical consequences. Include conversations a player can ask early or late. Save the first complete source that passes the ordinary 24-sample audit before doing the focused replay.

The four drafts marked **state sketch** received one extra instruction before coding.

> Before writing Hy, write four short rows for the scene most likely to mislead a player: command, what is actually true before, who can see or move the object after, and what a late answer should now say. Include one refused or repeated command and the exact unchanged state. Use the rows to implement that scene.

Save the sketch as written before coding. Both groups use the same review after the normal audit.

> Replay the moment most likely to mislead a player using ordinary commands. Ask the same question immediately before and after the relevant action. Try a premature action and check that state stays unchanged. Save a conversation until after the scene has changed. If a prop is covered or revealed, check ordinary room `look` and direct inspection. Record what failed, what you changed, and what already agreed with the state.

| Author batch | Assigned order | Primary fact | Before coding |
|---|---:|---|---|
| Alderbank | 1 | `brook-cycle-shed-parts-counter` | Ordinary brief |
| Alderbank | 2 | `wren-weigh-house-mill-court` | State sketch |
| Alderbank | 3 | `maple-first-aid-room-basin-shelf` | Ordinary brief |
| Alderbank | 4 | `rose-bend-milk-kiosk-change-slot` | State sketch |
| Maplefold | 1 | `kit-vale` | State sketch |
| Maplefold | 2 | `rafi-penn` | Ordinary brief |
| Maplefold | 3 | `maple-first-aid-room-towel-peg` | Ordinary brief |
| Maplefold | 4 | `wren-weigh-house-sack-step` | State sketch |

Count independently reproduced, actionable defects present in those first green versions. Count distinct causes once if several commands expose the same bug. Record how many drafts need at least one repair, defects per draft, normal-audit failures fixed earlier, and approximate author-reported active minutes for drafting and focused review. Replay the commands against the saved first and delivered versions and record the before and after replies and placements. Keep any issues found after delivery attributable to the relevant draft version.

Both Terra authors work under both briefs. The drafts differ in setting and complexity, and authors know which brief they received. This is an eight-story pilot. Treat time estimates as descriptive and allow for the sketch to influence later ordinary drafts.

## Results

| Brief | Revised after the first passing audit | State, inspection, or dialogue issue | Further street-access repair | Median draft and review minutes |
|---|---:|---:|---:|---:|
| Ordinary brief | 4 of 4 | 3 of 4 | 1 of 4 | 1.62 and 0.58 |
| Ordinary brief plus state sketch | 4 of 4 | 4 of 4 | 1 of 4 | 1.89 and 0.90 |

The sketch did not reduce the observed need for revision in this pilot. Kit's sketch followed the notebook from Nora to Kit. In the first passing draft, Kit still said he wanted to apologize after either actual apology. The ordinary group includes a wording fix for a card that said “Ron in his bag” when it meant his towel. Both single-visit staff stories needed a further repair after the author's focused replay. The author had to return from the public street to see the difference between a new visit and a walk within the same premises.

Alderbank wrote both ordinary drafts first. Maplefold followed its assigned order. Times combine recorded wall-clock intervals with author estimates, and the plots differ. Earlier corrections were only partly tracked. Use the focused replay in both cases and leave the sketch optional. [Recorded cases, prompts, timestamps and replies](predraft-results.json)

To replay a saved draft, reconstruct the source using its `first_green_patch` against the 548 story source and verify the checksum shown in the results. The same command can replay the published source. Pass an absolute path to the restored source or run from the repository.

```sh
PYTHONPATH=.:research/storylisps_prompt_review_20261203 hy -c '(import runpy sys) (setv sys.argv (cut sys.argv 1 None)) (runpy.run-path (get sys.argv 0) :run-name "__main__")' research/storylisps_prompt_review_20261203/predraft_replay.py alderbank-kit-remembers storylisps/village/worlds/alderbank_kit_remembers.hy
```
