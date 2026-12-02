"The Last Slot, a Storylisps adventure about keeping a neighbor's order."

(import random sys)
(import collections [Counter])
(import storylisps.adventures.runtime [AdventureSession Beat Entity])
(import storylisps.adventures.sampling [sample-one])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [at-item connected-story instance play-connected])

(setv village (Village)
      context "autumn-dusk"
      bay-marker (village.fact "lime-fold-shelter-trestle-bay-location-marker")
      route-card (village.fact "lime-fold-shelter-kit-route-card")
      shop (village.fact "littlefield-store")
      table (village.fact "littlefield-store-weighing-table")
      table-marker (village.fact "littlefield-store-weighing-table-place-marker")
      rack (village.fact "littlefield-store-empty-rack")
      peg (village.fact "littlefield-store-empty-rack-rack-peg")
      counter (village.fact "littlefield-store-side-counter")
      token (village.fact "littlefield-store-side-counter-claim-token")
      price-holder (village.fact "littlefield-store-kit-price-holder")
      shelter (village.one route-card.id "kept-at")
      bay (village.one bay-marker.id "kept-at")
      orchards (village.one shelter.id "street")
      birch (village.one shop.id "street")
      noel (village.one shop.id "stewards")
      tess (village.fact "tess-lark")
      docket "tess-order-docket"
      parcel "tess-shopping-bag"
      fixture-placements [[bay-marker bay] [route-card shelter] [table-marker table]
                          [peg rack] [token counter] [price-holder shop]]
      fixtures (lfor [item place] fixture-placements item.id))

(assert (= (bay.one "building") shelter.id))
(assert (in birch.id (orchards.targets "joins")))
(assert (in tess.id (noel.targets "neighbor")))
(assert (shop.allowed? "manage" noel.id))
(assert (token.allowed? "shift" noel.id))
(assert (= (.get token.fields "use") "claim"))
(for [[item place] fixture-placements]
  (assert (= (get (village.initial-placement item.id) 0) place.id))
  (assert (not (item.allowed? "take" tess.id))))

(defn shelf-status [world]
  (cond
    (= (.get world.positions parcel) peg.id)
      "Tess's order is hanging on the last peg. Noel is holding it for her."
    (in "counted-the-slots" world.story)
      "The last slot at the Empty Rack is free."
    True "Check the peg at the Empty Rack first."))

(defn sign-meaning [world]
  (if (in "counted-the-slots" world.story)
      "One space left to hold a paid order. It says nothing about the number of apples in the shop."
      "Read the small line on the sign and check the rack before you count on it."))

(defn bag-location [world]
  (if (= (.get world.positions parcel) peg.id)
    "The shopping bag is on the last peg at the Empty Rack."
    (at-item world parcel)))

(defn docket-location [world]
  (if (= (.get world.positions docket) parcel)
    "The docket is tucked into the shopping bag."
    (at-item world docket)))

