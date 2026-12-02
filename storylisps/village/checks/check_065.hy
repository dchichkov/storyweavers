"The Last Two Tickets. Nia can see a shadow show with Meg or give someone else a seat."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [at-item connected-story])
(import storylisps.village.checks.replay [run-story-check])

(setv village (Village)
      bell (village.fact "eastgate-needle-room-cloth-window-desk-bell")
      bench-key (village.fact "eastgate-needle-room-kit-bench-key")
      office (village.fact "market-box-office")
      token-slot (village.fact "market-box-office-token-slot")
      token-marker (village.fact "market-box-office-token-slot-location-marker")
      tray (village.fact "market-box-office-ticket-tray")
      scoop (village.fact "market-box-office-ticket-tray-sorting-scoop")
      shutter (village.fact "market-box-office-closed-shutter")
      shutter-marker (village.fact "market-box-office-closed-shutter-location-marker")
      inventory (village.fact "market-box-office-kit-inventory-board")
      shop (village.one bench-key.id "kept-at")
      window (village.one bell.id "kept-at")
      meg (village.one shop.id "stewards")
      jem (village.one office.id "stewards")
      nia (village.fact "nia-gray")
      avenue (village.one shop.id "street")
      market (village.one office.id "street")
      bell-shelf "cloth-window-shelf"
      key-hook "needle-bench-key-hook"
      fitting "loose-bench-fitting"
      scoop-shelf "ticket-scoop-shelf"
      tally "ticket-tally-ledge"
      token-counter "token-counter"
      shutter-counter "shutter-counter"
      reserved "late-collection-envelope"
      public "available-ticket-pocket"
      first-ticket "left-ticket"
      second-ticket "right-ticket")

(assert (= (get shop.fields "access") (get office.fields "access") "staff"))
(assert (= (window.one "building") shop.id))
(assert (in meg.id (nia.targets "parent")))
(assert (in market.id (avenue.targets "joins")))
(for [place [token-slot tray shutter]]
  (assert (= (place.one "building") office.id)))
