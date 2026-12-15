"Deniz's satchel and a gift that will not fold small."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      satchel (v.fact "deniz-lowe-satchel")
      deniz (v.fact "deniz-lowe")
      oded (v.fact "oded-lowe")
      pio (v.fact "pio-kish")
      home (v.fact "hazelcross-27-cross-piece")
      street (v.fact "cross-piece")
      paddock (v.fact "long-paddock")
      mat "satchel-gift-mat"
      board "satchel-gift-board"
      cross-stand "satchel-gift-cross-stand"
      paddock-stand "satchel-gift-paddock-stand")

(assert (and (= (satchel.one "owner") deniz.id)
             (satchel.allowed? "shift" deniz.id)))
(assert (and (= (satchel.attribute "size") "small")
             (= (satchel.attribute "base") "cloth")))
(assert (and (= (get deniz.fields "pronouns") "they")
             (= (get oded.fields "pronouns") "he")
             (= (get pio.fields "pronouns") "he")))
(assert (and (= (get home.fields "access") "family")
             (in deniz.id (oded.targets "parent"))))
(assert (and (= (street.attribute "access") "open")
             (in paddock.id (street.targets "joins"))))

(setv entry-room street.id
      anchor-facts #("deniz-lowe-satchel" "deniz-lowe" "oded-lowe"
                     "pio-kish" "hazelcross-27-cross-piece"
                     "cross-piece" "long-paddock"))

(defn board-place [w]
  (at-item w board))

(defn satchel-place [w]
  (at-item w satchel.id))

(defn pio-place [w]
  (at-item w pio.id))

(defn fit-state [w]
  (cond
    (in "free-board" w.story)
      "Oded tried the board in the satchel. It stuck out, and Deniz drew it free."
    (in "try-fit" w.story)
      "The board is partly in the satchel, with its painted ends sticking out."
    True
      "The board has not yet been tried in the satchel."))

(defn promise-state [w]
  (if (in "remember" w.story)
    "Deniz promised to stay with Oded while the gift is out, unless Pio comes to them."
    "Oded has not yet told you about the promise."))

(defn plan-state [w]
  (cond
    (in "paddock-display" w.story)
      "Pio set the gift on the stand in Long Paddock."
    (in "cross-display" w.story)
      "Pio set the gift on the stand in Cross Piece."
    (in "offer-board" w.story)
      "Pio has accepted the board in Long Paddock."
    (in "pio-lift" w.story)
      "Pio has lifted the board in Cross Piece."
    (in "visitor-lift" w.story)
      "You have lifted the board to carry it to Pio."
    (in "invite-pio" w.story)
      "Pio has come to Cross Piece; the board is still on the mat."
    (in "choose-visitor" w.story)
      "Oded chose to send the board with you; it has not yet been lifted."
    (in "choose-pio" w.story)
      "Deniz chose to invite Pio over; he has not yet come."
    (in "make-plans" w.story)
      "The two ways are to carry the gift to Pio or invite him over."
    True
      "No route for the gift has been chosen."))

