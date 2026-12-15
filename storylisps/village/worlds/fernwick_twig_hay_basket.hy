(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      basket (v.fact "fernwick-twig-hay-basket")
      hal (v.fact "hal-amin")
      lena (v.fact "lena-amin")
      sam (v.fact "sam-flint")
      twig (v.fact "fernwick-twig")
      home (v.fact "fernwick-21-fern-road")
      road (v.fact "fern-road")
      hal-pronouns (get hal.fields "pronouns")
      lena-pronouns (get lena.fields "pronouns")
      sam-pronouns (get sam.fields "pronouns")
      street-access (road.attribute "access")
      tray "twig-air-tray"
      rim "twig-air-rim"
      strip "twig-air-strip"
      card "twig-air-card"
      cloth "twig-air-cloth"
      board "twig-air-board")

(assert (= (basket.attribute "base") "reed"))
(assert (and (= (basket.one "owner") hal.id)
             (= (basket.one "used-with") twig.id)
             (basket.allowed? "shift" hal.id)))
(assert (= (get twig.fields "species") "rabbit"))
(assert (and (= hal-pronouns "he") (= lena-pronouns "she")
             (= sam-pronouns "they") (= street-access "open")
             (= (get home.fields "access") "family")))
(assert (in "cress-lane" (road.targets "joins")))

(setv entry-room road.id
      anchor-facts #("fernwick-twig-hay-basket" "hal-amin" "lena-amin"
                     "sam-flint" "fernwick-twig" "fernwick-21-fern-road"
                     "fern-road"))

(defn strip-place [w]
  (at-item w strip))

(defn basket-place [w]
  (at-item w basket.id))

(defn strip-history [w]
  (cond
    (in "wet-blow" w.story)
      "The strip jumped, then the damp cloth slipped against it. The paper is wet at one end."
    (in "dry-blow" w.story)
      "The strip jumped again with the card over the rim. The paper is still dry."
    (in "first-blow" w.story)
      "The strip jumped when air was blown toward the side. That first try did not settle which way the air came in."
    (in "set-strip" w.story)
      "The strip is ready inside the basket. The new blow has not happened yet."
    True
      "Lena saw the strip jump inside the basket earlier. It is dry and lies on the tray now."))

(defn rim-state [w]
  (cond
    (= (.get w.positions card) rim)
      "The card with a slot rests on the rim. The damp cloth is on the tray."
    (= (.get w.positions cloth) rim)
      "The damp cloth hangs over one side of the rim. The card is on the tray."
    True
      "The rim is uncovered. The card and the damp cloth are on the tray."))

(defn prediction [w]
  (cond
    (in "first-blow" w.story)
      "Sam predicted that air through the reed side would lift the strip; Lena thought air over the rim might do it. The first blow made it jump, but left both routes open."
    (in "predict" w.story)
      "Sam thinks air can come through the reed side. Lena thinks it may go over the rim instead. They have not tried the new blow yet."
    True
      "Lena has seen a jump, but Sam and Lena have not yet made their predictions for the new try."))

(defn test-state [w]
  (cond
    (in "wet-spread" w.story)
      "The side test left the strip wet; it is spread on the drying board. The cloth remains on the rim."
    (in "wet-blow" w.story)
      "The side test is done. The damp cloth slipped against the strip, and the wet end is still inside the basket."
    (in "wet-wrap" w.story)
      "The damp cloth is on the rim and covers the side to be tested. The next blow has not happened."
    (in "wet-choice" w.story)
      "The damp cloth test has been chosen, but nothing has been wrapped yet."
    (in "dry-lift" w.story)
      "The strip jumped under the card with a slot and is back on the tray. The card remains on the rim."
    (in "dry-blow" w.story)
      "The strip jumped under the card with a slot. It is still inside the basket."
    (in "dry-cap" w.story)
      "The card with a slot is on the rim. The next blow has not happened."
    (in "dry-choice" w.story)
      "The card test has been chosen, but the card is still on the tray."
    (in "compare" w.story)
      "Both tests are available: cover the top with the card, or cover the side with the damp cloth."
    True
      "The two tests have not yet been set out."))

