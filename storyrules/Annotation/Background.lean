import Prototypes.Registry

namespace StoryRules.Annotation
open Lean Corpus Prototypes

/-- Editorial casting, separate from observed speech and action. The first three
    names are prevalent at the opening. The remainder are available for recruitment. -/
structure Background where
  carrier : String
  stage : String
  basis : String
  models : Array String
  deriving FromJson, ToJson, Inhabited

def Background.baseline (rank : Nat) : Nat := 3 - rank

private def readBackgroundJson (name : String) : IO Json := do
  let raw ← IO.FS.readFile (System.FilePath.mk "Annotation/Background" / (name ++ ".json"))
  liftResult (Json.parse raw)

def Background.validate (b : Background) (byId : Std.HashMap String Profile)
    (routes : Std.HashMap String String) : Except String Unit := do
  require (!b.carrier.isEmpty && !b.basis.trim.isEmpty) "background lacks carrier or casting rationale"
  if ["insufficientEvidence","animal","performedRole"].contains b.stage then
    require b.models.isEmpty s!"unexpected inner cast for {b.carrier}"
    return
  require (["readAloud","school","ageUnstated","adult"].contains b.stage &&
    b.models.size ≥ 10 && b.models.toList.eraseDups.length == b.models.size)
    s!"invalid stage or incomplete named cast for {b.carrier}"
  for id in b.models do
    let some r := byId.get? id | throw s!"unknown background model {id}"
    require (["book","greek","biblical","politician","practitioner"].contains r.collection)
      s!"expected an external named model for {b.carrier}: {id}"
    if b.stage == "adult" then continue
    let route := (routes.get? id).getD ""
    let suitable := route == "readAloud" || (b.stage == "school" &&
      ["childrensFiction","childrensNonfiction"].contains route)
    require (suitable && r.collection != "politician") s!"{id}: unsuitable exposure for {b.stage}"

def loadBackgrounds (rows : Array Profile) : IO (Std.HashMap String (Array Background)) := do
  let byId := Std.HashMap.ofList (rows.toList.map fun p => (p.id,p))
  let mut routes : Std.HashMap String String := ∅
  for (id,value) in (← liftResult (← readBackgroundJson "exposure").getObj?).toList do
    let route ← liftResult value.getStr?
    routes := routes.insert id route
    let some profile := byId.get? id | throw (IO.userError s!"unknown exposure model {id}")
    let valid := match route with
      | "readAloud" | "childrensFiction" => ["book","greek","biblical"].contains profile.collection
      | "childrensNonfiction" => profile.collection == "practitioner"
      | _ => false
    unless valid do
      throw (IO.userError s!"unknown background exposure {id}/{route}")
  let stories := ((rows.filter (·.collection == "sample")).toList.map
    (fun p => (p.locator.splitOn "/").head!)).eraseDups
  let mut result := ∅
  for story in stories do
    let records ← liftResult (fromJson? (α := Array Background) (← readBackgroundJson story))
    unless (records.toList.map (·.carrier)).eraseDups.length == records.size do
      throw (IO.userError s!"{story}: duplicate background carrier")
    for b in records do
      if let .error msg := b.validate byId routes then throw (IO.userError s!"{story}/{b.carrier}: {msg}")
    result := result.insert story records
  return result

end StoryRules.Annotation
