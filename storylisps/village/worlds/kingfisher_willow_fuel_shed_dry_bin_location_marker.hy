"A wrong arrow points the way to two different games."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      marker (v.fact "willow-fuel-shed-dry-bin-location-marker")
      bin (v.fact "willow-fuel-shed-dry-bin")
      shed (v.fact "willow-fuel-shed")
      street (v.fact "willow-run")
      road (v.fact "leat-road")
      liv (v.fact "liv-aster")
      mo (v.fact "mo-aster"))

(assert (= (marker.attribute "base") "wood"))
(assert (and (= (marker.one "owner") shed.id)
             (= (marker.one "kept-at") bin.id)))
(assert (marker.allowed? "shift" liv.id))
(assert (and (= (get liv.fields "pronouns") "she")
             (= (get mo.fields "pronouns") "they")
             (= (get shed.fields "access") "staff")
             (= (get bin.fields "access") "staff")
             (= (street.attribute "access") "open")))
(assert (in road.id (street.targets "joins")))

(setv entry-room street.id
      anchor-facts #("willow-fuel-shed-dry-bin-location-marker"
                     "willow-fuel-shed-dry-bin"
                     "willow-fuel-shed"
                     "willow-run"
                     "leat-road"
                     "liv-aster"
                     "mo-aster")
      board "wrong-arrow-board"
      sheet "wrong-arrow-sheet"
      tray "wrong-arrow-tray"
      stand "wrong-arrow-stand"
      mat "wrong-arrow-mat"
      stone "wrong-arrow-stone")

(defn marker-place [w]
  (at-item w marker.id))

(defn sheet-place [w]
  (at-item w sheet))

(defn stone-place [w]
  (at-item w stone))

(defn route-choice [w]
  (cond
    (in "choose-map" w.story) "Mo chose a map. The choice alone did not move the sheet."
    (in "choose-game" w.story) "Mo chose a game. The choice alone did not move the stone."
    True "Mo has not chosen a map or a game yet."))

(defn arrow-test [w]
  (if (in "test-bend" w.story)
    "At the junction, the arrow led away from the shed. The drawing needs a different way back."
    "The arrow has not yet been tested at the junction."))

(defn drawing-state [w]
  (cond
    (in "draw-map" w.story) "The sheet has a new return line from Leat Road to Willow Run."
    (in "choose-game" w.story) "The first arrow is still on the sheet. Mo is using its mistake for the game."
    True "The sheet has Mo's first arrow; it has not been changed."))

