# Storyrules

## Original task

if needed re-annotate again, with attributes more suitable for lean.  

here's the task again
but I think what is missing in these annotations is memeplexes. we should also expose story kernels/memeplexes and what happens there.  then we should be able to mutate the text and generate variations. 

ideally it should be a precise mutation.  like, say if there is a name in the story, say Enzo, and we do simplest mutation, just substituting the name across the text.  well, it can affect rhyming, the meaning of the text can also be negatively affected since name means something, etc.  but some transforms are of course safe. 

i wonder if this can be expressed somehow.  like we, say, can have a well written story with all these attributes maybe. and then a bunch or rules, say in lean.  and a bunch of common rules, like grammar, rules for words, etc.  and then a bunch of rules of mutating, like a lemma or theorem that tells which mutation of a story/attributes is allowed.   and maybe some way of scoring story quality - also expressed in lean.

what we can do then is to just mutate a story according to our rule set, then ask an LLM oracle, if anything went wrong, score the story.  and if anything went wrong, add more lean rules / lemmas/theorems to our ruleset?

## Annotations across time scales

So one issue that I see with our annotations is that we are working on a single time scale.  We just have per-word annotation. In a realistic transformer, as we go higher in the levels there is an emergence in tracking meaning at longer timescales, tracking character states, intent, etc.  I think that we need to recover that, we can again just reason about it and consider reasonable features to track (like character's state, character's state of mind, what memeplexes are active within the character/what proto-character they are roleplaying).  

We probably do want to have both, annotations with the complete knowledge of the story and casual one, per word.   Targeting large number of features, like a 1000, but sparsely active.   And once we annotate, we can maybe try to come up with lean operations/lemmas/theorems on these embeddings that would allow us to auto-annotate?

## Requested layer design

Can you propose a set of layers of these annotations, features per layers.  feel free to split our existing ones and loosely follow your knowledge from mechanistic interpretability of transformers.  So memeplexes/roleplay are important.  Like if one character in the story tells another to respond how a python interpreter would respond... well, that memeplex is there and the character starts roleplaying it... so one of the most critical features to track is what memeplexes are active within the character.

## Character mixture annotation

ok, can you add character mixture annotation into the pipeline.  lets assume static mixture for now, all of these 1024 memeplexes are present, but not active in the character memeplex. and we have sparse activation of the mixture that changes as the events/internal state of the character changes.

and we initially start with some baseline/prevalent activations for each character

Each character shares the current 1,040-slot prototype catalog. The first 1,024 indices retain their original assignments. Run `lake env lean --run Main.lean annotate baseline 02_puppets` to inspect the cast before the first word. This command accepts any of the 20 cataloged story IDs and the interpreter pilot. In the three annotation pilots, `annotate at` and `annotate words` expose `causal.characterMixture`. At offset zero a profiled character has its direct component weights and, where a named background is modeled, its three prevalent names at weights 3, 2 and 1. The other seven names in that background begin dormant. Each emitted carrier includes its source profile ID. Its sparse slots give the catalog index, ID, baseline, current value, and supporting event facts. A current event adds one above the baseline, even when several channels support the same slot. When the last supporting fact ends, the value returns to baseline. Zero-valued slots are omitted.

These baselines are declared cast information shared by the original and alternate telling. They can reveal a character's general disposition before the first mention. For text-only causal training, use the event increment (`value - baseline`) on evidence-supported carriers if the model should see only what has emerged in the prefix. Named portrayals and candidate motives require their own textual evidence.

The first rules cover an accepted interpreter role, observed performance through voice or movement, and an outstanding intention to give someone a gift. A possible casting, a candidate motive, and a retrospective reading remain available in their respective annotations. These rules only activate what the prefix supports. In Bakery, Tessa's offer activates the giver slot even in the telling with the kite memory removed. Sharing the cake closes that intention.

`annotate trace` and `annotate export` store the initial sparse state and replacement snapshots at changing offsets under `characterMixture`. To recover the vector at a word, take the last snapshot at or before its end offset, or the initial baseline snapshot. The indices refer to [the proto-character catalog](Prototypes/catalog.json). The [projection rules](Annotation/Mixture.lean) include a proof that appending later events preserves an earlier mixture.

### Design goal for named role models

> we do want to have at least 10 historical/fictional *named* role-model characters to be in the mix and less of this "Maker", "Learner" generics.

