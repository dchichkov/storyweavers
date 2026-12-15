"A wrong turn on paper gives three neighbors a new route to follow."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      wash (v.fact "nettle-washhouse")
      street (v.fact "nettle-end")
      yard (v.fact "nettle-washhouse-drying-yard")
      mika (v.fact "mika-north")
      jay (v.fact "jay-north")
      safa (v.fact "safa-ames")
      table "wash-route-table"
      sheet "wash-route-sheet"
      marker "wash-route-marker"
      inside "wash-route-inside-square"
      outside "wash-route-outside-square"
      board "wash-route-board"
      mat "wash-route-mat")

(assert (and (= (get wash.fields "access") "public")
             (= (get wash.fields "use") "laundry")))
(assert (and (= (get yard.fields "setting") "outside")
             (= (yard.one "building") wash.id)))
(assert (wash.allowed? "manage" mika.id))
(assert (and (= (get mika.fields "pronouns") "they")
             (= (get jay.fields "pronouns") "they")
             (= (get safa.fields "pronouns") "she")
             (< (get safa.fields "age") (get jay.fields "age"))
             (< (get jay.fields "age") (get mika.fields "age"))))
(assert (and (= (street.attribute "access") "open")
             (= (wash.one "street") street.id)
             (in "pond-walk" (street.targets "joins"))))

(setv entry-room street.id
      anchor-facts #("nettle-washhouse" "nettle-end"
                     "nettle-washhouse-drying-yard"
                     "mika-north" "jay-north" "safa-ames"))

(defn paper-place [w]
  (at-item w sheet))

(defn marker-place [w]
  (at-item w marker))

(defn drawing-state [w]
  (cond
    (in "map-mark" w.story)
      "The wrong yard dot is crossed out. The map now shows the yard outside the washhouse outline."
    (in "game-turn" w.story)
      "The wrong yard dot is crossed out. A new game line leads to an outside yard dot."
    (in "safa-finds" w.story)
      "Safa found the yard dot inside the washhouse outline, although the drying yard is outside. The dot has not yet been corrected."
    (in "test-line" w.story)
      "The drawn line led to a dot inside the washhouse outline. Nobody has corrected it yet."
    True
      "Mika's drawing has a washhouse outline and a line to a yard dot. The line has not yet been tested."))

(defn choice-state [w]
  (cond
    (in "choose-map" w.story)
      "Mika and the others chose a map. The choice alone did not move the paper."
    (in "choose-game" w.story)
      "Jay and the others chose a game. The choice alone did not move the paper."
    (in "compare" w.story)
      "The group can make either a map or a game from the drawing."
    True
      "The group has not yet compared what to do with the drawing."))

(defn test-state [w]
  (cond
    (in "game-test" w.story)
      "In the game test, the marker followed the new line to the outside square."
    (in "map-mark" w.story)
      "The marker is on the outside square after the map was corrected."
    (in "test-line" w.story)
      "The first test led the marker to the inside square."
    True
      "The marker has not yet followed the drawn line."))

(defn safa-state [w]
  (if (in "safa-finds" w.story)
    "Safa noticed that the drawn yard dot was inside the washhouse outline. She said the drying yard is outside."
    "Safa has not yet told the others what she noticed in the drawing."))

