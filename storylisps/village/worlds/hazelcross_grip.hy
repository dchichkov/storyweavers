"Inez tests two ways to open a bag at the fitting shop."
(import sys)
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.adventures.network [ItemView])
(import storylisps.rules [RuleError])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item play-connected])
(import storylisps.village.worlds.hazelcross-price-holder-scope [strip repaired-detail])
(setv village (Village) shop (village.fact "clock-lane-fitting-shop") stand (village.fact "clock-lane-fitting-shop-grip-stand")
      marker (village.fact "clock-lane-fitting-shop-grip-stand-location-marker") rosa (village.fact "rosa-dale")
      inez (village.fact "inez-vega") huw (village.fact "huw-lang") street (village.one shop.id "street")
      bag "grip-test-bag" loop "grip-cloth-loop" tab "grip-wide-tab" card "grip-fit-card")
(assert (= (get shop.fields "access") "public"))
(assert (= (get stand.fields "access") "public"))
(assert (= (stand.one "building") shop.id))
(assert (shop.allowed? "manage" rosa.id))
(assert (= (marker.one "owner") shop.id))
(assert (marker.allowed? "shift" rosa.id))
(assert (in inez.id (rosa.targets "neighbor")))
(assert (in inez.id (huw.targets "neighbor")))
(setv entry-room street.id anchor-facts #("clock-lane-fitting-shop-grip-stand" "clock-lane-fitting-shop-grip-stand-location-marker" "clock-lane-fitting-shop" "rosa-dale" "inez-vega" "huw-lang" "clock-lane"))
(defn outcome [w]
 (cond (in "loop-finished" w.story) "Inez opens the bag with a cloth loop. The loop hangs below the bag edge."
       (in "tab-finished" w.story) "Inez opens the bag with a broad tab. The tab lies flat against the bag when released."
       True "Inez has not yet chosen and tested a new pull."))
(defn first-test [w] (if (in "tried-old" w.story) "Inez could not easily find the small pull in her gloves." "The old pull has not yet been tested."))
(setv story-type
 (connected-story "A Pull Inez Can Find" street.id
  "Inez has a bag with a small pull that is hard to find in gloves. Rosa invites her to the public Grip Stand at Clock Lane Fitting Shop. Huw offers a soft loop or a wide flat tab. Inez wants to try before choosing; Rosa will keep the shop's marker in place."
  "Try the existing pull, choose one new shape, and check that Inez can open the bag herself."
  {"loop-finished" #("soft-loop" "Inez opens the bag with a cloth loop.") "tab-finished" #("wide-tab" "Inez opens the bag with a wide tab.")}
  #((Beat "heard" "ask-bag" inez.id
      "Inez holds up the bag. ‘The little pull slips between my gloves. I want to open it myself when my hands are cold.’ Rosa invites the group to the public Grip Stand, where there is space to try. Huw offers two pieces of soft cloth, but asks Inez to test the old pull before they choose a new one."
      "Inez wants a pull she can find with gloves." :pattern "ask ?thing about the bag")
    (Beat "enter" "accept-invite" rosa.id
      "Rosa leads everyone into the public fitting shop and to the Grip Stand. Its location marker belongs to the shop, and Rosa may shift it. She leaves it where it is; the test bag goes on a separate table. Huw sets out a cloth loop and a wide tab for Inez to feel."
      "The group reached the public stand and left its marker in place." :after #("heard") :reveal #(#(rosa.id stand.id) #(inez.id stand.id) #(huw.id stand.id) #(bag stand.id) #(loop stand.id) #(tab stand.id) #(card stand.id)) :pattern "accept the invitation from ?thing")
    (Beat "tried-old" "try-old" inez.id
      "Inez puts on her gloves and tries the small pull. She catches it once, then loses it when she changes her grip. Huw asks if she wants him to open the bag. ‘Not yet,’ she says. ‘I want to find what I can use.’ Rosa keeps the bag steady while Inez lets go and tries again."
      "Inez found the old pull hard to hold through gloves." :after #("enter") :pattern "try the old pull with ?thing")
    (Beat "ask-marker-detail" "ask-marker-detail" rosa.id
      "Rosa points to the location marker at the Grip Stand. It belongs to the fitting shop and she may shift it, but the bag test does not need it moved. Inez can work on the separate table while other visitors can still find the stand. Huw agrees not to use the marker as a weight for the cloth."
      "Rosa kept the shop marker in place." :after #("tried-old") :pattern "ask ?thing about the marker")
    (Beat "ask-old-detail" "ask-old-detail" inez.id
      "Inez shows where the little pull slips between her gloves. Without gloves she can catch it, but that is not the task she needs to do outside. Huw asks whether she wants him to hold the bag. “Please hold it still for the test, not open it for me,” she says. He agrees to wait for her signal."
      "Inez wants to open the bag herself while Huw holds it steady." :after #("tried-old") :pattern "ask ?thing about the small pull")
    (Beat "ask-gloves-detail" "ask-gloves-detail" inez.id
      "Inez keeps her gloves on for the next test. A pull that works only after she removes them would not answer today’s question. Rosa asks if the gloves fit comfortably. Inez says yes; the trouble is finding the small pull. The group will change the test pull, not demand that she change gloves."
      "Inez will test both options with her gloves on." :after #("tried-old") :pattern "ask ?thing about the gloves")
    (Beat "ask-loop-detail" "ask-loop-detail" huw.id
      "Huw holds the cloth loop where Inez can feel its open space. It gives a finger somewhere to go and hangs below the bag edge. Rosa asks what happens if it is too long. Inez says it might catch when she sets the bag down. They can choose its length before fitting it."
      "A loop is easy to feel but its hanging length needs a check." :after #("tried-old") :pattern "ask ?thing about the loop")
    (Beat "ask-tab-detail" "ask-tab-detail" huw.id
      "Huw puts the broad tab flat against the bag. Inez feels the wide edge and tries a pinch through her glove. The tab does not hang down, though it may be less easy to find by touch. Rosa asks Inez to test that herself if she chooses it, rather than guess from watching Huw."
      "A tab lies flat but may need a look to find." :after #("tried-old") :pattern "ask ?thing about the tab")
    (Beat "ask-choice-detail" "ask-choice-detail" inez.id
      "Inez likes finding a loop without looking and likes the tab staying flat. She asks whether choosing one means the other is bad. Rosa says no: each changes a different part of using the bag. Inez can choose the one she prefers today and ask about another fit later."
      "Inez chooses between easy finding and a flat edge." :after #("tried-old") :pattern "ask ?thing which matters more")
    (Beat "ask-reach-detail" "ask-reach-detail" rosa.id
      "Rosa moves the separate test table so Inez can reach it without stretching across the shop path. Huw puts the unused cloth to one side. Inez can set her bag down and lift it without touching the shop marker. A visitor can still pass the Grip Stand."
      "The test table leaves Inez a clear reach and the path open." :after #("tried-old") :pattern "ask ?thing about the table")
    (Beat "ask-repeat-detail" "ask-repeat-detail" huw.id
      "Huw suggests closing and opening the bag twice after a new pull is fitted. The first try shows whether it can work; the second gives Inez another chance to find it herself. Inez says she may still need more practice at home. They will not claim two tries prove the pull works in every setting."
      "Two tries give Inez another check without promising every use." :after #("tried-old") :pattern "ask ?thing why try twice")
    (Beat "ask-catch-detail" "ask-catch-detail" rosa.id
      "Rosa asks Inez to move the bag past a table edge if she chooses the loop. She will check whether the hanging cloth catches, not pull it hard. Huw says the loop can be made shorter if it reaches the table. The broad tab has a different question: whether Inez can find its edge."
      "The loop needs a check against the table edge." :after #("tried-old") :pattern "ask ?thing about catching")
    (Beat "ask-look-detail" "ask-look-detail" inez.id
      "Inez says she can look at the bag when she has light, but sometimes wants to find the pull by touch. A tab may be fine if she accepts looking more often. Rosa asks her to make that choice after trying, not have someone else decide what she should value."
      "Inez will decide whether needing a look is acceptable." :after #("tried-old") :pattern "ask ?thing about looking")
    (Beat "ask-help-detail" "ask-help-detail" huw.id
      "Huw offers to hold the cloth while Rosa fits the chosen pull. He will not move Inez’s hands or open the bag for her. Inez says a steady bag is useful for the first try; then she wants to set it down and try again. Rosa agrees to wait for her answer."
      "Huw will steady the work while Inez tests the pull herself." :after #("tried-old") :pattern "ask ?thing about helping")
    (Beat "ask-keep-detail" "ask-keep-detail" rosa.id
      "Rosa can keep the unused piece for another lesson after asking Huw, who brought the cloth. Huw agrees. Inez asks if that means she cannot change her mind later. Rosa says she can ask for another fitting; today’s test will record the pull she actually chose."
      "The unused cloth can be saved without fixing Inez’s choice forever." :after #("tried-old") :pattern "ask ?thing about the unused piece")
    (Beat "ask-card-detail" "ask-card-detail" inez.id
      "Inez wants the card to say what she did: opened twice with gloves and either checked a hanging loop or looked for a flat tab. She does not want it to say “works for everyone.” Rosa leaves the result blank until Inez finishes her own test. Huw offers to read it back."
      "The card will report Inez’s own test, not a rule for everyone." :after #("tried-old") :pattern "ask ?thing what to write")
    (Beat "ask-space-detail" "ask-space-detail" rosa.id
      "Rosa manages the fitting shop and invites visitors to the public stand. She shows Inez where the path continues and keeps the shop marker in its place. Huw checks that the bag and two cloth pieces are separate from the shop’s own items. Nothing needs to be taken from a staff room."
      "The fitting uses the public stand and separate test pieces." :after #("tried-old") :pattern "ask ?thing about the shop")
    (Beat "ask-fail-detail" "ask-fail-detail" inez.id
      "Inez says she wants to stop and ask for a change if she cannot open the bag, not keep pulling until the cloth tears. Rosa agrees to remove the test piece if needed. Huw says the other option can be tried another day. Today’s choice includes permission to say the fit is not good enough."
      "Inez can stop and ask for a change if the chosen pull fails." :after #("tried-old") :pattern "ask ?thing if a pull fails")
    (Beat "choice" "ask-choice" inez.id
      "Inez feels the two new pieces. A loop hangs down and gives her a place to put a finger; a broad tab lies flat but needs a pinch. Rosa says the loop may catch on something outside the bag, while the tab may be harder to find without looking. Inez can choose one to fit and try now."
      "Inez can choose a hanging loop or a flat broad tab." :after #("tried-old") :pattern "ask ?thing about the two pulls")
    (Beat "loop-choice" "choose-loop" inez.id
      "Inez chooses the soft loop. Huw holds the cloth while Rosa fits it to the test bag. The loop hangs below the edge, where Inez can feel it. Rosa asks her to check that it does not reach the table when the bag is set down; Inez leaves a small gap."
      "Inez chose a loop and checked its hanging length." :after #("choice") :group "pull" :reveal #(#(loop bag)) :pattern "choose the loop with ?thing")
    (Beat "loop-test" "test-loop" inez.id
      "Inez puts a gloved finger through the loop and opens the bag. She closes it and tries a second time without looking. The loop is easy to find. Huw asks if anything caught as she moved the bag. Inez checks the hanging loop against the table edge before agreeing to keep it."
      "Inez opened the bag twice with the loop and checked the hanging cloth." :after #("loop-choice") :pattern "test the loop with ?thing")
    (Beat "loop-finished" "finish-loop" rosa.id
      "Rosa gives the bag to Inez with the loop fitted. Inez can find it through her gloves, though she will need to keep the hanging loop clear when carrying the bag. Huw keeps the unused flat tab for another lesson. The shop's location marker remains where it was."
      "The loop stays on Inez's bag; the flat tab is saved." :after #("loop-test") :reveal #(#(bag inez.id) #(tab huw.id) #(card rosa.id)) :pattern "finish the loop fit with ?thing")
    (Beat "tab-choice" "choose-tab" inez.id
      "Inez chooses the broad tab. Rosa fits it flat against the test bag while Huw holds the cloth. Inez asks for enough of an edge to pinch without lifting the whole bag. The tab will not hang down, but she may need to look for it before taking hold."
      "Inez chose a flat tab with an edge she can pinch." :after #("choice") :group "pull" :reveal #(#(tab bag)) :pattern "choose the tab with ?thing")
    (Beat "tab-test" "test-tab" inez.id
      "Inez pinches the tab through her gloves and opens the bag. She closes it, looks for the edge, and tries again. It lies flat when released. Huw asks if she can find it without looking; she says not every time, but likes that nothing hangs below the bag. Rosa records that trade on the card."
      "Inez opened the bag twice with the flat tab and named its limit." :after #("tab-choice") :pattern "test the tab with ?thing")
    (Beat "tab-finished" "finish-tab" rosa.id
      "Rosa gives Inez the bag with the broad tab. Inez knows she may need to look for it, and values the flat edge when carrying the bag. Huw keeps the unused loop for another lesson. The shop marker remains at the Grip Stand, untouched by the test."
      "The tab stays on Inez's bag; the loop is saved." :after #("tab-test") :reveal #(#(bag inez.id) #(loop huw.id) #(card rosa.id)) :pattern "finish the tab fit with ?thing"))
  :rooms [street.id shop.id stand.id] :cast {rosa.id street.id inez.id street.id huw.id street.id}
  :props {marker.id None bag None loop None tab None card None}
  :local {bag (Entity "feature" "the test bag" #("bag") "A bag with a small pull.") loop (Entity "item" "the soft cloth loop" #("loop") "A loop that hangs below the bag edge.") tab (Entity "item" "the broad flat tab" #("tab") "A wide tab that lies against the bag.") card (Entity "item" "the fit card" #("card") "A card for Inez's test.")}
  :fixtures [marker.id bag loop tab card] :open-holders {bag "on"} :aliases {rosa.id #("rosa") inez.id #("inez") huw.id #("huw")}
  :answers {"which pull did inez choose" outcome "what happened with the old pull" first-test "where is the test bag" (fn [w] (at-item w bag)) "where is the fit card" (fn [w] (at-item w card))} :village village))

(setv base story-type
      borrowed-strip "grip-repaired-strip"
      test-rest "grip-strip-rest"
      clip "grip-fold-clip"
      flap "grip-test-bag-flap"
      open-edge "grip-open-flap-place")

(defn strip-test [w]
 (cond
  (in "keep-strip-fold" w.story) "Inez opened the test bag with her repaired strip. She kept the fold clipped to the broad tab."
  (in "return-strip-fold" w.story) "Inez opened the test bag with her repaired strip. She kept Huw's loop on the bag and sent the strip back to the work table."
  (in "queue-test-loop" w.story) "Inez chose Huw's loop after opening the bag. Her strip is still clipped to the test tab."
  (in "try-strip-fold" w.story) "Inez opened the test bag with her repaired strip. She has yet to choose a pull to keep."
  (in "clip-strip-fold" w.story) "Rosa clipped the fold to the broad tab. Inez has yet to open the bag."
  (in "show-repaired-strip" w.story) "The repaired strip is on the test rest. Inez has yet to try it."
  True "Inez has not tried her repaired strip at the Grip Stand."))

(defn flap-answer [w]
 (cond
  (= (.get w.positions flap) open-edge) "The test bag's flap is open."
  (= (.get w.positions flap) bag) "The test bag's flap is closed."
  True "Inez has not set up the strip trial."))

(defclass GripWithRepair [base]
 (setv import-views {#("hazelcross-price-holder-scope" strip)
        (ItemView borrowed-strip (Entity "item" "Inez's repaired strip" #("repaired strip" "strip") repaired-detail))}
       entities (| base.entities
        {test-rest (Entity "feature" "the strip test rest" #("test rest") "A rest at the Grip Stand for Inez's strip.")
         clip (Entity "feature" "the fold clip" #("fold clip" "clip") "A small clip that holds the temporary fold.")
         flap (Entity "feature" "the bag flap" #("bag flap" "flap") "The flap Inez lifts when she opens the test bag.")
         open-edge (Entity "feature" "the open flap place" #("open flap place") "The place where the lifted flap rests.")})
       starting-positions (| base.starting-positions {test-rest None clip None flap None open-edge None})
       fixtures (| base.fixtures #{test-rest clip flap open-edge})
       open-holders (| base.open-holders {test-rest "on" tab "on" open-edge "on" borrowed-strip "on"})
       answers (| base.answers
         {"what did inez try with the repaired strip" strip-test
          "is the flap open for the strip trial" flap-answer
          "which pull did inez choose" (fn [w] (if (in "show-repaired-strip" w.story) (strip-test w) (outcome w)))})
       linked-outcomes {"story"
         {"keep-strip-fold" #("fold-stays-with-bag" "Inez keeps her fold clipped onto the broad tab.")
          "return-strip-fold" #("strip-back-for-inez" "Inez takes the bag with Huw's loop and sends her strip back.")}}
       beats (+ base.beats #(
        (Beat "show-repaired-strip" "show-repaired-strip" inez.id
         "You put the repaired strip on the rest. Inez feels the short line of stitches through her gloves. She asks Rosa to clip one fold over the broad tab for a trial. 'I want to feel the fold,' she says. 'The stitches should stay as they are.'"
         "Inez offered her repaired strip for one trial of a clipped fold."
         :after #("choice") :carry #(borrowed-strip) :group "pull"
         :pattern "show the repaired strip to ?thing"
         :reveal #(#(test-rest stand.id) #(borrowed-strip test-rest) #(clip test-rest)
                   #(flap bag) #(open-edge bag)))
        (Beat "clip-strip-fold" "clip-strip-fold" rosa.id
         "Rosa fits the broad tab and folds Inez's strip over its edge. She places a small clip where it will hold the fold. Huw steadies the bag while Inez feels for the raised edge. The flap is still down."
         "Rosa clipped Inez's fold over the broad tab." :after #("show-repaired-strip")
         :pattern "clip the fold to the tab with ?thing" :reveal #(#(tab bag) #(borrowed-strip tab) #(clip borrowed-strip)))
        (Beat "try-strip-fold" "try-strip-fold" inez.id
         "Inez runs her glove down the tab. Her finger meets the fold, and she lifts the flap herself. She moves it back to the open place so Rosa can see what happened. Huw keeps the bag steady. Inez feels the clip once and asks to choose what she will take with her."
         "Inez found the fold through her glove and lifted the flap."
         :after #("clip-strip-fold") :pattern "open the bag by the fold with ?thing" :reveal #(#(flap open-edge)))
        (Beat "keep-strip-fold" "keep-strip-fold" inez.id
         "Inez chooses to keep her folded strip on the tab. Rosa checks that the clip still holds the fold clear of the repaired seam. Huw saves his loop. Inez takes the bag with the flap open, her strip held in the fold she just used."
         "Inez kept her original strip clipped over the bag's tab."
         :after #("try-strip-fold") :group "grip-test-choice" :pattern "keep the clipped fold with ?thing"
         :reveal #(#(bag inez.id) #(loop huw.id) #(card rosa.id)))
        (Beat "queue-test-loop" "queue-test-loop" inez.id
         "Inez says she found the fold but wants the strip free for other work. She asks Huw for his loop this time. Rosa says she can lift the clip without changing the stitches. The strip and clip are still on the tab while Inez asks."
         "Inez chose Huw's loop and asked to keep her repaired strip separate."
         :after #("try-strip-fold") :group "grip-test-choice" :pattern "choose the loop after the fold with ?thing")
        (Beat "return-strip-fold" "return-strip-fold" rosa.id
         "Rosa lifts the clip. Huw takes the plain tab and Rosa fits his loop. Inez closes the flap and opens it by the loop herself. She takes the bag and asks you to return her repaired strip to the work table, where she left her note. Rosa gives you the same strip with its stitches in place."
         "The bag uses Huw's loop and the visitor has Inez's strip to return."
         :after #("queue-test-loop") :pattern "fit the loop and return the strip with ?thing"
         :reveal #(#(clip test-rest) #(tab huw.id) #(loop bag) #(borrowed-strip "pack")
                   #(bag inez.id) #(card rosa.id))))))
 (defn take [self item]
  (when (and (= item borrowed-strip) (in (.get self.positions item) #(test-rest tab)))
   (raise (RuleError "Inez is using her strip for the trial. Ask her which pull she wants to keep.")))
  (.take (super) item))
 (defn description [self item]
  (if (and (in "show-repaired-strip" self.story) (= item bag))
    (flap-answer self)
    (.description (super) item))))

(setv story-type GripWithRepair)
(setv walkthroughs {"loop-finished" #("ask inez about the bag" "accept the invitation from rosa" "go to clock lane fitting shop" "go to grip stand" "try the old pull with inez" "ask inez about the two pulls" "choose the loop with inez" "test the loop with inez" "finish the loop fit with rosa")
 "tab-finished" #("ask inez about the bag" "accept the invitation from rosa" "go to clock lane fitting shop" "go to grip stand" "try the old pull with inez" "ask inez about the two pulls" "choose the tab with inez" "test the tab with inez" "finish the tab fit with rosa")})
(setv optional-walkthroughs {"tab-finished" #("ask inez about the bag" "accept the invitation from rosa" "go to clock lane fitting shop" "go to grip stand" "try the old pull with inez" "ask rosa about the marker" "ask inez about the small pull" "ask inez about the gloves" "ask huw about the loop" "ask huw about the tab" "ask inez which matters more" "ask rosa about the table" "ask huw why try twice" "ask rosa about catching" "ask inez about looking" "ask huw about helping" "ask rosa about the unused piece" "ask inez what to write" "ask rosa about the shop" "ask inez if a pull fails" "ask inez about the two pulls" "choose the tab with inez" "test the tab with inez" "finish the tab fit with rosa")})
(when (and (= __name__ "__main__") (in "--play" sys.argv)) (play-connected story-type))
