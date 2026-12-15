"Lia checks a price card before the next customer."
(import sys)
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item play-connected])
(setv village (Village) dairy (village.fact "milk-row-dairy") rail (village.fact "milk-row-dairy-price-rail")
      clip (village.fact "milk-row-dairy-price-rail-spring-clip") lia (village.fact "lia-kent")
      mel (village.fact "mel-kent") bina (village.fact "bina-gray") street (village.one dairy.id "street")
      old "price-old-card" new "price-new-card" note "price-check-note")
(assert (= (get dairy.fields "access") "public"))
(assert (= (get rail.fields "access") "public"))
(assert (= (rail.one "building") dairy.id))
(assert (dairy.allowed? "manage" lia.id))
(assert (= (clip.one "owner") dairy.id))
(assert (clip.allowed? "shift" lia.id))
(assert (in lia.id (mel.targets "parent")))
(assert (in bina.id (lia.targets "neighbor")))
(setv entry-room street.id anchor-facts #("milk-row-dairy-price-rail" "milk-row-dairy-price-rail-spring-clip" "milk-row-dairy" "lia-kent" "mel-kent" "bina-gray" "milk-row"))
(defn outcome [w]
 (cond (in "new-finished" w.story) "Lia replaced the old card with the checked price for today. Mel tested that a customer can read it."
       (in "ask-finished" w.story) "Lia removed the old card and left a note asking customers to ask her for today's checked price."
       True "The old price card has not yet been changed."))
(defn evidence [w] (if (in "checked-price" w.story) "Lia's current list gives two for the item today; the card on the rail still shows the earlier price of three." "Lia has not yet checked today's list against the old card."))
(setv story-type
 (connected-story "The Card for Today" street.id
  "At Milk Row Dairy, Mel notices that a card on the public Price Rail says three for an item. Lia thinks today's list says two. Bina is waiting to buy one. Lia can replace the card after checking, or take the old card down and tell customers the price herself while a new card is made. The first plan takes writing time now; the second needs Lia to be available for questions."
  "Compare the two records, ask Lia to make the change, and let Bina check the result."
  {"new-finished" #("new-card" "The checked price is on the rail.") "ask-finished" #("ask-lia" "The old card is down and customers can ask Lia.")}
  #((Beat "heard" "ask-card" mel.id
      "Mel points through the door. ‘The card says three. Lia said she thought today's list said two.’ Bina asks which number she should use. Lia says she manages the dairy and will check the list before changing a price. She invites everyone to the public Price Rail and asks Mel not to move the shop's clip."
      "Mel found a possible difference; Lia will check before changing the card." :pattern "ask ?thing about the card")
    (Beat "enter" "accept-invite" lia.id
      "Lia leads the group into the public dairy and to the Price Rail. Its spring clip belongs to the shop; Lia can shift it, while Mel and Bina leave it alone. The old card remains on the rail for the check. Lia brings the current list and a blank card to the nearby table."
      "The group reached the public rail; Lia kept control of the shop clip." :after #("heard") :reveal #(#(lia.id rail.id) #(mel.id rail.id) #(bina.id rail.id) #(old rail.id) #(new rail.id) #(note rail.id)) :pattern "accept the invitation from ?thing")
    (Beat "checked-price" "check-list" lia.id
      "Lia compares today's list with the rail card. The current list gives two for this item today; the old card says three. She points to the item name on both so no one compares two different things. Bina sees the dates: the rail card is from an earlier day. Lia says the old card must not remain as today's price."
      "Lia checked that the same item has today's price of two and an old card showing three." :after #("enter") :pattern "check the price list with ?thing")
    (Beat "ask-clip-detail" "ask-clip-detail" lia.id
      "Lia points to the spring clip on the public Price Rail. It belongs to the dairy, and she can shift it to change a card. Mel asks if she can take it to the table. Lia says she will handle it herself and bring the paper over. The group can read the cards without moving the clip."
      "Lia will handle the dairy clip herself." :after #("checked-price") :pattern "ask ?thing about the clip")
    (Beat "ask-old-detail" "ask-old-detail" mel.id
      "Mel shows Bina the old card and its date. “I saw three, then Lia said she thought it had changed.” Bina asks if Mel knew which number was right at that point. “No,” Mel says. “That is why I asked.” Lia thanks her for checking instead of changing the card from memory."
      "Mel noticed a difference but did not guess which record was current." :after #("checked-price") :pattern "ask ?thing about the old card")
    (Beat "ask-list-detail" "ask-list-detail" lia.id
      "Lia reads the item name and today’s date on her current list. The number beside the item is two. Mel points to the same item name on the older card, which says three. Bina checks both names herself. They are comparing the same item, not two things that merely sit near each other."
      "The list and card name the same item." :after #("checked-price") :pattern "ask ?thing about the list")
    (Beat "ask-date-detail" "ask-date-detail" mel.id
      "Mel points to the earlier date on the rail card. She asks if an old card is always wrong. Lia says the date alone does not prove that; the current list gives the number for today. Here the two numbers differ, so the old card cannot stay up as today’s price. Bina says she can now see why Lia checked both."
      "The date helps identify the old card; today’s list supplies the current number." :after #("checked-price") :pattern "ask ?thing about the date")
    (Beat "ask-buy-detail" "ask-buy-detail" bina.id
      "Bina wants the price before choosing whether to buy. She does not need the group to make that choice for her. Lia says either plan can give her the checked number, two, but the rail should not continue to show three as today’s price. Bina agrees to check the result before deciding."
      "Bina wants an right price before deciding to buy." :after #("checked-price") :pattern "ask ?thing about buying")
    (Beat "ask-write-detail" "ask-write-detail" mel.id
      "Mel offers to write the item and number. Lia says she can make the new card herself and Mel can check it against the list. Mel asks to include today’s date so a reader can tell it from the old card. Lia agrees and leaves the blank card separate until the group chooses that plan."
      "Mel will check the item, number, and date if Lia writes a replacement." :after #("checked-price") :pattern "ask ?thing about writing a card")
    (Beat "ask-speak-detail" "ask-speak-detail" lia.id
      "Lia can tell customers the checked price if she removes the old card. She says a note should name who to ask, and she must actually remain available. Bina asks what happens if Lia must leave. Lia says she will ask another person to take over or put up the checked card before going."
      "A spoken answer plan requires Lia or an agreed replacement to be available." :after #("checked-price") :pattern "ask ?thing about answering")
    (Beat "ask-path-detail" "ask-path-detail" bina.id
      "Bina steps back from the rail and checks that another customer can pass. Mel moves her bag to the side. Lia can reach the clip without leaning over either of them. The group keeps the cards on the table until Lia decides what to put on the rail."
      "The group left the public path and rail clear." :after #("checked-price") :pattern "ask ?thing about the shop path")
    (Beat "ask-mistake-detail" "ask-mistake-detail" lia.id
      "Lia asks Mel to read a practice card with the wrong number. Mel compares it to the list and points to the difference. Lia thanks her and leaves the practice card on the table. A check is useful because a person can catch and correct a mistake before a customer needs it."
      "Mel practiced checking a number against the current list." :after #("checked-price") :pattern "ask ?thing about a wrong number")
    (Beat "ask-time-detail" "ask-time-detail" lia.id
      "Lia says writing and checking a new card will take a little time now. An ask note can go up sooner, but answering each customer takes attention later. Bina can wait for either plan. Mel says the group should choose the work Lia can actually do, not pretend the faster first step has no later cost."
      "A new card takes time now; spoken answers need Lia later." :after #("checked-price") :pattern "ask ?thing about the time")
    (Beat "ask-answer-detail" "ask-answer-detail" lia.id
      "Lia practices saying the item and its price together: “This one is two today.” Bina asks if that answer applies to every item on the rail. Lia says no and points to the named item on the list. Mel agrees the note should not make a number for one item sound like a price for everything."
      "Lia will name the item with its checked price." :after #("checked-price") :pattern "ask ?thing how she will answer")
    (Beat "ask-later-detail" "ask-later-detail" lia.id
      "Lia will keep the old card away from the rail after taking it down. Mel asks whether it should be put away immediately. Lia says she can keep it with old papers if useful, but it must not be mixed with today’s card. The important change for Bina is that the earlier three no longer appears as the current price."
      "The old card will be kept away from the current rail." :after #("checked-price") :pattern "ask ?thing where the old card goes")
    (Beat "ask-bina" "ask-bina" bina.id
      "Bina says she can wait while Lia writes a new card, but wants to know the price before deciding to buy. Mel suggests removing the old card immediately. Lia agrees: she can either put up a checked replacement now or leave a note asking people to ask her until the new card is ready."
      "Bina wants the checked price before deciding, and Lia can replace or remove the old card." :after #("checked-price") :pattern "ask ?thing what she needs")
    (Beat "choice" "ask-choice" lia.id
      "Lia says both plans begin with her taking down the old card. A replacement lets a customer read the price without finding her, but takes writing time now. An ‘ask Lia’ note is quicker to put up, but she must be available to answer. Mel offers to check the writing from a customer's place."
      "Lia can replace the card or remove it and answer the price in person." :after #("ask-bina") :pattern "ask ?thing about the two plans")
    (Beat "new-choice" "choose-new" lia.id
      "Lia takes down the old card herself and writes a new one: the item name, two, and today's date. Mel checks each part against the current list. Bina waits nearby. The old card goes into Lia's hand, separate from the new one, so it cannot be clipped up again by mistake."
      "Lia removed the old card and wrote a checked replacement." :after #("choice") :group "card" :reveal #(#(old lia.id) #(new rail.id)) :pattern "choose a new card with ?thing")
    (Beat "new-test" "test-card" mel.id
      "Mel stands where a customer would read the rail. The number is clear, but her hand covers the date when she holds the card. Lia clips it herself at the clear place. Mel steps back and reads the item, two, and today's date without touching the clip. Bina checks the same words against Lia's list."
      "Mel and Bina checked the replacement card from a customer's place." :after #("new-choice") :pattern "test the new card with ?thing")
    (Beat "new-finished" "finish-new" lia.id
      "Lia leaves the checked card on the rail and keeps the old one away from it. Bina reads two for the item and can decide whether to buy. Mel says the date helps her tell which card is current. Lia spent time writing now, but customers can read the price without having to find her."
      "The new price card is visible and the old card is with Lia." :after #("new-test") :reveal #(#(old lia.id) #(new rail.id)) :pattern "finish the new card with ?thing")
    (Beat "ask-choice" "choose-ask" lia.id
      "Lia takes down the old card herself and puts up a note: ‘Ask Lia for today's price.’ Mel checks that the note does not show the old three. Bina asks Lia and hears the checked price, two. Lia agrees to remain available until the new card is written."
      "Lia removed the old card and offered the checked price in person." :after #("choice") :group "card" :reveal #(#(old lia.id) #(note rail.id)) :pattern "choose to ask lia with ?thing")
    (Beat "ask-test" "test-question" bina.id
      "Bina reads the note and asks Lia for the price. Lia answers two and points to the current list when Bina asks how she checked. Mel confirms that no old number remains on the rail. The note works for Bina, but Lia must keep listening for other customers who need the answer."
      "Bina tested the spoken answer and Mel checked the old number is gone." :after #("ask-choice") :pattern "test the question with ?thing")
    (Beat "ask-finished" "finish-ask" lia.id
      "Lia keeps the old card away from the rail and stays ready to answer. Bina knows the price is two and can decide whether to buy. Mel leaves the blank replacement card with Lia for later. The rail has a clear question note rather than a number, so the plan depends on Lia being available."
      "The old card is down; Lia will answer until a new card is ready." :after #("ask-test") :reveal #(#(old lia.id) #(note rail.id) #(new lia.id)) :pattern "finish the ask plan with ?thing"))
  :rooms [street.id dairy.id rail.id] :cast {lia.id street.id mel.id street.id bina.id street.id}
  :props {clip.id None old None new None note None}
  :local {old (Entity "item" "the old price card" #("old card") "An earlier card showing three for the item.") new (Entity "item" "the new price card" #("new card") "A card for today's checked price.") note (Entity "item" "the ask note" #("note") "A note asking customers to ask Lia for the price.")}
  :fixtures [clip.id old new note] :aliases {lia.id #("lia") mel.id #("mel") bina.id #("bina") rail.id #("price rail")}
  :answers {"what is on the rail" outcome "what did lia check" evidence "where is the old card" (fn [w] (at-item w old)) "where is the new card" (fn [w] (at-item w new))} :village village))
(setv walkthroughs {"new-finished" #("ask mel about the card" "accept the invitation from lia" "go to milk row dairy" "go to price rail" "check the price list with lia" "ask bina what she needs" "ask lia about the two plans" "choose a new card with lia" "test the new card with mel" "finish the new card with lia")
 "ask-finished" #("ask mel about the card" "accept the invitation from lia" "go to milk row dairy" "go to price rail" "check the price list with lia" "ask bina what she needs" "ask lia about the two plans" "choose to ask lia with lia" "test the question with bina" "finish the ask plan with lia")})
(setv optional-walkthroughs {"new-finished" #("ask mel about the card" "accept the invitation from lia" "go to milk row dairy" "go to price rail" "check the price list with lia" "ask lia about the clip" "ask mel about the old card" "ask lia about the list" "ask mel about the date" "ask bina about buying" "ask mel about writing a card" "ask lia about answering" "ask bina about the shop path" "ask lia about a wrong number" "ask lia about the time" "ask lia how she will answer" "ask lia where the old card goes" "ask bina what she needs" "ask lia about the two plans" "choose a new card with lia" "test the new card with mel" "finish the new card with lia")})
(when (and (= __name__ "__main__") (in "--play" sys.argv)) (play-connected story-type))
