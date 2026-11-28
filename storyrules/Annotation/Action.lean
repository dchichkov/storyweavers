import Annotation.SentenceInner

namespace StoryRules.Annotation.Action
open Lean Corpus SentenceInner

/-- Authored local moves. The same voice may propose something else in another scene. -/
structure Move where
  voice : String
  alternate : Bool
  proposal : String
  topic : String
  question : String
  answer : String
  expression : String
  deriving FromJson, ToJson

structure Bid where
  move : Move
  speaker : Line
  focusBonus : Nat
  attentionBonus : Nat
  deriving ToJson

def Bid.score (b : Bid) := b.speaker.activation + b.focusBonus + b.attentionBonus

/-- The vote can read only the exchange and the two locally available moves. -/
def vote (thought : Thought) (moves : Array Move) (attend : Option String) :
    Except String (Array Bid × Bid) := do
  require (moves.size == 2 && thought.turns.size == 2) "expected two active proposals"
  let bids ← thought.turns.mapM fun speaker => do
    let some move := moves.find? (·.voice == speaker.voice) | throw s!"no proposal for {speaker.voice}"
    require (speaker.activation > 0 && Inner.expressions.contains move.expression) "invalid action proposal"
    return (⟨move,speaker,if thought.focus == some speaker.voice then 1 else 0,
      if attend.any (fun s => s == speaker.voice || s.toLower == speaker.name.toLower) then 4 else 0⟩ : Bid)
  let [a,b] := bids.toList | throw "expected a two-turn exchange"
  require (a.move.alternate != b.move.alternate) "expected two different moves"
  require (attend.isNone || a.attentionBonus + b.attentionBonus == 4) "attention must name one of the two speaking voices"
  return (bids,if a.score > b.score then a else b)

private def payoffSpan (p : Branches.Pack) (out : Branches.Output) (alt : Bool) : Except String Evidence := do
  let cue := Branches.fill p.original (if alt then p.alternateCue else p.originalCue)
  let passage := String.mk ((out.text.toList.drop out.branchStart).take (out.branchEnd - out.branchStart))
  let [before,_] := passage.splitOn cue | throw "ambiguous consequence in realized passage"
  let start := out.branchStart + before.length
  return ⟨(Branches.witnessIds p alt).getLast!,start,start+cue.length⟩

