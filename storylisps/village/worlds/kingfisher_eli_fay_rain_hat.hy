"A wet brim and a little room on Dock End."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      hat (v.fact "eli-fay-rain-hat")
      eli (v.fact "eli-fay")
      zora (v.fact "zora-fay")
      home (v.fact "kingfisher-27-dock-end")
      street (v.fact "dock-end")
      space "rain-hat-umbrella-space"
      box "rain-hat-flat-box"
      paper "rain-hat-paper"
      tray "rain-hat-shallow-tray"
      patch "rain-hat-dry-patch")

(assert (= (get eli.fields "pronouns") "he"))
(assert (= (get zora.fields "pronouns") "she"))
(assert (= (hat.attribute "base") "nylon"))
(assert (and (= (hat.one "owner") eli.id)
             (hat.allowed? "shift" eli.id)))
(assert (and (= (get home.fields "access") "family")
             (= (street.attribute "access") "open")
             (in home.id (street.targets "buildings"))))

(setv entry-room street.id
      anchor-facts #("eli-fay-rain-hat" "eli-fay" "zora-fay"
                     "kingfisher-27-dock-end" "dock-end"))

(defn hat-place [w]
  (cond
    (in "wear-hat" w.story) "Eli is wearing his rain hat."
    (= (.get w.positions hat.id) box) "Eli's rain hat is on the flat box."
    True (at-item w hat.id)))

(defn paper-place [w]
  (cond
    (= (.get w.positions hat.id) box)
      "Eli says the paper is on the flat box, under his hat. You cannot see it yet."
    (= (.get w.positions paper) tray)
      (if (= (.get w.positions tray) zora.id)
        "The paper is on the tray Zora is holding."
        "The paper is on the shallow tray.")
    (= (.get w.positions box) patch)
      "The paper is on the flat box, on the dry patch under the eaves."
    True "The paper is on the flat box, in the umbrella space."))

(defn box-place [w] (at-item w box))
(defn tray-place [w] (at-item w tray))

(defn eli-plan [w]
  (cond
    (in "choose-tray" w.story)
      "Eli chose the tray for the paper. That choice did not move it."
    (in "choose-eaves" w.story)
      "Eli chose the dry patch under the eaves for the box. That choice did not move it."
    (in "show-rim" w.story)
      "Eli no longer wants to leave his wet hat on the paper. He has not chosen a place for the paper yet."
    True
      "Eli wants to keep the paper dry. He thinks his hat will cover it."))

(defn rim-state [w]
  (cond
    (in "show-rim" w.story)
      "You showed Eli the wet underside of the brim. He changed his mind about leaving the hat on the paper."
    (in "feel-rim" w.story)
      "You felt water on the underside of the brim. Eli has not been shown it yet."
    True
      "No one has checked the underside of the brim."))

(defn shelter-state [w]
  (cond
    (in "tray-end" w.story)
      "Eli and Zora are in the umbrella space. Zora holds the tray."
    (in "eaves-end" w.story)
      "Eli and Zora are in the umbrella space. The box is on the dry patch."
    True
      "The umbrella is open, but Eli and Zora have not both stepped into its space."))