### Named backgrounds in the annotated cast

> can you please reannotate, to add loads of historical models into their background, pls make sure it's realistic, so a character too young to know political figures, for example, can 't have these as role models.  but can have, IDK, role models from fairy tales.  add as needed.  I really don't like generics, prefer to have named

Across 20 originals, 79 characters each have ten named models. The 790 assignments use 79 distinct figures, including 50 historical people. Each row has a reading-stage assumption, a story-specific reason and a ranked roster. Nine lightly described people have an explicit insufficient-evidence entry. Three animals and five stage parts have no literary background of their own. Ada and Ben in the separate interpreter exercise also have named casts. [All characters, by story](examples/named-backgrounds.md) · [Editable annotations](Annotation/Background/)

Treat these as authored simulation priors. Among the ten names, the first three start at weights 3, 2 and 1. The other seven can be recruited by deliberation. The controller checks age suitability against a reviewed list, with read-aloud fiction for younger or age-unstated characters and a wider list for school-age children. The children have no politician slots. Existing generic slots still track what a character does. The eight reviewed inner dialogues now use named voices, including the Mouse that Lila is playing. Their lines are invented for the scene.

Run `lake env lean --run Main.lean annotate baseline 05_library` for Jun and Mina, or `lake env lean --run Main.lean dialogue inner 15_repair lockedWheel` to hear Ada recruit Orville Wright before checking the recurrent click. The `authoredBackgrounds` field in the baseline and in full mixture timelines gives the roster and editorial rationale. Per-word causal snapshots expose active slots. Keep the casting rationale in metadata when training on story prefixes.

## Character mixtures for the 20-story bank

The [bank export](examples/bank-mixtures.jsonl) contains one record per reviewed Storyformers original. Each record starts with character baselines and carries a timeline of sparse replacement snapshots. Take the last snapshot at or before a word’s end offset, or the initial mixture if no cue has fired. The [20 annotation files](Annotation/Bank/) contain 215 reviewed intervals for 80 distinct story-local carriers. They use 55 catalog slots, including the Sun and Wind roles in Costume. Bakery and Puppets additionally retain their existing pilot rules.

The bank retains direct component priors for 87 cataloged characters, animals and stage parts. Nine additional source people have no catalog profile and begin with an empty mixture. One of them, the unnamed tambourine player, picks up the musician slot during the opening of Music. A baseline-only carrier has no reviewed activation at that point. That is a statement about coverage.

Each interval binds a carrier and slot to exact passages in its own original. Lean raises the slot one above baseline at the **end** of the opening passage. The closing passage retires that support at its end. A null close extends the annotation to the end of the text. In Costume, the cast list identifies Rafi as the Sun. His Sun slot activates on his entrance and clears at the curtain. His gray Moon robe never activates the Moon slot. Durations and role readings are editorial judgments. The [Lean reader](Annotation/Bank.lean) checks their source anchors, catalog references, ordering and replay.

From this directory after `lake build`:

```sh
lake env lean --run Main.lean annotate bank at 13_costume bank.14.on
lake env lean --run Main.lean annotate bank at 13_costume bank.14.off
lake env lean --run Main.lean annotate bank words 12_orchard > /tmp/orchard-words.jsonl
lake env lean --run Main.lean annotate bank export > /tmp/bank-mixtures.jsonl
lake env lean --run Main.lean annotate bank check
```

`at` also accepts a Unicode character offset. Cue IDs use the zero-based row number in each story’s annotation file. `words` joins bank mixtures to the original token indices. Use the separate three-pilot commands below for controlled original/alternate comparisons. The bank annotations cover the original texts.

## Internal dialogue and expression state

### Guiding prompt

```text
ok, lets add another version of dialogue, so this one is similar, but it's internal dialogue within the character's head, between characters from the mixture.  and it changes an activation of memeplexes, can emit emoticon.  changes activations of emoticons I guess as well?

do we have emoticon annotations for character states as well? if no, add.

we'd like to be able to know at each point at time what's active for each character.  
it feels like we also would want to add "reasoning/internal dialogue" annotation. 
so our " " in the story needs to have at least an outcome, activate different memeplexes/role-models/emoticons.  or maybe even some internal dialogue.

so when token is emitted, something would normally be active,
but then each character may do "internal dialogue" and in our case it'd be within space token
--
uh, can you also add Slytherin, Gryffindor, Hufflepuff and Ravenclaw, and maybe Harry-Potter-Evans-Verres  to canonical list, of now > 1024 I guess? 
--
pls add to guiding readme, prototype that type of dialogue, add annotations for internal dialogue outcomes to story, lets annotate couple more stories as well, so we have a bit better perspective.  pursue  as a goal pls.
```

