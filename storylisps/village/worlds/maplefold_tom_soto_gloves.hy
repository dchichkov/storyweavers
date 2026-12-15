"Tom Soto's gloves and a crowded shelter."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      gloves (v.fact "tom-soto-gloves")
      tom (v.fact "tom-soto")
      moss (v.fact "moss-dan")
      home (v.fact "maplefold-21-maple-drive")
      road (v.fact "maple-drive")
      shelter "soto-rain-shelter"
      shelf "soto-rain-shelf"
      crate "soto-rain-crate"
      tray "soto-rain-tray"
      plant "soto-rain-plant"
      mat "soto-rain-mat"
      patch "soto-rain-patch")

(assert (= (gloves.one "owner") tom.id))
(assert (gloves.allowed? "lend" tom.id))
(assert (= (gloves.attribute "base") "wool"))
(assert (and (= (get tom.fields "pronouns") "he")
             (= (get moss.fields "pronouns") "they")
             (in moss.id (tom.targets "neighbor"))))
(assert (and (= (get home.fields "access") "family")
             (= (home.one "street") road.id)
             (= (road.attribute "access") "open")))

(setv entry-room road.id
      anchor-facts #("tom-soto-gloves" "tom-soto" "moss-dan"
                     "maplefold-21-maple-drive" "maple-drive"))

(defn gloves-place [w]
  (at-item w gloves.id))

(defn tray-place [w]
  (at-item w tray))

(defn crate-place [w]
  (at-item w crate))

(defn shelter-state [w]
  (if (and (= (.get w.positions tom.id) shelter)
           (= (.get w.positions moss.id) shelter))
    "Tom and Moss are under the shelter."
    (if (in "test-gap" w.story)
      "Tom and Moss have tested the gap, but they are not under the shelter yet."
      "Tom and Moss are beside the shelter, not under it.")))

(defn plan-state [w]
  (cond
    (in "lend-moss" w.story)
      "Tom has lent the gloves to Moss."
    (in "lend-visitor" w.story)
      "Tom has lent the gloves to you."
    (in "choose-out" w.story)
      "Tom and Moss chose the patch for the crate. The loan has not happened yet."
    (in "choose-high" w.story)
      "Tom and Moss chose the shelf for the crate. The loan has not happened yet."
    (in "loan-talk" w.story)
      "Tom is willing to lend his gloves, but has not yet passed them to anyone."
    True
      "Tom has not yet offered a loan."))

(defn leaf-state [w]
  (if (in "catch-tray" w.story)
    "Moss saw the leaf bend when the tray tipped. It stood up again after you caught the tray."
    "The leaf is on the tray, which is tipping on the crate."))

