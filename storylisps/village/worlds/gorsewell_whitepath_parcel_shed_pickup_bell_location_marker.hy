"A split clip outside the parcel shed."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      marker (v.fact "whitepath-parcel-shed-pickup-bell-location-marker")
      shed (v.fact "whitepath-parcel-shed")
      bell (v.fact "whitepath-parcel-shed-pickup-bell")
      osman (v.fact "osman-yildiz")
      sena (v.fact "sena-yildiz")
      road (v.fact "whitepath")
      lane (v.fact "haw-lane"))

(assert (and (= (marker.one "owner") shed.id)
             (= (marker.one "kept-at") bell.id)))
(assert (and (= (marker.attribute "base") "wood")
             (= (marker.attribute "shape") "oval")
             (= (marker.attribute "face") "plain")))
(assert (and (marker.allowed? "shift" osman.id)
             (marker.allowed? "lend" osman.id)))
(assert (and (= (get shed.fields "access") "staff")
             (= (get bell.fields "access") "staff")
             (= (get (get bell.slots "shelf") "access") "keeper")))
(assert (and (= (get osman.fields "pronouns") "he")
             (= (get sena.fields "pronouns") "she")
             (in osman.id (sena.targets "parent"))
             (in lane.id (road.targets "joins"))
             (= (road.attribute "access") "open")))

(setv entry-room road.id
      anchor-facts #("whitepath-parcel-shed-pickup-bell-location-marker"
                     "whitepath-parcel-shed"
                     "whitepath-parcel-shed-pickup-bell"
                     "osman-yildiz"
                     "sena-yildiz"
                     "whitepath"
                     "haw-lane")
      tray "bell-clip-tray"
      clip "bell-clip-split"
      stand "bell-clip-stand"
      board "bell-clip-board"
      strip "bell-clip-strip"
      card "bell-clip-card")

(defn marker-place [w]
  (at-item w marker.id))

(defn clip-place [w]
  (at-item w clip))

(defn clip-condition [w]
  (cond
    (in "bind-clip" w.story)
    "The split is held closed under the strip. The binding makes the clip usable for this marker, but covers the broken edges."
    (in "try-clip" w.story)
    "The clip has a split along one arm. The edges are still open to view."
    True
    "There has been a snap, but you have not yet found what gave way."))

(defn choice-state [w]
  (cond
    (in "choose-bind" w.story)
    "Osman chose to bind the clip. The choice itself did not move the marker or the clip."
    (in "choose-evidence" w.story)
    "Osman chose to keep the split open for a closer look. The choice itself did not move the marker or the clip."
    (in "weigh-options" w.story)
    "Osman has heard both plans and has not chosen one yet."
    True
    "Osman has not yet heard both plans."))

(defn sena-memory [w]
  (if (in "try-clip" w.story)
    "Sena saw the clip open at the split when you tested it. Earlier, she had pressed its arms together and heard the snap."
    "Sena pressed the clip and heard a snap. She has not yet seen your test of the split."))

(defn loan-state [w]
  (if (in "lend-marker" w.story)
    (+ "Osman lent you the marker for this work. " (marker-place w))
    "Osman has the marker. He has not yet lent it to you."))

