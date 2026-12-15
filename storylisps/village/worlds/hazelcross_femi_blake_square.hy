"A small instruction beside a wet blue line."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      square (v.fact "femi-blake-square")
      femi (v.fact "femi-blake")
      deniz (v.fact "deniz-lowe")
      home (v.fact "hazelcross-29-hazel-crescent")
      store (v.fact "hazel-stage-store")
      street (v.fact "hazel-crescent")
      board "square-cue-board"
      front "square-cue-front-strip"
      side "square-cue-side-strip"
      shelf "square-cue-side-shelf"
      tray "square-cue-tray"
      card "square-cue-card"
      smear "square-cue-smear")

(assert (= (square.one "owner") femi.id))
(assert (and (square.allowed? "shift" femi.id)
             (square.allowed? "lend" femi.id)))
(assert (and (= (get femi.fields "pronouns") "he")
             (= (get deniz.fields "pronouns") "they")))
(assert (= (street.attribute "access") "open"))
(assert (and (= (get home.fields "access") "family")
             (= (get store.fields "access") "staff")))

(setv entry-room street.id
      anchor-facts #("femi-blake-square" "femi-blake" "deniz-lowe"
                     "hazelcross-29-hazel-crescent" "hazel-stage-store"
                     "hazel-crescent"))

(defn card-place [w]
  (at-item w card))

(defn square-place [w]
  (at-item w square.id))

(defn instruction-state [w]
  (cond
    (in "settle-reading" w.story)
      "Deniz wanted the front edge clear for the wet blue line. Everyone has agreed on that reading."
    (in "side-result" w.story)
      "The side reading left the front edge clear, but the card hid part of the side."
    (in "front-result" w.story)
      "The front reading left the side clear, but the card touched the wet front line."
    (in "explain-edges" w.story)
      "The instruction could mean the front edge or the side edge. They have not yet compared both."
    True
      "Deniz said to keep the edge clear, but the edge has not yet been named."))

(defn mark-state [w]
  (if (in "front-reading" w.story)
    (+ "The card picked up a blue smear at the front line. " (at-item w smear))
    "The card has not touched the wet front line."))

(defn plan-state [w]
  (cond
    (in "side-end" w.story)
      "Femi lent the square to Deniz; the card remains on the side shelf."
    (in "tray-end" w.story)
      "Femi lent you the square; the card remains on the tray."
    (in "side-align" w.story)
      "The card is on the side shelf. Femi has not yet handed over the square."
    (in "tray-move" w.story)
      "The card is on the tray. Femi has not yet handed over the square."
    (in "choose-side" w.story)
      "The side shelf is the chosen place, but the card has not been moved there."
    (in "choose-tray" w.story)
      "The tray is the chosen place, but the card has not been moved there."
    (in "settle-reading" w.story)
      "The front edge should stay clear. The card's final place has not been chosen."
    True
      "There is no final plan for the card yet."))

(defn test-state [w]
  (cond
    (in "side-result" w.story)
      "The card showed both readings: at the front it touched paint; at the side it hid part of the side."
    (in "front-result" w.story)
      "The first card position left the side clear and touched the front line."
    (in "try-square" w.story)
      "Femi tried to set down his square, then stopped before it touched the wet line."
    True
      "Femi has not yet tried to set down the square."))

