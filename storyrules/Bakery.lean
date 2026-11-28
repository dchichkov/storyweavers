import Rules.Corpus

namespace StoryRules.Bakery
open Lean StoryRules.Corpus

def sourceId := "01_bakery"
def original : Variant := ⟨"Hobb", false⟩

/-- These six particular occurrences overlay existing event IDs. The actor and
    counterpart of shareGift are the members of the source's group (e65).
    Reported repair stays reported. The icing, cake and kite are actual carriers. -/
def frames : List Occurrence := [
  ⟨.recallHelp, "ev6", 121, "e3", "e1", "e10", "s4", "reported"⟩,
  ⟨.inscribe, "ev18", 277, "e2", "e3", "e18", "s0", "asserted"⟩,
  ⟨.damage, "ev56", 787, none, none, "e19", "s0", "asserted"⟩,
  ⟨.offerGift, "ev80", 1063, "e1", "e3", "e7", "s16", "reported"⟩,
  ⟨.notice, "ev104", 1409, "e3", "e1", "e19", "s44", "reported"⟩,
  ⟨.shareGift, "ev129", 1739, "e1", "e3", "e7", "s0", "asserted"⟩
]

structure SpanEdit where
  first : Nat
  stop : Nat
  expected : String
  edit : OnWithdrawal

/-- Half-open source-token intervals. The leading quote and paragraph breaks
    that still introduce the surviving dialogue belong to the retained text. -/
def withdrawals : List SpanEdit := [
  ⟨119, 150, "He mended my kite last spring,” said Tessa. “While he was fixing it, ", .remove⟩,
  ⟨150, 151, "he", .replace "He"⟩,
  ⟨1135, 1146, " When you fixed my kite.", .remove⟩,
  ⟨1201, 1258, " “I remember that kite. It had a tail made of old socks.”\n\n“They were good socks,” said Tessa.\n\n“They were very colorful socks.”", .remove⟩
]

def surface (r : SourceToken) : Surface :=
  match r.entity_id, r.token with
  | some "e3", "Hobb" => .surname
  | some "e3", "HOBB" => .uppercaseSurname
  | some "e3", "Hobb’s" => .possessiveSurname
  | some "e19", "B" => .inscriptionLetter
  | _, _ => .literal

/-- The public entry point accepts reviewed replacements only. In particular,
    this prototype makes no phonological or cultural claim about arbitrary names. -/
def names : List NameEntry := [
  ⟨"Hobb", some "ob", none⟩, ⟨"Webb", some "eb", none⟩, ⟨"Reed", some "eed", none⟩]

-- This birthday story exposes the surname through the written icing.
-- The final letter is recomputed; no rhyme/initial/name-meaning use was marked.
def protectedUses : List ProtectedUse := []

structure Fixture where
  cells : Array Cell
  originalText : String

def decode (text lines : String) (events entities : Json) : Except String Fixture := do
  let rows ← readRows text lines
  for f in frames do
    let some r := rows[f.anchor]? | throw s!"missing anchor {f.anchor}"
    let event ← events.getObjVal? f.eventId
    let trigger ← event.getObjValAs? Nat "trigger"
    let scope ← event.getObjValAs? String "scope_id"
    let status ← event.getObjValAs? String "factuality"
    require (r.event_id == some f.eventId && r.word_index == some trigger &&
      r.scope_id == some f.scope && scope == f.scope && status == f.factuality)
      s!"event, scope or evidential status drift at {f.eventId}"
    for id in (f.actor.toList ++ f.counterpart.toList ++ [f.object]) do
      let _ ← entities.getObjVal? id
  let mut previousStop := 0
  for e in withdrawals do
    require (previousStop ≤ e.first && e.first < e.stop && e.stop ≤ rows.size)
      "invalid or overlapping withdrawal spans"
    let observed := String.join ((rows.extract e.first e.stop).toList.map (·.token))
    require (observed == e.expected) s!"withdrawal text drift at {e.first}"
    previousStop := e.stop
  let cells := rows.map fun r =>
    let edit := withdrawals.find? fun e => e.first ≤ r.index && r.index < e.stop
    (⟨r, surface r, (edit.map (·.edit)).getD .keep⟩ : Cell)
  require ((cells.filter (fun c => c.form == .uppercaseSurname)).size == 1 &&
           (cells.filter (fun c => c.form == .inscriptionLetter)).size == 2)
    "inscription or literal decoration evidence drift"
  return ⟨cells, text⟩

