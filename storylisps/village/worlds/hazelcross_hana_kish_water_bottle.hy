"An unexpected slide gives Aki a chance to test Pio's guess."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      bottle (v.fact "hana-kish-water-bottle")
      hana (v.fact "hana-kish")
      aki (v.fact "aki-kish")
      pio (v.fact "pio-kish")
      home (v.fact "hazelcross-25-long-paddock")
      street (v.fact "long-paddock")
      board "kish-slide-wet-board"
      rim "kish-slide-rim"
      dry-board "kish-slide-dry-board"
      card "kish-slide-card"
      tray "kish-slide-tray"
      cloth "kish-slide-cloth")

(assert (and (= (bottle.one "owner") hana.id)
             (bottle.allowed? "shift" hana.id)
             (= (bottle.attribute "base") "steel")))
(assert (= (get hana.fields "pronouns") "she"))
(assert (and (= (get aki.fields "pronouns") "they")
             (< (get aki.fields "age") (get hana.fields "age"))
             (< (get aki.fields "age") (get pio.fields "age"))))
(assert (= (get pio.fields "pronouns") "he"))
(assert (and (= (get home.fields "access") "family")
             (= (home.one "street") street.id)
             (= (street.attribute "access") "open")))

(setv entry-room street.id
      anchor-facts #("hana-kish-water-bottle" "hana-kish" "aki-kish"
                     "pio-kish" "hazelcross-25-long-paddock" "long-paddock"))

(defn bottle-place [w] (at-item w bottle.id))
(defn card-place [w] (at-item w card))
(defn cloth-place [w] (at-item w cloth))
(defn tray-place [w] (at-item w tray))

(defn aki-test [w]
  (cond
    (in "dry-comparison" w.story)
      "Aki saw the card move on the wet board with the air blocked. After drying it, they saw it stay on a dry board at the same angle."
    (in "block-air" w.story)
      "Aki saw the card move on the wet board even with the air blocked. They have not yet compared it with a dry board."
    (in "release-card" w.story)
      "Aki saw the card move on the wet board. They want to try it again with the air blocked."
    (in "set-card" w.story)
      "Aki has set out a card for a test, but has not yet let it slide."
    True "Aki noticed the wet edge and wants to test what made the bottle move."))

(defn pio-thought [w]
  (cond
    (in "pio-changes" w.story)
      "Pio has changed his mind. On these boards, the wet surface made a difference; he does not claim to know what every gust might do."
    (in "dry-comparison" w.story)
      "Pio has seen the dry comparison, but has not yet said what he makes of it."
    True "Pio guessed that a little wind moved the bottle. He has not yet seen the full comparison."))

(defn hana-plan [w]
  (cond
    (in "hand-end" w.story)
      "Hana has her bottle in her hand and intends to carry it."
    (in "lift-bottle" w.story)
      "Hana has picked up her bottle and means to carry it."
    (in "rest-bottle" w.story)
      "Hana chose to carry her bottle. For the moment it rests on the cloth while she dries her hand."
    (in "choose-hand" w.story)
      "Hana chose to carry her bottle; that choice did not move it."
    (in "tray-end" w.story)
      "Hana is leaving her bottle on the level tray for this pause."
    (in "place-bottle" w.story)
      "Hana has placed her bottle on the level tray for the pause."
    (in "choose-tray" w.story)
      "Hana chose the tray for the pause; she has not yet placed her bottle on it."
    (in "offer-plans" w.story)
      "Hana is thinking about a level tray or carrying the bottle in her hand."
    True "Hana wants a place for her bottle while the three of them stop outside."))

