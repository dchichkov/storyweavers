import Annotation.Pilots
import Annotation.Background

namespace StoryRules.Annotation
open Lean Corpus

/-- Every carrier uses the same fixed coordinate system, including carriers for
    which no cue has fired. Only nonzero coordinates have stored entries. -/
structure MixtureBasis where
  slots : Std.HashMap String Nat
  size : Nat
  sampleProfiles : Array Prototypes.Profile
  backgrounds : Std.HashMap String (Array Background)

def loadMixtureBasis : IO MixtureBasis := do
  let rows ← Prototypes.load
  liftResult (Prototypes.check rows)
  return ⟨.ofList (rows.toList.map fun r => (r.id,r.index)), rows.size,rows.filter (·.collection == "sample"),← loadBackgrounds rows⟩

structure Activation where
  index : Nat
  id : String
  baseline : Nat
  value : Nat
  support : List Fact
  deriving ToJson, BEq

structure CharacterMix where
  carrier : String
  profileId : Option String
  active : List Activation
  deriving ToJson, BEq

/-- A profile's static composition describes its possible uses. Only a current
    narrative fact can turn on a coordinate in this reader. -/
private def licensedSlots (p : Pilot) (f : Fact) : List (String × String) := Id.run do
  if f.key.context != "narrative" then return []
  match f.key.feature with
  | .enactedComponent id => return [(f.key.subject,id)]
  | .voice | .movement =>
    let some role := p.roles.find? (·.id == f.key.subject) | return []
    let mut ids := [role.catalogId]
    if f.rule == "observedPerformance" then ids := "component.performer" :: ids
    return ids.map fun id => (f.value,id)
  | .intention =>
    if f.rule == "intendedRecipient" then return [(f.key.subject,"component.giver")]
    return []
  | _ => return []

abbrev CarrierSlots := Std.TreeMap Nat Activation
abbrev MixMap := Std.TreeMap String CarrierSlots

structure MixtureContext where
  basis : MixtureBasis
  initial : MixMap
  profileIds : Std.HashMap String String
  backgrounds : Array Background

/-- Direct component parts and prevalent named backgrounds seed the prior. A portrayal or inferred
    motive in a retrospective profile is never itself an initial activation. -/
def prepareMixture (basis : MixtureBasis) (story : String) (roles : List RoleInstance) : Except String MixtureContext := do
  for id in ["component.performer","component.giver"] ++ roles.map (·.catalogId) do
    require (basis.slots.contains id) s!"unknown activation slot {id}"
  let mut initial : MixMap := ∅
  let mut ids : Std.HashMap String String := ∅
  let storyPrefix := story ++ "/"
  for profile in basis.sampleProfiles do
    if !profile.locator.startsWith storyPrefix then continue
    let carrier := profile.locator.drop storyPrefix.length
    require (!ids.contains carrier) s!"duplicate mixture carrier {carrier}"
    let mut slots : CarrierSlots := ∅
    for m in profile.mixture do
      if m.relation != "component" then continue
      let some idx := basis.slots.get? m.id | throw s!"unknown baseline slot {m.id}"
      slots := slots.insert idx ⟨idx,m.id,m.parts,m.parts,[]⟩
    initial := initial.insert carrier slots
    ids := ids.insert carrier profile.id
  require (!ids.isEmpty) s!"no baseline profiles for {story}"
  let some backgrounds := basis.backgrounds.get? story | throw s!"missing backgrounds for {story}"
  for carrier in ids.keys do
    require (backgrounds.any (·.carrier == carrier)) s!"{story}: missing background for {carrier}"
  for b in backgrounds do
    let mut slots := (initial.get? b.carrier).getD ∅
    for (id,rank) in b.models.toList.zipIdx do
      let weight := Background.baseline rank
      if weight == 0 then break
      let some idx := basis.slots.get? id | throw s!"unknown background {id}"
      slots := slots.insert idx ⟨idx,id,weight,weight,[]⟩
    initial := initial.insert b.carrier slots
  return ⟨basis,initial,ids,backgrounds⟩

def sparseCharacters (ctx : MixtureContext) (carriers : MixMap) : List CharacterMix :=
  carriers.toList.map fun (c,slots) => ⟨c,ctx.profileIds.get? c,slots.values⟩

def characterMixes (ctx : MixtureContext) (p : Pilot) (s : State) : List CharacterMix := Id.run do
  let mut carriers := ctx.initial
  for f in s do
    for (carrier,id) in licensedSlots p f do
      if let some index := ctx.basis.slots.get? id then
        let slots := (carriers.get? carrier).getD ∅
        let old := (slots.get? index).getD ⟨index,id,0,0,[]⟩
        let current := { old with value := old.baseline + 1, support := f :: old.support }
        carriers := carriers.insert carrier (slots.insert index current)
  -- Deliberation adds one unit of attention above the observed mixture.
  for f in s do
    if f.key.feature == .innerFocus && ["modeledMind","sentenceMind"].contains f.key.context then
      if let some index := ctx.basis.slots.get? f.value then
        let slots := (carriers.get? f.key.subject).getD ∅
        let old := (slots.get? index).getD ⟨index,f.value,0,0,[]⟩
        carriers := carriers.insert f.key.subject (slots.insert index
          { old with value := old.value + 1, support := f :: old.support })
  return sparseCharacters ctx carriers

def mixtureJson (basis : MixtureBasis) (mix : List CharacterMix) : Json :=
  Json.mkObj [("basis",toJson Prototypes.edition),("size",toJson basis.size),
    ("default",toJson (0 : Nat)),("characters",toJson mix)]

theorem mixture_preserves_prefix (ctx : MixtureContext) (p : Pilot) (t : Nat)
    (a b : List Step) (later : ∀ e ∈ b, t < e.cue.stop) :
    characterMixes ctx p (causal t (a ++ b)) = characterMixes ctx p (causal t a) := by
  rw [future_steps_preserve_prefix t a b later]

/-- Each entry is a complete sparse snapshot after all cues ending at this
    offset. Clearing an event increment restores the declared baseline. -/
def mixtureTimeline (ctx : MixtureContext) (p : Pilot) (steps : List Step) : Json := Id.run do
  let initial := characterMixes ctx p []
  let mut previous := initial
  let mut snapshots := #[]
  for t in (steps.map (·.cue.stop)).eraseDups do
    let current := characterMixes ctx p (causal t steps)
    if current != previous then
      snapshots := snapshots.push (Json.mkObj [("offset",toJson t),("characters",toJson current)])
      previous := current
  return ((mixtureJson ctx.basis initial).setObjVal! "authoredBackgrounds" (toJson ctx.backgrounds)).setObjVal! "snapshots" (toJson snapshots)

end StoryRules.Annotation
