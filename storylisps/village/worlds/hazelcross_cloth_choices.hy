"Two pieces of cloth answer different needs at a bookbindery."
(import sys)
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story play-connected at-item])
(import storylisps.rules [RuleError])
(setv v (Village) drawer (v.fact "clock-lane-bookbindery-cloth-drawer") shop (v.one drawer.id "building") road (v.one drawer.id "street") tab (v.fact "clock-lane-bookbindery-cloth-drawer-index-tab") lena (v.one shop.id "stewards") huw (v.fact "huw-lang") ruth (v.fact "ruth-lang") table "cloth-choice-table" blue "cloth-choice-blue" tan "cloth-choice-tan" board "cloth-choice-board" corner "cloth-choice-corner" fold "cloth-choice-fold" flat "cloth-choice-flat" strip "cloth-choice-strip" spare "lena-spare-card-strip" note-blue "cloth-choice-blue-note" note-tan "cloth-choice-tan-note" practice "cloth-choice-practice" card "cloth-choice-card")
(assert (= "staff" (get shop.fields "access")))
(assert (= "staff" (get drawer.fields "access")))
(assert (shop.allowed? "manage" lena.id))
(assert (in huw.id (shop.targets "workers")))
(assert (= shop.id (tab.one "owner")))
(assert (= drawer.id (tab.one "kept-at")))
(assert (tab.allowed? "shift" lena.id))
(assert (not (tab.allowed? "take" ruth.id)))
(defn fit-answer [w] (cond (in "test-tan" w.story) "Both pieces have been tested: blue makes a neat turn at the practice corner, while tan stays flat across the broad side." (in "test-blue" w.story) "Blue has made a neat turn at the practice corner; tan has not yet been tested." True "Neither cloth has yet been tested on the practice board."))
(defn choice-answer [w] (cond (in "finish-blue" w.story) "Blue is set aside at the outside table for the narrow corner job; tan is on the flat place." (in "finish-tan" w.story) "Tan is set aside at the outside table for the broad-side job; blue is on the flat place." (in "choose-blue" w.story) "Lena has selected blue for the corner job, but the final check remains." (in "choose-tan" w.story) "Lena has selected tan for the broad-side job, but the final check remains." True "Lena has not yet selected a piece for the next job."))
(setv base (connected-story "A Place for Each Piece" road.id
 "At the Clock Lane Bookbindery, Lena and Huw need to choose cloth for one of two small jobs. Lena brings two separate pieces from the staff Cloth Drawer to a clean outside table. Ruth helps test a corner and a broad side on a practice board; the group then chooses which job to prepare first."
 "Compare the actual cloth pieces on a practice board, then help prepare either a corner job or a broad-side job."
 {"finish-blue" #("finish-blue" "Blue is set aside for the corner job after its final check.") "finish-tan" #("finish-tan" "Tan is set aside for the broad-side job after its final check.")}
 #(
 (Beat "ask-lena" "ask-lena" lena.id
 "Lena manages the Clock Lane Bookbindery at 40 Hazel Crescent. Two small jobs are waiting: one needs a neat turn at a narrow corner and the other needs a flat piece across a broad side. ‘We do not have to do both at once,’ she tells Ruth. ‘Let us bring two pieces out and see which work they can do before we choose what to prepare first.’ Huw agrees to use a separate practice board."
 "Lena proposes comparing two cloth pieces before choosing the next job." :pattern "ask ?thing about the cloth")
 (Beat "ask-huw" "ask-huw" huw.id
 "Huw works at the bindery and explains the difference between the jobs. A corner turn needs enough cloth to go around the edge without a large fold; a broad side needs a piece that lies flat across its width. The practice board is separate from any customer's book. Ruth may help on the outside table, and the group will not put either piece on a customer's work during the test."
 "The tests use a practice board, not a customer's book." :after #("ask-lena") :pattern "ask ?thing about the jobs")
 (Beat "ask-drawer" "ask-drawer" lena.id
 "Lena says the bindery and its Cloth Drawer are staff places. The index tab belongs to the shop, stays at the drawer, and helps staff find the cloth group. Lena may move or lend the tab, but Ruth may not take it. Lena will choose the two pieces herself and bring them to the clean table outside; neither Ruth nor the visitor needs to enter the staff room."
 "The drawer and its shop tab remain under staff control." :after #("ask-huw") :pattern "ask ?thing about the drawer")
 (Beat "bring-pieces" "bring-pieces" lena.id
 "Lena goes into the staff shop, checks the index tab at the drawer, and returns with one blue piece and one tan piece. She leaves the tab at its drawer. Huw puts a clean practice board and a small work table outside without blocking the path. Ruth sees the actual pieces separately: blue is soft enough to turn, while tan is wider and holds a flatter line. They will test both rather than deciding by color alone."
 "The actual cloth pieces and practice board are outside; the index tab stays at the drawer." :after #("ask-drawer") :pattern "bring the cloth pieces with ?thing" :reveal #(#(table road.id) #(board table) #(corner board) #(flat table) #(blue table) #(tan table) #(card table)))
 (Beat "check-board" "check-board" ruth.id
 "Ruth checks that the practice board is clean on both sides and that the corner is easy to reach. Huw asks her to keep the pieces clear of the public path and to tell him if either catches on the board. She points out the narrow edge and the broad side. Lena says the test can reveal how these particular pieces sit on this particular board; it does not finish either customer's work."
 "The practice board and its corner are ready on the clean outside table." :after #("bring-pieces") :pattern "check the practice board with ?thing")
 (Beat "test-blue" "test-blue" huw.id
 "Huw lays the blue piece on the board and turns its edge around the narrow corner. Ruth holds the free side without pulling. The blue cloth makes a neat turn without a large fold, and Huw leaves it in place so Ruth can inspect the actual turn. Lena writes a short note about the corner, not a claim that blue would fit every book."
 "The actual blue cloth made a neat turn at the practice corner." :after #("check-board") :pattern "test the blue corner with ?thing" :reveal #(#(blue board) #(fold corner) #(practice table)))
 (Beat "test-tan" "test-tan" lena.id
 "Huw lifts blue back to the table. Lena spreads the actual tan piece across the broad side of the board. Ruth checks that it reaches both edges and stays flat while Huw holds one end. The piece is wider than the blue corner turn needs, but it covers the broad side without a large fold. Lena leaves it on the board so Ruth can inspect the fit. Neither piece has yet been placed on a customer's work."
 "The actual tan cloth covered the broad practice side and stayed flat." :after #("test-blue") :pattern "test the tan side with ?thing" :reveal #(#(blue table) #(tan board)))
 (Beat "compare" "compare" ruth.id
 "Lena lifts tan back to the table beside blue. Ruth compares what the group actually saw. The blue piece turned neatly at the corner; the tan piece covered the broad side and stayed flat. ‘The color is how I tell the pieces apart, not the reason for the choice,’ she says. Huw agrees. They can set aside blue for the corner job or tan for the broad-side job, and keep the other piece clean until that work is needed."
 "The group compares the two observed results with the two jobs." :after #("test-tan") :pattern "compare the two pieces with ?thing" :reveal #(#(tan table)))
 (Beat "discuss" "discuss" lena.id
 "Lena asks Huw which job needs preparation first. He says both owners have agreed to wait, so either can be started without promising the other is already finished. Ruth offers to check the selected piece once more on the practice board. Lena will keep the selected cloth on the outside table for the next staff step, with a note naming its job; the unused piece can rest on a separate flat place."
 "Either job may be prepared first; neither customer's work is claimed complete." :after #("compare") :pattern "discuss the next job with ?thing")
 (Beat "choose-blue" "choose-blue" lena.id
 "Lena chooses to prepare the narrow corner job first. She puts the blue piece beside the board and moves tan to the separate flat place. Huw writes CORNER on a note but asks Ruth to repeat the actual blue turn before the group finishes. The tab remains at the staff drawer; the job note belongs with the outside cloth, not on the library-like index tab."
 "Blue is selected for the corner; Ruth's final check remains." :after #("discuss") :group "choice" :pattern "choose the blue corner with ?thing" :reveal #(#(tan flat) #(note-blue table)))
 (Beat "finish-blue" "finish-blue" ruth.id
 "Ruth turns the selected blue cloth at the actual practice corner again, then lays the piece beside the CORNER note. Huw confirms the turn is still neat and the cloth is clean. Tan remains on the separate flat place for the other job. Lena will take the selected cloth inside when she starts work; the group has prepared a choice, not completed a customer's book."
 "Blue is ready beside its corner note; tan remains separate." :after #("choose-blue") :group "ending" :pattern "finish the blue check with ?thing" :reveal #(#(blue table)))
 (Beat "choose-tan" "choose-tan" lena.id
 "Lena chooses to prepare the broad-side job first. She puts the tan piece beside the board and moves blue to the separate flat place. Huw writes BROAD SIDE on a note but asks Ruth to repeat the actual tan check before the group finishes. The tab remains at the staff drawer. No one has used the cloth on a customer's book yet."
 "Tan is selected for the broad side; Ruth's final check remains." :after #("discuss") :group "choice" :pattern "choose the tan side with ?thing" :reveal #(#(blue flat) #(note-tan table)))
 (Beat "finish-tan" "finish-tan" ruth.id
 "Ruth spreads the selected tan cloth on the actual practice board again and checks that both edges remain covered. She lifts it clear and lays it beside the BROAD SIDE note. Huw confirms that it stayed flat. Blue remains on the separate flat place for the corner job. Lena will take the selected piece inside when she begins the work; the book itself has not yet been covered."
 "Tan is ready beside its broad-side note; blue remains separate." :after #("choose-tan") :group "ending" :pattern "finish the tan check with ?thing" :reveal #(#(tan table)))
 (Beat "ask-tab" "ask-tab" lena.id
 "Lena describes the shop's index tab at the staff Cloth Drawer. It belongs to the bindery and helps staff find the right group. She may shift or lend it, while Ruth cannot take it. It remains at the drawer during these outside tests. The separate job notes belong with the pieces being prepared, so no one needs to move the shop's tab."
 "The shop's index tab remains at the staff drawer." :after #("ask-drawer") :pattern "ask ?thing about the tab")
 (Beat "ask-corner" "ask-corner" huw.id
 "Huw describes the earlier blue test: the actual blue piece made a neat turn at the practice corner. That observation is about a separate board, not a finished customer's book. He can repeat the turn before starting work and stop if the real job has a different edge. Ruth says writing down what they tested is more useful than assuming all corners are alike."
 "The blue result applies to the tested practice corner." :after #("test-blue") :pattern "ask ?thing about the corner test")
 (Beat "ask-side" "ask-side" lena.id
 "Lena describes the tan test: the actual piece reached both edges of the broad practice side and stayed flat while it was held. That does not prove it will fit a different book. Huw can check the real work when he starts. For now the group is choosing which piece to set aside, not changing any customer's cover."
 "The tan result applies to the tested broad side." :after #("test-tan") :pattern "ask ?thing about the side test")
 (Beat "test-strip" "test-strip" lena.id
 "Lena lays a separate straight card strip along the practice board edge. Ruth folds a scrap of cloth against it, then lifts the strip away from the fold without catching the cloth and lays it on the board. The straight edge helped Ruth find the fold line on this board. Lena says this test does not establish that the strip will fit another job or protect a different material; the actual use must be checked there."
 "A separate card strip helped Ruth line up a scrap fold on the practice board." :after #("test-tan") :pattern "test a card strip with ?thing" :reveal #(#(strip board)))
 (Beat "give-strip" "give-strip" lena.id
 "Lena makes a separate spare straight card strip, ten centimeters long and two centimeters wide. She gives that spare to you, not the tested strip or the shop's index tab. ‘Please check its size and surface against the actual work before you use it anywhere else,’ she says. The spare goes into your pack; the first strip remains with the practice board."
 "Lena gives the visitor a separate spare card strip after the fold test." :after #("test-strip") :pattern "ask ?thing for the spare strip" :reveal #(#(spare "pack")))
 ) :rooms [road.id shop.id drawer.id] :closed [shop.id drawer.id] :cast {lena.id road.id huw.id road.id ruth.id road.id} :props {tab.id drawer.id table None blue None tan None board None corner None fold None flat None strip None spare None note-blue None note-tan None practice None card None}
 :local {table (Entity "feature" "outside cloth table" #("cloth table") "A clean table outside the staff bindery.") blue (Entity "feature" "blue cloth piece" #("blue cloth") "The blue piece tested at the practice corner.") tan (Entity "feature" "tan cloth piece" #("tan cloth") "The tan piece tested across the broad side.") board (Entity "feature" "cloth practice board" #("practice board") "A clean board for testing cloth away from customers' books.") corner (Entity "feature" "practice board corner" #("practice corner") "The narrow corner used in the blue test.") fold (Entity "item" "corner test note" #("corner note") "The blue cloth made a neat turn at this practice corner.") flat (Entity "feature" "separate flat place" #("flat place") "A clean separate place for the piece not chosen first.") strip (Entity "feature" "tested card strip" #("tested strip") "A straight strip used to line up a scrap fold on the practice board.") spare (Entity "item" "Lena's spare card strip" #("spare strip") "A separate straight card strip ten centimeters long and two centimeters wide; a different job needs its own check.") note-blue (Entity "item" "corner job note" #("corner job note") "CORNER: the blue piece is selected for the next job.") note-tan (Entity "item" "broad side job note" #("side job note") "BROAD SIDE: the tan piece is selected for the next job.") practice (Entity "item" "practice test note" #("practice note") "The tests used a separate board rather than a customer's book.") card (Entity "item" "clean table card" #("table card") "The outside table was checked before the cloth came out.")}
 :fixtures [tab.id table blue tan board corner fold flat strip note-blue note-tan practice card] :open-holders {table "on" board "on" corner "on" flat "on"} :aliases {lena.id #("lena") huw.id #("huw") ruth.id #("ruth") tab.id #("index tab")} :answers {"fit" fit-answer "choice" choice-answer "where is blue" (fn [w] (at-item w blue)) "where is tan" (fn [w] (at-item w tan)) "where is the strip" (fn [w] (at-item w spare))} :village v))
(defclass ClothChoices [base]
 (defn take [self item]
  (when (and (= item spare) (not (in "give-strip" self.story))) (raise (RuleError "Lena has not offered the spare strip.")))
  (.take (super) item)))
(setv story-type ClothChoices entry-room road.id anchor-facts #("clock-lane-bookbindery-cloth-drawer" "clock-lane-bookbindery-cloth-drawer-index-tab" "clock-lane-bookbindery" "hazel-crescent" "lena-vega" "huw-lang" "ruth-lang"))
(setv common #("ask lena about the cloth" "ask huw about the jobs" "ask lena about the drawer" "bring the cloth pieces with lena" "check the practice board with ruth" "test the blue corner with huw" "test the tan side with lena" "compare the two pieces with ruth" "discuss the next job with lena"))
(setv walkthroughs {"finish-blue" (+ common #("choose the blue corner with lena" "finish the blue check with ruth")) "finish-tan" (+ common #("choose the tan side with lena" "finish the tan check with ruth"))})
(setv optional-walkthroughs {"finish-blue" (+ common #("ask lena about the tab" "ask huw about the corner test" "ask lena about the side test" "test a card strip with lena" "ask lena for the spare strip" "choose the blue corner with lena" "finish the blue check with ruth"))})
(when (and (= __name__ "__main__") (in "--play" sys.argv)) (play-connected story-type))
