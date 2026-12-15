"An interrupted turn outside 23 Clock Lane."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      home (v.fact "hazelcross-23-clock-lane")
      lane (v.fact "clock-lane")
      huw (v.fact "huw-lang")
      ruth (v.fact "ruth-lang")
      inez (v.fact "inez-vega")
      clock-room (v.fact "hazelcross-clock-room"))

(assert (and (= (get home.fields "access") "family")
             (= (get clock-room.fields "access") "staff")))
(assert (= (lane.attribute "access") "open"))
(assert (and (= (home.one "street") lane.id)
             (in inez.id (huw.targets "neighbor"))))
(assert (in huw.id (ruth.targets "parent")))
(assert (and (= (get huw.fields "pronouns") "he")
             (= (get ruth.fields "pronouns") "she")
             (= (get inez.fields "pronouns") "she")))

(setv entry-room lane.id
      anchor-facts #("hazelcross-23-clock-lane" "clock-lane" "huw-lang"
                     "ruth-lang" "inez-vega" "hazelcross-clock-room")
      patch "lang-turn-patch"
      card "lang-turn-card"
      button "lang-turn-button"
      one "lang-turn-one"
      two "lang-turn-two"
      three "lang-turn-three"
      star "lang-turn-star")

(defn button-place [w]
  (at-item w button))

(defn turn-state [w]
  (cond
    (in "piece-turn" w.story)
      "It was Huw's turn. He lifted the button from two but did not finish moving it to three."
    (in "ruth-catch" w.story)
      "Ruth remembers Huw reaching for the card before he put the button down. You have not yet put the accounts together."
    (in "huw-memory" w.story)
      "Huw thinks he had already put the button on three, but Ruth and Inez have not yet put their memories together with his."
    True
      "The turn was interrupted. You do not yet know where the button was meant to go."))

(defn witness-state [w]
  (if (in "inez-memory" w.story)
    "Inez saw Huw lift the button from two and reach toward three. She saw it fall, but did not see a completed move."
    "Inez was watching when the button fell, but she has not yet told you what she saw."))

(defn star-state [w]
  (if (is (.get w.positions star) None)
    "The chalk star has been rubbed away. A pale streak remains where Ruth drew it."
    "Ruth's chalk star is still visible beside the track."))

(defn choice-state [w]
  (cond
    (in "choose-finish" w.story)
      (if (in "advance-button" w.story)
        "Ruth chose to let Huw finish his interrupted move. He has moved the button to three."
        (if (in "restore-button" w.story)
          "Ruth chose to let Huw finish. The button is back on two, ready for his move."
          "Ruth chose to let Huw finish. The button has not yet been returned to two."))
    (in "choose-restart" w.story)
      (if (in "restart-button" w.story)
        "Ruth chose to start the game again. The button is on one."
        "Ruth chose to start the game again. The button has not yet been moved to one.")
    True
      "Ruth has not chosen how to resume the game."))

(defn huw-state [w]
  (cond
    (in "piece-turn" w.story)
      "Huw accepts that he reached toward three but did not put the button there."
    (in "huw-memory" w.story)
      "Huw remembers the reach as a completed move. He has not yet reconsidered it."
    True
      "Huw has not yet said where he thinks the button was."))

