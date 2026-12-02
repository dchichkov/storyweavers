"The Turn at the Window. Bea and Pavel change a planting job while they wait for a guide."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [at-item connected-story])
(import storylisps.village.checks.replay [run-story-check])

(setv village (Village)
      scoop (village.fact "basin-edge-locker-catch-tray-sorting-scoop")
      window (village.fact "basin-edge-locker-claim-window")
      bell (village.fact "basin-edge-locker-claim-window-desk-bell")
      board (village.fact "basin-edge-locker-kit-inventory-board")
      dog (village.fact "northmere-shale")
      lead (village.fact "northmere-shale-lead")
      ebb (village.fact "northmere-ebb")
      bowl (village.fact "northmere-ebb-hay-bowl")
      mat (village.fact "northmere-21-northmere-lane-doormat")
      dibber (village.fact "pavel-cruz-sowing-dibber")
      locker (village.one board.id "kept-at")
      catch (village.one scoop.id "kept-at")
      kim (village.one locker.id "stewards")
      pavel (village.one dibber.id "owner")
      bea (village.fact "bea-cruz")
      home (village.one pavel.id "home")
      lane (village.one home.id "street")
      mirror (village.one locker.id "street")
      period "spring-afternoon"
      hook "cruz-garden-hook"
      dog-spot "shales-indoor-spot"
      ebb-house "ebbs-hutch"
      feeding "ebbs-feeding-mat"
      garden "bea-short-row"
      worktop "cruz-dry-template-table"
      guide "loan-spacing-frame"
      seed "bea-seed-paper"
      first-seed "bea-first-seed"
      second-seed "bea-second-seed"
      handmarks "bea-two-marker-holes"
      template "pavel-tested-spacing-template")

