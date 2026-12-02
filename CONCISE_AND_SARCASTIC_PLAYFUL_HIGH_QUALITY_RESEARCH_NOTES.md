# Concise and sarcastic playful high quality research notes

## Storyrules · 2026-11-21

**How far should one edit travel?** Ten source stories produced 42 tellings, originals included, and 90 QA pairs. In Bakery, changing Hobb to Reed broke both icing-letter checks. Repairing one reference scored 1/2. Repairing both scored 2/2. A different edit removed Tessa’s memory of a mended kite. The cake still got shared, but the QA lost its evidence for calling the gift repayment. The baker can have his cake even after we delete his backstory. These checks cover dependencies someone marked by hand. [Paired stories and QA](storyrules/examples/ten-story-comparison.md) · [Mutation checks](storyrules/Main.lean)

**When does Ben stop being Python?** We changed Ada’s request from two questions to one and left Ben’s answers alone. In both tellings his second answer is “haha.” Only the two-question agreement still licenses that answer as interpreter roleplay. Across six tellings of three pilots, Lean checks the state against physically truncated text on both sides of every recognized cue. The characters share 1,024 possible mixture slots. Only a few have rules that can activate them from events. [Pilot traces](storyrules/examples/multiscale-pilots.jsonl) · [Prefix and mixture checks](storyrules/Annotation/Check.lean)