### What happens during a space

At the end of “The left wheel had locked.” Ada has already frowned. In the blank that follows, Scarecrow wants to understand why his bright idea failed and Sherlock Holmes distinguishes the original rattle from the new jam. Holmes wins and recruits Orville Wright, initially dormant in Ada's background. At the later click, Wright can propose marking the rim and checking whether the sound repeats. Niko deliberates separately about his seedlings during the same blank. Ada's internal `:thinking:` and her observed frown have separate evidence and lifetimes.

| Field in the bank reader | How to use it |
|---|---|
| `causal.characterMixture.characters` | Each active slot has an index, baseline, effective value and supporting facts. Each active focus channel adds one point to its slot. Narrative support contributes independently. |
| `causal.mentalState.characters` | For every carrier, see its current inner focus and sparse emoticons. Each emoticon has a shortcode, unit weight, channel and source span. An empty channel means there is no current annotation. |
| `spaceOutcome` in `words` | Every whitespace token has a mental outcome. `carry` retains the previous inner state. `update` lists the affected carriers and event IDs. Other carriers carry through. |
| `beforeToken` and `mentalState.eventsHere` | At an annotated transition, compare state entering the token with state at its end. A blank containing multiple code points commits at its final boundary. For next-token prediction, use the state before consuming the target token. |
| `sentenceOutcome` in `words` | Full cast exchange on the token that commits the sentence. Its number matches `causal.mentalState.sentence` from that offset until the next pause. |
| `sentenceDialogues` in `trace` and `export` | Ordered cast exchanges for the entire telling. Each carries its commit offset and each participant’s evidence, two turns, focus and expression. |
| `mentalAnnotations` in `trace` and `export` | Sparse events record the cue span, commit span, source token index, voices, their proposals and weights, and the selected outcome. Offsets are Unicode code points. The two coverage flags distinguish reviewed displays and reviewed dialogue. |

**Coverage.** The 20 originals contain 27 selected expression cues. The `observedDisplay` channel maps a visible gesture or audible reaction to an editorial shortcode. Most are brief pulses, cleared at the end of the next lexical token. The three dialogue pilots have explicit release cues for longer spans. The `modeledMind` channel records an imagined response. Keeping the channels distinct lets a character frown while privately considering a new idea. The three pilots have eight authored exchanges across Puppets, Pottery and Repair. Their invented lines are simulation annotations. The source story supplies the situation. [Expression annotations](Annotation/displays.json) · [Dialogue annotations](Annotation/Inner/)

**Selection rule.** Two active slots in the same carrier propose a line, a focus slot and an optional emoticon. Each proposal scores its speaker’s current activation plus a cue-specific integer from zero to two. A tie goes to the responding voice. The winning focus and emoticon replace the previous inner outcome until the next decision or an explicit release. A newly activated slot can speak at a later pause. The scorer, replay and rendering all run in Lean. [Reader](Annotation/Inner.lean) · [Ablation and timing checks](Annotation/InnerCheck.lean)

From this directory after `lake build`:

```sh
lake env lean --run Main.lean dialogue inner 11_pottery
lake env lean --run Main.lean dialogue inner 15_repair lockedWheel
lake env lean --run Main.lean annotate bank at 15_repair lockedWheel
lake env lean --run Main.lean annotate bank words 15_repair > /tmp/repair-words.jsonl
lake env lean --run Main.lean dialogue inner 15_repair --houses
lake env lean --run Main.lean dialogue inner 15_repair --houses --json > /tmp/repair-houses.jsonl
```

The optional houses reading keeps Repair’s source text and external events. It seeds Ada with Slytherin and Ravenclaw and Niko with Gryffindor and Hufflepuff. Ravenclaw’s first proposal can activate Harry James Potter-Evans-Verres. Only then can he join the later exchange about the clicking wheel. The original bank uses each character’s ordinary named background. [Counterfactual proposals](Annotation/Inner/repair-houses.json)

### Internal dialogue after each sentence

