import Annotation.BankData
import Annotation.Spans

namespace StoryRules.Annotation.SentenceInner
open Corpus Lean Prototypes

structure VoiceAnswer where
  id : String
  answer : String
  deriving FromJson, Inhabited

structure Topic where
  stories : List String
  words : List String
  topic : String
  skills : List String
  question : String
  followup : String
  expression : String
  voices : List VoiceAnswer
  answers : Array String
  deriving FromJson, Inhabited

structure Rules where
  profiles : Std.HashMap String Profile
  topics : Array Topic
  tips : Std.HashMap String (Array String)

private def jsonFile (p : System.FilePath) : IO Json := do
  liftResult (Json.parse (← IO.FS.readFile p))

def loadRules : IO Rules := do
  let profiles := Std.HashMap.ofList ((← Prototypes.load).toList.map fun r => (r.id,r))
  let dir := System.FilePath.mk "Annotation/Inner"
  let topics ← liftResult (fromJson? (α := Array Topic) (← jsonFile (dir / "sentence-topics.json")))
  let mut tips := ∅
  for (id,v) in (← liftResult (← jsonFile (dir / "sentence-voices.json")).getObj?).toList do
    let lines ← liftResult (fromJson? (α := Array String) v)
    unless profiles.contains id && lines.size ≥ 2 do throw (IO.userError s!"invalid inner voice {id}")
    tips := tips.insert id lines
  for t in topics do
    unless !t.words.isEmpty && t.answers.size ≥ 2 && t.skills.all profiles.contains && Inner.expressions.contains t.expression &&
      t.voices.all (fun v => profiles.contains v.id && !v.answer.isEmpty) do
      throw (IO.userError s!"invalid sentence topic {t.topic}")
  return ⟨profiles,topics,tips⟩

structure PersonalCue where
  actor : String
  eventId : String
  word : String
  deriving ToJson, Inhabited

structure Sentence where
  number : Nat
  text : String := ""
  start : Nat := 0
  contentEnd : Nat := 0
  commit : Nat := 0
  tokenIndex : Nat := 0
  cues : Array PersonalCue := #[]
  deriving Inhabited

private structure Position where
  sentence : Nat
  deriving FromJson
private structure Token where
  position : Position
  kind : String
  deriving FromJson
private structure SourceEvent where
  trigger : Nat
  actor_id : Option String
  factuality : String
  support_words : List Nat
  patients : List String
  instruments : List String
  deriving FromJson

/-- The corpus supplies the sentence IDs, including its treatment of quoted speech.
    Only an asserted actor's supported words can cue that actor's simulated thought. -/
def sentences (p : Pilot) : IO (Array Sentence) := do
  let tokens ← liftResult (fromJson? (α := Array Token)
    (← jsonFile (sourceRoot / "inputs" / p.story / "tokens.json")))
  unless tokens.size == p.sourceRows.size do throw (IO.userError "sentence/token size mismatch")
  let mut out : Array Sentence := #[]
  let mut words : Array (Nat × String) := #[]
  for (t,i) in tokens.toList.zipIdx do
    let row := p.sourceRows[i]!
    let n := t.position.sentence
    if n == out.size then out := out.push {number := n+1, start := row.start}
    unless n+1 == out.size do throw (IO.userError "nonconsecutive sentence IDs")
    let s := out[n]!
    out := out.set! n {s with
      text := s.text ++ row.token, commit := row.end, tokenIndex := row.index
      contentEnd := if t.kind == "space" then s.contentEnd else row.end}
    if t.kind == "word" then words := words.push (n,row.token.toLower)
  -- Resolve a patient or instrument to its own previously seen surface words.
  -- Whole-story entity labels can contain later discoveries, so never read them as cues.
  let annotations := sourceRoot / "annotations" / p.story
  let entities ← jsonFile (annotations / "entities.json")
  let mut mentions : Std.HashMap String (List Nat) := ∅
  let mut members : Std.HashMap String (List String) := ∅
  for (id,v) in (← liftResult entities.getObj?).toList do
    mentions := mentions.insert id (← liftResult (v.getObjValAs? (List Nat) "mentions"))
    if let .ok group := v.getObjValAs? (List String) "member_ids" then
      members := members.insert id group
  let events ← jsonFile (sourceRoot / "annotations" / p.story / "events.json")
  for (id,v) in (← liftResult events.getObj?).toList do
    let e ← liftResult (fromJson? (α := SourceEvent) v)
    let some actor := e.actor_id | continue
    if e.factuality != "asserted" then continue
    let some (n,_) := words[e.trigger]? | throw (IO.userError s!"unknown trigger {id}")
    let support ← e.support_words.mapM fun w => do
      let some pair := words[w]? | throw (IO.userError s!"unknown support {id}/{w}")
      pure pair
    if support.any (fun (later,_) => later > n) then continue
    let s := out[n]!
    let mut surfaces := support.filterMap fun (k,w) => if k == n then some w else none
    for entity in e.patients ++ e.instruments do
      for i in (mentions.get? entity).getD [] do
        if let some (k,w) := words[i]? then
          if k ≤ n then surfaces := w :: surfaces
    let actors := (members.get? actor).getD [actor]
    let cues := actors.flatMap fun who => surfaces.eraseDups.map fun w => (⟨who,id,w⟩ : PersonalCue)
    out := out.set! n {s with cues := s.cues ++ cues.toArray}
  return out.map fun s => {s with text := s.text.trimRight}

