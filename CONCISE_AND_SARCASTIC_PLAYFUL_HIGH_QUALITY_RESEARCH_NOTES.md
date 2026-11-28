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
