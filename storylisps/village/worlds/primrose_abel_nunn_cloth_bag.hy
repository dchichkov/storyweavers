"Abel's bag meets a gift wider than the road to Blythe."
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      bag (v.fact "abel-nunn-cloth-bag")
      abel (v.fact "abel-nunn")
      tari (v.fact "tari-day")
      blythe (v.fact "blythe-pope")
      home (v.fact "primrose-29-primrose-road")
      road (v.fact "primrose-road")
      meadow (v.fact "low-meadow")
      table "gift-arrangement-table"
      ledge "gift-arrangement-ledge"
      stand "gift-arrangement-stand"
      tray "gift-arrangement-tray"
      packet "gift-arrangement-packet")

(assert (= (bag.one "owner") abel.id))
(assert (and (= (bag.attribute "base") "cloth")
             (= (bag.attribute "size") "small")
             (bag.allowed? "shift" abel.id)))
(assert (and (= (get abel.fields "pronouns") "he")
             (= (get tari.fields "pronouns") "he")
             (= (get blythe.fields "pronouns") "she")))
(assert (and (in tari.id (abel.targets "neighbor"))
             (in blythe.id (abel.targets "neighbor"))))
(assert (and (= (get home.fields "access") "family")
             (= (road.attribute "access") "open")
             (in meadow.id (road.targets "joins"))))

(setv entry-room road.id
      anchor-facts #("abel-nunn-cloth-bag" "abel-nunn" "tari-day"
                     "blythe-pope" "primrose-29-primrose-road"
                     "primrose-road" "low-meadow"))

(defn bag-place [w] (at-item w bag.id))
(defn tray-place [w] (at-item w tray))
(defn packet-place [w] (at-item w packet))
(defn blythe-place [w] (at-item w blythe.id))

(defn test-state [w]
  (cond
    (in "clear-bag" w.story)
      "Abel tried the wide tray against the bag. It would not fit. Tari has since taken the seed packet out of the bag."
    (in "try-fit" w.story)
      "Abel tried the wide tray against the bag. It would not fit; the seed packet is in the bag."
    True "Abel has not tried the tray against the bag yet."))

(defn travel-plan [w]
  (cond
    (in "set-meadow" w.story)
      "Abel brought the tray to Low Meadow and set it on the low stand."
    (in "send-abel" w.story)
      "Abel has gone to Low Meadow with the tray. Blythe was already there."
    (in "lift-tray" w.story)
      "Abel has lifted the tray. He plans to bring it to Blythe on Low Meadow."
    (in "choose-abel" w.story)
      "Abel plans to bring the tray to Blythe. The choice itself did not move it."
    (in "set-ledge" w.story)
      "Blythe came to Primrose Road, where Abel set the tray on the ledge for her."
    (in "invite-blythe" w.story)
      "Blythe has gone to Primrose Road. Abel plans to set the tray on the ledge there."
    (in "choose-blythe" w.story)
      "The plan is to invite Blythe to Primrose Road. She has not yet been invited to travel."
    True "Neither way has been chosen."))

