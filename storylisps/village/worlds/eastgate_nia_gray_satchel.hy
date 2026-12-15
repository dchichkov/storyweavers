"A line crosses Nia's satchel and keeps going."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      satchel (v.fact "nia-gray-satchel")
      nia (v.fact "nia-gray")
      bina (v.fact "bina-gray")
      jem (v.fact "jem-nash")
      home (v.fact "eastgate-27-gravel-cross")
      street (v.fact "gravel-cross")
      mat "nia-sight-mat"
      stand "nia-sight-stand"
      side "nia-sight-side-stand"
      screen "nia-sight-screen"
      tray "nia-sight-tray"
      card "nia-sight-card")

(assert (= (satchel.one "owner") nia.id))
(assert (= (satchel.attribute "base") "cloth"))
(assert (satchel.allowed? "shift" nia.id))
(assert (and (= (get nia.fields "pronouns") "she")
             (= (get bina.fields "pronouns") "she")
             (= (get jem.fields "pronouns") "they")))
(assert (and (= (get home.fields "access") "family")
             (= (street.attribute "access") "open")
             (in "milk-row" (street.targets "joins"))))

(setv entry-room street.id
      anchor-facts #("nia-gray-satchel" "nia-gray" "bina-gray" "jem-nash"
                     "eastgate-27-gravel-cross" "gravel-cross"))

(defn satchel-place [w]
  (at-item w satchel.id))

(defn screen-place [w]
  (at-item w screen))

(defn card-place [w]
  (at-item w card))

(defn line-state [w]
  (cond
    (in "slide-screen" w.story)
      "The screen was moved to the side. The line went off the satchel and the mat; it was a shadow."
    (in "side-view" w.story)
      "From the side you saw the dark line continue across the mat. The screen has not been moved yet."
    True
      "From the end of the mat the dark line looks like a mark on the satchel. The screen is still on its stand."))

(defn jem-state [w]
  (cond
    (in "tell-jem" w.story)
      "Jem first thought the line was ink. After the screen moved, they saw the line move with its shadow."
    (in "side-view" w.story)
      "Jem first thought the line was ink. You have seen it continue onto the mat, but the screen is still in place."
    True
      "Jem has called the dark line ink. That is what they think they saw, not yet a settled answer."))

(defn promise-state [w]
  (if (in "remember-promise" w.story)
    "Bina remembered promising to ask Nia before moving the satchel. Nia has kept the choice of where it goes."
    "Bina has not yet told you about her promise to ask Nia before moving the satchel."))

(defn plan-state [w]
  (cond
    (in "hand-end" w.story)
      "Nia is holding her satchel, with its flap closed."
    (in "close-flap" w.story)
      "Nia holds the satchel and has closed its flap."
    (in "lift-satchel" w.story)
      "Nia has picked up the satchel and holds it herself."
    (in "choose-hand" w.story)
      "Nia chose to hold the satchel, but it is still on the mat."
    (in "tray-end" w.story)
      "Nia's satchel is on the tray, with the white card beside it."
    (in "align-card" w.story)
      "The satchel is on the tray and the white card is beside it."
    (in "place-satchel" w.story)
      "Nia has placed the satchel on the tray; the white card is still on the stand."
    (in "choose-tray" w.story)
      "Nia chose the tray, but the satchel is still on the mat."
    (in "weigh-plans" w.story)
      "Nia is thinking about whether to hold the satchel or leave it on the tray."
    True
      "Nia has not yet chosen where to put the satchel."))