(setv story-type
  (connected-story
    "Twig's Basket and the Jumping Strip"
    road.id
    "A thin paper strip jumps inside Twig's hay basket, though nobody touches it. Lena catches her breath; Sam, passing on Fern Road, stops beside her. Hal sets the basket and the strip on a tray outside 21 Fern Road. The strip lies still now. ‘Do that again,’ Lena says. ‘But tell me which way the air came in.’"
    "Make a prediction about the jump, then choose a way to test it."
    {"dry-end" #("card-test" "The card with a slot stays on the basket rim, and the dry strip lies on the tray.")
     "wet-end" #("cloth-test" "The damp cloth stays on the rim, and the wet strip lies on the drying board.")}
    #(
      (Beat "remember" "remember-jump" lena.id
        "Lena holds her hands well away from the tray. ‘It went up like this,’ she says, lifting one finger. A breath of air came along the basket, and the strip jumped inside it. Hal took the strip out afterward. ‘I thought the basket would keep the air off,’ she says. ‘I want to see it happen again, not just say I saw it.’"
        "Lena described the earlier jump."
        :pattern "remember the jump with ?thing")

      (Beat "predict" "predict-air" sam.id
        "Sam crouches beside the tray and points at the brown reed side. ‘I think air can pass between those reeds and lift the paper.’ Lena shakes her head. ‘It could go over the round rim.’ Hal turns the empty basket so its side faces them. He does not move it from the tray. Sam asks you to pick a side to blow toward."
        "Sam and Lena made different predictions."
        :after #("remember")
        :pattern "predict the air path with ?thing")

      (Beat "set-strip" "set-strip" hal.id
        "You lay the dry strip inside the basket, near the side Sam pointed out. It is long enough to see over the low edge when it lifts. Hal steadies the tray, not the paper. ‘That's Twig's hay basket,’ he says. ‘I brought it out empty. I'll see to it before it goes back on the shelf.’ Lena leans close, then moves her face aside."
        "The dry strip moved from the tray into the basket."
        :after #("predict")
        :reveal #(#(strip basket.id))
        :pattern "set the strip with ?thing")

      (Beat "first-blow" "blow-first" hal.id
        "You blow toward the reed side. The strip gives a quick, dry flick and settles again. ‘There!’ Lena says. Sam smiles, but Hal holds up a finger. ‘We saw the jump. We didn't see the air.’ The top was open as well as the side, so this try alone cannot tell them which way the breath reached the paper."
        "The first blow lifted the strip with both routes open."
        :after #("set-strip")
        :pattern "blow toward the weave with ?thing")

      (Beat "compare" "compare-tests" lena.id
        "Lena lays out two ideas without moving either thing. The card has a narrow viewing slot: set it across the rim and blow at the side. Or hang the damp cloth over that side and leave the top open. ‘One at a time,’ Sam says. ‘The strip must start in the same place.’ Hal waits for you to choose; the basket stays on the tray."
        "Lena offered a top test and a side test."
        :after #("first-blow")
        :pattern "compare the tests with ?thing")

      (Beat "dry-choice" "choose-card" sam.id
        "‘The card,’ you say. Sam nods toward its narrow slot. ‘We can cover most of the top and still watch the strip.’ Lena wants to know if the paper will jump where she can see it, not merely hear it rustle. Hal keeps a hand near the tray. The card is still on the tray; choosing it has not covered the basket."
        "The card test was chosen without moving the card."
        :after #("compare") :group "air-test"
        :pattern "choose the card test with ?thing")

      (Beat "dry-cap" "cap-rim" hal.id
        "You lift the card with a slot and rest it across the round rim. The slot runs above the strip, leaving a narrow line of paper visible. Hal steadies the basket while you set the card down; its edge gives a soft scrape against the reed. Lena bends to the slot. The strip has not moved from inside the basket, and the damp cloth stays on the tray."
        "The card moved from the tray onto the rim."
        :after #("dry-choice")
        :reveal #(#(card rim))
        :pattern "cap the rim with ?thing")

      (Beat "dry-blow" "blow-card" sam.id
        "You blow toward the same reed side. Through the slot, Lena sees the strip lift and fall. ‘Again!’ she says, but Sam holds up their hand. ‘First, what did we change?’ Most of the top was covered this time, while the side was open. The jump is good evidence for air coming through the side; the little slot means the top was not completely sealed."
        "The strip jumped with most of the top covered."
        :after #("dry-cap")
        :pattern "blow under the card with ?thing")

      (Beat "dry-lift" "lift-dry-strip" lena.id
        "You slide the strip out through the open side of the rim and lay it on the tray. It is still dry, with one end bent up from the jump. The card with a slot remains across the basket. Lena traces the bend in the air with her finger. ‘I can see it better here,’ she says. ‘It moved under the card, even if I can't see air.’"
        "The dry strip moved from the basket back to the tray."
        :after #("dry-blow")
        :reveal #(#(strip tray))
        :pattern "lift the dry strip with ?thing")

      (Beat "dry-end" "finish-card" sam.id
        "Sam looks through the slot once more, then at the strip on the tray. ‘I wouldn't call that a perfectly closed top,’ they say, ‘but it makes my idea look better.’ Lena grins. ‘Mine still gets the little slot.’ Hal leaves the card where it is for them to see, and says he will put the basket away after they are finished."
        "The card test ended with the strip dry and visible."
        :after #("dry-lift")
        :pattern "finish the card test with ?thing")

      (Beat "wet-choice" "choose-cloth" sam.id
        "‘The cloth,’ you say. Sam points to the side they blew toward. ‘Cover that part and leave the top open. If the strip still jumps, we can look again at Lena's idea.’ Lena rubs the damp cloth between two fingers. Hal asks her to leave the basket where it is. Nothing has been wrapped yet; the card and cloth remain on the tray."
        "The cloth test was chosen without moving the cloth."
        :after #("compare") :group "air-test"
        :pattern "choose the cloth test with ?thing")

      (Beat "wet-wrap" "wrap-side" hal.id
        "You hang the damp cloth over the rim and down the side facing the blowing place. Hal holds the basket steady while you arrange it. The top remains open, and the dry strip is visible inside. Lena presses the cloth lightly against the reeds. ‘That side looks covered,’ she says. A loose corner hangs just inside the basket, clear of the paper for now."
        "The damp cloth moved from the tray onto the rim."
        :after #("wet-choice")
        :reveal #(#(cloth rim))
        :pattern "wrap the side with ?thing")

      (Beat "wet-blow" "blow-cloth" sam.id
        "You blow toward the covered side. The strip gives only a small twitch, not the quick jump Lena saw before. Then the loose cloth corner slips inward and touches it. A dark patch spreads along one end of the paper. ‘Oh,’ says Sam. ‘I watched the side, not the corner.’ The wet paper sticks to the basket for a moment."
        "The covered-side blow barely moved the strip; the cloth wet it."
        :after #("wet-wrap")
        :pattern "blow against the cloth with ?thing")

      (Beat "wet-spread" "spread-wet-strip" lena.id
        "Lena holds the cloth corner back while you ease the strip free and spread it on the drying board. Its wet end lies flat and dark against the wood. ‘I wanted another quick jump,’ she says, ‘not a wet strip.’ Hal points out that they can still see what happened to the paper. The cloth stays on the rim; the card remains unused on the tray."
        "The wet strip moved from the basket to the drying board."
        :after #("wet-blow")
        :reveal #(#(strip board))
        :pattern "spread the wet strip with ?thing")

      (Beat "wet-end" "finish-cloth" sam.id
        "Sam looks from the covered side to the strip on the board. ‘The big jump went away when we covered that side,’ they say. ‘That fits air coming through the reeds, though we also changed the cloth near the top.’ Lena watches the wet patch. ‘Next time I'll watch the corner, too.’ Hal leaves the basket and cloth in place for the moment."
        "The cloth test ended with the strip wet and visible."
        :after #("wet-spread")
        :pattern "finish the cloth test with ?thing")

      (Beat "why-strip" "ask-strip" lena.id
        "‘Why paper?’ Lena holds up a finger beside the narrow strip. ‘It's light, so a little air can move it. My hand is too heavy to show the same thing.’ She smiles at Sam. ‘I could have missed the first jump if I'd been looking at you.’ The strip is plain, with no mark to tell them which way the air came."
        "Lena explained why she chose a light strip."
        :after #("remember")
        :pattern "ask ?thing why paper")

      (Beat "about-twig" "ask-twig" hal.id
        "Hal says Twig is his rabbit. The basket is used for hay, and he keeps it on a shelf at home. ‘I brought it out empty,’ he says, ‘because Lena wanted to show us the jump.’ He runs a finger along the outside of the reed. ‘Twig isn't part of this test. The paper can do the jumping for us today.’"
        "Hal explained whose basket they are using."
        :pattern "ask ?thing about twig")

      (Beat "about-reed" "ask-reed" sam.id
        "Sam studies the side without lifting the basket. ‘Reeds cross here, and there are little spaces between them. A space is a possible way in, not a line showing where this breath went.’ They hold two fingers apart and blow between them. Lena watches the fingers. ‘So I need to see what changes when we cover something,’ she says."
        "Sam pointed out spaces in the reed side."
        :pattern "ask ?thing about the reeds")

      (Beat "about-jump" "ask-earlier" lena.id
        "Lena describes the first jump again, slowly. ‘The strip was inside. I saw one end lift, and I heard a little rustle. I didn't see the air itself.’ She had thought the basket would keep the paper still; that is why the movement surprised her. ‘I'm not saying it jumped every time. I saw that one jump and wanted another look.’"
        "Lena separated her earlier sighting from a guess about air."
        :after #("remember")
        :pattern "ask ?thing what she saw")

      (Beat "about-slot" "ask-slot" sam.id
        "Sam points to the narrow slot in the card. ‘It's useful because we can watch through it. It's also an opening, so it can't make the top completely closed.’ They hold their fingers close together to show its width. ‘If the strip moves with the card in place, that makes one idea more likely, but it doesn't make every other way impossible.’"
        "Sam described the use and limit of the card slot."
        :after #("compare")
        :pattern "ask ?thing about the slot")

      (Beat "about-cloth" "ask-cloth" hal.id
        "Hal touches a dry part of the tray beside the cloth. ‘A damp cloth can cover the side, but paper can get wet if the two meet,’ he says. Lena makes a small face. ‘Then we should watch both.’ Hal nods. The two materials would not need much contact to leave a visible patch; the damp cloth is not a way to mark the air itself."
        "Hal described what contact with damp cloth could do."
        :after #("compare")
        :pattern "ask ?thing about damp paper")
    )
    :rooms [road.id home.id]
    :closed [home.id]
    :cast {hal.id road.id lena.id road.id sam.id road.id}
    :props {basket.id tray
            tray road.id
            rim basket.id
            strip tray
            card tray
            cloth tray
            board road.id}
    :local {tray (Entity "feature" "the low tray" #("tray")
                   "A low tray rests beside the path, with room for the basket and small things.")
            rim (Entity "feature" "the basket rim" #("rim")
                  "The basket has a round rim above its reed sides.")
            strip (Entity "feature" "the paper strip" #("strip" "paper")
                    "A narrow strip of light paper, plain on both sides.")
            card (Entity "feature" "the slotted card" #("card")
                   "A card with a narrow slot through which the strip can be seen.")
            cloth (Entity "feature" "the damp cloth" #("cloth")
                    "A small cloth, damp enough to leave a patch on paper.")
            board (Entity "feature" "the drying board" #("board")
                    "A flat wooden board beside the tray.")}
    :fixtures [basket.id tray rim strip card cloth board]
    :open-holders {tray "on" basket.id "in" rim "on" board "on"}
    :aliases {hal.id #("hal") lena.id #("lena") sam.id #("sam")
              basket.id #("basket" "hay basket")}
    :answers {"where is the strip" strip-place
              "where is the basket" basket-place
              "what happened to the strip" strip-history
              "what is on the rim" rim-state
              "what did they predict" prediction
              "how is the test going" test-state}
    :village v))

(setv common
  #("remember the jump with lena"
    "predict the air path with sam"
    "where is the strip"
    "set the strip with hal"
    "where is the strip"
    "what happened to the strip"
    "blow toward the weave with hal"
    "what happened to the strip"
    "compare the tests with lena"))