(setv story-type
  (connected-story
    "Eli's Wet Brim"
    street.id
    "A drop lands on Eli's nose. Then rain taps his cream hat, which he has set on a flat box beside him. ‘My paper!’ he says. He brought the hat from its hook at home and put it over the paper when the rain began. Zora opens a wide umbrella, but the box and a tray fill the dry space beneath it. There is room for the paper, or for Eli and Zora, but not yet for all of them."
    "Find out what the wet brim is doing, then make room for Eli and Zora while protecting the paper."
    {"tray-end" #("paper-on-tray"
                  "Rain ticks on the umbrella. Zora holds the tray level while Eli stands beside her, his hat in his hand.")
     "eaves-end" #("paper-under-eaves"
                   "Rain ticks on the umbrella. The paper rests on its box under the low eaves, and Eli stands beside Zora wearing his hat.")}
    #(
      (Beat "eli-start" "hear-eli" eli.id
        "Eli points at the hat. ‘I put it there first. The paper is underneath, and the hat keeps the rain off.’ He holds out his left hand to catch a drop, then pulls it back. ‘It's a picture I made. I don't want the lines to run.’ He would also like to stand with Zora under the umbrella, but the box is in their way."
        "Eli wants both his picture and a dry place."
        :pattern "hear the trouble from ?thing")

      (Beat "zora-space" "hear-zora" zora.id
        "Zora keeps the umbrella open while rain gathers along its edge. ‘I can hold it over both of us,’ she says softly, ‘but I can't stand where that box is.’ A shallow tray lies beside the box, also under the umbrella. She glances at Eli. ‘I thought the hat would help for a moment. Let's see what that moment has done.’"
        "Zora wants room for herself and Eli."
        :after #("eli-start")
        :pattern "hear about the space from ?thing")

      (Beat "feel-rim" "feel-rim" box
        "You crouch beside the box and touch the exposed underside of the hat's round brim. A cool bead comes away on your finger. The top of the hat has caught rain, and some water has reached the edge underneath. You leave the hat where Eli put it. From here you cannot see the paper under it or tell whether the paper is wet."
        "You found water underneath the brim."
        :after #("zora-space")
        :pattern "feel the brim above ?thing")

      (Beat "show-rim" "show-rim" eli.id
        "You show Eli the bead of water on your finger and point to the underside of the brim. He bends close, then makes a small sound. ‘I thought the water would stay on top.’ He looks from the brim to Zora. ‘If it goes under, my picture could get wet too. I'll lift my hat, but I want to see the paper first.’"
        "Eli changed his mind after seeing the wet brim."
        :after #("feel-rim")
        :pattern "show the wet brim to ?thing")

      (Beat "lift-hat" "lift-hat" eli.id
        "Eli takes hold of his own hat and lifts it straight up. He holds it by the edge, clear of the box. The paper appears beneath: a thin sheet with a dark line and a pale wash of color. One corner has curled, but the line is still clear. Zora moves the umbrella a little so the paper stays under its cover."
        "Eli lifted his hat and revealed the paper."
        :after #("show-rim")
        :reveal #(#(hat.id eli.id))
        :pattern "ask ?thing to lift the hat")

      (Beat "read-picture" "read-picture" paper
        "You look closely without rubbing the sheet. Eli has drawn a bird above a blue line, with a small round sun at the top. A bead of water sits near the curled corner, not on the dark line. ‘That's the river,’ he says, pointing without touching. ‘The blue took a long time to dry. I don't want to fold it to make it fit.’"
        "You saw the picture and the curled corner."
        :after #("lift-hat")
        :pattern "study the picture on ?thing")

      (Beat "compare-places" "compare-places" zora.id
        "Zora looks at the tray, then at the dry patch below the low eaves of home. ‘We could move the paper onto the tray. I can hold it flat while you move the empty box.’ Eli points at the eaves. ‘Or the whole box could go there, with my picture still on it.’ Neither of them moves anything while they wait for you to help choose."
        "Eli and Zora found two places for the picture."
        :after #("read-picture")
        :pattern "compare the dry places with ?thing")

      (Beat "choose-tray" "choose-tray" eli.id
        "‘The tray,’ Eli says when you point to it. ‘Then I can see my picture when Zora holds it.’ Zora tests the space with her free hand and nods. She will take the tray only after the paper is on it; the empty box can then come out from under the umbrella. For now the paper remains on the box, and the tray remains beside it."
        "Eli chose the tray; nothing moved yet."
        :after #("compare-places")
        :group "picture-place"
        :pattern "choose the tray with ?thing")

      (Beat "slide-paper" "slide-paper" paper
        "You slide your hands under the dry edges of the sheet and lift it onto the shallow tray. The curled corner rises and settles without folding. Eli watches the blue line, his hat held against his coat. ‘It's still there,’ he says. The tray is still on the ground in the umbrella space; the flat box is now clear of paper."
        "You moved the paper onto the tray."
        :after #("choose-tray")
        :reveal #(#(paper tray))
        :pattern "lift the picture onto ?thing")

      (Beat "hold-tray" "hold-tray" zora.id
        "Zora bends and lifts the tray, keeping it level with one hand while she holds the umbrella with the other. The paper stays flat in the tray. ‘I can manage this for a little while,’ she says. Eli leans toward her to see the bird, then steps back to let you reach the empty box. A drop runs off the umbrella onto the paving."
        "Zora took the tray with the paper on it."
        :after #("slide-paper")
        :reveal #(#(tray zora.id))
        :pattern "offer the loaded tray to ?thing")

      (Beat "clear-box" "clear-box" box
        "You lift the empty flat box out from under the umbrella and set it on the paving beside the dry patch. Its bottom gives a little clack against the stones. Zora turns the umbrella so that it still covers her tray. Eli points into the space the box has left. ‘That's enough for my boots, and yours too, Zora.’"
        "You moved the empty box out of the umbrella space."
        :after #("hold-tray")
        :reveal #(#(box street.id))
        :pattern "clear the empty space with ?thing")

      (Beat "tray-end" "settle-tray" eli.id
        "Eli steps into the space beside Zora, still holding his hat. Zora joins him under the umbrella and tilts the tray just enough for him to see the bird, not enough for the paper to slide. ‘The sun is a bit wonky,’ Eli says. ‘I like it that way.’ Zora laughs, and a drop falls from the umbrella onto the empty paving."
        "Eli and Zora sheltered while Zora held the picture."
        :after #("clear-box")
        :reveal #(#(eli.id space) #(zora.id space))
        :pattern "shelter beside the tray with ?thing")

      (Beat "choose-eaves" "choose-eaves" eli.id
        "Eli points to the dry patch by the house. ‘The box can stay flat there. My picture won't have to move at all.’ Zora looks under the low eaves and agrees to watch the rain's edge while you move the box. Eli keeps his hat in his hand. The box and picture have not moved yet; the tray remains beside them."
        "Eli chose the dry patch; nothing moved yet."
        :after #("compare-places")
        :group "picture-place"
        :pattern "choose the eaves with ?thing")

      (Beat "move-box" "move-box" box
        "You lift the box at both ends and carry it to the dry patch under the low eaves. The paper travels on top, its curled corner shaking but not folding. Eli walks beside you with his hat in his hand. You set the box down flat. Zora watches the edge of the rain and points you toward the part of the patch that is drier than the rest."
        "You moved the box and its paper under the eaves."
        :after #("choose-eaves")
        :reveal #(#(box patch))
        :pattern "carry the picture box to ?thing")

      (Beat "wear-hat" "wear-hat" eli.id
        "Eli gives his hat a little shake away from the picture, then puts it on his head. The cream brim sits low above his eyes. ‘Now it can keep my hair dry instead,’ he says. Zora smiles and holds the umbrella while he adjusts the edge. The paper remains on the box; Eli does not use his hat to cover it again."
        "Eli put on his own rain hat."
        :after #("move-box")
        :pattern "ask ?thing to wear the hat")

      (Beat "check-eaves" "check-eaves" zora.id
        "Zora watches three drops fall from the eaves onto the paving beyond the box. She points to the clear gap between the drops and the paper. ‘It's dry there now,’ she says. ‘We can see it from the umbrella.’ Eli peers from under his brim and nods. The paper stays on the box, and the shallow tray is still in the umbrella space."
        "Zora checked the rain's edge by the box."
        :after #("wear-hat")
        :pattern "watch the eaves with ?thing")

      (Beat "eaves-end" "settle-eaves" eli.id
        "You move the unused tray out onto the paving, and Eli and Zora step into the space it leaves under the umbrella. Eli turns to watch his picture under the eaves. His hat sends a drop down the back of his coat, and he gives a surprised little hop. Zora shifts the umbrella toward him. ‘Room enough,’ she says."
        "You cleared the tray so Eli and Zora could shelter."
        :after #("check-eaves")
        :reveal #(#(tray street.id) #(eli.id space) #(zora.id space))
        :pattern "shelter beside the eaves with ?thing")

      (Beat "hat-story" "hat-story" eli.id
        "Eli tells you that his rain hat usually lives on a hook at home. He fetched it himself before he came outside. ‘It's mine,’ he says, turning his palm up. ‘If you want to use it, ask me.’ He likes the firm round edge because he can find it quickly with his fingers, even when he is looking at something else."
        "Eli explained his hat and where he keeps it."
        :after #("eli-start")
        :pattern "hear the hat story from ?thing")

      (Beat "picture-story" "picture-story" eli.id
        "‘The bird is going the other way,’ Eli says. He holds out a finger and draws a little line in the air. ‘I made the river first, then the bird. I nearly put its wing in the blue.’ He grins at the thought. The picture is thin enough to curl at a corner, so he wants to keep it flat rather than fold it."
        "Eli described making his picture."
        :after #("read-picture")
        :pattern "hear the bird story from ?thing")

      (Beat "umbrella-test" "umbrella-test" space
        "You stand at the edge of the umbrella space and stretch out your arms. Zora watches where your sleeves end. ‘Two people can stand close together there,’ she says, ‘but the box and tray take up the place where their feet would go.’ You step back again. The umbrella makes a steady soft sound as the rain meets it."
        "You tested the width of the umbrella space."
        :after #("zora-space")
        :pattern "measure the shelter at ?thing")

      (Beat "zora-thought" "zora-thought" zora.id
        "Zora says she saw Eli put the hat over the paper when the first drops came. ‘I thought the same as he did: a cover would keep the picture dry. I didn't think about water reaching the underside of the brim.’ She speaks quietly, without asking Eli to hide his mistake. ‘I'm glad you felt the edge before we left it there.’"
        "Zora described what she thought when the rain began."
        :after #("show-rim")
        :pattern "hear the first thought from ?thing")
    )
    :rooms [street.id home.id]
    :closed [home.id]
    :cast {eli.id street.id zora.id street.id}
    :props {hat.id box
            space street.id
            box space
            paper box
            tray space
            patch street.id}
    :local {space (Entity "feature" "the umbrella space" #("umbrella" "shelter")
                    "The space beneath Zora's open umbrella.")
            box (Entity "feature" "the flat box" #("box")
                  "A flat box with a broad top.")
            paper (Entity "feature" "the picture paper" #("paper" "picture")
                    "A thin sheet with a bird, a blue river and a round sun.")
            tray (Entity "feature" "the shallow tray" #("tray")
                   "A shallow tray wide enough for the paper.")
            patch (Entity "feature" "the dry patch" #("patch")
                    "A patch of paving below the low eaves of 27 Dock End.")}
    :fixtures [hat.id space box paper tray patch]
    :open-holders {space "in" box "on" tray "on" patch "on"}
    :holder-covers {box hat.id}
    :aliases {eli.id #("eli") zora.id #("zora") hat.id #("hat" "rain hat")}
    :answers {"where is the hat" hat-place
              "where is the paper" paper-place
              "where is the box" box-place
              "where is the tray" tray-place
              "what has eli decided" eli-plan
              "what happened to the brim" rim-state
              "who is under the umbrella" shelter-state}
    :village v))

