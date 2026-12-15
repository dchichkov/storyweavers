"A rain hat, a drop of water, and two ways to find the low side."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      hat (v.fact "lena-vega-rain-hat")
      lena (v.fact "lena-vega")
      santi (v.fact "santi-vega")
      inez (v.fact "inez-vega")
      home (v.fact "hazelcross-21-hazel-crescent")
      street (v.fact "hazel-crescent")
      lane (v.fact "clock-lane"))

(assert (= (hat.one "owner") lena.id))
(assert (= (hat.attribute "base") "nylon"))
(assert (hat.allowed? "shift" lena.id))
(assert (and (= (get lena.fields "pronouns") "she")
             (= (get santi.fields "pronouns") "he")
             (= (get inez.fields "pronouns") "she")
             (= (get home.fields "access") "family")
             (= (street.attribute "access") "open")))
(assert (in lane.id (street.targets "joins")))

(setv entry-room street.id
      anchor-facts #("lena-vega-rain-hat" "lena-vega" "santi-vega"
                     "inez-vega" "hazelcross-21-hazel-crescent"
                     "hazel-crescent" "clock-lane")
      tray "rain-test-sloping-tray"
      board "rain-test-level-board"
      spot "rain-test-turning-spot"
      pad "rain-test-low-pad"
      card "rain-test-red-card"
      bottle "rain-test-water-bottle"
      first-drop "rain-test-first-drop"
      second-drop "rain-test-second-drop")

(defn hat-place [w] (at-item w hat.id))
(defn card-place [w] (at-item w card))
(defn first-place [w] (at-item w first-drop))
(defn second-place [w] (at-item w second-drop))

(defn prediction [w]
  (if (in "predict" w.story)
    "You thought a drop would stay on the hat. Inez thought it might run off."
    "You haven't made a prediction about the drop yet."))

(defn first-result [w]
  (cond
    (in "first-run" w.story)
      "The first drop ran from the hat to the low pad. That happened on the sloping tray."
    (in "first-drop" w.story)
      "The first drop is on the hat. Nobody has watched it run yet."
    True "The first drop hasn't been placed on the hat."))

(defn chosen-test [w]
  (cond
    (in "turn-end" w.story)
      "The turned hat is still on the sloping tray. The second drop ran to the low pad."
    (in "level-end" w.story)
      "The hat is on the level board. The second drop stayed on its surface during the watch."
    (in "turn-choice" w.story)
      "You chose to turn the hat on the sloping tray."
    (in "level-choice" w.story)
      "You chose to move the hat to the level board."
    True "You haven't chosen a second test."))

