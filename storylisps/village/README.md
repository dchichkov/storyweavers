# Alderbank village

A compact, executable Hy backstory for future Storylisps worlds.

The village has 1,728 fact modules across 12 districts. Its 144 residents include 58 children, 72 working-age adults, and 14 elders. Each module provides 1,000 attribute values. The files range from 7,480 to 8,515 bytes.

## Brief

- Define an uncomplicated fictional suburb in runnable Hy. Use short English names and single-word Lisp values.
- Include streets, buildings and addresses, places, possessions, pets, and the people at each address. Give residents ages, ties to other people, belongings, and appearances that vary with the seasons.
- Target 1,728 fact modules of roughly 2–10 KB each. Each module should contain about 1,000 attributes or Lisp expressions. Each attribute should be interpretable by the runtime.
- Include 144 residents at roughly 40% children, 50% working-age adults, and 10% elders. Keep addresses, ownership, kinship, and geography consistent across files.
- Make these facts usable as backstory for Terra when it authors Storylisps worlds.
- Report progress as the village grows. Have a subagent build or connect a Storylisps scene for about every ten new facts. Address any integration problems those checks expose.
- Keep the check stories and their transcripts. Aim for the richness of Puddles and Pirates in the playable stories. Use full sentences in their Hy source, with developed scenes, dialogue, and consequential choices grounded in the village's facts.

[Authored village plan](PLAN.md) · [Street, household, pet, and site definitions](districts.py) · [Alderbank pilot households and sites](alderbank.py)

## Run and query

From the repository root with Hy installed:

```sh
PYTHONPATH=. hy storylisps/village/facts/alderbank/ida-vale.hy
hy -m storylisps.village.catalog ida-vale alderbank-event-card --context spring-dusk --hops 1 --limit 8
hy -m storylisps.village.audit --complete
```

A fact file runs `defentity` from [the village DSL](dsl.hy). Forms such as `(link :home :four-wren-lane)`, `(permit :shift :ida-vale)`, and `(slot :covered-end :cover :full)` declare relations that worlds can query. The `axes` form names the attributes in each `at` row. Forty single-word keywords across a baseline and 24 season-and-phase contexts give every file 1,000 context-qualified values. A stable feature can have the same value in several contexts. The rows describe starting conditions. A world tracks changes such as a loan, a visitor moving a card, or a change in the weather in its own runtime state.

From a Storylisps world:

```hy
(import storylisps.village.catalog [Village])
(setv village (Village)
      ida (village.fact "ida-vale")
      card (village.fact "alderbank-event-card"))
(ida.attribute "coat" "spring-dusk")         ; "navy"
(village.initial-placement card.id)        ; #("alderbank-notice-board" "open-end")
(card.allowed? "shift" ida.id)              ; True
(village.one ida.id "home")                 ; Fact at 4 Wren Lane
```

For Terra, start with IDs for the cast, site, and important objects. Give it the relevant readable Hy files or pass the catalog packet with the chosen context. A packet carries the same relations, permissions, placements, and selected attributes as the executable sources. Its limit caps how many linked fact records are pulled in.

[The story connection helper](connected.hy) builds a normal Storylisps adventure from selected village rooms, a scene's cast and props, and native `Beat` values. It resolves paths and address aliases through the catalog. A beat can change an object's location or holder, and an answer function can report the resulting state. Authors can supply scene-local props, protect canonical fixtures, and restrict access to selected rooms.

Keep canonical objects with restricted take permission in the scene's fixture list. Express an agreed loan explicitly in a beat. Use scene-specific verbs for plot actions. An ordinary `take` command belongs to the inventory rule. Order specific scene patterns before broader ones that could match the same text.
Put an object name with an apostrophe in an entity slot such as `?thing`. Literal words in rule patterns use Lisp symbols.

Use `:open-holders {"shelf" "on"}` when visitors can examine or pick up an item on a scene shelf. Leave private or closed holders out of that map. The scene's positions still record which holder each item is in or on. Household facts distinguish a hook, desk, shelf, and pet feeding mat.

The [replay helper](checks/replay.hy) can verify the actual ending and post-ending questions for every branch, and print their walkthroughs in Markdown.

## Authoring a batch through the API

[The batch runner](api_batch.py) prepares ten unclaimed primary facts by default.
It reads the real Hy catalog and resolves local people, objects, streets, access
and permissions before each assignment. The shared [authoring brief](api_brief.txt),
runtime, example and vocabulary form one cached prefix. Each request receives
its own premise, earlier titles and fact packet. The first story warms the
prefix. Up to ten requests run at once after that.

From the repository root, use the Python environment with the OpenAI SDK and
`hy` on PATH. The offline code runner uses macOS `sandbox-exec`. It runs the
returned Hy in a temporary copy with networking and access to the working
tree blocked. The API client reads `OPENAI_API_KEY` or the local `.API_KEY`.

```sh
.venv/bin/python -m storylisps.village.api_batch prepare village-001 -n 10 --budget 1 --seed 32
.venv/bin/python -m storylisps.village.api_batch run village-001 --concurrency 3
.venv/bin/python -m storylisps.village.api_batch summary village-001
```

`prepare` is offline. It skips primary facts assigned to other batches and
facts mentioned in unregistered local drafts. Pass
`--focus ID ID ...` to specify the assignments instead of using `-n`.
The default reference is the published vocabulary for the current registry
size. When missing, make a fresh one and pass its path to `prepare --against`.

