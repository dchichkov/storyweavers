"The Weight of the Lid. Asha finds out how much of the donation can go in the pan."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [at-item connected-story])
(import storylisps.village.checks.replay [run-story-check])

(setv village (Village)
      store (village.fact "dock-leaf-food-store")
      scale (village.fact "dock-leaf-food-store-donation-scale")
      weight (village.fact "dock-leaf-food-store-donation-scale-check-weight")
      stock (village.fact "dock-leaf-food-store-stock-check")
      marker (village.fact "dock-leaf-food-store-stock-check-location-marker")
      lids (village.fact "dock-leaf-food-store-lid-shelf")
      slip (village.fact "dock-leaf-food-store-lid-shelf-stock-slip")
      inventory (village.fact "dock-leaf-food-store-kit-inventory-board")
      barber (village.fact "northmere-barber-shop")
      chair (village.fact "northmere-barber-shop-waiting-chair")
      orla (village.one store.id "stewards")
      aled (village.one barber.id "stewards")
      asha (village.one orla.id "child")
      basin (village.one store.id "street")
      lane (village.one barber.id "street")
      number-of-lids (get slip.fields "count")
      weight-shelf "donation-check-weight-shelf"
      stock-ledge "checked-donation-ledge"
      lid-ledge "lid-counting-ledge"
      board-ledge "donation-inventory-ledge"
      check-pan "clean-scale-pan"
      divided "shelf-for-two-shares"
      whole "shelf-for-one-kitchen-tin"
      original "donated-oat-tin"
      old-lid "original-tin-lid"
      replacement "lighter-matched-tin-lid"
      first-pot "light-portion-pot"
      second-pot "heavy-portion-pot"
      first-lid "light-pot-lid"
      second-lid "heavy-pot-lid"
      first-half "first-300-grams-oats"
      second-half "second-300-grams-oats"
      collection "asha-collection-note"
      net 600
      half 300
      old-tare 240
      new-tare 220
      first-tare 130
      second-tare 170)

(assert (= (get asha.fields "age") 14))
(assert (= (asha.one "parent") orla.id))
(assert (in aled.id (orla.targets "neighbor")))
(assert (= (get store.fields "access") "staff"))
(assert (= (get barber.fields "access") (get chair.fields "access") "public"))
(assert (= (chair.one "building") barber.id))
(assert (in lane.id (basin.targets "joins")))
(assert (= number-of-lids 12))
(assert (= net (* 2 half)))
(for [place [scale stock lids]]
  (assert (= (place.one "building") store.id))
  (assert (= (get place.fields "access") "staff")))
