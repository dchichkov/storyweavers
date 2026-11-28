import Rules.Corpus

namespace StoryRules.Prototypes
open Lean Corpus

structure Binding where
  telling : String
  channels : Array String
  deriving FromJson, ToJson

structure Member where
  id : String
  relation : String
  parts : Nat
  bindings : Array Binding := #[]
  deriving FromJson, ToJson

structure Quotation where
  text : String
  source : String
  locator : String
  kind : String := "attributed"
  signal : String := ""
  replyTo : String := ""
  cues : Array String := #[]
  requiresAny : Array String := #[]
  expression : String := ""
  deriving ToJson, Inhabited

instance : FromJson Quotation where
  fromJson? j := do
    -- Published excerpts predate dialogue metadata. Defaults apply only to absent keys.
    let fields := (toJson ({ text := "", source := "", locator := "" } : Quotation)).mergeObj j
    return {
      text := ← j.getObjValAs? String "text", source := ← j.getObjValAs? String "source"
      locator := ← j.getObjValAs? String "locator", kind := ← fields.getObjValAs? String "kind"
      signal := ← fields.getObjValAs? String "signal", replyTo := ← fields.getObjValAs? String "replyTo"
      cues := ← fields.getObjValAs? (Array String) "cues"
      requiresAny := ← fields.getObjValAs? (Array String) "requiresAny"
      expression := ← fields.getObjValAs? String "expression" }

structure Profile where
  index : Nat
  id : String
  name : String
  aliases : Array String
  collection : String
  origin : String
  year : Option Int
  yearKind : String
  age : Option String
  gender : Option String
  domains : Array String
  memes : Array String
  roleFacets : Array String
  activationCue : Option String
  mixture : Array Member
  evidence : String
  sources : Array String
  locator : String
  quotes : Array Quotation
  deriving FromJson, ToJson

def edition := "storyrules.prototypes.v4"
def editionSize := 1040

def groups := ["component","sample","book","greek","biblical","politician","practitioner"]

def load : IO (Array Profile) := do
  let raw ← IO.FS.readFile "Prototypes/catalog.json"
  liftResult (Json.parse raw >>= fromJson?)

private def nonblank (s : String) : Bool := !s.trim.isEmpty

def check (rows : Array Profile) : Except String Unit := do
  require (rows.size == editionSize) s!"expected {editionSize} catalog entries"
  let mut seen : Std.HashSet String := ∅
  for r in rows do
    require (r.index == seen.size) s!"out-of-order prototype index at {r.id}"
    require (!seen.contains r.id) s!"duplicate id {r.id}"
    seen := seen.insert r.id
    require (groups.contains r.collection && r.id.startsWith (r.collection ++ "."))
      s!"invalid collection for {r.id}"
    require ([r.name,r.origin,r.evidence,r.locator,r.yearKind].all nonblank &&
      !r.memes.isEmpty && r.memes.all nonblank && !r.domains.isEmpty && !r.sources.isEmpty &&
      r.sources.all nonblank) s!"incomplete profile {r.id}"
    require ((r.collection == "component") == r.mixture.isEmpty) s!"invalid mixture in {r.id}"
    require ((r.mixture.toList.map (·.id)).eraseDups.length == r.mixture.size)
      s!"duplicate mixture member in {r.id}"
    require ((r.quotes.filter (·.kind == "authored") |>.map (·.text) |>.toList.eraseDups.length) ≥ 2)
      s!"expected two distinct authored sayings for {r.id}"
    for q in r.quotes do
      require (nonblank q.text && nonblank q.locator && (if q.kind == "authored" then
        q.source == "Storyrules" && q.locator.startsWith (r.id ++ "/saying/")
        else q.kind == "attributed" && r.sources.contains q.source)) s!"unattributed quote in {r.id}"
  -- Edges to named performances must terminate in component-only profiles. Checking
  -- the entire graph keeps the mixture expandable when editors add new references.
  let mut doneIds : Std.HashSet String := ∅
  for _ in [:rows.size] do
    let before := doneIds.size
    for r in rows do
      if doneIds.contains r.id then continue
      for m in r.mixture do
        require (seen.contains m.id && m.parts > 0 &&
          ["component","portrays","candidate_motive"].contains m.relation) s!"invalid edge {r.id} -> {m.id}"
        require (m.bindings.all (fun b => nonblank b.telling && !b.channels.isEmpty && b.channels.all nonblank))
          s!"invalid scoped binding in {r.id}"
        if m.relation != "component" then
          require (!m.bindings.isEmpty) s!"missing portrayal or motive evidence scope in {r.id}"
        if m.relation == "component" then
          require (m.id.startsWith "component.") s!"unregistered component {m.id}"
      if r.mixture.all (fun m => doneIds.contains m.id) then doneIds := doneIds.insert r.id
    if doneIds.size == before then break
  require (doneIds.size == rows.size) "cyclic mixture"
  for g in groups do require (rows.any (·.collection == g)) s!"empty collection {g}"

def run (args : List String) : IO Unit := do
  let rows ← load
  match args with
  | ["check"] =>
    liftResult (check rows)
    for g in groups do IO.println s!"{g}: {(rows.filter (·.collection == g)).size}"
  | ["show",id] =>
    let some r := rows.find? (·.id == id) | throw (IO.userError s!"unknown prototype {id}")
    IO.println (toJson r).pretty
  | ["users",id] =>
    unless rows.any (·.id == id) do throw (IO.userError s!"unknown prototype {id}")
    for r in rows do
      for m in r.mixture do
        if m.id == id then IO.println s!"{r.id}  {r.name}  ({m.relation})"
  | ["find",query] =>
    unless nonblank query do throw (IO.userError "enter a name, alias or ID")
    let q := query.toLower
    for r in rows do
      if (r.aliases.push r.name |>.push r.id).any (fun s => (s.toLower.splitOn q).length > 1) then
        IO.println s!"{r.id}  {r.name}  ({r.origin})"
  | _ => throw (IO.userError "expected prototypes check | find TEXT | show ID | users ID")

end StoryRules.Prototypes
