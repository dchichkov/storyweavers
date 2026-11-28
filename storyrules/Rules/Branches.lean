import Rules.Corpus
import Rules.Payoff

namespace StoryRules.Branches
open Lean StoryRules.Corpus

/-- Anchors point into the original lossless stream, not whitespace-delimited words. -/
structure Anchor where
  event : String
  index : Nat
  scope : String
  factuality : String
  surface : String
  label : String
  deriving FromJson, ToJson

structure Pack where
  id : String
  relation : Payoff.Relation
  sourceValue : String
  alternateValue : String
  person : String
  original : String
  replacement : String
  carrier : String
  carrierDisplay : String
  carrierLabel : String
  setup : Anchor
  turn : Anchor
  payoff : Anchor
  first : Nat
  stop : Nat
  before : String
  after : String
  reading : String
  originalReading : String
  alternateReading : String
  turnQuestion : String
  turnAnswer : String
  turnEffect : String
  question : String
  originalAnswer : String
  alternateAnswer : String
  originalCue : String
  alternateCue : String
  deriving FromJson

def ids := ["02_puppets", "03_greenhouse", "04_seaside", "05_library", "06_snow",
            "07_picnic", "08_music", "09_market", "10_camp"]

def witnessIds (p : Pack) (alternate : Bool) :=
  [p.setup.event, p.turn.event, if alternate then p.id ++ "/alternate" else p.payoff.event]

theorem branch_keeps_antecedents (p : Pack) (b : Bool) :
    (witnessIds p b).take 2 = [p.setup.event, p.turn.event] := rfl

def fill (name s : String) := s.replace "{name}" name

structure Loaded where
  pack : Pack
  source : String
  rows : Array SourceToken

def load (id : String) : IO Loaded := do
  unless ids.contains id do throw (IO.userError s!"unknown story {id}")
  let p ← liftResult (fromJson? (α := Pack) (← liftResult (Json.parse
    (← IO.FS.readFile (System.FilePath.mk "Packs" / (id ++ ".json"))))))
  let dir := sourceRoot / "annotations" / id
  let text ← IO.FS.readFile (sourceRoot / "inputs" / id / "story.txt")
  let rows ← liftResult (readRows text (← IO.FS.readFile (dir / "annotations.jsonl")))
  let events ← liftResult (Json.parse (← IO.FS.readFile (dir / "events.json")))
  let entities ← liftResult (Json.parse (← IO.FS.readFile (dir / "entities.json")))
  liftResult do
    require (id == p.id && p.setup.index < p.turn.index && p.turn.index < p.first &&
      p.first ≤ p.payoff.index && p.payoff.index < p.stop && p.stop ≤ rows.size)
      "unordered or ungrounded branch"
    for a in [p.setup,p.turn,p.payoff] do
      let r := rows[a.index]!
      let e ← events.getObjVal? a.event
      let trigger ← e.getObjValAs? Nat "trigger"
      let scope ← e.getObjValAs? String "scope_id"
      let factuality ← e.getObjValAs? String "factuality"
      require (r.word_index == some trigger && r.token == a.surface &&
        scope == a.scope && factuality == a.factuality && (← e.getObjValAs? String "event") == a.label) s!"anchor drift: {a.event}"
    for (eid, label) in [(p.person,p.original),(p.carrier,p.carrierLabel)] do
      let entity ← entities.getObjVal? eid
      require ((← entity.getObjValAs? String "name") == label) s!"entity drift: {eid}"
    require (String.join ((rows.extract p.first p.stop).toList.map (·.token)) == p.before)
      "branch no longer matches source"
    require (!p.original.isEmpty && !p.replacement.isEmpty && p.original != p.replacement &&
      (text.splitOn p.replacement).length == 1) "ambiguous replacement name"
    for r in rows do
      if r.token == p.original || r.token == p.original ++ "’s" then
        require (r.entity_id == some p.person) s!"unresolved name at {r.index}"
    return ⟨p,text,rows⟩

def nameSurface (p : Pack) (name : String) (r : SourceToken) : String :=
  if r.entity_id != some p.person then r.token
  else if r.token == p.original then name
  else if r.token == p.original ++ "’s" then name ++ "’s"
  else r.token

