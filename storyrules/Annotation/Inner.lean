import Annotation.Mixture

namespace StoryRules.Annotation.Inner
open Lean Corpus

/-- A stance makes a proposal. Fit is an authored, cue-local weight (0–2). -/
structure Stance where
  voice : String
  line : String
  focus : String
  expression : Option String
  fit : Nat
  deriving FromJson, ToJson, Inhabited

structure Mark where
  id : String
  carrier : String
  cue : String
  kind : String
  stances : List Stance := []
  expression : Option String := none
  deriving FromJson, Inhabited

structure Ballot where
  stance : Stance
  activation : Nat
  score : Nat
  deriving ToJson, Inhabited

structure Event where
  id : String
  kind : String
  carrier : String
  source : Evidence
  commit : Evidence
  tokenIndex : Nat
  voices : List Ballot
  selected : Option String
  focus : Option String
  expression : Option String
  deriving ToJson, Inhabited

structure Trace where
  dialogueReviewed : Bool := false
  displayReviewed : Bool := false
  events : List Event := []
  deriving ToJson, Inhabited

def reviewedStories := ["02_puppets","11_pottery","15_repair"]
def expressions := [":grin:",":laughing:",":smile:",":wink:",":thinking:",":worried:",":frowning:",":relieved:",":eyes:"]

private def sourceSpan (text : String) (m : Mark) : Except String Evidence := do
  require (!m.cue.trim.isEmpty) s!"{m.id}: blank cue"
  let [before,_] := text.splitOn m.cue | throw s!"{m.id}: expected unique source cue"
  return ⟨m.id ++ ".source",before.length,before.length + m.cue.length⟩

private def locate (p : Pilot) (m : Mark) : Except String (Mark × Evidence × SourceToken) := do
  let src ← sourceSpan p.text m
  let pause := m.kind != "display"
  let token? := if pause then p.sourceRows.find? (fun r => r.start == src.stop && r.token.toList.all Char.isWhitespace)
    else p.sourceRows.find? (·.end == src.stop)
  let some t := token? | throw s!"{m.id}: cue must end at a token boundary{if pause then " directly before whitespace" else ""}"
  return (m,src,t)

def choose (basis : MixtureBasis) (cast : CharacterMix) (stances : List Stance) :
    Except String (List Ballot × Ballot) := do
  let [a,b] := stances | throw "expected two inner voices"
  require (a.voice != b.voice) "the two inner voices must differ"
  let eval := fun (s : Stance) => do
    let some v := cast.active.find? (·.id == s.voice) | throw s!"inactive inner voice {s.voice}"
    require (v.value > 0 && basis.slots.contains s.focus && !s.line.trim.isEmpty &&
      s.expression.all expressions.contains && s.fit ≤ 2) s!"invalid stance from {s.voice}"
    return (⟨s,v.value,v.value+s.fit⟩ : Ballot)
  let first ← eval a
  let second ← eval b
  return ([first,second],if first.score > second.score then first else second)

/-- Compile the fiction annotation into the ordinary prefix replay stream. The
    words stay untouched. No later state or subsequent word enters the vote. -/
