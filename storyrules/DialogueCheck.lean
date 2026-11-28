import Dialogue

namespace StoryRules.Dialogue
open Annotation

private def verify (b : Bool) (msg : String) : IO Unit :=
  unless b do throw (IO.userError s!"dialogue: {msg}")

def check : IO Unit := do
  let basis ← loadMixtureBasis
  for (variant, cue) in [("original","ownVoice"),("alternate","delegatedVoice")] do
    let snap ← snapshot basis variant cue
    let turns := conversation snap.scene []
    let [opener, answer, quip] := turns | throw (IO.userError "expected a three-turn exchange")
    verify ([opener, answer, quip].map (·.speaker) == [.nia,.lila,.nia]) "speakers out of turn"
    verify (opener.activations.map (·.id) == ["component.organizer"]) "opening lost its baseline"
    let solo := variant == "original"
    let voiceId := if solo then Player.lila.id else Player.nia.id
    verify (answer.facts.map (·.value) == [voiceId] &&
      answer.text.startsWith (if solo then "That's my squeak." else "That's your squeak.")) "wrong casting"
    verify (quip.facts.map (·.value) == [voiceId,Player.lila.id] &&
      quip.activations.map (·.id) == [if solo then "component.organizer" else snap.scene.mouseSlot] &&
      quip.expression == some (if solo then .wink else .smile)) "quip failed to follow speaker's mixture"
    verify ((quip.facts ++ answer.facts).all (fun f => !f.evidence.isEmpty &&
      f.evidence.all (·.stop ≤ snap.offset))) "future evidence"
    -- Hold the world and speaker fixed, ablate just their mixture.
    let silentMix := { snap.scene with cast := [] }
    verify ((reply silentMix .nia none .joke).1.rule == "mouseWordplay") "mixture did not gate the line"
    let before ← snapshot basis variant (toString (snap.offset - 1))
    verify ((reply before.scene .lila none (.casting .voice)).1.rule == "possibleVoice") "early casting"
    let closed ← snapshot basis variant "curtainMoon"
    verify ((reply closed.scene .lila none (.casting .voice)).1.rule == "curtainClosed" &&
      (reply closed.scene .nia none .joke).1.rule == "mouseWordplay") "expired casting"
    let custom := conversation snap.scene ["Who voices Mouse?", "And the other part?", "I feel nervous.",
      "Tell me a joke.", "Who voices the Moon?", "What do you want?"]
    let responses := custom.filter (·.speaker == .lila)
    verify (responses.map (·.rule) == ["currentCasting","currentCasting","reflectFeeling",
      "mousePerformerQuip","clarify","ownIntention"]) "custom prompt routing"
    verify ((responses[1]?.bind (·.facts.head?)).map (·.key.feature) == some .movement) "lost conversational focus"
    verify ((responses[2]?.map (·.text)) == some "What makes you say “nervous”?") "lost reflected words"
    verify ((reply closed.scene .lila none .goal).1.rule == "unknownIntention") "expired intention"
  let start ← snapshot basis "original" "0"
  verify ((reply start.scene .lila none (.casting .voice)).1.rule == "openCasting" &&
    (reply start.scene .lila none .otherPart).1.rule == "askFocus") "unsupported assignment or topic"
  IO.println "Dialogue verified for both castings, mixture ablation, follow-ups and curtain call."

end StoryRules.Dialogue
