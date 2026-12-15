"Elin's bag makes a surprising start to a contest on Miller Row."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      bag (v.fact "elin-venn-cloth-bag")
      elin (v.fact "elin-venn")
      mina (v.fact "mina-dari")
      salim (v.fact "salim-dari")
      home (v.fact "alderbank-21-miller-row")
      road (v.fact "miller-row")
      close (v.fact "alder-close")
      chip "venn-count-chip"
      mat "venn-count-mat"
      board "venn-count-board"
      bowl "venn-count-bowl"
      tile "venn-count-tile"
      card "venn-count-card")

(assert (and (= (bag.one "owner") elin.id)
             (bag.allowed? "shift" elin.id)))
(assert (and (= (bag.attribute "base") "cloth")
             (= (bag.attribute "loan") "ask")))
(assert (and (= (get elin.fields "pronouns") "she")
             (= (get mina.fields "pronouns") "she")
             (= (get salim.fields "pronouns") "he")))
(assert (and (= (get home.fields "access") "family")
             (= (home.one "street") road.id)))
(assert (and (= (road.attribute "access") "open")
             (in close.id (road.targets "joins"))))

(setv entry-room road.id
      anchor-facts #("elin-venn-cloth-bag" "elin-venn" "mina-dari"
                     "salim-dari" "alderbank-21-miller-row" "miller-row"
                     "alder-close"))

(defn bag-place [w]
  (at-item w bag.id))

(defn chip-place [w]
  (at-item w chip))

(defn joke-state [w]
  (if (in "open-joke" w.story)
    "Salim tapped the bag twice. Elin tipped out one chip, so two sounds did not mean two chips."
    "Salim has tapped the bag twice, and Mina called out two. Nobody has shown you what is inside."))

(defn rule-state [w]
  (cond
    (in "choose-bowl" w.story)
    "The final round counts one point for a chip that comes to rest in the bowl."
    (in "choose-sound" w.story)
    "The final round counts each sound the chip makes against the board."
    (in "compare" w.story)
    "The players have proposed counting chips in the bowl or sounds against the board. They have not chosen yet."
    True
    "The players have not yet agreed what the final round should count."))

(defn score-state [w]
  (cond
    (in "bowl-second" w.story)
    "Elin has one point and Mina has none: Elin's chip rested in the bowl, and Mina's did not."
    (in "sound-second" w.story)
    "Elin has one point and Mina has two: their chip made one board sound on Elin's turn and two on Mina's."
    (in "bowl-first" w.story)
    "Elin has one point for her chip in the bowl. Mina has not played her turn."
    (in "sound-first" w.story)
    "Elin has one point for one board sound. Mina has not played her turn."
    True
    "Neither player has a point in the final round yet."))

(defn card-state [w]
  (if (in "hang-card" w.story)
    "The card is on the board. It shows a bowl on one side and a line on the other."
    "The card is on the mat. It shows a bowl on one side and a line on the other."))

