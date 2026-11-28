import Standalone

namespace StoryRules.Standalone
open Corpus Prototypes

def check (rows : Array Profile) : Except String Unit := do
  let cast := resolve rows
  require (!(cast "Ada").isOk && !(cast "invented-role-ID").isOk) "ambiguous or unknown name accepted"
  let lion ← cast "GRYFFINDOR"
  let physicist ← cast "Feynman"
  require (!(generate physicist physicist "").isOk) "one role used for both seats"
  let play := generate lion physicist
  let signals := fun (ts : Array Turn) => ts.map (·.line.signal)
  let neutral ← play ""
  let bridge ← play "Their footbridge has a loose board."
  let cards ← play "The bridge club is keeping score."
  require (signals neutral == #["first","prediction","predictionGiven","agreement"] &&
    signals cards == signals neutral && signals bridge == #["volunteer","ballast","pack","criterion"])
    "scene or previous move failed to constrain the exchange"
  let historical ← generate physicist lion "What is the test of knowledge?" 0
  require (historical[0]?.any (fun t => t.line.kind == "attributed" &&
    t.line.source.startsWith "https://" && (render t).contains '“')) "lost attributed excerpt"
  let amelia ← cast "Amelia Earhart"
  let darwin ← cast "Charles Darwin"
  let even ← generate amelia darwin "" 0
  let odd ← generate amelia darwin "" 1
  require (even.size == 4 && odd.size == 4 && even[0]?.any (!·.line.text.endsWith "?") &&
    odd[0]?.any (·.line.text.endsWith "?")) "unlinked pairs lost the motto/question exchange"
  let signalsInUse := rows.foldl (fun (seen : Std.HashSet String) r =>
    r.quotes.foldl (fun acc q => acc.insert q.signal) seen) ∅
  for r in rows do
    for q in r.quotes do
      require (signalsInUse.contains q.replyTo) s!"unknown reply condition in {r.id}"
    for ask in [false,true] do
      require (r.quotes.any fun q => q.kind == "authored" && q.cues.isEmpty &&
        q.requiresAny.isEmpty && q.replyTo.isEmpty && q.text.endsWith "?" == ask)
        s!"missing unconditional question or statement in {r.id}"
    let some partner := rows[(r.index + 1) % rows.size]? | throw "missing partner"
    let turns ← generate r partner "" r.index
    require (turns.size ≥ 2 && turns.any (!·.expression.isEmpty)) s!"empty exchange for {r.id}"
    for (t,i) in turns.toList.zipIdx do
      let expected := if i % 2 == 0 then r else partner
      require (t.roleId == expected.id && expected.quotes.any (fun q =>
        q.text == t.line.text && q.source == t.line.source && q.locator == t.line.locator))
        s!"lost speaker or provenance in {r.id}"
      if !t.line.replyTo.isEmpty then
        require (i > 0 && turns[i-1]?.any (·.line.signal == t.line.replyTo)) "unlicensed reply"

end StoryRules.Standalone