(setv story-type
 (connected-story
  "Femi and the Blue Edge"
  street.id
  "A card slides toward a wet blue line. ‘Keep the edge clear!’ Deniz calls, and Femi catches the card before it falls. His small red square is in his other hand. On Hazel Crescent, the two neighbors have set a display board outside: Deniz is painting its front edge, and Femi wants a card to show where a small sign will go. Which edge did Deniz mean?"
  "Try both readings of the instruction, then find a place for the card and a hand for Femi's square."
  {"side-end" #("square-with-deniz" "Deniz holds Femi's square beside the board; the card is on the side shelf.")
   "tray-end" #("square-with-visitor" "You carry Femi's square; the card is on the tray.")}
  #(
   (Beat "try-square" "try-square" femi.id
    "Femi starts to rest his square on the front of the board. ‘Here? Oh, wait.’ A bead of blue paint shines where its steel edge would land. He pulls the square back before it touches. The attempt has failed, but nothing has fallen. Deniz gives a short laugh. ‘I did say the edge. I didn't say which one, did I?’"
    "Femi's first attempt to set down the square failed."
    :pattern "try the square with ?thing")

   (Beat "explain-edges" "explain-edges" femi.id
    "Femi points with a free finger. ‘I thought you meant the side edge, where the card might hide the end of the sign. If I clear that, the card goes at the front.’ Deniz shakes their head. ‘I meant the front. The blue line is still wet.’ Femi looks at the two edges. ‘Let's show each other, not just point.’"
    "Femi and Deniz named the two possible readings."
    :after #("try-square") :pattern "compare the edges with ?thing")

   (Beat "front-reading" "front-reading" deniz.id
    "You slide the card from the middle of the board to the front strip. The side is now clear, as Femi first understood the instruction. The card's corner touches the blue line. When you lift the corner, a small blue smear shows on it. ‘That's my wet paint,’ Deniz says, softly but with feeling. Femi leans in to see."
    "The card moved to the front strip and picked up a blue smear."
    :after #("explain-edges")
    :reveal #(#(card front) #(smear card))
    :pattern "show the front reading to ?thing")

   (Beat "front-result" "front-result" femi.id
    "Femi looks from the clear side to the blue on the card. ‘It did clear the side,’ he says. ‘But I nearly set my square down in the same place.’ Deniz holds up a finger with blue paint on it. They had tested the line before you arrived. Femi nods. ‘I heard a real instruction. I just chose the wrong edge.’"
    "Femi saw the cost of his first reading."
    :after #("front-reading") :pattern "discuss the blue mark with ?thing")

   (Beat "side-reading" "side-reading" deniz.id
    "At Deniz's request, you slide the card from the front strip to the side strip. The wet line is clear again. The blue smear travels with the card; the clean part still gives Femi a place to show the sign. Deniz steps back. ‘That's what I meant by clear.’ Femi, looking from the end of the board, raises his hand."
    "The card moved to the side strip, leaving the front line clear."
    :after #("front-result") :reveal #(#(card side))
    :pattern "show the side reading to ?thing")

   (Beat "side-result" "side-result" femi.id
    "‘The front is clear,’ Femi says, ‘but from this end I can't see all of the side.’ He points to the bit hidden by the card. Deniz comes around and sees it too. ‘Oh. You weren't making that up.’ They both look back at the blue line. Neither reading cleared every edge; the question is which edge needed clearing first."
    "Femi showed that the side position hides part of the side."
    :after #("side-reading") :pattern "view the hidden side with ?thing")

   (Beat "settle-reading" "settle-reading" deniz.id
    "Deniz touches the air above the front line, not the paint. ‘This edge first. It needs time to dry, and anything on it gets blue.’ Femi agrees. He still wants the end of the sign visible. You suggest keeping the front clear while finding another place for the card. ‘Yes,’ Deniz says. ‘That says what I actually wanted.’"
    "The front edge was chosen as the edge that must stay clear."
    :after #("side-result") :pattern "name the needed edge with ?thing")

   (Beat "choose-side" "choose-side" femi.id
    "Femi points to the little shelf at the board's side. ‘The card could stand there. It would be close enough for me to show the sign, though you'll still see it beside that end.’ Deniz is happy to work around it. You choose the shelf. Femi keeps the square in his hand; the card has not moved from the side strip yet."
    "The side shelf was chosen; the card has not moved."
    :after #("settle-reading") :group "card-place"
    :pattern "choose the side shelf with ?thing")

   (Beat "side-align" "side-align" deniz.id
    "You lift the card from the side strip and set it on the little side shelf. Its blue corner faces outward, and the front line stays clear. Femi peers along the board, then shifts his head until he can see both the card and the end of the sign. ‘Close is useful,’ he says. Deniz smiles. ‘And it isn't in my paint.’"
    "The card moved from the side strip to the side shelf."
    :after #("choose-side") :reveal #(#(card shelf))
    :pattern "set the shelf card with ?thing")

   (Beat "side-ready" "side-ready" deniz.id
    "Deniz holds a hand beside the shelf to show Femi where they want the next short line. ‘Could I borrow your square for that?’ they ask. ‘I can keep it clear of the wet blue.’ Femi turns its red face toward them. He wants to see the line made with the card nearby, and he is willing to lend his own tool."
    "Deniz asked to borrow the square for the next line."
    :after #("side-align") :pattern "plan the shelf line with ?thing")

   (Beat "side-end" "side-end" femi.id
    "Femi places his square in Deniz's hand. They feel the round edge with a thumb and hold it above the dry part of the board. The card stays on the side shelf, its blue smear in plain view. ‘Front edge,’ Deniz says, with a smile. ‘That's what I'll say next time.’ Femi steps back to see the sign from the end."
    "Femi lent his square to Deniz."
    :after #("side-ready") :reveal #(#(square.id deniz.id))
    :pattern "lend the square to deniz with ?thing")

   (Beat "choose-tray" "choose-tray" femi.id
    "Femi points to a small tray beside the board. ‘The card could go there. It won't be right beside the sign, but I can bring the tray closer when I want to show it.’ Deniz likes having both edges open. You choose the tray. The card remains on the side strip for now, and Femi still holds his square."
    "The tray was chosen; the card has not moved."
    :after #("settle-reading") :group "card-place"
    :pattern "choose the tray with ?thing")

   (Beat "tray-move" "tray-move" deniz.id
    "You lift the card from the side strip and lay it on the tray. The blue smear faces up. From the end of the board, Femi can now see the whole side, and Deniz has the front line clear for drying. The card is a little farther from the sign. ‘I can bring it over to show you,’ you offer. Femi looks pleased."
    "The card moved from the side strip to the tray."
    :after #("choose-tray") :reveal #(#(card tray))
    :pattern "set the tray card with ?thing")

   (Beat "tray-view" "tray-view" femi.id
    "Femi stands at the end of the board and asks you to point from the tray to the place where the sign will go. He follows your finger. ‘I can see both now. The card will need another trip when we want it close, but that's all right.’ Deniz watches the wet line shine. Femi turns the square in his hand."
    "Femi checked the view from the end of the board."
    :after #("tray-move") :pattern "trace the sign place with ?thing")

   (Beat "tray-end" "tray-end" femi.id
    "‘Would you hold this while I bring the tray over later?’ Femi asks. He places his square in your hand, red face up. It is light and cool. Deniz keeps working beside the clear front edge, and the card stays on the tray with its blue smear showing. Femi looks along the open side once more and gives you a quick smile."
    "Femi lent his square to the visitor."
    :after #("tray-view") :reveal #(#(square.id "pack"))
    :pattern "accept the square from ?thing")

   (Beat "square-story" "square-story" femi.id
    "‘It's mine,’ Femi says of the square. ‘I use it to mark, and I keep it on a hook at home.’ He turns the small tool so you can see its plain red face and rounded edge. ‘I brought it out for this board. If someone needs it, they can ask me.’ His voice is warm, though he looks down as he speaks."
    "Femi described his square and how he lends it."
    :after #("try-square") :pattern "ask ?thing about the square")

   (Beat "paint-story" "paint-story" deniz.id
    "Deniz holds up their blue fingertip. ‘I wanted a line along the front, not blue on everything that comes near it.’ They laugh at their own finger. ‘I tested it, but I didn't tell Femi what I found before I called out.’ They are a painter, and the bright line matters to them. So does being able to explain where it is."
    "Deniz explained why the front line mattered."
    :after #("explain-edges") :pattern "ask ?thing about the paint")

   (Beat "smear-story" "smear-story" deniz.id
    "‘That blue came from the front line,’ Deniz says. ‘We saw it when the card touched there.’ They had expected the paint to be wet, but the mark gave Femi something he could see as well. ‘I can make a fresh card later. For now that little smear tells us which corner did the touching.’ They leave the card where it is."
    "Deniz explained the blue smear on the card."
    :after #("front-result") :pattern "ask ?thing about the smear")

   (Beat "side-story" "side-story" femi.id
    "Femi points from the end of the board. ‘When the card was on the side strip, it hid a bit of this edge from me. I want to show where the sign ends, so that matters.’ He draws a short line in the air with his finger. ‘It doesn't mean the wet front stops being important. It means I had another reason for my guess.’"
    "Femi explained why he noticed the side edge."
    :after #("side-result") :pattern "ask ?thing about the side")

   (Beat "tray-story" "tray-story" deniz.id
    "Deniz taps the rim of the small tray. ‘The card fits here, away from the board. Femi could see the side, and I'd have the front.’ They look at Femi. ‘But it wouldn't be as close to his sign. Someone would have to bring it over when he wants to show it.’ Femi nods; he has heard that part."
    "Deniz described the tray as a place away from the board."
    :after #("settle-reading") :pattern "ask ?thing about the tray")

   (Beat "loan-story" "loan-story" femi.id
    "Femi closes his fingers around the square. ‘I don't mind lending it for this. I want to know who's holding it, that's all.’ He glances at Deniz and then at you. ‘Deniz might need it for another line. Or you might hold it while I bring the card over. Let's decide where the card goes first.’ He keeps the square for the moment."
    "Femi offered a loan after the card's place is chosen."
    :after #("settle-reading") :pattern "ask ?thing about lending")

   (Beat "card-story" "card-story" deniz.id
    "Deniz points out the clean space on the card beside its blue corner. ‘We can still use that bit to show the sign. The blue tells us about the test; it isn't part of the sign.’ Femi squints at it and gives a quick smile. ‘A mark we didn't mean to make.’ Deniz replies, ‘Still, we know where it came from.’"
    "Deniz distinguished the test mark from the sign."
    :after #("settle-reading") :pattern "ask ?thing about the card")
  )
  :rooms [street.id home.id store.id]
  :closed [home.id store.id]
  :cast {femi.id street.id deniz.id street.id}
  :props {square.id femi.id
          board street.id
          front board
          side board
          shelf board
          tray street.id
          card board
          smear None}
  :local {board (Entity "feature" "display board" #("board")
                 "A board for showing where a small sign will go.")
          front (Entity "feature" "front strip" #("front")
                 "The front strip has a fresh blue line.")
          side (Entity "feature" "side strip" #("side")
                "The side strip runs along the end of the board.")
          shelf (Entity "feature" "side shelf" #("shelf")
                 "A little shelf beside the end of the board.")
          tray (Entity "feature" "small tray" #("tray")
                "A small tray beside the board.")
          card (Entity "feature" "sign card" #("card")
                "A card with space to show where the sign will go.")
          smear (Entity "feature" "blue smear" #("smear")
                 "A small smear of blue paint.")}
  :fixtures [square.id board front side shelf tray card smear]
  :open-holders {board "on" front "on" side "on" shelf "on" tray "on" card "on"}
  :aliases {femi.id #("femi")
            deniz.id #("deniz")
            square.id #("square")}
  :answers {"where is the card" card-place
            "where is the square" square-place
            "what does the instruction mean" instruction-state
            "what happened to the card" mark-state
            "what is the plan" plan-state
            "what did the test show" test-state}
  :village v))

(setv common
 #("try the square with femi"
   "where is the square"
   "where is the card"
   "compare the edges with femi"
   "where is the card"
   "show the front reading to deniz"
   "where is the card"
   "what happened to the card"
   "discuss the blue mark with femi"
   "where is the card"
   "show the side reading to deniz"
   "where is the card"
   "view the hidden side with femi"
   "name the needed edge with deniz"))

(setv side-route
 #("where is the card"
   "choose the side shelf with femi"
   "where is the card"
   "set the shelf card with deniz"
   "where is the card"
   "plan the shelf line with deniz"
   "where is the square"
   "lend the square to deniz with femi"
   "where is the square"))

(setv tray-route
 #("where is the card"
   "choose the tray with femi"
   "where is the card"
   "set the tray card with deniz"
   "where is the card"
   "trace the sign place with femi"
   "where is the square"
   "accept the square from femi"
   "where is the square"))

(setv extra
 #("ask femi about the square"
   "ask deniz about the paint"
   "ask deniz about the smear"
   "ask femi about the side"
   "ask deniz about the tray"
   "ask femi about lending"
   "ask deniz about the card"))

(setv walkthroughs
 {"side-end" (+ common side-route)
  "tray-end" (+ common tray-route)})

(setv optional-walkthroughs
 {"side-end" (+ common extra side-route)
  "tray-end" (+ common extra tray-route)})
