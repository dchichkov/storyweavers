import Annotation.Check
import Annotation.Bank

namespace StoryRules.Annotation
open Lean Corpus

def annotationMain (args : List String) : IO Unit := do
  match args with
  | "bank" :: rest => Bank.run rest
  | ["baseline",story] =>
    let basis ← loadMixtureBasis
    let ctx ← liftResult (prepareMixture basis story [])
    IO.println ((mixtureJson basis (sparseCharacters ctx ctx.initial)).setObjVal!
      "authoredBackgrounds" (toJson ctx.backgrounds)).pretty
  | ["check"] => checkAnnotations
  | ["lift",id] => for r in (← sourceRecords id) do IO.println r.compress
  | ["export"] =>
    let basis ← loadMixtureBasis
    let rules ← SentenceInner.loadRules
    for id in ["01_bakery","02_puppets","interpreter"] do
      for v in ["original","alternate"] do
        IO.println (showTrace (← SentenceInner.loadTelling basis rules id v)).compress
  | ["catalog"] =>
    for (key,(id,layer)) in (← loadCatalog).toList do
      IO.println (Json.mkObj [("id",toJson id),("key",toJson key),("layer",toJson layers[layer-1]!)]).compress
  | command :: id :: variant :: rest =>
    queryTelling (← SentenceInner.loadTelling (← loadMixtureBasis) (← SentenceInner.loadRules) id variant) command rest
  | _ => throw (IO.userError "expected annotate check|catalog|lift STORY|trace|words|at STORY VARIANT ...")

end StoryRules.Annotation
