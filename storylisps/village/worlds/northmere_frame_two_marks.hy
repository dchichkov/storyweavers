"Two Marks at Sample Frame"
(import sys)
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.rules [RuleError])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story play-connected at-item])
(setv v (Village) frame-place (v.fact "mirror-embroidery-shop-sample-frame") shop (v.one frame-place.id "building") road (v.one shop.id "street") bryn (v.one shop.id "stewards") orla (v.fact "orla-finn") asha (v.fact "asha-finn") marker (v.fact "mirror-embroidery-shop-sample-frame-location-marker") frame "frame-marks-frame" left "frame-marks-left" right "frame-marks-right" tray "frame-marks-tray" tray-left "frame-marks-tray-left" tray-right "frame-marks-tray-right" edge "frame-marks-edge" middle "frame-marks-middle" sheet "frame-marks-sheet" card "frame-marks-card")
(assert (= "staff" (get shop.fields "access")))
(assert (= "staff" (get frame-place.fields "access")))
(assert (shop.allowed? "manage" bryn.id))
(assert (= frame-place.id (get (v.initial-placement marker.id) 0)))
(assert (= orla.id (asha.one "parent")))
(defn difference [w] (cond (in "compare" w.story) "Orla's actual piece has one short line near an edge. Asha's actual piece has two short lines across the middle." (in "look-middle" w.story) "Both pieces have been checked, but their marks have not yet been compared in the frame." True "The two practice marks have not both been checked yet."))
(defn display [w] (cond (in "write-drawing" w.story) "The checked drawing and its plan card are on the counter; the actual pieces are in separate tray places and the frame is empty." (in "choose-drawing" w.story) "The actual pieces are separate in the tray and the drawing is on the counter. The plan card has not yet been written." (in "choose-frame" w.story) "Both actual pieces remain side by side in the frame, with a plan card beside it; the drawing is in the tray." (in "place-middle" w.story) "Both actual pieces are in the frame for comparison; no display plan has been chosen." True "No final display has been chosen."))
(setv base (connected-story "Two Marks at Sample Frame" road.id
 "Orla and Asha have made two different practice marks. Bryn offers a supervised visit to the staff embroidery shop so they can compare the actual pieces in a frame, and decide what a later learner will see."
 "Compare the marks and leave a useful, clear arrangement for the next learner."
 {"finish-frame" #("finish-frame" "Both actual pieces remain side by side in the frame.") "finish-drawing" #("finish-drawing" "A checked drawing remains on the counter and the pieces wait separately.")}
 #(
 (Beat "ask-bryn" "ask-bryn" bryn.id
  "Bryn manages the embroidery shop and has two small practice pieces with different marks. Orla remembers a short mark at the edge; Asha remembers two marks across the middle. Bryn wants a way for the next learner to see the difference without calling either one a name it does not have. The staff shop is not open for a visitor to enter alone."
  "Bryn manages the embroidery shop and has two small practice pieces with different marks." :pattern "ask ?thing about the sample frame")
 (Beat "ask-orla" "ask-orla" orla.id
  "Orla says she made the first practice mark as a short line close to one edge. She is not asking anyone to copy a finished order. She would like the actual piece kept where the next learner can compare it with the other one; the frame might help if both fit and can be seen together."
  "Orla says she made the first practice mark as a short line close to one edge." :pattern "ask ?thing about the edge mark" :after #("ask-bryn"))
 (Beat "ask-asha" "ask-asha" asha.id
  "Asha says the other practice piece has two short lines across its middle. She does not want a visitor to guess which piece she made from the color alone. ‘Look at the marks,’ she says. Orla agrees to help place both pieces without hiding the lines."
  "Asha says the other practice piece has two short lines across its middle." :pattern "ask ?thing about the middle marks" :after #("ask-orla"))
 (Beat "invite" "invite" bryn.id
  "Bryn offers one supervised visit to the staff shop and Sample Frame. Bryn will handle the shop frame and its marker. Orla and Asha can explain their own practice pieces. The invitation is for this visit; if the visitor leaves, the shop is closed to them again. The group will not use a customer order as a sample."
  "Bryn offers one supervised visit to the staff shop and Sample Frame." :pattern "ask ?thing for a frame visit" :after #("ask-asha") :reveal #(#(bryn.id frame-place.id) #(orla.id frame-place.id) #(asha.id frame-place.id)))
 (Beat "prepare" "prepare" bryn.id
  "At Sample Frame, Bryn places a separate practice frame, a waiting tray and two pieces on the counter. The edge piece and middle piece are separate real pieces. A blank plan card and a blank drawing sheet wait beside them. Neither piece is yet in the frame, and no comparison has been recorded."
  "At Sample Frame, Bryn places a separate practice frame, a waiting tray and two pieces on the counter." :pattern "set out the two marks with ?thing" :after #("invite") :reveal #(#(frame frame-place.id) #(left frame) #(right frame) #(tray frame-place.id) #(tray-left tray) #(tray-right tray) #(edge tray-left) #(middle tray-right) #(sheet tray) #(card tray)))
 (Beat "look-edge" "look-edge" orla.id
  "Orla turns her piece so everyone can see the short line near one edge. She points from the line to the edge without covering either. Asha says that the line's position matters: the piece should not be called the middle example just because it is small. Orla returns it to the waiting tray."
  "Orla turns her piece so everyone can see the short line near one edge." :pattern "study the edge piece with ?thing" :after #("prepare"))
 (Beat "look-middle" "look-middle" asha.id
  "Asha points to the two short lines across the middle of her piece. Orla looks at the space on both sides of them. ‘Two in the middle, one at the edge,’ Asha says, and Bryn repeats it without deciding which is better. Both pieces are back on the tray before the frame test."
  "Asha points to the two short lines across the middle of her piece." :pattern "study the middle piece with ?thing" :after #("look-edge"))
 (Beat "place-edge" "place-edge" bryn.id
  "With Orla's agreement Bryn places the actual edge piece in the left side of the practice frame. The short line and the nearby edge remain visible. Asha can still point to the line; the other piece stays on the tray. They have not yet checked whether both pieces will fit together."
  "With Orla's agreement Bryn places the actual edge piece in the left side of the practice frame." :pattern "place the edge piece in the frame with ?thing" :after #("look-middle") :reveal #(#(edge left)))
 (Beat "place-middle" "place-middle" bryn.id
  "With Asha's agreement Bryn puts the actual middle piece in the right side of the same frame. The two lines across its middle remain visible beside Orla's one edge line. The pieces do not cover one another. Asha points to each mark while Orla names its position, and they agree the frame holds these two examples together."
  "With Asha's agreement Bryn puts the actual middle piece in the right side of the same frame." :pattern "place the middle piece in the frame with ?thing" :after #("place-edge") :reveal #(#(middle right)))
 (Beat "compare" "compare" asha.id
  "Asha points to the actual one short line near the edge of the left piece, then the two short lines across the middle of the right piece. Orla checks both without removing the pieces. Bryn says the comparison describes these two practice pieces only. It does not identify any other piece, an order, or who should make it."
  "Asha points to the actual one short line near the edge of the left piece, then the two short lines across the middle of the right piece." :pattern "compare the marks in the frame with ?thing" :after #("place-middle"))
 (Beat "try-drawing" "try-drawing" orla.id
  "Orla draws a small outline for each practice piece on the separate sheet, adding one line near the edge of the first outline and two across the middle of the second. Asha looks back and forth between the sheet and the actual pieces in the frame. She can distinguish both marks on the sheet, though it is a drawing rather than the pieces themselves."
  "Orla draws a small outline for each practice piece on the separate sheet, adding one line near the edge of the first outline and two across the middle of the second." :pattern "draw the two marks with ?thing" :after #("compare"))
 (Beat "discuss" "discuss" bryn.id
  "Bryn needs the practice frame for another piece later, but could leave these two examples in it for the next learner. Orla and Asha offer another plan: leave Orla's checked drawing on the counter and put their actual pieces separately in the waiting tray, freeing the frame. Both agree that the note must say whether the learner is looking at pieces or a drawing."
  "Bryn needs the practice frame for another piece later, but could leave these two examples in it for the next learner." :pattern "discuss the next learner with ?thing" :after #("try-drawing"))
 (Beat "ask-orla-plan" "ask-orla-plan" orla.id
  "Orla says her drawing is a useful reminder, not a third example of sewing. If the group chooses it, she wants the actual pieces set separately in the tray and the frame left empty for Bryn. Asha can check the drawing once more after the pieces move. Orla is happy for the sheet to remain at the counter."
  "Orla says her drawing is a useful reminder, not a third example of sewing." :pattern "ask ?thing about the drawing plan" :after #("discuss"))
 (Beat "ask-asha-plan" "ask-asha-plan" asha.id
  "Asha says she likes seeing the actual pieces side by side; the frame leaves both marks visible. She also agrees to the drawing plan if the separate pieces remain available for a later comparison. Bryn will not claim a future learner has already used either display. The group may choose either arrangement."
  "Asha says she likes seeing the actual pieces side by side; the frame leaves both marks visible." :pattern "ask ?thing about the frame plan" :after #("ask-orla-plan"))
 (Beat "choose-frame" "choose-frame" bryn.id
  "Bryn chooses to leave both actual pieces in the practice frame for the next learner. Orla and Asha agree. Bryn writes on the plan card that these are the actual edge and middle pieces and places the card by the frame. Orla's drawing remains on the waiting tray. The frame is occupied until Bryn changes the arrangement."
  "Bryn chooses to leave both actual pieces in the practice frame for the next learner." :pattern "choose the pieces in the frame with ?thing" :after #("ask-asha-plan") :group "choice" :reveal #(#(card frame-place.id)))
 (Beat "check-frame" "check-frame" asha.id
  "Asha points again to the single edge line on the left and the two middle lines on the right. Orla can see the edges of both actual pieces. Bryn reads the plan card beside the frame: actual pieces, one edge line and two middle lines. The checked drawing remains separately on the tray."
  "Asha points again to the single edge line on the left and the two middle lines on the right." :pattern "check the marks in the frame with ?thing" :after #("choose-frame"))
 (Beat "finish-frame" "finish-frame" orla.id
  "Orla leaves the two actual practice pieces side by side in Bryn's frame. The plan card beside it describes the visible marks; the separate drawing rests on the waiting tray. Bryn will need the occupied frame later, but no later change has happened. A learner can compare the actual pieces when Bryn opens the staff work room."
  "Orla leaves the two actual practice pieces side by side in Bryn's frame." :pattern "finish the frame comparison with ?thing" :after #("check-frame") :group "ending")
 (Beat "choose-drawing" "choose-drawing" bryn.id
  "Bryn chooses the drawing plan, and both people agree. Bryn takes the actual edge and middle pieces out of the frame and sets them on separate marked places in the waiting tray. Orla places her drawing at the counter. The practice frame is empty and available for Bryn's next work; the plan card will explain the change."
  "Bryn chooses the drawing plan, and both people agree." :pattern "choose the drawing plan with ?thing" :after #("ask-asha-plan") :group "choice" :reveal #(#(edge tray-left) #(middle tray-right) #(sheet frame-place.id)))
 (Beat "write-drawing" "write-drawing" orla.id
  "Orla writes on the plan card: drawing of one edge line and two middle lines; actual pieces separate in the tray. Bryn puts the card beside the drawing on the counter. Asha points to each real piece in its own tray place and compares the sheet again. The empty practice frame remains available for Bryn."
  "Orla writes on the plan card: drawing of one edge line and two middle lines; actual pieces separate in the tray." :pattern "write the drawing plan with ?thing" :after #("choose-drawing") :reveal #(#(card frame-place.id)))
 (Beat "finish-drawing" "finish-drawing" asha.id
  "Asha checks Orla's drawing against the two actual pieces in their separate tray places. The plan card beside the sheet makes clear it is a drawing, not the pieces. Bryn's practice frame stays empty for the next task. The next learner can read the drawing and ask Bryn to show the actual pieces without mixing them."
  "Asha checks Orla's drawing against the two actual pieces in their separate tray places." :pattern "finish the drawing comparison with ?thing" :after #("write-drawing") :group "ending")
 (Beat "ask-access" "ask-access" bryn.id
  "Bryn says the shop and Sample Frame are staff places. The invitation is for a single supervised visit and does not give the visitor the shop marker or frame. Bryn will remain with the group while they compare the two people' practice pieces, and will close the staff work room when the visit ends."
  "Bryn says the shop and Sample Frame are staff places." :pattern "ask ?thing about the shop access" :after #("ask-bryn"))
 (Beat "ask-difference" "ask-difference" asha.id
  "Asha describes one short line near the edge of Orla's piece and two short lines across the middle of her own. She points to the actual pieces in the frame. The comparison is about their marks and positions, not a claim about another piece or a customer order."
  "Asha describes one short line near the edge of Orla's piece and two short lines across the middle of her own." :pattern "ask ?thing about the difference" :after #("compare"))
 (Beat "ask-sheet" "ask-sheet" orla.id
  "Orla says the sheet is her drawing of the two actual practice pieces. It shows the single line near an edge and the two lines across a middle. It can remind another learner what to look for, but it is not itself a stitched practice piece. The group has not yet chosen where it will wait."
  "Orla says the sheet is her drawing of the two actual practice pieces." :pattern "ask ?thing about the drawing" :after #("try-drawing"))
 ) :rooms [road.id shop.id frame-place.id] :cast {bryn.id road.id orla.id road.id asha.id road.id}
 :props {marker.id frame-place.id frame None left None right None tray None tray-left None tray-right None edge None middle None sheet None card None}
 :local {frame (Entity "feature" "the practice frame" #("practice frame") "Bryn's frame for comparing practice pieces.") left (Entity "feature" "left frame place" #("left frame place") "The left place in the practice frame.") right (Entity "feature" "right frame place" #("right frame place") "The right place in the practice frame.") tray (Entity "feature" "the waiting tray" #("waiting tray") "The tray for the practice pieces and papers.") tray-left (Entity "feature" "edge tray place" #("edge tray place") "The separate tray place for Orla's piece.") tray-right (Entity "feature" "middle tray place" #("middle tray place") "The separate tray place for Asha's piece.") edge (Entity "feature" "Orla's edge piece" #("edge piece") "A practice piece with one line near an edge.") middle (Entity "feature" "Asha's middle piece" #("middle piece") "A practice piece with two lines across the middle.") sheet (Entity "feature" "Orla's drawing sheet" #("drawing sheet" "drawing") "A separate sheet for Orla's drawing.") card (Entity "feature" "the frame plan card" #("plan card") "A separate card for the chosen arrangement.")}
 :fixtures [marker.id frame left right tray tray-left tray-right edge middle sheet card] :open-holders {frame "on" left "on" right "on" tray "on" tray-left "on" tray-right "on"} :aliases {bryn.id #("bryn") orla.id #("orla") asha.id #("asha") marker.id #("frame marker")} :answers {"what is the difference between the marks" difference "what will the next learner see" display "where is the edge piece" (fn [w] (at-item w edge))} :village v))
(defclass FrameMarks [base]
 (defn before-travel [self room]
  (when (in room #(shop.id frame-place.id))
   (when (not (in "invite" self.story)) (raise (RuleError "Bryn must invite you for the supervised visit first.")))
   (when (and (= room shop.id) (= self.location road.id) (in frame-place.id self.visited)) (raise (RuleError "The supervised visit has ended; the shop is closed to this visitor.")))
   (when (and (= room frame-place.id) (in frame-place.id self.visited)) (raise (RuleError "The supervised visit has ended; Sample Frame is closed to this visitor."))))
  (.before-travel (super) room))
 (defn beat-blocker [self beat]
  (or (when (and (= beat.id "write-drawing") (not (in "choose-drawing" self.story))) "First choose the drawing plan; the pieces are still in the frame.") (.beat-blocker (super) beat)))
 (defn play-beat [self beat]
  (cond (and (= beat.id "ask-difference") (in "choose-drawing" self.story)) (.play-beat (super) (beat._replace :reply "Asha says Orla's actual piece has one short line near an edge and her own has two across the middle. Both pieces are now in separate tray places; Orla's sheet is a drawing of them."))
   (and (= beat.id "ask-sheet") (in "choose-frame" self.story)) (.play-beat (super) (beat._replace :reply "Orla's checked drawing is on the waiting tray. The actual pieces remain side by side in the frame; the card beside it names them."))
   (and (= beat.id "ask-sheet") (in "choose-drawing" self.story)) (.play-beat (super) (beat._replace :reply "Orla's checked drawing is on the counter. The actual pieces are in separate tray places and the practice frame is empty."))
   True (.play-beat (super) beat)))
 (defn description [self item]
  (cond (= item sheet) (if (in "try-drawing" self.story) "Orla's drawing shows one short line near an edge and two lines across the middle. It is a drawing, not the actual pieces." "The drawing sheet is still blank.")
   (= item card) (cond (in "write-drawing" self.story) "The plan card says this is a drawing of the marks, with the actual pieces separate in the tray." (in "choose-frame" self.story) "The plan card says the frame holds the actual edge and middle pieces." True "The plan card is blank.")
   (= item frame) (cond (in "choose-drawing" self.story) "The practice frame is empty and available for Bryn's next work." (in "place-middle" self.story) "The practice frame holds the actual edge piece on the left and middle piece on the right." (in "place-edge" self.story) "The practice frame holds the edge piece on the left; its right place is empty." True "The practice frame is empty.")
   True (.description (super) item))))
(setv story-type FrameMarks entry-room road.id anchor-facts #("mirror-embroidery-shop-sample-frame" "mirror-embroidery-shop-sample-frame-location-marker" "mirror-embroidery-shop" "dock-leaf" "bryn-lake" "orla-finn" "asha-finn")
 walkthroughs {"finish-frame" #("ask bryn about the sample frame" "ask orla about the edge mark" "ask asha about the middle marks" "ask bryn for a frame visit" "go to mirror embroidery shop" "go to sample frame" "set out the two marks with bryn" "study the edge piece with orla" "study the middle piece with asha" "place the edge piece in the frame with bryn" "place the middle piece in the frame with bryn" "compare the marks in the frame with asha" "draw the two marks with orla" "discuss the next learner with bryn" "ask orla about the drawing plan" "ask asha about the frame plan" "choose the pieces in the frame with bryn" "check the marks in the frame with asha" "finish the frame comparison with orla") "finish-drawing" #("ask bryn about the sample frame" "ask orla about the edge mark" "ask asha about the middle marks" "ask bryn for a frame visit" "go to mirror embroidery shop" "go to sample frame" "set out the two marks with bryn" "study the edge piece with orla" "study the middle piece with asha" "place the edge piece in the frame with bryn" "place the middle piece in the frame with bryn" "compare the marks in the frame with asha" "draw the two marks with orla" "discuss the next learner with bryn" "ask orla about the drawing plan" "ask asha about the frame plan" "choose the drawing plan with bryn" "write the drawing plan with orla" "finish the drawing comparison with asha")})
(setv optional-walkthroughs {"finish-frame" #("ask bryn about the sample frame" "ask bryn about the shop access" "ask orla about the edge mark" "ask asha about the middle marks" "ask bryn for a frame visit" "go to mirror embroidery shop" "go to sample frame" "set out the two marks with bryn" "study the edge piece with orla" "study the middle piece with asha" "place the edge piece in the frame with bryn" "place the middle piece in the frame with bryn" "compare the marks in the frame with asha" "ask asha about the difference" "draw the two marks with orla" "ask orla about the drawing" "discuss the next learner with bryn" "ask orla about the drawing plan" "ask asha about the frame plan" "choose the pieces in the frame with bryn" "check the marks in the frame with asha" "finish the frame comparison with orla")})
(when (and (= __name__ "__main__") (in "--play" sys.argv)) (play-connected story-type))
