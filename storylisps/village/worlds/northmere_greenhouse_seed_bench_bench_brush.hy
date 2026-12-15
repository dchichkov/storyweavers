"An interrupted game outside Northmere Greenhouse."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      brush (v.fact "northmere-greenhouse-seed-bench-bench-brush")
      greenhouse (v.fact "northmere-greenhouse")
      bench (v.fact "northmere-greenhouse-seed-bench")
      lane (v.fact "northmere-lane")
      pavel (v.fact "pavel-cruz")
      bea (v.fact "bea-cruz")
      card "turn-game-card"
      arrow "turn-game-arrow"
      score "turn-game-score"
      counter "turn-game-counter"
      red "turn-game-red-square"
      start "turn-game-start-square")

(assert (= (brush.one "owner") greenhouse.id))
(assert (= (brush.one "kept-at") bench.id))
(assert (brush.allowed? "shift" pavel.id))
(assert (= (brush.attribute "base") "wood"))
(assert (= (get bea.fields "pronouns") "she"))

(setv entry-room lane.id
      anchor-facts #("northmere-greenhouse-seed-bench-bench-brush"
                     "northmere-greenhouse" "northmere-greenhouse-seed-bench"
                     "northmere-lane" "pavel-cruz" "bea-cruz"))

(defn brush-place [w]
  (if (= (.get w.positions brush.id) bench.id)
    "The brush is on its high shelf at the Seed Bench."
    (at-item w brush.id)))

(defn counter-place [w]
  (at-item w counter))

(defn score-place [w]
  (if (in "clear-score" w.story)
    "The old chalk score has been wiped away."
    (at-item w score)))

(defn turn-answer [w]
  (cond
    (in "reconstruct" w.story)
      "Pavel's turn was interrupted. Bea remembers her move before it, and Pavel remembers reaching for the counter."
    (in "bea-witness" w.story)
      "Bea remembers her own last move and Pavel reaching for the counter. You have not put the two accounts together yet."
    (in "pavel-witness" w.story)
      "Pavel remembers reaching for the counter, but you have not yet heard Bea's account."
    (in "sweep" w.story)
      "The arrow that showed the turn is gone. You have not yet asked both players what they remember."
    True
      "The chalk arrow is still on the card. The players have not yet compared what happened."))

(defn arrow-answer [w]
  (if (in "sweep" w.story)
    "Pavel swept the loose husks and rubbed away the chalk arrow with them."
    "The chalk arrow is on the game card."))

