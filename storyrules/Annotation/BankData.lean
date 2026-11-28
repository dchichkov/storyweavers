import Annotation.Inner

namespace StoryRules.Annotation.Bank
open Lean Corpus

structure Interval where
  carrier : String
  slot : String
  on : String
  off : Option String
  deriving FromJson, Inhabited

private def readJson (path : System.FilePath) : IO Json := do
  liftResult (Json.parse (← IO.FS.readFile path))

def storyIds : IO (Array String) := do
  let manifest ← readJson (sourceRoot / "manifest.json")
  let rows ← liftResult (manifest.getObjValAs? (Array Json) "stories")
  rows.mapM fun r => liftResult (r.getObjValAs? String "id")

structure Reviewed where
  pilot : Pilot
  context : MixtureContext
  steps : List Step
  count : Nat
  mind : Inner.Trace

private def tag (i : Nat) (start : Bool) := s!"bank.{i}.{if start then "on" else "off"}"

private def makeCue (row : Interval) (i : Nat) (phrase : String) (start : Bool) : Cue :=
  ⟨tag i start,phrase,row.carrier,.enact row.slot start,"narrative"⟩

def singleEnd (steps : List Step) (id : String) : Except String Nat :=
  match steps.filter (·.cue.id == id) with
  | [s] => pure s.cue.stop
  | hits => throw s!"expected one source anchor for {id}, found {hits.length}"

private def checkRanges (rows : Array Interval) (steps : List Step) (length : Nat) : Except String Unit := do
  let mut ranges : Std.HashMap (String × String) (List (Nat × Nat)) := ∅
  for i in [:rows.size] do
    let r := rows[i]!
    let start ← singleEnd steps (tag i true)
    let stop ← if r.off.isSome then singleEnd steps (tag i false) else pure (length + 1)
    require (start < stop) s!"empty or reversed interval {i}"
    let key := (r.carrier,r.slot)
    let prev := (ranges.get? key).getD []
    require (prev.all fun (a,b) => b ≤ start || stop ≤ a) s!"overlap for {r.carrier}/{r.slot}"
    ranges := ranges.insert key ((start,stop)::prev)

