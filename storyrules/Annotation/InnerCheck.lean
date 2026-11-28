import Annotation.Bank

namespace StoryRules.Annotation.Inner
open Corpus

private def expect (b : Bool) (msg : String) : IO Unit :=
  unless b do throw (IO.userError ("inner dialogue: " ++ msg))

private def atPoint (r : Bank.Reviewed) (t : Nat) (carrier : String) (feat : Feature) (channel : String) :=
  (lookup (causal t r.steps) ⟨carrier,feat,channel⟩).map (·.value)

private def castAt (r : Bank.Reviewed) (t : Nat) (carrier : String) : IO CharacterMix := do
  let mix := characterMixes r.context r.pilot (causal t r.steps)
  let some c := mix.find? (·.carrier == carrier) | throw (IO.userError s!"missing carrier {carrier}")
  return c

private def checkEvents (r : Bank.Reviewed) : IO Unit := do
  let world := scan r.pilot.cues r.pilot.text
  for e in r.mind.events do
    let token := r.pilot.sourceRows[e.tokenIndex]!
    expect (token.start == e.commit.start && token.end == e.commit.stop) "token offsets"
    let channel := if e.kind == "display" then "observedDisplay" else "modeledMind"
    let after := causal token.end r.steps
    expect (atPoint r token.end e.carrier .emoticon channel == e.expression) s!"emoticon at {e.id}"
    if e.kind == "display" then continue
    expect (!token.token.isEmpty && token.token.toList.all Char.isWhitespace && token.start == e.source.stop)
      s!"{e.id} must use immediately following whitespace"
    expect (!(causal (token.end-1) r.steps).any (fun f => f.evidence.contains e.commit)) "early decision"
    expect (atPoint r token.end e.carrier .innerFocus channel == e.focus) s!"focus at {e.id}"
    expect (after.filter (·.key.context == "narrative") == causal token.end world) "changed the source world"
    if e.kind == "release" then continue
    let c ← castAt r token.start e.carrier
    let ballots := e.voices.map (·.stance)
    let (votes,winner) ← liftResult (choose r.context.basis c ballots)
    expect (votes.map (·.activation) == e.voices.map (·.activation) && e.selected == some winner.stance.voice)
      "wrong weights or winner"
    expect ((choose r.context.basis {c with active := []} ballots).isOk == false) "inactive voice spoke"
    -- Bias only the losing voice. The dialogue engine must be able to change its decision.
    let lose := (ballots.find? (·.voice != winner.stance.voice)).get!
    let reweighted := {c with active := c.active.map (fun a => if a.id == lose.voice then {a with value := a.value+10} else a)}
    let (_,other) ← liftResult (choose r.context.basis reweighted ballots)
    expect (other.stance.voice == lose.voice) "mixture did not affect outcome"
    let canonical := characterMixes r.context r.pilot (causal token.end world)
    let baseSlot := (canonical.find? (·.carrier == e.carrier)).bind (fun m => m.active.find? (·.id == winner.stance.focus))
    let applied ← castAt r token.end e.carrier
    expect ((applied.active.find? (·.id == winner.stance.focus)).any (fun a =>
      a.value == (baseSlot.map (·.value)).getD 0 + 1)) "attention increment"

def check : IO Unit := do
  let basis ← loadMixtureBasis
  for id in reviewedStories do checkEvents (← Bank.load basis id)
  let original ← Bank.load basis "15_repair"
  let orville := "practitioner.orville-wright"
  let before ← castAt original 0 "e1"
  let after := (original.mind.events.find? (·.id == "oneClick")).get!
  expect (!before.active.any (·.id == orville) && after.voices.any (fun b =>
    b.stance.voice == orville && b.activation == 1)) "dormant named model was not recruited"
  let alt ← Bank.load basis "15_repair" true
  checkEvents alt
  let lock := (alt.mind.events.find? (·.id == "lockedWheel")).get!
  let click := (alt.mind.events.find? (·.id == "oneClick")).get!
  let harry := "book.harry-james-potter-evans-verres"
  expect (original.pilot.text == alt.pilot.text && alt.context.basis.size == Prototypes.editionSize) "changed text or catalog"
  expect (atPoint alt lock.commit.start "e1" .innerFocus "modeledMind" == none &&
    atPoint alt lock.commit.stop "e1" .innerFocus "modeledMind" == some harry &&
    atPoint alt lock.commit.stop "e2" .innerFocus "modeledMind" == some "book.hufflepuff" &&
    !((← castAt original click.commit.stop "e1").active.any (·.id == harry)) &&
    click.voices.any (fun b => b.stance.voice == harry && b.activation == 1)) "shared pause or cast leakage"
  IO.println "Verified inner dialogue, display and focus timing, role ablations and the counterfactual cast."

end StoryRules.Annotation.Inner
