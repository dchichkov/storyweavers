"Rana's hat and a count that will not sit still."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      hat (v.fact "rana-moss-rain-hat")
      rana (v.fact "rana-moss")
      faris (v.fact "faris-moss")
      reem (v.fact "reem-moss")
      home (v.fact "eastgate-21-east-avenue")
      street (v.fact "east-avenue")
      rana-pronouns (get rana.fields "pronouns")
      faris-pronouns (get faris.fields "pronouns")
      reem-pronouns (get reem.fields "pronouns")
      ring "rain-game-ring"
      ball "rain-game-ball"
      tray "rain-game-tray"
      card "rain-game-card"
      line "rain-game-line")

(assert (= (hat.attribute "base") "nylon"))
(assert (and (= (hat.one "owner") rana.id)
             (hat.allowed? "shift" rana.id)))
(assert (and (= #(rana-pronouns faris-pronouns reem-pronouns) #("she" "he" "she"))
             (in rana.id (faris.targets "sibling"))
             (in faris.id (reem.targets "child"))))
(assert (= (get home.fields "access") "family"))
(assert (= (street.attribute "access") "open"))

(setv entry-room street.id
      anchor-facts #("rana-moss-rain-hat" "rana-moss" "faris-moss"
                     "reem-moss" "eastgate-21-east-avenue" "east-avenue"))

(defn ball-place [w] (at-item w ball))
(defn hat-place [w] (at-item w hat.id))

(defn earlier-count [w]
  (if (in "compare-count" w.story)
    "Faris first counted two taps as two points. After comparing them with the one throw, he took that count back."
    "Faris called two points for the two taps in the earlier throw. Rana says there was only one throw; they have not settled the count."))

(defn final-rule [w]
  (cond
    (in "choose-land" w.story)
      "The final throw gets one point if the ball comes to rest in Rana's hat. A touch alone is not enough."
    (in "choose-touch" w.story)
      "The final throw gets one point if the ball touches Rana's hat. It can hop away, but one throw cannot get two points."
    (in "agree-once" w.story)
      "One throw can get only one point. The players have not yet chosen whether it must land in the hat or only touch it."
    True
      "The players have not agreed on a rule for the final throw."))

(defn final-result [w]
  (cond
    (in "touch-toss" w.story)
      "The final ball touched the hat and came to rest on the tray. Under the chosen touch rule, it got one point."
    (in "land-toss" w.story)
      "The final ball came to rest in the hat. Under the chosen landing rule, it got one point."
    (or (in "choose-land" w.story) (in "choose-touch" w.story))
      "The rule has been chosen, but no one has made the final throw."
    True "The final throw has not yet been played."))

(defn line-state [w]
  (if (in "mark-throw" w.story)
    "One chalk line on the card stands for the earlier throw, not for its two taps."
    "There is not yet a chalk line on the card."))

(defn player-plan [w]
  (cond
    (in "choose-land" w.story)
      "Rana and Faris agreed to count a ball that comes to rest in the hat."
    (in "choose-touch" w.story)
      "Rana and Faris agreed to count a touch, even if the ball hops away."
    (in "agree-once" w.story)
      "Rana and Faris agree on at most one point for one throw, but still have to choose what gets it."
    True
      "Rana wants the ball to stay in the hat. Faris wants a touch to count. They have not yet agreed on the final rule."))

