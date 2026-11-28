import Annotation.Export

namespace StoryRules.Annotation
open Lean Corpus

def ensure (condition : Bool) (message : String) : IO Unit :=
  unless condition do throw (IO.userError message)

def cueAt (steps : List Step) (id : String) : IO Nat := do
  let some step := steps.find? (·.cue.id == id) | throw (IO.userError s!"missing cue {id}")
  return step.cue.stop

def value (s : State) (subject : String) (f : Feature) := (lookup s ⟨subject,f,"narrative"⟩).map (·.value)

private def inspectPilot (p : Pilot) : IO Unit := do
  let steps := scan p.cues p.text
  let spans := outputSpans p
  ensure (String.join (spans.toList.map (·.token)) == p.text) "token reconstruction"
  let mut endPos := 0
  for r in spans do
    ensure (r.start == endPos && r.stop == r.start+r.token.length) "token coordinates"
    if let some idx := r.sourceIndex then
      ensure (p.sourceRows[idx]?.any (·.token == r.token)) "source alignment"
    endPos := r.stop
  for step in steps do
    let some cue := p.cues.find? (·.id == step.cue.id) | throw (IO.userError "unknown cue")
    let t := step.cue.stop
    ensure ((p.text.toList.drop step.cue.start |>.take (t-step.cue.start)) == cue.phrase.toList)
      "incorrect evidence coordinates"
    for atPos in [t-1,t] do
      let truncated := String.mk (p.text.toList.take atPos)
      ensure (scan p.cues truncated == visible atPos steps) s!"suffix leak at {atPos}"
    ensure (step.changes.all fun d => d.evidence.getLast? == some step.cue &&
      d.evidence.all (fun e => e.stop ≤ t && !e.id.isEmpty)) "ungrounded derivation"
  let alt := p.variant == "alternate"
  let stateAt := fun id => do pure (causal (← cueAt steps id) steps)
  match p.story with
  | "interpreter" =>
    let request ← stateAt (if alt then "askOne" else "askTwo")
    ensure ((value request pythonRole .voice).isNone) "request enacted without consent"
    ensure (value (← stateAt "agree") pythonRole .voice == some "Ben") "acceptance missed"
    let first ← stateAt "a1"
    ensure ((value first pythonRole .voice).isNone == alt) "wrong first expiry"
    let second ← stateAt "a2"
    let expected := if alt then "a1" else "a2"
    let last := lookup second ⟨pythonRole,.lastEnactment,"narrative"⟩
    ensure ((last.bind (fun f => f.evidence.getLast?.map (·.id))) == some expected)
      "attributed identical answer to an expired role"
    ensure ((value second pythonRole .voice).isNone && second == (← stateAt "a3")) "role leaked beyond game"
  | "02_puppets" =>
    let before ← stateAt "possible"
    ensure (value before puppetRole .possibleVoice == some "e1" && (value before puppetRole .voice).isNone)
      "imagined option changed actual casting"
    let after ← stateAt (if alt then "delegatedVoice" else "ownVoice")
    ensure (value after puppetRole .movement == some "e3" &&
      value after puppetRole .voice == some (if alt then "e1" else "e3")) "component binding"
    ensure (value (← stateAt "moonVoice") moonRole .voice == some "e1") "independent Moon role"
    ensure ((activeRoles p (← stateAt "curtainMoon")).isEmpty) "role persisted after performance"
  | _ =>
    let offer ← cueAt steps "ev80"
    let shared ← cueAt steps "ev129"
    ensure ((value (causal offer steps) giftRole .motive).isSome == !alt) "candidate reciprocity"
    ensure ((value (causal offer steps) giftRole .interpretation).isNone) "premature payoff"
    ensure ((retrospective offer steps).length == (if alt then 0 else 1)) "hindsight attribution"
    let final := causal shared steps
    ensure (value final "e7" .physical == some "shared" &&
      (value final giftRole .interpretation).isSome == !alt) "physical and interpretive payoff"
  IO.println s!"{p.story}/{p.variant}: {spans.size} spans, {steps.length} recognized cues"

