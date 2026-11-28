import Annotation.Action
import Annotation.CLI
import Annotation.SentenceInnerCheck
import Annotation.InnerCheck
import DialogueCheck
import StandaloneCheck
import Prototypes.Registry
import Bakery
import Rules.Branches

open StoryRules StoryRules.Bakery StoryRules.Corpus Lean

private def expect (test : Bool) (msg : String) : IO Unit :=
  unless test do throw (IO.userError msg)

private def hasText (text fragment : String) : Bool := (text.splitOn fragment).length > 1

private def check (d : Fixture) : IO Unit := do
  let baseline := realize d original
  expect (baseline.text == d.originalText && baseline.changes.isEmpty) "identity edit failed"
  let raw := (d.originalText.replace "Hobb" "Reed").replace "HOBB" "REED"
  expect (!icingChecks raw) "naive Reed rename passed"
  let halfFixed := raw.replace "the final B leaned" "the final D leaned"
  expect (icingScore raw == 0 && icingScore halfFixed == 1 && icingScore baseline.text == 2)
    "letter score failed a contrast case"
  let enzo : NameEntry := ⟨"Enzo", some "r1", some "refers-to-grandparent"⟩
  let changedName : NameEntry := ⟨"Emil", some "r2", none⟩
  expect (permitsRename [.initial] enzo changedName &&
    !(permitsRename [.rhyme] enzo changedName) &&
    !(permitsRename [.meaning] enzo changedName)) "protected name use lost"
  expect (!(permitsRename [.meaning] changedName changedName)) "missing evidence treated as agreement"
  let originalTrace := activeTrace d.cells frames original
  expect ((reciprocity? originalTrace).isSome) "missing baseline reading"
  let mismatched := originalTrace.map fun e =>
    if e.kind == .offerGift then { e with counterpart := some "e2" } else e
  expect ((reciprocity? mismatched).isNone) "wrong beneficiary licensed reciprocity"
  let otherGift := originalTrace.map fun e =>
    if e.kind == .shareGift then { e with object := "e10" } else e
  expect ((reciprocity? otherGift).isNone) "another object licensed the payoff"
  for name in ["Hobb", "Webb", "Reed"] do
    for dropRepair in [false, true] do
      let v : Variant := ⟨name, dropRepair⟩
      let _ ← liftResult (exportVariant d v)
      let r := realize d v
      let replayed ← liftResult (replayEdits d.originalText r.changes)
      expect (replayed == r.text) "patch replay differed from rendered text"
      expect (icingChecks r.text) "icing contradiction"
      expect (hasText r.text "the last letter has gone wandering") "icing payoff lost"
      let trace := activeTrace d.cells frames v
      expect (trace.length == (if dropRepair then 5 else 6)) "unexpected trace size"
      expect ((reciprocity? trace).isSome == !dropRepair) "incorrect reading"
      expect ((hasText r.text "kite") == !dropRepair && (hasText r.text "socks") == !dropRepair)
        "repair or its callback did not follow the evidence edit"
      expect (hasText r.text "He said nobody had remembered for years.") "birthday motive lost"
      expect (hasText r.text "They ate at the little table") "gift payoff lost"
      let qa := questions d v
      expect (qa.length == 3 && qa.all (fun q => !q.evidence.isEmpty &&
        q.evidence.all (fun i => (d.cells[i]?).any (fun c => visible c v.withdraw))))
        "QA uses missing evidence"
      if !dropRepair then
        let count := if name == "Hobb" then 0 else if name == "Webb" then 11 else 13
        expect (r.changes.size == count) "unexpected surname edit count"
      IO.println s!"{name}, withdraw={dropRepair}: {r.changes.size} changed source tokens, {trace.length} kernels, reciprocity={(reciprocity? trace).isSome}"
  expect ((exportVariant d ⟨"Pike", false⟩).isOk == false) "accepted an unreviewed name"
  IO.println s!"Verified {d.cells.size} source tokens, six variants, patch replay, physical roles and QA."

private def bakeryMain (args : List String) : IO Unit := do
  let d ← load
  match args with
  | ["check"] => check d
  | ["review", name, evidence, order] =>
    unless ["keep", "withdraw"].contains evidence && ["AB", "BA"].contains order do
      throw (IO.userError "expected review NAME keep|withdraw AB|BA")
    let v : Variant := ⟨name, evidence == "withdraw"⟩
    let doc ← liftResult (exportVariant d v)
    let changed ← liftResult (doc.getObjValAs? String "text")
    let (a, b) := if order == "AB" then (d.originalText, changed) else (changed, d.originalText)
    let prompt := "Rate each story from 1 to 5 for continuity and emotional payoff. " ++
      "Quote the earliest passage supporting each complaint and the earlier detail it depends on. " ++
      "Distinguish a contradiction from a preference. Treat withdrawing evidence for a prior favor " ++
      "as an allowed plot variation. Suggest a nearby acceptable control for each proposed rule."
    IO.println (Json.mkObj [("instructions", toJson prompt), ("A", toJson a), ("B", toJson b)]).compress
  | [mode, name, evidence] =>
    unless ["story", "qa", "json"].contains mode && ["keep", "withdraw"].contains evidence do
      throw (IO.userError "expected story|qa|json NAME keep|withdraw")
    let v : Variant := ⟨name, evidence == "withdraw"⟩
    let doc ← liftResult (exportVariant d v)
    match mode with
    | "story" => IO.println (realize d v).text
    | "qa" =>
      for q in questions d v do
        IO.println q.question
        IO.println q.answer
    | _ => IO.println doc.pretty
  | _ => throw (IO.userError "usage: check | story|qa|json Hobb|Webb|Reed keep|withdraw | review NAME keep|withdraw AB|BA")

