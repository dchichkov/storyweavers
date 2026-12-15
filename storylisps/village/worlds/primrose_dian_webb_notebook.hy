"Zo makes a game on Violet Row, and Dian's notebook changes hands."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      notebook (v.fact "dian-webb-notebook")
      dian (v.fact "dian-webb")
      zo (v.fact "zo-webb")
      ella (v.fact "ella-webb")
      home (v.fact "primrose-25-violet-row")
      street (v.fact "violet-row"))

(assert (= (notebook.one "owner") dian.id))
(assert (and (notebook.allowed? "lend" dian.id)
             (= (notebook.attribute "base") "paper")))
(assert (= (get zo.fields "pronouns") "they"))
(assert (and (= (get dian.fields "pronouns") "she")
             (= (get ella.fields "pronouns") "she")))
(assert (and (= (get home.fields "access") "family")
             (= (street.attribute "access") "open")
             (= (home.one "street") street.id)))

(setv entry-room street.id
      anchor-facts #("dian-webb-notebook" "dian-webb" "zo-webb"
                     "ella-webb" "primrose-25-violet-row" "violet-row")
      card "zo-stone-game-card"
      tray "zo-stone-game-tray"
      square "zo-stone-game-square"
      stone "zo-stone-game-stone"
      weight "zo-stone-game-weight")

(defn notebook-place [w]
  (at-item w notebook.id))

(defn stone-place [w]
  (at-item w stone))

(defn weight-place [w]
  (at-item w weight))

(defn first-try [w]
  (cond
    (in "rescue-stone" w.story)
      "Zo's first push sent the stone off the card. You returned it to the tray."
    (in "miss-ring" w.story)
      "Zo's first push sent the stone off the card and onto the blue square."
    (in "try-ring" w.story)
      "Zo has set the stone on the card for a first push."
    True
      "Zo has not yet tried a push on the card."))

(defn zo-plan [w]
  (cond
    (in "choose-own-record" w.story)
      "Zo chose to hold the notebook and make their own record."
    (in "choose-spoken-record" w.story)
      "Zo chose to tell Ella the record while they play."
    (in "offer-record" w.story)
      "Zo is deciding whether to make the record or tell it to Ella."
    True
      "Zo wants to play the stone game without someone moving the stone for them."))

(defn lending-plan [w]
  (cond
    (in "lend-to-zo" w.story)
      "Dian lent her notebook to Zo."
    (in "lend-to-ella" w.story)
      "Dian lent her notebook to Ella."
    (in "choose-own-record" w.story)
      "Dian agreed to lend the notebook; Zo chose to hold it, but the handover has not happened."
    (in "choose-spoken-record" w.story)
      "Dian agreed to lend the notebook; Zo chose Ella to hold it, but the handover has not happened."
    (in "offer-record" w.story)
      "Dian is willing to lend the notebook to Zo or Ella for the game."
    True
      "Dian has not yet offered to lend her notebook for the game."))