> ok, can you add internal dialog generations, maybe after every sentence?  all characters have internal dialogues?

> ok, can we make this consistent/core feature.

The sentence generator gives every human in the story a two-turn private exchange at every source sentence ending, including people who are offstage. The 79 people with modeled backgrounds use two distinct, currently active named voices. The nine walk-ons with no modeled background can ask and answer themselves. The three animals and five stage parts have no separate voice in this simulation. Ada and Ben in the interpreter pilot also have this mode. [Read three cast snapshots](examples/sentence-inner-dialogues.md) · [Download the 20-story JSONL export, compressed](examples/sentence-inner-dialogues.jsonl.gz)

```sh
lake env lean --run Main.lean dialogue inner 05_library --sentence 1
lake env lean --run Main.lean dialogue inner 15_repair --at 200 --json
lake env lean --run Main.lean dialogue inner interpreter
lake env lean --run Main.lean dialogue inner --export
```

The last command writes one JSON line per bank sentence. Sentence numbers start at one. The source sentence ID determines each boundary. A thought commits at the end of the following whitespace token, or at end of text for the last sentence. The separate interpreter exercise uses its eight authored utterance lines. Use `--at` with a Unicode offset to retrieve the last committed snapshot. Offset zero has no committed thoughts. `dialogue inner STORY` uses this replay for every story. Use `--reviewed` or a named mark to read the hand-authored beats. The older `--sentences` spelling remains an alias. `--alternate` selects a supported pilot mutation.

Each thought records its carrier, two utterances, topic, evidence IDs, focus and emoticon. A current asserted event can supply a topic to its actor or to members of a group actor. It uses the event's supporting words and previously mentioned words for its objects and instruments. The actor can carry that topic across one more sentence. Without a matching cue, named voices exchange personal advice. Uncast walk-ons draw on a small set of self-questions. An authored dialogue at the same boundary takes precedence. `origin` distinguishes these cases.

Generated focus gives one extra activation point at the next deliberation. A matched topic can recruit a reserve model from the character's own background. The generated focus is replaced at each decision and reset by an intervening reviewed mental event. The ordinary word, offset and trace views expose the generated focus and expression under `sentenceMind`. A reviewed decision already supplies the `modeledMind` outcome at its pause. At offset zero the initial mixture is active and the sentence pointer is null. For edited pilots, source event-to-actor cues are reused only through the unchanged prefix. New sentences inside patches use the rendered punctuation and whitespace. [Generator](Annotation/SentenceInner.lean) · [Topic and voice rules](Annotation/Inner/sentence-topics.json) · [Coverage and replay checks](Annotation/SentenceInnerCheck.lean)

### Letting an exchange choose the next action

> can we try to make these exchanges influence next steps?

`simulate` lets the two voices at an authored fork propose concrete moves. In Puppets the fork follows Lila’s reviewed exchange about speaking as Mouse. In Greenhouse it follows Nia’s generated exchange between Mary Lennox and Dickon Sowerby. The vote reads their current activations and gives the exchange’s focus one extra point. A tie goes to the responding voice. The optional `--attend` intervention gives four extra points to a voice already speaking, for this vote alone.

```sh
lake env lean --run Main.lean simulate 03_greenhouse
lake env lean --run Main.lean simulate 03_greenhouse --attend "Mary Lennox"
lake env lean --run Main.lean simulate 02_puppets --attend "Wendy Darling"
```

| Decision | Default | With extra attention |
|---|---|---|
| Lila gives Mouse a voice | Mouse wins 2–1. Lila speaks the line herself. | Wendy wins 5–2. Nia reads while Lila moves Mouse. |
| Nia has a repaired tap and a dry sunflower | Dickon wins 4–1. Nia waters the sunflower. | Mary wins 5–4. Nia returns the empty can and plans to water at Grandma’s. |

Nia’s next question switches from “Has the soil had enough?” to “What will I need when I set the pot down?” The decision reads only her exchange at the end of sentence 75. Her next question waits until sentence 76 supplies evidence for the outcome.

Each run returns the decision and scores, the full realized story, the changed world property, grounded QA, and the protagonist’s next exchange about the consequence. That exchange commits at the first sentence ending that contains the payoff evidence. Each fork has two authored continuations and two reaction rules. The 20-story reference bank continues to replay its source texts. [Action choices](Annotation/Inner/action-choices.json) · [Lean simulation](Annotation/Action.lean)

