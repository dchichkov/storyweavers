"Joan's pencil goes the wrong way."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      pencil (v.fact "joan-fox-pencil")
      joan (v.fact "joan-fox")
      ava (v.fact "ava-watt")
      hal (v.fact "hal-amin")
      home (v.fact "fernwick-31-cress-lane")
      lane (v.fact "cress-lane")
      kiosk (v.fact "school-brae-kiosk"))

(assert (and (= (pencil.one "owner") joan.id)
             (= (pencil.one "kept-at") home.id)
             (pencil.allowed? "lend" joan.id)
             (pencil.allowed? "shift" joan.id)))
(assert (and (= (pencil.attribute "base") "wood")
             (= (pencil.attribute "shape") "oval")
             (= (get pencil.fields "use") "write")))
(assert (and (= (get joan.fields "pronouns") "she")
             (= (get ava.fields "pronouns") "she")
             (= (get hal.fields "pronouns") "he")))
(assert (and (= (get home.fields "access") "family")
             (= (lane.attribute "access") "open")
             (in lane.id (home.targets "street"))))
(assert (and (in ava.id (joan.targets "neighbor"))
             (in hal.id (joan.targets "neighbor"))
             (in ava.id (kiosk.targets "stewards"))))

(setv entry-room lane.id
      anchor-facts #("joan-fox-pencil" "joan-fox" "ava-watt" "hal-amin"
                     "fernwick-31-cress-lane" "cress-lane" "school-brae-kiosk")
      patch "fox-roll-patch"
      board "fox-roll-board"
      lane-end "fox-roll-lane-end"
      kiosk-end "fox-roll-kiosk-end"
      stone "fox-roll-stone"
      note "fox-roll-note"
      strip "fox-roll-strip")

(defn pencil-place [w]
  (at-item w pencil.id))

(defn prediction [w]
  (if (in "predict" w.story)
    "You predicted that the pencil would roll toward the kiosk."
    "You haven't made a prediction yet."))

(defn roll-result [w]
  (cond
    (in "reverse-test" w.story)
    "In the second test the pencil rolled toward the lane end. In the first it rolled toward the kiosk."
    (in "level-test" w.story)
    "In the second test the pencil stayed at the lane end. In the first it rolled toward the kiosk."
    (in "first-roll" w.story)
    "The pencil rolled from the lane end toward the kiosk. The second test hasn't happened yet."
    True
    "Joan saw the pencil roll toward the kiosk earlier. You haven't tried the first roll yourself yet."))

(defn note-state [w]
  (cond
    (in "tuck-note" w.story)
    "The torn note is under the kiosk end of the board. A strip from it is on the patch."
    (in "slip-note" w.story)
    "The torn note is on the stone. A strip from it is on the patch."
    True
    "Joan's note is folded under the lane end of the board. It hasn't been torn."))

(defn board-state [w]
  (cond
    (in "reverse-test" w.story)
    "The note is under the kiosk end, and the pencil has rolled toward the lane end."
    (in "reset-reverse" w.story)
    "The note is under the kiosk end. Joan has set the pencil there for the next roll."
    (in "tuck-note" w.story)
    "The note is under the kiosk end. Joan has the pencil."
    (in "slip-note" w.story)
    "The note is out from under the board. The board rests flat, and Joan has the pencil."
    (in "level-board" w.story)
    "You are holding the board level above the folded note."
    True
    "The folded note raises the lane end of the board."))

(defn test-choice [w]
  (cond
    (in "choose-reverse" w.story)
    "You chose to move the folded note to the other end."
    (in "choose-level" w.story)
    "You chose to hold the board level."
    True
    "You haven't chosen the second test."))