(setv story-type
  (connected-story
    "The Line That Kept Going"
    street.id
    "‘Ink!’ Jem says, reaching toward a dark line across Nia's satchel. Nia catches their eye, and their hand stops in the air. Her small tan satchel rests on a mat outside 27 Gravel Cross. A gray screen stands nearby. Bina is setting out a tray; she looks from Jem's hand to Nia. The paved street is bright, and a little breeze turns the corner of a white card."
    "Find out what makes the line, then help Nia carry out her choice for the satchel."
    {"hand-end" #("satchel-held" "Nia keeps the satchel in her own hand as the three of them stand together.")
     "tray-end" #("satchel-on-tray" "The satchel and the white card remain side by side on the tray.")}

    #((Beat "call-jem" "call-jem" jem.id
       "Jem draws their hand back. ‘Sorry. I thought that was a stripe of ink, and I nearly rubbed it.’ They crouch at the end of the mat instead. The dark line seems to cut straight across the tan cloth. Nia puts a hand on her knee. ‘Please don't rub it. I want to know what it is first.’"
       "Jem stopped before touching the satchel."
       :pattern "call ?thing about the line")

      (Beat "remember-promise" "remember-promise" bina.id
       "Bina sets down the tray. ‘I promised Nia I'd ask before I moved her satchel,’ she says quietly. ‘Let's leave it where she put it while we look.’ Nia nods. She brought it outside herself and laid it on the mat. Jem folds their hands. ‘Then I'll look with my eyes, not my fingers.’"
       "Bina remembered her promise to ask Nia."
       :after #("call-jem")
       :pattern "recall the promise with ?thing")

      (Beat "side-view" "side-view" nia.id
       "Nia leads you a step to the side of the mat. From here the line looks less like a stripe sewn into the bag: a thin dark bit continues beyond its round edge and across the mat. ‘There!’ she says. Jem comes around to see. Bina points without touching. The gray screen stands between the sunlight and that dark bit."
       "The side view showed the line continuing onto the mat."
       :after #("remember-promise")
       :pattern "view the edge with ?thing")

      (Beat "slide-screen" "slide-screen" nia.id
       "‘Move the screen, not my bag,’ Nia says. Bina steadies the first stand while you lift the gray screen to the side stand. The dark line slides across the mat and off the satchel. Jem opens their mouth, then laughs. The tan cloth is plain where the line was. Nia's satchel has not moved from the mat."
       "The visitor moved the screen and its shadow left the satchel."
       :after #("side-view")
       :reveal #(#(screen side))
       :pattern "slide the screen with ?thing")

      (Beat "tell-jem" "tell-jem" jem.id
       "You point out where the line went. Jem follows it with one finger in the air, then looks back at the plain cloth. ‘I was ready to scrub a shadow,’ they say. ‘That would have been an odd bit of work.’ Nia grins. Bina picks up the white card from the stand, then sets it back in the same place."
       "Jem recognized that the line was a shadow."
       :after #("slide-screen")
       :pattern "tell ?thing about the shadow")

      (Beat "weigh-plans" "weigh-plans" nia.id
       "Nia presses her palms together. ‘I can hold it while we talk, or I can put it on Bina's tray and see the whole side.’ Bina says the tray is clear. Jem would like another look but doesn't reach for the bag. Nia looks to you. ‘Which would you pick? I'll move it myself when we've decided.’"
       "Nia offered two places for her satchel."
       :after #("tell-jem")
       :pattern "weigh the places with ?thing")

      (Beat "choose-hand" "choose-hand" nia.id
       "You suggest that Nia hold the satchel. She tries the idea out loud: ‘I can close the flap and keep it with me.’ Jem agrees to stand back so she has room. Bina leaves the tray where it is. Nia has made her choice, but the satchel is still lying on the mat; she hasn't picked it up yet."
       "Nia chose to hold the satchel."
       :after #("weigh-plans")
       :group "satchel-place-choice"
       :pattern "choose holding with ?thing")

      (Beat "lift-satchel" "lift-satchel" nia.id
       "Nia bends, takes the firm grip in her left hand, and lifts the satchel from the mat. Its round edge clears the cloth, leaving the mat bare. She holds the bag close against her side. Jem shifts back a step without touching it. ‘That fits,’ Nia says, giving the handle a small, satisfied tug."
       "Nia lifted the satchel and holds it."
       :after #("choose-hand")
       :reveal #(#(satchel.id nia.id))
       :pattern "lift the satchel with ?thing")

      (Beat "hand-view" "hand-view" jem.id
       "Jem looks at the empty mat from the end where they first stood. ‘Without the bag, I can't make that same mistake from here,’ they say. ‘I saw a line on the cloth earlier; I didn't see ink go onto it.’ Nia keeps the satchel at her side. Bina turns the empty tray so its edge is clear of the mat."
       "Jem separated the earlier sight from what they can see now."
       :after #("lift-satchel")
       :pattern "compare the empty mat with ?thing")

      (Beat "close-flap" "close-flap" nia.id
       "Nia brings the flap down over the opening while she holds the satchel. ‘Now my things won't fall out when I walk,’ she says. She doesn't ask anyone else to hold it. Bina offers her the space beside the tray, and Nia steps there with the handle still in her hand. The mat stays empty."
       "Nia closed the flap while holding her satchel."
       :after #("hand-view")
       :pattern "close the flap with ?thing")

      (Beat "hand-end" "hand-end" nia.id
       "Nia swings the satchel once, gently, and lets it rest against her side again. ‘I like knowing where it is,’ she says. Jem points at the side stand instead of the bag. ‘And I know where my ink went.’ Bina smiles. Nia keeps the handle; no one has to reach across her to move the satchel."
       "Nia kept the satchel in her hand."
       :after #("close-flap")
       :pattern "finish the hand plan with ?thing")

      (Beat "choose-tray" "choose-tray" nia.id
       "You suggest the tray, where the side will be easy to see. Nia considers it, then nods. ‘I want to look at the whole shape, not just where the line was.’ Bina holds her hands away from the satchel. The tray is ready beside the mat, but the bag is still on the mat until Nia moves it."
       "Nia chose the tray."
       :after #("weigh-plans")
       :group "satchel-place-choice"
       :pattern "choose the tray with ?thing")

      (Beat "place-satchel" "place-satchel" nia.id
       "Nia lifts the satchel by its grip and sets it on the tray. The mat is empty now. She turns the bag so its plain tan side faces the people standing near her, then takes her hands away. ‘There. I did that bit,’ she says. Bina holds the tray steady and gives Nia room to look."
       "Nia moved the satchel from the mat to the tray."
       :after #("choose-tray")
       :reveal #(#(satchel.id tray))
       :pattern "place the satchel with ?thing")

      (Beat "align-card" "align-card" bina.id
       "Bina offers you the white card from the stand. You take it and lay it on the tray beside the satchel, leaving a gap between them. Against the white, the tan cloth looks warm, more so than it did beside the gray screen. ‘That's a better way to compare,’ Bina says. The card stays flat despite the little breeze."
       "The visitor placed the white card beside the satchel."
       :after #("place-satchel")
       :reveal #(#(card tray))
       :pattern "align the card with ?thing")

      (Beat "tray-view" "tray-view" jem.id
       "Jem comes to the end of the tray and peers along the satchel's round edge. ‘No ink from here, either,’ they say. Nia points to the plain side, then to the white card. ‘The card makes the color easier to see.’ Jem nods, keeping their hands at their sides. The screen remains on its side stand."
       "Jem viewed the satchel beside the white card."
       :after #("align-card")
       :pattern "compare the tray view with ?thing")

      (Beat "tray-end" "tray-end" nia.id
       "Nia leaves the satchel on the tray for another look. She traces its oval shape in the air without touching the cloth. ‘I want a little more time with it here,’ she says. Bina stays beside the tray, and Jem finds a place where they can see without leaning over it. The white card rests alongside the bag."
       "Nia left the satchel and card on the tray."
       :after #("tray-view")
       :pattern "finish the tray plan with ?thing")

      (Beat "bina-color" "bina-color" bina.id
       "Bina holds up her open hand against the light. ‘A dark bit can change how a color looks,’ she says. ‘I paint, so I often want to compare one color with another.’ She tilts her hand, making its shadow cross her sleeve. Nia watches the shadow move. ‘That one doesn't need washing either,’ she says."
       "Bina showed how a shadow changes a view of color."
       :after #("remember-promise")
       :pattern "ask ?thing about color")

      (Beat "nia-shape" "nia-shape" nia.id
       "‘It's an oval,’ Nia says, drawing a round shape in the air with one finger. ‘Not a circle. It's longer this way.’ She turns her finger through the air and laughs at her own rather shaky shape. ‘The edge is round too. I like that it doesn't catch on me when I carry it.’"
       "Nia described the shape she likes."
       :after #("side-view")
       :pattern "ask ?thing about the shape")

      (Beat "jem-mistake" "jem-mistake" jem.id
       "Jem rubs their own thumb against a fingertip. ‘At the first end of the mat I saw the line on the bag and thought it stopped there. I didn't look beyond the edge.’ They smile at Nia. ‘You were right to stop me. I'd have been trying to rub out a shadow with my thumb.’"
       "Jem explained their first mistaken view."
       :after #("tell-jem")
       :pattern "ask ?thing about the mistake")

      (Beat "bina-light" "bina-light" bina.id
       "‘The useful bit was past the edge,’ Bina says. ‘From the side we could see the line go onto the mat. Moving the screen let us check what made it.’ She holds two fingers apart to show a small gap. ‘If we'd only stood at the end, that little bit might have stayed out of sight.’"
       "Bina recalled the side view and the test."
       :after #("slide-screen")
       :pattern "ask ?thing about the side view")

      (Beat "nia-grip" "nia-grip" nia.id
       "Nia curls her left hand as though holding a handle. ‘The grip is firm, and the bag is light enough for me,’ she says. ‘I brought it outside because I wanted to carry my own things.’ She opens her hand again. ‘If I want help moving it another time, I can ask for it.’"
       "Nia explained why she brought her satchel outside."
       :after #("remember-promise")
       :pattern "ask ?thing about the grip"))

    :rooms [street.id home.id]
    :closed [home.id]
    :cast {nia.id street.id bina.id street.id jem.id street.id}
    :props {satchel.id mat
            mat street.id
            stand street.id
            side street.id
            screen stand
            tray street.id
            card stand}
    :local {mat (Entity "feature" "the mat" #("mat")
                  "A small cloth mat on the paved street.")
            stand (Entity "feature" "the first stand" #("first stand" "stand")
                    "A low stand for the gray screen and the white card.")
            side (Entity "feature" "the side stand" #("side stand")
                   "A low stand a little to the side of the mat.")
            screen (Entity "feature" "the gray screen" #("screen" "gray screen")
                     "A narrow gray screen that can stand upright.")
            tray (Entity "feature" "the tray" #("tray")
                   "Bina's shallow tray has a flat surface.")
            card (Entity "feature" "the white card" #("card" "white card")
                   "A plain white card, light enough for a breeze to lift its corner.")}
    :details {street.id "The paved street passes the front of 27 Gravel Cross. There is room beside the mat to change where you stand."
              home.id "The family's home stands beside the street."
              satchel.id "A small tan cloth satchel with plain sides and a round edge."}
    :aliases {nia.id #("nia")
              bina.id #("bina")
              jem.id #("jem")
              satchel.id #("satchel")}
    :fixtures [satchel.id mat stand side screen tray card]
    :open-holders {mat "on" stand "on" side "on" tray "on"}
    :answers {"where is the satchel" satchel-place
              "where is the screen" screen-place
              "where is the white card" card-place
              "what is the line" line-state
              "what did jem think" jem-state
              "what did bina promise" promise-state
              "what is nias plan" plan-state}
    :village v))

