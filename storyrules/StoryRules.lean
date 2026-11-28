import Lean

namespace StoryRules
open Lean

/-- Source positions are indices into the lossless token stream, including whitespace. -/
structure SourceToken where
  index : Nat
  token : String
  start : Nat
  «end» : Nat
  entity_id : Option String := none
  event_id : Option String := none
  scope_id : Option String := none
  word_index : Option Nat := none
  deriving FromJson, Inhabited

inductive Surface where
  | literal | surname | uppercaseSurname | possessiveSurname | inscriptionLetter
  deriving DecidableEq, Repr

/-- A reviewed instruction on a single source token when evidence is withdrawn. -/
inductive OnWithdrawal where
  | keep | remove | replace (text : String)
  deriving DecidableEq, Repr

structure Cell where
  source : SourceToken
  form : Surface
  onWithdrawal : OnWithdrawal

structure Variant where
  surname : String
  withdraw : Bool
  deriving Repr, DecidableEq

def rename (v : Variant) (name : String) : Variant := { v with surname := name }
def withdrawEvidence (v : Variant) : Variant := { v with withdraw := true }

/-- Pronunciations and meanings are reviewed lexical evidence; missing entries
    do not discharge a protected use. Features refer to this particular story. -/
structure NameEntry where
  spelling : String
  rhyme : Option String := none
  meaning : Option String := none
  deriving Repr

inductive ProtectedUse where
  | initial | rhyme | meaning
  deriving DecidableEq, Repr

def nameValue (entry : NameEntry) : ProtectedUse → Option String
  | .initial => entry.spelling.toUpper.toList.head?.map (fun c => String.singleton c)
  | .rhyme => entry.rhyme
  | .meaning => entry.meaning

def preservesUse (old new : NameEntry) (use : ProtectedUse) : Bool :=
  (nameValue old use).isSome && nameValue old use == nameValue new use

def permitsRename (uses : List ProtectedUse) (old new : NameEntry) : Bool :=
  uses.all (preservesUse old new)

theorem protected_use_checked (uses : List ProtectedUse) (old new : NameEntry)
    (ok : permitsRename uses old new = true) {u : ProtectedUse} (used : u ∈ uses) :
    preservesUse old new u = true := (List.all_eq_true.mp ok) u used

def finalLetter (name : String) : String :=
  String.mk ((name.toUpper.toList.getLast?).toList)

def Surface.render (form : Surface) (original name : String) : String :=
  match form with
  | .literal => original
  | .surname => name
  | .uppercaseSurname => name.toUpper
  | .possessiveSurname => name ++ "’s"
  | .inscriptionLetter => finalLetter name

def visible (c : Cell) (withdraw : Bool) : Bool :=
  !(withdraw && c.onWithdrawal == .remove)

def render (v : Variant) (c : Cell) : String :=
  if v.withdraw then
    match c.onWithdrawal with
    | .remove => ""
    | .replace s => s
    | .keep => c.form.render c.source.token v.surname
  else c.form.render c.source.token v.surname

inductive Kernel where
  | recallHelp | inscribe | damage | offerGift | notice | shareGift
  deriving Repr, BEq, ToJson

/-- Actor, counterpart and object are story-local physical entity IDs. The
    sidecar supplies semantic roles that the original event schema omits. -/
structure Occurrence where
  kind : Kernel
  eventId : String
  anchor : Nat
  actor : Option String
  counterpart : Option String
  object : String
  scope : String
  factuality : String
  deriving Repr, ToJson

def activeTrace (cells : Array Cell) (frames : List Occurrence) (v : Variant) :
    List Occurrence :=
  frames.filter fun f =>
    match cells[f.anchor]? with
    | some c => visible c v.withdraw
    | none => false

/-- Witnesses are reader-visible mentions, in discourse order. The helping
    action itself can have happened before the narrated time (a flashback). -/
structure Reading where
  help : Occurrence
  gift : Occurrence
  sharing : Occurrence
  deriving Repr

def Reading.witnesses (r : Reading) := [r.help, r.gift, r.sharing]

def recollections (trace : List Occurrence) :=
  trace.filter fun e => e.kind == .recallHelp && e.actor.isSome && e.counterpart.isSome

def reciprocity? (trace : List Occurrence) : Option Reading :=
  (recollections trace).findSome? fun h =>
    trace.findSome? fun g => do
      guard (g.kind == .offerGift && h.anchor < g.anchor &&
        g.actor == h.counterpart && g.counterpart == h.actor)
      let s ← trace.find? fun s =>
        s.kind == .shareGift && g.anchor < s.anchor && s.object == g.object &&
        s.actor == g.actor && s.counterpart == g.counterpart
      return ⟨h, g, s⟩

theorem no_recollection_no_reciprocity (t : List Occurrence) (h : recollections t = []) :
    reciprocity? t = none := by simp [reciprocity?, h]

/-- Qualitative, source-evidenced changes. An actor can remember help before
    making an offer; the surviving physical cake can carry the gift either way. -/
structure Manifestation where
  eventId : String
  carrier : String
  effect : String
  deriving ToJson

def manifestation (o : Occurrence) : Option Manifestation := do
  let (carrier, effect) ← match o.kind with
    | .recallHelp => o.counterpart.map (fun id => (id, "recalls receiving help"))
    | .inscribe => some (o.object, "bears the recipient’s birthday message")
    | .damage => some (o.object, "the inscription’s final letter becomes a squiggle")
    | .offerGift => o.actor.map (fun id => (id, "expresses the wish to give the cake"))
    | .notice => o.actor.map (fun id => (id, "jokes about the damaged inscription"))
    | .shareGift => some (o.object, "is shared by giver and recipient")
  return ⟨o.eventId, carrier, effect⟩

/-- Renaming preserves which evidence and grounded kernel occurrences survive. -/
theorem rename_preserves_trace (cells : Array Cell) (frames : List Occurrence)
    (v : Variant) (name : String) :
    activeTrace cells frames (rename v name) = activeTrace cells frames v := rfl

theorem rename_preserves_reciprocity (cs : Array Cell) (fs : List Occurrence)
    (v : Variant) (name : String) :
    reciprocity? (activeTrace cs fs (rename v name)) =
      reciprocity? (activeTrace cs fs v) := rfl

theorem rename_commutes_with_withdrawal (v : Variant) (name : String) :
    rename (withdrawEvidence v) name = withdrawEvidence (rename v name) := rfl

theorem rename_preserves_literal (v : Variant) (name : String) (c : Cell)
    (h : c.form = .literal) : render (rename v name) c = render v c := by
  simp [render, rename, h, Surface.render]

theorem letter_agrees_with_inscription (name original : String) :
    Surface.render .inscriptionLetter original name =
      String.mk ((Surface.render .uppercaseSurname original name).toList.getLast?).toList := rfl

end StoryRules
