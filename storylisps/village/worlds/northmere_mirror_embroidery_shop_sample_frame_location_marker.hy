"An interrupted rehearsal outside the Mirror Embroidery Shop."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      marker (v.fact "mirror-embroidery-shop-sample-frame-location-marker")
      shop (v.fact "mirror-embroidery-shop")
      frame (v.fact "mirror-embroidery-shop-sample-frame")
      road (v.fact "dock-leaf")
      bryn (v.fact "bryn-lake")
      nell (v.fact "nell-lake")
      orla (v.fact "orla-finn")
      patch "rehearsal-patch"
      mat "rehearsal-mat"
      slab "rehearsal-slab"
      lid "rehearsal-lid"
      arrow "rehearsal-arrow")

(assert (and (= (marker.one "owner") shop.id)
             (= (marker.one "kept-at") frame.id)))
(assert (and (= (marker.attribute "base") "wood")
             (= (marker.attribute "shape") "oval")
             (marker.allowed? "lend" bryn.id)
             (marker.allowed? "shift" bryn.id)))
(assert (and (= (get shop.fields "access") "staff")
             (= (get frame.fields "setting") "inside")
             (= (get frame.fields "access") "staff")))
(assert (and (= (get bryn.fields "pronouns") "they")
             (= (get nell.fields "pronouns") "she")
             (= (get orla.fields "pronouns") "she")))
(assert (and (= (road.attribute "access") "open")
             (= (shop.one "street") road.id)
             (in bryn.id (orla.targets "neighbor"))))

(setv entry-room road.id
      anchor-facts #("mirror-embroidery-shop-sample-frame-location-marker"
                     "mirror-embroidery-shop"
                     "mirror-embroidery-shop-sample-frame"
                     "dock-leaf"
                     "bryn-lake"
                     "nell-lake"
                     "orla-finn"))

(defn marker-place [w]
  (if (= (.get w.positions marker.id) frame.id)
    "The marker is on the high shelf at the Sample Frame, inside the shop."
    (at-item w marker.id)))

(defn lid-place [w]
  (at-item w lid))

(defn rehearsal-plan [w]
  (cond
    (in "choose-soft" w.story)
      "Nell chose the soft mat for the lid. Bryn will use the marker as a quiet cue."
    (in "choose-ring" w.story)
      "Nell chose the paving slab for the lid. Orla will listen for the ring and the words after it."
    (in "hear-orla" w.story)
      "Nell can choose a soft sound on the mat or a ring on the paving slab."
    True
      "The rehearsal stopped at an unexpected sound; Nell has not chosen what to do with it."))

(defn nell-hearing [w]
  (cond
    (in "ring-trial" w.story)
      "Nell heard the ring, waited for it to fade, and then said her line."
    (in "soft-trial" w.story)
      "Nell heard the soft tap and watched Bryn's marker before saying her line."
    (in "missed-line" w.story)
      "Nell heard the lid ring and tried to speak into the sound. Orla could not hear the end of her line."
    (in "listen" w.story)
      "Nell heard the lid hit the paving. She stopped before her next line."
    True
      "Nell stopped at the sound of the lid; she has not tried the line again."))

(defn audience-listening [w]
  (cond
    (in "ring-trial" w.story)
      "Orla listened through the ring for the words that came after it."
    (in "soft-trial" w.story)
      "Orla listened for Nell's words after the soft tap and watched the marker."
    (in "hear-orla" w.story)
      "Orla wants enough time to hear Nell's whole line. She is ready to try either sound."
    (in "missed-line" w.story)
      "Orla heard the beginning of Nell's line, but the ring covered the end."
    True
      "Orla is waiting outside to hear Nell rehearse."))