structure Line where
  voice : String
  name : String
  text : String
  activation : Nat
  deriving ToJson, Inhabited

structure Thought where
  carrier : String
  character : String
  origin : String
  topic : String
  evidence : List String
  turns : Array Line
  focus : Option String
  expression : String
  deriving ToJson, Inhabited

structure Frame where
  sentence : Nat
  text : String
  start : Nat
  contentEnd : Nat
  commit : Nat
  tokenIndex : Nat
  thoughts : Array Thought
  deriving ToJson, Inhabited

structure Memory where
  previous : List String := []
  focus : Option String := none
  topic : Option Topic := none
  evidence : List String := []
  deriving Inhabited

private def topicFor (rules : Rules) (s : Sentence) (actor : String) : Option (Topic × List String) := Id.run do
  let cues := s.cues.filter (·.actor == actor)
  let mut best : Option (Nat × Topic × List String) := none
  for t in rules.topics do
    let hits := cues.filter fun c => t.words.contains c.word
    let score := (hits.map (·.word)).toList.eraseDups.length
    if score > 0 && best.all (fun (n,_) => score > n) then
      best := some (score,t,(hits.map (·.eventId)).toList.eraseDups)
  return best.map Prod.snd

private def affinity (rules : Rules) (id : String) (topic : Option Topic) : Nat := Id.run do
  let some t := topic | return 0
  let some p := rules.profiles.get? id | return 0
  return (p.mixture.filter fun m => t.skills.contains m.id).size

private def tip (rules : Rules) (id : String) (seed : Nat) : String := Id.run do
  if let some ls := rules.tips.get? id then return ls[seed % ls.size]!
  if let some p := rules.profiles.get? id then
    if let some q := p.quotes.find? (fun q => q.kind == "authored" && q.replyTo.isEmpty &&
        q.cues.isEmpty && q.requiresAny.isEmpty && !q.text.endsWith "?") then return q.text
  return "I'd take one small step first."

private def line (rules : Rules) (id text : String) (n : Nat) : Line :=
  ⟨id,((rules.profiles.get? id).map (·.name)).getD id,text,n⟩

private def selfTalk (s : Sentence) (b : Background) (name : String) (t : Option Topic)
    (evidence : List String) (seed : Nat) : Thought := Id.run do
  let pairs := #[("What needs my attention?", "One thing at a time. I can start small."),
    ("Do I need to hurry?", "I can give myself another moment."),
    ("What do I want to remember?", "The first thing I notice when I slow down."),
    ("Have I made up my mind?", "I can leave the question open a little longer.")]
  let (ask,answer) := pairs[(s.number + seed) % pairs.size]!
  let first := (t.map (·.question)).getD ask
  let second := (t.map fun x => x.answers[(s.number + seed) % x.answers.size]!).getD answer
  return ⟨b.carrier,name,"self",(t.map (·.topic)).getD "quiet",evidence,
    #[⟨"self",name,first,0⟩,⟨"self",name,second,0⟩],none,(t.map Topic.expression).getD ":thinking:"⟩

