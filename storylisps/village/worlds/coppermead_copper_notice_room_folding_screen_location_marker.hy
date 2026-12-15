"Ula's marker finds a second use on Bell Green."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      marker (v.fact "copper-notice-room-folding-screen-location-marker")
      screen (v.fact "copper-notice-room-folding-screen")
      notice (v.fact "copper-notice-room")
      street (v.fact "bell-green")
      ula (v.fact "ula-dunn")
      ren (v.fact "ren-tan")
      selma (v.fact "selma-kaur")
      shelf "copper-edge-keeper-shelf"
      basket "copper-edge-basket"
      patch "copper-edge-patch"
      stone "copper-edge-stone"
      ledge "copper-edge-ledge"
      board "copper-edge-board"
      sheet "copper-edge-sheet"
      clip "copper-edge-clip"
      cloth "copper-edge-cloth")

(assert (and (= (marker.attribute "base") "wood")
             (= (marker.attribute "face") "plain")
             (= (get marker.fields "state") "ready")))
(assert (and (= (marker.one "owner") notice.id)
             (= (marker.one "kept-at") screen.id)))
(assert (and (marker.allowed? "shift" ula.id)
             (marker.allowed? "lend" ula.id)
             (not (marker.allowed? "take" ula.id))))
(assert (and (= (street.attribute "access") "open")
             (= (notice.one "street") street.id)
             (= (screen.one "building") notice.id)))
(assert (and (= (get ula.fields "pronouns") "she")
             (= (get ren.fields "pronouns") "he")
             (= (get selma.fields "pronouns") "she")
             (in selma.id (ula.targets "neighbor"))))

(setv entry-room street.id
      anchor-facts #("copper-notice-room-folding-screen-location-marker"
                     "copper-notice-room-folding-screen"
                     "copper-notice-room"
                     "bell-green"
                     "ula-dunn"
                     "ren-tan"
                     "selma-kaur"))

(defn sheet-place [w] (at-item w sheet))
(defn marker-place [w] (at-item w marker.id))
(defn cloth-place [w] (at-item w cloth))

(defn ren-attempt [w]
  (if (in "catch-sheet" w.story)
    "Ren tried to catch the rising corner, but his sleeve brushed the sheet off the basket. It slid onto the paving."
    "Ren is pressing a corner against the basket. He has not tried to catch the sheet yet."))

(defn selma-plan [w]
  (cond
    (in "choose-ledge" w.story)
      "Selma chose the ledge: she wants the wooden marker to hold the sheet flat there."
    (in "choose-board" w.story)
      "Selma chose the board: she wants the clip to hold the sheet and the marker beside it as a guide."
    (in "compare-places" w.story)
      "Selma has heard both ideas, but she has not chosen one."
    True
      "Selma has not chosen a place for the sheet."))

(defn marker-work [w]
  (cond
    (= (.get w.positions marker.id) sheet)
      "The marker rests on the sheet. Its weight holds down a corner."
    (= (.get w.positions marker.id) board)
      "The marker rests on the board beside the sheet, where Selma can use its edge as a guide."
    (= (.get w.positions marker.id) ula.id)
      "Ula has the marker in her hand. She has not placed it for either plan."
    (= (.get w.positions marker.id) shelf)
      "The marker is still on the high keeper shelf at the Folding Screen."
    True
      (at-item w marker.id)))

