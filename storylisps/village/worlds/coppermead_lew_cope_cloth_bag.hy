"An interrupted game on Bell Green."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      bag (v.fact "lew-cope-cloth-bag")
      lew (v.fact "lew-cope")
      mira (v.fact "mira-kaur")
      selma (v.fact "selma-kaur")
      home (v.fact "coppermead-23-bell-green")
      street (v.fact "bell-green")
      game "cope-game-chalk"
      edge "cope-game-edge"
      ring "cope-game-ring"
      arc "cope-game-arc"
      tray "cope-game-tray"
      blue "cope-game-blue-stone"
      red "cope-game-red-stone")

(assert (and (= (bag.one "owner") lew.id)
             (= (bag.attribute "base") "cloth")
             (bag.allowed? "shift" lew.id)
             (= (bag.attribute "loan") "ask")))
(assert (= (get lew.fields "pronouns") "he"))
(assert (and (= (get mira.fields "pronouns") "she")
             (in selma.id (mira.targets "grandparent"))))
(assert (= (get home.fields "access") "family"))
(assert (and (= (street.attribute "access") "open")
             (= (home.one "street") street.id)))

(setv entry-room street.id
      anchor-facts #("lew-cope-cloth-bag" "lew-cope" "mira-kaur"
                     "selma-kaur" "coppermead-23-bell-green" "bell-green"))

(defn bag-place [w]
  (at-item w bag.id))

(defn blue-place [w]
  (if (in "find-blue" w.story)
    (at-item w blue)
    "The blue stone has not been found since the bag fell."))

(defn red-place [w]
  (at-item w red))

(defn turn-state [w]
  (cond
    (or (in "ring-red" w.story) (in "tray-red" w.story))
      "Mira finished her interrupted turn. She then invited Lew to move, and he moved his red stone."
    (or (in "ring-blue" w.story) (in "tray-blue" w.story))
      "Mira has finished her interrupted turn. Lew has not yet been invited to move."
    (in "red-mistake" w.story)
      "Mira's turn was interrupted. Lew moved the red stone too soon; Mira has not yet finished her turn."
    (in "hear-game" w.story)
      "Mira was taking her turn when the bag fell. She has not finished it."
    True
      "The game stopped when the bag fell. You have not yet worked out whose turn was interrupted."))

(defn choice-state [w]
  (cond
    (in "choose-ring" w.story)
      "Mira chose to finish by moving her blue stone into the ring."
    (in "choose-tray" w.story)
      "Mira chose to set her blue stone on the tray and start a fresh round later."
    (in "invite-choice" w.story)
      "Mira is ready to choose, but has not chosen yet."
    True
      "Mira has not chosen how to finish the interrupted turn."))

(defn promise-state [w]
  (if (in "recall-promise" w.story)
    "Selma remembers their promise: after an interruption, the player whose turn it was decides how to finish it. The other player waits to be invited."
    "You have not yet heard what Selma remembers about a promise."))

