"The Grip for Two. Femi, Deniz and Oded rehearse a puppet door."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [at-item connected-story])
(import storylisps.village.checks.replay [run-story-check])

(setv village (Village)
      paint-slip (village.fact "hazel-stage-store-paint-shelf-stock-slip")
      loading (village.fact "hazel-stage-store-loading-step")
      mat (village.fact "hazel-stage-store-loading-step-grip-mat")
      board (village.fact "hazel-stage-store-kit-inventory-board")
      shop (village.fact "clock-lane-fitting-shop")
      counter (village.fact "clock-lane-fitting-shop-small-parts-counter")
      token (village.fact "clock-lane-fitting-shop-small-parts-counter-claim-token")
      loans (village.fact "clock-lane-fitting-shop-loan-shelf")
      loan-slip (village.fact "clock-lane-fitting-shop-loan-shelf-stock-slip")
      stand (village.fact "clock-lane-fitting-shop-grip-stand")
      store (village.one board.id "kept-at")
      paint (village.one paint-slip.id "kept-at")
      femi (village.one store.id "stewards")
      deniz (village.one store.id "workers")
      oded (village.fact "oded-lowe")
      rosa (village.one shop.id "stewards")
      crescent (village.one store.id "street")
      clock (village.one shop.id "street")
      period "winter-afternoon"
      paint-count (get paint-slip.fields "count")
      loan-count (get loan-slip.fields "count")
      frame "the-puppet-frame"
      panel "the-hinged-door-panel"
      closed-side "puppet-frame-shut-position"
      open-side "puppet-frame-open-position"
      top-step "outside-edge-of-loading-step"
      loop "the-low-pull-loop"
      cue "oded-cue-card"
      close-card "solo-door-instruction"
      follow-card "paired-door-instruction")

(assert (= (oded.one "parent") deniz.id))
(assert (= (deniz.one "works-at") store.id))
(assert (store.allowed? "manage" femi.id))
(assert (shop.allowed? "manage" rosa.id))
(assert (in clock.id (crescent.targets "joins")))
(assert (= (loading.one "building") store.id))
(assert (= (get loading.fields "access") "public"))
(for [place [counter loans stand]]
  (assert (= (place.one "building") shop.id))
  (assert (= (get place.fields "access") "public")))