(setv story-type
 (connected-story
  "Sena and the Split Clip"
  road.id
  "Snap! Outside the Whitepath Parcel Shed, Sena opens her hand over a small tray. A wooden clip has come apart along one arm. Osman has the green Pickup Bell location marker in his hand; he brought it out from its high shelf to see whether the clip would hold it. Sena had wanted to help him set up a small stand. Now the clip will not grip, and she is looking at the broken edge."
  "Help Osman decide whether to bind the clip now or leave its split visible, then carry out his choice."
  {"bind-end" #("clip-bound" "The marker rests on the bound clip outside the shed.")
   "evidence-end" #("split-visible" "The marker and the open split remain visible on the board.")}

  #((Beat "hear-snap" "hear-snap" osman.id
     "Osman turns the green oval in his palm. ‘That was not the sound I wanted,’ he says. On the tray, the little clip lies beside a narrow stand. He had brought the marker outside from the Pickup Bell shelf to try the stand; Sena offered to help. She looks at the clip rather than at him. ‘I only pressed it,’ she says."
     "Osman and Sena heard the clip snap."
     :pattern "listen for the snap with ?thing")

    (Beat "try-clip" "try-clip" sena.id
     "You press the clip gently as Sena watches. Its jaws meet for an instant, then one arm opens along a thin split. The clip cannot hold the stand; it stays on the tray. Sena draws in a breath. ‘I thought pressing harder would make it grip. I didn't see that line.’ Osman turns the marker over in his hand and waits for her to look again."
     "The clip failed to grip, and Sena saw the split."
     :after #("hear-snap")
     :pattern "try the clip with ?thing")

    (Beat "show-split" "show-split" osman.id
     "You point out the thin line to Osman without lifting the clip. He bends close enough to see the pale wood between its edges. ‘Oh. I was looking at the jaws, not the arm.’ Sena says she heard the snap before the line opened. Osman keeps the marker in his hand while they consider what the clip might have to hold."
     "Osman saw the split in the clip."
     :after #("try-clip")
     :pattern "show the split to ?thing")

    (Beat "lend-marker" "lend-marker" osman.id
     "Osman offers you the marker. ‘Will you hold this while we work? It's the one from the Pickup Bell shelf.’ You take the small, light oval and put it in your pack. Its green face is plain, with gray trim and a rounded edge. The clip remains on the tray. Sena brings her face close to the split, keeping her hands back."
     "Osman lent the marker to the visitor."
     :after #("show-split")
     :reveal #(#(marker.id "pack"))
     :pattern "borrow the marker from ?thing")

    (Beat "trace-split" "trace-split" sena.id
     "You trace the line beside the split with a fingertip, without pressing the two sides together. It runs along the arm, not across the jaws. Sena holds the tray steady. ‘There,’ she says, pointing to the place where the edges first parted. In the soft light, a pale line shows between them. A binding could close that line, but would cover it too."
     "The visitor followed the open split with a finger."
     :after #("lend-marker")
     :carry #(marker.id)
     :pattern "trace the split with ?thing")

    (Beat "weigh-options" "weigh-options" osman.id
     "Osman sets the stand and a flat board beside the tray. ‘A strip could hold the arm together,’ he says. ‘Then we could try the marker on the clip. Or we could leave the split open on the board and draw where it starts.’ Sena prefers the drawing. Osman likes the thought of a working clip. He asks you to help him choose."
     "Osman considered binding the clip or keeping its split visible."
     :after #("trace-split")
     :pattern "weigh the two plans with ?thing")

    (Beat "sena-memory" "recall-snap" sena.id
     "Sena rubs her thumb against her palm. ‘I pressed the arms together because the jaws looked uneven. Then I heard the snap. When you tried it, I saw the line open.’ She is quiet for a moment. ‘I was looking at the end, not the side. I want to be able to show someone exactly where that line is.’"
     "Sena described what she saw at the test."
     :after #("try-clip")
     :pattern "ask ?thing what she saw")

    (Beat "plain-marker" "describe-marker" osman.id
     "‘Both faces are plain,’ Osman says. ‘It's the little green oval from the Pickup Bell, not a label with words on it.’ He shows its size between his finger and thumb, rather than reaching for it. ‘I wanted to see whether this stand would hold it where it could be seen. That was my idea before we heard the snap.’"
     "Osman described the marker and his earlier plan."
     :after #("lend-marker")
     :pattern "ask ?thing about the green oval")

    (Beat "ask-drawing" "consider-drawing" sena.id
     "Sena points to the edge of the board. ‘A drawing wouldn't mend anything. But I could mark the place where the line starts and which way it runs.’ She holds up a finger, then bends it at the middle. ‘If the strip covers it, we can still say what we saw. We just can't show the open edges in the same way.’"
     "Sena explained why a drawing could help."
     :after #("trace-split")
     :pattern "ask ?thing about a drawing")

    (Beat "choose-bind" "choose-bind" osman.id
     "You suggest binding the arm now. Osman nods. ‘I'd like to know if the clip will hold the marker today.’ Sena looks once more at the pale line. ‘All right. I saw where it opened.’ The clip is still on the tray and the marker is still with you. Osman finds a narrow cloth strip; nobody has tied it yet."
     "Osman chose the binding plan."
     :after #("weigh-options")
     :group "clip-plan"
     :pattern "choose the binding with ?thing")

    (Beat "bind-clip" "bind-clip" sena.id
     "You hold the clip against the tray while Sena wraps a narrow cloth strip around the split arm. She draws the ends together and tucks them in. The pale line closes beneath the cloth. ‘There,’ she says, then checks the jaws with one careful press. They meet and open again. The binding covers the broken edges, so the split can no longer be seen."
     "Sena bound the split arm, covering the edges."
     :after #("choose-bind")
     :reveal #(#(strip clip))
     :pattern "bind the split with ?thing")

    (Beat "seat-clip" "seat-clip" osman.id
     "At your suggestion, Osman lifts the bound clip from the tray and seats it on the small stand. He presses the lower end against the top, then lets go. The clip stays there. The cloth ends lie close to the wood, and the jaws face upward. ‘It stands,’ he says. ‘That doesn't tell us yet whether it will hold the marker.’"
     "Osman moved the bound clip onto the stand."
     :after #("bind-clip")
     :reveal #(#(clip stand))
     :pattern "seat the clip with ?thing")

    (Beat "fit-marker" "fit-marker" osman.id
     "You take the marker from your pack and ease its rounded edge between the jaws of the clip. Osman steadies the stand until you let go. The green oval remains upright on the clip, its plain face toward the street. The stand gives a small wobble and settles. Sena smiles. ‘It didn't fall. I thought the strip might make the jaws too stiff.’"
     "The visitor fitted the marker onto the bound clip."
     :after #("seat-clip")
     :carry #(marker.id)
     :reveal #(#(marker.id clip))
     :pattern "fit the marker with ?thing")

    (Beat "test-binding" "test-binding" sena.id
     "Sena taps the stand lightly, once. The marker tips with it but stays in the jaws. She puts her hands behind her back and waits for the stand to settle. ‘That works for now,’ she says. ‘I can't see the split under the strip, though.’ Osman agrees; he does not pull the cloth away just to look at the line again."
     "Sena saw the bound clip hold the marker through a light tap."
     :after #("fit-marker")
     :pattern "test the binding with ?thing")

    (Beat "bind-end" "finish-binding" osman.id
     "Osman lets go of the stand. The green marker remains upright, and the cloth holds the arm of the clip closed. ‘I wanted a working clip, and we have one to try,’ he says. Sena points to the covered place. ‘If you want to see the break again, the strip has to come off.’ He nods and leaves it as it is."
     "The marker remains on the bound clip."
     :after #("test-binding")
     :pattern "finish the binding with ?thing")

    (Beat "choose-evidence" "choose-evidence" osman.id
     "You suggest leaving the split open. Osman looks from the stand to the clip, then nods. ‘We won't have a working clip today. But I would like someone to see how that arm gave way.’ Sena pulls the board closer without touching the clip. The marker remains with you, and the clip is still on the tray; the choice has not moved either one."
     "Osman chose to keep the split visible."
     :after #("weigh-options")
     :group "clip-plan"
     :pattern "choose the open split with ?thing")

    (Beat "draw-split" "draw-split" sena.id
     "Sena brings out a small card and draws the clip in a few quick lines. You point to the place where the split begins, and she adds a short arrow. ‘Not the jaws,’ she says. ‘The arm.’ She sets the card on the tray beside the clip. The drawing is rough, but the arrow gives a viewer somewhere to start looking."
     "Sena drew the split and placed the card on the tray."
     :after #("choose-evidence")
     :reveal #(#(card tray))
     :pattern "draw the split with ?thing")

    (Beat "set-marker" "set-marker" osman.id
     "You take the marker from your pack and lay it flat on the board. Its green face catches the soft light, and the rounded gray edge lies clear of the board's rim. Osman has room to set the clip beside it without hiding the oval. ‘It won't stand up here,’ he says, ‘but we can still see it while we look at the clip.’"
     "The visitor placed the marker flat on the board."
     :after #("draw-split")
     :carry #(marker.id)
     :reveal #(#(marker.id board))
     :pattern "lay the marker beside ?thing")

    (Beat "set-clip" "set-clip" sena.id
     "You lift the clip by its intact end and place it on the board beside the marker. Sena turns the board a little so the pale split catches the light. The broken edges stay open, and the card remains on the tray. Osman bends down. ‘I can see where it starts now. I couldn't when I was watching the jaws.’"
     "The visitor placed the open clip beside the marker."
     :after #("set-marker")
     :reveal #(#(clip board))
     :pattern "display the split with ?thing")

    (Beat "evidence-end" "finish-evidence" osman.id
     "Osman leaves the clip and marker side by side on the board. The clip still cannot grip, but its split is clear to anyone who comes to look. Sena sets her finger beside the arrow on the card without covering the drawing. ‘That's the place,’ she says. Osman looks from the arrow to the pale line and gives her a quick smile."
     "The open split and the marker remain on the board."
     :after #("set-clip")
     :pattern "finish the display with ?thing")

    (Beat "ask-pressure" "recall-pressure" sena.id
     "‘I didn't mean to break it,’ Sena says. She presses her own fingertips together to show how she held the arms. ‘I thought more pressure would make the jaws meet. When you tried it, the side opened instead.’ She lets her hands fall. ‘Now I know which part to watch if someone asks me what happened.’"
     "Sena described her mistaken attempt."
     :after #("try-clip")
     :pattern "ask ?thing about the pressure")

    (Beat "ask-shelf" "recall-shelf" osman.id
     "Osman points toward the shed. ‘The marker was on the high shelf at the Pickup Bell. I brought it out to try the stand here.’ He glances at Sena. ‘We don't have to go inside to see the clip.’ The street is quiet enough for the faint sound of the cloth at his sleeve as he folds his arms."
     "Osman described where he brought the marker from."
     :after #("hear-snap")
     :pattern "ask ?thing about the shelf"))

  :rooms [road.id lane.id shed.id bell.id]
  :closed [shed.id bell.id]
  :cast {osman.id road.id
         sena.id road.id}
  :props {marker.id osman.id
          tray road.id
          clip tray
          stand road.id
          board road.id
          strip None
          card None}
  :local {tray (Entity "feature" "small tray" #("tray")
                 "A small tray with room for the clip.")
          clip (Entity "feature" "wooden clip" #("clip")
                 "A small wooden clip with two jaws and two arms.")
          stand (Entity "feature" "narrow stand" #("stand")
                  "A narrow stand with a place for a clip at the top.")
          board (Entity "feature" "flat board" #("board")
                  "A flat board with room for the marker and clip.")
          strip (Entity "feature" "cloth strip" #("strip")
                  "A narrow strip of cloth.")
          card (Entity "feature" "drawing card" #("card")
                 "A small card for a drawing.")}
  :fixtures [tray clip stand board strip card]
  :open-holders {tray "on" clip "on" stand "on" board "on"}
  :aliases {osman.id #("osman")
            sena.id #("sena")
            marker.id #("marker" "green oval")}
  :answers {"where is the marker" marker-place
            "where is the clip" clip-place
            "what happened to the clip" clip-condition
            "what did osman choose" choice-state
            "what did sena see" sena-memory
            "who has the marker" loan-state}
  :village v))

