"The Hole in Ned's Bag"
(import sys)
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story play-connected])
(setv village (Village) room (village.fact "eastgate-needle-room") meg (village.one room.id "stewards") window (village.fact "eastgate-needle-room-cloth-window") drawers (village.fact "eastgate-needle-room-thread-drawers") marker (village.fact "eastgate-needle-room-thread-drawers-location-marker") street (village.one room.id "street") ned (village.fact "ned-lloyd") bag "ned-seam-bag" counter "ned-test-counter" tray "ned-test-tray" seam "ned-open-seam" stitches "ned-new-stitches" pocket "ned-removable-pocket")
(assert (= "staff" (get room.fields "access")))
(assert (= room.id (drawers.one "building") (window.one "building")))
(assert (= drawers.id (get (village.initial-placement marker.id) 0)))
(assert (room.allowed? "manage" meg.id))
(assert (marker.allowed? "shift" meg.id))
(defn result-answer [w] (cond (in "finish-stitch" w.story) "Meg stitched the open seam; the test counter stayed in Ned's bag without a pocket." (in "finish-pocket" w.story) "Meg made a removable inside pocket; the test counter stayed in it while the original seam remained open." True "Meg and Ned have not chosen a way to keep the counter in the bag."))
(defn test-answer [w] (if (in "test-opening" w.story) "The test counter slipped through the open seam into the tray; the group recovered it." "The open seam has not yet been tested with the counter."))
(defn access-answer [w] "Eastgate Needle Room is for staff; Meg handles its thread drawers and does the chosen work inside.")
(setv story-type
 (connected-story "The Hole in Ned's Bag" street.id
 "Outside the staff Eastgate Needle Room, Ned has a cloth bag with a loose seam. A small counter may slip through it. Meg can stitch the seam closed or make a removable inside pocket for the counter, and Ned wants to test the same counter after the work."
 "Find where the counter escapes and choose how Meg will keep it in the bag."
 {"finish-stitch" #("finish-stitch" "The seam is stitched and the counter stays in the bag.") "finish-pocket" #("finish-pocket" "The removable pocket holds the counter while the seam stays open.")}
 #((Beat "ask-meg" "ask-meg" meg.id
    "Meg comes outside the staff Needle Room to meet Ned. ‘I can inspect the bag here, then take an agreed job inside,’ she says. The room and Thread Drawers are for staff; Meg manages them and keeps the drawer marker there. Ned puts his cloth bag and a small test counter on a tray. He asks her to show where the counter goes before changing the bag."
    "Meg offered an outside inspection and will do the chosen work in the staff room." :pattern "ask ?thing about the needle room" :reveal #(#(bag street.id) #(counter street.id) #(tray street.id)))
   (Beat "ask-ned" "ask-ned" ned.id
    "Ned shows Meg a small opening along the bag's lower seam. ‘My counter might slip out here,’ he says. Meg offers to put the bag over the tray so they can try the counter without losing it. Ned wants to know whether she can close the seam or keep the counter in a separate pocket. He has not yet agreed to a change."
    "Ned identified a loose seam and asked to compare a repair with a separate pocket." :pattern "ask ?thing about the bag" :after #("ask-meg") :reveal #(#(seam bag)))
   (Beat "check-space" "check-space" meg.id
    "Meg places the tray on a low table beside East Avenue and leaves the walking path clear. Ned can reach the empty bag from his chair. She holds the bag over the tray with the loose seam above it; if the counter drops, it will land where they can recover it. The test uses only the one counter Ned offered."
    "Meg set a tray under the loose seam and kept the path clear." :pattern "check the test place with ?thing" :after #("ask-ned"))
   (Beat "test-opening" "test-opening" ned.id
    "Ned puts the test counter into the empty bag. Meg tips the bag gently above the tray. The counter slips through the loose seam and lands on the tray. Ned points to the opening it passed through; Meg leaves the same counter on the tray. They have shown a problem with this counter and opening, not tested every possible object."
    "The offered counter fell through the loose seam into the tray and was recovered." :pattern "test the seam with ?thing" :after #("check-space") :reveal #(#(counter tray)))
   (Beat "try-stitch" "try-stitch" meg.id
    "Meg pinches the two sides of the loose seam together while Ned holds the bag above the tray. She places the same counter inside and tips the empty bag gently. It stays inside while she holds the opening closed. Meg lets go and takes the counter back. The hand-held test suggests a seam repair, but the seam has not been stitched yet."
    "Holding the seam closed kept the counter inside during the trial." :pattern "try closing the seam with ?thing" :after #("test-opening") :reveal #(#(counter street.id)))
   (Beat "try-pocket" "try-pocket" ned.id
    "Meg sets a loose cloth pocket inside the bag without attaching or changing the seam. Ned puts the same counter in the pocket while Meg holds the bag over the tray. The counter stays in the pocket when they tip the bag gently, even though the seam is still open. Meg removes the trial pocket and returns the counter to Ned."
    "A loose inside pocket held the counter while the seam remained open." :pattern "try the inside pocket with ?thing" :after #("try-stitch"))
   (Beat "compare" "compare" ned.id
    "Ned says a stitched seam would close the opening in the bag itself. A removable pocket would hold the counter separately but leave that opening. Meg agrees: other small things placed loose in the bag could still escape in the pocket plan. Both trials used the same counter and a gentle tip, so neither proves what every load will do."
    "Ned compared closing the seam with using a separate pocket over an unchanged opening." :pattern "compare the two fixes with ?thing" :after #("try-pocket"))
   (Beat "ask-work" "ask-work" meg.id
    "Meg can stitch the loose seam or make a removable inside pocket. She will take the bag into the staff room, do the chosen work, and bring it back outside. Ned asks to use the same counter and tray for a final test. Meg agrees; the unchosen job is not included and the counter will not be left inside while she works."
    "Meg will do one job inside and return the bag for the same counter test." :pattern "ask ?thing about the work" :after #("compare"))
   (Beat "agree-test" "agree-test" ned.id
    "Ned takes the counter from the tray and asks Meg to tell him which part she changed before the final test. Meg agrees. They will put the same counter into the bag or the pocket, tip gently over the same tray, and look where it ends up. Ned will decide whether the result meets his need."
    "Ned and Meg agreed to repeat the counter-and-tray test after the chosen work." :pattern "agree the final test with ?thing" :after #("ask-work") :reveal #(#(counter ned.id)))
   (Beat "choose-stitch" "choose-stitch" meg.id
    "You choose the seam repair. Ned gives Meg his bag but keeps the test counter. Meg takes the bag into the staff Needle Room, closes the loose opening with stitches, and returns outside. No separate pocket is made. Ned sets the tray below the bag for the agreed repeat test."
    "Meg stitched the loose seam inside and returned the bag for testing." :pattern "choose the seam repair with ?thing" :after #("agree-test") :group "plan" :reveal #(#(bag street.id) #(seam stitches) #(stitches bag)))
   (Beat "finish-stitch" "finish-stitch" ned.id
    "Ned puts the same counter loose inside the bag. Meg tips it gently above the tray. This time the counter stays in the bag and the tray remains empty. Ned checks the stitched seam with Meg and keeps the bag. The opening has been closed; there is no removable inside pocket in this plan."
    "The same counter stayed in the bag after the seam was stitched." :pattern "finish the seam test with ?thing" :after #("choose-stitch") :group "ending" :reveal #(#(bag ned.id) #(counter bag)))
   (Beat "choose-pocket" "choose-pocket" meg.id
    "You choose the removable pocket. Ned gives Meg his bag but keeps the test counter. Meg takes the bag into the staff Needle Room, makes a loose pocket for the counter, and returns outside. She does not stitch the original seam. Ned sets the tray below the bag for the agreed repeat test."
    "Meg made a removable pocket and left the original seam open." :pattern "choose the pocket with ?thing" :after #("agree-test") :group "plan" :reveal #(#(pocket bag)))
   (Beat "finish-pocket" "finish-pocket" ned.id
    "Ned puts the same counter inside the removable pocket. Meg tips the bag gently above the tray. The counter stays in the pocket and the tray remains empty. Ned checks that the original seam is still open and keeps the bag and pocket. A small object placed loose outside the pocket could still pass through that opening."
    "The same counter stayed in the removable pocket while the seam remained open." :pattern "finish the pocket test with ?thing" :after #("choose-pocket") :group "ending" :reveal #(#(bag ned.id) #(counter pocket)))
   (Beat "ask-path" "ask-path" meg.id
    "Meg checks the table from the walking path and moves its edge back so people can pass on East Avenue. Ned can still reach the bag and tray from his chair. Meg asks that the counter stay above the tray during a test, so a dropped piece cannot roll into the path. The group agrees to leave the staff doorway clear too."
    "Meg kept the test table reachable and the walking path and staff doorway clear." :pattern "ask ?thing about the path" :after #("check-space"))
   (Beat "ask-counter" "ask-counter" ned.id
    "Ned shows the small counter he offered for the test. It fits in his hand and is small enough to pass through the loose seam. Meg asks if he wants to use another object as well. Ned says this one is enough for their first comparison; they can arrange another test later if he needs to carry something different."
    "Ned offered one small counter for both the first and final tests." :pattern "ask ?thing about the counter" :after #("check-space"))
   (Beat "ask-tray" "ask-tray" meg.id
    "Meg points to the tray below the opening. It catches the counter if the seam lets it through, so Ned does not need to search for it on the ground. The tray is a test aid, not a repair. After the counter falls, they can take that same piece back and compare another method under the same gentle tip."
    "Meg used the tray to recover the same counter after it fell." :pattern "ask ?thing about the tray" :after #("test-opening"))
   (Beat "ask-opening" "ask-opening" ned.id
    "Ned points to the opening where the counter came through. Meg turns the bag so he can see both edges of the loose seam. They do not pull it wider; the test already showed this counter can pass. Ned asks whether closing this place would make every part of the bag perfect. Meg says they have only checked this opening."
    "Ned identified the tested opening without claiming the entire bag was checked." :pattern "ask ?thing about the opening" :after #("test-opening"))
   (Beat "ask-hold" "ask-hold" meg.id
    "Meg repeats the hand-held seam trial while Ned watches the tray. When she holds the edges together, the counter stays inside. She lets go and explains that her fingers are only a temporary stand-in for stitches. The bag is not repaired until she actually closes the seam; she takes the counter back before they continue."
    "Meg distinguished holding the seam temporarily from a finished repair." :pattern "ask ?thing about holding the seam" :after #("try-stitch"))
   (Beat "ask-pocket" "ask-pocket" ned.id
    "Ned lifts the loose trial pocket from the bag and feels that the counter is inside it. Meg points to the original seam, which is still open. He asks whether a pocket would protect a second counter placed loose beside it. Meg says the pocket holds only what goes into it; the other object could still reach the opening."
    "Ned saw that the pocket holds its contents but does not close the seam." :pattern "ask ?thing about the loose pocket" :after #("try-pocket"))
   (Beat "ask-same" "ask-same" meg.id
    "Meg places the offered counter beside the tray and asks Ned to identify it for the final check. He recognizes the same piece that fell through the seam. They will use it again, tip the bag gently above the tray, and look in the bag or pocket as well as the tray. An empty tray alone would not prove the counter is where they expect."
    "Meg and Ned planned to find the same counter after the repeat test." :pattern "ask ?thing about using the same counter" :after #("compare"))
   (Beat "ask-other" "ask-other" ned.id
    "You ask what happens to another small object placed loose in the bag. Ned points to the still-open seam in the pocket plan. Meg agrees that the pocket does not close it; a loose object could escape. A seam repair addresses that opening, but they have not tested every other part of the bag or every kind of object."
    "Ned distinguished the protection of the pocket from closing the opening." :pattern "ask ?thing about another small object" :after #("compare"))
   (Beat "ask-door" "ask-door" meg.id
    "Meg points to the staff Needle Room door. She can inspect the bag outside and carry out the agreed work inside; Ned and the visitor do not need to enter. She will return to the same table with the bag. Ned keeps the counter during the work, so it cannot be mistaken for a piece of thread or a tool inside."
    "Meg will do the work in the staff room while Ned keeps the counter." :pattern "ask ?thing about the door" :after #("ask-work"))
   (Beat "ask-finish" "ask-finish" ned.id
    "Ned says he wants to see the changed seam or the removable pocket before the repeat test. Meg agrees to name the chosen change and show it to him. Then Ned will place the counter himself and Meg will tip the bag above the tray. Ned can say the result does not meet his need and ask to discuss another change."
    "Ned will inspect the chosen change and place the counter for the final test." :pattern "ask ?thing about checking the work" :after #("agree-test"))
   (Beat "ask-choice" "ask-choice" ned.id
    "Ned names the two results: stitches close the seam, or a removable pocket keeps the counter separate while the seam stays open. Meg can make one today and return the bag for the same test. Ned says he wants to try either and asks the visitor to choose which job to do first."
    "Ned accepted either job and retained the final counter test." :pattern "ask ?thing which fix to choose" :after #("agree-test"))
   (Beat "ask-drawers" "ask-drawers" meg.id
    "You ask to take thread from the drawers. Meg says the Needle Room and its Thread Drawers are for staff. She manages the room and may shift the drawer marker, but has not offered the thread to the visitor. She will choose the thread needed for the agreed work herself and keep the marker in the room."
    "Meg retained the staff thread drawers and will do the chosen work herself." :pattern "ask ?thing about the thread drawers" :after #("ask-meg")))
 :rooms [street.id room.id drawers.id window.id] :cast {meg.id street.id ned.id street.id}
 :props {marker.id None bag None counter None tray None seam None stitches None pocket None}
 :local {bag (Entity "feature" "Ned's cloth bag" #("bag") "A cloth bag with a loose lower seam.") counter (Entity "feature" "the test counter" #("counter") "The same small counter used before and after the work.") tray (Entity "feature" "the test tray" #("tray") "A tray for catching the counter during a gentle tip.") seam (Entity "feature" "the original loose seam" #("seam") "An opening through which the counter can slip.") stitches (Entity "feature" "the seam stitches" #("stitches") "Meg's stitches closing the loose seam.") pocket (Entity "feature" "the removable inside pocket" #("pocket") "A separate pocket for holding the counter inside the bag.")}
 :fixtures [marker.id bag counter tray seam stitches pocket] :closed [room.id drawers.id window.id] :open-holders {bag "in" tray "on" pocket "in" stitches "on"} :aliases {meg.id #("meg") ned.id #("ned")}
 :answers {"how was the counter kept in the bag" result-answer "what happened in the first test" test-answer "who can use the needle room" access-answer} :village village))
(setv entry-room street.id anchor-facts #("eastgate-needle-room" "eastgate-needle-room-thread-drawers" "eastgate-needle-room-thread-drawers-location-marker" "eastgate-needle-room-cloth-window" "meg-gray" "ned-lloyd" "east-avenue")
 walkthroughs {"finish-stitch" #("ask meg about the needle room" "ask ned about the bag" "check the test place with meg" "test the seam with ned" "try closing the seam with meg" "try the inside pocket with ned" "compare the two fixes with ned" "ask meg about the work" "agree the final test with ned" "choose the seam repair with meg" "finish the seam test with ned") "finish-pocket" #("ask meg about the needle room" "ask ned about the bag" "check the test place with meg" "test the seam with ned" "try closing the seam with meg" "try the inside pocket with ned" "compare the two fixes with ned" "ask meg about the work" "agree the final test with ned" "choose the pocket with meg" "finish the pocket test with ned")})
(setv optional-walkthroughs {"finish-stitch" #("ask meg about the needle room" "ask meg about the thread drawers" "ask ned about the bag" "check the test place with meg" "ask meg about the path" "ask ned about the counter" "test the seam with ned" "ask meg about the tray" "ask ned about the opening" "try closing the seam with meg" "ask meg about holding the seam" "try the inside pocket with ned" "ask ned about the loose pocket" "compare the two fixes with ned" "ask meg about using the same counter" "ask ned about another small object" "ask meg about the work" "ask meg about the door" "agree the final test with ned" "ask ned about checking the work" "ask ned which fix to choose" "choose the seam repair with meg" "finish the seam test with ned")})
(when (and (= __name__ "__main__") (in "--play" sys.argv)) (play-connected story-type))
