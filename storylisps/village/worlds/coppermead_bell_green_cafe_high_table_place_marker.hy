"Ravi and Nila make a little show from a folded sheet."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      marker (v.fact "bell-green-cafe-high-table-place-marker")
      cafe (v.fact "bell-green-cafe")
      high-table (v.fact "bell-green-cafe-high-table")
      road (v.fact "copper-way")
      ravi (v.fact "ravi-kaur")
      zaki (v.fact "zaki-ames")
      nila (v.fact "nila-kaur"))

(assert (and (= (marker.attribute "base") "clay")
             (= (marker.attribute "face") "plain")
             (= (marker.attribute "back") "plain")))
(assert (and (= (marker.one "owner") cafe.id)
             (= (marker.one "kept-at") high-table.id)))
(assert (and (marker.allowed? "shift" ravi.id)
             (not (marker.allowed? "shift" zaki.id))
             (not (marker.allowed? "take" ravi.id))))
(assert (and (= (road.attribute "access") "open")
             (= (high-table.one "street") road.id)))
(assert (and (= (get ravi.fields "pronouns") "he")
             (= (get zaki.fields "pronouns") "he")
             (= (get nila.fields "pronouns") "she")))

(setv entry-room road.id
      anchor-facts #("bell-green-cafe-high-table-place-marker"
                     "bell-green-cafe"
                     "bell-green-cafe-high-table"
                     "copper-way"
                     "ravi-kaur"
                     "zaki-ames"
                     "nila-kaur")
      shelf "foldshow-keeper-shelf"
      board "foldshow-standing-board"
      low-board "foldshow-low-board"
      frame "foldshow-show-frame"
      tray "foldshow-small-tray"
      sheet "foldshow-paper-sheet")

(defn marker-place [w]
  (at-item w marker.id))

(defn sheet-place [w]
  (at-item w sheet))

(defn visible-pattern [w]
  (cond
    (in "open-sheet" w.story)
      "The sheet is open on the standing board. Its three blue circles are visible."
    (in "catch-sheet" w.story)
      "The sheet is folded with the three blue circles inside. Its visible outside is plain."
    True
      "The sheet is open on the standing board. Three blue circles are visible."))

(defn show-plan [w]
  (cond
    (in "open-end" w.story)
      "Nila has shown the open sheet and its three circles."
    (in "fold-end" w.story)
      "Nila has shown the folded sheet beside the plain clay marker."
    (in "choose-open" w.story)
      "The plan is to show the sheet open."
    (in "choose-fold" w.story)
      "The plan is to show the fold beside the marker."
    (in "compare" w.story)
      "Nila has two ideas: show the circles open, or show the fold beside the marker."
    True
      "Nila has not yet settled on a show."))

(defn promise-state [w]
  (if (in "remember-promise" w.story)
    "Zaki remembered his promise to leave shifting the cafe marker to Ravi. Ravi can also lend it, but has not lent it for this show."
    "Zaki has not yet told you the promise he remembers."))

(defn turn-state [w]
  (cond
    (in "turn-marker" w.story)
      "Ravi turned the marker on the tray. Both sides were plain."
    (in "fetch-marker" w.story)
      "Ravi brought the marker out. He has not turned it for this show yet."
    True
      "The marker has not yet been brought out for this show."))

(defn mistake-state [w]
  (if (in "read-fold" w.story)
    "Zaki first thought the circles had come off. Nila showed him that the fold hid them inside."
    (if (in "catch-sheet" w.story)
      "Zaki thought the circles had come off when the sheet folded."
      "Zaki has not yet made his guess about the folded sheet.")))