private def corpusCheck : IO Unit := do
  bakeryMain ["check"]
  for id in Branches.ids do
    let d ← Branches.load id
    let p := d.pack
    let mut seen := #[]
    for name in [p.original,p.replacement] do
      for alt in [false,true] do
        let doc ← liftResult (Branches.run d name alt)
        let text ← liftResult (doc.getObjValAs? String "text")
        expect (!seen.contains text) s!"duplicate variant: {id}"
        seen := seen.push text
        if name == p.original && !alt then expect (text == d.source) s!"identity failed: {id}"
        if name != p.original then
          expect (!hasText text p.original && hasText text name)
            s!"incomplete renaming: {id}"
        let out := Branches.renderStory d name alt
        if alt then expect (out.changes.any (fun e => e.before == p.before)) "missing branch patch"
        let qa ← liftResult (doc.getObjValAs? (List Json) "qa")
        expect (qa.length == 2) "missing QA"
    let bad := {d with pack := {p with alternateCue := "unsupported reading"}}
    expect (!(Branches.run bad p.original true).isOk) "missing visible support accepted"
    let wrong : Payoff.Edit := ⟨⟨p.carrier,p.relation⟩,"wrong",p.alternateValue⟩
    let known := Payoff.write (fun _ => none) wrong.slot p.sourceValue
    expect ((Payoff.apply? known wrong).isNone) "mismatched source value accepted"
    IO.println s!"{id}: 4 distinct verified variants, {p.original} → {p.replacement}"
  IO.println "10 originals, 42 verified variants (including originals)."

def main (args : List String) : IO Unit := do
  match args with
  | "simulate" :: rest => Annotation.Action.run rest
  | "dialogue" :: "standalone" :: rest => Standalone.run rest
  | "dialogue" :: "inner" :: rest =>
    let args := rest.erase "--sentences"
    if args.contains "--reviewed" then Annotation.Bank.innerDialogue (args.erase "--reviewed")
    else if let [_,mark] := (args.erase "--houses") then
      if !mark.startsWith "--" then Annotation.Bank.innerDialogue args
      else Annotation.SentenceInner.run args
    else Annotation.SentenceInner.run args
  | "dialogue" :: rest => Dialogue.run rest
  | "prototypes" :: rest => Prototypes.run rest
  | "annotate" :: rest => Annotation.annotationMain rest
  | ["export"] =>
    let b ← Bakery.load
    for n in Bakery.names do
      for withdraw in [false,true] do
        IO.println (← liftResult (Bakery.exportVariant b ⟨n.spelling,withdraw⟩)).compress
    for id in Branches.ids do
      let d ← Branches.load id
      for n in [d.pack.original,d.pack.replacement] do
        for alt in [false,true] do
          IO.println (← liftResult (Branches.run d n alt)).compress
  | ["list"] => for id in ("01_bakery" :: Branches.ids) do IO.println id
  | ["check"] => do
    corpusCheck
    Annotation.checkAnnotations
    Annotation.Bank.check
    Annotation.Inner.check
    Annotation.SentenceInner.check
    Annotation.Action.check
    Dialogue.check
    let profiles ← Prototypes.load
    liftResult (Prototypes.check profiles)
    liftResult (Standalone.check profiles)
    IO.println s!"Verified standalone roleplay for {profiles.size} catalog pairings."
    for story in ["01_bakery","02_puppets","interpreter"] do
      let pilot ← Annotation.loadPilot story "original"
      for role in pilot.roles do
        expect (profiles.any (·.id == role.catalogId)) s!"missing prototype for {role.prototype}"
  | mode :: id :: selection :: outcome :: extra =>
    if !(("01_bakery" :: Branches.ids).contains id) then bakeryMain args; return
    unless ["source","rename"].contains selection && ["original","alternate"].contains outcome do
      throw (IO.userError "expected source|rename original|alternate")
    if id == "01_bakery" then
      bakeryMain ([mode,if selection == "source" then "Hobb" else "Reed",
        if outcome == "original" then "keep" else "withdraw"] ++ extra)
      return
    let d ← Branches.load id
    let name := if selection == "source" then d.pack.original else d.pack.replacement
    let doc ← liftResult (Branches.run d name (outcome == "alternate"))
    let text ← liftResult (doc.getObjValAs? String "text")
    match mode, extra with
    | "story", [] => IO.println text
    | "qa", [] => IO.println (← liftResult (doc.getObjVal? "qa")).pretty
    | "json", [] => IO.println doc.pretty
    | "review", [order] =>
      unless ["AB","BA"].contains order do throw (IO.userError "expected AB|BA")
      let (a,b) := if order == "AB" then (d.source,text) else (text,d.source)
      IO.println (Json.mkObj [("A",toJson a),("B",toJson b),("instructions",toJson
        "Score continuity and payoff for each story from 1 to 5. A different decision is allowed. Quote the earliest unsupported detail and suggest a nearby acceptable control.")]).pretty
    | _, _ => throw (IO.userError "expected story|qa|json or review with AB|BA")
  | _ => bakeryMain args
