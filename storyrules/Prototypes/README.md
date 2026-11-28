# Proto-character catalog

[The v4 catalog](catalog.json) contains 1,040 slots. Indices 0–1023 keep their v1 identities. Indices 1024–1028 add Slytherin, Gryffindor, Hufflepuff, Ravenclaw and Harry James Potter-Evans-Verres, in that order. Slot 1029 adds Richard Feynman. Slots 1030–1039 add Cinderella, Gretel, Peter Rabbit, Mrs. Tiggy-winkle, Beatrix Potter, Mary Anning, George Washington Carver, Julia Child, Louis Armstrong and Ella Fitzgerald. The houses are collective identities. Harry comes from *Harry Potter and the Methods of Rationality*. Their component mixtures are editorial mappings. The separate Storyformers annotation vocabulary still contains 1,024 features. [House guide](https://www.harrypotter.com/features/hogwarts-house-meanings) · [HPMOR, chapter 2](https://hpmor.com/chapter/2)

| Collection | Entries | Coverage |
|---|---:|---|
| Sample stories | 90 | 87 story-local figures and parts from the 20 reviewed originals, plus Ada, Ben and the interpreter role from the pilot. Story/entity locators disambiguate recurring names. |
| Literature | 182 | A work and episode for each interpretation. |
| Greek mythology | 164 | Conventional English forms of Greek names, with variant spellings where recorded. Heracles, for example, also has Herakles and Hercules as lookup aliases. The named witness identifies the version. |
| Biblical narratives | 162 | 30 books. The English names, passage locators and attributed excerpts follow the King James Version. Qualifiers distinguish people who share a name. |
| Political figures | 124 | Episodes of public action spanning ancient and modern settings. |
| Artists, scientists, writers, pilots, racers and other practitioners | 178 | Includes naturalists, musicians, an author-illustrator and a cook who taught a public audience. Additional domains can describe work across professions. |
| Reusable components | 140 | Behavioral and relational roles that can be combined across collections. |

Every role has at least two original sayings, including an unconditional question and statement. There are 2,137 authored sayings and 165 attributed excerpts. The excerpts cover 160 profiles. Feynman’s excerpt comes from [the opening chapter of his lectures](https://www.feynmanlectures.caltech.edu/I_01.html).

Six collections were assembled independently and then cut to size across works, episodes, political settings and professions. The selection retains the full sample-story collection. Some local figures are identified by a description, a part in a performance, or an animal's name. Political and professional entries describe a particular public episode. A work's publication year, an award year and a person's age can refer to different events.

## Reading a profile

| Field | Meaning |
|---|---|
| `id`, `index`, `collection`, `name`, `aliases` | Identity, edition slot, primary collection and lookup names. An alias can resolve to several identities. |
| `origin`, `domains` | Work, tradition, public setting or professional context. |
| `year`, `yearKind` | A nullable year together with its interpretation, such as publication, start of serialization, dated action, or award. Undatable mythic origins remain null. |
| `age`, `gender` | Nullable source-context descriptors. Age can be an exact value for the scene or milestone, or a textual life stage. An empty field means the catalog supplies no value. |
| `memes`, `roleFacets` | Short, episode-specific readings of behavior and the more detailed role labels proposed during collection. The ID-bearing mixture provides the shared vocabulary. |
| `activationCue` | The situation that makes a reusable role relevant. For a named profile, the cited episode supplies the context. |
| `mixture` | References to other entries. Each member has an ID, relation and positive integer parts. Scoped references also give the relevant telling and behavioral channels. |
| `evidence`, `sources`, `locator` | An account of the exhibited action, a list of URLs or repository-relative paths, and a passage, work, event or local entity locator. |
| `quotes` | A role’s reusable repertoire. An authored line has `kind: authored`, source `Storyrules`, and a stable role-local locator. A sourced excerpt has its original source and passage locator. The reader treats omitted `kind` as `attributed` for earlier catalog entries. |

### Authoring a dialogue move

An entry with just wording and provenance is immediately available. In an authored entry, optional `cues` and `requiresAny` list two groups of whole words. Each populated group must match the supplied scene. Use `signal` to name the move made by the line and `replyTo` to require a matching move from the preceding speaker. This lets the same opener invite different answers from different roles. Ariadne offers the thread to either Odysseus or Penelope. One worries about disobeying his own order. The other thinks about undoing a day's weaving. An optional `expression` gives a shortcode such as `:wink:`. Keep authored quips separate from quotations with a historical source.

### Component vocabulary

A component entry defines an observable situation and the response that characterizes the role. For example, a **lender** entrusts an item under terms of return. A **giver** transfers it to a recipient. The difference matters when a later passage describes someone giving away an object they borrowed. Component entries are authored definitions and terminate the mixture graph.

A named profile's `component` edges are editorial interpretations. Version 1 assigns one part to each selected member. For a normalized vector, first choose the desired relation and applicable telling, then divide each member's parts by the sum for that selection. The catalog does not estimate psychological percentages or historical influence.

A `portrays` edge records an evidenced enactment of a named part. In Puppets, Lila operates Mouse in both tellings and voices Mouse in the original. Nia voices the Moon in both and voices Mouse in the alternate. A `candidate_motive` edge records a supported inference. Tessa’s gift can be read as returning a kindness in Bakery's original telling. The memory withdrawal removes that evidence. The [Lean annotation reader](../Annotation/) determines when such a role or motive becomes available from the text. The [character mixture projection](../Annotation/Mixture.lean) uses direct component weights as a cast baseline. It records additional support from unfolding events at the corresponding prototype indices.

## Using the catalog

Run from `storyrules/` after `lake build`.

```sh
lake env lean --run Main.lean prototypes find Hercules
lake env lean --run Main.lean prototypes show greek.heracles
lake env lean --run Main.lean prototypes show sample.interpreter.ben
lake env lean --run Main.lean prototypes users sample.02-puppets.e15
lake env lean --run Main.lean annotate at 02_puppets alternate delegatedVoice
lake env lean --run Main.lean prototypes check
```

`find` searches names, aliases and IDs. `users` lists incoming mixture edges. A returned profile's `bindings` identify the telling and channel for each portrayal. The annotation output includes `catalogId` on the role instances and active role projections. [Registry.lean](Registry.lean) checks the edition size, slot order, ID uniqueness, quote provenance, positive parts, scoped portrayals, and that every mixture reference resolves without cycles. The project-wide `check` also resolves the pilot bindings against the catalog.

The source trail permits further review. Structural checks can establish that an entry cites a source and its mixture resolves. Assessing whether a different episode would support a different mixture is an editorial question.
