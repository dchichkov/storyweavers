"A card, a line, and a sentence with two tops."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      holder (v.fact "maplefold-menswear-kit-price-holder")
      shop (v.fact "maplefold-menswear")
      road (v.fact "maple-drive")
      tom (v.fact "tom-soto")
      ray (v.fact "ray-soto"))

(assert (and (= (holder.attribute "base") "steel")
             (= (holder.attribute "form") "clip")))
(assert (and (= (holder.one "owner") shop.id)
             (holder.allowed? "shift" tom.id)
             (holder.allowed? "lend" tom.id)))
(assert (and (= (get tom.fields "pronouns") "he")
             (= (get ray.fields "pronouns") "he")))
(assert (and (= (road.attribute "access") "open")
             (= (shop.one "street") road.id)))
(assert (in tom.id (ray.targets "parent")))

(setv entry-room road.id
      anchor-facts #("maplefold-menswear-kit-price-holder"
                     "maplefold-menswear" "maple-drive" "tom-soto" "ray-soto")
      board "price-line-board"
      ledge "price-line-ledge"
      high "price-line-high-rest"
      low "price-line-low-rest"
      card "price-line-card"
      left-edge "price-line-left-edge"
      right-edge "price-line-right-edge"
      tick "price-line-pencil-tick")

(defn holder-place [w]
  (at-item w holder.id))

(defn card-place [w]
  (at-item w card))

(defn tick-state [w]
  (cond
    (in "try-card" w.story)
      (if (in "read-tick" w.story)
        "You read the pencil tick before Ray brushed it away."
        "Ray brushed the pencil tick away before you read it.")
    (in "lift-card" w.story)
      "The pencil tick is visible on the board, where the card covered it."
    True
      "The card covers a little of the board. You can't see what is under it."))

(defn ray-meaning [w]
  (cond
    (in "compare-readings" w.story)
      "Ray meant the top of the card. He also sees why Tom heard the top of the clip."
    (in "read-tick" w.story)
      "The pencil tick says card top. Ray hasn't yet explained his words aloud."
    True
      "Ray hasn't yet said which top he meant."))

(defn trial-state [w]
  (cond
    (in "clip-end" w.story)
      "The clip top meets the line. The card is at the lower rest."
    (in "card-end" w.story)
      "The card top meets the line. The card is at the higher rest."
    (in "move-clip" w.story)
      "The card is back at the lower rest, with the clip top at the line."
    (in "move-card" w.story)
      "The card is back at the higher rest, with its top at the line."
    (in "choose-clip" w.story)
      "The lower reading has been chosen; the card has not been moved for that choice yet."
    (in "choose-card" w.story)
      "The card-top reading has been chosen; the card has not been moved for that choice yet."
    (in "try-clip" w.story)
      "Tom has tried both readings. The card is at the lower rest for the clip-top reading."
    (in "try-card" w.story)
      "Tom has tried the card-top reading at the higher rest, but not yet the clip-top reading."
    True
      "Neither reading has been tried on the board yet."))

(defn holder-plan [w]
  (cond
    (in "try-card" w.story)
      "Tom brought the shop's steel holder out and used it on the card. Its present position can be checked separately."
    (in "hear-tom" w.story)
      "Tom brought the shop's steel holder out. He has not yet clipped it to the card."
    True
      "Tom has the shop's steel holder. He brought it out to work on the card."))

