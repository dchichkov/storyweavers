"An arrow points the wrong way outside Cress Steps Library."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      marker (v.fact "cress-steps-library-return-slot-location-marker")
      library (v.fact "cress-steps-library")
      slot (v.fact "cress-steps-library-return-slot")
      lane (v.fact "cress-lane")
      sam (v.fact "sam-flint")
      hal (v.fact "hal-amin")
      lake (v.fact "lake-flint")
      board "arrow-game-board"
      sheet "arrow-game-drawing"
      tail "arrow-game-tail"
      strip "arrow-game-strip"
      card "arrow-game-card"
      shelf "arrow-game-keeper-shelf")

(assert (and (= (marker.attribute "base") "wood")
             (= (marker.one "owner") library.id)))
(assert (marker.allowed? "shift" sam.id))
(assert (and (= (marker.one "kept-at") slot.id)
             (= (get slot.fields "access") "public")))
(assert (and (= (lane.attribute "access") "open")
             (in "school-brae" (lane.targets "joins"))))
(assert (and (= (get sam.fields "pronouns") "they")
             (= (get hal.fields "pronouns") "he")
             (= (get lake.fields "pronouns") "they")))

(setv entry-room lane.id
      anchor-facts #("cress-steps-library-return-slot-location-marker"
                     "cress-steps-library" "cress-steps-library-return-slot"
                     "cress-lane" "sam-flint" "hal-amin" "lake-flint"))

(defn marker-place [w]
  (at-item w marker.id))

(defn drawing-place [w]
  (at-item w sheet))

(defn tail-place [w]
  (at-item w tail))

(defn plan-state [w]
  (cond
    (in "game-choice" w.story)
      "Lake chose the arrow game. The choice itself did not move the drawing."
    (in "map-choice" w.story)
      "Hal chose the clear map with you. The choice itself did not move the drawing."
    (in "offer-plans" w.story)
      "A clear map and an arrow game are both possible. Neither has been chosen."
    True "There is no finished plan yet."))

(defn arrow-state [w]
  (cond
    (in "make-game" w.story)
      "The first arrow sent you toward the wrong number. Lake has kept the drawing and made a game card from the mistake."
    (in "make-map" w.story)
      "The first arrow sent you toward the wrong number. A new strip beside it shows the way to the library."
    (in "add-tail" w.story)
      "The first arrow sent you toward the wrong number. Your extra tail is still on the drawing."
    (in "trial" w.story)
      "The first arrow sent you toward the wrong number. You stopped before reaching that door."
    True "The arrow has not been tried yet."))

(defn board-state [w]
  (setv parts
    (lfor [item holder report]
      [[sheet board "Lake's drawing is on the board."]
       [marker.id board "The red marker is on the board."]
       [card board "The game card is on the board."]
       [strip sheet "The new strip is on the drawing."]]
      :if (= (.get w.positions item) holder) report))
  (if parts (.join " " parts) "The board is clear."))

