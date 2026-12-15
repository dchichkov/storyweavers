"An unexpected place for Ginger changes a small trial on Red Sill."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      marker (v.fact "acorn-woodshop-marking-table-place-marker")
      shop (v.fact "acorn-woodshop")
      table (v.fact "acorn-woodshop-marking-table")
      road (v.fact "red-sill")
      mina (v.fact "mina-soto")
      lise (v.fact "lise-clay")
      mina-pronouns (get mina.fields "pronouns")
      lise-pronouns (get lise.fields "pronouns")
      ginger "maplefold-ginger"
      nook "sill-trial-nook"
      screen "sill-trial-screen"
      stand "sill-trial-stand"
      tray "sill-trial-tray"
      board "sill-trial-board"
      card "sill-trial-card")

(assert (and (= (marker.attribute "base") "clay")
             (= (marker.attribute "shape") "oval")
             (= (get marker.fields "state") "ready")))
(assert (and (= (marker.one "owner") shop.id)
             (= (marker.one "kept-at") table.id)
             (marker.allowed? "shift" mina.id)))
(assert (and (= (get shop.fields "access") "staff")
             (= (get table.fields "setting") "inside")
             (= (table.one "building") shop.id)))
(assert (and (= mina-pronouns "she") (= lise-pronouns "she")
             (in ginger (lise.targets "pets"))
             (in shop.id (lise.targets "works-at"))))
(assert (and (= (road.attribute "access") "open")
             (in "acorn-row" (road.targets "joins"))))

(setv entry-room road.id
      anchor-facts #("acorn-woodshop-marking-table-place-marker"
                     "acorn-woodshop"
                     "acorn-woodshop-marking-table"
                     "red-sill"
                     "mina-soto"
                     "lise-clay"))

(defn marker-place [w]
  (at-item w marker.id))

(defn screen-place [w]
  (at-item w screen))

(defn ginger-place [w]
  (setv place (.get w.positions ginger))
  (cond
    (= place nook)
      (if (= (.get w.positions screen) nook)
        "Ginger is behind the screen, out of ordinary view."
        "Ginger is in the screen nook. With the screen aside, she is visible.")
    (= place road.id) "Ginger is on Red Sill, outside the screen nook."
    True (at-item w ginger)))

(defn view-state [w]
  (if (= (.get w.positions screen) nook)
    "The screen blocks the direct view into the nook. The low board is on the near side."
    "The screen is aside; there is an open view into the nook."))

(defn try-state [w]
  (cond
    (in "wait-out" w.story)
      "Ginger came out after the quiet call. Lise saw her arrive beside the board."
    (in "call-again" w.story)
      "Lise made a quiet call. Ginger came out; the marker was already on the board."
    (in "first-view" w.story)
      "Lise could see Ginger through the opening after the screen was moved."
    (in "first-call" w.story)
      "Lise called from the path. Ginger went behind the screen instead of coming to her."
    True "Lise has not yet made the first call."))

(defn plan-state [w]
  (cond
    (in "screen-end" w.story)
      "The screen is aside and the marker remains on the tray."
    (in "board-end" w.story)
      "The screen remains in place and the marker remains on the low board."
    (in "choose-screen" w.story)
      "The plan is to shift the screen, not to move the marker."
    (in "choose-board" w.story)
      "The plan is to bring the marker nearer on the low board and wait."
    True "No next try has been chosen."))