## Standalone roleplay dialogue

From `storyrules/`, build once and pass two catalog names. Context can be a sentence or a plain-text story file. [Six generated transcripts](examples/standalone-dialogues.md)

```sh
lake build
lake env lean --run Main.lean dialogue standalone Gryffindor Feynman
lake env lean --run Main.lean dialogue standalone Gryffindor Feynman --context 'Their footbridge has a loose board.'
lake env lean --run Main.lean dialogue standalone Slytherin Hufflepuff --context-file examples/reed-withdraw.txt --json
lake env lean --run Main.lean dialogue standalone 'Amelia Earhart' 'Charles Darwin' --seed 1
```

Names, aliases and stable IDs work case-insensitively. An ambiguous name such as Ada returns the matching IDs. The first role opens. Each of the 1,040 roles has an original statement and a question it can use with any partner. The catalog also holds 165 attributed excerpts with sources. In plain text, quotation marks enclose attributed excerpts. JSON keeps the selected wording and its provenance separate from any simulator-added invitation, lead-in or expression.

The selector matches whole words in the supplied context and can favor a line the other speaker knows how to answer. A line can require a cue from each of two groups, such as a bridge **and** a board. Each licensed reply consumes the preceding line's move, such as offering to go first or proposing a test. Fifteen roles have explicitly linked material. When the pair has no applicable reply, they exchange their own maxims and opening questions. The seed breaks ties and changes which form they prefer to open with. Identical inputs replay identically. The generator reads the catalog and runs entirely in Lean. [Selector](Standalone.lean) · [Regression checks](StandaloneCheck.lean) · [Catalog field guide](Prototypes/README.md)

### Guiding prompts

```text
We do want to have reusable quotations for every role. Multiples.  If the role is generic, add fitting generic quotes. 

So we want to be able to generate stand-alone dialogues this way, think like Gryffindor arguing with Feynman or smth.  where they just emit a quote/meme, depending on a situation.   I do prefer named memes/roles, rather than generics.
```

```text
yes, make a standalone dialogue generator pls, that works even without annotated story.  takes optional context of a story and names of roleplay characters as args... emits dialogue which is mostly memes associated with characters and emoticons
---

pls add this to readme, proceed impl (if not done), get a few samples
--

adding a goal to improve generation for a few iterations.
```

## Two-character dialogue

> can you make a simple prototype of a dialogue setup between two characters with some active mixture pls.  like think some classic chatbot tree/eliza style heuristics plus access to current annotated story/state.  plus they can make a witty quote/comment/meme that is kinda relevant.  or, in the dialogue, drop in an emoticon, like :smile: or smth, use standard.  we can later translate that in text ,like 'she narrowed her eyes'

[Dialogue.lean](Dialogue.lean) lets Nia and Lila talk backstage at a chosen point in Puppets. The default exchange starts with Nia's organizer baseline prompting a casting question. Lila consults the current voice assignment and asks for a joke. Nia's answer depends on whether Mouse is active in her own mixture.

| At this cue | Lila's answer to “Who's doing Mouse's voice?” | Nia's quip |
|---|---|---|
| `possible` | You could read the line. Shall we try it? `:thinking:` | The exchange ends with the proposal open. |
| `ownVoice` (original) | That's my squeak. Got a joke for the programme? | Lila as Mouse, with a guest appearance by Lila as the feet. `:wink:` |
| `delegatedVoice` (alternate) | That's your squeak. Got a joke for the programme? | You on tiptoe, me in the key of squeak. `:smile:` |

From this directory after `lake build`:

```sh
lake env lean --run Main.lean dialogue
lake env lean --run Main.lean dialogue alternate delegatedVoice
lake env lean --run Main.lean dialogue alternate possible 'Who voices Mouse?' 'And the other part?' 'What do you want?' 'I feel nervous.'
lake env lean --run Main.lean dialogue --json original ownVoice
```

With prompts, you supply Nia's lines and Lila replies. “And the other part?” switches between voice and movement using the previous topic. “What do you want?” reads Lila's current intention. “I feel …” invites her to reflect the speaker's own words. The matcher has a small vocabulary and asks for clarification on unfamiliar casting questions. A cue name or Unicode character offset selects a frozen scene. The dialogue is an imagined exchange at that point and lives outside the source story.

