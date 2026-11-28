import Prototypes.Registry

namespace StoryRules.Standalone
open Lean Prototypes Corpus

def resolve (rows : Array Profile) (name : String) : Except String Profile := do
  let query := name.trim.toLower
  let hits := rows.filter fun r => (r.aliases.push r.id |>.push r.name).any (fun s => s.toLower == query)
  match hits.toList with
  | [r] => return r
  | [] => throw s!"unknown role '{name}', try prototypes find {name}"
  | _ => throw s!"ambiguous role '{name}', choose an ID: {String.intercalate ", " (hits.toList.map (·.id))}"

private def words (s : String) : List String :=
  (s.toLower.split (fun c => !c.isAlphanum)).filter (!·.isEmpty)

private def content (s : String) : List String :=
  let common := words "that this there their would could should where when which what with your have from will they them then does were into some shall first just before after every about something"
  (words s).filter (fun w => w.length > 3 && !common.contains w) |>.eraseDups

structure Turn where
  speaker : String
  roleId : String
  line : Quotation
  expression : String
  leadIn : String := ""
  invitation : String := ""
  deriving ToJson

private def expression (q : Quotation) : String :=
  if !q.expression.isEmpty then q.expression
  else if q.text.endsWith "?" then ":thinking:"
  else ""

private def cueFits (q : Quotation) (scene : List String) : Bool :=
  (q.cues.isEmpty || q.cues.any scene.contains) &&
    (q.requiresAny.isEmpty || q.requiresAny.any scene.contains)

private def canAnswer (q : Quotation) (other : Profile) (scene : List String) : Bool :=
  !q.signal.isEmpty && other.quotes.any (fun next => next.replyTo == q.signal && cueFits next scene)

/-- Pick an opener, a reply to the preceding move, or the second motto of an exchange. -/
private def selectLine (r other : Profile) (scene : List String) (turns : Array Turn)
    (seed : Nat) (answering : Bool) (question : Option Bool := none) : Option Quotation := Id.run do
  let previous := turns.back?.map (·.line)
  let mut best : Option (Nat × Quotation) := none
  for q in r.quotes.toList.rotateLeft seed do
    if question.any (· != q.text.endsWith "?") then continue
    if !cueFits q scene || turns.any (fun t => t.roleId == r.id && t.line.text == q.text) then continue
    if answering then
      if q.replyTo.isEmpty || !previous.any (·.signal == q.replyTo) then continue
    else if !q.replyTo.isEmpty then continue
    let lexical := ((content q.text).filter scene.contains).length
    let shared := previous.map (fun prev => ((content q.text).filter (content prev.text).contains).length)
    let score := 40 * (q.cues.toList.filter scene.contains).length + 5 * lexical +
      3 * shared.getD 0 + (if canAnswer q other scene then 8 else 0) +
      (if q.text.endsWith "?" == (seed % 2 == 1) then 2 else 0) + (if q.kind == "authored" then 1 else 0)
    if best.all (fun b => b.1 < score) then best := some (score,q)
  return best.map Prod.snd

private def turn (r : Profile) (q : Quotation) : Turn :=
  {speaker := r.name, roleId := r.id, line := q, expression := expression q}

def generate (a b : Profile) (context : String) (seed : Nat := 0) : Except String (Array Turn) := do
  require (a.id != b.id) "choose two distinct roleplay characters"
  let scene := words context
  let some opener := selectLine a b scene #[] seed false | throw s!"missing opener for {a.id}"
  let mut turns := #[turn a opener]
  for (speaker,partner) in [(b,a),(a,b),(b,a)] do
    match selectLine speaker partner scene turns seed true with
    | some q => turns := turns.push (turn speaker q)
    | none =>
      if turns.size == 1 then
        let asking := opener.text.endsWith "?"
        let second := selectLine b a scene turns seed false (some asking)
        let some q := second.orElse (fun _ => selectLine b a scene turns seed false)
          | throw s!"missing saying for {b.id}"
        let invite := if asking then "That's my opening question. What's yours?"
          else "That's my rule of thumb. What's yours?"
        let opening := {turn a opener with invitation := invite, expression := ":thinking:"}
        turns := #[opening, turn b q]
        -- Each role supplies its own example of both forms when its repertoire permits.
        if let some follow := selectLine a b scene turns seed false (some (!asking)) then
          let prompt := if asking then "My rule of thumb?" else "My opening question?"
          let third := {turn a follow with leadIn := prompt}
          if let some last := selectLine b a scene (turns.push third) seed false (some (!asking)) then
            turns := turns.push third |>.push {turn b last with leadIn := "Mine?"}
      break
  return turns

def render (t : Turn) : String :=
  let saying := if t.line.kind == "attributed" then "“" ++ t.line.text ++ "”" else t.line.text
  String.intercalate " " ([t.speaker ++ ":",t.leadIn,saying,t.invitation,t.expression].filter (!·.isEmpty))

structure Options where
  context : Option String := none
  contextFile : Option System.FilePath := none
  seed : Nat := 0
  json : Bool := false

private def parse (args : List String) (opts : Options := {}) : Except String Options := do
  match args with
  | [] => return opts
  | "--json" :: rest => parse rest {opts with json := true}
  | "--seed" :: val :: rest =>
    let some n := val.toNat? | throw "expected a nonnegative integer after --seed"
    parse rest {opts with seed := n}
  | "--context" :: val :: rest | "--context-file" :: val :: rest =>
    require (!val.startsWith "--" && opts.context.isNone && opts.contextFile.isNone)
      "supply one context string or file"
    if args.head? == some "--context-file" then parse rest {opts with contextFile := some val}
    else parse rest {opts with context := some val}
  | val :: rest =>
    require (!val.startsWith "--" && opts.context.isNone && opts.contextFile.isNone)
      s!"unexpected argument '{val}'"
    parse rest {opts with context := some val}

def run (args : List String) : IO Unit := do
  let left :: right :: rest := args | throw (IO.userError
    "usage: dialogue standalone LEFT RIGHT [--context TEXT | --context-file PATH] [--seed N] [--json]")
  let opts ← liftResult (parse rest)
  let rows ← Prototypes.load
  let a ← liftResult (resolve rows left)
  let b ← liftResult (resolve rows right)
  let context ← match opts.contextFile with
    | some path => IO.FS.readFile path
    | none => pure (opts.context.getD "")
  let turns ← liftResult (generate a b context opts.seed)
  if opts.json then
    IO.println (Json.mkObj [("schema",toJson "storyrules.standalone.v1"),("catalog",toJson edition),
      ("context",toJson context),("seed",toJson opts.seed),("turns",toJson turns)]).pretty
  else
    IO.println "Roleplay"
    for t in turns do IO.println (render t)

end StoryRules.Standalone