(setv story-type
 (connected-story
  "Selma's Sheet and Ula's Wooden Oval"
  street.id
  "A sheet of paper lifts from a basket outside the Copper Notice Room. Ren has one finger on its corner and is calling for help; Selma reaches after it with a piece of cloth over her arm. Ula turns at the sound. The paper has the folds Selma wants to follow, but the breeze will not let her read and work at once."
  "Help Selma keep her sheet where she can use it."
  {"ledge-end" #("sheet-on-ledge" "The sheet stays on the ledge beneath the wooden marker, and Selma can read its folds.")
   "board-end" #("sheet-on-board" "The clipped sheet stays on the board, with the wooden marker beside it as a guide.")}
  #(
   (Beat "hear-ren" "hear-ren" ren.id
    "Ren presses the sheet against the basket with one finger. ‘A little help? It's lifting at the other end.’ His voice is soft, but the paper gives a sharp flap. Selma holds out her free hand. Ula, outside the notice room door, watches the corner rise. Ren shifts his feet on the paving, trying to reach it without letting go."
    "Ren called for help with the lifting sheet."
    :pattern "hear ?thing call")

   (Beat "catch-sheet" "catch-sheet" ren.id
    "You reach toward the high corner. Ren tries to catch it first, but his sleeve brushes the paper sideways. It slips off the basket and slides onto the paving, just beside a flat stone. ‘Oh, that was me,’ he says. Selma gives a surprised laugh, then bends a little to see where the writing has landed."
    "Ren's sleeve sent the sheet from the basket onto the paving."
    :after #("hear-ren") :reveal #(#(sheet patch))
    :pattern "catch the sheet with ?thing")

   (Beat "hear-selma" "hear-selma" selma.id
    "Selma points to the sheet without stepping onto it. ‘Those are my fold marks. I want to make this edge even, and I can't keep the paper still and hold the cloth as well.’ A line of small marks runs along the paper. She would like enough light to read them, and enough room to bring the cloth close."
    "Selma explained why she needs the sheet and the cloth together."
    :after #("catch-sheet")
    :pattern "hear ?thing explain the folds")

   (Beat "free-sheet" "free-sheet" ren.id
    "You crouch beside the basket and slide the sheet clear. Ren holds the basket steady while you lift the paper onto the flat stone. Its corner settles there, clear of the passing feet on the path. ‘Better than my catch,’ he says. Selma can see the writing again, although the top edge still lifts in the breeze."
    "The visitor moved the sheet from the paving onto the flat stone."
    :after #("hear-selma") :reveal #(#(sheet stone))
    :pattern "free the sheet with ?thing")

   (Beat "ask-marker" "ask-marker" ula.id
    "Ula looks from the lifting edge to the notice room door. ‘There's a small wooden marker on the high shelf by the Folding Screen. It's plain, and it has a good round edge.’ She is the room's steward and can lend and shift it. ‘I could bring it out for a little while. Which bit of the paper needs holding?’"
    "Ula offered to bring the Folding Screen marker outside."
    :after #("free-sheet")
    :pattern "ask ?thing about the wooden marker")

   (Beat "fetch-marker" "fetch-marker" ula.id
    "Ula goes into the notice room and returns with the small oval in her hand. Its tan face is plain, and the gray trim catches the soft light. She runs a thumb over the round edge. ‘Here it is. I'll place it when we've settled on a spot.’ Ren keeps his hands beside the basket while Selma considers the sheet."
    "Ula brought the marker from its high shelf and holds it."
    :after #("ask-marker") :reveal #(#(marker.id ula.id))
    :pattern "invite ?thing to fetch the marker")

   (Beat "test-light" "test-light" ren.id
    "Ren stands to one side of the flat stone and then the other. His shadow crosses the fold marks. ‘I keep getting in the light,’ he says, stepping back. You point out the low ledge by the door and the small board beside it. Both have light on them. Selma leans forward to compare their heights without moving the sheet."
    "Ren found the light better away from his shadow."
    :after #("fetch-marker")
    :pattern "test the light with ?thing")

   (Beat "compare-places" "compare-places" selma.id
    "Selma points first to the ledge. ‘The marker could hold the paper there, and I'd have the whole sheet in front of me.’ Then she points to the board. ‘Or that clip could hold it, and the oval could sit beside the marks. Its straight part might help me line up the cloth.’ She wants you to help her choose."
    "Selma compared a weighted sheet with a clipped sheet and a wooden guide."
    :after #("test-light")
    :pattern "compare the places with ?thing")

   (Beat "choose-ledge" "choose-ledge" selma.id
    "Selma chooses the ledge. ‘I want to read all the marks at once. Let's use the oval as a weight.’ Ula nods, keeping the marker in her hand. Ren clears his feet from the space by the door. The sheet is still on the stone; Selma points to the broad part of the ledge where she wants it."
    "Selma chose the ledge without moving the sheet."
    :after #("compare-places") :group "sheet-place-choice"
    :pattern "choose the ledge with ?thing")

   (Beat "place-ledge" "place-ledge" selma.id
    "You lift the sheet from the stone and spread it on the broad ledge. Selma watches the marks come right side up. ‘A little farther from the edge, please.’ You slide it back until she can see the bottom line as well. Ula holds the marker ready, but has not yet set it down. The paper shakes under your fingertips."
    "The visitor moved the sheet from the stone onto the ledge."
    :after #("choose-ledge") :reveal #(#(sheet ledge))
    :pattern "spread the sheet on the ledge with ?thing")

   (Beat "weight-sheet" "weight-sheet" ula.id
    "Ula lowers the wooden oval onto the upper corner of the sheet. You let go, and the paper gives one small flap before settling. The plain face of the marker covers no fold marks. ‘There,’ Ula says. ‘I can see where it is, and Selma can see what she needs.’ Ren takes a step back; his shadow no longer crosses the writing."
    "Ula placed the marker on the sheet as a weight."
    :after #("place-ledge") :reveal #(#(marker.id sheet))
    :pattern "settle the marker with ?thing")

   (Beat "read-ledge" "read-ledge" selma.id
    "Selma follows the first line with a fingertip. ‘Fold the edge twice. I thought it was once.’ She brings the cloth close to the ledge and turns the edge over in the light. The second fold makes a neater line. Ren peers from the side and smiles. ‘Good thing the paper didn't go all the way down the street.’"
    "Selma read the two fold marks and tried them on her cloth."
    :after #("weight-sheet")
    :pattern "read the ledge marks with ?thing")

   (Beat "ledge-end" "ledge-end" selma.id
    "Selma smooths the doubled edge with her thumb. The sheet stays open under the wooden oval while she compares one end of the cloth with the other. ‘I can work from this,’ she says. Ula stands beside her, ready to take the marker back later. Ren offers the basket for the cloth when Selma has finished."
    "Selma can work from the weighted sheet on the ledge."
    :after #("read-ledge")
    :pattern "finish the ledge fold with ?thing")

   (Beat "choose-board" "choose-board" selma.id
    "Selma chooses the board. ‘The clip can hold the paper. I'd like to try the wooden edge beside my fold instead.’ Ula turns the oval in her hand, looking for its longest straight part. The sheet remains on the stone for now. Ren points to the clip at the top of the board and makes space for you."
    "Selma chose the board without moving the sheet."
    :after #("compare-places") :group "sheet-place-choice"
    :pattern "choose the board with ?thing")

   (Beat "clip-sheet" "clip-sheet" ren.id
    "You lift the sheet from the stone and lay it on the board. Ren raises the clip while you slide the top edge under it; then he lets it close. The paper lifts at the bottom but stays in place. Selma tests the board with a light touch. ‘That leaves the side clear for the marker,’ she says."
    "The visitor and Ren moved the sheet to the board and clipped it."
    :after #("choose-board") :reveal #(#(sheet board) #(clip sheet))
    :pattern "clip the sheet with ?thing")

   (Beat "place-guide" "place-guide" ula.id
    "Ula sets the wooden oval on the board beside the clipped sheet, leaving a narrow space between the two. She turns its longest edge toward the paper. Selma brings the cloth alongside it and sees that her first fold runs a little crooked. ‘I can use that edge,’ she says, pleased. The clip, not the marker, holds the paper."
    "Ula placed the marker beside the clipped sheet as a guide."
    :after #("clip-sheet") :reveal #(#(marker.id board))
    :pattern "set the guide with ?thing")

   (Beat "read-board" "read-board" selma.id
    "Selma reads the first line on the clipped sheet. ‘Twice, not once. I missed that before.’ She folds the cloth again, then lays its edge against the wooden guide. One end sticks out a little, so she opens that end and tries again. Ren holds still this time. ‘I'll leave the catching to you,’ he says."
    "Selma read the two fold marks and used the marker to line up the cloth."
    :after #("place-guide")
    :pattern "read the board marks with ?thing")

   (Beat "board-end" "board-end" selma.id
    "Selma presses the cloth along the wooden edge and lifts it to the light. The fold is even now. The sheet remains clipped to the board, and the oval stays beside it rather than weighing it down. ‘That's the line I wanted,’ she says. Ula smiles; Ren offers to hold the basket while Selma works on the other end."
    "Selma can work from the clipped sheet and the wooden guide."
    :after #("read-board")
    :pattern "finish the board fold with ?thing")

   (Beat "ren-memory" "ren-memory" ren.id
    "Ren rubs his sleeve and laughs at himself. ‘I saw that corner lift and thought I could be quicker than the breeze. I didn't see my sleeve touch the other side until the paper was already sliding.’ He holds his arm out to show you the movement. ‘Next time I'll make room for the person who's already reaching.’"
    "Ren described the mistake he made when the sheet lifted."
    :after #("catch-sheet")
    :pattern "ask ?thing about his sleeve")

   (Beat "selma-marks" "selma-marks" selma.id
    "Selma shows you with two fingers how close the little marks are. ‘I made them for myself, but I still have to read them. One fold looks much like two when I'm hurrying.’ She smiles at the cloth. She wants an even edge, not a perfect one, and she would rather take a little time than guess at the line."
    "Selma explained why the small fold marks matter to her."
    :after #("hear-selma")
    :pattern "ask ?thing about the small marks")

   (Beat "ula-oval" "ula-oval" ula.id
    "Ula makes an oval in the air with one finger. ‘It's light enough for my hand, but that bit of wood can still hold a corner. And the edge is smooth enough to set beside cloth.’ She says she brought the marker from its shelf for this job. Its plain face has no words to tell Selma how to fold."
    "Ula described the marker and why she brought it."
    :after #("fetch-marker")
    :pattern "ask ?thing about the oval")

   (Beat "feel-cloth" "feel-cloth" selma.id
    "Selma lifts the cloth from the basket and offers you one corner. You feel the first fold between finger and thumb: one end is wider than the other. She takes the corner back and keeps the cloth in her hand. ‘That's what I keep doing,’ she says. ‘The marks will help me find the second fold, and then I can make it even.’"
    "Selma lifted the cloth and showed the visitor its uneven fold."
    :after #("hear-selma") :reveal #(#(cloth selma.id))
    :pattern "feel the fold with ?thing")
   )
  :rooms [street.id notice.id screen.id]
  :cast {ula.id street.id ren.id street.id selma.id street.id}
  :props {marker.id shelf
          shelf screen.id
          basket street.id
          patch street.id
          stone street.id
          ledge street.id
          board street.id
          sheet basket
          clip board
          cloth basket}
  :local {
    shelf (Entity "feature" "the keeper shelf" #("keeper shelf" "high shelf")
                  "A high shelf at the Folding Screen, kept for the room's keeper.")
    basket (Entity "feature" "the cloth basket" #("basket")
                   "A small basket with room for Selma's cloth.")
    patch (Entity "feature" "the paving patch" #("patch" "paving patch")
                  "A patch of paving beside the basket and a flat stone.")
    stone (Entity "feature" "the flat stone" #("stone" "flat stone")
                  "A flat stone at the side of the path.")
    ledge (Entity "feature" "the low ledge" #("ledge" "low ledge")
                  "A broad low ledge outside the notice room door.")
    board (Entity "feature" "the small board" #("board" "small board")
                  "A small board beside the ledge, with room for a sheet and a guide.")
    sheet (Entity "feature" "the fold sheet" #("sheet" "fold sheet" "paper")
                  "A sheet with small fold marks along one edge.")
    clip (Entity "feature" "the board clip" #("clip" "board clip")
                 "A small clip for holding paper against the board.")
    cloth (Entity "feature" "the fold cloth" #("cloth" "fold cloth")
                  "A piece of cloth with an uneven fold at one edge.")}
  :fixtures [marker.id shelf basket patch stone ledge board sheet clip cloth]
  :open-holders {basket "in" patch "on" stone "on" ledge "on"
                 board "on" sheet "on"}
  :aliases {ula.id #("ula") ren.id #("ren") selma.id #("selma")
            marker.id #("marker" "wooden marker" "oval")}
  :answers {"where is the sheet" sheet-place
            "where is the marker" marker-place
            "where is the cloth" cloth-place
            "what did ren do" ren-attempt
            "what did selma choose" selma-plan
            "what is the marker doing" marker-work}
  :village v))

(setv common
 #("hear ren call"
   "where is the sheet"
   "catch the sheet with ren"
   "where is the sheet"
   "hear selma explain the folds"
   "where is the sheet"
   "free the sheet with ren"
   "where is the sheet"
   "ask ula about the wooden marker"
   "where is the marker"
   "invite ula to fetch the marker"
   "where is the marker"
   "test the light with ren"
   "compare the places with selma"))

(setv ledge-route
 #("choose the ledge with selma"
   "where is the sheet"
   "spread the sheet on the ledge with selma"
   "where is the sheet"
   "where is the marker"
   "settle the marker with ula"
   "where is the marker"
   "read the ledge marks with selma"
   "finish the ledge fold with selma"))

(setv board-route
 #("choose the board with selma"
   "where is the sheet"
   "clip the sheet with ren"
   "where is the sheet"
   "where is the marker"
   "set the guide with ula"
   "where is the marker"
   "read the board marks with selma"
   "finish the board fold with selma"))

(setv walkthroughs
 {"ledge-end" (+ common ledge-route)
  "board-end" (+ common board-route)})

(setv optional-walkthroughs
 {"ledge-end"
  (+ common
     #("ask ren about his sleeve"
       "ask selma about the small marks"
       "ask ula about the oval"
       "where is the cloth"
       "feel the fold with selma"
       "where is the cloth")
     ledge-route)
  "board-end"
  (+ common
     #("ask ren about his sleeve"
       "ask selma about the small marks"
       "ask ula about the oval"
       "where is the cloth"
       "feel the fold with selma"
       "where is the cloth")
     board-route)})
