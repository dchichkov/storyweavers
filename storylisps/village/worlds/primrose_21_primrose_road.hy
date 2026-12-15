"Arno's Road That Turned Into a Game."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      home (v.fact "primrose-21-primrose-road")
      road (v.fact "primrose-road")
      sacha (v.fact "sacha-noel")
      arno (v.fact "arno-noel")
      suri (v.fact "suri-noel")
      shop (v.fact "primrose-cake-shop"))

(assert (= (get home.fields "access") "family"))
(assert (= (road.attribute "access") "open"))
(assert (and (= (get sacha.fields "pronouns") "they")
             (= (get arno.fields "pronouns") "he")
             (= (get suri.fields "pronouns") "she")))
(assert (and (= (home.one "street") road.id)
             (in arno.id (home.targets "residents"))
             (in suri.id (home.targets "residents"))))
(assert (and (in shop.id (road.targets "buildings"))
             (shop.allowed? "manage" sacha.id)
             (= (shop.one "street") road.id)))

(setv entry-room road.id
      anchor-facts #("primrose-21-primrose-road" "primrose-road"
                     "sacha-noel" "arno-noel" "suri-noel"
                     "primrose-cake-shop")
      board "noel-route-board"
      sheet "noel-route-sheet"
      pencil "noel-route-pencil"
      counter "noel-route-counter"
      paving "noel-route-paving"
      tray "noel-route-tray"
      mat "noel-route-mat")

(defn drawing-place [w]
  (at-item w sheet))

(defn counter-place [w]
  (at-item w counter))

(defn drawing-trouble [w]
  (cond
    (in "map-line" w.story)
      "Arno's first blue line put the house on the wrong side of the path. The new line turns toward the real house."
    (in "game-ring" w.story)
      "Arno's first blue line put the house on the wrong side of the path. A pencil ring now makes that wrong turn a place in the game."
    (in "compare-house" w.story)
      "The blue house is on the wrong side of the path in Arno's drawing. The real house has not moved."
    (in "test-sheet" w.story)
      "Suri found that the blue turn and the house do not seem to match. Sacha has not yet compared them."
    True
      "Arno has noticed a surprising turn in his drawing. He has not yet tested it against the path."))

(defn route-plan [w]
  (cond
    (in "map-end" w.story)
      "The drawing is a map with a new turn; the counter stays with it on the tray."
    (in "game-end" w.story)
      "The drawing is a game with a ring at the wrong turn; Suri's counter is on the mat."
    (in "map-place" w.story)
      "The new map is on the tray. It can be read from the public path."
    (in "game-place" w.story)
      "The game drawing is on the mat. Its wrong turn is part of the game."
    (in "map-line" w.story)
      "The new map line is drawn, but the sheet has not yet been moved to the tray."
    (in "game-ring" w.story)
      "The game ring is drawn, but the sheet has not yet been moved to the mat."
    (in "choose-map" w.story)
      "Arno chose a map. The choice itself did not move the sheet or add a line."
    (in "choose-game" w.story)
      "Arno chose a game. The choice itself did not move the sheet or add a ring."
    (in "offer-ways" w.story)
      "Arno can make a map with a new turn or a game using the wrong turn. He has not chosen yet."
    True
      "The family has not yet decided what to make of the drawing."))

(defn suri-seeing [w]
  (cond
    (in "game-step" w.story)
      "Suri first saw the blue turn miss the house. Later she moved the counter onto the mat as part of the game."
    (in "map-follow" w.story)
      "Suri first saw the blue turn miss the house. Later she followed the new pencil line with her finger."
    (in "test-sheet" w.story)
      "Suri saw that the blue turn and the house did not seem to match. That was before any new line or game ring."
    True
      "Suri has not yet tested the drawing against the house."))

(defn line-use [w]
  (cond
    (in "map-line" w.story)
      "The old blue turn is still there. A pencil line gives the map a different turn toward the house."
    (in "game-ring" w.story)
      "The old blue turn is still there. The pencil ring makes its end a place to stop in the game."
    (in "compare-house" w.story)
      "The blue turn points to the wrong side of the path, not to the house."
    True
      "The blue line has not yet been compared with the real path."))