private def checkMixtures (basis : MixtureBasis) (p : Pilot) : IO Unit := do
  let ctx ← liftResult (prepareMixture basis p.story p.roles)
  let steps := scan p.cues p.text
  let vectorAt := fun t => characterMixes ctx p (causal t steps)
  let slot : Nat → String → String → Option Activation := fun t carrier id => do
    let c ← (vectorAt t).find? (·.carrier == carrier)
    c.active.find? (·.id == id)
  let weight := fun t c id => ((slot t c id).map (·.value)).getD 0
  let initial := vectorAt 0
  ensure (!initial.isEmpty && initial.all (fun c => (c.profileId.isSome == !c.active.isEmpty) &&
    c.active.all (fun a => a.baseline > 0 && a.value == a.baseline && a.support.isEmpty)))
    "missing character prior"
  for step in steps do
    for c in vectorAt step.cue.stop do
      ensure ((c.active.map (·.index)).eraseDups.length == c.active.length &&
        c.active.all (fun a => basis.slots.get? a.id == some a.index &&
          a.value == a.baseline + (if a.support.isEmpty then 0 else 1))) "invalid sparse mixture"
  let alt := p.variant == "alternate"
  match p.story with
  | "interpreter" =>
    let id := "sample.interpreter.game-interpreter"
    let request ← cueAt steps (if alt then "askOne" else "askTwo")
    let agree ← cueAt steps "agree"
    ensure (weight 0 "Ben" id == 0 && vectorAt request == initial && weight agree "Ben" id == 1 &&
      weight agree "Ada" id == 0) "role leaked from profile, request or carrier"
    ensure (vectorAt (← cueAt steps (if alt then "a1" else "a2")) == initial) "expiry lost baseline"
  | "02_puppets" =>
    let id := "sample.02-puppets.e15"
    let option ← cueAt steps "possible"
    let cast ← cueAt steps (if alt then "delegatedVoice" else "ownVoice")
    ensure (weight option "e1" id == 0 && weight cast "e3" id == 1 &&
      weight cast "e1" id == (if alt then 1 else 0)) "casting inflated or activated a hypothetical role"
    ensure (weight cast "e3" "component.performer" == weight 0 "e3" "component.performer" + 1 &&
      vectorAt (← cueAt steps "curtainMoon") == initial) "performance lost baseline"
  | _ =>
    let offer ← cueAt steps "ev80"
    ensure (weight offer "e1" "component.giver" == weight 0 "e1" "component.giver" + 1 &&
      weight offer "e1" "component.reciprocator" == 0 &&
      vectorAt (← cueAt steps "ev129") == initial) "gift intention or inferred motive misprojected"

def checkAnnotations : IO Unit := do
  ensure ((← loadCatalog).size == 1024) "historical vocabulary drift"
  let basis ← loadMixtureBasis
  let cast := (basis.backgrounds.get? "05_library").get!
  let jun := (cast.find? (·.carrier == "e2")).get!
  let mina := (cast.find? (·.carrier == "e1")).get!
  let profiles := Std.HashMap.ofList ((← Prototypes.load).toList.map fun p => (p.id,p))
  let routes := Std.HashMap.ofList (jun.models.toList.map fun id => (id,"readAloud"))
  let neil := "practitioner.neil-armstrong"
  let routes := routes.insert neil "childrensNonfiction"
  let change := fun (b : Background) (id : String) => {b with models := jun.models.set! 0 id}
  ensure ((jun.validate profiles routes).isOk && !((change jun neil).validate profiles routes).isOk &&
    ((change mina neil).validate profiles routes).isOk &&
    !((change mina "politician.abraham-lincoln").validate profiles routes).isOk)
    "read-aloud and school-age exposure boundary"
  for id in ["interpreter","02_puppets","01_bakery"] do
    for v in ["original","alternate"] do
      let p ← loadPilot id v
      inspectPilot p
      checkMixtures basis p
  let lines := interpreterLines true
  let quote := "Ada read a script aloud: “\n" ++ String.intercalate "\n" lines ++ "\n”"
  ensure ((scan interpreterCues quote).isEmpty) "quoted script enacted"
  let withoutAgreement := String.intercalate "\n" (lines.erase "“Okay,” said Ben.")
  let absent := scan interpreterCues withoutAgreement
  ensure ((value (causal withoutAgreement.length absent) pythonRole .lastEnactment).isNone) "missing uptake"
  let micro ← loadPilot "interpreter" "original"
  let microSteps := scan micro.cues micro.text
  let proposed := causal (← cueAt microSteps "askTwo") microSteps
  let accepted := causal (← cueAt microSteps "agree") microSteps
  for (state,act,context) in [(proposed,Act.accept "Ada","narrative"),
      (proposed,Act.accept "Ben","pretend"),(accepted,Act.question "Eve" "Ben","narrative"),
      (accepted,Act.answer "Ben" "Ada","narrative")] do
    let c : Cue := ⟨"probe","probe",pythonRole,act,context⟩
    ensure ((derive state c ⟨"probe",200,205⟩).changes.isEmpty) "act crossed audience, scope, or turn"
  let bakery ← loadPilot "01_bakery" "original"
  let bakesteps := scan bakery.cues bakery.text
  let offered := causal (← cueAt bakesteps "ev80") bakesteps
  for act in [Act.share "e1" "e3" "anotherCake",.share "e3" "e1" "e7"] do
    let c : Cue := ⟨"probe","probe",giftRole,act,"narrative"⟩
    ensure ((derive offered c ⟨"probe",5000,5005⟩).revisions.isEmpty) "unrelated payoff licensed hindsight"
  let puppet ← loadPilot "02_puppets" "original"
  let alt ← loadPilot "02_puppets" "alternate"
  let pre := (← cueAt (scan puppet.cues puppet.text) "possible")
  ensure (visible pre (scan puppet.cues puppet.text) == visible pre (scan alt.cues alt.text))
    "two endings disagree on the common prefix"

end StoryRules.Annotation
