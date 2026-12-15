"Lia times a test of a wet paper mark."
(import sys)
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item play-connected])
(setv village (Village) watch (village.fact "lia-kent-watch") lia (village.fact "lia-kent")
      mel (village.fact "mel-kent") bina (village.fact "bina-gray") home (village.one lia.id "home")
      street (village.one home.id "street") table "watch-test-table" wet "watch-wet-paper" dry "watch-dry-paper" card "watch-test-card")
(assert (= (watch.one "owner") lia.id))
(assert (= (get watch.fields "use") "time"))
(assert (watch.allowed? "lend" lia.id))
(assert (not (watch.allowed? "take" mel.id)))
(assert (in lia.id (mel.targets "parent")))
(assert (in bina.id (lia.targets "neighbor")))
(setv entry-room street.id anchor-facts #("lia-kent-watch" "lia-kent" "mel-kent" "bina-gray" "eastgate-25-milk-row" "milk-row"))
(defn outcome [w]
 (cond (in "wait-finished" w.story) "The same wet mark became smaller after one minute; Mel's card records a before and after look."
       (in "compare-finished" w.story) "Mel compared wet and dry paper at the same time. The card does not claim how long the wet mark takes to dry."
       True "The group has not finished its chosen paper test."))
(defn check-answer [w] (if (in "first-look" w.story) "The wet paper had a dark mark at the first look; the dry paper had no wet mark." "The two pieces have not yet been checked."))
(setv story-type
 (connected-story "A Minute for the Mark" street.id
  "On Milk Row, Mel has a wet mark on one piece of paper and a dry piece beside it. Bina wants to see what changes with time; Mel wants to compare the two pieces now. Lia offers to use her watch for a one-minute wait. The group can do one full test before the paper must be cleared from the table."
  "Look first, choose a time test or a side-by-side comparison, and write only what the chosen test shows."
  {"wait-finished" #("one-minute" "The same wet mark was checked before and after a minute.") "compare-finished" #("two-pieces" "The wet and dry pieces were compared at the same time.")}
  #((Beat "heard" "ask-mark" mel.id
      "Mel points to the dark wet mark. ‘It looks bigger than the dry paper's mark, which is no mark at all.’ Bina asks what happens if they wait. Lia says her watch can time one minute, but the group could instead compare the two pieces now. She will keep her watch unless someone asks to borrow it."
      "Mel found a dark wet mark and Lia offered to time a wait." :pattern "ask ?thing about the mark")
    (Beat "first-look" "look-first" wet
      "Mel puts the wet and dry pieces side by side. The wet one has a dark patch; the dry one has none. Bina draws the edge of the wet patch on a separate card, not on the wet paper. ‘That is how it looks now,’ she says. Lia asks them not to call it a later result yet."
      "The first look showed a dark wet patch beside unmarked dry paper." :after #("heard") :pattern "study the mark on ?thing")
    (Beat "ask-owner-detail" "ask-owner-detail" lia.id
      "Lia says the watch belongs to her. She can lend it to Mel for the minute test, then asks for it back. Mel agrees not to take it without asking. If they compare the papers now, Lia will keep it. The watch can measure the wait; it does not decide what the paper will look like."
      "Lia owns the watch and offers a loan for one test." :after #("first-look") :pattern "ask ?thing about the watch")
    (Beat "ask-first-detail" "ask-first-detail" mel.id
      "Mel points to the dark edge on the wet paper and the blank place on the dry piece. Bina asks if that says what the wet paper looked like earlier. “No,” Mel says. “It tells us what we see now.” She leaves the papers in place so a later look can be compared with the same starting view."
      "The first look describes the papers now, not an earlier time." :after #("first-look") :pattern "ask ?thing about the first look")
    (Beat "ask-outline-detail" "ask-outline-detail" bina.id
      "Bina drew the first edge on a separate card instead of drawing through the water. Mel asks if the outline is the wet mark itself. “No, it is a record of where I saw the edge,” Bina says. They can compare it with the paper later, knowing a drawn line is only as good as their first look."
      "The card records the first edge separately from the wet paper." :after #("first-look") :pattern "ask ?thing about the outline")
    (Beat "ask-minute-detail" "ask-minute-detail" lia.id
      "Lia shows the watch and points to the hand they will follow. A minute begins when they agree to start and ends when the hand reaches the same place again. Mel asks if Lia will check with her. Lia agrees, so Mel can say when the wait is complete without guessing from how long it feels."
      "Lia can check a one-minute wait with Mel." :after #("first-look") :pattern "ask ?thing about one minute")
    (Beat "ask-same-detail" "ask-same-detail" bina.id
      "Bina says a before-and-after test should use the same wet paper in the same place. If the group replaces it with the dry piece, they would be comparing two things instead. Mel puts a small paper mark beside the wet sheet so they can find it again without drawing on the damp patch."
      "A timed test will return to the same wet sheet." :after #("first-look") :pattern "ask ?thing about the same paper")
    (Beat "ask-two-detail" "ask-two-detail" mel.id
      "Mel likes the two-piece comparison because she can point to a wet mark and a dry surface at once. Bina asks whether that tells her how the wet mark will look later. “No,” Mel says. “We would need another look.” She wants the card to say “now” if they choose that test."
      "A same-time comparison does not show a later change." :after #("first-look") :pattern "ask ?thing about the two papers")
    (Beat "ask-clear-detail" "ask-clear-detail" bina.id
      "Bina moves the papers away from the table edge. Mel can see both without leaning into the public path on Milk Row. Lia puts her watch down only after the group chooses a loan. The card stays dry, so the first outline will not change with the wet paper."
      "The table and dry card are clear of the public path." :after #("first-look") :pattern "ask ?thing about the table")
    (Beat "ask-touch-detail" "ask-touch-detail" mel.id
      "Mel wants to see whether the dark area is wet, but does not rub it. Bina says a finger could move the water and change the edge. They agree to look at the patch and use the separate outline. If they need to touch it for another question, they should make a new test rather than claim this one stayed unchanged."
      "The group will not rub the wet mark during the chosen test." :after #("first-look") :pattern "ask ?thing about touching the mark")
    (Beat "ask-water-detail" "ask-water-detail" bina.id
      "Bina says one drop fell from a clean cup onto the paper before the group began. The dry piece did not receive a drop. Mel asks if that means both pieces will always behave differently. Bina says they have only these two pieces and this look; they should not claim a result for every kind of paper."
      "One piece received a drop; the group will not claim every paper behaves the same." :after #("first-look") :pattern "ask ?thing where the water came from")
    (Beat "ask-clock-detail" "ask-clock-detail" lia.id
      "Lia asks Mel to wait as long as a minute without looking at the watch. Mel stops early and laughs when Lia shows the hand has not returned to its start. They have not begun the real test yet. Lia says the watch gives them an agreed end instead of relying on how long the wait feels."
      "The watch gives the wait an agreed end." :after #("first-look") :pattern "ask ?thing why use a watch")
    (Beat "ask-repeat-detail" "ask-repeat-detail" mel.id
      "Mel asks whether choosing the two-paper look means she cannot time a mark another day. Lia says another test can begin with a fresh drop and a new first look. The current wet mark will continue to change, so it cannot become the untouched first view again. Bina adds the date to the card."
      "A later timed test needs a fresh start and its own record." :after #("first-look") :pattern "ask ?thing about another test")
    (Beat "ask-wait-detail" "ask-wait-detail" bina.id
      "Bina points to the two questions on the card. Waiting gives a second view of the same mark, but the first wet state is gone afterward. Comparing now keeps the two pieces together for that look, but does not show a time change. Mel can choose which answer matters today."
      "The two tests answer different questions and use the available time differently." :after #("first-look") :pattern "ask ?thing what waiting costs")
    (Beat "ask-result-detail" "ask-result-detail" lia.id
      "Lia asks Mel to say exactly what each possible card would mean. “Same paper before and after one minute,” Mel says for the wait. “Wet and dry paper at the same time,” she says for the other test. Bina leaves both labels on scrap and will copy only the one they actually perform."
      "The card will name the actual test rather than both possible tests." :after #("first-look") :pattern "ask ?thing what the card should say")
    (Beat "ask-return-detail" "ask-return-detail" mel.id
      "Mel agrees to hand Lia the watch directly after a timed test. If she chooses the paper comparison, Lia keeps it throughout. Bina asks whether the card should say the watch belongs to Mel. Mel says no; a short loan does not change its owner. Lia thanks her for checking."
      "A timed loan ends with the watch returned directly to Lia." :after #("first-look") :pattern "ask ?thing about returning the watch")
    (Beat "ask-change-detail" "ask-change-detail" bina.id
      "Bina compares her drawn outline to the edge she sees now, before the minute has started. The marks are close, but she does not call the test finished. Mel asks if the patch may change while they talk. “Yes,” Bina says. “We will make a fresh first outline immediately before a timed wait.” She leaves space for that on the card."
      "A timed wait needs a fresh first look immediately before it starts." :after #("first-look") :pattern "ask ?thing about the dark edge")
    (Beat "choice" "ask-choice" lia.id
      "Lia offers two tests. Waiting one minute will show a second look at the same patch, but the group will not keep an untouched wet piece for comparison. Looking at wet and dry paper now will show a difference at one time, but cannot say what changes after a minute. Mel chooses which question the card should answer."
      "The group can follow one patch over time or compare two pieces now." :after #("first-look") :pattern "ask ?thing about the two tests")
    (Beat "wait-choice" "choose-wait" mel.id
      "Mel chooses a one-minute wait. Lia agrees to lend her watch for this test and places it on the table where Mel can see. Bina keeps the wet paper in the same place. Bina draws a fresh outline of the mark just before the wait. Mel writes the start time on the card and asks Lia to check the watch with her."
      "Lia lent her watch for a one-minute test of the same patch." :after #("choice") :group "test" :reveal #(#(watch.id table)) :pattern "choose one minute with ?thing")
    (Beat "wait-time" "watch-minute" lia.id
      "Mel watches the hand move while Lia checks the start mark. When one minute has passed, Mel says stop. Bina looks at the same paper without shifting it: the dark patch is smaller. They compare it with the outline on the card. Lia says the result describes this paper and this wait, not every wet surface."
      "After one minute the same dark patch was smaller." :after #("wait-choice") :pattern "watch one minute with ?thing")
    (Beat "wait-finished" "record-wait" mel.id
      "Mel writes ‘same paper: smaller after one minute’ next to the first outline. She returns the watch directly to Lia. Bina keeps the card so they can show both looks; the paper has changed and cannot serve as the untouched first look anymore. They leave the table clear."
      "The timed before-and-after test is recorded and Lia's watch returned." :after #("wait-time") :reveal #(#(watch.id lia.id) #(card bina.id) #(wet bina.id)) :pattern "record the minute with ?thing")
    (Beat "compare-choice" "choose-compare" mel.id
      "Mel chooses to compare the pieces now. Lia keeps her watch, and Bina leaves both papers side by side. They agree not to wait and call the result a time test. Mel points to the dark patch on one piece and the unmarked dry piece beside it."
      "Mel chose a same-time comparison; Lia keeps her watch." :after #("choice") :group "test" :pattern "choose the two pieces with ?thing")
    (Beat "compare-test" "compare-paper" bina.id
      "Bina checks both pieces from the same side of the table. The wet piece is dark where the water landed; the dry piece is not. Mel draws two small boxes on the card and marks only one. Lia asks what the drawing says about one minute later. ‘Nothing yet,’ Mel answers."
      "The wet and dry pieces differ now; the test says nothing about a later time." :after #("compare-choice") :pattern "compare the papers with ?thing")
    (Beat "compare-finished" "record-compare" mel.id
      "Mel labels the two boxes ‘wet now’ and ‘dry now’. Bina keeps the card and clears the papers. Lia keeps her watch. They have a useful same-time comparison, but no timed result; if they want to know what changes over a minute, they must make a new test."
      "The same-time comparison is recorded without a claim about later drying." :after #("compare-test") :reveal #(#(card bina.id) #(wet bina.id) #(dry mel.id)) :pattern "record the two pieces with ?thing"))
  :rooms [street.id] :cast {lia.id street.id mel.id street.id bina.id street.id}
  :props {watch.id lia.id table street.id wet table dry table card table}
  :local {table (Entity "feature" "the paper test table" #("table") "A clear table for two pieces of paper.") wet (Entity "item" "the wet paper" #("wet paper") "A sheet with a dark wet mark.") dry (Entity "item" "the dry paper" #("dry paper") "A dry sheet without a wet mark.") card (Entity "item" "the paper test card" #("card") "A card for the first look and result.")}
  :fixtures [watch.id table wet dry card] :open-holders {table "on"} :aliases {lia.id #("lia") mel.id #("mel") bina.id #("bina") watch.id #("watch")}
  :answers {"what did the paper test show" outcome "what did the first look show" check-answer "where is the watch" (fn [w] (at-item w watch.id)) "where is the test card" (fn [w] (at-item w card))} :village village))
(setv walkthroughs {"wait-finished" #("ask mel about the mark" "study the mark on wet paper" "ask lia about the two tests" "choose one minute with mel" "watch one minute with lia" "record the minute with mel")
 "compare-finished" #("ask mel about the mark" "study the mark on wet paper" "ask lia about the two tests" "choose the two pieces with mel" "compare the papers with bina" "record the two pieces with mel")})
(setv optional-walkthroughs {"wait-finished" #("ask mel about the mark" "study the mark on wet paper" "ask lia about the watch" "ask mel about the first look" "ask bina about the outline" "ask lia about one minute" "ask bina about the same paper" "ask mel about the two papers" "ask bina about the table" "ask mel about touching the mark" "ask bina where the water came from" "ask lia why use a watch" "ask mel about another test" "ask bina what waiting costs" "ask lia what the card should say" "ask mel about returning the watch" "ask bina about the dark edge" "ask lia about the two tests" "choose one minute with mel" "watch one minute with lia" "record the minute with mel")})
(when (and (= __name__ "__main__") (in "--play" sys.argv)) (play-connected story-type))