def load : IO Fixture := do
  let folder := sourceRoot / "annotations" / sourceId
  let text ← IO.FS.readFile (sourceRoot / "inputs" / sourceId / "story.txt")
  let lines ← IO.FS.readFile (folder / "annotations.jsonl")
  let events ← liftResult (Json.parse (← IO.FS.readFile (folder / "events.json")))
  let entities ← liftResult (Json.parse (← IO.FS.readFile (folder / "entities.json")))
  liftResult (decode text lines events entities)

def realize (data : Fixture) (v : Variant) : Realization := Id.run do
  let mut chunks := #[]
  let mut changes := #[]
  let mut pos := 0
  for c in data.cells do
    let s := render v c
    let stop := pos + s.length
    if s != c.source.token then
      changes := changes.push ⟨c.source.index, c.source.start, c.source.end,
        pos, stop, c.source.token, s⟩
    chunks := chunks.push s
    pos := stop
  return ⟨String.join chunks.toList, changes⟩

/-- QA is about evidence in this telling. Withdrawing a report does not assert
    that the repair never happened. Negative support is scoped to reviewed frames. -/
def questions (data : Fixture) (v : Variant) : List Answer := Id.run do
  let trace := activeTrace data.cells frames v
  let witness := reciprocity? trace
  let inscription := data.cells.toList.filter (fun c => c.form == .uppercaseSurname)
  let letters := data.cells.toList.filter (fun c => c.form == .inscriptionLetter)
  let word := (inscription.map (render v)).headD ""
  return [
    ⟨"Whose surname did Mrs. Pike write on the cake?",
     "She wrote Mr. " ++ v.surname ++ "’s surname on the cake.",
     inscription.map (·.source.index)⟩,
    ⟨"Which icing letter became a blue squiggle?",
     "It was the final " ++ finalLetter word ++ " in " ++ word ++ ".",
     (inscription ++ letters).map (·.source.index)⟩,
    ⟨"Does this telling give a past favor as a reason to read the cake as a return of kindness?",
     if witness.isSome then "Yes. Tessa recalls that Mr. " ++ v.surname ++
       " repaired her kite. She wants him to have the cake, and the two share it."
     else "The story gives no earlier favor to support that reading. Tessa still wants Mr. " ++
       v.surname ++ " to have the cake, and the two share it.",
     ((witness.map Reading.witnesses).getD (trace.filter fun f => f.kind == .offerGift || f.kind == .shareGift)).map Occurrence.anchor⟩]

/-- Check the visible prose independently of the slot annotations. This narrow
    reader recognizes three literal constructions in the original bakery prose. -/
def icingScore (text : String) : Nat := Id.run do
  let [_, tail] := text.splitOn "HAPPY BIRTHDAY, MR. " | return 0
  let name :: _ :: _ := tail.splitOn " across the top." | return 0
  if !(names.any fun n => n.spelling.toUpper == name) then return 0
  let glyph := finalLetter name
  let declarations := ["the final " ++ glyph ++ " leaned",
                        "the last " ++ glyph ++ " had become"]
  return (declarations.filter fun d => (text.splitOn d).length == 2).length

def icingChecks (text : String) : Bool := icingScore text == 2

def exportVariant (data : Fixture) (v : Variant) : Except String Json := do
  let some entry := names.find? (fun n => n.spelling == v.surname)
    | throw "surname outside the reviewed vocabulary"
  let some sourceName := names.find? (fun n => n.spelling == original.surname)
    | throw "missing source name"
  require (permitsRename protectedUses sourceName entry) "protected name use would change"
  let result := realize data v
  require (icingChecks result.text) "rendered inscription and dependent letters disagree"
  let trace := activeTrace data.cells frames v
  let witness := reciprocity? trace
  let memeplexes : List Json := match witness with
    | none => ([] : List Json)
    | some (w : Reading) => [Json.mkObj [("reading", toJson "return of remembered kindness"),
        ("basis", toJson "interpretation with textual evidence"),
        ("memoryCarrier", toJson w.help.counterpart), ("giftCarrier", toJson w.gift.object),
        ("beneficiary", toJson w.gift.counterpart), ("componentEvents", toJson (w.witnesses.map Occurrence.eventId))]]
  return Json.mkObj [
    ("memeplexes", toJson memeplexes), ("schema", toJson "storyrules-overlay-v1"), ("source", toJson sourceId),
    ("surname", toJson v.surname), ("withdrewRepairEvidence", toJson v.withdraw),
    ("text", toJson result.text), ("changes", toJson result.changes),
    ("checks", Json.mkObj [("icingReferencesSatisfied", toJson (icingScore result.text)),
      ("icingReferencesExpected", toJson (2 : Nat))]),
    ("kernelOccurrences", toJson trace), ("manifestations", toJson (trace.filterMap manifestation)),
    ("qa", toJson (questions data v))]

end StoryRules.Bakery
