"A stripe that belongs to the light."
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      bottle (v.fact "noel-kim-water-bottle")
      noel (v.fact "noel-kim")
      ari (v.fact "ari-kim")
      tess (v.fact "tess-lark")
      home (v.fact "birchfield-27-orchard-bank")
      road (v.fact "orchard-bank")
      tray "shade-play-tray"
      mat "shade-play-mat"
      near-stand "shade-play-near-stand"
      side-stand "shade-play-side-stand"
      screen "shade-play-screen")

(assert (and (= (bottle.one "owner") noel.id)
             (bottle.allowed? "shift" noel.id)))
(assert (and (= (bottle.attribute "base") "steel")
             (= (bottle.attribute "mark") "none")
             (= (get bottle.fields "state") "ready")))
(assert (and (= (get noel.fields "pronouns") "he")
             (= (get ari.fields "pronouns") "they")
             (< (get ari.fields "age") (get noel.fields "age"))
             (in noel.id (ari.targets "parent"))))
(assert (and (= (get home.fields "access") "family")
             (= (home.one "street") road.id)
             (= (bottle.one "kept-at") home.id)))
(assert (and (= (road.attribute "access") "open")
             (in "birch-walk" (road.targets "joins"))
             (in noel.id (tess.targets "neighbor"))))

(setv entry-room road.id
      anchor-facts #("noel-kim-water-bottle" "noel-kim" "ari-kim"
                     "tess-lark" "birchfield-27-orchard-bank"
                     "orchard-bank" "birch-walk"))

(defn bottle-place [w] (at-item w bottle.id))
(defn screen-place [w] (at-item w screen))

(defn stripe-state [w]
  (cond
    (in "return-screen" w.story)
      "The screen is back on the near stand. Noel lifted the bottle first, so the screen is not making the old stripe across it on the tray."
    (in "slide-screen" w.story)
      "The screen is on the side stand. When it moved, the stripe moved off the bottle."
    (in "wipe-stripe" w.story)
      "Noel wiped across the stripe, but it stayed. The screen has not been moved yet."
    True
      "A dark stripe crosses the bottle while the screen stands near the tray."))

(defn ari-state [w]
  (cond
    (in "check-light" w.story)
      "Ari said the stripe might be a shadow. The screen test showed the stripe move when the screen moved."
    (in "ari-notice" w.story)
      "Ari said the stripe might be a shadow. The screen test has not happened yet."
    (in "wipe-stripe" w.story)
      "Ari watched Noel wipe the stripe and began to point toward the screen."
    True
      "Ari is watching the stripe and has not yet explained what they noticed."))

(defn plan-state [w]
  (cond
    (in "move-to-mat" w.story)
      "Noel chose the mat and moved his bottle there."
    (in "lift-bottle" w.story)
      "Noel chose to carry his bottle and lifted it from the tray."
    (in "choose-mat" w.story)
      "Noel chose the mat. His bottle is still on the tray."
    (in "choose-hand" w.story)
      "Noel chose to carry his bottle. It is still on the tray."
    (in "discuss-places" w.story)
      "Noel has heard both ideas and has not chosen a place for his bottle."
    True
      "Noel has not chosen what to do with his bottle after the test."))

(defn wipe-state [w]
  (if (in "wipe-stripe" w.story)
      "Noel tried wiping the stripe. His cloth crossed it, but the stripe stayed."
      "Noel has not tried wiping the stripe yet."))