(setv dry-route
  #("choose the card test with sam"
    "what is on the rim"
    "cap the rim with hal"
    "what is on the rim"
    "what happened to the strip"
    "blow under the card with sam"
    "what happened to the strip"
    "where is the strip"
    "lift the dry strip with lena"
    "where is the strip"
    "finish the card test with sam"))

(setv wet-route
  #("choose the cloth test with sam"
    "what is on the rim"
    "wrap the side with hal"
    "what is on the rim"
    "what happened to the strip"
    "blow against the cloth with sam"
    "what happened to the strip"
    "where is the strip"
    "spread the wet strip with lena"
    "where is the strip"
    "finish the cloth test with sam"))

(setv walkthroughs
  {"dry-end" (+ common dry-route)
   "wet-end" (+ common wet-route)})

(setv optional-walkthroughs
  {"dry-end"
    (+ common
       #("ask lena why paper"
         "ask hal about twig"
         "ask sam about the reeds"
         "ask lena what she saw"
         "ask sam about the slot"
         "ask hal about damp paper")
       dry-route)
   "wet-end"
    (+ common
       #("ask hal about twig"
         "ask sam about the reeds"
         "ask lena why paper"
         "ask sam about the slot"
         "ask lena what she saw"
         "ask hal about damp paper")
       wet-route)})
