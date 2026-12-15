"Fia's crooked arrow finds two ways to the Short Jetty."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      marker (v.fact "leat-boat-workshop-short-jetty-location-marker")
      workshop (v.fact "leat-boat-workshop")
      jetty (v.fact "leat-boat-workshop-short-jetty")
      street (v.fact "kingfisher-way")
      beni (v.fact "beni-saab")
      fia (v.fact "fia-saab"))

(assert (and (= (marker.one "owner") workshop.id)
             (= (marker.one "kept-at") jetty.id)))
(assert (and (= (marker.attribute "base") "wood")
             (= (marker.attribute "mark") "none")
             (marker.allowed? "shift" beni.id)))
(assert (and (= (get jetty.fields "access") "public")
             (= (get jetty.fields "setting") "outside")
             (= (jetty.one "street") street.id)))
(assert (and (= (get workshop.fields "access") "staff")
             (= (workshop.one "street") street.id)
             (= (street.attribute "access") "open")))
(assert (and (= (get beni.fields "pronouns") "he")
             (= (get fia.fields "pronouns") "she")
             (in beni.id (fia.targets "parent"))))

(setv entry-room street.id
      anchor-facts #("leat-boat-workshop-short-jetty-location-marker"
                     "leat-boat-workshop" "leat-boat-workshop-short-jetty"
                     "kingfisher-way" "beni-saab" "fia-saab")
      shelf "jetty-arrow-high-shelf"
      patch "jetty-arrow-patch"
      board "jetty-arrow-board"
      display "jetty-arrow-display"
      mat "jetty-arrow-mat"
      sheet "jetty-arrow-sheet")

(defn marker-place [w] (at-item w marker.id))
(defn sheet-place [w] (at-item w sheet))

(defn arrow-state [w]
  (cond
    (in "map-lines" w.story)
    "The sheet has a corrected route, with the old crooked arrow still visible beside it."
    (in "wrong-turn" w.story)
    "Fia's arrow sent Beni the wrong way. The old line is still on the sheet."
    (in "joke" w.story)
    "Fia has shown Beni the arrow, but he has not followed it yet."
    True
    "Fia has a drawing for Beni, but she has not shown him the joke yet."))

(defn plan-state [w]
  (cond
    (in "map-end" w.story) "The route sheet is on the display; Beni's marker is on the board."
    (in "game-end" w.story) "The marker is on the game mat; the drawing is on the board."
    (in "map-lines" w.story) "The route sheet is on the display, and the corrected line is there."
    (in "mount-map" w.story) "The sheet is on the display; the corrected line has not been drawn yet."
    (in "choose-map" w.story) "Fia chose a route to read. The sheet and marker have not moved for that choice."
    (in "game-test" w.story) "Fia has tried the game; the marker is on the mat."
    (in "move-marker" w.story) "Beni moved the marker to the mat; the game has not been tried yet."
    (in "choose-game" w.story) "Fia chose a game. The sheet and marker have not moved for that choice."
    (in "ideas" w.story) "Fia has offered a route to read or a game to play."
    True "Fia has not offered the two plans yet."))

(defn marker-story [w]
  (cond
    (in "move-marker" w.story)
    "Beni moved the plain wooden marker onto the mat for Fia's game."
    (in "show-marker" w.story)
    "Beni set the plain wooden marker on the board. Nobody has drawn on it."
    (in "fetch-marker" w.story)
    "Beni brought the marker from its high shelf and has it in his hand."
    True
    "The workshop's marker is on the high shelf at the Short Jetty."))

(defn turn-story [w]
  (cond
    (in "route" w.story)
    "Beni followed the arrow the wrong way. Later, he and Fia found the way to the Short Jetty from the street."
    (in "wrong-turn" w.story)
    "Beni followed the arrow the wrong way. He has not yet pointed out the route to the Short Jetty."
    (in "joke" w.story)
    "Fia has shown Beni the arrow; he has not tried to follow it."
    True
    "Beni has not yet seen Fia's arrow."))

