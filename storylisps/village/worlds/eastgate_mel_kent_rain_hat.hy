"Mel's Rain Hat and the Wandering Drop."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      hat (v.fact "mel-kent-rain-hat")
      mel (v.fact "mel-kent")
      lia (v.fact "lia-kent")
      home (v.fact "eastgate-25-milk-row")
      street (v.fact "milk-row"))

(assert (= (hat.one "owner") mel.id))
(assert (and (hat.allowed? "shift" mel.id) (= (hat.attribute "base") "nylon")))
(assert (and (= (get mel.fields "pronouns") "they")
             (= (get lia.fields "pronouns") "she")))
(assert (and (= (get home.fields "access") "family")
             (= (home.one "street") street.id)))
(assert (and (= (street.attribute "access") "open")
             (< (get mel.fields "age") (get lia.fields "age"))))

(setv entry-room street.id
      anchor-facts #("mel-kent-rain-hat" "mel-kent" "lia-kent"
                     "eastgate-25-milk-row" "milk-row")
      board "kent-rain-board"
      cup "kent-rain-cup"
      tray "kent-rain-tray"
      first-paper "kent-rain-first-paper"
      second-paper "kent-rain-second-paper"
      card "kent-rain-card"
      edge-drop "kent-rain-edge-drop"
      saucer "kent-rain-saucer"
      caught-drop "kent-rain-caught-drop")

(defn hat-place [w]
  (at-item w hat.id))

(defn first-place [w]
  (at-item w first-paper))

(defn edge-place [w]
  (if (in "first-pour" w.story)
    (at-item w edge-drop)
    "No drop has reached the first paper yet."))

(defn prediction [w]
  (cond
    (in "write-prediction" w.story)
    "The card says Mel thinks a drop will run off the hat. Lia thinks the paper under it will stay dry."
    (in "lia-predicts" w.story)
    "Mel thinks the drop will run off the hat. Lia thinks the paper under it will stay dry; neither thought is on the card yet."
    (in "mel-predicts" w.story)
    "Mel thinks a drop will run off the hat. Lia has not given her prediction yet."
    True "They have not given their predictions yet."))

(defn finding [w]
  (cond
    (in "catch-pour" w.story)
    "A fresh drop ran down the tilted hat into the saucer. The first paper still has its wet edge."
    (in "center-pour" w.story)
    "The fresh paper under the crown stayed dry in this test. The first paper has a wet edge."
    (in "mel-corrects" w.story)
    "Mel found a wet edge on the first paper. Lia had seen the dry middle and thought the whole paper was dry."
    (in "lia-mistake" w.story)
    "Lia saw the dry middle of the first paper and said the paper was dry. Mel has not yet answered her."
    (in "first-pour" w.story)
    "The drop ran off the hat toward the edge of the first paper. Nobody has said what the whole paper shows yet."
    True "The first drop has not been poured onto the hat."))

(defn next-test [w]
  (cond
    (in "catch-pour" w.story)
    "The saucer caught a drop from the tilted hat."
    (in "center-pour" w.story)
    "The fresh paper has been tested under the crown."
    (in "choose-catch" w.story)
    "The plan is to catch water from the edge. The test has not been poured yet."
    (in "choose-center" w.story)
    "The plan is to test fresh paper under the crown. The test has not been poured yet."
    (in "mel-corrects" w.story)
    "Mel has offered two ways to find out more, but no one has chosen one."
    True "It is too early to choose a second test."))

(defn saucer-state [w]
  (cond
    (in "catch-pour" w.story)
    (+ "The saucer caught a drop. " (at-item w saucer))
    (in "set-saucer" w.story)
    (+ "The saucer is empty. " (at-item w saucer))
    True "Lia has a small saucer; it is not out for the test."))