(setv story-type
  (connected-story
    "Two Taps in Elin's Bag"
    road.id
    "Tap, tap! Salim has his fingers against Elin's tan cloth bag. ‘Two!’ calls Mina. Elin's bright laugh comes a moment too late, and Mina folds her arms. A small bowl, a board and a mat wait on the paving for their last round. Salim looks at you. ‘Would you count that as two?’"
    "Find out what was counted, help the players agree on a rule, and play the last round."
    {"bowl-end" #("bowl-round" "Elin wins the round by a point, and the chip rests on the mat.")
     "sound-end" #("sound-round" "Mina wins the round by a point, and the chip rests on the board.")}
    #(
      (Beat "open-joke" "open-joke" elin.id
        "‘Before you answer, watch,’ Elin says. She holds her bag over the mat and tips it. One little wooden chip drops out with a dry click. Salim had tapped the cloth twice, not put two chips inside. Mina looks at the chip, then gives Salim a narrow look. ‘You asked how many there were!’ ‘I did,’ he says, and his smile gets smaller."
        "Elin tipped the single chip from her bag."
        :reveal #(#(chip mat))
        :pattern "ask ?thing about the sound")
      (Beat "recount" "recount" mina.id
        "Mina crouches beside the mat. ‘I heard two, so I said two chips. I didn't see inside.’ She points to the single chip without moving it. Elin says she thought Mina was counting taps, while Mina thought Salim meant things in the bag. Salim rubs his chin. ‘That was a bad way to ask. Sorry, Mina.’ She nods, though she still frowns."
        "Mina explained why she counted two chips."
        :after #("open-joke")
        :pattern "recount with ?thing")
      (Beat "test-taps" "test-taps" salim.id
        "You tap the one chip twice against the mat. Two small knocks answer your hand, but there is still only one chip when you stop. Salim bends close and counts aloud: ‘One chip, two knocks.’ Mina tries not to smile. Elin fails to keep a straight face. Salim lifts his hands. ‘All right. I can hear the difference in the question now.’"
        "The visitor made two sounds with one chip."
        :after #("recount")
        :pattern "tap the chip with ?thing")
      (Beat "compare" "compare" mina.id
        "Mina points at the board. ‘What if we count the sounds? It can jump and hit it more than once.’ Elin points at the bowl instead. ‘Or count a chip only when it stays in there. One throw each.’ Salim asks you to help them settle on one rule before either throw. Both players like the game, but each is watching a different part of it."
        "The players proposed two different ways to score."
        :after #("test-taps")
        :pattern "compare rules with ?thing")
      (Beat "ready" "ready-chip" elin.id
        "You slide the chip from the mat to the little launch tile. Elin lines up beside it and holds her hand back. Mina takes a place where she can see both the bowl and the board. ‘One throw each, then,’ Elin says. Salim offers to listen and watch; he will not call a score until the players have chosen what to count."
        "The visitor set the chip on the launch tile."
        :after #("compare") :reveal #(#(chip tile))
        :pattern "ready the chip with ?thing")

      (Beat "choose-bowl" "choose-bowl" elin.id
        "‘Let's count chips that stay in the bowl,’ you suggest. Elin likes that she can see the result. Mina asks whether a chip on the rim counts. ‘Only inside,’ Elin answers, and Mina agrees. Salim points to the chip, still on the launch tile. The choice has not sent it anywhere; each player will have one turn with that same chip."
        "The players chose to count a chip resting in the bowl."
        :after #("ready") :group "scoring-rule"
        :pattern "choose the bowl rule with ?thing")
      (Beat "bowl-first" "bowl-first" elin.id
        "Elin gives the chip a gentle push from the tile. It slides over the paving, clicks against the bowl and drops inside. Mina leans over the rim. ‘One,’ she says, this time waiting to see where the chip has stopped. Salim agrees: under their rule Elin has one point. Elin grins at the small wooden chip lying flat in the bowl."
        "Elin got one point with the chip in the bowl."
        :after #("choose-bowl") :reveal #(#(chip bowl))
        :pattern "roll for ?thing toward the bowl")
      (Beat "bowl-reset" "bowl-reset" mina.id
        "At Mina's request, you lift the chip out of the bowl and return it to the launch tile. Elin keeps her point; the chip itself is needed for Mina's turn. Mina bends one knee and studies the gap between the tile and the bowl. ‘A little harder than Elin, I think.’ Salim says nothing, but moves his boots out of her view."
        "The visitor returned the chip for Mina's bowl turn."
        :after #("bowl-first") :reveal #(#(chip tile))
        :pattern "reset the bowl turn with ?thing")
      (Beat "bowl-second" "bowl-second" mina.id
        "Mina sends the chip forward. It hits the rim of the bowl, jumps clear and lands on the mat. ‘I heard it!’ she says, then catches herself. She peers into the empty bowl and laughs. ‘But we aren't counting that.’ Salim holds up one finger for Elin and none for Mina. The chip stays where it landed, outside the bowl."
        "Mina's chip landed on the mat, outside the bowl."
        :after #("bowl-reset") :reveal #(#(chip mat))
        :pattern "aim the bowl shot with ?thing")
      (Beat "bowl-end" "finish-bowl" elin.id
        "Elin raises both hands as if the little bowl were a great cup. ‘A very small win!’ Mina gives her a bow, then points to the chip on the mat. ‘Next time I'll aim lower.’ Salim asks whether they want another round later. ‘Only if you tell us what to count first,’ Mina says. He puts a hand over his heart and nods."
        "Elin won the bowl round by one point."
        :after #("bowl-second")
        :pattern "finish the bowl round with ?thing")

      (Beat "choose-sound" "choose-sound" mina.id
        "‘Let's count sounds against the board,’ you suggest. Mina taps the air with two fingers. Elin asks whether a sound from the bowl will count too. ‘Just the board,’ Mina says. Elin agrees, and Salim offers to listen close by. The chip is still on the launch tile; choosing a rule has not taken either player's turn."
        "The players chose to count the chip's sounds against the board."
        :after #("ready") :group "scoring-rule"
        :pattern "choose the sound rule with ?thing")
      (Beat "sound-first" "sound-first" elin.id
        "Elin pushes the chip off the tile. It hits the board once, makes a sharp little clack and slides onto the mat. Salim says ‘One’ as soon as the sound comes, then waits to see whether there is another. There isn't. Mina holds up a finger for Elin's point. Elin looks pleased that the chip made a clear noise."
        "Elin got one point for a board sound."
        :after #("choose-sound") :reveal #(#(chip mat))
        :pattern "roll for ?thing toward the board")
      (Beat "sound-reset" "sound-reset" mina.id
        "You pick the chip up from the mat and set it back on the launch tile for Mina. Salim repeats Elin's one point so nobody has to remember a sound while watching the next throw. Mina angles her hand toward the near end of the board. ‘I want it to jump and hit the board again,’ she says. Elin moves aside and gives her a clear view."
        "The visitor returned the chip for Mina's sound turn."
        :after #("sound-first") :reveal #(#(chip tile))
        :pattern "reset the sound turn with ?thing")
      (Beat "sound-second" "sound-second" mina.id
        "Mina pushes the chip at an angle. Clack, clack: it hits the board, lifts at one edge and hits again before settling on the wood. Salim counts the two sounds aloud. Elin watches the chip stop and holds up two fingers for Mina. ‘Two sounds, one chip,’ Mina says, with a look at Salim. This time he laughs first."
        "Mina got two points for board sounds; the chip rests on the board."
        :after #("sound-reset") :reveal #(#(chip board))
        :pattern "aim the board shot with ?thing")
      (Beat "sound-end" "finish-sound" mina.id
        "Mina takes a bow toward the board, then offers one to Elin as well. ‘Your clack was louder.’ Elin answers, ‘Yours had a friend.’ Salim looks at the single chip resting on the board and starts to say ‘two,’ but Mina gives him a look. He changes it to ‘two sounds,’ and she lets him finish with a smile."
        "Mina won the sound round by one point."
        :after #("sound-second")
        :pattern "finish the sound round with ?thing")

      (Beat "bag-talk" "bag-talk" elin.id
        "Elin smooths the gray trim of her tan bag. ‘It's my shopping bag. I brought the chip in it because the chip fits, not because the bag is part of the score.’ She keeps the bag in her hand. ‘Ask if you want to borrow it another time.’ Salim says the soft cloth made his two taps sound much bigger than his fingers."
        "Elin explained why she brought her own bag."
        :after #("open-joke")
        :pattern "ask ?thing about her bag")
      (Beat "joke-talk" "joke-talk" salim.id
        "Salim looks down at his hands. ‘I thought it would be funny to ask how many after two taps. I knew there was one chip. I didn't say what I wanted counted.’ He glances at Mina. ‘I didn't mean to make you feel like a fool.’ His voice is quiet enough that Mina comes a little closer to hear him."
        "Salim explained the question behind his joke."
        :after #("recount")
        :pattern "ask ?thing why he tapped")
      (Beat "mina-talk" "mina-talk" mina.id
        "‘The two sounds were good,’ Mina says, ‘but I didn't like finding out that I had answered a different question.’ She makes two little taps on her knee and then holds up one hand. ‘See? I can count either. I just want to know which one we're playing with.’ She no longer frowns, though she keeps an eye on Salim."
        "Mina explained why the question mattered to her."
        :after #("recount")
        :pattern "ask ?thing about the taps")
      (Beat "bowl-test" "bowl-test" salim.id
        "Salim lets you touch the empty side of the bowl while he steadies its rim. The wood feels smooth inside, with a low edge that a chip could reach but also hit and jump off. ‘It doesn't have to be a hard throw,’ he says. He lets go once you are done. The bowl remains where it was, ready for anyone to see."
        "The visitor felt the low rim of the bowl."
        :after #("open-joke")
        :pattern "feel the bowl with ?thing")
      (Beat "board-talk" "board-talk" mina.id
        "Mina runs a finger along the edge of the board. ‘Listen to the wood, not the paving,’ she says, and gives it a quick tap with her nail. The sound is bright and short. Salim tries a tap beside hers, much softer. Mina tips her head. ‘That one still counts as a sound, even if you nearly missed it.’"
        "Mina showed how a tap on the board sounds."
        :after #("test-taps")
        :pattern "listen to the board with ?thing")
      (Beat "hang-card" "hang-card" elin.id
        "Elin shows you a small card, with a bowl drawn on one side and a line on the other. You set it on the board, where both drawings can be found by turning it over. ‘We can use it to remember the two ideas next time,’ she says. It isn't a scorecard: neither picture says who won or moves the chip."
        "The visitor placed the reminder card on the board."
        :after #("compare") :reveal #(#(card board))
        :pattern "place the reminder with ?thing")
      (Beat "turn-talk" "turn-talk" salim.id
        "Salim holds up one finger on each hand. ‘One turn for Elin and one for Mina, with the same chip. I can watch the bowl or listen to the board, depending on what they agree to count.’ He brings his hands together. ‘I won't add points just because something made me laugh. That would be a different game again.’"
        "Salim described how he would keep the two turns."
        :after #("compare")
        :pattern "ask ?thing about the turns")
    )
    :rooms [road.id close.id home.id]
    :closed [home.id]
    :cast {elin.id road.id mina.id road.id salim.id road.id}
    :props {bag.id elin.id chip bag.id mat road.id board road.id
            bowl road.id tile road.id card mat}
    :local {
      chip (Entity "feature" "the wooden chip" #("chip")
        "A single small wooden chip with a smooth edge.")
      mat (Entity "feature" "the landing mat" #("mat")
        "A small mat on the paving beside the game.")
      board (Entity "feature" "the tapping board" #("board")
        "A short wooden board with a clear, hard edge.")
      bowl (Entity "feature" "the small bowl" #("bowl")
        "A wooden bowl with a low rim.")
      tile (Entity "feature" "the launch tile" #("launch tile" "tile")
        "A flat tile marking the start of a throw.")
      card (Entity "feature" "the reminder card" #("card")
        "A small card with a bowl on one side and a line on the other.")}
    :fixtures [bag.id chip mat board bowl tile card]
    :open-holders {bag.id "in" mat "on" board "on" bowl "in" tile "on"}
    :aliases {elin.id #("elin") mina.id #("mina") salim.id #("salim")
              bag.id #("cloth bag" "bag")}
    :details {road.id "The paving of Miller Row is dry. A small game is set out beside the public path."
              close.id "Alder Close joins Miller Row."
              home.id "The home at 21 Miller Row is closed to visitors."}
    :answers {"where is the bag" bag-place
              "where is the chip" chip-place
              "what happened in the joke" joke-state
              "what is the rule" rule-state
              "what is the score" score-state
              "where is the card" card-state}
    :village v))

(setv common
  #("ask elin about the sound"
    "where is the chip"
    "recount with mina"
    "tap the chip with salim"
    "compare rules with mina"
    "what is the rule"
    "ready the chip with elin"
    "where is the chip"))