(setv story-type
  (connected-story
    "Nell and the Sound Between Lines"
    road.id
    "A tin lid hits the paving with a bright clank. Nell stops in the middle of a line, and Orla lifts a hand to her ear. Bryn looks from the lid to Nell. They are at a rehearsal outside the Mirror Embroidery Shop, with Orla as their audience. The lid is still turning on a clear patch; a cloth mat and a paving slab lie nearby."
    "Help Nell make the interruption part of her rehearsal, then see who receives the marker."
    {"soft-end" #("marker-loaned-to-visitor"
                   "Bryn smiles as the visitor holds the marker ready for another quiet cue.")
     "ring-end" #("marker-loaned-to-nell"
                   "Nell holds the marker and waits for the last of the ring to fade.")}
    #((Beat "listen" "listen-interruption" nell.id
        "Nell holds her mouth open for the next word, but the lid goes on ringing. ‘That wasn't my line,’ she says. Orla laughs once, then stops to listen as the sound gets thinner. Bryn gives Nell time to finish watching the lid. ‘We don't have to start again at once,’ they say. Nell asks you to find out what made the sound last so long."
        "Nell noticed the sound and paused."
        :pattern "listen for the interruption with ?thing")

      (Beat "trace" "trace-ring" lid
        "You crouch beside the tin lid. Its edge is round, and the last little movement against the paving makes a thin, high sound. Nell watches your finger follow the air above the edge. ‘It went round after it fell,’ she says. Orla bends to listen too. The lid settles on the patch, with the mat and a flat paving slab within reach."
        "The moving edge of the lid made the last thin sound."
        :after #("listen")
        :pattern "trace the sound of ?thing")

      (Beat "fetch-marker" "fetch-cue" bryn.id
        "Bryn has an idea. ‘There's a plain wooden marker inside. I can hold it up when Nell is ready for her line.’ They go into the shop and return with the actual Sample Frame location marker from its high shelf. The cream oval rests in their hand. ‘I can lend it for a little while,’ Bryn says, ‘and then I'll take it back inside.’"
        "Bryn brought the marker outside and holds it."
        :after #("trace")
        :reveal #(#(marker.id bryn.id))
        :pattern "ask ?thing to fetch the marker")

      (Beat "missed-line" "try-over-ring" nell.id
        "Nell asks you to give the lid one light tap on the patch. It rings, and she speaks at once: ‘The boat is coming—’ The end of her line disappears under the sound. She had thought she could be louder than the ring. Orla shakes her head. ‘I heard the boat, but not where it was going.’ Nell looks surprised, then asks for another way."
        "Nell spoke over the ring; Orla missed the end."
        :after #("fetch-marker")
        :pattern "try the line over the ring with ?thing")

      (Beat "hear-orla" "hear-audience" orla.id
        "Orla speaks softly, so Nell comes a little closer. ‘I want to hear all of it, not just the first part. The sound can stay if it has a place of its own.’ She points to the mat and then to the slab. Nell can make the lid quieter on the cloth, or let it ring and wait. Bryn holds the marker low while Nell thinks."
        "Orla offered two ways to give the words room."
        :after #("missed-line")
        :pattern "hear the audience idea from ?thing")

      (Beat "choose-soft" "choose-soft-sound" nell.id
        "Nell points at the cloth mat. ‘Little sound,’ she says. ‘Then the boat.’ She wants the audience to hear the tap without losing her words. Bryn offers to lift the marker after the tap, so she can see when to begin. Nell nods, but nobody has moved the lid yet. Its round edge is still resting on the patch."
        "Nell chose a soft tap; the lid has not moved."
        :after #("hear-orla")
        :group "sound-choice"
        :pattern "choose the soft sound with ?thing")

      (Beat "soft-move" "slide-to-mat" lid
        "You slide the lid from the patch onto the cloth mat. The metal makes a short scrape, then the cloth takes up the last of the movement. Nell presses one finger lightly on the rim and takes it away. ‘It stopped!’ she says. Orla watches from the other side of the mat. The lid now lies flat on the cloth."
        "The lid moved from the patch to the mat."
        :after #("choose-soft")
        :reveal #(#(lid mat))
        :pattern "slide ?thing onto the mat")

      (Beat "soft-cue" "show-soft-cue" bryn.id
        "Bryn holds the cream marker where Nell can see it, then lowers it again. ‘I'll raise it after the little sound, not during it.’ They try the movement once without speaking. Nell follows the oval with her eyes, and Orla asks to see it from where she stands. Bryn turns their hand a little; the plain face is clear in the soft light."
        "Bryn showed Nell and Orla the quiet cue."
        :after #("soft-move")
        :pattern "practise the quiet cue with ?thing")

      (Beat "soft-trial" "try-soft-line" nell.id
        "You tap the lid on the mat. It answers with a short, dull sound. Bryn raises the marker, and Nell says, ‘The boat is coming home.’ Orla hears every word and gives Nell a small wave. ‘The little sound made me listen,’ she says. Nell tries the last word again, this time drawing it out until Bryn's hand comes down."
        "Nell spoke after the soft tap and visible cue."
        :after #("soft-cue")
        :pattern "try the quiet line with ?thing")

      (Beat "soft-end" "accept-quiet-marker" bryn.id
        "Bryn offers you the marker by its rounded edge. ‘Would you hold the cue for the next turn? I'm lending it to you for the rehearsal.’ You accept the light wooden oval. Nell asks you to keep it low until the tap, and Orla moves where she can see both your hand and Nell. The lid remains flat on the mat."
        "Bryn lent the marker to the visitor."
        :after #("soft-trial")
        :reveal #(#(marker.id "pack"))
        :pattern "accept the quiet marker from ?thing")

      (Beat "choose-ring" "choose-ringing-sound" nell.id
        "Nell points past the mat to the flat slab. ‘Big sound,’ she says. ‘I'll wait for it.’ Orla likes the idea of hearing the ring end before the line begins. Bryn offers the marker as a sign that Nell can start when she is ready. The lid is still on the patch; Nell has chosen a place, but hasn't put it there."
        "Nell chose the ringing sound; the lid has not moved."
        :after #("hear-orla")
        :group "sound-choice"
        :pattern "choose the ringing sound with ?thing")

      (Beat "ring-move" "slide-to-slab" lid
        "You slide the lid from the patch onto the flat paving slab. Its edge catches for a moment, making a bright little click. Nell leans forward, waiting for more, but the lid settles. ‘That was only the edge,’ she says. Orla stands where she can hear both Nell and the slab. The lid now rests on the stone."
        "The lid moved from the patch to the paving slab."
        :after #("choose-ring")
        :reveal #(#(lid slab))
        :pattern "slide ?thing onto the slab")

      (Beat "ring-listen" "test-ringing-space" orla.id
        "Orla asks for a light tap. You touch the lid, and the sound rises, then grows quieter. She holds up one finger until she can no longer hear it. Nell nearly starts before the finger comes down, then catches herself and grins. ‘That takes longer than I thought.’ Bryn keeps the marker in their hand; the next line has not started yet."
        "Orla and Nell listened for the ring to fade."
        :after #("ring-move")
        :pattern "test the ringing space with ?thing")

      (Beat "ring-trial" "try-ringing-line" nell.id
        "You tap the lid again. Nell watches Orla's raised finger, waits through the bright ring, and begins when the finger comes down. ‘The boat is coming home.’ This time Orla hears the whole line. ‘I nearly said it too soon,’ Nell says, pleased that she caught herself. Bryn lifts the marker after her words, ready to offer it for her next turn."
        "Nell waited for the ring and spoke the whole line."
        :after #("ring-listen")
        :pattern "try the ringing line with ?thing")

      (Beat "ring-end" "lend-ringing-marker" bryn.id
        "Bryn holds the marker out to Nell. ‘Would you like to show us when the next line is ready? I'm lending it to you for this rehearsal.’ Nell takes the wooden oval in both hands. Orla offers to tap the lid next, and Nell tells her to wait until the marker is low. The lid stays on the paving slab."
        "Bryn lent the marker to Nell."
        :after #("ring-trial")
        :reveal #(#(marker.id nell.id))
        :pattern "lend the ringing marker with ?thing")

      (Beat "feel-mat" "feel-cloth-mat" mat
        "You run a hand over the cloth mat. Its surface is soft enough to take some of the movement from a hard edge. Nell presses her palm beside yours. ‘It doesn't sound like the paving,’ she says, and pats it once. Orla hears only a small tap. Bryn says the cloth could make a sound easier to leave behind."
        "The cloth made a small sound under Nell's hand."
        :after #("trace")
        :pattern "feel the surface of ?thing")

      (Beat "test-slab" "test-paving-slab" slab
        "You touch the flat paving slab with a knuckle. The stone gives a hard, short click. Orla tries it too, then cups a hand beside her ear. ‘I can tell where that came from,’ she says. Nell puts her own hand on the stone instead of knocking and smiles at the cool surface. The slab stays where it is."
        "The paving made a short click when touched."
        :after #("trace")
        :pattern "test the surface of ?thing")

      (Beat "remember-line" "recall-covered-words" nell.id
        "Nell tells you the words Orla missed: ‘Coming home.’ She says them once in a very small voice and once with her mouth wide open. Neither way changes what happened during the earlier ring. Orla repeats the words back to her, and Nell nods. ‘That's it. The boat knows where to go.’ Bryn gives the two of them a quick smile."
        "Nell supplied the words covered by the earlier ring."
        :after #("missed-line")
        :pattern "recall the covered words with ?thing")

      (Beat "marker-detail" "ask-marker-shape" bryn.id
        "Bryn turns the marker gently in their hand. Its cream face is plain, with no writing to read; its round edge fits comfortably against their fingers. ‘It marks a location at the Sample Frame,’ they explain. ‘For this little rehearsal, we can use the shape as a sign instead.’ Nell says the oval looks a bit like a small boat."
        "Bryn described the marker and its rehearsal use."
        :after #("fetch-marker")
        :pattern "ask ?thing about the marker shape")

      (Beat "draw-arrow" "draw-listening-arrow" orla.id
        "Orla takes a little piece of chalk from her pocket and draws an arrow on the clear patch, pointing toward Nell's place. ‘That's where I'm listening,’ she says. Nell walks beside the arrow and points the same way. The pale mark stays on the paving when she steps back. It is a sign for the audience, not a mark on Bryn's wooden marker."
        "Orla drew a chalk arrow toward Nell's place."
        :after #("hear-orla")
        :reveal #(#(arrow patch))
        :pattern "draw the listening arrow with ?thing")

      (Beat "audience-detail" "ask-listening-place" orla.id
        "Orla tells you why she chose her place outside. ‘From here I can see Nell's face and hear her without standing right over her.’ Nell turns toward her and says, ‘Can you see my boat face?’ Orla nods with a straight face. Bryn has to cover a smile. Orla says an audience can move a little if a better view is needed."
        "Orla explained where she likes to listen."
        :after #("listen")
        :pattern "ask ?thing about her listening place"))

    :rooms [road.id shop.id frame.id]
    :closed [shop.id frame.id]
    :cast {bryn.id road.id nell.id road.id orla.id road.id}
    :props {marker.id frame.id
            patch road.id
            mat road.id
            slab road.id
            lid patch
            arrow None}
    :local {patch (Entity "feature" "clear patch" #("patch")
                   "A clear patch of paving outside the shop.")
            mat (Entity "feature" "cloth mat" #("mat")
                 "A soft cloth mat on the paving.")
            slab (Entity "feature" "paving slab" #("slab")
                  "A flat stone slab beside the patch.")
            lid (Entity "feature" "tin lid" #("lid")
                 "A round tin lid with a thin edge.")
            arrow (Entity "feature" "chalk arrow" #("arrow")
                   "A pale chalk arrow pointing toward Nell's place.")}
    :fixtures [patch mat slab lid arrow]
    :open-holders {patch "on" mat "on" slab "on"}
    :aliases {bryn.id #("bryn")
              nell.id #("nell")
              orla.id #("orla")
              marker.id #("marker")}
    :answers {"where is the marker" marker-place
              "where is the lid" lid-place
              "what is the plan" rehearsal-plan
              "what did nell hear" nell-hearing
              "what is the audience listening for" audience-listening}
    :village v))