(setv story-type
  (connected-story
    "Arno's Road That Turned Into a Game"
    road.id
    "On Primrose Road, Arno points at a blue turn in his drawing and says, ‘That can't be our house!’ Suri puts a finger on the turn. Sacha holds a little board steady outside 21 Primrose Road, with a sheet and a pencil on it. The real front path is beside them; the house door stays shut. A tray and a mat lie nearby, brought out for the drawing."
    "Help the family test Arno's surprising turn, then make either a useful map or a game from it."
    {"map-end" #("new-turn-map" "The map rests on the tray with its counter on the new turn.")
     "game-end" #("wrong-turn-game" "The game rests on the mat, with its counter beside the sheet.")}

    #((Beat "hear-arno" "hear-arno" arno.id
       "Arno puts his left hand over the blue house, then takes it away. ‘I drew the road first. I thought the little turn would take us home, but look where I've put the house.’ The pencil rolls against the edge of Sacha's board. Arno catches it and leaves it there. ‘Can we try my line before I rub anything out?’"
       "Arno wants to test his drawing before changing it."
       :pattern "listen to ?thing explain the drawing")

      (Beat "test-sheet" "test-sheet" suri.id
       "Suri asks for the sheet to be low enough for her to reach. You hold one corner while she lifts it off the board and sets it on a clear patch of paving. She follows the blue line with a finger and looks up at the house. ‘There?’ she asks, pointing away from the front path. Arno's quick smile goes still."
       "Suri moved the sheet to the paving and tested the turn."
       :after #("hear-arno")
       :reveal #(#(sheet paving))
       :pattern "test the drawing with ?thing")

      (Beat "compare-house" "compare-house" sacha.id
       "Sacha crouches beside the sheet, their boots close to the paving. ‘The road is right here, and our path comes off this side. Arno's little blue house is on the other side of his path.’ Arno looks from the paper to the shut front door. ‘I turned it round in my head,’ he says. Sacha smiles. ‘That happens to me, too.’"
       "Sacha compared the drawing with the real house and path."
       :after #("test-sheet")
       :pattern "compare the house with ?thing")

      (Beat "mark-turn" "mark-turn" arno.id
       "Arno offers you a small wooden counter from the board. You set it on the sheet at the blue turn, so nobody has to cover the line with a hand. Suri leans over it. ‘Tiny house?’ she asks. ‘Not quite,’ Arno says. ‘It's where my pencil went the wrong way.’ She gives the counter a very small tap."
       "The visitor placed the counter on the sheet at the wrong turn."
       :after #("compare-house")
       :reveal #(#(counter sheet))
       :pattern "mark the wrong turn with ?thing")

      (Beat "hear-suri" "hear-suri" suri.id
       "Suri puts both hands on her knees and looks at the counter. ‘I can jump there,’ she says. Arno points out that it is only a little piece of wood, not a jumping place. She hops once beside the paving anyway, her boots making a quick double sound. ‘A pretend jump,’ Sacha says. Suri nods. ‘A big pretend jump.’"
       "Suri wants a jumping place in a game."
       :after #("mark-turn")
       :pattern "hear ?thing suggest a jump")

      (Beat "offer-ways" "offer-ways" sacha.id
       "Sacha looks at Arno. ‘You could add a line that turns toward the house. Or the wrong turn could be a stop in Suri's game.’ Arno likes the idea of a map someone can follow, but Suri is already making her fingers jump. ‘Both sound good,’ he says. ‘I only have one sheet. Please help me choose what goes on it.’"
       "Sacha offered a map and a game as different uses for the sheet."
       :after #("hear-suri")
       :pattern "weigh the two ideas with ?thing")

      (Beat "old-line" "old-line" arno.id
       "Arno shows you how he made the first line, drawing in the air without touching the sheet. ‘I started at the road and kept thinking about getting home. Then I turned the paper to reach the other side, and I forgot I'd turned it.’ He laughs at his own hand. ‘My pencil knew which way it was going. I didn't.’"
       "Arno described how he made the mistaken turn."
       :after #("compare-house")
       :pattern "ask ?thing how the line went wrong")

      (Beat "small-jump" "small-jump" suri.id
       "Suri holds two fingers just above the paving. ‘These are my boots,’ she says. They jump once, then one finger falls over. Suri makes it stand again and gives you a steady look. ‘Tired boot.’ Arno laughs, and she makes the other finger wait for it. She does not need the sheet or the counter to show you."
       "Suri showed a small pretend jump with her fingers."
       :after #("hear-suri")
       :pattern "watch ?thing show the tiny boots")

      (Beat "sacha-memory" "sacha-memory" sacha.id
       "Sacha remembers the moment when Suri first pointed away from the path. ‘I was about to say the drawing looked right,’ they admit. ‘She made me look up at the house instead of only looking down at the paper.’ Suri gives a big smile at being named. Arno says he is glad nobody rubbed out the blue turn before they noticed it."
       "Sacha remembered how Suri made them compare paper and house."
       :after #("compare-house")
       :pattern "ask ?thing about the first look")

      (Beat "choose-map" "choose-map" arno.id
       "You suggest the map, and Arno nods. ‘I want someone to be able to find our path from the road.’ Suri asks whether a finger can still travel on it. ‘Yes,’ he says, ‘but this time it will go toward the house.’ The sheet stays on the paving, and the counter stays on the blue turn. Arno reaches toward the pencil."
       "Arno chose to make a map; nothing moved yet."
       :after #("offer-ways")
       :group "drawing-choice"
       :pattern "choose a map with ?thing")

      (Beat "map-line" "map-line" arno.id
       "Arno holds the board steady while you use the pencil to add a line on the sheet. It leaves the blue turn and bends toward the side where the real front path is. You return the pencil to the board. The blue line is still visible underneath. ‘Now I can see my mistake and the way home,’ Arno says."
       "The visitor drew a new pencil turn on the map."
       :after #("choose-map")
       :pattern "draw the home turn with ?thing")

      (Beat "map-place" "map-place" arno.id
       "You lift the sheet by two corners, with Arno keeping the counter from sliding. Together you set the sheet on the little tray beside the path, leaving the counter on the paper. The tray holds the sheet flat enough to read. Suri peers over its edge. The clear patch of paving where she first set the drawing is empty again."
       "The visitor and Arno moved the map and counter onto the tray."
       :after #("map-line")
       :reveal #(#(sheet tray))
       :pattern "settle the map with ?thing")

      (Beat "map-follow" "map-follow" suri.id
       "Suri starts a finger at the edge of the sheet. At the counter she pauses, then follows the new pencil line instead of the blue one. She looks up at the house and makes her finger stop. ‘Home!’ she says. Arno bends down beside her. ‘Yes. You found the new turn.’ Sacha's smile is quick and quiet."
       "Suri followed the new map line toward the house."
       :after #("map-place")
       :pattern "follow the new turn with ?thing")

      (Beat "map-tell" "map-tell" sacha.id
       "You point out the old blue turn and the new pencil line to Sacha. They follow your hand, then look at the front path. ‘I can tell which line to use now,’ they say. Arno asks whether the old mark should stay. ‘I like seeing where you changed your mind,’ Sacha says. The counter remains at the turn on the sheet."
       "The visitor showed Sacha how to read the corrected map."
       :after #("map-follow")
       :pattern "show the map turn to ?thing")

      (Beat "map-end" "map-end" arno.id
       "Arno rests one hand on the edge of the tray, pleased that the paper lies flat. Suri sends a finger along the pencil line once more, slowly enough to stop at the counter. The house stands beyond the path just as it did before. Arno looks up at it and says softly, ‘It's very good at staying in one place.’"
       "Arno finished the map with the sheet and counter on the tray."
       :after #("map-tell")
       :pattern "finish the map beside ?thing")

      (Beat "choose-game" "choose-game" arno.id
       "You suggest keeping the wrong turn for a game. Arno looks at Suri's eager face and nods. ‘All right. The blue turn can be a place where you stop, and then you get a pretend jump.’ Suri claps once. The sheet is still on the paving, with the counter on it; nobody has drawn the game place yet."
       "Arno chose to make a game; nothing moved yet."
       :after #("offer-ways")
       :group "drawing-choice"
       :pattern "choose a game with ?thing")

      (Beat "game-ring" "game-ring" arno.id
       "Arno steadies the board while you use the pencil to draw a ring around the end of the blue turn. You put the pencil back on the board. ‘That's the stop,’ Arno says. ‘When you get there, your finger gets one big pretend jump.’ Suri tries the words out: ‘Big jump!’ The wrong blue line remains inside the game."
       "The visitor drew a game ring around the wrong turn."
       :after #("choose-game")
       :pattern "ring the game stop with ?thing")

      (Beat "game-place" "game-place" suri.id
       "Suri holds one corner of the sheet while you lift the other. Arno watches the counter, and together you set the paper on the mat beside the path. The counter stays on the sheet. The mat gives Suri room to put her hands down beside it. ‘My turn first?’ she asks. Arno says she can show everyone how the jump works."
       "The visitor and Suri moved the game sheet and counter onto the mat."
       :after #("game-ring")
       :reveal #(#(sheet mat))
       :pattern "settle the game with ?thing")

      (Beat "game-step" "game-step" suri.id
       "Suri pushes the counter along the blue line to the pencil ring. Her two fingers make a high little jump over the edge of the paper, and she moves the counter onto the mat beside the sheet. ‘It landed!’ she says. Arno looks surprised, then grins. ‘I thought the jump would stay on the paper. Yours goes farther.’"
       "Suri played the jump and moved the counter onto the mat."
       :after #("game-place")
       :reveal #(#(counter mat))
       :pattern "play the jumping turn with ?thing")

      (Beat "game-tell" "game-tell" sacha.id
       "You show Sacha where the blue line ends and where Suri's counter landed on the mat. They put two fingers near the ring and make them jump without touching the counter. ‘I think I can play that,’ they say. Suri points to the paper. ‘Start there!’ Arno explains that a player gets one pretend jump at the ring."
       "The visitor showed Sacha the game stop and the counter's landing place."
       :after #("game-step")
       :pattern "show the game jump to ?thing")

      (Beat "game-end" "game-end" arno.id
       "Arno sits beside the mat and lets Suri have another turn with her fingers. The sheet stays on the mat, and the counter stays beside it while she shows him her jump. Sacha watches the two small fingers land. Arno gives the real house a look and says softly, ‘It didn't even have to jump.’"
       "Arno finished the game with the sheet and counter on the mat."
       :after #("game-tell")
       :pattern "finish the game beside ?thing"))

    :rooms [road.id home.id]
    :closed [home.id]
    :cast {sacha.id road.id arno.id road.id suri.id road.id}
    :props {board road.id sheet board pencil board counter board
            paving road.id tray road.id mat road.id}
    :local {board (Entity "feature" "the drawing board" #("board")
                    "A little board brought outside for drawing.")
            sheet (Entity "feature" "the drawing sheet" #("sheet" "drawing")
                    "A sheet of paper with a blue road, a turn and a little house.")
            pencil (Entity "feature" "the drawing pencil" #("pencil")
                     "A pencil resting on the board when it is not being used.")
            counter (Entity "feature" "the wooden counter" #("counter")
                      "A small wooden counter, easy to move with a finger.")
            paving (Entity "feature" "the clear paving" #("paving" "patch")
                     "A clear patch of paving beside the public path.")
            tray (Entity "feature" "the little tray" #("tray")
                   "A little tray brought outside, wide enough for the drawing.")
            mat (Entity "feature" "the play mat" #("mat")
                  "A small mat brought outside, with room for a sheet and a counter.")}
    :fixtures [board sheet pencil counter paving tray mat]
    :open-holders {board "on" sheet "on" paving "on" tray "on" mat "on"}
    :aliases {sacha.id #("sacha") arno.id #("arno") suri.id #("suri")}
    :answers {"where is the drawing" drawing-place
              "where is the counter" counter-place
              "what is wrong with the drawing" drawing-trouble
              "what is the plan" route-plan
              "what did suri see" suri-seeing
              "where does the blue line lead" line-use}
    :village v))

