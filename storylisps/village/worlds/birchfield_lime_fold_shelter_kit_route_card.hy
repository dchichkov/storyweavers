"Anwar and Naji find two ways to clear a view on Orchard Bank."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      card (v.fact "lime-fold-shelter-kit-route-card")
      shelter (v.fact "lime-fold-shelter")
      road (v.fact "orchard-bank")
      fold (v.fact "lime-fold")
      anwar (v.fact "anwar-hess")
      naji (v.fact "naji-hess"))

(assert (and (= (card.attribute "base") "card")
             (= (card.attribute "mark") "none")
             (= (card.one "owner") shelter.id)))
(assert (and (card.allowed? "shift" anwar.id)
             (card.allowed? "lend" anwar.id)))
(assert (and (= (shelter.one "street") road.id)
             (= (get shelter.fields "access") "public")))
(assert (and (= (road.attribute "access") "open")
             (in fold.id (road.targets "joins"))))
(assert (and (= (get anwar.fields "pronouns") "he")
             (= (get naji.fields "pronouns") "he")
             (in anwar.id (naji.targets "parent"))))

(setv entry-room road.id
      anchor-facts #("lime-fold-shelter-kit-route-card"
                     "lime-fold-shelter" "orchard-bank" "lime-fold"
                     "anwar-hess" "naji-hess")
      tray "lime-view-tray"
      board "lime-view-board"
      stand "lime-view-stand"
      counter "lime-view-counter"
      curb "lime-view-curb"
      porch "lime-view-porch"
      marker "lime-view-marker"
      sheet "lime-view-sheet")

(defn card-place [w]
  (if (and (= (.get w.positions card.id) tray)
           (= (.get w.positions board) tray))
    "The route card is on the tray, under the board. You can't see it from outside."
    (at-item w card.id)))

(defn board-place [w]
  (at-item w board))

(defn sheet-place [w]
  (at-item w sheet))

(defn arrow-view [w]
  (cond
    (= (.get w.positions board) stand)
      (if (in "upright-check" w.story)
        "The board is upright on its stand. From the porch, its arrow points out toward Orchard Bank."
        "The board is upright on its stand. The arrow is separate from the plain route card.")
    (= (.get w.positions marker) porch)
      "From the porch, the arrow on the flat board points past the tray toward the road."
    True
      "From the curb, the board and tray line up, so the arrow looks as if it points at the card."))

(defn first-view [w]
  (cond
    (in "compare" w.story)
      "Naji first thought the arrow pointed at the card. From the porch he saw it point past the tray."
    (in "mistake" w.story)
      "Naji thought the arrow pointed at the card and turned the board. It fell over the tray."
    True
      "Naji says the arrow looks as if it points at the card from the curb."))

(defn card-plan [w]
  (cond
    (in "shift-card" w.story)
      "Anwar shifted the route card himself. It is on the small counter."
    (in "card-choice" w.story)
      "Anwar agreed to shift the card, but he hasn't moved it yet."
    (in "board-choice" w.story)
      "Anwar agreed to leave the card on its tray while the board is raised."
    (in "card-talk" w.story)
      "Anwar brought the card outside and set it on the tray. He will handle it himself."
    True
      "Anwar brought the card outside. It is on the tray."))

(defn last-place [w]
  (if (= (.get w.positions marker) porch)
    "The viewing stone marks the porch side, where you last chose to stand."
    "The viewing stone marks the curb side, where you started."))

