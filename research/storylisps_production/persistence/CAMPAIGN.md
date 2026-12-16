# Building the persistent village · 15 December 2026

[Master plan](../../../storylisps/village/CONNECTIONS.md) · [Assignments](../../../storylisps/village/connection-plan.tsv) · [Release receipts](releases/) · [Local rules](../../../storylisps/village/consequences/)

**All 1,728 destinations have a live connection.** [Read six examples from the full walk](walk-scenes.txt). The sampler picked the order. These excerpts show the first gift and the longest observed gap for each of the other five families, excluding the two built-in examples. Chapter numbers refer to the same continuous walk.

## What the complete village did

At seed 27, the [full walk](village-final.json) reached **1,028** different connections in the first circuit and **1,687** after two. The remaining 41 comprised 33 reports, seven witness memories and one promise. All 1,728 had paid off by chapter **5,147** of [the longer walk](village-six.jsonl), in circuit three. The route was free to pass a destination before its source. The sampler gives eligible gift chains priority, so this was not a uniform shuffle.

[Checking the transcripts](full-trace.json) found 432 handoffs, 1,037 recalls, 176 promises kept, 184 marks used, 120 reports acted on and Oona's wheel returned once across the first 3,456 chapters. Some destinations fired twice. We checked 1,345 answers about gifts and consequences, all 1,728 answers about the prior visit, and 3,454 answers about the previous stop. Among non-gift opportunities tracked by the sampler, 393 uses crossed the circuit boundary. The median gap was 631 intervening chapters. The longest was 3,287. Kiran saw Meera take the note in chapter 16, told Jemal in 382 and Jemal used the news in 3,304.

| Two circuits from the same seed | Prior visits and legacy routes | All six families enabled |
|---|---:|---:|
| Story-only tokens | 4,099,607 | 4,306,634 |
| Different ordinary solutions on second visits | 1,728 | 1,404 |
| Words in previously unseen paragraphs on return | 526,376 of 1,542,926 | 519,299 of 1,595,550 |
| Share in those paragraphs | 34.12% | 32.55% |
| zlib bytes per token, matched on 4,099,607 tokens | 1.2585 | 1.2599 |

The village added 207,027 tokens in these two circuits, about 5.1%. Its main gain was continuity. Compression barely moved, and the connected walk actually had 7,077 fewer words in unseen paragraphs on return. An earlier event can give a good reason to choose a familiar ending again. The arms gave different answers to “What solved the problem?” in 1,983 chapters, but 3,433 chapters also had a different predecessor. Only eight of the 1,779 changes in ordinary solution had the same predecessor. Do not count all those differences as independent new plots.

In the [six-circuit comparison](village-six.jsonl), both policies used every connection and correctly recalled all 8,640 previous visits. Hearing every eligible piece of advice produced 754 instances of the same advice on consecutive visits. Skipping that specific repeat brought the count to zero. The default used fewer recalls overall (3,166 versus 3,724), reached more distinct memory branches (1,726 versus 1,708) and changed more endings on return (6,230 versus 5,821). It can still repeat a line after an intervening visit. This is a single-seed comparison.