(setv beats
  #((Beat "got-docket" "ask-order" tess.id
      (+ "\"Have you got a minute?\" Tess asks. She's holding her sewing bag upright between her knees, "
         "as if it might tip even there. \"I paid for three apples and a tin of tea at Littlefield this morning. "
         "I said I'd come back. Then Edna asked me to bring her the coat before her bus, and I only have two hands.\"\n"
         "She slips the folded docket between your fingers. \"If you have time, bring the apples here. "
         "If there's a place to hold them, leave them dry and tell Noel I'll come tomorrow. "
         "Don't let him think I forgot.\"")
      "Tess gave you her paid order docket and asked for a delivery or a dry hold."
      :pattern "ask ?thing about the order" :reveal #(#(docket "pack")))
    (Beat "checked-stop" "read-sign" route-card.id
      (+ "The card still hangs by the door. LIME FOLD SHELTER is printed at the top, and "
         (get shelter.fields "address") " appears in smaller letters underneath. The notice tacked beside it says "
         "the evening bus will stop here before turning onto " birch.name ". You check the outdoor signs "
         "through the glass. There's time to get to the shop and back if you know what you're doing.")
      "The route card confirmed where the bus would stop and which way the shop lay."
      :pattern "read ?thing" :after #("got-docket") :carry #(docket))
    (Beat "read-small-line" "read-sign" price-holder.id
      (+ "The " (price-holder.attribute "base" context) " holder shines at one corner where people lean in to read it. "
         "ONE LEFT is written in thick black pencil. A woman in the queue tells the person behind her that "
         "she should have come earlier. You bend to read the narrow line under the clip. "
         "It says PAID BAGS. There is a small arrow toward the Empty Rack.")
      "The small print pointed to the rack for paid bags."
      :pattern "read ?thing" :after #("checked-stop") :carry #(docket))
    (Beat "counted-the-slots" "check-slot" peg.id
      (+ "All the hooks except the one with the " (peg.attribute "base" context) " peg have a bag hanging from them. "
         "You check twice, because a sleeve that has slipped down over one hook looks like an opening at first. "
         "A girl beside you says, \"Mum thought the apples were gone.\"\n"
         "\"It's the space for leaving your shopping. There's one space left.\"\n"
         "She looks toward the queue. \"I'll go tell her. She's choosing a different pudding.\"")
      "Checking the peg cleared up what was scarce. One paid order could still be held."
      :pattern "check ?thing" :after #("read-small-line") :carry #(docket))
    (Beat "matched-docket" "match-order" table-marker.id
      (+ "You flatten Tess's docket on the " (table-marker.attribute "base" context)
         " marker. The same small green stripe shows on the docket and on the bag tucked beside the marker. "
         "Through a fold you see three apples and the end of a tea tin. One of the apples is lopsided. "
         "You remember Tess asking for the ones that will sit up on a saucer, so you check the stripe again. "
         "She told the clerk she didn't mind what shape they were going to be once they'd been cut.")
      "The color mark and the contents identified Tess's own paid shopping."
      :pattern "match the docket at ?thing" :after #("counted-the-slots") :carry #(docket)
      :reveal #(#(parcel table.id)))
    (Beat "agreed-collection" "ask-collection" noel.id
      (+ "Noel looks at the stripe, then at the door. \"I can see her through the shelter glass if I walk as far "
         "as the corner,\" he says. He turns the claim token over to show you the matching green mark. "
         "\"If you take this bag to her, keep hold of the folded bottom. If you'd rather save a walk, "
         "there's still one peg. Put her docket through the handle so I can see it from here. I'll keep the matching token.\"\n"
         "He glances at the front of the queue. \"I'll make that little line on the sign bigger after this. "
         "People should be told what they're waiting for.\"")
      "Noel checked the claim token and agreed to direct delivery or a hold with the docket."
      :pattern "ask ?thing about collection" :after #("matched-docket") :carry #(docket))
    (Beat "left-on-rack" "hold-order" peg.id
      (+ "You put the docket through the handle with the green stripe facing out, the way Noel asked. "
         "The hook takes the weight without shifting. You can still read Tess's name without touching anybody else's bag. "
         "From across the shop Noel lifts the matching token where you can see it.\n"
         "\"I've got her down for tomorrow. If she comes before I'm here, the next person can match it as easily as I can.\"")
      "Tess's paid order and docket were put on the last peg for pickup the next day."
      :pattern "hang the shopping bag on ?thing" :after #("agreed-collection") :carry #(parcel docket)
      :reveal #(#(parcel peg.id) #(docket parcel)) :group "order")
    (Beat "handed-to-tess" "deliver-order" tess.id
      (+ "Tess puts the sewing bag down long enough to look at the apples. She turns the odd one until it sits "
         "steadily in her palm. \"That one's Edna's,\" she says. \"She always gives me the handsome ones when she comes round. "
         "I want her to have one she can remember.\"\n"
         "You give her the folded docket back. She tucks it into the bag with the tea and asks you "
         "to hold the handles while she puts the strap over her other shoulder.")
      "Tess received the paid shopping and her docket at the shelter. The last rack slot stayed free."
      :pattern "give the shopping bag to ?thing" :after #("agreed-collection") :carry #(parcel docket)
      :reveal #(#(parcel tess.id) #(docket parcel)) :group "order")))

(setv LastSlot
  (connected-story "The Last Slot" bay.id
    (+ "It has been dark long enough for the shelter windows to start reflecting the people inside. "
       "At " (get shelter.fields "address") ", Tess sits under the little marker in Trestle Bay, checking and rechecking "
       "that the wrapped coat in her sewing bag has a name on it. You recognize her by the "
       (tess.attribute "scarf" context) " scarf. She catches your eye just as the lit doorway at Littlefield "
       "fills with people getting their shopping before the bus.")
    "Find Tess's paid order and decide whether to bring it to the shelter or have the store hold it."
    {"left-on-rack" #("reserved-at-the-rack"
                      "When the next customer asks about apples, Noel tells her to look at the fruit. The rack is for orders, and it's full now.")
     "handed-to-tess" #("delivered-to-tess"
                       "The bus lights pass across the window. Tess holds the sewing bag up where Edna will see it, and the apples have stopped rolling.")} beats
    :rooms [bay.id shelter.id orchards.id birch.id shop.id rack.id table.id counter.id]
    :cast {tess.id bay.id noel.id counter.id}
    :props (| (dfor [fixture place] fixture-placements fixture.id None) {docket None parcel None})
    :local {docket (Entity "item" "Tess's docket" #("docket" "tess docket")
                     "A signed till docket, folded twice. The clerk has put a green dash by the paid total.")
            parcel (Entity "item" "the shopping bag" #("shopping bag" "bag" "order")
                     "Tess's paid order. Three apples and a small tin of tea pull the paper in two directions.")}
    :aliases {noel.id #("noel") tess.id #("tess") route-card.id #("route card")
              bay-marker.id #("bay marker") table-marker.id #("table marker")
              price-holder.id #("price holder") peg.id #("peg") token.id #("claim token")}
    :fixtures fixtures
    :details
    {bay.id (+ "The " (bay-marker.attribute "base" context) " marker separates Trestle Bay from the queue by the door. "
               "There is room here for a bulky sewing bag to sit beside a pair of shoes.")
     shelter.id (+ "The route card hangs by the door of Lime Fold Shelter. A few drops leak all the way down "
                   "the glass before the wind smears them sideways. The exit sign points onto " orchards.name ".")
     orchards.id (+ "You step onto " orchards.name ". Blue light from the shelter makes a bar across the road, "
                    "then ends at a dry patch under the curb.")
     birch.id (+ "People have put their hoods up on " birch.name ". Someone holds the shop door open "
                 "long enough for the queue to step out of the rain.")
     shop.id (+ "The price holder at " (get shop.fields "address")
                 " says ONE LEFT in writing large enough to see past somebody's shoulder. "
                 "The smaller line is almost under the clip.")
     rack.id "The Empty Rack has a row of hooks for paid orders. The last peg looks brighter than the wood around it."
     table.id "The Weighing Table still smells of apple skins. The square marker on its corner has a small green stripe."
     counter.id "Noel stands at the Side Counter, where the claim token sits on the shelf in the light from the till."
     tess.id (+ "Tess has held her sewing bag upright so long that the " (tess.attribute "scarf" context)
                " scarf has left a line across her knees.")
     noel.id "Noel is filling in behind the counter. He writes orders in the same square numbers he uses on route sheets."
     bay-marker.id "The marker makes a small place to wait clear of the boarding line."
     route-card.id "The route card shows the shelter's real street. A new note below it gives the evening bus detour."
     price-holder.id "The holder clips the bottom of the handwritten sign, just below the large black number."
     peg.id "The end of the peg has a shallow cut where it can catch the handle of a paper bag."
     table-marker.id "A green stripe on this marker identifies the batch of orders that has already been paid for."
     token.id "A token with a green mark. It's an example of what the clerk looks for when matching a claim, not stock for customers to take."}
    :answers {"where is the shopping bag" bag-location
              "where is the docket" docket-location
              "is the last slot free" shelf-status
              "what does one left mean" sign-meaning}
    :village village))

(defn verify-route [ending]
  (setv game (AdventureSession (instance LastSlot)))
  (defn turn [command expected]
    (setv reply (game.turn command))
    (assert (in expected reply) #(command expected reply))
    (print (+ "> " command "\n" reply "\n")))
  (print (+ (game.look) "\n"))
  (turn "Where is the shopping bag?" "haven't found")
  (turn "Is the last slot free?" "Check the peg")
  (turn "Examine the bay marker." "boarding line")
  (turn "Ask Tess about the order." "three apples")
  (turn "Go to 46 Orchard Bank." "route card")
  (turn "Take the route card." "belongs where it is")
  (turn "Read the route card." "46 Orchard Bank")
  (turn "Go to Orchard Bank." "Blue light")
  (turn "Go to Birch Walk." "hoods up")
  (turn "Go to 48 Birch Walk." "ONE LEFT")
  (turn "Read the price holder." "PAID BAGS")
  (turn "Go to Empty Rack." "last peg")
  (turn "Check the peg." "one space left")
  (turn "What does one left mean?" "One space left to hold a paid order")
  (turn "Go to Littlefield Store." "small")
  (turn "Go to Weighing Table." "apple skins")
  (turn "Match the docket at the table marker." "small green stripe")
  (turn "Take the shopping bag." "pick up")
  (turn "Where is the shopping bag?" "carrying")
  (turn "Go to Littlefield Store." "ONE LEFT")
  (turn "Go to Side Counter." "claim token")
  (turn "Take the claim token." "belongs where it is")
  (turn "Ask Noel about collection." "one peg")
  (if (= ending "reserved-at-the-rack")
    (do
      (turn "Go to Littlefield Store." "ONE LEFT")
      (turn "Go to Empty Rack." "last peg")
      (turn "Hang the shopping bag on the peg." "I've got her down for tomorrow")
      (turn "Where is the shopping bag?" "on the last peg")
      (turn "Is the last slot free?" "Tess's order is hanging")
      (assert (= (get game.world.positions parcel) peg.id)))
    (do
      (turn "Go to Littlefield Store." "ONE LEFT")
      (turn "Go to Birch Walk." "hoods up")
      (turn "Go to Orchard Bank." "Blue light")
      (turn "Go to Lime Fold Shelter." "route card")
      (turn "Go to Trestle Bay." "marker")
      (turn "Give the shopping bag to Tess." "That one's Edna's")
      (turn "Where is the shopping bag?" "Tess Lark has")
      (turn "Is the last slot free?" "is free")
      (assert (= (get game.world.positions parcel) tess.id))))
  (turn "What solved the problem?" (if (= ending "reserved-at-the-rack") "last peg" "stayed free"))
  (turn "Where is the docket?" "tucked into the shopping bag")
  (assert (= (get game.world.positions docket) parcel))
  (assert (= (get game.world.positions token.id) counter.id))
  (assert (= game.world.ending ending)))

(defn verify-sampler []
  (setv rng (random.Random 21912)
        endings (Counter (gfor _ (range 40) (get (sample-one LastSlot rng None "story") "ending"))))
  (assert (= (set endings) #{"reserved-at-the-rack" "delivered-to-tess"}) endings)
  (print (dict endings)))

(when (= __name__ "__main__")
  (cond
    (= (cut sys.argv 1 None) ["--play"]) (play-connected LastSlot)
    (= (cut sys.argv 1 None) ["--check-sampler"]) (verify-sampler)
    True (do (verify-route "reserved-at-the-rack")
             (verify-route "delivered-to-tess")
             (verify-sampler))))