def simulate (basis : MixtureBasis) (rules : Rules) (id : String) (attention : Option String) : IO Json := do
  let table ← liftResult (Json.parse (← IO.FS.readFile "Annotation/Inner/action-choices.json"))
  let some row := (table.getObjVal? id).toOption | throw (IO.userError s!"no authored action choices for {id}")
  let moves ← liftResult (fromJson? (α := Array Move) row)
  let d ← Branches.load id
  let p := d.pack
  let r ← Bank.load basis id
  let cut := d.rows[p.first]!.start
  let ss ← sentences r.pilot
  let prefixSteps := visible cut r.steps
  let pre := {r with steps := prefixSteps, mind := {r.mind with events := r.mind.events.filter (·.commit.stop ≤ cut)}}
  let frames ← liftResult (generate rules pre (ss.filter (·.commit ≤ cut)) ∅)
  let some frame := frames.back? | throw (IO.userError "no deliberation before branch")
  unless frame.commit == cut do throw (IO.userError "branch must start at the committed pause")
  let some thought := frame.thoughts.find? (·.carrier == p.person) | throw (IO.userError "missing decision maker")
  let (bids,winner) ← liftResult (vote thought moves attention)
  let alt := winner.move.alternate
  let story ← liftResult (Branches.run d p.original alt)
  let out := Branches.renderStory d p.original alt
  let consequence ← liftResult (payoffSpan p out alt)
  let pilot := {r.pilot with text := out.text, edits := out.changes}
  let rendered := if alt then editedSentences pilot ss else ss
  let some next := rendered.find? (fun s => cut ≤ s.start && s.start ≤ consequence.start && consequence.stop ≤ s.contentEnd)
    | throw (IO.userError "consequence has no committed sentence")
  -- In the simulation the action vote supersedes the decision maker's previous
  -- attention. Replay only evidence available by the time the consequence is read.
  let cue : Evidence := ⟨id ++ "/decision",frame.contentEnd,cut⟩
  let updates := [delta ⟨p.person,.innerFocus,"modeledMind"⟩ none "actionVote" cue,
    delta ⟨p.person,.innerFocus,"sentenceMind"⟩ (some winner.move.voice) "actionVote" cue]
  let suffix := (scan pilot.cues pilot.text).filter (fun step => cut < step.cue.stop && step.cue.stop ≤ next.commit)
  let facts := causal next.commit (prefixSteps ++ [⟨cue,updates,[]⟩] ++ suffix)
  let cast := characterMixes r.context pilot facts
  let some actor := cast.find? (·.carrier == p.person) | throw (IO.userError "no acting character")
  let some background := r.context.backgrounds.find? (·.carrier == p.person) | throw (IO.userError "missing background")
  let m := winner.move
  let payoff ← liftResult (story.getObjVal? "kernels" >>= (·.getObjVal? "payoff"))
  let value ← liftResult (payoff.getObjValAs? String "value")
  let some observed := moves.find? (fun move => (if move.alternate then p.alternateValue else p.sourceValue) == value)
    | throw (IO.userError s!"no reaction rule for realized value {value}")
  let topic : Topic := {
    stories := [id]
    words := [consequence.id]
    topic := observed.topic
    skills := []
    question := observed.question
    followup := observed.question
    expression := observed.expression
    voices := []
    answers := #[observed.answer] }
  let observation := {next with cues := #[⟨p.person,consequence.id,consequence.id⟩]}
  let memory : Memory := {previous := thought.turns.toList.map (·.voice)}
  let (response,_) ← liftResult (exchange {rules with topics := #[topic]} observation background actor thought.character memory 0)
  let decision := Json.mkObj [("sentence",toJson frame.sentence),("commit",toJson cut),("exchange",toJson thought),
    ("bids",toJson (bids.map fun b => (toJson b).setObjVal! "score" (toJson b.score))),
    ("selectedVoice",toJson m.voice),("proposal",toJson m.proposal),("attention",toJson attention)]
  let feedback := Json.mkObj [("evidence",toJson consequence),("sentence",toJson next.number),
    ("text",toJson next.text),("worldValue",toJson value),("commit",toJson next.commit),("exchange",toJson response)]
  return (story.setObjVal! "decision" decision).setObjVal! "feedback" feedback

/-- Exercise the real branch renderer and consequence reader in both directions. -/
def check : IO Unit := do
  let basis ← loadMixtureBasis
  let rules ← loadRules
  for (id,attend) in [("02_puppets","Wendy Darling"),("03_greenhouse","Mary Lennox")] do
    let original ← simulate basis rules id none
    let changed ← simulate basis rules id (some attend)
    liftResult do
      let left ← original.getObjVal? "decision"
      let right ← changed.getObjVal? "decision"
      let cut ← left.getObjValAs? Nat "commit"
      let first ← original.getObjValAs? String "text"
      let second ← changed.getObjValAs? String "text"
      require ((← right.getObjValAs? Nat "commit") == cut && first.take cut == second.take cut &&
        (← left.getObjVal? "exchange") == (← right.getObjVal? "exchange")) "intervention leaked into prefix"
      require (!(← original.getObjValAs? Bool "alternate") && (← changed.getObjValAs? Bool "alternate") &&
        first != second && (← original.getObjVal? "qa") != (← changed.getObjVal? "qa")) "action had no external effect"
      let mut topics := #[]
      for doc in [original,changed] do
        let feedback ← doc.getObjVal? "feedback"
        let evidence ← feedback.getObjVal? "evidence"
        let start ← evidence.getObjValAs? Nat "start"
        let stop ← evidence.getObjValAs? Nat "stop"
        let payoff ← doc.getObjVal? "kernels" >>= (·.getObjVal? "payoff")
        let cueText ← payoff.getObjVal? "evidence" >>= (·.getObjValAs? String "quote")
        let text ← doc.getObjValAs? String "text"
        let response ← feedback.getObjVal? "exchange"
        require (cut ≤ start && start < stop && stop ≤ (← feedback.getObjValAs? Nat "commit") &&
          String.mk ((text.toList.drop start).take (stop-start)) == cueText &&
          (← response.getObjValAs? (List String) "evidence") == [← evidence.getObjValAs? String "id"] &&
          (← feedback.getObjVal? "worldValue") == (← payoff.getObjVal? "value")) "ungrounded feedback"
        topics := topics.push (← response.getObjValAs? String "topic")
      require (topics[0]! != topics[1]!) "next exchange ignored the realized outcome"
  IO.println "Action feedback verified at two story forks, including four consequences and their grounded QA."

def run (args : List String) : IO Unit := do
  let (id,attention) ← match args with
    | [id] => pure (id,none)
    | [id,"--attend",voice] => pure (id,some voice)
    | _ => throw (IO.userError "expected simulate 02_puppets|03_greenhouse [--attend VOICE]")
  IO.println (← simulate (← loadMixtureBasis) (← loadRules) id attention).pretty

end StoryRules.Annotation.Action
