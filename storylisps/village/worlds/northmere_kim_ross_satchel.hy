"A wrong turn on Kim's drawing makes two ways home."
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      satchel (v.fact "kim-ross-satchel")
      kim (v.fact "kim-ross")
      aled (v.fact "aled-pond")
      home (v.fact "northmere-29-northmere-lane")
      road (v.fact "northmere-lane")
      board "ross-turn-board"
      ground "ross-turn-ground"
      sheet "ross-turn-sheet"
      stone "ross-turn-stone")

(assert (and (= (get kim.fields "pronouns") "they")
             (= (get aled.fields "pronouns") "he")))
(assert (and (= (get home.fields "access") "family")
             (= (home.one "street") road.id)))
(assert (and (= (satchel.one "owner") kim.id)
             (satchel.allowed? "lend" kim.id)
             (satchel.allowed? "shift" kim.id)))
(assert (and (= (satchel.attribute "base") "cloth")
             (= (satchel.attribute "hue") "blue")))
(assert (and (= (road.attribute "access") "open")
             (in "mirror-turn" (road.targets "joins"))
             (in "basin-edge" (road.targets "joins"))))

(setv entry-room road.id
      anchor-facts #("kim-ross-satchel" "kim-ross" "aled-pond"
                     "northmere-29-northmere-lane" "northmere-lane"))

(defn sheet-place [w]
  (at-item w sheet))

(defn satchel-place [w]
  (at-item w satchel.id))

(defn stone-place [w]
  (at-item w stone))

(defn line-state [w]
  (cond
    (in "mark-map" w.story)
      "Kim's drawing now has a dashed line to Basin Edge. The first line still points to Mirror Turn."
    (in "draw-game" w.story)
      "Kim has made the two lines into a game: one points to Mirror Turn and one to Basin Edge."
    (in "find-junction" w.story)
      "The first line points to Mirror Turn, although Kim meant to draw Basin Edge. It has not been changed."
    True
      "Kim meant to draw a way to Basin Edge. The line has not been checked yet."))

(defn plan-state [w]
  (cond
    (in "game-end" w.story)
      "Kim lent the satchel to you for the game. Its current place may have changed since then."
    (in "map-end" w.story)
      "Kim handed the satchel to Aled for the walk. He accepted it."
    (in "choose-game" w.story)
      "Kim chose a game on the ground. They have not yet lent the satchel."
    (in "choose-map" w.story)
      "Kim chose to make the drawing into a map. They have not yet handed the satchel to Aled."
    (in "offer-plans" w.story)
      "Aled suggested a map; Kim offered a game. Neither plan has been chosen."
    True
      "Kim and Aled have not yet settled on a plan for the drawing."))

(defn mistake-state [w]
  (cond
    (in "find-junction" w.story)
      "Aled followed the first line to Mirror Turn. Kim meant Basin Edge; they found the difference together."
    (in "trace-line" w.story)
      "Aled followed the line and the sheet slipped to the ground. They have not yet worked out the turn."
    True
      "Aled has not yet followed the line on the drawing."))

