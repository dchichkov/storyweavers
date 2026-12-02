"The Time to Cool. Tari learns when a roll can travel and when the table is ready."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [at-item connected-story])
(import storylisps.village.checks.replay [run-story-check])

(setv village (Village)
      tari (village.fact "tari-day")
      will (village.fact "will-day")
      abel-home (village.fact "primrose-29-primrose-road")
      abel (village.fact "abel-nunn")
      blythe-home (village.fact "primrose-31-low-meadow")
      blythe (village.fact "blythe-pope")
      bakery (village.fact "primrose-cake-shop")
      rack (village.fact "primrose-cake-shop-cooling-rack")
      peg (village.fact "primrose-cake-shop-cooling-rack-rack-peg")
      spike (village.fact "primrose-cake-shop-order-spike")
      sacha (village.one bakery.id "stewards")
      home (village.one tari.id "home")
      rose (village.one home.id "street")
      prim (village.one bakery.id "street")
      meadow (village.one blythe-home.id "street")
      period "spring-afternoon"
      table "bakery-sharing-table"
      test-slip "dry-paper-test-strip"
      early-roll "first-dry-roll"
      second-roll "second-sharing-roll"
      third-roll "third-sharing-roll"
      parcel "blythes-dry-paper-parcel"
      counter-slip "one-early-pickup-order"
      share-slip "three-at-the-table-order")

