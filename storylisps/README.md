# Storylisps

The default session runs SHRDLU's historical English grammar and Micro-Planner
in a Hy implementation of the MacLisp runtime. SHRDLU answers first. On a
complete command that reaches a language gap, Storylisps tries saved rules,
then asks GPT-6 Luna to write one. Extensions run against the same Planner
database as the original commands.

## Play

This workspace has the reference files at `storylisps/.shrdlu-reference`.
Start from the repository root with Hy 1.3.1.

```sh
hy -m storylisps --api-key-file .API_KEY
```

You can also use `OPENAI_API_KEY`, or start with `--offline` to play and teach
rules by hand. End commands with punctuation. The historical monitor recognizes
the two-space acknowledgement for an unfamiliar word. Type `/look` to inspect
the world, `/rules` to list the loaded extensions, and `/quit` to leave.

On a fresh checkout, pass `--archive /path/to/shrdlu-1971-restaurado` or set
`SHRDLU_ARCHIVE` to the restoration checkout. Storylisps loads the archive's
manifest, including its documented reconstruction and correction files.
The historical grammar and world files stay in that checkout or the local
ignored reference directory. The port runs headless.
[Restoration source and provenance](https://github.com/SamuelRusselPereira/shrdlu-1971-restaurado/tree/main/11_interpretador_c) ·
[Original MIT report](https://dspace.mit.edu/entities/publication/3406b826-5a41-4b72-9430-7876c0d5405e)

## Saved rules

When a new rule executes successfully, it joins the running session and is
saved to `storylisps/.learned-rules.sqlite3`. Each row records the accepted
Lisp form, its triggering command, whether it came from Luna or `/teach`,
and the acceptance time. New sessions load these forms before play.
SHRDLU still gets the first attempt at each new command. Use
`--rule-log PATH` for a separate library or `--session-only` for a fresh
extension set that lasts only for the session.

## Puddles and Pirates

```sh
hy -m storylisps --world puddles --offline
hy -m storylisps --world pirates --api-key-file .API_KEY --luna-stats
```

- In Puddles, play Lily across eight park locations. Try the stepping stones,
  help Ada find a mitten, float a boat in the still pool or send it downstream,
  fix a pinwheel, or save the gardener's flowers. Boots protect the shoes from
  splashes, and the towel wipes away dirt. Return to the bench and show Mum
  clean shoes to finish. [Puddles baseline](../storyworlds/worlds/puddles.py)
- In Pirates, explore nine places in Lily and Tom's living-room voyage. Raise
  a flag at the lookout, use the shells to chart a channel, launch a cardboard
  boat, or take a toy turtle to its berth. Bring an electric light to search the
  cave. You can leave a coin for the next explorer before showing Tom the
  treasure.
  [Pirates baseline](../storyworlds/worlds/pirates.py)

Ask `WHAT CAN I DO?` for local actions. Questions such as `WHO IS HERE?`,
`WHERE WAS I BEFORE THIS?`, and `WHY DID THAT MATTER?` read the current scene
or the committed history. Each world also answers questions tied to its
mechanics. For example, Puddles can predict whether a jump will wet the shoes,
and Pirates distinguishes what is currently in the chest from what you found
there earlier.

Familiar commands run through the simulator first. When an unfamiliar command
reaches Luna, its rule runs on a copy of the scene under the same reach,
inventory, and action checks. Successful rules go into the SQLite log for
that world and load in future sessions, including offline play. `/rules`
shows what the current world learned.

### Pick a starting problem

```sh
hy -m storylisps --world pirates --premise bottle-letter --offline
```

| Puddles | Pirates |
| --- | --- |
| `classic` · play and bring clean shoes back to Mum | `classic` · bring the shoebox treasure back to Tom |
| `missing-mitten` · find Ada's mitten or lend her a spare | `turtle-rescue` · free the turtle and bring it to Tom or its berth |
| `boat-day` · send a paper boat downstream or keep it in the still pool | `lost-channel` · draw a route for Tom or guide him with the flag |
| `flower-flood` · drain the flooded bed and prop or move the flowers | `harbor-race` · open the gate or make a raft that can pass the reef |
| `robin-visit` · wait for the robin or fetch seed for the tray | `bottle-letter` · leave a reply or find out who sent the note |

Ask `WHAT AM I TRYING TO DO?` for the current premise's goal or
`WHAT SOLVED THE PROBLEM?` after completing it.

### Sample playthroughs

```sh
hy -m storylisps --samples 15000 --seed 27 --summary
hy -m storylisps --samples 15000 --seed 27 --unique --jsonl | gzip > story-samples.jsonl.gz
hy -m storylisps --samples 100 --seed 27 --unique-plot
hy -m storylisps --world pirates --samples 4 --seed 27 --sample-luna --luna-stats --jsonl --api-key-file .API_KEY
```

Every sample starts from a fresh scene. The sampler visits all five premises
per world in each cycle. In `classic` it explores available actions and
traversable exits before guiding the player to an ending. In the other
premises it picks a primary resolution and chooses the next step from the
current scene and remaining prerequisites. It asks questions during and after
play. Use `--world` or `--premise` to narrow the sample. `--sample-luna` tries
an unfamiliar command when a matching opportunity arises. Each run starts
with an empty rule set. If the unfamiliar command produces no action, the
sampler tries the known form so the run can continue.

The JSONL includes the transcript, question-answer pairs, premise, plot
resolution, ending, named story events, and any rules learned. `--unique`
prints one complete transcript for each different ending or set of story
events. `--unique-plot` groups outcomes by premise and primary resolution.
Walking order, repeated actions, questions, and paraphrases leave both counts
alone. `--summary` reports both counts over the requested number of attempts.

### Luna cache and Flex

Luna requests use Flex with a 120-second request timeout. The explicit
30-minute prefix cache holds stable authoring instructions and world
vocabulary. The current scene, learned rules, and new command follow the
cache breakpoint. `--luna-stats` writes the served tier, elapsed seconds,
and cache token counts to stderr so stdout can remain JSONL.

In a historical SHRDLU session, the first Flex request wrote 1,281 tokens
to the prefix cache and the next request reused all 1,281. Both learned rules
executed in the original Planner.

### Adventure verification · 2026-11-27

All six offline routes in the first prototype reached their endings. In live play, Luna wrote
`cannonball into` and `spring into` rules for Puddles, and `click on` and
`lift the lid of` rules for Pirates. Both sessions finished. A fresh
offline Puddles session reused the saved `cannonball into` rule and
kept Lily's shoes dry. Two measured Puddles requests were served on Flex,
each reusing 1,465 input tokens in 8.52 and 8.36 seconds respectively.
Two live Pirates samples also finished. Their three Flex calls each
reused 1,559 input tokens and took 4.62 to 8.88 seconds.

```sh
hy -m storylisps.adventures.test_adventures -v
```

### Expanded worlds experiment · 2026-11-27

Seed 27 completed all 30,000 attempts and found 3,558 distinct outcomes.
The deduplicated corpus contains 14,207 question-answer pairs. Both worlds
reached all three endings. The sampler found another 1,228 outcomes between
the 5,000th and 15,000th attempts per world.

| Attempts per world | Distinct Puddles outcomes | Distinct Pirates outcomes |
| ---: | ---: | ---: |
| 100 | 92 | 68 |
| 1,000 | 573 | 372 |
| 5,000 | 1,524 | 806 |
| 15,000 | 2,374 | 1,184 |

In a separate live run, all eight samples finished. Seven reached an opportunity
for Luna, and all seven learned and executed a rule. Luna interpreted “Crease
the scrap paper into a boat” as folding it, and “Set the trapped turtle loose”
as lifting the cushion to free it. All seven API calls ran on Flex. Warm calls
reused 2,182 tokens in Puddles and 2,319 in Pirates.

Local files from that run.
[Deduplicated corpus](.samples/puddles-pirates-seed27.jsonl.gz) ·
[Counts](.samples/puddles-pirates-seed27-summary.json) ·
[Live transcripts](.samples/luna-flex-seed27.jsonl) ·
[Flex measurements](.samples/luna-flex-seed27.log)

### Plot diversity experiment · 2026-11-28

The earlier 3,558 count measured combinations of side events and endings.
Each classic playthrough still revolved around clean shoes or paper coins.
The new sampler balances five premises per world and counts the premise and
its primary resolution separately from the detailed event record.

| World | Completed runs | Premises | Premise and resolution pairs | Detailed outcomes |
| --- | ---: | ---: | ---: | ---: |
| Puddles | 15,000 | 5 | 9 | 1,504 |
| Pirates | 15,000 | 5 | 9 | 1,200 |

A live run completed one sample per premise. Luna learned and executed ten
unfamiliar commands, including “Make a raft out of the spare cardboard” and
“Scoop the leaves out of the drain.” Flex reused 2,340 cached prefix tokens
on warm Puddles calls and 2,475 on warm Pirates calls.

[Six stories in prose](.samples/diversity/six-stories.md) ·
[Eighteen representative playthroughs with Q&A](.samples/diversity/plot-playthroughs.md) ·
[Counts](.samples/diversity/summary-seed27.json) ·
[Deduplicated transcripts](.samples/diversity/distinct-playthroughs-seed27.jsonl.gz) ·
[Live run](.samples/diversity/luna-live-seed27.jsonl)

## Village adventures

For a continuous walk through the 1,728 published stories, run
`hy -m storylisps.village.edition --sample --prose`. Stop with Ctrl-C or add a
count after `--sample`. [Read the six-story pilot](../research/storylisps_production/relay-walk.txt)
or see the [connection master plan](village/CONNECTIONS.md) and [API workflow](village/RELAYS.md). For memories across circuits
and an optional save file, try [persistent sampling](village/README.md#persistent-sampling).

The village's playable checks use the Adventure runtime and sampler. The Hy
fact modules supply streets, people, and starting conditions. Each registered
check adds an episode with goals, actions, dialogue, and state-based answers.

```sh
hy -m storylisps.village.sampling --world from-stone-arch --sample 20 --unique-plot
hy -m storylisps.village.checks.check_058 --play
```

See the [village story catalogue](village/README.md) for the playable checks and
their saved walkthroughs.

## Linked worlds

```sh
hy -m storylisps --linked --offline
hy -m storylisps --world street --offline
hy -m storylisps --world alderbank --offline
hy -m storylisps --linked --samples 160 --seed 27 --summary
hy -m storylisps --linked --samples 160 --seed 27 --unique --jsonl
hy -m storylisps --linked --samples 3 --seed 0 --sample-luna --api-key-file .API_KEY --luna-stats
```

The park exit is by the bench. From the crossing on the Street you can enter
the Library, `GO TO ALDERBANK`, or head to the blue doorstep and `GO HOME` to
join Tom on the sofa. Gateways stay open after local endings.

- Help Mrs Reed find her library card under the bus timetable. Then `OFFER TO
  RETURN THE BOOK FOR MRS REED`. Check it in with the librarian, and `GIVE THE
  RETURN RECEIPT TO MRS REED` back at the crossing.
- On Alderbank's Wren Lane, help Ida Vale protect the Hall notice in *Rain on
  the Rail*. `ASK IDA FOR A MENDING REMINDER` and `POST THE MENDING REMINDER ON
  THE COMMUNITY BOARD` in the Library foyer. Examine the board to read the time.
- Pick up the Puddles paper boat from the still pool and take it home. It fits
  between the bricks at the Pirates harbor gate. Or fold a boat in the Library
  workshop. That boat can take the channel past the painted shells once you draw
  the chart. You can take a boat back after the race.

The sampler chooses whether to help Mrs Reed or Ida, who keeps the lost sketch,
which boats to carry, how to finish the race, and where to go afterward. Try
`WHERE DID I GET THE WORKSHOP BOAT?`, `WHERE IS MRS REED'S RECEIPT?`, or `WHAT
SOLVED THE PROBLEM IN ALDERBANK?` from another world. The sketch and the errands
keep their state when you leave. You can finish the Library errands after
settling the sketch.

Worlds declare their gateways with a local departure room, a destination
world and arrival room, and player-facing names. The shared runtime checks
that the exit is reachable, moves carried items by their original identity,
and retains each world's scene state. A destination can declare an alternate
name or description for an arriving object. The journey remembers crossings
and acquisitions. Luna can learn new phrasing for an exit using the same
`go` action as room travel. Its accepted rule is saved in the departure
world's rule log. A crossing is the last step of a single rule so the next
command can resolve names against the new scene.

### Linked journey experiment · 2026-11-28

Seed 27 completed 160 journeys with 488 crossings, 84 returns to the park,
and 22 distinct linked outcomes. All 46 runs that brought the paper boat
used it to pass the gate. The other 114 either opened the gate or made a raft.
In three live Flex runs, Luna learned and executed eight of nine unfamiliar
commands, including the street-to-house crossing in all three. The sampler
used the ordinary command when Luna skipped one harbor phrase.

[Readable playthroughs](.samples/linked/playthroughs.md) ·
[Counts](.samples/linked/summary-seed27.json) ·
[Live Luna playthroughs](.samples/linked/live-playthroughs.md)

### Neighborhood integration · 2026-12-02

[Two readable playthroughs](.samples/integration-20261202/playthroughs.md) ·
[1,000-run summary](.samples/integration-20261202/linked-summary.json) ·
[State checks](.samples/integration-20261202/checks.json)

The [sampled vocabulary](vocabulary/README.md) freezes 4,176 word forms for comparing future runs and records what a 4,000-word cutoff would lose.

## Library and the Terra authoring trial · 2026-11-28

```sh
hy -m storylisps --world library --offline
hy -m storylisps --world library --samples 50 --seed 27 --summary
```

The Library is also accessible from the crossing in linked play. Lily finds
a lost sketch and can hand it to the librarian or put it in the returns tray.
Both actions change the sketch's stored location. Ask `WHO HAS THE SKETCH?`
or `WHERE IS THE SKETCH?` after choosing. In linked play, the whereabouts
question can still read the result from the street.

GPT-6.1 Terra authored the module and two test walkthroughs using the
Storylisps runtime and Street as context. Both calls reported Flex.

| Call | Input tokens | Output tokens | API time | Estimated cost |
| --- | ---: | ---: | ---: | ---: |
| First draft | 8,015 | 1,649 | 18.021 s | $0.00905 |
| Repair | 9,473 | 1,633 | 11.026 s | $0.00532 |
| Total | 17,488 | 3,282 | 29.047 s | $0.01437 |

The first draft left a placeholder in the ending and had an incomplete
answer function. The repair reused 7,367 cached input tokens and passed
both walkthroughs before local integration. Integration registered the
world, connected the street exit, made the optional workshop boat a real
item, and added custody questions to the sampler. All 50 offline samples
finished, with 25 taking each custody path. The estimate covers the two
Terra requests. [Flex pricing](https://developers.openai.com/api/docs/pricing?latest-pricing=flex)

[Two walkthroughs](.samples/terra-library/walkthroughs.md) ·
[Usage and cost record](.samples/terra-library/summary.json) ·
[Offline sample counts](.samples/terra-library/offline-samples.json)

The linked CLI also carried a workshop boat to Pirates and traced it back to
the Library. On the return visit, a rule installed with `/teach` put the
sketch in the tray. The street could still report its location.
[Compatibility transcript](.samples/terra-library/linked-compatibility.txt)

### Library in the linked sampler · 2026-11-28

```sh
hy -m storylisps --linked --samples 1000 --seed 27 --summary
```

All 1,000 offline journeys finished in 1.8 seconds locally. The sampler
reached 88 combinations of choices and endings. In the first 160 journeys,
it reached 76 combinations. The earlier 160-run park-to-house experiment
reached 22. The sketch went to the returns tray 517 times and to the
librarian 483 times. Every custody answer in Pirates matched the recorded
Library outcome. All 497 workshop boats that reached Pirates could be
traced back to the Library. The checker matched 9,484 question records
against their transcript turns.

Both live Flex journeys finished. Luna learned “File the sketch in the
returns tray” and “Entrust the sketch to the librarian.” The resulting
custody was still queryable from Pirates in both journeys.

[Two readable journeys](.samples/linked-library/two-playthroughs.md) ·
[All 88 outcomes](.samples/linked-library/playthroughs.jsonl) ·
[Sample counts](.samples/linked-library/summary-1000.json) ·
[Live run](.samples/linked-library/live-playthroughs.jsonl)

## Historical verification · 2026-11-27

```sh
hy -m storylisps.historical.replay
hy -m storylisps.historical.test_runtime -v
```

All 46 answers match the round-16 emulator transcript after normalization
of case and punctuation. Against the printed thesis, 36 answers match
exactly under the same normalization, five include extra text, and five
differ. These are also the restoration's documented differences. The
replay fails if any turn attempts to call Luna.
[Reference answers](https://github.com/SamuelRusselPereira/shrdlu-1971-restaurado/blob/main/10_moby_rodando/RESULTS_EN.md)

Ten additional prompts from the restoration also matched its captured answers.

In a live run, Luna wrote a toggle rule for the red cube. A fresh offline
session loaded the saved rule and used the same procedure twice. SHRDLU's
original box query found the red cube after the first use and saw it removed
after the second. The rule log contained one acceptance.

The MacLisp compatibility layer follows the restoration's MIT-licensed
C interpreter. See [its license](historical/LICENSE-restoration).

### Shortened dialogue with Luna enabled · 2026-11-27

The pasted 42-turn excerpt matched all 42 archived emulator answers after
normalizing case and punctuation. Of those, 33 matched the printed-thesis
answers under the same comparison. The historical grammar answered every
turn, including defining and building a steeple. Luna received zero calls.
[Reference answers](https://github.com/SamuelRusselPereira/shrdlu-1971-restaurado/blob/main/10_moby_rodando/RESULTS_EN.md)

SHRDLU gave the count of three directly when asked about things on top of
green cubes. Sending the excerpt's standalone `2` anyway started a word
lookup and stalled a literal replay. The successful run omitted that unasked
choice and sent the two-space acknowledgment after the unfinished steeple
question. The restored engine also reported two large blocks behind a pyramid
and four objects bigger than every pyramid and narrower than their supports.
The printed answers list three blocks and one object, respectively.

After the excerpt, `Toggle superblock between the box and the table.`
called Luna once and saved the following rule to a separate test log.

```lisp
(rule (toggle ?toy between the box and the table)
  (if (at ?toy table) (put-in ?toy box) (put-on ?toy table)))
```

The Planner reported that `superblock`, the object named during the excerpt,
moved from the table to the box and back on the repeated command. The second
use made no model call. A fresh offline session loaded that same rule and
used it on the red cube in both directions.

## Compact Hy baseline

Use `hy -m storylisps --compact` to run the earlier baseline.

[The world](world.hy) uses the archived
`ATABLE` geometry, box walls and dimensions, and hand position. Its initial
assertions match the 73 in Appendix F, including the original difference
between the logical and geometric positions of B1 and B2. The archived
MacLisp prints these quantities in octal.
[Thesis and Appendix F](https://dspace.mit.edu/entities/publication/3406b826-5a41-4b72-9430-7876c0d5405e) ·
[Decoded world data](https://github.com/SamuelRusselPereira/shrdlu-1971-restaurado/blob/main/09_moby_dump_extraido/atable.txt)

| Original rule family | Behavior in Hy |
| --- | --- |
| `AT`, `SUPPORT`, `CONTAIN`, `ON`, `CLEARTOP` | Positions, direct support, transitive containment and support, and clearing a top |
| `GRASP`, `PICKUP`, `UNGRASP`, `GET-RID-OF` | Grasping in place, raising, releasing on a support, and setting an object aside |
| `FINDSPACE`, `MAKESPACE`, `PUTON`, `PUTIN`, `PACK` | Collision and reach checks, clearing, placement, and packing or repacking a group |
| `STACKUP`, `STACK`, `PART` | Stacking blocks by footprint with a pyramid at the top, and naming and building a stack type |
| `LOC`, `MORE`, `CALL`, event queries | Spatial and dimensional comparisons, object names, prior supports, and what the planner did and why |

The compact baseline implements these domain rules directly in Hy. It uses a deterministic
free-space search and a compact English grammar. Exact historical execution
still relies on the original MacLisp grammar, general Micro-Planner engine,
random space search, and display. Different placements can change later
spatial answers.
[Thesis-era blocks procedures](https://github.com/SamuelRusselPereira/shrdlu-1971-restaurado/blob/main/07_its_vault_SHRDLU_original/z.blocks)

## Extensions in both baselines

In historical mode, an unknown word, a parser failure, or an undefined
action can send a complete command to the extension layer. Storylisps
answers the archive's word and debugger prompts internally before trying
saved rules. If it needs a new rule, Luna receives the failed command, the
original diagnostic, and the current scene. Ambiguous references and
impossible moves keep SHRDLU's answers. The unfinished steeple question
still uses the original two-space prompt.

The live command `Take the red cube in your hand.` reached the debugger
before this change. With the new handoff, Luna saved
`(rule (take ?toy in your hand) (take ?toy))`, and the original holding
query returned the red cube. Repeating the learned command made no further
model call.

Luna receives the command, scene, and existing rule forms. The engine checks
that a proposal matches the command and gives Luna one retry with the
validation error. The session commits effects only after the full command succeeds. The
historical baseline runs learned actions through the original Micro-Planner
and rolls back its state if an action or the save fails. The compact baseline
uses a copy of its Hy world. Baseline answers about ambiguity and physical
impossibility take precedence.

You can also supply a procedure by hand in offline mode.

```text
Toggle the small red cube.
/teach (rule (toggle ?toy) (if (at ?toy box) (move ?toy table) (put-in ?toy box)))
Toggle the small red cube.
```

Rules can also test locations or marks, add or remove named marks, and call the
same grasp, clear, and placement operations as the baseline.

## Thesis-era replay

In the compact baseline, all 73 starting assertions matched Appendix F in a normalized fact-by-fact
comparison. With Luna disabled, the native session responded to 45 of 46
published inputs. The unfinished question at turn 39, before the player
defines the new stack term, reached the extension hook. The replay checks
which inputs reached the baseline. The wording and some answers differ from
the thesis, including the objects reported by the final spatial query.
[Reference dialogue and archival comparison](https://github.com/SamuelRusselPereira/shrdlu-1971-restaurado/blob/main/10_moby_rodando/RESULTS_EN.md)

In a live run Luna wrote the following rule on the first unknown toggle.
The red block went into the box and back onto the table. The small red cube
used the same procedure and stayed in the box. The opening ambiguity was
handled locally.

```lisp
(rule (toggle ?toy between the box and the table)
  (if (at ?toy box) (move ?toy table) (put-in ?toy box)))
```

Run the local checks with `hy -m storylisps.test_blocks -v`.

## Live run · 2026-11-27

The following run used the earlier four-toy scene.


The seed could pick up a block and ask which pyramid the player meant. The
first three Luna proposals for the toggle command had two pattern mismatches
and one working rule. After adding a validator-guided retry and a pattern
example to the prompt, a fresh session produced the exchange below.

```text
> Toggle the big red block between the box and the table.
Learned (rule (toggle ?toy between the box and the table) (if (at ?toy box) (move ?toy table) (move ?toy box)))
OK.
> Look.
A table with a box on it. The big red block is in the box. The small green block is on the table. The blue pyramid is on the table. The yellow pyramid is on the table.
> Toggle the yellow pyramid between the box and the table.
OK.
> Toggle the big red block between the box and the table.
OK.
> Look.
A table with a box on it. The big red block is on the table. The small green block is on the table. The blue pyramid is on the table. The yellow pyramid is in the box.
```

One installed procedure handled two toys and both branches. The seven local
checks also cover a retry, clarification, marks that last through the session,
and rollback of both a movement and a mark when a later action fails.