(setv story-type
  (connected-story
    "Ray's Two Tops"
    road.id
    "A card slides across a board outside Maplefold Menswear. Ray catches its edge just before it reaches the pavement. ‘Clip the top to the line!’ he calls. Tom has the shop's green price holder in his hand, but stops with it in the air. ‘The top of what?’ he asks. The board gives them room to try the words both ways."
    "Help Tom and Ray try both readings, then choose where the card and holder should stay."
    {"card-end" #("card-top-at-line" "The card stays at the higher rest, with its top at the line.")
     "clip-end" #("clip-top-at-line" "The card stays at the lower rest, with the top of the holder at the line.")}
    #(
      (Beat "hear-tom" "hear-tom" tom.id
        "Tom catches the board before it can tip. ‘I heard the top of the clip,’ he says, holding up the small green holder. Ray shakes his head but keeps a finger on the card. ‘I thought you knew what I meant.’ Tom's quick smile disappears. He asks you to help them try the words rather than guess which top the other person heard."
        "Tom wants to test the two readings."
        :pattern "listen to ?thing about the line")

      (Beat "lift-card" "lift-card" ray.id
        "You hold the board steady while Ray lifts the card onto the narrow ledge beside it. A short pencil tick appears where the card had covered the board. Ray reaches for the card again, then stops when Tom asks for a little room. The green holder is still in Tom's hand. The card has not yet been clipped to either rest."
        "Ray moved the card to the ledge and uncovered a pencil tick."
        :after #("hear-tom")
        :reveal #(#(card ledge) #(tick board))
        :pattern "steady the board for ?thing")

      (Beat "read-tick" "read-tick" tick
        "Beside the small pencil tick are two faint words: ‘CARD TOP.’ The mark is so light that it is easy to miss against the pale board. Ray leans in to see it too. ‘Oh, I made that,’ he says. Tom turns the holder between his fingers. Neither of them has moved the card from the ledge while you read."
        "You read Ray's faint card-top mark."
        :after #("lift-card")
        :pattern "read ?thing carefully")

      (Beat "try-card" "try-card" tom.id
        "At your suggestion, Tom sets the card at the higher rest, its top at the line. He clips the green holder to its left edge; the top of the holder stands above the line. Ray brushes the board with his sleeve and the faint pencil tick rubs away. ‘Oh! Sorry,’ he says. Tom looks at the clean patch, then at the card."
        "Tom tried the card top at the line; Ray rubbed away the tick."
        :after #("lift-card")
        :reveal #(#(card high) #(holder.id left-edge) #(tick None))
        :pattern "test the card reading with ?thing")

      (Beat "notice-mistake" "notice-mistake" ray.id
        "Ray rubs his sleeve with his thumb. ‘I was only trying to clear the board. I didn't mean to rub the mark out.’ Tom says the mark was faint, and asks him not to draw it again yet. ‘Let's see what my reading does first.’ Ray looks at the holder above the line and makes room for Tom's hand."
        "Ray noticed that his sleeve removed the mark."
        :after #("try-card")
        :pattern "talk through the rubbed mark with ?thing")

      (Beat "try-clip" "try-clip" tom.id
        "Tom moves the card to the lower rest and shifts the holder to its right edge. Now the top of the holder meets the line; the top of the card sits below it. ‘That's what I heard,’ he says. Ray bends until his eyes are level with the line. ‘It does fit the words,’ he admits, his voice a little surprised."
        "Tom tried the holder top at the line."
        :after #("notice-mistake")
        :reveal #(#(card low) #(holder.id right-edge))
        :pattern "test the clip reading with ?thing")

      (Beat "compare-readings" "compare-readings" ray.id
        "‘I meant the card top,’ Ray says. ‘I wanted the price to sit high enough to read.’ Tom points to the holder. ‘I wanted its top on the line, so it wouldn't stand above the board.’ Both readings worked, but they leave the card at different heights. Ray asks you to choose which result they should use for now."
        "Ray explained his meaning and the two practical results."
        :after #("try-clip")
        :pattern "compare the two readings with ?thing")

      (Beat "choose-card" "choose-card" ray.id
        "You choose the card top at the line. Ray gives a small nod. ‘Then the price will be higher. That's the one I had in mind.’ Tom agrees to move it back, though he points out that the holder will show above the line. For the moment the card and holder are still at the lower rest, where he tested his reading."
        "You chose the higher card-top reading without moving the card."
        :after #("compare-readings") :group "price-line-choice"
        :pattern "choose the card top with ?thing")

      (Beat "move-card" "move-card" tom.id
        "Tom lifts the card from the lower rest and sets it back at the higher one. He shifts the holder to the left edge, with the top of the card at the line. The holder rises above it. Ray steps back and reads the price from the pavement. ‘Yes, I can see that without bending,’ he says, and grins at you."
        "Tom moved the card and holder to the higher reading."
        :after #("choose-card")
        :reveal #(#(card high) #(holder.id left-edge))
        :pattern "set the higher reading with ?thing")

      (Beat "card-test" "card-test" ray.id
        "Ray stands a little way off and reads the card aloud. He comes close again, presses the free edge gently, and lets go. The card stays on the higher rest. ‘The clip shows,’ he says, ‘but the price shows too.’ Tom looks along the line and agrees that the card top is where Ray wanted it, not the top of the holder."
        "Ray tested the higher card without moving it."
        :after #("move-card")
        :pattern "read the higher card with ?thing")

      (Beat "card-end" "card-end" tom.id
        "Tom gives the edge of the board a light tap. The card stays at the higher rest, held by the green clip. ‘Next time I'll ask which top before I start,’ he says. Ray points above the line. ‘And I'll say card top, even if I've made a mark.’ Tom smiles. The price is visible from where Ray stood."
        "The card remains high, with its top at the line."
        :after #("card-test")
        :pattern "finish the higher display with ?thing")

      (Beat "choose-clip" "choose-clip" ray.id
        "You choose the top of the holder at the line. Ray looks again from the pavement. ‘It's lower than I wanted, but I can still read it,’ he says. Tom likes the clean line above the clip. The card is already at the lower rest from the trial; this choice alone has not shifted either the card or the holder."
        "You chose the lower clip-top reading without moving anything."
        :after #("compare-readings") :group "price-line-choice"
        :pattern "choose the clip top with ?thing")

      (Beat "move-clip" "move-clip" tom.id
        "Tom lifts the holder from the right edge and tries its grip, then sets it back on that edge with its top at the line. The card stays at the lower rest. ‘There,’ he says, ‘nothing above the line.’ Ray checks the price from the pavement again. Tom's hand comes away, leaving the shop's green holder visible on the card."
        "Tom reset the holder at the lower reading."
        :after #("choose-clip")
        :reveal #(#(holder.id right-edge))
        :pattern "set the lower reading with ?thing")

      (Beat "clip-test" "clip-test" ray.id
        "Ray walks a few steps away and reads the price in his low voice. He comes back and points at the clear space above the line. ‘I still like it higher,’ he says, ‘but I can read this one too.’ Tom presses the free edge of the card and releases it. The holder keeps its grip at the lower rest."
        "Ray tested whether he could read the lower card."
        :after #("move-clip")
        :pattern "read the lower card with ?thing")

      (Beat "clip-end" "clip-end" tom.id
        "Tom takes a step back beside Ray. The top of the green holder meets the line, and the card remains lower on the board. ‘That was the top I heard,’ he says. Ray answers, ‘And next time I'll say card top if that's what I want.’ The two of them look at the open space above the holder."
        "The card remains low, with the holder top at the line."
        :after #("clip-test")
        :pattern "finish the lower display with ?thing")

      (Beat "holder-detail" "holder-detail" tom.id
        "Tom tells you the holder belongs to the shop. Its steel is covered in a dull green finish, and its rounded edge feels smooth to his thumb. ‘I can shift it or lend it,’ he says. ‘For this little test, let me work the clip while you keep an eye on the line.’ He turns it so you can see its firm grip."
        "Tom described the shop's holder and how he can use it."
        :after #("hear-tom")
        :pattern "ask ?thing about the green holder")

      (Beat "words-detail" "words-detail" ray.id
        "Ray repeats his first words slowly: ‘Clip the top to the line.’ He puts a hand over his mouth and laughs. ‘I said the top as if there was only one.’ He points to the card and then to the holder. ‘You can hear it either way, can't you?’ Tom says he really did, and Ray gives him an easy nod."
        "Ray repeated the words that could name either top."
        :after #("lift-card")
        :pattern "ask ?thing to repeat the words")

      (Beat "board-detail" "board-detail" board
        "The board has a horizontal line and two narrow rests below it. The higher rest brings the card top to the line; the lower rest leaves room for the top of the clip to meet it instead. The ledge beside the board is a place to set the card while the line is clear. From the pavement the line is easy to see."
        "You looked at the two rests and the line."
        :after #("hear-tom")
        :pattern "study ?thing and its rests")

      (Beat "edge-detail" "edge-detail" tom.id
        "Tom points to the two edges of the card. ‘The holder can grip either one. I'll use the left edge for the card-top reading and the right for the clip-top reading, so we can tell which way I set it.’ Ray watches his finger travel from one side to the other. The card is broad enough for the price to remain visible."
        "Tom explained how the edges distinguish his two tests."
        :after #("lift-card")
        :pattern "ask ?thing about the card edges")

      (Beat "height-detail" "height-detail" ray.id
        "‘I like a high card because I can read it from farther away,’ Ray says. He steps toward the pavement and back to show you. ‘But I can come closer if we use the lower rest. Tom likes the space above the line clear.’ He holds his hand level with the line, then drops it to his side."
        "Ray explained why the two heights matter to him and Tom."
        :after #("compare-readings")
        :pattern "ask ?thing about the two heights")

      (Beat "line-detail" "line-detail" tom.id
        "Tom holds a finger beside the line without touching the card. ‘A line is useful only if we know what we're lining up with it,’ he says. He points first to the card's top edge and then to the top of the holder. ‘Those aren't the same place.’ Ray follows his finger and gives the board a long look, thinking."
        "Tom distinguished the two edges that can meet the line."
        :after #("try-clip")
        :pattern "ask ?thing what meets the line")
    )
    :rooms [road.id shop.id]
    :cast {tom.id road.id ray.id road.id}
    :props {holder.id tom.id
            board road.id ledge board high board low board
            card board left-edge card right-edge card tick None}
    :local {board (Entity "feature" "the display board" #("board")
                    "A pale board with a horizontal line and two narrow rests.")
            ledge (Entity "feature" "the narrow ledge" #("ledge")
                    "A narrow ledge beside the board.")
            high (Entity "feature" "the higher rest" #("higher rest")
                    "The rest that brings the card top to the line.")
            low (Entity "feature" "the lower rest" #("lower rest")
                    "The rest that brings the holder top to the line.")
            card (Entity "feature" "the price card" #("card")
                    "A card with a price written clearly on its face.")
            left-edge (Entity "feature" "the left edge" #("left edge")
                    "The left edge of the price card.")
            right-edge (Entity "feature" "the right edge" #("right edge")
                    "The right edge of the price card.")
            tick (Entity "feature" "the pencil tick" #("tick")
                    "A faint pencil tick with two small words beside it.")}
    :fixtures [holder.id board ledge high low card left-edge right-edge tick]
    :open-holders {board "on" ledge "on" high "on" low "on"
                   card "on" left-edge "on" right-edge "on"}
    :aliases {tom.id #("tom") ray.id #("ray") holder.id #("holder" "price holder")}
    :answers {"where is the price holder" holder-place
              "where is the card" card-place
              "what happened to the pencil tick" tick-state
              "what did ray mean" ray-meaning
              "which reading is in place" trial-state
              "what is tom doing with the holder" holder-plan}
    :village v))

(setv common
  #("listen to tom about the line"
    "where is the card"
    "where is the price holder"
    "what happened to the pencil tick"
    "steady the board for ray"
    "where is the card"
    "where is the price holder"
    "what happened to the pencil tick"
    "test the card reading with tom"
    "where is the card"
    "where is the price holder"
    "what happened to the pencil tick"
    "talk through the rubbed mark with ray"
    "test the clip reading with tom"
    "where is the card"
    "where is the price holder"
    "compare the two readings with ray"))