(setv story-type
  (connected-story
    "Hana's Bottle and the Wet Edge"
    street.id
    "Hana's red bottle starts to slide down a board on Long Paddock. A little water from Pio's cup has spread across the board's lower edge. The bottle is still upright, but its steel base is moving toward the rim. ‘Wind,’ Pio says. Aki bends close. ‘Or water. Can we find out?’ Hana reaches for her bottle."
    "Help Hana stop the bottle, test the wet edge and choose where the bottle should rest."
    {"tray-end" #("bottle-on-tray" "Hana leaves the bottle on the level tray for their pause.")
     "hand-end" #("bottle-in-hand" "Hana carries the bottle in her hand.")}

    #((Beat "steady" "steady-bottle" hana.id
       "‘I've got it,’ Hana says. You hold the board still while she catches the bottle before it reaches the rim. Its steel base gives a small, sharp sound against the wood. Hana keeps the bottle in her own hand. Pio looks up at the still leaves; Aki points instead to the bright wet edge where the bottle had been standing."
       "Hana caught and holds her bottle."
       :reveal #(#(bottle.id hana.id))
       :pattern "steady the bottle with ?thing")

      (Beat "set-card" "set-test-card" aki.id
       "Aki finds a small card and sets it on the damp board, above the wet edge. ‘It isn't a bottle,’ they say, ‘but we can watch it without putting Hana's drink at risk.’ Pio wants to release it at once. You help Aki line up the card with the rim, while Hana holds her bottle and watches the card rather than the leaves."
       "Aki set the test card on the damp board."
       :after #("steady")
       :reveal #(#(card board))
       :pattern "set the test card with ?thing")

      (Beat "release-card" "release-test-card" pio.id
       "Pio lets go of the card. It slips across the wet edge and comes to rest at the rim with a soft tap. ‘There,’ he says. ‘That little bit of air did it.’ Aki looks at the card, then at the board. ‘Maybe. You let it go on a slope too.’ Hana smiles. ‘One thing at a time, please.’"
       "The card slid to the rim; Pio still thought wind was the cause."
       :after #("set-card")
       :reveal #(#(card rim))
       :pattern "release the card with ?thing")

      (Beat "block-air" "block-test-air" aki.id
       "At Aki's request you hold your hands beside the board to block the air. Aki returns the card to its starting place and lets it go again. It still slides across the wet edge to the rim. ‘I felt hardly any air,’ you say. Aki nods. ‘Now we need to try a dry surface at the same angle.’"
       "The card reached the rim again with the air blocked."
       :after #("release-card")
       :reveal #(#(card rim))
       :pattern "block the air for ?thing")

      (Beat "dry-comparison" "compare-dry-board" aki.id
       "Aki dries the card and places it on a dry board set at the same angle. You keep your hands beside this board just as before. When Aki lets go, the card stays where it is. Pio bends down for a closer look. ‘Same angle,’ he says, and touches neither board. Hana's bottle remains in her hand."
       "The dry card stayed on the dry board at the same angle."
       :after #("block-air")
       :reveal #(#(card dry-board))
       :pattern "compare the dry board with ?thing")

      (Beat "pio-changes" "hear-pio-change" pio.id
       "Pio rubs his chin. ‘I was too quick. The card moved on the wet board even when you blocked the air, but stayed on the dry one. The wet surface made a difference here.’ Aki gives him a quick smile. ‘That's what I wanted to know.’ Pio smiles back. ‘I still can't tell you what a strong gust would do.’"
       "Pio accepted the wet surface made a difference in the test."
       :after #("dry-comparison")
       :pattern "hear the result from ?thing")

      (Beat "offer-plans" "weigh-bottle-plans" hana.id
       "Hana turns the bottle in her hand. ‘I wanted to put it down while we stop, but not on that wet slope.’ She points to a small tray and a cloth. ‘We could level the tray for this pause. Or I could carry the bottle; I'd like to dry my hand first.’ She asks which plan you will help her try."
       "Hana offered a level tray or carrying the bottle."
       :after #("pio-changes")
       :pattern "weigh the plans with ?thing")

      (Beat "choose-tray" "choose-level-tray" hana.id
       "‘Let's make the tray level,’ Hana says. ‘I'd like both hands free for a little while.’ You agree to help. She points to the dry side of the board, where a folded edge can hold the tray level. For now she keeps her bottle in her hand; choosing the tray has not put anything on it."
       "Hana chose the tray; the bottle stayed in her hand."
       :after #("offer-plans")
       :group "bottle-plan"
       :pattern "choose the tray with ?thing")

      (Beat "level-tray" "level-small-tray" pio.id
       "You and Pio set the small tray on the board and fold its cloth edge under the low side. Pio watches the rim as you adjust it. ‘A little more on my side,’ he says. The tray now sits level above the wet edge. Hana keeps her bottle in her hand while Aki looks for a way to try the tray first."
       "The tray was set level on the board."
       :after #("choose-tray")
       :reveal #(#(tray board))
       :pattern "level the tray with ?thing")

      (Beat "try-tray" "try-level-tray" aki.id
       "Aki lifts the dry card from the other board and lays it on the tray. You all watch. It stays where they put it, without running toward either edge. Aki gives the tray a small tap and the card shifts a little, then stops. ‘Good enough for a quiet pause,’ Hana says. ‘Not a place for someone to bump.’"
       "Aki tried the level tray with the card."
       :after #("level-tray")
       :reveal #(#(card tray))
       :pattern "try the tray with ?thing")

      (Beat "place-bottle" "place-bottle-tray" hana.id
       "Hana lifts the card off the tray and sets her bottle there instead. The red bottle stands upright; its steel base no longer touches the wet board. She lays the card on the dry board. ‘I can see it from here,’ she says, and opens and closes her free hand. Pio leaves room around the tray rather than leaning across it."
       "Hana placed her bottle on the level tray."
       :after #("try-tray")
       :reveal #(#(bottle.id tray) #(card dry-board))
       :pattern "settle the bottle with ?thing")

      (Beat "tray-end" "finish-tray-pause" aki.id
       "Aki sits beside the boards, looking at the bottle on its level tray. ‘The card was useful after all,’ they say. Hana sits too, with both hands free. Pio turns his empty cup away from the edge and gives a quiet laugh. ‘Next time I'll look before I name the wind.’ The bottle remains visible on the tray."
       "The bottle remained on the tray for the pause."
       :after #("place-bottle")
       :pattern "share the tray pause with ?thing")

      (Beat "choose-hand" "choose-bottle-hand" hana.id
       "‘I'll carry it,’ Hana says. ‘I want to move about, and I know where it is when it's in my hand.’ She opens her other hand to show a damp palm. You offer to spread the cloth on the dry board while she dries it. The bottle stays in her hand for now; no one has moved it for her."
       "Hana chose to carry the bottle; it stayed in her hand."
       :after #("offer-plans")
       :group "bottle-plan"
       :pattern "choose to carry with ?thing")

      (Beat "spread-cloth" "spread-dry-cloth" aki.id
       "You spread the dry cloth over the dry board with Aki, leaving a clear place away from its edge. Aki presses a fold flat with their palm. ‘There. Hana can use that spot for a moment.’ Hana watches you make room, then holds her damp hand out to the air. She still has the bottle in her other hand."
       "The cloth was spread on the dry board."
       :after #("choose-hand")
       :reveal #(#(cloth dry-board))
       :pattern "spread the cloth with ?thing")

      (Beat "rest-bottle" "rest-bottle-cloth" hana.id
       "Hana sets her bottle on the cloth, well back from the edge. It stays upright while she dries her damp palm on a free corner. ‘I'd rather not carry it with a wet hand,’ she says. Aki watches the bottle without touching it. Pio turns the cup so that its opening points away from the boards."
       "Hana rested the bottle on the cloth while drying her hand."
       :after #("spread-cloth")
       :reveal #(#(bottle.id cloth))
       :pattern "rest the bottle with ?thing")

      (Beat "lift-bottle" "lift-bottle-cloth" hana.id
       "Hana wraps her dry hand around the bottle and lifts it from the cloth. She tries her grip, then takes a short step and stops. ‘That feels better.’ The cloth lies on the dry board, with no bottle on it. Aki folds one loose corner back from the edge while Pio picks up his cup."
       "Hana picked up and holds her bottle."
       :after #("rest-bottle")
       :reveal #(#(bottle.id hana.id))
       :pattern "lift the bottle with ?thing")

      (Beat "hand-end" "finish-carry-pause" hana.id
       "Hana keeps the bottle in her hand as the three of them get ready to walk. She swings her free arm once, then looks back at the boards. ‘I can put it down another time,’ she says. Aki picks up the card by its dry edge. Pio offers them his cup to carry, and Aki asks him to dry it first."
       "Hana carried her bottle away from the boards in her hand."
       :after #("lift-bottle")
       :pattern "finish the carry with ?thing")

      (Beat "aki-memory" "hear-aki-memory" aki.id
       "‘The first time, we didn't block the air,’ Aki says. ‘So that slide alone didn't tell us enough. The second time, your hands were beside the board, and the card still moved.’ They hold their palms up to show the space around the board. ‘I wanted the dry try to have the same angle too, not just a different surface.’"
       "Aki described the earlier tests."
       :after #("dry-comparison")
       :pattern "hear the tests from ?thing")

      (Beat "pio-mistake" "discuss-pio-guess" pio.id
       "Pio lifts his shoulders a little. ‘I saw something move and thought of the air. I didn't stop to ask what else had changed.’ His voice is warm rather than cross. ‘Aki did. The dry board made the difference easier to see.’ Aki says, ‘You let me try it.’ Pio answers, ‘And I'm glad I did.’"
       "Pio explained his earlier guess."
       :after #("pio-changes")
       :pattern "discuss the guess with ?thing")

      (Beat "hana-bottle" "hear-bottle-wish" hana.id
       "‘It's my bottle,’ Hana says. ‘I brought it out for a drink, and I want to decide where it goes.’ She runs a finger around the air as if drawing its round edge. ‘The base is steel. It made a good little sound when it moved, but I don't need to hear that sound again today.’"
       "Hana explained what she wants for her bottle."
       :after #("steady")
       :pattern "hear about the bottle from ?thing")

      (Beat "feel-edge" "feel-wet-edge" pio.id
       "You touch a clear part of the board's lower edge with one fingertip. It comes away damp. Pio touches the same spot after you and holds up his finger. ‘That was my cup,’ he says. ‘I set it down too quickly.’ He wipes his finger on his own sleeve and moves the cup farther from the boards."
       "You and Pio felt the damp edge."
       :after #("set-card")
       :pattern "feel the edge with ?thing"))

    :rooms [street.id home.id]
    :closed [home.id]
    :cast {hana.id street.id aki.id street.id pio.id street.id}
    :props {bottle.id board
            board street.id
            rim street.id
            dry-board street.id
            card None
            tray None
            cloth None}
    :local {board (Entity "feature" "the wet board" #("wet board")
                    "A board with a damp lower edge and a gentle slope.")
            rim (Entity "feature" "the low rim" #("rim")
                  "The low rim beside the sloping board.")
            dry-board (Entity "feature" "the dry board" #("dry board")
                        "A dry board set at the same angle as the wet board.")
            card (Entity "feature" "the test card" #("card")
                   "A small card for comparing the two boards.")
            tray (Entity "feature" "the small tray" #("tray")
                   "A small tray with a cloth edge that can be folded under one side.")
            cloth (Entity "feature" "the dry cloth" #("cloth")
                    "A dry cloth with enough room for the bottle and a hand.")}
    :details {bottle.id "Hana's red bottle has a steel base and a round edge."}
    :aliases {hana.id #("hana")
              aki.id #("aki")
              pio.id #("pio")
              bottle.id #("bottle")}
    :fixtures [bottle.id board rim dry-board card tray cloth]
    :open-holders {board "on" rim "on" dry-board "on" tray "on" cloth "on"}
    :answers {"where is hanas bottle" bottle-place
              "where is the test card" card-place
              "where is the dry cloth" cloth-place
              "where is the small tray" tray-place
              "what did aki show" aki-test
              "what does pio think" pio-thought
              "what is hanas plan" hana-plan}
    :village v))