(setv common
  #("listen for the snap with osman"
    "what happened to the clip"
    "try the clip with sena"
    "what happened to the clip"
    "show the split to osman"
    "where is the marker"
    "borrow the marker from osman"
    "where is the marker"
    "trace the split with sena"
    "weigh the two plans with osman"
    "what did osman choose"))

(setv walkthroughs
  {"bind-end"
   (+ common
      #("choose the binding with osman"
        "what did osman choose"
        "what happened to the clip"
        "bind the split with sena"
        "what happened to the clip"
        "where is the clip"
        "seat the clip with osman"
        "where is the clip"
        "where is the marker"
        "fit the marker with osman"
        "where is the marker"
        "test the binding with sena"
        "finish the binding with osman"))
   "evidence-end"
   (+ common
      #("choose the open split with osman"
        "what did osman choose"
        "draw the split with sena"
        "where is the marker"
        "lay the marker beside osman"
        "where is the marker"
        "where is the clip"
        "display the split with sena"
        "where is the clip"
        "what happened to the clip"
        "finish the display with osman"))})

(setv optional-walkthroughs
  {"bind-end"
   (+ common
      #("ask sena what she saw"
        "ask osman about the green oval"
        "ask sena about a drawing"
        "ask sena about the pressure"
        "ask osman about the shelf"
        "go to haw lane"
        "go to whitepath"
        "choose the binding with osman"
        "bind the split with sena"
        "seat the clip with osman"
        "fit the marker with osman"
        "test the binding with sena"
        "finish the binding with osman"))
   "evidence-end"
   (+ common
      #("ask osman about the shelf"
        "ask sena about a drawing"
        "choose the open split with osman"
        "draw the split with sena"
        "lay the marker beside osman"
        "display the split with sena"
        "ask sena what she saw"
        "ask osman about the green oval"
        "ask sena about the pressure"
        "what did sena see"
        "finish the display with osman"))})