[Save and resume](resume-check.json) matched uninterrupted output for twelve chapters on all 1,728 stories split into runs of five and seven, and for twelve chapters across three circuits on a five-story map, including the gift, loan and return. Seven chapters with `--fresh` also crossed a boundary without carrying prior visits. [Reproduce the checks](../../../storylisps/village/CONNECTIONS.md#production-campaign).

## Dispatch and commissioning

The ceiling for the full campaign is $50 including the two earlier pilots. The [driver](../../../storylisps/village/connection_campaign.py) works in groups of up to ten, with shorter groups after retries and at the end of a family. Only the author and editor commands use Terra Flex. A common ledger reserves the cost before each call, including earlier pilot spending. Ten shared request slots let the next writer use free capacity while an editor is working. Playback, validation, local corrections and the walks below run offline.

## Prompt log

| Experiment | What happened | Change |
|---|---|---|
| [Earlier owner pilot](flex-10/README.md) | 16 of 20 lines used a form of *look*. Juniper omitted a choice ID. | Vary the dramatic situation by assignment. Ask for the concrete cost of the alternative. Remove empty gestures. |
| Witness 001, first ten district briefs | $0.06735, nine cached reads, nine first passes. Beth omitted the second decision ID. Vik agreed to wait for the tin to open. The draft said he waited until it opened. | Give the ID pair together. Require the writer to stop at the last witnessed event. Correct Vik's line. |
| Witness 002, next ten | $0.07545, nine cached reads. Three omitted IDs. The reminder did not solve the problem. | Supply one legal insertion per target path. Author a three-string branch and let the compiler insert the unambiguous beat ID. Retain full four-string Hy for play. |
| Remaining 93 owner assignments | $0.61169 for generation, 91 cache hits, 191 source outcomes. Mei supplied a decision ID instead of the target key. A reverse lookup gave exactly one valid path. All 93 replayed after compilation. | Permit reverse lookup only for a unique decision. Keep both the original response and the replayed file. |
| Independent editor, first ten owners | The editor changed all ten. It detected weak analogies, the visitor being addressed as Eli and a proposed decision repeated by the next speaker. A revision gave the visitor Jay's part in the conversation. | Ask for the named witness to speak or respond, and preserve a good line. Restore Jay's voice by hand. Review the edits themselves. |

The two sets of ten used different stories. These figures document actual failure modes. They cannot measure an isolated prompt effect. The [author](../../../storylisps/village/connection_batch.py) and [editor](../../../storylisps/village/connection_editor.txt) carry the current instructions. Exact prompts, responses, counters and checks remain in the local campaign ledger.

## Three local prototypes

* [A promise to Ada](../../../storylisps/village/consequences/alderbank_23_brook_turn_doormat.hy) makes a quiet wave or a gentle sound useful to someone with a new seat. Try declining, deferring or releasing the promise.
* [The mark on Wren Lane](../../../storylisps/village/consequences/alderbank_beads.hy) is a chalk pot beside a whole or half page. The missing half gives Mei a reason to ask for a guessing game. Clear the mark and the game has no such clue.
* [Mara's news](../../../storylisps/village/consequences/alderbank_23_brook_turn.hy) travels from the gloves to the bakehouse to Rafi's paper mouse. Mere presence in the queue leaves Rafi uninformed. Mara has to tell him. A later visit can supersede that report.

The [offline tests](../../../storylisps/village/test_consequences.hy) cover every pilot branch before and after the trigger, withholding and withdrawing news, refusing an obligation, missing witnesses, repeated use, malformed input and a saved walk resumed across circuits. The original 34 continuity, relay and edition tests still passed with these rules installed.

## The first mixed release

The first groups of ten cost $0.08392 to draft promises, $0.07952 for places and $0.09833 for reports. Nine, nine and ten passed the first structural check respectively. Those scores flattered the prompt. At least fourteen drafts had a short answer where the conversation belonged. The next version named all four fields. The compiler now orders them and holds suspicious lengths for inspection. An editor's change that fails replay now leaves the original available for a local reading. The first ten places all used chalk. Giving each job a different material got us leaves, stones, paper, wood and thread, plus a street full of people explaining that they were alone. I cut the travel directions from those openings and separated offstage information from the story prompt. Later edits also keep the editor from making the anonymous mark into a public notice about a named resident.

The [first free walk](first-live.json) took two circuits through 464 stories. It reached 255 distinct payoffs. Of the 65 repeated ordinary endings, 51 followed advice and 14 followed an explicit commitment, mark or report. Tara's original memory was active in both arms of this exploratory run. The following trial switches her off in the control too.

The [balanced trial](trial-heard.json) selected six memories, three gifts, a promise or loan, a place and a report per district, with 276 distinct stories including sources and meetings. Each arm sampled the same list with seed 27 for two circuits. The control uses the older portable routes and remembers past visits. New gifts change the route, and a decision can change later random draws. These are whole-walk comparisons. The directed replays test the same decision in isolation.

| Policy | Payoff destinations out of 144 | Different endings on 276 returns | New paragraph words on return | zlib bytes/token |
|---|---:|---:|---:|---:|
| Earlier visits only | 0 | 276 | 34.58% | 1.2690 |
| Always hear eligible advice | 143 | 247 | 34.39% | 1.2698 |
| Decline advice that would repeat an ending | 122 | 267 | 35.32% | 1.2694 |
| Skip only identical advice on consecutive visits | 143 | 247 | 34.39% | 1.2698 |

Compression uses the first 632,334 story tokens per arm with the production tokenizer and zlib level 9. The effect is tiny. New paragraph share counts words in paragraphs absent from the first circuit. A different ending can still use a familiar paragraph.

Mara visited the queue at chapter 161 and saw the gloves at 162. Her next chance to tell Rafi came at 472, after his second visit at 379. In the [six-circuit run](trial-six.jsonl), the remaining payoff arrived at chapter 753. Both policies eventually used all 144 connections and 146 distinct memory branches. Skipping identical advice on consecutive visits cut immediate repeats from 39 to zero, with 1,038 changed endings in 1,380 returns versus 1,022. Every return answer matched the previous visit. That narrower policy is now the default. Explicitly accepted obligations still take priority.

To reproduce, run from the repository root with a new output name. The saved selection fixes the assignments while production continues.

```sh
PYTHONPATH=. .venv/bin/python research/storylisps_production/persistence/mixed_walk.py trial-repeat trial-first
PYTHONPATH=. hy research/storylisps_production/persistence/long_walk.hy research/storylisps_production/persistence/trial-heard.json
```

## What broke on the longer walks

* **The delivery had not happened.** At chapter 65 of the fifth group, Ula had moved by the time the visitor came back to the long bench. The sampler mistook walking toward Ula for giving her the gift. [Delivery](../../../storylisps/village/edition.hy) now continues until the handoff action commits. The [two-story regression](../../../storylisps/village/test_relay.hy) uses seed 4. Replaying [the original selection](wave-05-selection.json) then finished both circuits.
* **The bag on the café note.** The whole map stopped at chapter 2,036. A detour had put Jay's weighted bag on a note. The ordinary route tried to sort the trays without testing the bag. A detour can no longer start an unplanned sequence with imported cargo. A planned handoff still places, tests and returns the bag. The same failure took only two stories to reproduce at seed 5.
* **Right ending, wrong cloth.** At chapter 2,824, Sue reached the loop ending with Liv's cloth, bypassing her line about using her own. The opportunity had been counted as a recall. Now the sampler plans the specific decision as well as the ending and records a recall only after committing that decision. [Two regression tests](../../../storylisps/village/test_continuity.hy) cover the bag and the cloth.
* **Which loop?** Mae's blue loop lets Noel count a signal by touch. A different two-knot loop lets Ivy and Mara practise letting go. The player asking who has the loop deserves a single answer. The [offline audit](verify_campaign.py) now compares gift names and questions with the actual command parser. It caught three further pairs when articles were stripped. All four pairs have distinct names now.
* **Where will we meet?** A promise to help “at the next activity” is hard to keep track of when the activity might be hundreds of chapters away. I revised 48 promises to name an actual meeting place, then replayed the edited files. The receipts record the hashes they replace.
* **Nine missing responses.** Nine editor requests timed out together. I checked their source endings, neighboring paragraphs and choices locally, revised eight and [replayed all nine](releases/local-witness-review.json). In one, Deniz had addressed Rosa as if Rosa had received Femi's square. The visitor had received it. The revision says so. No timed-out request was reissued. The ledger retains $1.83386625 in reservations for them. Two other editor responses hit the output limit and also needed local review.

## How to read the results

The groups partition **destinations**. A source or a meeting can appear in several groups. The first group has 144 assignments and 276 stories. Summing chapters over groups would double count stories. The [group checker](check_groups.py) runs the saved selections again with the edited rules, then [checks the transcripts](trace_walk.hy) against the actual origin, meeting, outcome and reply. A gift question can occur more than twice if a player asks during the puzzle. Each reply before the handoff must still give the old answer.

Across [all twelve paired groups](groups.json), 1,695 of 1,728 destinations used their connection in two circuits. In release order the counts out of 144 were 143, 141, 143, 140, 142, 142, 142, 139, 140, 140, 143 and 140. The groups used a different itinerary from the complete village, where eight fewer destinations fired within the same number of circuits.

The comparison holds the seed and the set of available stories fixed. Both arms remember ordinary visits, prefer less-played endings and have access to the older portable routes. The control removes the six new kinds of connections. Gifts change the itinerary, so a different ending in this comparison need not be caused directly by a remembered event. The separate directed replays vary the earlier history at a known later choice. They check reachability, presence, custody and answers. Neither test can establish that every line of dialogue is convincing.

## Production cost and review

The [ledger summary](campaign-costs.json) counts 3,381 Terra Flex responses, including two incomplete edits. Using the rates saved with the jobs, the two pilots cost $0.15, production writing $13.07 and editing $15.36. That totals **$28.58 estimated usage**, or **$30.42 including the nine timeout reservations**. The cap was $50. These are estimates from usage records, not a provider invoice. Local editing, tests and sampling are excluded. The cache was used on 3,353 responses. Of 65,467,967 input tokens, 27,471,619 were cached. The long pair-specific story texts still cost money.

Of 1,664 completed editor decisions, 1,601 proposed a revision, 45 kept the draft and 18 held it. A revision could be a single word. The initial twenty witnesses and earlier pilots were reviewed locally. A passed replay did not protect a draft from a further edit. The judgment checks include speaker presence, words outside the shared list, repeated openings, whether the action remains possible and who could have known a fact.

| Witness brief | Lines | With a question | End in a question |
|---|---:|---:|---:|
| Last 80 assignments before the change | 161 | 76 | 49 |
| First 80 after discouraging generic questions | 162 | 14 | 1 |
| First 80 inviting a short exchange or a pointed question in selected jobs | 162 | 40 | 8 |

The second prompt overcorrected. The third brought back more back-and-forth without returning to an invitation at the end of every other scene. Compare the listed targets in the ledger summary. This measures punctuation in different stories under successive briefs. It cannot establish a gain in reader preference.

The [directed audit](verified.json) covers 1,726 files and 3,817 branch replays, including distinct meeting outcomes for reports. Tara's boat and Oona's wheel are built into the runtime and tested separately. The file-based connections add **298,301 story tokens** across their authored alternatives, excluding questions, answers and the base stories. The combined reference vocabulary and authored fields use **5,925 forms**. The opening “Beside the board” still appears 19 times in gift scenes. Distinct strings alone overstate variety.

## Repeat the offline experiments

Run from the repository root with Hy on the path. The comparison writes its chapter logs under `storylisps/.samples/village/mixed/`. Give it a new name on each run. The saved selection fixes seed 27 and the order of the 1,728 story identifiers. The longer run compares two advice policies with all connections installed. It is separate from the comparison with connections disabled.

```sh
PYTHONPATH=. .venv/bin/python research/storylisps_production/persistence/check_groups.py
PYTHONPATH=. .venv/bin/python research/storylisps_production/persistence/mixed_walk.py rerun village-final
PYTHONPATH=. hy research/storylisps_production/persistence/trace_walk.hy storylisps/.samples/village/mixed/rerun/enabled.jsonl.gz
PYTHONPATH=. hy research/storylisps_production/persistence/reading.hy storylisps/.samples/village/mixed/rerun/enabled.jsonl.gz
PYTHONPATH=. hy research/storylisps_production/persistence/long_walk.hy research/storylisps_production/persistence/village-final.json
```
