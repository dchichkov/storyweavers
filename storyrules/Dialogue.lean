import Annotation.SentenceInner

namespace StoryRules.Dialogue
open Lean Annotation Corpus

/-- A rehearsal conversation is played against one frozen, prefix-visible scene. -/
structure Scene where
  facts : State
  cast : List CharacterMix
  mouseSlot : String

inductive Player where
  | nia | lila
  deriving BEq, ToJson

def Player.name : Player → String | .nia => "Nia" | .lila => "Lila"
def Player.id : Player → String | .nia => "e1" | .lila => "e3"
def Player.other : Player → Player | .nia => .lila | .lila => .nia

inductive Part where
  | voice | feet
  deriving BEq, ToJson

def Part.other : Part → Part | .voice => .feet | .feet => .voice
def Part.feature : Part → Feature | .voice => .voice | .feet => .movement

inductive Request where
  | casting (part : Part) | otherPart | goal | joke | feeling (words : String) | clarify
  deriving ToJson

inductive Expression where
  | smile | wink | thinking
  deriving BEq

def Expression.code : Expression → String
  | .smile => ":smile:" | .wink => ":wink:" | .thinking => ":thinking:"

instance : ToJson Expression where toJson e := toJson e.code

structure Turn where
  speaker : Player
  text : String
  rule : String
  expression : Option Expression := none
  /-- A question in this line that the next player can answer. -/
  asks : Option Request := none
  facts : List Fact := []
  activations : List Activation := []
  deriving ToJson

def Turn.render (t : Turn) : String :=
  t.speaker.name ++ ": " ++ t.text ++ (t.expression.map (fun e => " " ++ e.code)).getD ""

private def roleFact (s : Scene) (feature : Feature) :=
  lookup s.facts ⟨puppetRole,feature,"narrative"⟩

private def active (s : Scene) (who : Player) (id : String) : Option Activation := do
  let carrier ← s.cast.find? (·.carrier == who.id)
  carrier.active.find? (fun a => a.id == id && a.value > 0)

private def opening (s : Scene) (who : Player) : Turn :=
  if let some a := active s who "component.organizer" then
    { speaker := who, text := "Who's doing Mouse's voice?", rule := "organizerChecksCast",
      asks := some (.casting .voice), activations := [a] }
  else
    { speaker := who, text := "Who's moving Mouse?", rule := "askMovement", asks := some (.casting .feet) }

private def casting (s : Scene) (who : Player) (part : Part) : Turn := Id.run do
  if let some f := roleFact s part.feature then
    let mine := f.value == who.id
    if mine || f.value == who.other.id then
      let line := match part with
        | .voice => if mine then "That's my squeak." else "That's your squeak."
        | .feet => if mine then "I've got the feet." else "You've got the feet."
      return {
          speaker := who, text := line, rule := "currentCasting", facts := [f] }
  if part == .voice then
    if let some f := roleFact s .possibleVoice then
      if f.value == who.id || f.value == who.other.id then
        let subj := if f.value == who.id then "I could" else "You could"
        return {
            speaker := who, text := subj ++ " read the line. Shall we try it?",
            expression := some .thinking, rule := "possibleVoice", facts := [f] }
  if let some f := roleFact s .kernel then
    if f.value == "finished" then
      return { speaker := who, text := "Curtain's down. Mouse is off duty.", rule := "curtainClosed", facts := [f] }
  return { speaker := who, text := "I couldn't tell you yet.", rule := "openCasting" }

private def quip (s : Scene) (who : Player) : Turn := Id.run do
  let voice := roleFact s .voice
  let feet := roleFact s .movement
  if let (some v, some f) := (voice, feet) then
    if let some a := active s who s.mouseSlot then
      let line := if v.value == who.id && f.value == who.id then
          some "One pair of hands, one squeak. I ought to sign the programme twice."
        else if v.value == who.id && f.value == who.other.id then
          some "You on tiptoe, me in the key of squeak."
        else if v.value == who.other.id && f.value == who.id then
          some "I'll handle the footwork. Complaints about squeaking go to you."
        else none
      if let some line := line then
        return {
            speaker := who, text := line, rule := "mousePerformerQuip",
            expression := some .smile, facts := [v,f], activations := [a] }
    if let some a := active s who "component.organizer" then
      if v.value == who.other.id && f.value == who.other.id then
        return {
            speaker := who, text := "Lila as Mouse, with a guest appearance by Lila as the feet.",
            expression := some .wink, rule := "castListQuip", facts := [v,f], activations := [a] }
  return {
      speaker := who, text := "What does a mouse say at a sound check? Squeak, one, two.",
      expression := some .smile, rule := "mouseWordplay" }