(setv story-type
  (connected-story
    "Kim's Two Turns"
    road.id
    "A blue satchel bumps against Kim's leg as they point at a drawing on Northmere Lane. ‘That line should get us to Basin Edge,’ they say. Aled follows it with one finger and stops short. ‘Then why have you written Mirror Turn?’ A small sheet of paper rests on a board between them, and the breeze is lifting one corner."
    "Help Kim and Aled find out where the line goes, then make a map or a game of the mistake."
    {"map-end" #("map-and-satchel" "Aled has Kim's satchel for their walk, and the map is on the board.")
     "game-end" #("game-and-satchel" "You have Kim's satchel for the game, and the drawing is on the ground.")}
    #(
      (Beat "notice-drawing" "notice-drawing" kim.id
        "Kim gives the sheet a quick, shy smile. ‘I wanted a little map, not a test. Aled said he could walk with me, and I thought I'd draw the turn before we went.’ Their blue cloth satchel hangs from their hand. Aled bends close to the board. ‘Let me see where your line takes us,’ he says, very quietly."
        "Kim explains why they drew the route."
        :pattern "spot the drawing with ?thing")

      (Beat "trace-line" "trace-line" aled.id
        "Aled follows the pencil line with one finger. ‘Lane, then this turn.’ He turns the sheet to read a name, but a corner catches the breeze. The paper slips off the board and lands on the paving. Aled reaches too late. ‘I thought the board would hold it,’ he says. Kim's quick smile gives way to a sharp ‘Oh!’"
        "Aled turned the sheet; it slipped onto the ground."
        :after #("notice-drawing")
        :reveal #(#(sheet ground))
        :pattern "trace the line with ?thing")

      (Beat "steady-sheet" "steady-sheet" aled.id
        "You crouch with Aled and press a corner of the sheet against the paving. The paper is a little bent, but the writing is still clear. Aled keeps his finger away from the line this time. ‘I was trying to read it the easy way up,’ he says. ‘I didn't see the wind get under it.’ Kim holds the board steady."
        "You and Aled steady the fallen sheet."
        :after #("trace-line")
        :pattern "steady the corner with ?thing")

      (Beat "find-junction" "find-junction" kim.id
        "Kim points from the name Northmere Lane to the two lines at its end. ‘I meant that one,’ they say, pointing to Basin Edge. You follow the pencil mark instead: it reaches Mirror Turn. Aled looks again. ‘I was reading the line you drew, not the one you wanted.’ Kim laughs once. ‘Then the drawing has taken us somewhere else.’"
        "The drawn line leads to Mirror Turn, not Kim's intended Basin Edge."
        :after #("steady-sheet")
        :pattern "find the junction with ?thing")

      (Beat "offer-plans" "offer-plans" kim.id
        "Aled wants a map he can follow beside Kim: a clear new line to Basin Edge, with the first line left in place. Kim has another idea. ‘What if the wrong turn is part of a game? You could follow either line and see where it lands.’ They look at you. The sheet stays on the ground while you decide."
        "Aled proposes a map; Kim proposes a game."
        :after #("find-junction")
        :pattern "weigh the two ideas with ?thing")

      (Beat "choose-map" "choose-map" aled.id
        "‘The map,’ you say. Aled nods, pleased. ‘I'd like to see both lines. Then I won't follow the old one by mistake.’ Kim agrees to draw a new line rather than rub the first one out. They hold the board ready, but neither the sheet nor the satchel moves yet. The breeze makes the loose corner lift against your hand."
        "You chose the map; the sheet remains on the ground."
        :after #("offer-plans") :group "drawing-choice"
        :pattern "choose the map with ?thing")

      (Beat "lift-map" "lift-map" kim.id
        "You lift the sheet by its two bent corners and set it back on the board Kim is holding. Kim turns the board so both of you can read the names. Aled presses one edge with his palm; the sheet stays flat this time. ‘There,’ Kim says. ‘Now I can draw without the paving making a hole in it.’"
        "You moved the sheet from the ground to the board."
        :after #("choose-map")
        :reveal #(#(sheet board))
        :pattern "lift the map with ?thing")

      (Beat "mark-map" "mark-map" kim.id
        "Kim adds a dashed line from Northmere Lane to Basin Edge. The first line still reaches Mirror Turn. ‘A solid line for where my hand went, a dashed one for where I meant to go,’ they say. Aled follows the dashed line with a finger held just above the paper. ‘That's the turn I want,’ he says. No rubbing out is needed."
        "Kim added a dashed route to Basin Edge."
        :after #("lift-map")
        :pattern "draw the dashed route with ?thing")

      (Beat "read-map" "read-map" aled.id
        "Aled starts at Northmere Lane and reads the two names aloud. You point to the dashed line; he follows it to Basin Edge without turning the paper around. ‘Much better,’ he says. Kim asks if he can carry their satchel while they hold the board. He offers a free hand, but waits for Kim to pass it to him."
        "Aled read the new route and offered to carry Kim's satchel."
        :after #("mark-map")
        :pattern "read the dashed route with ?thing")

      (Beat "map-end" "map-end" kim.id
        "Kim puts the satchel into Aled's hand. He takes its firm grip and lets it hang beside his leg while Kim holds the board. ‘Don't let me follow the solid line,’ they say. ‘Not unless we want the long way round.’ Aled smiles. ‘I'll ask which line you mean.’ The sheet remains on the board, both routes visible."
        "Kim handed their satchel to Aled."
        :after #("read-map")
        :reveal #(#(satchel.id aled.id))
        :pattern "hand the satchel to aled with ?thing")

      (Beat "choose-game" "choose-game" kim.id
        "‘The game,’ you say. Kim's face lights up. ‘Good. The mistake gets a turn too.’ Aled is less sure: he wanted a route he could read at a glance. Kim points to the two names. ‘You can still read them. We'll see if a stone can find them first.’ The sheet remains on the ground; the satchel is still in Kim's hand."
        "You chose Kim's game; the sheet remains on the ground."
        :after #("offer-plans") :group "drawing-choice"
        :pattern "choose the game with ?thing")

      (Beat "place-stone" "place-stone" kim.id
        "Kim finds a small stone beside the paving and gives it to you. You set it on the sheet at Northmere Lane, where both lines begin. It holds down the bent paper without covering either name. ‘That's our walker,’ Kim says. Aled crouches to see. The stone is on the drawing now, not in either person's hand."
        "You placed a stone at the start of the drawing."
        :after #("choose-game")
        :reveal #(#(stone sheet))
        :pattern "set the walker with ?thing")

      (Beat "draw-game" "draw-game" kim.id
        "Kim draws a second line to Basin Edge, leaving the first line to Mirror Turn just as it is. At the start they draw a small circle around the stone. ‘Pick a line without saying its name,’ they tell Aled. ‘Then tell us where the walker ends up.’ Aled studies the two marks, his hand resting on his knee."
        "Kim drew the second route and gave Aled a game to try."
        :after #("place-stone")
        :pattern "make the two routes with ?thing")

      (Beat "play-route" "play-route" aled.id
        "Aled points along the first line, then stops at Mirror Turn. ‘That's not Basin Edge.’ Kim grins. ‘No, but you found it.’ You point along the second line and he reads Basin Edge. He looks up at Kim. ‘All right. I can see both, and I can tell you which one I want.’ The stone stays at the start."
        "Aled tried both routes and found their different ends."
        :after #("draw-game")
        :pattern "try the walker with ?thing")

      (Beat "game-end" "game-end" kim.id
        "Kim offers you the blue satchel. ‘Would you hold this for me while I play? It's a loan, not a prize.’ You accept it by the firm grip. Kim is free to crouch beside Aled and point to the first line. ‘My turn to choose,’ they say. The sheet and its little stone stay on the paving between them."
        "Kim lent their satchel to you for the game."
        :after #("play-route")
        :reveal #(#(satchel.id "pack"))
        :pattern "borrow the satchel from ?thing")

      (Beat "ask-satchel" "ask-satchel" kim.id
        "Kim touches the gray trim of the blue cloth satchel. ‘It's mine. I brought it with me, and I can lend it if I want to.’ They smile at Aled. ‘You don't need to guess for me.’ Aled nods. ‘I'd rather you told me.’ Kim says the small bag is light, but the board needs two hands in a breeze."
        "Kim explains that the satchel is theirs to lend."
        :after #("notice-drawing")
        :pattern "ask ?thing about the satchel")

      (Beat "ask-wind" "ask-wind" aled.id
        "‘I turned the paper and the wind caught it,’ Aled says. He shows you with his empty hands how he had lifted one corner. ‘I was so busy reading the name that I didn't notice the rest of the sheet move.’ Kim says the bent corner is still readable. Aled gives them a quick smile. ‘I'll watch the paper as well as the words.’"
        "Aled describes how the paper slipped."
        :after #("trace-line")
        :pattern "ask ?thing about the wind")

      (Beat "ask-names" "ask-names" kim.id
        "Kim points toward the names on the sheet. ‘Both turns join Northmere Lane. I wrote Basin Edge because that's where I meant to go; I wrote Mirror Turn because it's the other way on my little drawing.’ They pause. ‘I didn't mean the names to be a riddle. I just drew the wrong line between them.’ Aled says that makes the mistake easy to see."
        "Kim explains the two named turns."
        :after #("find-junction")
        :pattern "ask ?thing about the names")

      (Beat "ask-map" "ask-map" aled.id
        "Aled runs a finger through the air, not across the paper. ‘If I have a map, I like to read the start and then the end. A line can look right in the middle and still arrive at the wrong name.’ He looks at Kim. ‘I'd keep the first line. It shows us what we noticed, and it might make us look twice.’"
        "Aled explains why he wants both lines on a map."
        :after #("offer-plans")
        :pattern "ask ?thing about reading routes")

      (Beat "ask-game" "ask-game" kim.id
        "‘A game doesn't have to hide the answer,’ Kim says. ‘I like choosing a line and seeing where it goes. We can tell each other the names and still get a surprise if we follow the wrong mark.’ Aled says he wants the names to stay easy to read. ‘Of course,’ Kim answers. ‘I want you to find the end.’"
        "Kim explains the game without hiding either name."
        :after #("offer-plans")
        :pattern "ask ?thing about the game")

      (Beat "ask-witness" "ask-witness" aled.id
        "‘I saw Kim's first line reach Mirror Turn,’ Aled says. ‘At first I thought that was the turn they wanted. Then Kim showed us the other name.’ He taps his own knee. ‘I don't mind being wrong about it. I do mind walking off before asking.’ Kim says they are glad he stopped at the name rather than pretending to know."
        "Aled recalls what he first saw and what Kim explained."
        :after #("find-junction")
        :pattern "ask ?thing what he noticed")
      )
    :rooms [road.id]
    :cast {kim.id road.id aled.id road.id}
    :props {satchel.id kim.id board road.id ground road.id sheet board stone None}
    :local {board (Entity "feature" "the drawing board" #("board")
                    "A small board for holding a sheet flat.")
            ground (Entity "feature" "the paving" #("paving" "ground")
                     "A clear patch of paving beside the lane.")
            sheet (Entity "feature" "the route sheet" #("sheet" "drawing" "map")
                    "A sheet of paper with names and lines drawn on it.")
            stone (Entity "feature" "the walker stone" #("stone" "walker")
                    "A small stone used as a walker on the drawing.")}
    :details {satchel.id "Kim's small blue cloth satchel has gray trim and a firm grip."
              road.id "Northmere Lane is paved, with a low curb. The open lane joins both Mirror Turn and Basin Edge."
              kim.id "Kim has a quick smile and speaks with warmth."
              aled.id "Aled speaks quietly and looks carefully at the drawing."}
    :aliases {kim.id #("kim") aled.id #("aled") satchel.id #("satchel")}
    :fixtures [satchel.id board ground sheet stone]
    :open-holders {board "on" ground "on" sheet "on"}
    :answers {"where is the satchel" satchel-place
              "where is the sheet" sheet-place
              "where is the stone" stone-place
              "what happened to the line" line-state
              "what is the plan" plan-state
              "what did aled follow" mistake-state}
    :village v))

(setv common #("spot the drawing with kim"
               "trace the line with aled"
               "steady the corner with aled"
               "find the junction with kim"
               "weigh the two ideas with kim"))

(setv walkthroughs
  {"map-end"
    (+ common #("choose the map with aled"
                "lift the map with kim"
                "draw the dashed route with kim"
                "read the dashed route with aled"
                "hand the satchel to aled with kim"))
   "game-end"
    (+ common #("choose the game with kim"
                "set the walker with kim"
                "make the two routes with kim"
                "try the walker with aled"
                "borrow the satchel from kim"))})

(setv optional-walkthroughs
  {"map-end"
    (+ common #("ask kim about the satchel"
                "ask aled about the wind"
                "ask kim about the names"
                "ask aled about reading routes"
                "choose the map with aled"
                "lift the map with kim"
                "draw the dashed route with kim"
                "ask aled what he noticed"
                "read the dashed route with aled"
                "hand the satchel to aled with kim"))
   "game-end"
    (+ common #("ask kim about the satchel"
                "ask aled about the wind"
                "ask kim about the names"
                "ask kim about the game"
                "choose the game with kim"
                "set the walker with kim"
                "make the two routes with kim"
                "try the walker with aled"
                "ask aled what he noticed"
                "borrow the satchel from kim"))})