(setv story-type
  (connected-story
    "The Yard Inside the Line"
    street.id
    "A little wooden marker taps the paper on a table on Nettle End. Mika's drawing sends it straight inside a washhouse, although the dot at the end is meant to be the drying yard. Jay wants to follow the line anyway. Safa stands on her toes, looking from the paper to Mika."
    "Test the drawing with the others, then turn the mistake into a map or a game."
    {"map-end" #("yard-map" "The corrected sheet stays on the board for people to read.")
     "game-end" #("yard-game" "The game sheet stays on the mat, with the marker at the outside square.")}
    #(
      (Beat "notice" "notice-drawing" mika.id
        "Mika steadies the sheet as a little air lifts one corner. ‘I wanted a clear drawing of the washhouse and its drying yard,’ they say quietly. ‘I made a line for someone to follow, but I haven't tried it yet.’ On the table are a wooden marker and two small squares. Jay reaches toward the marker, then waits."
        "Mika presented the untested drawing."
        :pattern "ask ?thing about the drawing")

      (Beat "hear-jay" "hear-jay" jay.id
        "Jay grins at the little marker. ‘Let's follow every turn, even if it goes somewhere funny.’ They point to the start of Mika's pencil line, then to the two squares beside the sheet. ‘We can use those for where it ends. Don't tell me yet which one is right.’ Safa pulls a corner of the table closer to her."
        "Jay proposed testing the line with the marker."
        :after #("notice") :pattern "ask ?thing how to test it")

      (Beat "test-line" "test-line" jay.id
        "You and Jay follow the line with a finger. It crosses the washhouse outline and ends at a dot within it. At Jay's direction you slide the wooden marker onto the inside square. ‘That's where the pencil took us,’ Jay says. Mika looks pleased for a moment, until Safa puts her finger beside the dot."
        "The first test placed the marker on the inside square."
        :after #("hear-jay") :reveal #(#(marker inside))
        :pattern "follow the line with ?thing")

      (Beat "safa-finds" "hear-safa" safa.id
        "‘The yard is outside,’ Safa says. She traces the washhouse outline without touching the marker. ‘You put the yard in the house.’ Mika bends closer and sees the dot inside the line. ‘Oh. I was drawing the yard when I thought I was drawing the door.’ Jay laughs, then stops when Mika reaches for the pencil."
        "Safa found Mika's yard dot in the wrong place."
        :after #("test-line") :pattern "ask ?thing what is wrong")

      (Beat "compare" "compare-plans" mika.id
        "Mika holds the pencil above the paper. ‘I can cross out that dot and make a map people can read.’ Jay points to the mat. ‘Or keep the wrong turn as the start of a game, then draw a way out.’ Safa likes the way out. Mika likes a clear map. Both wait for your choice."
        "Mika and Jay offered a map and a game."
        :after #("safa-finds") :pattern "compare the plans with ?thing")

      (Beat "choose-map" "choose-map" mika.id
        "You ask for the map. Mika smiles and points to the small board beside the table. ‘We can use that to hold the sheet flat while I draw.’ Jay asks if they can still test the new line. ‘Please do,’ Mika says. The paper stays on the table while they make room on the board."
        "The group chose the map without moving the sheet."
        :after #("compare") :group "route-choice"
        :pattern "choose the map with ?thing")

      (Beat "mount-map" "mount-map" mika.id
        "You lift the sheet by its edges and set it on the board. Mika holds one corner while you smooth the other. The marker remains on the inside square beside the table. ‘There,’ Mika says, putting the pencil down near the paper. ‘Now I can see the whole line without the corner getting in the way.’"
        "The visitor moved the sheet onto the board."
        :after #("choose-map") :reveal #(#(sheet board))
        :pattern "set the sheet on the board with ?thing")

      (Beat "map-mark" "mark-map" mika.id
        "Mika crosses out the wrong dot and draws a new one outside the washhouse outline. They draw a line to it and write yard beside it. You slide the marker from the inside square to the outside square to match. Safa watches the pencil. ‘That's better,’ she says, and Mika gives her a quick smile."
        "Mika corrected the map and the visitor moved the marker outside."
        :after #("mount-map") :reveal #(#(marker outside))
        :pattern "correct the map with ?thing")

      (Beat "map-test" "test-map" jay.id
        "Jay puts a finger at the start of the new line and follows it slowly. At the outline they stop, lift their finger over the pencil mark and continue to the yard dot outside. ‘It doesn't end in the house now.’ Safa checks the word beside the dot. Mika watches without reaching for the pencil."
        "Jay tested the corrected map line."
        :after #("map-mark") :pattern "trace the map with ?thing")

      (Beat "map-end" "finish-map" mika.id
        "Mika reads the drawing from the start and finds the outside yard dot without asking Jay. ‘I can follow that,’ they say. They leave the sheet flat on the board, where the crossed-out dot is still visible beside the new line. Safa points to her square and asks Jay if they want another turn with the marker later."
        "The corrected map remains on the board."
        :after #("map-test") :pattern "read the map with ?thing")

      (Beat "choose-game" "choose-game" jay.id
        "You ask for the game. Jay gives a little jump. ‘The wrong turn can be the first part. Then the player has to find a way out.’ Mika agrees to draw another line, but asks Jay not to cover the old one. The sheet is still on the table; the mat is waiting beside it."
        "The group chose the game without moving the sheet."
        :after #("compare") :group "route-choice"
        :pattern "choose the game with ?thing")

      (Beat "lay-game" "lay-game" jay.id
        "You lift the paper from the table and lay it on the mat. Jay smooths it with both hands, leaving the wrong dot easy to see. The marker remains on the inside square. ‘That's where the first turn ended,’ they say. Safa points from the square to the edge of the washhouse outline on the sheet."
        "The visitor moved the sheet onto the game mat."
        :after #("choose-game") :reveal #(#(sheet mat))
        :pattern "lay the sheet on the mat with ?thing")

      (Beat "game-turn" "draw-game" safa.id
        "Safa tells Mika where she wants the new line to go. Mika crosses out the wrong yard dot, then draws from it across the outline to a new dot outside. Jay writes yard beside the new dot. ‘First you get stuck inside,’ Safa says. ‘Then you find this way out.’ The marker stays on the inside square."
        "Safa directed a new game line to an outside yard dot."
        :after #("lay-game") :pattern "draw the way out with ?thing")

      (Beat "game-test" "test-game" safa.id
        "Safa follows the new line with her finger and stops at the outside yard dot. She asks you to move the marker to match. You slide it from the inside square onto the outside square. Jay tries the route with a finger too, making a little tapping sound at the crossed-out dot before finding the way out."
        "The visitor moved the marker outside during Safa's game test."
        :after #("game-turn") :reveal #(#(marker outside))
        :pattern "play the way out with ?thing")

      (Beat "game-end" "finish-game" jay.id
        "Jay invites Mika to try the game without help. Mika follows the old line to the crossed-out dot, pauses, and finds the new line leading outside. ‘I thought I knew my own drawing,’ they say. Safa laughs. Jay leaves the sheet on the mat and the marker on the outside square, ready for another player."
        "The game remains on the mat with the marker outside."
        :after #("game-test") :pattern "invite a player with ?thing")

      (Beat "ask-yard" "ask-yard" mika.id
        "‘The drying yard is outside,’ Mika says, looking toward the washhouse. ‘That's why Safa's little word made me stop. I'd drawn the dot inside without seeing what I'd done.’ They turn the pencil in their fingers. ‘A line can look neat and still send someone to the wrong place. I'm glad we tried it.’"
        "Mika recalled why Safa's correction mattered."
        :after #("safa-finds") :pattern "ask ?thing about the yard")

      (Beat "ask-turn" "ask-turn" jay.id
        "Jay taps the edge of the table. ‘I like the moment before you know where a line ends. You can follow it with your finger and make a sound at each turn.’ They tap twice, softly, then smile at Safa. ‘You can be the one who says when the player has found the yard.’"
        "Jay described how they would play a line game."
        :after #("compare") :pattern "ask ?thing about the turns")

      (Beat "ask-safa" "ask-safa" safa.id
        "Safa holds up one finger for the washhouse and another for the yard. ‘Not the same place,’ she says. She brings the fingers close, then moves one outside the circle made by her other hand. Mika tries to copy her and gets their fingers tangled. Safa laughs and shows them again, more slowly."
        "Safa showed the difference between inside and outside."
        :after #("safa-finds") :pattern "ask ?thing to show the difference")
     )
    :rooms [street.id]
    :cast {mika.id street.id jay.id street.id safa.id street.id}
    :props {table street.id sheet table marker table inside street.id
            outside street.id board street.id mat street.id}
    :local {
      table (Entity "feature" "the small table" #("table")
              "A small table stands on the public street.")
      sheet (Entity "feature" "the drawing sheet" #("sheet" "paper")
              "A sheet of paper has pencil marks on it.")
      marker (Entity "feature" "the wooden marker" #("marker")
               "A small wooden marker can stand on either square.")
      inside (Entity "feature" "the inside square" #("inside square")
               "A small square represents a place inside the washhouse outline.")
      outside (Entity "feature" "the outside square" #("outside square")
                "A small square represents a place outside the washhouse outline.")
      board (Entity "feature" "the map board" #("board")
              "A small flat board has room for a sheet of paper.")
      mat (Entity "feature" "the game mat" #("mat")
            "A small mat has room for a sheet of paper.")
    }
    :fixtures [table sheet marker inside outside board mat]
    :open-holders {table "on" inside "on" outside "on" board "on" mat "on"}
    :aliases {mika.id #("mika") jay.id #("jay") safa.id #("safa")}
    :answers {
      "where is the drawing sheet" paper-place
      "where is the wooden marker" marker-place
      "what is wrong with the drawing" drawing-state
      "what did the group choose" choice-state
      "what happened in the test" test-state
      "what did safa notice" safa-state
    }
    :village v))

(setv common
  #("ask mika about the drawing"
    "ask jay how to test it"
    "follow the line with jay"
    "ask safa what is wrong"
    "compare the plans with mika"))

(setv map-route
  #("choose the map with mika"
    "set the sheet on the board with mika"
    "correct the map with mika"
    "trace the map with jay"
    "read the map with mika"))

(setv game-route
  #("choose the game with jay"
    "lay the sheet on the mat with jay"
    "draw the way out with safa"
    "play the way out with safa"
    "invite a player with jay"))

(setv walkthroughs
  {"map-end" (+ common map-route)
   "game-end" (+ common game-route)})

(setv optional-walkthroughs
  {"map-end" (+ common
                 #("ask mika about the yard"
                   "ask jay about the turns"
                   "ask safa to show the difference")
                 map-route)
   "game-end" (+ common
                  #("ask safa to show the difference"
                    "ask jay about the turns"
                    "ask mika about the yard")
                  game-route)})