(setv story-type
  (connected-story
    "Oded's Wide Gift"
    street.id
    "A painted board flips open with a wooden clack on Cross Piece. Oded catches one corner before it can tip off a mat. Beside him, Deniz holds their small brown satchel. ‘It was going to be a surprise for Pio,’ Oded says. ‘I thought it would fit.’ Across the way, a breeze lifts the edge of the mat."
    "Find a way for Oded's gift to reach Pio without leaving Oded alone with it."
    {"visitor-end" #("gift-at-long-paddock"
                     "The painted board stands in Long Paddock, where Pio can enjoy it.")
     "pio-end" #("gift-at-cross-piece"
                 "The painted board stands in Cross Piece, with Pio beside it.")}
    #(
      (Beat "steady" "steady-board" oded.id
        "You catch the other corner of the board. Oded presses its two painted sides together, but the hinge opens again with a clack. He laughs once, then looks toward the satchel. ‘I made it for Pio. I wanted him to see both sides at once.’ Deniz keeps hold of the bag while you and Oded settle the board flat on the mat."
        "You and Oded steadied the gift."
        :pattern "steady the board with ?thing")

      (Beat "open-satchel" "open-satchel" deniz.id
        "Deniz sets their satchel on the mat and opens it. The brown cloth gives a little under their fingers. ‘I brought this out for the gift,’ they say, with a quick smile. ‘It's small, but let's see before we decide.’ Oded holds one end of the board ready. The satchel stays open beside the board, not yet holding it."
        "Deniz opened their satchel on the mat."
        :after #("steady")
        :reveal #(#(satchel.id mat))
        :pattern "open the satchel with ?thing")

      (Beat "try-fit" "try-board" oded.id
        "At your suggestion, Oded slides one folded end into the satchel while Deniz holds the mouth open. The other end sticks well out. When he turns the board, a painted corner catches on the cloth and the hinge starts to open again. ‘Oh,’ he says. ‘I only measured one side.’ He stops pushing. The board remains partly in the bag."
        "Oded found that the folded board is too wide for the satchel."
        :after #("steady" "open-satchel")
        :reveal #(#(board satchel.id))
        :pattern "try the board with ?thing")

      (Beat "free-board" "free-board" deniz.id
        "Deniz holds the satchel still while you ease the caught corner back. They draw the board out and lay it on the mat. A little gray paint has marked the edge of the cloth, but the painted corner is still square. Oded touches the mark. ‘I was sure it would go in.’ Deniz answers, ‘Now we know how much room it needs.’"
        "Deniz freed the board and returned it to the mat."
        :after #("steady" "open-satchel" "try-fit")
        :reveal #(#(board mat))
        :pattern "free the board with ?thing")

      (Beat "remember" "remember-promise" oded.id
        "Oded looks toward the end of Cross Piece. ‘You said you'd stay with me while my gift was out,’ he tells Deniz. ‘Unless Pio came to us.’ Deniz nods. They remember promising when he asked for time to finish painting it outside. ‘I won't go off to fetch him and leave you here,’ they say. Oded's hand relaxes on the mat."
        "Oded recalled Deniz's promise to stay with him."
        :after #("steady" "open-satchel" "try-fit" "free-board")
        :pattern "remember the promise with ?thing")

      (Beat "make-plans" "weigh-routes" deniz.id
        "Deniz points along the street toward Long Paddock. ‘Pio is there today. You could take the board to him, if Oded agrees.’ Oded looks at you, then at the wide painted sides. ‘Or we could ask him to come here,’ he says. Deniz likes that idea too. Neither reaches for the board; they wait for you to help them choose."
        "Deniz and Oded found two possible ways to reach Pio."
        :after #("steady" "open-satchel" "try-fit" "free-board" "remember")
        :pattern "weigh the routes with ?thing")

      (Beat "choose-visitor" "choose-visitor" oded.id
        "‘You can take it to him,’ Oded says. He points to a bare strip along each side, where your fingers will not cover the paint. ‘Please let him open it himself.’ Deniz stays close to Oded and agrees to wait with him. The board is still on the mat; Oded has chosen a carrier, but has not yet handed it over."
        "Oded chose to send the board with you."
        :after #("steady" "open-satchel" "try-fit" "free-board" "remember" "make-plans")
        :group "gift-route"
        :pattern "choose the carrier with ?thing")

      (Beat "visitor-lift" "lift-for-pio" oded.id
        "Oded folds the board once and shows you the bare edges again. You lift it from the mat with a hand on each side. It is awkward and wide, but you can see over the top. ‘That way round,’ he says, turning his own hands to show you. Deniz and Oded remain together beside the open satchel as you get ready to walk."
        "You lifted Oded's board to carry to Pio."
        :after #("steady" "open-satchel" "try-fit" "free-board" "remember"
                 "make-plans" "choose-visitor")
        :reveal #(#(board "pack"))
        :pattern "carry the board with ?thing")

      (Beat "offer-board" "offer-gift" pio.id
        "Pio comes a step closer when you explain who made the board. You offer him the bare edges and he takes them carefully. ‘For me? Oded kept that quiet.’ He holds the folded gift up to the light, looking at the paint without opening it yet. ‘I'd like to find a place for it before I try the hinge,’ he says."
        "Pio accepted the board from you."
        :after #("steady" "open-satchel" "try-fit" "free-board" "remember"
                 "make-plans" "choose-visitor" "visitor-lift")
        :carry #(board)
        :reveal #(#(board pio.id))
        :pattern "offer the gift to ?thing")

      (Beat "paddock-display" "display-at-paddock" pio.id
        "Pio sets the board on a low stand beside Long Paddock and opens its two sides. A painted green path crosses the hinge, with a small brown shape on each side. ‘Those are our boots,’ he says, with a smile. The board stands open instead of slipping shut. He steps back so you can see the whole path too."
        "Pio opened the board on the Long Paddock stand."
        :after #("steady" "open-satchel" "try-fit" "free-board" "remember"
                 "make-plans" "choose-visitor" "visitor-lift" "offer-board")
        :reveal #(#(board paddock-stand))
        :pattern "open the gift beside ?thing")

      (Beat "visitor-end" "finish-at-paddock" pio.id
        "Pio studies the little boots again. ‘Please tell Oded I found mine,’ he says. He bends to see where the green path meets across the hinge, then straightens with a smile. The board remains open on the stand beside him. On Cross Piece, Deniz has kept their promise and stayed with Oded while you made the trip."
        "Pio enjoys the gift in Long Paddock."
        :after #("steady" "open-satchel" "try-fit" "free-board" "remember"
                 "make-plans" "choose-visitor" "visitor-lift" "offer-board"
                 "paddock-display")
        :pattern "finish the visit with ?thing")

      (Beat "choose-pio" "choose-pio" deniz.id
        "Deniz looks at Oded. ‘Shall we ask Pio to come and see it here?’ Oded nods hard enough to shift his glasses. ‘Then I can show him the path myself.’ Deniz asks you to find Pio and invite him. They do not lift the board, and Pio has not been asked yet. The gift stays on the mat."
        "Deniz and Oded chose to invite Pio to Cross Piece."
        :after #("steady" "open-satchel" "try-fit" "free-board" "remember" "make-plans")
        :group "gift-route"
        :pattern "choose the invitation with ?thing")

      (Beat "invite-pio" "invite-pio" pio.id
        "You find Pio and tell him Oded has something to show him on Cross Piece. Pio looks surprised. ‘A surprise? I'd better come without guessing.’ He sets off along the joined streets, and you see him reach Deniz and Oded at the mat. You are still in Long Paddock. The board has not moved; Pio waits for you to join them."
        "Pio accepted the invitation and walked to Cross Piece."
        :after #("steady" "open-satchel" "try-fit" "free-board" "remember"
                 "make-plans" "choose-pio")
        :reveal #(#(pio.id street.id))
        :pattern "invite ?thing to cross piece")

      (Beat "pio-lift" "lift-with-pio" pio.id
        "Back on Cross Piece, you point out the bare edges Oded has left for hands. Pio bends and lifts the folded board from the mat. Oded watches the hinge, ready to tell him which way it opens. ‘It's for you,’ he says, suddenly quiet. Pio holds the board carefully. ‘Then I think it should have a proper place,’ he answers."
        "Pio lifted Oded's board from the mat."
        :after #("steady" "open-satchel" "try-fit" "free-board" "remember"
                 "make-plans" "choose-pio" "invite-pio")
        :reveal #(#(board pio.id))
        :pattern "lift the gift with ?thing")

      (Beat "cross-display" "display-at-cross" pio.id
        "Pio sets the board on the low stand beside the mat. Oded opens the two painted sides, and a green path appears across the hinge. There is a small brown boot on either side. ‘Those are us walking,’ Oded says. Pio leans close, then steps back to see both boots together. The open board stays on the stand."
        "Pio and Oded opened the board on the Cross Piece stand."
        :after #("steady" "open-satchel" "try-fit" "free-board" "remember"
                 "make-plans" "choose-pio" "invite-pio" "pio-lift")
        :reveal #(#(board cross-stand))
        :pattern "show the painted path to ?thing")

      (Beat "pio-end" "finish-at-cross" oded.id
        "Oded traces the air above the green path without touching the paint. ‘Your boot is the bigger one,’ he tells Pio. Pio puts his feet together and laughs. Deniz stands beside Oded while Pio finds the other boot. The board stays open on the stand in Cross Piece, where Oded can show Pio the small painted details himself."
        "Oded showed Pio the gift in Cross Piece."
        :after #("steady" "open-satchel" "try-fit" "free-board" "remember"
                 "make-plans" "choose-pio" "invite-pio" "pio-lift" "cross-display")
        :pattern "finish the showing with ?thing")

      (Beat "paint-story" "hear-paint-story" oded.id
        "Oded holds up a finger with a faint green mark on it. ‘I wanted the path to go right across, but the first line stopped at the hinge.’ He shows you how he held his hand above the gap and began again on the other side. ‘Deniz said I could take my time. I did the little boots last.’"
        "Oded described painting the path across the hinge."
        :after #("steady")
        :pattern "hear the paint story from ?thing")

      (Beat "satchel-story" "hear-satchel-story" deniz.id
        "Deniz rubs a thumb against their sleeve. ‘The satchel is mine. I use it to carry small things, and its cloth is light in my hand.’ They smile at Oded. ‘I thought a folded board might be small enough. I didn't think about how wide it would be.’ They say it as if the wrong guess is worth remembering."
        "Deniz explained why they brought their satchel."
        :after #("steady")
        :pattern "hear about the satchel from ?thing")

      (Beat "edge-story" "hear-edge-story" oded.id
        "Oded points to his fingertips. ‘I left strips without paint so someone could hold it. I nearly painted right to the edge, but then my hands got green every time I picked it up.’ He gives a small smile. ‘The strips aren't a frame. They're just places for fingers.’ He keeps his hands at his sides while he tells you."
        "Oded explained the bare strips on his gift."
        :after #("steady")
        :pattern "hear about the edges from ?thing")

      (Beat "promise-story" "hear-promise-story" deniz.id
        "Deniz speaks softly enough for Oded to interrupt if he wants. ‘He asked me to stay while he finished the gift. He didn't want to be outside with it alone, or have Pio see it before it was ready.’ Oded nods. ‘Now Pio can see it,’ he says. Deniz smiles. ‘And I can still keep the promise we made.’"
        "Deniz explained why the promise mattered to Oded."
        :after #("steady" "open-satchel" "try-fit" "free-board" "remember")
        :pattern "hear about the promise from ?thing")

      (Beat "pio-story" "hear-pio-story" pio.id
        "Pio looks along the street, where the light falls between the buildings. ‘I like a walk with something to notice,’ he says. ‘A new mark on a wall, a bit of paint, somebody's careful work.’ He has a warm, measured way of speaking. ‘It's easy to pass a thing every day and never stop long enough to see it.’"
        "Pio described what he likes to notice on a walk."
        :pattern "hear about walking from ?thing")
     )
    :rooms [street.id paddock.id home.id]
    :closed [home.id]
    :cast {deniz.id street.id oded.id street.id pio.id paddock.id}
    :props {satchel.id deniz.id
            mat street.id
            board mat
            cross-stand street.id
            paddock-stand paddock.id}
    :local {mat (Entity "feature" "the street mat" #("mat")
                  "A cloth mat spread beside the path.")
            board (Entity "item" "the gift board" #("board" "gift")
                    "A wide painted wooden board with a hinge and bare strips at its edges.")
            cross-stand (Entity "feature" "the Cross Piece stand" #("cross stand")
                          "A low stand beside the mat.")
            paddock-stand (Entity "feature" "the Long Paddock stand" #("paddock stand")
                            "A low stand beside the street.")}
    :fixtures [satchel.id mat board cross-stand paddock-stand]
    :open-holders {mat "on" satchel.id "in"
                   cross-stand "on" paddock-stand "on"}
    :aliases {deniz.id #("deniz") oded.id #("oded") pio.id #("pio")
              satchel.id #("satchel")}
    :answers {"where is the gift board" board-place
              "where is denizs satchel" satchel-place
              "where is pio" pio-place
              "what happened to the fit" fit-state
              "what was promised" promise-state
              "what is the plan" plan-state}
    :village v))

