"One Blue Scoop on Dock Leaf."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      scoop (v.fact "mirror-embroidery-shop-color-tray-sorting-scoop")
      shop (v.fact "mirror-embroidery-shop")
      tray (v.fact "mirror-embroidery-shop-color-tray")
      bryn (v.fact "bryn-lake")
      nell (v.fact "nell-lake")
      dock (v.fact "dock-leaf")
      turn (v.fact "mirror-turn"))

(assert (and (= (scoop.attribute "base") "wood")
             (= (scoop.attribute "shape") "oval")
             (= (scoop.attribute "hue") "blue")))
(assert (and (= (scoop.one "owner") shop.id)
             (scoop.allowed? "lend" bryn.id)
             (scoop.allowed? "shift" bryn.id)))
(assert (and (= (scoop.one "kept-at") tray.id)
             (= (get shop.fields "access") "staff")
             (= (get tray.fields "setting") "inside")))
(assert (and (= (get bryn.fields "pronouns") "they")
             (= (get nell.fields "pronouns") "she")))
(assert (and (in turn.id (dock.targets "joins"))
             (= (dock.attribute "access") "open")))

(setv entry-room dock.id
      anchor-facts #("mirror-embroidery-shop-color-tray-sorting-scoop"
                     "mirror-embroidery-shop"
                     "mirror-embroidery-shop-color-tray"
                     "bryn-lake" "nell-lake" "dock-leaf" "mirror-turn")
      mat "scoop-incident-mat"
      crate "scoop-incident-crate"
      bowl "scoop-incident-bowl"
      beads "scoop-incident-beads"
      card "scoop-incident-card")

(defn scoop-place [w]
  (at-item w scoop.id))

(defn bowl-place [w]
  (at-item w bowl))

(defn bead-place [w]
  (at-item w beads True))

(defn card-state [w]
  (cond
    (in "brace-bowl" w.story)
      "The folded card is under the bowl, making a support on the mat."
    (in "fold-card" w.story)
      "Nell folded the card; it is not under the bowl yet."
    True
      "The card has not been folded into a support."))

(defn scoop-trial [w]
  (if (in "try-scoop" w.story)
    "Bryn tried resting the scoop on the bowl. It slid onto the mat; that was earlier."
    "Bryn has not tried resting the scoop on the bowl."))

(defn work-state [w]
  (cond
    (in "give-nell" w.story)
      "The beads are in the bowl on the mat. Nell has the scoop for her turn."
    (in "give-bryn" w.story)
      "The beads are in the bowl on the folded card. Bryn has the scoop back."
    (in "turn-scoop" w.story)
      "The beads have been put into the bowl with the scoop while Bryn held it."
    (in "support-scoop" w.story)
      "The beads have been put into the bowl on the card with the scoop."
    (in "choose-turns" w.story)
      "You chose to take turns holding the bowl and using the scoop."
    (in "choose-support" w.story)
      "You chose to make a support for the bowl."
    (in "discuss-work" w.story)
      "Bryn and Nell have two ways to hold the bowl steady, but no one has chosen one yet."
    True
      "The beads still need to go into the bowl."))