(setv story-type
 (connected-story
  "Abel's Bag and the Wide Green Gift"
  road.id
  "A green leaf pops out over the edge of a wide wooden tray. Abel catches it before it folds under his small tan cloth bag. Tari has brought the tray onto a table on Primrose Road. It is a gift for Blythe, who is on Low Meadow, and Abel had planned to carry it to her in his bag. The tray is much wider than the bag looks."
  "Try the arrangement, find out what Blythe wants, and help the gift reach her."
  {"meadow-end" #("gift-on-low-meadow" "The green gift is on the low stand beside Blythe.")
   "road-end" #("gift-on-primrose-road" "The green gift is on the ledge beside Blythe.")}
  #(
   (Beat "spread-bag" "spread-bag" abel.id
    "Abel sets his bag on the table beside the tray and opens its round mouth. The cloth smells slightly of wood. ‘I brought this from home for the trip,’ he says. ‘I thought the gift might go in standing up.’ Tari raises his hands beside the tray, a good deal farther apart than the mouth of the bag."
    "Abel opened his own bag beside the gift."
    :reveal #(#(bag.id table))
    :pattern "open the bag with ?thing")

   (Beat "hear-gift" "hear-gift" tari.id
    "Tari points to the little green plants in the long wooden tray. ‘For Blythe. She said she likes a line of green where she can see it.’ He has set a packet of seeds beside them as part of the gift. He wants the plants to arrive upright, with their loose soil still around their roots, not in someone's shoes."
    "Tari explained the plants and seed packet."
    :after #("spread-bag")
    :pattern "hear about the gift from ?thing")

   (Beat "try-fit" "try-fit" abel.id
    "You hold the bag open while Abel tries one end of the tray against its mouth. The cloth pulls tight long before the other end can follow. A leaf brushes his sleeve. He sets the tray flat again, then slips the seed packet into the bag; that part fits. ‘I was thinking of the packet, not the tray,’ he says."
    "The tray failed to fit; Abel put the packet in the bag."
    :after #("hear-gift")
    :reveal #(#(packet bag.id))
    :pattern "try the tray with ?thing")

   (Beat "clear-bag" "clear-bag" tari.id
    "Tari takes the packet back out and sets it beside the tray. ‘If the packet goes with the plants, Blythe can decide what to do with it,’ he says. He holds one end of the tray steady while you test the other. The wood is light enough for two hands, but it is awkward to turn without tipping the soil."
    "Tari returned the packet to the table."
    :after #("try-fit")
    :reveal #(#(packet table))
    :pattern "free the packet with ?thing")

   (Beat "weigh-ways" "weigh-ways" abel.id
    "Abel looks down the road toward Low Meadow. ‘I could bring the tray to Blythe, if she wants to stay there. Or she could come here and see it on the ledge.’ He runs a finger along the bag's seam. ‘Either way, I won't make the tray smaller by asking it in a nice way. Will you find out what suits her?’"
    "Abel proposed two ways to bring Blythe and the gift together."
    :after #("clear-bag")
    :pattern "weigh the ways with ?thing")

   (Beat "meet-blythe" "meet-blythe" blythe.id
    "Blythe is beside a low stand on Low Meadow, looking at a bare space where a tray could rest. When you tell her about the plants, her face lights up. ‘A whole line of green? Tari does like to make a small thing sound bigger.’ She touches the stand. ‘This is a good height for me to see it.’"
    "Blythe heard about the gift and showed you the low stand."
    :after #("weigh-ways")
    :pattern "tell ?thing about the plants")

   (Beat "hear-blythe" "hear-blythe" blythe.id
    "Blythe considers both roads. ‘I can stay here if Abel brings it. But I can also walk over and see it there, if that saves him the awkward carry.’ She would like the plants somewhere she can look at them before deciding where they belong later. ‘Don't tip them just to make a surprise last,’ she adds."
    "Blythe would accept either meeting place."
    :after #("meet-blythe")
    :pattern "consider the meeting with ?thing")

   (Beat "report-blythe" "report-blythe" abel.id
    "You bring Blythe's answer back to Abel. Tari turns the tray so its long side is clear of the bag. ‘I can help you start,’ he tells Abel, ‘but she could also come here and save that carry.’ Abel looks at the ledge near the table, then toward Low Meadow. ‘You choose which way we try,’ he says."
    "Abel heard that Blythe would accept either meeting place."
    :after #("hear-blythe")
    :pattern "report blythes answer to ?thing")

   (Beat "choose-abel" "choose-abel" abel.id
    "You suggest that Abel bring the gift to Blythe on Low Meadow. He nods and studies the long tray, with Tari beside the other end. ‘She can stay by that low stand, then,’ he says. He has not lifted the gift yet. Tari moves the bag out of the way with his eyes, then laughs at himself and leaves it alone."
    "The plan is for Abel to travel with the tray."
    :after #("report-blythe") :group "meeting-choice"
    :pattern "choose the low meadow meeting with ?thing")

   (Beat "lift-tray" "lift-tray" abel.id
    "At your word, Tari steadies one end while Abel gets both hands under the wooden tray. Abel lifts it clear of the table and holds it level in front of him. The leaves shake once, then settle. The seed packet remains on the table for now; the bag is beside it, still open and much too small for the tray."
    "Abel lifted and holds the actual tray."
    :after #("choose-abel")
    :reveal #(#(tray abel.id))
    :pattern "lift the green gift with ?thing")

   (Beat "send-abel" "send-abel" tari.id
    "Tari walks with Abel as far as the turn, watching the end of the tray. You hold the seed packet ready for later. ‘Slow at the bend,’ Tari calls, and Abel answers with a quiet ‘I know.’ Abel goes on to the low stand on Low Meadow with the plants. Tari returns to the table on Primrose Road."
    "Abel carried the tray to Low Meadow."
    :after #("lift-tray")
    :reveal #(#(abel.id meadow.id))
    :pattern "send the careful carrier with ?thing")

   (Beat "set-meadow" "set-meadow" abel.id
    "You meet Abel beside Blythe. At your suggestion he lowers the tray onto the low stand, keeping both ends level until the wood rests. Blythe leans close enough to see a tiny new leaf. ‘That one was hiding,’ she says. Abel opens his hands and steps back. The tray stays on the stand, with its soil and plants in place."
    "Abel placed the tray on the low stand."
    :after #("send-abel")
    :reveal #(#(tray stand))
    :pattern "settle the tray beside ?thing")

   (Beat "meadow-end" "meadow-end" blythe.id
    "Blythe looks along the row of leaves and chooses a place for the seed packet when it comes over from the table. ‘I can see every one from here,’ she says. Abel glances at the tray, then at his empty hands. ‘The bag would have needed a much bigger mouth,’ he says quietly. Blythe's laugh carries across the road."
    "Blythe received the tray on Low Meadow."
    :after #("set-meadow")
    :pattern "leave the green row with ?thing")

   (Beat "choose-blythe" "choose-blythe" abel.id
    "You suggest inviting Blythe to Primrose Road instead. Abel looks at the ledge and agrees that she could see the plants there without his carrying the tray around the bend. ‘Please ask her, then,’ he says. ‘She may still prefer the stand on Low Meadow.’ The tray has not moved; Blythe has not yet been asked to walk over."
    "The plan is to invite Blythe to Primrose Road."
    :after #("report-blythe") :group "meeting-choice"
    :pattern "choose the primrose road meeting with ?thing")

   (Beat "invite-blythe" "invite-blythe" blythe.id
    "You find Blythe beside the low stand and tell her what Abel has suggested. ‘I'd like to see them now,’ she says. She takes the road at her own careful pace, past the bend to Primrose Road. You can follow her there. The low stand stays empty; Abel and Tari are still beside the table with the gift."
    "Blythe walked to Primrose Road."
    :after #("choose-blythe")
    :reveal #(#(blythe.id road.id))
    :pattern "invite ?thing to the green gift")

   (Beat "set-ledge" "set-ledge" abel.id
    "Blythe arrives as you ask Abel to move the tray. Tari steadies one end while Abel lifts the other, and together they set it on the sheltered ledge beside her. She bends to look along the leaves. ‘There you are,’ she says to a tiny new one. The table now has the bag and seed packet, but no tray."
    "Abel and Tari placed the tray on the road ledge."
    :after #("invite-blythe")
    :reveal #(#(tray ledge))
    :pattern "place the green row with ?thing")

   (Beat "road-end" "road-end" blythe.id
    "Blythe touches the edge of the ledge, not the leaves. ‘I can see them all from here. I'll decide where they go next after I've had a good look.’ Tari points out the seed packet on the table. Abel folds one side of his bag over the other and says quietly, ‘At any rate, it carried the idea.’ Blythe smiles."
    "Blythe received the tray on Primrose Road."
    :after #("set-ledge")
    :pattern "leave the green ledge with ?thing")

   (Beat "bag-detail" "bag-detail" abel.id
    "Abel rubs the tan cloth between a finger and thumb. ‘I use it for the shop. It's light, and the grip is firm enough for my hand.’ He smiles at the memory of the wide tray against its mouth. ‘I should have looked at both things at once, instead of remembering a small packet and seeing a small bag.’"
    "Abel explained why he brought his bag."
    :after #("try-fit")
    :pattern "ask ?thing about his bag")

   (Beat "leaf-detail" "leaf-detail" tari.id
    "Tari holds his hands level and shows how the plants sat when Abel tried the tray against the bag. ‘That end went up, just a little. I saw the soil begin to move, so I was glad he set it flat again.’ He grins. ‘A leaf in a sleeve is better than a whole row on the paving.’"
    "Tari described what he saw during the test."
    :after #("try-fit")
    :pattern "ask ?thing about the leaves")

   (Beat "stand-detail" "stand-detail" blythe.id
    "Blythe describes the low stand on Low Meadow. ‘I can see over the edge without stretching, and there's room for that long tray.’ She adds that she is also happy to look at the plants on Primrose Road. ‘A good place to see a gift today doesn't have to be its place for all time,’ she says."
    "Blythe explained what she likes about the stand."
    :after #("hear-blythe")
    :pattern "ask ?thing about the low stand")

   (Beat "packet-detail" "packet-detail" tari.id
    "Tari taps the table beside the seed packet. ‘Those are for Blythe too. The little packet fitted, even if the tray didn't.’ He says he can bring the packet to her after she has seen the plants, wherever they meet. ‘I won't tell her what to sow. She may have a better idea than I do.’"
    "Tari offered to bring the packet to Blythe later."
    :after #("clear-bag")
    :pattern "ask ?thing about the seed packet")
   )
  :rooms [road.id meadow.id]
  :cast {abel.id road.id tari.id road.id blythe.id meadow.id}
  :props {bag.id abel.id table road.id ledge road.id stand meadow.id
          tray table packet table}
  :local {
    table (Entity "feature" "the street table" #("table")
           "A small table on Primrose Road, with room for the long tray.")
    ledge (Entity "feature" "the sheltered ledge" #("ledge")
           "A low ledge beside the table, sheltered from the breeze.")
    stand (Entity "feature" "the low stand" #("stand")
           "A low stand beside the public way on Low Meadow.")
    tray (Entity "feature" "the green tray" #("tray" "gift")
          "A wide wooden tray holding a row of small green plants.")
    packet (Entity "feature" "the seed packet" #("packet")
            "A little packet of seeds for Blythe.")}
  :fixtures [bag.id table ledge stand tray packet]
  :open-holders {table "on" ledge "on" stand "on" bag.id "in"}
  :aliases {abel.id #("abel") tari.id #("tari") blythe.id #("blythe")
            bag.id #("bag" "cloth bag")}
  :answers {"where is abels bag" bag-place
            "where is the green tray" tray-place
            "where is the seed packet" packet-place
            "where is blythe" blythe-place
            "what happened when the tray met the bag" test-state
            "who travels with the gift" travel-plan}
  :village v))

(setv common
  #("open the bag with abel"
    "hear about the gift from tari"
    "try the tray with abel"
    "free the packet with tari"
    "weigh the ways with abel"
    "go to low meadow"
    "tell blythe about the plants"
    "consider the meeting with blythe"
    "go to primrose road"
    "report blythes answer to abel"))