In JSON each turn carries the speaker, spoken text, selected rule, any supporting story facts with source spans, and any mixture slots used by that rule. An optional `expression` holds a shortcode separately from the words, ready for a prose renderer. Quips are authored templates. All selection and rendering run in Lean. [DialogueCheck.lean](DialogueCheck.lean) also removes the speaker's mixture while keeping the casting facts fixed to verify that the role-specific joke gives way to ordinary wordplay.

## Multiscale annotation fork

The [annotation tooling](Annotation/) reads the Storyformers catalog and original token records. It gives the catalog a nine-layer organization and adds a Lean reader for persistent state. The [six pilot traces](examples/multiscale-pilots.jsonl) contain the rendered stories, role prototypes, recognized cues, state changes, and the evidence behind each change. They cover Bakery, Puppets, and the interpreter example, each with one controlled mutation.

| Layer | What persists or binds | Pilot input or derived example |
|---|---|---|
| 1. Word | Surface span, lexical identity and sense | Original span and lemma |
| 2. Grammar | Phrase and clause structure, agreement | Original POS and construction fields |
| 3. Reference | Entity IDs, candidate referents and focus | Original entity and antecedent bindings |
| 4. Event and scope | Participants, utterance, temporal and assertion scope | A pending question addressed to Ben |
| 5. World | Physical and social facts | The puppet on Lila’s hand, the shared cake |
| 6. Mind | A particular character’s memories, intentions and affect | Tessa remembers receiving help and expresses a wish to give the cake |
| 7. Embodied memeplex | Instance, carrier, governed component, activation, remaining scope | Lila operates Mouse while Nia voices Mouse. A different instance lets Nia voice the Moon |
| 8. Kernel | Event relationships and episode progress | Accepting the interpreter role, completing it after the agreed number of answers |
| 9. Interpretation | Supported readings and their evidence | At the offer, reciprocity is a possible motive. Sharing the cake later supports a retrospective reading of that offer |

**Two views at the same word.** A causal snapshot contains the facts derived after consuming the prefix through the word. Each update names its rule and the spans used for its premises. Absence means the reader has no current binding. A retrospective addition has its own interval of application and carries the evidence that became available later. For example, at Bakery’s `ev80`, compare `causal.candidateMotives` with `retrospectiveAdditions`. Withdraw the kite report and both disappear, while the cake is still shared. In Puppets, compare the words just after “She could let Nia read the line instead” with the words after the actual performance. The option alone licenses no voice assignment.

From this directory, after `lake build`:

```sh
lake env lean --run Main.lean annotate at interpreter original a2
lake env lean --run Main.lean annotate at interpreter alternate a2
lake env lean --run Main.lean annotate at 02_puppets alternate delegatedVoice
lake env lean --run Main.lean annotate at 01_bakery original ev80
lake env lean --run Main.lean annotate words 01_bakery original > /tmp/bakery-words.jsonl
lake env lean --run Main.lean annotate trace interpreter original
lake env lean --run Main.lean annotate export > /tmp/multiscale-pilots.jsonl
lake env lean --run Main.lean annotate lift 10_camp > /tmp/camp-layers.jsonl
lake env lean --run Main.lean annotate catalog > /tmp/multiscale-catalog.jsonl
lake env lean --run Main.lean annotate check
```

- **Catalog and source compatibility.** [Catalog.lean](Annotation/Catalog.lean) assigns each of the existing 1,024 feature definitions a primary layer and preserves its original ID. `lift` projects any reviewed source in the annotation directory. It preserves token indices, offsets, values and provisional fields. An imported feature stays retrospective regardless of its layer. Layer 7 currently gets its features from the new rules.
- **Grounding.** [Pilots.lean](Annotation/Pilots.lean) binds reviewed phrases to typed events and participants. Bakery and Puppets use the existing story renderers. The interpreter uses an authored eight-turn text with one- and two-question variants. [Rules.lean](Annotation/Rules.lean) recognizes cues as their final character arrives and derives new bindings, expiry and interpretations from earlier events. A single cue inventory serves both endings of each pilot. The three inventories only cover selected passages. They require authoring for new wording, ambiguous references, quotation context, and new role prototypes.
- **Projections.** [Export.lean](Annotation/Export.lean) provides a sparse trace, a query at a cue or Unicode character offset, and one row per lossless token in `words`. Offsets count characters already consumed. A source index in a variant is a provenance link. New spans get output offsets and a null source index. Original rows include the grouped catalog annotations under `wholeStorySource`. Mutated rows can be joined back to source by index, with historical labels available for comparison. Prefix-conditioned training can use the consumed text and the causal projection. The character baseline carries the separately declared cast prior. Variant IDs, future steps and retrospective fields belong in metadata or labels.
- **Guarantees and limits.** [Replay.lean](Annotation/Replay.lean) proves independent binding preservation and invariance to appending later steps. The streaming recognizer also composes across input chunks. [Check.lean](Annotation/Check.lean) compares physically truncated inputs with full traces immediately before and after every recognized cue. It checks the two performance components, role expiry, uptake, audience, quoted dialogue, and missing or mismatched reciprocity evidence. These checks concern the declared cues and rules. In particular, a role-consistent arithmetic answer says little about Ben’s private reasoning. The interpreter pilot tracks the agreement under which he answers.