def exchange (rules : Rules) (s : Sentence) (b : Background) (cast : CharacterMix)
    (name : String) (mem : Memory) (salt : Nat) : Except String (Thought × Memory) := do
  let current := topicFor rules s b.carrier
  let theme : Option Topic := (current.map Prod.fst).orElse (fun _ => mem.topic)
  let evidence := (current.map Prod.snd).getD (if theme.isSome then mem.evidence else [])
  let seed := s.number + salt
  if b.models.isEmpty then
    return (selfTalk s b name theme evidence salt, {topic := current.map Prod.fst, evidence})
  let value := fun id => ((cast.active.find? (·.id == id)).map (·.value)).getD 0 +
    (if mem.focus == some id then 1 else 0)
  let active := b.models.toList.filter (fun id => value id > 0)
  let score := fun id => value id + 2 * affinity rules id theme +
    (if mem.previous.contains id then 0 else 3)
  let ranked := (active.rotateLeft seed).mergeSort (fun a b => score a ≥ score b)
  let first :: second :: _ := ranked | throw s!"{name} needs two active voices"
  let suggestion := tip rules second (seed / 2)
  let opener := tip rules first (seed / 2)
  let invite := #["What would you try?", "Would you start there too?", "What's your first move?",
    "Is there another way?", "What about you?"]
  let continuing := theme.isSome && theme.map Topic.topic == mem.topic.map Topic.topic
  let (ask,answer) := match theme with
    | some t =>
      let practical := t.answers[(seed + affinity rules second theme) % t.answers.size]!
      let answer := ((t.voices.find? (fun (v : VoiceAnswer) => v.id == second)).map VoiceAnswer.answer).getD practical
      (if continuing then t.followup else t.question,answer)
    | none => (opener ++ " " ++ invite[seed % invite.size]!,suggestion)
  -- A fitting reserve model can be primed for the next pause only. Current
  -- speakers are selected before this update, independently for every carrier.
  let recruit := current.bind fun (t,_) => (b.models.toList.drop 3).find? fun id =>
    value id == 0 && affinity rules id (some t) > 0
  let focus := recruit.getD second
  let face := (theme.map Topic.expression).getD (if seed % 3 == 0 then ":smile:" else ":thinking:")
  let origin := if current.isSome then "personalEvent" else if theme.isSome then "recall" else "background"
  return (⟨b.carrier,name,origin,(theme.map Topic.topic).getD "quiet",evidence,
    #[line rules first ask (value first),line rules second answer (value second)],some focus,face⟩,
    {previous := [first,second],focus := some focus,topic := current.map Prod.fst,evidence})

def generate (rules : Rules) (r : Bank.Reviewed) (ss : Array Sentence)
    (names : Std.HashMap String String) : Except String (Array Frame) := do
  let mut memory : Std.HashMap String Memory := ∅
  let rules := {rules with topics := rules.topics.filter (fun t =>
    t.stories.isEmpty || t.stories.contains r.pilot.story)}
  let mut frames := #[]
  for s in ss do
    let cast := characterMixes r.context r.pilot (causal s.commit r.steps)
    let priorCommit := (frames.back?.map Frame.commit).getD 0
    let recent := r.mind.events.filter (fun e => e.kind != "display" &&
      e.commit.stop > priorCommit && e.commit.stop ≤ s.commit)
    let mut thoughts := #[]
    for (b,salt) in r.context.backgrounds.toList.zipIdx do
      if ["animal","performedRole"].contains b.stage then continue
      let some c := cast.find? (·.carrier == b.carrier) | throw s!"missing carrier {b.carrier}"
      let profile := c.profileId.bind rules.profiles.get?
      let name := (profile.map Profile.name).getD ((names.get? b.carrier).getD b.carrier)
      let marks := recent.filter (·.carrier == b.carrier)
      if let some e := marks.find? (fun m => m.kind == "dialogue" && m.commit.stop == s.commit) then
        let turns := e.voices.toArray.map fun v => line rules v.stance.voice v.stance.line v.activation
        thoughts := thoughts.push ⟨b.carrier,name,"reviewed","authored",[e.id],turns,e.focus,
          e.expression.getD ":thinking:"⟩
        memory := memory.insert b.carrier {previous := turns.toList.map (·.voice)}
      else
        let mem := if marks.isEmpty then (memory.get? b.carrier).getD {} else {}
        let (thought,next) ← exchange rules s b c name mem salt
        memory := memory.insert b.carrier next
        thoughts := thoughts.push thought
    frames := frames.push ⟨s.number,s.text,s.start,s.contentEnd,s.commit,s.tokenIndex,thoughts⟩
  return frames

