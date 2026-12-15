"Bina cleans a public bench around a neighbor's actual bag."
(import sys)
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story play-connected at-item])
(setv v (Village) bench (v.fact "gravel-bus-shelter-bench-end") shelter (v.one bench.id "building") road (v.one shelter.id "street") brush (v.fact "gravel-bus-shelter-bench-end-bench-brush") bina (v.one shelter.id "stewards") nia (v.fact "nia-gray") lia (v.fact "lia-kent") far "bench-brush-far-place" near "bench-brush-near-place" side "bench-brush-bag-side" rest "bench-brush-tool-rest" catcher "bench-brush-catcher" far-grit "bench-brush-far-grit" near-grit "bench-brush-near-grit" bag "bench-brush-lia-bag" card "bench-brush-reminder" note-a "bench-brush-full-note" note-b "bench-brush-part-note")
(assert (= "public" (get shelter.fields "access")))
(assert (= "public" (get bench.fields "access")))
(assert (shelter.allowed? "manage" bina.id))
(assert (= shelter.id (brush.one "owner")))
(assert (= bench.id (brush.one "kept-at")))
(assert (= #(bench.id "shelf") (v.initial-placement brush.id)))
(assert (brush.allowed? "shift" bina.id))
(assert (brush.allowed? "lend" bina.id))
(assert (not (brush.allowed? "take" nia.id)))
(assert (not (brush.allowed? "take" lia.id)))
(assert (in nia.id (bina.targets "child")))
(assert (in lia.id (bina.targets "neighbor")))
(defn bag-answer [w]
 (cond (= (.get w.positions bag) side) "Lia moved her own open bag to the side place by agreement." (= (.get w.positions bag) near) "Lia's open bag remains at the near end of the bench." True "Lia has not yet set her bag at the bench."))
(defn grit-answer [w]
 (cond (and (= (.get w.positions far-grit) catcher) (= (.get w.positions near-grit) catcher)) "Both dry patches have been collected in the catcher." (= (.get w.positions far-grit) catcher) (if (= (.get w.positions bag) near) "The far patch is in the catcher; the near patch remains beside Lia's bag." "The far patch is in the catcher; the near patch remains at its place and Lia's bag is at the side.") (= (.get w.positions far-grit) far) "Both dry patches remain on their separate bench places." True "The two patches have not yet been set out for the check."))
(defn plan-answer [w]
 (cond (in "finish-full" w.story) "Lia moved her bag, both dry patches were collected, and the shelter brush is back at the bench." (in "finish-part" w.story) "Lia kept her bag in place, the far patch was collected, and a reminder marks the near patch; the brush is back at the bench." (in "return-full" w.story) "Both patches are in the catcher and the brush is back; the final note remains." (in "return-part" w.story) "The far patch is collected, the near patch is marked, and the brush is back; the final note remains." (in "sweep-near" w.story) "Both patches are in the catcher; the brush still needs to be returned." (in "mark-near" w.story) "The far patch is collected and the reminder is beside the untouched near patch." (in "sweep-far-full" w.story) "Lia moved her bag to the side; the far patch is in the catcher and the near patch remains." (in "move-bag" w.story) "Lia moved her bag to the side; both patches remain until Bina sweeps." (in "choose-full" w.story) "Lia chose to move her bag; it and both patches remain in their initial places." (in "sweep-far-part" w.story) "The far patch is in the catcher; Lia's bag and the near patch remain at the near place." (in "choose-part" w.story) "Lia chose to keep her bag in place; the far patch has not yet been swept." True "Bina has not chosen how much of the bench to clean now."))
(setv base (connected-story "The Brush Beside the Bag" road.id
 "Bina looks after the public Gravel Bus Shelter. Two little dry patches are on the Bench End, and Lia's open bag is beside one of them. Nia offers a separate catcher for the dust. Bina can ask Lia to move her bag before cleaning both patches, or clean the clear far patch and leave the near one marked for later."
 "Check both bench places and the catcher, ask Lia about her bag, and carry out the agreed cleaning plan."
 {"finish-full" #("finish-full" "Both patches are collected after Lia moves her bag.") "finish-part" #("finish-part" "The far patch is collected while Lia's bag stays in place.")}
 #(
 (Beat "ask-bina" "ask-bina" bina.id
 "Bina tends the public Gravel Bus Shelter at Gravel Cross. ‘There are two little dry patches at the Bench End,’ she says. ‘I can shift the shelter's brush, but I don't want to push the dust into someone's things or onto the walking path.’ Her child Nia offers to help watch the two places. Lia, Bina's neighbor, is at the shelter with an open bag."
 "Bina wants to clean without sending the dust into a bag or the public path." :pattern "ask ?thing about the bench")
 (Beat "ask-nia" "ask-nia" nia.id
 "Nia offers a shallow card catcher. ‘The brush can push the loose bits onto this instead of over the end,’ she says. She wants to check where the catcher will sit before Bina sweeps either patch. Bina agrees; the catcher is separate from the shelter's own brush and Nia will not take that brush."
 "Nia offers a separate catcher and will check its position." :after #("ask-bina") :pattern "ask ?thing about the catcher")
 (Beat "ask-lia" "ask-lia" lia.id
 "Lia says she has her open bag at the near end while she checks a note. ‘Please ask before moving it,’ she says. She could move it to a clear side place after she finishes, or leave it where she can use it while Bina cleans farther away. She has not yet chosen. Bina agrees not to reach over the open bag with the brush."
 "Lia asks to decide whether her own open bag moves." :after #("ask-nia") :pattern "ask ?thing about the bag")
 (Beat "ask-owner" "ask-owner" bina.id
 "Bina identifies the small cream wooden brush as shelter equipment normally kept at the Bench End. She may shift or lend it, but she has not offered it to Nia, Lia or the visitor. ‘I'll use it and put it back for the next person,’ she says. She does not need to take Lia's bag to clean the clear part of the bench."
 "Bina will use and return the shelter's own brush." :after #("ask-lia") :pattern "ask ?thing about the brush")
 (Beat "enter" "enter" bina.id
 "Bina leads the group through the public shelter to its Bench End. Lia sets her own open bag at the near place and keeps hold of her note. Nia sets the card catcher and a separate tool rest beside the bench. A far dry patch and a near dry patch can be checked separately; the original brush remains at its usual bench place for now."
 "The two patches, open bag, catcher and brush are at the Bench End." :after #("ask-owner") :pattern "visit the bench end with ?thing" :reveal #(#(bina.id bench.id) #(nia.id bench.id) #(lia.id bench.id) #(far bench.id) #(near bench.id) #(side bench.id) #(rest bench.id) #(catcher bench.id) #(far-grit far) #(near-grit near) #(bag near) #(brush.id bench.id)))
 (Beat "inspect-far" "inspect-far" nia.id
 "Nia points to the loose dry bits at the far place. They are apart from Lia's bag. Bina says she can guide that patch toward the catcher without brushing across the near place. The bits remain where they are while Nia checks the catcher. Lia says she can keep reading her note during a far-place clean."
 "The far dry patch is separate from Lia's bag." :after #("enter") :pattern "inspect the far patch with ?thing")
 (Beat "inspect-near" "inspect-near" lia.id
 "Lia points to the second dry patch beside her open bag. A stroke across that spot while the bag is there could send loose bits toward the opening. ‘I don't want to have to watch my bag and the brush at the same time,’ she says. Bina agrees not to sweep the near patch while the open bag remains beside it. Neither patch has been moved."
 "Bina agrees not to sweep the patch beside Lia's open bag." :after #("inspect-far") :pattern "inspect the near patch with ?thing")
 (Beat "set-catcher" "set-catcher" nia.id
 "Nia positions her shallow card catcher at the edge of the far place, with its open side facing the dry bits. It rests on the bench rather than on the public path. Bina checks that the catcher will receive a short stroke toward it. The original brush is still at the bench and the two dry patches remain separate for inspection."
 "The catcher is at the far place before any sweeping." :after #("inspect-near") :pattern "place the catcher with ?thing" :reveal #(#(catcher far)))
 (Beat "ask-bag-options" "ask-bag-options" lia.id
 "Lia says she can move her own bag to the side place if Bina wants to clean both patches now. She can also keep the bag at the near place until she finishes her note, while Bina cleans only the far patch. ‘Either way, tell me before you sweep near the bag,’ she says. Bina repeats that she will not move it herself."
 "Lia offers to move her bag or keep it while only the far patch is cleaned." :after #("set-catcher") :pattern "ask ?thing about moving the bag")
 (Beat "check-side" "check-side" nia.id
 "Nia points to the side place on the bench, clear of the dry patches and away from the public walkway. Lia checks that her bag can sit there without covering the catcher. Nobody moves the bag yet. Nia also shows a separate reminder card that could be left beside an untouched patch if the group chooses a partial clean."
 "The side place is available and the reminder card is separate." :after #("ask-bag-options") :pattern "check the side place with ?thing" :reveal #(#(card bench.id)))
 (Beat "discuss" "discuss" bina.id
 "Bina says cleaning both places requires Lia to move the open bag first; the two dry patches can then go into the catcher in separate strokes. Or Bina can clean the far place now, leave the near patch alone, and mark it for later while Lia keeps her bag where it is. Lia says she is willing to choose between those plans. Nia will watch the catcher, not move the bag for her."
 "The group can clean both places by agreement or only the clear far place." :after #("check-side") :pattern "discuss the cleaning plans with ?thing")
 (Beat "choose-full" "choose-full" lia.id
 "Lia chooses to move her bag so Bina can clean both patches now. ‘I'll carry it myself to the side place,’ she says. Bina agrees to wait until the bag is actually clear before brushing the near place. The bag and both patches remain where they were during this choice; the brush is still at the bench."
 "Lia agreed to move her bag; it has not yet moved." :after #("discuss") :group "choice" :pattern "agree to move the bag with ?thing")
 (Beat "move-bag" "move-bag" lia.id
 "Lia lifts her own open bag and sets it at the checked side place. She keeps her note with her. The near dry patch is now separate from the bag, and the far patch is still at its place. Nia checks the bag and catcher have room side by side without entering the walking path. Bina waits with the original brush at its bench place."
 "Lia moved her own bag to the checked side place." :after #("choose-full") :pattern "move the bag to the side with ?thing" :reveal #(#(bag side)))
 (Beat "sweep-far-full" "sweep-far-full" bina.id
 "Bina takes the shelter brush and guides the far dry bits into Nia's catcher with a short stroke. She sets the brush on the tool rest so Nia can inspect the collected bits. The near patch is still at its place, and Lia's bag remains at the side. No bits have been pushed onto the public walkway."
 "Bina collected the far patch; the near patch still remains." :after #("move-bag") :pattern "sweep the far patch for the full clean with ?thing" :reveal #(#(far-grit catcher) #(brush.id rest)))
 (Beat "sweep-near" "sweep-near" bina.id
 "With Lia's bag already at the side, Nia moves the catcher next to the near patch. Bina uses the same shelter brush to guide that patch into the catcher as well, then puts the brush back on the rest. Both actual patches are now together in the catcher. Lia can see her open bag is still separate from the collected bits."
 "Both dry patches are in the catcher and the bag remains at the side." :after #("sweep-far-full") :pattern "sweep the near patch with ?thing" :reveal #(#(catcher near) #(near-grit catcher)))
 (Beat "return-full" "return-full" bina.id
 "Bina returns the same shelter brush to its normal place at the Bench End. Nia keeps both collected patches in her catcher to put away. Lia leaves her bag at the side while she finishes the note. The group can inspect the clear far and near places, the catcher, the bag and the returned brush before writing a final note."
 "The original brush is back at the bench after both patches were collected." :after #("sweep-near") :pattern "return the brush after both patches with ?thing" :reveal #(#(brush.id bench.id)))
 (Beat "finish-full" "finish-full" nia.id
 "Nia writes BOTH DRY PATCHES COLLECTED; LIA MOVED HER BAG on a note beside the catcher. Lia reads it and agrees that she chose and made the bag movement herself. Both dry patches remain in the catcher, her bag stays at the side place, and Bina's shelter brush is back at the Bench End for its shared use."
 "Both patches are collected and the brush is returned." :after #("return-full") :pattern "finish the full bench clean with ?thing" :reveal #(#(note-a near)))
 (Beat "choose-part" "choose-part" lia.id
 "Lia chooses to keep her open bag at the near place while she finishes her note. She agrees that Bina may clean the separate far patch, but asks her to leave the near patch alone for now. Bina accepts that boundary. Both patches remain in place and the shelter brush is still at the Bench End until Bina starts."
 "Lia keeps her bag in place and agrees only to the far-place clean." :after #("discuss") :group "choice" :pattern "keep the bag in place with ?thing")
 (Beat "sweep-far-part" "sweep-far-part" bina.id
 "Bina takes the shelter brush and guides only the far dry patch into Nia's catcher. She sets the brush on its rest. Lia's open bag and the near dry patch remain together at the near place, untouched. Nia checks that the far bits stayed in the catcher and did not land on the public path."
 "The far patch is in the catcher; the near patch and bag remain." :after #("choose-part") :pattern "sweep only the far patch with ?thing" :reveal #(#(far-grit catcher) #(brush.id rest)))
 (Beat "mark-near" "mark-near" nia.id
 "Nia places the separate reminder card beside the near patch without touching Lia's bag or sweeping the patch. It says NEAR PLACE STILL NEEDS CLEANING. Lia can continue her note and see the reminder. Bina checks that it does not cover the bag opening or make the unfinished patch look clean."
 "The reminder marks the near patch; Lia's bag remains in place." :after #("sweep-far-part") :pattern "mark the remaining patch with ?thing" :reveal #(#(card near)))
 (Beat "return-part" "return-part" bina.id
 "Bina returns the original shelter brush from the rest to its normal place at the Bench End. Nia keeps the collected far bits in her catcher. Lia's bag, the remaining near patch and Nia's reminder are still at the near place. The group can inspect all three before recording the result; nobody calls the whole bench clean."
 "The brush is back and the near patch remains marked." :after #("mark-near") :pattern "return the brush after the far patch with ?thing" :reveal #(#(brush.id bench.id)))
 (Beat "finish-part" "finish-part" nia.id
 "Nia writes FAR PATCH COLLECTED; NEAR PATCH REMAINS on a note beside the catcher. Lia reads it and agrees that she kept her bag in place while she worked. The original brush is back at the Bench End, the far bits are in the catcher, and the near patch and reminder remain beside Lia's bag for a later clean."
 "The far patch is collected and the near patch remains clearly marked." :after #("return-part") :pattern "finish the partial bench clean with ?thing" :reveal #(#(note-b far)))
 (Beat "ask-first-late" "ask-first-late" nia.id
 "Nia recalls that the group first saw two separate dry patches, with Lia's open bag beside the near one. The catcher was placed at the far place before Bina brushed anything. ‘We could talk about the near patch without moving it first,’ she says. The early observation remains true whichever cleaning plan Lia chose afterward."
 "Nia recalls the two initial patches and the first catcher position." :after #("discuss") :pattern "ask ?thing about the first patches")
 (Beat "ask-ownership-late" "ask-ownership-late" bina.id
 "Bina says the cream wooden brush belongs to the public shelter and normally stays at the Bench End. She may shift or lend it, but did not offer it to the visitor or to Nia. She is responsible for using the original brush and returning it for shared use. Lia's bag and Nia's catcher are separate from the shelter tool."
 "Bina remains responsible for the shelter's brush." :after #("discuss") :pattern "ask ?thing about brush ownership")
 (Beat "ask-boundary-late" "ask-boundary-late" lia.id
 "Lia says she asked everyone to check with her before moving her own open bag. Bina agreed not to brush the near patch while the bag was beside it. Lia was offered a side place and a far-only clean, and could choose. ‘I didn't need someone to guess which I wanted,’ she says."
 "Lia recalls the request and the two options offered." :after #("discuss") :pattern "ask ?thing about the bag boundary")
 ) :rooms [road.id shelter.id bench.id] :cast {bina.id road.id nia.id road.id lia.id road.id}
 :props {brush.id bench.id far None near None side None rest None catcher None far-grit None near-grit None bag None card None note-a None note-b None}
 :local {far (Entity "feature" "far bench place" #("far place") "The bench place away from Lia's open bag.") near (Entity "feature" "near bench place" #("near place") "The bench place where Lia set her open bag.") side (Entity "feature" "checked side place" #("side place") "A side place clear of both dry patches and the walkway.") rest (Entity "feature" "brush work rest" #("brush rest" "tool rest") "A rest for the shelter brush between strokes.") catcher (Entity "feature" "Nia's card catcher" #("catcher" "card catcher") "Nia's shallow card catcher for the loose dry bits.") far-grit (Entity "item" "far dry bits" #("far patch" "far bits") "The loose dry bits first seen at the far place.") near-grit (Entity "item" "near dry bits" #("near patch" "near bits") "The loose dry bits first seen beside Lia's open bag.") bag (Entity "feature" "Lia's open bag" #("bag" "open bag") "Lia's own open bag; she decides whether to move it.") card (Entity "item" "Nia's reminder card" #("reminder" "reminder card") "Nia's separate blank reminder card.") note-a (Entity "item" "full cleaning note" #("full note") "BOTH DRY PATCHES COLLECTED; LIA MOVED HER BAG.") note-b (Entity "item" "partial cleaning note" #("partial note") "FAR PATCH COLLECTED; NEAR PATCH REMAINS.")}
 :fixtures [brush.id far near side rest catcher far-grit near-grit bag card note-a note-b] :open-holders {far "on" near "on" side "on" rest "on" catcher "in" bag "in"} :aliases {bina.id #("bina") nia.id #("nia") lia.id #("lia") brush.id #("brush" "bench brush")} :answers {"bag" bag-answer "grit" grit-answer "plan" plan-answer "where is the brush" (fn [w] (at-item w brush.id))} :village v))
(defclass BenchBrush [base]
 (defn description [self id]
  (if (and (= id card) (in "mark-near" self.story)) "Nia's card says NEAR PLACE STILL NEEDS CLEANING." (.description (super) id))))
(setv story-type BenchBrush entry-room road.id anchor-facts #("gravel-bus-shelter-bench-end-bench-brush" "gravel-bus-shelter-bench-end" "gravel-bus-shelter" "gravel-cross" "bina-gray" "nia-gray" "lia-kent"))
(setv common #("ask bina about the bench" "ask nia about the catcher" "ask lia about the bag" "ask bina about the brush" "visit the bench end with bina" "go to gravel bus shelter" "go to bench end" "inspect the far patch with nia" "inspect the near patch with lia" "place the catcher with nia" "ask lia about moving the bag" "check the side place with nia" "discuss the cleaning plans with bina"))
(setv walkthroughs {"finish-full" (+ common #("agree to move the bag with lia" "move the bag to the side with lia" "sweep the far patch for the full clean with bina" "sweep the near patch with bina" "return the brush after both patches with bina" "finish the full bench clean with nia")) "finish-part" (+ common #("keep the bag in place with lia" "sweep only the far patch with bina" "mark the remaining patch with nia" "return the brush after the far patch with bina" "finish the partial bench clean with nia"))})
(setv optional-walkthroughs {"finish-full" (+ common #("ask nia about the first patches" "ask bina about brush ownership" "ask lia about the bag boundary" "agree to move the bag with lia" "move the bag to the side with lia" "sweep the far patch for the full clean with bina" "sweep the near patch with bina" "return the brush after both patches with bina" "finish the full bench clean with nia"))})
(when (and (= __name__ "__main__") (in "--play" sys.argv)) (play-connected story-type))
