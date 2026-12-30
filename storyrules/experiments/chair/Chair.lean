import Annotation.Catalog

/-!
From storyrules, run `lake env lean --run experiments/chair/Chair.lean` after `lake build`.

What does the ordinary object sense of *chair* let a story take for granted?
Try replacing the noun while keeping a later sentence. Different continuations
read different coordinates. These are authored expectations about a design.
The current condition of an individual object needs its own evidence.
-/

namespace StoryRules.Chair
open Lean Annotation Corpus

inductive Trait where
  | madeForSitting | onePlace | sharedSurface | supportsBack | folds | mobility | storage
  deriving BEq, ToJson

abbrev Profile := List Trait

def chair : Profile := [.madeForSitting, .onePlace, .supportsBack]
def stool : Profile := [.madeForSitting, .onePlace]
def bench : Profile := [.madeForSitting, .sharedSurface, .supportsBack]
def crate : Profile := [.storage]
def wheelchair : Profile := .mobility :: chair
def backedBarstool : Profile := stool ++ [.supportsBack]

/-- Each query names just the defaults its continuation needs.
    A missing coordinate withholds the prediction. It never proves impossibility. -/
inductive Cue where
  | offerSeat       -- “Have a seat.”
  | countPlaces     -- “One for each guest.”
  | leanBack        -- “She rested her shoulders against its back.”
  | foldUp          -- “He folded it up.”
  | ride            -- “He rolled away in it.”
  deriving BEq, ToJson

def needs : Cue → Profile
  | .offerSeat   => [.madeForSitting]
  | .countPlaces => [.madeForSitting, .onePlace]
  | .leanBack    => [.madeForSitting, .supportsBack]
  | .foldUp      => [.folds]
  | .ride        => [.madeForSitting, .mobility]

def predicts (p : Profile) (c : Cue) : Bool := (needs c).all p.contains

def continuations (p : Profile) : List Cue :=
  [.offerSeat, .countPlaces, .leanBack, .foldUp, .ride].filter (predicts p)

def plannedPlaces (p : Profile) (units : Nat) : Option Nat :=
  if predicts p .countPlaces then some units else none

/-- Read the embedding backwards. What is the smallest profile that licenses
    both “one per guest” and “they leaned against the backs”? More specific
    designs can satisfy the same test. This is a claim about the authored cues. -/
theorem chair_profile (p : Profile) :
    (predicts p .countPlaces && predicts p .leanBack) = chair.all p.contains := by
  simp [predicts, needs, chair, Bool.and_assoc, Bool.and_left_comm, Bool.and_comm]

#guard ([Cue.countPlaces, .leanBack].flatMap needs).eraseDups == chair
#guard continuations chair == [.offerSeat, .countPlaces, .leanBack]
#guard continuations stool == [.offerSeat, .countPlaces]
#guard continuations bench == [.offerSeat, .leanBack]
#guard continuations crate == []
#guard continuations wheelchair == continuations chair ++ [.ride]
#guard continuations (.folds :: chair) == continuations chair ++ [.foldUp]
-- The probe cannot choose the usual English name for these two designs.
#guard continuations backedBarstool == continuations chair
#guard plannedPlaces chair 6 == some 6 && plannedPlaces stool 6 == some 6
#guard plannedPlaces bench 6 == none

/-- A check for a specific actor and object in the current scene. All three
    observations concern this binding. A0692 asks about physical suitability.
    Reservation, permission and actual occupancy are separate questions. -/
structure Fit where
  entity_id : String
  actor : String
  scope_id : String
  accommodatesBody : Option Bool := none
  stable : Option Bool := none
  bearsWeight : Option Bool := none

def sittable (f : Fit) : Option Bool :=
  let evidence := [f.accommodatesBody, f.stable, f.bearsWeight]
  if evidence.contains (some false) then some false
  else if evidence.all (· == some true) then some true
  else none

/-- The design can suggest a plan in the absence of physical evidence.
    Only the latter can confirm or rule out physical fit for this actor. -/
inductive Basis where
  | byDesign | supported | ruledOut | unknown
  deriving BEq, ToJson

def seatingPlan (p : Profile) (f : Fit) : Basis :=
  match sittable f with
  | some true => .supported
  | some false => .ruledOut
  | none => if predicts p .offerSeat then .byDesign else .unknown