(setv story-type
  (connected-story
    "The Arrow Under the Husks"
    lane.id
    "A gust sends dry seed husks over a little game on Northmere Lane. Bea catches the card before it slides into the road, but the husks cover a chalk arrow. Pavel looks toward the greenhouse. ‘I have just the brush,’ he says. Bea keeps one finger on the card. ‘Please don't move the counter!’"
    "Help Pavel and Bea recover the interrupted turn, then let Bea decide how the game continues."
    {"saved-end" #("saved-turn" "Pavel's move stands on the red square, and the old score remains on the card.")
     "fresh-end" #("fresh-game" "The counter is at the start, and the old chalk score is gone.")}
    #((Beat "fetch-brush" "fetch-brush" pavel.id
       "Pavel goes into the greenhouse and returns with the small red brush from the Seed Bench shelf. Its wooden back is warm in his hand. ‘I use this to sweep,’ he says. Bea holds the card steady while he bends beside her. The husks still cover the arrow, and neither player has moved the counter."
       "Pavel brought the brush outside and holds it."
       :reveal #(#(brush.id pavel.id))
       :pattern "ask ?thing for the brush")

      (Beat "hear-game" "hear-game" bea.id
       "‘We take turns moving the counter,’ Bea says. She points to a red square and a start square on the card. A row of chalk marks records their score. ‘The arrow tells us whose turn it is. I don't want to lose the score just because a bit of plant fell on it.’"
       "Bea explained the game and the chalk marks."
       :after #("fetch-brush")
       :pattern "ask ?thing about the game")

      (Beat "sweep" "sweep-husks" pavel.id
       "You ask Pavel to clear the husks. He gives the brush a quick sweep across the card. The husks fly off, but the chalk arrow goes with them. ‘Oh. I thought it would stay,’ he says, lifting the brush. The counter and score have not moved. Bea presses her lips together, then looks at him."
       "Pavel swept away the husks and the chalk arrow."
       :after #("hear-game")
       :reveal #(#(arrow None))
       :pattern "ask ?thing to sweep the husks")

      (Beat "pavel-witness" "hear-pavel" pavel.id
       "‘I was reaching for the counter when the gust came,’ Pavel says. He holds his empty hand over the card to show you, then draws it back without touching anything. ‘I remember waiting for Bea to finish. I can't see the arrow now, so I'd like to hear what she remembers too.’"
       "Pavel remembered reaching for the counter after waiting."
       :after #("sweep")
       :pattern "ask ?thing what he remembers")

      (Beat "bea-witness" "hear-bea" bea.id
       "Bea taps a place on the card, not the counter. ‘I had just made my move. I saw Dad's hand come over the card, and then the husks came down. I caught the edge before it went into the road.’ She looks at Pavel. ‘You didn't get to move it, did you?’"
       "Bea remembered finishing her move before Pavel reached."
       :after #("pavel-witness")
       :pattern "ask ?thing what she remembers")

      (Beat "reconstruct" "reconstruct-turn" bea.id
       "You put their accounts together: Bea had finished, and Pavel was reaching for his turn when the gust interrupted him. Pavel nods. ‘That's it. I didn't move the counter.’ Bea studies the score. ‘We can let you take that turn, or we can start a new game. Let me choose which.’"
       "They confirmed that Pavel's turn was interrupted."
       :after #("pavel-witness" "bea-witness")
       :pattern "piece the turn together with ?thing")

      (Beat "choose-saved" "suggest-saved" bea.id
       "You suggest keeping Pavel's interrupted turn. Bea considers the score and gives a small nod. ‘Yes. I want to see if I can keep my lead.’ Pavel smiles at her. Neither touches the counter yet; Bea points to it and tells him he can make the move he was about to make."
       "Bea chose to keep the interrupted turn."
       :after #("reconstruct") :group "resume-choice"
       :pattern "suggest the saved turn to ?thing")

      (Beat "saved-move" "play-saved" pavel.id
       "At your invitation, Pavel moves the counter from the card onto the red square. It clicks against the card as he lets go. ‘That's where I meant to go,’ he says. Bea leans close to check the square, then sits back. The chalk score is still there, clear of his hand."
       "Pavel moved the counter to the red square."
       :after #("choose-saved")
       :reveal #(#(counter red))
       :pattern "play the saved turn with ?thing")

      (Beat "saved-check" "check-saved" bea.id
       "Bea counts the old score marks under her breath, then looks at the counter on red. ‘I'm still ahead, but not by much.’ Pavel asks whether she is ready for her turn. She makes him wait while she thinks and smiles at the card. His brush stays in his own hand."
       "Bea checked the old score after Pavel's move."
       :after #("saved-move")
       :pattern "check the saved game with ?thing")

      (Beat "saved-end" "finish-saved" bea.id
       "Bea rests one finger beside the card, ready to choose her next move. ‘Don't tell me where to go,’ she says to Pavel. ‘I wasn't going to,’ he says, much too quickly. She laughs. The counter remains on the red square, with the old chalk score still visible beside it."
       "The players are ready to continue with the old score."
       :after #("saved-check")
       :pattern "leave the saved game with ?thing")

      (Beat "choose-fresh" "suggest-fresh" bea.id
       "You suggest beginning again. Bea looks at the score for a long moment. ‘All right. A new game might be fun, even if I'm ahead now.’ Pavel asks her to show him when she is ready. The counter and chalk marks remain where they are; choosing has not cleared the card."
       "Bea chose a new game without moving anything yet."
       :after #("reconstruct") :group "resume-choice"
       :pattern "suggest a new game to ?thing")

      (Beat "clear-score" "clear-score" bea.id
       "Bea wipes the old score away with her sleeve. A pale streak spreads across the cloth, and she stops. ‘Oh! That was my good sleeve. And now we can't count that score again.’ Pavel offers his clean handkerchief, but she shakes her head. The counter is still on the card."
       "Bea wiped away the old score and marked her sleeve."
       :after #("choose-fresh")
       :reveal #(#(score None))
       :pattern "clear the old score with ?thing")

      (Beat "fresh-move" "reset-counter" pavel.id
       "Bea asks Pavel to set the counter at the start. At your invitation, he slides it across the card and leaves it on the start square. The brush stays in his other hand. Bea rubs at the chalk on her sleeve with a thumb; it only makes the pale mark wider."
       "Pavel moved the counter to the start square."
       :after #("clear-score")
       :reveal #(#(counter start))
       :pattern "reset the counter with ?thing")

      (Beat "fresh-end" "finish-fresh" bea.id
       "‘I'll take the first turn in this game,’ Bea says. Pavel agrees and gives her room beside the card. She holds her sleeve, covered in chalk, away from the counter and studies the squares. The old score is gone, and the counter waits at the start. Her sleeve will need attention later."
       "A new game can begin with the counter at the start."
       :after #("fresh-move")
       :pattern "leave the new game with ?thing")

      (Beat "brush-detail" "discuss-brush" pavel.id
       "Pavel turns the brush in his hand, showing you its plain wooden back and round edge. ‘It's light, and it does well with dry bits,’ he says. ‘I was too quick with it on chalk.’ He keeps hold of the brush. The game card is beside him on the lane."
       "Pavel described the brush and his mistake."
       :after #("sweep")
       :pattern "discuss the brush with ?thing")

      (Beat "memory-detail" "discuss-memory" bea.id
       "‘I remember catching the card because the corner bent under my finger,’ Bea says. She shows you the finger and laughs. ‘I don't need the arrow to remember that part. I didn't see where the husks came from, though.’ Pavel says he was watching the card, not the sky."
       "Bea distinguished what she saw from what she did not see."
       :after #("bea-witness")
       :pattern "discuss the gust with ?thing")

      (Beat "choice-detail" "discuss-choice" bea.id
       "Bea traces a square in the air above the card. ‘Keeping a turn and starting again feel different,’ she says. ‘A new game needs a clear score. The old one has marks we've already won.’ Pavel lets her finish. He says he will play either game; she can decide which one."
       "Bea explained what matters to her in the choice."
       :after #("reconstruct")
       :pattern "discuss the choice with ?thing"))
    :rooms [lane.id greenhouse.id bench.id]
    :closed [greenhouse.id bench.id]
    :cast {pavel.id lane.id bea.id lane.id}
    :props {brush.id bench.id
            card lane.id arrow card score card counter card
            red card start card}
    :local {card (Entity "feature" "the game card" #("card")
                    "A small card with game squares and room for chalk marks.")
            arrow (Entity "feature" "the chalk arrow" #("arrow")
                     "A chalk arrow on the game card.")
            score (Entity "feature" "the chalk score" #("score")
                     "A row of chalk marks on the game card.")
            counter (Entity "feature" "the game counter" #("counter")
                       "A small counter for the game.")
            red (Entity "feature" "the red square" #("red square")
                   "A red square on the game card.")
            start (Entity "feature" "the start square" #("start square")
                     "The start square on the game card.")}
    :fixtures [brush.id card arrow score counter red start]
    :open-holders {card "on" red "on" start "on"}
    :aliases {pavel.id #("pavel") bea.id #("bea") brush.id #("brush")}
    :answers {"where is the brush" brush-place
              "where is the counter" counter-place
              "where is the score" score-place
              "whose turn was interrupted" turn-answer
              "what happened to the arrow" arrow-answer}
    :village v))

(setv questions #("where is the brush" "where is the counter"
                  "where is the score" "whose turn was interrupted"
                  "what happened to the arrow")
      common (+ #("ask pavel for the brush") questions
                #("ask bea about the game")
                questions
                #("ask pavel to sweep the husks")
                questions
                #("ask pavel what he remembers"
                  "ask bea what she remembers"
                  "piece the turn together with bea"))
      saved (+ #("suggest the saved turn to bea")
               questions
               #("play the saved turn with pavel")
               questions
               #("check the saved game with bea"
                 "leave the saved game with bea"))
      fresh (+ #("suggest a new game to bea")
               questions
               #("clear the old score with bea")
               questions
               #("reset the counter with pavel")
               questions
               #("leave the new game with bea"))
      walkthroughs {"saved-end" (+ common saved)
                    "fresh-end" (+ common fresh)}
      optional-walkthroughs
        {"saved-end" (+ common
                        #("discuss the brush with pavel"
                          "discuss the gust with bea"
                          "discuss the choice with bea")
                        saved)
         "fresh-end" (+ common
                        #("discuss the brush with pavel"
                          "discuss the gust with bea"
                          "discuss the choice with bea")
                        fresh)})