## Proto-character catalog

The [catalog and field guide](Prototypes/README.md) describe 1,040 named profiles, house identities and reusable components. Each [array entry](Prototypes/catalog.json) has an evidence-backed origin or an authored role definition, with mixture references that resolve to other entries. The annotation pilots now export a catalog ID for the role played in a specific scene. In Puppets, for example, Mouse is a catalog identity shared across tellings, while the person supplying Mouse's voice depends on the story state.

## Run the prototype

From this directory, with the pinned Lean 4.24.0 toolchain installed:

```sh
lake build
lake env lean --run Main.lean check
lake env lean --run Main.lean story Reed withdraw
lake env lean --run Main.lean qa Reed withdraw
lake env lean --run Main.lean json Webb keep
lake env lean --run Main.lean review Reed withdraw BA
```

## Ten-story corpus

The first ten originals in the [reviewed annotation corpus](../storyformers/runs/catalog_annotation_20261107/README.md) now run locally in Lean. Read the [paired text and QA samples](examples/ten-story-comparison.md) to compare the outcomes across all ten. Run these commands from this directory after `lake build`.

```sh
lake env lean --run Main.lean list
lake env lean --run Main.lean check
lake env lean --run Main.lean story 06_snow rename alternate
lake env lean --run Main.lean qa 06_snow source original
lake env lean --run Main.lean json 08_music rename alternate
lake env lean --run Main.lean review 07_picnic source alternate BA
lake env lean --run Main.lean export > /tmp/storyrules.jsonl
```

The corpus interface takes a story ID, `source|rename` for the character name and `original|alternate` for the semantic choice. Bakery maps these switches to Hobb/Reed and keep/withdraw. Its original commands below also expose Webb. The [full JSONL export](examples/ten-stories.jsonl) contains **42 story records and 90 QA pairs** across ten premises, including the ten original texts. Use the `source` field to group siblings for train/test splitting. The file includes both versioned JSON schemas. Each has the fields `source`, `text`, `changes` and `qa`.

| Location | Responsibility |
|---|---|
| [StoryRules.lean](StoryRules.lean) | Name features, surface forms, grounded events and the reciprocity rule. |
| [Rules/Corpus.lean](Rules/Corpus.lean) | Lossless source import, Unicode patch coordinates, patch replay and shared records. |
| [Rules/Payoff.lean](Rules/Payoff.lean) | A guarded change to a named property of a physical carrier. Theorems cover its resulting value and preservation of other slots. |
| [Rules/Branches.lean](Rules/Branches.lean) | Source-bound setup, turn and payoff. Resolves name mentions by entity ID, patches a reviewed span, executes the property change and checks that its evidence occurs in the generated span. |
| [Packs](Packs/) | Nine declarative JSON sidecars. Each identifies the original events and carriers and supplies a reviewed alternative, two possible readings, and their wording. |
| [Bakery.lean](Bakery.lean) | The original specialized case, including inscription dependencies and removal of nonadjacent callbacks. |

Each new pack combines two names with two outcomes. The alternate can replace a single sentence or a longer passage when a later callback also needs repair. The variant records the introduced event separately from the original event. The unchanged QA uses an earlier source anchor. The changed QA uses the resulting property value, with a quotation and offsets into the output. Original event labels retain their source names as provenance. The `sourceIndex` on a multi-token patch identifies its first token; its source character offsets delimit the entire old passage.