(setv story-type
  (connected-story
    "Nell and the Sliding Blue Scoop"
    dock.id
    "A little bowl tips on Dock Leaf. Beads patter onto a mat, and Nell catches one at the edge with her boot. Bryn has brought the shop's blue wooden sorting scoop outside for this small job. The bowl rocks on a crate; the beads need to go back in, but the bowl won't stay still for a single pair of hands."
    "Help Bryn and Nell get the beads into the bowl, then hand the scoop to the person waiting for it."
    {"give-nell" #("nell-has-scoop"
                    "Nell holds the scoop for her turn; the bowl rests on the mat.")
     "give-bryn" #("bryn-has-scoop"
                    "Bryn has the scoop back; the bowl rests on its folded support.")}
    #(
      (Beat "steady-bowl" "steady-bowl" bryn.id
        "The bowl rocks again as Nell reaches for the last bead. You catch its rim before it can roll off the crate. Bryn lowers it onto the mat, where its round base still lets it wobble. ‘Thank you,’ they say. Nell lifts her boot and shows you the bead beside the others. The mat has kept the little things together."
        "You caught the bowl and Bryn moved it onto the mat."
        :reveal #(#(bowl mat))
        :pattern "steady the bowl with ?thing")

      (Beat "try-scoop" "try-scoop" bryn.id
        "Bryn tries to rest the blue scoop across the bowl while they gather the beads. For a moment it stays balanced. Then the round bowl turns, and the scoop slides off with a soft wooden knock onto the mat. ‘Oh. I thought that would stay,’ Bryn says. Nell points at the scoop. ‘It went for a ride!’ The beads are still on the mat."
        "Bryn's attempt failed and the scoop slid onto the mat."
        :after #("steady-bowl")
        :reveal #(#(scoop.id mat))
        :pattern "try resting the scoop with ?thing")

      (Beat "lend-scoop" "lend-scoop" bryn.id
        "Bryn picks up the scoop and brushes its round edge with a thumb. ‘It's the shop's, and I can lend it to you for this,’ they say. They place the firm handle in your hand. Nell holds out her own hand, then waits when Bryn says you will work out how to share the job first. The scoop is light, with a plain blue face."
        "Bryn lent you the shop's scoop."
        :after #("try-scoop")
        :reveal #(#(scoop.id "pack"))
        :pattern "ask ?thing to lend the scoop")

      (Beat "compare-beads" "compare-beads" nell.id
        "Nell crouches beside the mat. ‘Blue first,’ she says, pointing close to a bead without touching the scoop. There are blue and yellow beads together; both will fit in the bowl. You show her how the scoop's round edge can meet the mat without pushing the beads away. She watches closely, then asks if she can have a turn with it."
        "Nell wants a turn and has noticed the two colors."
        :after #("lend-scoop")
        :pattern "compare the beads with ?thing")

      (Beat "discuss-work" "discuss-work" bryn.id
        "Bryn tries the bowl with a fingertip. It rocks even on the mat. ‘I can hold it while you scoop, and then Nell can have the scoop,’ they suggest. Nell points to a piece of card on the crate. ‘Make it stand?’ Bryn looks at the card. A folded support might hold the bowl instead, leaving their hands free. They ask which way you want to try."
        "Bryn and Nell offered turns or a folded support."
        :after #("compare-beads")
        :pattern "weigh the two ideas with ?thing")

      (Beat "choose-turns" "choose-turns" bryn.id
        "You choose to take turns. Bryn nods and shows where they can hold the bowl without covering its opening. ‘I'll hold it first. You can use the scoop, and then Nell can have it.’ Nell smiles at the thought of her turn. Nothing has moved yet: the bowl is still on the mat, and the scoop is still in your hand."
        "You chose turns; no object moved."
        :after #("discuss-work")
        :group "bowl-plan"
        :pattern "choose taking turns with ?thing")

      (Beat "hold-bowl" "hold-bowl" bryn.id
        "Bryn lifts the bowl from the mat and cups its round base in both hands. The rim stops rocking. You bring the scoop close enough to reach the beads, and Nell watches the space between its edge and the bowl. ‘I'm holding it,’ Bryn says. ‘Tell me when you're ready.’ They keep the opening turned toward you."
        "Bryn lifted and now holds the bowl."
        :after #("choose-turns")
        :reveal #(#(bowl bryn.id))
        :pattern "hold the bowl with ?thing")

      (Beat "turn-scoop" "turn-scoop" nell.id
        "You slide the scoop under the beads on the mat. Nell counts the blue ones aloud as you lift them, then points out the yellow ones still beside your boot. You collect those too and tip the scoop into the bowl Bryn is holding. The beads make a small bright rattle. Nell looks up. ‘Now me?’ she asks."
        "You used the scoop to put the beads into the bowl Bryn holds."
        :after #("hold-bowl")
        :carry #(scoop.id)
        :reveal #(#(beads bowl))
        :pattern "gather the beads with ?thing")

      (Beat "set-bowl" "set-bowl" bryn.id
        "Bryn sets the bowl back on the mat, keeping a hand at its side until it settles. The beads are visible inside again. ‘There,’ they say. ‘Nell can see what she is doing from this side.’ Nell kneels beside the bowl and holds both hands ready. You still have the scoop; she has not taken it from you."
        "Bryn set the filled bowl on the mat."
        :after #("turn-scoop")
        :reveal #(#(bowl mat))
        :pattern "settle the filled bowl with ?thing")

      (Beat "give-nell" "give-nell" nell.id
        "You turn the handle toward Nell and place the scoop in her hands. She holds it carefully and looks from its blue face to the beads in the bowl. ‘My turn,’ she says, very quietly. Bryn stays beside her while she decides which bead to move first. The bowl rests on the mat, and the scoop has changed hands."
        "You passed the scoop to Nell."
        :after #("set-bowl")
        :carry #(scoop.id)
        :reveal #(#(scoop.id nell.id))
        :pattern "pass the scoop to ?thing")

      (Beat "choose-support" "choose-support" bryn.id
        "You choose Nell's idea: make a support from the card. Bryn gives the bowl another gentle touch and watches it wobble. ‘If the card holds the base, I won't have to hold the bowl while you scoop,’ they say. Nell reaches toward the crate, eager to show you a fold. The card and bowl are still where they were."
        "You chose a support; no object moved."
        :after #("discuss-work")
        :group "bowl-plan"
        :pattern "choose the card support with ?thing")

      (Beat "fold-card" "fold-card" nell.id
        "Nell brings the card down from the crate. You help her fold its sides up, and she presses the creases with the flat of her hand. The middle makes a shallow place for the round base of the bowl. ‘A little bed,’ she says. She sets the folded card on the mat beside the bowl, not under it yet."
        "You and Nell folded the card and set it on the mat."
        :after #("choose-support")
        :reveal #(#(card mat))
        :pattern "fold the card with ?thing")

      (Beat "brace-bowl" "brace-bowl" bryn.id
        "You hold the folded card open while Bryn lifts the empty bowl into its middle. The raised sides meet the round base. Bryn lets go a little at a time; the bowl stays upright. Nell pats the card, pleased, then takes her hand away. The support is on the mat, and the bowl is resting on the card."
        "Bryn set the bowl on the folded card."
        :after #("fold-card")
        :reveal #(#(bowl card))
        :pattern "brace the bowl with ?thing")

      (Beat "support-scoop" "support-scoop" nell.id
        "You slip the scoop under the beads and lift them toward the bowl. Nell points out one yellow bead close to the edge of the mat, and you gather it with the rest. The beads rattle into the bowl. The folded card shifts a little but keeps the bowl upright. Bryn's hands are free, and Nell watches the last bead settle."
        "You used the scoop to put the beads into the bowl on its support."
        :after #("brace-bowl")
        :carry #(scoop.id)
        :reveal #(#(beads bowl))
        :pattern "fill the braced bowl with ?thing")

      (Beat "test-support" "test-support" nell.id
        "Nell touches the outside of the bowl with one finger. It moves a little against the card but does not roll away. ‘It can still wiggle,’ she says. Bryn smiles. ‘Yes, and the card catches it.’ You can see the beads over the rim. The scoop remains in your hand while Nell looks at the creases she helped press."
        "Nell tested the support and saw the bowl move a little."
        :after #("support-scoop")
        :pattern "test the folded support with ?thing")

      (Beat "give-bryn" "give-bryn" bryn.id
        "Bryn holds out their hand for the shop's scoop. You pass it back by the handle. Nell puts a fingertip beside the folded card and watches the bowl stay upright. ‘The bed works,’ she says. Bryn turns the scoop over once, checking its plain wooden face, and thanks you both. The filled bowl remains on its support."
        "You returned the scoop to Bryn."
        :after #("test-support")
        :carry #(scoop.id)
        :reveal #(#(scoop.id bryn.id))
        :pattern "return the scoop to ?thing")

      (Beat "shop-story" "shop-story" bryn.id
        "Bryn glances toward the wide window of the embroidery shop. ‘The scoop is for sorting at the Color Tray inside,’ they say. ‘I brought it out for these beads.’ They turn back to Nell with a quick smile. ‘The shop keeps it, but I can lend it for our job.’ Nell says she likes its blue color better than the crate's brown."
        "Bryn explained where the shop keeps the scoop."
        :pattern "ask ?thing about the shop scoop")

      (Beat "nell-blue" "nell-blue" nell.id
        "‘Blue is like the scoop,’ Nell says. She holds her hands a little way apart to show how small she thinks the beads are. ‘Yellow is like the sun.’ She does not say that either color has gone anywhere. Bryn asks whether she can see both colors; she nods and points to her eyes, making them laugh."
        "Nell explained why she likes the blue beads."
        :pattern "ask ?thing about blue")

      (Beat "mat-detail" "mat-detail" nell.id
        "Nell runs a finger along the edge of the mat. ‘That stopped one,’ she says, pointing to the place where her boot caught a bead earlier. You can feel the soft edge against the paving. Bryn says the beads made a sound so small when they fell that they nearly missed the last one. Nell taps her boot and grins."
        "Nell showed where her boot caught a bead."
        :after #("steady-bowl")
        :pattern "trace the mat edge with ?thing")

      (Beat "card-detail" "card-detail" bryn.id
        "Bryn picks out the broad edge of the card with a finger. ‘It isn't very thick,’ they say, ‘but a fold can give it a side.’ They hold their hands apart to show the shape they mean rather than moving the card. Nell makes the same shape with her hands and calls it a boat. Bryn says it does look a little like one."
        "Bryn described how a fold can make a side."
        :after #("steady-bowl")
        :pattern "ask ?thing about the card")

      (Beat "loan-detail" "loan-detail" bryn.id
        "‘I lent it for this job,’ Bryn says. ‘The scoop belongs to the shop, not to me.’ They describe the little wooden scoop's round edge and how it can gather small things without a sharp point. Nell makes a scoop shape with one hand. Bryn smiles at her and asks what she would gather with it; she says, ‘Blue.’"
        "Bryn described the loan and the scoop's edge."
        :after #("lend-scoop")
        :pattern "ask ?thing about the loan")
     )
    :rooms [dock.id turn.id shop.id tray.id]
    :closed [shop.id tray.id]
    :cast {bryn.id dock.id nell.id dock.id}
    :props {scoop.id bryn.id
            mat dock.id
            crate dock.id
            bowl crate
            beads mat
            card crate}
    :local {
      mat (Entity "feature" "the bead mat" #("mat")
            "A soft mat with an edge that can stop small things.")
      crate (Entity "feature" "the brown crate" #("crate")
              "A low brown crate beside the mat.")
      bowl (Entity "feature" "the little bowl" #("bowl")
             "A light bowl with a round base and a wide rim.")
      beads (Entity "feature" "the beads" #("beads")
              "Small blue and yellow beads.")
      card (Entity "feature" "the piece of card" #("card")
             "A piece of card with broad edges.")}
    :fixtures [scoop.id mat crate bowl beads card]
    :open-holders {mat "on" crate "on" bowl "in" card "on"}
    :aliases {bryn.id #("bryn")
              nell.id #("nell")
              scoop.id #("scoop" "sorting scoop")}
    :answers {"where is the scoop" scoop-place
              "where is the bowl" bowl-place
              "where are the beads" bead-place
              "what happened to the card" card-state
              "what did bryn try" scoop-trial
              "how is the work going" work-state}
    :village v))