(setv walkthroughs
  {"bowl-end"
    (+ common
      #("choose the bowl rule with elin"
        "what is the rule"
        "where is the chip"
        "roll for elin toward the bowl"
        "where is the chip"
        "what is the score"
        "reset the bowl turn with mina"
        "where is the chip"
        "aim the bowl shot with mina"
        "where is the chip"
        "what is the score"
        "finish the bowl round with elin"))
   "sound-end"
    (+ common
      #("choose the sound rule with mina"
        "what is the rule"
        "where is the chip"
        "roll for elin toward the board"
        "where is the chip"
        "what is the score"
        "reset the sound turn with mina"
        "where is the chip"
        "aim the board shot with mina"
        "where is the chip"
        "what is the score"
        "finish the sound round with mina"))})

(setv optional-walkthroughs
  {"sound-end"
    (+ common
      #("ask elin about her bag"
        "ask salim why he tapped"
        "ask mina about the taps"
        "feel the bowl with salim"
        "listen to the board with mina"
        "where is the card"
        "place the reminder with elin"
        "where is the card"
        "ask salim about the turns"
        "go to alder close"
        "go to miller row"
        "choose the sound rule with mina"
        "roll for elin toward the board"
        "reset the sound turn with mina"
        "aim the board shot with mina"
        "finish the sound round with mina"))})
