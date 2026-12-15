"The Mark Beside the Clear Space"
(import sys)
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.rules [RuleError])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story play-connected])
(setv v (Village) bench (v.fact "gorse-pump-house-filter-bench") pump (v.one bench.id "building") road (v.one pump.id "street") lou (v.one pump.id "stewards") dev (v.fact "dev-patel") kit (v.fact "kit-hart") brush (v.fact "gorse-pump-house-filter-bench-bench-brush") board "filter-mark-board" left "filter-mark-left" right "filter-mark-right" arrow "filter-mark-original" dust "filter-mark-right-dust" strip "filter-mark-sample-strip" sample "filter-mark-sample-line" pan "filter-mark-pan" sheet "filter-mark-copy-sheet" copy "filter-mark-copy")
(assert (= "staff" (get bench.fields "access")))
(assert (= "staff" (get pump.fields "access")))
(assert (pump.allowed? "manage" lou.id))
(assert (brush.allowed? "shift" lou.id))
(assert (= bench.id (get (v.initial-placement brush.id) 0)))
(assert (= pump.id (dev.one "works-at")))
(assert (= lou.id (kit.one "parent")))
(defn test-answer [w] (cond (in "check-result" w.story) "Lou brushed the separate sample line into the pan. Kit checked that the sample line was gone; the original board arrow was still present at that point." (in "test-brush" w.story) "Lou brushed the separate sample into the pan; Kit has not yet checked the result." True "The separate sample line has not yet been brushed and checked."))
(defn board-answer [w] (cond (in "brush-all" w.story) "Both sides of the practice board are clear. The original loose arrow was swept into the pan; Kit's separate drawing is on the copy sheet." (in "brush-right" w.story) "The right side is clear and the original loose arrow remains on the left. The copy sheet is blank." (in "prepare" w.story) "The original loose arrow is on the left side, and loose dust is on the right side." True "The practice board has not yet been prepared."))
(defn copy-answer [w] (cond (in "copy-arrow" w.story) "Kit drew a separate copy of the arrow on the sheet; it is not the original loose mark." (in "prepare" w.story) "The copy sheet is blank; Kit has not drawn the arrow." True "The group has not yet prepared the copy sheet."))
(setv story-type (connected-story "The Mark Beside the Clear Space" road.id
 "At the staff Filter Bench, Lou and Dev want to clear a separate dry practice board. A loose dust arrow on one side matters to Kit. After a sample brush test, the group can preserve the original arrow and clear only the other side, or make a separate copy before clearing both sides."
 "Test the brush on the separate sample and choose how much of the marked practice board to clear."
 {"finish-part" #("finish-part" "The right side is clear and the original arrow remains on the left.") "finish-copy" #("finish-copy" "Both sides are clear and Kit's separate arrow drawing remains.")}
 #(
 (Beat "ask-lou" "ask-lou" lou.id
  "Lou manages the staff Gorse Pump House. Dev has a separate dry practice board at the Filter Bench with a loose dust mark on one side and loose dust on the other. They want to clear working space, but Kit asks whether the mark can be kept for a drawing. Lou offers one supervised visit to plan the work; no filter or water service needs to be changed."
  "Lou manages the staff Gorse Pump House." :pattern "ask ?thing about the filter bench")
 (Beat "ask-dev" "ask-dev" dev.id
  "Dev says the board is a separate exercise, not a working filter. A loose arrow of dry dust lies on its left side; the right side has loose dust but no arrow. He would like a clear work surface, yet does not want to promise that brushing leaves the loose arrow intact. He suggests trying the brush on another sample first."
  "Dev says the board is a separate exercise, not a working filter." :pattern "ask ?thing about the practice board" :after #("ask-lou"))
 (Beat "ask-kit" "ask-kit" kit.id
  "Kit wants a record of the actual arrow on Dev's board. They could leave that side alone, or copy its shape before Lou clears it. Kit agrees that a drawing would be a separate copy, not the original loose mark. Lou says Kit may decide whether the copy is useful after seeing the test."
  "Kit wants a record of the actual arrow on Dev's board." :pattern "ask ?thing about the arrow" :after #("ask-dev"))
 (Beat "invite" "invite" lou.id
  "Lou invites you, Dev and Kit into the staff Pump House and Filter Bench for one supervised visit. Lou will handle the pump house brush. Dev will handle the practice board, and Kit may make a separate paper copy. The invitation ends when the visitor leaves; it does not grant access to other staff work."
  "Lou invites you, Dev and Kit into the staff Pump House and Filter Bench for one supervised visit." :pattern "ask ?thing to invite us to the bench" :after #("ask-kit") :reveal #(#(lou.id bench.id) #(dev.id bench.id) #(kit.id bench.id)))
 (Beat "prepare" "prepare" lou.id
  "At the staff Filter Bench, Lou sets the separate practice board on the counter. Its left side holds the loose arrow and its right side holds loose dust. Dev puts a small sample strip with a separate dust line beside it, an empty sweep pan nearby, and a blank sheet for Kit's possible copy. Lou points to the pump house brush where it is kept."
  "At the staff Filter Bench, Lou sets the separate practice board on the counter." :pattern "prepare the dry brush test with ?thing" :after #("invite") :reveal #(#(board bench.id) #(left board) #(right board) #(arrow left) #(dust right) #(strip bench.id) #(sample strip) #(pan bench.id) #(sheet bench.id) #(brush.id bench.id)))
 (Beat "check-board" "check-board" dev.id
  "Dev identifies the left side with the loose arrow and the right side with ordinary loose dust. The arrow has not been fixed to the board. The separate sample strip has its own line and is not part of the arrow. Kit says clearing the right side might leave the arrow available, but the group should check what the brush does first."
  "Dev identifies the left side with the loose arrow and the right side with ordinary loose dust." :pattern "check both board sides with ?thing" :after #("prepare"))
 (Beat "check-brush" "check-brush" lou.id
  "Lou shows the Filter Bench brush. It belongs to the pump house and Lou may shift it; it has not been offered to the visitor. Lou will use it on the separate sample, and put it back at the bench after the chosen work. The brush test does not run a filter or establish anything about water."
  "Lou shows the Filter Bench brush." :pattern "check the bench brush with ?thing" :after #("check-board"))
 (Beat "check-sample" "check-sample" kit.id
  "Kit checks that the small separate sample strip actually has a loose dust line. The empty pan is beside it. Kit says the line looks like the material of the board arrow, but it is a different mark. Lou asks everyone to watch the sample rather than assume the original arrow has already changed."
  "Kit checks that the small separate sample strip actually has a loose dust line." :pattern "check the sample line with ?thing" :after #("check-brush"))
 (Beat "test-brush" "test-brush" lou.id
  "Lou uses the actual pump house brush on the separate sample strip, sweeping its loose dust into the pan. The sample line is no longer visible on the strip. The original arrow remains on the left side of the practice board, untouched; dust from the sample is now in the pan."
  "Lou uses the actual pump house brush on the separate sample strip, sweeping its loose dust into the pan." :pattern "brush the separate sample with ?thing" :after #("check-sample") :reveal #(#(sample pan)))
 (Beat "check-result" "check-result" kit.id
  "Kit checks the cleared sample strip and the swept dust in the pan. The separate sample line did not survive that brush stroke. Kit looks back at the original arrow and sees it still on the board. This is a result for the sample and brush, not proof about every kind of mark or a working filter."
  "Kit checks the cleared sample strip and the swept dust in the pan." :pattern "check the brushed sample with ?thing" :after #("test-brush"))
 (Beat "compare" "compare" dev.id
  "Dev compares two plans using the observed test. Lou can brush only the board's dusty right side and leave the original arrow on the left, giving Dev a smaller clear area. Or Kit can first copy the arrow onto a separate sheet, then Lou can brush both board sides and clear the whole practice board. The copy will not be the original dust."
  "Dev compares two plans using the observed test." :pattern "compare the clearing plans with ?thing" :after #("check-result"))
 (Beat "check-copy" "check-copy" kit.id
  "Kit checks the blank sheet beside the board. It is separate from both the arrow and the sample strip. If the group chooses the full clear, Kit can draw the arrow's shape on it before the brush reaches the original. The sheet is still blank and no copy has been made yet."
  "Kit checks the blank sheet beside the board." :pattern "check the copy sheet with ?thing" :after #("compare"))
 (Beat "discuss" "discuss" lou.id
  "Lou asks Dev and Kit what matters to them. Dev can use a smaller clear right side today, or have the whole board clear after Kit makes a copy. Kit values seeing the original dust arrow but would accept a separate drawing. They agree that the brush and work stay at the bench, and leave the choice to Lou."
  "Lou asks Dev and Kit what matters to them." :pattern "discuss the bench choice with ?thing" :after #("check-copy"))
 (Beat "choose-part" "choose-part" lou.id
  "Lou chooses to clear only the right side and leave the arrow untouched. Kit agrees that the original is the useful record for this choice, and Dev accepts the smaller clear area. The dust has not yet moved merely because Lou chose the plan."
  "Lou chooses to clear only the right side and leave the arrow untouched." :pattern "choose the clear right side with ?thing" :after #("discuss") :group "choice")
 (Beat "brush-right" "brush-right" lou.id
  "Lou uses the pump house brush to sweep the right-side dust into the pan, stopping before the left-side arrow. The right side is now clear and the original loose arrow remains on the left. The copy sheet stays blank. Lou puts the brush back at the Filter Bench."
  "Lou uses the pump house brush to sweep the right-side dust into the pan, stopping before the left-side arrow." :pattern "brush the right side with ?thing" :after #("choose-part") :reveal #(#(dust pan) #(brush.id bench.id)))
 (Beat "finish-part" "finish-part" dev.id
  "Dev checks the clear right side and the original arrow still on the left. Kit can see the original mark; the separate sheet is blank. The swept sample and right-side dust are in the pan, and the pump house brush is back at its bench. The group has left a smaller working area."
  "Dev checks the clear right side and the original arrow still on the left." :pattern "finish the smaller clear area with ?thing" :after #("brush-right") :group "ending")
 (Beat "choose-copy" "choose-copy" lou.id
  "Lou chooses the full clear after Kit copies the arrow. Dev agrees to wait until the copy is made, and Kit agrees that the drawing will be separate from the original dust. The practice board has not yet been swept and the sheet is still blank."
  "Lou chooses the full clear after Kit copies the arrow." :pattern "choose the copy and full clear with ?thing" :after #("discuss") :group "choice")
 (Beat "copy-arrow" "copy-arrow" kit.id
  "Kit draws the arrow's shape onto the separate blank sheet while the original is still visible on the board. Lou and Dev check the copy beside the original. The new drawing is a separate mark on paper; the original loose arrow remains on the left until Lou brushes it."
  "Kit draws the arrow's shape onto the separate blank sheet while the original is still visible on the board." :pattern "copy the arrow on the sheet with ?thing" :after #("choose-copy") :reveal #(#(copy sheet)))
 (Beat "brush-all" "brush-all" lou.id
  "Lou brushes the loose arrow and right-side dust from the actual practice board into the pan. Both sides are now clear. The original dust arrow no longer appears on the board; Kit's separate drawn copy remains on its sheet. Lou returns the pump house brush to the Filter Bench."
  "Lou brushes the loose arrow and right-side dust from the actual practice board into the pan." :pattern "brush both board sides with ?thing" :after #("copy-arrow") :reveal #(#(arrow pan) #(dust pan) #(brush.id bench.id)))
 (Beat "finish-copy" "finish-copy" dev.id
  "Dev checks that both board sides are clear, with the swept material in the pan. Kit's separate drawing remains on its sheet and records the arrow's shape; it is not the original loose dust. Lou has returned the brush, and no working filter or water service was changed."
  "Dev checks that both board sides are clear, with the swept material in the pan." :pattern "finish the full clear with ?thing" :after #("brush-all") :group "ending")
 (Beat "ask-brush" "ask-brush" lou.id
  "Lou says the brush belongs to the pump house and is kept at the Filter Bench. Lou may shift it for this work but has not offered it to the visitor. The group will test it on a separate strip before deciding what to do with the original arrow."
  "Lou says the brush belongs to the pump house and is kept at the Filter Bench." :pattern "ask ?thing about the brush" :after #("prepare"))
 (Beat "ask-sample" "ask-sample" kit.id
  "Kit says the sample line is a separate loose mark on a strip. It is useful for seeing what this brush does to this kind of mark, but it is not the original board arrow. The result cannot by itself tell the group how every other material will behave."
  "Kit says the sample line is a separate loose mark on a strip." :pattern "ask ?thing about the sample" :after #("check-sample"))
 (Beat "ask-plan" "ask-plan" dev.id
  "Dev says clearing the right side preserves the original arrow but leaves only a smaller work area. Copying first allows Lou to clear both board sides while keeping a separate drawing. Neither plan has been carried out yet."
  "Dev says clearing the right side preserves the original arrow but leaves only a smaller work area." :pattern "ask ?thing about the two plans" :after #("discuss"))
 ) :rooms [road.id pump.id bench.id] :cast {lou.id road.id dev.id road.id kit.id road.id}
 :props {brush.id bench.id board None left None right None arrow None dust None strip None sample None pan None sheet None copy None}
 :local {board (Entity "feature" "the dry practice board" #("practice board" "board") "A separate board for this dry work exercise.") left (Entity "feature" "the left board side" #("left side") "The side that holds the original loose arrow.") right (Entity "feature" "the right board side" #("right side") "The side with loose dust but no arrow.") arrow (Entity "feature" "the original dust arrow" #("original arrow" "dust arrow") "The loose arrow on the practice board.") dust (Entity "feature" "the right side dust" #("right dust") "Loose dust on the right board side.") strip (Entity "feature" "the sample strip" #("sample strip" "strip") "A separate strip for the brush test.") sample (Entity "feature" "the sample dust line" #("sample line") "A separate loose line for the test.") pan (Entity "feature" "the sweep pan" #("sweep pan" "pan") "The pan for swept material.") sheet (Entity "feature" "the copy sheet" #("copy sheet" "sheet") "A separate sheet for Kit's possible drawing.") copy (Entity "feature" "Kit's arrow copy" #("arrow copy" "copy") "A separate drawing of the original arrow.")}
 :fixtures [brush.id board left right arrow dust strip sample pan sheet copy] :open-holders {board "on" left "on" right "on" strip "on" pan "in" sheet "on"} :aliases {lou.id #("lou") dev.id #("dev") kit.id #("kit") brush.id #("bench brush" "brush")}
 :answers {"what did the brush test show" test-answer "what is on the practice board" board-answer "where is the arrow copy" copy-answer} :village v))
(defclass FilterMark [story-type]
 (defn before-travel [self room]
  (when (in room #(pump.id bench.id))
   (when (not (in "invite" self.story)) (raise (RuleError "Lou must invite you for the supervised bench visit first.")))
   (when (and (= room pump.id) (= self.location road.id) (in bench.id self.visited)) (raise (RuleError "That supervised pump house visit has ended; the staff building is closed to this visitor.")))
   (when (and (= room bench.id) (in bench.id self.visited)) (raise (RuleError "That supervised bench visit has ended; the staff bench is closed to this visitor."))))
  (.before-travel (super) room))
 (defn beat-blocker [self beat]
  (or (when (and (= beat.id "brush-all") (not (in "copy-arrow" self.story))) "First let Kit copy the visible arrow onto the separate sheet.") (.beat-blocker (super) beat)))
 (defn play-beat [self beat]
  (cond (and (= beat.id "ask-brush") (in "test-brush" self.story)) (.play-beat (super) (beat._replace :reply "Lou says the pump house brush cleared the separate sample line and remains at the Filter Bench. It was not offered to the visitor."))
        (and (= beat.id "ask-sample") (in "test-brush" self.story)) (.play-beat (super) (beat._replace :reply "Kit says Lou swept the separate sample line into the pan; the original board arrow was not touched in that test."))
        (and (= beat.id "ask-plan") (in "brush-right" self.story)) (.play-beat (super) (beat._replace :reply "Dev says the right side is clear and the original arrow remains on the left; the copy sheet is blank."))
        (and (= beat.id "ask-plan") (in "brush-all" self.story)) (.play-beat (super) (beat._replace :reply "Dev says both board sides are clear and Kit's separate copy is on the sheet; the original dust was swept into the pan."))
        True (.play-beat (super) beat)))
 (defn description [self item]
  (cond (= item left) (if (= (.get self.positions arrow) left) "The left side holds the original loose dust arrow." "The left side is clear; its original dust arrow was swept into the pan.")
        (= item right) (if (= (.get self.positions dust) right) "The right side holds loose dust and no arrow." "The right side is clear of its loose dust.")
        (= item arrow) (if (= (.get self.positions arrow) left) "The original loose arrow remains on the left board side." "The original arrow's loose dust is in the pan, no longer arranged as an arrow.")
        (= item sample) (if (= (.get self.positions sample) strip) "The separate sample line is on its strip." "The sample dust is in the pan, no longer arranged as a line.")
        (= item strip) (if (= (.get self.positions sample) strip) "The sample strip holds its separate loose dust line." "The brushed sample strip is clear of its loose line.")
        (= item pan) (cond (in "brush-all" self.story) "The pan holds the sample dust, the old arrow dust and the right-side dust." (in "brush-right" self.story) "The pan holds the sample dust and right-side dust." (in "test-brush" self.story) "The pan holds the swept sample dust." True "The sweep pan is empty.")
        (= item sheet) (if (= (.get self.positions copy) sheet) "The sheet holds Kit's separate drawing of the arrow." "The copy sheet is blank.")
        (= item copy) (if (= (.get self.positions copy) sheet) "Kit's separate arrow drawing is on the sheet." "Kit has not yet drawn the separate arrow copy.")
        True (.description (super) item))))
(setv story-type FilterMark entry-room road.id anchor-facts #("gorse-pump-house-filter-bench" "gorse-pump-house-filter-bench-bench-brush" "gorse-pump-house" "gorse-way" "lou-hart" "dev-patel" "kit-hart")
 walkthroughs {"finish-part" #("ask lou about the filter bench" "ask dev about the practice board" "ask kit about the arrow" "ask lou to invite us to the bench" "go to gorse pump house" "go to filter bench" "prepare the dry brush test with lou" "check both board sides with dev" "check the bench brush with lou" "check the sample line with kit" "brush the separate sample with lou" "check the brushed sample with kit" "compare the clearing plans with dev" "check the copy sheet with kit" "discuss the bench choice with lou" "choose the clear right side with lou" "brush the right side with lou" "finish the smaller clear area with dev")
 "finish-copy" #("ask lou about the filter bench" "ask dev about the practice board" "ask kit about the arrow" "ask lou to invite us to the bench" "go to gorse pump house" "go to filter bench" "prepare the dry brush test with lou" "check both board sides with dev" "check the bench brush with lou" "check the sample line with kit" "brush the separate sample with lou" "check the brushed sample with kit" "compare the clearing plans with dev" "check the copy sheet with kit" "discuss the bench choice with lou" "choose the copy and full clear with lou" "copy the arrow on the sheet with kit" "brush both board sides with lou" "finish the full clear with dev")})
(setv optional-walkthroughs {"finish-part" #("ask lou about the filter bench" "ask dev about the practice board" "ask kit about the arrow" "ask lou to invite us to the bench" "go to gorse pump house" "go to filter bench" "prepare the dry brush test with lou" "ask lou about the brush" "check both board sides with dev" "check the bench brush with lou" "check the sample line with kit" "ask kit about the sample" "brush the separate sample with lou" "check the brushed sample with kit" "compare the clearing plans with dev" "check the copy sheet with kit" "discuss the bench choice with lou" "ask dev about the two plans" "choose the clear right side with lou" "brush the right side with lou" "finish the smaller clear area with dev")})
(when (and (= __name__ "__main__") (in "--play" sys.argv)) (play-connected story-type))
