"An oval tile, a folded card, and two ways to test a guess."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      marker (v.fact "spinney-seed-house-sieve-table-place-marker")
      house (v.fact "spinney-seed-house")
      sieve (v.fact "spinney-seed-house-sieve-table")
      street (v.fact "church-spinney")
      tari (v.fact "tari-okoro")
      emmett (v.fact "emmett-reed")
      board "sieve-trial-board"
      block "sieve-trial-upper-block"
      tray "sieve-trial-catching-tray"
      mat "sieve-trial-mat"
      card "sieve-trial-folded-card"
      pointer "sieve-trial-pointer")

(assert (= (marker.attribute "base") "clay"))
(assert (and (= (marker.one "owner") house.id)
             (= (marker.one "kept-at") sieve.id)
             (marker.allowed? "shift" tari.id)
             (marker.allowed? "take" tari.id)))
(assert (and (= (get tari.fields "pronouns") "she")
             (= (get emmett.fields "pronouns") "he")))
(assert (and (= (get house.fields "access") "staff")
             (= (get sieve.fields "access") "staff")
             (= (get sieve.fields "setting") "inside")))
(assert (and (= (house.one "street") street.id)
             (in tari.id (emmett.targets "neighbor"))
             (= (street.attribute "access") "open")))

(setv entry-room street.id
      anchor-facts #("spinney-seed-house-sieve-table-place-marker"
                     "spinney-seed-house" "spinney-seed-house-sieve-table"
                     "church-spinney" "tari-okoro" "emmett-reed"))

(defn marker-place [w]
  (at-item w marker.id))

(defn card-place [w]
  (if (in "find-card" w.story)
    (at-item w card)
    "You haven't found a folded card."))

(defn first-result [w]
  (cond
    (in "first-release" w.story)
    "On the first release, the tile slid broad face down into the catching tray."
    (in "bring-marker" w.story)
    "Tari has set the tile on the board and is holding it still with one finger."
    True "The tile has not yet been set on the board."))

(defn emmett-idea [w]
  (cond
    (in "show-card" w.story)
    "Emmett thinks the card may have raised the board. He wants a test before he says what made the tile slide."
    (in "emmett-guess" w.story)
    "Emmett thinks the round edge made the tile roll. He did not see under the board."
    (in "predict" w.story)
    "Emmett predicted that the tile would stay where Tari set it."
    True "Emmett has not yet made his prediction."))

(defn chosen-test [w]
  (cond
    (in "choose-raised" w.story)
    "The raised-board test is chosen."
    (in "choose-bare" w.story)
    "The test without the card under the board is chosen."
    (in "compare-tests" w.story)
    "Tari has offered two tests; neither has been chosen."
    True "The two tests have not yet been offered."))

(defn board-state [w]
  (cond
    (in "raise-board" w.story)
    "The folded card is on the upper block, under the board, with its tip showing."
    (in "park-card" w.story)
    "The card is on the mat, away from the board."
    (in "find-card" w.story)
    "The card is on the paving, away from the board."
    True "The board rests on its blocks. You cannot see what is under its upper end."))

