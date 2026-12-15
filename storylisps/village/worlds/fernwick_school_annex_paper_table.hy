"Two Turns for One Pencil."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      paper (v.fact "fernwick-school-annex-paper-table")
      road (v.fact "fern-road")
      annex (v.fact "fernwick-school-annex")
      yard (v.fact "fernwick-school-annex-stone-yard")
      hal (v.fact "hal-amin")
      ivy (v.fact "ivy-amin")
      mara (v.fact "mara-gill")
      card "paper-turn-card"
      board "paper-turn-board"
      tray "paper-turn-tray"
      pencil "paper-turn-pencil"
      leaf "paper-turn-leaf"
      wedge "paper-turn-wedge")

(assert (and (= (get paper.fields "use") "mark")
             (= (get paper.fields "access") "staff")
             (= (paper.one "building") annex.id)))
(assert (and (= (get annex.fields "access") "staff")
             (in mara.id (annex.targets "workers"))
             (annex.allowed? "manage" hal.id)))
(assert (and (= (get yard.fields "access") "public")
             (= (get yard.fields "setting") "outside")
             (= (yard.one "street") road.id)))
(assert (and (= (road.attribute "access") "open")
             (in "cress-lane" (road.targets "joins"))))
(assert (and (= (get hal.fields "pronouns") "he")
             (= (get ivy.fields "pronouns") "she")
             (= (get mara.fields "pronouns") "she")
             (< (get ivy.fields "age") (get hal.fields "age"))))

(setv entry-room road.id
      anchor-facts #("fernwick-school-annex-paper-table"
                     "fern-road"
                     "fernwick-school-annex"
                     "fernwick-school-annex-stone-yard"
                     "hal-amin"
                     "ivy-amin"
                     "mara-gill"))

(defn pencil-place [w]
  (at-item w pencil))

(defn card-place [w]
  (at-item w card))

(defn leaf-place [w]
  (at-item w leaf))

(defn card-face [w]
  (cond
    (in "turn-card" w.story)
      "Hal turned the card. Its front is up; the arrow can be read from that side."
    (in "correct-hal" w.story)
      "Ivy noticed that Hal was reading the arrow through the back. The card has not been turned yet."
    (in "read-arrow" w.story)
      "Hal has pointed from the back of the card. He has not yet heard Ivy's correction."
    (in "catch-card" w.story)
      "The card is on the board, back up. Hal has not read the arrow yet."
    True
      "The card has fallen onto the road. Nobody has set it on the board yet."))

(defn turn-plan [w]
  (cond
    (in "ivy-second" w.story)
      "Hal had the pencil first and Ivy had it second."
    (in "hal-second" w.story)
      "Ivy had the pencil first and Hal had it second."
    (in "return-hal" w.story)
      "Hal has had his turn. The pencil is back with you, ready for Ivy."
    (in "return-ivy" w.story)
      "Ivy has had her turn. The pencil is back with you, ready for Hal."
    (in "hal-first" w.story)
      "Hal has the pencil for the first turn; Ivy's turn is still to come."
    (in "ivy-first" w.story)
      "Ivy has the pencil for the first turn; Hal's turn is still to come."
    (in "choose-hal" w.story)
      "You chose Hal first, but have not handed him the pencil."
    (in "choose-ivy" w.story)
      "You chose Ivy first, but have not handed her the pencil."
    (in "promise-turns" w.story)
      "You promised both a turn. You have not chosen who goes first."
    True
      "You have not yet promised to bring the pencil to both of them."))

(defn arrow-state [w]
  (cond
    (or (in "hal-first" w.story) (in "hal-second" w.story))
      "Hal has marked the word on the front of the card."
    (in "turn-card" w.story)
      "The front is up, but Hal has not marked the word yet."
    (in "correct-hal" w.story)
      "Ivy has caught Hal's mistake; the card still needs turning."
    (in "read-arrow" w.story)
      "Hal pointed from the back of the card. His answer needs another look."
    True
      "Hal has not yet tried to read the arrow."))

(defn rubbing-state [w]
  (cond
    (or (in "ivy-first" w.story) (in "ivy-second" w.story))
      "Ivy has made her leaf rubbing on her own small sheet."
    True
      "Ivy has not made her leaf rubbing yet."))

