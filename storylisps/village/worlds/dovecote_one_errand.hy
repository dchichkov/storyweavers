"One Errand Before the Welcome"
(import sys)
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story play-connected])
(setv v (Village) road (v.fact "dove-street") spinney (v.fact "church-spinney") arch (v.fact "stone-arch") hall (v.fact "dove-parish-hall") kiln (v.fact "pear-tree-kiln") pantry (v.fact "dovecote-pantry") nell (v.fact "nell-reed") jo (v.fact "jo-reed") hamid (v.fact "hamid-reed") anna (v.fact "anna-yu") board "errand-jo-board" cloth "errand-jo-cloth" board-note "errand-board-note" cloth-note "errand-cloth-note" counter "errand-outside-counter" sheet "errand-test-sheet")
(assert (in spinney.id (road.targets "joins"))) (assert (in arch.id (road.targets "joins")))
(assert (= road.id (hall.one "street"))) (assert (= spinney.id (kiln.one "street"))) (assert (= arch.id (pantry.one "street")))
(assert (in nell.id (jo.targets "parent"))) (assert (in hamid.id (jo.targets "parent")))
(assert (= "staff" (get kiln.fields "access") (get pantry.fields "access")))
(assert (kiln.allowed? "manage" hamid.id)) (assert (pantry.allowed? "manage" anna.id))
(defn result-answer [w] (cond (in "finish-board" w.story) "Jo lent their board to Hamid on Church Spinney; Nell kept the cloth at the hall for the later Pantry errand." (in "finish-cloth" w.story) "Jo lent their cloth to Anna on Stone Arch and got it back; Nell kept the board at the hall for the later kiln errand." True "Jo has not finished either errand."))
(defn route-answer [w] (cond (in "choose-board" w.story) "Jo chose Church Spinney, which joins Dove Street, to meet Hamid outside the staff kiln." (in "choose-cloth" w.story) "Jo chose Stone Arch, which joins Dove Street, to meet Anna outside the staff Pantry." True "Jo has not chosen which joined street to visit."))
(defn welcome-answer [w] (cond (in "finish-board" w.story) "Jo returned to Dove Parish Hall after delivering the board; Nell covered the welcome until then." (in "finish-cloth" w.story) "Jo returned to Dove Parish Hall after the cloth loan; Nell covered the welcome until then." True "Nell will cover one errand, and Jo will return for the hall welcome."))
(setv story-type (connected-story "One Errand Before the Welcome" road.id
 "Jo has promised to welcome people at Dove Parish Hall with Nell. Before that, Hamid would like to borrow Jo's small board at the kiln, and Anna would like to borrow Jo's dry cloth at the Pantry. Nell can cover the welcome while Jo makes one trip; the other item will wait with Nell. Church Spinney and Stone Arch both join Dove Street."
 "Choose one errand, carry its item to the right person, and return for the welcome."
 {"finish-board" #("finish-board" "Jo lends the board to Hamid and returns to the hall.") "finish-cloth" #("finish-cloth" "Jo lends the cloth to Anna and returns to the hall.")}
 #((Beat "ask-jo" "ask-jo" jo.id
   "Jo sets down their small board and dry cloth beside Nell. Hamid has asked to borrow the board for a little work at Pear Tree Kiln. Anna has asked to borrow the cloth for wiping a dry outside counter at Dovecote Pantry. Jo owns both and is willing to lend either, but also promised to help welcome the first visitors at the hall."
   "Jo offered two separate loans while keeping their promise to help at the hall." :pattern "ask ?thing about the errands" :reveal #(#(board jo.id) #(cloth jo.id) #(board-note jo.id) #(cloth-note jo.id)))
   (Beat "ask-nell" "ask-nell" nell.id
   "Nell says she can cover the welcome while Jo makes one trip and then returns. She cannot leave the hall to carry the other item as well. She offers to keep whichever item Jo does not take, so it will not be left on the street. Jo agrees that the second request remains open rather than pretending both were met."
   "Nell offered to cover one trip and keep the other item for later." :pattern "ask ?thing about the welcome" :after #("ask-jo"))
   (Beat "check-board" "check-board" jo.id
   "Jo checks the board: it is theirs and is dry, with a smooth face Hamid can use as a small support. Hamid asked to borrow it, not to own it. Jo writes a note asking him to return it directly to Jo after the work; the board and note can travel together. Nell will keep it if Jo chooses the other errand."
   "Jo prepared a dry board for a temporary loan to Hamid." :pattern "check the board with ?thing" :after #("ask-nell"))
   (Beat "check-cloth" "check-cloth" jo.id
   "Jo checks that their cloth is dry and clean enough for the outside counter Anna described. The cloth belongs to Jo; Anna asked to borrow it and will return it directly after use. Jo writes that agreement on a separate note. If they visit Hamid first, Nell will keep the cloth and its note for the later Pantry trip."
   "Jo prepared a dry cloth for a temporary loan to Anna." :pattern "check the cloth with ?thing" :after #("check-board"))
   (Beat "compare-roads" "compare-roads" nell.id
   "Nell points to the two roads that join Dove Street. Church Spinney leads to the staff Pear Tree Kiln, where Hamid can come outside. Stone Arch leads to the staff Dovecote Pantry, where Anna can come outside. Neither route gives the visitor permission to enter the staff building. Jo can walk to one, finish that loan, and return to the public hall."
   "Nell identified both joined streets and both staff places." :pattern "compare the two roads with ?thing" :after #("check-cloth"))
   (Beat "agree-return" "agree-return" jo.id
   "Jo tells Nell whichever item is still waiting will stay in Nell's hands, with its own note. Nell will greet the first visitors while Jo is away. Jo will return to the public hall after the chosen handoff; a later errand still needs a separate trip and has not been completed today."
   "Jo and Nell agreed one trip, one held item, and a return to the hall." :pattern "agree the return with ?thing" :after #("compare-roads"))
   (Beat "choose-board" "choose-board" jo.id
   "Jo chooses the board for Hamid. They hand Nell the cloth and its note for later, take their board and board note, and turn from Dove Street into Church Spinney. Nell stays by the hall to welcome the first visitors. Jo will meet Hamid outside the staff kiln rather than carry the board into it."
   "Jo took the board toward Church Spinney and left the cloth with Nell." :pattern "choose the board with ?thing" :after #("agree-return") :group "route" :reveal #(#(jo.id spinney.id) #(board jo.id) #(board-note jo.id) #(cloth nell.id) #(cloth-note nell.id)))
   (Beat "meet-hamid" "meet-hamid" hamid.id
   "On Church Spinney, Hamid comes out of Pear Tree Kiln and meets Jo. He says the board will support a dry sheet while he marks a pattern. He does not need Jo's cloth. Jo holds out the board note but keeps the board until Hamid agrees to return it after the work. The visitor remains on the public street."
   "Hamid came outside to hear the board-loan terms." :pattern "meet hamid outside with ?thing" :after #("choose-board") :reveal #(#(sheet hamid.id)))
   (Beat "test-board" "test-board" hamid.id
   "Hamid places a separate dry sheet on Jo's board and gently lifts one edge. The board supports it without folding, and the sheet can be removed without sticking. Jo asks him to use it as a support, not to cut into it. Hamid agrees and returns the sheet to his own hand while Jo decides whether to lend the board."
   "Hamid tested the board as a dry sheet support and accepted Jo's limit." :pattern "test the board with ?thing" :after #("meet-hamid"))
   (Beat "lend-board" "lend-board" jo.id
   "Jo gives Hamid the board and the board note. Hamid repeats the terms: he may use the smooth face as a support, will not cut it, and will return it directly to Jo when he is done. He will take the board inside the staff kiln himself. The cloth remains with Nell on Dove Street."
   "Jo lent the board to Hamid for the agreed use and direct return." :pattern "lend the board with ?thing" :after #("test-board") :reveal #(#(board hamid.id) #(board-note hamid.id)))
   (Beat "finish-board" "finish-board" jo.id
   "Hamid takes the board and its note into the staff kiln. Jo walks back along Church Spinney to Dove Street and enters the public hall to take a turn at the welcome with Nell. Nell still holds Jo's cloth and its separate note; Anna has not received them. Jo tells Nell the board reached Hamid and the Pantry errand remains to do."
   "The board reached Hamid at the kiln, and Jo returned to the hall welcome." :pattern "finish the board errand with ?thing" :after #("lend-board") :group "ending" :reveal #(#(board kiln.id) #(board-note kiln.id) #(hamid.id kiln.id) #(jo.id hall.id) #(nell.id hall.id)))
   (Beat "choose-cloth" "choose-cloth" jo.id
   "Jo chooses the cloth for Anna. They give Nell the board and its note for later, keep the cloth and cloth note, and turn from Dove Street into Stone Arch. Nell stays by the hall to welcome the first visitors. Jo will meet Anna outside the staff Pantry rather than carry the cloth into it."
   "Jo took the cloth toward Stone Arch and left the board with Nell." :pattern "choose the cloth with ?thing" :after #("agree-return") :group "route" :reveal #(#(jo.id arch.id) #(cloth jo.id) #(cloth-note jo.id) #(board nell.id) #(board-note nell.id)))
   (Beat "meet-anna" "meet-anna" anna.id
   "On Stone Arch, Anna steps out of Dovecote Pantry to meet Jo. She says she needs a dry cloth for the separate outside counter before she puts a clean page there. Jo shows the cloth note but keeps the cloth until Anna agrees to return it directly after the work. The staff Pantry remains closed to the visitor."
   "Anna came outside to hear the cloth-loan terms." :pattern "meet anna outside with ?thing" :after #("choose-cloth") :reveal #(#(counter arch.id)))
   (Beat "test-cloth" "test-cloth" anna.id
   "Anna puts the dry cloth on one small part of the outside counter and wipes away a little loose dust. Jo checks that the cloth is still dry. Anna asks to use it for the rest of this counter only, and Jo agrees as long as it comes back directly afterward. They do not treat it as Pantry stock."
   "Anna tested the dry cloth on the outside counter and accepted Jo's limit." :pattern "test the cloth with ?thing" :after #("meet-anna"))
   (Beat "lend-cloth" "lend-cloth" jo.id
   "Jo gives Anna the cloth and its note. Anna wipes the rest of the outside counter, folds the cloth and gives it directly back to Jo. The separate note stays with Anna as a record of the agreed use. Jo has their cloth again; Anna can put her page on the cleared counter. Nell still holds the board and board note on Dove Street."
   "Anna used and directly returned Jo's cloth; the outside counter is clear." :pattern "lend the cloth with ?thing" :after #("test-cloth") :reveal #(#(cloth jo.id) #(cloth-note anna.id)))
   (Beat "finish-cloth" "finish-cloth" jo.id
   "Jo carries their returned cloth back from Stone Arch to Dove Street and enters the public hall to take a turn at the welcome with Nell. Anna keeps the cloth note and the outside counter is ready for her page. Nell still holds Jo's board and board note; Hamid has not received them. Jo tells Nell that the kiln errand remains to do."
   "Jo returned with the cloth after Anna used it; the board still waits with Nell." :pattern "finish the cloth errand with ?thing" :after #("lend-cloth") :group "ending" :reveal #(#(jo.id hall.id) #(nell.id hall.id)))
   (Beat "ask-board-owner" "ask-board-owner" jo.id
   "Jo says the small board belongs to them. Hamid asked to borrow it for one task, and Jo is happy to lend it if he agrees not to cut its surface and to return it directly. Jo has not given it away. The note makes those terms easy to repeat at the staff kiln door."
   "Jo retained ownership of the board and set a specific loan limit." :pattern "ask ?thing about the board" :after #("check-board"))
   (Beat "ask-cloth-owner" "ask-cloth-owner" jo.id
   "Jo owns the cloth and does not want it added to Pantry stock. Anna asked for a temporary wipe of the outside counter. Jo is willing to lend it for that use and wants it returned directly afterward. If they do not take it today, Nell can hold it for a later trip."
   "Jo retained ownership of the cloth and set a specific loan limit." :pattern "ask ?thing about the cloth" :after #("check-cloth"))
   (Beat "ask-hall" "ask-hall" nell.id
   "Nell manages Dove Parish Hall, a public building on Dove Street. She will greet the first visitors while Jo is on the chosen trip. Jo will come back to the hall, not leave Nell covering the welcome without an agreed end. A later trip needs its own plan."
   "Nell agreed to cover the public hall welcome until Jo returns." :pattern "ask ?thing about the hall" :after #("ask-nell"))
   (Beat "ask-waiting" "ask-waiting" nell.id
   "Nell says the waiting item can stay with her, not on a public counter or outside a staff door. She will keep its own note with it. A held item has not been lent to the person who asked for it, and the group will say so when Jo returns."
   "Nell will hold the unused item without claiming it was delivered." :pattern "ask ?thing about the waiting item" :after #("agree-return"))
   (Beat "ask-spinney" "ask-spinney" nell.id
   "Nell points from Dove Street to Church Spinney. The kiln is on that joined street. She cannot say Hamid has the board merely because the street is connected: Jo must meet him and hand it over. Hamid can step outside because the kiln work area is for staff."
   "Nell distinguished the known street connection from an actual handoff." :pattern "ask ?thing about church spinney" :after #("compare-roads"))
   (Beat "ask-arch" "ask-arch" nell.id
   "Nell points from Dove Street to Stone Arch. The Pantry is on that joined street. She cannot say Anna has used Jo's cloth until Jo visits and Anna agrees to the terms. The Pantry itself is a staff place; Jo can meet Anna on the public street."
   "Nell distinguished the joined road from the later cloth loan." :pattern "ask ?thing about stone arch" :after #("compare-roads"))
   (Beat "ask-family" "ask-family" jo.id
   "Jo says Nell and Hamid are their parents. Knowing Hamid makes it easy to ask about the board, but it does not mean he already has it or may keep it. Jo wants the same clear return agreement for both Hamid and Anna. Nell says she will respect Jo's choice of which request to meet first."
   "Jo distinguished family ties from a completed loan." :pattern "ask ?thing about asking hamid" :after #("check-board"))
   (Beat "ask-notes" "ask-notes" jo.id
   "The two notes describe different items and different uses. Jo reads each back: board to Hamid for a support without cutting, cloth to Anna for the outside counter. Both ask for direct return. Jo will leave the unused note with its own item so neither request can be mistaken for the other."
   "Jo kept the two loan notes matched to their own items." :pattern "ask ?thing about the notes" :after #("check-cloth"))
   (Beat "ask-time" "ask-time" nell.id
   "Nell says the issue is a promise to cover the welcome, not a claim that anyone knows exactly when the first visitor will arrive. She can cover while Jo makes one trip. After Jo returns, they can make a separate plan for the other request instead of inventing a time for it."
   "Nell explained the one-trip limit without inventing a visitor's arrival time." :pattern "ask ?thing about the timing" :after #("agree-return"))
   (Beat "ask-choice" "ask-choice" jo.id
   "Jo says both requests matter and neither person has received the item yet. Visiting Hamid first will let him use the board while Anna's cloth waits. Visiting Anna first will clear the outside counter while Hamid's board waits. The choice changes who gets help now and what Nell holds for later."
   "Jo compared which task can happen now and which must wait." :pattern "ask ?thing about the choice" :after #("agree-return")))
 :rooms [road.id spinney.id arch.id hall.id kiln.id pantry.id] :cast {nell.id road.id jo.id road.id hamid.id spinney.id anna.id arch.id}
 :props {board None cloth None board-note None cloth-note None counter None sheet None}
 :local {board (Entity "feature" "Jo's small board" #("board") "Jo's smooth dry board, offered to Hamid on a temporary loan.") cloth (Entity "feature" "Jo's dry cloth" #("cloth") "Jo's dry cloth, offered to Anna for the outside counter.") board-note (Entity "feature" "the board loan note" #("board note") "The board is for a dry support and should return directly to Jo.") cloth-note (Entity "feature" "the cloth loan note" #("cloth note") "The cloth is for the outside counter and should return directly to Jo.") counter (Entity "feature" "the outside counter" #("counter") "A separate counter outside the staff Pantry.") sheet (Entity "feature" "Hamid's dry sheet" #("sheet") "A separate dry sheet for testing the board as a support.")}
 :fixtures [board cloth board-note cloth-note counter sheet] :closed [kiln.id pantry.id] :aliases {nell.id #("nell") jo.id #("jo") hamid.id #("hamid") anna.id #("anna")}
 :answers {"what happened to the errands" result-answer "which road did jo choose" route-answer "who covered the welcome" welcome-answer} :village v))
(setv entry-room road.id anchor-facts #("dove-street" "church-spinney" "stone-arch" "dove-parish-hall" "pear-tree-kiln" "dovecote-pantry" "nell-reed" "jo-reed" "hamid-reed" "anna-yu")
 walkthroughs {"finish-board" #("ask jo about the errands" "ask nell about the welcome" "check the board with jo" "check the cloth with jo" "compare the two roads with nell" "agree the return with jo" "choose the board with jo" "go to church spinney" "meet hamid outside with hamid" "test the board with hamid" "lend the board with jo" "finish the board errand with jo") "finish-cloth" #("ask jo about the errands" "ask nell about the welcome" "check the board with jo" "check the cloth with jo" "compare the two roads with nell" "agree the return with jo" "choose the cloth with jo" "go to stone arch" "meet anna outside with anna" "test the cloth with anna" "lend the cloth with jo" "finish the cloth errand with jo")})
(setv optional-walkthroughs {"finish-board" #("ask jo about the errands" "ask nell about the welcome" "ask nell about the hall" "check the board with jo" "ask jo about the board" "ask jo about asking hamid" "check the cloth with jo" "ask jo about the cloth" "ask jo about the notes" "compare the two roads with nell" "ask nell about church spinney" "ask nell about stone arch" "agree the return with jo" "ask nell about the waiting item" "ask nell about the timing" "ask jo about the choice" "choose the board with jo" "go to church spinney" "meet hamid outside with hamid" "test the board with hamid" "lend the board with jo" "finish the board errand with jo")})
(when (and (= __name__ "__main__") (in "--play" sys.argv)) (play-connected story-type))
