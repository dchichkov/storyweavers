"A painted stage line looks different after the first coat dries."
(import sys)
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.adventures.network [ItemView])
(import storylisps.rules [RuleError])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story play-connected at-item])
(setv v (Village) shelf (v.fact "hazel-stage-store-paint-shelf") store (v.one shelf.id "building") road (v.one store.id "street") slip (v.fact "hazel-stage-store-paint-shelf-stock-slip") femi (v.one store.id "stewards") deniz (v.fact "deniz-lowe") oded (v.fact "oded-lowe") table "paint-line-table" board "paint-line-board" line "paint-line-dark-line" first "paint-line-first-coat" second "paint-line-second-coat" branches "paint-line-branches" tin "paint-line-tin" brush "paint-line-brush" first-note "paint-line-first-note" coat-note "paint-line-coat-note" tree-note "paint-line-tree-note" test "paint-line-test-place")
(assert (= "staff" (get store.fields "access")))
(assert (= "staff" (get shelf.fields "access")))
(assert (store.allowed? "manage" femi.id))
(assert (in deniz.id (store.targets "workers")))
(assert (in deniz.id (oded.targets "parent")))
(assert (= store.id (slip.one "owner")))
(assert (= shelf.id (slip.one "kept-at")))
(assert (= 9 (get slip.fields "count")))
(assert (slip.allowed? "shift" femi.id))
(assert (not (slip.allowed? "take" oded.id)))
(setv copy-view "paint-line-aki-copy" guide-rest "paint-line-guide-rest"
      left-space "paint-line-left-space" right-space "paint-line-right-space" path-line "paint-line-path")
(defn line-answer [w] (cond (in "dry-second" w.story) "After the second coat dried, the dark line was not visible through it in this short check." (in "paint-second" w.story) "The second coat is wet; the dark line is covered and the dry check remains." (in "dry-first" w.story) "After the first coat dried, the dark line became visible through it." (in "paint-first" w.story) "The first coat is wet and covers the dark line from view; the dry check remains." (in "bring-board" w.story) "The original dark line is visible on the practice board before the first coat." True "Femi has not yet brought out the practice board."))
(defn plan-answer [w]
 (cond
  (in "finish-path" w.story) "Aki's copy helped Oded keep the branches left of the path. Femi returned the small copy."
  (in "paint-guide-path" w.story) "The branches are on the left and the path is on the right. Femi still has to return Aki's copy."
  (in "paint-guide-branches" w.story) "The branches are on the left. The space on the right is still clear for the path."
  (in "compare-aki-copy" w.story) "Aki's copy shows one place for branches and another for a path. Oded checked that both fit on this board and has yet to paint them."
  (in "finish-coat" w.story) "The practice board has a dry second coat that hides the line in this check."
  (in "finish-tree" w.story) "The dry first coat and visible line remain; Oded added branches so the line is part of a tree."
  (in "choose-coat" w.story) "The second coat is chosen; painting and drying it remain."
  (in "choose-tree" w.story) "Oded chose to use the visible line as a tree; the branches remain to be added."
  True "The group has not yet chosen what to do with the visible line."))
