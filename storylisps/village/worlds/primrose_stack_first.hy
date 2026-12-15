"The Card Under Two Trays"
(import sys)
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story play-connected])
(setv v (Village) bay (v.fact "meadow-board-room-stacking-bay") hall (v.one bay.id "building") farah (v.one hall.id "stewards") blythe (v.fact "blythe-pope") zo (v.fact "zo-webb") street (v.one hall.id "street") marker (v.fact "meadow-board-room-stacking-bay-location-marker") bottom "stack-first-bottom" middle "stack-first-middle" top "stack-first-top" first-card "stack-first-picture-card" second-card "stack-first-story-card" third-card "stack-first-drawing-card" work "stack-first-work" stand "stack-first-card-stand" note "stack-first-plan-note")
(assert (= "public" (get hall.fields "access") (get bay.fields "access")))
(assert (hall.allowed? "manage" farah.id))
(assert (= bay.id (get (v.initial-placement marker.id) 0)))
(assert (marker.allowed? "shift" farah.id))
(defn result-answer [w] (cond (in "finish-stack" w.story) "The trays are in reverse order, with the first picture card in the top tray and the other cards underneath." (in "finish-card" w.story) "The original stack order remains, and the first picture card is on the separate stand." True "The group has not chosen how to make the first card available."))
(defn order-answer [w] (cond (in "finish-stack" w.story) "From top to bottom the trays hold the picture, story, and drawing cards." (in "finish-card" w.story) "The first picture card is on the stand; from top to bottom the original trays hold the drawing card, story card, and no picture card." (in "check-stack" w.story) "From top to bottom the trays hold the drawing, story, and picture cards; the picture is needed first." True "The group has not checked the original stack order."))
(defn access-answer [w] "The Board Room and Stacking Bay are public. Farah manages the room and keeps its location marker at the bay.")
(setv story-type (connected-story "The Card Under Two Trays" street.id
 "At Meadow Board Room, Blythe needs a picture card first for a visit, but the card is in the bottom of three stacked trays. Zo suggests putting it on a separate stand; Farah offers to change the tray order so the needed card is on top. Both plans require lifting the upper trays before the bottom card can be reached."
 "Check the stack and choose either a new tray order or a separate stand for the first card."
 {"finish-stack" #("finish-stack" "Farah changes the order of the trays so the picture card is on top.") "finish-card" #("finish-card" "Zo puts the picture card on a stand and puts the trays back in their original order.")}
 #((Beat "ask-farah" "ask-farah" farah.id
   "Farah manages the public Board Room. She says three small trays are waiting at Stacking Bay, one on top of another. Blythe needs the picture card before the story and drawing cards. ‘The picture is in the bottom tray,’ Farah says. ‘We can change the order or set that card out separately, but we have to reach it first.’"
   "Farah described the stacked trays and the first card needed." :pattern "ask ?thing about the trays")
   (Beat "ask-blythe" "ask-blythe" blythe.id
   "Blythe explains the coming visit: she will show the picture first, then use the story and drawing cards later. She does not want the later cards mistaken for the first one. She is happy either to take the picture from the top tray or to see it on a separate stand, as long as the other cards stay with the room."
   "Blythe needs the picture card first and the other cards later." :pattern "ask ?thing about the visit" :after #("ask-farah"))
   (Beat "ask-zo" "ask-zo" zo.id
   "Zo wants to test whether the bottom card can be reached without moving the upper trays. They offer a low stand as one possible place for the picture card. Farah says they can try with the real empty-sided trays and then return them to the original order before choosing a final plan."
   "Zo offered a reach test and a separate card stand." :pattern "ask ?thing about reaching the card" :after #("ask-blythe"))
   (Beat "visit-bay" "visit-bay" farah.id
   "Farah, Blythe and Zo go into the public Stacking Bay with you. Farah sets the three small trays on the low work place: the picture tray on the bottom, the story tray in the middle, and the drawing tray on top. Each card stays with its tray. The stand is separate, and the bay location marker remains in its usual place."
   "Farah placed three stacked tray positions and a separate stand at Stacking Bay." :pattern "visit the stacking bay with ?thing" :after #("ask-zo") :reveal #(#(farah.id bay.id) #(blythe.id bay.id) #(zo.id bay.id) #(work bay.id) #(stand bay.id) #(bottom work) #(middle bottom) #(top middle) #(first-card bottom) #(second-card middle) #(third-card top) #(note bay.id)))
   (Beat "check-stack" "check-stack" zo.id
   "Zo reads the separate labels from top to bottom: drawing, story, picture. Blythe points to the bottom tray because its picture is needed first. Farah says the upper two trays sit over the bottom opening. The labels identify these actual trays; they do not move the picture card."
   "Zo checked the original top-to-bottom order and found the first card at the bottom." :pattern "check the tray order with ?thing" :after #("visit-bay"))
   (Beat "try-reach" "try-reach" blythe.id
   "Blythe tries to see the picture card from the front. The middle and top trays cover the bottom opening, so she stops rather than pull on the card. Farah asks Zo to help lift the upper trays to the work place one at a time. The test has shown a blocked opening, not a reason to force the stack."
   "Blythe found the picture opening covered by the upper trays." :pattern "try the bottom opening with ?thing" :after #("check-stack"))
   (Beat "test-lift" "test-lift" farah.id
   "Farah lifts the top tray to the work place, and Zo lifts the middle tray beside it. The bottom tray and picture card are now open to view. Blythe checks the card, then Farah returns the middle and top trays to their original order for the decision. No card has changed trays."
   "Farah and Zo exposed the bottom card, then restored the original stack." :pattern "test lifting the trays with ?thing" :after #("try-reach"))
   (Beat "compare-plans" "compare-plans" blythe.id
   "Blythe compares the choices. Farah can lift all three trays and change their order so the picture tray ends up on top; this leaves every card in its own tray. Or Zo can lift the upper trays, put the picture card on the separate stand, and restore the original tray order. Both give Blythe the picture first, but leave different arrangements behind."
   "Blythe compared changing the stack order with setting the first card out." :pattern "compare the two stack plans with ?thing" :after #("test-lift"))
   (Beat "choose-stack" "choose-stack" farah.id
   "Farah chooses a new tray order. Blythe asks that the cards stay with their own trays. Farah agrees to lift the two upper trays, put the stack back together with the picture tray on top, and read the order again before the visit starts. The separate card stand will stay unused."
   "Farah chose to reverse the tray order while keeping each card in its tray." :pattern "choose the new stack with ?thing" :after #("compare-plans") :group "plan")
   (Beat "lift-for-stack" "lift-for-stack" zo.id
   "Zo lifts the drawing tray off the stack and places it on the work place. Farah lifts the story tray beside it. The picture tray remains on the work place with its card exposed. They do not carry a card separately; the next step is to put the stack back together in the chosen order."
   "Zo and Farah separated the upper trays so their order can change." :pattern "lift the trays for the new order with ?thing" :after #("choose-stack") :reveal #(#(top work) #(middle work)))
   (Beat "build-stack" "build-stack" farah.id
   "Farah uses the drawing tray as the bottom of the new stack, puts the story tray on it, and puts the picture tray on top. Zo points to the labels as they go. The picture card is now in the top tray; each of the three cards remains with its own tray."
   "Farah put the stack together with the picture tray on top." :pattern "build the new stack with ?thing" :after #("lift-for-stack") :reveal #(#(middle top) #(bottom middle)))
   (Beat "check-new" "check-new" blythe.id
   "Blythe reads from top to bottom: picture, story, drawing. She can lift the picture card from the top without moving another tray. Zo checks that the story and drawing cards are still in their own trays below. Farah writes ‘picture tray on top’ on the separate plan note."
   "Blythe checked the new tray order and the accessible first card." :pattern "check the new stack with ?thing" :after #("build-stack") :reveal #(#(note farah.id)))
   (Beat "finish-stack" "finish-stack" farah.id
   "Farah leaves the new stack at Stacking Bay for the visit and keeps the plan note. The picture tray is on top, the story tray is in the middle, and the drawing tray is on the bottom. The separate stand remains unused, and the room's bay marker has not moved."
   "The picture card remains in the top tray of the new stack." :pattern "finish the new stack with ?thing" :after #("check-new") :group "ending")
   (Beat "choose-card" "choose-card" zo.id
   "Zo chooses the separate stand. Blythe wants the picture available without changing the room's usual tray order. Farah agrees: lift the upper trays, move the picture card to the stand, and then put the original stack back together. The bottom tray will be empty of its picture until the card is returned."
   "Zo chose to put the first card on the stand and restore the original stack." :pattern "choose the separate stand with ?thing" :after #("compare-plans") :group "plan")
   (Beat "lift-for-card" "lift-for-card" zo.id
   "Zo lifts the drawing tray to the work place and Farah lifts the story tray beside it. The bottom picture tray is exposed. Zo checks that the card is free before lifting it; the two later cards remain with their respective trays."
   "Zo and Farah exposed the picture card for the stand." :pattern "lift the trays for the card with ?thing" :after #("choose-card") :reveal #(#(top work) #(middle work)))
   (Beat "set-card" "set-card" zo.id
   "Zo moves the picture card from the bottom tray to the separate low stand. Blythe can see it there without reaching under a tray. Farah places the story tray back on the now-empty picture tray and the drawing tray back on the story tray, putting the trays back in their original order."
   "Zo set the picture card on the stand and Farah restored the original tray order." :pattern "set the picture card with ?thing" :after #("lift-for-card") :reveal #(#(first-card stand) #(middle bottom) #(top middle)))
   (Beat "check-stand" "check-stand" blythe.id
   "Blythe points to the picture card on the stand. The tray labels still read drawing, story, picture from top to bottom, but the bottom tray is empty of its picture card for this visit. Zo checks that the story and drawing cards remain in their trays. Farah writes ‘picture on stand; return to bottom tray’ on the plan note."
   "Blythe checked the accessible card and the stack in its original order." :pattern "check the separate card with ?thing" :after #("set-card") :reveal #(#(note farah.id)))
   (Beat "finish-card" "finish-card" zo.id
   "Zo leaves the picture card on its separate stand for the visit. Farah keeps the plan note for returning it to the bottom tray afterward. The trays are back in their original order; the story and drawing cards remain inside their own trays, and the bay marker has not moved."
   "The picture card remains on the stand and the original stack order remains." :pattern "finish the separate card with ?thing" :after #("check-stand") :group "ending")
   (Beat "ask-bay" "ask-bay" farah.id
   "Farah manages the public Board Room and says the Stacking Bay is available for this preparation. The visitor may come into the bay with the group. The bay location marker belongs to the room and stays at its own place; the three trays and separate stand are the things being arranged."
   "Farah welcomed the group to the public bay while keeping the marker in place." :pattern "ask ?thing about the bay" :after #("ask-farah"))
   (Beat "ask-cards" "ask-cards" blythe.id
   "Blythe names the order she needs: picture first, then story, then drawing. The labels tell her which card is which, but a label on a lower tray does not make its opening reachable. She asks Zo to test the actual stack instead of guessing from the names."
   "Blythe distinguished the use order from the physical stack order." :pattern "ask ?thing about the card order" :after #("ask-blythe"))
   (Beat "ask-labels" "ask-labels" zo.id
   "Zo points to the drawing label on the top tray, the story label on the middle one, and the picture label on the bottom. Each belongs to its own tray. Changing the tray order will carry the labels with them; taking out a card will not automatically change its tray's label."
   "Zo kept the tray labels tied to their own trays." :pattern "ask ?thing about the labels" :after #("check-stack"))
   (Beat "ask-lifting" "ask-lifting" farah.id
   "Farah says the three trays are small enough for this low test and asks the group to lift one at a time rather than pull the bottom one out. The work place is beside the stack and clear of the walking way. They will put every tray down before moving a card."
   "Farah agreed a one-tray-at-a-time lift beside a clear path." :pattern "ask ?thing about lifting" :after #("try-reach"))
   (Beat "ask-stand" "ask-stand" zo.id
   "Zo's separate stand holds one card upright at the low work place. Using it would leave the picture out of its tray for the visit, so the plan note should say where to return it. The stand is not the bay location marker and does not change the order of the trays."
   "Zo described the stand and the need to return the picture card." :pattern "ask ?thing about the stand" :after #("compare-plans"))
   (Beat "ask-reorder" "ask-reorder" farah.id
   "Farah points out that changing the stack order moves the drawing tray from top to bottom and the picture tray from bottom to top. The story tray remains between them. Each card stays in its own tray. She will check the actual order after putting it back together, not rely on the plan alone."
   "Farah described the proposed new top-to-bottom tray order." :pattern "ask ?thing about the new order" :after #("compare-plans"))
   (Beat "ask-return" "ask-return" blythe.id
   "Blythe says the picture card should return to its own tray after the visit if it is placed on the stand. Farah can keep a plan note to make that clear. If the tray order is changed instead, the card never leaves its tray, although the stack order changes."
   "Blythe compared returning a separate card with retaining it in its tray." :pattern "ask ?thing about returning the card" :after #("compare-plans"))
   (Beat "ask-path" "ask-path" farah.id
   "Farah points to the open way through the public room. The low work place and separate stand sit at the side, leaving the path clear for visitors. The group can lift trays without claiming the whole bay for the visit or moving the room's own location marker."
   "Farah kept the public way clear during the tray work." :pattern "ask ?thing about the path" :after #("visit-bay")))
 :rooms [street.id hall.id bay.id] :cast {farah.id street.id blythe.id street.id zo.id street.id}
 :props {marker.id None bottom None middle None top None first-card None second-card None third-card None work None stand None note None}
 :local {bottom (Entity "feature" "the picture tray" #("picture tray") "The tray that belongs with the picture card.") middle (Entity "feature" "the story tray" #("story tray") "The tray that belongs with the story card.") top (Entity "feature" "the drawing tray" #("drawing tray") "The tray that belongs with the drawing card.") first-card (Entity "feature" "the picture card" #("picture card") "The card Blythe needs first.") second-card (Entity "feature" "the story card" #("story card") "The card Blythe needs after the picture.") third-card (Entity "feature" "the drawing card" #("drawing card") "The card Blythe needs later.") work (Entity "feature" "the low tray work place" #("work place") "A low place for the trays during the lift.") stand (Entity "feature" "the separate card stand" #("stand" "card stand") "A low stand for the picture card if the group chooses it.") note (Entity "feature" "Farah's tray plan" #("plan note" "note") "A note of the chosen tray or card arrangement.")}
 :fixtures [marker.id bottom middle top first-card second-card third-card work stand note] :open-holders {bottom "on" middle "on" top "on" work "on" stand "on"} :aliases {farah.id #("farah") blythe.id #("blythe") zo.id #("zo")}
 :answers {"where is the first card" result-answer "what order are the trays in" order-answer "who can enter the stacking bay" access-answer} :village v))
(defclass StackingBay [story-type]
 (defn here? [self item]
  (and (.here? (super) item)
       (not (and (in item #(first-card second-card third-card))
                 (any (gfor tray #(bottom middle top)
                        (= (.get self.positions tray) (.get self.positions item)))))))))
(setv story-type StackingBay
      entry-room street.id anchor-facts #("meadow-board-room-stacking-bay" "meadow-board-room-stacking-bay-location-marker" "meadow-board-room" "low-meadow" "farah-bakr" "blythe-pope" "zo-webb")
 walkthroughs {"finish-stack" #("ask farah about the trays" "ask blythe about the visit" "ask zo about reaching the card" "visit the stacking bay with farah" "go to meadow board room" "go to stacking bay" "check the tray order with zo" "try the bottom opening with blythe" "test lifting the trays with farah" "compare the two stack plans with blythe" "choose the new stack with farah" "lift the trays for the new order with zo" "build the new stack with farah" "check the new stack with blythe" "finish the new stack with farah") "finish-card" #("ask farah about the trays" "ask blythe about the visit" "ask zo about reaching the card" "visit the stacking bay with farah" "go to meadow board room" "go to stacking bay" "check the tray order with zo" "try the bottom opening with blythe" "test lifting the trays with farah" "compare the two stack plans with blythe" "choose the separate stand with zo" "lift the trays for the card with zo" "set the picture card with zo" "check the separate card with blythe" "finish the separate card with zo")})
(setv optional-walkthroughs {"finish-stack" #("ask farah about the trays" "ask farah about the bay" "ask blythe about the visit" "ask blythe about the card order" "ask zo about reaching the card" "visit the stacking bay with farah" "go to meadow board room" "go to stacking bay" "ask farah about the path" "check the tray order with zo" "ask zo about the labels" "try the bottom opening with blythe" "ask farah about lifting" "test lifting the trays with farah" "compare the two stack plans with blythe" "ask zo about the stand" "ask farah about the new order" "ask blythe about returning the card" "choose the new stack with farah" "lift the trays for the new order with zo" "build the new stack with farah" "check the new stack with blythe" "finish the new stack with farah")})
(when (and (= __name__ "__main__") (in "--play" sys.argv)) (play-connected story-type))
