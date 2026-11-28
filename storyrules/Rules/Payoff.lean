import Lean

namespace StoryRules.Payoff
open Lean

inductive Relation where
  | performer | watered | subjectDepicted | location | permission | participation | shadowVisible
  deriving Repr, BEq, DecidableEq, FromJson, ToJson

structure Slot where
  carrier : String
  relation : Relation
  deriving DecidableEq, BEq, ToJson

/-- A partial model of the ending. An unknown source value cannot satisfy a guard. -/
abbrev State := Slot → Option String

structure Edit where
  slot : Slot
  before : String
  after : String

def write (s : State) (atSlot : Slot) (value : String) : State :=
  fun q => if q = atSlot then some value else s q

def apply? (s : State) (e : Edit) : Option State :=
  if s e.slot == some e.before then some (write s e.slot e.after) else none

theorem preserves_other_slot (s : State) (e : Edit) (q : Slot) (h : q ≠ e.slot) :
    write s e.slot e.after q = s q := by simp [write, h]

theorem applied_value (s : State) (e : Edit) (h : s e.slot = some e.before) :
    (apply? s e).map (fun t => t e.slot) = some (some e.after) := by simp [apply?, h, write]

end StoryRules.Payoff