(setv story-type
 (connected-story
  "Lake's Arrow and the Red Oval"
  lane.id
  "A paper arrow points away from Cress Steps Library. Lake stands by a small board on Cress Lane, looking from the arrow to the library at number 42. Sam and Hal stop beside them. ‘I drew the way,’ Lake says. ‘Will you try it?’ A little breeze lifts one corner of the drawing."
  "Try Lake's arrow, then make either a clear map or a game from its mistake."
  {"map-end" #("clear-map" "The corrected drawing stays on the board, with the first arrow still in sight.")
   "game-end" #("arrow-game" "The game card stays on the board; Lake keeps the first drawing.")}

  #((Beat "trial" "trial-arrow" lake.id
     "You follow the arrow with one finger, then take a step in the direction it shows. The numbers are going the wrong way for 42. Lake looks up and sees it too. ‘Oh. I thought that was the library side.’ They turn back to the board with you. The arrow has not led either of you to the library."
     "The first test sent the visitor toward the wrong number."
     :pattern "try the arrow with ?thing")

    (Beat "erase-idea" "suggest-erasing" hal.id
     "You suggest rubbing the arrow out. Hal bends close, then shakes his head. ‘Not yet. I want people to find the library, but I also want to see what Lake meant.’ Lake's face lights up. ‘It could be a trick arrow,’ they say. Hal smiles. ‘Perhaps. First let's find out where the mistake starts.’"
     "Hal wanted to understand the drawing before erasing it."
     :after #("trial") :pattern "suggest erasing the arrow to ?thing")

    (Beat "add-tail" "trace-tail" lake.id
     "Lake lends you their pencil and asks you to trace the way you followed. You add a short tail to the arrow, ending beside the wrong number on the drawing. ‘There,’ Lake says. ‘That's the bit you saw.’ The new line makes their mistake easier to point out, although it still doesn't show the way to 42."
     "The visitor added a tail to the wrong arrow."
     :after #("erase-idea") :reveal #(#(tail sheet))
     :pattern "trace the wrong turn with ?thing")

    (Beat "find-oval" "compare-oval" hal.id
     "Hal points toward the library. ‘The Return Slot has a small red wooden marker. Its shape might help us show which place we mean.’ Lake rounds their fingers into an oval. ‘Like a boat without a point?’ Hal laughs softly. ‘Close enough for me. Sam can shift that marker; let's ask them before we use it.’"
     "Hal suggested the Return Slot marker as a reference."
     :after #("add-tail") :pattern "compare the place with ?thing")

    (Beat "ask-shift" "request-shift" sam.id
     "Sam studies the drawing, their head tilted. ‘I can bring the marker out for a little while,’ they say. ‘It belongs to the library, and I'll put it back on its shelf when we're done.’ Lake asks if the red means stop. ‘Not on this one,’ Sam says. ‘The color is a way to find it.’"
     "Sam agreed to shift and return the library marker."
     :after #("find-oval") :pattern "ask ?thing to shift the marker")

    (Beat "fetch-marker" "fetch-marker" sam.id
     "Sam goes into the library and comes back with the Return Slot marker in their hand. The little wooden oval is red, with a gray edge; its plain face has no arrow. Lake reaches toward it, then lets Sam hold it. ‘That doesn't tell me left or right,’ Lake says. ‘Good,’ says Hal. ‘We can choose how to show the way.’"
     "Sam brought the marker out and holds it."
     :after #("ask-shift") :reveal #(#(marker.id sam.id))
     :pattern "ask ?thing to bring the marker")

    (Beat "place-marker" "set-marker" sam.id
     "At your request Sam sets the marker on the board, beside rather than on the drawing. Its red face catches the soft light. Lake compares the oval with the little shape they drew for the library. ‘Mine has a point,’ they say. Hal looks from one to the other. ‘That point could be why your eye went toward the arrow.’"
     "Sam placed the marker beside the drawing."
     :after #("fetch-marker") :reveal #(#(marker.id board))
     :pattern "invite ?thing to set the marker beside it")

    (Beat "spot-point" "spot-point" lake.id
     "You point to the little point on Lake's oval. Lake follows it with their finger and finds that it runs straight into the wrong arrow. ‘I joined the two when I was drawing fast!’ They turn their hand around, trying the shape without the point. Hal nods. ‘Now I can see how a turn became a place.’"
     "Lake found where the pointed oval met the wrong arrow."
     :after #("place-marker") :pattern "find the joined lines with ?thing")

    (Beat "offer-plans" "offer-plans" hal.id
     "Hal finds a narrow strip of paper and a blank card. ‘We could add a clear way to the drawing and leave both arrows showing,’ he says. Lake has another idea: ‘Or I can keep my drawing and make a card that asks people to find the mistake.’ Sam likes both. Hal asks you which one to try."
     "Hal and Lake offered a map and a game."
     :after #("spot-point") :pattern "weigh the two ideas with ?thing")

    (Beat "map-choice" "choose-map" hal.id
     "You choose the clear map with Hal. He holds the narrow strip above the board without setting it down. ‘We'll give the right way its own line, not hide the first one,’ he says. Lake agrees to help, though they still like the trick arrow. The drawing and the marker remain where they were."
     "The visitor chose a clear map; nothing moved."
     :after #("offer-plans") :group "arrow-choice"
     :pattern "choose the clear map with ?thing")

    (Beat "make-map" "make-map" hal.id
     "You draw a new arrow on the strip and set it on Lake's drawing, beside the wrong line. Hal points from it toward number 42. Lake follows with a finger, then stops at the library. ‘That one works!’ The first arrow and your added tail are still visible; the new strip gives them something to compare."
     "The visitor placed a correct arrow strip on the drawing."
     :after #("map-choice") :reveal #(#(strip sheet))
     :pattern "add the right arrow with ?thing")

    (Beat "test-map" "test-map" lake.id
     "Lake starts at the little red shape and follows the new line with a finger. At the end they look up at the library rather than down the lane. ‘I can get there without guessing,’ they say. Hal asks them to try the old line too. Lake does, grins at the wrong number, and comes back to the new one."
     "Lake tested both arrows against the street."
     :after #("make-map") :pattern "test both arrows with ?thing")

    (Beat "map-end" "finish-map" sam.id
     "Sam lifts the red marker from the board and takes it back to the high shelf at the Return Slot. When they return, Lake is holding the corner of the drawing against the breeze. The new strip is still beside the old line. ‘A map with its first try showing,’ Sam says. Hal steadies the board for Lake."
     "Sam returned the marker; the corrected drawing remains on the board."
     :after #("test-map") :reveal #(#(marker.id shelf))
     :pattern "return the marker after the map with ?thing")

    (Beat "game-choice" "choose-game" lake.id
     "You choose Lake's arrow game. They give a quick bow to Hal. ‘The wrong way gets a turn after all.’ Hal asks for a clue that will bring a player back to the library, not just send them away. Lake agrees. The drawing and the marker are still on the board; Lake hasn't made the card yet."
     "The visitor chose the game; nothing moved."
     :after #("offer-plans") :group "arrow-choice"
     :pattern "choose the arrow game with ?thing")

    (Beat "make-game" "make-game" lake.id
     "Lake lifts the drawing from the board and holds it against their side. You help them draw a red oval and two arrows on the blank card. Lake sets the card on the board beside Sam's marker. ‘Which arrow gets you to 42?’ they write below. One arrow points toward the library; the other follows their first mistake."
     "Lake took the drawing and placed the game card on the board."
     :after #("game-choice") :reveal #(#(sheet lake.id) #(card board))
     :pattern "make the arrow card with ?thing")

    (Beat "test-game" "test-game" hal.id
     "Hal tries Lake's card. He follows the wrong arrow first and looks down the lane. ‘That number isn't 42.’ Lake points to the other arrow without telling him the answer. He turns and finds the library. ‘I was afraid the game would only send me away,’ he says. ‘The second arrow gives me a way back.’"
     "Hal tried both arrows and found the library."
     :after #("make-game") :pattern "test the arrow game with ?thing")

    (Beat "game-end" "finish-game" sam.id
     "Sam lifts the red marker from the board and takes it back to the high shelf at the Return Slot. Lake keeps the first drawing tucked against their side. On the board, the game card waits for another player. Hal points at its two arrows. ‘Next time,’ he says, ‘I won't tell you which one I tried first.’"
     "Sam returned the marker; the game card remains on the board."
     :after #("test-game") :reveal #(#(marker.id shelf))
     :pattern "return the marker after the game with ?thing")

    (Beat "lake-story" "hear-lake" lake.id
     "Lake says they began the drawing at the library and worked backward along the lane. ‘I knew where I wanted to end. I just didn't see my pencil join the oval to the arrow.’ They make a small circle in the air. ‘Next time I'll leave a gap while I think about the turn.’"
     "Lake described how they made the drawing."
     :after #("trial") :pattern "hear how ?thing drew it")

    (Beat "hal-wish" "hear-hal" hal.id
     "Hal says he likes a drawing that someone can use without its maker beside it. ‘I can't always stand at the door and point,’ he says. Then he adds, ‘But I don't want every drawing to look the same.’ He asks Lake what a player should notice first; Lake taps the place where their oval met the arrow."
     "Hal explained why a usable drawing matters to him."
     :after #("spot-point") :pattern "hear what ?thing wants from a drawing")

    (Beat "sam-oval" "hear-sam" sam.id
     "Sam holds a thumb and finger apart to show the size of the marker. ‘It's light, and the edge is round. The face is plain, so a person has to know what place it marks.’ They glance at the library. ‘I like that a little thing can help us talk about a bigger place without moving the place at all.’"
     "Sam described the small marker."
     :after #("find-oval") :pattern "hear what ?thing likes about the oval")

    (Beat "lake-clue" "hear-clue" lake.id
     "Lake offers a clue in a low voice: ‘Don't just follow the point. Find the number too.’ Hal tries it aloud, as if speaking to someone who has never seen the lane. Lake changes one word and asks him to say it again. This time they both look toward 42, then laugh at how long the little clue took."
     "Lake made a clue using the library number."
     :after #("offer-plans") :pattern "hear the clue from ?thing"))

  :rooms [lane.id slot.id]
  :cast {sam.id lane.id hal.id lane.id lake.id lane.id}
  :props {marker.id shelf
          board lane.id sheet board tail None strip None card None shelf slot.id}
  :local {board (Entity "feature" "the drawing board" #("board")
           "A small board stands beside the public path.")
          sheet (Entity "feature" "Lake's drawing" #("drawing")
           "Lake's paper drawing has an oval and an arrow.")
          tail (Entity "feature" "the arrow tail" #("tail")
           "A short pencil line follows the first arrow.")
          strip (Entity "feature" "the arrow strip" #("strip")
           "A narrow strip of paper has an arrow.")
          card (Entity "feature" "the game card" #("card")
           "A card has a red oval, two arrows and a question about 42.")
          shelf (Entity "feature" "the keeper shelf" #("shelf")
           "The high shelf at the Return Slot is for the keeper.")}
  :fixtures [marker.id board sheet tail strip card shelf]
  :open-holders {board "on" sheet "on"}
  :aliases {sam.id #("sam") hal.id #("hal") lake.id #("lake")
            marker.id #("marker" "return slot marker")}
  :answers {"where is the marker" marker-place
            "where is the drawing" drawing-place
            "where is the arrow tail" tail-place
            "what is the plan" plan-state
            "what happened to the arrow" arrow-state
            "what is on the board" board-state}
  :village v))

(setv common
  #("try the arrow with lake"
    "suggest erasing the arrow to hal"
    "where is the arrow tail"
    "trace the wrong turn with lake"
    "where is the arrow tail"
    "compare the place with hal"
    "ask sam to shift the marker"
    "where is the marker"
    "ask sam to bring the marker"
    "where is the marker"
    "invite sam to set the marker beside it"
    "where is the marker"
    "find the joined lines with lake"
    "weigh the two ideas with hal"))

(setv walkthroughs
 {"map-end"
   (+ common
      #("choose the clear map with hal"
        "what is on the board"
        "add the right arrow with hal"
        "what is on the board"
        "test both arrows with lake"
        "where is the marker"
        "return the marker after the map with sam"
        "where is the marker"))
  "game-end"
   (+ common
      #("choose the arrow game with lake"
        "where is the drawing"
        "what is on the board"
        "make the arrow card with lake"
        "where is the drawing"
        "what is on the board"
        "test the arrow game with hal"
        "where is the marker"
        "return the marker after the game with sam"
        "where is the marker"))})

(setv optional-walkthroughs
 {"map-end"
   (+ common
      #("hear how lake drew it"
        "hear what hal wants from a drawing"
        "hear what sam likes about the oval"
        "hear the clue from lake"
        "choose the clear map with hal"
        "what is on the board"
        "add the right arrow with hal"
        "what is on the board"
        "test both arrows with lake"
        "where is the marker"
        "return the marker after the map with sam"
        "where is the marker"))
  "game-end"
   (+ common
      #("hear how lake drew it"
        "hear what hal wants from a drawing"
        "hear what sam likes about the oval"
        "hear the clue from lake"
        "choose the arrow game with lake"
        "where is the drawing"
        "what is on the board"
        "make the arrow card with lake"
        "where is the drawing"
        "what is on the board"
        "test the arrow game with hal"
        "where is the marker"
        "return the marker after the game with sam"
        "where is the marker"))})