theorem other_entity_untouched (p : Pack) (name : String) (r : SourceToken)
    (h : r.entity_id ≠ some p.person) : nameSurface p name r = r.token := by
  simp [nameSurface, h]

structure Output where
  text : String
  changes : Array Change
  branchStart : Nat
  branchEnd : Nat

def renderStory (d : Loaded) (name : String) (alt : Bool) : Output := Id.run do
  let p := d.pack
  let mut chunks := #[]
  let mut edits := #[]
  let mut pos := 0
  let mut lo := 0
  let mut hi := 0
  for r in d.rows do
    if r.index == p.first then lo := pos
    if !(alt && p.first < r.index && r.index < p.stop) then
      let splice := alt && r.index == p.first
      let before := if splice then p.before else r.token
      let after := if splice then fill name p.after else nameSurface p name r
      if before != after then
        edits := edits.push ⟨r.index,r.start,r.start + before.length,pos,pos + after.length,before,after⟩
      pos := pos + after.length
      chunks := chunks.push after
    if r.index + 1 == p.stop then hi := pos
  return ⟨String.join chunks.toList, edits, lo, hi⟩

def run (d : Loaded) (name : String) (alt : Bool) : Except String Json := do
  let p := d.pack
  require ([p.original,p.replacement].contains name) "name outside reviewed vocabulary"
  let out := renderStory d name alt
  require ((← replayEdits d.source out.changes) == out.text) "patch replay mismatch"
  let slice := String.mk ((out.text.toList.drop out.branchStart).take (out.branchEnd-out.branchStart))
  let cue := fill name (if alt then p.alternateCue else p.originalCue)
  let obsolete := fill name (if alt then p.originalCue else p.alternateCue)
  require ((slice.splitOn cue).length == 2 && (slice.splitOn obsolete).length == 1)
    "competing or missing payoff evidence"
  require (p.sourceValue != p.alternateValue) "semantic edit has no effect"
  let slot : Payoff.Slot := ⟨p.carrier,p.relation⟩
  let edit : Payoff.Edit := ⟨slot,p.sourceValue,p.alternateValue⟩
  let initial := Payoff.write (fun _ => none) slot p.sourceValue
  let some state := (if alt then Payoff.apply? initial edit else some initial)
    | throw "source state does not license edit"
  let some value := state slot | throw "unknown payoff"
  let answer := fill name (if value == p.sourceValue then p.originalAnswer else p.alternateAnswer)
  let branchEvidence := Json.mkObj [("outputStart",toJson out.branchStart),
    ("outputEnd",toJson out.branchEnd),("quote",toJson cue)]
  let path := witnessIds p alt
  let branch := Json.mkObj [("event",toJson path.getLast!),("provenance",
    toJson (if alt then "authored alternative" else "original annotation")),
    ("slot",toJson slot),("sourceValue",toJson p.sourceValue),("value",toJson value),("effect",toJson answer),("evidence",branchEvidence)]
  return Json.mkObj [("schema",toJson "storyrules-branch-v1"),("source",toJson p.id),
    ("text",toJson out.text),("changes",toJson out.changes),("person",toJson p.person),
    ("name",toJson name),("alternate",toJson alt),
    ("kernels",Json.mkObj [("setup",toJson p.setup),("turn",toJson p.turn),("payoff",branch)]),
    ("memeplex",Json.mkObj [("theme",toJson (fill name p.reading)),("reading",toJson (fill name (if value == p.sourceValue then p.originalReading else p.alternateReading))),("basis",toJson "reviewed interpretation of this outcome"),("carrier",toJson p.carrier),
      ("carrierLabel",toJson (fill name p.carrierDisplay)),("events",toJson path),
      ("turnEffect",toJson (fill name p.turnEffect)),("manifestation",toJson answer)]),
    ("qa",toJson [Json.mkObj [("question",toJson (fill name p.question)),("answer",toJson answer),
      ("evidence",branchEvidence)], Json.mkObj [("question",toJson (fill name p.turnQuestion)),
      ("answer",toJson (fill name p.turnAnswer)),("sourceToken",toJson p.turn.index),
      ("event",toJson p.turn.event)]])]

end StoryRules.Branches