(setv story-type
  (connected-story
    "Ruth's Star and Huw's Turn"
    lane.id
    "A blue button rolls across the paving outside 23 Clock Lane and stops beside your boot. Huw has both hands on a folded card; Ruth is reaching for a chalk line. ‘Three,’ Huw says. ‘No, wait,’ Ruth says. Their neighbour Inez has stopped nearby. A chalk star stands beside three numbered squares, and a little wind keeps lifting the corner of the card."
    "Find out whose turn was interrupted, then help Ruth decide how the game will resume."
    {"finish-end" #("turn-finished" "The button rests on three, and Ruth's star is still beside the track.")
     "restart-end" #("game-restarted" "The button rests on one. Ruth's star is gone, but she has room to draw another.")}
    #(
      (Beat "call-ruth" "call-ruth" ruth.id
        "Ruth comes over, still holding a short piece of chalk. ‘It was our game,’ she says. ‘We move the button along the numbers, one square each turn.’ Huw keeps his folded card from lifting again. Inez smiles at Ruth, then looks down at the button. Ruth points to the little patch where it stopped. ‘Please don't guess for us yet.’"
        "Ruth explained the game and asked for time to remember."
        :pattern "call ?thing over")

      (Beat "try-slide" "try-slide" ruth.id
        "You reach for the button and offer to slide it straight onto a square. Ruth puts her chalk hand out. ‘Not yet. I don't know which one it belongs on.’ You stop before touching it. Huw opens his mouth, then looks at Inez. The button stays on the patch; even he is no longer quite sure that his first answer was right."
        "The attempt to move failed because Ruth could not yet choose a square."
        :after #("call-ruth")
        :pattern "slide the button with ?thing")

      (Beat "huw-memory" "huw-memory" huw.id
        "‘I put it on three,’ Huw says in his low voice. He holds up one finger, then lets it fall. ‘I think I did. The card went up, and I caught it before it went into the lane.’ Ruth looks from his hand to the squares. ‘You were moving,’ she says, ‘but I was looking at the card too.’ Huw frowns at three."
        "Huw remembered completing the move, but he was mistaken."
        :after #("try-slide")
        :pattern "ask ?thing where the button was")

      (Beat "inez-memory" "inez-memory" inez.id
        "Inez bends a little to see the chalk. ‘I was facing you both,’ she tells Huw. ‘You lifted the button from two and reached toward three. Then the card jumped, and the button fell.’ She taps her own hand against her coat. ‘I saw it in your fingers, then on the ground. I can't say it touched three in between.’"
        "Inez remembered the lift from two and the fall."
        :after #("huw-memory")
        :pattern "ask ?thing what she saw")

      (Beat "chalk-trace" "chalk-trace" two
        "You follow the chalk line around the second square. A small round mark has pressed into the chalk near its middle, with a pale break leading toward three. Inez crouches beside you. ‘That fits what I saw,’ she says, ‘though a mark by itself can't tell us who lifted the button.’ Huw holds the card still while you all look."
        "The mark on two fits Inez's account of the lift."
        :after #("inez-memory")
        :pattern "follow the chalk on ?thing")

      (Beat "turn-button" "turn-button" button
        "You lift the blue button from the patch and turn it over onto Huw's folded card. Chalk clings to one edge. ‘It was on a line, then,’ Ruth says. Inez shakes her head gently. ‘It could have touched chalk as it fell too.’ The button stays on the card, where everyone can see it without placing it on a numbered square."
        "The visitor moved the actual button from the patch onto the card."
        :after #("chalk-trace")
        :reveal #(#(button card))
        :pattern "turn over ?thing on the card")

      (Beat "ruth-catch" "ruth-catch" ruth.id
        "Ruth closes her left hand around the chalk and acts out the catch with her other hand. ‘Dad reached for the card like this. The button came out of his fingers when he did.’ Huw tries the motion himself, then stops short of the card. Ruth looks up at him. ‘I saw it fall before you could put it down.’"
        "Ruth remembered the button leaving Huw's fingers during the catch."
        :after #("turn-button")
        :pattern "ask ?thing about the catch")

      (Beat "piece-turn" "piece-turn" huw.id
        "You put Inez's account beside Ruth's: Huw lifted the button from two, reached for three, and lost it while catching the card. Huw rubs his chin. ‘I remember reaching. I made the rest up in my head, didn't I?’ Ruth nods. It was his turn, but he did not complete it. Huw turns to her. ‘How would you like to go on?’"
        "The accounts establish that Huw's turn was interrupted."
        :after #("ruth-catch")
        :pattern "piece the turn together with ?thing")

      (Beat "huw-card" "huw-card" huw.id
        "Huw lifts one corner of the folded card and lets it settle again. ‘I had it out to keep the button from rolling when we stopped,’ he says. ‘Then the wind caught it instead.’ He smiles at the card as if it has played a joke on him. ‘I work with folds all day. This one still managed to surprise me.’"
        "Huw explained why the folded card was beside the game."
        :after #("call-ruth")
        :pattern "ask ?thing about the folded card")

      (Beat "inez-wind" "inez-wind" inez.id
        "‘The wind came down the lane just as Huw reached,’ Inez says. She holds her hands apart to show the card lifting. ‘I heard it flap before I saw the button fall.’ She laughs softly. ‘For a moment I watched the card too. That is why I'm careful about saying what I did and didn't see on three.’"
        "Inez described what drew her attention during the fall."
        :after #("inez-memory")
        :pattern "ask ?thing about the wind")

      (Beat "ruth-star" "ruth-star" ruth.id
        "‘I drew that star before we started,’ Ruth says. ‘The points took a long time. Dad wanted to make them all the same, but I like the long one best.’ She holds her chalk up between finger and thumb. ‘When we play again, I want a star by the numbers. It makes the end look like a place worth reaching.’"
        "Ruth explained why the chalk star matters to her."
        :after #("call-ruth")
        :pattern "ask ?thing about her star")

      (Beat "huw-mistake" "huw-mistake" huw.id
        "Huw looks a little shy. ‘I was so sure I'd put it down. I remembered the reach and filled in the rest.’ He opens his hand, showing you how the button could have slipped when he caught the card. ‘Inez saw where I lifted it, and Ruth saw it fall. I needed both of them to put that moment back together.’"
        "Huw explained how he thought a reach was a completed move."
        :after #("piece-turn")
        :pattern "ask ?thing about his mistake")

      (Beat "ruth-game" "ruth-game" ruth.id
        "Ruth draws three small squares in the air with her chalk. ‘One button for both of us. We take turns moving it one square. When it gets to three, the next move goes back to one.’ She grins. ‘We can make up what the button is carrying. Today I said it was a very small cake for a very large bird.’"
        "Ruth described the game and the button's pretend cargo."
        :after #("call-ruth")
        :pattern "ask ?thing about the game")

      (Beat "inez-view" "inez-view" inez.id
        "Inez points to the place where she was standing when the card lifted. ‘From there I could see Huw's hand and the number two. I wasn't watching the chalk star, and I wasn't looking down at three the whole time.’ She gives Ruth a quick smile. ‘I like watching a game, but I don't want to make a guess sound like something I saw.’"
        "Inez distinguished her earlier view from things she did not see."
        :after #("inez-memory")
        :pattern "ask ?thing about her view")

      (Beat "choose-finish" "choose-finish" ruth.id
        "Ruth studies Huw's face, then points from two toward three. ‘You were nearly there. I'd like you to finish your turn.’ Huw asks whether she is certain. ‘Yes. Then it'll be mine, and I can send the cake back to one.’ The button remains on the card. Ruth waits for you to help put it where Huw began."
        "Ruth chose to let Huw finish; the button has not moved."
        :after #("piece-turn")
        :group "resume-choice"
        :pattern "ask ?thing to finish the turn")

      (Beat "restore-button" "restore-button" huw.id
        "Huw holds the card flat while you lift the button and set it in the middle of square two. Its edge fits close to the round mark. ‘That's where I picked it up,’ he says. Ruth keeps her chalk away from the line and watches your hand. Huw does not move the button yet; he waits until you have stepped back."
        "The visitor returned the button from the card to two."
        :after #("choose-finish")
        :reveal #(#(button two))
        :pattern "set the button on two with ?thing")

      (Beat "advance-button" "advance-button" huw.id
        "Huw touches the blue button with one finger and slides it from two into three. This time he lets go before reaching for anything else. ‘There,’ he says, and Ruth gives a little clap. Inez watches the card, but it stays flat. The star is beside the track, and the button is plainly inside the third square."
        "Huw completed his interrupted move from two to three."
        :after #("restore-button")
        :reveal #(#(button three))
        :pattern "watch the move to three with ?thing")

      (Beat "finish-end" "finish-end" ruth.id
        "Ruth bends close to the button. ‘My turn next. The bird ate the cake, so now I'll carry a feather.’ Huw asks whether a button can carry a feather that is bigger than itself. ‘A pretend button can,’ she says. Inez laughs, and Ruth waits for you to see the button resting on three before she begins her next turn."
        "Ruth is ready for her next turn after Huw completed his."
        :after #("advance-button")
        :pattern "leave the next turn to ?thing")

      (Beat "choose-restart" "choose-restart" ruth.id
        "Ruth looks at the three squares, then shakes her head. ‘Let's start again. I want the bird to get a whole new cake.’ Huw asks if she wants him to take the first turn. ‘Yes, after we put the button on one.’ The button stays on the card while she makes up her mind; nobody has moved it to the track yet."
        "Ruth chose a new game; the button has not moved."
        :after #("piece-turn")
        :group "resume-choice"
        :pattern "ask ?thing to start again")

      (Beat "restart-button" "restart-button" huw.id
        "You lift the button from the card and place it in square one. Huw holds the card down until your hand is clear. Ruth crouches beside the track and names the new cake: apple, with a very tall candle. ‘I'll clear this old chalk mark,’ Huw says, pointing to the broken line by two. The button stays on one."
        "The visitor set the button on one for a new game."
        :after #("choose-restart")
        :reveal #(#(button one))
        :pattern "set the button on one with ?thing")

      (Beat "rub-mark" "rub-mark" huw.id
        "Huw reaches across to rub out the broken chalk line. His sleeve brushes the star as well, and most of its points disappear into a pale streak. ‘Oh, Ruth. I'm sorry. I wasn't watching my sleeve.’ Ruth looks at the place, then holds up her chalk. ‘The long point was my best one.’ Huw draws his arm back without touching the button."
        "Huw accidentally rubbed away Ruth's star while clearing the old mark."
        :after #("restart-button")
        :reveal #(#(star None))
        :pattern "help clear the old mark with ?thing")

      (Beat "restart-end" "restart-end" ruth.id
        "Ruth kneels by the pale streak, chalk ready in her left hand. ‘I'll make another star, but I want to draw the long point myself.’ Huw offers to hold the card while she works. She nods and begins with a single line beside the track. The button remains on one; the new game can wait for her star."
        "Ruth began a new star before starting the new game."
        :after #("rub-mark")
        :pattern "leave the new star to ?thing")
    )
    :rooms [lane.id home.id clock-room.id]
    :closed [home.id clock-room.id]
    :cast {huw.id lane.id ruth.id lane.id inez.id lane.id}
    :props {patch lane.id card lane.id button patch
            one lane.id two lane.id three lane.id star lane.id}
    :local {
      patch (Entity "feature" "the clear patch" #("patch")
        "A clear patch of paving beside the chalk track.")
      card (Entity "feature" "the folded card" #("card")
        "Huw's folded card has a shallow crease across its middle.")
      button (Entity "item" "the blue button" #("button")
        "A small blue button with two holes and a little chalk on its edge.")
      one (Entity "feature" "square one" #("one")
        "The first square of Ruth and Huw's chalk track.")
      two (Entity "feature" "square two" #("two")
        "The middle square of the chalk track has a round mark near its middle.")
      three (Entity "feature" "square three" #("three")
        "The third square of the chalk track stands beside Ruth's star.")
      star (Entity "feature" "the chalk star" #("star")
        "A chalk star with one point longer than the others.")}
    :fixtures [patch card button one two three star]
    :open-holders {patch "on" card "on" one "on" two "on" three "on"}
    :aliases {huw.id #("huw") ruth.id #("ruth") inez.id #("inez")}
    :answers {"where is the button" button-place
              "whose turn was interrupted" turn-state
              "what did inez see" witness-state
              "what happened to the star" star-state
              "what has ruth decided" choice-state
              "what did huw say" huw-state
              "where is the card" (fn [w] (at-item w card))}
    :village v))

(setv common
  #("call ruth over"
    "slide the button with ruth"
    "ask huw where the button was"
    "ask inez what she saw"
    "follow the chalk on square two"
    "where is the button"
    "turn over button on the card"
    "where is the button"
    "ask ruth about the catch"
    "piece the turn together with huw"))