(setv common
  #("listen to arno explain the drawing"
    "where is the drawing"
    "test the drawing with suri"
    "where is the drawing"
    "compare the house with sacha"
    "where is the counter"
    "mark the wrong turn with arno"
    "where is the counter"
    "hear suri suggest a jump"
    "weigh the two ideas with sacha"))

(setv map-route
  #("choose a map with arno"
    "what is the plan"
    "draw the home turn with arno"
    "where is the drawing"
    "settle the map with arno"
    "where is the drawing"
    "follow the new turn with suri"
    "show the map turn to sacha"
    "finish the map beside arno"))

(setv game-route
  #("choose a game with arno"
    "what is the plan"
    "ring the game stop with arno"
    "where is the drawing"
    "settle the game with suri"
    "where is the drawing"
    "where is the counter"
    "play the jumping turn with suri"
    "where is the counter"
    "show the game jump to sacha"
    "finish the game beside arno"))

(setv walkthroughs
  {"map-end" (+ common map-route)
   "game-end" (+ common game-route)})

(setv optional-walkthroughs
  {"map-end"
    (+ common
       #("ask arno how the line went wrong"
         "watch suri show the tiny boots"
         "ask sacha about the first look"
         "what did suri see")
       map-route)
   "game-end"
    (+ common
       #("ask sacha about the first look"
         "watch suri show the tiny boots"
         "ask arno how the line went wrong"
         "where does the blue line lead")
       game-route)})