(setv story-type
  (connected-story
    "Emmett and the Sliding Oval"
    street.id
    "Clack! A short board tips against a wooden block on Church Spinney. Emmett catches the little tray below it before the tray can turn over. Tari looks up from the Seed House door. ‘That board looked still a moment ago,’ she says. Emmett grins. ‘Let's see what a tile does on it.’"
    "Make a prediction, find out why the first result surprises Emmett, and help test his new idea."
    {"raised-end" #("raised-board-result" "The card remains on the upper block, and the marker rests in the catching tray.")
     "bare-end" #("board-without-card-result" "The card rests on the mat, and the marker remains on the board.")}
    #(
      (Beat "predict" "predict-result" emmett.id
        "Emmett holds his hands apart over the board. ‘A tile is flat. I say it'll stay where Tari sets it.’ The board lies across two low blocks, with a catching tray at its open end. Tari gives it a careful look. ‘I won't guess for you,’ she says. ‘Tell us what you think, then we'll see.’"
        "Emmett predicted that the tile would stay on the board."
        :pattern "predict the result with ?thing")

      (Beat "bring-marker" "bring-marker" tari.id
        "Tari goes inside the Seed House and returns with the Sieve Table place marker. She sets the small cream oval broad face down at the upper end of the board, keeping one finger on it. ‘The marker belongs to the house. I'm allowed to shift it,’ she says. Its plain clay face is dull in the soft light."
        "Tari brought the marker out and held it on the board."
        :after #("predict")
        :reveal #(#(marker.id board))
        :pattern "ask ?thing to bring the marker")

      (Beat "first-release" "first-release" tari.id
        "You nod. Tari lifts her finger, and the marker slides down the board with a soft scrape. It stays broad face down and comes to rest in the catching tray. ‘Oh!’ Emmett bends close, too late to see the start. Tari keeps her hands clear of the tray. The oval has not turned over."
        "The marker slid face down from the board into the tray."
        :after #("bring-marker")
        :reveal #(#(marker.id tray))
        :pattern "ask ?thing to release the marker")

      (Beat "emmett-guess" "guess-motion" emmett.id
        "‘It must have rolled on that round edge,’ Emmett says. He makes a little circle with one finger. Tari shakes her head. ‘I saw its broad face against the board all the way down.’ Emmett had been watching the tray and missed the start. He crouches to look along the board, but its upper end still hides the block."
        "Emmett guessed that the marker rolled, though he missed the start."
        :after #("first-release")
        :pattern "ask ?thing what moved")

      (Beat "find-card" "lift-upper-end" board
        "You lift the upper end of the board. A folded card slips from the upper block and lands on the paving. Its crease is pressed flat on one side. Tari steadies the board while you lower it onto the block again. ‘I didn't see that under there,’ Emmett says. The marker remains in the tray."
        "A folded card came from under the upper end of the board."
        :after #("emmett-guess")
        :reveal #(#(card street.id))
        :pattern "lift the high end of ?thing")

      (Beat "show-card" "show-fold" emmett.id
        "You point out the pressed crease and show Emmett where the card was. He puts his eye level with the board, then looks at the card again. ‘I was too quick about the round edge,’ he says. ‘That fold could have raised this end. The tile may have slid because the board tipped, not because the tile rolled.’"
        "Emmett changed his mind after seeing the card under the board."
        :after #("find-card")
        :pattern "show the fold to ?thing")

      (Beat "compare-tests" "compare-tests" tari.id
        "Tari points first to the upper block and then to the mat. ‘We can put the folded card back under this end and try the tile again. Or we can keep the card away and try the board without it.’ Emmett wants to see either result. The card stays on the paving and the marker stays in the tray while you decide."
        "Tari offered a raised-board test and a test without the card."
        :after #("show-card")
        :pattern "compare the tests with ?thing")

      (Beat "choose-raised" "choose-raised" emmett.id
        "‘Put the fold back,’ you suggest. Emmett nods. ‘Then we can see whether the same end sends it toward the tray again.’ Tari asks you to leave enough of the card showing to see where it is. For now the card is still on the paving, and the marker is still in the tray. Nobody has started the test."
        "The raised-board test was chosen."
        :after #("compare-tests") :group "test-choice"
        :pattern "choose the raised board with ?thing")

      (Beat "raise-board" "raise-board" board
        "You lift the end of the board and slide the folded card onto the upper block. When you lower the board, the fold holds that end higher; a little cream corner of card still shows. Emmett crouches beside the block. ‘There it is. I can see what is doing the lifting now.’ The marker waits in the tray."
        "The card now rests on the upper block beneath the board."
        :after #("choose-raised")
        :reveal #(#(card block))
        :pattern "raise the end of ?thing")

      (Beat "raised-place" "place-raised" tari.id
        "Tari lifts the marker from the tray and sets it broad face down at the raised end. She holds it with one finger, just as she did before. Emmett moves to the side so he can watch the whole tile this time. ‘Ready when you are,’ Tari says. The card's corner remains visible under the board."
        "Tari set and held the marker on the raised board."
        :after #("raise-board")
        :reveal #(#(marker.id board))
        :pattern "ask ?thing to set the raised test")

      (Beat "raised-release" "release-raised" tari.id
        "At your signal Tari lifts her finger. The marker slides down the raised board, its broad face against the wood, and settles in the tray. Emmett follows it with his eyes from start to finish. ‘A slide, not a roll,’ he says. He points to the card on the block without touching either the card or the board."
        "The marker slid from the raised board into the tray."
        :after #("raised-place")
        :reveal #(#(marker.id tray))
        :pattern "signal ?thing for the raised test")

      (Beat "raised-end" "finish-raised" emmett.id
        "Emmett holds his hand beside the tray, showing how he had imagined the tile turning. Then he lays his palm flat and moves it along the air above the board. ‘Like that instead,’ he says and smiles at Tari. The card is still under the upper end, and the marker is visible in the tray. Tari agrees to take it back inside later."
        "Emmett saw the raised-board result and corrected his description."
        :after #("raised-release")
        :pattern "finish the raised test with ?thing")

      (Beat "choose-bare" "choose-bare" emmett.id
        "‘Try it without the card,’ you say. Emmett looks from the paving to the upper block. ‘I want to see that too. Perhaps it won't go anywhere this time.’ Tari agrees to use the same tile and the same board. She does not move the marker yet, and the folded card remains on the paving while you make room for it."
        "The test without the card was chosen."
        :after #("compare-tests") :group "test-choice"
        :pattern "choose the bare board with ?thing")

      (Beat "park-card" "park-card" mat
        "You pick up the folded card and lay it on the little mat, well away from both blocks. Its pressed crease is still visible. Emmett checks the upper end of the board from the side. ‘Nothing under it now,’ he says. The board rests directly on its blocks, and the marker is still in the catching tray."
        "The folded card was moved from the paving to the mat."
        :after #("choose-bare")
        :reveal #(#(card mat))
        :pattern "lay the card on ?thing")

      (Beat "bare-place" "place-bare" tari.id
        "Tari lifts the marker from the tray and sets it broad face down at the same end of the board. She holds it with one finger. Emmett watches from the side, with the card in sight on the mat. ‘I'll look at the tile from the start,’ he says. Tari waits for your signal before letting go."
        "Tari set and held the marker on the board without the card."
        :after #("park-card")
        :reveal #(#(marker.id board))
        :pattern "ask ?thing to set the bare test")

      (Beat "bare-release" "release-bare" tari.id
        "You give the signal. Tari lifts her finger and waits. The marker stays on the board. Emmett watches for another breath, then lets out a quiet laugh. ‘It didn't even reach the middle.’ Tari points to the empty upper block and then to the card on the mat. Neither of them touches the marker during the wait."
        "The marker stayed on the board when Tari released it."
        :after #("bare-place")
        :pattern "signal ?thing for the bare test")

      (Beat "bare-end" "finish-bare" emmett.id
        "Emmett holds his palm over the marker without touching it. ‘I was looking for a rolling edge, and I missed the board,’ he says. Tari smiles. ‘We can see what happened here. Another board might sit differently.’ The marker remains on the board, with the folded card on the mat. Tari agrees to take the marker back inside later."
        "Emmett saw the result without the card beneath the board."
        :after #("bare-release")
        :pattern "finish the bare test with ?thing")

      (Beat "marker-detail" "discuss-marker" tari.id
        "Tari points to the small oval. ‘It's clay, and both sides are plain. It marks a place at the Sieve Table; it isn't a sign with a word on it.’ She turns her hand over to show the two broad sides she means. ‘The house owns it. I can shift it, so I'll be the one to carry it back.’"
        "Tari described the marker and her part in moving it."
        :after #("bring-marker")
        :pattern "ask ?thing about the oval")

      (Beat "emmett-detail" "discuss-guess" emmett.id
        "Emmett holds his thumb and finger in a small oval. ‘I like a quick guess,’ he says. ‘The trouble is that I can start watching for my guess instead of watching the thing.’ He opens his hand. ‘This time I want to see the whole movement, not just the end of it.’ His voice is warm, and his smile is a little shy."
        "Emmett explained why he wants to watch the whole movement."
        :after #("emmett-guess")
        :pattern "ask ?thing about his guess")

      (Beat "tray-detail" "inspect-tray-edge" tray
        "You trace the outside edge of the catching tray with a finger. It sits below the open end of the board, with space for the tile to settle. The board has narrow sides, but no bar across that end. Tari watches your finger. ‘That's why I set a tray there,’ she says. ‘I wanted to see where the tile would stop.’"
        "The tray gives the sliding marker a visible place to stop."
        :after #("first-release")
        :pattern "trace the outside of ?thing")

      (Beat "set-pointer" "set-pointer" emmett.id
        "Emmett offers you a short wooden pointer from the mat. You set it beside the outside edge of the catching tray, where it shows the end of the board without blocking the tray. ‘There,’ he says. ‘I can keep my eyes on that end as well as the tile.’ The pointer remains visible beside the tray."
        "The pointer was moved beside the tray."
        :after #("first-release")
        :reveal #(#(pointer street.id))
        :pattern "set the pointer with ?thing")
      )
    :rooms [street.id house.id sieve.id]
    :closed [house.id sieve.id]
    :cast {tari.id street.id emmett.id street.id}
    :props {marker.id sieve.id
            board street.id block street.id tray street.id mat street.id
            card None pointer mat}
    :local {board (Entity "feature" "the short board" #("board")
                    "A short board rests across two low blocks, with an open end above a catching tray.")
            block (Entity "feature" "the upper block" #("upper block" "block")
                    "A low wooden block supports the upper end of the board.")
            tray (Entity "feature" "the catching tray" #("tray")
                   "A small tray sits below the open end of the board.")
            mat (Entity "feature" "the little mat" #("mat")
                  "A little mat lies on the paving, away from the blocks.")
            card (Entity "feature" "the folded card" #("card")
                   "A small folded card has a pressed crease.")
            pointer (Entity "feature" "the wooden pointer" #("pointer")
                      "A short wooden pointer has a narrow end.")}
    :details {marker.id "A small cream clay oval with plain faces and a round edge."}
    :aliases {tari.id #("tari") emmett.id #("emmett") marker.id #("marker" "tile")}
    :fixtures [marker.id board block tray mat card pointer]
    :open-holders {board "on" block "on" tray "in" mat "on"}
    :answers {"where is the marker" marker-place
              "where is the card" card-place
              "what happened on the first release" first-result
              "what does emmett think" emmett-idea
              "which test is chosen" chosen-test
              "what is under the board" board-state}
    :village v))

(setv common
  #("predict the result with emmett"
    "where is the marker"
    "ask tari to bring the marker"
    "where is the marker"
    "ask tari to release the marker"
    "where is the marker"
    "ask emmett what moved"
    "lift the high end of board"
    "where is the marker"
    "show the fold to emmett"
    "compare the tests with tari"))

(setv walkthroughs
  {"raised-end"
   (+ common
      #("choose the raised board with emmett"
        "where is the marker"
        "raise the end of board"
        "where is the marker"
        "ask tari to set the raised test"
        "where is the marker"
        "signal tari for the raised test"
        "where is the marker"
        "finish the raised test with emmett"))
   "bare-end"
   (+ common
      #("choose the bare board with emmett"
        "where is the marker"
        "lay the card on mat"
        "where is the marker"
        "ask tari to set the bare test"
        "where is the marker"
        "signal tari for the bare test"
        "where is the marker"
        "finish the bare test with emmett"))})

(setv optional-walkthroughs
  {"bare-end"
   (+ common
      #("ask tari about the oval"
        "ask emmett about his guess"
        "trace the outside of tray"
        "set the pointer with emmett"
        "choose the bare board with emmett"
        "where is the marker"
        "lay the card on mat"
        "where is the marker"
        "ask tari to set the bare test"
        "where is the marker"
        "signal tari for the bare test"
        "where is the marker"
        "finish the bare test with emmett"))})
