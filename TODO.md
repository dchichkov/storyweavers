# Storyweavers Engine Improvements TODO

Engine improvements inspired by interactive fiction systems (Ink, ChoiceScript, Inform 7, Twine, TADS).

## Storyformers, Storyrules and Lean · 640K ought to be enough for anybody

**Start with at least 640,000 symbolic dimensions.** Freeze that space as
the reference. Find concepts that let us pack its states densely, then
recover every state exactly before selecting a smaller space. The working
hypothesis is that useful distinctions grow superlinearly with the available
dimensions even when few are active at once.

### Build the reference space

- [ ] **Establish what counts as a dimension.** The [catalog](storyformers/catalog/README.md)
      has 1,024 typed fields. Give each reusable predicate a stable ID, such as
      `seated_in(actor, seat)`. Bind the participants, scope and evidence at
      runtime. Count the predicate once across all stories. Publish the
      inventory with definitions, activation rules and examples. If we run
      short of 640K distinct predicates, report the gap and keep mining.
- [ ] **Mine candidates from stories.** Join nouns to predicates through
      story-local entity IDs in the [annotated bank](storyformers/runs/catalog_annotation_20261107/README.md).
      Recover Mateo's sitting relation from “left” in “hadn’t left his chair.”
      Keep negation and evidence spans. Compare noun-only, linked-event and
      cross-story profiles. Test whether a profile predicts a new use of an
      object. One chair holding up a sheet is weak evidence for the furniture
      industry's intentions.
- [ ] **Grow the vocabulary from failed substitutions.** The [chair probe](storyrules/experiments/chair/Chair.lean)
      gives a backed barstool full marks on the chair exam. In Storyrules, swap
      a chair for a backed barstool at a low desk and at a high counter. Vary
      the seat height independently of its name. Try one relation,
      `fits_work_surface(seat, person, surface)`, then remove it and repeat.
      In Lean, check that a broken seat changes physical suitability while its
      design survives, and that a proposed repair leaves the seat broken.
      Repeat with tools, containers and lights. Keep predicates that transfer
      to new objects or wording.
- [ ] **Compare ways to expand.** At the same inventory size, try mined
      predicates, distinctions proposed from training errors, and combinations
      of existing predicates that share an argument. For example, join
      `seated_in(person, seat)` and `controls(person, seat)` on both participants.
      Compare with computing the same joins on demand. Record which dimensions
      ever fire and which duplicate an existing prediction. Freeze the full
      states before trying any compression. Retain even rare activations.

### Pack and unpack the full space

- [ ] **Find concepts that pack densely.** Compare a sparse list of active
      IDs and values with two reversible encodings. Group mutually exclusive
      values under one typed field. Separately, learn recurring bundles from
      training stories and encode each as a shared template plus exact edits.
      For example, reuse a seat template and record that this stool lacks a
      back. Preserve the difference between an absent back and an unmentioned
      one. Fall back to literal records for unfamiliar combinations.
- [ ] **Prove the round trip in Lean.** For a fixed, versioned dictionary,
      prove `unpack(pack(x)) = x` for every valid reference state. Preserve
      values, bindings, polarity, scope, time and evidence. Test empty states,
      conflicting reports, unseen combinations and states with more than 32
      active features. Replay Storyrules from decoded states and compare each
      step. One mismatch disqualifies the encoding even if the story reads well.
- [ ] **Price the dictionary.** Measure total bits per token including the
      dictionary, bindings, exceptions and indexes. Report peak memory,
      lookup time and packing and unpacking time on fresh stories. Compare
      against the sparse baseline. A dictionary the size of the library
      should have to pay rent.

### Only then compare smaller spaces

- [ ] **Work down from the full reference.** Try 256K, 64K, 16K, 4K and 1K
      coordinates. For each, specify the value types and bit budget and
      require exact reconstruction of the original 640K-plus state before
      selecting it. Report dropped predicates and top-k truncation separately
      as lossy controls. Keep the full space if no smaller one saves resources
      and passes the round trip.
- [ ] **Test the scaling claim.** Use the 20 inspected stories for development.
      Reserve fresh story families, object combinations and paraphrases before
      mining. Compare deliberately restricted predicate inventories as a
      separate ablation. Hold training data, updates and the activation budget
      fixed. Feed only the [visible prefix](storyformers/PREFIX_ANNOTATION.md).
      Score the next word and its referent jointly. For each minimal pair,
      change one fact and require both answers to be right. Include pairs where
      the answer should stay put. On a fixed suite, count distinct contrasts
      solved across paraphrases at each width. Before the suite saturates,
      does quadrupling the pool more than quadruple the number solved above
      the unchanged baseline? Repeat across seeds and report uncertainty by
      story family. A plateau or a tie with shuffled bindings belongs in the
      [research notes](CONCISE_AND_SARCASTIC_PLAYFUL_HIGH_QUALITY_RESEARCH_NOTES.md) too.

## Word-distribution experiment

- **Ten-round improvement campaign** (2026-11-03–04): complete; all ten rounds measured. `grammarworlds/runs/ten_rounds_20261103/REPORT.md`
  records each frozen implementation and its Luna results. All seven worlds now have
  consequential physical alternatives, with weighted typed Forest sampling,
  guarded execution, visible QA dependencies, and carrier-grounded attention.
  Final mechanical gate: 63 tests; 840 fresh stories in both tenses; 5,040 QA;
  44,908 rejected invalid physical interventions; all 824 audited branching
  states change event mass with attention off while retaining legal frames.
  Original source reproduced all 420 old pool stories and QA exactly before
  generating its matched fresh comparison. No generation changes after the
  final freeze. Fresh matched Luna results: quality 5.56→6.60/9, diversity 1.00→1.86/9,
  QA 7.22→7.88/9, grounded 90.1%→98.2%. See `FINAL_COMPARISON.md`.
  Known defects: `event_log_prose`, `weak_turn`, `repetition`, `too_shallow`,
  `ungrounded_answer` (15 fresh kite answers assume paper without visible
  evidence). Next fix: render or omit that material claim, then evaluate on
  newly reserved seeds; do not relabel the already-seen final sample as held out.
  Next gate: new premises and goal conflicts, not merely more paraphrases;
  independent blinded judge repeats and human review. Keep fresh seeds held
  out until future changes are frozen; retain raw grounding disagreements.
- Luna evaluation of seven short-dialogue worlds (2026-11-03): 140 randomly
  selected past-tense stories and 815 QA pairs; Flex/reasoning none, 14 completed
  responses. Story quality 5.57/9, grammar 8.57, coherence 7.43; within-world
  diversity 0.86/9. Separate QA quality 7.30/9; raw grounded/usable 668/815.
  Evidence: `grammarworlds/runs/luna_short_dialogue_qa_20261103/REPORT.md`;
  `REVIEW.md` distinguishes likely judge false positives from actionable gaps.
  Defects: `too_shallow` (249 QA tags), `ungrounded_answer` (148 raw tags,
  including overly literal paraphrase judgments), `bad_evidence` (68),
  `not_answerable` (9 pottery dent-to-thumb-rest questions). Next gate: explicit
  transformation wording, multi-scene evidence for contextual answers, meaningful
  second sentences, and QA-judge calibration with valid inference examples before
  treating its raw pass rate as accuracy. Preserve matched seeds for a rerun;
  expand causal branches to address low diversity. All 45 local tests pass.
- Short narration, dialogue and grounded QA across all seven worlds (2026-11-03):
  rescue, kite, key, music, greenhouse, library and pottery now share the default
  portable CLI's short style. Physical guards/effects remain intact; routine
  steps execute silently, and QA uses only semantic claims expressed in visible
  text, with exact evidence spans. Typed speech checks speaker/listener presence.
  Unfiltered audit: 840/840 stories replay, 4,884 full-sentence QA pairs and
  10,472 physical guard checks pass; 43 tests and 10 story/QA pins pass.
  Recent four worlds average 58–89 words, down from 136–229. Evidence:
  `grammarworlds/runs/short_dialogue_qa_20261103_v2/REPORT.md`.
  This is authored world-to-text alignment, not arbitrary-English parsing.
  Remaining defects: `repetition`, `too_shallow`, residual `event_log_prose`;
  plot diversity remains narrow. Next measurable gate: independently judge
  narrative quality and QA answerability on unfiltered samples, then extend
  causal QA beyond the small template inventory while preserving evidence checks.
  Multi-turn QA is not implemented in this prototype. Subsequent Luna results
  are recorded above; mechanical grounding checks alone did not establish QA quality.
- Two Terra-authored portable packs (2026-11-03): library (17 event kernels,
  28 new lexical entries) and pottery (24/39), one Terra revision each, no manual
  code repair. Final 240/240 unfiltered stories/replays, 9,666 guard checks and
  120 pottery Care-attention interventions pass. Shared grammar unchanged;
  20 retrieved contracts in 15,552 characters of shared authoring context.
  Cache: first write 4,750 tokens, then three authoring hits of 4,750 each.
  Evidence: `grammarworlds/runs/terra_portable_worlds_20261103/REPORT.md`.
  Luna (20 random past-tense stories/world): quality library 6.0, pottery 5.4;
  diversity 1/9 both. Defects: `event_log_prose`, `repetition`, `too_shallow`,
  awkward prepositions/possessives. Library first pass passed guards but weak
  prose; pottery first pass failed wall-state contract and used wrong IDs.
  Both first passes had mismatched attention fact IDs/preferences; revisions
  repair them. Next gate: richer discourse/causal alternatives with unchanged
  physical checks and the same blinded judge selection. Keep packs experimental.
- Terra authoring cache verified (2026-11-03): old music trial had zero cache
  reads/writes; new requests cache shared engine sources before story/task data.
  Explicit 30m prefix, versioned key; live Flex/high probe wrote 19,950 tokens
  then read all 19,950 (94.53% of second input), with zero second-call writes.
  Evidence: `grammarworlds/runs/terra_cache_probe_20261103/summary.json`.
  Full local suite: 36 tests. Next: track hit ratios on multi-story authoring;
  reuse this boundary when adding the portable catalog authoring runner.
- GF/Codeco **Python rule-port trial**: `grammarworlds/portable/`, with 21 GF
  adaptations, three Codeco-style reference mechanisms, and five local
  composition/binding contracts. No GF/PGF or model runs during generation.
  Four development worlds share these rules; the greenhouse transfer added 32
  lexical entries and 13 semantic kernels with zero changes to frozen shared
  grammar. 1,000/1,000 stories completed/replayed; 2,340 guard interventions and
  51 normalized GF reference cases passed. Full suite: 33 tests. Evidence:
  `grammarworlds/runs/portable_transfer_20261103/REPORT.md`. Rule-context retrieval
  selects bounded contracts/dependencies rather than whole libraries (8 contracts,
  1,867 characters for the complement query). This does not validate a 100k-rule
  runtime or Terra authoring at that scale. Defects: `event_log_prose`,
  `repetition`, `too_shallow`; sparse scene detail and narrow plot families remain.
  Next gate: judge this port separately, test more held-out stories, and port
  relative/question/aspect constructions only from demonstrated gaps. Preserve
  physical/discourse guards and use a packed/lazy forest before claiming large
  recursive-grammar scalability. Full Codeco ACE inventory is not imported.
- Matched music-story rule-authoring trial: `grammarworlds/authoring_trial.py`,
  results in `grammarworlds/runs/authoring_music_20261103/REPORT.md`. Latest
  Luna/Terra on Flex/high got the same ruleset, source story and capability gaps.
  Terra completed first pass; Luna required a larger-cap recovery after a 32k
  truncation. Both completed 60/60 local stories and the initial 20/20 intervention
  cases. Both blinded judges preferred Terra's prose (8.40/7.65 vs 7.05/6.60).
  Post-hoc probes: Luna misses co-performer presence/instrument guards and makes
  14 premature return claims; its complement/possessive rules also break grammar.
  Terra passed those probes. Keep first-pass/recovery evidence distinct. Next
  measurable gate: guard the physical prerequisites of every performer and
  verify intermediate prose claims against effects; improve diversity beyond
  the current 2-3/9 within this constrained source-story family. No author pack
  has been integrated into the production generator.
- `grammarworlds/judge.py` now attaches the shared story-set rubric to
  `gpt-6-luna` (Flex, reasoning none). The 2026-11-03 baseline generated 300
  untouched stories and judged 60: quality 6.38/9, grammar 8.33/9, style and
  storytelling 6.05/9, mean within-scenario diversity 1.67/9. All 300 strings
  differed, but Luna found just 2–3 causal groups per scenario. Saved evidence:
  `grammarworlds/runs/luna_baseline_20261103/report.md`. Defects: `repetition`,
  `event_log_prose`, `too_shallow` (development), and narrow outcomes. Next
  proposed gate: preserve mean quality >=6 while lifting within-scenario
  diversity >=4 through distinct solutions/consequences; compare the fixed
  seeds and fresh held-out samples. This gate is not yet achieved.
- `grammarworlds/` now integrates a local weighted branching grammar, explicit
  next-word distributions, carrier-bound attention, and executable world effects.
  Three situations (rescue/kite/key) use 11 event kernels; meanings stay latent
  until a sentence completes. Run `.venv/bin/python -m grammarworlds --verify`.
  Evidence and limits are in its README, samples, and support audit. Current
  quality limits: repetitive names/transitions, sparse motivations, shared recovery
  arc. Next measurable gate: new argument structures and competing goals while
  keeping semantic completion, probability normalization, and latency checked.
- `grammar_completion_experiment/probe.py` now records/replays a real GF
  Phrasebook autocomplete experiment (14 prefixes; 362 abstract constructors,
  not production rules). Agreement, branching, and stopping work in the sampled
  cases; `eat beer` still parses. Next integration: grammar support + world scores,
  measuring semantic validity separately from syntax. See its README for evidence.
- `word_distribution_demo.py` is an isolated, standard-library prototype: eight
  word positions, exactly four legal alternatives at each, explicit probabilities,
  seeded sampling, and a physical event committed after the sentence completes.
  Authored attention over world facts and prior words adds inspectable logit
  contributions; `--attention off`, `--weather`, and `--prefix` allow interventions.
  Run `python word_distribution_demo.py --verify` for 400-sample checks, grounding,
  reproducibility, and context sensitivity. `--json` exposes the complete trace.
- Limits: fixed grammar and vocabulary, authored weights rather than calibrated
  probabilities, no learned representations, no sampled EOS, one sentence per
  fresh world. All four animal descriptions are deliberately valid for all four
  animals. Next gate: compare held-out next-word distributions against a teacher
  or known probabilistic generator, including KL divergence and attention ablation.

---

## ⭐ North Star — The Memeplex Model (canonical design: [`story.py`](story.py))