/-- A small ELIZA-style matcher. A self-report stays attributed to the speaker. -/
def hear (line : String) : Request := Id.run do
  let words := ((line.toLower.map (fun c => if c.isAlphanum then c else ' ')).splitOn " ").filter (· != "")
  if let "i" :: "feel" :: rest := words then
    if !rest.isEmpty then return .feeling (String.intercalate " " rest)
  if words == ["what","do","you","want"] || words == ["what","s","your","goal"] then return .goal
  let mentions := fun (terms : List String) => terms.any words.contains
  if mentions ["joke","quip","pun","meme"] then return .joke
  if mentions ["other"] && words.all (["and","what","about","the","other","part","one","how"].contains ·) then
    return .otherPart
  -- Accept short casting prompts about Mouse. An unfamiliar subject or a
  -- question about someone's motive needs clarification.
  let castingWords := ["who","s","is","does","do","has","got","the","gets","mouse","his","him","it",
    "and","what","about","doing","to","for","a","voice","voices","speak","speaks","speaking","reads",
    "read","line","squeak","move","moves","moving","feet","footwork"]
  if !words.all castingWords.contains then return .clarify
  if mentions ["voice","voices","speak","speaks","speaking","reads","read","line","squeak"] then return .casting .voice
  if mentions ["move","moves","moving","feet","footwork"] then return .casting .feet
  return .clarify

/-- 'The other part' refers to the last casting question in this conversation. -/
def reply (s : Scene) (who : Player) (focus : Option Part) (req : Request) : Turn × Option Part :=
  match req with
  | .casting part => (casting s who part, some part)
  | .otherPart =>
    if let some p := focus then (casting s who p.other, some p.other)
    else ({ speaker := who, text := "Which part do you mean, the voice or the feet?", rule := "askFocus" }, none)
  | .goal =>
    match lookup s.facts ⟨who.id,.intention,"narrative"⟩ with
    | some f =>
      ({ speaker := who, text := "I want to " ++ f.value ++ ".", rule := "ownIntention", facts := [f] }, focus)
    | none =>
      ({ speaker := who, text := "I couldn't put that into words.", rule := "unknownIntention" }, focus)
  | .joke => (quip s who, focus)
  | .feeling words =>
    ({ speaker := who, text := s!"What makes you say “{words}”?", rule := "reflectFeeling" }, focus)
  | .clarify =>
    ({ speaker := who, text := "Do you mean Mouse's voice or the footwork?", rule := "clarify" }, focus)

def conversation (s : Scene) (prompts : List String) : List Turn := Id.run do
  let mut focus : Option Part := none
  let mut turns := #[]
  if prompts.isEmpty then
    let mut t := opening s .nia
    turns := turns.push t
    -- Allow two replies. Each one consumes the preceding character's speech act.
    for _ in [:2] do
      let some req := t.asks | break
      let (next, topic) := reply s t.speaker.other focus req
      t := if next.rule == "currentCasting" then
        { next with text := next.text ++ " Got a joke for the programme?", asks := some .joke }
        else next
      focus := topic
      turns := turns.push t
  else
    for prompt in prompts do
      let req := hear prompt
      turns := turns.push { speaker := .nia, text := prompt, rule := "input", asks := some req }
      let (t, topic) := reply s .lila focus req
      turns := turns.push t
      focus := topic
  return turns.toList

structure Snapshot where
  scene : Scene
  offset : Nat

def snapshot (basis : MixtureBasis) (variant position : String) : IO Snapshot := do
  let telling ← SentenceInner.loadTelling basis (← SentenceInner.loadRules) "02_puppets" variant
  let p := telling.source.pilot
  let steps := telling.steps
  let offset ← match position.toNat? with
    | some n => pure n
    | none => do
      let some step := steps.find? (·.cue.id == position) | throw (IO.userError s!"missing cue {position}")
      pure step.cue.stop
  unless offset ≤ p.text.length do throw (IO.userError "offset exceeds story length")
  let some role := p.roles.find? (·.id == puppetRole) | throw (IO.userError "missing Mouse prototype")
  let ctx := telling.source.context
  let facts := causal offset steps
  return ⟨⟨facts,characterMixes ctx p facts,role.catalogId⟩,offset⟩

def run (args : List String) : IO Unit := do
  let json := args.head? == some "--json"
  let args := if json then args.drop 1 else args
  let (variant, pos, prompts) ← match args with
    | [] => pure ("original", "ownVoice", [])
    | v :: pos :: prompts => pure (v, pos, prompts)
    | _ => throw (IO.userError "expected dialogue [--json] [original|alternate CUE|OFFSET [PROMPT ...]]")
  let snap ← snapshot (← loadMixtureBasis) variant pos
  let turns := conversation snap.scene prompts
  if json then
    IO.println (Json.mkObj [("story",toJson "02_puppets"),("variant",toJson variant),
      ("offset",toJson snap.offset),("turns",toJson turns)]).pretty
  else
    for t in turns do IO.println t.render

end StoryRules.Dialogue
