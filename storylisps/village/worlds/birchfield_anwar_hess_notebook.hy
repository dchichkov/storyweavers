(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      notebook (v.fact "anwar-hess-notebook")
      anwar (v.fact "anwar-hess")
      naji (v.fact "naji-hess")
      mae (v.fact "mae-cole")
      home (v.fact "birchfield-25-lime-fold")
      street (v.fact "lime-fold")
      board "fold-game-board"
      start-patch "fold-game-start"
      target-patch "fold-game-target"
      close-patch "fold-game-close"
      far-patch "fold-game-far"
      tally-patch "fold-game-tally"
      naji-disc "fold-game-naji-disc"
      mae-disc "fold-game-mae-disc"
      tally-stone "fold-game-tally-stone")

(assert (= (notebook.one "owner") anwar.id))
(assert (and (notebook.allowed? "shift" anwar.id)
             (notebook.allowed? "lend" anwar.id)))
(assert (= (notebook.attribute "base") "paper"))
(assert (= (get home.fields "access") "family"))
(assert (and (= (get anwar.fields "pronouns") "he")
             (= (get naji.fields "pronouns") "he")
             (= (get mae.fields "pronouns") "she")
             (= (home.one "street") street.id)
             (in mae.id (anwar.targets "neighbor"))))

(setv entry-room street.id
      anchor-facts #("anwar-hess-notebook" "anwar-hess" "naji-hess"
                     "mae-cole" "birchfield-25-lime-fold" "lime-fold"))

(defn notebook-place [w] (at-item w notebook.id))
(defn naji-place [w] (at-item w naji-disc))
(defn mae-place [w] (at-item w mae-disc))
(defn stone-place [w] (at-item w tally-stone))

(defn trial-state [w]
  (cond
    (in "count-one" w.story)
      "In the trial, one counter made two clicks. You set one stone for the one counter, not two for the sounds."
    (in "hear-error" w.story)
      "Naji's one counter made two clicks. Mae noticed that he had counted both sounds."
    (in "trial" w.story)
      "Naji's counter made two clicks and came to rest on the close patch. Naji called out two."
    True "The trial roll hasn't happened yet."))

(defn round-rule [w]
  (cond
    (in "choose-far" w.story)
      "For the final round, the counter farther from the start wins. The choice itself didn't move a counter."
    (in "choose-near" w.story)
      "For the final round, the counter closest to the target wins. The choice itself didn't move a counter."
    (in "terms" w.story)
      "Everyone has agreed to count one resting place per counter. The visitor can choose farther from the start or closest to the target."
    (in "hear-error" w.story)
      "The clicks gave a misleading count. The rule for the final round hasn't been agreed yet."
    True "The rule for the final round hasn't been agreed yet."))

(defn round-result [w]
  (cond
    (in "far-end" w.story) "Naji won by distance. Mae's counter finished closer to the start."
    (in "near-end" w.story) "Mae won by being closer to the target. Naji's counter finished on the close patch."
    (in "far-measure" w.story) "Anwar has compared the distances: Naji's counter is farther from the start."
    (in "near-measure" w.story) "Anwar has compared the resting places: Mae's counter is on the target."
    True "The final round hasn't been decided yet."))