(setv story-type
 (connected-story
  "The Drop That Found the Low Side"
  street.id
  "A cream hat slides across Hazel Crescent. Lena catches it just short of the curb, while Santi's bright laugh turns into a sharp breath. Inez steadies a little tray beside a board on the paving. Santi points at the hat. ‘Will rain stay on it?’ A bottle of water and two dry surfaces offer a way to find out."
  "Predict what a drop will do, then choose a second test after the first surprise."
  {"level-end" #("level-test" "The hat remains on the level board, with the second drop still on it.")
   "turn-end" #("turn-test" "The turned hat remains on the sloping tray, and both drops have reached the low pad.")}
  #(
   (Beat "notice" "hear-hat" santi.id
    "Santi points from Lena's hand to the curb. ‘It went fast!’ He had been watching the hat beside the tray when a little gust sent it over the paving. Lena caught it before it reached the edge. He wants to see a drop on the cream surface, but he isn't sure whether the water will stay there. Inez offers him the bottle to point at, not to pour."
    "Santi described the hat's sudden trip and his question."
    :pattern "ask ?thing about the hat")

   (Beat "predict" "predict-puddle" lena.id
    "You suggest that a drop will sit on the hat like a little puddle. Lena looks at its round edge and says, ‘Let's see.’ Inez shakes her head. ‘I think it'll run off. Look at that tray: one end is higher.’ Santi holds out a finger to show how far a drop might travel, then brings it back before touching the hat."
    "You predicted a drop would stay; Inez didn't agree."
    :after #("notice") :pattern "predict a puddle with ?thing")

   (Beat "settle" "settle-hat" lena.id
    "Lena sets her hat on the sloping tray, with its outer surface facing up. The gray trim catches the soft light. She keeps the hat well back from the tray's low edge, leaving room for a drop to travel. ‘I'll move my own hat,’ she says. Santi bends to look along the tray and finds that one end really is higher."
    "Lena moved her hat from her hand to the sloping tray."
    :after #("predict") :reveal #(#(hat.id tray))
    :pattern "settle the hat with ?thing")

   (Beat "mark-low" "mark-low-edge" card
    "You slide the red card beside the low end of the tray. Its bright edge is easy to see against the cream hat. Inez sets the little pad below that end, where it has been waiting on the paving, and Santi points from the card to the pad. ‘Down there?’ he asks. ‘That's the low side,’ you tell him."
    "You marked the tray's low end with the red card."
    :after #("settle") :reveal #(#(card tray))
    :pattern "mark the low edge with ?thing")

   (Beat "first-drop" "place-first-drop" lena.id
    "Lena tips the bottle just enough to place one small drop near the top of the hat's outer surface. The drop shines against the dull nylon. Santi brings his face closer, then stops with his hands behind him. Inez watches the space between the drop and the red card. For a moment the drop holds its round shape."
    "Lena placed the first drop on the hat."
    :after #("mark-low") :reveal #(#(first-drop hat.id))
    :pattern "place the first drop with ?thing")

   (Beat "first-run" "watch-first-drop" inez.id
    "The drop slips along the hat and over its round edge. It reaches the little pad below the red card. ‘It didn't stay!’ Santi says. Inez smiles, but then looks again at the tray. ‘I said it might run off. I don't know whether the slope made the difference.’ Lena leaves the hat where it is for the moment."
    "The first drop ran from the hat to the low pad."
    :after #("first-drop") :reveal #(#(first-drop pad))
    :pattern "watch the first drop with ?thing")

   (Beat "plan" "compare-tests" santi.id
    "Santi points at the board. ‘Flat?’ Then he points at the hat. ‘Turn?’ Lena explains the two ideas. They could move the hat onto the level board and try another drop, or turn the hat around while leaving it on the sloping tray. Inez wants to know whether the drop follows the low side even when the hat faces the other way."
    "The group compared a level test with a turning test."
    :after #("first-run") :pattern "compare the tests with ?thing")

   (Beat "level-choice" "choose-level" lena.id
    "You choose the level board. Lena holds a finger beside it so Santi can see that neither end is raised like the tray. ‘We'll leave the tray and card where they are,’ she says. The hat is still on the tray; choosing the board hasn't moved it. Inez wants to watch whether a drop stays when the surface beneath the hat is level."
    "You chose the level board; the hat has not moved yet."
    :after #("plan") :group "rain-test-choice"
    :pattern "choose the level board with ?thing")

   (Beat "level-move" "move-to-board" lena.id
    "Lena lifts her hat from the tray and sets it on the level board, outer surface up as before. The red card still marks the tray's low end, and the first drop remains on the pad. Santi looks between the two supports. ‘Flat now,’ he says. Lena waits for the hat to settle before reaching for the bottle."
    "Lena moved the hat to the level board."
    :after #("level-choice") :reveal #(#(hat.id board))
    :pattern "move the hat to the board with ?thing")

   (Beat "level-drop" "place-level-drop" lena.id
    "Lena places another small drop near the top of the hat, as she did before. This time the hat rests on the level board. Santi counts softly, ‘One, two,’ while Inez watches without touching the board. The new drop shines on the cream surface. The first is still on the pad beside the sloping tray."
    "Lena placed a second drop on the hat on the level board."
    :after #("level-move") :reveal #(#(second-drop hat.id))
    :pattern "place the level drop with ?thing")

   (Beat "level-end" "watch-level-drop" inez.id
    "You watch with Inez while Santi counts to five. The second drop stays on the hat during the count. ‘Your puddle stayed this time,’ Inez says, ‘but we changed the support.’ Lena leans close to see it shine, then leaves the hat on the board. Santi holds up five fingers and asks whether they can watch another drop another day."
    "The second drop stayed on the hat during the level test."
    :after #("level-drop") :pattern "watch the level drop with ?thing")

   (Beat "turn-choice" "choose-turn" lena.id
    "You choose to turn the hat on the sloping tray. ‘Same tray, other way round,’ Santi says, moving his finger in a circle in the air. Lena agrees to handle her hat. It hasn't turned yet. Inez points to the red card and says she will watch that low side, rather than only watching the hat's seam."
    "You chose to turn the hat; it has not turned yet."
    :after #("plan") :group "rain-test-choice"
    :pattern "choose to turn the hat with ?thing")

   (Beat "turn-move" "turn-on-tray" lena.id
    "Lena lifts and turns her hat around on the tray, setting it on the turning spot with the outer surface still facing up. The tray stays sloped toward the red card. Santi checks that the seam now faces the other way. The first drop remains on the pad. ‘Will it go back the way it came?’ he asks."
    "Lena turned the hat on the sloping tray."
    :after #("turn-choice") :reveal #(#(hat.id spot))
    :pattern "turn the hat with ?thing")

   (Beat "turn-drop" "place-turn-drop" lena.id
    "Lena puts a second small drop near the top of the turned hat. Santi follows it with one finger in the air, careful not to touch. Inez crouches by the red card. The tray still slopes toward her, though the hat's seam faces the other way. The new drop holds its round shape for a moment."
    "Lena placed a second drop on the turned hat."
    :after #("turn-move") :reveal #(#(second-drop hat.id))
    :pattern "place the turning drop with ?thing")

   (Beat "turn-end" "watch-turn-drop" inez.id
    "The second drop runs over the hat's edge and reaches the pad beside the first. ‘It found the red side again!’ Santi says. Inez nods. ‘The hat turned, but the low side didn't.’ Lena leaves her hat on the turning spot. Santi studies the two drops together, then turns his hand around to show Lena what she did."
    "The second drop reached the low pad after the hat was turned."
    :after #("turn-drop") :reveal #(#(second-drop pad))
    :pattern "watch the turning drop with ?thing")

   (Beat "hat-owner" "ask-hat-owner" lena.id
    "Lena taps the gray trim with one finger. ‘It's my rain hat. I brought it out from home, and I'll do the moving.’ She likes that Santi has a question about it, but she doesn't want the hat sent sliding again. ‘You can tell me where you'd like it, and I'll see if that works,’ she says."
    "Lena offered to move her own hat for the test."
    :after #("notice") :pattern "ask ?thing who moves the hat")

   (Beat "gust-story" "hear-gust-story" santi.id
    "Santi stretches both arms toward the curb. ‘It went this way, and Lena went that way!’ He takes a careful step to show the catch, then stops beside Inez. Lena laughs in her low voice. ‘I was nearly too slow.’ Santi likes telling that part best; he makes his hands into a round hat and catches it again."
    "Santi showed how Lena caught the hat earlier."
    :after #("notice") :pattern "ask ?thing about the gust")

   (Beat "slope-talk" "hear-slope-talk" inez.id
    "Inez holds one hand like the sloping tray and walks two fingers down it. ‘I thought the drop might follow the slope. That was a guess, not something I could see before we tried.’ She turns her hand level. ‘A different support might tell us more.’ Santi tries the same two finger walk and makes a soft tapping sound."
    "Inez explained the reason for her prediction."
    :after #("predict") :pattern "ask ?thing why she guessed")

   (Beat "first-witness" "hear-first-witness" santi.id
    "Santi traces a short line in the air. ‘It went down and off.’ He is talking about the first drop he watched, not a new one. ‘I thought it would stay for my count.’ Inez asks him which side it went toward, and he points at the red card. He seems pleased that the card gives him a way to show her."
    "Santi described the path of the first drop."
    :after #("first-run") :pattern "ask ?thing what he saw")

   (Beat "care-talk" "hear-care-talk" lena.id
    "Lena rubs a thumb and finger together. ‘A little water can be wiped off my hat when we're done.’ She doesn't reach for it now. Santi asks if a big pour would be better. ‘A small drop is enough for me to see,’ she says. He makes a tiny space between his finger and thumb and holds it up."
    "Lena explained how she intends to care for her hat."
    :after #("first-run") :pattern "ask ?thing about caring for the hat")

   (Beat "fair-talk" "hear-fair-talk" inez.id
    "Inez points from the bottle to the place near the top of the hat where Lena placed the first drop. ‘Another small drop, near the top again,’ she suggests. ‘Then we can watch what changing one thing does.’ Santi asks whether he can count. ‘Please do,’ she says. ‘You may see something I miss while I'm watching the edge.’"
    "Inez suggested using another small drop near the top."
    :after #("plan") :pattern "ask ?thing about another drop")
   )
  :rooms [street.id lane.id home.id]
  :closed [home.id]
  :cast {lena.id street.id santi.id street.id inez.id street.id}
  :props {hat.id lena.id
          tray street.id board street.id spot tray pad street.id
          card street.id bottle street.id first-drop None second-drop None}
  :local {
    tray (Entity "feature" "the sloping tray" #("tray")
                 "A small tray with one end higher than the other.")
    board (Entity "feature" "the level board" #("board")
                  "A small, level board on the paving.")
    spot (Entity "feature" "the turning spot" #("turning spot")
                 "A place on the tray for the hat after it is turned.")
    pad (Entity "feature" "the low pad" #("pad")
                "A little pad beside the tray's low end.")
    card (Entity "feature" "the red card" #("card")
                 "A red card, bright enough to mark an edge.")
    bottle (Entity "feature" "the water bottle" #("bottle")
                   "A bottle with enough water for small drops.")
    first-drop (Entity "feature" "the first drop" #("first drop")
                       "The small drop used in the first test.")
    second-drop (Entity "feature" "the second drop" #("second drop")
                        "The small drop used in the second test.")}
  :details {street.id "The paved crescent curves past the houses. Clock Lane joins it nearby."
            home.id "A brick home with green trim stands beside Hazel Crescent."
            hat.id "Lena's light cream nylon rain hat has gray trim and a round edge."}
  :aliases {lena.id #("lena") santi.id #("santi") inez.id #("inez")
            hat.id #("hat" "rain hat")}
  :fixtures [hat.id tray board spot pad card bottle first-drop second-drop]
  :open-holders {tray "on" board "on" spot "on" pad "on" hat.id "on"}
  :answers {"where is lenas hat" hat-place
            "where is the red card" card-place
            "where is the first drop" first-place
            "where is the second drop" second-place
            "what was the prediction" prediction
            "what happened to the first drop" first-result
            "which test did we choose" chosen-test}
  :village v))

(setv common
 #("ask santi about the hat"
   "predict a puddle with lena"
   "where is lenas hat"
   "settle the hat with lena"
   "where is lenas hat"
   "where is the red card"
   "mark the low edge with card"
   "where is the red card"
   "where is the first drop"
   "place the first drop with lena"
   "where is the first drop"
   "watch the first drop with inez"
   "where is the first drop"
   "compare the tests with santi"))

(setv level-route
 #("choose the level board with lena"
   "where is lenas hat"
   "move the hat to the board with lena"
   "where is lenas hat"
   "where is the second drop"
   "place the level drop with lena"
   "where is the second drop"
   "watch the level drop with inez"))

(setv turn-route
 #("choose to turn the hat with lena"
   "where is lenas hat"
   "turn the hat with lena"
   "where is lenas hat"
   "where is the second drop"
   "place the turning drop with lena"
   "where is the second drop"
   "watch the turning drop with inez"))

(setv walkthroughs
 {"level-end" (+ common level-route)
  "turn-end" (+ common turn-route)})

(setv optional-walkthroughs
 {"level-end"
  (+ #("ask santi about the hat"
       "ask lena who moves the hat"
       "ask santi about the gust"
       "predict a puddle with lena"
       "ask inez why she guessed"
       "settle the hat with lena"
       "mark the low edge with card"
       "place the first drop with lena"
       "watch the first drop with inez"
       "ask santi what he saw"
       "ask lena about caring for the hat"
       "compare the tests with santi"
       "ask inez about another drop")
     level-route)
  "turn-end"
  (+ #("ask santi about the hat"
       "ask lena who moves the hat"
       "ask santi about the gust"
       "predict a puddle with lena"
       "ask inez why she guessed"
       "settle the hat with lena"
       "mark the low edge with card"
       "place the first drop with lena"
       "watch the first drop with inez"
       "ask santi what he saw"
       "ask lena about caring for the hat"
       "compare the tests with santi"
       "ask inez about another drop")
     turn-route)})