```sh
hy -m storylisps.village.edition_audit --word-list /tmp/village-words.txt
```

`run` uses Terra medium on Flex. It runs `generate`, `check`, one round of
`repair` on failed drafts and another `check`. Each phase can also run separately.
Only `generate`, `repair`, `run` and the optional `wording` phase can spend money. No standard-tier fallback.
A separate `repair` after another failed check allows one more round. The runner
keeps completed responses, and reserves estimated spend for uncertain requests
instead of automatically repeating them. It retries explicit Flex capacity
rejections. The per-batch USD limit applies to both drafts and repairs. Review
the dated rates in the script before future runs. The estimate uses API token
usage, without billing adjustments.

Look in `storylisps/.samples/village/api/village-001/` for the frozen manifest,
prompt, each attempt, diagnostics and summary. Each passing story has 24 sampled
plays and a command replay of its endings from the roads. The check also tries a
premature finish, records answers and placements at each step, tests return visits
and memory, and checks the combined dictionary against 7,000 forms. Source size
outside 15–25 KB is advisory. Read `stories.txt` and `replays.json` for story
quality, `tours.json` for multi-story journeys, and `combined.json` for the joint
audit. Cross-story item handoffs still need their own design and tests.

`check` builds `village.patch` containing just the passing modules and their
index entries. It leaves the live village alone. Review the Hy and both endings
before applying the patch. Run the full edition audit after integration. A
later batch needs a fresh reference vocabulary when the registry changes.

For an optional vocabulary pass, run `wording village-001` after `check`.
Terra sees selected prose containing new forms. The runner accepts only edits
that shrink a passage's set of unfamiliar forms and checks the main walkthroughs
for identical commands and positions. It also compares stops, endings and events
on the same sampled journeys. It writes a separate review bundle in `wording/`.
Read it before choosing a version. An edit can still change a nuance of dialogue.

For prompt trials, `prepare --brief compare` splits the jobs between the common
brief alone and one extra replay instruction. After changing the common brief,
`prepare village-001 --rebrief` freezes the same assignments under the new
prefix. Use `--rebrief` on the later phases too. Both passes share the original
budget and keep separate evidence.

## Populating the full edition

[Production](production.py) freezes one job per unclaimed primary record, reserving
local drafts and balancing the district counts. [The queue](production_queue.py)
shares at most ten request slots and a single spending ledger across new writing, up to two
gameplay corrections and a prose pass. Only `send` contacts Terra. A larger file
alone never schedules a repair. The current run allows $49.35 for production,
leaving room for the earlier $0.562 pilot under $50. Keep the campaign directory
when resuming. Recreating it would lose the record of prior spend.

The 1,728 slots are filled. The following commands document the production run.
For an incomplete edition, plan once, then run the next three
processes concurrently. The two offline processes need macOS permission to start
`sandbox-exec`. Without `--install` the release command only stages a patch.

```sh
.venv/bin/python -m storylisps.village.production plan
.venv/bin/python -m storylisps.village.production_review --idle 1200
.venv/bin/python -m storylisps.village.production send --concurrency 8
.venv/bin/python -m storylisps.village.production_release --count 40 --watch --install
```

Run `.venv/bin/python -m storylisps.village.production_metrics` to inspect progress.
The ledger, raw responses, checks, text-only stories and release patches live in
`storylisps/.samples/village/api/village-production/`. A file called `drain` in
that directory stops new dispatches after the current calls finish. Move the file
aside to resume. Use `stop-groups` and `end-release` to stop the offline watchers.
For the last partial group, run the release command once without `--watch`.

After the first 296 drafts we reduced concurrency from ten to eight. The sender
waits when live requests and unchecked drafts together reach twelve. The reviewer
checks groups in disposable copies and reports errors for each draft separately.
After an API timeout, `send --recover-timeouts` may repeat the identical request
with the original idempotency key. Both attempts retain their budget reservations
until reported usage is available. A pending request cannot be reissued this way.

Each release screens the Hy forms, checks the source hashes, replays the group
against the latest published vocabulary and samples journeys among its members.
The checks compare the remembered solutions with the original replies. They do
not judge whether a line sounds like the speaker. Read both endings in
`releases/COUNT/stories.txt` when reviewing a batch. Save a full edition audit
after changing handoffs and at the district checkpoints in [the plan](worlds/PLAN.md).

## New playable stories

All 12 districts have 144 stories. Each of the 1,728 fact records has one
story of its own. [Production results](../../research/storylisps_production/report-1728.json)
cover the last 1,024 assignments, the earlier pilot cost, and the final registry.
For a short linked example, read [the two birds](../../research/storylisps_production/birds.txt)
or inspect [each turn and its object positions](../../research/storylisps_production/birds.json).
The [full audit](../../research/storylisps_production/audit-1728.json) records the
endings, commands, questions and entrances for each story. The [final dictionary](../../research/storylisps_production/vocabulary-1728.txt)
contains 5,899 forms. [Linked samples](../../research/storylisps_production/circuit-1728.json)
cover the 70 declared item handoffs. The roads connect all stories.

The new collection has its own [1,728-story plan](worlds/PLAN.md). Enter the village roads at Wren Lane, or start at a published story's opening. Each story has a public entrance and leads back to the same point on the map. The roads connect to the Street, which also leads to Puddles, the Library, and Pirates.