private def loadNames (story : String) : IO (Std.HashMap String String) := do
  let entities ← jsonFile (sourceRoot / "annotations" / story / "entities.json")
  let mut names := ∅
  for (key,v) in (← liftResult entities.getObj?).toList do
    names := names.insert key (← liftResult (v.getObjValAs? String "name"))
  return names

private def interpreterSentences (p : Pilot) : IO (Array Sentence) := do
  -- This authored pilot has one utterance per line and no Storyformers token file.
  let spans := outputSpans p
  let mut offset := 0
  let mut ss := #[]
  for (text,i) in (p.text.splitOn "\n").zipIdx do
    let stop := offset + text.length
    let commit := min (stop+1) p.text.length
    let some (_,index) := spans.toList.zipIdx.find? (fun (t,_) => t.stop == commit)
      | throw (IO.userError "missing interpreter sentence boundary")
    let actor := if i % 2 == 0 then "Ada" else "Ben"
    let cues := (text.toLower.split (fun c => !c.isAlphanum)).map fun w =>
      (⟨actor,s!"interpreter.line.{i+1}",w⟩ : PersonalCue)
    ss := ss.push ⟨i+1,text,offset,stop,commit,index,cues.toArray⟩
    offset := commit
  return ss

/-- Retain the source's sentence boundaries in surviving text. Inside a patch,
    split at terminal punctuation followed by whitespace (including closing quotes).
    Source event supports are valid only on the unchanged prefix. -/
def editedSentences (p : Pilot) (original : Array Sentence) : Array Sentence := Id.run do
  let spans := outputSpans p
  let boundaries : Std.HashSet Nat := .ofList (original.toList.map (·.tokenIndex))
  let firstEdit := (p.edits[0]?.map Change.sourceStart).getD p.text.length
  let mut out := #[]
  let mut start := 0
  let mut contentEnd := 0
  let mut body := ""
  let mut patchedEnding := false
  let mut word := ""
  for (span,i) in spans.toList.zipIdx do
    body := body ++ span.token
    let space := span.token.toList.all Char.isWhitespace
    if !space then
      contentEnd := span.stop
      if !["”","’","\"","'"].contains span.token then
        patchedEnding := span.sourceIndex.isNone && [".","!","?"].contains span.token &&
          !(span.token == "." && ["mr","mrs","ms","dr"].contains word)
      word := span.token.toLower
    if i+1 == spans.size || (space && (patchedEnding || span.sourceIndex.any boundaries.contains)) then
      let n := out.size
      let cues := if span.stop ≤ firstEdit then (original[n]?.map (·.cues)).getD #[] else #[]
      out := out.push (⟨n+1,body.trimRight,start,contentEnd,span.stop,i,cues⟩ : Sentence)
      body := ""
      start := span.stop
      patchedEnding := false
  return out

structure Telling where
  source : Bank.Reviewed
  frames : Array Frame
  steps : List Step

/-- Reset generated attention on a reviewed private decision or release. Observed
    expressions are independent. A reviewed sentence ending already has a step. -/