(assert (= (will.one "home") home.id))
(assert (in will.id (tari.targets "housemate")))
(assert (= (tari.one "works-at") bakery.id))
(assert (= (get tari.fields "role") "baker"))
(assert (= (abel.one "home") abel-home.id))
(assert (= (get abel.fields "role") "watchmaker"))
(assert (= (blythe.one "home") blythe-home.id))
(assert (bakery.allowed? "manage" sacha.id))
(assert (not (peg.allowed? "shift" tari.id)))
(assert (peg.allowed? "shift" sacha.id))
(assert (= (village.initial-placement peg.id) #(rack.id "shelf")))
(for [place [rack spike]]
  (assert (= (place.one "building") bakery.id))
  (assert (= (get place.fields "access") "public")))
(for [[here next-street] [[rose prim] [prim meadow]]]
  (assert (in next-street.id (here.targets "joins"))))

(defn readiness-answer [world]
  (cond
    (and (= (.get world.positions early-roll) parcel) (= (.get world.positions parcel) blythe.id)
         (= (.get world.positions second-roll) (.get world.positions third-roll) rack.id))
      "Blythe took one dry wrapped roll. The other two stayed on the rack."
    (and (= (.get world.positions early-roll) (.get world.positions second-roll)
            (.get world.positions third-roll) table)
         (= (.get world.positions blythe.id) (.get world.positions will.id) bakery.id))
      "The three rolls were ready together, and Blythe and Will had a place to share them."
    True "The order isn't ready to collect yet."))

(defn paper-answer [world]
  (if (= (.get world.positions test-slip) spike.id)
    "One roll left the test paper dry. The test didn't say the table was ready."
    "The paper test hasn't been done yet."))

(setv TimeToCool
  (connected-story
    "The Time to Cool" home.id
    "You're Tari Day. Three rolls from the morning batch are on the cooling rack. Will asked when you could bring them to the table. Blythe wants to know when she could take one home. You gave both of them the same answer. Now Will is standing by the door asking you which question you thought he'd asked."
    "Check when a roll can go in paper. Decide whether Blythe takes one first or everyone waits to share."
    {"hand-over-one-dry-roll" #("one-wrapped-and-two-still-cooling" "Blythe feels the bottom of the bag once and nods. Will takes a look at the other two. He doesn't ask what time they'll be ready until Blythe is out of the doorway.")
     "bring-the-three-to-the-table" #("three-rolls-ready-together" "Abel waits until Will has taken his napkin off the last place. Blythe says one is enough when you're on your own, but three is the right number to set out today.")}
    #((Beat "hear-wills-question" "find-out-what-the-table-needs" will.id
        "Will says he can carry the rolls, but the last time you told him they were ready he turned up before there was anywhere to sit. He wants to know which end of the table to leave clear for Blythe. You tell him you'll ask her rather than put her in the same place she sat last time."
        "Will distinguished a ready table from a ready bread order."
        :reveal #(#(will.id bakery.id)) :pattern "ask ?thing what he meant by ready")
      (Beat "ask-abel-about-the-wait" "compare-time-and-a-test" abel.id
        "Abel says how long it took him to walk past the shop and back. “That tells me when I left,” he says. “You'll have to look at the bread to tell me what changed.” He gives you a dry strip of paper to try. He says he'll come to the shop after he puts his coat on."
        "Abel proposed checking actual paper readiness rather than assuming a time was enough."
        :after #("hear-wills-question")
        :reveal #(#(test-slip "pack") #(abel.id bakery.id)) :pattern "ask ?thing when time is enough")
      (Beat "ask-what-blythe-prefers" "listen-at-the-low-meadow-door" blythe.id
        "Blythe says she'd carry one if you have to keep the others on the rack. She'd also like to stay if everybody can sit together. “Don't tell me the table's set just because there's a roll I can take,” she says. She puts her little shopping bag by the door and comes with you."
        "Blythe agreed to either an early individual pickup or a shared table later."
        :after #("ask-abel-about-the-wait") :reveal #(#(blythe.id bakery.id))
        :pattern "ask ?thing which kind of ready she wants")
      (Beat "mark-the-two-orders" "separate-pickup-and-serving" spike.id
        "At the order spike, Sacha holds two places on the stack with a finger. You read back the difference. One wrapped roll could go out alone when it won't wet the paper. A shared order needs three rolls ready and a clear place for each person."
        "Sacha and Tari distinguished the two conditions on the order stack."
        :after #("ask-what-blythe-prefers") :pattern "compare the two orders at ?thing")
      (Beat "try-the-first-roll-on-paper" "use-the-cool-rack" peg.id
        (+ "Sacha checks the " (peg.attribute "hue" period) " rack peg and lets you move the first roll onto the dry strip for a moment. "
           "When you lift it, the strip lifts clean and still feels dry. The other two are still on their side of the rack. "
           "You pin the test strip beside the orders and wait until Sacha puts the peg back.")
        "Tari tested one roll on paper and Sacha kept control of the rack peg."
        :after #("mark-the-two-orders") :carry #(test-slip)
        :reveal #(#(test-slip spike.id)) :pattern "test one roll on paper by ?thing")
      (Beat "choose-the-first-pickup" "wrap-the-tested-roll" spike.id
        "You tell Sacha the first roll can go now. They mark one on the order spike. You put that roll in a fresh paper bag, leave the other two where they are, and bring the bag out where Blythe can reach the top."
        "Tari wrapped the dry first roll and recorded the partial pickup."
        :after #("try-the-first-roll-on-paper") :group "serving-method"
        :reveal #(#(counter-slip spike.id) #(early-roll parcel) #(parcel "pack"))
        :pattern "mark one wrapped pickup at ?thing")
      (Beat "hand-over-one-dry-roll" "give-blythe-her-own-order" blythe.id
        "Blythe takes the bag by the fold. You tell her the other two are still waiting and she asks whether you want her to take the whole bag home. “Only that one,” you say. You let her tip the mouth just far enough to see the roll she came for."
        "Blythe received the single tested roll while the two remaining portions stayed on the rack."
        :after #("choose-the-first-pickup") :carry #(parcel)
        :reveal #(#(parcel blythe.id)) :pattern "hand the single roll to ?thing")
      (Beat "choose-to-set-a-table" "make-a-place-for-all-three" will.id
        "You ask Will to help make room for Abel and Blythe. He clears the table and puts one place where Blythe says she can see the door. Sacha clips the shared order up at the spike. You leave the first roll on the rack until you can test the other two."
        "Will set three places and Sacha posted the order to serve the batch together."
        :after #("try-the-first-roll-on-paper") :group "serving-method"
        :reveal #(#(share-slip spike.id)) :pattern "set the shared table with ?thing")
      (Beat "bring-the-three-to-the-table" "serve-the-complete-order" rack.id
        "The next two rolls both leave the clean paper dry when you check them. You bring all three over at once. Will lets Blythe choose her place before he takes anything, and Abel waits for you to finish putting the rolls down before he asks about the first test."
        "Tari tested and served all three rolls at the table Will had set."
        :after #("choose-to-set-a-table")
        :reveal #(#(early-roll table) #(second-roll table) #(third-roll table)) :pattern "serve all three after checking ?thing"))
    :rooms [home.id rose.id prim.id abel-home.id meadow.id blythe-home.id bakery.id rack.id spike.id]
    :cast {will.id home.id abel.id abel-home.id blythe.id blythe-home.id sacha.id bakery.id}
    :props {peg.id None table bakery.id test-slip None early-roll rack.id second-roll rack.id third-roll rack.id
            parcel None counter-slip None share-slip None}
    :local {table (Entity "feature" "the bakery sharing table" #("table") "Three people can make room for a plate here.")
            test-slip (Entity "item" "the dry test strip" #("test paper") "It stayed dry after the first roll sat on it.")
            early-roll (Entity "item" "the first roll" #() "This one was dry enough for the first paper test.")
            second-roll (Entity "item" "the second roll" #() "It was still on the rack after the first test.")
            third-roll (Entity "item" "the third roll" #() "It was still on the rack after the first test.")
            parcel (Entity "item" "Blythe's roll bag" #("bag") "Room for one roll and a fold she can hold.")
            counter-slip (Entity "item" "the partial pickup slip" #() "One roll to go. Two more on the rack.")
            share-slip (Entity "item" "the shared order slip" #() "Wait for all three and a clear table.")}
    :aliases {will.id #("will") abel.id #("abel") blythe.id #("blythe")}
    :details {bakery.id "Tari can prepare orders at the public cake shop on Primrose Road."}
    :fixtures [peg.id test-slip early-roll second-roll third-roll parcel counter-slip share-slip]
    :open-holders {table "on" parcel "in"}
    :answers {"which rolls were ready to serve" readiness-answer
              "what did the paper tell us" paper-answer
              "where is the cooling peg" (fn [world] (at-item world peg.id))}
    :village village))

(when (= __name__ "__main__")
  (run-story-check TimeToCool
    {"hand-over-one-dry-roll" [["Which rolls were ready to serve?" "Blythe took one dry wrapped roll"]
                               ["What did the paper tell us?" "One roll left the test paper dry"]
                               ["Where is the cooling peg?" "at Cooling Rack"]]
     "bring-the-three-to-the-table" [["Which rolls were ready to serve?" "three rolls were ready together"]
                                     ["What did the paper tell us?" "The test didn't say the table was ready"]
                                     ["Where is the cooling peg?" "at Cooling Rack"]]}))