```sh
hy -m storylisps.village.edition --list
hy -m storylisps --world village-roads --offline
hy -m storylisps.village.edition --world alderbank-boat --offline
hy -m storylisps.village.edition --sample --prose
hy -m storylisps.village.edition --sample 6 --start kingfisher-tara-crow-toy-boat --prose
hy -m storylisps.village.edition --sample 24 --summary
hy -m storylisps.village.edition --sample 24 --solo --summary
hy -m storylisps.village.edition --sample 10 --linked --stops 3 --summary
hy -m storylisps.village.edition_audit
```

From the Street crossing in linked play, type `GO TO THE VILLAGE ROADS`. Try `HOW DO I GET TO THE TASTE IN THE CUP?` for the next step, then enter the named story at its public entrance. You can take carried items across the map and return to a story after leaving it. `WHAT SOLVED THE PROBLEM IN THE TASTE IN THE CUP?` uses the memory of that episode. To let Luna learn alternate wording during play, use `--api-key-file` or set `OPENAI_API_KEY`.

The collection audit walks from the Street to each entrance, checks that the command rules recognize every authored action, replays authored and sampled endings, and tests that stories keep their state when revisited. It combines the frozen vocabulary with authored descriptions and replies, including imported objects and descriptions that change during play. Replay and sampler replies join the same list. The audit fails above 7,000 word forms.

**Continuous sampling is the default for the published edition.** Bare `--sample` walks until interrupted. A count limits the total chapters. Each chapter is emitted immediately. Use `--prose` for a reading copy or `--jsonl` for one record per chapter with story, turns, passage cargo, connection type and circuit number. `--start` selects the first story. Repeated `--world` or `--district` options restrict the whole walk. The next circuit reopens the puzzles and keeps remembered visits, delivered gifts, outstanding promises, marks and reports. Use `--fresh` to reset the game at each circuit and skip the persistent rules. `--solo --sample N` restores independent samples per world.

The sampler follows [authored relays](RELAYS.md) and older portable links to unvisited destinations when possible. A road-only transition carries memory without claiming an authored payoff. In manual play, ask `WHAT CAN I DO?` at the entrance after finishing a source, collect its gift, then ask `WHERE CAN I USE WHAT I'M CARRYING?` on the roads. At the matching target ending, try `WHAT CAN I DO?` again.

Explicit `--stops N` selects the original fixed-length tour benchmark with its original 70-route scheduling policy. It makes one journey per sample. It walks the roads between stops, plays them in the same session, and asks about earlier stops as it goes. It can seek out an item when a later stop could use it, gives that stop more weight once the item is in the pack, and tries the resulting action when it arrives. When the selection has more stories than stops, one in four journeys can reserve two stops for a handoff. The sampler rotates through the handoffs available within the selection, chooses other stops as it goes, and chooses each move from the live story state. Use `--district` to list or sample a district. Use `--world` more than once to pick specific stories. Omit `--summary` to read the dialogue and commands.

Both samplers can vary a step when a story declares several legal actions that advance it. In One More Way to Play, either card can be inspected with the single permitted look.

On the village roads, ask `Where can I use what I'm carrying?` to find story entrances where an item in your pack can help.

## Persistent sampling

The [connection master plan](CONNECTIONS.md) assigns one live incoming opportunity to each of the [1,728 destinations](connection-plan.tsv). [Read six examples from a sampled walk](../../research/storylisps_production/persistence/walk-scenes.txt).

Continuous walks remember earlier circuits by default. The explicit `--persistent` flag still works. To continue after stopping, add `--state PATH`. The save checks the selected stories, seed, start and published connection rules. A changed set of rules requires a new save. Run the same command twice with the same file to see the next four chapters. Use a new filename to start over.

```sh
hy -m storylisps.village.edition --sample 4 --seed 0 --prose \
  --state storylisps/.samples/village/oona.json \
  --start kingfisher-tara-crow-toy-boat \
  --world kingfisher-tara-crow-toy-boat --world birchfield-iona-bell-cloth-bag \
  --world birchfield-oona-bell-water-bottle --world birchfield-oona-bell-cloth-bag
```

For a whole-village walk use `hy -m storylisps.village.edition --sample --persistent --prose`. Use `--jsonl` instead of `--prose` for the questions and state changes. No API is involved. The solo and fixed-length benchmarks keep their existing defaults.

When a witness has advice, the sampler gives new advice priority over its usual preference for a less-played ending. It skips the same advice on consecutive visits. A commitment takes priority over either. The JSON record includes the eligible connection in `opportunity` and the actions that actually happened in `changes`. A report requires a meeting and an explicit telling. A place mark is made at the shared entrance. A promise must be accepted and then kept. [Read the experiment and examples](../../research/storylisps_production/persistence/CAMPAIGN.md).

Each circuit reopens the local puzzles. The [Hy rules](continuity.hy) retain the latest solution for each story, counts of the endings visited, last encounters with named residents present at the ending, and the last observed positions of visible portable objects with their owners present. These are dated observations. An earlier position does not override a later puzzle's starting conditions. When routes are unconstrained, the sampler prefers a less visited outcome. Older portable tours run on the first circuit. A delivered relay gift is recorded once, its question stays answerable, and its pickup is retired.

Two authored consequences go further. Tara's last trip with Liv affects whether Eli draws a journey or moves her boat. Oona can lend the blue wheel from the wind shop after her listening game. The visitor carries the same object, uses it in a later pebble game, then returns it. The shop improvises if the wheel is out. This loan survives circuit changes. Ordinary loose inventory still lasts one circuit. Other residents have encounter records, not a general model of what they know.