(setv story-type
  (connected-story
    "Ari and the Wandering Stripe"
    road.id
    "A dark stripe has come into view across Noel's tan water bottle. It sits on a small tray outside 27 Orchard Bank, with a narrow card standing nearby. Noel rubs his thumb beside the stripe. ‘Was that there before?’ Ari crouches to look, while Tess waits with a strip of cloth over her arm. They all want to know what they are seeing."
    "Find out what makes the stripe, then help Noel decide where his bottle will rest."
    {"hand-end" #("bottle-in-hand" "Noel holds his bottle, and the screen stands near the empty tray.")
     "mat-end" #("bottle-on-mat" "Noel's bottle stands on the mat, and the screen remains on the side stand.")}
    #(
      (Beat "wipe-stripe" "wipe-stripe" noel.id
        "‘I'll wipe it off,’ Noel says. He draws a small cloth across the tan surface, once and then again. The dark stripe stays exactly where it was. He holds up the clean cloth, looking confused. ‘Well, that didn't work.’ Ari puts a finger in the air beside the bottle, but waits for Noel to finish looking at the cloth."
        "Noel tried to wipe away the stripe; it stayed."
        :pattern "ask ?thing to wipe the stripe")
      (Beat "ari-notice" "hear-shadow" ari.id
        "‘Not dirt,’ Ari says in a low voice. They point from the dark stripe toward the narrow screen. ‘That makes it.’ Noel looks from their finger to the card. ‘A shadow? I thought it was on the bottle.’ Ari nods and asks you to move the screen, not the bottle. Tess holds her cloth still to leave the light clear."
        "Ari suggested that the screen makes a shadow."
        :after #("wipe-stripe") :pattern "hear what ?thing noticed")
      (Beat "near-edge" "trace-edge" ari.id
        "Ari shows you with one finger how a shadow can have an edge. They stop their finger before touching the bottle. ‘Here, then not here,’ they say, making a little line in the air. Noel follows the movement and admits that he had been looking at the middle of the dark stripe, not at either end of it."
        "Ari drew attention to the edge of the stripe."
        :after #("ari-notice") :pattern "trace the edge with ?thing")
      (Beat "slide-screen" "slide-screen" screen
        "You lift the small screen by its base and slide it from the near stand to the side stand. A soft patch of shade travels across the tray. The dark stripe leaves the bottle as the card moves. Ari gives a quick, pleased laugh. Noel bends close, keeping his hands at his sides, and looks again at the tan surface."
        "The visitor moved the screen; its shadow moved off the bottle."
        :after #("ari-notice")
        :reveal #(#(screen side-stand))
        :pattern "slide ?thing aside")
      (Beat "check-light" "check-light" noel.id
        "Noel bends to see the place where the stripe crossed the bottle. ‘Plain,’ he says. He checks the gray trim and the tan surface without lifting it. ‘Ari, you were right. I tried to clean a shadow.’ Ari grins. Tess turns her cloth toward the light and says that a change of place can make a useful difference to what a person sees."
        "Noel checked the bottle after the screen moved."
        :after #("slide-screen") :pattern "check the light with ?thing")
      (Beat "tess-view" "compare-view" tess.id
        "Tess holds up her strip of cloth between two fingers. One fold looks dark against the rest, though the cloth is all one color. She opens the fold and the dark line changes. ‘I nearly called that a stripe too,’ she says. Ari asks to see the fold once more, and Tess makes it slowly enough for them to follow."
        "Tess showed Ari another change made by shade."
        :after #("check-light") :pattern "compare the cloth with ?thing")
      (Beat "discuss-places" "discuss-places" noel.id
        "Noel wants his bottle ready for a walk, but Ari wants a little longer to see it in the light. Tess points out the clear mat beside the tray. ‘You could carry it now, or let it stand there while Ari looks,’ she says. Noel considers both. He has not lifted the bottle or chosen a place for it yet."
        "Noel considered carrying the bottle or setting it on the mat."
        :after #("check-light") :pattern "discuss the bottle places with ?thing")
      (Beat "choose-hand" "choose-hand" noel.id
        "‘I'll carry it,’ Noel says. He wants his hand free to guide Ari when they start walking, so he plans to hold the bottle at his other side. Ari asks for one more look first. Noel turns toward them and agrees to lift it slowly. The bottle remains on the tray while they make their plan."
        "Noel chose to carry the bottle; it is still on the tray."
        :after #("discuss-places") :group "bottle-place"
        :pattern "choose the carrying plan with ?thing")
      (Beat "lift-bottle" "lift-bottle" noel.id
        "Noel grips his bottle and lifts it clear of the tray. The gray trim catches a little light as he turns it toward Ari. His hand covers part of the tan surface, but the place where the stripe was is clear. ‘No line here,’ Ari says. Noel keeps the bottle in his own hand and smiles at them."
        "Noel lifted his bottle from the tray and holds it."
        :after #("choose-hand") :reveal #(#(bottle.id noel.id))
        :pattern "lift the bottle with ?thing")
      (Beat "return-screen" "return-screen" screen
        "With Noel holding the bottle away from the tray, you carry the screen back to the near stand. A narrow shadow falls across the empty tray instead. Tess lays her strip of cloth beside it and follows the dark edge with her finger. ‘There it is again, somewhere else,’ she says. Ari leans in to see without touching her cloth."
        "The visitor returned the screen; its shadow falls on the empty tray."
        :after #("lift-bottle") :reveal #(#(screen near-stand))
        :pattern "return ?thing to the near stand")
      (Beat "hand-check" "show-tray" ari.id
        "Ari points to the shadow on the tray and then to Noel's hand. ‘The bottle went away first,’ they say. Noel agrees, and lets them look at the part of the bottle his fingers do not cover. Tess lifts her cloth away from the tray. ‘Now I know where that line came from,’ she says, folding the cloth over her arm."
        "Ari compared the shadow on the tray with the bottle Noel holds."
        :after #("return-screen") :pattern "show the empty tray to ?thing")
      (Beat "hand-end" "finish-hand" noel.id
        "Noel holds his bottle at his side and offers Ari his other hand. They take it, still looking back at the narrow shadow on the tray. ‘Next time I'll look before I wipe,’ Noel says. Ari shakes their head. ‘Ask me!’ Tess laughs, and Noel promises to ask. The bottle stays with him as they get ready to walk."
        "Noel kept the bottle in his hand."
        :after #("hand-check") :pattern "finish the carrying plan with ?thing")
      (Beat "choose-mat" "choose-mat" noel.id
        "‘The mat, please,’ Noel says. He would like Ari to have a clear view while he waits beside them. Tess points to its middle, where there is room for the bottle to stand. Ari watches Noel's hand, ready for him to move it. For now, the bottle is still on the tray and the screen is still at the side."
        "Noel chose the mat; his bottle is still on the tray."
        :after #("discuss-places") :group "bottle-place"
        :pattern "choose the mat plan with ?thing")
      (Beat "move-to-mat" "move-to-mat" noel.id
        "Noel lifts his bottle from the tray and sets its steel base in the middle of the mat. He takes his hand away. Ari crouches until their eyes are level with the gray trim, then moves their head a little from side to side. The bottle stands where Noel placed it, with its plain tan side in view."
        "Noel moved his bottle from the tray to the mat."
        :after #("choose-mat") :reveal #(#(bottle.id mat))
        :pattern "move the bottle to the mat with ?thing")
      (Beat "mat-check" "show-mat" ari.id
        "Ari walks a short way around the mat. They point to the plain side of the bottle, then to the other side as it comes into view. ‘No stripe here either.’ Noel crouches beside them instead of lifting it again. Tess keeps her cloth over her arm and waits while Ari takes another slow step and looks back at the screen."
        "Ari looked at the bottle from more than one side."
        :after #("move-to-mat") :pattern "show the mat to ?thing")
      (Beat "mat-cloth" "show-cloth" tess.id
        "Tess lays the end of her cloth beside the mat, leaving space around the bottle. She folds one edge over and opens it again. Ari watches the dark fold appear and disappear. ‘That one moves too,’ they say. Tess picks up her cloth, pleased with the comparison, and leaves the bottle standing on the mat for Ari."
        "Tess showed Ari a changing fold beside the mat."
        :after #("mat-check") :pattern "show the fold with ?thing")
      (Beat "mat-end" "finish-mat" noel.id
        "Noel leaves his bottle standing on the mat while Ari takes a last look. ‘I nearly rubbed it all morning,’ he says. ‘You saw the screen before I did.’ Ari gives a big smile and points toward the side stand. Tess gathers her cloth and gives them room. Noel can pick up his bottle for the walk when Ari is ready."
        "Noel left his bottle on the mat for Ari to see."
        :after #("mat-cloth") :pattern "finish the mat plan with ?thing")
      (Beat "noel-word" "ask-word" noel.id
        "‘I called it a mark before I knew,’ Noel says. He rubs the clean cloth between his fingers. ‘I saw something dark and thought it had to be on the bottle.’ He gives Ari a quick smile. ‘You didn't call it dirt. You looked for what might be making it.’ Pleased, Ari says, ‘The card!’"
        "Noel explained why he first called the stripe a mark."
        :after #("ari-notice") :pattern "ask ?thing about the word mark")
      (Beat "ari-test" "hear-test" ari.id
        "Ari holds up a hand and lets its shadow cross Noel's sleeve. They spread their fingers, and the shadow opens into separate lines. ‘Again,’ they say, closing their hand. Noel copies them with his free hand. Tess watches the two shapes change and asks Ari whether they can make a very small shadow. Ari curls one finger."
        "Ari showed how a hand can make a changing shadow."
        :after #("ari-notice") :pattern "hear ?thing suggest another test")
      (Beat "tess-fold" "ask-fold" tess.id
        "Tess pinches her cloth into a narrow fold. ‘I want to see the color, not just the dark line in the fold,’ she says. She opens the cloth over her arm and lets Ari touch one corner. ‘The light can make me think two bits are different, so I like to open it out before I decide.’ Ari smooths the corner with one hand."
        "Tess explained why she opens a fold to see its color."
        :after #("ari-notice") :pattern "ask ?thing about the fold")
      (Beat "noel-bottle" "ask-bottle" noel.id
        "Noel describes the bottle he brought out from home: tan, with gray trim and a steel base. ‘It's a good fit for my hand,’ he says. ‘I keep it on the shelf at home, and I brought it out for our walk.’ Ari makes an oval in the air with both hands. Noel says that is the shape he means."
        "Noel described his bottle and where he keeps it."
        :after #("wipe-stripe") :pattern "ask ?thing about his bottle")
      (Beat "ari-memory" "ask-memory" ari.id
        "‘You wiped it,’ Ari tells Noel, moving their hand through the air. ‘It stayed.’ Noel makes the same movement and laughs at himself. ‘It did. I should have listened when you started pointing.’ Ari points once more, this time at his cloth. ‘Clean!’ they say. Noel holds it up so they can see that he agrees."
        "Ari remembered Noel's failed attempt to wipe the stripe."
        :after #("ari-notice") :pattern "ask ?thing what happened first")
    )
    :rooms [road.id home.id "birch-walk"]
    :closed [home.id]
    :cast {noel.id road.id ari.id road.id tess.id road.id}
    :props {bottle.id tray
            tray road.id mat road.id
            near-stand road.id side-stand road.id
            screen near-stand}
    :local {tray (Entity "feature" "the small tray" #("tray")
                   "A small tray with room for a bottle.")
            mat (Entity "feature" "the clear mat" #("mat")
                  "A clear mat beside the tray.")
            near-stand (Entity "feature" "the near stand" #("near stand")
                         "A small stand near the tray.")
            side-stand (Entity "feature" "the side stand" #("side stand")
                         "A small stand to one side of the tray.")
            screen (Entity "feature" "the shade screen" #("screen")
                     "A narrow card standing upright on a small base.")}
    :details {bottle.id "Noel's bottle is tan, with gray trim and a steel base. It is oval, dull and plain."}
    :aliases {noel.id #("noel") ari.id #("ari") tess.id #("tess")
              bottle.id #("bottle")}
    :fixtures [bottle.id tray mat near-stand side-stand screen]
    :open-holders {tray "on" mat "on" near-stand "on" side-stand "on"}
    :answers {"where is noels bottle" bottle-place
              "where is the shade screen" screen-place
              "what is the stripe" stripe-state
              "what did ari notice" ari-state
              "what is noels plan" plan-state
              "what did noel try" wipe-state}
    :village v))

(setv places #("where is noels bottle" "where is the shade screen")
      common
        (+ #("ask noel to wipe the stripe")
           places
           #("hear what ari noticed"
             "what did ari notice"
             "slide screen aside")
           places
           #("what is the stripe"
             "check the light with noel"
             "discuss the bottle places with noel"
             "what is noels plan")))

(setv walkthroughs
  {"hand-end"
    (+ common
       #("choose the carrying plan with noel"
         "what is noels plan")
       places
       #("lift the bottle with noel")
       places
       #("return screen to the near stand")
       places
       #("show the empty tray to ari"
         "finish the carrying plan with noel"))
   "mat-end"
    (+ common
       #("choose the mat plan with noel"
         "what is noels plan")
       places
       #("move the bottle to the mat with noel")
       places
       #("show the mat to ari"
         "show the fold with tess"
         "finish the mat plan with noel"))})

(setv optional-walkthroughs
  {"hand-end"
    (+ #("ask noel to wipe the stripe"
         "ask noel about his bottle"
         "hear what ari noticed"
         "trace the edge with ari"
         "ask noel about the word mark"
         "hear ari suggest another test"
         "ask tess about the fold"
         "ask ari what happened first"
         "go to birch walk"
         "go to orchard bank")
       places
       #("slide screen aside")
       places
       #("check the light with noel"
         "compare the cloth with tess"
         "discuss the bottle places with noel"
         "choose the carrying plan with noel")
       places
       #("lift the bottle with noel")
       places
       #("return screen to the near stand")
       places
       #("show the empty tray to ari"
         "finish the carrying plan with noel"))
   "mat-end"
    (+ #("ask noel to wipe the stripe"
         "hear what ari noticed"
         "trace the edge with ari")
       places
       #("slide screen aside")
       places
       #("check the light with noel"
         "compare the cloth with tess"
         "discuss the bottle places with noel"
         "choose the mat plan with noel")
       places
       #("move the bottle to the mat with noel")
       places
       #("ask noel about his bottle"
         "ask noel about the word mark"
         "hear ari suggest another test"
         "ask tess about the fold"
         "ask ari what happened first"
         "show the mat to ari"
         "show the fold with tess"
         "finish the mat plan with noel"))})
