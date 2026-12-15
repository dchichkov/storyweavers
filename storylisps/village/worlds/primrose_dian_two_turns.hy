"Dian checks two ways to explain a turn in Primrose."
(import sys)
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [at-item connected-story play-connected])
(setv v (Village) dian (v.fact "dian-webb") pad (v.fact "dian-webb-route-pad")
 home (v.one dian.id "home") violet (v.one home.id "street") rose (v.fact "rose-bend")
 kiosk (v.fact "rose-bend-milk-kiosk") board (v.fact "rose-bend-milk-kiosk-milk-board") notice (v.fact "rose-bend-milk-kiosk-milk-board-notice-card")
 crate (v.fact "rose-bend-milk-kiosk-doorstep-crate") tag (v.fact "rose-bend-milk-kiosk-doorstep-crate-stock-tag")
 tari (v.one kiosk.id "stewards") watch (v.fact "violet-watchmaker")
 pickup (v.fact "violet-watchmaker-pickup-case") marker (v.fact "violet-watchmaker-pickup-case-location-marker")
 abel (v.fact "abel-nunn") card "dian-turn-card" arrow "dian-turn-arrow" map "dian-turn-map" seat "dian-turn-seat" strip "dian-turn-strip")
(assert (= (pad.one "owner") dian.id))
(assert (= (v.initial-placement pad.id) #(home.id "desk")))
(assert (pad.allowed? "shift" dian.id)) (assert (not (pad.allowed? "take" tari.id)))
(assert (in rose.id (violet.targets "joins")))
(assert (= (get kiosk.fields "access") "public"))
(assert (kiosk.allowed? "manage" tari.id))
(assert (= (get watch.fields "access") "staff"))
(assert (watch.allowed? "manage" dian.id))
(assert (in abel.id (watch.targets "workers")))
(for [x [notice tag]] (assert (= (x.one "owner") kiosk.id)) (assert (x.allowed? "shift" tari.id)) (assert (not (x.allowed? "take" dian.id))))
(assert (= (marker.one "owner") watch.id))
(assert (marker.allowed? "shift" dian.id))

(defn route-answer [w]
 (cond (in "walk-with-visitor" w.story) "Dian walks with the visitor from Violet Row to Rose Bend and points out the turn in person."
       (in "leave-directions" w.story) "Tari displays a separate card at the milk board, with the two landmarks and a clear turn."
       (in "meet-at-bend" w.story) "Dian and Tari agree a meeting at Rose Bend; the visitor need not find the final turn alone."
       True "Dian has not yet chosen how to guide the visitor."))
(defn landmark-answer [w]
 (if (in "compare-landmarks" w.story) "The watchmaker's pickup case identifies Violet Row; the milk board identifies Rose Bend. The turn connects the two streets." "Dian has not compared both landmarks yet."))
(defn pad-answer [w]
 (if (in "ask-pad" w.story) "Dian keeps her route pad and writes the route herself; Tari may read the separate card she makes." "Dian has not yet made a route note."))
(setv story-type
 (connected-story "Dian's Two Turns" violet.id
  (+ "A visitor has asked Dian how to reach the milk kiosk from " (get watch.fields "address") ". ‘Turn at the corner,’ Dian says, then sees the visitor looking at two corners. She knows the streets from driving them, but a walker needs an instruction that makes sense at walking speed. Tari is expecting the visitor at the kiosk. Dian takes her route pad from her bag and asks you to help test the words before she gives them.")
  "Help Dian compare the landmarks and choose directions a visitor can actually use."
  {"walk-with-visitor" #("a-turn-shown-in-person" "Dian walks beside the visitor and points to the watchmaker before the turn. At Rose Bend the visitor recognizes the milk board without another prompt. Dian lets the visitor name the last place first.")
   "leave-directions" #("two-landmarks-on-a-card" "The next visitor reads the card at the milk board, then looks back toward Violet Row. Tari points to the same two landmarks without needing Dian's pad. The direction can be used while Dian is away.")
   "meet-at-bend" #("a-person-at-the-turn" "Tari waits where a visitor can see the milk board and the approach from Violet Row. Dian arrives with the visitor and the two exchange the greeting they practiced. No one has to guess who is waiting for whom.")}
  #((Beat "ask-dian" "ask-about-visitor" dian.id
     "‘I said “the corner” because I was thinking of the one I use in the van,’ Dian says. ‘On foot there are two places where the path seems to turn. The visitor did exactly what I asked and still had to stop.’ Abel asks if the visitor can see the watchmaker from the first corner. Dian thinks so, then admits she has not checked at the height of someone standing on the path. They agree to walk it rather than rely on her memory."
     "Dian recognizes that her driving instruction leaves a walker with two possible corners." :pattern "ask ?thing about the visitor")
    (Beat "ask-pad" "ask-about-route-pad" dian.id
     (+ "Dian brought her " (pad.attribute "hue" "spring-morning") " route pad from its desk at home. It belongs to her; Abel asks before looking at a page. She writes WATCHMAKER and leaves a line below it. ‘I'll add the second place when we've checked it,’ she says. She keeps the pad and offers you a separate scrap for testing the words. The pad is not a notice for anyone to take.")
     "Dian uses her own route pad and offers a separate scrap for a public direction." :after #("ask-dian") :reveal #(#(pad.id dian.id) #(card violet.id)) :pattern "ask ?thing about the route pad")
    (Beat "ask-abel" "ask-about-pickup" abel.id
     (+ "Abel points to the pickup case at the watchmaker. The workshop is staff-only, and the " (marker.attribute "hue" "spring-morning") " location marker stays inside on its shelf. ‘A visitor can see the case from this part of Violet Row without coming into the workroom,’ he says. Dian checks from the path and writes WATCHMAKER CASE on her scrap. They leave the staff door clear for someone collecting an item.")
     "The pickup case is visible as a landmark from Violet Row; its staff marker stays inside." :after #("ask-pad") :pattern "ask ?thing about the pickup case")
    (Beat "test-first-turn" "test-the-first-turn" dian.id
     "You stand with Dian where the path first bends. She says, ‘Pass the watchmaker, then continue until Rose Bend joins on the right.’ You follow the words without moving yet. The first bend is not the street turn, and the watchmaker remains behind you. ‘That tells me what not to do too,’ you say. Dian changes her note from AT THE CORNER to AFTER THE WATCHMAKER, where a visitor can check the order."
     "The first bend is not the street turn; the watchmaker comes before the turn." :after #("ask-abel") :pattern "test the first turn with ?thing")
    (Beat "walk-rose" "walk-to-rose-bend" dian.id
     "Dian walks with you from Violet Row to Rose Bend. At the join she stops on the side of the path and points back to the watchmaker. The milk kiosk is ahead on Rose Bend. ‘A person doesn't need to see both at once,’ she says. ‘They need to know which one comes first, and what to look for after the turn.’ She leaves room for a person carrying a bag to pass before you cross the path."
     "The connected streets make an ordered route: watchmaker, turn, then milk kiosk." :after #("test-first-turn") :reveal #(#(dian.id rose.id) #(pad.id rose.id)) :pattern "walk to rose bend with ?thing")
    (Beat "ask-tari" "ask-about-milk-board" tari.id
     (+ "Tari meets you at the public kiosk at " (get kiosk.fields "address") ". The milk board notice card belongs to the kiosk and stays on its shelf. ‘It tells people about the milk, so I don't want a route card covering it,’ Tari says. Dian explains the two corners. Tari offers a separate space beside the board if the route can be read while the counter and approach remain clear.")
     "Tari offers separate space beside the milk board without covering the kiosk's notice." :after #("walk-rose") :pattern "ask ?thing about the milk board")
    (Beat "check-crate" "check-crate-space" tag.id
     (+ "The doorstep crate's " (tag.attribute "hue" "spring-morning") " stock tag marks its place. Tari keeps the tag on its shelf and the crate available for the kiosk. You set the test card beside it; a person arriving with a bag needs that space to stop. Tari moves your separate card to the side of the milk board. ‘The direction should not send someone to a place where they block the work once they arrive,’ he says.")
     "The crate and its stock tag stay available; the route card needs a separate place." :after #("ask-tari") :pattern "check the space by ?thing")
    (Beat "compare-landmarks" "compare-the-landmarks" dian.id
     "Dian reads her note: ‘Pass the watchmaker pickup case on Violet Row. Take the next joined street, Rose Bend. The milk board is ahead.’ You point to each place as she says it, including the name of the street between them. Tari asks whether ‘next joined street’ might still be too vague. They add ‘Rose Bend’ in the same size as the other words. Dian keeps the page in her own pad and copies the short version to the separate card."
     "Dian names the watchmaker, Rose Bend, and the milk board in their actual order." :after #("check-crate") :reveal #(#(card rose.id)) :pattern "compare the landmarks with ?thing")
    (Beat "test-reverse" "test-the-return" tari.id
     "Tari reads the card backward as if leaving the kiosk: ‘Milk board, Violet Row, watchmaker.’ Dian stops him. ‘The return needs its own turn, not just the same words in reverse.’ They walk as far as the street join and point to the watchmaker from there. Tari writes a small RETURN line on the back of the separate card. It says to take Violet Row and look for the pickup case. The forward directions remain on the front."
     "The return direction names Violet Row and the watchmaker separately from the outward route." :after #("compare-landmarks") :pattern "test the return with ?thing")
    (Beat "test-reading" "test-card-reading" tari.id
     "You stand where a visitor can read beside the milk board without blocking the counter. Tari holds the card while Dian reads from the approach. She can make out ROSE BEND but not the smaller return line. Tari rewrites it at the same size and leaves a space between the two directions. He puts the kiosk notice back into view and checks that the separate card does not cover it."
     "The route card is readable from the side without covering the kiosk's own notice." :after #("compare-landmarks") :pattern "test the card reading with ?thing")
    (Beat "practice-meeting" "practice-the-meeting" tari.id
     "Dian pretends to be the visitor and approaches the milk board. Tari says, ‘I'm Tari. Are you looking for the kiosk?’ Dian says yes. He points to a waiting place outside the route to the crate. When she pretends to be a different visitor, he asks the same question rather than assuming. ‘A meeting needs a name and a place,’ he says. Dian writes both on a separate strip, not on the kiosk's notice."
     "Tari practices a named meeting beside the milk board without blocking the crate." :after #("compare-landmarks") :reveal #(#(strip rose.id)) :pattern "practice the meeting with ?thing")
    (Beat "discuss-choice" "discuss-the-route" dian.id
     "Dian looks at the tested directions. ‘I could walk with the visitor, leave a separate card for anyone, or ask Tari to meet us at the bend,’ she says. Tari adds that a card can help while Dian is away, but an in-person meeting gives a visitor a chance to ask a different question. Dian says she will not promise Tari's time without asking him. They choose a plan that leaves the kiosk's work and the visitor's own pace intact."
     "Dian can walk with the visitor, leave a public card, or arrange a named meeting with Tari." :after #("compare-landmarks") :pattern "discuss the route with ?thing")
    (Beat "walk-with-visitor" "walk-the-route" dian.id
     "Dian meets the visitor at the watchmaker side of Violet Row. She points to the pickup case from the path and asks the visitor to say which street comes next. ‘Rose Bend,’ the visitor says. They walk together to the join, leaving room for a person coming the other way. At the milk board the visitor recognizes the kiosk. Dian keeps her route pad and does not enter the staff workshop."
     "Dian walks with the visitor and lets them identify the two landmarks in order." :after #("discuss-choice") :group "route-plan" :reveal #(#(dian.id rose.id) #(pad.id dian.id)) :pattern "walk the route with ?thing")
    (Beat "leave-directions" "post-route-card" tari.id
     "Tari places the separate route card beside the milk board, with the forward route and return line both readable. The kiosk's own notice and stock tag remain visible. Dian reads the card once from the approach, then keeps her route pad. Tari agrees to remove the card if it starts to obstruct the counter. A person can now find the sequence without waiting for Dian, while still asking Tari a question if needed."
     "Tari posts a separate readable route card beside the milk board." :after #("discuss-choice" "test-reading" "test-reverse") :group "route-plan" :reveal #(#(card board.id) #(pad.id dian.id)) :pattern "post the route card with ?thing")
    (Beat "meet-at-bend" "arrange-a-meeting" tari.id
     "Dian asks Tari whether he can meet the visitor beside the milk board at the agreed time. He checks the kiosk and says yes. They write his name and the place on a separate strip for the visitor, leaving the kiosk notice untouched. Dian will walk the first part with the visitor; Tari will greet them at Rose Bend, outside the crate path. Neither promises an unattended meeting point if Tari has to leave."
     "Dian and Tari arrange a named meeting beside the milk board at an agreed time." :after #("discuss-choice" "practice-meeting") :group "route-plan" :reveal #(#(strip board.id) #(pad.id dian.id)) :pattern "arrange a meeting with ?thing"))
  :rooms [violet.id rose.id home.id kiosk.id board.id crate.id watch.id pickup.id] :closed [home.id watch.id pickup.id]
  :cast {dian.id violet.id abel.id violet.id tari.id board.id}
  :props {pad.id violet.id notice.id None tag.id None marker.id None card None arrow None map None seat None strip None}
  :local {card (Entity "item" "the separate route card" #("route card") "A card names the watchmaker, Rose Bend, and milk board in order.") arrow (Entity "feature" "the turn arrow" #("arrow") "An arrow can show the direction without covering a notice.") map (Entity "feature" "the small route map" #("map") "A drawing of two connected streets.") seat (Entity "feature" "the waiting place" #("seat") "A place beside the board, clear of the crate path.") strip (Entity "item" "the meeting strip" #("strip") "Tari's name and the meeting place are written here.")}
  :fixtures [pad.id notice.id tag.id marker.id card strip]
  :aliases {dian.id #("dian") abel.id #("abel") tari.id #("tari") pad.id #("route pad") notice.id #("milk notice") tag.id #("stock tag") marker.id #("pickup marker")}
  :answers {"what is the route plan" route-answer "which landmarks were checked" landmark-answer "who keeps the route pad" pad-answer "where is the route card" (fn [w] (at-item w card)) "where is the stock tag" (fn [w] (at-item w tag.id))}
  :village v))
(setv entry-room violet.id anchor-facts #("dian-webb" "dian-webb-route-pad" "violet-watchmaker" "violet-watchmaker-pickup-case-location-marker" "abel-nunn" "rose-bend-milk-kiosk" "rose-bend-milk-kiosk-milk-board-notice-card" "rose-bend-milk-kiosk-doorstep-crate-stock-tag" "tari-day"))
(setv walkthroughs {"walk-with-visitor" #("Ask Dian Webb about the visitor." "Ask Dian Webb about the route pad." "Ask Abel Nunn about the pickup case." "Test the first turn with Dian Webb." "Walk to rose bend with Dian Webb." "Go to Rose Bend." "Go to Rose Bend Milk Kiosk." "Go to Milk Board." "Ask Tari Day about the milk board." "Go to Rose Bend Milk Kiosk." "Go to Doorstep Crate." "Check the space by Doorstep Crate stock tag." "Go to Rose Bend Milk Kiosk." "Go to Rose Bend." "Compare the landmarks with Dian Webb." "Discuss the route with Dian Webb." "Walk the route with Dian Webb.")
 "leave-directions" #("Ask Dian Webb about the visitor." "Ask Dian Webb about the route pad." "Ask Abel Nunn about the pickup case." "Test the first turn with Dian Webb." "Walk to rose bend with Dian Webb." "Go to Rose Bend." "Go to Rose Bend Milk Kiosk." "Go to Milk Board." "Ask Tari Day about the milk board." "Go to Rose Bend Milk Kiosk." "Go to Doorstep Crate." "Check the space by Doorstep Crate stock tag." "Go to Rose Bend Milk Kiosk." "Go to Rose Bend." "Compare the landmarks with Dian Webb." "Discuss the route with Dian Webb." "Go to Rose Bend Milk Kiosk." "Go to Milk Board." "Test the card reading with Tari Day." "Test the return with Tari Day." "Post the route card with Tari Day.")
 "meet-at-bend" #("Ask Dian Webb about the visitor." "Ask Dian Webb about the route pad." "Ask Abel Nunn about the pickup case." "Test the first turn with Dian Webb." "Walk to rose bend with Dian Webb." "Go to Rose Bend." "Go to Rose Bend Milk Kiosk." "Go to Milk Board." "Ask Tari Day about the milk board." "Go to Rose Bend Milk Kiosk." "Go to Doorstep Crate." "Check the space by Doorstep Crate stock tag." "Go to Rose Bend Milk Kiosk." "Go to Rose Bend." "Compare the landmarks with Dian Webb." "Discuss the route with Dian Webb." "Go to Rose Bend Milk Kiosk." "Go to Milk Board." "Practice the meeting with Tari Day." "Arrange a meeting with Tari Day.")})
(when (and (= __name__ "__main__") (in "--play" sys.argv)) (play-connected story-type))