(setv story-type
  (connected-story
    "Rana's Bouncing Count"
    street.id
    "The paper ball taps the gray hat once, taps it again, and falls onto the paving. ‘Two!’ calls Faris. ‘One,’ says Rana, holding up a finger. Reem watches the ball settle beside a small tray. Rana's rain hat rests in a chalk ring on East Avenue, where she placed it for their game. There is one throw left, and the players do not agree what a point means."
    "Help Rana and Faris settle the count and play their final throw."
    {"land-end" #("ball-in-hat" "The ball stays in Rana's hat, with one point for the final throw.")
     "touch-end" #("ball-on-tray" "The ball stays on the tray, with one point for its touch of Rana's hat.")}
    #(
      (Beat "call-count" "call-count" faris.id
        "Faris holds up two fingers, then looks at Rana's one. ‘I saw it hit twice,’ he says. He is pleased with the quick little hop, but not with her count. Reem asks him to leave the ball where it stopped for a moment. Faris crouches beside it and waits, his fingers still spread. The hat has not moved."
        "Faris counted the two taps."
        :pattern "call the count with ?thing")

      (Beat "hear-rana" "hear-rana" rana.id
        "Rana points from Faris's hand to the ball. ‘He made one throw,’ she says softly. ‘It didn't go in.’ She wants a ball to stay in her hat before anyone gets a point. Faris says a touch is hard enough to get something. Reem does not choose between them; she asks what happened before either of them called a number."
        "Rana wants a ball to stay in her hat."
        :after #("call-count")
        :pattern "ask ?thing about the throw")

      (Beat "trace-bounce" "trace-bounce" ball
        "You trace the ball's way through the air with a finger: one throw, a tap on the round edge, another tap, then the fall to the paving. Faris follows your finger. Rana puts her finger beside yours at the first tap and waits for the second. Neither finger moves the ball. Reem says, ‘Now tell me which bits you counted.’"
        "The visitor tracked one throw and two taps."
        :after #("hear-rana")
        :pattern "trace the bounce beside ?thing")

      (Beat "compare-count" "compare-count" faris.id
        "Faris taps his two fingers against his knee. ‘I counted the taps as points. But I only made one throw.’ He folds one finger down, then shakes his head and folds the other down too. ‘I don't know the score yet.’ Rana smiles at that. She still wants the ball inside the hat, and Faris still likes the sound of a hit."
        "Faris took back the count of two points."
        :after #("trace-bounce")
        :pattern "compare the taps with ?thing")

      (Beat "invite-reem" "invite-reem" reem.id
        "Reem kneels so she can see the hat's edge. ‘You can play either way,’ she says. ‘But say what gets a point before the last throw.’ Faris wants a touch to count even if the ball will not stay. Rana presses a boot to the paving and thinks about that. Reem gives them time; she does not move the hat or the ball."
        "Reem asked the players to settle a rule before the final throw."
        :after #("compare-count")
        :pattern "invite ?thing to help")

      (Beat "agree-once" "agree-once" rana.id
        "You ask Rana and Faris if one throw can ever get two points. ‘No,’ Rana says. Faris thinks of the double tap and agrees. Reem offers the card to show one line for one throw, not one line for each sound. The players still have a choice: count a ball that stays in the hat, or count a touch even if it hops out."
        "The players agreed on at most one point per throw."
        :after #("invite-reem")
        :pattern "agree on one throw with ?thing")

      (Beat "choose-land" "choose-land" rana.id
        "You suggest Rana's way for the last throw: one point only if the ball comes to rest in the hat. Rana nods at once. Faris looks at the round edge, then says, ‘All right. Staying in is harder.’ Reem asks him to watch where the ball stops. The ball remains on the paving; agreeing on a rule has not made the throw."
        "Rana and Faris chose the landing rule."
        :after #("agree-once") :group "final-rule"
        :pattern "choose a landing with ?thing")

      (Beat "land-toss" "land-toss" ball
        "You scoop up the paper ball and make a short throw. It brushes the gray edge, rolls across the nylon, and settles inside Rana's hat. Faris leans close enough to see it without touching either thing. ‘It's staying!’ Rana says, her voice suddenly bright. Reem keeps her hands in her lap while the players look at the result."
        "The visitor sent the ball into the hat with a throw."
        :after #("choose-land")
        :reveal #(#(ball hat.id))
        :pattern "toss ?thing into the hat")

      (Beat "land-check" "land-check" faris.id
        "Faris bends to the side for a better view. The ball is inside the hat, not balanced on its edge. He counts on one finger. ‘One point. Even if it touched on the way in, it was one throw.’ Rana agrees, and Reem asks him to keep his finger where she can see it. He does, looking rather pleased with the neat count."
        "Faris counted one point for the landing."
        :after #("land-toss")
        :pattern "check the landing with ?thing")

      (Beat "land-wish" "land-wish" rana.id
        "Rana peers into the hat and grins. ‘It stayed where I wanted it.’ She asks Faris whether he saw the little roll after the ball touched the edge. He did, though he was watching so hard that he forgot to speak. She leaves the ball in place so Reem can see it too. The chalk ring is still visible around the hat."
        "Rana showed Faris where the ball stopped."
        :after #("land-check")
        :pattern "show the landing to ?thing")

      (Beat "land-end" "land-end" faris.id
        "Faris holds up his one finger again. ‘That was a good roll,’ he says. Rana points inside her hat rather than asking him to shake it out. Reem smiles at the two of them and leaves the card beside the ring. The ball rests in the hat, and the tray beside it is empty. Faris keeps watching in case the ball rolls again."
        "The final ball remains inside Rana's hat."
        :after #("land-wish")
        :pattern "finish the landing round with ?thing")

      (Beat "choose-touch" "choose-touch" faris.id
        "You suggest Faris's way for the last throw: one point for touching the hat, even if the ball hops away. Faris gives a quick nod. Rana looks at the ball, then agrees, provided two taps in one throw do not become two points. Reem repeats that part and both children nod. The ball is still on the paving; no one has made the last throw yet."
        "Rana and Faris chose the touch rule."
        :after #("agree-once") :group "final-rule"
        :pattern "choose a touch with ?thing")

      (Beat "touch-toss" "touch-toss" ball
        "You scoop up the paper ball and throw it toward the hat's edge. It taps the gray nylon, hops sideways, and lands on the small tray. The tray gives a little clack. Faris lifts a finger, then waits for Rana to look. She sees the ball on the tray and reaches toward the hat's edge, stopping short of moving it."
        "The visitor sent the ball against the hat and onto the tray with a throw."
        :after #("choose-touch")
        :reveal #(#(ball tray))
        :pattern "bounce ?thing against the hat")

      (Beat "touch-check" "touch-check" faris.id
        "Faris points to the hat and then to the ball on the tray. ‘It touched, and it didn't stay. That's one point our way.’ He keeps one finger up instead of adding another for the clack of the tray. Rana nods. Reem asks if the sound from the tray was another throw. ‘No,’ Faris says, and laughs at himself."
        "Faris counted one point for the touch."
        :after #("touch-toss")
        :pattern "check the touch with ?thing")

      (Beat "touch-wish" "touch-wish" rana.id
        "Rana looks from the hat to the tray. ‘I thought it might stay in,’ she says. Faris offers to show her where it touched, and points without picking up the ball. She follows his finger and smiles at the empty space inside her hat. ‘It did hit,’ she says. Reem leaves the ball on the tray for them to see."
        "Rana saw where the ball had touched and where it stopped."
        :after #("touch-check")
        :pattern "show the touch to ?thing")

      (Beat "touch-end" "touch-end" faris.id
        "Faris holds up one finger and makes a little clack with his tongue. Rana laughs and answers with one tap of her boot. Reem looks at the ball on the tray, then at the empty hat in its chalk ring. Faris reaches toward the tray but leaves the ball there for a moment. ‘It didn't have to stay,’ he says."
        "The final ball remains on the tray."
        :after #("touch-wish")
        :pattern "finish the touch round with ?thing")

      (Beat "mark-throw" "mark-throw" card
        "You draw one short chalk line on the card for the earlier throw. Faris makes two little taps in the air above it, then stops himself from adding a second line. ‘The line is for the throw,’ he says. Rana traces the air along its length without rubbing it out. Reem leaves the card on the paving beside the ring."
        "One line on the card represents the earlier throw."
        :after #("trace-bounce")
        :reveal #(#(line card))
        :pattern "mark the earlier throw on ?thing")

      (Beat "hat-talk" "hat-talk" rana.id
        "Rana points to the plain gray hat. ‘Mine,’ she says. She likes that it is light enough for her to carry and that the edge goes all the way round. Reem says the nylon can be wiped. Rana chose to use it for this game; she has not asked anyone to take it away. She gives the edge a careful look."
        "Rana spoke about her own rain hat."
        :after #("hear-rana")
        :pattern "ask ?thing about her hat")

      (Beat "bounce-talk" "bounce-talk" faris.id
        "Faris shows you the two taps from the earlier throw with his fingertips. ‘I heard both of them,’ he says. ‘I wanted both to count.’ He pauses with his fingers apart. ‘But they came from the same throw.’ He looks at the chalk ring, then at Rana, waiting to hear whether she remembers the sound the same way."
        "Faris described the two taps in the earlier throw."
        :after #("compare-count")
        :pattern "ask ?thing about the bounce")

      (Beat "judge-talk" "judge-talk" reem.id
        "Reem says she watched the earlier ball touch the hat twice and fall to the paving. ‘I saw the taps, but I didn't know what the children meant to count,’ she says. She holds out one hand and then two fingers. ‘Those are different things to see.’ She lets the children decide which result will get a point in their game."
        "Reem separated what she saw from the rule the players choose."
        :after #("invite-reem")
        :pattern "ask ?thing what she saw")

      (Beat "game-talk" "game-talk" rana.id
        "Rana says the best bit is watching the ball settle. ‘It rolls and rolls, and then it stops.’ Faris likes the little sound when it hits. Reem asks if they can both watch for their favorite bit, whatever they count. Rana nods and makes a small rolling motion with her hand. Faris makes the sound once, very quietly."
        "Rana and Faris described different things they liked about the game."
        :after #("agree-once")
        :pattern "ask ?thing about the game")
     )
    :rooms [street.id home.id]
    :closed [home.id]
    :cast {rana.id street.id faris.id street.id reem.id street.id}
    :props {hat.id ring ring street.id ball street.id tray street.id
            card street.id line None}
    :local {
      ring (Entity "feature" "chalk ring" #("ring")
             "A chalk ring on the paving, just large enough for Rana's hat.")
      ball (Entity "feature" "paper ball" #("ball")
             "A small, light ball of paper for the game.")
      tray (Entity "feature" "small tray" #("tray")
             "A small tray beside the chalk ring.")
      card (Entity "feature" "score card" #("card")
             "A card for marks about the game.")
      line (Entity "feature" "chalk line" #("line")
             "A short line standing for the earlier throw.")}
    :fixtures [hat.id ring ball tray card line]
    :open-holders {ring "on" hat.id "in" tray "on" card "on"}
    :aliases {rana.id #("rana") faris.id #("faris") reem.id #("reem")
              hat.id #("rain hat" "hat")}
    :answers {"where is the ball" ball-place
              "where is ranas rain hat" hat-place
              "what did faris count" earlier-count
              "what counts in the final round" final-rule
              "what happened in the final round" final-result
              "what do the players want" player-plan
              "what is on the card" line-state}
    :village v))

(setv common
  #("call the count with faris"
    "ask rana about the throw"
    "trace the bounce beside ball"
    "compare the taps with faris"
    "invite reem to help"
    "agree on one throw with rana"))

(setv landing
  #("choose a landing with rana"
    "where is the ball"
    "toss ball into the hat"
    "where is the ball"
    "check the landing with faris"
    "show the landing to rana"
    "finish the landing round with faris"))

(setv touching
  #("choose a touch with faris"
    "where is the ball"
    "bounce ball against the hat"
    "where is the ball"
    "check the touch with faris"
    "show the touch to rana"
    "finish the touch round with faris"))

(setv walkthroughs
  {"land-end" (+ common landing)
   "touch-end" (+ common touching)})

(setv optional-walkthroughs
  {"land-end"
    (+ common
       #("what is on the card"
         "mark the earlier throw on card"
         "what is on the card"
         "ask rana about her hat"
         "ask faris about the bounce"
         "ask reem what she saw"
         "ask rana about the game")
       landing)
   "touch-end"
    (+ common
       #("what is on the card"
         "mark the earlier throw on card"
         "what is on the card"
         "ask rana about her hat"
         "ask faris about the bounce"
         "ask reem what she saw"
         "ask rana about the game")
       touching)})
