"An attempt to make room for a chalk road leaves a paper hinge torn."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      box (v.fact "ivy-amin-chalk-box")
      ivy (v.fact "ivy-amin")
      lena (v.fact "lena-amin")
      hal (v.fact "hal-amin")
      home (v.fact "fernwick-21-fern-road")
      road (v.fact "fern-road")
      tray "chalk-break-tray"
      mat "chalk-break-mat"
      bridge "chalk-break-bridge"
      flap "chalk-break-flap"
      tape "chalk-break-tape"
      sheet "chalk-break-sheet"
      tracing "chalk-break-tracing"
      chalk "chalk-break-chalk"
      sample "chalk-break-sample")

(assert (= (box.one "owner") ivy.id))
(assert (box.allowed? "shift" ivy.id))
(assert (= (box.attribute "base") "card"))
(assert (and (= (get ivy.fields "pronouns") "she")
             (= (get lena.fields "pronouns") "she")
             (= (get hal.fields "pronouns") "he")))
(assert (and (= (get home.fields "access") "family")
             (= (home.one "street") road.id)
             (= (road.attribute "access") "open")))

(setv entry-room road.id
      anchor-facts #("ivy-amin-chalk-box" "ivy-amin" "lena-amin"
                     "hal-amin" "fernwick-21-fern-road" "fern-road"))

(defn box-place [w]
  (at-item w box.id))

(defn flap-place [w]
  (at-item w flap))

(defn bridge-place [w]
  (at-item w bridge))

(defn tape-place [w]
  (at-item w tape))

(defn chalk-place [w]
  (at-item w chalk))

(defn sample-place [w]
  (at-item w sample))

(defn hinge-state [w]
  (cond
    (in "tape-hinge" w.story)
      "The flap is back against the bridge, with tape across the tear."
    (in "align-flap" w.story)
      "The flap is against the bridge again, but the tear is still open."
    (in "torn" w.story)
      "The paper hinge split when Lena pushed the bridge up."
    True
      "The paper hinge still joins the flap to the bridge."))

(defn plan-state [w]
  (cond
    (in "choose-repair" w.story)
      "Ivy chose to mend the hinge now."
    (in "choose-evidence" w.story)
      "Ivy chose to keep the torn parts so they can study the break."
    (in "offer-choice" w.story)
      "Ivy has heard both ideas and has not chosen one."
    True
      "Ivy has not yet been asked to choose a plan."))

(defn tracing-state [w]
  (if (in "trace-tear" w.story)
    (at-item w tracing)
    "There is no tracing of the tear yet."))