(setv common
  #("listen for the interruption with nell"
    "where is the marker?"
    "where is the lid?"
    "trace the sound of lid"
    "ask bryn to fetch the marker"
    "where is the marker?"
    "try the line over the ring with nell"
    "hear the audience idea from orla"))

(setv soft-route
  #("choose the soft sound with nell"
    "what is the plan?"
    "where is the lid?"
    "slide lid onto the mat"
    "where is the lid?"
    "practise the quiet cue with bryn"
    "try the quiet line with nell"
    "what did nell hear?"
    "accept the quiet marker from bryn"))

(setv ring-route
  #("choose the ringing sound with nell"
    "what is the plan?"
    "where is the lid?"
    "slide lid onto the slab"
    "where is the lid?"
    "test the ringing space with orla"
    "try the ringing line with nell"
    "what did nell hear?"
    "lend the ringing marker with bryn"))

(setv walkthroughs
  {"soft-end" (+ common soft-route)
   "ring-end" (+ common ring-route)})

(setv optional-walkthroughs
  {"soft-end" (+ common
                 #("feel the surface of mat"
                   "test the surface of slab"
                   "recall the covered words with nell"
                   "ask bryn about the marker shape"
                   "draw the listening arrow with orla"
                   "ask orla about her listening place")
                 soft-route)
   "ring-end" (+ common
                 #("ask orla about her listening place"
                   "draw the listening arrow with orla"
                   "feel the surface of mat"
                   "test the surface of slab"
                   "recall the covered words with nell"
                   "ask bryn about the marker shape")
                 ring-route)})