def load (basis : MixtureBasis) (id : String) (houses : Bool := false) : IO Reviewed := do
  unless (← storyIds).contains id do throw (IO.userError s!"unknown bank story {id}")
  let input := sourceRoot / "inputs" / id
  let p ← if ["01_bakery","02_puppets"].contains id then loadPilot id "original" else do
    let text ← IO.FS.readFile (input / "story.txt")
    let tokens ← liftResult (fromJson? (α := Array SourceToken) (← readJson (input / "tokens.json")))
    let mut pos := 0
    for i in [:tokens.size] do
      let t := tokens[i]!
      unless t.index == i && t.start == pos && t.end == pos+t.token.length do
        throw (IO.userError s!"{id}: token alignment at {i}")
      pos := t.end
    unless String.join (tokens.toList.map (·.token)) == text do throw (IO.userError s!"{id}: source mismatch")
    pure (⟨id,"original",text,[],[],tokens,#[]⟩ : Pilot)
  let declared ← liftResult (prepareMixture basis id p.roles)
  let entities ← readJson (sourceRoot / "annotations" / id / "entities.json")
  let mut expected := declared.profileIds.keys
  for (carrier, entry) in (← liftResult entities.getObj?).toList do
    if (← liftResult (entry.getObjValAs? String "type")) == "person" && !expected.contains carrier then
      expected := carrier :: expected
  unless expected.length == declared.backgrounds.size && expected.all declared.initial.contains do
    throw (IO.userError s!"{id}: background coverage disagrees with source cast")
  let ctx := declared
  let rows ← liftResult (fromJson? (α := Array Interval)
    (← readJson (System.FilePath.mk "Annotation/Bank" / (id ++ ".json"))))
  if rows.isEmpty then throw (IO.userError s!"{id}: empty mixture annotations")
  let mut opens := #[]
  let mut closes := #[]
  let namedParts := ctx.profileIds.toList.map Prod.snd
  for i in [:rows.size] do
    let r := rows[i]!
    unless ctx.initial.contains r.carrier && basis.slots.contains r.slot &&
      (r.slot.startsWith "component." || namedParts.contains r.slot) do
      throw (IO.userError s!"{id}: unknown carrier or slot at interval {i}")
    unless !r.on.trim.isEmpty && r.off.all (fun s => !s.trim.isEmpty) do
      throw (IO.userError s!"{id}: empty anchor at interval {i}")
    opens := opens.push (makeCue r i r.on true)
    if let some phrase := r.off then closes := closes.push (makeCue r i phrase false)
  -- At a shared boundary expire the old support before installing the new one.
  let pilot := { p with cues := p.cues ++ closes.toList ++ opens.toList }
  let steps := scan pilot.cues p.text
  if let .error msg := checkRanges rows steps p.text.length then throw (IO.userError s!"{id}: {msg}")
  if houses then
    let (seeded,steps,mind) ← Inner.houseReading ctx pilot steps
    return ⟨{pilot with variant := "houses"},seeded,steps,rows.size,mind⟩
  let (steps,mind) ← Inner.load ctx pilot steps
  return ⟨pilot,ctx,steps,rows.size,mind⟩

private def checkOne (r : Reviewed) : IO Unit := do
  let p := r.pilot
  for step in r.steps do
    for d in step.changes do
      if let .enactedComponent id := d.key.feature then
        let mix := characterMixes r.context p (causal step.cue.stop r.steps)
        let slot := (mix.find? (·.carrier == d.key.subject)).bind (fun c => c.active.find? (·.id == id))
        let sources := slot.toList.flatMap (·.support)
        let current := sources.filter (·.key == d.key)
        if d.value.isSome then
          unless current.any (fun f => f.evidence == [step.cue]) do
            throw (IO.userError s!"{p.story}: missing activation at {step.cue.id}")
          let before := lookup (causal (step.cue.stop-1) r.steps) d.key
          if before.any (fun f => f.evidence.contains step.cue) then
            throw (IO.userError s!"{p.story}: premature evidence")
        else
          -- Adjacent episodes may reopen the same slot at this exact boundary.
          unless current.all (fun f => f.evidence.all (·.stop == step.cue.stop)) do
            throw (IO.userError s!"{p.story}: expired support at {step.cue.id}")
        let prior := ((r.context.initial.get? d.key.subject).bind
          (fun slots => (r.context.basis.slots.get? id).bind slots.get?)).map (·.baseline)
        unless (slot.map (·.value)).getD 0 == prior.getD 0 +
            (if sources.any (·.key.context == "narrative") then 1 else 0) +
            (if sources.any (·.key.feature == .innerFocus) then 1 else 0) do
          throw (IO.userError s!"{p.story}: wrong mixture weight at {step.cue.id}")

def check : IO Unit := do
  let basis ← loadMixtureBasis
  let ids ← storyIds
  let mut total := 0
  let mut displays := 0
  let mut exchanges := 0
  for id in ids do
    let r ← load basis id
    checkOne r
    unless r.mind.displayReviewed && r.mind.dialogueReviewed == Inner.reviewedStories.contains id do
      throw (IO.userError s!"{id}: mental annotation coverage mismatch")
    for e in r.mind.events do
      if e.kind == "dialogue" then exchanges := exchanges + 1
      if e.kind == "display" then
        if e.expression.isSome then displays := displays + 1
        let atEnd := lookup (causal e.commit.stop r.steps) ⟨e.carrier,.emoticon,"observedDisplay"⟩
        unless atEnd.map (·.value) == e.expression do throw (IO.userError s!"{id}: invalid display {e.id}")
    total := total + r.count
  IO.println s!"Mixture bank: {ids.size} reviewed originals, {total} validated activation intervals, {displays} observed expression cues, {exchanges} modeled exchanges."

end StoryRules.Annotation.Bank