(setv first-action "steady the bowl with bryn"
      trial-action "try resting the scoop with bryn"
      loan-action "ask bryn to lend the scoop"
      compare-action "compare the beads with nell"
      discuss-action "weigh the two ideas with bryn"
      scoop-question "where is the scoop"
      bowl-question "where is the bowl"
      bead-question "where are the beads"
      card-question "what happened to the card"
      work-question "how is the work going"
      turns-choice "choose taking turns with bryn"
      hold-action "hold the bowl with bryn"
      gather-action "gather the beads with nell"
      settle-action "settle the filled bowl with bryn"
      nell-ending "pass the scoop to nell"
      support-choice "choose the card support with bryn"
      fold-action "fold the card with nell"
      brace-action "brace the bowl with bryn"
      fill-action "fill the braced bowl with nell"
      test-action "test the folded support with nell"
      bryn-ending "return the scoop to bryn")

(setv common
  #(first-action scoop-question bowl-question bead-question
    trial-action scoop-question "what did bryn try"
    loan-action scoop-question
    compare-action discuss-action work-question scoop-question)
  turns-route
  #(turns-choice scoop-question
    hold-action bowl-question scoop-question
    gather-action bead-question scoop-question
    settle-action bowl-question bead-question scoop-question
    nell-ending)
  support-route
  #(support-choice scoop-question card-question
    fold-action card-question scoop-question
    brace-action card-question bowl-question scoop-question
    fill-action bead-question scoop-question
    test-action work-question scoop-question
    bryn-ending))

(setv walkthroughs
  {"give-nell" (+ common turns-route)
   "give-bryn" (+ common support-route)})

(setv optional-common
  #(first-action
    "ask bryn about the shop scoop"
    "ask nell about blue"
    "trace the mat edge with nell"
    "ask bryn about the card"
    scoop-question bowl-question bead-question
    trial-action scoop-question "what did bryn try"
    loan-action scoop-question
    "ask bryn about the loan"
    compare-action discuss-action work-question scoop-question))

(setv optional-walkthroughs
  {"give-nell" (+ optional-common turns-route)
   "give-bryn" (+ optional-common support-route)})