(setv story-type
  (connected-story
    "Naji and the Arrow by the Tray"
    road.id
    "A painted arrow seems to point straight at a small cream card. Naji reaches for the board carrying the arrow, then stops as its stand rocks. Anwar has brought the Lime Fold Shelter route card outside and set it on a tray beside the shelter. He wants to show it without writing on it. Naji wants the arrow to be useful to someone coming along Orchard Bank."
    "Find out what changes when you look from another place, then help Anwar and Naji make the card and arrow clear."
    {"board-end" #("board-upright"
                   "The board stands on its support, and the route card is visible on the tray.")
     "sheet-end" #("card-on-counter"
                   "The route card is on the small counter, and Naji's guide sheet is on the flat board.")}
    #(
      (Beat "card-talk" "hear-card" anwar.id
        "Anwar steadies the tray with one hand. ‘This is the shelter's route card. I brought it out so we could see it in the light.’ Its cream face is plain, with a gray edge. ‘I'll handle the card. Naji made the arrow on his own board; he thought it might help people notice where to ask about a route.’"
        "Anwar explained the card and the separate arrow."
        :pattern "ask ?thing about the route card")

      (Beat "mistake" "watch-turn" naji.id
        "Naji looks from the curb and turns the arrow board a little. ‘There, it points right at it.’ The board slips off its stand with a wooden clack and lands flat across the tray. The card disappears beneath it. Naji's quick smile goes. ‘I thought the stand would hold. I didn't mean to cover the card.’"
        "Naji turned the board; it fell across the card."
        :after #("card-talk")
        :reveal #(#(board tray))
        :pattern "watch ?thing turn the board")

      (Beat "step" "mark-porch" naji.id
        "You pick up the little viewing stone from the curb and set it by the porch side. Naji comes with you, leaving the fallen board alone. From here the board no longer lines up with the tray in quite the same way. He bends his head, then stands up again. ‘Oh. I want to look at that properly.’"
        "The viewing stone moved from the curb to the porch side."
        :after #("mistake")
        :reveal #(#(marker porch))
        :pattern "step to the porch side with ?thing")

      (Beat "compare" "compare-arrow" naji.id
        "You and Naji follow the painted arrow with your eyes. From this side it points past the tray and out toward Orchard Bank, not down at the card. ‘I saw the tray behind the point,’ Naji says. ‘I thought that meant the arrow was aimed at it.’ Anwar comes close enough to see the line for himself."
        "The porch view showed the arrow pointing past the tray."
        :after #("step")
        :pattern "compare the arrow with ?thing")

      (Beat "trace" "trace-line" naji.id
        "You trace the line in the air without touching the board. Naji follows your finger toward the road, then looks back at the tray. ‘The paint hasn't moved. We have.’ He tries the same line himself, slowly this time. Anwar nods. ‘That tells us something about the view. It doesn't get my card out, though.’"
        "The visitor followed the arrow's line from the porch."
        :after #("compare")
        :pattern "trace the line with ?thing")

      (Beat "discuss" "weigh-ways" anwar.id
        "Anwar studies the edge of the board. ‘We can raise it onto its stand again, and leave the card on the tray. Or I can slide the card onto that small counter while the board stays flat.’ Naji points at his bag. ‘If the board stays down, I could make a separate guide sheet for it.’ Neither of them moves anything yet."
        "Anwar offered two ways to show the card."
        :after #("trace")
        :pattern "weigh the two ways with ?thing")

      (Beat "board-choice" "choose-board" naji.id
        "You suggest raising the board. Naji looks at its stand, then at the edge resting on the tray. ‘Let's make it stand so the card can stay where Anwar put it.’ Anwar agrees and holds the tray steady. The board is still flat over the card; choosing the stand hasn't lifted either thing."
        "They chose to raise the board; it still covers the card."
        :after #("discuss") :group "view-choice"
        :pattern "choose the standing board with ?thing")

      (Beat "raise-board" "raise-board" naji.id
        "You lift the board by its sides while Naji holds the stand. Together you settle its lower edge into the support. The board stands upright, and the cream route card appears again on the tray. Anwar takes his hand off the tray when the board stops moving. Naji gives the stand a careful look. ‘That is better than my turn.’"
        "The board moved to its stand, and the card was uncovered."
        :after #("board-choice")
        :reveal #(#(board stand))
        :pattern "raise the board with ?thing")

      (Beat "upright-check" "check-upright" naji.id
        "From the porch side, you follow the upright arrow again. It points out toward the road; the card is below and to one side, not at its point. Naji moves his head a little and checks the line too. ‘I can see why I got it wrong before,’ he says. ‘The tray was right behind the point from the curb.’"
        "They checked the upright arrow from the porch."
        :after #("raise-board")
        :pattern "check the upright arrow with ?thing")

      (Beat "board-end" "finish-board" anwar.id
        "Anwar looks at the exposed card, then at the standing board. ‘I can show the card here, and people can see the arrow without it lying across the tray.’ Naji rests a finger on the stand, not on the card. A breeze moves his sleeve. He smiles at you. ‘Next time I'll look from both sides before I turn it.’"
        "The board stands and the card remains visible on the tray."
        :after #("upright-check")
        :pattern "finish by the standing board with ?thing")

      (Beat "card-choice" "choose-counter" anwar.id
        "You point to the small counter. Anwar likes the clear space on it, and Naji likes the idea of working on his board while it lies flat. ‘I'll shift the card,’ Anwar says. ‘Then Naji can make his guide.’ The board still covers the card. Anwar puts his hands beside the tray but doesn't lift anything yet."
        "They chose the counter; the card remains under the board."
        :after #("discuss") :group "view-choice"
        :pattern "choose the clear counter with ?thing")

      (Beat "shift-card" "shift-card" anwar.id
        "Anwar lifts one edge of the board just enough to reach underneath. With his other hand he slides the route card out and places it on the small counter. He lowers the board flat again. The card's plain cream face is visible; the board still rests across the empty tray. ‘Now there's room for Naji's idea,’ he says."
        "Anwar moved the card from the covered tray to the counter."
        :after #("card-choice")
        :reveal #(#(card.id counter))
        :pattern "help ?thing shift the card")

      (Beat "draw-sheet" "draw-sheet" naji.id
        "Naji brings a sheet of paper from his bag and lays it on the stand. You help him draw a broad arrow and write ‘road’ beside its point. He checks the word, then adds a small line under it. ‘Not on the route card,’ he says, pleased. The new sheet stays on the stand while he looks at the board."
        "Naji made a guide sheet on the stand."
        :after #("shift-card")
        :reveal #(#(sheet stand))
        :pattern "draw a guide with ?thing")

      (Beat "set-sheet" "set-sheet" naji.id
        "You carry the guide sheet from the stand to the board. Naji holds the board still while you set the sheet on it, with its arrow pointing in the same direction as the painted one. He presses the corners flat. The route card remains on the counter, separate from the writing. ‘Road,’ he reads aloud, and grins."
        "The guide sheet moved from the stand onto the board."
        :after #("draw-sheet")
        :reveal #(#(sheet board))
        :pattern "set the guide on the board with ?thing")

      (Beat "sheet-end" "finish-sheet" anwar.id
        "Anwar reads the word on the sheet, then glances at the card on the counter. ‘I can show this without anyone needing to guess which mark belongs to it.’ Naji checks that the corners of the sheet still lie flat. He leaves the board on the tray and looks toward Orchard Bank. ‘The word helps when the line looks odd,’ he says."
        "The card is on the counter and the guide is on the board."
        :after #("set-sheet")
        :pattern "finish beside the guide with ?thing")

      (Beat "plain-detail" "ask-plain" anwar.id
        "Anwar turns his palm upward as he explains. ‘The card has a plain face and a plain back. The arrow is Naji's, on his board; it isn't a mark on the card.’ He is glad of the difference. ‘If we need a word or an arrow today, we can put it somewhere else and leave the card as it is.’"
        "Anwar distinguished the plain card from Naji's arrow."
        :after #("card-talk")
        :pattern "ask ?thing about the plain face")

      (Beat "first-detail" "recall-first" naji.id
        "Naji points toward the curb. ‘That's where I was when I thought the arrow ended at the card. I could see the tray behind the point, but I didn't check the line from anywhere else.’ He rubs his thumb across his sleeve. ‘Then I turned the board and it fell. I should have held the stand as well.’"
        "Naji recalled the view and his turn of the board."
        :after #("mistake")
        :pattern "ask ?thing about his first view")

      (Beat "stand-detail" "ask-stand" naji.id
        "‘The stand has a narrow place for the bottom of the board,’ Naji says. ‘I set the board there for the arrow. When I turned it, I only watched the paint, not the edge in the stand.’ He makes a small turning motion with his hands. ‘It didn't take much for that edge to come free.’"
        "Naji explained how the board came off its stand."
        :after #("mistake")
        :pattern "ask ?thing about the stand")

      (Beat "wish-detail" "ask-wish" naji.id
        "Naji looks along the street. ‘I wanted someone walking up Orchard Bank to notice the shelter and know which way I meant. I thought a big arrow would be enough.’ He laughs, but only a little. ‘It looked very clear when I made it. I didn't think about the tray being behind it from one place.’"
        "Naji explained what he wanted the arrow to do."
        :after #("card-talk")
        :pattern "ask ?thing why he made the arrow")

      (Beat "handling-detail" "ask-handling" anwar.id
        "‘The shelter keeps the card,’ Anwar says. ‘I can lend it or shift it, and today I'd rather do the handling myself.’ He holds out his open hand, then lets it fall to his side. ‘You can help us see what the board is doing. That's the part I couldn't tell from where I stood.’"
        "Anwar explained that he would handle the shelter's card."
        :after #("card-talk")
        :pattern "ask ?thing about handling the card")

      (Beat "sound-detail" "listen-road" anwar.id
        "You pause with Anwar and listen. Steps sound on the paved walk, and a faint clock can be heard near the shelter. ‘A person passing might not stop for long,’ he says softly. ‘I'd like the card to be easy to find without making them work out what Naji and I were looking at earlier.’ Naji nods."
        "Anwar described what he wanted a passerby to find."
        :after #("card-talk")
        :pattern "listen to the street with ?thing")
      )
    :rooms [road.id fold.id]
    :cast {anwar.id road.id naji.id road.id}
    :props {card.id tray
            tray road.id board stand stand road.id counter road.id
            curb road.id porch road.id marker curb sheet None}
    :local
      {tray (Entity "feature" "the route tray" #("tray")
              "A small tray brought outside for the route card.")
       board (Entity "feature" "the arrow board" #("board")
               "Naji's board has a broad painted arrow. The arrow is not on the route card.")
       stand (Entity "feature" "the board stand" #("stand")
               "A low support with a narrow place for the bottom of the board.")
       counter (Entity "feature" "the small counter" #("counter")
                 "A clear, low counter beside the shelter.")
       curb (Entity "feature" "the curb side" #("curb")
              "A place on the paved walk from which the board and tray line up.")
       porch (Entity "feature" "the porch side" #("porch")
               "A place beside the shelter porch, away from the curb view.")
       marker (Entity "feature" "the viewing stone" #("stone")
                "A small stone used to mark the place chosen for a view.")
       sheet (Entity "feature" "the guide sheet" #("sheet" "guide")
               "A separate paper guide with an arrow and the word road.")}
    :fixtures [card.id tray board stand counter curb porch marker sheet]
    :open-holders {tray "on" board "on" stand "on" counter "on"
                   curb "on" porch "on"}
    :holder-covers {tray board}
    :aliases {anwar.id #("anwar") naji.id #("naji")
              card.id #("route card" "card")}
    :answers {"where is the route card" card-place
              "where is the board" board-place
              "where is the guide sheet" sheet-place
              "what can i see of the arrow" arrow-view
              "what did naji think" first-view
              "what did anwar agree" card-plan
              "where is the viewing stone" last-place}
    :village v))

