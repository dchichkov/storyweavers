import Annotation.Rules
import Bakery
import Rules.Branches

namespace StoryRules.Annotation
open Lean Corpus

structure RoleInstance where
  id : String
  prototype : String
  catalogId : String
  deriving ToJson

structure Pilot where
  story : String
  variant : String
  text : String
  roles : List RoleInstance
  cues : List Cue
  sourceRows : Array SourceToken := #[]
  edits : Array Change := #[]

def puppetRole := "stage.mouse"
def moonRole := "stage.moon"
def giftRole := "tessa.gift"
def pythonRole := "game.interpreter"

def puppetCues (name : String) : List Cue := [
  ⟨"wear", "with Mouse on her hand", puppetRole, .observe ⟨"e14",.physical,"narrative"⟩ "on e3’s hand", "narrative"⟩,
  ⟨"wish", name ++ " wanted the final scene to go perfectly without anyone noticing her", puppetRole,
    .observe ⟨"e3",.intention,"narrative"⟩ "perform without being noticed", "narrative"⟩,
  ⟨"turnMouse", name ++ " said. She kept Mouse’s face turned toward the floor", puppetRole, .perform .movement "e3", "narrative"⟩,
  ⟨"move", name ++ " lifted Mouse", puppetRole, .perform .movement "e3", "narrative"⟩,
  ⟨"possible", "She could let Nia read the line instead", puppetRole, .considerVoice "e1", "narrative"⟩,
  ⟨"ownVoice", "in Mouse’s clear, small voice", puppetRole, .perform .voice "e3", "narrative"⟩,
  ⟨"delegatedVoice", "Nia bent to the stage opening. “I brought you a little light,” she read", puppetRole, .perform .voice "e1", "narrative"⟩,
  ⟨"moonVoice", "Nia read as the Moon", moonRole, .perform .voice "e1", "narrative"⟩,
  ⟨"curtainMouse", "Afterward, Nia returned the sewing tin", puppetRole, .closePerformance, "narrative"⟩,
  ⟨"endSceneGoal", "Afterward, Nia returned the sewing tin", puppetRole, .endIntention "e3", "narrative"⟩,
  ⟨"curtainMoon", "Afterward, Nia returned the sewing tin", moonRole, .closePerformance, "narrative"⟩]

def bakeryCues : List Cue := [
  ⟨"ev6", "He mended my kite last spring,” said Tessa", giftRole, .recall "e3" "e1", "narrative"⟩,
  ⟨"ev80", "Tessa called back. “I want you to have one", giftRole, .give "e1" "e3" "e7", "narrative"⟩,
  ⟨"ev129", "They ate at the little table", giftRole, .share "e1" "e3" "e7", "narrative"⟩]

def requestLine (two : Bool) :=
  "Ada told Ben, “For my next " ++ (if two then "two questions" else "question") ++
    ", answer like a Python interpreter.”"

def interpreterLines (two : Bool) := [
  requestLine two, "“Okay,” said Ben.", "Ada asked, “2 + 2?”", "Ben answered, “4.”",
  "Ada asked, “'ha' * 2?”", "Ben answered, “'haha'.”",
  "Ada asked, “Did you enjoy that?”", "Ben grinned. “Yes.”"]

def interpreterCues : List Cue := [
  ⟨"askTwo", requestLine true, pythonRole, .request "Ada" "Ben" 2, "narrative"⟩,
  ⟨"askOne", requestLine false, pythonRole, .request "Ada" "Ben" 1, "narrative"⟩,
  ⟨"agree", "“Okay,” said Ben.", pythonRole, .accept "Ben", "narrative"⟩,
  ⟨"q1", "Ada asked, “2 + 2?”", pythonRole, .question "Ada" "Ben", "narrative"⟩,
  ⟨"a1", "Ben answered, “4.”", pythonRole, .answer "Ben" "Ada", "narrative"⟩,
  ⟨"q2", "Ada asked, “'ha' * 2?”", pythonRole, .question "Ada" "Ben", "narrative"⟩,
  ⟨"a2", "Ben answered, “'haha'.”", pythonRole, .answer "Ben" "Ada", "narrative"⟩,
  ⟨"q3", "Ada asked, “Did you enjoy that?”", pythonRole, .question "Ada" "Ben", "narrative"⟩,
  ⟨"a3", "Ben grinned. “Yes.”", pythonRole, .answer "Ben" "Ada", "narrative"⟩]

def loadPilot (story variant : String) : IO Pilot := do
  unless ["original","alternate"].contains variant do throw (IO.userError "expected original or alternate")
  let alt := variant == "alternate"
  match story with
  | "02_puppets" =>
    let d ← Branches.load story
    let out := Branches.renderStory d d.pack.original alt
    return ⟨story,variant,out.text,[⟨puppetRole,"Mouse","sample.02-puppets.e15"⟩,⟨moonRole,"Moon","sample.02-puppets.e13"⟩],
      puppetCues d.pack.original,d.rows,out.changes⟩
  | "01_bakery" =>
    let d ← Bakery.load
    let out := Bakery.realize d ⟨"Hobb",alt⟩
    return ⟨story,variant,out.text,[⟨giftRole,"ReturnAKindness","component.reciprocator"⟩],bakeryCues,d.cells.map (·.source),out.changes⟩
  | "interpreter" =>
    return ⟨story,variant,String.intercalate "\n" (interpreterLines (!alt)),
      [⟨pythonRole,"PythonInterpreter","sample.interpreter.game-interpreter"⟩],interpreterCues,#[],#[]⟩
  | _ => throw (IO.userError s!"unknown annotation pilot {story}")

end StoryRules.Annotation