def compile (ctx : MixtureContext) (p : Pilot) (world : List Step) (marks : List Mark)
    (extraFocus : List (String × String) := []) :
    Except String (List Step × Trace) := do
  require (!marks.isEmpty && (marks.map (·.id)).eraseDups.length == marks.length) "missing or duplicate marks"
  let located ← marks.mapM (locate p)
  let ordered := located.mergeSort (fun a b => a.2.2.end ≤ b.2.2.end)
  let mut steps := world
  let mut events := #[]
  for (m,src,t) in ordered do
    let isDisplay := m.kind == "display"
    let channel := if isDisplay then "observedDisplay" else "modeledMind"
    require (ctx.initial.contains m.carrier && !m.id.isEmpty && !world.any (·.cue.id == m.id)) s!"invalid mark {m.id}"
    require (!(events.any fun (e : Event) => e.carrier == m.carrier && e.commit.stop == t.end &&
      (e.kind == "display") == isDisplay)) s!"{m.id}: duplicate channel at token"
    let commit : Evidence := ⟨m.id,t.start,t.end⟩
    let emotionKey : Key := ⟨m.carrier,.emoticon,channel⟩
    let focusKey : Key := ⟨m.carrier,.innerFocus,channel⟩
    let change := fun key val rule => (⟨key,val,rule,[src,commit]⟩ : ChangeAt)
    let mut voices := []
    let mut selected := none
    let mut focus := none
    let mut face := m.expression
    let mut changes := []
    match m.kind with
    | "dialogue" =>
      require m.expression.isNone s!"{m.id}: the chosen voice supplies the emoticon"
      let mix := characterMixes ctx p (causal t.start steps)
      let some c := mix.find? (·.carrier == m.carrier) | throw s!"missing carrier {m.carrier}"
      let roster := (ctx.backgrounds.find? (·.carrier == m.carrier)).map (·.models)
      for stance in m.stances do
        require (stance.focus.startsWith "component." || roster.any (·.contains stance.focus) ||
          c.active.any (·.id == stance.focus) || extraFocus.contains (m.carrier,stance.focus))
          s!"{m.id}: {stance.focus} is outside {m.carrier}'s modeled background"
      let (vs,w) ← choose ctx.basis c m.stances
      voices := vs
      selected := some w.stance.voice
      focus := some w.stance.focus
      face := w.stance.expression
      changes := [change focusKey focus "innerDecision", change emotionKey face "innerExpression"]
    | "display" =>
      require (m.stances.isEmpty && face.all expressions.contains) s!"{m.id}: invalid display"
      changes := [change emotionKey face "displayAnnotation"]
    | "release" =>
      require (m.stances.isEmpty && face.isNone) s!"{m.id}: invalid release"
      changes := [change focusKey none "attentionReleased",change emotionKey none "innerExpressionReleased"]
    | _ => throw s!"{m.id}: unknown mark kind"
    steps := steps ++ [⟨commit,changes,[]⟩]
    events := events.push ⟨m.id,m.kind,m.carrier,src,commit,t.index,voices,selected,focus,face⟩
  return (steps.mergeSort (fun a b => a.cue.stop ≤ b.cue.stop),⟨marks.any (·.kind == "dialogue"),marks.any (·.kind == "display"),events.toList⟩)

def load (ctx : MixtureContext) (p : Pilot) (steps : List Step) : IO (List Step × Trace) := do
  let raw ← if reviewedStories.contains p.story then
    IO.FS.readFile (System.FilePath.mk "Annotation/Inner" / (p.story ++ ".json"))
  else do
    let allMarks ← liftResult (Json.parse (← IO.FS.readFile "Annotation/displays.json"))
    let some marks := (allMarks.getObjVal? p.story).toOption | return (steps,{})
    pure marks.compress
  let marks ← liftResult (Json.parse raw >>= fromJson? (α := List Mark))
  liftResult (compile ctx p steps marks)

/-- An explicitly counterfactual cast prior for the same Repair text. The
    HPMOR character can first speak only after an earlier choice activates him. -/
def houseReading (ctx : MixtureContext) (p : Pilot) (world : List Step) :
    IO (MixtureContext × List Step × Trace) := do
  unless p.story == "15_repair" do throw (IO.userError "the houses reading is authored for 15_repair")
  let mut initial := ctx.initial
  for (carrier, ids) in [("e1",["book.slytherin","book.ravenclaw"]),("e2",["book.gryffindor","book.hufflepuff"])] do
    let some slots := initial.get? carrier | throw (IO.userError s!"missing carrier {carrier}")
    let mut slots := slots
    for id in ids do
      let some i := ctx.basis.slots.get? id | throw (IO.userError s!"missing house {id}")
      slots := slots.insert i ⟨i,id,1,1,[]⟩
    initial := initial.insert carrier slots
  let seeded := {ctx with initial}
  let original ← IO.FS.readFile "Annotation/Inner/15_repair.json"
  let alternatives ← liftResult (Json.parse (← IO.FS.readFile "Annotation/Inner/repair-houses.json"))
  let marks ← liftResult (Json.parse original >>= fromJson? (α := List Mark))
  let marks ← marks.mapM fun m => do
    if m.kind != "dialogue" then return m
    return {m with stances := ← liftResult (alternatives.getObjValAs? (List Stance) m.id)}
  let (steps,trace) ← liftResult (compile seeded p world marks [("e1","book.harry-james-potter-evans-verres")])
  return (seeded,steps,trace)

/-- One positive entry per supported channel. A cleared channel is absent. -/
def states (cast : List CharacterMix) (s : State) : Json :=
  toJson (cast.map fun c => Json.mkObj [
    ("carrier",toJson c.carrier),
    ("emoticons",toJson ((s.filter fun f => f.key.subject == c.carrier && f.key.feature == .emoticon).map fun f =>
      Json.mkObj [("code",toJson f.value),("weight",toJson (1 : Nat)),("channel",toJson f.key.context),
        ("evidence",toJson f.evidence)])),
    ("innerFocus",toJson ((s.find? (fun f => f.key.subject == c.carrier && f.key.feature == .innerFocus)).map (·.value)))])

end StoryRules.Annotation.Inner