(assert (in pavel.id (bea.targets "parent")))
(assert (= (get pavel.fields "role") "gardener"))
(assert (locker.allowed? "manage" kim.id))
(assert (in mirror.id (lane.targets "joins")))
(for [[animal equipment slot] [[dog lead "hook"] [ebb bowl "feeding-mat"]]]
  (assert (= (animal.one "home") home.id))
  (assert (= (animal.one "owner") (equipment.one "owner") pavel.id))
  (assert (= (equipment.one "used-with") animal.id))
  (assert (= (village.initial-placement equipment.id) #(home.id slot)))
  (assert (equipment.allowed? "shift" pavel.id))
  (assert (not (equipment.allowed? "take" bea.id))))
(assert (= (village.initial-placement mat.id) #(home.id "floor")))
(assert (not (mat.allowed? "shift" pavel.id)))
(assert (= (village.initial-placement dibber.id) #(home.id "hook")))
(for [[item place slot] [[scoop catch "shelf"] [bell window "shelf"] [board locker "hook"]]]
  (assert (= (village.initial-placement item.id) #(place.id slot)))
  (assert (item.allowed? "shift" kim.id))
  (assert (not (item.allowed? "take" bea.id))))
(for [place [window catch]]
  (assert (= (place.one "building") locker.id))
  (assert (= (get place.fields "access") "staff")))

(defn job-answer [world]
  (cond
    (and (= (.get world.positions first-seed) (.get world.positions second-seed) garden) (= (.get world.positions handmarks) garden)
         (= (.get world.positions guide) locker.id))
      "Pavel made two holes and Bea sowed the short row. The loan frame stayed with Kim."
    (and (= (.get world.positions seed) worktop)
         (= (.get world.positions first-seed) (.get world.positions second-seed) seed)
         (= (.get world.positions guide) worktop)
         (= (.get world.positions template) worktop))
      "Bea and Pavel tested a full template on the table. They saved the seeds to plant later."
    True "Bea and Pavel haven't chosen which part of the garden job to finish yet."))

(defn pets-answer [world]
  (if (and (= (.get world.positions dog.id) dog-spot) (= (.get world.positions lead.id) hook)
           (= (.get world.positions ebb.id) feeding) (= (.get world.positions bowl.id) feeding))
    "Shale is back from the walk. Ebb has its own hay in the hutch."
    "Pavel hasn't finished both animal jobs yet."))

(setv TurnAtTheWindow
  (connected-story
    "The Turn at the Window" home.id
    "You're Bea Cruz. You and Dad promised to get the first row ready together. He said he'd borrow a frame that marks the gaps. Then Shale heard the lead move and went straight to the door, and Ebb rustled the empty place where the hay ought to go. By the time you call Kim about the frame, there's another claim to check first."
    "Finish the animal jobs. Find out what Kim can lend you and pick a garden job you can do with Dad today."
    {"sow-the-short-row" #("two-holes-before-tea" "Dad sets the dibber down. You point to the unmarked end that can wait. You thought it would look unfinished, but you can also see where tomorrow starts.")
     "test-the-full-template" #("four-marks-to-plant-later" "You move tomorrow's seeds beside the four marks. Dad asks you to check the first gap without him. You hold the strip down with one finger and do it twice.")}
    #((Beat "finish-shales-walk" "give-shale-a-turn-first" pavel.id
        (+ "Dad fits Shale's own " (lead.attribute "hue" period) " lead and takes it round the short turn himself. "
           "When they get back, he asks Shale to sit by its own spot. He waits until it settles before he unclips the lead and puts it back on the hook.")
        "Pavel walked Shale on its own lead and settled it away from Ebb's hutch."
        :reveal #(#(dog.id dog-spot) #(lead.id hook)) :pattern "check the dog walk with ?thing")
      (Beat "take-ebbs-hay-first" "give-ebb-its-own-space" pavel.id
        (+ "Dad fills Ebb's " (bowl.attribute "base" period) " bowl, puts it back on the feeding mat and gives the hutch door time to settle. "
           "Ebb noses out for the hay. When Dad brings down the dibber you ask him to stop and listen once before you go. Shale stays quiet.")
        "Pavel fed Ebb on its own mat and took his dibber for the planting job."
        :after #("finish-shales-walk") :reveal #(#(bowl.id feeding) #(ebb.id feeding) #(dibber.id pavel.id))
        :pattern "wait for ?thing to give ebb its hay")
      (Beat "go-to-the-claim-window" "check-the-soles-and-the-plan" mat.id
        (+ "You wipe your shoes on the " (mat.attribute "base" period) " mat and check you still have the seed paper. "
           "Dad looks at the time. “We can get two holes in if that's what matters,” he says. You take the paper with you to meet Kim at Mirror Turn.")
        "Bea took the seeds, and she and Pavel walked to the outside of the locker."
        :after #("take-ebbs-hay-first")
        :reveal #(#(seed "pack") #(pavel.id mirror.id)) :pattern "get ready to check the claim by ?thing")
      (Beat "see-what-the-claim-needs" "ask-kim-about-the-window" kim.id
        (+ "Kim stays on the staff side of the claim window. They use the "
           (scoop.attribute "base" period) " scoop to move the small loose tokens across the catch tray, then check the spacing frame against the inventory board. "
           "One mark needs checking before they can lend it. They say they'll ring the bell when they're done.")
        "Kim sorted the claims and explained why the spacing frame was on hold."
        :after #("go-to-the-claim-window") :pattern "ask ?thing what the claim needs")
      (Beat "leave-the-loan-for-tomorrow" "choose-a-short-row" pavel.id
        "You ask Dad if he'll make just the two holes by the garden edge. Kim says they'll leave the frame wrapped in the locker. Dad agrees to lay the dibber beside the first mark so you can pick the seed up as soon as the hole is ready."
        "Bea chose a small planting job with Pavel and left the frame in the locker."
        :after #("see-what-the-claim-needs") :group "garden-job"
        :reveal #(#(pavel.id home.id)) :pattern "ask ?thing for two holes today")
      (Beat "sow-the-short-row" "take-turns-with-dibber-and-seed" garden
        "Back home Dad presses the dibber into the first of the two marks. You drop a seed in and smooth the top before he makes the next hole. He waits for your hand to come away that time as well. You mark the first two places and he puts the dibber back on the hook."
        "Pavel and Bea sowed the short row in turns and left the longer spacing for tomorrow."
        :after #("leave-the-loan-for-tomorrow") :carry #(seed)
        :reveal #(#(first-seed garden) #(second-seed garden) #(seed worktop) #(handmarks garden) #(dibber.id hook))
        :pattern "sow the two places in ?thing")
      (Beat "wait-for-kims-check" "choose-the-dry-template" kim.id
        "You ask if you can wait for the frame and use the time to plan the rest. When Kim has checked it against the board they ring the little bell from inside. You and Dad go to the public side of the window. Kim hands the frame over to him and leaves the bell and scoop inside."
        "Kim completed the authorized loan, and Pavel took the frame home with Bea."
        :after #("see-what-the-claim-needs") :group "garden-job"
        :reveal #(#(guide pavel.id) #(pavel.id home.id)) :pattern "wait for the checked frame with ?thing")
      (Beat "test-the-full-template" "try-four-gaps-with-no-seed" worktop
        "Dad sets the frame on the dry table. You hold the paper flat while he points through all four slots, then you swap and check the marks against his. You leave the seed paper closed beside the drawing. You can use it with the full row now, without anybody having to guess the last gap."
        "Bea and Pavel tested all four positions on dry paper and left the seeds unopened."
        :after #("wait-for-kims-check") :carry #(seed)
        :reveal #(#(template worktop) #(guide worktop) #(seed worktop) #(dibber.id hook))
        :pattern "test and save the four marks on ?thing"))
    :rooms [home.id lane.id mirror.id locker.id catch.id window.id]
    :cast {pavel.id home.id kim.id mirror.id dog.id home.id ebb.id ebb-house}
    :props {scoop.id None bell.id None board.id None lead.id hook bowl.id feeding mat.id None dibber.id hook
            hook home.id dog-spot home.id ebb-house home.id feeding ebb-house garden home.id worktop home.id
            guide locker.id seed None first-seed seed second-seed seed handmarks None template None}
    :local {hook (Entity "feature" "the Cruz garden hook" #("hook") "Pavel puts the lead and dibber back after using them.")
            dog-spot (Entity "feature" "Shale's own spot" #() "Away from the hutch, Shale has room to settle.")
            ebb-house (Entity "feature" "Ebb's hutch" #("hutch") "The closed door keeps the feeding side quiet.")
            feeding (Entity "feature" "Ebb's feeding mat" #("feeding mat") "The hay bowl belongs on the flat side.")
            garden (Entity "feature" "the short garden row" #("row") "The near end has room for two marked holes.")
            worktop (Entity "feature" "the dry garden table" #("table") "A sheet can lie flat beside the folded seed paper.")
            guide (Entity "item" "Kim's spacing frame" #("frame") "A loaned frame with four marks to test.")
            seed (Entity "item" "the folded seed paper" #("seed") "Bea keeps it closed until a hole is ready.")
            first-seed (Entity "item" "the first seed" #() "Enough to fill the first marked place.")
            second-seed (Entity "item" "the second seed" #() "Enough to fill the second marked place.")
            handmarks (Entity "feature" "the two planted marks" #() "Bea marked both places before leaving the rest of the row.")
            template (Entity "item" "the four checked positions" #("template") "Bea and Pavel went over all four positions on the sheet.")}
    :aliases {pavel.id #("dad" "pavel") kim.id #("kim")}
    :details {mirror.id "Kim will bring a claim to the public side of the staff locker window at 50 Mirror Turn."}
    :fixtures [scoop.id bell.id board.id lead.id bowl.id mat.id dibber.id guide seed first-seed second-seed template]
    :closed [locker.id catch.id window.id]
    :open-holders {hook "on" dog-spot "on" ebb-house "in" feeding "on" garden "in" worktop "on"}
    :answers {"which garden job did we finish" job-answer
              "are shale and ebb settled" pets-answer
              "where is the locker bell" (fn [world] (at-item world bell.id))}
    :village village))

(when (= __name__ "__main__")
  (run-story-check TurnAtTheWindow
    {"sow-the-short-row" [["Which garden job did we finish?" "Bea sowed the short row"]
                          ["Are Shale and Ebb settled?" "Shale is back from the walk"]
                          ["Where is the locker bell?" "at Claim Window"]]
     "test-the-full-template" [["Which garden job did we finish?" "saved the seeds to plant later"]
                               ["Are Shale and Ebb settled?" "Ebb has its own hay"]
                               ["Where is the locker bell?" "at Claim Window"]]}))