(setv walkthroughs
  {"meadow-end"
   (+ common
      #("choose the low meadow meeting with abel"
        "lift the green gift with abel"
        "send the careful carrier with tari"
        "go to low meadow"
        "settle the tray beside abel"
        "leave the green row with blythe"))
   "road-end"
   (+ common
      #("choose the primrose road meeting with abel"
        "go to low meadow"
        "invite blythe to the green gift"
        "go to primrose road"
        "place the green row with abel"
        "leave the green ledge with blythe"))})

(setv optional-common
  #("open the bag with abel"
    "hear about the gift from tari"
    "try the tray with abel"
    "ask abel about his bag"
    "ask tari about the leaves"
    "free the packet with tari"
    "ask tari about the seed packet"
    "weigh the ways with abel"
    "go to low meadow"
    "tell blythe about the plants"
    "consider the meeting with blythe"
    "ask blythe about the low stand"
    "go to primrose road"
    "report blythes answer to abel"))

(setv optional-walkthroughs
  {"meadow-end"
   (+ optional-common
      #("choose the low meadow meeting with abel"
        "lift the green gift with abel"
        "send the careful carrier with tari"
        "go to low meadow"
        "settle the tray beside abel"
        "leave the green row with blythe"))
   "road-end"
   (+ optional-common
      #("choose the primrose road meeting with abel"
        "go to low meadow"
        "invite blythe to the green gift"
        "go to primrose road"
        "place the green row with abel"
        "leave the green ledge with blythe"))})