**Who gets the squeak?** Lila moves Mouse in both puppet scenes. When she also voices him, Nia’s organizer quip is “Lila as Mouse, with a guest appearance by Lila as the feet.” Give Nia the voice and her active Mouse role selects “You on tiptoe, me in the key of squeak.” Keep the casting facts fixed and clear the mixture, and Nia falls back to a sound-check pun. The control shows that mixture affects line selection in one authored scene. Comic timing remains peer-unreviewed. [Dialogue and replay commands](storyrules/README.md#two-character-dialogue) · [Ablation](storyrules/DialogueCheck.lean)

**Next experiment.** Give a second pair of characters a shared role in a different story. Freeze the dialogue rules first. Swap only who speaks, then ask about both voice and movement. Score the pair only if both voice answers flip correctly and both movement answers stay put. Judge the jokes separately.

### Character mixtures across the bank · 2026-11-21

**Does wearing the Moon make you the Moon?** Four reviewers annotated all 20 originals. Across 215 new intervals, 80 story-local carriers activate 55 distinct slots. In Costume, Rafi wears a robe marked MOON, enters as the Sun, and leaves the Sun role at the curtain. Wardrobe has lost its bid to run casting. Lean checks that opening and closing passages resolve uniquely and that replay changes the right carrier’s slot. Agreement between independent annotators on *when* a role begins remains unmeasured. [Costume intervals](storyrules/Annotation/Bank/13_costume.json) · [Bank traces](storyrules/examples/bank-mixtures.jsonl)

### Standalone roleplay · 2026-11-21

**Can Gryffindor and Feynman argue without borrowing a story?** The first pass alternated their sayings. A loose footbridge got exactly as much attention as an absent one. Matching scene cues got Gryffindor onto the bridge, then sent him first *again*. Giving each move a possible reply finally got Feynman to ask for expendable ballast and Gryffindor to volunteer his pack. A bridge club now plays cards in peace. [Same speakers with and without the bridge](storyrules/examples/standalone-dialogues.md) · [Scene and reply checks](storyrules/StandaloneCheck.lean)

**What about two people we forgot to introduce?** Earhart and Darwin initially exchanged two maxims and an orphaned “What's yours?” Giving that question a subject lets any two roles trade guiding sayings and questions. Twelve profiles needed another line to have both forms on hand. All 1,030 roles now have both, and 1,030 deterministic pairings passed speaker, provenance and expression checks. Fifteen roles have explicit moves for more pointed exchanges. How witty a new pairing sounds remains a reader judgment. [Earhart and Darwin](storyrules/examples/standalone-dialogues.md#amelia-earhart-and-charles-darwin) · [Repertoire](storyrules/Prototypes/README.md)

### Who is in the child's head? · 2026-11-24

Six-year-old Jun used to open the library story with generic roles. His new leading voices are Peter Rabbit, Mole and Dorothy. Nine-year-old Mina, who came for the moon atlas, gets Neil Armstrong, Katherine Johnson and Alice. Across 20 originals, 79 people received ten named background models apiece. Fifty of the 79 distinct models are historical. Nine walk-ons supplied too little evidence to cast. The sea anemone was also excused from the reading assignment. The rosters are editorial assumptions about plausible exposure. [Full cast](storyrules/examples/named-backgrounds.md) · [Reading-stage rules](storyrules/Annotation/Background.lean)

All 16 turns in the eight modeled internal conversations now have named speakers. In Repair, Sherlock Holmes recruits the initially dormant Orville Wright. Wright can then ask whether the click returns at the same spot on the wheel. Niko, at the same pause in the same story, is listening to Dickon Sowerby about seedlings. Replay verifies the timing and the age checks reject a space biography for Jun while allowing it for Mina. [Repair annotations](storyrules/Annotation/Inner/15_repair.json) · [Bank export](storyrules/examples/bank-mixtures.jsonl)

### Everyone gets a thought · 2026-11-24

Mina finds an atlas. Her inner Katherine Johnson asks how to find the same place again. Neil Armstrong suggests a landing landmark. Jun, meanwhile, is thinking with Peter Rabbit and Mole. He has yet to acquire telepathy or the atlas. All 1,731 bank sentences now have two turns for every human cast member, for 7,637 exchanges. Eight use the reviewed dialogue verbatim. Nine walk-ons use self-talk. [Complete cast samples](storyrules/examples/sentence-inner-dialogues.md) · [Generated corpus](storyrules/examples/sentence-inner-dialogues.jsonl.gz)

Matching only an actor’s support words to the first topic cards gave 66 named exchanges a current event. Many annotations ground a verb such as “handed” and identify the object separately. Reading the object's earlier surface mentions and adding common action cues raised that count to 687. Another 561 recall the preceding topic. Background advice accounts for 5,600 exchanges, so a whole-cast export is still a repetitive source of dialogue training text. The checks cover cast membership, sentence boundaries, and prefix replay. [Generator and evidence rules](storyrules/Annotation/SentenceInner.lean)

### Mary gets a vote · 2026-11-28

A sentence now commits the same thoughts in the dialogue transcript, token stream and story trace. All 1,731 bank frames matched the existing sentence export. In Library, offset 85 still has no committed thought. At 86 Mina has noticed the atlas, and Jun is still minding his own business. [Replay and coverage checks](storyrules/Annotation/SentenceInnerCheck.lean)

Two authored forks let an exchange choose the next action. Nia waters her sunflower when Dickon wins 4–1. Giving Mary Lennox four extra attention points puts her ahead 5–4, and the watering moves to Grandma’s. Lila can similarly hand Mouse’s line to Nia. Across the four runs the prose, world property, QA and next thought tracked the winning proposal. The stories share their entire pre-decision text. These are two tested choices, which leaves the sunflower mercifully free of a general theory of agency. [Rules, commands and results](storyrules/README.md#letting-an-exchange-choose-the-next-action)

### Two minds, one blank · 2026-11-21

**What fits between a full stop and the next word?** After the cart wheel locks in Repair, Ada and Niko share whitespace token 573. Ada’s investigator wants to explain the jam. Niko’s gardener wants the seedlings out of danger. Replay advances both characters and preserves every letter of the original. In Pottery, a voice Bea activates while inspecting a dent gets to speak later when the dent turns out to fit her thumb. The blank has acquired a small but unusually well-documented interior life. [Three dialogue pilots](storyrules/Annotation/Inner/) · [Replay checks](storyrules/Annotation/InnerCheck.lean)

Eight authored exchanges and 27 observed expression cues exercise separate clocks for thought and display. With a different cast prior, Repair lets Ravenclaw recruit Harry Potter-Evans-Verres for a later question. Increasing the losing voice’s weight flips the decision in every tested exchange. That demonstrates sensitivity to the mixture. Whether an independent reader would choose the same voices or timing is still open. [Guiding prompt and commands](storyrules/README.md#internal-dialogue-and-expression-state)

## Storylisps · 2026-11-27

**Can the block learn a round trip?** Two of Luna’s first three Lisp proposals missed the very command they were written for. After adding validation feedback and a pattern example, a fresh dialogue installed one toggle procedure and reused it twice. The red block went into the box and back out. The yellow pyramid is still awaiting its return ticket. The run exercises two toys and both branches of one learned command. [Live dialogue and replay instructions](storylisps/README.md#live-run--2026-11-27)

### Thesis-era seed · 2026-11-27

The Hy world matched all 73 Appendix F assertions. It dispatched 45 of 46 published inputs to native rules, with the unfinished stack-term question reaching the extension hook. Replay recovered the two blue pieces in the box and the four objects touched during stacking. Some spatial answers still differ from the thesis. Live Luna added one toggle and reused it across two pieces. The red block had to clear a green cube off its head before the study could proceed. [Replay, rule coverage, and live result](storylisps/README.md#thesis-era-replay)

### Original grammar and Planner · 2026-11-27

The Hy MacLisp runtime loaded the archived grammar, Micro-Planner, and the restoration's documented patches. All 46 normalized answers match the archived emulator, with the same 36 exact matches to the printed thesis and zero calls to Luna. Ten extra prompts also matched the restoration. A live Luna rule went into the log once. A fresh offline session ran it twice, and the original Planner confirmed the red cube went into the box and out again. The cube now has a more durable record than its placement. [Historical replay and saved rules](storylisps/README.md#historical-verification--2026-11-27)

### The pasted excerpt · 2026-11-27

With Luna enabled, the 42 replies all matched the archived emulator and made zero model calls. Sending the unasked `2` stalled a literal replay. Skipping it and acknowledging the unknown steeple with two spaces got the dialogue through to the thank-you. One live call then taught `toggle` to move the newly named superblock into the box and back. The saved rule also moved a red cube in a fresh offline session. The chair recognizes two spaces. [Excerpt check and learned rule](storylisps/README.md#shortened-dialogue-with-luna-enabled--2026-11-27)

### Rejections as input · 2026-11-27

Taking the red cube in your hand originally opened the Lisp debugger twice. The extension layer now acknowledges those stops and sends the diagnostic to Luna. Two live drafts missed the input wording and installed nothing. After a prompt edit, the first draft learned the command. SHRDLU confirmed the red cube was in hand, and the repeat cost zero calls. The replay still matches 46 of 46 archived replies. The debugger can put the cube down now. [Handoff and live example](storylisps/README.md#extensions-in-both-baselines)

### Dry shoes and paper gold · 2026-11-27

All six authored routes finished in the Hy simulators. Live Luna taught Lily to cannonball and lift a shoebox lid. Reopening the Puddles rule log offline still kept her shoes dry. Two sampled Pirates routes finished with three Flex calls, each reusing 1,559 input tokens. The simulator accepted the cannonball as a jump. The raincoat still declined to become a boot. [Playthroughs and cache measurements](storylisps/README.md#adventure-verification--2026-11-27)

### The turtle has a berth · 2026-11-27

The state-driven sampler finished 30,000 outings and found 3,558 distinct outcomes with 14,207 grounded question-answer pairs in the deduplicated set. The count ignores walking and wording, but remembers whether the paper boat went downstream or the turtle reached its berth. Another eight outings ran with Luna, which learned and executed all seven unfamiliar commands it encountered. The cardboard boat got launched. The turtle got upgraded. [Corpus, coverage by sample count, and live transcripts](storylisps/README.md#expanded-worlds-experiment--2026-11-27)

### A shoebox is one plot · 2026-11-28

The two Pirates excerpts had different errands and the same treasure hunt. Balancing five starting problems per world produced 18 premise-and-resolution pairs and 2,704 detailed outcomes in 30,000 completed runs. Ten live runs learned and used ten unfamiliar commands. A letter now gets a reply, and the shoebox can keep its afternoon to itself. [Six prose examples and the plot counts](storylisps/README.md#plot-diversity-experiment--2026-11-28)

### The paper boat clears customs · 2026-11-28

The linked sampler finished 160 journeys and found 22 outcomes across 488 world crossings. In 46 runs the boat reached the house and fit between the harbor bricks. The other 114 sent Lily looking for another solution. Three live journeys taught Luna how to head inside from the street. The household calls it a skiff. The park's records still call it paper. [Linked transcripts and results](storylisps/README.md#linked-journey-experiment--2026-11-28)

### One sketch, two receipts · 2026-11-28

Terra wrote a Library world on Flex for an estimated $0.01437 across two calls and 29 seconds of API time. The first draft left the ending as a placeholder. The repair reused 7,367 input tokens and gave the sketch two real places to end up. Fifty offline runs split 25–25 between the librarian and the returns tray. The sketch now has better custody records than the pirate gold. [Cost, walkthroughs, and sample counts](storylisps/README.md#library-and-the-terra-authoring-trial--2026-11-28)

The workshop boat made it to Pirates and kept its library provenance. On the way back, a taught filing rule moved the sketch into the tray. The street remembered which one came along. [Linked compatibility check](storylisps/README.md#library-and-the-terra-authoring-trial--2026-11-28)

### Stop at the Library · 2026-11-28

All 1,000 linked journeys finished, producing 88 combinations. The first 160 found 76, up from 22 in the earlier itinerary. Pirates got the sketch's custody right in every run and traced all 497 workshop boats back to the Library. In two live runs Luna learned both Library commands. The boats travelled. The paperwork stayed put. [Two journeys and the batch counts](storylisps/README.md#library-in-the-linked-sampler--2026-11-28)

### The crossing has 29,014 things to say · 2026-11-28

With the `o200k_base` tokenizer, 1,000 linked transcripts total 1.145 million tokens. Keeping one per outcome leaves 102,000 across 88 combinations and ten main paths. The 29,014 action replies use 42 distinct strings, and 9,484 question-answer pairs use 18. The crossing has excellent throughput and a short repertoire. Terra's two-call Library trial cost about 1.44 cents at published Flex rates. [Token counts and authoring receipt](storylisps/.samples/sizing/measurements-20261128.json)

### A notice does better with a roof · 2026-12-01

All 1,728 planned village modules executed in a temporary Hy catalog. The audit counted 1,728,000 attribute values and 144 residents, split 58 children, 72 working-age adults and 14 elders. Twelve staged village stories then finished 1,200 out of 1,200 runs in the Puddles and Pirates sampler, reaching both endings in each. An earlier five-story trial with plain roaming found eight of ten endings in fifty runs per story. It also lost a basket to an apostrophe. The repaired sampler lets Ida shift the notice under the roof or keep it readable from the steps, with the state to show which she chose. [Village plan and playthroughs](storylisps/village/README.md) · [Sampling results](storylisps/.samples/village/sampling-20261201-twelve-stories.json)

### Some sacks have been received · 2026-12-01

At 250 staged Hy fact files, the first 22 playtests loaded every one of their 220 assigned facts and reached 44 endings. The shared sampler finished all 2,200 runs. Birchfield’s first doorway also exposed a planning bug. A tool could be visible before it was legal to pick up, so the sampler now asks to borrow it first. Nora’s count sheet can distinguish a sack she has received from one she has counted. This proves a surprising amount about the village’s paperwork. [Checkpoint coverage](storylisps/.samples/village/checkpoints-001-022.json) · [Sampling results](storylisps/.samples/village/sampling-20261201-twenty-two-stories.json) · [Both weigh-house endings](storylisps/village/stories/the-weigh-house-delivery.md)

### The hay bowl has come off its hook · 2026-12-01

At 370 staged records, 34 playtests loaded all 340 assigned facts and reached 68 distinct endings. The shared sampler finished all 3,400 runs. Rebuilding the full plan in a temporary catalog still produced 1,728 executable files at about 7.5–8.5 KB each, with 1,000 attributes per file. A Birchfield playtest found that Wiggle’s bowl lived on a hook. The household schema now keeps bowls on low mats and notebooks on desks, and story authors can decide which containers show their contents. The guinea pig was never consulted on the original storage policy. [Full-plan audit](storylisps/.samples/village/plan-preflight-storage-20261201.json) · [Playtest coverage](storylisps/.samples/village/checkpoints-001-034.json) · [Sampler results](storylisps/.samples/village/sampling-20261201-thirty-four-stories.json)

### Both sides of the Arch have a name · 2026-12-01

At 720 staged records, the first 65 village stories finished all 6,500 runs in the shared Adventure sampler and reached both endings in every story. Their checkpoint replays loaded all 650 assigned facts. In *From Stone Arch*, Tari walks the actual Dovecote–Eastgate connection and puts the route card in one of two places. Emmett can be found in either place and gets his tin back both times. A separate mending playtest taught the planner to walk to the room containing a visible nested prop. The brush has stayed on its shelf throughout the promotion. [Fact audit](storylisps/.samples/village/facts-0720.json) · [Checkpoint coverage](storylisps/.samples/village/checkpoints-001-065.json) · [Sampler results](storylisps/.samples/village/sampling-20261201-65-stories.json) · [The walk](storylisps/village/stories/from-stone-arch.md)

### Four panels will do · 2026-12-01

The village crossed halfway with 870 executable fact files, 73 residents and the first address in Gorsewell. The first 79 story checks replayed 7,555 commands and read all 790 assigned facts. The sampler completed all 7,900 runs and reached both endings for each story. At Fernwick School Annex, the same four cardboard panels became two equal kits in 48 runs and one shared kit with rotating jobs in 52. The inventory was enough to make a small dispute about fairness playable. Nobody had to find a fifth panel. [Fact audit](storylisps/.samples/village/facts-0870.json) · [Checkpoint coverage](storylisps/.samples/village/checkpoints-001-079.json) · [Sampler results](storylisps/.samples/village/sampling-20261201-79-stories.json) · [Both bridge lessons](storylisps/village/stories/the-lesson-for-two.md)

### The short rack has its limits · 2026-12-01

At 1,050 fact files, Gorsewell is fully staged and Hazelcross has its first 42 records. All 96 residents have queryable changes in seasonal clothing. The first 97 checkpoint replays loaded all 970 assigned facts, and their sampler completed all 9,700 runs. At Whitepath Parcel Shed, a 120 cm rail can go out today as two separate pieces or in one piece through the wide door later. Both outcomes came up 50 times out of 100. The short rack remained 80 cm in every run. [Fact audit](storylisps/.samples/village/facts-1050.json) · [Checkpoint coverage](storylisps/.samples/village/checkpoints-001-097.json) · [Sampler results](storylisps/.samples/village/sampling-20261201-97-stories.json) · [Both parcel routes](storylisps/village/stories/the-long-parcel.md)

### Dock End is seventeen turns away · 2026-12-02

At 1,230 fact files the first 116 story checks read all 1,160 assigned records, and the Adventure sampler finished all 11,600 runs with both endings reached in every story. In a separate travel test, the same engine walked from Wren Lane to Dock End in 17 moves through nine districts. In the Kingfisher story, Fia leaves a note Beni can follow in 48 runs and leads Salma home herself in 52. An older Birchfield story now also keeps Oona's hat, bag and bottle in her control. Her water bottle can still be a harbor. It was never a communal bottle. [Fact audit](storylisps/.samples/village/facts-1230.json) · [Travel test](storylisps/.samples/village/wren-lane-to-dock-end-20261202.txt) · [Sampler results](storylisps/.samples/village/sampling-20261202-116-stories.json) · [Fia's two routes](storylisps/village/stories/the-first-dock-note.md)

### Leave the species box blank · 2026-12-02

At 1,470 fact files, ten districts are fully staged and Northmere has its first 30 records. The 143 checked stories executed 9,687 commands and read all 1,430 assigned facts. The Adventure sampler completed 14,300 runs and reached both endings in every story. At the bird hide, Fia and Rami filed one jointly confirmed flight in 55 runs and two partial sightings in 45. The sighting desk can now keep track of a disagreement. The bird remains unbothered by the paperwork. [Fact audit](storylisps/.samples/village/facts-1470.json) · [Checkpoint coverage](storylisps/.samples/village/checkpoints-001-143.json) · [Sampler results](storylisps/.samples/village/sampling-20261202-143-stories.json) · [Both sighting records](storylisps/village/stories/the-bird-in-the-margin.md)

### Blythe keeps the bookmark · 2026-12-02

All 1,728 Hy fact files executed and matched the authored plan byte for byte. The 173 story replays read every assigned file and executed 10,729 commands. The shared Adventure sampler completed 17,300 runs and reached both endings in every story. A separate Adventure session walked the 12-district circuit in 24 moves. In the last story Blythe tested a bookmark loop in 50 runs and asked Abel to turn the pages in 50. The audit confirmed the location of the notebook in both cases. [Final verification](storylisps/.samples/village/verification-20261202.json) · [Fact audit](storylisps/.samples/village/facts-complete-20261202.json) · [Sampler results](storylisps/.samples/village/sampling-20261202-173-stories.json) · [District circuit](storylisps/.samples/village/district-circuit-20261202.txt) · [Both readings](storylisps/village/stories/the-stitch-before-dusk.md)

### Mrs Reed gets a receipt · 2026-12-02

In 1,000 offline journeys at seed 27, the linked sampler went from 88 combinations of choices and endings to 370. The Library boat took the charted channel 401 times and made it back to its workshop 70 times. Ida's notice supplied 510 reminders that could be read on the Library board. All 477 checked-in books left a receipt with Mrs Reed, and an audit matched 12,440 sampled answers to the playthroughs. The book stays at the Library. The receipt is the piece of paper that gets to go home. [Baseline](storylisps/.samples/integration-20261202/baseline.json) · [Linked run](storylisps/.samples/integration-20261202/linked-summary.json) · [State checks](storylisps/.samples/integration-20261202/checks.json) · [Two playthroughs](storylisps/.samples/integration-20261202/playthroughs.md)

### The reef has a small vocabulary · 2026-12-02

A case-insensitive count of opening narration and world replies across 3,030 offline playthroughs found 4,176 distinct words. The linked route found 537, all by run 50, even as later runs found more combinations of outcomes. Sampling each of the 173 village stories ten times produced 4,059 words. The catalog's 1,728,000 attribute slots reuse 164 attribute names and 387 values. A million slots still leave plenty of work for the dialogue. [Dictionary counts](storylisps/.samples/integration-20261202/dictionary-summary.json) · [Word frequencies](storylisps/.samples/integration-20261202/dictionary.tsv)