(setv common
  #("hear the trouble from eli"
    "where is the paper"
    "hear about the space from zora"
    "feel the brim above box"
    "what happened to the brim"
    "show the wet brim to eli"
    "what has eli decided"
    "where is the hat"
    "where is the paper"
    "ask eli to lift the hat"
    "where is the hat"
    "where is the paper"
    "study the picture on paper"
    "compare the dry places with zora"))

(setv walkthroughs
  {"tray-end"
    (+ common
      #("choose the tray with eli"
        "what has eli decided"
        "where is the paper"
        "lift the picture onto paper"
        "where is the paper"
        "where is the tray"
        "offer the loaded tray to zora"
        "where is the tray"
        "where is the paper"
        "where is the box"
        "clear the empty space with box"
        "where is the box"
        "who is under the umbrella"
        "shelter beside the tray with eli"
        "who is under the umbrella"))
   "eaves-end"
    (+ common
      #("choose the eaves with eli"
        "what has eli decided"
        "where is the box"
        "where is the paper"
        "carry the picture box to box"
        "where is the box"
        "where is the paper"
        "where is the hat"
        "ask eli to wear the hat"
        "where is the hat"
        "watch the eaves with zora"
        "where is the tray"
        "who is under the umbrella"
        "shelter beside the eaves with eli"
        "where is the tray"
        "who is under the umbrella"))})

(setv optional-walkthroughs
  {"tray-end"
    (+ common
      #("hear the hat story from eli"
        "hear the bird story from eli"
        "measure the shelter at umbrella"
        "hear the first thought from zora"
        "choose the tray with eli"
        "where is the paper"
        "lift the picture onto paper"
        "where is the paper"
        "where is the tray"
        "offer the loaded tray to zora"
        "where is the tray"
        "where is the box"
        "clear the empty space with box"
        "where is the box"
        "who is under the umbrella"
        "shelter beside the tray with eli"
        "who is under the umbrella"))})