Keep every change pointed at the core idea in **[`story.py`](story.py)** (and the
[README North Star](README.md#-north-star-the-memeplex-model--see-storypy)).
Don't let coverage/quality work quietly drift away from it:

1. **Memeplex == story.** Concepts (`Love`, `Fear`, `Envy`), actions/verbs,
   characters, and whole narratives are the *same kind* of composable object
   (algebra: `+`, `+=`, `/`). They differ in scale, not kind.
2. **Embed-or-zero-weight.** A memeplex is a platonic form; it only affects the
   narrative once **embedded in a physical carrier** (book / person / many
   people). *"Stories need to have associated physical objects, or story weight
   is zero."* Un-embedded concepts must **not** surface.
3. **Track the physical level + concept magnitudes.** Each carrier holds how much
   of each concept is present (`Entity.memes` is the seed). The story is the
   evolving state of these embedded magnitudes.
4. **Only allow compatible moves.** Generation must stay consistent with the
   memeplexes already present and how they interact. *Example:* max out `Envy` on
   `Scar(Character, lion)` → the world model should permit only Envy-compatible
   moves and never narrate out-of-character kindness unless the embedded state
   changes first.

### North-star backlog (the gaps between `gen6.py` and `story.py`)

- [ ] **Embed-or-zero-weight rule (engine).** A bare concept must bind to a
      carrier (`ctx.actor` / `ctx.current_object`) as a meme and render its
      *physical manifestation*; if it can't embed, **drop it** (weight zero).
      This is the principled fix for the **`literal_concept`** defect (today the
      engine leaks un-embedded platonic forms as "There was bravery."). Fix in
      `_combine` / `fallback_text`; re-measure with `quality.py` (seed 42).
      **Partial:** `_combine` and concept-only fallback now embed bare concepts
      into the current carrier (or drop them when there is no carrier). Only
      readable abstract states surface as "X felt indifference"; action-like
      concepts such as `HelpOthers` are recorded as memes but no longer leak as
      bad prose. Still needs a full seed-42 `quality.py` regrade and broader
      missing-kernel cleanup.
- [ ] **Compatibility / constraint pass.** Lift the `constraint_pass` /
      `StoryIR` sketch below (search "World Model Constraints") into a real
      AST/execution gate: rescue-needs-danger, fly-needs-a-flying-creature,
      forgiveness-needs-prior-conflict, **plus meme-gated moves** (e.g. a
      maxed-`Envy` carrier resists pro-social kernels). Start with ~4 rules.
- [ ] **Unify representation toward `memeplex == story`.** Today kernels (typed
      Python fns), concepts (float slots), and characters (entities) are three
      different things; converge them toward one composable `Story`/memeplex
      object (see the `@Stories` algebra + deferred execution in `story.py`).
- [ ] **Physical / plausibility model.** Grow the physical layer beyond object
      owner/status (started) toward `story.py`'s `physical()` consistency model
      (real / fantasy / story-world physics, plausibility of moves).
- [x] **Shared weight-reading mechanism (read side).** Added the *general*
      half of weight-driven narration to `gen6.py`: `pick(value, bands)` (a
      magnitude->variant selector), `MOOD_MODIFIERS` (emotion -> manner adverb
      lexicon), and `World.mood()` / `World.mood_lead()` (the actor's dominant
      *transient* emotion as a ready-to-splice adverb, with a per-entity
      anti-repeat guard). Wired into a curated set (`See`, `Walk`, `Observe`/
      `Look`/`Watch`, `Eat`, `Climb`) and the gen6k03 `transitive` factory.
      Design note (confirmed in discussion): the *syntax* generalizes (read via
      `meme()`/`MemeSlot`, select via `pick`, write via `+=`/`@addition`) but the
      *semantics* stay kernel-local — `mood()` covers the common "flavor by
      dominant emotion" case in one line; bespoke kernels still read memes
      directly. **Measured:** fires on **22%** of 3,000 stories (758 adverbs),
      adjacent-dup spam **0.1%**, coverage/execution unchanged. Impact is gated
      upstream — emotions must be embedded densely enough and an action must
      follow — so it grows as coverage/quality improve.
- [ ] **Keep it visible.** Re-read this section before large engine passes;
      record alignment (or deliberate deviation) in PRs.

**Proof-of-concept:** [`memeplex_demo.py`](memeplex_demo.py) already runs `Listen`
/ `Purr` on gen6 — memeplex magnitudes (`Story`/`Love`/`We`) transmit between
carriers via the world model (visible in `generate_world().state()`), and an AST
rewrite reframes `Tell → Listen`. Two gaps it surfaces to fold into the engine:
(a) gen6's `/` operator is **binary suppress** (`X / n`, n≥3 drops `X`), not the
**fractional attention weight** story.py uses (`Content / 10`) — the demo does the
dilution in Python; a real fractional-weight model is still TODO (see "Fragment
weights"); (b) the 3-arg memeplex `Listen` ties with the generic intransitive
`Listen` and only wins because the demo reorders variants — dispatch should prefer
the more *specific* typed variant on ties.

> Status table (which principles are realized today) is in the
> [README North Star](README.md#-north-star-the-memeplex-model--see-storypy).

---

## Status Update — `gen6.py` (unified engine)

Much of the design below has now been prototyped and assembled into a single
self-contained engine: **`gen6.py`**. It fuses the two `*6` prototypes plus a
coherency layer:

```
source --[declarative rewrites]--> --[coherence tagging]--> --[typed-world execution]--> --[narrate]--> story
```

| Capability | Where | State |
|------------|-------|-------|
| Typed kernels + backtracking dispatch | `gen6.py` (from `wrld6.py`) | ✅ Done |
| World/Entity state, meme `+=`, effect + narration trace | `gen6.py` (from `wrld6.py`) | ✅ Done |
| AST → AST declarative rewrites (`Rewrite`, `+`-chain windowing, meta call-names) | `gen6.py` (from `rewr6.py`) | ✅ Done |
| **Coherency layer**: pronoun tagging pass (`tag_coherence`) + central `_use_pronoun`/`_transition` handling | `gen6.py` | ✅ Done |
| Minimal typed kernel set (~35) ported from `gen5.py` | `gen6.py` | ✅ Done |
| `generate()` / `generate_world()` entrypoints | `gen6.py` | ✅ Done |

This directly addresses the **"Fundamental Problem: Direct Interpretation"**
below: instead of every kernel deciding pronouns/transitions/prerequisites, a
single AST pass tags continuation sentences and the renderer (`World.say`)
honours the tag. Kernel bodies stay tiny and typed.

**`gen6.py` is now the engine** and all tooling runs on it. The previous engine
(`gen5.py` + its `gen5kXX` / `char5kXX` packs, rich NLG, 800+ kernels) has been
moved to `legacy/` for reference only. `wrld6.py` / `rewr6.py` remain at top level
as the reference demos that `gen6.py` was assembled from.

Run it:

```bash
python gen6.py
```

## Status Update — `gen7.py` (MUD-like StoryWorld prototype)

`gen7.py` is a clean-break vertical slice that parses TinyStories kernel ASTs
into semantic `Frame` commands, applies them to a persistent `StoryWorld`, and
renders from event/state history. It intentionally does **not** import gen6
kernel packs; the goal is to test whether MUD-like world simulation at the
kernel/AST level produces better tiny stories than template-first execution.

Run it:

```bash
python gen7.py --story-id data00:36222
python gen7.py --story-id data00:36222 --qa
python gen7_story_tests.py --run
python gen7_story_tests.py --run-qa --qa-limit 12
python gen7_story_tests.py --sample 10 --seed 777 --scan 20000 --show-qa --qa-limit 8 --show-kernel
```

Current slice:

| Capability | Where | State |
|------------|-------|-------|
| Standalone parser/world/renderer entrypoints (`parse_story`, `generate_world`, `generate`, `render`) | `gen7.py` | ✅ first prototype |
| Pack registry for distributed gen7 semantics (`direct_alias`, `direct_handler`, `renderer`) | `gen7.py`, `gen7packs/` | ✅ first extraction |
| Physical carriers with object status/owner/location, relation edges, and meme magnitudes | `StoryWorld` / `Entity` | ✅ seed model |
| Semantic frames for character setup, find/lost/search/ask/help/give/broken/fix/play/fear/rescue/friendship/lesson/reaction/transform | `Parser.direct_call` + `gen7packs.actions` | ✅ first slice |
| First renderer pack for desire/find/search/loss/ask/help/play/friendship/lesson/emotion/encounter/problem/transform/visit/object-state frames | `gen7packs.renderers` | ✅ first extraction |
| Lowercase object/state normalization (`lost(toy)`, `broken(toy)`, `hook(stick,string)`) | `LowerExpr` lowering | ✅ partial |
| Trace-derived templated QA (`generate_qa`, `StoryWorld.questions`, `--show-qa`) | `gen7.py`, `gen7_story_tests.py` | ✅ first slice |
| 294 representative pinned stories from `data00` + `data01` | `gen7_story_tests.py`, `gen7_story_tests/` | ✅ snapshots pass |

Known gaps from the first 20 pins:

- [~] Scale gen7 sampling as part of every quality iteration. `gen7_story_tests.py`
      now has `--sample N --seed S --scan M`, which prints deterministic
      unpinned gen7 candidates with summary, generated text, and original text.
      The first sampled batch promoted 5 additional pins (`data00:14971`,
      `data00:18138`, `data00:18146`, `data00:9315`, `data01:3375`), bringing
      the suite to 55. A second sampled pass promoted 5 more (`data00:47709`,
      `data00:67975`, `data00:69885`, `data00:99040`, `data01:79405`),
      bringing the suite to 60. A third pass promoted 8 more (`data00:40043`,
      `data00:75795`, `data01:29057`, `data01:35953`, `data01:44968`,
      `data01:70172`, `data01:736`, `data01:81695`), bringing the suite to 68.
      A fourth pass promoted 8 more (`data00:14223`, `data00:22532`,
      `data00:29570`, `data00:49296`, `data00:49741`, `data00:6868`,
      `data00:70047`, `data01:45689`), bringing the suite to 76.
      A fifth pass promoted 8 more (`data00:14843`, `data00:29609`,
      `data00:87381`, `data01:49007`, `data01:50258`, `data01:61444`,
      `data01:80028`, `data01:86168`), bringing the suite to 84.
      A sixth pass promoted 8 more (`data00:31075`, `data00:32293`,
      `data00:52281`, `data00:70806`, `data01:10250`, `data01:74091`,
      `data01:77353`, `data01:92444`), bringing the suite to 92.
      A seventh pass promoted 8 more (`data00:4534`, `data00:51657`,
      `data00:86751`, `data00:96047`, `data00:97714`, `data01:21445`,
      `data01:37775`, `data01:80705`), bringing the suite to 100.
      An eighth pass promoted 8 more (`data00:25709`, `data00:45243`,
      `data00:4922`, `data00:49762`, `data00:57522`, `data01:20285`,
      `data01:35318`, `data01:70276`), bringing the suite to 108.
      A ninth pass promoted 8 more (`data01:67823`, `data00:87633`,
      `data00:36589`, `data00:60763`, `data00:66052`, `data00:67173`,
      `data01:32325`, `data01:64888`), bringing the suite to 116 and adding
      fresh QA/narrative pressure around nested rescue roles, Quest/Longing
      dedupe, stolen-object ownership, apology/friendship, and rough sampled
      failures.
      A tenth pass promoted 10 more (`data00:40058`, `data00:50592`,
      `data00:75825`, `data00:782`, `data01:29106`, `data01:36002`,
      `data01:45014`, `data01:773`, `data01:78472`, `data01:81764`), bringing
      the suite to 126 and covering reveal/share, mechanic repair QA, accident
      recovery, rescue-role failures, transformation, comfort state, permission
      consequences, friendship, and sail/desire rendering.
      An eleventh pass promoted 10 more (`data00:14228`, `data00:22541`,
      `data00:29583`, `data00:49316`, `data00:49761`, `data00:55409`,
      `data00:63155`, `data00:6872`, `data00:70084`, `data01:45748`), bringing
      the suite to 136 and adding pressure around object-help QA, healing/action
      wrappers, bad endings, future desires, chore cooperation, wrapped rescue
      targets, transformations, locked-library fear, and tooth-pull actions.
      A twelfth pass promoted 10 more (`data00:14853`, `data00:29623`,
      `data00:87422`, `data01:13446`, `data01:50322`, `data01:61502`,
      `data01:62676`, `data01:74179`, `data01:80093`, `data01:86244`), bringing
      the suite to 146 and adding pressure around picnic theft/return, door
      surprises, microscope/old-object references, vehicle comfort, singing as
      healing, object-help with nest/sticks, nest loss ownership, and ambiguous
      gift semantics. The same pass also taught gen7 explicit `boat` / `boats`
      character declarations so vehicle protagonists render as physical carriers
      instead of person-like placeholders.
      A thirteenth pass promoted 10 more (`data00:31087`, `data00:32307`,
      `data00:70839`, `data01:10296`, `data01:15496`, `data01:26839`,
      `data01:74155`, `data01:77422`, `data01:85435`, `data01:92520`), bringing
      the suite to 156 and adding pressure around washing/faucet chaos, baking
      workflow, family comfort after injury, fog/prank resolution, comet sharing,
      magical lock/flower gifts, sun/cloud balance, cactus caution, picture
      hanging, and caterpillar self-acceptance. The same pass fixed modifier
      wrappers such as `old(microscope)` so they preserve their physical carrier,
      and filtered broad type traits such as `Child` / `insect` out of character
      descriptions when the specific carrier is already known.
      A fourteenth pass promoted 10 more (`data00:4536`, `data00:49002`,
      `data00:51682`, `data00:86786`, `data00:96091`, `data00:97764`,
      `data01:21493`, `data01:26407`, `data01:5646`, `data01:98922`),
      bringing the suite to 166 and adding pressure around comfort/replacement
      QA, heavy-object teamwork, birthday cleaning, accident consequences,
      roof repair help, advice/internalization, storm safety/helping, sandcastle
      role binding, and bird rescue. The same pass fixed comfort frames so
      replacement context such as `Replacement(old=toy, new=car)` can ground
      narrative and QA answers.
      A fifteenth pass promoted 10 more (`data00:25720`, `data00:45266`,
      `data00:4925`, `data00:49783`, `data00:57549`, `data01:20333`,
      `data01:35375`, `data01:70341`, `data01:7574`, `data01:82377`),
      bringing the suite to 176 and adding pressure around rain/inside-play
      transformations, lollipop game stakes, protector/rescue roles, play
      desire QA, surprise gifts, cane safety, tent/rain play, cat sharing,
      careful climbing, and kitchen overflow lessons. The same pass added
      explicit `panda` character typing, normalized play desires in QA, and
      rendered `Play(outside, friends)` as outdoor play with friends.
      A sixteenth pass promoted 10 more (`data00:36603`, `data00:60792`,
      `data00:66082`, `data00:67208`, `data00:80214`, `data00:87670`,
      `data01:32378`, `data01:35798`, `data01:52091`, `data01:64959`),
      bringing the suite to 186 and adding pressure around surprise gifts,
      goat wandering/friendship, vehicle travel, pretend astronauts, horse/bird
      nest help, pirate-ship quests, friend study help, cat rescue, cooking help,
      and swan/fish cooperation. The same pass added explicit `goat`, `horse`,
      `car`, `swan`, and `elder` carrier typing, plus a small article fix for
      silent-h words such as "honest".
      A seventeenth pass promoted 10 more (`data00:15878`, `data00:45384`,
      `data00:6343`, `data00:79188`, `data00:89887`, `data00:92450`,
      `data00:92881`, `data01:28179`, `data01:61915`, `data01:71488`),
      bringing the suite to 196 and adding pressure around human/girl typing,
      bull friendship and hug desires, balloon replacement, wish fulfillment,
      pet/owner praise, mud-castle disruption, lawyer help, dress-up dog
      surprises, teddy adventure protection, and cooking/meal QA. The same pass
      added explicit `bull` and `teddy` carrier typing, name-aware `Girl` and
      `Amy` inference, and normalized `hug` / `adventure` desire phrasing in
      prose and QA.
      An eighteenth pass promoted 10 more (`data00:11422`, `data00:22522`,
      `data00:42218`, `data00:44795`, `data00:97266`, `data01:23486`,
      `data01:58416`, `data01:73055`, `data01:8082`, `data01:87711`),
      bringing the suite to 206 and adding pressure around swing apologies,
      popularity/kindness lessons, ant teamwork, princess self-acceptance,
      snack returns, dog/tree cooperation, breakfast prayer/assertiveness,
      dentist caution, magical ball return, and race perseverance. The same
      pass normalized concept surface forms such as `PriceIrrelevant`,
      `NoStupid`, `RespectSelf`, `HighFast`, and `Reciprocal`, rendered
      `Popular` / `princess` desires as state/action desires, and made two-party
      hugs render as a shared hug.
      A nineteenth pass promoted 10 more (`data00:1806`, `data00:43611`,
      `data00:68804`, `data00:74157`, `data00:78016`, `data00:94530`,
      `data01:25206`, `data01:31935`, `data01:46791`, `data01:49629`),
      bringing the suite to 216 and adding pressure around stuck-door help,
      leash return, attic injury lessons, backyard danger, penny honesty,
      butterfly distraction, market selling, robot assistance, garden
      responsibility, and belonging/community. The same pass made action
      desires like `sell(vegetables)` surface in prose and QA, made
      `Belonging` render as wanting to belong, and made `Twist(handle)` render
      as twisting the handle in help prose and QA.
      A twentieth pass promoted 10 more (`data00:29172`, `data00:2937`,
      `data00:33361`, `data00:34496`, `data00:4707`, `data00:56879`,
      `data00:7474`, `data01:26992`, `data01:38956`, `data01:87080`),
      bringing the suite to 226 and adding pressure around rescue-then-accident
      causality, stuck wardrobe help, injury/care support, flower self-acceptance,
      toy-train empathy, fish/dragon transformation, reach/cooperation, deaf
      parent visual cues, animal-naming/meals, and cardboard-box spaceship play.
      The same pass added explicit `flower` character typing, normalized
      `cardboardbox`, and rendered/answered `Throw(ball)` help as throwing the
      ball.
      A twenty-first pass promoted 10 more (`data00:13438`, `data00:32099`,
      `data00:60955`, `data00:78059`, `data01:23726`, `data01:43341`,
      `data01:59459`, `data01:61198`, `data01:86445`, `data01:92217`),
      bringing the suite to 236 and adding pressure around fisherman/bird deals,
      deaf-library communication, simple toy-car joy, redemption/apology,
      swim/barrel caution, mirror tragedy, lazy catch/read loops, faucet
      accidents, reef exploration, and tea-party conflict resolution. The same
      pass improved common name inference for `Tom` and `Jane`, and normalized
      `swim` / `real train` desire phrasing in prose and QA.
      A twenty-second pass promoted 10 more (`data00:10929`, `data00:24230`,
      `data00:49065`, `data00:99253`, `data01:16695`, `data01:26577`,
      `data01:35596`, `data01:43580`, `data01:45202`, `data01:69897`),
      bringing the suite to 246 and adding pressure around nested ask/play
      goals, rescue-role drift, bad-food lessons, missing creation/library
      events, fire/help causality, tea-party conflict, parent/child repair
      lessons, lost-bear reunions, hot-object warnings, and multi-character pet
      help. The same pass preserved nested `Ask(play(toy))` intent as an action
      goal, rendered `shake(toy)` play as playing with the toy, added play-object
      QA, and normalized `WorldBetter` / `CommunityBenefit` lesson concepts.
      A twenty-third pass promoted 10 more (`data00:27293`, `data00:4638`,
      `data00:67122`, `data00:73979`, `data00:77920`, `data00:96836`,
      `data01:24610`, `data01:42508`, `data01:55376`, `data01:82345`),
      bringing the suite to 256 and adding pressure around vehicle cautionary
      decline, pet-name inference, helmet safety lessons, kite-help role binding,
      truth/promise continuations, stuck-box loss, search/find confidence,
      sharing-is-caring friendship, fragile-toy repair, and cat journey events.
      The same pass narrowed bare `Help(X)` role binding, preserved explicit
      helper actions such as `Help(Mittens, carry(bone))`, rendered
      `Continuation(... remember(...))` as memory instead of play, used frame
      snapshots for `Take` object state, and normalized truck/vehicle/caregiver
      carrier descriptions plus helmet/truth/sharing lesson text.
      A twenty-fourth pass promoted 10 more (`data00:15828`, `data00:19373`,
      `data00:22466`, `data00:49517`, `data00:98139`, `data01:14886`,
      `data01:19355`, `data01:21909`, `data01:30015`, `data01:48070`),
      bringing the suite to 266 and adding pressure around bury/missing/new friend
      plant arcs, fetch/play QA, rotten-food caution, owl box-opening
      requests, tragic sailing accidents, snail/giraffe/king carrier typing,
      bike sharing, unpacking routines, and redemption/return scenes. The same
      pass added `snail`, `giraffe`, and `king` carriers, normalized `Bury`,
      `Missing`, `NewFriend`, and object-bearing `Care` into frames, preserved
      nested open requests as action goals, rendered fetch/game play as actions
      instead of object lists, and kept frame-time state for buried objects.
      A twenty-fifth pass promoted 10 more (`data00:14953`, `data00:24249`,
      `data00:2749`, `data00:38685`, `data00:48655`, `data00:76484`,
      `data00:84753`, `data01:82926`, `data01:86967`, `data01:99051`),
      bringing the suite to 276 and adding pressure around bird rescue/recovery,
      tree loss lessons, fragile-ball replacement, reading comfort, collective
      box opening, kitchen caution, fitness advice, butterfly mood repair,
      clown self-care, and blueberry moderation. The same pass added `clown`
      carrier typing plus `Jenny`/`Will` name inference, normalized
      `Moderation`, `Illness`, and `HospitalStay`, improved lesson wording for
      dependable/strong, stories-heal, no-play, fit, stay-happy, self-care, and
      moderation, and made play-outside QA answer as an activity rather than an
      object.
      A twenty-sixth pass promoted 10 more (`data00:23274`, `data00:39058`,
      `data00:59661`, `data00:65997`, `data00:70736`, `data00:76136`,
      `data00:78482`, `data01:10599`, `data01:48975`, `data01:95069`),
      bringing the suite to 286 and adding pressure around fear/overcome
      endings, snake/tie escape lessons, rainy street play, horse/friendship
      routines, fire-rescue role binding, castle collaboration, lemon/box cleanup,
      fake-food caution, radio comfort, and empathy during tree-climb encounters.
      The same pass moved common lowercase phase verbs into executable frames
      without over-rendering `jump`/`splash`, added a `RainyPlay` pack handler,
      preserved bite argument order, repaired comfort role defaults for
      joke/silly-face vs replacement comfort, made broken-state problem QA drop
      state-marker objects, and made rescue-building QA answer with people in
      the building rather than the building itself.
      A twenty-seventh pass promoted 8 more (`data00:56094`, `data00:60479`,
      `data00:73707`, `data00:77951`, `data00:93435`, `data01:23829`,
      `data01:38112`, `data01:54058`), bringing the suite to 294 and adding
      pressure around gentle-puppy collar removal, exploration desire,
      bee-sting comfort, bright-jug persistence, seal/matching-ball play,
      new-friend race/play, mean-kids teasing, and oatmeal provision/thanks.
      The same pass added seal carrier/pronoun support, narrowed `Value(...)`
      into gentleness-only lesson normalization, preserved `Keep(...)`,
      `Provision(...)`, `Consumption(...)`, `Thanks(...)`, `Tease(...)`, and
      `Sting(...)` as executable frames, collapsed modifier-only physical
      observations, and replaced generic QA second sentences with verb-specific
      world-state/context answers.
      Continue adding 5-10 reviewed pins per quality pass so regressions and new
      failure modes stay visible.
- [~] Add trace-derived QA generation to gen7. `StoryWorld` now carries
      deterministic templated `QA` pairs built from simulated frames, with
      `generate_qa(...)`, `gen7.py --qa`, `gen7_story_tests.py --show-qa`, and
      `--run-qa` for smoke testing. Current templates cover declarations,
      desires, discoveries, loss/break/fix, exchange, help/rescue, friendship,
      emotion, lessons, play/visit locations, injuries/problems, threats,
      scare-away, creation, unlock/instrument, wind effects, and reunion.
      Remaining work: move QA template registration into packs alongside
      renderers, add negative/why/what-next questions from causal links, and
      grade QA answerability against `StoryWorld` frame/entity ids before any
      comparison to original texts.
- [~] Make gen7 QA a sampled, scored quality surface. Every gen7 quality
      iteration should sample QA with `--show-qa --show-kernel`, read it beside
      the kernel, generated story, and original text, promote rough QA cases
      into pins or fixtures, and improve repeated failure classes just like
      story prose.
      `--run-qa` now reports deterministic quality metrics and enforces
      full-response shape, multi-sentence answers, minimum question-kind
      diversity, and a maximum duplicate-question rate of 10%. Remaining work:
      add answerability/groundedness checks against frame/entity ids, per-kind
      distribution floors, and a scored QA worksheet using a controlled defect
      vocabulary (`bare_answer`, `ungrounded_answer`, `duplicate_question`,
      `wrong_focus`, `missing_causality`, `not_answerable`, `too_shallow`,
      `followup_lost_context`).
      Fresh sampled defects: `data00:17523` shows generic lesson QA despite a
      causal road/car danger in the original; `data01:13942` produces useful
      emotion QA but misses repair causality and asks from the wrong focus
      around robot/girl help; `data00:18753` demonstrates that snapshot-green
      friendship QA can still miss late tragic outcomes. Newer QA/story samples
      add: `data00:4536` has wrong character typing ("attached teddy child"),
      weak recipient grounding, and misses the ruined-teddy heartbreak; `data00:49002`
      produces shallow teamwork QA despite clear heavy-anchor struggle/process
      frames; `data00:96091` exposes wrong helper focus ("helped friendship
      someone") and generic fix QA; `data01:26407` produces the bad
      `wrong_focus`/`too_shallow` answer "Comfort comforted Timmy"; `data01:5646`
      flips the sandcastle builder from Sue to Tim, so maker QA mirrors the
      wrong role. The latest sampled batch adds `nested_action_noun` failures
      (`asked Luna for ask`, `played with the shake`), `bare_lesson_concept`
      (`world better`), `wrong_focus` rescue-role drift (`Tim rescued someone`),
      and `missing_causality` around fire/tea-party/repair setup. The newest
      sampled batch adds `continuation_as_play` (`played with the remember`),
      `generic_threat_answer` (`Take appeared as a danger`), `late_state_leak`
      (`took the broken car` before the break event), `broad_trait_noise`
      (`caregiver warn mother`, `big vehicle truck`), and a split
      `wrong_focus` class where bare `Help(Sue)` should use the current
      protagonist but explicit helper actions must keep the named helper. The
      latest long-tail sample adds `action_object_list` (`played with fetch and
      ball`, `played with game and friends`), `missing_action_frame` (`Bury`,
      `Missing`, `NewFriend`, `Care` disappearing as annotations),
      `missing_carrier_type` (`snail`, `giraffe`, `king`), and
      `nested_request_goal` (`asked Owl for the open`). The newest sample adds
      `generic_lesson_phrase` (`stories heal`, `stay and happy`, `self care`),
      `play_location_as_object` (`played with outside`), `missing_name_inference`
      (`clown joyful bobo`), and `moderation_without_food` (`important lesson`
      for `Moderation(blueberry)`). This pass adds `phase_action_annotation`
      (`Bite`, `Climb`, `Run`, `Throw`, `Hold` disappearing or becoming noun
      objects), `overbroad_action_lowering` (`Jump`/`Splash` rendering as
      awkward play frames), `bite_argument_order`, `comfort_role_ambiguity`,
      `fire_rescue_actor_drift`, and `problem_state_as_object`. The newest
      sampled QA/narrative defects add `overbroad_observation_alias`,
      `overbroad_value_lesson`, `group_lost_as_owned_objects`,
      `abduction_emotion_ordering`, `modifier_as_object`, and
      `generic_qa_second_sentence`.
- [~] Upgrade gen7 QA answers from bare facts to full responses. QA answers now
      normalize fragments into complete two-sentence responses and `--run-qa`
      reports 100% full-response / multi-sentence rate on the 294 pinned stories
      (`1472` QA pairs at `--run-qa --qa-limit 12`, 19 question kinds, 0.0%
      duplicate questions, and `0` generic audit-style second sentences / `0.0%`).
      The smoke gate now reports generic second-sentence rate so future passes
      can keep answers contextual instead of falling back to audit boilerplate.
      Remaining work: make more second sentences causal and world-state-rich by
      using ownership, location, prior problem, later consequence, and relation
      changes; for example: "Max found the key in the grass. He kept it and
      later used it to unlock the leash."
- [~] Improve phase-local role binding and QA variety from sampled defects.
      Keyword phases now have an explicit local actor scope, so examples such as
      `Accident(Pete, process=Chew(...))`, `Teach(Sam, Sword)`, and
      `Ask(Mittens, carry(bone))` preserve the intended actor/patient roles
      instead of drifting to the observer or last-declared character. Emotion QA
      now asks specific yes/no feeling questions for single-emotion frames, which
      cut duplicate questions in the pinned smoke run. Remaining work: render
      parent responsibility and observer guilt more causally, not just as adjacent
      events.
- [~] Preserve nested object modifiers and plural carriers from sampled defects.
      Lowercase wrappers such as `big(purple(shell))` now keep the physical shell
      carrier with adjective traits, so narrative and QA say "the big purple
      shell" instead of "the big." Missing animal/group carriers (`owl`, `hawk`,
      `fairy`, `birds`, `animals`) now infer nonhuman or plural types, and safe
      state rendering uses plural copulas. Remaining work: move modifier/action
      classification into gen7 packs and model group actions like `Hide` without
      placeholder objects.
- [~] Render simple desired actions as actions, not noun wants. Sampled
      `Longing(fly)`, `Longing(Play(golf))`, and `Longing(Big + Pretty)` now
      produce "wanted to fly", "wanted to play golf", and "wanted to be big and
      pretty" in both prose and QA. `Paint(...)`, `Create(...)`, and
      `Meal(...)` now lower through gen7 packs, giving sampled mouse-painting,
      toy-car, and family-dinner stories concrete action frames. Remaining work:
      improve action-object composition beyond the narrow toy-car case and model
      care sequences such as bath / hot chocolate / medicine as richer state
      changes.
- [~] Improve travel/splash desires, vehicle carriers, and positioned find QA.
      Sampled `Longing(Travel)` and `Desire(Splash(puddle))` now render as
      actions in both prose and QA, `Bus(Character, big + red + vehicle)` no
      longer becomes a plural declaration, and `Find(passport, under(couch))`
      answers "her lost passport under the couch" instead of joining the location
      as a second found object. Remaining work: fix actor focus in nested rescue
      and walk stories, and drop low-value future placeholders like "found the
      more."
- [~] Preserve object-state timing and recipient QA from sampled defects. State
      wrappers such as `broken(modelairplane)` no longer mutate shared objects
      during parsing, so earlier desire frames do not inherit future damage while
      later loss frames can still mention the broken object after simulation.
      `modelairplane` now renders as "model airplane", `give` questions ask
      "Who did X give to?", and simple-hook QA matches the renderer. Remaining
      work: assign observer/parent lessons to the correct actor in cautionary
      stories and improve low-value loss targets such as abstract "fun".
- [ ] Prototype multi-turn gen7 QA. Add a small conversation state over
      `StoryWorld` that remembers the last entity/event/question type, so
      follow-ups like "Why?", "What happened next?", "Who helped?", and "Where
      was it?" resolve against the same executable event trace instead of the
      rendered English. Start with deterministic templated turns and a smoke
      sampler before attempting broader dialogue behavior. The first smoke gate
      should verify at least: follow-up answers remain full multi-sentence
      responses, refer to the same frame/entity id as the prior turn when
      appropriate, and fail closed with "the trace does not say" style answers
      when the world model has no grounded answer. Add a sample mode that prints
      a short scripted conversation after selected QA pairs, and score
      `followup_lost_context` separately from ordinary `wrong_focus`.
- [~] Split gen7 out of the giant-if prototype. The frame-name ontology now lives
      in `gen7packs.actions`, and a first high-frequency renderer batch lives in
      `gen7packs.renderers`. `gen7.py` still owns too much role normalization and
      many residual render branches; next migrations should move direct-call
      special cases into `direct_handler` packs and split world constraints/effects
      by frame kind while keeping the 294 snapshots green.
- [~] Continue pack-local quality fixes from rough samples. Untyped common names
      now infer likely child/person types (`Lily(Character, Neat + Kind)` renders
      as a girl rather than a literal "lily"), play locations use scene
      prepositions ("in the woods", "at the park", "on the sand"), action-like
      desires such as `Longing(jump(pit))` render as verbs, scoped warnings attach
      to the parent actor, and renderer-pack handlers for `Return`/`Praise` avoid
      "returned the play" / "praised someone" style fallbacks. Remaining work:
      owner transfer for chewed/lost toys, explicit rescue-agent extraction, and
      broader action ontology for `Build`/`Use`/`Show`/`Celebration`-style beats.
- [~] Broaden the first gen7 action ontology slice. `Pull(rope, Bear, Tim)` now
      lowers to a rescue child frame so parent `Rescue(Tim, ...)` can render
      "Bear rescued Tim"; `Build`/`Use`/`Show`/`CalendarAdd`/`Anticipation`/
      `Celebration` now have first-pass frame/rendering support; executable
      suggestion wrappers are suppressed when their child action already renders.
      This improves pinned fort, calendar, show-and-tell, rescue, and retrieve
      stories while keeping snapshots deterministic. Remaining work: move more
      direct-call special cases out of `gen7.py`, model inventory/ownership for
      damaged toys, and make group builders/celebrations less template-like.
- [~] Add first damaged-object ownership semantics. Routine play now embeds
      simple owned toy objects, `Incident(Dog, chew(toy))` survives as a `chew`
      frame, `chew` marks the object damaged without transferring ownership, and
      later `Loss(toy)` keeps the owner as the emotional subject. The pilot/toy
      sample is now pinned (`data01:73907`) and renders "Dog chewed her toy.
      Lily lost her toy..." instead of making the dog own the toy. Remaining
      work: generalize inventory beyond play/toy traits and render damaged/lost
      state with richer recovery/repair consequences.
- [~] Clean up vague structural renderer fallbacks. Empty `Routine(...)` wrappers
      now drop instead of rendering "had a familiar routine", location-only
      routines avoid duplicating later concrete scene actions, routine participant
      groups propagate into child play frames, vague `Outcome(... Friendship ...)`
      wrappers are suppressed, and stateful outcomes such as the seed story render
      a real consequence ("stayed small and felt sad"). Remaining work: replace
      the long tail of generic lesson phrasings with state-aware morals and move
      these renderer overrides into smaller domain packs as the ontology grows.
- [~] Replace common placeholder morals with actionable lesson text. The gen7
      renderer pack now maps recurring lesson memeplexes such as `Careful`,
      `Cooperation`, `NoStrangerTalk`, `UnknownNotScary`, `AskingForHelp`,
      `Responsibility + Kindness`, `Help + Friendship + Joy`, `GoodFeel`, and
      `Change` to concrete
      morals ("learned to be careful", "learned that working together helped")
      instead of the generic "learned an important lesson about X" fallback.
      Remaining work: make these topic rules data-driven packs and let relation
      / meme magnitudes choose the moral when multiple lessons are plausible.
- [~] Improve simple request/recipient role flow. `Ask(..., want=...)` now keeps
      the requested object as the goal, one-character `Give`/`Teach` calls infer
      the prior protagonist as recipient/student, and the pinned breakfast story
      renders "asked Mommy for the cereal" / "gave Lily a bowl of cereal" instead
      of help/someone fallbacks. Remaining work: model teaching content/tools
      explicitly (for example `raingauge`) and broaden breakfast/inventory
      semantics beyond the first cereal+bowl case.
- [~] Preserve more sampled process events as world frames. `puppy` declarations
      now keep the animal type/traits, `icecream` normalizes to "ice cream",
      `Obtain`/`Unlock`/`BlowAway`/`Threat`/`Alarm`/`Scare`/hospital comfort
      calls render as concrete events, and `Accident(...)` is no longer a blunt
      injury alias: body-part accidents become injuries, scale accidents break
      the scale, child-action accidents let their children speak, and jump-into-
      pit accidents become stuck/problem beats. Remaining work: generalize
      possession/instrument relations so "held the key in its mouth" and
      "used the key to unlock the leash" come from inventory semantics rather
      than renderer-local object patterns.
- [~] Expand sampled action and carrier coverage. `pointyrock`/`toycar`
      normalize to readable compounds, named birds now render as birds, and
      sampled `Eat`/`Wipe`/`Nap`/`Dream`/`Print`/`Habit`/seed `Growth`/bug
      `Learning(Grow)` calls now produce concrete frames or lessons. This improves
      the new climb/rescue, seed/bug, cheese-printing, monkey/banana, toy-car,
      and bird-teaching pins while preserving older Growth/Learning stories.
      Remaining work: model `SunBake`, missing ingredients, bathrobe dirty/clean
      state, and better action-object desires such as "wanted friends" / "wanted
      carry outside" as structured goals instead of noun phrases.
- [~] Preserve named nonhuman carrier identity in discourse. Repeated animal,
      plant, and object-carrier actors now keep their story name instead of
      collapsing long action chains to ambiguous "It ..." subjects; this also
      exposes true actor transitions such as Lily the cat rewarding Max. `Quest`
      now preserves `objective=` as the desire goal, so a food quest renders as
      wanting food instead of "something special". Remaining work: add a richer
      reference planner so named nonhumans can alternate names, pronouns, and
      role phrases without losing clarity.
- [~] Expand helper/advice action semantics. `method=` is now executable phase
      data, `Cut(...)` lowers into a reusable action frame, `Help(...,
      method=Ask(...) + Cut(bush))` renders the concrete action ("helped cut the
      bush") instead of "helped by asking for help", and advice about `AskHelp`
      renders as "advised asking for help". Remaining work: represent advice as
      an explicit speaker/listener/command frame so refusals can say what was
      refused rather than generic "said no".
- [~] Suppress empty structural desires and recover simple visit hosts. `Quest`
      no longer invents "wanted something special" when the AST has no explicit
      goal, single-character visits now infer the first declared protagonist as
      host (`Sam visited Tim`), and parent `Bake(...)` wrappers are suppressed
      when a concrete child bake already renders the baked object. Remaining
      work: infer positive goals from problem/process traces instead of merely
      dropping empty desires, and add richer host/location inference for visits.
- [~] Render abstract concepts through their physical carriers. Desire for
      `magic` now reads as wanting to learn magic, `Reveal(ShapeShift)` binds to
      the character carrying that trait ("Bunny changed shape"),
      and encounter process frames now keep their partner through bond,
      separation, and reunion beats. Remaining work: generalize this into an
      embedded-concept rendering table so more traits/actions choose carrier
      verbs instead of noun phrases.
- [~] Improve phase ordering inside structural calls. `Rescue(...)`, `Deal(...)`,
      `Idea(...)`, and `Race(...)` now reorder parent/child frames more
      coherently; `Cautionary(...)` now defers generic lessons until after the
      event trace and skips them when an explicit lesson exists. Remaining work
      is a general phase planner instead of per-parent ordering.
- [~] Add richer exchange/transaction semantics for `Deal`, `Transform`, `Give`,
      and `Receive`. Event-time ownership snapshots now prevent final-state
      ownership from corrupting earlier prose, and deals render promises before
      later actual transforms. Remaining work: explicit inventory/transaction
      intent so chains like `penny -> toy` do not need bespoke handling.
- [~] Add action frames for common concept-only process values (`Run`, `Victory`,
      `Persistence`, `Recall`, `Competition`). The first mapping now gives race
      and rescue stories visible process beats; newer mappings cover
      `Bond`/`Separation`/`AskHelp`/`Success`/`Safe`/`Harmony` style process
      concepts. Expand this into a typed action ontology.
- [~] Improve routine/activity lowering for `screen(tablet)`, `Bake(...)`,
      `Collaboration(...)`, and `Satisfaction(...)`. Collaboration/satisfaction
      now render as world events; screen-heavy routines and farm chores have
      first-pass world text; richer bake/party flows are still thin.
- [~] Improve scoped focus/ownership. Parent phases now override stale actor
      focus for implicit child calls, event-time ownership can still render
      animal-owned objects as "its toy", and repeated exact sentences /
      repeated emotion labels are suppressed. `Find(Character)` now binds the
      found character as the target under a parent actor, conflict blockers own
      their motive frames, and nested physical labels like `bottom(pond)` keep
      their object content. Single-character child actions like `Hold(Tom)`,
      `Drop(Tom)`, and `Teach(Sam, ...)` now bind the parent actor as the doer
      and the child character as the patient. Participant lists now drive direct
      actions like group play, and generic child/person pronouns use common name
      cues when the type is otherwise too broad. Remaining work: track whether
      an actor was explicit in the AST instead of relying on scoped locks.
- [~] Stabilize local actor focus across subject annotations. Simple unknown
      subject calls like `Bossy(Lily)` now update the current actor for later
      bare actions, while kwarg-heavy calls such as `Caution(Mom, avoid=...)`
      no longer steal the following lesson from the protagonist. Repeated loss
      beats collapse by object so `Loss(kite)` does not render twice as
      "lost her lost kite". Direct meta calls now rescope unbound child phase
      frames to the parent actor too, so `Discovery(Lily, state=Routine(...))`
      and `Rescue(Tim, state=Routine(...))` no longer assign the routine to the
      last declared character.
- [~] Treat helper child-actions as actions, not objects. `Help(Sam,
      Remove(Veil))` now renders as helping take off the veil, and lower action
      objects such as `Help(push(gate))` render as helping push the gate instead
      of "helped the push".
- [~] Preserve physical scene roles before rendering. Location-like kwargs now
      lower to physical scene objects for direct calls such as `Visit(...,
      location=castle)`, companions stay attached to visit frames, object
      encounters render as seeing/noticing physical objects, and mixed
      character/object encounters preserve both (`met Tommy and saw the bag`).
      Prepositional lower objects such as `under(bed)` now render as physical
      locations rather than nounified objects (`found the piece under the bed`,
      `visited the park and spent time under the tree`).
- [~] Render action-like goals as actions. Requests such as `Request(Lily,
      to=Daddy, ask=Bring(island, closer))` now render as asking Daddy to bring
      the island closer instead of asking for "the bring"; body-part tool
      arguments such as `Pick(Tim, ball, hand)` no longer leak into prose.
      Desire frames can also read child actions, so `Desire(Help(cake))` becomes
      wanting to help with the cake rather than wanting "the help".
- [~] Preserve person-to-person visit roles. `Visit(Friend, Lily)` now renders
      as Friend visiting Lily rather than "Friend and Lily visited Lily";
      group-visit wording is still used when the object is a real place.
- [~] Broaden direct semantic kernels. `Reward`, `Approve`, `Perform`, `Visit`,
      `Hide`, `Warning`, `Intervention`, `Praise`, `Heal`, `Report`, and
      `Investigation` now have first-pass frames/rendering; remaining work is
      role typing so objects like `owner` / `BoxUnderBed` become proper
      participants/locations instead of noun phrases.
- [~] Normalize explicit lessons without duplicating child events. `lesson=Careful`
      now becomes a real lesson frame, repeated lesson topics are collapsed, and
      composed lesson phases such as `Avoidance(...) + Memory(...)` keep their
      concrete child frames instead of re-wrapping them as extra morals.
- [ ] Add a manual `QUALITY.md` grade for the 294 gen7 pins and compare them
      against gen6 output; the harness pins behavior but does not judge it.

### Still open for `gen6.py`

- **NLG depth**: port more of `gen5.py`'s `NLGUtils`/templates (verb inflection,
  article handling, template variety) — `gen6` currently uses fixed phrasings.
- **Transitions**: `_transition` is plumbed through but not yet driven by phase;
  add `when_src`/`effect_src` guards (below) to emit phase-aware connectors.
- **Rewrite expressiveness**: kwargs/rest wildcards and `when_src`/`effect_src`
  guards (the declarative engine currently matches strictly and has no guards).
- **Coverage/tests**: add a coverage + pinned-story harness pointed at `gen6`
  (mirroring `coverage.py` + `story_tests/`), and grow the ported kernel set.

---

## gen6 ← gen5 Feature Parity (Migration Checklist)

Goal: bring `gen6.py` to functional parity with `gen5.py` so the tooling can be
ported and `gen5.py` retired. **The kernel *format* is already unified** — both
engines `ast.parse` the same `kernel` field from `TinyStories_kernels/*.jsonl`,
so **no re-extraction is needed**. The gaps are robustness, AST coverage, NLG,
and kernel-library size.

### Compatibility snapshot (data00, 3,000-story sample)

| Metric | gen6 initial | **gen6 now** | gen5 | Notes |
|--------|-------------|--------------|------|-------|
| Parse OK (`ast.parse`) | 83.5% | 83.5% | ~80.8% | Same format; remaining ~16% is non-Python the LLM emitted |
| Execute end-to-end (no exception) | 0.2% | **99.9%** | 96.5% | Fallback never raises → higher than gen5 |
| Kernel-name coverage (usages) | 36.9% | **93.0%** | 85.0% | 1161 kernel names / 1195 variants; data01-driven coverage push also lifted data00 past 93% |
| Stories ≥90% kernel-covered | — | 40,631 | 26,982 | long tail remains, but gen6 now exceeds the old gen5 coverage snapshot |

The robustness headline is resolved: **0.2% → 99.9% end-to-end execution**. The
remaining gap to gen5 is purely **kernel-library size** (port more kernels).

### A. Robustness / execution (highest priority) — ✅ DONE

- [x] **Fallback for unknown kernels** — `gen6.fallback_text`: CamelCase →
      readable past-tense sentence; folds in nested Traces from args/kwargs.
- [x] **No-variant fallback** — `Registry._select_variant` returns `None`;
      `Registry.call` routes to `fallback_text` instead of raising.
- [x] **Per-kernel try/except** in `Registry.call` so a failing kernel degrades
      to fallback text rather than killing generation.
- [x] **Arity tolerance** — binder now supports optional positional params and
      skipping; `Actor` params fall back to the protagonist, so shapes like
      `Find(newPlace)` / `Play(smallball)` bind or degrade cleanly.
- [x] **Variable-arity characters (`*args`)** — the binder now accepts
      `VAR_POSITIONAL` params (optionally type-filtered, e.g. `*chars: Character`),
      building a real positional call. Handles dataset shapes like
      `Visit(zoo, Timmy, Mom, Gorilla)` / `Apology(Anna, Ben, Lily)`. (Found via
      the AGENTS.md workflow dry-run; see "Findings" below.)
- [x] **Fallback keeps trailing characters** — `fallback_text` now lists extra
      characters as targets, so `Visit(Lily, Mom, Friend)` →
      "Lily visited Mom and Friend." instead of dropping Mom/Friend.

### B. AST / operator coverage — ✅ (weights deferred)

- [x] **`/` attention-dilution operator** — `X / n` with large `n` suppresses `X`.
- [x] **Lists** `[a, b, c]` (`ast.List` / `ast.Tuple`).
- [x] **Subscript/indexing** (`ast.Subscript`) + unary minus.
- [ ] **Fragment weights** — full weight model + threshold filtering at render
      (gen6 currently only does binary suppress via `/`). Deferred.

### C. Meta / structural kernels (kwarg-driven) — ✅ first batch

- [x] First batch of multi-phase meta kernels in `gen6k01.py`: **Quest, Journey,
      Cautionary, Conflict, Transformation, Resolution, Response, Encounter,
      Accident, Routine, Friendship (phased)** (kwargs `state=`, `catalyst=`,
      `process=`, `insight=`, `outcome=`, `transformation=`, …).
- [x] **Focus pre-binding** — `Executor.eval` sets `world.actor` from the first
      character arg before evaluating the rest, so nested kwargs bind to the
      right actor.

### D. NLG / surface text — ✅ (TemplateEngine deferred)

- [x] **`NLGUtils`** ported: `past_tense` (irregular table + rules), `article`
      (a/an phonetic exceptions), `pluralize` (irregulars), `join_list` (Oxford).
      Fixed consonant-doubling so multi-syllable verbs don't double
      (`visit`→`visited`, not `visitted`); added common offenders to the
      irregular table. (Found via the workflow dry-run.)
- [x] **Concept-phrase helpers**: `to_phrase`, `state_to_phrase`,
      `action_to_phrase`, `event_to_phrase`, `_camel_words`.
- [ ] **TemplateEngine**: 5+ phrasing variations per kernel, gender-filtered +
      first-vs-subsequent intros. gen6 uses fixed phrasings. Deferred.
- [ ] **Character type inference**: richer `common_types`, trait-vs-type
      disambiguation. Partial (auto-"little" for children; he/she/they tables).

### E. Kernel library size & state model

- [~] **Port high-frequency kernels** — `gen6k01.py` (first batch), `gen6k02.py`
      (`Visit`), and `gen6k03.py` (~68 kernels from the top-70 missing list:
      Build, Open, Draw, Catch, Take, Make, Use, Gather, Offer, Call, Invite,
      Praise, Talk, Learn, Ride, Push, Hide, Explore, Chase, Reveal, Meet, Repair,
      Fix, Wish, Dream, Care, Reward, Aid, Trust, Question, Observation, Refusal,
      Smile, Listen, Rest, Sleep, Laughter, Celebrate/Celebration, Escape, Growth,
      Arrival, Happiness, Excitement, Relief, Kindness, Pain, Anticipation,
      Acceptance, Love, Break, Fall, Catalyst, Obstacle, Threat, Sight, Failure,
      Problem, Habit, Emotion, Guidance, Transform, Bond, Advice, Adventure,
      Process/Action, Cooperation). **154 names / 165 variants → 62.5% coverage.**
- [x] **gen6k04.py** — next ~70 highest-frequency missing kernels, sampled from
      the dataset then implemented (reusing the gen6k03 `transitive`/`intransitive`/
      `emotion` factories + a batch of bespoke variants): Careful, Travel,
      Invitation, Outcome, Wait, Dialogue, PlayTogether, Need, Retrieve, Game,
      Hit, Wear, Create, Hurt, Intervention, Confidence, Reunion, Noise, Memory,
      Result, Explain, Accept, Enter, Remember, Touch, Assist, Safety, Carry,
      Collaboration, Support, Seek, Compassion, Forget, Dance, Buy, Read, Place,
      Permission, Release, Continue, Healing, Value, Trip, Forgiveness, Pull,
      Collect, Bake, Cut, Magic, Practice, Knock, Sit, Explanation, Sing, Taste,
      Denial, Hold, Refuse, Learning, Pretend, Change, Not, Reassure, Recovery,
      Appreciation, Follow, Mix, Protect, Consequence, Stuck. Object-first calls
      (`Travel(zoo)`, `Wear(dress)`) fall back to `ctx.actor`; phase kwargs route
      to `meta_story`; `Outcome`/`Result`/`Consequence` wrap child Traces.
      **224 names / 236 variants → 70.9% coverage; 99.9% end-to-end execution.**
- [x] **gen6k05.py** — next ~90 highest-frequency missing kernels, sampled then
      implemented (reusing the gen6k03 factories + bespoke variants): Reach, Grab,
      Bite, Avoid, Feed, Purchase, Capture, Paint, Kick, Approach, Drive, Check,
      Tell, Put, Lift, Count, Move, Add, Dig, Fill, Remove, Scare, Receive,
      Answer, Choose, Stop, Reject, Grant, Write, Hear, Enjoy, Heal, Respect,
      Leave, Thanks, Bonding, Reassurance, Caution, Theft, Recall, Claim,
      Understanding, Inquiry (transitive); Grow, Agree, Swim, Slip (intransitive);
      Warm, Calm, Contentment, Hunger, Guilt, Grief, Upset, Safe, Victory
      (emotion); Broken (event); plus bespoke Go, Sharing/Shared, Exploration,
      Creation, Home, Illness, Choice, Task, Reaction, Knowledge, Continuation,
      Goal, Danger, Crisis, Disruption, Temptation, Disobedience, Missing, New,
      Mess, Attached/Attachment, Death, Injury, Flight, Farewell, Picnic,
      Unexpected, Cooperate. Object-first calls fall back to `ctx.actor`; phase
      kwargs route to `meta_story`; child-Trace args (Cooperate/Reaction/Task/
      Continuation/Unexpected/Sharing) render as their own sentences.
      **311 names / 323 variants → 77.4% coverage; 99.9% end-to-end execution.**
      Continue porting the long tail toward gen5's 85%. Next by usage: Care
      variants, Reward, Sight refinements, plus richer kwargs handling.
- [x] **gen6k07.py** — coverage push toward the explicit 90% target. Sampled the
      highest-frequency missing kernels in batches (first with `sample.py`, then
      compact AST call sampling over `data00`) and added a generic but
      meta-aware pack for everyday actions, emotions, states, structural wrappers,
      and story primitives. Representative names: If, Water, Meal, Persistence,
      ParkVisit, Ignore, Greeting, Competition, Unlock, Agreement, Feel, Steal,
      Warn, Cheer, Win; plus the long-tail batches from Neglect through
      JoyfulDay, Examine through Quarrel, and Lose through Misunderstanding.
      The pass is intentionally coverage-oriented: it greatly reduces generic
      fallback usage, updates meme magnitudes where obvious, and routes phase
      kwargs to `meta_story`, but some smoke-test prose remains rough and should
      be followed by a quality pass. **Measured:** `772` names / `802` variants,
      **90.1% coverage**, **29,706** high-coverage stories, **99.9%**
      end-to-end execution OK.
- [x] **gen6k08.py** — coverage push toward the explicit 92% target. Sampled the
      next missing tranche (`Flood`, `Lie`, `HelpRequest`, `Avoidance`, plus the
      previously sampled long-tail batch) and added tolerant state/action/meta
      wrappers that preserve phase kwargs through `meta_story` and update obvious
      meme magnitudes. Includes specific wording for common problem/event shapes
      such as floods, lies, and requests for help, plus small punctuation cleanup
      for meta wrappers. This is still coverage-oriented: it reduces fallback
      volume, but the next quality pass should inspect the added generic wrappers
      for overly bland prose. **Measured:** `1044` names / `1078` variants,
      **92.5% coverage**, **35,355** high-coverage stories, **99.9%**
      end-to-end execution OK.
- [x] **gen6k09.py / data01 pass** — coverage push for `data01` specifically.
      Baseline was **90.5%** on `TinyStories_kernels/data01.kernels.jsonl`; after
      sampling the highest-frequency missing data01 kernels (`Show`, `Lost`,
      `Harmony`, `Roll`, `Empathy`, `Party`, `Playground`, etc.) and adding a
      focused state/action/meta pack, data01 reached **92.9% coverage** with
      **40,213** high-coverage stories and **100.0%** execution OK. The same pack
      also lifts the default data00 snapshot to **93.0% coverage**, **40,631**
      high-coverage stories, **99.9%** execution OK. Quality follow-up included
      routing rich `Lesson(..., catalyst=..., process=..., outcome=...)` calls
      through `meta_story` in `gen6k06.py` and preventing `Discovery(object=Trace)`
      from splicing child sentences into noun slots in `gen6k01.py`. Remaining
      data01 missing kernels are now low-frequency (top missing usage ~54), so
      next gains should be selected by story quality defects rather than raw
      coverage alone.
- [x] **gen6k03 design note**: real calls capitalize objects (`Break(Vase)`,
      `Build(Stack, block)`), so capitalized undefined names arrive as concept
      *strings*, not `Physical` entities. `gen6k03` kernels take untyped `*args`
      and branch on `isinstance(x, Entity) and x.kind == "character"`; coherence
      still works because `ctx.say()` + the AST pass key off character-name args,
      not param types.
- [x] **Workflow gotcha**: running a pack standalone (`python gen6kXX.py`) only
      loads `gen6` + that pack, so sibling kernels (e.g. `Routine`/`Curiosity`
      from gen6k01) fall back to concept strings. Pack `__main__` blocks should
      `import gen6registry` first so the demo reflects the real (full) registry.
- [ ] **Decide emotional-state model**: gen5 uses 0–100 with baselines
      (Joy/Love start at 50); gen6 memes start at 0 and grow. Pick one and document.
- [ ] **Port character packs** — `legacy/char5k01.py` defines ~70 named-character
      defaults so the bare-name shorthand (`Lily()`, `Mom()`, `Spot()`) introduces
      a character with a default type + trait. gen6 has the loader hook
      (`gen6registry` auto-loads `char6kXX.py`) but **no `char6k01.py` yet**, so
      bare `Lily()` currently hits the generic fallback. Note: explicit
      `Lily(Character, girl, Curious)` already works natively (`_character_decl`),
      and character names are excluded from coverage — so this is a *readability*
      win, not a coverage win. **When porting, factor the intro sentence
      ("Once upon a time, there was a …") into one shared gen6 helper** so the
      pack and `_character_decl` stay in sync (currently the text is built inline
      in the executor). Authoring pattern documented in `AGENTS.md` → "Character
      Packs".

### F. API surface — ✅

- [x] `generate_story()` alias exposed via `gen6registry` (also `generate()` in `gen6`).

### Findings from the AGENTS.md workflow dry-run (Visit)

Ran the documented gen6 workflow end-to-end on `Visit` (3,368 usages). The
workflow itself is sound; the dry-run surfaced and fixed three engine issues:

- [x] **`*args` not supported** by the binder → fixed (section A). The dataset
      passes variable-length character lists constantly.
- [x] **`past_tense` doubling bug** (`visitted`, `lessonned`) → fixed (section D).
- [x] **Fallback dropped trailing characters** → fixed (section A).
- [x] **`AGENTS.md`** updated: "sample-first" is now a hard rule, and the gen6
      template documents the `*args` variable-arity pattern.
- [ ] **Open quality nit**: 3-character all-character calls like
      `Visit(Lily, Mom, Friend)` are ambiguous (who visits whom) and currently
      go through the fallback. Acceptable; revisit if it shows up often.

### Story-quality evaluation harness (`QUALITY.md` + `quality.py`)

Coverage/execution say nothing about whether a story *reads* well, so added an
**agent-as-judge** quality eval (synthesis-time; no runtime LLM). `QUALITY.md`
defines the rubric (6 dims × 1-5, `usable` bool, controlled `defects` tags) and
procedure; `quality.py --sample` writes a deterministic gradeable JSONL worksheet
of (original, kernel, generated) triples, `--report` aggregates means + usable
rate + quality-by-coverage-tier + a defect-frequency table. Sharded JSONL → runs
across many parallel agents.

**Baseline (24 stories, `data00`, seed 42, graded once):** overall **2.17/5**,
**0/24 usable**; by coverage tier full **2.67** > high **2.38** > partial
**1.92**. Top defects: `literal_concept` (19), `clause_in_noun_slot` (9),
`missing_kernel_fallback` (7), `verbed_noun` (6). Takeaways: (1) the 74% usage /
99.9% execution numbers massively overstate readiness — most stories are only
*partially* covered and degrade; (2) even fully-covered stories average 2.67
(listy, "There was X" concept dumps), so the **generator** needs work, not just
coverage; (3) the defect table is the prioritized backlog for the next passes:
- [ ] **`literal_concept` (#1)**: bare concepts / unimplemented names rendered as
      "There was X." Improve `_combine` / fallback to drop or better-template
      lone concepts; implement the high-frequency abstract-noun kernels.
- [x] **`clause_in_noun_slot` (#2)** — DONE (generator defect pass). Added
      clause-reduction helpers to `gen6.py` (`base_phrase`, `infinitive_phrase`,
      `gerund_phrase`, `clause_inline`, `_present_base`/`_gerund`, copula
      exclusion) and wired them: `Want`/`Desire` → "wanted to climb the tree"
      (un-reducible clauses fall back to the generic wish), `Realize`/`Insight`
      → "realized that help was on the way", `Lesson` → "a lesson about warning
      everyone" with multi-clause traces emitted as their own sentences, and
      `Attempt` → "tried to flap" (was "tried to flapped"). Also added
      plural-agreement in `_combine` ("There were dolls"). Defect count on the
      seed-42 worksheet dropped **9 → 4**; overall **2.17 → 2.29**, grammar
      2.54 → 2.71, coherence 2.58 → 2.71, usable 0% → 4%. After-run committed at
      `quality_runs/run_after_pass.jsonl`.
- [ ] **`literal_concept` (#1, now the top defect ~20)**: bare concepts /
      unimplemented names still render as "There was X." Next pass: smarter
      `_combine`/fallback (article for countable singulars, drop empty filler) +
      implement the high-frequency abstract-noun/onomatopoeia kernels.
- [ ] **`verbed_noun` remainder (~6)**: `Altruism`/`Response`/`Remind`/`Belong`/
      `Brave`-as-`braveried` etc. still hit fallback — extend the gen6k06
      tolerant pass / add the kernels.
- [ ] Re-run the **same seed** after each pass and diff the report (must not
      regress); baseline at `quality_runs/run_baseline.jsonl`.

### World-model dev pass: object memory + relationship state (`gen6.py`)

Made the engine *read* accumulated world state that was previously only written,
so prose reflects what already happened (AGENTS.md "Prefer the world model").

- [x] **Object memory → state-aware references.** New `World.thing_phrase(obj)`
      renders an object from accumulated state: its **owner** becomes a
      possessive pronoun and its **status** (`lost`/`missing`/`broken`, already
      set by `Loss`/`Vanish`) becomes an adjective. New `World.set_owner` records
      possession. The core world-model kernels now use them, so a Loss→Search→
      Find chain reads as a coherent arc:
      *"Lily lost **her ball** and felt sad. She looked everywhere for **her lost
      ball**. She finally found **her ball again**."* (was: "lost the ball … the
      ball … found the ball"). Ownership flows forward (`Find`→`Give`:
      "found the key. She gave **her key** to Mom"). Fresh discoveries stay
      "the treasure" (render-before-own), and `Find`/`FindAt` append "again" when
      reclaiming a lost/missing item. Wired into `Loss`, `Search`, `Find`,
      `FindAt`, `Return`, `Give`, `See`.
- [x] **Symmetric relationships.** `Friendship` now records the link/Love on
      *both* characters (mutual), and being thanked (`Gratitude`) gives the
      receiver a Joy bump — so relationship-aware readers see the bond from
      either side.
- [x] **Richer `HappyEnd`.** Reads more of the arc: reunited + befriended →
      "together again, the best of friends"; befriended → best friends;
      overcame fear (Brave while Fearful) → "braver than ever"; net-sad →
      "though it had been hard…".

Validated on 669 real `Loss`/`Find`/`Search`/`Return` stories: state-aware
possessives/adjectives fire naturally ("her lost eraser", "their lost ball")
with **0** article artifacts; coverage/execution unchanged (77.4% / 99.9%);
canonical no-context shapes still render "the ball".

### Quality pass #2: tolerant variants for strict builtins (`gen6k06.py`)

Generated ~2,000 fully-covered stories, tallied the worst recurring surface
patterns, and traced each to its root cause: the strict single-signature
builtins in `gen6.py` (`Joy(char)`, `Loss(owner, obj)`, `Warning(a, b)`,
`Help(a, b)`, `Friendship(a, b)`, `Routine(char)`, …) failed to bind on the
messy real shapes and fell through to `fallback_text`, which **verbed the kernel
name** ("routined", "warninged", "joyed", "lossed", "lessoned", "friendshiped")
or emitted the generic "Something help happened" line.

Fix (idiomatic gen6 — multiple typed variants, keep `gen6.py` lean): added a
**tolerant `*args`/`**kw` variant** for each high-frequency offender in a new
quality-pass pack `gen6k06.py`. The dispatcher still prefers the precise typed
builtin when it fits (it binds more args / registers earlier), so canonical
calls are byte-for-byte unchanged; the tolerant variants only catch what used to
degrade. Names covered: Joy, Loss, Warning, Lesson, Friendship, Help, Hug,
Share, Give, Search, Return, Brave, Conflict, Routine.

Measured over ~2,000 fully-covered stories (before → after):
`routined` 246→0, `friendshiped` 70→0, `joyed` 68→0, `lessoned` 50→0,
`lossed` 37→0, `warninged` 37→0; "Something {help/share/search/brave/return/hug}
happened" ~150→~0. Coverage/execution unchanged (77.4% / 99.9%); the top `-ed`
token list is now all genuine verbs.

Also in this pass:
- [x] **Engine `_looks_nounish`** broadened with a curated abstract-noun set
      (`joy`, `grief`, `pride`, `relief`, …; common noun/verb words like `help`,
      `play`, `care` deliberately excluded) so *unknown* abstract kernels degrade
      to "X felt <noun>" instead of being past-tensed.
- [x] **`gen6k03.Obstacle`**: nested action Traces (`Obstacle(ball, stuck(tree))`)
      are now emitted as their own sentence instead of being spliced as a clause
      into "{} stood in the way" ("But the ball and There was the tree stood…"
      → "But the ball stood in the way. There was the tree.").

### Quality pass #3: embed-or-zero concept pass + sampled aliases

Moved gen6 a step closer to the `story.py` memeplex model: bare concepts in a
narrative `+` chain now bind to the current physical carrier (`ctx.actor` /
`ctx.current_object`) as meme magnitudes, and only concepts with a readable
physical manifestation are narrated. This removes accidental platonic events
like "There was clap" / "There was bravery"; unrenderable concepts still affect
state but have zero surface weight.

Engine / shared infrastructure:
- [x] **Embed-or-zero in `_combine` + fallback.** `_combine(world, left, right)`
      now has access to world state, so non-narration concepts can be embedded
      into the current carrier or dropped instead of emitted as "There was X."
      Concept-only fallback uses the same path.
- [x] **State-vs-action concept guard.** `_looks_like_state` keeps "felt X" for
      abstract states (`indifference`, `bravery`, `altruism`, `satisfaction`,
      suffix nouns) but prevents action-like concepts (`HelpOthers`) from
      surfacing as "felt help others."
- [x] **Neutral-pronoun agreement repair.** Final rendering rewrites common
      `they was/is/has` artifacts to `they were/are/have`, fixing coherence-pass
      rewrites such as "They were satisfied with the melon."
- [x] **`Moral` clause reduction.** `Moral(Altruism)` now reduces a Trace topic
      to a gerund phrase ("showing kindness by helping others") instead of
      splicing a full clause into a noun slot.

Sampled kernels added to `gen6k06.py`:
- [x] `Clap`, `HappyEnding`, `Indifference`, `Satisfaction`, `Reminder`,
      `Altruism`, `Bravery` — chosen after sampling real dataset usage with
      `sample.py -k ... --show-source`. They update memes and render from
      accumulated world state where possible.

Spot checks:
- `data00:1032`: `Listen(radio) + Laugh + Clap` now reads "Sue listened
      carefully. Sue laughed and laughed. Sue clapped happily." instead of
      leaking "There was clap."
- `data00:25989`: `Bravery(Jazz, Fin)` and `HappyEnding` are implemented; the
      ending reads "they were very brave" / "they were braver than ever before"
      instead of `braveried` / `felt happy ending`.
- `data00:1474`: `Altruism(Lily, ...)` renders a multi-phase helping story, and
      missing `HelpOthers` embeds silently instead of "There was helpothers" or
      "felt help others."

Measured:
- `check_duplicates.py`: clean (318 kernel names / 344 variants).
- `coverage.py --brief --execute 3000`: **77.6%** coverage, **12,034**
      high-coverage stories, **99.9%** execution OK (was 77.4% / 11,794 before
      this pass).

### Quality pass #4: focus prebinding + recurring ending kernels

Ran the same seed-42 24-story worksheet and patched the highest-signal recurring
surface defects still visible after pass #3: verbed ending kernels
(`dailied play`, `goodbyed`, `belonginged`, `responsed`), missing gratitude
fallback (`Something thank happened`), bad compound-action desires, and wrong
actor focus in structural calls with `protagonists=` / `participants=`.

Engine / shared infrastructure:
- [x] **Character declaration type splitting.** `Character, child + Brave +
      Playful` now declares a `child` with `Brave`/`Playful` traits instead of a
      generic `person`; `Character, Happy + BeachLoving` still becomes a person
      with traits when no known type is present.
- [x] **Keyword focus prebinding.** Calls with structural focus kwargs
      (`actor`, `hero`, `protagonists`, `participants`, …) now prebind
      `ctx.actor` before kwargs execute, so nested phase kernels no longer run
      under the last declared character by accident. The same logic now handles
      first positional character compositions like `Lily + Max`.
- [x] **List infinitive reduction.** `Longing([Climb(tree), Win])` now renders
      "wanted to climb the tree and win" instead of "wanted Lily climbed the
      tree and win."

Sampled kernels / tolerant variants:
- [x] `DailyPlay` / `PlayAllDay`: "Sue and Tim played with the radio every day"
      instead of `dailied play`.
- [x] `Goodbye` / `Farewell`: "Tim said goodbye" instead of `goodbyed`.
- [x] `Belonging`: "Tim felt at home with the armchair" instead of
      `belonginged`.
- [x] `Thank`: bare or one-arg gratitude now uses the current actor ("Man gave
      thanks") instead of `Something thank happened`.
- [x] `Response`: positional action traces are emitted as response sentences
      instead of falling through to `responsed`.
- [x] `Run`: object-first motion (`Run(inside)`) now reads "ran inside."
- [x] `Turn`: common turn-taking/object-turn shapes now render ("Tim and Sue
      took turns sitting down in the armchair", "Tom turned the ball").
- [x] `Visit`: one-character visits no longer bind the same character as both
      visitor and target ("Sue went to visit Sue" → "Sue went to visit").

Seed-42 worksheet heuristic counts (before → after this pass):
`dailied|goodbyed|belonginged|responsed|...` **4→0**,
`Something X happened` **2→1**, bad `wanted Name verbed` clause **1→0**,
duplicate compound-name artifact **1→0**. Literal `There was ...` count stayed
flat (**15→15**), so the next pass should keep attacking literal concept/object
fallbacks and missing structural kernels.

Measured:
- `check_duplicates.py`: clean (323 kernel names / 353 variants).
- `coverage.py --brief --execute 3000`: **77.8%** coverage, **12,181**
      high-coverage stories, **99.9%** execution OK.

### Quality pass #5: target-like focus + state/challenge/fetch kernels

Continued the TODO quality pass from the next highest-frequency missing kernels,
following the AGENTS sample-first workflow on `State`, `Challenge`, `Fetch`,
`Join`, and `Reflection`. The fixes keep moving toward the memeplex model:
states and reflections embed into the current carrier as meme magnitudes, while
challenge/fetch/join update carrier state instead of falling through to generic
events.

Engine / focus model:
- [x] **Target-like one-arg focus guard.** The executor still prebinds normal
      actor calls like `Walk(Sally)`, but no longer steals focus for target-like
      one-arg calls (`Help(Owner)`, `Visit(Friend)`, `Join(Tom)`, `Thank(Friend)`,
      `Goodbye(Friend)`, `Farewell(Friend)`). This fixes phase-context stories
      where `Journey(Max, state=Routine(job=Help(Owner)), catalyst=Challenge)`
      accidentally moved the whole arc onto `Owner`, and where `Visit(Friend)`
      inside Lily's journey made Friend the protagonist.
- [x] **One-arg `Visit` target shape.** `Visit(Friend)` now uses the current
      protagonist as the visitor when one is already active, while top-level
      `Visit(Lily)` still reads as Lily going to visit.

Sampled kernels / tolerant variants:
- [x] `State`: `State(Jack, Sad+Tired)` and `State(animals, mood=sad)` now render
      states instead of `stated`; state words are normalized so lower-case state
      concepts do not surface as physical objects (`the sad`).
- [x] `Challenge`: bare and shaped challenges now render as a real obstacle
      (`Max faced a challenge`) and bump `Challenge`/`Brave`.
- [x] `Fetch`: object-first and item-kwarg forms (`Fetch(Sally, item=water)`,
      `Fetch(water, source=river)`) now narrate useful action instead of
      `Something fetch happened`.
- [x] `Join`: common group/object forms now render (`Sally joined dance party`)
      while bare `Join` remains phrase-like enough for invitation/condition
      contexts.
- [x] `Reflection`: reflection beats now read from the current protagonist and
      add `Wisdom`/`Reflection`.
- [x] `Help(action=...)`: preserves nested action traces such as fetch/wrap
      instead of collapsing to a one-line "helped out."

Spot checks:
- `data00:613`: `Visit(Friend)` and `Reflection(Gratitude)` now stay with Lily:
      "Lily went to visit Friend ... Lily thought carefully..."
- `data00:4150`: `Challenge` now stays with Max instead of Owner.
- `data00:4136`: `State(animals, mood=sad)` now reads "The animals were sad."
      and `Fetch` is implemented.

Measured:
- `check_duplicates.py`: clean (328 kernel names / 358 variants).
- `coverage.py --brief --execute 3000`: **78.1%** coverage, **12,484**
      high-coverage stories, **99.9%** execution OK.
- Seed-42 worksheet regenerated at `/private/tmp/storyweavers_todo_pass5.jsonl`;
      quick heuristics show prior wrong-target focus hits **3→0** and generic
      `Something X happened` hits **1→0** on the 24-record worksheet. Remaining
      visible defects include missing structural kernels (`Condition`, `Effect`,
      `Resume`) and clause/list junk from `Reaction(...)`.

### Quality pass #6: coverage-pack focus, carrier types, and fallback cleanup

After `gen6k07.py` pushed coverage past 90%, audited a deterministic covered
worksheet plus 1,000 sampled fully-covered stories. The pass targeted recurring
surface defects introduced or exposed by the broad coverage pack:

- [x] **Keyword-focus repair in `gen6k07.py`.** The generic action/state/meta
      factories now honor explicit focus kwargs (`initiator`, `asker`, `speaker`,
      `participants`, `helper`, etc.) instead of falling back to the last
      declared character. Example: `Trade(initiator=Timmy, request=car)` now
      renders from Timmy, not the previously declared friend.
- [x] **Narration Trace cleanup in target slots.** Coverage-pack `_concepts`
      no longer splices child sentences into noun phrases, avoiding artifacts
      like "the church and the floor" when a child action should stand alone.
- [x] **Dangling-preposition cleanup.** Generic state templates now drop empty
      optional tails (`with .`, `about .`, `for .`, `to .`). In the 1,000-story
      sample these counted **>0 → 0** for the tracked patterns.
- [x] **Sampled tolerant kernels:** `Clean`, `Start`, `Trash`, `Wind`, `Wave`,
      and tolerant `Proud`/`Pride`. These remove common `Something start/wind/
      wave happened`, `Mom prided Lily`, and trash/cleanup flattening.
- [x] **Moral grammar.** `Moral(HelpOthers)` now reads "to help others" instead
      of "to helped others."
- [x] **More physical carrier types.** Added sampled character types such as
      `bunny`, `cow`, `butterfly`, `dolphin`, `octopus`, `whale`, `group`,
      `leader`, `youth`, and `fisherman`, reducing intros like
      "cow proud person" and keeping the physical level visible.

Measured:
- `check_duplicates.py`: clean (`776` kernel names / `809` variants).
- `coverage.py --brief --execute 3000`: **90.1%** coverage, **30,032**
      high-coverage stories, **99.9%** execution OK.
- 1,000 fully-covered sample heuristic scan: `with/about/for/to .`, `prided`,
      `winded`, and `waveed` all **0**. Remaining visible defects include long-tail
      fallbacks (`Something observe happened`, `Something ice day happened`),
      rough structural prose (`was as good as new` from generic restoration), and
      deeper clause/subject issues (`played Dog and the ball`, `came across Dog`).

### Quality pass #7: richer structural phases and participant-aware play

Continued from the quality-gap list after the 90% coverage pass. Generated a
fresh deterministic covered worksheet (`/private/tmp/storyweavers_quality_pass7.jsonl`,
60 stories, seed 43) and targeted recurring problems where rich ASTs collapsed
to one-line summaries.

- [x] **Broader `meta_story` phase aliases.** The shared phase renderer now
      recognizes real dataset keys such as `event`, `warning`, `condition`,
      `help`, `find`, `rest`, `solution`, `exclusion`, `loss`, `twist`,
      `reaction`, `reward`, `continuation`, and `climax`. Goals now use
      `infinitive_phrase` so action goals read better.
- [x] **Structural kernels keep more content.** `Cautionary` and `Rescue` now
      route rich kwarg calls through `meta_story`, so calls like
      `Cautionary(... warning=..., loss=..., help=..., transformation=...)` and
      `Rescue(... trigger=..., conflict=..., solution=..., result=...)` no
      longer collapse to only "learned a lesson" / "saved the day."
- [x] **Participant-aware structures.** `Cooperation(participants=[...])` now
      uses the participant list as the subject and renders the phase body.
      `Play` gained a tolerant participant/composite-subject variant, fixing
      fragments like a story ending in just "Tim and Pigeon"; game traces such
      as `Play(HideSeek, participants=[Cat, Dog])` become group play.
- [x] **Small grammar repairs.** `Warning(Mom, Careful)` now warns everyone to
      be careful instead of treating "Mom was very careful" as the listener;
      `Attempt(Tim, fly)` reads "tried to fly"; `Success(fly)` reads "It worked
      at last"; `Return(home)` avoids "returned the home to Lily" when the actor
      is returning home.
- [x] **Event catalysts read less fallback-y.** Bare event concepts in catalyst
      slots now render as appearances ("the sunset appeared", "the unicorn
      appeared") instead of "something sunset/unicorn happened."

Measured:
- `check_duplicates.py`: clean (`776` kernel names / `810` variants).
- `coverage.py --brief --execute 3000`: **90.1%** coverage, **30,032**
      high-coverage stories, **99.9%** execution OK.
- 1,000 fully-covered sample heuristic scan: warning-careful and
      `played with hide and seek` patterns are **0**; dangling prepositions remain
      **0** from pass #6. Remaining visible defects include `There was the X and
      the Y` object-list prose, long-tail fallbacks (`Something observe
      happened`), strict-return edge cases, and physical phrases that should be
      action clauses (`try to tie shoes` still sometimes appears as
      `try to the tie shoes`).

### Quality pass #8: world-model/coherence cleanup after 93% coverage

Reviewed three deterministic batches of fully-covered stories (`data00` seeds
101/202 and `data01` seed 303) and fixed recurring generator defects rather than
adding broad coverage-only kernels.

- [x] **Trace targets stay out of noun slots.** `gen6k03` generic transitive
      kernels and `Problem` now split child `Trace` sentences from object
      phrases; bespoke `Disruption`, `Travel`, and `Satisfaction` got the same
      treatment. This fixes patterns like "problem with There was...", "made
      There was...", "traveled to X was...", and "Wind blew disrupted".
- [x] **Physical carrier phrasing.** Added a small `physical_phrase` path in
      `gen6.py` for bare physical/location/body-part nouns (`inside`, `home`,
      `eyes`, etc.), and added kernel-level idioms for `Cover(eyes)` and
      `Enter(inside)`.
- [x] **Possessive coherence.** The central `coherent()` pass now converts
      repeated possessive subjects with the correct possessive pronoun
      (`Buzz's goal` -> `Their goal`) instead of subject-pronoun junk
      (`They's goal`).
- [x] **Lowercase concept wrappers.** Added lowercase `balance`, `balanced`, and
      `lesson` helpers so moral/insight expressions such as
      `lesson(balance(activity))` reduce into readable clauses.
- [x] **Tolerant child-action ideas and reflections.** `Idea(Tim,
      Transform(...) + Fix(...))` now preserves the child actions after "had a
      clever idea"; `Reflection(...)` reduces state traces to phrases instead of
      embedding full sentences in "thought about ...".
- [x] **Reaction cleanup.** `Reaction(..., emotion=..., action=...)` now emits
      child emotion/action sentences or reduced emotion/action text instead of
      "reacted with angry".

Measured:
- `check_duplicates.py`: clean (`1164` kernel names / `1199` variants).
- `coverage.py --brief --execute 3000`: **93.0%** coverage, **40,631**
      high-coverage stories, **99.9%** execution OK.
- `coverage.py --brief --execute 3000 -d TinyStories_kernels/data01.kernels.jsonl`:
      **92.9%** coverage, **40,213** high-coverage stories, **100.0%** execution
      OK.
- Remaining visible defects in the reviewed batches: some wrong-subject choices
      inside deeply nested child traces (`Dad` reaction children can still drift
      to `They`), object-construction fragments from lowercase physical builders
      (`hook(stick, string)`), and broader story completeness gaps from missing
      named characters/types.

### Quality pass: meta-kernel coherence + rewrites/world model

Sampled fully-covered stories (≥5 kernels, all implemented) and fixed the
recurring quality bugs. Coverage/execution unchanged (62.5% / 99.9%) but
narrative quality is markedly higher (e.g. `data00:15817` went from a single
"Lily offered some guidance." to a full multi-phase story).

Engine / shared infrastructure (`gen6.py`):
- [x] **Centralised meta-phase rendering** (`render_state/action/event/outcome/
      clause`, `child_sentences`, `meta_story`, `is_meta_call`). Phase children
      that are narration Traces are now emitted as their *own* sentences instead
      of being string-spliced into "X was {…}" — kills the double-subject bug
      ("Leopard was Leopard really wanted…") and dropped fragments.
- [x] **World-model pronoun pass** (`coherent`): consecutive hero sentences
      collapse the repeated name to a pronoun ("Sam shared… He played…"),
      honouring the AST coherence `_use_pronoun` flag for the first mention.
- [x] **`_combine` fixes**: bare concepts in `+` chains become their own
      sentence ("There was indifference.") and concept-composition Traces are
      tagged `Concept` so they're never mistaken for narration ("…the flowers
      Frog realized…" bug).
- [x] **Bare-name kernels execute in arg/kwarg position** (`catalyst=Threat`
      now narrates instead of degrading to the literal "threat").
- [x] **Binder tolerates stray kwargs** (drop with `_DROP_KWARG_PENALTY`
      instead of failing) → fixed fallback verbing like "Tom gratituded" for
      `Gratitude(Tom, for=…)`.
- [x] **Nounish fallback**: abstract names (`Warmth`, `FamilySupport`,
      `Confidence`) render as "X felt warmth" not "X warmthed".
- [x] **camelCase object names** split ("the newPlace" → "the new place").
- [x] **Removed duplicate `_traits`** (the second def shadowed the richer first,
      breaking `Hat(leather)` → "leather hat" trait rendering).
- [x] **Adjacent duplicate sentences collapsed** in `narrate` (stutter from two
      kernels rendering the same line).

Kernel improvements:
- [x] Dual-use kernels are now meta-aware: gen6k03 factories + `Guidance`,
      `Adventure`, `Process`/`Action`, `Cooperation` route phase-kwarg calls to
      `meta_story`; gen6k01 `Quest/Journey`, `Cautionary`, `Conflict`,
      `Resolution`, `Friendship`, `Accident` use the shared helpers.
- [x] `Play/See/Find/Search/Surprise` take an `Actor` (protagonist fallback) so
      object-first calls inside process chains read well; `Surprise(char, obj)`
      and bare `Play(char)` variants added.

Rewrites / world model (answering "can we improve with rewrites/world model?"):
- [x] **World model already subsumes some rewrites**: `Fear(C,dog)+Brave(C)`
      yields "Even though X was afraid, X was brave" purely from accumulated
      `Fear`; the `coherent` pronoun pass is world-model-driven.
- [x] **World-model-aware ending**: `HappyEnd`/`HappilyEverAfter` reads
      accumulated Joy/Love vs Sadness/Fear and Friendship links to pick among
      "best of friends" / "turned out all right" / "lived happily".
- [x] **New DEFAULT_RULES**: witch→Mysterious enrichment; `Loss+Sadness`→bind
      sadness to the loser (alongside existing strict-mother and Warning+Anger).

Known remaining limitations (long tail; documented, not yet fixed):
- [ ] **Trace in a noun slot**: simple kernels that interpolate `to_phrase(x)`
      where `x` is an action Trace embed a full clause ("wanted Nemo explored the
      coral", "about Bird was very kind"). Needs past→infinitive/gerund
      reduction; affects Desire/Want, Moral, Reward, Insight/Realize, Attempt.
- [ ] **Unimplemented kernels in `+` chains** still fall back ("There was
      picnic.", "There was happy ever after."); shrinks as the library grows.
- [ ] **Stale pinned tests**: `story_tests/data00_{14193,3216,83}.txt` were
      pinned during gen5 development (gen5-style prose) and fail under gen6.
      Re-pin once gen6 quality on those specific stories is deemed good.

---

## Tooling & Docs Migration to gen6 (then retire gen5)

### Code / tooling

- [x] **`gen6registry.py`** — auto-discovers and loads `gen6kXX.py` / `char6kXX.py`
      packs into the shared `REGISTRY`; exposes `generate_story`,
      `get_kernel_count`, `get_variant_count`, `list_kernels`, `list_loaded_packs`.
- [x] **`coverage.py`** — runs on gen6 only (the `--engine gen5` branch was
      removed when gen5 moved to `legacy/`); `--execute N` end-to-end success
      metric. gen6 `REGISTRY.kernels` (name → `list[Variant]`) works with the
      existing membership checks; `__contains__` added to the Registry.
- [x] **`sample.py`** — imports gen6 only (gen5 engine switch removed);
      `--show-source` handles multi-variant kernels; suggestion template uses the
      gen6 typed style.
- [x] **`check_duplicates.py`** — rewritten for gen6 semantics: flags a duplicate
      only when two variants of the same name share an *identical parameter-type
      signature* (intended multi-variant kernels are fine). Runs clean
      (154 names / 166 variants).
- [ ] **`story_tests.py` / `story_tests/`** — repoint the pinned-story harness at
      gen6 and regenerate golden files (gen6 output differs).

### Docs / agent guidance

- [x] **`AGENTS.md`** — gen6 is now the only documented engine: typed-variant
      authoring, `Actor` doer, `@REGISTRY.addition`, `ctx.say`, the sample-first
      rule, the `*args` variable-arity pattern, a **Character Packs** section
      (`char6kXX.py`), the World-Model & Rewrites quality pass, pinning, coverage,
      and philosophy. The legacy gen5 half was removed (kept only as a `legacy/`
      pointer).
- [x] **`README.md`** — gen6 is the primary engine throughout (pipeline diagram,
      architecture, data structures, helper/Usage examples); gen5 rows replaced
      by a `legacy/` entry; `--engine gen5` references removed.

### Decommission gen5 — ✅ DONE

- [x] gen5 family moved to `legacy/`: `gen5.py`, `gen5kXX.py`, `gen5registry.py`,
      `char5k01.py`, `remove_duplicates.py`, and the older `gen*.py` / `gen.py`.
      (`wrld5.py` / `rewr5.py` remain at top level as standalone prototypes.)
- [x] Tooling de-gen5'd: `coverage.py`, `sample.py`, `check_duplicates.py` import
      gen6 only; README/AGENTS no longer reference gen5 as an engine option.
- [ ] **Follow-up:** kernel-name coverage is still below gen5's old ~85% (gen6 is
      at 62.5%) — keep porting the long tail (section E) so nothing is lost by the
      retirement.

---

## Current Architecture Overview

```
┌─────────────────┐     ┌──────────────────┐     ┌─────────────────┐
│  Kernel String  │────▶│  KernelExecutor  │────▶│  StoryFragment  │
│  (Python AST)   │     │   _eval_node()   │     │  text + weight  │
└─────────────────┘     └──────────────────┘     └─────────────────┘
                               │                         │
                    ┌──────────┼──────────┐              │
                    ▼          ▼          ▼              ▼
              ┌──────────┐ ┌─────────┐ ┌──────────┐ ┌─────────┐
              │ REGISTRY │ │ Context │ │ Template │ │ render()│
              │ kernels  │ │ chars   │ │ Engine   │ │ → text  │
              └──────────┘ └─────────┘ └──────────┘ └─────────┘
```

### Architectural Strengths (What's Working)

1. **Clean AST-based execution**: Kernels are valid Python, parsed once, executed compositionally
2. **Centralized state**: `StoryContext` holds all mutable state (characters, focus, objects)
3. **Separation of concerns**: Kernels produce `StoryFragment`, templates handle surface text
4. **Character emotions**: Already tracked (`Joy`, `Fear`, `Love`, `Anger`, `Sadness`)
5. **Extensible registry**: New kernels added via `@REGISTRY.kernel()` decorator

### Architectural Gaps (What's Missing)

| Gap | Current State | IF Systems Have |
|-----|---------------|-----------------|
| **Story Phase** | None | Ink weaves, Twine passages |
| **Location** | `current_object` only | Inform 7 rooms, TADS scope |
| **Transitions** | Hardcoded "But then," | Ink glue, smart connectors |
| **Pronoun tracking** | Names repeated | Inform 7 auto-pronouns |
| **Scene structure** | Single paragraph | Twine passages, breaks |
| **Template variety** | 1-2 per kernel | Should be 5+ |
| **Emotion → text** | Emotions tracked but unused | ChoiceScript state-modified text |

### Fundamental Problem: Direct Interpretation

The current architecture directly interprets the AST, which means each kernel must independently handle:
- Pronoun decisions (can't see other references)
- Transition insertion (can't see story structure)
- Prerequisite checking (can't see what came before)
- Coherence (logic scattered across 800+ kernels)

---

## Declarative Rewrite Rules (AST → AST in Kernel Syntax)

**Key insight**: Instead of writing Python code for AST transforms, define rewrite rules using the same kernel syntax. The engine matches patterns and applies replacements.

### Rule Definition Syntax

```python
# Rewrite rules expressed AS kernels
REWRITE_RULES = [
    # Rule: Brave after Fear → inject _after context
    Rewrite(
        pattern_src = "Fear(__C, __OBJ) + Brave(__C)",
        output_src  = "Fear(__C, __OBJ) + Brave(__C, _after='fear')",
    ),
    
    # Rule: Same character twice → use pronoun (concrete example)
    Rewrite(
        pattern_src = "Brave(__C) + Happy(__C)",
        output_src  = "Brave(__C) + Happy(__C, _use_pronoun=True)",
    ),
    
    # Rule: Transition on phase change
    Rewrite(
        pattern_src = "Fear(__C, __OBJ)",
        output_src  = "Fear(__C, __OBJ, _transition='But one day, ')",
        when_src    = "PhaseIs('setup')",
        effect_src  = "SetPhase('rising')",
    ),
    
    # Rule: Resolution after Conflict → add connector
    Rewrite(
        pattern_src = "Story(conflict=__C, resolution=__R)",
        output_src  = "Story(conflict=__C, resolution=Sequence(_transition='In the end, ') + __R)",
    ),
]
```

### How It Works

```
┌─────────────┐    ┌─────────────┐    ┌─────────────┐    ┌──────────┐
│ Kernel AST  │───▶│ Rule Matcher│───▶│ Transformed │───▶│ Execute  │
│ (raw input) │    │ (patterns)  │    │    AST      │    │  → Text  │
└─────────────┘    └─────────────┘    └─────────────┘    └──────────┘
                         │
                   ┌─────┴─────┐
                   │ REWRITE   │
                   │ RULES     │
                   │ (kernels) │
                   └───────────┘
```

### Pattern Variables

| Variable | Matches | Example |
|----------|---------|---------|
| `__C` | Any subtree (metavariable) | `Tim`, `Lily`, `Kids(...)` |
| `__OBJ` | Any subtree | `dog`, `ball`, `Fear(monster)` |
| `__X` | Any subtree (metavariable) | any consistent binding |

**Note:** `rewr5.py` currently treats all `__` metavariables as *bindings* (no special wildcard, no “kernel-name metavariable”, no kwargs-rest capture yet).

### Example: Pronoun Resolution Rule

```python
# Input story:
Story(
    protagonist=Tim(Character, Curious),
    conflict=Fear(Tim, dog),
    resolution=Brave(Tim)
)

# Example rule (prototype-friendly, concrete kernels):
#   Brave(__C) + Happy(__C) → Brave(__C) + Happy(__C, _use_pronoun=True)

# Output (after all rules):
Story(
    protagonist=Tim(Character, Curious),
    conflict=Fear(Tim, dog, _transition='But one day, '),
    resolution=Brave(Tim, _use_pronoun=True, _after='fear')
)
```

### Implementation

```python
import ast
from dataclasses import dataclass

@dataclass
class RewriteRule:
    pattern: str      # Kernel pattern string
    output: str       # Replacement pattern string
    when: str = ""    # Optional condition (Python expression)
    effect: str = ""  # Optional side effect (Python statement)

class PatternMatcher:
    """Match AST patterns and extract bindings."""
    
    def match(self, pattern_ast: ast.AST, target_ast: ast.AST) -> dict | None:
        """Try to match pattern against target, return bindings or None."""
        bindings = {}
        
        match (pattern_ast, target_ast):
            # Variable binding: $name matches any Name
            case (ast.Name(id=var), ast.Name(id=value)) if var.startswith('$'):
                bindings[var] = value
                return bindings
            
            # Kernel call: Kernel($args) matches Call with same func
            case (ast.Call(func=ast.Name(id=p_name), args=p_args, keywords=p_kw),
                  ast.Call(func=ast.Name(id=t_name), args=t_args, keywords=t_kw)):
                
                # Pattern variable for kernel name
                if p_name.startswith('$'):
                    bindings[p_name] = t_name
                elif p_name != t_name:
                    return None  # Names don't match
                
                # Match args
                if len(p_args) != len(t_args):
                    return None
                for p_arg, t_arg in zip(p_args, t_args):
                    sub = self.match(p_arg, t_arg)
                    if sub is None:
                        return None
                    bindings.update(sub)
                
                # Handle **kwargs capture
                for kw in p_kw:
                    if kw.arg and kw.arg.startswith('**'):
                        # Capture all target kwargs
                        bindings[kw.arg] = t_kw
                
                return bindings
            
            # Composition: A + B matches BinOp
            case (ast.BinOp(op=ast.Add(), left=p_left, right=p_right),
                  ast.BinOp(op=ast.Add(), left=t_left, right=t_right)):
                left_bindings = self.match(p_left, t_left)
                right_bindings = self.match(p_right, t_right)
                if left_bindings is None or right_bindings is None:
                    return None
                bindings.update(left_bindings)
                bindings.update(right_bindings)
                return bindings
            
            case _:
                return None
    
    def substitute(self, template_ast: ast.AST, bindings: dict) -> ast.AST:
        """Substitute bindings into template AST."""
        match template_ast:
            case ast.Name(id=var) if var.startswith('$') and var in bindings:
                return ast.Name(id=bindings[var], ctx=ast.Load())
            
            case ast.Call(func=func, args=args, keywords=kws):
                new_func = self.substitute(func, bindings)
                new_args = [self.substitute(a, bindings) for a in args]
                new_kws = []
                for kw in kws:
                    if kw.arg and kw.arg.startswith('**') and kw.arg in bindings:
                        # Expand captured kwargs
                        new_kws.extend(bindings[kw.arg])
                    else:
                        new_kws.append(ast.keyword(
                            arg=kw.arg,
                            value=self.substitute(kw.value, bindings)
                        ))
                return ast.Call(func=new_func, args=new_args, keywords=new_kws)
            
            case ast.BinOp(op=op, left=left, right=right):
                return ast.BinOp(
                    op=op,
                    left=self.substitute(left, bindings),
                    right=self.substitute(right, bindings)
                )
            
            case _:
                return template_ast


class RuleEngine:
    """Apply rewrite rules to story AST."""
    
    def __init__(self, rules: list[RewriteRule]):
        self.rules = rules
        self.matcher = PatternMatcher()
        self.state = {'phase': 'setup', 'last_subject': None}
    
    def apply_rules(self, source: str) -> str:
        """Apply all rules until fixed point."""
        tree = ast.parse(source, mode='eval')
        
        changed = True
        while changed:
            changed = False
            for rule in self.rules:
                pattern = ast.parse(rule.pattern, mode='eval').body
                new_tree, did_change = self._apply_rule(tree, pattern, rule)
                if did_change:
                    tree = new_tree
                    changed = True
        
        ast.fix_missing_locations(tree)
        return ast.unparse(tree)
    
    def _apply_rule(self, tree, pattern, rule) -> tuple[ast.AST, bool]:
        """Apply single rule to tree, return (new_tree, changed)."""
        # ... recursive application logic
        pass
```

### Why This Is Powerful

1. **Rules in domain language** - Same syntax as stories, no Python needed
2. **Composable** - Rules can be combined, ordered, grouped
3. **Inspectable** - Can print rules, reason about them
4. **Agent-generatable** - Agent can write rules, not just kernel code
5. **Optimizable** - Can compile rules to efficient matcher

### Rule Categories

```python
# Pronoun rules
PRONOUN_RULES = [
    Rewrite(
        # Prototype-friendly, concrete example:
        #   Brave(__C) + Happy(__C) → Brave(__C) + Happy(__C, _use_pronoun=True)
        pattern_src = "Brave(__C) + Happy(__C)",
        output_src  = "Brave(__C) + Happy(__C, _use_pronoun=True)",
    ),
]

# Transition rules  
TRANSITION_RULES = [
    Rewrite(
        pattern_src = "Fear(__C, __OBJ)",
        output_src  = "Fear(__C, __OBJ, _transition='But one day, ')",
        when_src    = "PhaseIs('setup')",
        effect_src  = "SetPhase('rising')",
    ),
    Rewrite(
        pattern_src = "Happy(__C)",
        output_src  = "Happy(__C, _transition='In the end, ')",
        when_src    = "PhaseIs('climax')",
        effect_src  = "SetPhase('resolution')",
    ),
]

# Prerequisite rules
PREREQ_RULES = [
    Rewrite(
        pattern_src = "Fear(__C, __OBJ) + Brave(__C)",
        output_src  = "Fear(__C, __OBJ) + Brave(__C, _after='fear')",
    ),
    Rewrite(
        # (future) additional examples can go here once kwargs matching is more flexible
        pattern_src = "Conflict(__C1, __C2) + Forgiveness(__C1, to=__C2)",
        output_src  = "Conflict(__C1, __C2) + Forgiveness(__C1, to=__C2, _after='conflict')",
    ),
]

# All rules
ALL_RULES = PRONOUN_RULES + TRANSITION_RULES + PREREQ_RULES
```

### Testing Rules

```bash
# Test a specific rule (prototype: rewr5.py)
python - <<'PY'
from rewr5 import Rewrite, rewrite_source

rules = [
    Rewrite(
        pattern_src="Fear(__C, __OBJ) + Brave(__C)",
        output_src="Fear(__C, __OBJ) + Brave(__C, _after='fear', _use_pronoun=True)",
    )
]

src = "Fear(Tim, dog) + Brave(Tim)"
print(rewrite_source(src, rules))
PY
# Output: Fear(Tim, dog) + Brave(Tim, _after='fear', _use_pronoun=True)
```

### Comparison

| Approach | Pros | Cons |
|----------|------|------|
| **Python AST Transformer** | Full power, debuggable | Verbose, requires Python knowledge |
| **Declarative Rules** | Concise, domain language | Less flexible, new syntax to learn |
| **Both** | Best of both worlds | More complexity |

**Recommendation**: Start with declarative rules for common patterns (pronouns, transitions, prerequisites). Fall back to Python transformer for complex cases.

---

## Simplified Approach: AST → AST Transforms (Python)

This section is now **superseded** by the declarative rewrite prototype in `rewr5.py`.

**Implemented (done):**
- Declarative `Rewrite(pattern_src=..., output_src=...)` rules in `rewr5.py`
- Metavariables with `__` prefix (e.g. `__C`, `__OBJ`)
- `+` chain flattening so rules can match inside `A + B + C` sequences
- Minimal guard/effect DSL: `PhaseIs(...)`, `SetPhase(...)`

**Remaining TODOs (not done yet):**
- More flexible keyword matching/capture (e.g. kwargs “rest” capture)
- Better matching policies (priorities, non-overlap, multi-match per pass)
- Wire rewrite pass into story generation (`gen5registry.generate_story`) behind a flag

### Kernels Use Injected Kwargs

Kernels check for the injected `_` prefixed kwargs using match/case for clean handling:

```python
@REGISTRY.kernel("Brave")
def kernel_brave(ctx: StoryContext, *args, **kwargs) -> StoryFragment:
    char = _get_character(args, ctx)
    
    # Extract injected hints with defaults
    use_pronoun = kwargs.get('_use_pronoun', False)
    transition = kwargs.get('_transition', '')
    after = kwargs.get('_after', '')  # e.g., 'fear' from Fear kernel
    
    # Choose subject reference
    subject = char.he if use_pronoun else char.name
    
    # Build text based on context using match/case
    match (after, use_pronoun):
        case (str(emotion), True) if emotion:
            # After emotion + pronoun: "Despite his fear, he was brave"
            text = f"Despite {char.pronoun_his} {emotion}, {subject} was brave."
        case (str(emotion), False) if emotion:
            # After emotion + name: "Despite his fear, Tim was brave"  
            text = f"Despite {char.pronoun_his} {emotion}, {subject} was brave."
        case (_, True):
            # Just pronoun: "He was brave"
            text = f"{subject.capitalize()} was brave."
        case _:
            # Default: "Tim was brave"
            text = f"{subject} was brave."
    
    # Prepend transition if present
    if transition:
        text = f"{transition}{text[0].lower()}{text[1:]}" if not text[0].isupper() else f"{transition}{text}"
    
    return StoryFragment(text)


# Even cleaner: helper for common pattern
def apply_hints(char: Character, kwargs: dict) -> tuple[str, str, str]:
    """Extract common AST-injected hints."""
    use_pronoun = kwargs.get('_use_pronoun', False)
    subject = char.he if use_pronoun else char.name
    transition = kwargs.get('_transition', '')
    after = kwargs.get('_after', '')
    return subject, transition, after


@REGISTRY.kernel("Happy")
def kernel_happy(ctx: StoryContext, *args, **kwargs) -> StoryFragment:
    char = _get_character(args, ctx)
    subject, transition, after = apply_hints(char, kwargs)
    
    match after:
        case 'fear' | 'scared':
            text = f"{subject} felt relieved and happy."
        case 'sad' | 'loss':
            text = f"{subject} finally felt happy again."
        case _:
            text = f"{subject} was very happy."
    
    return StoryFragment(f"{transition}{text}" if transition else text)
```

### Example Transform

**Input:**
```python
Story(
    protagonist=Tim(Character, Curious),
    conflict=Fear(Tim, dog),
    resolution=Brave(Tim)
)
```

**After rewrite rules applied (prototype: `rewr5.py`):**
```python
Story(
    protagonist=Tim(Character, Curious),
    conflict=Fear(Tim, dog, _transition='But one day, '),
    resolution=Brave(Tim, _use_pronoun=True, _transition='Then, ', _after='fear')
)
```

**Generated text:**
```
Tim was curious. But one day, Tim was scared of the dog. Then, despite his fear, he was brave.
```

vs. current output:
```
Tim was curious. Tim was scared of the dog. Tim was brave.
```

### Advantages Over Full IR

| Aspect | AST → AST | Full IR |
|--------|-----------|---------|
| **Implementation** | ~100 lines | ~500+ lines |
| **Testing** | Can print transformed AST | Need IR pretty-printer |
| **Compatibility** | Works with existing executor | Needs new executor |
| **Incremental** | Add one pass at a time | All-or-nothing |
| **Debugging** | `ast.unparse()` to see result | Custom tooling needed |

### Limitations

- Less structured than full IR (still just AST nodes)
- Passes can't easily share state (need to re-walk)
- Complex multi-kernel patterns harder to express
- No typed schema for annotations

### When to Graduate to Full IR

Upgrade to full IR when:
1. AST transforms get too complex (>5 passes)
2. Need rich inter-kernel relationships
3. Want to serialize/cache the IR
4. Need constraint validation before execution

### Implementation Path

1. **Create a rewrite ruleset** (`list[Rewrite]`) in “kernel algebra” syntax (use `__C`, `__OBJ` metavariables)
2. **Apply rewrites pre-execution** (call `rewrite_source(...)` before evaluation)
3. **Add core rules**: pronouns, transitions, prerequisites (start small, iterate)
4. **Update key kernels** (optional): consume injected `_` kwargs for better text
5. **Test with `sample.py`** and compare before/after

---

## MLIR-Style Compiler Pipeline (Full IR Approach)

Instead of direct interpretation, adopt a **compiler pipeline** with intermediate representation (IR) and optimization passes:

```
┌─────────────┐    ┌─────────────┐    ┌─────────────┐    ┌─────────────┐    ┌──────────┐
│ Kernel AST  │───▶│   StoryIR   │───▶│ Optimization│───▶│  Annotated  │───▶│  Execute │
│ (raw input) │    │ (structured)│    │   Passes    │    │     IR      │    │  → Text  │
└─────────────┘    └─────────────┘    └─────────────┘    └─────────────┘    └──────────┘
                          │                  │
                   ┌──────┴──────┐    ┌──────┴──────┐
                   │ Flatten     │    │ Pronouns    │
                   │ Scope chars │    │ Transitions │
                   │ Track locs  │    │ Prerequisites│
                   └─────────────┘    │ Coherence   │
                                      └─────────────┘
```

### Why This Is Better

| Concern | Current (Interpreter) | Proposed (Compiler) |
|---------|----------------------|---------------------|
| **Pronouns** | Each kernel checks `ctx.fragments[-1]` | Pronoun pass sees ALL refs, decides globally |
| **Transitions** | Kernels hardcode "But then" | Transition pass sees structure, inserts smartly |
| **Prerequisites** | Nothing enforces Fear→Brave | Prerequisite pass annotates `Brave(despite=Fear)` |
| **Coherence** | Logic in 800 kernels | Centralized in optimization passes |

### Proposed IR: StoryIR

```python
@dataclass
class StoryIR:
    """Intermediate representation of a story, before text generation."""
    
    # Extracted from AST parsing
    characters: Dict[str, CharacterIR]    # All characters with traits, emotions
    scenes: List[SceneIR]                  # Story broken into scenes/beats
    locations: List[str]                   # Settings mentioned
    
    # Added by optimization passes
    pronoun_map: Dict[int, str]           # sentence_idx → "he"/"she"/"they"/name
    transitions: Dict[int, str]            # scene_idx → "But then,"
    prerequisites_satisfied: bool          # Constraint check passed
    
@dataclass
class SceneIR:
    """A scene/beat in the story."""
    phase: str                            # setup, rising, climax, falling, resolution
    kernels: List[KernelIR]               # Kernels in this scene
    location: Optional[str]
    mood: str = "neutral"
    
@dataclass
class KernelIR:
    """A single kernel call, annotated."""
    name: str                             # "Brave", "Fear", etc.
    args: List[Any]                       # Positional args
    kwargs: Dict[str, Any]                # Keyword args
    
    # Added by passes
    subject_ref: str = ""                 # "Tim" or "he" or "the boy"
    emotion_modifier: str = ""            # "nervously", "despite fear"
    transition_before: str = ""           # "But then, "
    prerequisite_context: List[str] = field(default_factory=list)  # ["Fear"] for Brave
```

### Optimization Passes (Python 3.10+ with match/case)

#### Pass 1: Lower AST → StoryIR

```python
import ast
from dataclasses import dataclass, field

# Location and emotion kernel sets for classification
LOCATION_KERNELS = {'Park', 'Beach', 'Forest', 'Home', 'School', 'Garden', 'Kitchen'}
EMOTION_KERNELS = {'Fear', 'Joy', 'Sadness', 'Anger', 'Happy', 'Scared', 'Brave'}
META_PATTERNS = {'Story', 'Journey', 'Cautionary', 'Quest', 'Adventure'}


def lower_to_ir(ast_node: ast.AST) -> StoryIR:
    """Convert raw Python AST to structured StoryIR using match/case."""
    ir = StoryIR(characters={}, scenes=[], locations=[])
    current_scene = SceneIR(phase="setup", kernels=[], location=None)
    
    def walk(node: ast.AST) -> None:
        nonlocal current_scene
        
        match node:
            # Character definition: Tim(Character, Curious, ...)
            case ast.Call(func=ast.Name(id=char_name), args=[ast.Name(id='Character'), *traits]):
                trait_names = [t.id for t in traits if isinstance(t, ast.Name)]
                ir.characters[char_name] = CharacterIR(name=char_name, traits=trait_names)
            
            # Location kernel: Park(), Beach(), etc.
            case ast.Call(func=ast.Name(id=loc)) if loc in LOCATION_KERNELS:
                ir.locations.append(loc.lower())
                current_scene.location = loc.lower()
            
            # Meta-pattern with kwargs: Story(protagonist=..., conflict=..., resolution=...)
            case ast.Call(func=ast.Name(id=meta), keywords=kwargs) if meta in META_PATTERNS:
                for kw in kwargs:
                    match kw.arg:
                        case 'protagonist' | 'setup':
                            current_scene = SceneIR(phase="setup", kernels=[], location=None)
                            walk(kw.value)
                            ir.scenes.append(current_scene)
                        case 'conflict' | 'catalyst':
                            current_scene = SceneIR(phase="rising", kernels=[], location=None)
                            walk(kw.value)
                            ir.scenes.append(current_scene)
                        case 'climax':
                            current_scene = SceneIR(phase="climax", kernels=[], location=None)
                            walk(kw.value)
                            ir.scenes.append(current_scene)
                        case 'resolution' | 'transformation':
                            current_scene = SceneIR(phase="resolution", kernels=[], location=None)
                            walk(kw.value)
                            ir.scenes.append(current_scene)
                        case _:
                            walk(kw.value)
            
            # Regular kernel call: Fear(Tim, dog), Brave(Tim), etc.
            case ast.Call(func=ast.Name(id=kernel_name), args=args, keywords=kwargs):
                kernel_ir = KernelIR(
                    name=kernel_name,
                    args=[extract_arg(a) for a in args],
                    kwargs={k.arg: extract_arg(k.value) for k in kwargs if k.arg}
                )
                current_scene.kernels.append(kernel_ir)
            
            # Composition: left + right
            case ast.BinOp(op=ast.Add(), left=left, right=right):
                walk(left)
                walk(right)
            
            # Recurse into other nodes
            case ast.Expression(body=body):
                walk(body)
            
            case _:
                for child in ast.iter_child_nodes(node):
                    walk(child)
    
    walk(ast_node)
    
    # Add any remaining scene
    if current_scene.kernels and current_scene not in ir.scenes:
        ir.scenes.append(current_scene)
    
    return ir


def extract_arg(node: ast.AST) -> str | None:
    """Extract argument value from AST node."""
    match node:
        case ast.Name(id=name):
            return name
        case ast.Constant(value=val):
            return val
        case _:
            return None
```

#### Pass 2: Prerequisite Check & Annotation

```python
PREREQUISITES = {
    'Brave': ['Fear', 'Danger', 'Scared'],
    'Rescue': ['Danger', 'Accident', 'Fall', 'Trapped'],
    'Forgiveness': ['Conflict', 'Apology', 'Anger'],
    'Celebration': ['Victory', 'Achievement'],
    'Relief': ['Fear', 'Danger', 'Worry'],
    'Happy': ['Sad', 'Loss', 'Fear'],
}

def prerequisite_pass(ir: StoryIR) -> StoryIR:
    """Check prerequisites, annotate kernels with context using match/case."""
    seen_kernels: set[str] = set()
    
    for scene in ir.scenes:
        for kernel in scene.kernels:
            # Check if this kernel has prerequisites
            match kernel.name:
                case name if name in PREREQUISITES:
                    prereqs = PREREQUISITES[name]
                    matched = [p for p in prereqs if p in seen_kernels]
                    if matched:
                        kernel.prerequisite_context = matched
                        # Generate appropriate modifier based on context
                        match (name, matched[0]):
                            case ('Brave', 'Fear' | 'Scared'):
                                kernel.emotion_modifier = "despite the fear"
                            case ('Brave', 'Danger'):
                                kernel.emotion_modifier = "facing the danger"
                            case ('Happy', 'Sad' | 'Loss'):
                                kernel.emotion_modifier = "finally"
                            case ('Relief', _):
                                kernel.emotion_modifier = "with relief"
                            case _:
                                kernel.emotion_modifier = f"after the {matched[0].lower()}"
            
            seen_kernels.add(kernel.name)
    
    return ir
```

#### Pass 3: Pronoun Resolution

```python
def pronoun_pass(ir: StoryIR) -> StoryIR:
    """Globally resolve when to use names vs pronouns using match/case."""
    last_subject: str | None = None
    sentences_since_name: int = 0
    
    for scene in ir.scenes:
        for kernel in scene.kernels:
            # Get first arg if it's a character reference
            first_arg = kernel.args[0] if kernel.args else None
            
            match first_arg:
                # Character name that was just mentioned → use pronoun
                case str(char_name) if char_name == last_subject and sentences_since_name < 2:
                    char_ir = ir.characters.get(char_name)
                    kernel.subject_ref = char_ir.pronoun if char_ir else "they"
                    sentences_since_name += 1
                
                # Character name, different or needs refresh → use name
                case str(char_name) if char_name in ir.characters:
                    kernel.subject_ref = char_name
                    last_subject = char_name
                    sentences_since_name = 1
                
                # Not a character reference
                case _:
                    pass
        
        # Reset pronoun tracking at scene boundary for clarity
        last_subject = None
        sentences_since_name = 0
    
    return ir
```

#### Pass 4: Transition Insertion

```python
import random

PHASE_TRANSITIONS = {
    ('setup', 'rising'): ["One day, ", "But then, ", "Suddenly, ", "It happened that "],
    ('rising', 'climax'): ["The moment came. ", "It was then that ", "Just then, "],
    ('climax', 'resolution'): ["After that, ", "Finally, ", "In the end, ", "And so, "],
}

def transition_pass(ir: StoryIR) -> StoryIR:
    """Insert transitions between scenes/phases using match/case."""
    prev_phase: str | None = None
    
    for scene in ir.scenes:
        match (prev_phase, scene.phase):
            # Phase change with known transition
            case (str(old), str(new)) if old != new and (old, new) in PHASE_TRANSITIONS:
                if scene.kernels:
                    scene.kernels[0].transition_before = random.choice(
                        PHASE_TRANSITIONS[(old, new)]
                    )
            
            # Same phase or no transition defined
            case _:
                pass
        
        prev_phase = scene.phase
    
    return ir
```

### Execution After Passes

After all passes, kernels have rich annotations:

```python
# Before passes:
KernelIR(name="Brave", args=["Tim"])

# After passes:
KernelIR(
    name="Brave", 
    args=["Tim"],
    subject_ref="he",                    # Pronoun pass decided
    emotion_modifier="despite the fear", # Prerequisite pass added
    transition_before="Then, ",          # Transition pass added
    prerequisite_context=["Fear"]        # Knows what came before
)
```

Kernel execution becomes simpler with match/case:

```python
@REGISTRY.kernel("Brave")
def kernel_brave(ctx: StoryContext, kernel_ir: KernelIR) -> StoryFragment:
    """Generate 'brave' text using pre-computed IR annotations."""
    
    # All context already computed by passes!
    subject = kernel_ir.subject_ref or kernel_ir.args[0]
    
    # Use match/case for clean text generation
    match (kernel_ir.emotion_modifier, kernel_ir.transition_before):
        case (str(modifier), str(trans)) if modifier and trans:
            # Full context: "Then, despite the fear, he was brave."
            text = f"{trans}{modifier}, {subject} was brave."
        
        case (str(modifier), _) if modifier:
            # Just modifier: "Despite the fear, he was brave."
            text = f"{modifier.capitalize()}, {subject} was brave."
        
        case (_, str(trans)) if trans:
            # Just transition: "Then, he was brave."
            text = f"{trans}{subject.capitalize()} was brave."
        
        case _:
            # Plain: "He was brave."
            text = f"{subject.capitalize()} was brave."
    
    return StoryFragment(text)
```

### World Model Constraints

The IR can also enforce world-model constraints (Inform 7 style) using match/case:

```python
def constraint_pass(ir: StoryIR) -> StoryIR:
    """Validate world model constraints using match/case."""
    seen_kernels: set[str] = set()
    
    for scene in ir.scenes:
        for kernel in scene.kernels:
            match kernel.name:
                # Rescue requires danger context
                case 'Rescue' if not any(k in seen_kernels for k in ('Danger', 'Fall', 'Accident', 'Trapped')):
                    kernel.constraint_violation = "rescue_without_danger"
                    # Option: inject implicit danger
                    kernel.implicit_prereq = "Danger"
                
                # Fly requires flying creature
                case 'Fly' if kernel.args:
                    char_name = kernel.args[0]
                    char_ir = ir.characters.get(char_name)
                    if char_ir and 'flying' not in char_ir.traits:
                        # Make it metaphorical instead of literal
                        kernel.metaphorical = True
                        kernel.emotion_modifier = "felt like"
                
                # Forgiveness requires prior conflict
                case 'Forgiveness' if not any(k in seen_kernels for k in ('Conflict', 'Anger', 'Fight')):
                    kernel.constraint_violation = "forgiveness_without_conflict"
                
                case _:
                    pass
            
            seen_kernels.add(kernel.name)
    
    return ir


# The constraint-aware kernel uses the annotations:
@REGISTRY.kernel("Fly")
def kernel_fly(ctx: StoryContext, kernel_ir: KernelIR) -> StoryFragment:
    subject = kernel_ir.subject_ref or kernel_ir.args[0]
    
    match kernel_ir:
        case KernelIR(metaphorical=True):
            return StoryFragment(f"{subject} felt like flying.")
        case _:
            return StoryFragment(f"{subject} flew through the air.")
```

### Implementation Path

| Phase | Work | Impact |
|-------|------|--------|
| **1. Define StoryIR** | Dataclasses for IR | Foundation |
| **2. AST → IR lowering** | Parse existing AST into IR | No output change yet |
| **3. Pronoun pass** | First optimization | Immediate quality boost |
| **4. Transition pass** | Phase-aware connectors | Better flow |
| **5. Prerequisite pass** | Context annotations | Coherence |
| **6. Update kernels** | Use IR annotations | Simpler kernel code |

### Benefits

1. **Kernels become simpler** - just semantic → text, no context checking
2. **Coherence is centralized** - optimization passes, not 800 kernels
3. **Easy to add new passes** - pronoun improvements, style transforms
4. **Testable in isolation** - can unit test each pass
5. **Inspection** - can print IR to debug why output is wrong

### Analogy

| LLVM/MLIR | Storyweavers |
|-----------|--------------|
| Source code | Kernel AST |
| LLVM IR | StoryIR |
| Optimization passes | Pronoun, Transition, Prerequisite passes |
| Target codegen | Text generation via kernels |

---

## Architecture Improvement Roadmap

### Phase 1: StoryContext Enhancements (Foundation)

Add new fields to `StoryContext` (gen5.py line 151):

```python
@dataclass
class StoryContext:
    # Existing fields...
    characters: Dict[str, Character] = field(default_factory=dict)
    fragments: List[StoryFragment] = field(default_factory=list)
    current_focus: Optional[Character] = None
    current_object: Optional[str] = None
    
    # NEW: Phase 1 additions
    story_phase: str = "setup"                    # Priority 1
    previous_phase: str = ""                      # For transition detection
    current_location: str = ""                    # Priority 4
    location_established: bool = False
    
    # NEW: Phase 2 additions  
    last_subject: Optional[Character] = None      # Priority 5
    sentences_since_name: int = 0
    executed_kernels: Set[str] = field(default_factory=set)  # Priority 9
    
    # NEW: Phase 3 additions
    current_scene: str = ""                       # Priority 10
    scene_mood: str = "neutral"
```

### Phase 2: StoryFragment Enhancements

Add metadata to `StoryFragment` (gen5.py line 127):

```python
@dataclass 
class StoryFragment:
    text: str
    weight: float = 1.0
    kernel_name: str = ""
    
    # NEW: Text control
    glue_before: bool = False    # Priority 6: join without space
    glue_after: bool = False
    transition_type: str = "neutral"  # "cause", "contrast", "sequence", "conclusion"
    
    # NEW: Rendering hints
    starts_paragraph: bool = False    # Priority 10: scene breaks
    emotion_context: str = ""         # Priority 3: "fearful", "joyful"
```

### Phase 3: TemplateEngine Enhancements

Add phase-aware and emotion-aware templates (gen5.py line 400):

```python
class TemplateEngine:
    def __init__(self):
        self.templates: Dict[str, List[str]] = defaultdict(list)
        
        # NEW: Transition templates by phase change
        self.transitions: Dict[str, List[str]] = {
            "setup_to_rising": ["One day, ", "But then, ", "Suddenly, "],
            "rising_to_climax": ["The moment came. ", "It was then that "],
            "climax_to_resolution": ["After that, ", "Finally, ", "And so, "],
        }
        
        # NEW: Emotion-modified template categories
        # Instead of just 'joy', have 'joy_fear_high', 'joy_neutral', etc.
```

### Phase 4: KernelExecutor Enhancements

Add tracking and smart composition (gen5.py line 1991):

```python
class KernelExecutor:
    def __init__(self, registry):
        self.registry = registry
        self.ctx = StoryContext()
        
        # NEW: Tracking
        self._executed_kernels: List[str] = []
        self._phase_just_changed: bool = False
    
    def _compose(self, left, right):
        # NEW: Smart joining based on fragment types
        # Instead of always "and", use "while", "then", "but" contextually
```

### Phase 5: Helper Function Additions

Add to gen5.py after line 1793:

```python
def _emotion_adverb(char: Character) -> str:
    """Get adverb based on dominant emotion."""
    if char.Fear > 60: return "nervously"
    if char.Joy > 70: return "happily"
    if char.Sadness > 60: return "sadly"
    if char.Anger > 60: return "angrily"
    return ""

def _get_transition(old_phase: str, new_phase: str) -> str:
    """Get transition phrase for phase change."""
    key = f"{old_phase}_to_{new_phase}"
    transitions = REGISTRY.templates.transitions.get(key, [])
    return random.choice(transitions) if transitions else ""

def _smart_join(left: str, right: str, transition_type: str = "neutral") -> str:
    """Join two text fragments with appropriate connector."""
    connectors = {
        "cause": ["so ", "because of this, ", "as a result, "],
        "contrast": ["but ", "however, ", "yet "],
        "sequence": ["then ", "and then ", "next, "],
        "conclusion": ["finally, ", "in the end, ", "and so "],
        "neutral": [" ", " and ", ". "],
    }
    connector = random.choice(connectors.get(transition_type, connectors["neutral"]))
    return f"{left.rstrip('. ')}{connector}{right}"
```

---

## Feasibility Assessment

| Component | Effort | Risk | Dependencies |
|-----------|--------|------|--------------|
| `StoryContext` fields | Trivial | None | None |
| `StoryFragment` fields | Low | None | Update `_compose()` |
| `TemplateEngine` transitions | Low | None | Phase tracking |
| `KernelExecutor` tracking | Medium | Test carefully | None |
| Helper functions | Low | None | None |
| Update 800+ kernels | High (grunt work) | Low | All above |

### Recommended Implementation Order

1. **Add `StoryContext` fields** (10 min) - No breaking changes
2. **Add `_emotion_adverb()` helper** (5 min) - Immediately usable
3. **Update meta-patterns to set phase** (30 min) - `Journey`, `Cautionary`, `Quest`
4. **Add transition templates** (20 min) - Auto-insert on phase change
5. **Improve `_compose()`** (30 min) - Smarter joining logic
6. **Add template variety** (ongoing) - 5+ templates per kernel

---

## Priority 1: Story Phase Tracking
**Status:** Not started  
**Effort:** Low  
**Impact:** High  

Add phase awareness to `StoryContext` so templates and kernels know where we are in the narrative arc.

```python
@dataclass
class StoryContext:
    story_phase: str = "setup"  # setup, rising_action, climax, falling_action, resolution
    
    def advance_phase(self, new_phase: str):
        self.story_phase = new_phase
```

**Implementation notes:**
- Meta-patterns (`Journey`, `Cautionary`, `Quest`) should advance phases as they process kwargs
- Phase transitions: setup → rising_action (catalyst) → climax (conflict) → falling_action (resolution) → resolution (transformation)
- Templates can be phase-aware: "Once upon a time..." in setup vs "Finally..." in resolution

**Inspired by:** Ink's weave structure for managing narrative flow

---

## Priority 2: Transition Templates
**Status:** Not started  
**Effort:** Medium  
**Impact:** High  

Add transition phrases between story phases to fix choppy narrative flow.

```python
class TemplateEngine:
    def __init__(self):
        self.transitions = {
            "setup_to_rising": [
                "One day, ",
                "But then, ",
                "Suddenly, ",
                "It happened that ",
            ],
            "rising_to_climax": [
                "The moment had come. ",
                "It was then that ",
                "Just when things seemed okay, ",
            ],
            "climax_to_resolution": [
                "After that, ",
                "In the end, ",
                "Finally, ",
                "And so, ",
            ]
        }
```

**Implementation notes:**
- `StoryContext.emit()` could auto-insert transitions when phase changes
- Transition selection should be random for variety
- Could also have fragment-level transitions (cause, contrast, sequence, conclusion)

**Inspired by:** Twine's passage links and natural flow between story segments

---

## Priority 3: Emotion-Modified Templates
**Status:** Not started  
**Effort:** Low  
**Impact:** Medium  

Leverage existing character emotion state (Joy, Fear, Love, Anger, Sadness) to modify generated text.

```python
# In TemplateEngine
self.templates['action_joy_high'] = [
    "{name} happily {action}.",
    "{name} {action}, beaming with joy.",
]
self.templates['action_fear_high'] = [
    "{name} nervously {action}.",
    "{name} {action}, trembling slightly.",
]

# Usage in kernels:
def kernel_action(ctx, char, **kwargs):
    if char.Fear > 60:
        return ctx.templates.generate('action_fear_high', name=char.name, action="did it")
    elif char.Joy > 70:
        return ctx.templates.generate('action_joy_high', name=char.name, action="did it")
    return StoryFragment(f"{char.name} did it.")
```

**Implementation notes:**
- Define emotion thresholds (e.g., >60 = "high")
- Apply to common action kernels first (Run, Walk, See, Find)
- Could add adverb injection as simpler alternative: `"{name} {adverb} {action}."`

**Inspired by:** ChoiceScript's state-modified text output

---

## Priority 4: Location/Setting Persistence
**Status:** Not started  
**Effort:** Low  
**Impact:** Medium  

Track current location so action kernels can reference it naturally.

```python
@dataclass
class StoryContext:
    current_location: str = ""
    location_established: bool = False

# In location kernels:
@REGISTRY.kernel("Park")
def kernel_park(ctx, *args, **kwargs):
    ctx.current_location = "the park"
    ctx.location_established = True
    return StoryFragment("at the park", kernel_name="Park")

# In action kernels:
@REGISTRY.kernel("Play")
def kernel_play(ctx, *args, **kwargs):
    location_suffix = f" in {ctx.current_location}" if ctx.location_established else ""
    return StoryFragment(f"{char.name} played happily{location_suffix}.")
```

**Implementation notes:**
- Location should persist until explicitly changed
- Meta-patterns with `setting=` kwarg should set location
- Consider location-appropriate action variations (play in park vs play at home)

**Inspired by:** Inform 7's world model with automatic scope

---

## Priority 5: Pronoun Resolution
**Status:** Not started  
**Effort:** Medium  
**Impact:** Medium  

Reduce repetitive character name usage by tracking mentions and using pronouns.

```python
@dataclass
class StoryContext:
    last_subject: Character | None = None
    last_object: str | None = None
    mention_counts: dict[str, int] = field(default_factory=dict)
    sentences_since_name: int = 0
    
    def subject_reference(self, char: Character) -> str:
        """Get appropriate reference (name or pronoun) using match/case."""
        self.sentences_since_name += 1
        count = self.mention_counts.get(char.name, 0)
        
        match (self.last_subject, self.sentences_since_name, count):
            # First mention ever → use name
            case (_, _, 0):
                ref = char.name
                
            # Different character → use name
            case (last, _, _) if last != char:
                ref = char.name
                
            # Same character but too long since name → use name
            case (_, n, _) if n > 2:
                ref = char.name
                
            # Same character, recently mentioned → use pronoun
            case _:
                return char.he  # "he", "she", "they"
        
        # Update tracking when using name
        self.mention_counts[char.name] = count + 1
        self.last_subject = char
        self.sentences_since_name = 0
        return ref
    
    def object_reference(self, obj: str) -> str:
        """Get reference for objects (it/them or the object name)."""
        match (self.last_object, obj):
            case (last, current) if last == current:
                return "it"
            case _:
                self.last_object = obj
                return f"the {obj}"
```

**Implementation notes:**
- Need to be careful with multiple characters in same scene
- Reset pronoun tracking at scene/phase changes
- Consider object pronouns too (him/her/them, it)

**Inspired by:** Inform 7's automatic pronoun resolution

---

## Priority 6: Ink-style Glue & Text Control
**Status:** Not started  
**Effort:** Low  
**Impact:** Medium  

Ink uses "glue" (`<>`) to control how text fragments join. Currently fragments join with simple spaces, leading to awkward output like "Frog hop. Bird provided guidance."

```python
class StoryFragment:
    text: str
    weight: float = 1.0
    kernel_name: str = ""
    glue_before: bool = False   # NEW: join without space to previous
    glue_after: bool = False    # NEW: join without space to next
    suppress: bool = False      # NEW: generate but don't emit (side effects only)

# Usage in composition:
def _compose(self, left, right):
    if right.glue_before or left.glue_after:
        return StoryFragment(f"{left.text}{right.text}")  # No space
    # ... existing logic
```

**Current problem** (from `Journey` kernel):
- `process=hop + Guidance(Bird)` → "Frog hop. Bird provided guidance." 
- Should be: "Frog hopped along as Bird guided the way."

**Implementation notes:**
- Verbs used as concepts (`hop`) should auto-conjugate based on context
- Compound actions (`hop + Guidance`) need smarter joining: "X did A while Y did B"
- Add `StoryFragment.as_verb()` helper for present/past tense conversion

**Inspired by:** Ink's glue system (`<>`) for text control

---

## Priority 7: Conditional Text Variations (Ink Alternatives)
**Status:** Not started  
**Effort:** Medium  
**Impact:** Medium  

Ink supports inline alternatives: `{~once|twice|many times}` and conditionals `{flag: text if true}`. This could make kernels more dynamic without hardcoding.

```python
# New template syntax with alternatives
self.templates['discovery'] = [
    "{name} found {article} {object}.",
    "{name} discovered {article} {object}!",
    "{name} came across {article} {object}.",  
    "There, in front of {name}, was {article} {object}.",
]

# Conditional based on story state
self.templates['discovery_feared'] = [
    "{name} nervously approached the {object}.",
    "With trembling hands, {name} picked up the {object}.",
]

# In kernel:
def kernel_find(ctx, char, obj):
    if char.Fear > 50:
        return ctx.templates.generate('discovery_feared', name=char.name, object=obj)
    return ctx.templates.generate('discovery', name=char.name, object=obj)
```

**Current problem** (from `Basket`, `Escape` kernels):
- These kernels have smart pattern detection (methods vs threats)
- But text output is still single-template: `"{char.name} escaped from the {thing}!"`
- Missing: variations based on *how* they escaped, *how scared* they were

**Implementation notes:**
- Template selection could weight by emotion state
- Add "once only" templates for first-time events
- Consider cycling through templates to avoid repetition in longer stories

**Inspired by:** Ink's alternatives `{~a|b|c}` and sequences `{stopping: a|b|c}`

---

## Priority 8: ChoiceScript-style Fairmath for Emotions
**Status:** Not started  
**Effort:** Low  
**Impact:** Low  

ChoiceScript uses "fairmath" - bounded changes that are proportional to distance from limits. Currently emotions can overflow (Joy > 100) or underflow (Joy < 0).

```python
class Character:
    def _fairmath_adjust(self, current: float, delta: float) -> float:
        """Bounded adjustment - harder to reach extremes."""
        if delta > 0:
            # Positive change: percentage of remaining headroom
            return current + (100 - current) * (delta / 100)
        else:
            # Negative change: percentage of current value
            return current + current * (delta / 100)
    
    def adjust_joy(self, delta: float):
        self.Joy = max(0, min(100, self._fairmath_adjust(self.Joy, delta)))
```

**Current problem** (from `Happy`, `Contentment`, `Journey` kernels):
- Multiple joy boosts can stack: `char.Joy += 15` in Happy, `+8` in Contentment, `+15` in Journey insight
- A character going through a full Journey pattern ends up with Joy > 100
- No diminishing returns - 5th "happy" event feels same as 1st

**Implementation notes:**
- Keep simple `+=` syntax but clamp internally
- Consider opposing pairs: Joy vs Sadness should balance
- High emotion should decay slightly each phase (regression to mean)

**Inspired by:** ChoiceScript's fairmath system for balanced stat progression

---

## Priority 9: Inform 7-style Implicit Actions
**Status:** Not started  
**Effort:** Medium  
**Impact:** Medium  

Inform 7 automatically inserts implicit actions (opening a closed door before entering). This could help with narrative coherence.

```python
# Define action prerequisites
ACTION_PREREQUISITES = {
    'Escape': ['Fear', 'Danger', 'Trapped'],  # Should have fear/danger context
    'Rescue': ['Fear', 'Danger', 'Accident'],  # Someone must be in danger
    'Forgiveness': ['Conflict', 'Apology'],    # Must have conflict first
    'Celebration': ['Victory', 'Achievement', 'Resolution'],  # Must have won
}

# In executor, check prerequisites and inject if missing:
def _eval_call(self, node):
    # ... existing logic ...
    
    kernel_name = node.func.id
    if kernel_name in ACTION_PREREQUISITES:
        prereqs = ACTION_PREREQUISITES[kernel_name]
        if not any(p in self._executed_kernels for p in prereqs):
            # Auto-inject a minimal prerequisite
            self._inject_prerequisite(kernel_name, prereqs[0])
```

**Current problem** (from `Escape`, `Belonging` kernels):
- `Escape` is smart about methods vs threats, but doesn't ensure danger was established
- `Belonging` has catalyst/process/outcome but they're optional
- Story can have `Rescue(Mom, Lily)` without any `Danger` or `Fear` being established

**Implementation notes:**
- Track which kernels have been executed in context
- Soft prerequisites (warn but continue) vs hard (inject if missing)
- Could also suggest missing kernels in `sample.py` output

**Inspired by:** Inform 7's implicit action system and "before" rules

---

## Priority 10: Twine-style Passage/Scene Structure
**Status:** Not started  
**Effort:** Medium  
**Impact:** High  

Twine organizes stories into passages with links. This maps well to story "beats" or scenes that should have paragraph breaks and distinct moods.

```python
@dataclass
class StoryContext:
    current_scene: str = ""
    scene_fragments: List[StoryFragment] = field(default_factory=list)
    all_scenes: List[Tuple[str, List[StoryFragment]]] = field(default_factory=list)
    
    def start_scene(self, name: str, mood: str = "neutral"):
        """Begin a new scene/passage."""
        if self.scene_fragments:
            self.all_scenes.append((self.current_scene, self.scene_fragments))
        self.current_scene = name
        self.scene_fragments = []
        self.scene_mood = mood
    
    def render(self) -> str:
        """Render with paragraph breaks between scenes."""
        paragraphs = []
        for scene_name, frags in self.all_scenes:
            para = ' '.join(f.text for f in frags if f.weight > 0.3)
            paragraphs.append(para)
        # Add current scene
        if self.scene_fragments:
            paragraphs.append(' '.join(f.text for f in self.scene_fragments if f.weight > 0.3))
        return '\n\n'.join(paragraphs)
```

**Current problem:**
- All output is one continuous paragraph
- Original stories have natural paragraph breaks
- No way to mark "this is a new beat" in the narrative

**Implementation notes:**
- Meta-patterns (`Journey`, `Cautionary`) could auto-create scenes for each phase
- Scene transitions get different connectors: "Meanwhile...", "Later that day..."
- Scene mood affects template selection within that scene

**Inspired by:** Twine's passage structure and Bitsy's room-based organization

---

## Future Ideas (Lower Priority)

### Bitsy-style Minimal Evocative Output
Bitsy creates atmosphere with minimal text. Consider a "compact" mode:

```python
# Verbose (current):
"Once upon a time, there was a little boy named Tim. Tim was very curious. 
Tim found a ball. Tim was happy."

# Compact/evocative:
"Tim, curious. A ball, found. Joy."
```

Useful for: summaries, poetry mode, or dense narrative kernels.

### Kernel Preconditions & Effects Metadata
Tag kernels with preconditions and automatic state effects:

```python
@REGISTRY.kernel("Rescue", 
    requires={"target": {"Fear": ">30"}},
    effects={"target": {"Fear": -30, "Joy": +20}},
    transitions_from=["Danger", "Fall", "Accident"])
def kernel_rescue(ctx, *args, **kwargs):
    pass
```

### Fragment Transition Types
Add semantic transition hints to fragments:

```python
class StoryFragment:
    transition_type: str = "neutral"  # "cause", "contrast", "sequence", "conclusion"
```

### Scene/Beat Boundaries
Explicit scene markers for paragraph breaks and tonal shifts:

```python
ctx.start_scene("confrontation")
# ... generate conflict ...
ctx.end_scene()
ctx.start_scene("resolution")
```

### Dialogue Generation
Quoted speech for character interactions:

```python
@REGISTRY.kernel("Say")
def kernel_say(ctx, speaker, content, to=None):
    return StoryFragment(f'"{content}," said {speaker.name}.')
```

### TADS-style Action Verification
TADS verifies actions before execution. Could add narrative plausibility checks:

```python
@REGISTRY.kernel("Fly")
def kernel_fly(ctx, char, **kwargs):
    # Verify: can this character fly?
    if char.char_type not in ('bird', 'butterfly', 'fairy', 'dragon'):
        # Make it metaphorical or add context
        return StoryFragment(f"{char.name} felt like flying.")
    return StoryFragment(f"{char.name} flew through the air.")
```

### Ink-style Tunnels (Subroutine Calls)
Ink's tunnels let you call a sub-story and return. Could work for recurring patterns:

```python
# Define a reusable sub-pattern
@REGISTRY.tunnel("comfort_sequence")
def tunnel_comfort(ctx, comforter, comforted):
    """Reusable comfort pattern: approach → hug → reassure."""
    return [
        kernel_approach(ctx, comforter, comforted),
        kernel_hug(ctx, comforter, comforted),
        kernel_reassure(ctx, comforter, comforted),
    ]

# Use in kernels:
@REGISTRY.kernel("Comfort")
def kernel_comfort(ctx, *args):
    # Can either do simple version or call tunnel
    if ctx.detail_level > 2:
        return ctx.call_tunnel("comfort_sequence", *args)
    return StoryFragment(f"{args[0].name} comforted {args[1].name}.")
```

---

## Observations from Current Kernel Implementations

### What's Working Well

1. **Pattern detection in `Escape`**: Distinguishes methods (basket, window) from threats (cage, trap)
2. **Context tracking in `Basket`**: Sets `ctx.current_object` for later reference
3. **Structured patterns in `Belonging`**: catalyst/process/outcome mirrors IF story structure
4. **Character group factories in `Kids`**: `_make_character_kernel` reduces boilerplate

### What's Missing

1. **Verb conjugation**: `hop` as a process becomes "Frog hop" not "Frog hopped"
2. **Compound action joining**: `A + B` becomes "A. B." not "A while B" or "A and then B"
3. **Emotion-aware output**: High Fear doesn't affect how `Escape` is narrated
4. **Scene breaks**: No paragraph structure in output
5. **Prerequisite tracking**: Can `Rescue` without `Danger`, `Forgive` without `Conflict`
6. **Template variety**: Most kernels have 1-2 templates, should have 5+ for naturalness

---

## References

- **Ink**: https://www.inklestudios.com/ink/ - Weaves & threading for narrative flow
- **ChoiceScript**: https://www.choiceofgames.com/make-your-own-games/choicescript-intro/ - State-modified text
- **Inform 7**: http://inform7.com/ - World model, pronoun resolution, natural language
- **Twine**: https://twinery.org/ - Passage flow and transitions
- **TADS**: https://www.tads.org/ - Action preconditions and effects

---

## Implementation Order

### Phase 1: Core Narrative Flow (High Impact)
1. [ ] Story Phase Tracking (Priority 1) - Foundation for other improvements
2. [ ] Transition Templates (Priority 2) - Fix choppy narrative flow
3. [ ] Twine-style Scene Structure (Priority 10) - Paragraph breaks, mood tracking

### Phase 2: Text Quality (Medium Impact)
4. [ ] Ink-style Glue & Text Control (Priority 6) - Better fragment joining
5. [ ] Conditional Text Variations (Priority 7) - Template variety
6. [ ] Emotion-Modified Templates (Priority 3) - Use existing emotion state

### Phase 3: World Coherence (Polish)
7. [ ] Location Persistence (Priority 4) - Setting context
8. [ ] Pronoun Resolution (Priority 5) - Natural prose
9. [ ] Implicit Actions (Priority 9) - Narrative prerequisites

### Phase 4: Refinements
10. [ ] Fairmath Emotions (Priority 8) - Bounded stat changes

### Testing Each Change

```bash
# Before making changes, capture baseline
python sample.py -k Journey -n 5 --seed 42 -o > baseline_journey.txt

# After changes, compare
python sample.py -k Journey -n 5 --seed 42 -o > new_journey.txt
diff baseline_journey.txt new_journey.txt

# Pin good stories as tests
python story_tests.py --pin data00:41 --description "Journey with improved flow"
```

### Quick Wins (Can Do Now)

These require only kernel changes, no engine changes:

1. **Add template variety** - Each kernel should have 5+ templates
2. **Improve verb handling** - `_action_to_phrase()` should conjugate properly
3. **Better compound joining** - `_compose()` should use "and", "while", "then"
4. **Add emotion adverbs** - Helper function to get adverb from emotion state

```python
def _emotion_adverb(char: Character) -> str:
    """Get adverb based on dominant emotion using match/case."""
    # Find the dominant emotion
    emotions = [
        ('Fear', char.Fear),
        ('Joy', char.Joy),
        ('Sadness', char.Sadness),
        ('Anger', char.Anger),
    ]
    dominant, level = max(emotions, key=lambda x: x[1])
    
    match (dominant, level):
        case ('Fear', n) if n > 60:
            return "nervously"
        case ('Joy', n) if n > 70:
            return "happily"
        case ('Sadness', n) if n > 60:
            return "sadly"
        case ('Anger', n) if n > 60:
            return "angrily"
        case _:
            return ""  # neutral
```

---

## Context Helpers for Autonomous Kernel Optimization

**Key insight**: The language model gets compiled into kernel if-statements. At 10k kernels with sophisticated conditionals, coherence emerges from pattern-matching in kernel code, not engine smarts.

### The Agent Optimization Loop

```
1. python sample.py -k Brave -n 10 --show-source
2. See: "Tim was scared. Tim was brave." (incoherent)
3. Add if-statement to kernel_brave checking for recent Fear
4. Retest: "Tim was scared. Despite his fear, Tim was brave." (coherent)
5. Repeat
```

### StoryContext Helper Properties

Add computed properties to `StoryContext` that make pattern-matching easy for kernels:

```python
@dataclass
class StoryContext:
    # ... existing fields ...
    
    @property
    def recent_kernels(self) -> list[str]:
        """Last 5 kernel names for quick pattern matching."""
        return [f.kernel_name for f in self.fragments[-5:] if f.kernel_name]
    
    @property
    def recent_emotions(self) -> set[str]:
        """Emotion kernels from recent fragments."""
        emotion_kernels = {'Fear', 'Joy', 'Sadness', 'Anger', 'Love', 'Happy', 'Scared', 'Brave'}
        return {k for k in self.recent_kernels if k in emotion_kernels}
    
    @property  
    def mentioned_names(self) -> set[str]:
        """Character names mentioned in last fragment."""
        if not self.fragments:
            return set()
        return {c.name for c in self.characters.values() 
                if c.name in self.fragments[-1].text}
    
    @property
    def last_action(self) -> str | None:
        """Most recent action kernel name."""
        action_kernels = {'Run', 'Walk', 'Find', 'See', 'Eat', 'Play', 'Jump', 'Climb'}
        for f in reversed(self.fragments[-5:]):
            if f.kernel_name in action_kernels:
                return f.kernel_name
        return None
```

### Pattern-Matching Helpers (using match/case)

Common patterns extracted as helper functions with match/case:

```python
def analyze_context(ctx: StoryContext, char: Character) -> dict[str, any]:
    """Analyze context for a character, return hints for text generation."""
    recent = ctx.recent_kernels
    
    hints = {
        'use_pronoun': False,
        'after_emotion': None,
        'same_focus': False,
    }
    
    # Check pronoun usage
    match ctx.last_subject:
        case c if c and c.name == char.name:
            hints['use_pronoun'] = True
    
    # Check for preceding emotion
    match recent:
        case [*_, 'Fear' | 'Scared'] | ['Fear' | 'Scared', *_]:
            hints['after_emotion'] = 'fear'
        case [*_, 'Joy' | 'Happy'] | ['Joy' | 'Happy', *_]:
            hints['after_emotion'] = 'joy'
        case [*_, 'Sadness' | 'Sad'] | ['Sadness' | 'Sad', *_]:
            hints['after_emotion'] = 'sadness'
        case [*_, 'Anger' | 'Angry'] | ['Anger' | 'Angry', *_]:
            hints['after_emotion'] = 'anger'
    
    # Check focus
    match ctx.current_focus:
        case c if c and c.name == char.name:
            hints['same_focus'] = True
    
    return hints


def get_subject_ref(char: Character, hints: dict) -> str:
    """Get the right subject reference based on hints."""
    match hints:
        case {'use_pronoun': True}:
            return char.he
        case _:
            return char.name
```

### Example: Context-Aware Kernel (with match/case)

Before (incoherent):
```python
@REGISTRY.kernel("Brave")
def kernel_brave(ctx, *args, **kwargs):
    char = _get_character(args, ctx)
    return StoryFragment(f"{char.name} was brave.")
```

After (coherent, using match/case):
```python
@REGISTRY.kernel("Brave")
def kernel_brave(ctx: StoryContext, *args, **kwargs) -> StoryFragment:
    char = _get_character(args, ctx)
    hints = analyze_context(ctx, char)
    subject = get_subject_ref(char, hints)
    
    # Use match/case for clean branching
    match hints:
        case {'after_emotion': 'fear'}:
            text = f"Despite {char.pronoun_his} fear, {subject} was brave."
        
        case {'after_emotion': 'anger'}:
            text = f"Channeling {char.pronoun_his} anger, {subject} stood brave."
        
        case {'same_focus': True, 'use_pronoun': True}:
            text = f"{subject.capitalize()} was very brave."
        
        case _:
            text = f"{subject} was brave."
    
    return StoryFragment(text)
```

### Scaling to 10k Kernels

| Kernel Count | What Gets Encoded in match/case |
|--------------|-------------------------------------|
| 800 | Basic patterns: `case {'to': recipient}` → "apologized to X" |
| 2k | Context awareness: `case {'after_emotion': 'fear'}` → "despite fear" |
| 5k | Narrative arcs: `case {'prereq': 'Conflict'}` → "resolution references conflict" |
| 10k | Style variations: `case {'sentence_length': 'long'}` → use short next |

### Implementation Priority

1. **Add `recent_kernels` property** - Trivial, immediately useful
2. **Add `analyze_context()` helper** - Returns dict for match/case
3. **Update 10 key emotion kernels** - Brave, Happy, Sad, Scared to use match/case
4. **Document patterns in kernel docstrings** - Help agent know what to match
5. **Add `--incoherent` flag to sample.py** - Find stories where patterns break

### Why This Works

Infocom's coherence came from hand-written responses. Storyweavers' coherence comes from:

1. **LLM extracts patterns** at dataset creation time
2. **Agent encodes patterns** into match/case during kernel development
3. **Runtime executes code** - no LLM needed

The more sophisticated the match/case patterns, the more coherent the output. The agent's job is to:
- Sample stories
- Identify incoherent sequences  
- Add match/case branches to handle them
- Test and iterate

**The kernels ARE the language model, just compiled into match/case patterns.**

## Symbolic head library — 2026-11-05

- Added `grammarworlds/symbolic_heads/`: all P001–P064 registered with descriptions
  and ten authored examples each. Fifteen table-compatible heads execute; 49 are
  deliberately deferred via `ProgramRequired(NotImplementedError)`, following
  the request to flag behaviors better served by programs. Each deferred
  specification records its required algorithm; its examples are design fixtures.
- Selection bigrams, value bigrams/trigrams, and receiving bigrams/trigrams feed
  the weighted grammar. P059 supports smoothed illustrative counts, including
  river/water/flows and river/water/sings. Tables are editable JSON; no runtime LLM.
- North-star alignment: predictions read scoped evidence without changing world
  state; the existing grammar retains its hard support. Structural parsing,
  current-state resolution, and physical carrier binding remain explicit input
  responsibilities. P024's concept-carrier algorithm is flagged, not simulated
  by bare concept words. Existing story generators retain their current behavior.
- Verification gate: `python -m unittest grammarworlds.test_symbolic_heads
  grammarworlds.test_grammarworlds` covers 150 executed lookup examples, all 49
  exception contracts, independent probability calculations, weighted-Forest
  reception, source/feature mixtures, scope isolation, and state immutability.
- Future work (outside the requested table/exception implementation): populate
  corpus tables with provenance, build adapters from parsed grammar/world state,
  implement selected deferred algorithms when requested, and evaluate held-out
  word loss, calibration, grounded story quality, and diversity. No quality gain
  is claimed from illustrative seed tables alone.

### Live symbolic heads in storytelling — 2026-11-05

- Added opt-in `--heads` to the seven-world storytelling sampler. Scoped
  prefix/world adapters cover six table heads; four activate in current
  samples and two change distributions. Nine table heads await adapters;
  49 algorithmic heads still raise `ProgramRequired`.
- Separate editable `storytelling/head_weights.json` supplies manual tool and
  carrier-bound state preferences. Original seed specifications, frozen
  portable grammar, and default sampling are preserved. Word traces record
  attention, features, grammar/adjusted probabilities, and actual distribution
  changes. This moves toward carrier-driven text without runtime LLMs.
- Completed 700 development + 1,400 fixed-weight evaluation generations across
  five ablations; all replay/QA checks passed. Manual changed 32/280 evaluation
  texts; distinct texts went 140 → 136. Agreement heads were redundant; tool
  preference accounted for sampled differences. State preference changed 136
  distributions but no evaluation texts. No literary quality improvement is
  established. See `grammarworlds/runs/symbolic_heads_attached_20261105/report.md`.
- Verification: 83 tests pass including causal carrier/tool interventions,
  zero-strength identity, QA evidence, consent, seed preservation, and frozen
  grammar. Remaining defects: repetitive names and formulaic clauses unchanged;
  receiver coverage sparse; most token positions have only one legal choice.
- Next measurable gate: a predeclared quality defect with competing legal
  continuations, held-out quality or next-word-loss improvement, and no grounded
  QA regression. Measure activation separately from effective reranking. Make
  later plot comparisons insensitive to variable sentence-length RNG draws;
  current paired-seed path differences cannot isolate a plot preference.

### Expanded continuation grammar — 2026-11-05

- Added opt-in `--continuations expanded` for all seven storytelling worlds.
  Typed lexical variants, dative alternation, four tool constructions, direct/
  polite wishes, tentative offers, and clause splitting preserve physical
  frames and QA. Same-state tests preserve all original supported texts and
  event prior masses. The frozen portable grammar stays unchanged.
- Agreement-head receivers no longer favor copulas over other grammatical
  constructions merely because an agreement feature activates. Fronted tool
  phrases still resolve their physical actor. Manual weights are unchanged.
- 280 development + 1,120 final comparison generations passed replay and QA.
  On final seeds 2000–2019, choice steps increased 2.81% → 7.36%; distinct texts
  144 → 267/280; average length stayed ~91 words. Heads changed 464 distributions
  instead of 260, but only 33/280 texts versus 30/280 with the original grammar.
  See `grammarworlds/runs/expanded_continuations_20261105/report.md`.
- Verification: 88 tests green, including grammar-support/claim preservation,
  typed polarity/agreement, recipient roles, grounding, consent and replay.
  Remaining quality defects: repetitive names and formulaic clauses; no new
  plot families or demonstrated literary quality gain. Development review
  removed stilted “I decide…” and repetitive “However” variants.
- Next gate: receiving tables covering the added constructions, measured on
  held-out prediction or quality targets without sacrificing grounded QA.
  New semantic continuation families need guarded events, not more paraphrases.

### Shared storytelling core — 2026-11-05

- Three iterations merged commit bookkeeping, transition prerequisites,
  73 declarative physical-effect entries, co-located transfer guards, identical
  lexical entries and intention/ability/offer/transfer/fetch scene families.
  Custom world/plan tokens: 26,371 → 24,744 (−6.2%); AST statements −17.7%.
  Overall storytelling source/data bytes grow 4.9%, so this is shared authoring
  infrastructure rather than net model compression. Specialized consequences,
  entity inventories and most full scene plans remain custom.
- First two refactoring stages each preserve all 280 development records.
  Subsequent shared dialogue alternatives increase fresh expanded/manual
  choice-step frequency 7.36% → 10.82% and distinct texts 272 → 280/280.
  Mean length 91 → 93 words; four-way steps 198 → 182; event-path count unchanged.
  No new plot families or measured literary improvement is claimed.
- Fresh comparison: 2,520 generations / 15,120 QA pairs pass replay and evidence
  checks; 560 original-mode records exactly match the archived baseline.
  95 tests, 383 physical guard interventions and all nine frozen portable hashes
  pass. See `grammarworlds/runs/shared_core_iterations_20261105/report.md`.
- Optional tuned tool/state weights broaden affordances and reduce synonymous
  action bias, but change fewer distributions/texts without demonstrated quality
  benefit. Keep manual as default. Heads still have sparse effective coverage.
- Remaining defects: repetitive names, event-log-like stretches, formal lexical
  choices and shallow QA answers. The limited manual sample review found no
  loss of causal turns or ending images; independent judge evaluation remains
  future work.
- Next measurable merge gate: implement a complete borrow/use/return family
  with permission and outstanding-obligation state; exercise it in two existing
  worlds plus unfamiliar entity bindings, preserve grounded QA/physical guards,
  and measure custom-code reduction and semantic branch coverage separately
  from lexical choice frequency. Keep carrier-bound state driving behavior.

### Underdefined shared-core probe — 2026-11-06

- A bare world with entities, a goal and no event pack produces no tokens in
  the current runtime (`no available event`); grammar and attention require
  event proposals and scene bindings before sampling can start.
- Added an isolated unordered probe adapter for existing intent/offer/fetch/
  transfer families, with physical role binding and equal priors per binding.
  No plot, ending, repair operator, event-query weights or source-story retrieval
  added; production generator and weights are unchanged.
- 20 seeds × heads off/on × 8 events: 40 replayable fragments. Choice steps
  35.88%; heads change 82 distributions but only 1/20 paired texts. All goals
  remain unresolved because repair has no executable shared operator. This
  is a semantic coverage limit, not a measured failure of a repair planner.
- Observed defects: repeated offers, goal restatement, object handoff loops,
  missing_beginning, weak_turn, event_log_prose, missing_ending, no_final_image.
  More token choices alone do not produce a causal story. 960 physical guard
  interventions pass. See `grammarworlds/runs/underdefined_core_20261106/report.md`.
- Next gate: add a reusable physical action family and compare unstructured
  sampling versus retrieved event-chain guidance on the same action support;
  measure goal progress, looping and narrative quality separately from wording
  diversity. Avoid making a missing operator look like an attention failure.

### Entity-specific event lines — 2026-11-06

- Added `storytelling.event_lines.factorize(row)` and `local_slice(...)` for
  replay-validated per-entity projections, shared-event joins, full physical/
  concept changes, and declared incoming/outgoing dependency boundaries.
  Stable carrier IDs survive changes such as cup → bowl. Actual physical
  holders are distinguished from legal ownership; contextual mention alone
  is distinguished from participation.
- Added zero-text grammatical-subject and paired-listener tags to the shared
  grammar. These recover compound coactors/listeners omitted by coarse frames
  without changing words, sampling probabilities, or physical effects.
- Audited 140 stories / 1,808 events / all 119 pack-qualified event kinds.
  There are 1,181 participating entity-line instances and 1,771 shared events.
  104 tests pass; seven pre-task archived stories preserve every sampled word
  distribution and final world. Both annotation passes preserve all 140 texts
  and physical effects. See `grammarworlds/runs/entity_event_lines_20261106/report.md`.
- Three Mateo branch projections demonstrate alternative local lines; they
  retain consent/state and counterpart dependencies and are not freely
  interchangeable scripts. Global flags and Python guards still couple plans.
- Next gate: bind a proposed local line to existing entities and validate its
  shared joins through actual candidate guards; prove a compatible replacement
  leaves unrelated entity lines unchanged and rejects consent/resource or
  outstanding-obligation violations. Then compare local-line attention against
  unguided generation over the same executable actions. No automatic swapping,
  role remapping or inferred event-line receiver is implemented yet.

### Attached local-line replay in the underdefined adapter — 2026-11-06

- Added opt-in `underdefined_probe --line` with role-bound local event sequences,
  shared-event synchronization, guarded partial-order scheduling, and existing
  grammar/word-head sampling. Shared transfers advance all attached participant
  cursors once. Original unordered mode remains unchanged.
- Five supported operations: intent, offer, fetch, transfer, and new patch_paper.
  Two reviewed source ports use annotated kite fetch/mend effects. Source flags,
  guard context and unrelated semantics are recorded but not copied. General
  119-kind replay or automatic prerequisite inference is not implemented.
- Explicit paper/capability fixture: solo and cooperative replay each complete
  40/40 runs; cooperative book returns to Ada. Missing handoff and original
  undeclared-capability cases each block 40/40. Total 160 runs / 400 events,
  1,600 guard interventions, 116 passing tests. See
  `grammarworlds/runs/event_line_replay_20261106/report.md`.
- Successful replay is not evidence that heads alone improve goal completion:
  operation support and fixture facts changed too. Cooperative prefixes have
  two legal event orders; heads still only reweight words over allowed events.
  Output is a task fragment, with no inferred ending or new QA/quality judge.
- Next gate: compare supplied/retrieved local-line guidance against an unguided
  controller with identical physical operators and world facts. Add reviewed
  ports for permission/borrow/use/return before broader story transfer; reject
  unsupported effects instead of copying arbitrary annotation diffs. Track
  unchanged unrelated entities, shared obligations, goal completion and looping.

### Grammarworlds catalog attachment — 2026-11-06

- Added isolated three-source entity retrieval and dependency assembly before
  local-line replay. Blank world + Mino/Sammy/Niah/kite line imports ten library,
  kite and music entities plus two constructed places. Provenance distinguishes
  copied data, reviewed capability exports, placement assumptions and new roles.
- Forty samples complete; one of twenty head-on/off paired texts differs.
  All 100 missing-condition runs block; full grammarworlds suite: 140 tests.
  See `grammarworlds/runs/catalog_attachment_20261106/report.md`.
- Remaining: `weak_turn`/side-activity integration (moon drawing does not affect
  flight), object placement currently assembly rather than inferred fetch/travel,
  reviewed exports rather than automatic source-rule extraction, no ambiguous
  bundle sampling, no generic event-attention fact interface for bare worlds.
- Next measurable gate: multiple held-out lines with competing compatible
  prototypes, explicit unresolved rates, and executable alternative physical
  explanations. Preserve source relations when deliberately importing identities;
  current imports are new local instances, not continued source loans/goals.

### Grammarworlds reusable event pool — 2026-11-06

- Added a symbolic pool of five root recipes and six role-parameterized
  subfragments. A concise rabbit/hat reveal goal imports an authored 13-event
  obstacle/recovery program; open magical and ordinary stage hats select
  compatible alternatives. Existing kite and drawing ports use the same pool.
- Supports existing target carriers, inherited source flavor, logged default
  placements, nested expansion, physical-plan dry-runs, weighted recipe
  alternatives, shared local-line replay and trace-grounded mechanism QA.
- Read and refined samples: shortened repeated hat references, improved eye
  possessives, synchronized spectator readiness with the reveal, aligned feeding
  state with the narrated nibbling event. Full suite: 154 tests. Batch: 280/280
  complete; 80/80 physical ablations blocked. Direct authored vs retrieved
  control: 40/40 same text/state (not an independent quality score).
- Remaining: `event_log_prose` tendency; weaker stage-version turn; drawing is a
  scene rather than full story. No new Luna quality evaluation. Next gate: held-out
  multi-beat briefs composing two independently retrieved fragments over shared
  carriers, with explicit conflict/bridge handling and graded story quality.
  Current source exports are reviewed, not automatically mined from arbitrary
  grammarworld code; current word heads do not affect rabbit-story distributions.

### Symbolic rotary token positions — 2026-11-06

- Added opt-in integer cyclic rotations for global token, sentence and local
  token positions; relative phases are invariant under shared shifts. Coprime
  rings provide bounded exact relative decoding with explicit alias checks.
- Repeated semantic event names remain usable. Demo adapts positioned annotations
  into existing lookup attention and reweights a four-word grammar distribution;
  future acquisitions are masked. Percentages are completed-text display metadata.
- This is a discrete rotary analogue plus an authored distance gate, not learned
  neural RoPE. Main generators are unchanged. Next: attach real token-level
  semantic annotations to generated traces, pool descriptions sharing one event
  anchor, and evaluate position-sensitive retrieval against direct-distance and
  position-free baselines. Rotation alone has no demonstrated quality advantage.

### Generated token annotations — 2026-11-06

- Connected symbolic rotary coordinates to all seven storytelling worlds via
  opt-in `token_annotations=True` / `--token-annotations --json`. Preserve actual
  sampled units, intersect token-local grammar labels across ambiguous parses,
  and attach physical entity observations with explicit scene-boundary scope.
- Semantic source names may repeat; story namespace + first-token anchor locates
  each scene occurrence. Silent operations retain trace references without fake
  words. Frame roles remain scene context, not guessed word-level semantics.
- Paired checks across seven worlds, past/original and present/expanded with
  heads: annotation on/off preserves full existing output, probabilities and
  replayed state. Added ambiguity, repeated-name, quote, multiword, state-copy
  and mismatched-surface checks. Seven seed-7 exports inspected; kite artifact
  retained alongside count/story summary.
- Next: author lexical action tags for scenes with multiple actions; consume
  committed annotations through positional memory with occurrence deduplication.
  Do not expose post-scene snapshots to pre-commit generation. No story-quality
  gain or learned retrieval claimed by this metadata-only integration.

### Joint annotated-token generation — 2026-11-06

- Moved semantic attributes into candidate generation for all seven storytelling
  worlds. Shared typed construction metadata covers noun descriptions, physical
  references, predicates/arguments, tense/polarity, dialogue and modality; the
  portable grammar stays unchanged. Scene frame roles remain separate from
  clause roles. No imagined action or post-scene state becomes an observed fact.
- Added a correlated incremental derivation posterior: joint word/bundle
  distributions, word marginals, conditioning without premature semantic
  collapse, and final frame selection from the retained posterior. Added a
  bundle-reweighting interface and explicit binding option for interventions.
- Existing word heads lift their scores into the joint. Subject-dependent heads
  now read the previous annotated token's probabilistic entity bindings; other
  head inputs retain their previous paths. General semantic bundle scoring is
  available, but shipped heads still apply word-level receiver factors.
- Default generation exports compact joint traces and positioned token posterior
  records. `predict_attributes=False` / `--surface-only` preserves the old
  sampler for comparisons. The archive listener-only test explicitly uses this
  ablation; joint normalization/preservation is tested separately.
- Experiment: 140 matched runs preserve text, state, QA and word probabilities;
  140 head-enabled runs replay successfully, with 150 head-changed distributions.
  All 119 kernels were observed among candidates across both grammar modes.
  Saved readable annotated versions of all seven seed-7 stories, full compressed
  traces, source hashes and a report. This is not a new Luna quality evaluation.
- Next: richer nested scope and lexical categories; long-range retrieval of
  committed annotated history; semantic bundle receivers beyond word-only scores;
  attribute-quality evaluation on held-out annotated stories. Existing prose
  limitations (including event_log_prose and some repeated references) remain.
- Final verification: all 179 grammarworlds tests pass; the seven-world
  comparison was rerun after the sampler changes. CLI JSON includes the joint
  trace and positioned attribute stream; whitespace checks pass.

### Imported event attribute adaptation — 2026-11-06

- Attached lines, catalog attachments and event-pool replay now generate joint
  token attributes. Reviewed operation ports bind all semantic slots, including
  slots absent from coarse frames; target typed grammar supplies agreement and
  target state supplies current ownership, location, capabilities and memes.
- Source entity snapshots and event origins remain provenance. Per-scene audits
  expose field substitutions, source-only properties, unknown fields and missing
  profiles. Fresh target positions replace source positions. Declared expected
  effects are proposed/partial; guarded commits remain authoritative.
- Added explicit weighted role alternatives to pool briefs. Filter complete
  bindings through physical feasibility and normalize surviving recipe/binding
  pairs. Select one attachment before local annotated generation. Do not merge
  carriers or grant missing source capabilities to existing entities.
- Validation: 190 grammarworlds tests pass, including 11 new transfer tests.
  Twenty matched runs preserve prose/state/word distributions with heads off;
  twenty head-enabled runs finish and replay. Saved examples and audits in
  `grammarworlds/runs/attribute_transfer_20261106/`. No new Luna quality claim.
- North star: imported meanings remain bound to physical target carriers; live
  state and compatible operations govern both attributes and execution.
- Next: infer alternative bindings from compatible local entities; retain
  attachment uncertainty during generation; broaden reviewed semantic ports.
  Many-to-many event factoring/group roles remain explicit authoring work.
  New catalog entities may still inherit reviewed prototype flavor; existing
  entities keep their own state. Specialized effects need fuller declarations
  before expected-effect annotations can claim completeness.

### Declarative event mapping bank — 2026-11-06

- Replaced procedural fetch/mend source projection with a data bank and a
  generic matcher/composer. Three starting rules cover portable-tool fetching,
  paper repair and kite repair. Rules specify source evidence paths, complete
  effect patterns, role correspondences, target requirements and prior weights.
- Added target-grounded binding inference, explicit rejected mappings, complete
  program dry-runs and normalized distributions over rule/binding derivations.
  Positive context factors reweight rules without overriding physical guards.
  One full mapping is selected before existing annotated-token generation.
- Existing paper-profile projection remains available. Generated lines now
  include every participating role, including the supply. A regression fixture
  that slices a template now removes the corresponding obsolete supply line.
- Tests: 201 grammarworlds tests pass, including 11 mapping tests. Sixty runs
  complete and replay across book-only/mixed-target/context-reweighted worlds;
  ten comparisons with archived procedural projection preserve prose, entity
  state, flags and word distributions. Samples and hashes are saved under
  `grammarworlds/runs/event_mapping_20261106/`. No new Luna quality evaluation.
- North star: reusable event meaning obtains weight through compatible physical
  carrier bindings; source effects never execute as arbitrary target changes.
- Next: broaden bank coverage from real annotated examples; add reviewed
  multi-event productions and source/target relation features; connect contextual
  receivers to richer attributes. No new learned attention, no arbitrary group
  splitting, no entity creation inside the mapper, no uncertainty carried across
  whole-story attachment selection. The separate storyformer effort is untouched.

### Underdefined latent inspection — 2026-11-06

- Fresh seed-7 mapped run generates fetch tape → repair book and reaches the
  repair goal. The only feasible complete mapping has mass 1; each scene has one
  ready event. Of 19 sampler steps, only two have word alternatives; heads change
  one distribution. Source segment selection remains supplied, not retrieved.
- Re-ran the original unordered annotated controller: intent → offer → fetch →
  offer → transfer → transfer → offer → intent, eight-event limit, book still
  torn. The unchanged initial world has no feasible repair mapping until paper
  material and repair capability are explicitly declared (existing paper fixture).
- Attribute defect observed: book is correctly bound as the embedded repair
  object's entity, but its shallow syntax_role inherits predicate. Bench is a
  nominal description without a token-local referent despite correct event-level
  source binding. Next annotation gate: embedded object syntax roles and explicit
  place referents, without confusing noun descriptions with physical references.
- Narrative limitations remain missing_beginning, weak_turn, missing_ending and
  no_final_image for the two-event imported segment. No engine changes or quality
  improvement claimed in this inspection. Reproducible report and full traces:
  `grammarworlds/runs/underdefined_latents_20261106/`.

### Intact-story annotated memory — 2026-11-07

- Added `story_memory.py`: preserve full text, sampled tokens, coordinates and
  correlated token posteriors; add historical entity/event attributes on tokens
  and a shared semantic index. Retrieval returns document/event/token references,
  not detached prose fragments. Candidate-time attributes and source historical
  before/after observations remain separate. Silent operations are explicit
  boundary annotations, never fabricated words or text-supported assertions.
- Expanded the mapping bank from 3 to 17 rules, supporting 19 pack-qualified
  event kinds across all seven worlds. Added reviewed source kind/absence checks,
  canonical component-level meme differences and full source-effect provenance.
  Added guarded target placing, support preparation, clay shaping, practiced solo
  performance and fixture repair; reused the existing moon-drawing operation.
- Target retrieval infers compatible carriers and rechecks physical feasibility
  against current state. Re-query after fetching exposes repair. Repeated source
  samples accumulate references without multiplying a rule/binding's weight.
  Operation filters and limited role hints remain supplied in the demonstration;
  an autonomous continuation/goal policy is not implemented.
- Exported 140 samples (seven existing families × 20 seeds), 1,808 events and all
  119 registered event kinds without changing source prose. There are 309
  structurally supported event occurrences: 122 visibly narrated, 187 silent.
  The second pass added visible library drawing and greenhouse fixture repair;
  every world now contributes at least one visibly narrated supported event.
- Eight target events generate and replay in underdefined repair/craft fixtures,
  including fetch → repair → put with successive memory queries. Existing
  source skills/emotions/names are not imposed on target carriers. All 214
  grammarworlds tests pass; source hashes and whitespace checks pass. Final
  report: `grammarworlds/runs/story_memory_20261107_v2/report.md`.
- North star: meaning becomes executable only after binding to physical carriers
  whose capabilities, location and state support the reviewed operation. Original
  seven-world text quality is preserved, not claimed improved; no new Luna eval.
- Next: visible-event coverage for resource allocation, consent/reservations,
  compound transformations and endings; attribute-aware continuation scoring.
  Target demo still has missing_beginning/weak_turn/no_final_image limitations.
  Embedded-object syntax labels and nominal-only place references remain known
  annotation gaps. The separate storyformer implementation is unchanged.

### Sampled memory continuation — 2026-11-07

- Added `memory_continuation.continue_story`: optional guarded target-event prefix,
  repeated retrieval against committed receiving state, sampled bound event and
  STOP distributions, conditional annotated-word generation, and per-segment
  physical replay verification. All source texts remain intact. Combined tokens
  have global positions and scene references into the combined attribute tables.
- Equivalent target actions share one vote across matching source rules/examples;
  base weight is their maximum rule weight. Full source references and rule IDs
  are retained. No per-step operation whitelist or authored suffix is supplied.
- Added plain and contextual policies. The latter uses explicit factors for
  state/goal progress, one-step goal enabling, actor continuity, repeated actions
  and revisited physical states. Prefix repair intent implies a repaired-state
  predicate by an explicit rule. Optional final-state predicates are supported;
  a sampled STOP never asserts success or changes the world's solved status.
- Compared 20 seeds per policy using one intact source example from each of the
  seven worlds: plain repaired 7/20 with 39 repeated actions, contextual repaired
  20/20 with zero repeats. Mean sampled length 7.10 -> 2.45 events; distinct event
  chains 19 -> 5, so the success gain also narrows sequence diversity. These are
  mechanical state measures, not Luna quality ratings.
- Another 20 runs exercise two-event dialogue prefixes, optional ending-location
  predicates, no prefix and a richer explicitly declared craft fixture. Craft
  selected events whose matching source references collectively cover all seven
  worlds. This is not automatic entity/capability import into an empty world.
- Iteration: an ending-location predicate initially rewarded putting the still
  torn book down. Defer placement rewards/protection until the same object's
  requested state transformation completes. Five paired seeds still meet both
  predicates; mean continuation falls 7.0 -> 4.4, repeated actions 3 -> 1.
- Final 60-sample report, source hashes, complete distributions and target traces:
  `grammarworlds/runs/memory_continuation_20261107_v2/`. First iteration retained
  in `grammarworlds/runs/memory_continuation_20261107/` for comparison.
- All 223 grammarworlds tests pass, including nine continuation tests for
  guarded prefixes, re-querying, probability normalization, reproducibility,
  annotation alignment, duplicate-source invariance and unsatisfied goals.
- North star: only physical carriers with currently valid capabilities and state
  obtain executable event weight; dry-run lookahead never changes the real world.
  No runtime LLM, new grammarworld or separate storyformer changes.
- Remaining defects: weak_turn/missing_ending/no_final_image in short repairs;
  disjoint activities in unconstrained craft samples; early stops and capped runs
  remain possible. Next gates: causal continuity and a physical ending image
  without supplying placement predicates, plus learned/contextual source-order
  preferences. Existing token-label gaps remain. No new Luna evaluation.

### Complete twenty-seed grammarworld collection — 2026-11-07

- Verified the source inventory before authoring: only music, greenhouse, library
  and pottery represented the 20 Luna seeds. User clarified to implement all 16
  missing worlds, rather than the initially estimated 14. Added bakery, puppets,
  seaside, snow, picnic, market, camp, orchard, costume, pond, repair, museum,
  laundry, trail, festival and biscuit. Rescue/kite/key remain separate earlier
  prototypes: 20 seed adaptations, 23 runtime worlds.
- Added shared declarative seed-world authoring and execution. World definitions
  contain physical entities, named dependency graphs, guards, effects, typed
  phrase expressions, dialogue, QA claims and mutually exclusive local branches.
  All 16 have a premise, physical turn and final image, and add 169 event kinds.
  They are compact adaptations, not verbatim reproductions of the original prose.
- Wired the new worlds into both storytelling and short-style portable CLIs,
  annotated-token generation, source replay and intact story memory. Source
  provenance retains the exact original story path and SHA256. The frozen
  portable grammar and the separate storyformer implementation are unchanged.
- Added six reviewed typed movement mappings (23 bank rules total). Every new
  family supplies a legal event into the underdefined receiver. Compound wheel
  diagnosis, cooking, access decisions and controlled experiments remain fully
  annotated but cannot be transplanted as arbitrary state differences. Target
  types, abilities and live guards continue to control execution.
- Read originals and generated narrative/QA together. Fixed plural inflection,
  awkward offers, invisible narrative turns, missing causal QA references,
  the cart repair's otherwise irrelevant delivery, and overlong repair wording.
  Protected accessible participation in trail/festival and kept the picnic sign
  unrecovered rather than copying the original's unexplained final recovery.
- Audit export: `grammarworlds/runs/seed_worlds_20261107_v4/` includes all 20 seed
  families plus the three prototypes, 20 seeds each (460 total), full word and
  attribute traces, intact memory, a source coverage manifest, QA examples,
  source hashes, physical rejection checks and independent receiving samples.
  All 288 registered event kinds were exercised; each new family has two local
  event paths. Earlier exports are retained as development evidence.
- The continuation experiment now accepts variable-sized memory directories and
  defaults to the expanded 23-world pool. Historical seven-document inputs still
  work. It prefers the full branch archive: a single kite preview lacked mending
  and prevented a repair continuation despite that event existing in the pool.
  A regression test preserves both branches when previews omit one.
  Final artifact audit reads compressed rows and original hashes directly,
  reconstructs every story from its sampled tokens, and exercises a repair-intent
  continuation over the enlarged pool (`completion_audit.json`).
- North star: meanings and effects remain attached to physical carriers; no
  unembedded actors, future-effect copying or runtime model calls. New world
  predictions are pure and failed physical commitments leave state unchanged.
- Limitations: local two-way branches, repeated names, compressed descriptions,
  simplified travel/quantities/timing/loan obligations. Some existing word-head
  receivers are inactive for the new vocabulary. No new Luna rating is claimed.
  Next: quality/diversity judging on these new families and reviewed portable
  causal contracts for their compound mechanics, rather than more transfer aliases.

- Final verification for the twenty-seed expansion: 232 regression tests passed;
  460 exported stories reconstruct from 53,407 annotated tokens; 2,700 QA pairs
  and 964 rejected physical interventions checked. All 288 event kinds covered.
  The full-archive repair-intent continuation sampled fetch → repair → STOP and
  met its repaired-state goal. This single integration example is not a quality
  score or a measured continuation success rate.

### Joined twenty-world native transfer — 2026-11-07

- Added `grammarworlds/memory_transfer.py`: retrieve intact annotated source
  events by name/cue, sample distinct source programs and feasible role bindings,
  import missing companions and initial character attributes, then execute the
  original guarded mechanics through a live view of receiving carriers. This is
  an additional mode beside the strict 23-rule operation bank.
- Existing objects retain identity and live state; explicit analogy maps the
  cart mechanism onto a garden trolley. All imports/character leakage are logged.
  Failed source guards leave input state untouched; future source effects are
  never applied as initial receiver facts. Bare and live-history receivers work.
- Shared runtime now accepts replayable joined programs and a pack realization
  hook; source frames, node references, candidate attributes, flag/state/meme/event
  causes and persistent effects rebind consistently. Restored the twenty-seed
  registration/provenance route missing from the current runtime on inspection.
  Existing history is preserved when generating/replaying only a new suffix.
- Initial audit: all 249 event kinds across 58 observed paths in 400 source
  documents executed, versus 49 kinds exposed by strict mappings in that corpus.
  Added twelve mixed/cue samples. Fixed donor plural-lexicon overwrite, overly
  generic one-word query matches, namespace reuse and unresolved source cause IDs.
- Source QA is not blindly renamed. Joined results expose separate world-state
  QA over executed receiving diffs, with event/entity evidence; this is not prose
  reading comprehension. No Luna quality or diversity score is claimed.
- North star: concepts and imported mechanics remain embedded in explicit
  physical carriers; native guards consult persistent receiver state. The
  transfer deliberately admits source motives/props rather than hiding leakage.
- Limits: full prerequisite prefixes and full donor casts, manually weighted
  lexical retrieval, observed local event order, linked mini-stories rather than
  an integrated plot. Coarse donor roles and simplified travel remain approximate.
  Next: minimal sufficient causal closures, reuse of completed prefixes and a
  policy for switching between mechanisms, without bypassing physical guards.

- Final transfer audit: `grammarworlds/runs/joined_transfer_20261107_v3/`.
  245 tests passed; 70 outputs/9,108 annotated tokens verified; all 249 event
  kinds across 58 observed source paths and 759 rejected actor-removal checks.
  Added unique problem-state target inference with a fourfold reuse preference;
  a receiving garden trolley can attract cart mechanics without a supplied
  binding. The analogy is logged and native guards still execute.

### Multi-scale events and timed goal-conditioned transfer — 2026-11-08

- Added an opt-in event-scale bank across all 20 seed worlds: 60 named episodes
  covering all 249 fine-event kinds, plus story goals and derived entity-specific
  chains. Annotated source text remains intact; candidate token attributes
  include memberships, current commitments and duration distributions before
  sampling, including END/silent-event candidates.
- Added a persistent world clock with estimated second/minute/hour/day bands.
  Fine events advance it once; parent durations are descriptive. Native replay
  includes timing and commitment updates. Existing untimed output is preserved.
- Completion follows physical state/native events on actual carriers. Missing
  carriers, deadlines and explicit abandonment are represented. Added a
  receiving-goal graph with named needs and prerequisite relations; capabilities
  require completed episodes on the carrier after prerequisites were met.
- Added classical coarse lookahead and normalized sampling over observed
  episode-ending prefixes from the whole pool. Weights use actual receiving-goal
  progress, source closure, deadline probability and event/import cost. Compatible
  source prefixes can resume on the same entities without replay/reset.
- North-star alignment: goals have physical carriers; imported metadata never
  substitutes for native effects/guards. No runtime model calls or changes to
  the separate storyformer effort.
- All 254 grammarworlds tests pass. New checks cover all-world replay, precommit
  attributes, nonempty silent-event timing, physical completion, deadlines,
  missing carriers, abandonment, pure ranking, distributions, and prefix resume.
  Forty exported source samples all achieve their native story goal; they observe
  231 fine-event kinds (the static bank covers all 249).
- Experiment and implementation notes: `grammarworlds/EVENT_SCALES.md` and
  `grammarworlds/runs/event_scales_20261108/`. This is a small designed goal
  fixture, not a new Luna/literary-quality evaluation.
- Remaining defects: `missing_beginning` for a receiving-wide purpose in prose,
  `weak_turn` between donor episodes, and `no_final_image` proving the combined
  goal. Partial source obligations can remain open at receiving-goal completion.
  Next measurable gate: a shared opening and final image grounded in receiving
  goal state, with no unexplained goal switches across mixed sources. Chains
  still inherit episode completion; concurrent scheduling and richer independent
  causal subplans remain future work.
- Matched four-seed receiver comparison: contextual selection completed all
  three needs on time in 4/4 runs versus 0/4 for uniform feasible-episode
  sampling. Mean needs met: 3.0 versus 0.5; zero-immediate-progress episodes:
  1 versus 11. Both averaged 3.25 selected episodes. Contextual source orders
  differed across all four seeds; one baseline exceeded the one-hour deadline.

### Coarse-outline input probe — 2026-11-08

- Added `grammarworlds/coarse_outline.py`: an ordered list of coarse capability
  events compiles to the existing physical-carrier goal graph. No fine-event
  identifiers, source scenarios, initial props or bindings are supplied. This
  is a typed input adapter, not a new English parser or runtime engine.
- Tried transport/delivery/performance, safe-route/drawing, and adaptation/gift
  with two seeds each against 86 prefixes from 20 worlds. All six met the
  existing capability contracts in order; all 12 generated segments replayed
  and candidate distributions normalized. One cart program resumed for delivery
  with the same entities and zero new imports.
- Raw text and latent selections: `grammarworlds/runs/coarse_outlines_20261108/`.
  Read all six examples. Coherent single-source expansions coexist with an
  unfinished laundry detour, trail-to-library scene switch, and a costume
  adaptation followed by an unrelated biscuit gift. `performance` also currently
  includes contributing a puppet prop rather than necessarily performing.
- Next gate: shared patient/recipient bindings across coarse events, e.g.
  `adapt(object=X) → give(object=X)`, plus an explicit distinction between
  contributing to and completing an action. Existing completion counts are
  semantic-contract checks, not a new literary-quality score. No Luna run.

### Plot-role annotations and attribute inventory — 2026-11-08

- Added `plot_bank.py` and `plot_annotations.py`: authored local narrative
  patterns, partial archetype associations, physical cast/object roles, stakes,
  event functions/stages, and links between actual earlier events. Explicit
  narrative readings cover 191 fine-event kinds; 58 logistics kinds remain
  neutral supporting actions. All 249 kinds across 20 worlds are annotated.
- The nine-category inventory is available, but these sources support only
  partial quest/mystery/comedy associations. Five worlds remain unassigned at
  the archetype level while retaining their local patterns. No source is forced
  into tragedy, rebirth, rags-to-riches, rebellion, overcoming-the-monster or
  voyage-and-return. Narrative links are authored interpretations, explicitly
  separate from native causal dependencies and replayed entity changes.
- Source annotation attaches these fields to intact events/tokens. Optional
  `--plot-annotations` exposes prefix-only context on candidate bundles and END
  tokens. Transferred source arcs rebind roles to receiving entities without
  asserting that their combination is one unified receiving plot. This supports
  the physical-carrier north star; no new runtime physics or plot weights.
- Export: `grammarworlds/runs/plot_annotations_20261108/`: 400 original source
  samples, 46,964 annotated tokens, all 249 observed event kinds; preserved text,
  hashes, original candidate attribute tables and conditional probabilities.
  Twenty fresh live examples preserve baseline prose and final world state.
- All 261 grammarworlds tests pass, including seven new plot tests. Checks cover
  current-prefix evidence, missing/future references, partial programs without
  fictional payoffs, transfer binding, annotation idempotence and replay.
- `grammarworlds/ATTRIBUTE_INVENTORY.md` lists recent actual fields, new plot
  fields, evidence scopes, consumer status, and proposed future fields. Next:
  shared patient/recipient bindings; executable receiving plot stages; setup/
  payoff obligations; character/reader knowledge; narration of causal links and
  ending evidence. Plot annotation alone does not improve story selection or
  prove literary quality; no Luna evaluation was run in this pass.

### Executable receiving plot contracts — 2026-11-09

- Added `plot_execution.py` and `plot_continuation.py`: two reusable receiving
  trajectories, adaptation/giving and learning from a failed approach. Stages
  keep shared physical object/recipient IDs, require executed native effects
  and authored dependency evidence, and open/resolve a setup obligation.
- The sampler previews compatible native suffixes, deduplicates current
  prefixes, and samples normalized weights at each next stage boundary. It
  resumes existing object histories without replaying earlier actions. No
  runtime LLM, new physics, learned weights or appended connective prose.
- Added native-state-backed character knowledge, separate reader exposure,
  and narration requirements for every advancing milestone. A final image can
  show the physical effect on a recipient without naming the object again.
  Current-prefix plot state is available on annotated token candidates;
  lookahead outcomes stay separately scoped as predictions.
- `grammarworlds/runs/plot_execution_20261109_v2/` tests 400 source documents,
  20 worlds and 58 native branches. Eight samples complete their stages with
  shared identities, zero open obligations and zero missing narration. This is
  structural validation, not a literary-quality score. No Luna run.
- All 270 grammarworlds tests pass, including nine new plot regressions. All
  40 sampled stage distributions normalize; source hashes match the final
  experiment manifest. Generated stages replay and re-annotate successfully.
- Read all eight samples: coherent authored reuse dominates (pottery, repair,
  museum); novel cross-source plot composition is not demonstrated. Gift runs
  all use pottery. Remaining prose defects: `missing_character_introduction`
  (repair helper), `implicit_causal_explanation` (museum discovery), repetitive
  sentence forms. The initial audit's one narration false negative is retained
  in `plot_execution_20261109/`; the revised check requires actual recipient
  state change, and a regression rejects protagonist-only ending references.
- Next measurable gates: explicit causal explanation tied to discovery evidence;
  introduction coverage for imported people; partial-program lookahead that
  can close the same object's obligations using multiple source worlds. Expand
  beyond these two contracts only with grounded examples and completion tests.
  General belief/false-belief models and the full archetype inventory remain
  future work. See `PLOT_EXECUTION.md` and the updated attribute inventory.

### Sampled story presentation — 2026-11-10

- Added `story_presentation.py` and enabled it once per assembled plot result:
  weighted titles, traditional/everyday/storyteller/immediate openings, explicit
  closing markers and final-image endings. Incomplete plots get continuation
  wording. Native body prose remains in `raw_story`, and rows/replay/QA are intact.
- Uses the existing annotated-word sampler, with framing roles/styles, grounded
  entity references, initial/final evidence scope and probabilities at every
  token. Separate random streams preserve native story selection. Titles may
  use the final object name; opening location comes from the initial world.
  Presentation stays attached to physical carriers and adds no runtime LLM.
- Read all eight fixed-body samples in
  `grammarworlds/runs/story_presentation_20261110/report.md`. They show five
  distinct sampled titles, traditional/everyday/direct openings, and explicit
  or final-image endings. Five new tests plus the nine existing plot tests pass
  (14 total), including normalized distributions, native replay, unfinished
  and empty plots, boundary non-duplication and initial/final evidence separation.
- This is presentation, not a new storytelling quality result. Framing lexical
  POS is currently `X` except punctuation/END; semantic roles are populated.
  Future additions can include grounded reflective closings and more lexical
  annotation. Do not fabricate permanent lessons, weather or future happiness.

### Reusable beats and ten refinement rounds — 2026-11-13

- Added six beat readings to the full 400-story, twenty-world archive (46,964
  tokens, 4,359 events). Original words, positions, attribute tables and token
  posteriors are preserved. Archived frames and effects replay before export;
  freshly sampling an old seed can choose another branch and is not a valid
  substitute for preserving the original text.
- Optional `beat_budget=2`/`6` adds weighted reactions, inspection, requests,
  commitments/suggestions and detail reminders inside native scenes. Existing
  annotated-word sampling carries both native and added beat semantics. One
  cap persists across joined stages; immediate action remains an alternative.
- Physical actors carry attention/caution changes and dialogue records. Native
  guards remain authoritative. Inspection does not imply discovery; requests
  are uttered, not assumed answered. Six explicit motifs cover pottery, repair
  and museum, requiring visibly narrated setups and current physical evidence.
- Ten real code-and-sample refinements follow the initial implementation in
  `grammarworlds/runs/beats_20261113/REPORT.md`. They fixed wrong object focus,
  repeated intentions, silent setup evidence, tense, live attribute propagation,
  joined rendering, access checks, speech-act interpretation and QA grounding.
  The final audit also exposes native beat readings in live token candidates.
- All 285 grammarworlds tests pass, including ten beat regressions. The final
  broad check covers 40 generations over all twenty worlds, 5,444 normalized
  word/joint distributions, 279 QA pairs and three successful resumed plots.
  The original archive export is `annotated_pool_v2`; the first attempt remains
  as failed-run evidence. Final source manifests were verified.
- Final held-out comparison: 18 samples, mean 1.5 inserted beats, range 0–3.
  Fifteen nearest-baseline pairs are within 10% of word count; three are longer.
  No calibrated quality improvement or Luna score is claimed. Known defects:
  `adjacent_same_speaker`, `overexplicit_callback`, `generic_reaction`. Next
  measurable gates: less redundant dialogue at equal length, broader concrete
  motif annotations, and fuller lexical attributes for added constructions.

### Further beat refinement and visible story framing — 2026-11-15

- Completed a presentation preflight plus ten additional code-and-sample rounds
  in `grammarworlds/runs/beats_20261115/REPORT.md`. Source CLI/reports now show
  titles/openings/closings; raw body text and exact QA/token offsets remain intact.
  Joined plots still receive framing only once. This corrects the missing display
  path rather than claiming a new plot model.
- Beat readings distinguish physical actor from human experiencer and require
  actual authored speaker evidence. Schema v2 preserves each posterior's own
  event interpretation, original attributes and exact probabilities. The full
  400-document pool retains 46,964 tokens and 4,359 native events unchanged.
- Added 10 grounded motifs:16 details across13 worlds. Setups preserve receiving
  carriers across resumed segments; absent earlier text cannot answer local QA.
  Optional reminders are limited to one per source arc. Hidden frame metadata
  cannot introduce an unseen decoy as the object of an inspection.
- Optional beat grammar now supplies POS, clause/action arguments, hypothetical
  scope and evidence metadata. Concrete tool/transfer proposals may depend on an
  earlier authored discovery across logistical events. Within-scene subject
  switches keep names; quoted speech keeps its own action scope.
- Beat QA validates selected decisions, cites the exact added utterance/action
  and earlier evidence, includes spoken tool references, and explicitly maps raw
  evidence into framed text. Requests remain utterances, not assumed answers.
- Archive export replays recorded choices and historical detail ledgers rather
  than resampling today's policy. It verifies full narrative snapshots when
  available; the old unexpanded 400-document pool supports physical replay only.
- Final broad audit: 80 samples across 20 worlds, past/present, budgets 2/6; three
  joined plots (16 resumed rows); 11,307 body distributions,1,410 framing steps,
  and 616 grounded QA pairs checked. Full test result is in the campaign's
  `tests.log`. A second 40-sample review and 20-case reading notes retain defects.
- Mean selected beats in the 80 samples: 1.075, range 0–3. Higher caps do not force
  insertions. No Luna run or calibrated quality improvement is claimed. The
  joined plots still reuse one source arc each; general cross-source storytelling
  is not demonstrated.
- Remaining controlled defects: `generic_reaction`, `overexplicit_callback`,
  `cross_scene_pronoun`, `weak_title_relevance`, `implicit_causal_explanation`,
  `weak_response_focus`, `unanswered_request`. A grounded callback can still be
  redundant; an inspection of the unripe pear may be a weak response to a bending
  branch. These are qualitative findings, not structural validation failures.
- Next measurable gates: narrator-state tracking across event boundaries;
  semantic repetition penalties on candidate probabilities; request/response
  and promise/fulfillment links; decision alternatives with grounded cost and
  consequence. Compare information gained at matched length, allowing zero
  added beats. Keep native physical guards and carrier state authoritative.

### Authored storytelling prototypes — 2026-11-16

- Added opt-in `edition='crafted'` content for pottery/music/greenhouse, three
  meaningful branches each. Physical state, concept magnitudes, requests,
  conditions, costs and final images run through the existing classical sampler.
  Default twenty-world content is preserved. See `grammarworlds/STORYCRAFT.md`
  and `grammarworlds/runs/storycraft_20261116/REPORT.md`.
- Added prefix-only candidate narrative/speech-act attributes and guarded
  obligation closure. Fragment metadata is explicitly coarse; unknown POS is X.
  No runtime model, general English parser or learned plot generator was added.
- Reviewed actual prose and QA across all branches, corrected unearned helper
  availability, unsupported remedies, instant damage and citations of promises
  instead of fulfilled actions. Evidence-only claims now support fuller answers
  without forcing near-duplicate questions into the visible QA set.
- Development review: 16 revised preferences / 2 ties in 18 related pairs, with
  +124% total words and known conditions. Not a matched-length or Luna result.
  A separate sixty-story sample reached all nine branches; only 2–4% of token
  steps had multiple word options. Stronger content currently costs authoring
  and length; it has not solved autonomous story composition.
- Validation: broad 364-test pass, then ten prototype checks and final targeted
  suites (logs in campaign). Physical counterfactuals, distribution normalization,
  replay, prefix-only annotations and actual-action QA evidence are covered.
- Remaining controlled defects: `event_log_prose`, `repeated_subject`,
  `coarse_fragment_annotation`, `low_choice_density`, `fixed_branch_order`.
  Next gate: reusable decision structures in a less authored receiving world;
  matched-length prose review; more grounded candidate realizations without
  weakening cost, permission, resource or payoff constraints. Do not claim
  generalized cross-world transfer from these three content prototypes.

### Executable decision beats — 2026-11-19

- Added a shared opt-in policy to all three crafted worlds, with three appraisal
  alternatives each. Appraisals follow visible evidence, update carrier-bound
  priorities and change later event probabilities without eliminating valid
  alternatives. Hard physical guards stay authoritative.
- Requests/refusals/promises now have selected utterance records; subsequent
  actions can require those records. Answers and fulfilled promises link to
  earlier utterances. Observed costs are verified against executed carrier state.
- Payoffs require earlier visible detail setups and a changed meaning supported
  by physical state. Reader-known reminders are probabilistically compressed;
  new explanations remain mandatory. Sample review removed an overcommitted
  deadline appraisal and repeated waiting/risk explanations in greenhouse.
- Full broad pass: 374 tests at the first integration checkpoint; subsequent
  targeted suites cover the final implementation, export and semantic changes.
  Exact logs and probability/compression samples live in
  `grammarworlds/runs/decision_beats_20261119/`.
- Candidate annotations and observed event exports retain distinct scopes.
  Source-memory export replays narration policy, and includes actual appraisal,
  dialogue and payoff dependencies on intact story text.
- Remaining limits: `authored_appraisal`, `coarse_fragment_annotation`,
  `fixed_branch_order`, `repeated_subject`, `event_log_prose`. The shared mechanism
  is reusable but only three worlds currently have bindings; no general belief
  inference or twenty-world transfer has been demonstrated. Compression saves
  a few words; appraisals can still increase total length. Next measurable gate:
  apply the shared contracts to a fourth world and review equally concise prose
  without introducing new policy code.