(setv common
  #("steady the bottle with hana"
    "where is hanas bottle"
    "set the test card with aki"
    "where is the test card"
    "release the card with pio"
    "where is the test card"
    "block the air for aki"
    "where is the test card"
    "compare the dry board with aki"
    "where is the test card"
    "hear the result from pio"
    "weigh the plans with hana"))

(setv walkthroughs
  {"tray-end"
    (+ common
       #("choose the tray with hana"
         "where is hanas bottle"
         "level the tray with pio"
         "try the tray with aki"
         "where is the test card"
         "where is hanas bottle"
         "settle the bottle with hana"
         "where is hanas bottle"
         "share the tray pause with aki"))
   "hand-end"
    (+ common
       #("choose to carry with hana"
         "where is hanas bottle"
         "spread the cloth with aki"
         "where is hanas bottle"
         "rest the bottle with hana"
         "where is hanas bottle"
         "lift the bottle with hana"
         "where is hanas bottle"
         "finish the carry with hana"))})

(setv optional-walkthroughs
  {"tray-end"
    (+ common
       #("hear the tests from aki"
         "discuss the guess with pio"
         "hear about the bottle from hana"
         "feel the edge with pio"
         "choose the tray with hana"
         "level the tray with pio"
         "try the tray with aki"
         "settle the bottle with hana"
         "share the tray pause with aki"))
   "hand-end"
    (+ common
       #("choose to carry with hana"
         "spread the cloth with aki"
         "rest the bottle with hana"
         "hear the tests from aki"
         "discuss the guess with pio"
         "hear about the bottle from hana"
         "feel the edge with pio"
         "lift the bottle with hana"
         "finish the carry with hana"))})
