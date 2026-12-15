"A clear handoff at the bakehouse delivery step."
(import sys)
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item play-connected])
(setv village (Village) step (village.fact "mill-bakehouse-delivery-step") mat (village.fact "mill-bakehouse-delivery-step-grip-mat")
      shop (village.fact "mill-bakehouse") mara (village.fact "mara-venn") salim (village.fact "salim-dari")
      elin (village.fact "elin-venn") street (village.one shop.id "street")
      tray "delivery-roll-tray" bag "delivery-roll-bag" bag2 "delivery-second-bag" card "delivery-count-card" bench "delivery-wait-bench")
(assert (= (get shop.fields "access") "public"))
(assert (= (get step.fields "access") "public"))
(assert (= (step.one "building") shop.id))
(assert (= (mat.one "owner") shop.id))
(assert (shop.allowed? "manage" salim.id))
(assert (in mara.id (shop.targets "workers")))
(assert (in mara.id (elin.targets "parent")))
(setv entry-room street.id anchor-facts #("mill-bakehouse-delivery-step" "mill-bakehouse-delivery-step-grip-mat" "mill-bakehouse" "mara-venn" "salim-dari" "elin-venn" "miller-row"))
(defn outcome [w]
 (cond (in "one-finished" w.story) "Mara handed the four rolls to Elin in one bag after a grip test. The tray is free."
       (in "two-finished" w.story) "Mara handed Elin two pairs in separate turns. The tray held the waiting pair until the second handoff."
       True "The rolls have not yet been handed to Elin."))
(defn count-answer [w] (if (in "counted" w.story) "The order has four rolls, counted as two pairs before the handoff." "The group has not yet checked the roll count."))
(setv story-type
 (connected-story "Four Rolls at the Step" street.id
  "At Mill Bakehouse, Mara has four rolls for Elin to take home. The public Delivery Step is the agreed handoff place. Salim can keep a tray there while they count. Elin can carry all four in one bag after a grip test, or make two handoffs with two rolls at a time. The second plan takes longer but makes each carry lighter."
  "Count the order, test the handoff space, and choose a carry Elin agrees to."
  {"one-finished" #("one-bag" "Elin received four rolls in one checked bag.") "two-finished" #("two-pairs" "Elin received two pairs in separate handoffs.")}
  #((Beat "heard" "ask-order" mara.id
      "Mara says the order is four rolls for Elin. ‘I can bring them to the public Delivery Step on a tray. The grip mat belongs at the step and we will leave it alone.’ Salim says he can hold the tray while they count. Elin wants to try how the bag feels before agreeing to carry everything at once."
      "Mara offered four rolls at the public step and will leave the grip mat in place." :pattern "ask ?thing about the order")
    (Beat "move" "walk-step" mara.id
      "Mara leads you, Elin, and Salim to the public Delivery Step. Salim sets a tray at the side, clear of the doorway and the fixed grip mat. Mara brings the four rolls on it. Elin has an empty bag and a count card. The group can work here without moving the mat or entering any staff area."
      "The rolls and empty bag are at the public step, with the mat and door clear." :after #("heard") :reveal #(#(mara.id step.id) #(salim.id step.id) #(elin.id step.id) #(tray step.id) #(bag step.id) #(card step.id) #(bench step.id)) :pattern "walk to the step with ?thing")
    (Beat "counted" "count-rolls" tray
      "Mara points to two rolls, then two more. Elin counts four and writes two pairs on the card. Salim repeats the count without moving the tray. ‘If we hand them over in two turns, we can check each pair,’ he says. Mara says the same card can confirm all four in one bag. No roll has changed hands yet."
      "The group counted four rolls as two pairs before the handoff." :after #("move") :pattern "count the rolls on ?thing")
    (Beat "space" "check-space" salim.id
      "Salim stands beside the tray while Elin practices stepping to the handoff place with the empty bag. A passerby can reach the door and the grip mat remains uncovered. Mara asks Elin where she wants to receive the rolls. Elin points to the clear side of the step, not the middle of the doorway."
      "The group found a handoff position clear of the doorway and grip mat." :after #("counted") :pattern "check the handoff space with ?thing")
    (Beat "ask-mat-detail" "ask-mat-detail" salim.id
      "Salim says the mat belongs to the bakehouse and is at the public Delivery Step. It helps mark a place for a firm step, but the group will not move it to make space for the tray. Elin walks beside it and checks that her bag does not cover the mat. The public door remains usable."
      "The bakehouse grip mat stays in place and uncovered." :after #("space") :pattern "ask ?thing about the grip mat")
    (Beat "ask-count-detail" "ask-count-detail" mara.id
      "Mara says two pairs make the four easy to check in either plan. If Elin uses one bag, the pairs can still be counted before the handoff. If she uses two turns, each pair can be confirmed separately. The count card records the order, not a promise about who must carry it."
      "Two pairs help check four rolls in either plan." :after #("space") :pattern "ask ?thing why two pairs")
    (Beat "ask-grip-detail" "ask-grip-detail" elin.id
      "Elin says she wants to lift a bag slightly and set it down before carrying it away. She will not know from someone else’s guess how the handles feel in her hands. Mara agrees to wait for Elin’s answer and to change plans if the grip is uncomfortable. Salim can keep the tray steady during the test."
      "Elin will decide whether a full bag feels manageable." :after #("space") :pattern "ask ?thing about testing the grip")
    (Beat "ask-wait-detail" "ask-wait-detail" salim.id
      "Salim can remain at the step with the second pair if Elin chooses two handoffs. The tray will stay to the side and he will not leave the rolls unattended in the doorway. Mara asks him to say when he has the tray before she turns to Elin. He agrees to answer aloud so each person knows who is holding what."
      "Salim agreed to hold the second pair if the group chooses two turns." :after #("space") :pattern "ask ?thing about waiting with a pair")
    (Beat "ask-space-detail" "ask-space-detail" mara.id
      "Mara walks from the bakery door to the clear side of the public step with an empty tray. A passerby can still use the door and the grip mat. Elin points to where she can receive a bag without standing in the middle. They keep the rolls on the tray until the group has chosen a carry plan."
      "The tray and handoff place leave the door and mat clear." :after #("space") :pattern "ask ?thing about the doorway")
    (Beat "ask-bag-detail" "ask-bag-detail" elin.id
      "Elin checks that the empty bag opens wide enough for the rolls without squeezing them. She wants to feel the handles once the order is inside, not rely only on how the empty bag feels. Mara agrees to support the bag while loading and to release it only after Elin says she has the handles."
      "Elin will check the loaded handles before carrying." :after #("space") :pattern "ask ?thing about the bag")
    (Beat "ask-two-detail" "ask-two-detail" mara.id
      "Mara explains that two handoffs use two bags, one pair in each. Elin can lift each bag separately, though carrying both at once still means the combined weight of four rolls. Salim can wait with the second pair until Elin is ready. The group will not call the whole load lighter merely because it is divided."
      "Two bags make separate lifts lighter, not the total order lighter." :after #("space") :pattern "ask ?thing about separate bags")
    (Beat "ask-tray-detail" "ask-tray-detail" salim.id
      "Salim shows where the tray can sit level beside the step. It holds the waiting rolls while Mara and Elin confirm a handoff. Afterward he will take it back rather than leaving it across the public path. Elin asks him to wait until the count is complete; Salim agrees."
      "Salim will keep the tray level and return it after the count." :after #("space") :pattern "ask ?thing about the tray")
    (Beat "ask-return-detail" "ask-return-detail" elin.id
      "Elin asks if choosing one bag prevents changing to two after the grip test. Mara says the test is a chance to decide; if it feels wrong, they can divide the rolls before the final handoff. Salim confirms he can wait if that happens. They will not rush Elin because a first plan was named."
      "Elin may change to two handoffs if the full bag grip fails." :after #("space") :pattern "ask ?thing about a change of plan")
    (Beat "ask-order-detail" "ask-order-detail" mara.id
      "Mara points to the two pairs on the card. A mark can be made when Elin confirms each handoff, but no one should mark a pair as received just because it was placed on the tray. Elin agrees to say the count back. Salim likes having a clear difference between prepared and handed over."
      "The card distinguishes rolls prepared from rolls received." :after #("space") :pattern "ask ?thing what the card records")
    (Beat "ask-owner-detail" "ask-owner-detail" mara.id
      "Mara is a worker at the bakehouse and brought the four rolls for Elin’s order. Salim manages the bakehouse and agreed to help with the tray. The visitor may assist with the plan but does not take rolls on their behalf. Elin will accept each handoff herself."
      "Mara handles the order, Salim helps, and Elin receives it." :after #("space") :pattern "ask ?thing who handles the order")
    (Beat "ask-light-detail" "ask-light-detail" elin.id
      "Elin says a bag of two is easier for one lift than a bag of four, but two handoffs take more time and a second person must wait. She does not claim the two bags together weigh less than the four rolls. Mara asks her to choose based on how the actual handles and lifts feel."
      "Elin understands the trade between separate lifts and waiting time." :after #("space") :pattern "ask ?thing what lighter means")
    (Beat "choice" "ask-choice" elin.id
      "Elin says she can try all four in one bag, but wants to set it down if the grip feels wrong. Two pairs would make each carry lighter, though someone must wait with the second pair. Salim offers to keep the tray for the second turn if needed. Mara asks Elin to choose after the space check, not while the rolls are already in her hands."
      "Elin can choose one checked bag or two lighter handoffs with Salim waiting." :after #("space") :pattern "ask ?thing about carrying the rolls")
    (Beat "one-choice" "choose-one" elin.id
      "Elin chooses one bag, with permission to change to two turns if the grip test fails. Mara places the four rolls in the bag while Salim holds the tray steady. Elin takes the handles only after Mara says she has released them. The group checks that no roll is left on the tray."
      "Elin chose one bag and the group prepared a grip test." :after #("choice") :group "carry" :reveal #(#(bag elin.id)) :pattern "choose one bag with ?thing")
    (Beat "one-test" "test-grip" elin.id
      "Elin lifts the bag a little, sets it down, and checks the handles in both hands. ‘I can hold it without squeezing the rolls,’ she says. Mara asks whether she wants to try the lighter plan instead. Elin chooses the single bag. Salim checks the card: all four are accounted for."
      "Elin tested the one-bag grip and confirmed she wants to carry it." :after #("one-choice") :pattern "test the bag grip with ?thing")
    (Beat "one-finished" "finish-one" mara.id
      "Mara confirms that Elin has the bag before releasing the order. Elin carries the four rolls away together. Salim takes the empty tray back and leaves the grip mat where it was. The single carry saves a second handoff, but Elin has accepted the full bag's weight after testing it."
      "Elin received one checked bag of four; Salim took back the empty tray." :after #("one-test") :reveal #(#(bag elin.id) #(tray salim.id) #(card mara.id)) :pattern "finish the one bag handoff with ?thing")
    (Beat "two-choice" "choose-pairs" elin.id
      "Elin chooses two lighter handoffs. Mara puts the first pair in one bag and Salim keeps the second pair on the tray, clear of the step. Elin checks the first two against the card. This plan uses more time and needs Salim to stay until the second turn."
      "Elin chose two pairs, and Salim agreed to wait with the second pair." :after #("choice") :group "carry" :reveal #(#(bag elin.id) #(tray salim.id)) :pattern "choose two pairs with ?thing")
    (Beat "two-test" "handoff-first" mara.id
      "Mara gives Elin the first pair and says ‘two’. Elin confirms before moving the bag to the clear bench. Salim keeps the other pair on the tray; no one treats the first handoff as the whole order. Mara places an empty second bag by the tray and points to the remaining two marks on the card."
      "Elin received the first pair while Salim held the remaining pair." :after #("two-choice") :reveal #(#(bag2 step.id)) :pattern "receive the first pair from ?thing")
    (Beat "two-finished" "finish-pairs" salim.id
      "Salim brings the second pair to Mara, who puts them in the second bag and hands it to Elin. Elin counts two and two: four in all. The two-turn plan took longer, but each lift was lighter. Salim takes back the empty tray, Mara keeps the completed count card, and the public step remains clear."
      "Elin received both pairs; Salim took back the empty tray." :after #("two-test") :reveal #(#(bag elin.id) #(bag2 elin.id) #(tray salim.id) #(card mara.id)) :pattern "finish the two pair handoff with ?thing"))
  :rooms [street.id step.id] :cast {mara.id street.id salim.id street.id elin.id street.id}
  :props {mat.id None tray None bag None bag2 None card None bench None}
  :local {tray (Entity "feature" "the roll tray" #("tray") "A tray holding the four rolls for the handoff.") bag (Entity "item" "the roll bag" #("bag") "Elin's bag for the rolls.") bag2 (Entity "item" "the second roll bag" #("second bag") "A separate bag for the second pair of rolls.") card (Entity "item" "the roll count card" #("card") "Four rolls shown as two pairs.") bench (Entity "feature" "the clear side bench" #("bench") "A temporary place for the bag away from the doorway.")}
  :fixtures [mat.id tray bag bag2 card bench] :aliases {mara.id #("mara") salim.id #("salim") elin.id #("elin") step.id #("delivery step")}
  :answers {"how were the rolls handed over" outcome "how many rolls were counted" count-answer "where is the roll bag" (fn [w] (at-item w bag)) "where is the roll tray" (fn [w] (at-item w tray))} :village village))
(setv walkthroughs {"one-finished" #("ask mara about the order" "walk to the step with mara" "go to delivery step" "count the rolls on tray" "check the handoff space with salim" "ask elin about carrying the rolls" "choose one bag with elin" "test the bag grip with elin" "finish the one bag handoff with mara")
 "two-finished" #("ask mara about the order" "walk to the step with mara" "go to delivery step" "count the rolls on tray" "check the handoff space with salim" "ask elin about carrying the rolls" "choose two pairs with elin" "receive the first pair from mara" "finish the two pair handoff with salim")})
(setv optional-walkthroughs {"two-finished" #("ask mara about the order" "walk to the step with mara" "go to delivery step" "count the rolls on tray" "check the handoff space with salim" "ask salim about the grip mat" "ask mara why two pairs" "ask elin about testing the grip" "ask salim about waiting with a pair" "ask mara about the doorway" "ask elin about the bag" "ask mara about separate bags" "ask salim about the tray" "ask elin about a change of plan" "ask mara what the card records" "ask mara who handles the order" "ask elin what lighter means" "ask elin about carrying the rolls" "choose two pairs with elin" "receive the first pair from mara" "finish the two pair handoff with salim")})
(when (and (= __name__ "__main__") (in "--play" sys.argv)) (play-connected story-type))
