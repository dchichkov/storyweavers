import Annotation.Replay

namespace StoryRules.Annotation

/-- The cue author binds participants and clause scope. Rules supply consequences. -/
inductive Act where
  | enact (slot : String) (engaged : Bool)
  | observe (key : Key) (value : String)
  | request (asker actor : String) (turns : Nat)
  | accept (actor : String)
  | question (asker actor : String)
  | answer (actor asker : String)
  | considerVoice (actor : String)
  | perform (component : Feature) (actor : String)
  | closePerformance
  | endIntention (owner : String)
  | recall (helper recipient : String)
  | give (giver recipient object : String)
  | share (giver recipient object : String)
  deriving Inhabited

structure Cue where
  id : String
  phrase : String
  subject : String
  act : Act
  context : String := "narrative"
  deriving Inhabited

def derive (s : State) (c : Cue) (e : Evidence) : Step := Id.run do
  let key := fun f => (⟨c.subject, f, c.context⟩ : Key)
  let get := fun f => lookup s (key f)
  let put := fun f v r premises => delta (key f) (some v) r e premises
  let mut ds : List ChangeAt := []
  let mut revisions : List Revision := []
  match c.act with
  | .enact slot engaged =>
    let k := key (.enactedComponent slot)
    ds := [delta k (if engaged then some "active" else none)
      (if engaged then "reviewedEnactment" else "enactmentEnded") e]
  | .observe k v => ds := [delta { k with context := c.context } v "observation" e]
  | .request asker actor turns =>
    if turns > 0 && (get .proposedBy).isNone then
      ds := [put .speechAct "request" "observedDirective" [], put .proposedBy asker "directive" [], put .target actor "addressedTo" [],
        put .budget (toString turns) "statedLimit" []]
  | .accept actor =>
    if let (some p, some target, some b) := (get .proposedBy, get .target, get .budget) then
      if target.value == actor && (get .lastEnactment).isNone && (get .voice).isNone then
        ds := [put .kernel "role accepted" "acceptance" [p,target], put .voice actor "acceptedRole" [p,target],
          put .opportunities b.value "acceptedLimit" [b,target,p]]
  | .question asker actor =>
    if let (some p, some v) := (get .proposedBy, get .voice) then
      if p.value == asker && v.value == actor then
        ds := [put .pendingQuestion asker "inScopeQuestion" [p,v]]
  | .answer actor asker =>
    if let (some q, some v, some b) := (get .pendingQuestion, get .voice, get .opportunities) then
      if q.value == asker && v.value == actor then
        if let some n := b.value.toNat? then
          if n > 0 then
            let proof := [q,v,b]
            ds := [put .lastEnactment actor "answeredInRole" proof,
              delta (key .pendingQuestion) none "questionAnswered" e proof,
              put .opportunities (toString (n-1)) "consumeTurn" proof]
            if n == 1 then ds := ds ++ [delta (key .voice) none "roleExpired" e proof,
              put .kernel "role complete" "turnLimitReached" proof]
  | .considerVoice actor => ds := [put .possibleVoice actor "consideredPerformer" []]
  | .perform component actor =>
    ds := [put component actor "observedPerformance" [], put .kernel "performing" "performanceObserved" []]
    if component == .voice then
      if let some candidate := get .possibleVoice then
        ds := ds ++ [delta (key .possibleVoice) none "castingResolved" e [candidate]]
  | .endIntention owner =>
    let target : Key := ⟨owner,.intention,c.context⟩
    if let some prior := lookup s target then
      ds := [delta target none "intentionTrackingEnded" e [prior]]
  | .closePerformance =>
    if let some active := get .kernel then ds := [put .kernel "finished" "curtainClosed" [active]]
    for component in [Feature.voice, .movement] do
      if let some f := get component then
        ds := ds ++ [delta (key component) none "performanceEnded" e [f]]
  | .recall helper recipient =>
    ds := [put .rememberedHelp helper "reportedPastHelp" [],
      put .rememberer recipient "recollectionHolder" []]
  | .give giver recipient obj =>
    ds := [put .offer obj "giftOffer" [], delta ⟨giver,.intention,c.context⟩ (some recipient) "intendedRecipient" e]
    if let some old := get .motive then
      ds := ds ++ [delta (key .motive) none "supersededOffer" e [old]]
    if let (some help, some holder) := (get .rememberedHelp, get .rememberer) then
      if help.value == recipient && holder.value == giver then
        ds := ds ++ [put .motive giver "possibleReciprocity" [help,holder]]
  | .share giver recipient obj =>
    ds := [delta ⟨obj,.physical,c.context⟩ (some "shared") "sharedGift" e]
    if let (some o, some intent) := (get .offer, lookup s ⟨giver,.intention,c.context⟩) then
      if o.value == obj && intent.value == recipient && intent.evidence.getLast? == o.evidence.getLast? then
        ds := ds ++ [delta intent.key none "intendedGiftShared" e [intent,o]]
    if let (some offer, some intent, some motive) :=
        (get .offer, lookup s ⟨giver,.intention,c.context⟩, get .motive) then
      if offer.value == obj && intent.value == recipient && motive.value == giver &&
          offer.evidence.getLast? == intent.evidence.getLast? &&
          offer.evidence.getLast? == motive.evidence.getLast? then
        let reading := put .interpretation "supported reciprocity reading" "reciprocityPayoff" [motive,offer,intent]
        ds := ds ++ [reading, delta (key .motive) none "giftCompleted" e [motive]]
        if let some start := offer.evidence.head? then
          revisions := [⟨start.stop,e.stop,⟨reading.key, "offer as return of kindness", reading.rule, reading.evidence⟩⟩]
  return ⟨e,ds,revisions⟩

/-- Recognize reviewed cues left to right. A cue may use only characters consumed so far.
    Include all variants' cues in one lexicon so choosing an ending cannot seed state. -/
structure Reader where
  past : List Char := []
  pos : Nat := 0
  quoteDepth : Nat := 0
  state : State := []
  reversed : List Step := []

def readChar (cues : List (Cue × List Char)) (r : Reader) (ch : Char) : Reader := Id.run do
  let past := ch :: r.past
  let pos := r.pos + 1
  let depth := if ch == '“' then r.quoteDepth + 1 else if ch == '”' then r.quoteDepth - 1 else r.quoteDepth
  let mut state := r.state
  let mut events := r.reversed
  for (c, rev) in cues do
    if rev.isPrefixOf past then
      let dialogue := match c.act with
        | .request .. | .accept .. | .question .. | .answer .. => true
        | _ => false
      if dialogue && (depth != 0 || !((past[rev.length]?).all (· == '\n'))) then continue
      let e := derive state c ⟨c.id,pos-rev.length,pos⟩
      state := e.changes.foldl applyChange state
      events := e :: events
  return ⟨past,pos,depth,state,events⟩

def scan (cues : List Cue) (text : String) : List Step :=
  let lex := cues.map fun c => (c,c.phrase.toList.reverse)
  (text.toList.foldl (readChar lex) {}).reversed.reverse

theorem resume_reader (lex : List (Cue × List Char)) (r : Reader) (a b : List Char) :
    (a ++ b).foldl (readChar lex) r = b.foldl (readChar lex) (a.foldl (readChar lex) r) :=
  List.foldl_append

end StoryRules.Annotation