(setv common
  #("ask anwar about the route card"
    "where is the route card"
    "where is the board"
    "what can i see of the arrow"
    "watch naji turn the board"
    "where is the route card"
    "where is the board"
    "what can i see of the arrow"
    "where is the viewing stone"
    "step to the porch side with naji"
    "where is the viewing stone"
    "what can i see of the arrow"
    "compare the arrow with naji"
    "trace the line with naji"
    "weigh the two ways with anwar"))

(setv board-route
  #("choose the standing board with naji"
    "where is the route card"
    "where is the board"
    "raise the board with naji"
    "where is the route card"
    "where is the board"
    "what can i see of the arrow"
    "check the upright arrow with naji"
    "what can i see of the arrow"
    "finish by the standing board with anwar"))

(setv sheet-route
  #("choose the clear counter with anwar"
    "where is the route card"
    "what did anwar agree"
    "help anwar shift the card"
    "where is the route card"
    "where is the board"
    "where is the guide sheet"
    "draw a guide with naji"
    "where is the guide sheet"
    "set the guide on the board with naji"
    "where is the guide sheet"
    "finish beside the guide with anwar"))

(setv walkthroughs
  {"board-end" (+ common board-route)
   "sheet-end" (+ common sheet-route)})

(setv optional-walkthroughs
  {"board-end"
    (+ common
       #("ask anwar about the plain face"
         "ask anwar about handling the card"
         "ask naji about his first view"
         "ask naji about the stand"
         "ask naji why he made the arrow"
         "listen to the street with anwar")
       board-route)
   "sheet-end"
    (+ common
       #("ask naji why he made the arrow"
         "ask anwar about the plain face"
         "listen to the street with anwar")
       #("choose the clear counter with anwar"
         "where is the route card"
         "help anwar shift the card"
         "where is the route card"
         "ask naji about his first view"
         "draw a guide with naji"
         "where is the guide sheet"
         "set the guide on the board with naji"
         "where is the guide sheet"
         "ask anwar about handling the card"
         "ask naji about the stand"
         "finish beside the guide with anwar"))})
