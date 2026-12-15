"Tari adjusts Bun's brushing routine when the usual place is busy."
(import sys)
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [at-item connected-story play-connected])
(setv v (Village) bun (v.fact "primrose-bun") tari (v.one bun.id "owner") brush (v.fact "primrose-bun-brush")
 home (v.one bun.id "home") street (v.one home.id "street") will (v.fact "will-day")
 home-mat (v.fact "primrose-27-rose-bend-doormat") comb (v.fact "will-day-paint-comb")
 kiosk (v.fact "rose-bend-milk-kiosk") board (v.fact "rose-bend-milk-kiosk-milk-board") notice (v.fact "rose-bend-milk-kiosk-milk-board-notice-card")
 crate (v.fact "rose-bend-milk-kiosk-doorstep-crate") tag (v.fact "rose-bend-milk-kiosk-doorstep-crate-stock-tag")
 towel "bun-soft-towel" box "bun-rest-box" card "bun-routine-card" seat "bun-routine-seat" tray "bun-paint-tray")
(assert (= (get bun.fields "species") "cat"))
(assert (= (brush.one "owner") tari.id))
(assert (= (brush.one "used-with") bun.id))
(assert (= (v.initial-placement brush.id) #(home.id "hook")))
(assert (brush.allowed? "shift" tari.id)) (assert (not (brush.allowed? "take" will.id)))
(assert (in will.id (tari.targets "housemate")))
(assert (= (home-mat.one "owner") home.id))
(assert (= (comb.one "owner") will.id))
(assert (= (get kiosk.fields "access") "public"))
(assert (kiosk.allowed? "manage" tari.id))
(for [item [notice tag]] (assert (= (item.one "owner") kiosk.id))
 (assert (item.allowed? "shift" tari.id)) (assert (not (item.allowed? "take" will.id))))

(defn routine-answer [w]
 (cond (in "brush-at-home" w.story) "Tari brushes Bun briefly in the quiet place at home, stopping when Bun steps away. Will keeps the paint work outside that space."
       (in "wait-together" w.story) "Tari leaves the brush on its hook and waits until Bun approaches; there is no brushing appointment to keep today."
       (in "offer-tomorrow" w.story) "Tari and Will agree to finish the paint work first and offer Bun's brush tomorrow, without promising that Bun will accept it."
       True "Tari and Will are still deciding how to make room for Bun's routine."))
(defn bun-answer [w]
 (cond (in "brush-at-home" w.story) "Bun is with Tari at home, free to leave the quiet place."
       (in "wait-together" w.story) "Bun is resting at home while Tari waits nearby."
       (in "offer-tomorrow" w.story) "Bun is resting at home while Will's work stays outside the quiet room."
       True "Bun is near home while Tari watches for a choice."))
(defn brush-answer [w]
 (if (in "test-offer" w.story) "Tari offered Bun's own brush and stopped when Bun moved away; Will did not take the brush." "Tari has not yet tested the brush offer."))
(setv story-type
 (connected-story "A Break for Bun" street.id
  (+ "Will has a paint tray outside " (get home.fields "address") " and is preparing to work on a loose board. Bun usually comes to Tari for a short brush near this doorway, but today the cat stops inside and watches the tray instead. Tari does not call Bun out past it. ‘The routine is meant to be pleasant,’ he says. ‘If the place is busy, we can change the routine.’ Will needs room to finish his work, and Tari still needs the way to the milk kiosk open.")
  "Help Tari and Will make room for Bun without blocking the doorway or rushing the cat."
  {"brush-at-home" #("a-short-brush-in-quiet" "Bun approaches Tari in the quiet place and rubs once against the brush. Tari gives a few strokes, then stops as Bun walks away. Will finishes the board without bringing the tray through that space.")
   "wait-together" #("waiting-without-a-brush" "Tari sits nearby with the brush back on its hook. Bun watches him, stretches, and goes to rest. The routine can begin another day if the cat asks for it.")
   "offer-tomorrow" #("a-routine-offered-later" "Will clears the board and tray before evening. Tari writes a reminder to offer the brush tomorrow, with room for Bun to say no. Their plan makes time without promising a result for the cat.")}
  #((Beat "ask-tari" "ask-about-bun" tari.id
     (+ "‘Bun is " (str (get bun.fields "age")) ",’ Tari says. ‘Most days the cat comes over when I sit down with the brush. Today Bun stopped when the tray moved.’ Will says he can move his board, but the paint needs a place to stay while he works. Tari answers, ‘Let's see what each of us needs before we move anything. I don't want Bun shut in a place just so the painting is easy.’")
     "Bun pauses when the paint tray moves; Tari wants a routine the cat can leave." :pattern "ask ?thing about bun")
    (Beat "watch-bun" "observe-bun" bun.id
     (+ "Bun's " (bun.attribute "coat" "spring-morning") " coat shows at the edge of the doorway. When Will lifts the tray, Bun steps back. When the tray is still, Bun looks out again. Tari tells Will what he saw rather than calling the cat forward. Will sets the tray down and waits. Bun remains where there is a clear route back inside; nobody reaches across the doorway to pick the cat up.")
     "Bun steps back from the moving tray and looks out when it is still." :after #("ask-tari") :pattern "observe ?thing")
    (Beat "check-door" "check-home-mat" home-mat.id
     "The doormat belongs at the family home and cannot be shifted by a visitor. Will opens the door while you stand on the public path. The tray handles would block the door if placed on the mat. He moves his own tray to the side and leaves the mat clear. Bun can now see outside without having to step around it. Tari says the clear way matters even if the cat decides to stay inside."
     "Will moves his tray off the doormat and leaves Bun a clear route inside." :after #("watch-bun") :reveal #(#(tray street.id)) :pattern "check the doorway by ?thing")
    (Beat "ask-will" "ask-about-paint" will.id
     "‘I need to paint one board and let it sit without someone stepping on it,’ Will says. ‘I don't need to work in Bun's brushing place.’ Tari asks how long he expects to need. Will says he can put the board at the side of the path for the short task, then carry it inside another way. They agree not to promise a time for the paint to be ready until Will has checked it. The visitor can help watch for people using the path."
     "Will needs a clear place for one board, but not Bun's usual brushing place." :after #("check-door") :pattern "ask ?thing about the paint")
    (Beat "check-comb" "ask-about-comb" will.id
     (+ "Will shows you his " (comb.attribute "hue" "spring-morning") " paint comb, brought from its own place at home. It belongs to him. Tari asks before touching it and Will keeps it in his work bag. ‘Bun's brush and my comb have different jobs,’ Will says. Tari agrees that neither tool should be used in place of the other or left where the cat might investigate it. Will closes the bag while they test the space.")
     "Will keeps his own paint comb in his bag; Bun's brush has a separate care use." :after #("ask-will") :pattern "ask ?thing about the comb")
    (Beat "check-kiosk" "check-kiosk-path" tag.id
     "At the public milk kiosk, the doorstep crate and its stock tag need to stay available. Tari leaves the tag on its shelf and walks a basket from the kiosk toward Rose Bend. Will holds his empty tray at the side while you pass. It fits if he stops, but not if it is across the path. Tari asks him to keep the paint task near home, not beside the crate. Will agrees and checks that the kiosk notice is still visible."
     "The kiosk crate and public path remain clear; Will will keep the paint task near home." :after #("check-comb") :pattern "check the kiosk path by ?thing")
    (Beat "make-quiet-place" "prepare-quiet-place" tari.id
     "Tari brings a folded towel from home to a quiet spot just inside the family doorway. He leaves the way back into the room open and does not put Bun on the towel. You remain on the public path while he explains where it is. Will keeps the paint tray outside that area. Bun can approach the towel or stay where the cat is. Tari says he will watch rather than make the towel into a trap."
     "Tari offers a quiet towel with an open exit while Will keeps paint away from it." :after #("check-kiosk") :reveal #(#(towel home.id)) :pattern "prepare a quiet place with ?thing")
    (Beat "test-offer" "offer-bun-brush" tari.id
     (+ "Tari brings Bun's " (brush.attribute "hue" "spring-morning") " brush from its hook and holds it low. The brush belongs to him and is for Bun; Will does not take it. Bun comes close enough to sniff, rubs once, then steps away toward the towel. Tari stops without following. ‘That is enough information for now,’ he says. He puts the brush back on its hook and leaves the towel available.")
     "Tari offers Bun's own brush and stops when the cat steps away." :after #("make-quiet-place") :reveal #(#(brush.id home.id)) :pattern "offer the brush with ?thing")
    (Beat "test-wait" "try-a-quiet-wait" tari.id
     "Tari sits inside at a distance from the towel while Will keeps his tray still outside. Bun watches from the doorway, then walks past Tari without stopping. He does not reach out. After a moment the cat returns and sniffs the towel. ‘Waiting gives Bun a way to come or go,’ Tari says. ‘It doesn't guarantee a brush.’ Will agrees to check on the board later rather than make another loud movement now."
     "A quiet wait lets Bun approach the towel without promising a brush." :after #("test-offer") :pattern "try a quiet wait with ?thing")
    (Beat "check-time" "check-paint-time" will.id
     "Will checks the paint board without touching its face. It still needs his attention, so he will not carry it through the quiet room. He can finish the work outside the clear path and put the tray away afterward. Tari asks whether tomorrow would be easier for a brush. ‘The board will be gone by then,’ Will says, ‘but Bun will still get to choose.’ They write OFFER, not BRUSH DONE, on a separate card."
     "Will can finish the paint work first; a later brush remains an offer to Bun." :after #("test-offer") :reveal #(#(card street.id)) :pattern "check the paint time with ?thing")
    (Beat "practice-short-brush" "practice-short-offer" tari.id
     "Tari describes how he will offer the brush once the tray is still: hold it low, wait for Bun to approach, and stop when the cat moves away. Will repeats the plan and offers to stay with the paint rather than come in to watch. Bun sniffs the towel, then looks at Tari. He does not count that look as permission to brush; he waits for the cat to come close enough to touch the brush."
     "Tari plans a short brush only if Bun approaches and stops when Bun leaves." :after #("test-offer") :pattern "practice a short offer with ?thing")
    (Beat "discuss-routine" "discuss-buns-routine" tari.id
     "You describe the three possible plans: offer a short brush in the quiet place, wait without a brush, or finish the paint first and offer tomorrow. Tari looks toward Bun rather than treating the options as a vote about the cat. ‘The result depends on what Bun chooses,’ he says. Will agrees to keep the work and the doorway clear in every version. They choose what they will prepare, leaving the final approach to Bun."
     "Tari can offer a short brush, wait without one, or prepare an offer for tomorrow." :after #("test-offer") :pattern "discuss the routine with ?thing")
    (Beat "brush-at-home" "offer-a-short-brush" tari.id
     "Will keeps the paint tray still outside while Tari sits near the quiet towel. Bun comes over and rubs against the brush. Tari gives a few gentle strokes, then stops when Bun steps away. The cat leaves the towel by the open route and settles elsewhere in the room. Tari returns the brush to its hook and tells Will the short offer is finished; no one needed to hold Bun in place."
     "Bun approaches for a short brush and leaves freely when finished." :after #("discuss-routine" "practice-short-brush") :group "bun-plan" :reveal #(#(bun.id home.id) #(tari.id home.id) #(brush.id home.id) #(towel home.id)) :pattern "offer a short brush with ?thing")
    (Beat "wait-together" "wait-without-brushing" tari.id
     "Tari leaves Bun's brush on its hook and sits at a distance from the towel. Bun comes to the doorway, watches Will carrying the board, and then turns back to rest. Tari lets the cat go. Will returns the tray to his work space and keeps the doormat clear. Tari says he may offer the brush another day, but today the useful part was learning that a pause is allowed."
     "Tari waits without brushing while Bun chooses to rest." :after #("discuss-routine" "test-wait") :group "bun-plan" :reveal #(#(bun.id home.id) #(tari.id home.id) #(brush.id home.id)) :pattern "wait without brushing with ?thing")
    (Beat "offer-tomorrow" "plan-a-later-offer" will.id
     "Will finishes the board outside the clear path and puts away his paint comb and tray. Tari keeps the reminder card: OFFER BUN THE BRUSH TOMORROW. Bun stays inside with a clear way between the towel and the rest of the room. Tari puts the brush on its hook, ready if Bun wants it later. Will says he will check before setting up the next paint job near the doorway."
     "Will clears the paint work and Tari plans to offer, not require, a brush tomorrow." :after #("discuss-routine" "check-time") :group "bun-plan" :reveal #(#(bun.id home.id) #(brush.id home.id) #(tray home.id) #(card tari.id)) :pattern "plan a later offer with ?thing"))
  :rooms [street.id home.id kiosk.id board.id crate.id] :closed [home.id] :cast {tari.id street.id will.id street.id bun.id street.id}
  :props {brush.id None home-mat.id street.id comb.id None notice.id None tag.id None towel None box None card None seat None tray None}
  :local {towel (Entity "feature" "the soft towel" #("towel") "A quiet place with an open way out.") box (Entity "feature" "the open box" #("box") "An optional place Bun can enter or leave.") card (Entity "item" "the brush reminder" #("reminder") "A reminder to offer the brush, not require it.") seat (Entity "feature" "the waiting seat" #("seat") "A place for Tari to wait at a distance.") tray (Entity "feature" "Will's paint tray" #("paint tray") "Will keeps it off the home mat and public path.")}
  :fixtures [brush.id home-mat.id comb.id notice.id tag.id card] :open-holders {box "in"}
  :aliases {tari.id #("tari") will.id #("will") bun.id #("bun") brush.id #("bun brush") home-mat.id #("doormat") comb.id #("paint comb") notice.id #("milk notice") tag.id #("stock tag")}
  :answers {"what is bun's routine plan" routine-answer "where is bun" bun-answer "what happened with the brush" brush-answer "where is bun's brush" (fn [w] (at-item w brush.id)) "where is the paint tray" (fn [w] (at-item w tray))}
  :village v))
(setv entry-room street.id anchor-facts #("primrose-bun" "primrose-bun-brush" "tari-day" "will-day" "will-day-paint-comb" "primrose-27-rose-bend-doormat" "rose-bend-milk-kiosk" "rose-bend-milk-kiosk-milk-board-notice-card" "rose-bend-milk-kiosk-doorstep-crate-stock-tag"))
(setv walkthroughs {"brush-at-home" #("Ask Tari Day about bun." "Observe Bun." "Check the doorway by 27 Rose Bend doormat." "Ask Will Day about the paint." "Ask Will Day about the comb." "Go to Rose Bend Milk Kiosk." "Go to Doorstep Crate." "Check the kiosk path by Doorstep Crate stock tag." "Go to Rose Bend Milk Kiosk." "Go to Rose Bend." "Prepare a quiet place with Tari Day." "Offer the brush with Tari Day." "Discuss the routine with Tari Day." "Practice a short offer with Tari Day." "Offer a short brush with Tari Day.")
 "wait-together" #("Ask Tari Day about bun." "Observe Bun." "Check the doorway by 27 Rose Bend doormat." "Ask Will Day about the paint." "Ask Will Day about the comb." "Go to Rose Bend Milk Kiosk." "Go to Doorstep Crate." "Check the kiosk path by Doorstep Crate stock tag." "Go to Rose Bend Milk Kiosk." "Go to Rose Bend." "Prepare a quiet place with Tari Day." "Offer the brush with Tari Day." "Discuss the routine with Tari Day." "Try a quiet wait with Tari Day." "Wait without brushing with Tari Day.")
 "offer-tomorrow" #("Ask Tari Day about bun." "Observe Bun." "Check the doorway by 27 Rose Bend doormat." "Ask Will Day about the paint." "Ask Will Day about the comb." "Go to Rose Bend Milk Kiosk." "Go to Doorstep Crate." "Check the kiosk path by Doorstep Crate stock tag." "Go to Rose Bend Milk Kiosk." "Go to Rose Bend." "Prepare a quiet place with Tari Day." "Offer the brush with Tari Day." "Discuss the routine with Tari Day." "Check the paint time with Will Day." "Plan a later offer with Will Day.")})
(when (and (= __name__ "__main__") (in "--play" sys.argv)) (play-connected story-type))
