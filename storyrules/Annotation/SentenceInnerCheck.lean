import Annotation.SentenceInner

namespace StoryRules.Annotation.SentenceInner
open Corpus Lean

def check : IO Unit := do
  let basis ← loadMixtureBasis
  let rules ← loadRules
  let mut sentencesSeen := 0
  let mut thoughtsSeen := 0
  let mut reviewedSeen := 0
  for id in (← Bank.storyIds) do
    let telling ← loadTelling basis rules id
    let r := telling.source
    let frames := telling.frames
    let expected := r.context.backgrounds.toList.filterMap fun b =>
      if ["animal","performedRole"].contains b.stage then none else some b.carrier
    let mut endOffset := 0
    for (f,i) in frames.toList.zipIdx do
      let t := r.pilot.sourceRows[f.tokenIndex]!
      unless f.sentence == i+1 && f.start == endOffset && f.contentEnd > f.start &&
        f.commit == t.end && (if t.token.toList.all Char.isWhitespace then f.contentEnd == t.start
          else f.contentEnd == r.pilot.text.length) && f.thoughts.toList.map (·.carrier) == expected do
        throw (IO.userError s!"{id}/{f.sentence}: boundary or cast mismatch")
      let committed := causal f.commit telling.steps
      let cast := characterMixes r.context r.pilot committed
      let before := (latest frames (f.commit-1)).map Frame.sentence
      unless before == (if i == 0 then none else some i) do throw (IO.userError "premature sentence commit")
      endOffset := f.commit
      for thought in f.thoughts do
        let b := (r.context.backgrounds.find? (·.carrier == thought.carrier)).get!
        unless thought.turns.size == 2 && thought.turns.all (!·.text.isEmpty) do
          throw (IO.userError "incomplete inner exchange")
        let channel := if thought.origin == "reviewed" then "modeledMind" else "sentenceMind"
        let read := fun feat => lookup committed ⟨thought.carrier,feat,channel⟩
        unless (read .innerFocus).map (·.value) == thought.focus &&
          (read .emoticon).any (fun fct => fct.value == thought.expression && fct.evidence.any (·.stop == f.commit)) do
          throw (IO.userError s!"{id}/{f.sentence}: exchange and committed state differ")
        if let some focus := thought.focus then
          let slot := (cast.find? (·.carrier == thought.carrier)).bind (fun c => c.active.find? (·.id == focus))
          unless slot.any (fun a => a.value > a.baseline && a.support.any (fun fact => some fact == read .innerFocus)) do
            throw (IO.userError s!"{id}/{f.sentence}: missing focus in mixture")
        if thought.origin == "reviewed" then
          let some source := r.mind.events.find? (fun e => e.kind == "dialogue" &&
            e.carrier == b.carrier && e.commit.stop == f.commit) | throw (IO.userError "missing authored source")
          unless source.voices.map (·.stance.line) == thought.turns.toList.map (·.text) &&
            source.focus == thought.focus do throw (IO.userError "authored dialogue replaced")
          reviewedSeen := reviewedSeen+1
        else if b.models.isEmpty then
          unless thought.focus.isNone && thought.turns.all (·.voice == "self") do throw (IO.userError "invented cast")
        else
          unless thought.turns.all (fun l => b.models.contains l.voice && l.activation > 0) &&
            thought.turns[0]!.voice != thought.turns[1]!.voice && thought.focus.any b.models.contains do
            throw (IO.userError "inactive or out-of-roster generated voice")
    unless endOffset == r.pilot.text.length do throw (IO.userError "incomplete sentence coverage")
    if id == "05_library" then
      let first := frames[0]!
      unless first.thoughts[0]!.topic == "atlas" && first.thoughts[1]!.evidence.isEmpty do
        throw (IO.userError "atlas cue crossed minds")
      let early := (← sentences r.pilot).extract 0 4
      let replay ← liftResult (generate rules {r with steps := visible early.back!.commit r.steps} early ∅)
      unless toJson replay == toJson (frames.extract 0 4) do throw (IO.userError "future sentence changed a thought")
    sentencesSeen := sentencesSeen + frames.size
    thoughtsSeen := thoughtsSeen + frames.size * expected.length
  let game ← forStory basis rules "interpreter"
  unless game.size == 8 && game.all (fun f => f.thoughts.size == 2) do throw (IO.userError "interpreter coverage")
  unless reviewedSeen == 8 do throw (IO.userError "reviewed sentence exchanges missing")
  IO.println s!"Sentence minds: {sentencesSeen} bank sentences, {thoughtsSeen} exchanges, {reviewedSeen} reviewed, plus {game.size} interpreter sentences."

end StoryRules.Annotation.SentenceInner