(setv walkthroughs
  {"finish-end"
    (+ common
       #("ask ruth to finish the turn"
         "where is the button"
         "set the button on two with huw"
         "where is the button"
         "watch the move to three with huw"
         "where is the button"
         "leave the next turn to ruth"))
   "restart-end"
    (+ common
       #("ask ruth to start again"
         "where is the button"
         "set the button on one with huw"
         "where is the button"
         "what happened to the star"
         "help clear the old mark with huw"
         "what happened to the star"
         "leave the new star to ruth"))})

(setv optional-walkthroughs
  {"finish-end"
    (+ common
       #("ask huw about the folded card"
         "ask inez about the wind"
         "ask ruth about her star"
         "ask huw about his mistake"
         "ask ruth about the game"
         "ask inez about her view"
         "ask ruth to finish the turn"
         "where is the button"
         "set the button on two with huw"
         "where is the button"
         "watch the move to three with huw"
         "where is the button"
         "leave the next turn to ruth"))
   "restart-end"
    (+ common
       #("ask ruth to start again"
         "where is the button"
         "set the button on one with huw"
         "where is the button"
         "what happened to the star"
         "help clear the old mark with huw"
         "what happened to the star"
         "ask ruth about her star"
         "ask inez about her view"
         "ask huw about his mistake"
         "leave the new star to ruth"))})