/-- Emit only supported candidates, in the catalog's correlated payload format. -/
def candidate (f : Fit) : Json :=
  match sittable f with
  | none => Json.mkObj []
  | some ok => Json.mkObj [("affordance_sitting", Json.mkObj [
      ("entity_id", toJson f.entity_id), ("scope_id", toJson f.scope_id),
      ("assertion_status", toJson "candidate"),
      ("value", Json.mkObj [("actor", toJson f.actor), ("sittable", toJson ok)])])]

def bare : Fit := ⟨"c", "Lily", "s0", none, none, none⟩
def broken : Fit := { bare with bearsWeight := some false }
def soundCrate : Fit := ⟨"box", "Lily", "s0", some true, some true, some true⟩

#guard sittable bare == none
#guard sittable broken == some false
#guard sittable soundCrate == some true
#guard sittable { soundCrate with actor := "Max", accommodatesBody := none } == none
#guard seatingPlan chair bare == .byDesign && seatingPlan chair broken == .ruledOut
#guard seatingPlan crate { bare with entity_id := "box" } == .unknown
#guard seatingPlan crate soundCrate == .supported

/-- Catalog coordinates describe the noun sense. The profile adds a local
    one-place convention. Neither layer binds a sitter or asserts an event. -/
def lexical : Json := Json.mkObj [
  ("lemma", toJson "chair"), ("pos", toJson "n"), ("lexical_sense_id", toJson "chair.n.seat"),
  ("lexical_hypernyms", toJson ["seat"]), ("lexical_supersense", toJson "noun.artifact"),
  ("lexical_countability", toJson "count"), ("lexical_animacy_expectation", toJson "inanimate"),
  ("lexical_part_types", toJson ["seat", "back"])]

/-- Museum's two supports are drawn from the original six. Being a support
    does not itself tell us whether a visitor may still sit there. -/
def museum (rows : Array Json) : Except String Json := do
  require (rows.size > 329) "incomplete Museum annotations"
  let total ← rows[50]!.getObjVal? "quantity_total"
  let part ← rows[329]!.getObjVal? "quantity_part"
  let units ← total.getObjValAs? Nat "value"
  let used ← part.getObjValAs? Nat "part_count"
  let group ← rows[52]!.getObjValAs? String "entity_id"
  let pair ← rows[329]!.getObjValAs? String "entity_id"
  require ((← total.getObjValAs? String "domain") == group &&
    (← total.getObjValAs? String "unit") == "chairs" &&
    (← rows[52]!.getObjValAs? String "lemma") == "chair" &&
    (← rows[329]!.getObjValAs? String "lemma") == "chair" &&
    (← part.getObjValAs? String "whole") == group &&
    (← part.getObjValAs? String "part") == pair &&
    (← part.getObjValAs? Nat "whole_count") == units &&
    (← rows[329]!.getObjValAs? String "role") == "supports" &&
    (← rows[327]!.getObjValAs? Nat "cardinal_value") == used &&
    units == 6 && used == 2) "Museum group, role or counts changed"
  return Json.mkObj [("story", toJson "16_museum"), ("whole", toJson group), ("part", toJson pair),
    ("nominalPlaces", toJson (plannedPlaces chair units)),
    ("ifSupportsReserved", toJson (plannedPlaces chair (units - used))),
    ("ifStoolsInstead", toJson (plannedPlaces stool units)),
    ("ifBenchesInstead", toJson (plannedPlaces bench units))]

end StoryRules.Chair

open Lean StoryRules.Annotation StoryRules.Corpus StoryRules.Chair in
def main : IO Unit := do
  let catalog ← loadCatalog
  for (key, _) in (← liftResult lexical.getObj?).toList do
    unless catalog.contains key do throw (IO.userError s!"unknown catalog key: {key}")
  unless catalog.get? "affordance_sitting" == some ("A0692", 5) do
    throw (IO.userError "missing world feature A0692")
  IO.println (Json.mkObj [("lexical", lexical), ("design", toJson chair),
    ("defaults", toJson (continuations chair))]).compress
  for (name, p, f) in [("unexamined chair", chair, bare), ("broken chair", chair, broken),
      ("upturned crate", crate, soundCrate)] do
    IO.println (Json.mkObj [("case", toJson name), ("defaults", toJson (continuations p)),
      ("seatingPlan", toJson (seatingPlan p f)), ("world", candidate f)]).compress
  let lines ← IO.FS.lines (sourceRoot / "annotations/16_museum/annotations.jsonl")
  let rows ← lines.mapM fun line => liftResult (Json.parse line)
  IO.println (← liftResult (museum rows)).compress