(for [[item location keeper slot] [[paint-slip paint femi "shelf"] [mat loading femi "shelf"]
                                    [board store femi "hook"] [token counter rosa "shelf"]
                                    [loan-slip loans rosa "shelf"]]]
  (assert (= (village.initial-placement item.id) #(location.id slot)))
  (assert (item.allowed? "shift" keeper.id))
  (assert (not (item.allowed? "take" oded.id))))

(defn grip-answer [world]
  (cond
    (and (= (.get world.positions panel) open-side) (= (.get world.positions loop) frame) (= (.get world.positions close-card) stand.id))
      "Oded opened the puppet door himself using the low loop, with the frame held by the stand."
    (and (= (.get world.positions panel) open-side) (= (.get world.positions cue) oded.id) (= (.get world.positions follow-card) stand.id))
      "Oded called the cue. Deniz opened the high handle after he finished the line."
    True "The frame is ready for a rehearsal, but no one has picked how to open it."))

(defn fittings-answer [world]
  (if (= (.get world.positions loop) frame)
    f"{(- loan-count 1)} are on the loan shelf. One loop is fitted to the puppet door."
    f"{loan-count} are on the loan shelf. The loop hasn't been borrowed."))

(setv GripForTwo
  (connected-story
    "The Grip for Two" store.id
    "You're Femi Blake. The puppet door is on a frame wide enough for you and Deniz to carry. It has a handle exactly where you put your own hand. Oded finds it when he reaches up, but he can't pull it right across without leaning on the frame. He's asked if he can open the door when the puppet says its last line."
    "Take the practice frame to the fitting shop and give Oded a way to manage the puppet's entrance."
    {"try-the-low-loop" #("oded-opens-the-door" "Oded gives the little loop back its slack. “Put the puppet at the first bit again,” he says. Nobody moves the frame.")
     "try-the-two-person-cue" #("wait-for-the-last-word" "Oded looks at Deniz until the door is all the way open. Then he looks at the puppet and says the last line again. This time it has somewhere to go.")}
    #((Beat "check-the-store-record" "find-the-light-frame" board.id
        "You look down the inventory board for the practice frame. The tall one is the one you're meant to keep in the store. On the low one the door has a single little handle and a pencil mark below it where you could fit something else. You read the board again to make sure you've chosen the one that can go out."
        "Femi checked the inventory and selected the smaller practice frame."
        :pattern "find the practice frame on ?thing")
      (Beat "check-the-paint-stock" "keep-the-wet-pieces-in" paint-slip.id
        f"The stock slip shows {paint-count} painted pieces waiting here. You tell Deniz you're taking the unpainted practice door, so you won't put a hand through the new finish. You bring it up to the loading step for them to see."
        "Femi checked the paint count and left the painted pieces in the staff room."
        :after #("check-the-store-record") :reveal #(#(frame loading.id) #(deniz.id loading.id))
        :pattern "confirm the paint count on ?thing")
      (Beat "carry-the-frame-out" "use-the-dry-edge" mat.id
        (+ "You set the " (mat.attribute "base" period) " grip mat on the dry edge of the step. Deniz lifts the other end of the frame. "
           "Oded holds the building door open, then walks with you toward Clock Lane. "
           "“Tell me before you put it down,” he says. He wants to see where the bottom goes.")
        "Femi put the mat at the step and carried the frame with Deniz while Oded kept the way out clear."
        :after #("check-the-paint-stock")
        :reveal #(#(mat.id top-step) #(frame stand.id) #(deniz.id stand.id) #(oded.id stand.id))
        :pattern "carry both ends out beside ?thing")
      (Beat "agree-what-to-borrow" "talk-about-the-claim-token" token.id
        (+ "Rosa shows you the " (token.attribute "hue" period) " claim token at the small-parts counter. "
           "It comes back here whether you borrow a fitting or practice with your own. “I'll see if we have another low loop,” she says. "
           "Oded asks if he should try the old handle first so he'll know the difference.")
        "Rosa showed how the fitting shop records a loan and invited Oded to test the frame."
        :after #("carry-the-frame-out") :pattern "ask about the claim beside ?thing")
      (Beat "check-the-loan-shelf" "compare-the-fittings" loan-slip.id
        f"Rosa checks the loan slip. It records {loan-count} little fittings, including a short loop. She holds it out beside the picture of the frame. You ask her to leave it at the shelf until you've seen what Oded does with the old handle."
        "Rosa kept the possible loop at the loan shelf until Oded rehearsed."
        :after #("agree-what-to-borrow") :pattern "check the loan count on ?thing")
      (Beat "watch-the-old-grip" "support-the-first-try" stand.id
        "With the practice frame upright in the grip stand, Oded reaches for the old handle. His heels come up. Deniz takes his hand away before he leans farther and asks what he wants to happen at the end of the line. “Open after the last word,” he says. He has been saying it to the puppet under his breath."
        "The high handle was out of Oded's comfortable reach, and he wanted the puppet door to open after his last word."
        :after #("check-the-loan-shelf") :pattern "test the old grip at ?thing")
      (Beat "borrow-and-fit-the-loop" "lower-the-pull" loan-slip.id
        "You ask Rosa to loan the short loop. She makes a mark on the stock slip while you fit it where the pencil spot shows. You and Deniz check that the stand holds the frame and the little door opens without the frame trying to follow it. Oded waits by the puppet and gives it one more last line."
        "Rosa recorded one loan, and Femi fitted a low loop to the supported frame."
        :after #("watch-the-old-grip") :group "entrance-method"
        :reveal #(#(loop frame)) :pattern "borrow the low loop listed on ?thing")
      (Beat "try-the-low-loop" "let-oded-open-the-door" stand.id
        "Oded keeps both heels flat and pulls at his own height. The door opens while you and Deniz watch. He tries it once more at the end of the puppet's line. You leave a card on the stand with a drawing of the loop where any other short performer can find it."
        "Oded operated the supported puppet door himself and Femi recorded the low-pull arrangement."
        :after #("borrow-and-fit-the-loop")
        :reveal #(#(close-card stand.id) #(panel open-side)) :pattern "try the low loop at ?thing")
      (Beat "write-the-two-person-cue" "keep-the-high-handle" deniz.id
        "You ask Deniz to keep the high handle. They can open the door while Oded gives the signal. You write the last word large on a spare card. Oded makes you read the entire line so he's sure the door won't open on the first word. Rosa leaves the loop on its shelf."
        "The group kept the original handle and gave Oded the cue card for a paired entrance."
        :after #("watch-the-old-grip") :group "entrance-method"
        :reveal #(#(cue oded.id)) :pattern "prepare the two person cue with ?thing")
      (Beat "try-the-two-person-cue" "wait-for-the-right-word" stand.id
        "Oded reads the first part from beside the frame. Deniz waits with one hand on the handle until he reaches the word on the card. When the door opens he lets the puppet go a little way before he reads again. You put a copy of the cue on the stand so somebody else can take Deniz's part."
        "Oded called the entrance and Deniz opened the high handle on cue."
        :after #("write-the-two-person-cue")
        :reveal #(#(follow-card stand.id) #(panel open-side)) :pattern "try the timed entrance at ?thing"))
    :rooms [store.id paint.id loading.id crescent.id clock.id shop.id counter.id loans.id stand.id]
    :cast {deniz.id store.id oded.id loading.id rosa.id shop.id}
    :props {paint-slip.id None mat.id None board.id None token.id None loan-slip.id None
            top-step loading.id frame store.id panel closed-side closed-side frame open-side frame loop loans.id cue None close-card None follow-card None}
    :local {frame (Entity "feature" "the low puppet frame" #("frame") "A hinged stage door sits inside a small wooden frame.")
            panel (Entity "feature" "the puppet door" #("door panel") "A light door for the entrance.")
            closed-side (Entity "feature" "the doorway in the frame" #() "The door sits here while it is shut.")
            open-side (Entity "feature" "the side of the frame" #() "The door rests here when it is open.")
            top-step (Entity "feature" "the dry edge of the step" #("edge") "The grip mat fits here behind the threshold.")
            loop (Entity "item" "the short pull loop" #("pull loop") "A fitting low enough for Oded to reach.")
            cue (Entity "item" "Oded's entrance cue" #("cue") "Wait until the last word.")
            close-card (Entity "item" "the low-loop instruction" #() "Open the door using the low loop when your last word is finished.")
            follow-card (Entity "item" "the paired instruction" #() "Listen for Oded's last word, then open the door.")}
    :aliases {deniz.id #("deniz") oded.id #("oded") rosa.id #("rosa") mat.id #("loading mat")}
    :details {store.id "Femi's staff workroom at 48 Hazel Crescent has a separate public loading step."
              shop.id "The fitting shop at 50 Clock Lane is open to the public."
              stand.id "The grip stand at the fitting shop holds objects upright while someone tries a handle."}
    :fixtures [paint-slip.id mat.id board.id token.id loan-slip.id loop cue close-card follow-card]
    :open-holders {top-step "on" frame "on" closed-side "in" open-side "on"}
    :answers {"who opened the puppet door" grip-answer
              "how many fittings are on the loan shelf" fittings-answer
              "where is the loading mat" (fn [world] (at-item world mat.id))
              "where is the claim token" (fn [world] (at-item world token.id))}
    :village village))

(when (= __name__ "__main__")
  (run-story-check GripForTwo
    {"try-the-low-loop" [["Who opened the puppet door?" "Oded opened the puppet door himself"]
                         ["How many fittings are on the loan shelf?" (str (- loan-count 1))]
                         ["Where is the loading mat?" "on the dry edge of the step"]
                         ["Where is the claim token?" "at Small Parts Counter"]]
     "try-the-two-person-cue" [["Who opened the puppet door?" "Deniz opened the high handle"]
                               ["How many fittings are on the loan shelf?" (str loan-count)]
                               ["Where is the loading mat?" "on the dry edge of the step"]
                               ["Where is the claim token?" "at Small Parts Counter"]]}))