(setv story-type
 (connected-story
  "The Blue Gloves Under the Awning"
  road.id
  "A gust lifts the edge of a little folding shelter on Maple Drive. A tray tips on a wooden crate, and the green leaf in it bends toward the paving. Moss reaches for the shelter; Tom has his blue gloves in one hand. Rain taps the roof. There is room for two under it, if they can find somewhere else for the crate."
  "Catch the tray, make room under the shelter, and help Tom lend his gloves."
  {"lend-moss" #("gloves-with-moss"
                 "Moss has Tom's gloves, and the tray is on the shelter shelf.")
   "lend-visitor" #("gloves-with-visitor"
                    "You have Tom's gloves, and the tray is on the raised crate.")}
  #((Beat "catch-tray" "catch-tray" moss.id
     "You catch the tray before it slides off the crate. Moss steadies the little plant with a finger beside its pot, not on the leaf. Together you lower the tray onto the mat by your feet. The leaf pops up again. ‘Oh,’ Moss says, breathing out. ‘I thought I'd lost that one.’ Rain makes dark dots around the mat."
     "You caught the tray and set it on the mat."
     :reveal #(#(tray mat))
     :pattern "catch the tray with ?thing")
    (Beat "push-crate" "push-crate" tom.id
     "Tom gives the empty crate a quick push under the folding shelter. ‘There. Now we can all get in.’ The crate stops across the narrow way in, and the shelf above it leaves little room to step past. Tom tries a sideways step and bumps his boot. He looks down, then gives a short laugh. ‘No. I've made a door out of a box.’"
     "Tom pushed the crate across the entrance."
     :after #("catch-tray")
     :reveal #(#(crate shelter))
     :pattern "push the crate with ?thing")
    (Beat "see-gap" "see-gap" moss.id
     "Moss bends to look along the entrance. Rain ticks on the little roof, but the mat is still outside its edge. ‘The plant needs the dry side,’ they say. ‘So do we. I don't want to lift the tray over that crate while the leaf is waving about.’ Tom looks where they are looking and stops trying to squeeze past."
     "Moss pointed out the blocked way and the exposed tray."
     :after #("push-crate")
     :pattern "study the gap with ?thing")
    (Beat "loan-talk" "loan-talk" tom.id
     "Tom opens his hand to show the small blue wool gloves. Their gray trim is dark against his palm. ‘I brought these out from home. They're mine, and I can lend them,’ he says. Moss rubs their hands together. Tom adds, ‘You could hold them for me instead, if Moss wants both hands free for the plant.’ He keeps the pair for now."
     "Tom offered a choice of people who could borrow his gloves but kept them."
     :after #("see-gap")
     :pattern "discuss the gloves with ?thing")
    (Beat "test-gap" "test-gap" moss.id
     "You hold the shelter edge while Moss takes one careful step toward the opening. Their boot meets the crate before their shoulder is under the roof. Tom has to move aside to let them back out. ‘That's not two places,’ Moss says. ‘That's one very good place for a crate.’ They smile at Tom, who gives the box a bow."
     "The blocked entrance failed the test."
     :after #("loan-talk")
     :pattern "test the entrance with ?thing")
    (Beat "choose-out" "choose-out" tom.id
     "Tom points to a clear patch beside the mat. ‘We could set my mistake out there, then use the shelf for the tray.’ Moss nods. They would like the gloves for their cold hands once the plant is sheltered. You agree to help with the crate. Nobody has moved it yet; it still sits across the entrance."
     "Tom chose the patch for the crate and the shelf for the tray."
     :after #("test-gap") :group "crate-plan"
     :pattern "choose the outside patch with ?thing")
    (Beat "shift-out" "shift-out" tom.id
     "You take one end of the small crate and Tom takes the other. It is light without the tray. You lift it clear of the entrance and set it on the patch, away from the mat. Tom steps through the space you have made and comes back out again. ‘A door,’ he says, pleased. Rain drums on the empty crate."
     "You and Tom moved the crate to the patch."
     :after #("choose-out")
     :reveal #(#(crate patch))
     :pattern "shift the crate outside with ?thing")
    (Beat "shelf-tray" "shelf-tray" moss.id
     "You lift the tray by its two sides while Moss walks beside you, watching the leaf. The shelf is fixed under the shelter and has a low edge. You slide the tray onto it. Moss turns the pot a little so the leaf has room without brushing the roof. The mat outside is empty, and the plant is under cover."
     "You moved the tray from the mat to the shelf."
     :after #("shift-out")
     :reveal #(#(tray shelf))
     :pattern "slide the tray to the shelf with ?thing")
    (Beat "enter-out" "enter-out" moss.id
     "Moss bends low and goes under the edge first; Tom follows and stands on the other side of the shelf. They can both stay out of the rain without leaning over the plant. Moss holds their cold hands near their coat. ‘I can see the leaf from here,’ they say. Tom looks at the gloves in his palm, then at Moss."
     "Tom and Moss stepped under the shelter."
     :after #("shelf-tray")
     :reveal #(#(moss.id shelter) #(tom.id shelter))
     :pattern "make room under cover with ?thing")
    (Beat "lend-moss" "lend-moss" tom.id
     "Tom places the blue gloves in Moss's hands. Moss pulls them on and holds up the gray cuffs with a smile. ‘A little room at the ends, but warm.’ Tom closes his empty hand and watches the rain run off the shelter edge. The tray stays on the shelf, where Moss can see the leaf without holding it."
     "Tom lent his gloves to Moss."
     :after #("enter-out")
     :reveal #(#(gloves.id moss.id))
     :pattern "lend the gloves to moss with ?thing")
    (Beat "choose-high" "choose-high" tom.id
     "Tom looks up at the fixed shelf. ‘The crate is small enough to sit there. We could set the tray on the crate and keep it above our elbows.’ Moss likes the idea of holding the shelter edge while the tray goes up. They ask whether you will hold Tom's gloves during the work. The crate has not moved yet."
     "Tom chose the shelf for the crate and the crate for the tray."
     :after #("test-gap") :group "crate-plan"
     :pattern "choose the high shelf with ?thing")
    (Beat "raise-crate" "raise-crate" tom.id
     "You and Tom lift the empty crate to the shelf and set it flat, well back from the edge. The shelf holds it without a wobble. Moss presses the shelter edge steady while Tom gives the crate a gentle push to test it. It stays put. The entrance is clear now, and the top of the crate is ready for the tray."
     "You and Tom raised the crate onto the shelf."
     :after #("choose-high")
     :reveal #(#(crate shelf))
     :pattern "raise the crate with ?thing")
    (Beat "raise-tray" "raise-tray" moss.id
     "Moss holds the shelter edge while you lift the tray from the mat. Tom guides one corner onto the crate, then lets you slide it back until it sits flat. The leaf moves from side to side once and settles above their shoulders. ‘I can still see it,’ Moss says, tipping their head. The mat is empty, and the tray is under the roof."
     "You moved the tray from the mat to the raised crate."
     :after #("raise-crate")
     :reveal #(#(tray crate))
     :pattern "raise the tray with ?thing")
    (Beat "enter-high" "enter-high" tom.id
     "Tom bends low and goes in beside Moss. The crate is above the clear entrance, and there is room for them both below it. Moss keeps one hand on the shelter edge as the wind gives it a small shake. Tom checks the tray from the side without reaching over either person. ‘It stayed flat,’ he says. ‘Now, about these gloves.’"
     "Tom and Moss stepped under the shelter."
     :after #("raise-tray")
     :reveal #(#(moss.id shelter) #(tom.id shelter))
     :pattern "join moss under cover with ?thing")
    (Beat "lend-visitor" "lend-visitor" tom.id
     "Tom passes his gloves to you. They are light and soft, with the gray trim folded together. ‘Please hold them while Moss has that edge,’ he says. Moss puts another hand on the roof to keep it steady and looks up at the tray. Tom has both hands free now too. Above them, the little leaf is still, though rain rattles close by."
     "Tom lent his gloves to the visitor."
     :after #("enter-high")
     :reveal #(#(gloves.id "pack"))
     :pattern "borrow the gloves from ?thing")
    (Beat "leaf-note" "leaf-note" moss.id
     "Moss describes the moment the tray tipped. ‘I saw the leaf bend, and I thought it would catch on the crate. Then you caught the tray and it stood up again.’ They hold a finger near their own sleeve to show the bend. ‘It's a new leaf. I'd rather not test how many times it can do that.’"
     "Moss described what they saw when the tray tipped."
     :after #("catch-tray")
     :pattern "ask ?thing about the leaf")
    (Beat "rain-note" "rain-note" moss.id
     "Moss listens to the rain for a moment. ‘I came out with the plant for a little light. I didn't expect a shower quite so soon.’ They smile at the sound on the roof. ‘I like rain when I can watch it. Today I would also like dry shoulders and a leaf that stays on its plant.’"
     "Moss explained why they wanted shelter."
     :pattern "ask ?thing about the rain")
    (Beat "mistake-note" "mistake-note" tom.id
     "Tom points toward the entrance as he remembers his quick push. ‘I saw an empty space and filled it. I didn't see that it was the way in.’ He taps his boot, where it met the crate during his sideways step. ‘The box won that little test. Next time I'll look at the space a person needs, too.’"
     "Tom recalled how the crate blocked the entrance."
     :after #("test-gap")
     :pattern "ask ?thing about the blocked entrance")
    (Beat "shelf-note" "shelf-note" moss.id
     "Moss taps the shelter's little shelf. It is fixed to the frame and has a low edge along the back. ‘I put it on when I set up the shelter,’ they say. ‘It's meant for light things. The tray and that empty crate are both light enough, though there isn't room for them side by side.’"
     "Moss described the fixed shelf."
     :after #("catch-tray")
     :pattern "ask ?thing about the shelf")
    (Beat "wool-note" "wool-note" tom.id
     "Tom describes his gloves with a tailor's quick attention. ‘Blue wool, gray at the edge, and a plain back. They're a small pair, so they won't fit every hand.’ He rubs his thumb against his palm as if feeling the wool. ‘I keep them at home on a hook. I brought them out with me today.’"
     "Tom described his wool gloves and their usual hook."
     :pattern "ask ?thing about the wool")
    (Beat "plant-note" "plant-note" moss.id
     "Moss leans close enough to show you the little pot without touching its leaf. ‘I want it to have light, but a hard drop could spoil the new part of the plant. The tray keeps the pot level when I move it.’ They spread their hands to show how they take the tray by both sides. ‘It doesn't need a long trip today.’"
     "Moss explained why the plant needs a level tray."
     :after #("catch-tray")
     :pattern "ask ?thing about the plant"))
  :rooms [road.id home.id]
  :closed [home.id]
  :cast {tom.id road.id moss.id road.id}
  :props {gloves.id tom.id
          shelter road.id
          shelf shelter
          crate road.id
          tray crate
          plant tray
          mat road.id
          patch road.id}
  :local {shelter (Entity "feature" "the folding shelter" #("shelter" "awning")
                    "A little folding shelter with a roof and a fixed shelf.")
          shelf (Entity "feature" "the shelter shelf" #("shelf")
                  "A light shelf fixed under the shelter, with a low edge at the back.")
          crate (Entity "feature" "the wooden crate" #("crate" "box")
                  "A small, light wooden crate with a flat top.")
          tray (Entity "feature" "the plant tray" #("tray")
                 "A shallow tray with room for the little pot.")
          plant (Entity "feature" "the little plant" #("plant" "leaf" "pot")
                  "A little plant in a pot, with one new green leaf.")
          mat (Entity "feature" "the pavement mat" #("mat")
                "A small mat beside the shelter.")
          patch (Entity "feature" "the clear patch" #("patch")
                  "A clear patch of paving beside the mat.")}
  :fixtures [gloves.id shelter shelf crate tray plant mat patch]
  :open-holders {shelter "in" shelf "on" crate "on" tray "on"
                 mat "on" patch "on"}
  :aliases {tom.id #("tom") moss.id #("moss") gloves.id #("gloves")}
  :details {road.id "Maple Drive has a paved walk. A little folding shelter stands beside the way."
            home.id "Tom's home is closed to visitors."
            tom.id "Tom Soto has a quick smile and speaks in a lively voice."
            moss.id "Moss Dan is a gardener with a low voice."
            gloves.id "Tom's small blue wool gloves have gray trim."}
  :answers {"where are toms gloves" gloves-place
            "where is the tray" tray-place
            "where is the crate" crate-place
            "who is under the shelter" shelter-state
            "what is the plan" plan-state
            "what happened to the leaf" leaf-state}
  :village v))