(setv story-type
  (connected-story
    "Two Clicks on Lime Fold"
    street.id
    "Click, click! Naji calls ‘Two!’ as a single wooden counter stops on the pavement. Mae has a hand over her mouth, trying not to laugh. Anwar looks from the counter to his son. The three have been playing a little rolling game on Lime Fold, and the final round is still to come. Anwar asks you to help them decide what should count."
    "Find what the clicks counted, agree on a rule, and help play the final round."
    {"far-end" #("farthest-disc" "The counter farther from the start wins, and both counters remain where they stopped.")
     "near-end" #("nearest-disc" "The counter nearest the target wins, and both counters remain where they stopped.")}
    #(
      (Beat "listen" "listen-game" anwar.id
        "‘That sounded like two,’ Anwar says softly, ‘but I only saw one counter leave Naji's hand.’ He points to the little wooden board at the start and the patches along the pavement. Mae wants a quick winner. Naji wants to know whether the board made the extra sound. Anwar asks you to watch a trial before anyone calls the final round."
        "Anwar asked for a trial before the final round."
        :pattern "listen to the game with ?thing")

      (Beat "trial" "watch-trial" naji.id
        "Naji brings his counter back to the start and rolls it again. It taps the board, jumps, and taps the pavement: click, click. The counter stops on the close patch. ‘Two again,’ he says, raising two fingers. Mae bends to see the counter, while Anwar keeps his eyes on Naji's fingers. You heard both clicks and saw only one counter roll."
        "Naji's trial counter stopped on the close patch after two clicks."
        :after #("listen")
        :reveal #(#(naji-disc close-patch))
        :pattern "watch the trial with ?thing")

      (Beat "hear-error" "find-error" mae.id
        "‘Two clicks, one counter,’ Mae says. Her warm voice makes Naji lower one finger and then raise it again. ‘But I did hear two,’ he says. ‘You did,’ she answers. ‘I heard them too. The first was the board and the second was the pavement. We can't call that two counters just because we heard two sounds.’ Anwar smiles at the small but important difference."
        "Mae distinguished the two sounds from the one counter."
        :after #("trial")
        :pattern "compare the clicks with ?thing")

      (Beat "compare" "compare-count" naji.id
        "Naji crouches beside the close patch. ‘I was counting the taps, not where the counter stopped.’ He touches the pavement beside it, then looks at the little stone on the board. ‘Could we use that for the count? One stone for one counter. Then nobody has to remember how many noises it made.’ Mae agrees to try it. The stone is still on the board."
        "Naji proposed counting one stone for the one counter."
        :after #("hear-error")
        :pattern "discuss the count with ?thing")

      (Beat "fetch" "fetch-notebook" anwar.id
        "Anwar says he would like to write the agreed rule before the final roll. ‘My notebook is at home. I'll bring it out.’ He goes up the front path of 25 Lime Fold and returns with the small gray book in his hand. The others wait on the pavement. ‘It's mine,’ he says, ‘and I can write while you help us work out the words.’"
        "Anwar brought his notebook from home and holds it."
        :after #("compare")
        :reveal #(#(notebook.id anwar.id))
        :pattern "invite ?thing to fetch his notebook")

      (Beat "display" "display-notebook" anwar.id
        "Anwar opens his notebook on the board, clear of the rolling side. The paper is pale against the gray cover. He writes ‘one counter, one resting place’ and leaves room below for the final rule. Naji reads the words aloud in a low voice. Mae checks that the book won't be in the way of a roll from the start."
        "Anwar placed his notebook on the board and wrote the count."
        :after #("fetch")
        :reveal #(#(notebook.id board))
        :pattern "ask ?thing to open the notebook")

      (Beat "count-one" "set-tally" naji.id
        "At Naji's invitation, you move the little stone from the board onto the tally patch. It makes only one quiet tap. ‘One stone for that one counter,’ he says. Mae points at the counter on the close patch, then at the stone. The two clicks can still be remembered, but there is just one stone on the tally patch."
        "The visitor placed one tally stone for Naji's trial counter."
        :after #("display")
        :reveal #(#(tally-stone tally-patch))
        :pattern "set the tally with ?thing")

      (Beat "wishes" "hear-wishes" mae.id
        "Mae points down the pavement. ‘I like a long roll. It's fun to see how far it goes.’ Naji points to the target patch, only a short way from the start. ‘I like getting close to something I can see.’ Anwar turns the pencil between his fingers. Neither wish tells them who won the trial; they had not agreed on a final rule."
        "Mae likes distance; Naji likes to aim for the target."
        :after #("count-one")
        :pattern "hear the choices from ?thing")

      (Beat "terms" "agree-terms" anwar.id
        "Anwar draws two short lines in the notebook. ‘One way: farther from the start wins. The other: closest to the target wins. Each of you gets one roll, and we count where the counter rests.’ Mae and Naji agree to play either way. Anwar offers you the choice between them. Naji's counter remains on the close patch; Mae's is on the board."
        "The players accepted either rule and offered the visitor the choice."
        :after #("wishes")
        :pattern "settle the terms with ?thing")

      (Beat "choose-far" "choose-distance" mae.id
        "‘The counter farther from the start,’ you say. Mae gives a quick smile. Naji studies the long space beyond the close patch. Anwar writes ‘farther from start’ in his notebook, and both players agree that a counter must come to rest before its place is counted. Nobody rolls yet. Mae's counter is still on the board, and Naji's is still on the close patch."
        "The visitor chose the distance rule without moving either counter."
        :after #("terms") :group "round-rule"
        :pattern "choose distance with ?thing")

      (Beat "far-naji" "roll-distance-naji" naji.id
        "Naji brings his counter to the start and gives it a firm roll. It crosses the target and close patches, then slows on the far patch. ‘That's farther than my trial,’ he says, watching it settle. Mae shades her eyes and checks its resting place from the start. Anwar keeps his pencil above the page; Mae hasn't rolled yet."
        "Naji rolled his counter to the far patch."
        :after #("choose-far")
        :reveal #(#(naji-disc far-patch))
        :pattern "roll the distance round with ?thing")

      (Beat "far-mae" "roll-distance-mae" mae.id
        "Mae rolls her counter from the start. It passes the target and settles on the close patch, short of Naji's counter. ‘Oh, I thought I had that,’ she says, then laughs. She leaves it where it stopped so Anwar can compare the two places. Naji holds his hands behind his back and looks from one counter to the other."
        "Mae rolled her counter to the close patch."
        :after #("far-naji")
        :reveal #(#(mae-disc close-patch))
        :pattern "send the distance disc with ?thing")

      (Beat "far-measure" "measure-distance" anwar.id
        "Anwar walks from the start past Mae's counter to Naji's. ‘Naji's is farther,’ he says, and writes the result below the rule. Mae nods, though she looks once more at her own counter. The close patch lies between the start and the far patch; there is no need to move either counter to see which is farther away."
        "Anwar compared the resting places and recorded Naji's distance result."
        :after #("far-mae")
        :pattern "compare the distances with ?thing")

      (Beat "far-end" "finish-distance" naji.id
        "Naji gives a small bow toward Mae. ‘I nearly counted the clicks instead,’ he says. Mae points to her counter. ‘And mine is nearer when I want it back. Yours has a longer walk attached to it.’ Naji laughs and looks down the pavement at the far patch. Anwar leaves the notebook open on the board for them both to read."
        "Naji won the distance round; Mae's counter remains closer to the start."
        :after #("far-measure")
        :pattern "finish the distance round with ?thing")

      (Beat "choose-near" "choose-target" naji.id
        "‘Closest to the target,’ you say. Naji smiles at the short patch near the start. Mae looks along the pavement and tries a tiny rolling motion with her empty hand. Anwar writes ‘closest to target’ in his notebook, and both players agree to count the place where each counter comes to rest. Neither counter has moved for the final round yet."
        "The visitor chose the target rule without moving either counter."
        :after #("terms") :group "round-rule"
        :pattern "choose the target with ?thing")

      (Beat "near-mae" "roll-target-mae" mae.id
        "Mae takes her counter from the board to the start. This time her roll is gentle. The counter turns once more and stops on the target patch itself. She opens her hands in surprise. ‘I was trying not to send it too far.’ Naji crouches to see the edge of the counter against the patch. He has not made his final roll yet."
        "Mae rolled her counter onto the target patch."
        :after #("choose-near")
        :reveal #(#(mae-disc target-patch))
        :pattern "roll the target round with ?thing")

      (Beat "near-naji" "roll-target-naji" naji.id
        "Naji brings his counter back to the start and rolls. It passes Mae's counter and settles on the close patch beyond the target. He makes a face, then checks that it has stopped. ‘I gave it the same push as before,’ he says. Mae points out the little gap between his counter and the target, leaving both counters where they are."
        "Naji's target roll stopped on the close patch."
        :after #("near-mae")
        :reveal #(#(naji-disc close-patch))
        :pattern "send the target disc with ?thing")

      (Beat "near-measure" "measure-target" anwar.id
        "Anwar stands beside the target. Mae's counter is on it; Naji's is on the next patch. ‘Mae is closer,’ he says, and writes that result beneath the target rule. Naji checks the two resting places himself, then nods. ‘I wanted to aim, and I did. I just didn't stop where I wanted.’ Mae holds out her hand to him."
        "Anwar compared the resting places and recorded Mae's target result."
        :after #("near-naji")
        :pattern "compare the target places with ?thing")

      (Beat "near-end" "finish-target" mae.id
        "Mae and Naji shake hands. ‘You made me use a lighter hand,’ she tells him. Naji looks at his counter on the close patch. It has gone farther than Mae's, but under their chosen rule that isn't what counts to win. Anwar leaves his notebook open on the board. Mae takes a little bow, and Naji gives her a much larger one."
        "Mae won the target round; both counters remain at their resting places."
        :after #("near-measure")
        :pattern "finish the target round with ?thing")

      (Beat "trial-memory" "remember-trial" naji.id
        "‘The first click was the board,’ Naji says, holding a finger just above its edge. ‘The next was the pavement. I heard both and called them two before I looked.’ He smiles at his raised finger. ‘I wasn't making the sound up. I was using it to count the wrong thing.’ He lowers his hand without touching a counter."
        "Naji remembered how he thought two clicks meant two counters."
        :after #("hear-error")
        :pattern "ask ?thing about the trial sounds")

      (Beat "book-words" "discuss-book" anwar.id
        "Anwar touches the edge of the notebook. ‘I like having the words where we can read them,’ he says. ‘A number by itself wouldn't tell us whether we counted sounds or counters.’ He lets Naji see the line about one resting place. Mae says she would rather roll than write, but she is glad someone put the rule into words."
        "Anwar explained why he wrote the count in his notebook."
        :after #("display")
        :pattern "ask ?thing about the written words")
    )
    :rooms [street.id home.id]
    :closed [home.id]
    :cast {anwar.id street.id naji.id street.id mae.id street.id}
    :props {notebook.id home.id
            board street.id
            start-patch street.id
            target-patch street.id
            close-patch street.id
            far-patch street.id
            tally-patch street.id
            naji-disc board
            mae-disc board
            tally-stone board}
    :local
      {board (Entity "feature" "the game board" #("board")
               "A small board marks the start of the rolling game.")
       start-patch (Entity "feature" "the start patch" #("start")
                     "The start is beside the board.")
       target-patch (Entity "feature" "the target patch" #("target")
                      "The target is a short way from the start.")
       close-patch (Entity "feature" "the close patch" #("close patch")
                     "The close patch lies beyond the target and before the far patch.")
       far-patch (Entity "feature" "the far patch" #("far patch")
                   "The far patch is beyond the close patch.")
       tally-patch (Entity "feature" "the tally patch" #("tally patch")
                     "A small patch beside the board is for the tally stone.")
       naji-disc (Entity "feature" "Naji's disc" #("naji disc")
                   "A small wooden counter for Naji's rolls.")
       mae-disc (Entity "feature" "Mae's disc" #("mae disc")
                  "A small wooden counter for Mae's rolls.")
       tally-stone (Entity "feature" "the tally stone" #("tally stone" "stone")
                     "One little stone for counting a counter.")}
    :fixtures [notebook.id board start-patch target-patch close-patch far-patch
               tally-patch naji-disc mae-disc tally-stone]
    :open-holders {board "on" start-patch "on" target-patch "on"
                   close-patch "on" far-patch "on" tally-patch "on"}
    :aliases {anwar.id #("anwar") naji.id #("naji") mae.id #("mae")
              notebook.id #("notebook")}
    :answers {"where is anwars notebook" notebook-place
              "where is najis disc" naji-place
              "where is maes disc" mae-place
              "where is the tally stone" stone-place
              "what happened in the trial" trial-state
              "what is the rule" round-rule
              "who won the round" round-result}
    :village v))

(setv common
  #("listen to the game with anwar"
    "where is najis disc"
    "watch the trial with naji"
    "where is najis disc"
    "compare the clicks with mae"
    "discuss the count with naji"
    "where is anwars notebook"
    "invite anwar to fetch his notebook"
    "where is anwars notebook"
    "ask anwar to open the notebook"
    "where is anwars notebook"
    "where is the tally stone"
    "set the tally with naji"
    "where is the tally stone"
    "hear the choices from mae"
    "settle the terms with anwar"))

(setv far-route
  #("what is the rule"
    "choose distance with mae"
    "what is the rule"
    "where is najis disc"
    "roll the distance round with naji"
    "where is najis disc"
    "where is maes disc"
    "send the distance disc with mae"
    "where is maes disc"
    "compare the distances with anwar"
    "who won the round"
    "finish the distance round with naji"))

(setv near-route
  #("what is the rule"
    "choose the target with naji"
    "what is the rule"
    "where is maes disc"
    "roll the target round with mae"
    "where is maes disc"
    "where is najis disc"
    "send the target disc with naji"
    "where is najis disc"
    "compare the target places with anwar"
    "who won the round"
    "finish the target round with mae"))

(setv walkthroughs
  {"far-end" (+ common far-route)
   "near-end" (+ common near-route)})

(setv optional-common
  (+ common
     #("ask naji about the trial sounds"
       "what happened in the trial"
       "ask anwar about the written words")))

(setv optional-walkthroughs
  {"far-end" (+ optional-common far-route)
   "near-end" (+ optional-common near-route)})
