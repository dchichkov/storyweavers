import StoryRules

namespace StoryRules.Corpus
open Lean

def sourceRoot : System.FilePath :=
  "../storyformers/runs/catalog_annotation_20261107"

def require (p : Bool) (msg : String) : Except String Unit :=
  if p then .ok () else .error msg

def liftResult {α : Type} : Except String α → IO α
  | .ok x => pure x
  | .error msg => throw (IO.userError msg)

structure Change where
  sourceIndex : Nat
  sourceStart : Nat
  sourceEnd : Nat
  outputStart : Nat
  outputEnd : Nat
  before : String
  after : String
  deriving ToJson

structure Realization where
  text : String
  changes : Array Change
  deriving ToJson

structure Answer where
  question : String
  answer : String
  evidence : List Nat
  deriving ToJson

/-- Apply the exported changes in reverse, independently of the slot renderer.
    Indexing by Unicode code points matches the original start/end convention. -/
def replayEdits (source : String) (edits : Array Change) : Except String String := do
  let mut chars := source.toList.toArray
  let mut previous := chars.size
  for e in edits.reverse do
    require (e.sourceStart < e.sourceEnd && e.sourceEnd ≤ previous) "overlapping patches"
    require (String.mk (chars.extract e.sourceStart e.sourceEnd).toList == e.before)
      "patch before-text mismatch"
    chars := (chars.extract 0 e.sourceStart ++ e.after.toList.toArray) ++
      chars.extract e.sourceEnd chars.size
    previous := e.sourceStart
  let mut prevOutput := 0
  for e in edits do
    require (prevOutput ≤ e.outputStart && e.outputStart ≤ e.outputEnd &&
      e.outputEnd ≤ chars.size &&
      String.mk (chars.extract e.outputStart e.outputEnd).toList == e.after)
      "patch after-text or output coordinates mismatch"
    prevOutput := e.outputEnd
  return String.mk chars.toList

def readRows (text lines : String) : Except String (Array SourceToken) := do
  let mut rows : Array SourceToken := #[]
  let mut pos := 0
  for line in lines.splitOn "\n" do
    if !line.isEmpty then
      let json ← Json.parse line
      let r ← fromJson? (α := SourceToken) json
      require (r.index == rows.size && r.start == pos && r.end == pos + r.token.length)
        s!"non-contiguous source index or offset at {r.index}"
      rows := rows.push r
      pos := r.end
  require (String.join (rows.toList.map (·.token)) == text) "source reconstruction failed"
  return rows

end StoryRules.Corpus
