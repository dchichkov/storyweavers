import Rules.Corpus

namespace StoryRules.Annotation
open Lean Corpus

def layers := ["word", "grammar", "reference", "eventAndScope", "world",
  "mind", "embodiedMemeplex", "kernel", "interpretation"]

/-- A primary owner for each historical feature. Stable catalog IDs, types and
    original families remain available for consumers that need finer divisions. -/
def layerOf? (family key : String) : Option Nat := do
  match family with
  | "identity_annotation" =>
    if ["lemma","lexical_sense_id"].contains key then return 1
    if key == "pos" then return 2
    if ["event","event_id","event_type","actor","actor_id","recipient_id","role","factuality",
        "patients","instruments","scope_id","assertion_status","evidence_source_id"].contains key then return 4
    if key == "location" then return 5
    return 3
  | "lexical_semantics" => return 1
  | "constituent_state" | "grammatical_relations" | "valency_expectations" | "inflection_agreement"
  | "nominal_constructions" | "verbal_constructions" | "clause_scope"
  | "interrogative_relative_coordination" => return 2
  | "reference_resolution" | "contextual_retrieval" | "discourse_cohesion" => return 3
  | "logical_semantics" | "dialogue_communication" | "temporal_semantics" | "semantic_evidence"
  | "world.event_structure" => return 4
  | "quantity_measurement" | "social_relations" | "world.spatial" | "world.motion"
  | "world.containment_access" | "world.possession_transfer" | "world.object_state"
  | "world.material_affordance" => return 5
  | "epistemic_attitude" | "goals_intentions" | "affect_appraisal" | "reasoning_memory" => return 6
  | "world.causality" => return 8
  | "narrative_perspective" =>
    if ["narrative_scene_id","narrative_thread_id","narrative_thread_status","narrative_problem_id",
        "narrative_goal_link"].contains key then return 8
    return 9
  | _ => none

abbrev Catalog := Std.TreeMap String (String × Nat)

def loadCatalog : IO Catalog := do
  let lines ← IO.FS.lines "../storyformers/catalog/attributes.jsonl"
  let mut catalog : Catalog := ∅
  for line in lines do
    let j ← liftResult (Json.parse line)
    let k ← liftResult (j.getObjValAs? String "key")
    let id ← liftResult (j.getObjValAs? String "id")
    let family ← liftResult (j.getObjValAs? String "family")
    let some l := layerOf? family k | throw (IO.userError s!"unmapped feature family {family}")
    if catalog.contains k then throw (IO.userError s!"duplicate feature {k}")
    catalog := catalog.insert k (id,l)
  return catalog

/-- Preserve uncatalogued extension fields alongside grouped catalog values.
    These reviewed records always belong to the whole-story view. -/
def liftRow (catalog : Catalog) (row : Json) : Except String Json := do
  let mut grouped : Std.TreeMap Nat (List (String × Json)) := ∅
  let mut extra := []
  let mut span := []
  for (k,v) in (← row.getObj?).toList do
    if ["index","token","start","end","kind","position","word_index"].contains k then
      span := (k,v) :: span
    else if let some (id,l) := catalog.get? k then
      grouped := grouped.insert l ((id,v) :: (grouped.get? l).getD [])
    else extra := (k,v) :: extra
  return Json.mkObj (span ++ [("wholeStoryLayers",Json.mkObj (grouped.toList.map fun (l,fs) =>
    (layers[l-1]!,Json.mkObj fs))),("sourceExtensions",Json.mkObj extra)])

def sourceRecords (id : String) : IO (Array Json) := do
  let dirs ← (sourceRoot / "annotations").readDir
  unless dirs.any (·.fileName == id) do throw (IO.userError s!"unknown source story {id}")
  let lines ← IO.FS.lines (sourceRoot / "annotations" / id / "annotations.jsonl")
  let c ← loadCatalog
  lines.mapM fun l => liftResult (Json.parse l >>= liftRow c)

end StoryRules.Annotation