(setv base (connected-story "The Line Comes Back" road.id
 "Femi and Deniz bring a small stage practice board and one paint tin outside the staff Hazel Stage Store. Oded expects one light coat to hide an old dark line. When the first coat dries, the line shows through. The group can test a second coat or use the visible line as part of a tree, without claiming a result on a different stage panel."
 "Watch the same board while paint dries, then check a second coat or turn the visible line into a tree."
 {"finish-coat" #("finish-coat" "The dry second coat hides the line on the practice board in this check.") "finish-tree" #("finish-tree" "The visible line becomes a tree stem when Oded adds branches.")}
 #(
 (Beat "ask-femi" "ask-femi" femi.id
 "Femi manages Hazel Stage Store at 48 Hazel Crescent. Deniz is preparing a small practice board for a stage picture, and Oded has noticed an old dark line on it. ‘I think one coat will make the line disappear,’ Oded says. Femi suggests watching the actual board after the paint dries before deciding what the coat has done. The real stage panel will not be changed in this practice."
 "Femi proposes a dry check on a separate practice board." :pattern "ask ?thing about the paint")
 (Beat "ask-deniz" "ask-deniz" deniz.id
 "Deniz works at the stage store and says the practice board is offered for this test. They can brush a light coat outside while Femi manages the paint tin. Oded may look but will not touch wet paint. ‘If the old line still shows, we can decide whether to hide it or use it,’ Deniz says. No one needs to guess the dry result while the surface is wet."
 "Deniz will paint the practice board and keep the dry result open." :after #("ask-femi") :pattern "ask ?thing about the board")
 (Beat "ask-oded" "ask-oded" oded.id
 "Oded explains what he expects: he thinks a light coat will make the dark line impossible to see. He agrees to look at the same board before painting and again after it dries. Deniz asks him not to touch the wet surface to test it. Oded can say what he sees from his place, then decide whether that is enough for this small stage picture."
 "Oded expects one coat to hide the line and agrees to check after drying." :after #("ask-deniz") :pattern "ask ?thing about the line")
 (Beat "ask-shelf" "ask-shelf" femi.id
 "Femi explains that the stage store and Paint Shelf are staff places. The stock slip belongs to the store and lists nine items; Femi may shift or lend it, but Oded may not take it. Femi will bring one paint tin outside and leave the slip at the shelf. The starting count does not say how much paint is in any tin or whether a coat has dried."
 "The staff shelf slip lists nine items and stays inside." :after #("ask-oded") :pattern "ask ?thing about the paint shelf")
 (Beat "bring-board" "bring-board" femi.id
 "Femi checks the staff Paint Shelf, leaves its stock slip in place, and brings out one paint tin. Deniz sets the offered practice board, brush and tin on a clean outside table. The board has one dark line down its face. Oded can see the line from the marked looking place; the table leaves the walking path and staff door clear. The real stage panel remains inside and untouched."
 "The actual practice board, visible dark line and paint tin are outside." :after #("ask-shelf") :pattern "bring the practice board with ?thing" :reveal #(#(table road.id) #(board table) #(line board) #(tin table) #(brush table) #(test road.id)))
 (Beat "check-line" "check-line" oded.id
 "Oded points to the actual dark line on the unpainted board and follows it from top to bottom without touching it. Deniz says this is the line they will look for after the coat; it is not a second drawing or a mark on the real stage panel. Femi sets the tin where it cannot roll into the path. All three agree on the same starting surface."
 "Oded identified the dark line on the actual practice board." :after #("bring-board") :pattern "check the starting line with ?thing")
 (Beat "paint-first" "paint-first" deniz.id
 "Deniz brushes one light coat over the actual dark line on the practice board. While the coat is wet, Oded cannot see the line through it from his looking place. Deniz leaves the brush beside the tin and asks everyone to wait without touching the painted face. The wet look is an observation, not yet the dry result."
 "The wet first coat covers the line from view; drying remains." :after #("check-line") :pattern "paint the first coat with ?thing" :reveal #(#(first board)))
 (Beat "wait-first" "wait-first" femi.id
 "Femi leaves the practice board in the clear drying place and keeps the path open. The first coat is still wet during this waiting step, and Oded does not touch it. Deniz says the group should not call the line hidden after drying until the paint has actually dried and they have looked again. The tin and brush remain on the table."
 "The first coat is waiting to dry; the dry view is not yet known." :after #("paint-first") :pattern "wait for the first coat with ?thing")
 (Beat "dry-first" "dry-first" oded.id
 "After the first coat dries, Oded looks from the same place. The dark line shows through the light coat. ‘I could not see it while the paint was wet,’ he says. Deniz agrees that the dry surface gives a different result from the wet look on this board. Oded can inspect the actual line again; nobody has touched or changed the real stage panel."
 "The dark line shows through the dry first coat." :after #("wait-first") :pattern "check the dry first coat with ?thing" :reveal #(#(first-note table)))
 (Beat "compare-plans" "compare-plans" oded.id
 "Oded changes his plan after seeing the line return. He could ask Deniz to try a second coat, then wait and check whether it hides the line. Or he could keep the dry first coat and use the visible line as a tree stem by adding branches. Deniz says both are possible on the offered practice board; the second coat is still an untested plan."
 "Oded can test a second coat or use the visible line as a tree stem." :after #("dry-first") :pattern "compare the line plans with ?thing")
 (Beat "check-tree" "check-tree" deniz.id
 "Deniz points beside the visible line without painting yet. There is room for small branches on both sides, and Oded can add them without needing to hide the line. Femi says a tree made this way would keep the line visible as part of the picture. The alternative second coat would instead aim to cover it, but would need its own dry check."
 "The practice board has room for branches around the visible line." :after #("compare-plans") :pattern "check the tree space with ?thing")
 (Beat "discuss" "discuss" femi.id
 "Femi asks Oded which job he wants for this practice. A second coat requires painting and waiting for another dry view; it may or may not hide the line. Adding branches uses the line that is already visible and makes a different picture. Deniz can help either way. The chosen result will remain on this practice board, and the staff stock slip will remain at its shelf."
 "Oded may choose a second coat or a tree using the visible line." :after #("check-tree") :pattern "discuss the paint choice with ?thing")
 (Beat "choose-coat" "choose-coat" oded.id
 "Oded chooses to try a second coat. The dry first coat and visible line stay as they are while Deniz prepares the brush. Femi says the choice is not evidence that another coat will work. Oded agrees to wait for the second coat to dry and check the same place before calling the line hidden."
 "The second coat is chosen but has not yet been painted." :after #("discuss") :group "choice" :pattern "choose the second coat with ?thing")
 (Beat "paint-second" "paint-second" deniz.id
 "Deniz brushes a second light coat over the same part of the actual board. The wet paint covers the dark line from Oded's view again. Femi puts the brush beside the tin. Oded remembers that the first wet look did not show the dry view on its own, so he waits instead of calling the test complete."
 "The second coat is wet; the dry check is still to come." :after #("choose-coat") :pattern "paint the second coat with ?thing" :reveal #(#(second board)))
 (Beat "wait-second" "wait-second" femi.id
 "Femi leaves the newly painted board in the clear drying place. Nobody touches the wet face, and the tin stays on the table. Deniz asks Oded which point to inspect afterward. He points to where the original dark line was and says he will look there from the same place. The dry result has not yet been observed."
 "The second coat is waiting to dry; the group has not checked its dry view." :after #("paint-second") :pattern "wait for the second coat with ?thing")
 (Beat "dry-second" "dry-second" oded.id
 "After the second coat dries, Oded looks at the same part of the actual board from the same place. He cannot see the dark line through the dry paint. Deniz checks beside him and agrees that it is hidden in this short view. The result concerns this board and these coats; it does not prove a different panel or paint will behave the same way."
 "The dark line is not visible after the second coat dries on this board." :after #("wait-second") :pattern "check the dry second coat with ?thing" :reveal #(#(coat-note table)))
 (Beat "finish-coat" "finish-coat" femi.id
 "Femi leaves the practice board on the outside table with its dry second coat and the separate TWO COATS, LINE HIDDEN note. Oded points to the place he checked, and Deniz confirms that no tree branches were added. The paint tin and brush remain beside the board for staff to put away later; the nine-item stock slip remains at the staff Paint Shelf."
 "The dry second coat hides the line in the completed practice check." :after #("dry-second") :group "ending" :pattern "finish the second coat with ?thing")
 (Beat "choose-tree" "choose-tree" oded.id
 "Oded chooses to keep the dry first coat and use the visible line as a tree stem. Deniz wipes the practice brush, sets it beside him, and points again to the space for branches. The line remains visible, and no branches have been painted yet. Femi says they are making a picture on the offered practice board, not changing the real stage panel."
 "Oded chose a tree; the actual branches remain to be added." :after #("discuss") :group "choice" :pattern "choose the tree picture with ?thing")
 (Beat "paint-branches" "paint-branches" oded.id
 "Oded adds small branches on both sides of the actual visible line. Deniz watches the brush stay on the practice board. The old line now serves as the tree stem, while the dry first coat remains underneath. Oded sets the brush down and points to the result; the group can inspect the branches and line before the final note."
 "Oded added branches around the visible line." :after #("choose-tree") :pattern "add the tree branches with ?thing" :reveal #(#(branches board)))
 (Beat "finish-tree" "finish-tree" femi.id
 "Femi leaves the practice board on the outside table with Oded's branches and the original line visible as a tree stem. Oded puts a separate TREE, LINE KEPT note beside it. Deniz confirms that no second coat was painted. The tin and brush remain for staff to put away later; the nine-item stock slip remains at the staff Paint Shelf."
 "The visible line is part of Oded's tree on the practice board." :after #("paint-branches") :group "ending" :pattern "finish the tree picture with ?thing" :reveal #(#(tree-note table)))
 (Beat "ask-slip" "ask-slip" femi.id
 "Femi identifies the stage store's Paint Shelf stock slip. It lists nine items and stays at the staff shelf. He may shift or lend it, but Oded may not take it. The slip gives a starting count, not a record of whether this coat is wet or dry. Femi uses a separate outside note for the practice result."
 "The staff stock slip is separate from the outside paint result." :after #("bring-board") :pattern "ask ?thing about the stock slip")
 (Beat "ask-first" "ask-first" oded.id
 "Oded recalls the first coat: while wet, it covered the dark line from his view; after drying, the line showed through on the same board. He says the wet look was real, but it did not establish the later dry view. Deniz agrees the two observations should remain in their order even after the group makes a new choice."
 "The first coat looked different wet and dry on this board." :after #("dry-first") :pattern "ask ?thing about the first coat")
 (Beat "ask-tree" "ask-tree" deniz.id
 "Deniz recalls checking the open space beside the visible line. A tree picture can use that line as a tree stem if Oded adds branches; it does not require pretending the line disappeared. A second coat is a different step and needs its own dry check. The group agreed both ideas used only the offered practice board."
 "The tree plan uses the visible line rather than hiding it." :after #("check-tree") :pattern "ask ?thing about the tree idea")
 ) :rooms [road.id store.id shelf.id] :closed [store.id shelf.id] :cast {femi.id road.id deniz.id road.id oded.id road.id} :props {slip.id shelf.id table None board None line None first None second None branches None tin None brush None first-note None coat-note None tree-note None test None guide-rest None left-space None right-space None path-line None}
 :local {table (Entity "feature" "outside paint table" #("paint table") "A clear work table outside the staff stage store.") board (Entity "feature" "stage practice board" #("practice board") "The offered board for this small paint test.") line (Entity "item" "dark practice line" #("dark line") "The original dark line on the practice board.") first (Entity "feature" "first light coat" #("first coat") "The first paint coat on the practice board.") second (Entity "feature" "second light coat" #("second coat") "The second paint coat on the practice board.") branches (Entity "item" "Oded's tree branches" #("tree branches" "branches") "Small branches around the original line on the board.") tin (Entity "feature" "selected paint tin" #("paint tin") "One tin Femi brought out from the staff Paint Shelf.") brush (Entity "feature" "practice paint brush" #("paint brush") "A brush for the offered practice board.") first-note (Entity "item" "first coat observation" #("first note") "The line showed through after the first coat dried.") coat-note (Entity "item" "two coat result note" #("coat note") "TWO COATS, LINE HIDDEN: the second dry view on this board.") tree-note (Entity "item" "tree picture result note" #("tree note") "TREE, LINE KEPT: the original line is part of the tree.") test (Entity "feature" "Oded's looking place" #("looking place") "The same place from which Oded checks the board.")
         guide-rest (Entity "feature" "dry place for the copy" #("dry place") "A dry place to set Aki's copy while Oded paints.")
         left-space (Entity "feature" "left branch space" #("branch space") "The place Oded checked for branches on the left.")
         right-space (Entity "feature" "right path space" #("path space") "The place Oded checked for the path on the right.")
         path-line (Entity "item" "Oded's painted path" #("painted path") "The path is on the right, clear of the branches.")}
 :fixtures [slip.id table board line first second branches tin brush first-note coat-note tree-note test guide-rest left-space right-space path-line]
 :open-holders {table "on" board "on" guide-rest "on" left-space "on" right-space "on"} :aliases {femi.id #("femi") deniz.id #("deniz") oded.id #("oded") slip.id #("stock slip")} :answers {"line" line-answer "plan" plan-answer "where is the board" (fn [w] (at-item w board))} :village v))
(defclass PaintLine [base]
 (setv import-views {#("hazelcross-gate-seat" "gate-seat-small-copy")
                     (ItemView copy-view (Entity "item" "Aki's small copy" #("small copy")
                       "Aki drew branches on the left and kept the path on the right clear."))}
       linked-outcomes {"story" {"finish-path" #("finish-path"
         "Oded uses Aki's small copy to paint branches on the left and a clear path on the right.")}}
       beats (+ base.beats #(
        (Beat "compare-aki-copy" "compare-aki-copy" oded.id
         "Oded sets Aki's small copy on a dry place next to the actual board. He points to the left branches and follows the path on the right with a finger. Deniz checks the board with him: a left branch and a line on the right will fit around the old dark stem. Oded chooses that plan. The board has no new marks yet."
         "Oded checked room on the actual board for a branch and path."
         :carry #(copy-view) :after #("discuss") :group "choice"
         :reveal #(#(guide-rest table) #(copy-view guide-rest) #(left-space board) #(right-space board))
         :pattern "compare the small copy with ?thing")
        (Beat "paint-guide-branches" "paint-guide-branches" oded.id
         "With the small copy still beside him, Oded adds branches from the dark stem into the left space. He leaves the right space clear. Deniz looks along that space to check that none of the new branches crosses into it. The path has yet to be painted."
         "The branches stay on the left. The path space is still clear."
         :after #("compare-aki-copy") :reveal #(#(branches left-space))
         :pattern "paint the branches on the left with ?thing")
        (Beat "paint-guide-path" "paint-guide-path" oded.id
         "Oded paints the path in the space on the right. He follows the clear side he checked against Aki's copy. Deniz points to the gap between the branches and the path. The dry guide stays on its own place while they check the new marks."
         "The new path is on the right, with space between it and the branches."
         :after #("paint-guide-branches") :reveal #(#(path-line right-space))
         :pattern "paint the path on the right with ?thing")
        (Beat "finish-path" "finish-path" femi.id
         "Femi checks the painted branches and path without touching the new marks. The old dark line still serves as the trunk. 'I could use the line and keep the path clear,' Oded says. Femi lifts Aki's small copy from its dry place and gives the same sheet back to you."
         "Oded keeps the painted tree and path together, and Femi returns Aki's copy."
         :after #("paint-guide-path") :group "ending" :reveal #(#(copy-view "pack"))
         :pattern "finish the tree and path with ?thing"))))
 (defn take [self item]
  (when (and (= item copy-view) (= (.get self.positions item) guide-rest))
   (raise (RuleError "Oded is still using the small copy to check the tree and path.")))
  (.take (super) item))
 (defn here? [self id]
  (if (and (= id line) (in "paint-first" self.story) (or (not (in "dry-first" self.story)) (in "paint-second" self.story))) False
    (.here? (super) id))))
(setv story-type PaintLine entry-room road.id anchor-facts #("hazel-stage-store-paint-shelf" "hazel-stage-store-paint-shelf-stock-slip" "hazel-stage-store" "hazel-crescent" "femi-blake" "deniz-lowe" "oded-lowe"))
(setv common #("ask femi about the paint" "ask deniz about the board" "ask oded about the line" "ask femi about the paint shelf" "bring the practice board with femi" "check the starting line with oded" "paint the first coat with deniz" "wait for the first coat with femi" "check the dry first coat with oded" "compare the line plans with oded" "check the tree space with deniz" "discuss the paint choice with femi"))
(setv walkthroughs {"finish-coat" (+ common #("choose the second coat with oded" "paint the second coat with deniz" "wait for the second coat with femi" "check the dry second coat with oded" "finish the second coat with femi")) "finish-tree" (+ common #("choose the tree picture with oded" "add the tree branches with oded" "finish the tree picture with femi"))})
(setv optional-walkthroughs {"finish-tree" (+ common #("ask femi about the stock slip" "ask oded about the first coat" "ask deniz about the tree idea" "choose the tree picture with oded" "add the tree branches with oded" "finish the tree picture with femi"))})
(when (and (= __name__ "__main__") (in "--play" sys.argv)) (play-connected story-type))