(setv story-type
  (connected-story
    "Joan's Uphill Pencil"
    lane.id
    "Joan catches her cream pencil just before it reaches the end of a small board. ‘It went uphill!’ she says. On Cress Lane, she and her neighbors Ava and Hal are looking toward the kiosk. Joan brought the pencil out from her desk to write a note. Now all three want to know why it rolled toward the higher part of the lane."
    "Predict the next roll of the pencil, then choose a way to test the surprising result."
    {"level-end" #("board-held-level" "The pencil rests on the level board while Joan smiles at the still end.")
     "reverse-end" #("note-moved" "The pencil has rolled the other way, and the torn note is under the board.")}

    #((Beat "hear-roll" "hear-roll" joan.id
       "Joan opens her hand to show you the pencil. ‘I set it down while I folded my note. It rolled toward the kiosk, and the lane rises that way. I thought it would go the other way.’ Her quick smile comes back. ‘I caught it, but I didn't see what started it. Would you watch if we try again?’ Ava bends closer to the board."
       "Joan described the roll she saw." :pattern "hear the surprise from ?thing")

      (Beat "lend-pencil" "lend-pencil" joan.id
       "Joan offers you her pencil, resting it across your palm. The cream wood is warm from her hand; its oval sides feel smooth. ‘You can set it down for the test,’ she says. ‘It's the one I use for writing, so I'd like it back when we're done.’ Hal moves his foot away from the board to give you room."
       "Joan lent you her pencil for the test."
       :after #("hear-roll") :reveal #(#(pencil.id "pack"))
       :pattern "borrow the pencil from ?thing")

      (Beat "predict" "predict" ava.id
       "Ava looks from the lane to the little board. ‘I think it will go toward the kiosk again,’ she says softly. You agree to predict that direction before touching the pencil to the board. Hal points uphill with one finger, then keeps his other hand in his pocket. ‘Good. Now we can find out rather than change the guess afterward.’"
       "You predicted a roll toward the kiosk."
       :after #("lend-pencil") :pattern "predict the roll with ?thing")

      (Beat "set-pencil" "set-pencil" pencil.id
       "You set Joan's pencil across the lane end of the board and keep a finger lightly against it. The other end points toward the kiosk. Joan crouches beside you, her silver hair falling forward. ‘Ready when you are,’ she says. The folded note is still tucked beneath this end; no one has moved it or let the pencil go yet."
       "You set the pencil at the lane end and held it still."
       :after #("predict") :carry #(pencil.id)
       :reveal #(#(pencil.id lane-end))
       :pattern "set ?thing on the board")

      (Beat "first-roll" "first-roll" board
       "You lift your finger. The pencil turns once, then rolls along the board toward the kiosk. Joan stops it at the far end before it can fall. ‘There it goes again!’ Ava says. From the street, the direction looks uphill, but the pencil has traveled on the board, not on the paving. Joan leaves it at the kiosk end for everyone to see."
       "The pencil rolled from the lane end to the kiosk end."
       :after #("set-pencil") :reveal #(#(pencil.id kiosk-end))
       :pattern "release the pencil on ?thing")

      (Beat "compare-slope" "compare-slope" hal.id
       "Hal crouches until his eyes are near the board. ‘The street rises toward the kiosk, but look at the board itself.’ Joan's folded note raises its lane end. From there the board slopes down toward the kiosk, even though the street below rises that way. Ava shuts one eye, checks the edge, and laughs. ‘I was looking at the wrong slope.’"
       "Hal found that the board slopes down toward the kiosk."
       :after #("first-roll") :pattern "compare the slopes with ?thing")

      (Beat "discuss-tests" "discuss-tests" ava.id
       "Ava holds out her hands without touching anything. ‘We could hold the board level and see if the pencil stays. Or we could move the folded note under the other end and see if the roll turns around.’ Joan considers her note. ‘It's only my list. You may move it if that's the test you want.’ The pencil remains at the kiosk end."
       "Ava offered a level test and a reversed slope."
       :after #("compare-slope") :pattern "weigh the tests with ?thing")

      (Beat "choose-level" "choose-level" joan.id
       "‘Let's hold it level,’ you say. Joan nods. ‘Then we can leave my list folded where it is.’ Hal offers to look along the edge while you hold the board, and Ava says she'll watch the pencil. For the moment nobody touches either the board or the note. The pencil is still at the end it reached in the first roll."
       "You chose to hold the board level."
       :after #("discuss-tests") :group "second-test"
       :pattern "choose the level test with ?thing")

      (Beat "level-board" "level-board" board
       "You raise the kiosk end until Hal says the edge looks level. The board is light, but you need both hands to hold it steady above the folded note. Joan lifts her pencil from the kiosk end and sets it back at the lane end, holding it there with one finger. ‘Don't let go yet,’ she says. ‘I'll wait until you're ready.’"
       "You held the board level; Joan reset the pencil."
       :after #("choose-level") :reveal #(#(pencil.id lane-end))
       :pattern "hold ?thing level")

      (Beat "level-test" "level-test" joan.id
       "You tell Joan you're ready. She lifts her finger from the pencil. It turns a little on its oval side, then stays at the lane end. Ava watches long enough to make Joan smile. ‘It isn't going anywhere while you hold that board,’ she says. Your arms are beginning to feel the work, but the pencil remains where Joan set it."
       "The pencil stayed at the lane end on the level board."
       :after #("level-board") :pattern "try the level roll with ?thing")

      (Beat "level-watch" "level-watch" hal.id
       "Hal puts his eye near the board again, then looks at your hands. ‘You're doing the work the folded note did before, but you're holding the ends even.’ He asks you to keep still for another moment. The pencil does not reach the kiosk end. Ava points to Joan's note below the board: its fold is still in place and its writing is untouched."
       "Hal watched the pencil while you held the board even."
       :after #("level-test") :pattern "watch the level board with ?thing")

      (Beat "level-end" "level-end" joan.id
       "Joan leans in to read the end of her pencil as if it might have something to say. ‘A quiet answer this time,’ she says. Ava laughs, and Hal offers to hold the board when your arms need a rest. For now you keep it level, and Joan leaves the pencil at the lane end. Her folded list remains below, ready to use."
       "The pencil remains on the level board."
       :after #("level-watch") :pattern "finish the level test with ?thing")

      (Beat "choose-reverse" "choose-reverse" ava.id
       "‘Let's change the slope,’ you say. Ava points to the kiosk end of the board. ‘The note can go under there instead. I expect the pencil to come back toward us.’ Joan agrees to let her move the folded list. No one has shifted it yet, and the pencil is still at the kiosk end. Hal offers to watch the board's edge."
       "You chose to move the note to the other end."
       :after #("discuss-tests") :group "second-test"
       :pattern "choose the turned slope with ?thing")

      (Beat "slip-note" "slip-note" ava.id
       "Ava pulls the folded note from beneath the board. Its edge catches, and a strip tears away with a small tear. ‘Oh, Joan, I'm sorry. I thought it was free.’ Joan catches the pencil as the board settles. Ava puts the torn note on a nearby stone; the strip lies on the patch. The word peas is split between the two pieces."
       "Ava made a tear in Joan's note while pulling it free."
       :after #("choose-reverse")
       :reveal #(#(note stone) #(strip patch) #(pencil.id joan.id))
       :pattern "slide the note free with ?thing")

      (Beat "tuck-note" "tuck-note" ava.id
       "Joan reads both pieces, then gives Ava the larger one. ‘I can still make out peas. Use this part, and I'll keep the strip in sight.’ You lift the kiosk end of the board while Ava tucks the folded note beneath it. When you lower the board, that end stands higher. The loose strip stays on the patch, apart from the list."
       "Ava placed the torn note beneath the kiosk end."
       :after #("slip-note") :reveal #(#(note patch))
       :pattern "shift the folded note with ?thing")

      (Beat "reset-reverse" "reset-reverse" joan.id
       "Joan sets her pencil at the newly raised kiosk end and holds it with one finger. ‘Same pencil, same board, other end up,’ she says. Hal looks along the edge and nods. Ava gives the torn strip a quick glance, then turns back to the pencil. You have not released it yet, and Joan's finger keeps it from rolling."
       "Joan reset the pencil at the raised kiosk end."
       :after #("tuck-note") :reveal #(#(pencil.id kiosk-end))
       :pattern "reset the pencil with ?thing")

      (Beat "reverse-test" "reverse-test" board
       "At your signal, Joan lifts her finger. The pencil rolls toward the lane end, away from the kiosk. You stop it before it reaches the edge and leave it there. Ava lets out a breath. ‘It followed the board the other way.’ The strip of Joan's note has not followed anything; it is still beside the board, with part of peas on it."
       "The pencil rolled from the kiosk end to the lane end."
       :after #("reset-reverse") :reveal #(#(pencil.id lane-end))
       :pattern "try the reversed roll on ?thing")

      (Beat "reverse-end" "reverse-end" joan.id
       "Joan looks from the pencil to the torn strip. ‘I have my answer, and half a word to mend.’ Ava offers to help her fit the strip back to the list when they lift the board. Joan accepts, but first leaves the pencil where it stopped so Hal can see the result. The folded note remains under the kiosk end."
       "The reversed board and torn note remain in place."
       :after #("reverse-test") :pattern "finish the turned test with ?thing")

      (Beat "pencil-detail" "pencil-detail" joan.id
       "‘It's my writing pencil,’ Joan says. ‘I brought it out from the desk at home with my little list.’ She describes the cream wood and its smooth, oval shape, then makes a small rolling motion with her hand. ‘I don't usually ask it to travel on a board. Most days I'm happy if I can find it when I want to write.’"
       "Joan described her pencil."
       :pattern "ask ?thing about her pencil")

      (Beat "ava-detail" "ava-detail" ava.id
       "Ava smiles at the kiosk. ‘As a courier I spend time thinking about which way things need to go. A pencil ought to be easier than a parcel, shouldn't it?’ She gives the board a careful look. ‘Though I can see how easy it is to notice the street and miss something small right in front of me.’"
       "Ava spoke about watching directions."
       :pattern "ask ?thing about directions")

      (Beat "hal-detail" "hal-detail" hal.id
       "Hal holds one hand at an angle and moves a finger down it. ‘A small slope can be hard to see when the ground around it slopes too. I like having two edges to compare.’ He smiles. ‘At the library I sometimes have to look twice at what I thought a page said. My eyes can be very sure before I am.’"
       "Hal described comparing two slopes."
       :pattern "ask ?thing about slopes"))

    :rooms [lane.id home.id]
    :closed [home.id]
    :cast {joan.id lane.id ava.id lane.id hal.id lane.id}
    :props {pencil.id joan.id
            patch lane.id board patch lane-end board kiosk-end board
            stone patch note patch strip None}
    :local
    {patch (Entity "feature" "the clear patch" #("patch")
                   "A clear patch beside the paved lane.")
     board (Entity "feature" "the small board" #("board")
                   "A small board with a lane end and a kiosk end.")
     lane-end (Entity "feature" "the lane end" #("lane end")
                      "The end of the board away from the kiosk.")
     kiosk-end (Entity "feature" "the kiosk end" #("kiosk end")
                       "The end of the board toward the kiosk.")
     stone (Entity "feature" "the flat stone" #("stone")
                   "A flat stone beside the board.")
     note (Entity "feature" "Joan's folded note" #("folded note" "note")
                  "Joan's small folded list.")
     strip (Entity "feature" "the torn strip" #("strip")
                   "A strip of paper with part of a word on it.")}
    :fixtures [pencil.id patch board lane-end kiosk-end stone note strip]
    :open-holders {patch "on" board "on" lane-end "on" kiosk-end "on" stone "on"}
    :aliases {joan.id #("joan") ava.id #("ava") hal.id #("hal")
              pencil.id #("pencil")}
    :answers {"where is joans pencil" pencil-place
              "what was the prediction" prediction
              "what did the pencil do" roll-result
              "what happened to joans note" note-state
              "what is the board doing" board-state
              "which test did i choose" test-choice}
    :village v))

(setv common
  #("hear the surprise from joan"
    "where is joans pencil"
    "borrow the pencil from joan"
    "where is joans pencil"
    "predict the roll with ava"
    "where is joans pencil"
    "set pencil on the board"
    "where is joans pencil"
    "release the pencil on board"
    "where is joans pencil"
    "compare the slopes with hal"
    "weigh the tests with ava"))

(setv level-path
  #("choose the level test with joan"
    "where is joans pencil"
    "hold board level"
    "where is joans pencil"
    "try the level roll with joan"
    "where is joans pencil"
    "watch the level board with hal"
    "finish the level test with joan"))

(setv reverse-path
  #("choose the turned slope with ava"
    "where is joans pencil"
    "what happened to joans note"
    "slide the note free with ava"
    "where is joans pencil"
    "what happened to joans note"
    "shift the folded note with ava"
    "what happened to joans note"
    "where is joans pencil"
    "reset the pencil with joan"
    "where is joans pencil"
    "try the reversed roll on board"
    "where is joans pencil"
    "finish the turned test with joan"))

(setv walkthroughs
  {"level-end" (+ common level-path)
   "reverse-end" (+ common reverse-path)})

(setv optional-common
  #("ask joan about her pencil"
    "ask ava about directions"
    "ask hal about slopes"
    "hear the surprise from joan"
    "where is joans pencil"
    "borrow the pencil from joan"
    "where is joans pencil"
    "predict the roll with ava"
    "what was the prediction"
    "set pencil on the board"
    "where is joans pencil"
    "release the pencil on board"
    "what did the pencil do"
    "compare the slopes with hal"
    "what is the board doing"
    "weigh the tests with ava"))

(setv optional-walkthroughs
  {"level-end" (+ optional-common level-path)
   "reverse-end" (+ optional-common reverse-path)})
