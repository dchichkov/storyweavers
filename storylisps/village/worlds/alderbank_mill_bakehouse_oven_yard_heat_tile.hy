"Salim's Line and Mara's Tile."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      tile (v.fact "mill-bakehouse-oven-yard-heat-tile")
      bakehouse (v.fact "mill-bakehouse")
      yard (v.fact "mill-bakehouse-oven-yard")
      road (v.fact "miller-row")
      salim (v.fact "salim-dari")
      mara (v.fact "mara-venn"))

(assert (= (tile.one "owner") bakehouse.id))
(assert (and (= (tile.attribute "base") "clay")
             (= (tile.attribute "face") "plain")
             (tile.allowed? "shift" salim.id)))
(assert (= (get yard.fields "access") "staff"))
(assert (and (= (get salim.fields "pronouns") "he")
             (= (get mara.fields "pronouns") "she")))
(assert (and (= (road.attribute "access") "open")
             (= (yard.one "street") road.id)
             (= (mara.one "works-at") bakehouse.id)))

(setv entry-room road.id
      anchor-facts #("mill-bakehouse-oven-yard-heat-tile"
                     "mill-bakehouse" "mill-bakehouse-oven-yard"
                     "miller-row" "salim-dari" "mara-venn")
      shelf "tile-lesson-yard-shelf"
      tray "tile-lesson-tray"
      board "tile-lesson-board"
      strip "tile-lesson-paper-strip"
      cloth "tile-lesson-cloth")

(defn tile-place [w] (at-item w tile.id))
(defn strip-place [w] (at-item w strip))

(defn face-state [w]
  (cond
    (= (.get w.positions tile.id) shelf)
      "The tile is on the high shelf in the yard; you can't see its face from the street."
    (= (.get w.positions strip) tile.id)
      "The paper covers part of the tile's face. The round cream edge is still visible."
    True
      "The tile's plain cream face is visible. The dark line is on the paper, not the tile."))

(defn try-state [w]
  (cond
    (in "slide-test" w.story)
      "Salim first covered the face with the paper. Later he slid the tile out from under it."
    (in "lift-test" w.story)
      "Salim first covered the face with the paper. Later you lifted the paper away."
    (in "first-try" w.story)
      "Salim laid the paper over the tile to compare them, covering the face he wanted to see."
    (in "bring-tile" w.story)
      "Salim has brought the tile out, but he hasn't tried his comparison yet."
    True
      "Salim has seen the line on the paper. He hasn't brought out the tile."))

(defn prediction-state [w]
  (cond
    (in "lift-test" w.story)
      "You predicted a line on the tile. When you lifted the paper, the face was plain."
    (in "slide-test" w.story)
      "You predicted a plain face. When Salim slid the tile out, the face was plain."
    (in "predict-line" w.story)
      "You predicted a line on the tile; the paper is still covering part of it."
    (in "predict-plain" w.story)
      "You predicted a plain face; the paper is still covering part of it."
    True
      "You haven't made a prediction about the face."))

(defn teaching-state [w]
  (cond
    (in "frame-test" w.story)
      "Mara asked you to predict what would be under the paper, then find out by moving the paper or the tile."
    (in "first-try" w.story)
      "Salim's first comparison covered the face. Mara has not yet set the next test."
    (in "invite-mara" w.story)
      "Mara has agreed to show Salim how she compares the paper and the tile."
    True
      "Mara has not yet begun the lesson."))

(defn cloth-place [w] (at-item w cloth))