(for [[item place slot use] [[weight scale "shelf" "weigh"] [marker stock "shelf" "mark"]
                            [slip lids "shelf" "count"] [inventory store "hook" "list"]]]
  (assert (= (item.one "owner") store.id))
  (assert (= (village.initial-placement item.id) #(place.id slot)))
  (assert (= (get item.fields "use") use))
  (assert (in orla.id (get item.permissions "shift"))))

(defn food-answer [world]
  (cond
    (and (= (.get world.positions first-half) first-pot)
         (= (.get world.positions second-half) second-pot)
         (= (.get world.positions first-lid) first-pot)
         (= (.get world.positions second-lid) second-pot)
         (= (.get world.positions first-pot) (.get world.positions second-pot) divided))
      f"Two shares have {half} grams of oats each. With their lids on they read {(+ first-tare half)} and {(+ second-tare half)} grams on the scale."
    (and (= (.get world.positions first-half) (.get world.positions second-half) original)
         (= (.get world.positions replacement) original)
         (= (.get world.positions original) whole))
      f"The kitchen tin has all {net} grams together. With its lighter lid it reads {(+ new-tare net)} grams."
    True "Orla hasn't weighed and labelled the chosen containers yet."))

(defn appointment-answer [world]
  (if (and (= (.get world.positions collection) aled.id)
           (or (in "hand-over-two-pickups" world.story) (in "pass-on-the-kitchen-pickup" world.story)))
    "Aled has the collection note at the Waiting Chair, and Asha made it back before her trim."
    "Aled is still keeping Asha's place at the Waiting Chair."))

(setv WeightOfTheLid
  (connected-story
    "The Weight of the Lid" chair.id
    "You're Asha Finn. You're early for your trim, and Aled is still tidying the chair. Orla has asked whether you can help with a tin of donated oats before he calls you back. The person who brought it wrote EIGHT HUNDRED AND FORTY on a piece of tape. It is stuck across the lid, so you can't see what was weighed."
    "Work out what the oats alone weigh and leave a useful collection note before your appointment."
    {"hand-over-two-pickups" #("two-equal-scoops" "Aled reads the two different weights before he reads the two equal ones. He puts his thumb over the totals and tries again. “Right. One of these people is carrying more tin.” Then he asks if you're ready to move to the other chair.")
     "pass-on-the-kitchen-pickup" #("one-tin-for-the-pot" "Aled taps the word OATS on your note, then the name of the kitchen. “I'll tell them what goes in the pot first.” He puts the note by his bag and shakes the cape out for your turn.")}
    #((Beat "ask-about-the-wait" "keep-the-haircut-place" aled.id
        "Aled puts the comb down on a clean cloth. “You're early. Go ask Orla whether the oats are going to two households or the one kitchen. Leave me a note when you get back. I'll keep the waiting chair clear and call you when the sweep is done.”"
        "Aled agreed to keep Asha's appointment while she helped Orla."
        :pattern "ask ?thing how long you have")
      (Beat "read-the-donation" "ask-to-check-the-tin" orla.id
        "Orla lets you come to Stock Check at 46 Basin Edge and moves its marker to the checked ledge. She lifts the inventory board off its hook and writes TIN OF OATS, WEIGHT TO CHECK. “Two people coming on foot could each take half. The soup kitchen asked if we can keep one measured tin together instead.”"
        "Orla supervised Asha at the staff store and marked the donation awaiting its net weight."
        :after #("ask-about-the-wait")
        :reveal #(#(marker.id stock-ledge) #(inventory.id board-ledge) #(orla.id scale.id) #(original stock-ledge))
        :pattern "ask ?thing what the donation can be used for")
      (Beat "weigh-the-oats" "check-the-scale-and-lid" orla.id
        (+ "Orla checks the Donation Scale with its check weight and returns the weight to the shelf. She puts the closed tin on next. "
           (str (+ net old-tare)) " grams, as the tape says. She empties the oats into a clean liner for a moment and weighs the same empty tin with its lid. "
           (str old-tare) " grams. You write down the difference before she puts the oats back.")
        "Orla checked the scale and found the measured difference between the closed tin and the contents."
        :after #("read-the-donation")
        :reveal #(#(weight.id weight-shelf) #(original check-pan) #(orla.id lids.id))
        :pattern "weigh the lid and oats with ?thing")
      (Beat "check-the-lid-stock" "find-the-fitted-lids" orla.id
        (+ "At Lid Shelf Orla takes her stock slip down and checks all " (str number-of-lids)
           " lids. She finds two that fit the small pots and a lighter one that fits the old tin. She weighs the empty containers closed. “I can make equal shares by the inside weight. Or I can use this lighter lid and write down exactly what the kitchen is getting.”")
        "Orla matched the lids and checked container weights before the split or bulk preparation."
        :after #("weigh-the-oats")
        :reveal #(#(slip.id lid-ledge) #(first-pot lid-ledge) #(second-pot lid-ledge)
                   #(first-lid lid-ledge) #(second-lid lid-ledge) #(replacement lid-ledge))
        :pattern "ask ?thing to check which lids fit")
      (Beat "make-two-equal-shares" "weigh-the-contents-in-halves" orla.id
        (+ "“Do the two shares.” Orla measures " (str half) " grams into each pot and snaps on its own lid. The lighter pot now reads "
           (str (+ first-tare half)) ". The heavy one reads " (str (+ second-tare half))
           ". You copy both gross weights below OATS: 300 EACH on the inventory board and write a note for Aled. The two pots go side by side for collection.")
        "Orla filled and closed equal-net pots. Asha recorded both gross weights and where to collect them."
        :after #("check-the-lid-stock") :group "donation-choice"
        :reveal #(#(first-half first-pot) #(second-half second-pot) #(first-lid first-pot) #(second-lid second-pot)
                   #(first-pot divided) #(second-pot divided) #(collection "pack"))
        :pattern "make two equal shares with ?thing")
      (Beat "hand-over-two-pickups" "leave-the-two-pickup-note" aled.id
        "You come back to the Waiting Chair and give Aled the note. He says one person will come before the other, so he puts a separate tick beside each pickup space. You show him which figures are the weight of the actual food."
        "Aled received instructions for the two separately collected equal portions."
        :after #("make-two-equal-shares") :carry #(collection)
        :reveal #(#(collection aled.id)) :pattern "give ?thing the two pickup weights")
      (Beat "close-the-kitchen-tin" "keep-the-oats-together" orla.id
        (+ "“Keep it one tin for the kitchen.” Orla replaces the old lid with the lighter one and weighs the closed tin again. The scale reads "
           (str (+ new-tare net)) ". The oats haven't changed. You write OATS: " (str net)
           " on the inventory board, beside the new total. Orla sets the whole tin ready for the kitchen pickup while you copy the note for Aled.")
        "Orla kept the full measured contents together and fitted the lighter lid for the kitchen."
        :after #("check-the-lid-stock") :group "donation-choice"
        :reveal #(#(old-lid lid-ledge) #(replacement original) #(original whole) #(collection "pack"))
        :pattern "close one kitchen tin with ?thing")
      (Beat "pass-on-the-kitchen-pickup" "leave-the-kitchen-note" aled.id
        "Back at the Waiting Chair, Aled is brushing the last hair off its arm. You hand him the note for one pickup. “The outside got lighter,” you tell him. “The kitchen gets all six hundred.” He sets it apart from the haircuts."
        "Aled received the one-tin kitchen pickup note before Asha's trim."
        :after #("close-the-kitchen-tin") :carry #(collection)
        :reveal #(#(collection aled.id)) :pattern "give ?thing the kitchen pickup weight"))
    :rooms [chair.id barber.id lane.id basin.id store.id stock.id scale.id lids.id]
    :cast {aled.id chair.id orla.id stock.id}
    :props {weight.id weight-shelf marker.id None slip.id None inventory.id None
            weight-shelf scale.id stock-ledge stock.id lid-ledge lids.id board-ledge stock.id check-pan scale.id
            divided stock.id whole stock.id original stock.id old-lid original replacement None
            first-pot None second-pot None first-lid None second-lid None first-half original second-half original collection None}
    :local {weight-shelf (Entity "feature" "the check weight shelf" #("shelf") "Orla keeps the reference weight here.")
            stock-ledge (Entity "feature" "the checked ledge" #("ledge") "Orla lines donations up here for checking.")
            lid-ledge (Entity "feature" "the lid counting ledge" #("ledge") "There is room to match lids without mixing them.")
            board-ledge (Entity "feature" "the inventory ledge" #("ledge") "Asha can see the difference between the two weights here.")
            check-pan (Entity "feature" "the clean weighing pan" #("pan") "Orla uses it for checks and closed containers.")
            divided (Entity "feature" "the two-share shelf" #("shelf") "Both small pots have a place.")
            whole (Entity "feature" "the kitchen shelf" #("shelf") "A tall tin can stay upright here.")
            original (Entity "item" "the donated oat tin" #("tin") "The lid contributed to the first scale reading.")
            old-lid (Entity "item" "the old heavy lid" #("lid") "Its weight is included in the original tare.")
            replacement (Entity "item" "the lighter fitted lid" #("lid") "This one fits the donated tin.")
            first-pot (Entity "item" "the light small pot" #("pot") "It weighs 130 grams empty with its lid.")
            second-pot (Entity "item" "the heavy small pot" #("pot") "It weighs 170 grams empty with its lid.")
            first-lid (Entity "item" "the light pot's lid" #("lid") "It was matched on the shelf.")
            second-lid (Entity "item" "the heavy pot's lid" #("lid") "The rim closes on the heavier pot.")
            first-half (Entity "item" "the first half of the oats" #() "Three hundred grams of oats.")
            second-half (Entity "item" "the second half of the oats" #() "Three hundred grams of oats.")
            collection (Entity "item" "Asha's pickup note" #("note") "Aled can read the food weight separately.")}
    :open-holders {weight-shelf "on" stock-ledge "on" lid-ledge "on" board-ledge "on" check-pan "on" divided "on" whole "on"
                   original "in" first-pot "in" second-pot "in"}
    :fixtures [weight.id marker.id slip.id inventory.id original old-lid replacement first-pot second-pot
               first-lid second-lid first-half second-half collection]
    :details {chair.id "Aled has kept the Waiting Chair clear for Asha's appointment."
              barber.id "The public barber shop is open at 48 Northmere Lane."
              store.id "Orla is supervising your visit to the staff food store."}
    :answers {"what did the oats weigh" food-answer
              "did asha make her appointment" appointment-answer
              "where is the lid stock slip" (fn [world] (at-item world slip.id))
              "where is the pickup note" (fn [world] (at-item world collection))}
    :village village))

(when (= __name__ "__main__")
  (run-story-check WeightOfTheLid
    {"hand-over-two-pickups" [["What did the oats weigh?" "300 grams of oats each"]
                              ["What did the oats weigh?" "430 and 470 grams on the scale"]
                              ["Did Asha make her appointment?" "made it back before her trim"]
                              ["Where is the lid stock slip?" "on the lid counting ledge"]]
     "pass-on-the-kitchen-pickup" [["What did the oats weigh?" "all 600 grams together"]
                                  ["What did the oats weigh?" "it reads 820 grams"]
                                  ["Did Asha make her appointment?" "Aled has the collection note"]
                                  ["Where is the pickup note?" "Aled Pond has Asha's pickup note"]]}))