(setv common
  #("steady the board with oded"
    "where is the gift board"
    "where is denizs satchel"
    "open the satchel with deniz"
    "where is the gift board"
    "where is denizs satchel"
    "what happened to the fit"
    "try the board with oded"
    "where is the gift board"
    "what happened to the fit"
    "free the board with deniz"
    "where is the gift board"
    "what happened to the fit"
    "what was promised"
    "remember the promise with oded"
    "what was promised"
    "weigh the routes with deniz"))

(setv walkthroughs
  {"visitor-end"
   (+ common
      #("choose the carrier with oded"
        "what is the plan"
        "where is the gift board"
        "carry the board with oded"
        "where is the gift board"
        "go to long paddock"
        "where is the gift board"
        "offer the gift to pio"
        "where is the gift board"
        "open the gift beside pio"
        "where is the gift board"
        "finish the visit with pio"))
   "pio-end"
   (+ common
      #("choose the invitation with deniz"
        "what is the plan"
        "go to long paddock"
        "where is pio"
        "where is the gift board"
        "invite pio to cross piece"
        "where is pio"
        "where is the gift board"
        "go to cross piece"
        "lift the gift with pio"
        "where is the gift board"
        "show the painted path to pio"
        "where is the gift board"
        "finish the showing with oded"))})

(setv optional-walkthroughs
  {"visitor-end"
   (+ common
      #("hear the paint story from oded"
        "hear about the satchel from deniz"
        "hear about the edges from oded"
        "hear about the promise from deniz"
        "choose the carrier with oded"
        "where is the gift board"
        "carry the board with oded"
        "where is the gift board"
        "go to long paddock"
        "hear about walking from pio"
        "offer the gift to pio"
        "where is the gift board"
        "open the gift beside pio"
        "where is the gift board"
        "finish the visit with pio"))
   "pio-end"
   (+ common
      #("hear the paint story from oded"
        "hear about the satchel from deniz"
        "hear about the edges from oded"
        "hear about the promise from deniz"
        "choose the invitation with deniz"
        "go to long paddock"
        "hear about walking from pio"
        "where is pio"
        "invite pio to cross piece"
        "where is pio"
        "go to cross piece"
        "where is the gift board"
        "lift the gift with pio"
        "where is the gift board"
        "show the painted path to pio"
        "where is the gift board"
        "finish the showing with oded"))})