(setv story-type
  (connected-story
    "Ivy Turns the Arrow"
    road.id
    "A card sails out of Hal's hand and lands on Fern Road, back up. He lunges after it; Ivy cries, ‘The arrow!’ Mara catches the edge with her boot before it can slide farther. Beside them is a small board Mara brought out from the annex. Hal wants to mark his card for Cress Lane. Ivy wants to make a leaf rubbing. They need the same pencil."
    "Catch the card, hear Ivy out, and keep a promise to bring the pencil to both Hal and Ivy."
    {"board-end" #("pencil-on-board"
                    "The pencil rests on the board beside the card and Ivy's leaf.")
     "mara-end" #("pencil-with-mara"
                   "Mara has the pencil, and the card rests in the tray.")}
    #(
      (Beat "catch-card" "catch-card" mara.id
        "Mara lifts her boot just enough for you to catch the card. You lay it on the board, with the same side facing up as when it fell. A pale arrow shows through the paper. ‘Good catch,’ Mara says, bright and quick. Hal reaches for the card, then stops. Ivy keeps her hand near the edge, ready if it slips again."
        "The visitor caught the card and set it on the board."
        :reveal #(#(card board))
        :pattern "catch the card with ?thing")

      (Beat "read-arrow" "read-arrow" hal.id
        "Hal bends over the board. ‘That way for Cress Lane,’ he says, pointing along the road. Ivy takes a little step in the direction of his hand. Hal's voice is soft, but he sounds sure. The arrow is only a pale shape through the paper; the letters beside it are pale too. Ivy comes back to the board and peers at them."
        "Hal pointed from an arrow showing through the back of the card."
        :after #("catch-card")
        :pattern "read the arrow with ?thing")

      (Beat "correct-hal" "correct-hal" ivy.id
        "‘It's the back!’ Ivy says. She points to the pale letters. ‘They go the wrong way.’ Hal leans down again and traces a letter in the air. He had read the arrow through the paper, so his pointing was reversed. ‘You are right,’ he says. Ivy grins. ‘I was going that way because you said so. I came back to see.’"
        "Ivy corrected Hal's reading of the back of the card."
        :after #("read-arrow")
        :pattern "hear the correction from ?thing")

      (Beat "turn-card" "turn-card" hal.id
        "You hold one corner while Hal turns the card over on the board. Now the dark arrow and the letters face up. He follows the arrow with a finger, then looks toward the junction. ‘That is the side I meant to read,’ he says. The card stays on the board; he has not added the word he wants to put beside the arrow."
        "Hal turned the card front up with the visitor's help."
        :after #("correct-hal")
        :pattern "turn the card with ?thing")

      (Beat "borrow-pencil" "borrow-pencil" mara.id
        "Mara brings a short pencil from her pocket. ‘There is one good point left,’ she says. Hal wants it to write LANE beside the arrow. Ivy wants it for a rubbing of a leaf she found earlier. Mara puts the pencil in your hand. ‘Can you see that each of them gets a turn? I'd like it back when they are done.’"
        "Mara lent the visitor the pencil for both turns."
        :after #("turn-card")
        :reveal #(#(pencil "pack"))
        :pattern "borrow the pencil from ?thing")

      (Beat "promise-turns" "promise-turns" ivy.id
        "Ivy holds up two fingers. ‘One for me, one for Hal. Not both for Hal.’ Hal laughs, then waits for your answer. You promise to bring the pencil to each of them before returning it to Mara. Ivy lowers one finger and then the other, as if testing the order. Neither person has the pencil yet. You can decide whose turn comes first."
        "The visitor promised that both Ivy and Hal would get the pencil."
        :after #("borrow-pencil")
        :pattern "promise both turns to ?thing")

      (Beat "choose-hal" "choose-hal" hal.id
        "You tell Hal he can have the first turn. He nods and leaves a space beside the arrow for the word. Ivy watches his finger and keeps her two hands away from the card. ‘Mine after,’ she says. You agree. Hal has not taken the pencil; it is still yours to hand over, and Ivy's leaf has not been used."
        "The visitor chose Hal first without moving the pencil."
        :after #("promise-turns") :group "turn-order"
        :pattern "offer the first turn to ?thing")

      (Beat "hal-first" "hal-first" hal.id
        "You hand Hal the pencil. He bends close and writes LANE beside the arrow on the front of the card, making each letter slowly. ‘I nearly marked the other side,’ he says. Ivy reads the first letter aloud before he finishes the last. Hal lifts the pencil, pleased with the space he left. He keeps it in his hand for the moment."
        "Hal received the pencil first and marked his card."
        :after #("choose-hal") :carry #(pencil)
        :reveal #(#(pencil hal.id))
        :pattern "lend the pencil to ?thing for the word")

      (Beat "return-hal" "return-hal" hal.id
        "You ask for the pencil back for Ivy. Hal passes it into your hand without turning the card over again. The dark letters remain visible beside the arrow. ‘There is still a point,’ he says, looking at the pencil before he lets go. Ivy brings her hands together with a small clap. She has been waiting for the other part of your promise."
        "Hal returned the pencil to the visitor for Ivy."
        :after #("hal-first")
        :reveal #(#(pencil "pack"))
        :pattern "collect the pencil from ?thing after the word")

      (Beat "ivy-second" "ivy-second" ivy.id
        "You pass the pencil to Ivy. She puts her leaf under a small sheet on the board and rubs the side of the pencil across it. A stem and a row of fine lines appear. ‘There's the little one!’ she says, pointing to a line Hal had not noticed. She lifts her sheet and leaves the leaf on the board. She still holds the pencil."
        "Ivy received the pencil second and made her leaf rubbing."
        :after #("return-hal") :carry #(pencil)
        :reveal #(#(pencil ivy.id) #(leaf board))
        :pattern "lend the pencil to ?thing for the rubbing")

      (Beat "board-end" "board-end" mara.id
        "Ivy gives the pencil to Mara, who lays it on the board beside the card and leaf. Hal reads the new word with the arrow, this time from the front. Ivy holds up her rubbing so the lines catch the light. ‘You did bring it to me,’ she tells you. Mara smiles at the pencil. ‘I'll take that in when we go.’"
        "Both turns are complete; Mara set the pencil on the board."
        :after #("ivy-second")
        :reveal #(#(pencil board))
        :pattern "finish the board turn with ?thing")

      (Beat "choose-ivy" "choose-ivy" ivy.id
        "You tell Ivy she can have the first turn. She gives Hal a quick look. ‘Then yours,’ she says, and he nods. He will wait to add his word until she has finished. The pencil is still in your hand; the choice has not put it in hers. Ivy makes room beside the card for the leaf she wants to rub."
        "The visitor chose Ivy first without moving the pencil."
        :after #("promise-turns") :group "turn-order"
        :pattern "offer the first rubbing to ?thing")

      (Beat "ivy-first" "ivy-first" ivy.id
        "You hand Ivy the pencil. She puts her leaf under a small sheet on the board and rubs across it with the side of the point. Green from the leaf shows at the edge, and dark lines appear on the paper. ‘A little tree,’ she says. Hal leans in to see. Ivy lifts the sheet, leaves the leaf on the board, and holds on to the pencil."
        "Ivy received the pencil first and made her leaf rubbing."
        :after #("choose-ivy") :carry #(pencil)
        :reveal #(#(pencil ivy.id) #(leaf board))
        :pattern "give the first pencil turn to ?thing")

      (Beat "return-ivy" "return-ivy" ivy.id
        "You ask Ivy for the pencil so Hal can have his turn. She studies the point, then places it in your hand. ‘Don't rub his arrow out,’ she says. Hal promises to write beside it, not over it. Ivy holds her rubbing up to compare the lines with the leaf on the board. The pencil has come back to you, ready for Hal."
        "Ivy returned the pencil to the visitor for Hal."
        :after #("ivy-first")
        :reveal #(#(pencil "pack"))
        :pattern "collect the pencil from ?thing after the rubbing")

      (Beat "hal-second" "hal-second" hal.id
        "You pass Hal the pencil. He writes LANE beside the arrow, taking care not to press on the leaf. Ivy sounds out the first letter while he forms the rest. ‘Your turn took less time than I thought,’ he tells her. ‘Mine took just enough,’ she answers. Hal lifts the pencil from the card and keeps it in his hand."
        "Hal received the pencil second and marked his card."
        :after #("return-ivy") :carry #(pencil)
        :reveal #(#(pencil hal.id))
        :pattern "give the last pencil turn to ?thing")

      (Beat "mara-end" "mara-end" mara.id
        "Hal passes the pencil to Mara. She slips it into her pocket, then lifts the marked card from the board and lays it in the little tray. Ivy keeps her rubbing raised while Hal reads the word aloud. ‘You waited for me,’ he tells her. She points at the leaf lines. ‘And you saw my tree.’ The leaf remains on the board."
        "Both turns are complete; Mara has the pencil and moved the card to the tray."
        :after #("hal-second")
        :reveal #(#(pencil mara.id) #(card tray))
        :pattern "finish the tray turn with ?thing")

      (Beat "brace-board" "brace-board" mara.id
        "The board rocks when you press one corner. Mara finds a small wooden wedge in her pocket and gives it to you. You set it on the board near the loose edge, where it can keep the card from sliding. ‘There,’ she says. ‘That is what I was looking for.’ The wedge stays visible on the board, ready for the next gust."
        "The visitor placed Mara's wedge on the board."
        :after #("catch-card")
        :reveal #(#(wedge board))
        :pattern "brace the corner with ?thing")

      (Beat "ask-table" "ask-table" mara.id
        "Mara points back toward the annex. ‘The Paper Table is where we mark things inside,’ she says. ‘It's a staff place, so I brought this board out instead.’ She runs a hand over the board's edge. ‘It is not as wide, but we can all see it from here.’ The public road is quiet enough for their voices to carry."
        "Mara explained why she brought a board outside."
        :after #("catch-card")
        :pattern "ask ?thing about the paper table")

      (Beat "ask-lane" "ask-lane" hal.id
        "Hal points toward the junction without making another claim about which way the card faces. ‘Fern Road joins Cress Lane,’ he says. ‘The word helps me tell this card from the others I use.’ He has a soft voice, so you move a little closer to hear. Ivy supplies the first sound of LANE, then waits to hear the rest from him."
        "Hal explained the word he wants beside the arrow."
        :after #("correct-hal")
        :pattern "ask ?thing about the lane")

      (Beat "ask-leaf" "ask-leaf" ivy.id
        "‘I found it earlier,’ Ivy says. She draws a shape in the air with her finger: a long stem, then little lines out to the sides. ‘I want the little ones to show, not just the big one.’ Hal tries the same shape in the air. Ivy watches him and adds another short line. ‘That one was hiding,’ she says."
        "Ivy described the leaf she found and the lines she wants to show."
        :after #("correct-hal")
        :pattern "ask ?thing about the leaf")

      (Beat "test-light" "test-light" hal.id
        "You hold a hand above one side of the card to make a little shade. Hal looks at the paper and then at your hand. ‘The light lets the shape show through,’ he says. He turns his own hand over to show you how a shape can seem to point the other way. Ivy copies him, then gives both hands a quick shake."
        "Hal showed how a shape can seem reversed through paper."
        :after #("correct-hal")
        :pattern "test the light with ?thing")
      )
    :rooms [road.id yard.id annex.id paper.id]
    :closed [annex.id paper.id]
    :cast {hal.id road.id ivy.id road.id mara.id road.id}
    :props {card road.id board road.id tray road.id
            pencil mara.id leaf ivy.id wedge mara.id}
    :local {
      card (Entity "feature" "the arrow card" #("card")
             "A paper card with an arrow and room for a word.")
      board (Entity "feature" "the small board" #("board")
              "A small board brought outside by Mara.")
      tray (Entity "feature" "the card tray" #("tray")
             "A little tray with room for the card.")
      pencil (Entity "item" "the short pencil" #("pencil")
               "A short pencil with a point at one end.")
      leaf (Entity "feature" "Ivy's leaf" #("leaf")
             "A leaf with a stem and fine lines.")
      wedge (Entity "feature" "the wooden wedge" #("wedge")
              "A small piece of wood with a sloping edge.")}
    :fixtures [card board tray leaf wedge]
    :open-holders {board "on" tray "in"}
    :aliases {hal.id #("hal") ivy.id #("ivy") mara.id #("mara")}
    :answers {"where is the pencil" pencil-place
              "where is the card" card-place
              "where is the leaf" leaf-place
              "which side of the card is up" card-face
              "whose turn is it" turn-plan
              "what happened to the arrow" arrow-state
              "what did ivy make" rubbing-state}
    :village v))