(setv card-route
  #("choose the card top with ray"
    "where is the card"
    "where is the price holder"
    "set the higher reading with tom"
    "where is the card"
    "where is the price holder"
    "read the higher card with ray"
    "finish the higher display with tom"))

(setv clip-route
  #("choose the clip top with ray"
    "where is the card"
    "where is the price holder"
    "set the lower reading with tom"
    "where is the card"
    "where is the price holder"
    "read the lower card with ray"
    "finish the lower display with tom"))

(setv walkthroughs
  {"card-end" (+ common card-route)
   "clip-end" (+ common clip-route)})

(setv optional-common
  #("listen to tom about the line"
    "ask tom about the green holder"
    "study board and its rests"
    "where is the card"
    "where is the price holder"
    "what happened to the pencil tick"
    "steady the board for ray"
    "where is the card"
    "where is the price holder"
    "what happened to the pencil tick"
    "read pencil tick carefully"
    "what did ray mean"
    "ask ray to repeat the words"
    "ask tom about the card edges"
    "test the card reading with tom"
    "where is the card"
    "where is the price holder"
    "what happened to the pencil tick"
    "talk through the rubbed mark with ray"
    "test the clip reading with tom"
    "where is the card"
    "where is the price holder"
    "ask tom what meets the line"
    "compare the two readings with ray"
    "what did ray mean"
    "which reading is in place"
    "ask ray about the two heights"))

(setv optional-walkthroughs
  {"card-end" (+ optional-common card-route)
   "clip-end" (+ optional-common clip-route)})