(setv story-type
  (connected-story
    "Fia's Arrow Underfoot"
    street.id
    "On Kingfisher Way, Fia holds out a drawing and tells Beni that it shows a very short way to the Short Jetty. The arrow points straight at his boots. Beni looks down, then gives her a long, confused look. She is trying not to laugh. Beside them are a board, a small display and a mat; the real Short Jetty is outside the workshop, just off this street."
    "Find out where Fia's arrow leads, then help her make either a route to read or a game to play."
    {"map-end" #("arrow-map" "The corrected route stays on display, with Fia's first arrow still beside it.")
     "game-end" #("arrow-game" "The marker stays on the mat, ready for another turn at Fia's game.")}
    #(
      (Beat "joke" "uncover-joke" fia.id
        "‘Your boots are the Short Jetty,’ Fia says, and opens her hand. The sheet slips down onto the dry patch of pavement. Beni looks at the arrow, then at his boots. ‘I've been standing on it all this time?’ he asks in his low voice. Fia laughs. She meant to make him look down, not to drop the drawing."
        "Fia's joke put the drawing on the pavement."
        :reveal #(#(sheet patch))
        :pattern "uncover the joke with ?thing")

      (Beat "wrong-turn" "follow-arrow" beni.id
        "Beni tries to follow the arrow from the other end, taking two careful steps away from the Short Jetty. ‘There,’ he says, before looking up. Fia's laugh stops. The arrow was meant as a joke, but she has drawn its point on the wrong end of the line. ‘I thought I knew which way it went,’ she says."
        "Beni followed the mistaken arrow away from the jetty."
        :after #("joke")
        :pattern "follow the arrow with ?thing")

      (Beat "smooth-sheet" "smooth-sheet" sheet
        "You lift the sheet from the pavement and smooth it on the board. A corner wants to curl up, so Fia presses it flat with her palm. The pencil line is easy to see here: one end is by a pair of little boots, and the other is by an oval. The point sends a reader away from the oval."
        "The drawing is on the board, with the mistaken arrow visible."
        :after #("wrong-turn")
        :reveal #(#(sheet board))
        :pattern "smooth ?thing on the board")

      (Beat "notice" "compare-ends" fia.id
        "Fia puts one finger by the boots and another by the oval. ‘I wanted him to start here and finish there. I put the point at the start.’ She turns her hand around and tries again without touching the pencil line. Beni follows her fingers this time. ‘That way makes more sense,’ he says, though he still wants a real place to compare."
        "Fia identified the wrong end of her arrow."
        :after #("smooth-sheet")
        :pattern "compare the ends with ?thing")

      (Beat "fetch-marker" "request-marker" beni.id
        "Beni says the workshop has a location marker for the Short Jetty. He goes over to its high shelf and brings the marker back in his hand. The light wooden tag is oval, with a plain cream face and a round edge. ‘I can move this for a little while,’ he says. ‘Let's keep the pencil on the paper, though.’"
        "Beni brought the workshop's marker from its shelf."
        :after #("notice")
        :reveal #(#(marker.id beni.id))
        :pattern "request the marker from ?thing")

      (Beat "show-marker" "show-marker" beni.id
        "Beni lays the marker on the board beside the drawing. Its gray trim shows against the paper, and its plain face has no arrow to settle the question for them. Fia leans close. ‘My oval could be that,’ she says. Beni nods. ‘It can stand for the place in your picture. It isn't the place itself.’"
        "Beni placed the actual marker on the board."
        :after #("fetch-marker")
        :reveal #(#(marker.id board))
        :pattern "invite ?thing to show the marker")

      (Beat "route" "point-route" beni.id
        "Beni points along Kingfisher Way and then toward the public Short Jetty outside the workshop. Fia follows his hand with her eyes. ‘So I don't have to go into the workshop to get there,’ she says. ‘No,’ Beni replies. ‘The jetty is outside.’ She looks back at her drawing and traces the intended direction in the air."
        "Beni and Fia found the direction from the street to the public jetty."
        :after #("show-marker")
        :pattern "find the real route with ?thing")

      (Beat "ideas" "offer-ideas" fia.id
        "Fia taps the wrong point without rubbing it out. ‘I could make a route people can read, with a new arrow next to the old one. Or we could use the mistake for a game: start at the boots and see who can reach the oval.’ Beni likes a clear route. Fia grins at the thought of catching him out again."
        "Fia offered a route or a game using her mistake."
        :after #("route")
        :pattern "hear the ideas from ?thing")

      (Beat "choose-map" "choose-route" fia.id
        "‘Let's make the route,’ you say. Fia looks once at the game mat, then nods. ‘The wrong arrow can stay, but I'll give the right one room.’ Beni offers the small display beside the board, where the sheet can be read without anyone holding it. For now the sheet and the wooden marker both remain on the board."
        "Fia chose to make a route; neither object moved."
        :after #("ideas") :group "arrow-choice"
        :pattern "choose a route with ?thing")

      (Beat "mount-map" "mount-route" sheet
        "You lift the sheet by its corners and set it on the small display. Fia holds the top while you flatten the bottom. The old arrow is still there, and the oval has enough clear paper beside it for another line. The marker remains on the board. Beni steps back so he can read the sheet from the street."
        "The sheet moved from the board to the display."
        :after #("choose-map")
        :reveal #(#(sheet display))
        :pattern "mount ?thing on the display")

      (Beat "map-lines" "draw-route" fia.id
        "Fia draws a second line from the little boots toward the oval, then adds its point at the oval end. She leaves the first arrow in place and writes ‘wrong way’ beside it. ‘Now both of them tell you something,’ she says. Beni reads from the boots to the point and looks up toward the real jetty."
        "Fia added a corrected arrow and labelled the old one."
        :after #("mount-map")
        :pattern "draw the new line with ?thing")

      (Beat "map-end" "read-route" beni.id
        "Beni starts at the boots on Fia's sheet and follows the new arrow with a finger in the air. This time he points toward the Short Jetty. ‘I like a route that lets me keep my boots on,’ he says. Fia laughs and leaves the sheet on the display. The plain wooden marker stays on the board beside it."
        "Beni read the corrected route; the sheet remains on display."
        :after #("map-lines")
        :pattern "read the finished route with ?thing")

      (Beat "choose-game" "choose-game" fia.id
        "‘Let's make it a game,’ you say. Fia gives Beni a quick smile. ‘You get another turn, but this time you have to tell us which way you're going before you move.’ Beni looks at the mat and agrees to use the marker as the finish. The sheet and marker are still on the board; nobody has moved them yet."
        "Fia chose a game; neither object moved."
        :after #("ideas") :group "arrow-choice"
        :pattern "choose a game with ?thing")

      (Beat "move-marker" "set-finish" beni.id
        "At Fia's request, Beni picks up the wooden marker and sets it at one end of the mat. The drawing remains on the board, where everyone can see its two ends. Fia points to the other end of the mat for the start. ‘Boots here, oval there,’ she says. Beni puts his own boots beside the start, not on the mat."
        "Beni moved the marker from the board to the game mat."
        :after #("choose-game")
        :reveal #(#(marker.id mat))
        :pattern "set the finish with ?thing")

      (Beat "game-test" "test-game" fia.id
        "You point from the start toward the marker. Fia asks Beni to say which end is the finish before he takes a step. He looks at the drawing, then at the marker, and points the same way you did. ‘I nearly followed the pencil point again,’ he says. Fia lets him try, and he reaches the end beside the marker."
        "The visitor and Beni tried the route from start to marker."
        :after #("move-marker")
        :pattern "test the game with ?thing")

      (Beat "game-end" "finish-game" fia.id
        "Fia takes a turn from the other end and stops halfway. ‘Can I make the boots the finish now?’ Beni tells her she can, if she says so before starting again. She turns, points, and walks back to the start. The marker stays at the far end of the mat, and the old drawing stays on the board."
        "Fia finished a turn; the marker remains on the mat."
        :after #("game-test")
        :pattern "finish a turn with ?thing")

      (Beat "detail-joke" "ask-joke" fia.id
        "‘I drew the boots first,’ Fia says. ‘I thought Dad would look down if I told him the jetty was under his feet. I didn't mean the paper to fall.’ She holds up her hands as if offering the sheet again, then curls her fingers around an imaginary corner. ‘The point at the wrong end was a real mistake, though.’"
        "Fia explained which part of the drawing was a joke."
        :after #("wrong-turn")
        :pattern "ask ?thing about the joke")

      (Beat "detail-wood" "ask-wood" beni.id
        "Beni remembers bringing the marker from the high shelf. ‘It's wood, and light enough for one hand,’ he says. ‘The edge is round, too. Fia's oval made me think of it.’ He rubs a thumb against his own finger to show the shape of the edge. He doesn't need to pick the marker up to explain what he noticed."
        "Beni described the wooden marker he brought."
        :after #("show-marker")
        :pattern "ask ?thing about the wood")

      (Beat "detail-turn" "ask-turn" beni.id
        "‘I saw a point and followed it before I looked for the place,’ Beni says. He takes one careful step in the direction he went earlier, then comes back. ‘Fia had meant me to start at the boots. I thought the point was telling me to start at the oval.’ Fia says that is why she noticed her mistake."
        "Beni described his earlier wrong turn."
        :after #("route")
        :pattern "ask ?thing about his turn")

      (Beat "detail-oval" "ask-oval" fia.id
        "Fia says the oval began as a quick picture of the Short Jetty, not a picture of a tag. ‘I just wanted a place at the end of the line,’ she says. ‘Then Dad brought out a real oval for us to use.’ She draws an oval in the air, makes it much too large, and laughs at the size."
        "Fia explained why she drew an oval."
        :after #("show-marker")
        :pattern "ask ?thing about the oval")

      (Beat "detail-reading" "ask-reading" fia.id
        "‘I used to think an arrow was clear as soon as I'd drawn it,’ Fia says. ‘Dad read this one, and he went the other way.’ She points first toward herself and then away, showing how one line can have two ends. ‘Next time I'll look at where I want someone to start as well as where I want them to finish.’"
        "Fia described what Beni's reading showed her."
        :after #("ideas")
        :pattern "ask ?thing about reading arrows")
      )
    :rooms [street.id jetty.id workshop.id]
    :closed [workshop.id]
    :cast {beni.id street.id fia.id street.id}
    :props {marker.id shelf
            shelf jetty.id
            patch street.id
            board street.id
            display street.id
            mat street.id
            sheet fia.id}
    :local {shelf (Entity "feature" "the high shelf" #("high shelf" "shelf")
                    "A high shelf at the Short Jetty.")
            patch (Entity "feature" "the dry patch" #("patch" "pavement")
                    "A dry patch of pavement beside the board.")
            board (Entity "feature" "the drawing board" #("board")
                    "A flat board beside Kingfisher Way.")
            display (Entity "feature" "the small display" #("display")
                      "A small display beside the board, with room for a sheet.")
            mat (Entity "feature" "the game mat" #("mat")
                  "A flat mat with room for a start and a finish.")
            sheet (Entity "feature" "the drawing sheet" #("sheet" "drawing" "paper")
                    "A sheet of paper with pencil lines.")}
    :fixtures [marker.id shelf patch board display mat sheet]
    :open-holders {patch "on" board "on" display "on" mat "on"}
    :aliases {beni.id #("beni") fia.id #("fia")
              marker.id #("marker" "location marker")
              jetty.id #("jetty")}
    :answers {"where is the marker" marker-place
              "where is the sheet" sheet-place
              "what is on the sheet" arrow-state
              "what is the plan" plan-state
              "what happened to the marker" marker-story
              "where did beni go" turn-story}
    :village v))

(setv common
  #("uncover the joke with fia"
    "follow the arrow with beni"
    "smooth the sheet on the board"
    "compare the ends with fia"
    "request the marker from beni"
    "invite beni to show the marker"
    "find the real route with beni"
    "hear the ideas from fia"))

(setv walkthroughs
  {"map-end"
   (+ common #("choose a route with fia"
               "mount the sheet on the display"
               "draw the new line with fia"
               "read the finished route with beni"))
   "game-end"
   (+ common #("choose a game with fia"
               "set the finish with beni"
               "test the game with fia"
               "finish a turn with fia"))})

(setv optional-walkthroughs
  {"map-end"
   (+ common #("ask fia about the joke"
               "ask beni about the wood"
               "ask beni about his turn"
               "ask fia about the oval"
               "ask fia about reading arrows"
               "choose a route with fia"
               "mount the sheet on the display"
               "draw the new line with fia"
               "read the finished route with beni"))})