(setv story-type
  (connected-story
    "Salim's Line and Mara's Tile"
    road.id
    "A strip of paper blows onto a board on Miller Row. Salim catches it with one broad hand. A dark line runs across a drawing of an oval. ‘That looks like the tile!’ he says. ‘Does it have a line too?’ Mara, the baker, comes to see. She speaks softly, but Salim falls quiet to listen. A tray and a clean cloth stand beside the board."
    "Help Mara teach Salim to compare the drawing with the bakehouse tile."
    {"shelf-end" #("tile-on-shelf" "The tile is back on its high shelf in the Oven Yard.")
     "board-end" #("tile-on-board" "For now, the tile rests on the board outside.")}

    #(
      (Beat "notice-line" "notice-line" salim.id
        "Salim holds the paper flat against the board. ‘I saw this line and thought the tile might have one too. I was ready to ask for a repair.’ He gives a quick smile, then looks at the drawing again. ‘It's only a drawing, isn't it? Still, I'd like to know what the real face looks like.’ The paper stays on the board."
        "Salim wants to compare the drawing with the tile."
        :pattern "notice the line with ?thing")

      (Beat "invite-mara" "invite-mara" mara.id
        "Mara bends beside the board. ‘I use that tile for a test,’ she says. ‘Let me show you how I'd compare it with this.’ Her voice is soft, and Salim leans in to hear. He starts to speak, then stops. Mara taps the paper beside the dark line. ‘First we need the real thing, not just a drawing.’"
        "Mara agrees to teach the comparison."
        :after #("notice-line")
        :pattern "invite ?thing to teach")

      (Beat "bring-tile" "bring-tile" salim.id
        "Salim goes into the Oven Yard and brings the tile from its high shelf. He sets the cream clay oval on the tray outside, within reach of both of you. Its round edge catches the soft light. ‘There,’ he says. ‘Now I can put the drawing right against it.’ Mara watches his hands but lets him try first."
        "Salim brought the tile from its shelf to the tray."
        :after #("invite-mara")
        :reveal #(#(tile.id tray))
        :pattern "ask ?thing to bring the tile")

      (Beat "first-try" "first-try" salim.id
        "Salim lays the paper on top of the tile, with the drawn oval over the real one. ‘The shapes match,’ he says. Then he bends lower. ‘Oh. I can't see the face now.’ The dark line is easy to see, but it is on the paper. Mara smiles. ‘Your first try has given us a better question.’"
        "Salim's first comparison covered part of the tile's face."
        :after #("bring-tile")
        :reveal #(#(strip tile.id))
        :pattern "watch ?thing compare the shapes")

      (Beat "frame-test" "frame-test" mara.id
        "Mara points to the covered face. ‘What do you think we'll find under that paper? A line, or a plain face?’ Salim wants to lift it at once, but she raises a finger. ‘Let our visitor make a prediction first. Then we can move the paper, or slide the tile out. Either way, look at what stays where.’"
        "Mara asks for a prediction before the next move."
        :after #("first-try")
        :pattern "hear the next test from ?thing")

      (Beat "predict-line" "predict-line" mara.id
        "You predict that a line will appear on the tile when the paper is lifted. Salim nods. ‘That's what I thought when I saw the drawing.’ Mara doesn't tell either of you the answer. She points to the free end of the strip and asks you to lift it onto the board when you're ready. Nothing has moved yet."
        "You predicted a line and chose to lift the paper."
        :after #("frame-test") :group "tile-prediction"
        :pattern "predict a line with ?thing")

      (Beat "lift-test" "lift-test" mara.id
        "You lift the strip by its end and lay it on the board. The dark line travels with the paper. On the tray, the tile has a plain cream face. Salim brings his eyes close, then looks back at the strip. ‘I was looking at the line in the drawing all along.’ Mara lets him take his time."
        "You moved the paper to the board and exposed the plain face."
        :after #("predict-line")
        :reveal #(#(strip board))
        :pattern "lift the paper with ?thing")

      (Beat "lift-compare" "lift-compare" salim.id
        "Salim points from the paper to the tile without touching either. ‘The line went with the paper. My guess was wrong.’ He laughs at himself, then looks at you. ‘Yours too. We can both see it now.’ Mara asks where he would look if he wanted to check the other side; he turns his hand over to show her."
        "Salim compared the exposed face with the line on the paper."
        :after #("lift-test")
        :pattern "compare the line with ?thing")

      (Beat "shelf-end" "shelf-end" salim.id
        "Salim lifts the tile from the tray and takes it back to the high shelf in the Oven Yard. When he returns, the paper is still on the board outside. ‘I nearly went looking for a repair before I looked at the tile,’ he says. Mara gives him the quiet smile he has learned to wait for."
        "Salim returned the tile to its yard shelf."
        :after #("lift-compare")
        :reveal #(#(tile.id shelf))
        :pattern "send the tile back with ?thing")

      (Beat "predict-plain" "predict-plain" mara.id
        "You predict that the tile has a plain face under the paper. Salim is not so sure. ‘The line in the drawing looked real enough to me.’ Mara suggests a different move: leave the paper where it is for a moment and ask Salim to slide the tile out. He puts a hand near the edge but waits. Nothing has moved yet."
        "You predicted a plain face and chose to slide the tile."
        :after #("frame-test") :group "tile-prediction"
        :pattern "predict a plain face with ?thing")

      (Beat "slide-test" "slide-test" salim.id
        "Salim holds the paper lightly and slides the tile from under it onto the board. He leaves the paper on the tray. The line stays with the paper; the tile's cream face is plain. ‘You were right,’ he says. He looks from one to the other, then takes his hand away so you can see both."
        "Salim moved the tile to the board and left the strip on the tray."
        :after #("predict-plain")
        :reveal #(#(strip tray) #(tile.id board))
        :pattern "ask ?thing to slide the tile")

      (Beat "slide-compare" "slide-compare" salim.id
        "Salim points to the paper on the tray. ‘I thought that line might be on the tile. When I moved the tile, it didn't come with it.’ Mara asks him what made his first try difficult. He looks at the board, then at her. ‘I put the drawing right over the thing I wanted to see.’"
        "Salim recognized that his first try hid the face."
        :after #("slide-test")
        :pattern "trace the result with ?thing")

      (Beat "board-end" "board-end" mara.id
        "Mara looks at the tile on the board. ‘Leave it there for a little while,’ she says to Salim. ‘I want to show you the round edge too.’ He rests his hands at his sides instead of reaching for it. The paper remains on the tray, its dark line separate from the plain face they can now see."
        "Mara and Salim leave the tile on the board for another look."
        :after #("slide-compare")
        :pattern "leave the tile for ?thing")

      (Beat "drawing-story" "drawing-story" salim.id
        "Salim points at the line in the drawing. ‘I saw it before I saw the tile, and my hands were already thinking about a repair.’ He opens and closes one hand, grinning. ‘I'm used to looking for a line in wood. Clay is another thing. I should have looked before deciding what the line meant.’"
        "Salim explains why the drawing caught his attention."
        :after #("notice-line")
        :pattern "ask ?thing about the drawing")

      (Beat "quiet-lesson" "quiet-lesson" mara.id
        "Mara says, ‘I don't need to speak loudly to show someone a thing. I do need them to give me a little time.’ She glances at Salim, who puts a hand over his mouth and then laughs. ‘You have it,’ he says. Mara taps the edge of the board. ‘Good. Watch the place as well as the thing.’"
        "Mara asks Salim for time to show him."
        :after #("invite-mara")
        :pattern "ask ?thing about teaching")

      (Beat "shelf-memory" "shelf-memory" salim.id
        "Salim describes taking the tile from the high shelf earlier. ‘It was ready where it belonged. I brought it out because Mara wanted to show us the real face.’ He holds his hands apart to show its oval shape. ‘It's light enough for me to carry in one hand, but I set it down to look at it.’"
        "Salim describes bringing the tile from its shelf."
        :after #("bring-tile")
        :pattern "ask ?thing about the shelf")

      (Beat "first-memory" "first-memory" mara.id
        "‘When Salim laid the drawing over the tile, he could compare the shapes,’ Mara says. ‘But he covered the very face he wanted to check.’ Salim makes a face. ‘I gave myself one answer and lost the other.’ Mara nods. ‘That's why I changed the lesson. We needed to find out what was underneath.’"
        "Mara explains how Salim's first try changed the lesson."
        :after #("first-try")
        :pattern "ask ?thing about the first try")

      (Beat "edge-lesson" "edge-lesson" mara.id
        "Mara draws an oval in the air with one finger. ‘The edge and the face aren't the same place. You might see the edge while something lies over the face.’ Salim follows her finger. ‘So seeing cream at the side wouldn't tell me what was in the middle?’ ‘That's right,’ she says. ‘Look at the part you mean.’"
        "Mara distinguishes the tile's edge from its face."
        :after #("frame-test")
        :pattern "ask ?thing about the edge")

      (Beat "place-lesson" "place-lesson" salim.id
        "‘A thing can look different just because something else is in front of it,’ Salim says. He holds one palm over the other, leaving a little of the lower hand showing. ‘If I move one hand, I should notice which hand I moved.’ Mara smiles. ‘And notice what you can see afterward, not just what you expected.’"
        "Salim practices thinking about a cover and what moves."
        :after #("frame-test")
        :pattern "try the hand lesson with ?thing")

      (Beat "cloth-arrange" "cloth-arrange" mara.id
        "Mara asks you to spread the clean cloth along the far edge of the board. You smooth it there, leaving the rest of the board free. ‘I like having a clean place ready,’ she says. Salim runs a finger along the board beside it. ‘A place for a thing isn't the same as the thing itself, either.’"
        "You placed the clean cloth at the edge of the board."
        :after #("frame-test")
        :reveal #(#(cloth board))
        :pattern "arrange the cloth with ?thing")

      (Beat "lesson-voice" "lesson-voice" mara.id
        "Salim tells Mara, ‘You let me try before you told me what I'd missed.’ She answers, ‘You gave me something useful to teach from.’ He starts to answer, then waits while she adds, ‘Next time I might ask you to point first.’ Salim grins. ‘And I might listen before my hands start work.’"
        "Mara and Salim talk about giving each other a turn."
        :after #("frame-test")
        :pattern "listen to the lesson with ?thing")
    )

    :rooms [road.id yard.id]
    :closed [yard.id]
    :cast {salim.id road.id mara.id road.id}
    :props {tile.id shelf
            shelf yard.id
            tray road.id
            board road.id
            strip board
            cloth road.id}
    :local {
      shelf (Entity "feature" "the high yard shelf" #("yard shelf" "shelf")
                    "A high shelf in the Oven Yard.")
      tray (Entity "feature" "the small tray" #("tray")
                   "A small tray outside on Miller Row.")
      board (Entity "feature" "the board" #("board")
                    "A flat board with room for a few things.")
      strip (Entity "feature" "the paper strip" #("paper" "strip")
                    "A strip of paper with an oval drawing and a dark line.")
      cloth (Entity "feature" "the clean cloth" #("cloth")
                    "A clean cloth with a soft edge.")}
    :fixtures [tile.id shelf tray board strip cloth]
    :open-holders {shelf "on" tray "on" board "on" tile.id "on"}
    :aliases {salim.id #("salim") mara.id #("mara") tile.id #("tile" "heat tile")}
    :answers {"where is the heat tile" tile-place
              "where is the paper strip" strip-place
              "what can they see" face-state
              "what did salim try" try-state
              "what did i predict" prediction-state
              "what does mara teach" teaching-state
              "where is the cloth" cloth-place}
    :village v))

(setv common
  #("notice the line with salim"
    "invite mara to teach"
    "where is the heat tile"
    "what can they see"
    "ask salim to bring the tile"
    "where is the heat tile"
    "what can they see"
    "watch salim compare the shapes"
    "where is the paper strip"
    "what can they see"
    "hear the next test from mara"))

(setv line-route
  #("predict a line with mara"
    "what did i predict"
    "lift the paper with mara"
    "where is the paper strip"
    "what can they see"
    "what did i predict"
    "compare the line with salim"
    "send the tile back with salim"))

(setv plain-route
  #("predict a plain face with mara"
    "what did i predict"
    "ask salim to slide the tile"
    "where is the paper strip"
    "what can they see"
    "what did i predict"
    "trace the result with salim"
    "leave the tile for mara"))

(setv walkthroughs
  {"shelf-end" (+ common line-route)
   "board-end" (+ common plain-route)})

(setv optional-walkthroughs
  {"shelf-end"
   (+ common
      #("ask salim about the drawing"
        "ask mara about teaching"
        "ask salim about the shelf"
        "ask mara about the first try"
        "ask mara about the edge"
        "try the hand lesson with salim"
        "arrange the cloth with mara"
        "where is the cloth"
        "listen to the lesson with mara")
      line-route)
   "board-end"
   (+ common
      #("ask mara about the first try"
        "ask mara about the edge"
        "try the hand lesson with salim"
        "arrange the cloth with mara")
      plain-route)})
