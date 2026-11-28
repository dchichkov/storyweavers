import Annotation.Export

namespace StoryRules.Annotation.Bank
open Lean Corpus

def innerDialogue (args : List String) : IO Unit := do
  let id :: rest := args | throw (IO.userError "expected dialogue inner STORY [MARK]")
  let r ← load (← loadMixtureBasis) id (rest.contains "--houses")
  let rest := rest.erase "--houses"
  if rest == ["--json"] then IO.println (toJson r.mind).pretty; return
  unless r.mind.dialogueReviewed do throw (IO.userError s!"no reviewed inner dialogue in {id}")
  let beats := r.mind.events.filter fun e => e.kind == "dialogue" && (rest.isEmpty || rest == [e.id])
  if beats.isEmpty then throw (IO.userError "unknown dialogue mark")
  for e in beats do
    let name := ((r.context.basis.sampleProfiles.find? (·.locator == id ++ "/" ++ e.carrier)).map (·.name)).getD e.carrier
    IO.println s!"{name} · {e.id} · whitespace token {e.tokenIndex}"
    for b in e.voices do IO.println s!"  {b.stance.voice}: {b.stance.line}"
    IO.println s!"  → {e.focus.getD ""} {e.expression.getD ""}"

def run (args : List String) : IO Unit := do
  if args == ["check"] then check; return
  let basis ← loadMixtureBasis
  let rules ← SentenceInner.loadRules
  match args with
  | ["export"] =>
    for id in (← storyIds) do
      IO.println (showTrace (← SentenceInner.loadTelling basis rules id)).compress
  | cmd :: id :: rest =>
    unless (← storyIds).contains id do throw (IO.userError s!"unknown bank story {id}")
    queryTelling (← SentenceInner.loadTelling basis rules id) cmd rest
  | _ => throw (IO.userError "expected annotate bank check|export|trace|words|at")

end StoryRules.Annotation.Bank