Checkpoints contain data only. They are replaced after each completed chapter, before it is printed. Keep the selection, seed, start, story sources and published relays fixed. Resume replays the unfinished circuit silently up to the checkpoint and checks the resulting state. A stop partway through a long circuit therefore takes time to resume. A short sample may stop with a gift in the pack. Do not run two writers on one path.

[Read the short scenes](../../research/storylisps_production/persistence/scenes.txt) · [Experiments and replay instructions](../../research/storylisps_production/persistence/README.md)

## Playable checks

### Alderbank

| Scene | What you do |
| --- | --- |
| [Rain on the Rail](stories/rain-on-the-rail.md) | Talk to Ida and help keep a public notice dry. |
| [The Window Loan](stories/the-window-loan.md) | Ask Salim to lend a garden tool, then bring it back. |
| [The Bakehouse Order](stories/the-bakehouse-order.md) | Ask about the morning count and reserve four rolls for lunch. |
| [The Cycle Claim](stories/the-cycle-claim.md) | Find out where to collect a repaired wheel after a slip lands in the wrong place. |
| [A Ticket at the Boat Store](stories/a-ticket-at-the-boat-store.md) | Find a lost claim ticket, then decide who should keep it. |
| [The Weigh House Delivery](stories/the-weigh-house-delivery.md) | Follow Kit's directions and arrange a dry handoff for a sack of grain. |
| [Door to Door](stories/door-to-door.md) | Get help with a stuck gate before the neighborhood bread swap. |
| [Hay Before Dark](stories/the-hay-basket.md) | Replace Juniper's lost hay and decide where to leave the basket. |
| [Soot's Supper](stories/soots-supper.md) | Free Nora's keys and work out who can feed Soot and who can count the lanterns. |
| [The Walk in the Rain](stories/the-walk-in-the-rain.md) | Find a dry route for Patch or save the map for a better day. |
| [The Spare Cardboard](stories/the-spare-cardboard.md) | Give Pebble somewhere to settle while Mina decides whether to borrow a measuring tool. |
| [The Floury Note](stories/the-floury-note.md) | Deliver a warm loaf or leave it for Jules to collect after dusk. |
| [The Chalk Course](stories/the-chalk-course.md) | Help Rafi prepare a bicycle lap or mark out a walking route. |
| [One Quiet Afternoon](stories/one-quiet-afternoon.md) | Decide where to sow the peas and who will look after them. |

### Birchfield

| Scene | What you do |
| --- | --- |
| [Over to Birchfield](stories/over-to-birchfield.md) | Take borrowed tools across the district boundary and help Iona find a place for the book exchange. |
| [The Bell at Kite Rise](stories/the-bell-at-kite-rise.md) | Help three households agree on their morning route and who will lead it. |
| [The Reading Steps](stories/the-reading-steps.md) | Bring back a picture book or renew it so Edna can finish reading to Ari. |
| [The Map and the Wind](stories/the-map-and-the-wind.md) | Leave directions at the pavilion or arrange for Oona to guide visitors herself. |
| [The Apple Tally](stories/the-apple-tally.md) | Deliver the apple crate at the gate or set the apples out to share at the picnic strip. |
| [The Trestle Bay](stories/the-trestle-bay.md) | Fix the trestle so Tess can work under cover or fold it to clear an aisle. |
| [The Last Slot](stories/the-last-slot.md) | Reserve Tess's shopping on the last peg or take it to her at the shelter. |
| [The Loan Window Bell](stories/the-loan-window-bell.md) | Help Edna check out a clamp, or make a quieter written queue and hold it for her. |
| [The Front Mat](stories/the-front-mat.md) | Deliver Oona's drawing to Tess or leave it in the Bell front window. |
| [The Chalk Instructions](stories/the-chalk-instructions.md) | Help Oona teach her boat game outside or leave a paper version for Mae. |
| [The Room by the Door](stories/the-room-by-the-door.md) | Share Edna's bench as a dry harbor or give her a quiet place to write. |
| [The Lime Fold Entrance](stories/the-lime-fold-entrance.md) | Clear room for a trolley or leave instructions so two neighbors can take turns. |
| [The Route in Chalk](stories/the-route-in-chalk.md) | Leave directions for Edna to follow or walk with her and give her the map. |
| [The Small Measure](stories/the-small-measure.md) | Make a low glove pocket for Ari or a travel roll for the walk home. |

### Coppermead

| Scene | What you do |
| --- | --- |
| [The Loose Handle](stories/the-loose-handle.md) | Mend Tess's bag or show the torn seam at a gathering across the district boundary. |
| [The Room to Try](stories/the-room-to-try.md) | Clear Selma's passage and choose where to put on a shadow play. |
| [The Evening Round](stories/the-evening-round.md) | Host the readings at Safa's home or send the first card around the neighborhood. |
| [The Spare Place](stories/the-spare-place.md) | Serve tea together at the high table or serve it in two places. |
| [The Quiet Reading](stories/the-quiet-reading.md) | File a pond reading now or mark it for a second observer. |
| [The Number on the Rail](stories/the-number-on-the-rail.md) | Make a public guide to two numbering systems or arrange a named handoff. |
| [The Drying Line Game](stories/the-drying-line-game.md) | Play with one hoop in the drying yard or keep the washers' space free and draw a chalk game. |
| [The Folding Screen](stories/the-folding-screen.md) | Help Safa post her chalk game or invite people to hear her explain it. |
| [The Small Mending Circle](stories/the-small-mending-circle.md) | Book a shared mending lesson or arrange one-at-a-time help at Selma's doorstep. |
| [The Pocket Clue](stories/the-pocket-clue.md) | Leave Mira's tactile clue for Selma or pack it for Ravi to try out. |
| [The Quiet End](stories/the-quiet-end.md) | Give Oat and Skip separate spaces or help June run their routines in turns. |
| [Before the Rain](stories/coppermead-before-the-rain.md) | Run Zaki's watering demonstration outside or make a paper version for June's window. |
| [The Empty Label](stories/coppermead-plant-labels.md) | Label two pots while their identity is uncertain and arrange a second look. |
| [Keeping a Record](stories/coppermead-keeping-a-record.md) | Make a public guide from a corner mark or keep the reference in Mika's folder. |
| [The Courier's Window](stories/the-couriers-window.md) | Arrange a pickup for tomorrow or put out a clearly labeled sample today. |

### Dovecote

| Scene | What you do |
| --- | --- |
| [First Flowers in Dovecote](stories/first-flowers-in-dovecote.md) | Help Jo run a flower-color game on the porch or along a loop of real streets. |
| [Three Front Steps](stories/three-front-steps.md) | Gather for one reading or let Tim carry the folder from door to door. |
| [Before the Bell](stories/dovecote-before-the-bell.md) | Open the mending session with one bell or put the welcome card by a quiet door. |
| [The First Tile](stories/dovecote-first-tile.md) | Bring cold tile samples to the class or let the class work from a paper rubbing. |
| [Colors in the Rain](stories/dovecote-colors-in-the-rain.md) | Display a borrowed tile or return it and show the matching petal on a card. |
| [The Pantry Table](stories/the-pantry-table.md) | Leave packets where anyone can help themselves or make a quieter offer from the bench. |
| [The Frame Offcuts](stories/the-frame-offcuts.md) | Use the offcuts to hold the public guide up or steady the seed-sorting table. |
| [The Labels on the Tray](stories/the-labels-on-the-tray.md) | Practice sorting with paper seeds or use the dry seed lot at the door. |
| [The Measure That Fits](stories/the-measure-that-fits.md) | Make a stem-sorting guide for a low board or work in sets of three with Nell. |
| [The Minutes at the Door](stories/the-minutes-at-the-door.md) | Wait while Midge settles or take a counted walk with Rook before Jo's meeting. |
| [The Two Packed Bags](stories/the-two-packed-bags.md) | Help Ivo get a quiet stretch to write or test his clues on a family walk. |
| [The Chalk and the Shuttle](stories/the-chalk-and-the-shuttle.md) | Leave a weaving sample on display or send it with Anna and leave its tracing. |
| [A Corner for Rill](stories/a-corner-for-rill.md) | Help Billy set up work away from the tank or take the measurements home. |
| [The Bench by the Window](stories/the-bench-by-the-window.md) | Set out a touchable pottery lesson or bring a paper guide across to the florist. |

### Eastgate

| Scene | What you do |
| --- | --- |
| [From Stone Arch](stories/from-stone-arch.md) | Scout the real street loop and arrange where Emmett will brief the walkers. |
| [The Eastgate Plan](stories/the-eastgate-plan.md) | Help Faris plan a shared snack table or deliver the parcels door to door. |
| [The Place in Line](stories/the-place-in-line.md) | Help Ned manage the parcel queue while arranging where Nia will collect Bina's box. |
| [The Dispatch Order](stories/the-dispatch-order.md) | Book Faris's parcel into Reem's afternoon round or take it to the repair shed. |
| [The Wait Step](stories/the-wait-step.md) | Test a new handle on a practice board or on the dairy's crate. |
| [The Bench at Gravel Cross](stories/the-bench-at-gravel-cross.md) | Arrange where a waiting neighbour can rest before the bus. |
| [The Thread at the Window](stories/the-thread-at-the-window.md) | Set up a quick mending lesson by the shelter or direct learners to Meg's window. |
| [The Last Two Tickets](stories/the-last-two-tickets.md) | Save two seats for after the show starts or leave one free for another child. |
| [The Boat on the Mat](stories/the-boat-on-the-mat.md) | Help Faris launch his boat in the basin or make a dry display from Reem's drawing. |
| [The Pocket Labels](stories/the-pocket-labels.md) | Help Rana label the pots while keeping Clack and Wolf settled. |
| [The Home Measure](stories/the-home-measure.md) | Share the answer to Ciro's tiling puzzle or pack the pieces for someone else to try. |
| [The Count on Milk Row](stories/the-count-on-milk-row.md) | Follow Cob's choices on a counted walk or record four quiet observations of Flake. |
| [The Painted Mat](stories/the-painted-mat.md) | Work out who painted the rabbit and decide whether it should stay on the mat. |
| [The Different Lengths](stories/the-different-lengths.md) | Help Nia and Meg arrange flowers that leave room for Nia to see out of the window. |
| [Two Doors on the Round](stories/two-doors-on-the-round.md) | Fit a grocery bag to both front-door pegs and decide when Jem and Ned will knock. |

### Fernwick

| Scene | What you do |
| --- | --- |
| [The Names on the Walk](stories/the-names-on-the-walk.md) | Cross into Fernwick and try Ivy's street-name game at the table or on the actual loop. |
| [The Quiet Rehearsal](stories/the-quiet-rehearsal.md) | Give Lake a way to make a storm while Miles rests. |
| [The Lesson for Two](stories/the-lesson-for-two.md) | Set out matching bridge-building kits or share one kit and swap roles. |
| [The Picture Without Words](stories/the-picture-without-words.md) | Let readers add their own interpretation at the library or tell the picture's story together. |
| [The Rain Line](stories/the-rain-line.md) | Keep a bench dry or set up a place to watch where the rain goes. |
| [The Free Wheel](stories/the-free-wheel.md) | Compare a bicycle's sounds at its stand or walk it along the path to hear the difference. |
| [The Backward Letter](stories/the-backward-letter.md) | Print a sign people can read and decide whether to share the backwards proof as a riddle. |
| [The Stamp on the Step](stories/the-stamp-on-the-step.md) | Check the weather and stamp a parcel slip for pickup today or a later hold. |
| [The Garden That Fits](stories/the-garden-that-fits.md) | Miniaturize Ivy's chalk gate in a trough or keep the big gate and save some seed. |
| [The Sound on Cress Lane](stories/the-sound-on-cress-lane.md) | Work out what Ivy heard and agree on a signal the neighbors can recognize. |
| [The Long and Short Way](stories/the-long-and-short-way.md) | Compare how two dogs walk the same path or turn the discovery into a fair boat race. |
| [The Promise at the Door](stories/the-promise-at-the-door.md) | Make time for a short chalk game or give Ewan a time and the first turn tomorrow. |
| [The Dough Card Puzzle](stories/the-dough-card-puzzle.md) | Use Beth's outline to make a public riddle or learn which edge fits the mixing bowl. |
| [The Round Before Rain](stories/the-round-before-rain.md) | Test a new trolley cover or get the books inside before the shower. |

### Gorsewell

| Scene | What you do |
| --- | --- |
| [The Seam Over the Hill](stories/the-seam-over-the-hill.md) | Walk into Gorsewell and sew a soft handle for Lou's pail or a pocket for their brush. |
| [The Extra Minute](stories/the-extra-minute.md) | Spend one spare minute on a group rehearsal or let Kiran use it to lead the children. |
| [The Sound of the Pump](stories/the-sound-of-the-pump.md) | Find out what makes the pump hum and choose how to show the difference to someone else. |
| [The Soup Bell Measure](stories/the-soup-bell-measure.md) | Arrange who takes the next reading and whether Dev will make lunch with Meera. |
| [A Chair for the Corner](stories/a-chair-for-the-corner.md) | Fit a chair foot for a shared lunch or bring lunch to Jemal on his break. |
| [The Long Parcel](stories/the-long-parcel.md) | Pack a sign rail in two pieces for pickup now or keep it assembled for the wide door. |
| [The Two Sides of the Cloth](stories/the-two-sides-of-the-cloth.md) | Sew the patterned cloth into Ott's bag or hang it so both sides can be seen. |
| [The Log Outside](stories/the-log-outside.md) | Teach a pot-sorting game by the garden hut or run a quieter version where Pecan can watch. |
| [The Rope on the Step](stories/the-rope-on-the-step.md) | Try three full swings on Whitepath or invent a rope game both children can play. |
| [The Proof by the Door](stories/the-proof-by-the-door.md) | Watch dough rise through the household chores or bring the earlier rolls home. |
| [The Second Launch](stories/the-second-launch.md) | Repeat a surprising boat test under controlled conditions or demonstrate what a second ripple changes. |
| [The Turn with No Sign](stories/the-turn-with-no-sign.md) | Test a paving seam as a landmark or walk the longer signed loop after the porch light goes out. |
| [The Mark That Stays](stories/the-mark-that-stays.md) | Preserve Sena's jump in tactile bands or draw a sequence Ott can call out. |
| [The Square in the Book](stories/the-square-in-the-book.md) | Brace a folding weaving frame or give Ott's puzzle tray a stiff back. |

### Hazelcross

| Scene | What you do |
| --- | --- |
| [The Clock Lane Turn](stories/the-clock-lane-turn.md) | Cross into Hazelcross with a shared satchel or give Enid a strap she can use with gloves. |
| [The Story That Folds](stories/the-story-that-folds.md) | Let Santi control the pace of Inez's story or let Ruth choose the first picture. |
| [The Height of the Picture](stories/the-height-of-the-picture.md) | Show Hana's drawing from the pavement or help the children add roots at a low frame. |
| [The Page That Opens](stories/the-page-that-opens.md) | Free the original foldout or split a copied picture so two children can play across the stand. |
| [The Tick in the Case](stories/the-tick-in-the-case.md) | Listen for Rosa's clock to start or measure how much time Pio's clock loses. |
| [The Seat by the Gate](stories/the-seat-by-the-gate.md) | Give Oded a speaking turn by the paddock gate or a listening place at the café. |
| [The Color Under the Coat](stories/the-color-under-the-coat.md) | Test a costume swatch under the stage lamp and choose a tactile or high-contrast mark. |
| [The Grip for Two](stories/the-grip-for-two.md) | Fit a low loop for Oded to open the puppet door or practice giving Deniz the cue. |
| [The Fastener in the Cold](stories/the-fastener-in-the-cold.md) | Fit Inez's bag with the last large toggle or make a broad pull others can try. |
| [The Count without a Clack](stories/the-count-without-a-clack.md) | Count all eight beads on felt or wait until the porch is free to count out loud. |
| [The Fold at the Door](stories/the-fold-at-the-door.md) | Fold the full race to carry outside or turn the middle panels into a new game. |
| [The Turning Circle](stories/the-turning-circle.md) | Find room for Ruth to turn the rope or practice timing with it coiled. |
| [The Turn You Hear](stories/the-turn-you-hear.md) | Guide a delivery with a spoken call or a low mark the runner can see. |
| [The Edge of the Paint](stories/the-edge-of-the-paint.md) | Draw a border using the paint comb's spacing or copy Chickpea's scratch marks. |
| [The Mark Made with a Dibber](stories/the-mark-made-with-a-dibber.md) | Test four evenly spaced planting holes or make a guide that works at two widths. |

### Kingfisher

| Scene | What you do |
| --- | --- |
| [The First Dock Note](stories/the-first-dock-note.md) | Walk the loop into Kingfisher and leave directions or help Fia lead the return. |
| [The Echo at Dock End](stories/the-echo-at-dock-end.md) | Let Mo trade a quiet reply with Eli or use a visible turn signal with the group. |
| [The Short Oar](stories/the-short-oar.md) | Test how far a model oar reaches and change its loop or fit a longer oar. |
| [The Bird in the Margin](stories/the-bird-in-the-margin.md) | Compare two sightlines, then confirm one flight or keep both partial sightings. |
| [The View from the Stool](stories/the-view-from-the-stool.md) | Wait for a view below the cart or record what is visible above it. |
| [The First Cup](stories/the-first-cup.md) | Use the first clean cup to serve tea or lend it for a practice round. |
| [The Practice Line](stories/the-practice-line.md) | Return the practice towel or become the checker and record it as still out. |
| [The Blank Nameplate](stories/the-blank-nameplate.md) | Let museum visitors inspect the wear before reading the record or test what the holes were for. |
| [The Boat with a Load](stories/the-boat-with-a-load.md) | Balance Fia's boat with both blocks aboard or deliver only the dry note. |
| [The Line Fia Kept](stories/the-line-fia-kept.md) | Annotate two accounts of the same carry or make and record a new attempt. |
| [The Reach from the Step](stories/the-reach-from-the-step.md) | Install a lower pocket or teach Liv how your starting step changes the reach. |
| [The Two Dates in the Folder](stories/the-two-dates-in-the-folder.md) | Check what each date means and file the explanation or set up the two tests. |
| [The Space in the Bags](stories/the-space-in-the-bags.md) | Pack both bottles and choose who records landmarks along the way. |
| [The Date on the Back](stories/the-date-on-the-back.md) | Compare two drawings with the same stamp date and show how to tell when each was made. |

### Maplefold

| Scene | What you do |
| --- | --- |
| [The Fold Past the Border](stories/the-fold-past-the-border.md) | Walk into Maplefold and make a group writing board or a set of cues to unfold. |
| [The Longer Turn](stories/the-longer-turn.md) | Give Ray time to paint the whole vine or let three children make separate flags. |
| [The Button That Fits](stories/the-button-that-fits.md) | Fit a button Ron can fasten or test a side tab that works with Tao's hands full. |
| [The Two Lengths at the Rail](stories/the-two-lengths-at-the-rail.md) | Compare two measurements and make a short apron or a full-length roll for tools. |
| [The Second Offcut](stories/the-second-offcut.md) | Fit two offcuts as shelf dividers or use them to support a pear tray. |
| [The Bag in the Wind](stories/the-bag-in-the-wind.md) | Fold a bag for all three fruits or take one and reserve the other two. |
| [The Door That Stays Clear](stories/the-door-that-stays-clear.md) | Keep the entrance clear while Erin gets an answer in person or back at the shelter. |
| [The Gallery in Two Orders](stories/the-gallery-in-two-orders.md) | Arrange three cards so Tao makes his own fold first or guesses from the shadow. |
| [The Room Round the Mat](stories/the-room-round-the-mat.md) | Clear the bench for a full-length measure or measure two folds while Tom walks Twill. |
| [The Count Ray Remembers](stories/the-count-ray-remembers.md) | Teach Rin to check the napkin count or change the task so the tray shows what is done. |
| [The Rows Between the Rope](stories/the-rows-between-the-rope.md) | Sow both rows and keep a strip for skipping, or save the plan and return the whole yard to play. |
| [The Boat That Wouldn't Pass](stories/the-boat-that-wouldnt-pass.md) | Move a model bridge post for the full load or float the letter through on its own. |
| [The Basket with a Handle](stories/the-basket-with-a-handle.md) | Adapt the hay basket's grip or pass two portions without moving the basket. |
| [The Label That Travels](stories/the-label-that-travels.md) | Verify and label both samples at the source or keep an honest record to check later. |
| [The Pocket for a Note](stories/the-pocket-for-a-note.md) | Make a pocket that hides a riddle's answer or fold the notes to carry to Erin. |

### Northmere

| Scene | What you do |
| --- | --- |
| [The First Look at Northmere](stories/the-first-look-at-northmere.md) | Test the local landmarks, then walk the first leg or arrange three clues for newcomers. |
| [The Errand in Two Voices](stories/the-errand-in-two-voices.md) | Test the mended basket's grip or leave the width gauge and learn to carry a tray. |
| [The Seeds Near the Vent](stories/the-seeds-near-the-vent.md) | Compare pots in two locations or test a cover on the same bench. |
| [The Score on the Mat](stories/the-score-on-the-mat.md) | Mark each player's best roll or count four alternating passes together. |
| [The Same Stitch Twice](stories/the-same-stitch-twice.md) | Repeat the pattern in one direction or reverse alternate rows to show the return. |
| [The Weight of the Lid](stories/the-weight-of-the-lid.md) | Weigh two equal oat shares or one large kitchen tin while allowing for the lids. |
| [The Number That Fits the Peg](stories/the-number-that-fits-the-peg.md) | Reclaim the coat using matching slips or give it a name that stays attached. |
| [The Turn at the Window](stories/the-turn-at-the-window.md) | Sow the short row now or wait for a loan to test four marks with the seed paper still closed. |
| [The Labels Before the Rain](stories/the-labels-before-the-rain.md) | Check two tray readings together or compare written readings taken at separate sites. |
| [The Two Brushes](stories/the-two-brushes.md) | Tell the cats' brushes apart with notches by touch or outlines in the light. |
| [The Wall Between Games](stories/the-wall-between-games.md) | Float Nell's boat or play a dry handoff game while the animals eat. |
| [The Count by the Tank](stories/the-count-by-the-tank.md) | Count complete crossings for one minute or make five scheduled observations. |
| [The Fold That Holds](stories/the-fold-that-holds.md) | Carry the flat line in a sleeve or keep a loop assembled inside a peaked cover. |
| [The Gap Between Steps](stories/the-gap-between-steps.md) | Test an upright pencil cup or a low tray against the actual space it must fit. |

### Primrose

| Scene | What you do |
| --- | --- |
| [The Last Turn to Primrose](stories/the-last-turn-to-primrose.md) | Walk the new district loop with Gita and check how long the hem needs to dry. |
| [The Turn with the Little One](stories/the-turn-with-the-little-one.md) | Let Suri choose a landmark for a picture route or lead a call-and-reply game. |
| [The Time to Cool](stories/the-time-to-cool.md) | Wrap one cooled roll for Blythe or check all three and serve them together. |
| [The Space at the Vote Table](stories/the-space-at-the-vote-table.md) | Compare two meeting layouts side by side or try each one before choosing. |
| [The Shadow at the Vote](stories/the-shadow-at-the-vote.md) | Show a coil's shadow before the vote or leave the light on and look at the real coil under glass. |
| [The Quiet Pickup](stories/the-quiet-pickup.md) | Fit a divider for the timer or let Tariq carry it separately from the bottles. |
| [The Wind on the Reading Step](stories/the-wind-on-the-reading-step.md) | Record two wind readings or check the wet paving and bring the paper orders inside. |
| [The Pot That Tilts](stories/the-pot-that-tilts.md) | Cradle the pot on its side to read a mark or weigh it down so labels can come out upright. |
| [The Box That Stays Level](stories/the-box-that-stays-level.md) | Carry the boat dry or use two stripes to keep its box level while it floats. |
| [The Game with a Quiet End](stories/the-game-with-a-quiet-end.md) | Let Suri call a visual stop or make a still-rope game she can finish herself. |
| [The Turn on the Puzzle Page](stories/the-turn-on-the-puzzle-page.md) | Try changing sides at two marks or keep your places and pass the bag across the ledge. |
| [The Mark for the Next Walk](stories/the-mark-for-the-next-walk.md) | Fit a cloth marker both walkers can see or teach Dian to use two existing landmarks. |
| [The Tray with Two Counts](stories/the-tray-with-two-counts.md) | Pack six rolls as three pairs or set them out in two serving rows. |
| [The Pattern in the Comb](stories/the-pattern-in-the-comb.md) | Cut a repeat guide for the shelf or turn the pattern's gap into a tray divider. |
| [The Stitch Before Dusk](stories/the-stitch-before-dusk.md) | Sew a bookmark loop that Blythe can pull with gloves or share the reading and let Abel turn the pages. |

The corresponding Hy modules in [checks](checks/) replay their dialogues and assert what actually changes. Checked scenes remain in the village even as later batches are added.

`hy -m storylisps.village.checks_audit --through-batch 173` replays all 173 checks and reports which assigned facts each check loaded and which endings it reached. The first 172 batches each cover ten files. The last covers eight. Use `--from-batch` to start later in the sequence.

## Sampling

Village stories use the `AdventureSession` from [Storylisps adventures](../adventures/runtime.hy) and the same sampler as Puddles and Pirates. Registered stories expose their endings through an `Episode`. The sampler picks one, then the story's `toward-beat` method reads live state to choose the next action. The engine inserts questions during the playthrough and records the reached ending. Several village stories traverse multiple districts. In the [linked neighborhood](../README.md#linked-worlds), take the Alderbank exit from the Street crossing to play *Rain on the Rail* and carry Ida's mending reminder to the Library.

```sh
hy -m storylisps.village.sampling --sample 100 --summary
hy -m storylisps.village.sampling --world a-ticket-at-the-boat-store --sample 20 --unique-plot
hy -m storylisps.village.sampling --world from-stone-arch --sample 10 --jsonl
```

Use `--world` more than once to select several stories. Omit it for all registered stories. Play a scene interactively with its own `--play` flag. The story transcript pages give the command for each scene.
For a longer route, pass `--max-actions 60` to raise the sampler's action budget.

## Rebuilding

`python3 -m storylisps.village.build --through N` stages the first `N` records in the authored order. Use the IDs printed by the command to assign that batch's scene. The generator preserves links among currently staged facts and adds the remaining connections when their endpoints are staged. `hy -m storylisps.village.audit --complete` checks the final counts, executes every fact module, and verifies addresses, relations, slots, permissions, and street connectivity.
