import Annotation.SentenceInner
import Annotation.Catalog

namespace StoryRules.Annotation
open Lean Corpus SentenceInner

def roleFacts (p : Pilot) (s : State) (components : List Feature) : List Json := s.filterMap fun f => do
  guard (f.key.context == "narrative" && components.contains f.key.feature)
  let role ← p.roles.find? (·.id == f.key.subject)
  return Json.mkObj [("prototype",toJson role.prototype),("catalogId",toJson role.catalogId),("instance",toJson role.id),
    ("carrier",toJson f.value),("component",toJson f.key.feature),
    ("status",toJson (if f.key.feature == .motive then "inferred candidate" else "active")),
    ("rule",toJson f.rule),("evidence",toJson f.evidence)]

def activeRoles (p : Pilot) (s : State) := roleFacts p s [.voice,.movement]

/-- Both offset and token views read the same committed prefix. The sentence
    number joins the compact state to its transcript in the story trace. -/
def view (telling : Telling) (offset : Nat) : Json :=
  let r := telling.source
  let state := causal offset telling.steps
  let cast := characterMixes r.context r.pilot state
  let mental := Json.mkObj [
    ("sentence",toJson ((latest telling.frames offset).map Frame.sentence)),
    ("dialogueReviewed",toJson r.mind.dialogueReviewed),("displayReviewed",toJson r.mind.displayReviewed),
    ("characters",Inner.states cast state),("eventsHere",toJson (r.mind.events.filter (·.commit.stop == offset)))]
  Json.mkObj [("offset",toJson offset),("causal",Json.mkObj [
    ("mentalState",mental),("characterMixture",mixtureJson r.context.basis cast),
    ("facts",toJson state),("activeRoles",toJson (activeRoles r.pilot state)),
    ("candidateMotives",toJson (roleFacts r.pilot state [.motive]))]),
    ("retrospectiveAdditions",toJson (retrospective offset telling.steps))]

def showTrace (telling : Telling) : Json :=
  let r := telling.source
  Json.mkObj [("schema",toJson "storyrules.multiscale.v2"), ("story",toJson r.pilot.story),
    ("variant",toJson r.pilot.variant),("text",toJson r.pilot.text),("instances",toJson r.pilot.roles),
    ("coordinate",toJson "Unicode code points; half-open evidence spans; state after consuming offset characters"),
    ("characterMixture",mixtureTimeline r.context r.pilot telling.steps),("steps",toJson telling.steps),
    ("mentalAnnotations",toJson r.mind),("sentenceDialogues",toJson telling.frames)]

def wordRows (telling : Telling) : IO Unit := do
  let r := telling.source
  let p := r.pilot
  let source ← if !p.sourceRows.isEmpty && p.variant == "original" then sourceRecords p.story else pure #[]
  for span in outputSpans p do
    let mut fields := [("story",toJson p.story),("variant",toJson p.variant),("span",toJson span),
      ("annotation",view telling span.stop)]
    let pause := telling.frames.find? (·.commit == span.stop)
    let events := r.mind.events.filter (·.commit.stop == span.stop)
    if let some f := pause then fields := ("sentenceOutcome",toJson f) :: fields
    if span.token.toList.all Char.isWhitespace then
      let changes := events.filter (·.kind != "display")
      let ids := changes.map (·.id) ++ (pause.toList.map fun f => s!"sentence.{f.sentence}")
      let carriers := (changes.map (·.carrier) ++ (pause.toList.flatMap fun f => f.thoughts.toList.map (·.carrier))).eraseDups
      fields := ("spaceOutcome",Json.mkObj [("kind",toJson (if ids.isEmpty then "carry" else "update")),
        ("events",toJson ids),("carriers",toJson carriers)]) :: fields
    if pause.isSome || !events.isEmpty then fields := ("beforeToken",view telling span.start) :: fields
    if let some i := span.sourceIndex then
      if let some j := source[i]? then fields := ("wholeStorySource",j) :: fields
    IO.println (Json.mkObj fields).compress

def queryTelling (telling : Telling) (command : String) (args : List String) : IO Unit := do
  match command,args with
  | "trace",[] => IO.println (showTrace telling).pretty
  | "words",[] => wordRows telling
  | "at",[position] =>
    let offset ← match position.toNat? with
      | some n => pure n
      | none => liftResult (Bank.singleEnd telling.steps position)
    unless offset ≤ telling.source.pilot.text.length do throw (IO.userError "offset exceeds story length")
    IO.println (view telling offset).pretty
  | _,_ => throw (IO.userError "expected trace, words, or at OFFSET|CUE")

end StoryRules.Annotation