(for [[item owner place slot use keeper] [[bell shop window "shelf" "ring" meg]
                                         [bench-key shop shop "hook" "adjust" meg]
                                         [token-marker office token-slot "shelf" "mark" jem]
                                         [scoop office tray "shelf" "sort" jem]
                                         [shutter-marker office shutter "shelf" "mark" jem]
                                         [inventory office office "hook" "list" jem]]]
  (assert (= (item.one "owner") owner.id))
  (assert (= (village.initial-placement item.id) #(place.id slot)))
  (assert (= (get item.fields "use") use))
  (assert (in keeper.id (get item.permissions "shift"))))

(defn ticket-answer [world]
  (cond
    (= (.get world.positions first-ticket) (.get world.positions second-ticket) reserved)
      "Jem put both seats in the late collection envelope. Nia and Meg can collect them together."
    (and (= (.get world.positions first-ticket) "pack")
         (= (.get world.positions second-ticket) public))
      "Nia has the left seat. Jem put the right seat back up for someone waiting."
    True "The last two tickets are still being sorted."))

(defn pickup-answer [world]
  (cond
    (!= (.get world.positions shutter-marker.id) shutter-counter)
      "Jem hasn't moved the marker over from the shelf yet."
    (= (.get world.positions second-ticket) reserved)
      "The Closed Shutter marker points to the flap for late collections. Say your names before the goose scene starts."
    (= (.get world.positions second-ticket) public)
      "There is a free seat on the board. Use the Token Slot while Jem is still taking tokens."
    True "The Closed Shutter marker is at the flap. Jem hasn't put any tickets there."))

(setv LastTwoTickets
  (connected-story
    "The Last Two Tickets" window.id
    "You're Nia Gray. The shadow show has a goose that can pick a handkerchief clean out of an actor's pocket. Meg promised to come and watch you spot how it works. You have enough tokens for two seats, but behind the Cloth Window the fitting bench gives a little wooden knock every time Meg leans on it."
    "Find out whether to hold a pair for late pickup or let somebody else use a seat right away."
    {"keep-the-pair" #("two-seats-in-the-dark" "From the flap you can see the long opening bird on the rehearsal sheet. You and Meg will miss that one. You put a finger on the letter G farther down the sheet and decide to let her spot the goose first.")
     "split-the-pair" #("one-seat-left-open" "The girl in the red coat looks up when Jem calls. “That's the seat beside mine,” you say, showing her your number. She stops counting, closes both hands around her change, and comes up to the slot.")}
    #((Beat "ring-for-meg" "ring-once" bell.id
        "Meg said you could ring once if she was under the bench and couldn't see the window. You do. Her arm comes out first, with a hand covered in dust. “Something's slack. I can't leave it for the next person like this. Find out if they'll let you in after the first bird.”"
        "Nia used the Cloth Window bell with permission and learned Meg needed to finish the bench."
        :reveal #(#(meg.id shop.id)) :pattern "ring ?thing once")
      (Beat "check-the-bench" "ask-about-fitting" meg.id
        "Meg takes the Needle Room's bench key off its hook and fits it to the loose bolt below the edge. She shows you the second leg by lifting it a finger's width. “Both sides have worked loose. I'll come to the show if they can hold us a pair. You'll see more if you go ahead.”"
        "Meg started adjusting the bench and offered to join Nia if Jem could keep a pair."
        :after #("ring-for-meg") :reveal #(#(bench-key.id fitting))
        :pattern "ask ?thing how long the bench will take")
      (Beat "count-the-tickets" "ask-to-check-tickets" jem.id
        "Jem uses the sorting scoop at the Ticket Tray to separate the brass tokens from the paper stubs. Two tickets for the back row were put aside together. They put the scoop back on its shelf and hand you the loose stubs to see the numbers. “Side by side. A girl just asked me if she could have one if they hadn't both gone.”"
        "Jem sorted loose tokens and found two adjacent tickets still available."
        :after #("check-the-bench") :reveal #(#(first-ticket tray.id) #(second-ticket tray.id) #(jem.id office.id))
        :pattern "ask ?thing to count the remaining tickets")
      (Beat "check-the-board" "ask-about-closing" jem.id
        "Jem lifts the inventory board from its hook and chalks the two numbers under AVAILABLE. “I'll make one run over with everybody who has a ticket. After that you can collect a pair at the little flap, but they'll have to keep the aisle quiet until the first bird is gone.”"
        "Jem updated the board and explained the cost of waiting for the pair."
        :after #("count-the-tickets") :reveal #(#(inventory.id tally) #(jem.id token-slot.id))
        :pattern "ask ?thing when the door closes")
      (Beat "check-the-token-slot" "follow-the-slot-marker" jem.id
        "Jem sets the Token Slot marker on the counter edge instead of its shelf. “Straight in here if it's one seat now. For two late seats, come look at the collection flap before you say yes.” Beyond the counter, a girl in a red coat is counting the change in her palm."
        "Jem marked the open slot for ordinary ticket payments."
        :after #("check-the-board") :reveal #(#(token-marker.id token-counter) #(jem.id shutter.id))
        :pattern "ask ?thing how to pay for a seat")
      (Beat "check-the-collection" "read-the-shutter" jem.id
        "Jem takes down the Closed Shutter marker and stands it beside the little flap. “If you come late, tell me both names through this. Then wait until I can walk you round in the dark. I can hold two over here, or you can use the slot and I'll sell the other to the girl.”"
        "Jem marked the late collection flap and offered Nia the two pickup arrangements."
        :after #("check-the-token-slot") :reveal #(#(shutter-marker.id shutter-counter))
        :pattern "ask ?thing about the late collection flap")
      (Beat "keep-the-pair" "save-both-seats" jem.id
        "“Please put Meg's name next to mine.” Jem slips the tickets into the envelope behind the flap and rubs both numbers off the board. You look toward the hall where they're already testing the light. There should still be time to help Meg hold the bench steady."
        "Jem reserved both tickets at the collection flap so Nia and Meg could sit together."
        :after #("check-the-collection") :group "seat-choice"
        :reveal #(#(first-ticket reserved) #(second-ticket reserved)) :pattern "ask ?thing to save both seats")
      (Beat "choose-one-seat" "choose-the-left-seat" jem.id
        "“I'll have the left one if you offer her the right,” you say. Jem takes the right-hand ticket back to the public pocket below the board. You put the token for the other seat where they showed you and hear it strike the bottom of the slot."
        "Nia paid for one seat and Jem released the right seat for another visitor."
        :after #("check-the-collection") :group "seat-choice"
        :reveal #(#(second-ticket public) #(jem.id token-slot.id)) :pattern "ask ?thing to offer the other seat")
      (Beat "split-the-pair" "collect-the-left-ticket" jem.id
        "Jem hands you the left ticket at the Token Slot. Before you turn away you ask them to say where the spare seat is, so the girl in the red coat will know it can be bought. You have a whole bird's entrance to remember for Meg."
        "Nia collected the paid ticket in time to join the first arrivals."
        :after #("choose-one-seat") :reveal #(#(first-ticket "pack"))
        :pattern "collect the left ticket from ?thing"))
    :rooms [window.id shop.id avenue.id market.id office.id token-slot.id tray.id shutter.id]
    :cast {meg.id window.id jem.id tray.id}
    :props {bell.id bell-shelf bench-key.id key-hook token-marker.id token-slot.id scoop.id scoop-shelf
            shutter-marker.id shutter.id inventory.id None bell-shelf window.id key-hook shop.id fitting shop.id
            scoop-shelf tray.id tally office.id token-counter token-slot.id shutter-counter shutter.id
            reserved shutter.id public office.id first-ticket None second-ticket None}
    :local {bell-shelf (Entity "feature" "the Cloth Window shelf" #("shelf") "The bell is within reach from the waiting side.")
            key-hook (Entity "feature" "the key hook" #("hook") "Meg keeps the key for the fitting bench here.")
            fitting (Entity "feature" "the loose bench fitting" #("fitting") "The key sits in a bolt under the edge.")
            scoop-shelf (Entity "feature" "the scoop shelf" #("shelf") "Jem keeps the scoop here so the handle cannot catch the stubs.")
            tally (Entity "feature" "the tally ledge" #("ledge") "The inventory board faces the aisle from here.")
            token-counter (Entity "feature" "the counter edge" #("counter") "Jem stands the marker where the open slot can be found.")
            shutter-counter (Entity "feature" "the little flap" #("flap") "The shutter can stay down while Jem uses this flap.")
            reserved (Entity "feature" "the late collection envelope" #("envelope") "Jem checks the name before handing someone a ticket.")
            public (Entity "feature" "the available ticket pocket" #("pocket") "Unreserved tickets go here until someone buys them.")
            first-ticket (Entity "item" "the left seat ticket" #("left ticket") "A seat at the end of the pair.")
            second-ticket (Entity "item" "the right seat ticket" #("right ticket") "A seat next to the left one in the back row.")}
    :open-holders {bell-shelf "on" key-hook "on" fitting "in" scoop-shelf "on" tally "on"
                   token-counter "on" shutter-counter "on" reserved "in" public "in"}
    :fixtures [bell.id bench-key.id token-marker.id scoop.id shutter-marker.id inventory.id first-ticket second-ticket]
    :details {shop.id "Meg has asked you to wait beside the fitting bench while she checks the legs."
              office.id "Jem is allowing you behind the counter to see where late collections work."
              shutter.id "The shutter is down. There is a separate flap next to it."}
    :answers {"who has the last two tickets" ticket-answer
              "how do people collect a ticket" pickup-answer
              "where is the bench key" (fn [world] (at-item world bench-key.id))
              "where is the sorting scoop" (fn [world] (at-item world scoop.id))}
    :village village))

(when (= __name__ "__main__")
  (run-story-check LastTwoTickets
    {"keep-the-pair" [["Who has the last two tickets?" "both seats in the late collection envelope"]
                      ["How do people collect a ticket?" "Say your names before the goose scene starts"]
                      ["Where is the bench key?" "in the loose bench fitting"]]
     "split-the-pair" [["Who has the last two tickets?" "right seat back up for someone waiting"]
                       ["How do people collect a ticket?" "Use the Token Slot"]
                       ["Where is the sorting scoop?" "on the scoop shelf"]]}))