(setv common
  #("catch the card with mara"
    "where is the card"
    "read the arrow with hal"
    "hear the correction from ivy"
    "which side of the card is up"
    "turn the card with hal"
    "which side of the card is up"
    "where is the pencil"
    "borrow the pencil from mara"
    "where is the pencil"
    "promise both turns to ivy"))

(setv walkthroughs
  {"board-end"
    (+ common
       #("offer the first turn to hal"
         "whose turn is it"
         "where is the pencil"
         "lend the pencil to hal for the word"
         "where is the pencil"
         "collect the pencil from hal after the word"
         "where is the pencil"
         "lend the pencil to ivy for the rubbing"
         "where is the pencil"
         "finish the board turn with mara"
         "where is the pencil"))
   "mara-end"
    (+ common
       #("offer the first rubbing to ivy"
         "whose turn is it"
         "where is the pencil"
         "give the first pencil turn to ivy"
         "where is the pencil"
         "collect the pencil from ivy after the rubbing"
         "where is the pencil"
         "give the last pencil turn to hal"
         "where is the pencil"
         "finish the tray turn with mara"
         "where is the pencil"))})

(setv optional-walkthroughs
  {"board-end"
    (+ common
       #("brace the corner with mara"
         "ask mara about the paper table"
         "ask hal about the lane"
         "ask ivy about the leaf"
         "test the light with hal"
         "offer the first turn to hal"
         "lend the pencil to hal for the word"
         "collect the pencil from hal after the word"
         "lend the pencil to ivy for the rubbing"
         "finish the board turn with mara"))
   "mara-end"
    (+ common
       #("offer the first rubbing to ivy"
         "give the first pencil turn to ivy"
         "collect the pencil from ivy after the rubbing"
         "give the last pencil turn to hal"
         "brace the corner with mara"
         "ask mara about the paper table"
         "ask hal about the lane"
         "ask ivy about the leaf"
         "test the light with hal"
         "finish the tray turn with mara"))})