(setv story-type
  (connected-story
    "Mel's Rain Hat and the Wandering Drop"
    street.id
    "A gust flips the brim of Mel's tan rain hat just as a cup of water begins to tip. Mel catches the hat; Lia reaches for the cup. On the paved street, a sheet of paper waits on a low board. ‘Will the hat keep that dry?’ Lia asks. Mel looks at the round edge rather than answering at once."
    "Make a prediction, try the hat, and help Mel and Lia choose a second test."
    {"center-end" #("paper-under-crown"
                    "The first paper is on the tray, and the fresh paper is under the hat on the board.")
     "catch-end" #("drop-in-saucer"
                   "The hat rests tilted on the tray, with a drop caught in the saucer.")}
    #(
      (Beat "steady-cup" "steady-cup" cup
        "You steady the cup before it can tip. A little water runs down its side and cools your fingers, but the paper on the board stays dry. Mel gives a quick smile. ‘There. Now we can use a drop instead of the whole cup.’ Lia lets go and puts her hands in her pockets. The cup stays beside the board."
        "You steadied the cup."
        :pattern "steady ?thing for the test")

      (Beat "mel-predicts" "mel-predicts" mel.id
        "Mel holds the small hat by its firm edge and turns it in the soft light. ‘I think the drop will run down and off,’ they say quietly. ‘It might not stay where we put it.’ They point to the round edge, then to the paper. ‘I don't know where it will go after that. Let's see before we say.’"
        "Mel predicted that the drop would run off."
        :after #("steady-cup")
        :pattern "hear the prediction from ?thing")

      (Beat "lia-predicts" "lia-predicts" lia.id
        "Lia bends to see the hat from the side. ‘I think the paper under it will stay dry,’ she says. ‘The water should run off the edge.’ Mel looks from the edge to the paper, but lets her finish. Lia takes a small card from her pocket. ‘Write both thoughts down. I don't want to change mine after I see.’"
        "Lia predicted that the paper under the hat would stay dry."
        :after #("mel-predicts")
        :pattern "invite a prediction from ?thing")

      (Beat "write-prediction" "write-prediction" lia.id
        "You write on Lia's card: Mel thinks the drop will run off; Lia thinks the paper under the hat will stay dry. Lia sets the card at the far end of the board, clear of the paper. ‘Those aren't quite the same thought,’ Mel says. Lia reads both lines and nods. The cup has not been tipped over the hat."
        "The two predictions are on the card."
        :after #("lia-predicts")
        :reveal #(#(card board))
        :pattern "write the predictions with ?thing")

      (Beat "set-hat" "set-hat" mel.id
        "Mel lays their hat crown up on the board. A little of the paper is under its round edge, and the rest is clear to see. They press the hat lightly to stop it rocking, then take their hand away. ‘That's where I want it,’ they say. The card stays at the other end of the board, away from the cup."
        "Mel set their hat on the board."
        :after #("write-prediction")
        :reveal #(#(hat.id board))
        :pattern "ask ?thing to set the hat")

      (Beat "first-pour" "first-pour" cup
        "You tip a small drop from the cup onto the crown and return the cup beside the board. The drop shines for a moment, then runs down the nylon. It slips off at the edge with a tiny plip. The middle of the paper looks pale and dry. A darker spot shows at the edge that is partly under the hat."
        "A drop ran off the hat onto the edge of the first paper."
        :after #("set-hat")
        :reveal #(#(edge-drop first-paper))
        :pattern "tip ?thing over the hat")

      (Beat "lia-mistake" "lia-mistake" lia.id
        "‘Dry!’ Lia says, looking at the pale middle of the paper. She smiles at her prediction and starts to reach for the card. Mel catches the movement and says, ‘Wait.’ Lia keeps her hand above the board. The hat is still where Mel set it; from Lia's side, the dark spot is close to the brim and easy to miss."
        "Lia thought the dry middle was the whole paper."
        :after #("first-pour")
        :pattern "hear the first result from ?thing")

      (Beat "mel-corrects" "mel-corrects" mel.id
        "Mel points to the darker edge. ‘That's wet, even though the middle is dry.’ Lia bends lower. ‘Oh. I looked at one bit and said the whole thing. You're right.’ Mel grins. ‘We could try fresh paper under the crown, or catch what runs off the edge.’ Lia leaves the card alone. Both ideas need the first paper just as it is for now."
        "Mel showed Lia the wet edge and offered two tests."
        :after #("lia-mistake")
        :pattern "follow the pointing of ?thing")

      (Beat "choose-center" "choose-center" mel.id
        "‘Let's try the middle,’ you say. Mel takes a fresh piece of paper from their pocket but keeps it in their hand. ‘We'll put it under the crown, not under the edge where the water ran off.’ Lia wants to keep the first sheet to compare. The hat and the wet sheet have not moved while you choose."
        "You chose the fresh paper test."
        :after #("mel-corrects")
        :group "second-test"
        :pattern "choose the crown test with ?thing")

      (Beat "move-first" "move-first" first-paper
        "You slide the first paper out from under the brim and set it on the tray. The dark spot goes with it. Mel keeps the hat steady while you do it, then lets go. Lia brings her face close to the sheet. ‘I can see the spot from this side now,’ she says. The board has room for the fresh paper."
        "You moved the first paper and its wet spot to the tray."
        :after #("choose-center")
        :reveal #(#(first-paper tray))
        :pattern "slide ?thing onto the tray")

      (Beat "set-fresh" "set-fresh" mel.id
        "Mel lifts the hat just enough to slide the fresh paper under the crown, then lowers it onto the board again. The paper reaches the middle but does not stick out under the low edge where the first drop fell. ‘A smaller piece, a different place,’ they say. Lia keeps a finger by the first sheet on the tray, without touching its wet spot."
        "Mel set fresh paper under the crown."
        :after #("move-first")
        :reveal #(#(second-paper board))
        :pattern "ask ?thing to set fresh paper")

      (Beat "center-pour" "center-pour" cup
        "You pour another small drop onto the crown and set the cup down again. The water runs to the low edge and off onto the board. Mel lifts one side of the hat to see the fresh paper. It is dry to the touch. They lower the hat again. On the tray, the spot on the first sheet is still dark."
        "The fresh paper under the crown stayed dry in this test."
        :after #("set-fresh")
        :pattern "pour ?thing over the crown")

      (Beat "center-end" "center-end" mel.id
        "Mel points first to the dry fresh paper, then to the wet edge on the tray. ‘Both were under the hat, but not in the same place.’ Lia laughs softly. ‘I should have asked which bit.’ Mel leaves the hat over the fresh sheet and holds the board steady as Lia brings the first sheet closer for another look."
        "The two papers remain in different places for comparison."
        :after #("center-pour")
        :pattern "compare the papers with ?thing")

      (Beat "choose-catch" "choose-catch" mel.id
        "‘Let's catch the drop,’ you say. Mel points to the low edge of the hat. ‘If we tilt it over the tray, we can put something there to catch what runs off.’ Lia has a small saucer in her hand. The hat is still on the board and the first paper is still under its edge; choosing has not moved either one."
        "You chose the edge catch test."
        :after #("mel-corrects")
        :group "second-test"
        :pattern "choose the edge test with ?thing")

      (Beat "set-saucer" "set-saucer" lia.id
        "Lia sets her small saucer on the tray. It makes a light clink. ‘I brought this out with the cup,’ she says, ‘and nearly forgot it in my hand.’ Mel points to one side of it. There is room on the tray for the hat, with its edge above the saucer. The first sheet remains on the board."
        "Lia set the saucer on the tray."
        :after #("choose-catch")
        :reveal #(#(saucer tray))
        :pattern "ask ?thing to set the saucer")

      (Beat "tilt-hat" "tilt-hat" mel.id
        "Mel lifts their hat from the board and sets it at an angle on the tray. Its low edge reaches over the saucer. The first paper stays on the board, with its dark spot now clear of the brim. Lia peers at the gap. ‘I can see where to watch.’ Mel takes their hands away; the hat stays tilted."
        "Mel moved the hat to the tray above the saucer."
        :after #("set-saucer")
        :reveal #(#(hat.id tray))
        :pattern "ask ?thing to tilt the hat")

      (Beat "catch-pour" "catch-pour" cup
        "You tip another small drop onto the high side of the hat and put the cup back beside the board. Water runs down the crown, gathers at the low edge and drops into the saucer with a little click. Lia leans close, but Mel sees it first. ‘There it is!’ The hat stays tilted on the tray."
        "A fresh drop ran from the hat into the saucer."
        :after #("tilt-hat")
        :reveal #(#(caught-drop saucer))
        :pattern "pour ?thing toward the saucer")

      (Beat "catch-end" "catch-end" lia.id
        "Lia holds the tray steady while Mel points from the hat's edge to the drop in the saucer. ‘I thought the water would run off,’ she says, ‘but I didn't think about what was waiting there.’ The wet edge of the first paper is visible on the board. Mel leaves the hat tilted so Lia can see the path once more."
        "The hat remains tilted and the saucer holds the caught drop."
        :after #("catch-pour")
        :pattern "trace the water with ?thing")

      (Beat "hat-story" "hat-story" mel.id
        "Mel touches the edge of their hat. ‘It's my rain hat. It usually hangs on a hook at home, but I brought it out for this.’ They turn their hand over. ‘I like that it's light. I don't have to keep pulling it up when I walk.’ Lia smiles. ‘And I like being able to see your face under it.’"
        "Mel spoke about their hat."
        :after #("steady-cup")
        :pattern "ask ?thing about the rain hat")

      (Beat "lia-view" "lia-view" lia.id
        "‘I saw the pale middle first,’ Lia says. ‘From where I stood, that dark edge was easy to miss. Mel saw it and made me look again.’ She puts a finger beside her eye and shuts the other one. ‘A different place to stand can help. It doesn't mean the first look was useless; it means I didn't see everything.’"
        "Lia described what she saw earlier."
        :after #("mel-corrects")
        :pattern "ask ?thing about her first look")

      (Beat "mel-rain" "mel-rain" mel.id
        "Mel looks up at the wide sky over Milk Row. ‘A drop from a cup isn't a whole walk in the rain,’ they say. ‘I'd still like to wear my hat, but I won't say every bit under its edge must stay dry.’ Lia gives them a quick smile. Mel points to the card. ‘We can keep what we wrote, even if we were surprised.’"
        "Mel spoke about a walk in the rain."
        :after #("mel-corrects")
        :pattern "ask ?thing about a rainy walk")
     )
    :rooms [street.id home.id]
    :closed [home.id]
    :cast {mel.id street.id lia.id street.id}
    :props {hat.id mel.id
            board street.id
            cup street.id
            tray street.id
            first-paper board
            second-paper mel.id
            card lia.id
            edge-drop None
            saucer lia.id
            caught-drop None}
    :local {
      board (Entity "feature" "the low board" #("board")
                    "A low board with room for a hat and a small card.")
      cup (Entity "feature" "the water cup" #("cup")
                  "A cup with water for the small test.")
      tray (Entity "feature" "the tray" #("tray")
                   "A shallow tray beside the board.")
      first-paper (Entity "feature" "the first paper" #("first paper")
                          "A small sheet of paper for the first test.")
      second-paper (Entity "feature" "the fresh paper" #("fresh paper")
                           "A small fresh sheet of paper.")
      card (Entity "feature" "the prediction card" #("card")
                   "The card has Mel's and Lia's predictions on it.")
      edge-drop (Entity "feature" "the wet spot" #("wet spot")
                        "A dark spot made by a drop of water.")
      saucer (Entity "feature" "the saucer" #("saucer")
                     "A small saucer with a shallow middle.")
      caught-drop (Entity "feature" "the caught drop" #("caught drop")
                          "A small drop of water in the saucer.")}
    :fixtures [hat.id board cup tray first-paper second-paper card
               edge-drop saucer caught-drop]
    :open-holders {board "on" tray "on" first-paper "on" saucer "in"}
    :aliases {mel.id #("mel") lia.id #("lia") hat.id #("rain hat" "hat")}
    :answers {
      "where is mels rain hat" hat-place
      "where is the first paper" first-place
      "where is the wet spot" edge-place
      "what did they predict" prediction
      "what have they found" finding
      "what is the second test" next-test
      "what is in the saucer" saucer-state}
    :village v))