(setv story-type
  (connected-story
    "The Arrow That Went Visiting"
    street.id
    "Mo's arrow points away from the shed. A breeze lifts the corner of their drawing, and Mo presses it down with a small stone. ‘That's the way back,’ they say. Liv looks along Willow Run, then at the arrow. ‘Is it? Let's see where it takes us.’"
    "Follow the arrow, then help Mo turn its mistake into a map or a game."
    {"map-end" #("map-on-show" "The new line waits on the stand for another reader.")
     "game-end" #("stone-on-mat" "The stone waits on the game mat for another turn.")}
    #((Beat "notice-arrow" "notice-arrow" mo.id
       "Mo taps the arrow on the sheet. ‘I wanted it to show the way from Leat Road to the shed. I drew the point first, then the line.’ The point faces the junction instead. Mo presses their lips together. ‘Maybe the road turns back round?’ Liv gives you a quick smile and waits for your answer."
       "Mo described the arrow and its intended destination."
       :pattern "ask ?thing about the arrow")
      (Beat "ask-tag" "ask-tag" liv.id
       "Liv points toward the wooden shed. ‘The Dry Bin has a little location marker. It's an oval wooden tag, green with gray trim, and its faces are plain. I can shift it if we need to see its shape.’ Mo makes an oval in the air. ‘Could that be the end of my line?’"
       "Liv described the marker and offered to shift it."
       :after #("notice-arrow")
       :pattern "ask ?thing about the tag")
      (Beat "test-bend" "test-bend" road.id
       "You follow Mo's arrow to the junction and step onto Leat Road. Willow Run is behind you; the shed is back along that street, not ahead here. The two roads meet at the bend, so the arrow really does take you somewhere. It just takes you away from the place Mo wanted to show."
       "The arrow led to Leat Road rather than back to the shed."
       :after #("ask-tag")
       :pattern "test the bend at ?thing")
      (Beat "report-bend" "report-bend" mo.id
       "Back on Willow Run, you tell Mo where the arrow led. They turn the sheet halfway round, then stop. ‘Oh. That makes the words upside down.’ Liv asks what would happen if the line had a way back. Mo studies the blank space beside it. ‘Or we could go the wrong way on purpose.’"
       "Mo found that turning the sheet would also turn the words."
       :after #("test-bend")
       :pattern "report the bend to ?thing")
      (Beat "bring-tag" "bring-tag" liv.id
       "Liv goes into the shed and returns with the Dry Bin location marker. She sets the actual tag on a shallow tray beside the drawing. Its round edge catches the soft light; neither plain face has an arrow. ‘We can use the shape without drawing on it,’ she says. Mo leans close but leaves it on the tray."
       "Liv shifted the marker to the tray outside."
       :after #("report-bend")
       :reveal #(#(marker.id tray))
       :pattern "ask ?thing to bring the tag")
      (Beat "consider-route" "consider-route" mo.id
       "Mo points from the oval tag to the sheet. ‘We could draw a line back and show it on the stand.’ Then they roll the little stone under one finger. ‘Or this could be a visitor. It could follow the wrong arrow, then find the way back on the mat.’ Liv asks you to help Mo choose."
       "Mo offered a drawn map or a stone game."
       :after #("bring-tag")
       :pattern "consider the two routes with ?thing")

      (Beat "choose-map" "choose-map" mo.id
       "‘A map,’ Mo says when you point to the stand. ‘I want someone to see the way back without asking me.’ They hold a finger above the sheet and wait for you to make the line. The sheet is still on the board, and the stone has not moved. Liv turns the tray so the oval is easy to see."
       "Mo chose the map; the sheet remains on the board."
       :after #("consider-route") :group "route-choice"
       :pattern "choose the map with ?thing")
      (Beat "draw-map" "draw-map" sheet
       "You draw a second line from Leat Road back to Willow Run, with its point toward a small oval for the shed. Mo adds a bend beside it. Together you lift the sheet onto the stand, where both lines can be seen. ‘Now the first one can stay,’ Mo says. ‘It shows where I went wrong.’"
       "The return line was drawn and the sheet moved to the stand."
       :after #("choose-map")
       :reveal #(#(sheet stand))
       :pattern "draw the return on ?thing")
      (Beat "read-map" "read-map" mo.id
       "Mo starts at the drawn junction and follows your new line with a finger, back to the oval. ‘Willow Run, then the shed.’ Liv asks them to try the first line too. They do, and stop at Leat Road. ‘That one goes visiting.’ Mo laughs, pleased that the two lines do different things."
       "Mo read both lines and found their different ends."
       :after #("draw-map")
       :pattern "read the new line with ?thing")
      (Beat "return-map-tag" "return-map-tag" liv.id
       "Liv lifts the tag from the tray. ‘The oval on your map is enough for me to find the end,’ she says. She carries the marker into the shed, returns it to the Dry Bin, and comes back outside. The tray is empty. Mo checks the oval on the sheet once more, without adding anything to the tag."
       "Liv returned the marker to the Dry Bin after the map test."
       :after #("read-map")
       :reveal #(#(marker.id bin.id))
       :pattern "ask ?thing to return the map tag")
      (Beat "map-end" "map-end" mo.id
       "Mo stands back from the sheet on its stand. The wrong arrow is still there, but the new line brings the reader back. ‘I thought turning the whole page would fix it,’ they say. ‘I like this better.’ Liv reads the two lines once more, and Mo lets her find the oval without pointing."
       "The map remains on the stand for another reader."
       :after #("return-map-tag")
       :pattern "show the finished map to ?thing")

      (Beat "choose-game" "choose-game" mo.id
       "‘A game,’ Mo says when you point to the mat. ‘The stone can go the wrong way first, because I did.’ They leave the stone on the board for now and put a finger at the start of the drawn arrow. Liv asks what the visitor will do at the bend. ‘That's the good bit,’ Mo says."
       "Mo chose the game; the stone remains on the board."
       :after #("consider-route") :group "route-choice"
       :pattern "choose the game with ?thing")
      (Beat "move-stone" "move-stone" stone
       "You move the stone from the board to the mat, stopping at its far edge for Leat Road. Mo makes a soft sound like boots on paving. ‘Now it's gone visiting!’ They point back toward the shed. You slide the stone to the near edge of the mat for Willow Run, leaving it there for the next turn."
       "The stone traveled to the bend and back, ending on the mat."
       :after #("choose-game")
       :reveal #(#(stone mat))
       :pattern "walk the route with ?thing")
      (Beat "test-game" "test-game" mo.id
       "Mo closes their eyes while Liv gives the first direction. ‘Away from the shed, to Leat Road.’ Mo opens their eyes and points to the far edge of the mat, then points back to the stone at the near edge. ‘It came home this way.’ Liv admits she had expected the wrong arrow to end the game."
       "Mo used the two directions to explain the route for the stone."
       :after #("move-stone")
       :pattern "try the directions with ?thing")
      (Beat "return-game-tag" "return-game-tag" liv.id
       "Liv lifts the marker from the tray and carries it back into the shed. She returns it to the Dry Bin and comes outside again. The stone stays on the mat; the tag was never the visitor. ‘We can play without it now,’ Mo says. Liv looks at the empty tray and nods toward the mat."
       "Liv returned the marker to the Dry Bin after the game test."
       :after #("test-game")
       :reveal #(#(marker.id bin.id))
       :pattern "ask ?thing to return the game tag")
      (Beat "game-end" "game-end" mo.id
       "Mo leaves the stone at the near edge of the mat and offers Liv the next turn. ‘You have to go visiting before you come back.’ Liv points toward the far edge, then stops and asks which road it is. Mo's answer comes quickly this time. The first arrow remains on the sheet beside them."
       "The stone remains on the mat for another turn."
       :after #("return-game-tag")
       :pattern "offer the next turn to ?thing")

      (Beat "ask-mistake" "ask-mistake" mo.id
       "Mo holds a finger in the air where the arrow point was first drawn. ‘I made that end before I thought about which way I was going.’ They turn their hand and look at it from the other side. ‘It was easy to think the whole road would turn with the page. It didn't.’"
       "Mo described how they made the first arrow."
       :after #("report-bend")
       :pattern "ask ?thing about the first line")
      (Beat "ask-oval" "ask-oval" liv.id
       "‘When I brought the tag out, Mo looked at the oval before looking at the line,’ Liv says. ‘That gave them a place to aim for. The tag itself has plain faces, so it doesn't tell us which way to walk.’ She makes a small oval with her finger and lets Mo name the street."
       "Liv described how the shape of the tag helped Mo think."
       :after #("bring-tag")
       :pattern "ask ?thing about the oval"))

    :rooms [street.id road.id shed.id bin.id]
    :closed [shed.id bin.id]
    :cast {liv.id street.id mo.id street.id}
    :props {marker.id bin.id
            board street.id sheet board tray street.id
            stand street.id mat street.id stone board}
    :local {board (Entity "feature" "the drawing board" #("board")
                         "A small board with room for a sheet.")
            sheet (Entity "feature" "the drawing sheet" #("sheet")
                         "A sheet with Mo's arrow and space for another line.")
            tray (Entity "feature" "the shallow tray" #("tray")
                        "A shallow tray beside the drawing.")
            stand (Entity "feature" "the map stand" #("stand")
                         "A stand for showing a sheet.")
            mat (Entity "feature" "the game mat" #("mat")
                       "A small mat with a near edge and a far edge.")
            stone (Entity "feature" "the game stone" #("stone")
                         "A small smooth stone for a visitor.")}
    :fixtures [marker.id board sheet tray stand mat stone]
    :open-holders {board "on" tray "on" stand "on" mat "on"}
    :aliases {liv.id #("liv") mo.id #("mo") marker.id #("marker" "tag")}
    :answers {"where is the marker" marker-place
              "where is the sheet" sheet-place
              "where is the stone" stone-place
              "what did mo choose" route-choice
              "what did the test show" arrow-test
              "what is on the drawing" drawing-state}
    :village v))

(setv common
  #("ask mo about the arrow"
    "ask liv about the tag"
    "go to leat road"
    "test the bend at leat road"
    "go to willow run"
    "report the bend to mo"
    "where is the marker?"
    "ask liv to bring the tag"
    "where is the marker?"
    "consider the two routes with mo"))

(setv map-route
  #("where is the sheet?"
    "choose the map with mo"
    "where is the sheet?"
    "draw the return on sheet"
    "where is the sheet?"
    "read the new line with mo"
    "where is the marker?"
    "ask liv to return the map tag"
    "where is the marker?"
    "show the finished map to mo"))

(setv game-route
  #("where is the stone?"
    "choose the game with mo"
    "where is the stone?"
    "walk the route with stone"
    "where is the stone?"
    "try the directions with mo"
    "where is the marker?"
    "ask liv to return the game tag"
    "where is the marker?"
    "offer the next turn to mo"))

(setv walkthroughs
  {"map-end" (+ common map-route)
   "game-end" (+ common game-route)})

(setv optional-walkthroughs
  {"map-end" (+ common
                #("ask mo about the first line" "ask liv about the oval")
                map-route)
   "game-end" (+ common
                 #("ask mo about the first line" "ask liv about the oval")
                 game-route)})