**Scope of the checks.** The suite reconstructs each original, checks anchor order and event metadata, replays the patches, checks the changed payoff’s visible evidence, and exercises rejected inputs. The nine alternatives are authored data. The partial state tracks one focal property per new story. Readers still need to assess whether the marked interpretation is convincing or whether another sentence quietly implies an incompatible fact. For example, the original picnic leaves the sign in the reeds and later puts it inside the blanket without narrating its recovery. The alternative keeps it in the reeds. Both renderings remain available for reader review.

## Bakery commands and design

The three reviewed surnames are Hobb, Webb and Reed. `keep` retains the earlier kite repair. `withdraw` removes both Tessa’s report and the later dialogue that recalls the kite and its sock tail. The gift and the shared meal still happen. Read the [full Reed/withdraw story](examples/reed-withdraw.txt) or inspect the [Reed/keep export with the kernel trace, memeplex, exact edits and QA](examples/reed-keep.json).

## What the added annotations express

[Bakery.lean](Bakery.lean) is a typed sidecar on the [original bakery annotations](../storyformers/runs/catalog_annotation_20261107/annotations/01_bakery/). It reads the original JSONL, entities, events and story. Import checks exact text reconstruction, code-point offsets, event triggers, assertion scopes, carrier IDs and the source wording of each withdrawal span. The prototype projects only the fields its rules need. Original token indices (including spaces), entity IDs and event IDs are the join keys.

The sidecar adds six selected kernel occurrences and what each does to a person or physical object. For example, the baker embeds the birthday message in the inscription, and the final letter changes shape in transit. Tessa recalls Mr. Hobb’s earlier help, expresses the wish to give him the cake, and later shares it with him. A Lean rule composes those last three occurrences into a supported reading of returning a kindness. It checks the direction of help, the direction of the gift, the identity of the cake, and the textual order in which the evidence appears. Withdrawing the kite evidence removes support for that reading. It leaves open what happened outside the telling. The activations in this prototype are qualitative.

The JSON export contains the full story, a patch list, the active kernels, manifestations on the carriers, supported memeplexes, an icing consistency score, and three QA answers with source-token evidence. Each patch records the original token, replacement, and half-open source and output offsets in Unicode code points. Deleted tokens have an empty output span. The export is an overlay on one original annotation version. Consumers should use its active trace for variant facts. Historical free-text glosses in the original files still describe Hobb and the original events.

## What Lean checks

[StoryRules.lean](StoryRules.lean) defines the mutation rules and seven theorems. They cover protected uses of a name, agreement of a literal icing letter with its rendered surname, preservation of literal prose and kernel evidence under renaming, commutation of renaming and evidence withdrawal, and loss of the reciprocity interpretation when recollection evidence is absent. A story can declare a protected initial, rhyme class or name meaning. The guard requires a known matching value for each declared use. Bakery marks the written letter as a repairable dependency. Rhyme and name meaning have no annotated use in this fixture. Detecting an unmarked use remains an annotation task.

The independent prose check awards one point for each of the two literal letter references agreeing with the name visible on the cake. A simple Hobb-to-Reed substitution receives 0/2, repairing just one mention receives 1/2, and repairing both receives 2/2. This score measures inscription continuity. The proof obligations concern declared features and the modeled reading; reader judgments address emotional payoff, humor and voice.

[Main.lean](Main.lean) exercises all six variants. With the repair retained, Hobb, Webb and Reed change 0, 11 and 13 source tokens respectively. Removing the memory and its callbacks adds 100 changed token records, including punctuation and spaces. Tests independently replay every patch against the original text, inspect the new prose, and check QA evidence. Controls include a mismatched gift recipient, a different object at the payoff, and a name change that preserves an initial but breaks a declared rhyme.

## Using an LLM judge during development

`review` writes a JSON packet with two full texts and a rubric. `AB` puts the original first and `BA` puts it second. It runs locally and leaves dispatch to the caller. Have a reader or an LLM judge each order, quote the earliest broken passage, and identify the earlier detail it relied on. Turn a reproducible issue into a failing input and a nearby acceptable control. Fix the smallest applicable annotation, renderer or rule and rerun both cases. Keep a taste judgment as a reported preference until a check captures it on other stories. The ten-story comparison exercises the same branch rule on nine additional premises. An independently authored held-out pack would test transfer beyond these development stories.