(setv story-type
  (connected-story
    "Ginger Behind the Screen"
    road.id
    "Ginger slips behind a small screen just as Lise calls her. The screen gives a soft knock, then stands still. Mina holds a small tan tile in her left hand and looks toward the sound.

Lise wanted Ginger to wait beside her while Mina showed you the Marking Table place marker. Instead, Ginger has chosen the space behind the screen. The three of you are on the public path outside Acorn Woodshop."
    "Work out a next try that makes room for Ginger's choice and leaves Mina's marker in a known place."
    {"screen-end" #("screen-aside"
                    "The screen stands aside, and the marker is visible on the tray.")
     "board-end" #("board-nearby"
                   "The screen stays up, and the marker is visible on the low board.")}
    #(
      (Beat "first-call" "call-first" lise.id
        "You call Ginger with Lise. Ginger's tail was the last thing either of you saw: instead of coming to Lise, she went behind the screen. The canvas gives one more little shake. ‘Well,’ Lise says in her low voice, ‘I thought she'd stay beside me.’ She doesn't follow Ginger into the narrow space. Mina keeps the tile in her hand."
        "Ginger went behind the screen instead of coming to Lise."
        :pattern "call ginger with ?thing")

      (Beat "gap" "spot-gap" lise.id
        "Lise crouches at the end of the screen and looks along it. ‘I can't see her from this side. The gap is too narrow for me to turn and look without moving the screen.’ A breeze brings a smell of wood from the shop door. You can see the edge of the nook, but the screen is between you and Ginger."
        "Lise found that the screen blocks her view into the nook."
        :after #("first-call") :pattern "spot the gap with ?thing")

      (Beat "marker-story" "hear-marker" mina.id
        "Mina opens her hand just enough for you to see the small oval tile. Its tan clay has a gray edge, and its face is plain. ‘It's the place marker for the Marking Table,’ she says. ‘I brought it out to show you; I can shift it and take it back. It usually has a high shelf inside.’ She closes her fingers around it again."
        "Mina showed the marker in her hand and named its place."
        :after #("gap") :pattern "ask ?thing about the tile")

      (Beat "set-tray" "set-tray" mina.id
        "At your suggestion, Mina sets the actual marker face up on the tray. It makes a small, dry click. From the path you can see its plain face, but the screen still stands between the tray and the nook. ‘I wanted you to see it without my hand in the way,’ Mina says. She keeps her hand near the tray, not over the tile."
        "Mina placed the marker on the tray."
        :after #("marker-story") :reveal #(#(marker.id tray))
        :pattern "set out the marker with ?thing")

      (Beat "blocked-view" "test-view" lise.id
        "You and Lise try looking from beside the tray. The marker is clear to you; the space behind the screen isn't. Lise leans sideways, then stops before her shoulder touches the canvas. ‘I can't see where Ginger is looking,’ she says. ‘Calling louder won't make this screen clear.’ Mina turns the tray a little in place without moving the tile off it."
        "The tray is visible from the path, but the screen blocks the nook."
        :after #("set-tray") :pattern "test the view with ?thing")

      (Beat "compare" "weigh-tries" mina.id
        "Mina points to the stand beside the screen, then to the low board nearer its end. ‘We could move the screen onto that stand and leave the tile here. Or I could put the tile on the board, and Lise could give Ginger time to come out.’ Lise nods. ‘Either way, let's not reach behind the screen for her.’ Nothing moves while you consider."
        "Mina offered a screen try and a board try."
        :after #("blocked-view") :pattern "weigh the next try with ?thing")

      (Beat "choose-screen" "choose-screen" lise.id
        "You suggest opening the view by shifting the screen. Lise studies the stand and says, ‘That gives her the same place to stay, if she wants it.’ Mina is happy to leave the tile on the tray while you try. Lise puts her hands at her sides, ready to watch the nook; the screen has not moved yet."
        "The next try is to shift the screen."
        :after #("compare") :group "next-try"
        :pattern "choose the open view with ?thing")

      (Beat "shift-screen" "shift-screen" lise.id
        "You lift the light screen with Lise and settle it against the side stand. Its lower edge taps the stand twice before it rests. The opening is wide enough to see the nook now. Ginger is sitting there, facing out, with one paw over the other. She blinks at you but doesn't get up. The marker stays on the tray."
        "The screen moved to the stand, revealing Ginger in the nook."
        :after #("choose-screen") :reveal #(#(screen stand))
        :pattern "shift the screen with ?thing")

      (Beat "first-view" "notice-ginger" lise.id
        "Lise gives a short laugh. ‘There you are. You found a good place to sit, didn't you?’ Ginger looks at her, then settles her chin over her paws. Lise can see her without leaning into the nook. Mina looks from Ginger to the tile on the tray. ‘I can leave it where it is,’ she says, ‘and still see both of you.’"
        "Lise saw Ginger resting in the open view."
        :after #("shift-screen") :pattern "notice ginger with ?thing")

      (Beat "screen-end" "finish-screen" mina.id
        "Mina checks the tile from the path: its plain face is up, and its rounded edge is clear beside the rim of the tray. She leaves it there while Lise sits near the opening. Ginger stays in the nook for this moment. ‘When I'm ready, I'll take the marker back inside,’ Mina says. ‘For now, nobody has to guess where it went.’"
        "The marker remains on the tray with the screen aside."
        :after #("first-view") :pattern "finish at the tray with ?thing")

      (Beat "choose-board" "choose-board" mina.id
        "You suggest using the low board and waiting instead of opening the screen. Mina considers the short distance from the tray to the board. ‘I can move the tile there,’ she says. Lise prefers a quiet call to reaching behind the canvas. The marker is still on the tray, and the screen still covers the nook. You have only agreed on the next try."
        "The next try is to use the low board and wait."
        :after #("compare") :group "next-try"
        :pattern "choose the low board with ?thing")

      (Beat "move-board" "move-marker" mina.id
        "Mina lifts the tile from the tray and sets it on the low board near the end of the screen. You steady the board with one hand. The tile lands flat, its plain face up. ‘Closer, but still on this side,’ Mina says. Neither of you can see through the screen. Lise waits a little way back, leaving the opening clear."
        "Mina moved the marker from the tray to the low board."
        :after #("choose-board") :reveal #(#(marker.id board))
        :pattern "move the marker with ?thing")

      (Beat "call-again" "call-quietly" lise.id
        "You stand with Lise beyond the end of the board. She says, softly, ‘Ginger, over here.’ For a moment there is only the sound of steps on Red Sill. Then Ginger comes around the end of the screen and stops beside Lise. She does not touch the tile. Lise smiles but lets her stand without pulling her closer."
        "Ginger came out after Lise's quiet call."
        :after #("move-board") :reveal #(#(ginger road.id))
        :pattern "call quietly with ?thing")

      (Beat "wait-out" "wait-ginger" lise.id
        "You wait beside Lise rather than calling again. Ginger sniffs the edge of the board, looks up at Lise, and stays on the path. Mina can see the tile, and Lise can see Ginger without looking behind the screen. ‘I thought she had to stay by me for the first try,’ Lise says. ‘Giving her another way out worked this time.’"
        "Lise watched Ginger stay outside beside the board."
        :after #("call-again") :pattern "wait beside ginger with ?thing")

      (Beat "board-end" "finish-board" mina.id
        "Mina leaves the marker flat on the low board while she and Lise stand with Ginger. The screen is still in its first place. ‘I'll pick the tile up before we go,’ Mina says. Lise gives Ginger room to turn, and Ginger moves her nose away from the board. The open tray is farther back along the path."
        "The marker remains on the low board with the screen in place."
        :after #("wait-out") :pattern "finish at the board with ?thing")

      (Beat "tile-feel" "ask-clay" mina.id
        "Mina rubs a thumb against her own palm to show the size of the tile. ‘It's light, but it isn't paper. The edge is round and the grip is firm.’ She says its two plain sides are alike to a quick look. ‘I use the place it belongs to tell you what it marks, not a picture on its face.’"
        "Mina described the small plain clay marker."
        :after #("marker-story") :pattern "ask ?thing about the clay")

      (Beat "ginger-choice" "ask-choice" lise.id
        "Lise shakes her head at her first guess. ‘I called because I thought Ginger would wait beside me. She chose the space behind the screen instead.’ She doesn't claim to know why Ginger went there. ‘I can make another place inviting and wait to see, or I can change my own view. I can't decide what she'll choose next.’"
        "Lise distinguished her first guess from Ginger's choice."
        :after #("first-call") :pattern "ask ?thing about ginger choosing")

      (Beat "gap-distance" "measure-gap" lise.id
        "You hold your hands apart beside the end of the screen. Lise compares the gap with the width of her shoulders. ‘I could turn sideways, but then I'd be between Ginger and this way out,’ she says. She steps back onto the path. The little space may be comfortable for Ginger, but it isn't a good place for both of you to crowd into."
        "Lise compared the narrow gap with her shoulders."
        :after #("gap") :pattern "measure the gap with ?thing")

      (Beat "set-card" "set-card" mina.id
        "A blank card lies on the side stand. You ask whether it could help show the pale tile against the tray. Mina says yes, and you slide the card onto one side of the tray, leaving the other side free. The card's edge curls a little in the air. It is only a background; it isn't another place marker."
        "The visitor moved a blank card from the stand to the tray."
        :after #("marker-story") :reveal #(#(card tray))
        :pattern "set the card with ?thing")

      (Beat "card-light" "test-card" mina.id
        "You tilt your head over the card with Mina. One side catches the soft daylight; the other looks a little darker where the edge curls. ‘That might help my eyes find a pale edge,’ she says. You leave the card where it is. Mina likes that it has no writing to confuse with a mark on the tile."
        "Mina noticed the light and dark on the blank card."
        :after #("set-card") :pattern "test the card with ?thing")

      (Beat "shelf-memory" "recall-shelf" mina.id
        "Mina tells you how she brought the marker out before you arrived. The shelf at the Marking Table is high, so she took her time reaching it. ‘I wanted to show you the real one, not draw another tile and call it the same thing.’ The table itself is inside the shop; the showing is taking place out here."
        "Mina recalled bringing the actual marker from its high shelf."
        :after #("marker-story") :pattern "recall the shelf with ?thing")

      (Beat "quiet-voice" "ask-quiet" lise.id
        "Lise speaks so softly that you have to turn toward her. ‘When I call Ginger, I like to leave a pause after her name. If I keep talking, I might miss what she does.’ She grins at herself. ‘I missed it the first time anyway. I was looking at Mina and the tile when Ginger slipped behind the screen.’"
        "Lise explained that she missed Ginger's first movement."
        :after #("first-call") :pattern "ask ?thing about a quiet call")
    )
    :rooms [road.id shop.id table.id]
    :closed [shop.id table.id]
    :cast {mina.id road.id lise.id road.id ginger nook}
    :props {marker.id mina.id
            nook road.id screen nook stand road.id
            tray road.id board road.id card stand}
    :local {ginger (Entity "person" "Ginger" #("ginger")
                    "Lise's dog Ginger has a quick tail.")
            nook (Entity "feature" "the screen nook" #("nook")
                  "A small space beside the path, just big enough for Ginger to sit.")
            screen (Entity "feature" "the light screen" #("screen")
                    "A light canvas screen with a wooden edge.")
            stand (Entity "feature" "the side stand" #("stand")
                   "A low stand beside the screen.")
            tray (Entity "feature" "the wide tray" #("tray")
                  "A wide tray with a low rim.")
            board (Entity "feature" "the low board" #("board")
                   "A flat board near the end of the screen.")
            card (Entity "feature" "the blank card" #("card")
                  "A pale card with a slightly curled edge.")}
    :fixtures [marker.id nook screen stand tray board card]
    :open-holders {nook "in" stand "on" tray "on" board "on"}
    :holder-covers {nook screen}
    :aliases {mina.id #("mina") lise.id #("lise")
              marker.id #("marker" "tile")}
    :answers {"where is the marker" marker-place
              "where is the screen" screen-place
              "where is ginger" ginger-place
              "what blocks the view" view-state
              "what did lise try" try-state
              "what is the next try" plan-state}
    :village v))

(setv common
  #("call ginger with lise"
    "where is ginger"
    "spot the gap with lise"
    "ask mina about the tile"
    "where is the marker"
    "set out the marker with mina"
    "where is the marker"
    "test the view with lise"
    "weigh the next try with mina"))

(setv screen-route
  #("where is the marker"
    "choose the open view with lise"
    "where is the marker"
    "where is the screen"
    "where is ginger"
    "shift the screen with lise"
    "where is the screen"
    "where is ginger"
    "notice ginger with lise"
    "finish at the tray with mina"))

(setv board-route
  #("where is the marker"
    "choose the low board with mina"
    "where is the marker"
    "move the marker with mina"
    "where is the marker"
    "where is ginger"
    "call quietly with lise"
    "where is ginger"
    "wait beside ginger with lise"
    "finish at the board with mina"))

(setv walkthroughs
  {"screen-end" (+ common screen-route)
   "board-end" (+ common board-route)})

(setv optional-walkthroughs
  {"screen-end"
   (+ common
      #("ask mina about the clay"
        "ask lise about ginger choosing"
        "measure the gap with lise"
        "set the card with mina"
        "test the card with mina"
        "recall the shelf with mina"
        "ask lise about a quiet call")
      screen-route)})