(setv story-type
  (connected-story
    "Ivy and the Torn Little Bridge"
    road.id
    "On Fern Road, Lena is pushing up one end of a little card bridge. Ivy's gray chalk box sits beside it on a low tray, and Ivy is drawing a road. The bridge should give her road a crossing, but its paper hinge pulls tight. ‘Wait,’ Ivy says. Lena's finger is still under the card. Hal bends closer, and the hinge gives a faint crackle."
    "Help Ivy decide whether to mend the hinge now or keep the torn parts to study."
    {"repair-end" #("bridge-mended"
                    "Ivy has a bridge for her chalk road. The tape covers part of the torn paper.")
     "evidence-end" #("tear-kept"
                      "The bridge and flap remain apart on the sheet, beside a tracing of the tear.")}
    #(
      (Beat "torn" "ease-bridge" lena.id
        "You ask Lena to ease the bridge down. She tries, but her finger catches the raised end. The paper hinge tears with a soft tearing sound, and the little flap falls onto the tray. ‘I thought it would bend that way,’ she says. Ivy stops drawing. Hal puts his hand beside the tray, not on the torn edge. The chalk box has not moved."
        "Lena's attempt split the paper hinge."
        :reveal #(#(flap tray))
        :pattern "ask ?thing to ease the bridge")

      (Beat "listen-ivy" "hear-ivy" ivy.id
        "Ivy points at the loose flap. ‘That was the bit that went up,’ she says. She wants her chalk road to cross the bridge today, but she also wants to know why the bit came off. Lena starts to press the pieces together. Ivy says, ‘Not yet. I can't see the edge when you do that.’ Lena lifts her hand away."
        "Ivy wants both a crossing and a chance to see the break."
        :after #("torn")
        :pattern "hear what ?thing wants")

      (Beat "lift-box" "request-box-lift" ivy.id
        "The chalk box is close to the loose flap. You ask Ivy if she will lift her box so everyone can see the tear. She wraps her hand around the small oval box and raises it from the tray. ‘Mine,’ she says, with a smile at you over her glasses. Hal points out a dry mat beside the tray; Ivy keeps the box in her hands for the moment."
        "Ivy lifted her own box from the tray."
        :after #("listen-ivy")
        :reveal #(#(box.id ivy.id))
        :pattern "ask ?thing to lift her box")

      (Beat "settle-box" "offer-mat" ivy.id
        "You point to the dry mat. Ivy carries her box the short distance and sets it there, with its gray side up. A little chalk dust comes off her fingers when she claps them together. ‘Now there's room,’ she says. The loose flap and the bridge are easier to see on the tray, and Ivy can still reach her box when she wants it."
        "Ivy set her box on the mat."
        :after #("lift-box")
        :reveal #(#(box.id mat))
        :pattern "offer the mat to ?thing")

      (Beat "compare-edges" "compare-tear" lena.id
        "Lena crouches beside you and points without touching. One edge of the flap has a narrow white line where the paper pulled apart. The matching edge is still on the bridge. ‘I pushed the top up, but the fold was underneath,’ she says. Ivy brings her face close, then backs up. ‘It looks like a tiny hill,’ she says."
        "Lena found the matching torn edges."
        :after #("settle-box")
        :pattern "compare the torn edges with ?thing")

      (Beat "show-fold" "show-card-fold" hal.id
        "Hal takes a spare folded bit of card from beside him and sets it on the tray. He opens it one way, then stops when the fold becomes tight the other way. ‘I can't tell everything from this bit,’ he says softly, ‘but it shows where to look.’ Lena watches his hands. ‘I pushed before I looked underneath,’ she says."
        "Hal showed how a fold can stop a piece of card."
        :after #("compare-edges")
        :reveal #(#(sample tray))
        :pattern "ask ?thing to show a fold")

      (Beat "offer-choice" "weigh-hinge" ivy.id
        "You show Ivy the tape on the tray and the blank sheet beside it. Tape could hold the flap back on the bridge now, though it would cover some of the torn paper. The sheet could hold the pieces apart while you trace the edges. ‘A bridge now, or a break to look at,’ Ivy says. She has not moved either piece."
        "Ivy can choose repair or keeping the tear visible."
        :after #("show-fold")
        :pattern "weigh the two ideas with ?thing")

      (Beat "choose-repair" "choose-mending" ivy.id
        "Ivy taps the chalk road with one boot. ‘I want my crossing now,’ she says. She chooses the tape, even after Lena points out that it will cover part of the tear. ‘We saw the white bit,’ Ivy answers. Hal asks whether you will help line up the flap. Ivy nods. The flap is still loose on the tray."
        "Ivy chose to mend the bridge now."
        :after #("offer-choice")
        :group "hinge-choice"
        :pattern "choose a crossing with ?thing")

      (Beat "align-flap" "align-flap" flap
        "You lift the loose flap and bring its white edge against the torn edge of the bridge. Lena points out a corner that is a little too high. You shift the flap until the corners meet. Ivy leans over your shoulder. ‘There,’ she says. The flap rests against the bridge, but nothing holds the two pieces together yet."
        "The flap is aligned against the bridge."
        :after #("choose-repair")
        :reveal #(#(flap bridge))
        :pattern "align ?thing for repair")

      (Beat "tape-hinge" "tape-hinge" flap
        "You press the strip of tape across the tear, keeping one finger on the flap so the corners stay together. The tape shines against the dull card. Lena rubs one end down after you release it. Some of the white torn edge has disappeared underneath. Ivy touches the free side of the flap. ‘Can it go up now?’ she asks."
        "Tape now holds the aligned flap to the bridge."
        :after #("align-flap")
        :reveal #(#(tape bridge))
        :pattern "tape ?thing across the tear")

      (Beat "test-crossing" "test-crossing" bridge
        "You raise the flap a little, then lower it. This time it bends at the tape. Ivy puts a piece of blue chalk on the bridge and rolls it across with one finger. The chalk leaves a short blue line and stops at the far end. Lena laughs. ‘It made it over.’ Hal watches the taped join; the flap stays in place for this crossing."
        "Ivy rolled her chalk across the mended bridge."
        :after #("tape-hinge")
        :reveal #(#(chalk bridge))
        :pattern "test ?thing as a crossing")

      (Beat "repair-end" "finish-crossing" ivy.id
        "Ivy draws two blue lines on the road beside the tray, then points from them to the bridge. ‘That's where it goes,’ she says. Lena offers to help her make the lines meet. The chalk rests on the bridge, and the tape remains across its join. Ivy reaches for her box on the mat, then stops to show you the crossing first."
        "Ivy has a mended bridge for her road."
        :after #("test-crossing")
        :pattern "finish the crossing with ?thing")

      (Beat "choose-evidence" "choose-evidence" ivy.id
        "Ivy looks from the tape to the white edge. ‘I want to see the hill again,’ she says. She chooses to keep the pieces apart for now, even though her chalk road will have to wait for its crossing. Lena offers the blank sheet as a place for the pieces. Ivy agrees. The flap is still on the tray; no one has moved it yet."
        "Ivy chose to keep the torn edges visible."
        :after #("offer-choice")
        :group "hinge-choice"
        :pattern "choose the torn edges with ?thing")

      (Beat "save-flap" "save-flap" flap
        "You lift the flap by its sides and set it on the blank sheet, with the torn white edge facing up. Ivy follows it with her finger but stops short of touching the paper. Lena points to the little rise in the edge. ‘That's the hill,’ Ivy says. The bridge stays on the tray, and the strip of tape stays where it was."
        "The flap is on the sheet with its torn edge visible."
        :after #("choose-evidence")
        :reveal #(#(flap sheet))
        :pattern "save ?thing on the sheet")

      (Beat "trace-tear" "trace-tear" flap
        "You use a corner of the blue chalk to trace the edge of the flap on the sheet. Ivy watches the line take shape. ‘It has a hill too!’ she says. Lena notices that the line is wider than the white edge itself. Hal suggests keeping the real flap beside it, so they can compare the two rather than treating the line as the tear."
        "A blue tracing of the flap is on the sheet."
        :after #("save-flap")
        :reveal #(#(tracing sheet))
        :pattern "trace the edge of ?thing")

      (Beat "save-bridge" "save-bridge" bridge
        "You move the bridge from the tray onto the sheet, leaving a little space between its torn edge and the flap. Lena turns the sheet so Ivy can see both edges at once. The white lines look as if they might fit, but they remain apart. Ivy points to the tracing beside them. ‘That one is blue,’ she says, ‘and that one is real.’"
        "The bridge is on the sheet beside the separate flap."
        :after #("trace-tear")
        :reveal #(#(bridge sheet))
        :pattern "save ?thing beside the flap")

      (Beat "evidence-end" "finish-evidence" ivy.id
        "Ivy studies the two edges, then draws a road on the paving that stops at the tray. ‘It can wait here,’ she says. Lena offers to build another crossing from spare card later, without covering this tear. Ivy likes that idea, but leaves the two pieces where they are. Hal keeps the sheet flat while she points out the little white hill once more."
        "Ivy kept the break visible for study."
        :after #("save-bridge")
        :pattern "finish studying with ?thing")

      (Beat "box-story" "hear-box-story" ivy.id
        "Ivy points to the gray box. ‘That's where my chalk goes,’ she says. She makes an oval in the air with both hands, then holds one hand up to show how the box fits in it. ‘I brought it out for my road.’ Hal says Ivy keeps it on a shelf at home. Ivy adds, ‘I know which shelf,’ and grins."
        "Ivy described the box she brought outside."
        :pattern "hear ?thing describe her box")

      (Beat "lena-mistake" "hear-mistake" lena.id
        "Lena holds up a finger as if it were still under the bridge. ‘I thought the flap would swing the same way as the top,’ she says. ‘I didn't see the fold underneath until it split.’ Ivy puts her own finger beside Lena's. ‘The hill was inside,’ she says. Lena nods. They are talking about what they saw when it broke."
        "Lena described the mistake she noticed after the tear."
        :after #("torn")
        :pattern "hear ?thing explain her push")

      (Beat "hal-fold" "discuss-fold" hal.id
        "Hal runs a finger along the spare card's fold. ‘It stops at a different place each way,’ he says. ‘That doesn't tell us exactly how Lena's bridge was made. It does give us something to compare.’ Ivy opens her hand wide and closes it again. Hal smiles. ‘Yes, a little like that, but card won't always move as far as your hand.’"
        "Hal explained what the spare fold can and cannot show."
        :after #("show-fold")
        :pattern "discuss the spare fold with ?thing")

      (Beat "ivy-mat" "hear-mat" ivy.id
        "Ivy remembers lifting her box. ‘I held it like this,’ she says, making a small oval with her hands. She chose the dry mat because it was close enough for her to reach. Hal brushes a little chalk dust from his sleeve. ‘You made room for us to see,’ he says. Ivy points to the mat and smiles."
        "Ivy explained why she used the mat."
        :after #("settle-box")
        :pattern "hear ?thing recall the mat")

      (Beat "lena-road" "hear-road" lena.id
        "Lena points to Ivy's chalk road on the paving. ‘I made the little bridge because the road needed somewhere to cross,’ she says. ‘I wanted the end to lift, like this.’ She raises the edge of her hand. Ivy adds a turn in the air with one finger. ‘And it goes to the bakery,’ she says. Lena laughs. ‘Of course it does.’"
        "Lena and Ivy described their chalk road."
        :pattern "hear ?thing describe the road")
    )
    :rooms [road.id home.id]
    :closed [home.id]
    :cast {ivy.id road.id lena.id road.id hal.id road.id}
    :props {box.id tray
            tray road.id mat road.id bridge tray flap bridge
            tape tray sheet tray tracing None chalk tray sample None}
    :local {tray (Entity "feature" "the low tray" #("tray")
                   "A low tray on the paving has room for the small card pieces.")
            mat (Entity "feature" "the dry mat" #("mat")
                  "A small dry mat lies beside the tray.")
            bridge (Entity "feature" "the card bridge" #("bridge")
                     "A little card bridge for Ivy's chalk road.")
            flap (Entity "feature" "the bridge flap" #("flap")
                   "A small card flap with a narrow paper edge.")
            tape (Entity "feature" "the tape strip" #("tape")
                   "A short strip of tape, ready to press down.")
            sheet (Entity "feature" "the blank sheet" #("sheet")
                    "A sheet of paper with room for the little bridge and flap.")
            tracing (Entity "feature" "the blue tracing" #("tracing")
                      "A blue chalk line showing the shape of the edge of the flap.")
            chalk (Entity "feature" "the blue chalk" #("chalk")
                    "A short piece of blue chalk.")
            sample (Entity "feature" "the spare folded card" #("spare card" "folded card")
                    "A spare bit of card with a fold across it.")}
    :details {box.id "Ivy's small gray chalk box is oval and made of card."
              road.id "Paving runs along Fern Road, outside the Amin home."}
    :aliases {ivy.id #("ivy") lena.id #("lena") hal.id #("hal")
              box.id #("chalk box" "box")}
    :fixtures [box.id tray mat bridge flap tape sheet tracing chalk sample]
    :open-holders {tray "on" mat "on" bridge "on" sheet "on"}
    :answers {"where is ivys chalk box" box-place
              "where is the flap" flap-place
              "where is the bridge" bridge-place
              "where is the tape" tape-place
              "where is the chalk" chalk-place
              "where is the spare card" sample-place
              "what happened to the hinge" hinge-state
              "what did ivy choose" plan-state
              "where is the tracing" tracing-state}
    :village v))