(setv story-type
  (connected-story
    "Nila's Three Missing Circles"
    road.id
    "A sheet on a standing board snaps in the breeze outside Bell Green Cafe. Three blue circles flash as Zaki reaches for it; the lower edge is already curling over his hand. Nila makes a grab from the other side.\n\n‘Don't let it go into the road!’ she calls. Ravi is beside a small tray, watching the sheet rather than the traffic. A low board and a little show frame stand on the pavement."
    "Help Nila make a show from the missing pattern and the cafe's plain marker."
    {"open-end" #("open-circles" "The open sheet stays on the standing board, with its circles in view.")
     "fold-end" #("fold-and-clay" "The folded sheet and the clay marker stay together on the show frame.")}
    #(
      (Beat "paper-memory" "hear-paper-memory" nila.id
        "Nila points to the blue on the sheet. ‘I made three circles, not four. I wanted people to count them before I turned the paper.’ Her voice rises on the last word, and she presses her lips together so she doesn't laugh. ‘A turn can be part of the show too. I just didn't plan on the wind doing it for me.’"
        "Nila described the circles and her first idea for a show."
        :pattern "ask ?thing about the circles")

      (Beat "catch-sheet" "catch-sheet" nila.id
        "You catch the near edge with Nila. Zaki gets the other edge, but folds it over in his hurry; the blue circles vanish between the layers. Together you lay the folded sheet on the low board. Its outside is plain.\n\n‘Oh no,’ Zaki says. ‘Did I rub them right off?’ Nila bends close, keeping one finger on the fold."
        "The visitor and Nila caught the sheet; Zaki folded it and the circles went inside."
        :reveal #(#(sheet low-board))
        :pattern "catch the sheet with ?thing")

      (Beat "read-fold" "read-fold" nila.id
        "Nila lifts just a corner of the fold, enough for Zaki to glimpse a blue curve, then lets the corner settle again. The sheet stays folded on the low board. ‘They're inside,’ she says. ‘You didn't rub them off.’\n\nZaki laughs at his own guess. ‘I saw a plain side and thought the whole thing was plain. That was quick work, even for me.’"
        "Nila showed Zaki a blue curve inside the fold."
        :after #("catch-sheet")
        :pattern "peek inside the fold with ?thing")

      (Beat "remember-promise" "remember-promise" zaki.id
        "Zaki looks toward the cafe. ‘There's a little clay marker at the High Table. I remember it being plain too.’ He starts toward the door, then stops.\n\n‘I promised Ravi I'd leave shifting that marker to him. He can lend it, but I won't fetch it myself just because I have an idea.’ He calls softly to Ravi instead of reaching for the door."
        "Zaki remembered his promise not to shift the marker himself."
        :after #("read-fold")
        :pattern "ask ?thing about the clay marker")

      (Beat "fetch-marker" "fetch-marker" ravi.id
        "Ravi nods. ‘I'll bring it out for a little while. I'm not lending it for you to carry away.’ He goes inside to the keeper's high shelf and returns with the small oval marker. He sets it on the small tray beside him.\n\nThe tan clay has a gray edge. Nila leans down to see it without touching; Zaki moves the tray clear of the sheet."
        "Ravi brought the cafe marker from the high shelf and set it on the tray."
        :after #("remember-promise")
        :reveal #(#(marker.id tray))
        :pattern "invite ?thing to bring the marker")

      (Beat "turn-marker" "turn-marker" ravi.id
        "‘Will the other side have circles?’ Nila asks. Ravi turns the marker over on the tray. The clay makes a soft tap; this side is plain too. He leaves it on the tray for everyone to see.\n\n‘No hidden blue there,’ says Zaki. Nila looks from the oval to the folded paper. ‘Then the same guess gives us two different answers.’"
        "Ravi turned the marker; its other side was plain too."
        :after #("fetch-marker")
        :reveal #(#(marker.id tray))
        :pattern "ask ?thing to turn the marker")

      (Beat "compare" "compare-patterns" nila.id
        "Nila holds her hands over the two things without moving either. ‘We could open my sheet and let people count. Or we could leave it folded beside the marker and ask which plain thing has a pattern inside.’\n\nZaki likes the surprise of the fold. Ravi likes giving people time to count. Nila looks at you. ‘Which show shall we make first?’"
        "Nila offered an open counting show and a folded guessing show."
        :after #("turn-marker")
        :pattern "compare the two ideas with ?thing")

      (Beat "choose-open" "choose-open-show" nila.id
        "‘Let's let them count,’ you say. Nila smiles and points to the standing board. She wants the sheet open there, with enough space around the circles for a finger to follow them. Ravi says the marker can stay on its tray.\n\nNothing has moved yet. Nila waits beside the low board, ready for you to open the sheet with her."
        "Nila chose the open counting show with the visitor."
        :after #("compare") :group "show-choice"
        :pattern "choose the counting show with ?thing")

      (Beat "open-sheet" "open-sheet" nila.id
        "You hold one corner while Nila takes the other. Together you open the sheet and set it on the standing board. Three blue circles show in a row, a little uneven and very bright. The marker remains on its tray.\n\nNila counts under her breath, then grins. ‘All three. I thought the middle one might have been caught in the fold.’"
        "The visitor and Nila opened the sheet on the standing board."
        :after #("choose-open")
        :reveal #(#(sheet board))
        :pattern "open the sheet with ?thing")

      (Beat "count-circles" "count-circles" zaki.id
        "Zaki stands where he can see all three circles. He points to the first, then jumps straight to the last. ‘Two!’\n\nNila makes a loud little cough. He goes back, points again and finds the middle one. ‘Three. I was trying to be fast, and you caught me.’ Ravi smiles but lets Nila decide when the counting game is ready."
        "Zaki missed the middle circle, then counted all three."
        :after #("open-sheet")
        :pattern "try the circle count with ?thing")

      (Beat "open-end" "finish-open-show" nila.id
        "Nila invites you to count with her. This time she gives each circle its own pause: ‘One. Two. Three.’ A passerby joins in on the last number, and Nila bows so quickly that her hair falls across her eyes.\n\nThe open sheet stays on the standing board. Ravi keeps the clay marker on its separate tray while Nila asks for another count."
        "Nila began the counting show with the open sheet."
        :after #("count-circles")
        :pattern "start the counting show with ?thing")

      (Beat "choose-fold" "choose-fold-show" nila.id
        "‘Let them guess first,’ you say. Nila turns toward the little show frame. She wants the folded sheet there, with the marker beside it, so the two plain surfaces can be seen together. Ravi says he will place the marker himself.\n\nThe sheet is still on the low board and the marker is still on the tray. Nila gives you room to begin."
        "Nila chose the folded guessing show with the visitor."
        :after #("compare") :group "show-choice"
        :pattern "choose the guessing show with ?thing")

      (Beat "stage-fold" "stage-fold" nila.id
        "You and Nila lift the folded sheet from the low board and set it on the show frame. You keep the fold closed; the blue circles stay inside. Nila squares the paper with the edge of the frame and leaves an open place beside it.\n\n‘Don't tell them yet,’ she whispers. Zaki puts a hand over his mouth and nods."
        "The visitor and Nila moved the folded sheet onto the show frame."
        :after #("choose-fold")
        :reveal #(#(sheet frame))
        :pattern "stage the fold with ?thing")

      (Beat "place-marker" "place-marker" ravi.id
        "Ravi lifts the marker from the tray and sets it in the open place beside the folded sheet. The round clay edge makes a small tap on the frame. Both visible surfaces are plain, though one has a pattern hidden inside and the other has a plain back.\n\n‘Now they can make the same mistake I did,’ Zaki says, looking pleased."
        "Ravi moved the marker from its tray to the show frame."
        :after #("stage-fold")
        :reveal #(#(marker.id frame))
        :pattern "ask ?thing to place the marker")

      (Beat "fold-end" "finish-fold-show" nila.id
        "Nila holds out a hand toward the two plain shapes. ‘Which one has blue circles inside?’ she asks a passerby. Zaki looks very hard at the ground so he won't give the answer away. Ravi waits beside the frame.\n\nThe folded sheet and clay marker remain side by side while Nila listens to the guess. The circles are still hidden."
        "Nila began the guessing show with the fold and marker together."
        :after #("place-marker")
        :pattern "start the guessing show with ?thing")

      (Beat "zaki-mistake" "hear-zaki-mistake" zaki.id
        "‘I saw blue, then I saw none,’ Zaki says. ‘I thought my hand had done something terrible to her work.’ He rubs his palms on his trousers and looks at Nila. ‘I'm glad you checked the fold before I went looking for more blue.’\n\nNila says a quick look inside was enough to answer that question. Zaki gives her a little bow."
        "Zaki explained why he thought the circles had rubbed off."
        :after #("read-fold")
        :pattern "ask ?thing about his mistake")

      (Beat "ravi-promise" "hear-ravi-promise" ravi.id
        "Ravi says, ‘Zaki remembered what we agreed. The marker belongs to the cafe, and I can shift it or lend it. Today I'll do the moving myself.’ He speaks quietly, but Zaki hears and gives him a thumbs up.\n\n‘You can still tell me where you'd like it,’ Ravi adds. ‘An idea doesn't have to come from the person with the marker.’"
        "Ravi confirmed the promise and offered to hear ideas."
        :after #("remember-promise")
        :pattern "ask ?thing about the promise")

      (Beat "nila-blue" "hear-nila-blue" nila.id
        "‘I drew the circles with the blue I had,’ Nila says. ‘The first came out round. The second went a bit to one side, so I made the third a bit bigger.’ She draws three shapes in the air with her finger.\n\n‘Zaki says that makes them easier to count. I think he just likes the biggest one.’ Zaki doesn't deny it."
        "Nila described how she made the three circles."
        :pattern "ask ?thing about the blue")

      (Beat "zaki-cafe" "hear-zaki-cafe" zaki.id
        "Zaki glances at the cafe door. ‘I work here, so I see the marker when Ravi brings it out. It's small, but it does its job without a word on it.’ He spreads his hands. ‘I like things that can be understood at a glance. Today my glance at the paper wasn't quite enough.’\n\nNila gives him an understanding nod."
        "Zaki described why the plain marker is interesting to him."
        :after #("catch-sheet")
        :pattern "ask ?thing about the cafe")

      (Beat "ravi-shelf" "hear-ravi-shelf" ravi.id
        "Ravi points back toward the cafe. ‘I brought the marker from the High Table's keeper shelf. It was ready, and the clay felt dry in my hand.’ He holds up his fingers as if measuring the little oval.\n\n‘The shelf is high, so I keep track of where I set the marker when I bring it down. I don't want anyone hunting for it later.’"
        "Ravi described where he found the marker."
        :after #("fetch-marker")
        :pattern "ask ?thing about the shelf")

      (Beat "nila-show" "hear-nila-show" nila.id
        "Nila says, ‘A count lets everyone see the circles at once. A guess lets them be wrong for a moment, like Zaki was.’ She smiles at him, and he makes an injured face.\n\n‘Either can be funny if we give people time to answer,’ she adds. ‘I don't want to do all the talking while everyone else just watches my hands.’"
        "Nila explained what she likes about each kind of show."
        :after #("compare")
        :pattern "ask ?thing about the audience")

      (Beat "zaki-guess" "hear-zaki-guess" zaki.id
        "‘I'll try not to shout the answer,’ Zaki says. ‘But I might ask someone to tell me why they picked one thing rather than the other. A good guess is more fun when you can hear it being made.’\n\nHe lowers his voice to a whisper for the last words. Nila whispers back, ‘That isn't much quieter.’ Both of them laugh."
        "Zaki offered to listen to people's guesses."
        :after #("compare")
        :pattern "ask ?thing about guessing")

      (Beat "ravi-clay" "hear-ravi-clay" ravi.id
        "Ravi describes the marker with his hands: a small oval, a rounded edge, a plain face and a plain back. ‘The gray trim is easy to see against the tan clay,’ he says. ‘The two sides don't give us a secret pattern.’\n\nNila says that makes it a good neighbor for her paper. Ravi agrees that the difference is worth showing."
        "Ravi described the shape and plain sides of the marker."
        :after #("turn-marker")
        :pattern "ask ?thing about the clay")
    )
    :rooms [road.id cafe.id high-table.id]
    :cast {ravi.id road.id zaki.id road.id nila.id road.id}
    :props {marker.id shelf
            shelf high-table.id
            board road.id
            low-board road.id
            frame road.id
            tray road.id
            sheet board}
    :local {shelf (Entity "feature" "keeper shelf" #("shelf")
                    "The high shelf at the High Table is for the keeper.")
            board (Entity "feature" "standing board" #("standing board")
                    "A board stands outside for Nila's little show.")
            low-board (Entity "feature" "low board" #("low board")
                    "A low board gives the paper a place to rest.")
            frame (Entity "feature" "show frame" #("frame")
                    "The little show frame has space for the sheet and the marker.")
            tray (Entity "feature" "small tray" #("tray")
                    "A small tray stands beside Ravi.")
            sheet (Entity "feature" "paper sheet" #("sheet" "paper")
                    "Nila's sheet is for the show. Ask what pattern can we see to find out what is showing.")}
    :fixtures [marker.id shelf board low-board frame tray sheet]
    :open-holders {board "on" low-board "on" frame "on" tray "on"}
    :aliases {ravi.id #("ravi")
              zaki.id #("zaki")
              nila.id #("nila")
              marker.id #("marker" "place marker")}
    :answers {"where is the marker" marker-place
              "where is the sheet" sheet-place
              "what pattern can we see" visible-pattern
              "what is the show plan" show-plan
              "what did zaki promise" promise-state
              "what happened when the marker turned" turn-state
              "what did zaki think" mistake-state}
    :village v))

(setv common
  #("ask nila about the circles"
    "what pattern can we see"
    "where is the sheet"
    "catch the sheet with nila"
    "what pattern can we see"
    "where is the sheet"
    "peek inside the fold with nila"
    "ask zaki about the clay marker"
    "where is the marker"
    "invite ravi to bring the marker"
    "where is the marker"
    "what happened when the marker turned"
    "ask ravi to turn the marker"
    "what happened when the marker turned"
    "compare the two ideas with nila"))

(setv open-route
  #("choose the counting show with nila"
    "what is the show plan"
    "what pattern can we see"
    "where is the sheet"
    "open the sheet with nila"
    "what pattern can we see"
    "where is the sheet"
    "try the circle count with zaki"
    "start the counting show with nila"))

(setv fold-route
  #("choose the guessing show with nila"
    "what is the show plan"
    "what pattern can we see"
    "where is the sheet"
    "stage the fold with nila"
    "what pattern can we see"
    "where is the sheet"
    "where is the marker"
    "ask ravi to place the marker"
    "where is the marker"
    "start the guessing show with nila"))

(setv walkthroughs
  {"open-end" (+ common open-route)
   "fold-end" (+ common fold-route)})

(setv optional-walkthroughs
  {"open-end"
    (+ common
       #("ask zaki about his mistake"
         "ask ravi about the promise"
         "ask nila about the blue"
         "ask zaki about the cafe"
         "ask ravi about the shelf"
         "ask nila about the audience"
         "ask zaki about guessing"
         "ask ravi about the clay")
       open-route)
   "fold-end"
    (+ common
       #("ask nila about the blue"
         "ask ravi about the promise"
         "ask zaki about his mistake"
         "ask ravi about the clay")
       fold-route)})
