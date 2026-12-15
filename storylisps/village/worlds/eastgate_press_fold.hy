"A Fold to Remember"
(import sys)
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story play-connected])
(setv village (Village) road (village.fact "east-avenue") room (village.fact "eastgate-needle-room") press (village.fact "eastgate-needle-room-pressing-table") marker (village.fact "eastgate-needle-room-pressing-table-place-marker") meg (village.fact "meg-gray") bina (village.fact "bina-gray") nia (village.fact "nia-gray") board "press-fold-board" paper "press-fold-paper" edge "press-edge-fold" middle "press-middle-fold" card-edge "press-edge-card" card-middle "press-middle-card" cloth "bina-fold-cloth" edge-mark "bina-edge-mark" middle-mark "bina-middle-mark")
(assert (= road.id (room.one "street")))
(assert (= room.id (press.one "building")))
(assert (= "staff" (get room.fields "access") (get press.fields "access")))
(assert (room.allowed? "manage" meg.id))
(assert (= press.id (marker.one "kept-at")))
(assert (marker.allowed? "shift" meg.id))
(assert (in meg.id (nia.targets "parent")))
(assert (in bina.id (nia.targets "parent")))
(defn fold-answer [w] (cond (in "finish-edge" w.story) "Meg marked the edge fold on Bina's cloth; Nia kept the matching paper example." (in "finish-middle" w.story) "Meg marked the middle fold on Bina's cloth; Nia kept the matching paper example." True "The cloth fold has not yet been chosen."))
(defn test-answer [w] (cond (in "try-middle" w.story) "The edge fold leaves a narrow flap; the middle fold brings the two ends together." (in "try-edge" w.story) "The edge fold makes a narrow flap while leaving most of the paper open." True "Neither paper fold has been tried."))
(defn access-answer [w] "Meg manages the staff Needle Room and its pressing table; the family compares paper outside and Meg marks the agreed cloth inside.")
(setv story-type (connected-story "A Fold to Remember" road.id
 "Outside the Eastgate Needle Room, Bina wants a fold marked on a piece of cloth. Nia has drawn two possible folds, but the drawings look alike from a distance. Meg offers to try them on paper before marking the cloth at the staff pressing table."
 "Try two paper folds and choose the one Meg will mark on Bina's cloth."
 {"finish-edge" #("finish-edge" "Meg marks a narrow edge fold.") "finish-middle" #("finish-middle" "Meg marks a fold at the middle.")}
 #(
 (Beat "ask-meg" "ask-meg" meg.id
 "Meg comes out of the staff Needle Room with a clean paper strip. ‘I can mark the cloth at the pressing table,’ she says, ‘but first let us make sure we mean the same fold.’ Bina wants the cloth to lie flat when it is put away. Nia has drawn one line near an edge and one across the middle. Meg offers to fold the same paper both ways outside, then mark only the agreed line inside."
 "Meg offers two paper trials before marking Bina's cloth at the staff table." :pattern "ask ?thing about the fold")
 (Beat "ask-bina" "ask-bina" bina.id
 "Bina shows the cloth and says it belongs to her. A narrow fold would make a small flap along one edge; a middle fold would bring the ends together and make a shorter shape. ‘I can use either, but I want to know which shape I will get before you mark it,’ she tells Meg. Nia puts the paper beside the cloth, so the group can practice without changing Bina's piece."
 "Bina can choose a narrow flap or a fold bringing the ends together." :pattern "ask ?thing about the cloth" :after #("ask-meg"))
 (Beat "ask-nia" "ask-nia" nia.id
 "Nia points to the two lines on the drawing. ‘From here they both look like a line across a rectangle,’ they say. Meg asks Nia to show where the paper moves for each line instead of relying on the drawing alone. Nia places the clean strip on the board outside and agrees to try one fold, open it again, then try the other. Bina will watch the ends."
 "Nia will try both lines on the same paper strip and open it between trials." :pattern "ask ?thing about the lines" :after #("ask-bina"))
 (Beat "try-edge" "try-edge" nia.id
 "Nia folds a narrow part of the paper over at the line near one end. Bina can see a small flap while most of the strip stays open. Meg points out that the two far ends have not met. Nia opens the paper again and leaves a separate edge-fold example on the board, so the group can compare it with the next fold without relying on memory."
 "The edge fold makes a narrow flap and leaves most of the strip open." :pattern "try the edge fold with ?thing" :after #("ask-nia") :reveal #(#(edge board)))
 (Beat "try-middle" "try-middle" nia.id
 "Nia folds the paper across the middle and brings its two ends together. The folded shape is shorter than the edge-fold example. Bina checks that the ends meet, then opens the trial paper. Meg leaves a separate middle-fold example beside the first. ‘We can see both shapes now,’ Nia says. ‘They came from different places even though each drawing showed a line.’"
 "The middle fold brings the ends together and makes a shorter shape." :pattern "try the middle fold with ?thing" :after #("try-edge") :reveal #(#(middle board)))
 (Beat "ask-choice" "ask-choice" meg.id
 "Meg points to the two examples. The edge fold makes a narrow flap; the middle fold brings the ends together. Bina says either would work for putting the cloth away, but they would make different shapes. Meg will take the chosen instruction to the staff table and mark the cloth, then bring it back for Bina to check. Nia asks to keep the matching paper example so the intended fold remains visible."
 "Bina can choose either shape; Meg will mark only that fold on the cloth." :pattern "ask ?thing about the two folds" :after #("try-middle"))
 (Beat "choose-edge" "choose-edge" bina.id
 "Bina chooses the narrow edge fold. Nia points to the matching paper example and says the ends should not meet. Meg repeats the instruction before taking Bina's cloth inside to the pressing table. The family waits outside; Meg manages the staff space and its place marker. Nia keeps the edge example on the board as a reference for the return."
 "Bina chooses a narrow edge fold, with the ends apart." :pattern "choose the edge fold with ?thing" :after #("ask-choice") :group "choice" :reveal #(#(cloth meg.id)))
 (Beat "choose-middle" "choose-middle" bina.id
 "Bina chooses the middle fold. Nia points to the matching paper example and says the two ends should meet. Meg repeats the instruction before taking Bina's cloth inside to the pressing table. The family waits outside; Meg manages the staff space and its place marker. Nia keeps the middle example on the board as a reference for the return."
 "Bina chooses a middle fold, with the two ends together." :pattern "choose the middle fold with ?thing" :after #("ask-choice") :group "choice" :reveal #(#(cloth meg.id)))
 (Beat "finish-edge" "finish-edge" meg.id
 "Meg returns with Bina's cloth marked for the narrow edge fold. Bina lays it beside Nia's paper example and checks that it makes a small flap without bringing the ends together. Nia puts an edge card with the example. Meg keeps the pressing table's place marker inside. Bina takes her cloth, knowing which fold was marked and which paper shape records the agreement."
 "Bina checked the narrow edge fold; Nia kept its paper example." :pattern "finish the edge fold with ?thing" :after #("choose-edge") :group "ending" :reveal #(#(edge nia.id) #(card-edge nia.id) #(cloth bina.id) #(edge-mark cloth)))
 (Beat "finish-middle" "finish-middle" meg.id
 "Meg returns with Bina's cloth marked for the middle fold. Bina lays it beside Nia's paper example and checks that the two ends meet. Nia puts a middle card with the example. Meg keeps the pressing table's place marker inside. Bina takes her cloth, knowing which fold was marked and which paper shape records the agreement."
 "Bina checked the middle fold; Nia kept its paper example." :pattern "finish the middle fold with ?thing" :after #("choose-middle") :group "ending" :reveal #(#(middle nia.id) #(card-middle nia.id) #(cloth bina.id) #(middle-mark cloth)))
 (Beat "ask-access" "ask-access" meg.id
 "You ask to see the pressing table. Meg says the Needle Room and table are staff spaces, so she will make the mark inside and bring the cloth back out. She manages the room and can move its place marker, but it stays with the table. Nia asks whether that stops them deciding the fold. ‘No,’ Meg says. ‘You can test and choose out here; I will carry the agreed work inside.’"
 "Meg handles the staff pressing table while the family tests and chooses outside." :pattern "ask ?thing about the table" :after #("ask-meg"))
 (Beat "ask-paper" "ask-paper" nia.id
 "Nia shows that the paper is separate from Bina's cloth. It can be folded and opened without marking the cloth before Bina chooses. Meg says the paper will show the shape, though it may not behave exactly like cloth. Bina asks Nia to keep the examples beside each other rather than put one on top of the other, so both shapes remain visible for the choice."
 "The paper shows the shapes without making an early change to Bina's cloth." :pattern "ask ?thing about the paper" :after #("ask-nia"))
 (Beat "ask-ends" "ask-ends" bina.id
 "Bina compares the two examples. The narrow flap has two ends still apart; the middle example has its ends together. She asks Meg to repeat those words with the chosen fold before taking the cloth inside. Meg agrees. Nia says they will keep the paper example as well, so Bina can compare the returned cloth with something visible rather than remember a line on its own."
 "The ends distinguish the two folds, and Meg will repeat the chosen instruction." :pattern "ask ?thing about the ends" :after #("try-middle"))
 (Beat "ask-fold-line" "ask-fold-line" nia.id
 "Nia points to the line near the end of the drawing. If they fold there, only a little paper turns over; if they fold at the middle, half the strip turns over. Meg asks Nia not to mark Bina's cloth yet. Nia says the paper can take the trial, and the examples will show Bina what each line means. Bina asks to see the ends as well as the lines."
 "Nia will show how much paper moves at each possible line." :pattern "ask ?thing about the fold line" :after #("ask-nia"))
 (Beat "ask-open" "ask-open" meg.id
 "Meg asks Nia to open the trial paper after the first fold. Nia does so before trying the second line. ‘If the first fold stayed closed, it could change how the next one looks,’ Meg says. Bina asks whether the two separate examples can remain folded. Meg agrees: the working strip is opened between tests, and the examples preserve the shapes for comparison."
 "Opening the working strip separates the two tests; the examples preserve both shapes." :pattern "ask ?thing about opening the paper" :after #("try-edge"))
 (Beat "ask-size" "ask-size" bina.id
 "Bina lays the two folded examples beside each other. The middle fold makes the strip shorter by bringing its ends together; the edge fold leaves most of its length open. Nia asks whether Bina wants the shorter shape or the small flap. Bina says she wants to hear Meg repeat the intended result before choosing. Meg points out that neither trial has changed the cloth yet."
 "The middle fold makes a shorter shape; the edge fold leaves most of the length open." :pattern "ask ?thing about the shapes" :after #("try-middle"))
 (Beat "ask-mark" "ask-mark" meg.id
 "Meg says the table's place marker stays with the staff table and is not the mark she will make on the cloth. Bina's selected fold will get its own mark, and Meg will bring the cloth back outside for inspection. Nia asks whether they may keep the paper example. Meg says yes: it is a separate trial piece, and it will show which shape Bina chose."
 "The table marker stays inside; the selected fold is marked on Bina's cloth." :pattern "ask ?thing about the mark" :after #("ask-choice"))
 (Beat "ask-words" "ask-words" nia.id
 "Nia practices the two instructions. ‘Narrow flap, ends apart,’ they say for the first. ‘Ends together,’ they say for the second. Bina repeats the words and points to each example. Meg says the paper and the words should agree before she carries the cloth in. If any person points to a different shape, they can stop and compare again before the cloth is marked."
 "Nia practices words that distinguish the two paper examples." :pattern "ask ?thing about the words" :after #("try-middle"))
 (Beat "ask-return" "ask-return" nia.id
 "Nia asks what happens if the cloth comes back with the other fold. Meg says Bina should say so before treating the work as finished. They can compare it with the selected paper example and agree what to do next. Bina says she will check the ends as well as the line. The plan gives her a way to inspect the result, not just trust that everyone used the same words."
 "Bina will compare the returned cloth with the selected paper fold." :pattern "ask ?thing about the return" :after #("ask-choice")))
 :rooms [road.id] :cast {meg.id road.id bina.id road.id nia.id road.id} :props {board road.id paper board edge None middle None card-edge None card-middle None cloth bina.id edge-mark None middle-mark None}
 :local {cloth (Entity "feature" "Bina's cloth" #("cloth") "Bina's cloth for the agreed fold mark.") edge-mark (Entity "item" "edge fold mark" #("mark") "A mark for the narrow edge fold.") middle-mark (Entity "item" "middle fold mark" #("mark") "A mark for the fold bringing the ends together.") board (Entity "feature" "fold board" #("board") "A board outside the Needle Room for the paper trials.") paper (Entity "feature" "trial paper" #("paper") "A strip that Nia folds and opens for both trials.") edge (Entity "item" "edge fold example" #("edge example") "A paper strip with a narrow flap; its ends remain apart.") middle (Entity "item" "middle fold example" #("middle example") "A paper strip folded so its two ends meet.") card-edge (Entity "item" "edge fold card" #("card") "The chosen fold makes a narrow flap, with the ends apart.") card-middle (Entity "item" "middle fold card" #("card") "The chosen fold brings the two ends together.")}
 :fixtures [board paper edge middle card-edge card-middle cloth edge-mark middle-mark] :open-holders {board "on" cloth "on"} :aliases {meg.id #("meg") bina.id #("bina") nia.id #("nia")}
 :answers {"fold" fold-answer "test" test-answer "access" access-answer} :village village))
(setv entry-room road.id anchor-facts #("east-avenue" "eastgate-needle-room" "eastgate-needle-room-pressing-table" "eastgate-needle-room-pressing-table-place-marker" "meg-gray" "bina-gray" "nia-gray") walkthroughs {"finish-edge" #("ask meg about the fold" "ask bina about the cloth" "ask nia about the lines" "try the edge fold with nia" "try the middle fold with nia" "ask meg about the two folds" "choose the edge fold with bina" "finish the edge fold with meg") "finish-middle" #("ask meg about the fold" "ask bina about the cloth" "ask nia about the lines" "try the edge fold with nia" "try the middle fold with nia" "ask meg about the two folds" "choose the middle fold with bina" "finish the middle fold with meg")})
(setv optional-walkthroughs {"finish-middle" #("ask meg about the fold" "ask meg about the table" "ask bina about the cloth" "ask nia about the lines" "ask nia about the paper" "ask nia about the fold line" "try the edge fold with nia" "ask meg about opening the paper" "try the middle fold with nia" "ask bina about the shapes" "ask nia about the words" "ask bina about the ends" "ask meg about the two folds" "ask nia about the return" "ask meg about the mark" "choose the middle fold with bina" "finish the middle fold with meg")})
(when (and (= __name__ "__main__") (in "--play" sys.argv)) (play-connected story-type))