(setv box-question #("where is ivys chalk box")
      flap-question #("where is the flap")
      bridge-question #("where is the bridge")
      tape-question #("where is the tape")
      chalk-question #("where is the chalk")
      sample-question #("where is the spare card")
      trace-question #("where is the tracing")
      common
        (+ flap-question
           #("ask lena to ease the bridge")
           flap-question
           #("hear what ivy wants")
           box-question
           #("ask ivy to lift her box")
           box-question
           #("offer the mat to ivy")
           box-question
           #("compare the torn edges with lena")
           sample-question
           #("ask hal to show a fold")
           sample-question
           #("weigh the two ideas with ivy"))
      repair-route
        (+ #("what did ivy choose" "choose a crossing with ivy"
             "what did ivy choose")
           flap-question
           #("align flap for repair")
           flap-question tape-question
           #("tape flap across the tear")
           tape-question chalk-question
           #("test bridge as a crossing")
           chalk-question
           #("finish the crossing with ivy"))
      evidence-route
        (+ #("what did ivy choose" "choose the torn edges with ivy"
             "what did ivy choose")
           flap-question
           #("save flap on the sheet")
           flap-question trace-question
           #("trace the edge of flap")
           trace-question bridge-question
           #("save bridge beside the flap")
           bridge-question
           #("finish studying with ivy"))
      extra
        #("hear ivy describe her box"
          "hear lena explain her push"
          "discuss the spare fold with hal"
          "hear ivy recall the mat"
          "hear lena describe the road"))

(setv walkthroughs
  {"repair-end" (+ common repair-route)
   "evidence-end" (+ common evidence-route)}
  optional-walkthroughs
  {"repair-end" (+ common extra repair-route)
   "evidence-end" (+ common extra evidence-route)})