(setv common
  #("call jem about the line"
    "recall the promise with bina"
    "view the edge with nia"
    "where is the screen"
    "what is the line"
    "slide the screen with nia"
    "where is the screen"
    "what is the line"
    "tell jem about the shadow"
    "weigh the places with nia"))

(setv walkthroughs
  {"hand-end"
    (+ common
       #("where is the satchel"
         "what is nias plan"
         "choose holding with nia"
         "where is the satchel"
         "what is nias plan"
         "lift the satchel with nia"
         "where is the satchel"
         "what is nias plan"
         "compare the empty mat with jem"
         "close the flap with nia"
         "finish the hand plan with nia"))
   "tray-end"
    (+ common
       #("where is the satchel"
         "what is nias plan"
         "choose the tray with nia"
         "where is the satchel"
         "what is nias plan"
         "place the satchel with nia"
         "where is the satchel"
         "what is nias plan"
         "where is the white card"
         "align the card with bina"
         "where is the white card"
         "compare the tray view with jem"
         "finish the tray plan with nia"))})

(setv optional-walkthroughs
  {"tray-end"
    (+ common
       #("ask bina gray about color"
         "ask nia gray about the shape"
         "ask jem nash about the mistake"
         "ask bina about the side view"
         "ask nia about the grip"
         "choose the tray with nia"
         "place the satchel with nia"
         "align the card with bina"
         "compare the tray view with jem"
         "finish the tray plan with nia"))})