(setv common #("catch the tray with moss"
               "push the crate with tom"
               "study the gap with moss"
               "discuss the gloves with tom"
               "test the entrance with moss"))

(setv walkthroughs
 {"lend-moss"
  (+ common #("choose the outside patch with tom"
              "shift the crate outside with tom"
              "slide the tray to the shelf with moss"
              "make room under cover with moss"
              "lend the gloves to moss with tom"))
  "lend-visitor"
  (+ common #("choose the high shelf with tom"
              "raise the crate with tom"
              "raise the tray with moss"
              "join moss under cover with tom"
              "borrow the gloves from tom"))})

(setv optional-walkthroughs
 {"lend-moss"
  (+ common #("ask moss about the leaf"
              "ask moss about the rain"
              "ask tom about the blocked entrance"
              "ask moss about the shelf"
              "ask tom about the wool"
              "ask moss about the plant"
              "choose the outside patch with tom"
              "shift the crate outside with tom"
              "slide the tray to the shelf with moss"
              "make room under cover with moss"
              "lend the gloves to moss with tom"))
  "lend-visitor"
  (+ common #("ask moss about the rain"
              "ask moss about the shelf"
              "choose the high shelf with tom"
              "raise the crate with tom"
              "raise the tray with moss"
              "join moss under cover with tom"
              "ask tom about the blocked entrance"
              "ask moss about the leaf"
              "ask tom about the wool"
              "ask moss about the plant"
              "borrow the gloves from tom"))})