(setv questions #("where is mels rain hat"
                  "where is the first paper"
                  "where is the wet spot"
                  "what have they found")
      common
      (+ #("steady cup for the test")
         questions
         #("hear the prediction from mel"
           "invite a prediction from lia"
           "what did they predict"
           "write the predictions with lia"
           "ask mel to set the hat")
         questions
         #("tip cup over the hat")
         questions
         #("hear the first result from lia"
           "follow the pointing of mel"
           "what have they found"
           "what is the second test"))
      center-route
      (+ #("choose the crown test with mel"
           "what is the second test")
         questions
         #("slide first paper onto the tray")
         questions
         #("ask mel to set fresh paper"
           "pour cup over the crown")
         questions
         #("what is the second test"
           "compare the papers with mel"))
      catch-route
      (+ #("choose the edge test with mel"
           "what is the second test")
         questions
         #("ask lia to set the saucer"
           "what is in the saucer"
           "ask mel to tilt the hat")
         questions
         #("pour cup toward the saucer")
         questions
         #("what is in the saucer"
           "what is the second test"
           "trace the water with lia"))
      extra #("ask mel about the rain hat"
              "ask lia about her first look"
              "ask mel about a rainy walk"))

(setv walkthroughs
      {"center-end" (+ common center-route)
       "catch-end" (+ common catch-route)}
      optional-walkthroughs
      {"center-end" (+ common extra center-route)
       "catch-end" (+ common extra catch-route)})
