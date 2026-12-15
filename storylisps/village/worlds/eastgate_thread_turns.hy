"Two loose threads are prepared in a chosen order without tangling."
(import sys)
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.adventures.network [ItemView])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story play-connected at-item])
(import storylisps.rules [RuleError])
(setv v (Village) drawers (v.fact "eastgate-needle-room-thread-drawers") room (v.one drawers.id "building") road (v.one room.id "street") marker (v.fact "eastgate-needle-room-thread-drawers-location-marker") meg (v.one room.id "stewards") nia (v.fact "nia-gray") bina (v.fact "bina-gray") table "thread-turns-table" blue "thread-turns-blue" gold "thread-turns-gold" blue-peg "thread-turns-blue-peg" gold-peg "thread-turns-gold-peg" blue-paper "thread-turns-blue-paper" gold-paper "thread-turns-gold-paper" blue-loop "thread-turns-blue-loop" gold-loop "thread-turns-gold-loop" wait-place "thread-turns-wait-place" note "thread-turns-note" peg-note "thread-turns-peg-note" packet-note "thread-turns-packet-note" loop-note "thread-turns-loop-note" practice "thread-turns-practice")
(assert (= "staff" (get room.fields "access")))
(assert (= "staff" (get drawers.fields "access")))
(assert (room.allowed? "manage" meg.id))
(assert (= room.id (marker.one "owner")))
(assert (= drawers.id (marker.one "kept-at")))
(assert (marker.allowed? "shift" meg.id))
(assert (not (marker.allowed? "take" nia.id)))
(assert (in meg.id (nia.targets "parent")))
(assert (in bina.id (nia.targets "parent")))
(defn plan-answer [w] (cond (in "finish-loop" w.story) "Nia made two loops on Rosa's strip and slipped them onto separate pegs; Meg returned the strip." (in "lend-strip" w.story) "Rosa's strip is lent for Nia's thread loops; it has not yet been returned." (in "finish-pegs" w.story) "The two loose threads are held by separate pegs on the outside table." (in "finish-packets" w.story) "Each loose thread is folded into its own paper packet with an end visible." (in "choose-pegs" w.story) "Nia chose separate pegs; the two threads have not both been placed yet." (in "choose-packets" w.story) "Nia chose separate packets; the two threads have not both been folded yet." True "Nia has not yet chosen how to prepare the threads."))
(defn test-answer [w] (cond (in "clear-strip-test" w.story) "The actual blue thread made a loose loop around Rosa's strip and slid free in this test; Meg returned the strip after the test." (in "test-strip" w.story) "The actual blue thread is around the strip for a fit test; it has not yet been slid off or returned." True "No borrowed strip has been tested with the thread."))
(defn thread-answer [w] (cond (in "finish-loop" w.story) "The blue and gold threads are separate loops on their matching pegs." (in "slide-gold" w.story) "Both thread loops are on separate pegs; the strip return remains." (in "wind-gold" w.story) "The blue loop is on its peg; the gold thread is around the borrowed strip." (in "slide-blue" w.story) "The blue loop is on its peg; the gold thread is still on the table." (in "wind-blue" w.story) "The blue thread is around the borrowed strip; the gold thread is on the table." (in "place-gold" w.story) "Both loose threads are on their separate pegs." (in "place-blue" w.story) "Blue is on its peg; gold is still on the table." (in "fold-gold" w.story) "Both threads are in separate paper packets with an end visible." (in "fold-blue" w.story) "Blue is in its paper packet; gold is still on the table." (in "clear-strip-test" w.story) "The test loop was opened; both actual threads are separate on the table." (in "test-strip" w.story) "The blue thread is around the strip for a fit test; the gold thread is on the table." (in "bring-threads" w.story) "The two actual threads are separate on the outside table." True "Meg has not yet brought the two threads out from the staff room."))
(setv base (connected-story "Two Ends at a Time" road.id
 "Nia wants to prepare two loose threads for a later sewing lesson without letting them tangle. Meg brings the threads from the staff Thread Drawers to a separate outside table. Nia can use two pegs to keep the loose threads apart or fold each into a separate paper packet; both choices let her find an end without pulling the other thread."
 "Keep the two actual threads separate, choose a way to prepare them, and check each end before finishing."
 {"finish-pegs" #("finish-pegs" "The two loose threads are held by separate pegs.") "finish-packets" #("finish-packets" "The two loose threads are in separate paper packets with visible ends.")}
 #(
 (Beat "ask-meg" "ask-meg" meg.id
 "Meg manages the Eastgate Needle Room at 48 East Avenue. Nia wants two loose threads ready for a sewing lesson, but the ends can cross if they are gathered in one hand. ‘We can keep them apart without starting the sewing,’ Meg says. Bina asks Nia to choose a method after trying the actual threads rather than assuming that all thread will behave the same way."
 "Meg offers to help Nia keep two loose threads separate." :pattern "ask ?thing about the threads")
 (Beat "ask-nia" "ask-nia" nia.id
 "Nia says she wants to find the blue end and the gold end one at a time. She does not need the threads joined yet. ‘If I pull one, I do not want the other one to come with it,’ she says. Bina agrees to watch from the other side of the table and report what actually moves. Meg will handle the staff drawers and bring the threads outside."
 "Nia wants to find each end without pulling the other thread." :after #("ask-meg") :pattern "ask ?thing about the ends")
 (Beat "ask-drawers" "ask-drawers" meg.id
 "Meg explains that the Needle Room and Thread Drawers are staff places. The drawer location marker belongs to the room and stays at the drawers. Meg may move or lend it, but Nia may not take it. Meg will bring two separate lengths outside herself; the visitor and family can work at a table on East Avenue without entering the staff room."
 "Meg controls the staff drawers and keeps their marker in place." :after #("ask-nia") :pattern "ask ?thing about the drawers")
 (Beat "bring-threads" "bring-threads" meg.id
 "Meg checks the staff Thread Drawers and leaves their location marker at its own place. She brings one blue length and one gold length outside. Bina puts a clean table on the clear side of East Avenue, away from the walking path. Meg lays the actual threads separately and sets two small pegs and two paper pieces beside them. No sewing has begun."
 "The actual blue and gold threads are separate on the outside table." :after #("ask-drawers") :pattern "bring the two threads with ?thing" :reveal #(#(table road.id) #(blue table) #(gold table) #(blue-peg table) #(gold-peg table) #(blue-paper table) #(gold-paper table) #(wait-place table) #(practice table)))
 (Beat "check-blue" "check-blue" nia.id
 "Nia points to the end of the actual blue thread. Meg asks her to lift just that end gently while Bina watches the gold thread. Nia does; the gold thread stays where it was. She returns the blue end to its own place. The threads are not yet prepared for later use, but the group has found which end belongs to this blue length."
 "Nia identified and lifted the blue end without moving the gold thread." :after #("bring-threads") :pattern "check the blue end with ?thing" :reveal #(#(note table)))
 (Beat "check-gold" "check-gold" bina.id
 "Bina points to the actual gold thread and asks Nia to lift its end. This time Bina watches the blue length; it stays where it was. Nia puts the gold end back on the table. Meg says a successful single lift is useful, but the group still needs a way to keep the ends separate while moving the prepared threads later."
 "Nia identified the gold end without moving the blue thread." :after #("check-blue") :pattern "check the gold end with ?thing")
 (Beat "try-pegs" "try-pegs" meg.id
 "Meg clips one end of the blue thread under the blue peg while the gold length remains untouched. Nia lifts the free blue end and sees that the peg keeps the other end in place. Meg releases the peg and returns the blue thread to the table. She says the test concerns this peg and this thread, not a guarantee that every thread will be held."
 "The blue peg held one end of the actual blue thread in a short test." :after #("check-gold") :pattern "try the blue peg with ?thing")
 (Beat "try-paper" "try-paper" nia.id
 "Nia lays the actual gold thread on its paper piece and folds the paper around it, leaving one end visible outside the fold. Bina lifts the visible end gently and confirms she can find it without opening the other paper. Nia opens the packet and returns the gold thread to its separate place. Meg says paper can keep a length contained, but the end must stay visible if Nia is to find it easily."
 "A paper fold held the actual gold thread with one end visible." :after #("try-pegs") :pattern "try the paper fold with ?thing")
 (Beat "compare" "compare" bina.id
 "Bina compares the two local methods. Separate pegs hold thread ends on the table, leaving the lengths open to view. Separate paper folds contain the lengths, with one end left outside each fold. Nia has tested one actual peg and one actual paper fold; she will check both finished threads after choosing. The staff drawer marker is not needed for either method."
 "Pegs leave the lengths open; paper folds contain them with visible ends." :after #("try-paper") :pattern "compare the thread methods with ?thing")
 (Beat "discuss" "discuss" nia.id
 "Nia says either local method will let her find one end at a time. She likes seeing the full lengths on pegs, but the paper would keep them covered while she carries them to the lesson. Meg says Nia can choose. Bina will watch the other thread at each step, and Meg will keep the staff room marker where it belongs. Neither choice joins the threads or starts a repair."
 "Nia can choose separate pegs or separate paper folds." :after #("compare") :pattern "discuss the two methods with ?thing")
 (Beat "choose-pegs" "choose-pegs" nia.id
 "Nia chooses the pegs. Meg checks that the blue peg and gold peg are at separate places on the outside table. The actual threads are still loose on the table. Nia will place blue first, then gold, and Bina will watch that the other length does not move each time. The final check has not yet happened."
 "The peg method is chosen; neither thread has yet been placed for the result." :after #("discuss") :group "choice" :pattern "choose the separate pegs with ?thing")
 (Beat "place-blue" "place-blue" nia.id
 "Nia puts one end of the blue thread under the blue peg. Bina watches the gold length stay on the table without moving. Meg asks Nia to leave the blue length visible so the group can inspect which end the peg holds before placing gold. The two threads have not been joined."
 "The blue peg holds the blue end; the gold thread remains on the table." :after #("choose-pegs") :pattern "place the blue end with ?thing" :reveal #(#(blue blue-peg)))
 (Beat "place-gold" "place-gold" nia.id
 "Nia puts one end of the gold thread under the separate gold peg. Bina watches the blue length stay where it is. Both actual threads now have their own peg, and the lengths remain open to view. Meg asks Nia to test each free end once more before calling the arrangement ready."
 "The gold peg holds the gold end; blue remains on its own peg." :after #("place-blue") :pattern "place the gold end with ?thing" :reveal #(#(gold gold-peg)))
 (Beat "finish-pegs" "finish-pegs" bina.id
 "Nia gently lifts the free blue end while Bina watches gold, then lifts the free gold end while Bina watches blue. Each other thread stays put during this check. Meg leaves the two pegs and actual threads at their separate places and puts a PEGS, ENDS OPEN note beside them. The staff marker stays inside; sewing has not started."
 "The separate pegs held both threads during the final end checks." :after #("place-gold") :group "ending" :pattern "finish the peg checks with ?thing" :reveal #(#(peg-note table)))
 (Beat "choose-packets" "choose-packets" nia.id
 "Nia chooses the two paper folds. Meg checks that the blue paper and gold paper are separate, and that each has room for one actual thread. Both threads are still loose on the table. Nia will fold blue first, then gold, leaving an end visible on each and checking the other length does not move."
 "The paper method is chosen; neither thread has yet been folded for the result." :after #("discuss") :group "choice" :pattern "choose the paper folds with ?thing")
 (Beat "fold-blue" "fold-blue" nia.id
 "Nia places the actual blue thread in its paper and folds the paper around it, leaving one end visible. Bina watches the gold thread stay on the table. Meg asks Nia to leave the blue packet in view so the visible end can be checked before she handles gold."
 "The blue thread is in its paper with an end visible; gold stays on the table." :after #("choose-packets") :pattern "fold the blue thread with ?thing" :reveal #(#(blue blue-paper)))
 (Beat "fold-gold" "fold-gold" nia.id
 "Nia places the actual gold thread in its separate paper and folds it with one end visible. Bina watches the blue packet stay where it is. The two threads are contained separately. Meg asks Nia to find and gently lift each visible end before calling the arrangement ready."
 "The gold thread is in its paper with an end visible; blue remains separate." :after #("fold-blue") :pattern "fold the gold thread with ?thing" :reveal #(#(gold gold-paper)))
 (Beat "finish-packets" "finish-packets" bina.id
 "Nia points to the visible blue end and lifts it gently while Bina watches the gold packet. She repeats with the gold end while Bina watches blue. The other packet stays put each time. Meg leaves the two actual threads in their separate papers and writes PAPER, ENDS VISIBLE on a note. The staff marker stays inside; sewing has not started."
 "Both separate paper folds passed the final visible-end checks." :after #("fold-gold") :group "ending" :pattern "finish the paper checks with ?thing" :reveal #(#(packet-note table)))
 (Beat "ask-marker" "ask-marker" meg.id
 "Meg names the Thread Drawers location marker. It belongs to the Needle Room and stays at the staff drawers. Meg may shift or lend it, but Nia may not take it. It marks a staff place and is not a peg or paper packet for this outside exercise. The two actual threads are separate from that marker."
 "The staff marker stays at the Thread Drawers." :after #("bring-threads") :pattern "ask ?thing about the marker")
 (Beat "ask-first" "ask-first" bina.id
 "Bina recalls watching Nia lift the actual blue end while the gold thread stayed on the table, then watching blue while Nia lifted gold. Those were two separate early checks. The final arrangement can still require its own check, because placing a peg or folding paper changes how the lengths are held."
 "The initial end checks did not by themselves prepare the threads." :after #("check-gold") :pattern "ask ?thing about the first checks")

 ) :rooms [road.id room.id drawers.id] :closed [room.id drawers.id] :cast {meg.id road.id nia.id road.id bina.id road.id} :props {marker.id drawers.id table None blue None gold None blue-peg None gold-peg None blue-paper None gold-paper None blue-loop None gold-loop None wait-place None note None peg-note None packet-note None loop-note None practice None}
 :local {table (Entity "feature" "outside thread table" #("thread table") "A clean table outside the staff Needle Room.") blue (Entity "feature" "blue thread" #("blue thread") "The actual blue length for Nia's later lesson.") gold (Entity "feature" "gold thread" #("gold thread") "The actual gold length for Nia's later lesson.") blue-peg (Entity "feature" "blue thread peg" #("blue peg") "A separate peg for the blue length.") gold-peg (Entity "feature" "gold thread peg" #("gold peg") "A separate peg for the gold length.") blue-paper (Entity "feature" "blue thread paper" #("blue paper") "A separate paper for the blue length, with room to leave an end visible.") gold-paper (Entity "feature" "gold thread paper" #("gold paper") "A separate paper for the gold length, with room to leave an end visible.") blue-loop (Entity "item" "blue loop note" #("blue loop note") "The actual blue thread was made into a loop on the borrowed strip.") gold-loop (Entity "item" "gold loop note" #("gold loop note") "The actual gold thread was made into a loop on the borrowed strip.") wait-place (Entity "feature" "separate thread place" #("thread place") "A clear place for the tested lengths while Nia decides.") note (Entity "item" "first end check note" #("first note") "Nia identified each end separately before choosing a method.") peg-note (Entity "item" "peg method note" #("peg note") "PEGS, ENDS OPEN: each thread is held separately.") packet-note (Entity "item" "paper method note" #("paper note") "PAPER, ENDS VISIBLE: each thread is in its own fold.") loop-note (Entity "item" "loop method note" #("loop note") "Each loop was made on Rosa's strip and slid onto its peg; the strip was returned.") practice (Entity "item" "thread lesson card" #("lesson card") "The threads are being prepared for a later lesson, not joined yet.")}
 :fixtures [marker.id table blue gold blue-peg gold-peg blue-paper gold-paper blue-loop gold-loop wait-place note peg-note packet-note loop-note practice] :open-holders {table "on" blue-peg "on" gold-peg "on" blue-paper "in" gold-paper "in" wait-place "on"} :aliases {meg.id #("meg") nia.id #("nia") bina.id #("bina") marker.id #("drawer marker")} :answers {"threads" thread-answer "plan" plan-answer "strip test" test-answer "where is blue" (fn [w] (at-item w blue)) "where is gold" (fn [w] (at-item w gold))} :village v))
(defclass ThreadTurns [base]
 (setv open-holders (| base.open-holders {"rosa-strip-thread" "on"})
 import-views {#("hazelcross-counter-gap" "rosa-spare-smooth-strip") (ItemView "rosa-strip-thread" (Entity "item" "Rosa's spare smooth strip" #("spare strip") "A separate smooth eight by two centimeter card strip; check it against the actual thread before using it."))}
 linked-outcomes {"story" {"finish-loop" #("finish-loop" "Nia forms two separate loops on the checked strip and Meg returns it.")}}
 beats (+ base.beats #(
 (Beat "test-strip" "test-strip" meg.id
 "You offer Rosa's spare strip. Meg checks its actual smooth edge and eight by two centimeter size against the blue thread. Nia wraps the actual blue length loosely around it once; the thread fits without a sharp fold. The strip and blue thread remain on the table in that position so Bina can inspect them before the group tries to slide the loop off. Gold stays separate."
 "The blue thread is loosely around the actual strip for a fit test." :after #("check-gold") :carry #("rosa-strip-thread") :pattern "test the spare strip with ?thing" :reveal #(#("rosa-strip-thread" table) #(blue "rosa-strip-thread")))
 (Beat "clear-strip-test" "clear-strip-test" meg.id
 "Meg slides the loose blue loop off the smooth strip without pulling the gold thread. Nia opens the test loop and lays the blue length separately on the table again. Meg returns Rosa's original strip to you. The test showed that this actual thread slid off this actual strip once; gold and any later placement still need their own check."
 "The blue test loop slid free and the strip was returned to the visitor." :after #("test-strip") :pattern "clear the strip test with ?thing" :reveal #(#(blue table) #("rosa-strip-thread" "pack")))
 (Beat "lend-strip" "lend-strip" nia.id
 "Nia chooses to form two loose loops with Rosa's tested strip. You lend it for the short work, and Meg sets it at the clear thread place. Nia will wind and slide off blue first, then do the same with gold; each loop will go to its own peg. Meg will return the original strip after both checks. Neither thread has yet been wound for this result."
 "Rosa's strip is lent for the two loop steps; both threads remain separate." :after #("discuss" "clear-strip-test") :carry #("rosa-strip-thread") :group "choice" :pattern "lend the spare strip to ?thing" :reveal #(#("rosa-strip-thread" wait-place)))
 (Beat "wind-blue" "wind-blue" nia.id
 "Nia loosely wraps the actual blue length once around the borrowed strip, as in the fit test. Bina watches the gold length stay on the table. Nia leaves blue around the strip for the group to inspect before moving it. The blue peg is ready nearby, but the blue loop has not yet been slid onto it."
 "Blue is around the borrowed strip; gold remains on the table." :after #("lend-strip") :pattern "wind the blue loop with ?thing" :reveal #(#(blue "rosa-strip-thread")))
 (Beat "slide-blue" "slide-blue" nia.id
 "Nia slides the blue loop from the smooth strip and places it on the separate blue peg. Meg checks that the loop came away without pulling the gold thread, which remains on the table. The strip is now clear for the gold length. Nia leaves the blue loop on its peg while she prepares the second."
 "The blue loop is on its peg and the strip is clear for gold." :after #("wind-blue") :pattern "slide the blue loop with ?thing" :reveal #(#(blue blue-peg) #(blue-loop blue-peg)))
 (Beat "wind-gold" "wind-gold" nia.id
 "Nia loosely wraps the actual gold length once around Rosa's strip. Bina watches the blue loop remain on its separate peg. Meg checks that the gold loop sits clear of the strip edge and does not need to be pulled tight. Nia leaves it in place for inspection before sliding it off."
 "Gold is around the borrowed strip; the blue loop remains on its peg." :after #("slide-blue") :pattern "wind the gold loop with ?thing" :reveal #(#(gold "rosa-strip-thread")))
 (Beat "slide-gold" "slide-gold" nia.id
 "Nia slides the gold loop off the strip and places it on the separate gold peg. Bina confirms the blue loop stayed on its own peg. Both actual lengths are now loose loops, each on its own peg. The borrowed strip remains at the thread place for the final end check and return; the visitor does not yet have it back."
 "Both thread loops are on separate pegs; the strip return remains." :after #("wind-gold") :pattern "slide the gold loop with ?thing" :reveal #(#(gold gold-peg) #(gold-loop gold-peg)))
 (Beat "finish-loop" "finish-loop" meg.id
 "Nia points to each actual loop and lifts its free end while Bina watches the other stay on its own peg. Meg confirms both loops came off the strip without being pulled tight. She gives Rosa's original strip back to you and puts a LOOPS, STRIP RETURNED note beside the pegs. The blue and gold loops remain separate for the later lesson; sewing has not started."
 "Both loops are checked on their pegs and Rosa's strip has been returned." :after #("slide-gold") :group "ending" :pattern "finish the loop checks with ?thing" :reveal #(#("rosa-strip-thread" "pack") #(loop-note table))))))
 (defn take [self item]
  (when (and (= item "rosa-strip-thread") (in "test-strip" self.story) (not (in "clear-strip-test" self.story))) (raise (RuleError "Meg is using the strip for the fit test until the blue loop is removed.")))
  (when (and (= item "rosa-strip-thread") (in "lend-strip" self.story) (not (in "finish-loop" self.story))) (raise (RuleError "Meg is using the lent strip until both loops are checked.")))
  (.take (super) item))
 (defn beat-blocker [self beat]
  (or (.beat-blocker (super) beat)
      (when (and (in "test-strip" self.story) (not (in "clear-strip-test" self.story)) (!= beat.id "clear-strip-test")) "Meg must slide the test loop off and return the strip before the next step.")
      (when (and (= beat.id "test-strip") (or (in "choose-pegs" self.story) (in "choose-packets" self.story) (in "lend-strip" self.story))) "The thread method is already chosen; test the strip first."))))
(setv story-type ThreadTurns entry-room road.id anchor-facts #("eastgate-needle-room-thread-drawers" "eastgate-needle-room-thread-drawers-location-marker" "eastgate-needle-room" "east-avenue" "meg-gray" "nia-gray" "bina-gray"))
(setv common #("ask meg about the threads" "ask nia about the ends" "ask meg about the drawers" "bring the two threads with meg" "check the blue end with nia" "check the gold end with bina" "try the blue peg with meg" "try the paper fold with nia" "compare the thread methods with bina" "discuss the two methods with nia"))
(setv walkthroughs {"finish-pegs" (+ common #("choose the separate pegs with nia" "place the blue end with nia" "place the gold end with nia" "finish the peg checks with bina")) "finish-packets" (+ common #("choose the paper folds with nia" "fold the blue thread with nia" "fold the gold thread with nia" "finish the paper checks with bina"))})
(setv optional-walkthroughs {"finish-pegs" (+ common #("ask meg about the marker" "ask bina about the first checks" "choose the separate pegs with nia" "place the blue end with nia" "place the gold end with nia" "finish the peg checks with bina"))})
(when (and (= __name__ "__main__") (in "--play" sys.argv)) (play-connected story-type))