private def replaySteps (r : Bank.Reviewed) (frames : Array Frame) : List Step := Id.run do
  let mut generated := #[]
  let reviewed := r.steps.map fun step => Id.run do
    let some e := r.mind.events.find? (fun e => e.kind != "display" && e.commit == step.cue) | return step
    let clear := fun feat => delta ⟨e.carrier,feat,"sentenceMind"⟩ none "sentenceReset" e.commit
    return {step with changes := step.changes ++ [clear .innerFocus,clear .emoticon]}
  for f in frames do
    let cue := (⟨s!"sentence.{f.sentence}",f.contentEnd,f.commit⟩ : Evidence)
    let mut changes := #[]
    for t in f.thoughts do
      if t.origin != "reviewed" then
        let change := fun feat value => delta ⟨t.carrier,feat,"sentenceMind"⟩ value t.origin cue
        changes := (changes.push (change .innerFocus t.focus)).push (change .emoticon (some t.expression))
    generated := generated.push ⟨cue,changes.toList,[]⟩
  return (reviewed ++ generated.toList).mergeSort (fun a b => a.cue.stop ≤ b.cue.stop)

def loadTelling (basis : MixtureBasis) (rules : Rules) (story : String)
    (variant : String := "original") : IO Telling := do
  let r ← if story != "interpreter" && ["original","houses"].contains variant then
    Bank.load basis story (variant == "houses")
  else do
    let p ← loadPilot story variant
    let ctx ← liftResult (prepareMixture basis story p.roles)
    pure (⟨p,ctx,scan p.cues p.text,0,{}⟩ : Bank.Reviewed)
  let p := r.pilot
  let (ss,names) ← if story == "interpreter" then pure (← interpreterSentences p, ∅) else do
    let original ← sentences p
    pure (if p.edits.isEmpty then original else editedSentences p original, ← loadNames story)
  let frames ← liftResult (generate rules r ss names)
  return ⟨r,frames,replaySteps r frames⟩

def forStory (basis : MixtureBasis) (rules : Rules) (story : String) : IO (Array Frame) := do
  return (← loadTelling basis rules story).frames

def latest (frames : Array Frame) (offset : Nat) : Option Frame :=
  frames.toList.findRev? (·.commit ≤ offset)

private def emit (story : String) (f : Frame) (json : Bool) : IO Unit := do
  if json then
    IO.println ((((toJson f).setObjVal! "story" (toJson story)).setObjVal! "schema"
      (toJson "storyrules.sentence-mind.v1")).compress)
  else
    IO.println s!"\n{f.sentence}. {f.text}"
    for t in f.thoughts do
      IO.println s!"  {t.character}  [{t.origin}]"
      for l in t.turns do IO.println s!"    {l.name}: {l.text}"
      IO.println s!"    {t.expression}"

def run (args : List String) : IO Unit := do
  let basis ← loadMixtureBasis
  let rules ← loadRules
  let json := args.contains "--json"
  let variant := if args.contains "--houses" then "houses" else if args.contains "--alternate" then "alternate" else "original"
  let loadFrames := fun id => do pure (← loadTelling basis rules id variant).frames
  match ((args.erase "--json").erase "--houses").erase "--alternate" with
  | ["--export"] =>
    unless variant == "original" do throw (IO.userError "bulk export covers bank originals")
    for id in (← Bank.storyIds) do
      for f in (← loadFrames id) do emit id f true
  | [story] => for f in (← loadFrames story) do emit story f json
  | [story,"--at",offset] =>
    let some pos := offset.toNat? | throw (IO.userError "expected a Unicode character offset")
    let frames ← loadFrames story
    unless frames.back?.any (fun f => pos ≤ f.commit) do throw (IO.userError "offset exceeds story length")
    if let some f := latest frames pos then emit story f json
    else if json then IO.println (Json.mkObj [("story",toJson story),("offset",toJson pos),
      ("thoughts",Json.arr #[])]).compress
    else IO.println "No sentence has committed yet."
  | [story,"--sentence",n] =>
    let some i := n.toNat? | throw (IO.userError "expected a one-based sentence number")
    let frames ← loadFrames story
    unless i > 0 && i ≤ frames.size do throw (IO.userError s!"sentence outside 1..{frames.size}")
    emit story frames[i-1]! json
  | _ => throw (IO.userError "expected dialogue inner --sentences STORY [--sentence N] [--json] or --export")

end StoryRules.Annotation.SentenceInner
