import StoryRules

namespace StoryRules.Annotation
open Lean

/-- Coordinates are half-open Unicode code point offsets into this telling. -/
structure Evidence where
  id : String
  start : Nat
  stop : Nat
  deriving Repr, BEq, ToJson, Inhabited

inductive Feature where
  | innerFocus | emoticon
  | enactedComponent (catalogId : String)
  | speechAct | physical | intention | proposedBy | opportunities | voice | movement
  | possibleVoice | target | budget | pendingQuestion | rememberedHelp | rememberer | offer | motive | lastEnactment | kernel | interpretation
  deriving Repr, DecidableEq, BEq, ToJson, Inhabited

def Feature.layer : Feature → Nat
  | .speechAct => 4 | .physical => 5 | .intention => 6
  | .emoticon | .rememberedHelp | .rememberer => 6 | .offer => 8 | .pendingQuestion => 4 | .kernel => 8 | .interpretation => 9 | _ => 7

/-- A role instance is shared across components. Each component has its own carrier.
    'context' distinguishes the actual performance from a quotation or simulation. -/
structure Key where
  subject : String
  feature : Feature
  context : String := "narrative"
  deriving Repr, DecidableEq, BEq, Inhabited

instance : ToJson Key where
  toJson k := Json.mkObj [("subject",toJson k.subject),("feature",toJson k.feature),
    ("context",toJson k.context),("layer",toJson k.feature.layer)]

structure Fact where
  key : Key
  value : String
  rule : String
  evidence : List Evidence
  deriving Repr, BEq, ToJson, Inhabited

structure ChangeAt where
  key : Key
  /-- none explicitly closes a binding. -/
  value : Option String
  rule : String
  evidence : List Evidence
  deriving Repr, BEq, ToJson, Inhabited

abbrev State := List Fact

def applyChange (s : State) (d : ChangeAt) : State :=
  let rest := s.filter (fun f => decide (f.key ≠ d.key))
  match d.value with
  | none => rest
  | some v => ⟨d.key, v, d.rule, d.evidence⟩ :: rest

def lookup (s : State) (k : Key) := s.find? (fun f => decide (f.key = k))

theorem different_binding_preserved (s : State) (d : ChangeAt) (k : Key) (h : d.key ≠ k) :
    lookup (applyChange s d) k = lookup s k := by
  have same : lookup (s.filter (fun f => decide (f.key ≠ d.key))) k = lookup s k := by
    induction s with
    | nil => rfl
    | cons a rest ih =>
      by_cases del : a.key = d.key
      · have miss : a.key ≠ k := del ▸ h
        simpa [lookup, List.filter_cons, del, miss, h] using ih
      · by_cases hit : a.key = k
        · simp [lookup, hit, Ne.symm h]
        · simpa [lookup, List.filter_cons, del, hit] using ih
  cases hv : d.value with
  | none => simpa [applyChange, hv] using same
  | some v => simpa [applyChange, hv, lookup, h] using same

structure Revision where
  /-- A later interpretation of a bounded earlier passage. -/
  start : Nat
  stop : Nat
  fact : Fact
  deriving BEq, ToJson

structure Step where
  cue : Evidence
  changes : List ChangeAt
  revisions : List Revision := []
  deriving BEq, ToJson

def visible (t : Nat) (steps : List Step) := steps.filter (·.cue.stop ≤ t)

def causal (t : Nat) (steps : List Step) : State :=
  (visible t steps).foldl (fun s e => e.changes.foldl applyChange s) []

theorem future_steps_preserve_prefix (t : Nat) (a b : List Step)
    (later : ∀ e ∈ b, t < e.cue.stop) : causal t (a ++ b) = causal t a := by
  have hb : visible t b = [] := by
    apply List.filter_eq_nil_iff.mpr
    intro e he
    simp [Nat.not_le.mpr (later e he)]
  unfold visible at hb
  simp [causal, visible, List.filter_append, hb]

def retrospective (t : Nat) (steps : List Step) : List Fact :=
  (steps.flatMap (·.revisions)).filterMap fun r =>
    if r.start ≤ t && t < r.stop then some r.fact else none

/-- Retain grounding spans for every premise used by a rule. -/
def delta (k : Key) (v : Option String) (rule : String) (cue : Evidence)
    (premises : List Fact := []) : ChangeAt :=
  ⟨k, v, rule, ((premises.flatMap (·.evidence)) ++ [cue]).eraseDups⟩

end StoryRules.Annotation