(setv story-type
  (connected-story
    "Zo and the Stone That Wouldn't Stop"
    street.id
    "A red card flips up on Violet Row, and a smooth stone rolls across its ink ring. Zo catches the card before it can blow away. ‘That's my game!’ they say. Ella has a tray of stones beside her, and Dian holds her small red notebook. Zo wants a turn at the game without anyone guiding their hand."
    "Help Zo test the game, then let them decide who will hold Dian's notebook."
    {"lend-to-zo" #("zo-holds-notebook"
                    "Zo holds the notebook, with the game stone waiting on the tray.")
     "lend-to-ella" #("ella-holds-notebook"
                      "Ella holds the notebook, with the game stone on the blue square.")}
    #(
      (Beat "steady-card" "steady-card" card
        "You choose the flat stone from Ella's tray and set it on the corner of the card. The card settles against the paving, its ink ring clear in the soft light. Zo lets go and tests the free edge with one finger. ‘Good. I need the middle clear,’ they say. Ella moves her hand back and gives them room."
        "The flat stone holds the card's corner."
        :reveal #(#(weight card))
        :pattern "steady the card with ?thing")

      (Beat "hear-game" "hear-game" zo.id
        "Zo points at the ring, then at the smooth stone on the tray. ‘I push it from the edge. If it stops inside the ring, I get a point. I want to find out if I can do it myself.’ Ella's hand starts toward the stone. Zo catches her eye, and she lifts her hand away. ‘I'll watch,’ she says."
        "Zo explained the game and asked to make the push."
        :after #("steady-card")
        :pattern "hear the game from ?thing")

      (Beat "try-ring" "try-ring" zo.id
        "Zo picks the smooth stone off the tray and sets it at the free edge of the card. They crouch, with their left hand near the stone and their other hand on a knee. ‘Don't tell me how hard yet,’ they say. Dian keeps her notebook closed and watches the stone from beside Ella. The flat weight stays on the corner."
        "Zo set the game stone at the edge of the card."
        :after #("hear-game")
        :reveal #(#(stone card))
        :pattern "invite ?thing to set the stone")

      (Beat "miss-ring" "miss-ring" zo.id
        "Zo gives the stone a quick push. It darts across the ring, slips off the card and lands on the blue square of cloth with a soft tap. ‘Oh. I thought it would stop sooner.’ Ella laughs, then stops when Zo frowns. ‘Not at you,’ she says. ‘I liked that little jump.’ Zo looks down at the stone."
        "Zo's first push sent the stone onto the blue square."
        :after #("try-ring")
        :reveal #(#(stone square))
        :pattern "watch ?thing make the first push")

      (Beat "rescue-stone" "rescue-stone" square
        "You lift the smooth stone from the blue cloth and return it to the tray. Zo watches your hand and nods. ‘Thanks. I can set it up again.’ Ella smooths a fold in the cloth without touching the card. Dian says the stone went farther than any of them expected. The ring is clear for another try."
        "You returned the stone from the square to the tray."
        :after #("miss-ring")
        :reveal #(#(stone tray))
        :pattern "recover the stone from ?thing")

      (Beat "offer-record" "offer-record" dian.id
        "Dian turns her small red notebook in her hand. ‘I brought this out with me. Would a record make the game more fun?’ Zo wants to remember the tries. Dian says she owns the notebook and is willing to lend it to Zo, or to Ella if Zo would rather speak the record. She keeps it in her hand while Zo thinks."
        "Dian offered to lend her notebook for the game."
        :after #("rescue-stone")
        :pattern "ask ?thing about keeping a record")

      (Beat "test-again" "test-again" zo.id
        "Zo takes the stone from the tray and puts it back at the edge. This time they give it a little push. It stops with one side just inside the ink ring. ‘I did that one,’ they say, with a smile. Ella bends for a closer look but doesn't move it. Dian asks Zo what they want to count; the notebook is still closed."
        "Zo tried a softer push and left the stone at the ring."
        :after #("offer-record")
        :reveal #(#(stone card))
        :pattern "invite ?thing to try a lighter push")

      (Beat "settle-count" "settle-count" zo.id
        "Zo studies the stone from each side. ‘Only a bit is inside. I'll call that a near one, not a point.’ Ella says she would have counted it, but this is Zo's game. Dian asks whether Zo wants to make the record or tell Ella what to record. Zo rubs a thumb along the tray's edge and takes a moment to decide."
        "Zo named the second try a near one."
        :after #("test-again")
        :pattern "settle the count with ?thing")

      (Beat "choose-own-record" "choose-own-record" zo.id
        "‘I'd like to hold the notebook,’ Zo says. ‘I can play and make the record too.’ Dian smiles. ‘All right. I'll lend it to you for the game.’ Ella asks where the stone should wait while Zo has the book. Zo points to the tray. Nothing moves yet; Dian still has the notebook and the stone remains at the ring."
        "Zo chose to make their own record."
        :after #("settle-count") :group "record-choice"
        :pattern "choose the notebook with ?thing")

      (Beat "park-on-tray" "park-on-tray" zo.id
        "Zo lifts the smooth stone from the ring and puts it on the tray beside the card. It gives a small click. ‘There. It won't roll while I have the notebook.’ The flat stone still holds the card's corner. Ella offers to hold the tray steady, and Zo says yes; they have already put the game stone where they want it."
        "Zo moved the game stone from the card to the tray."
        :after #("choose-own-record")
        :reveal #(#(stone tray))
        :pattern "park the game stone with ?thing")

      (Beat "own-page" "own-page" dian.id
        "Dian opens her notebook in her hands and shows Zo a clear page. ‘You can use this one,’ she says. Zo points to the top. ‘I'll put the near one there, and leave room for the next try.’ Ella holds the tray as agreed. Dian closes the notebook again, with her finger at the page, ready to pass it across."
        "Dian showed Zo a page for their record."
        :after #("park-on-tray")
        :pattern "find a clear page with ?thing")

      (Beat "lend-to-zo" "lend-to-zo" dian.id
        "Dian passes the notebook into Zo's waiting hands. Zo takes it carefully, finds the page and holds it against a knee. ‘The first one went right off,’ they say, ‘and the next one nearly stayed.’ Ella lets go of the tray when Zo says it is steady. The smooth stone waits on the tray for Zo's next push."
        "Dian lent her notebook to Zo."
        :after #("own-page")
        :reveal #(#(notebook.id zo.id))
        :pattern "pass the notebook to zo with ?thing")

      (Beat "choose-spoken-record" "choose-spoken-record" zo.id
        "‘I want to keep playing,’ Zo says. ‘Ella, will you hold the notebook? I'll tell you what to put in it.’ Ella gives a warm nod. Dian agrees to lend her the book. Zo points at the blue square for the next start, but leaves the stone at the ring for now. Dian still holds the closed notebook."
        "Zo chose to tell Ella the record."
        :after #("settle-count") :group "record-choice"
        :pattern "choose a spoken record with ?thing")

      (Beat "set-on-square" "set-on-square" zo.id
        "Zo lifts the smooth stone from the card and sets it in the middle of the blue cloth. ‘This can be the next start,’ they say. The cloth is a little farther from the ring than the edge of the card. Ella watches Zo measure the gap with their eyes. The card stays down under its flat stone."
        "Zo moved the game stone from the ring to the blue square."
        :after #("choose-spoken-record")
        :reveal #(#(stone square))
        :pattern "set the next start with ?thing")

      (Beat "hear-record" "hear-record" ella.id
        "Ella holds out an empty hand for the notebook, then waits. Zo says, ‘First try off the card; second try near the ring.’ Ella repeats the words softly. ‘Like that?’ Zo changes ‘near the ring’ to ‘a bit inside,’ and Ella says it back again. Dian opens the notebook at a clear page, but keeps it until Ella is ready."
        "Ella heard and repeated Zo's chosen words."
        :after #("set-on-square")
        :pattern "hear the record with ?thing")

      (Beat "lend-to-ella" "lend-to-ella" dian.id
        "Dian gives the open notebook to Ella, who takes it in both hands. Zo crouches beside the blue square, ready for the next push. ‘A bit inside,’ Ella says once more, and Zo nods. The stone stays on the cloth while they talk. Dian steps back from the card so Zo can see the gap to the ring."
        "Dian lent her notebook to Ella."
        :after #("hear-record")
        :reveal #(#(notebook.id ella.id))
        :pattern "pass the notebook to ella with ?thing")

      (Beat "ask-about-ring" "ask-about-ring" zo.id
        "Zo traces the air above the ink ring, keeping their finger off the card. ‘It's not a road. The stone doesn't have to follow the line; it has to stop inside it.’ They show you the small gap between the ring and the weighted corner. ‘I made it big enough to see, but not so big every push wins.’"
        "Zo explained how the ring works."
        :after #("hear-game")
        :pattern "ask ?thing about the ink ring")

      (Beat "ask-about-first-push" "ask-about-first-push" zo.id
        "‘I used too much of my hand,’ Zo says, remembering the first push. They hold up a finger and give the air a tiny tap. ‘I thought the card would slow the stone more than it did.’ Ella says she saw the stone leave the card, too. Zo grins at the thought of that quick little jump."
        "Zo described what they learned from the first push."
        :after #("miss-ring")
        :pattern "ask ?thing about the first push")

      (Beat "ask-ella-to-watch" "ask-ella-to-watch" ella.id
        "Ella folds her arms and makes a great show of keeping both hands still. ‘I like helping,’ she says, ‘and sometimes my hands go ahead of me.’ Zo laughs. Ella asks what kind of help Zo wants, and listens to the answer: watch the game, and ask before moving a stone. ‘I can do that,’ she says."
        "Ella agreed to ask before moving a game stone."
        :after #("hear-game")
        :pattern "ask ?thing how she can help")

      (Beat "ask-about-book" "ask-about-book" dian.id
        "‘It's a small paper book,’ Dian says. ‘I use it to keep things I want to remember.’ The plain red cover has a soft, dull look in the daylight. ‘I'm happy to lend it for this game. Whoever holds it can use the page I choose.’ Zo asks if a near one is worth remembering. ‘If you want it there,’ Dian says."
        "Dian described her notebook and its use."
        :after #("offer-record")
        :pattern "ask ?thing about the red book")

      (Beat "ask-about-count" "ask-about-count" zo.id
        "‘A near one isn't the same as a point,’ Zo says. ‘But I still want to remember it. Next time I can see whether I got closer.’ Ella says she likes the name near one. Zo tries it aloud without a smile, then laughs. ‘It sounds like a prize for a stone with one foot in.’"
        "Zo explained why the near try matters."
        :after #("settle-count")
        :pattern "ask ?thing about a near one")
      )
    :rooms [street.id home.id]
    :closed [home.id]
    :cast {dian.id street.id zo.id street.id ella.id street.id}
    :props {notebook.id dian.id
            card street.id
            tray street.id
            square street.id
            stone tray
            weight tray}
    :local {
      card (Entity "feature" "the game card" #("card" "game card")
             "A red card with an ink ring and a clear edge for the game.")
      tray (Entity "feature" "the stone tray" #("tray" "stone tray")
             "A small tray beside the game card.")
      square (Entity "feature" "the blue square" #("square" "blue square" "cloth")
               "A square of blue cloth on the paving beside the card.")
      stone (Entity "feature" "the smooth stone" #("stone" "smooth stone" "game stone")
              "A smooth little stone for Zo's game.")
      weight (Entity "feature" "the flat stone" #("weight" "flat stone")
               "A flat stone, large enough to hold a corner of the card.")}
    :fixtures [notebook.id card tray square stone weight]
    :open-holders {card "on" tray "on" square "on"}
    :aliases {dian.id #("dian") zo.id #("zo") ella.id #("ella")
              notebook.id #("notebook" "red notebook")}
    :answers {"where is dians notebook" notebook-place
              "where is the game stone" stone-place
              "where is the flat stone" weight-place
              "what happened on the first try" first-try
              "what does zo want" zo-plan
              "what did dian agree" lending-plan}
    :village v))

(setv common
  #("steady the card with card"
    "hear the game from zo"
    "invite zo to set the stone"
    "watch zo make the first push"
    "recover the stone from square"
    "ask dian about keeping a record"
    "invite zo to try a lighter push"
    "settle the count with zo"))

(setv own-route
  #("choose the notebook with zo"
    "park the game stone with zo"
    "find a clear page with dian"
    "pass the notebook to zo with dian"))

(setv spoken-route
  #("choose a spoken record with zo"
    "set the next start with zo"
    "hear the record with ella"
    "pass the notebook to ella with dian"))

(setv walkthroughs
  {"lend-to-zo" (+ common own-route)
   "lend-to-ella" (+ common spoken-route)})

(setv optional-walkthroughs
  {"lend-to-zo"
    (+ common
       #("ask zo about the ink ring"
         "ask zo about the first push"
         "ask ella how she can help"
         "ask dian about the red book"
         "ask zo about a near one"
         "where is the game stone"
         "what did dian agree")
       own-route)
   "lend-to-ella"
    (+ common
       #("ask zo about the ink ring"
         "ask zo about the first push"
         "ask ella how she can help"
         "ask dian about the red book"
         "ask zo about a near one"
         "where is the flat stone"
         "what does zo want")
       spoken-route)})