(setv story-type
  (connected-story
    "Lew's Bag and Mira's Interrupted Turn"
    street.id
    "A cream cloth bag lands with a soft thump in the middle of a chalk game on Bell Green. Lew catches at its handles too late. Mira points at the paving: her blue stone has disappeared. Selma, who was watching nearby, keeps her hands in her pockets. The red stone still rests at the chalk edge. Lew says he brought his bag for the shop, but it slipped from his arm."
    "Work out whose turn was interrupted, then help Mira decide how the game continues."
    {"ring-end" #("blue-in-ring" "The blue stone stays in the ring and the red stone rests on the chalk arc.")
     "tray-end" #("blue-on-tray" "The blue stone stays on the tray and the red stone rests in the ring.")}
    #(
      (Beat "hear-fall" "hear-fall" lew.id
        "Lew crouches beside the chalk without touching the bag. ‘I was carrying it on my arm for the shop. The handle slipped when I turned.’ His voice is soft, but he points quickly to the bag's open mouth. ‘I heard a little click with the thump. Was that Mira's stone?’ He looks at Mira rather than reaching into the bag."
        "Lew described the fall and the sound."
        :pattern "ask ?thing about the fall")

      (Beat "hear-game" "hear-game" mira.id
        "‘We each have a stone,’ Mira says. ‘Mine is blue. I was about to make a move when the bag fell, but I can't see it now.’ She shows you the chalk circle with one finger held above the paving. Lew's red stone is still at the edge. ‘Please don't start another turn while we're finding out what happened.’"
        "Mira said her blue stone disappeared during her turn."
        :after #("hear-fall")
        :pattern "hear the game from ?thing")

      (Beat "trace-game" "trace-game" game
        "You follow the chalk with a finger held just above it. A broad ring sits inside the edge, and a short arc curves away from both. The red stone rests at the edge; the bag covers part of the line. Mira explains that the ring is the place a player tries to reach. The arc gives the next player another place to aim."
        "You followed the game without moving a stone."
        :after #("hear-game")
        :pattern "trace the chalk with ?thing")

      (Beat "red-mistake" "red-mistake" lew.id
        "Lew squints at the partly covered line. ‘I think I was next,’ he says, and slides his red stone from the edge into the ring. It makes a dry scrape on the paving. Mira opens her mouth, then points at the bag. Lew looks down at his hand. ‘Oh. You were still moving, weren't you?’ The red stone remains in the ring."
        "Lew moved his red stone by mistake before Mira finished."
        :after #("trace-game")
        :reveal #(#(red ring))
        :pattern "try the red stone with ?thing")

      (Beat "question-move" "question-move" mira.id
        "‘That was my turn,’ Mira says. She is not shouting, but her finger stays over the place where her stone had been. ‘I hadn't even put the blue one down.’ Lew draws his hand back. ‘I thought the fall meant the turn was over,’ he says. Mira shakes her head. The empty space beside the bag is not an answer by itself."
        "Mira questioned Lew's early move."
        :after #("red-mistake")
        :pattern "question the move with ?thing")

      (Beat "recall-promise" "recall-promise" selma.id
        "Selma looks from one player to the other. ‘I heard you make a promise before the game,’ she says. ‘If a turn is interrupted, the player whose turn it was gets to decide how to finish. The other waits to be invited.’ Mira nods at once. Lew presses his lips together, then nods too. ‘I forgot the waiting part,’ he admits."
        "Selma remembered the players' promise."
        :after #("question-move")
        :pattern "recall the promise with ?thing")

      (Beat "compare-turns" "compare-turns" lew.id
        "Lew holds his hands above his knees. ‘Mira lifted her blue stone. Then my bag fell. I moved red after that, but I didn't see her finish.’ Mira adds, ‘I was still deciding where to set mine.’ Together you put the sounds and movements in order. Lew's red move came after the interruption, not after a completed blue turn."
        "The players put together the order of the interrupted turn."
        :after #("recall-promise")
        :pattern "compare the turns with ?thing")

      (Beat "find-blue" "find-blue" lew.id
        "At your suggestion, Lew lifts his own bag by its handles and tips the open mouth toward the paving. A blue stone slips out onto the chalk edge with a click. ‘So that's what I heard,’ he says. He holds the bag against his side. Mira bends to see her stone, but leaves it where it landed while she looks at the red one."
        "Lew lifted his bag and found Mira's blue stone inside."
        :after #("compare-turns")
        :reveal #(#(bag.id lew.id) #(blue edge))
        :pattern "find the blue stone with ?thing")

      (Beat "restore-red" "restore-red" lew.id
        "Mira points to the red stone in the ring. ‘Could you put yours back where it was? I want to see my turn without that move in the way.’ Lew agrees and slides red back to the chalk edge, beside the blue stone. He lifts his hand clear. ‘I'll wait for you to tell me when it's my turn,’ he says."
        "At Mira's request Lew restored his red stone to the edge."
        :after #("find-blue")
        :reveal #(#(red edge))
        :pattern "restore the red stone with ?thing")

      (Beat "invite-choice" "invite-choice" mira.id
        "You show Mira the ring and the small tray beside the chalk. She could finish her interrupted move by setting blue in the ring, or set blue on the tray and start a fresh round later. ‘I want to choose for myself,’ she says. Lew keeps both hands at his sides. Mira studies the two places; neither stone moves yet."
        "Mira considered two ways to finish her turn."
        :after #("restore-red")
        :pattern "invite ?thing to choose")

      (Beat "choose-ring" "choose-ring" mira.id
        "‘The ring, please,’ Mira says. ‘I was trying for it when the bag fell. I want to finish that move.’ She holds a finger above the blue stone, then looks at Lew. ‘Not quite yet. I'm choosing first.’ He nods and waits. The blue and red stones remain together at the edge while she makes up her mind."
        "Mira chose to finish her move into the ring."
        :after #("invite-choice")
        :group "mira-choice"
        :pattern "propose the ring to ?thing")

      (Beat "ring-blue" "ring-blue" mira.id
        "Mira picks up the blue stone and sets it inside the chalk ring. It lands with a small, clear tap. She pulls her hand away and studies the space around it. ‘There. That's the move I wanted to finish.’ Lew smiles, but keeps his red stone at the edge. Mira has not yet invited him to take his turn."
        "Mira moved her blue stone into the ring."
        :after #("choose-ring")
        :reveal #(#(blue ring))
        :pattern "finish the blue move with ?thing")

      (Beat "ring-red" "ring-red" lew.id
        "Mira looks at the arc and says, ‘Your turn now, Lew.’ He picks up the red stone and places it on the chalk arc, clear of her blue one. ‘I nearly moved before you said that,’ he says. Mira grins. ‘Nearly is different.’ Selma watches the two stones from the side, with the ring still bright around the blue."
        "Mira invited Lew, and he moved red to the arc."
        :after #("ring-blue")
        :reveal #(#(red arc))
        :pattern "play toward the arc with ?thing")

      (Beat "ring-end" "ring-end" mira.id
        "Mira crouches beside the ring and checks the space between the stones. ‘I can see both moves now,’ she says. Lew holds his bag by its handles and leans over to see the arc. Selma smiles at the little blue stone inside its chalk circle. Mira asks Lew where he wants to aim next; he asks her for a moment to think."
        "Mira finished at the ring and Lew played toward the arc."
        :after #("ring-red")
        :pattern "admire the ring with ?thing")

      (Beat "choose-tray" "choose-tray" mira.id
        "Mira looks at the blue stone, then at the little tray. ‘I don't want to finish that move now. I'd rather set it aside and start a fresh round later.’ Lew starts to bend, but stops himself. ‘I'll wait,’ he says. Mira nods. She has chosen the tray; the blue stone is still at the chalk edge."
        "Mira chose to set blue aside and start fresh later."
        :after #("invite-choice")
        :group "mira-choice"
        :pattern "propose the tray to ?thing")

      (Beat "tray-blue" "tray-blue" mira.id
        "Mira lifts the blue stone from the chalk edge and places it on the small tray. It rolls a little and settles against the rim. ‘That's my turn finished,’ she says. ‘I'm not putting it in the ring this time.’ Lew looks at the open ring but does not move his red stone. Mira has not invited him yet."
        "Mira moved her blue stone onto the tray."
        :after #("choose-tray")
        :reveal #(#(blue tray))
        :pattern "set aside the blue stone with ?thing")

      (Beat "tray-red" "tray-red" lew.id
        "Mira gestures toward the empty ring. ‘You can have your turn, Lew.’ He moves the red stone from the edge into the ring and leaves it there. This time the scrape comes after her invitation. ‘I'll leave mine out too after this,’ he says, looking toward the tray. Mira shakes it gently by the rim; her blue stone stays inside."
        "Mira invited Lew, and he moved red into the ring."
        :after #("tray-blue")
        :reveal #(#(red ring))
        :pattern "play toward the ring with ?thing")

      (Beat "tray-end" "tray-end" mira.id
        "Mira leaves the tray beside the chalk, with blue against its rim. The red stone sits alone in the ring. ‘A fresh round can wait until after the shop,’ she says. Lew shifts his bag higher against his side and asks if she wants to draw a new line then. ‘Maybe a bigger one,’ Mira says, spreading her hands wide."
        "Mira set blue aside and Lew played into the ring."
        :after #("tray-red")
        :pattern "admire the tray with ?thing")

      (Beat "bag-story" "bag-story" lew.id
        "‘It's my shop bag,’ Lew says. ‘I like the firm handles. The cloth is light, so I can fold it when I don't need it.’ He shows you how he curls his fingers to hold a handle. ‘I brought it from home myself today.’ He gives a quick smile. ‘I didn't mean to bring it into the game quite like that.’"
        "Lew described his own cloth bag."
        :after #("hear-fall")
        :pattern "ask ?thing about his bag")

      (Beat "fall-witness" "fall-witness" selma.id
        "Selma remembers the instant before the thump. ‘Mira had the blue stone in her hand. Lew turned, and the bag slipped. I heard a click, but I couldn't see what made it.’ She cups one hand beside the other to show the angle she saw. ‘I didn't see the blue stone land. I don't want to say I did.’"
        "Selma separated what she saw from what she did not see."
        :after #("hear-game")
        :pattern "ask ?thing what she saw")

      (Beat "promise-detail" "promise-detail" mira.id
        "‘We made the promise because stopping in the middle feels odd,’ Mira says. ‘If someone else moves first, I can't tell whether I still get my turn.’ She draws a little line in the air, then stops short of the chalk. ‘I don't have to make the same choice every time. I just want the chance to choose.’"
        "Mira explained why the promise mattered to her."
        :after #("recall-promise")
        :pattern "ask ?thing why the promise matters")

      (Beat "game-detail" "game-detail" selma.id
        "Selma points out the broad space between the chalk edge and the ring. ‘I like that they left room for a stone to land without covering a line,’ she says. ‘The arc was Lew's idea. Mira drew the ring.’ She smiles at her own hands. ‘My circles tend to look like an egg, so I was glad to watch.’"
        "Selma described the chalk marks and who drew them."
        :after #("trace-game")
        :pattern "ask ?thing about the chalk")
     )
    :rooms [street.id home.id]
    :closed [home.id]
    :cast {lew.id street.id mira.id street.id selma.id street.id}
    :props {bag.id game
            game street.id edge street.id ring street.id arc street.id tray street.id
            blue bag.id red edge}
    :local {game (Entity "feature" "chalk game" #("game") "Chalk lines mark a game on the paving.")
            edge (Entity "feature" "chalk edge" #("edge") "A chalk edge beside the ring.")
            ring (Entity "feature" "chalk ring" #("ring") "A broad chalk ring on the paving.")
            arc (Entity "feature" "chalk arc" #("arc") "A short chalk arc beyond the ring.")
            tray (Entity "feature" "small tray" #("tray") "A small tray with a low rim beside the game.")
            blue (Entity "feature" "blue stone" #("blue") "Mira's small blue game stone.")
            red (Entity "feature" "red stone" #("red") "Lew's small red game stone.")}
    :fixtures [bag.id game edge ring arc tray blue red]
    :open-holders {game "on" edge "on" ring "on" arc "on" tray "on"}
    :aliases {lew.id #("lew") mira.id #("mira") selma.id #("selma")
              bag.id #("cloth bag" "bag")}
    :answers {"where is lews bag" bag-place
              "where is the blue stone" blue-place
              "where is the red stone" red-place
              "whose turn is it" turn-state
              "what has mira chosen" choice-state
              "what did selma remember" promise-state}
    :village v))

(setv common
  #("ask lew about the fall"
    "hear the game from mira"
    "trace the chalk with chalk game"
    "where is the red stone"
    "try the red stone with lew"
    "where is the red stone"
    "question the move with mira"
    "recall the promise with selma"
    "compare the turns with lew"
    "where is the blue stone"
    "where is lews bag"
    "find the blue stone with lew"
    "where is the blue stone"
    "where is lews bag"
    "where is the red stone"
    "restore the red stone with lew"
    "where is the red stone"
    "invite mira to choose"))

(setv walkthroughs
  {"ring-end"
    (+ common #("propose the ring to mira"
                "where is the blue stone"
                "finish the blue move with mira"
                "where is the blue stone"
                "where is the red stone"
                "play toward the arc with lew"
                "where is the red stone"
                "admire the ring with mira"))
   "tray-end"
    (+ common #("propose the tray to mira"
                "where is the blue stone"
                "set aside the blue stone with mira"
                "where is the blue stone"
                "where is the red stone"
                "play toward the ring with lew"
                "where is the red stone"
                "admire the tray with mira"))})

(setv optional-walkthroughs
  {"ring-end"
    (+ common #("ask lew about his bag"
                "ask selma what she saw"
                "ask mira why the promise matters"
                "ask selma about the chalk"
                "what did selma remember"
                "propose the ring to mira"
                "what has mira chosen"
                "where is the blue stone"
                "finish the blue move with mira"
                "where is the blue stone"
                "whose turn is it"
                "where is the red stone"
                "play toward the arc with lew"
                "where is the red stone"
                "whose turn is it"
                "admire the ring with mira"))
   "tray-end"
    (+ common #("ask lew about his bag"
                "ask selma what she saw"
                "ask mira why the promise matters"
                "ask selma about the chalk"
                "what did selma remember"
                "propose the tray to mira"
                "what has mira chosen"
                "where is the blue stone"
                "set aside the blue stone with mira"
                "where is the blue stone"
                "whose turn is it"
                "where is the red stone"
                "play toward the ring with lew"
                "where is the red stone"
                "whose turn is it"
                "admire the tray with mira"))})
