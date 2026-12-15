"A surprise under Lena's rain hat."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      hat (v.fact "lena-amin-rain-hat")
      lena (v.fact "lena-amin")
      hal (v.fact "hal-amin")
      ivy (v.fact "ivy-amin")
      home (v.fact "fernwick-21-fern-road")
      road (v.fact "fern-road"))

(assert (and (= (hat.one "owner") lena.id)
             (= (hat.attribute "base") "nylon")
             (hat.allowed? "shift" lena.id)))
(assert (and (= (get lena.fields "pronouns") "she")
             (= (get ivy.fields "pronouns") "she")
             (= (get hal.fields "pronouns") "he")))
(assert (and (= (get home.fields "access") "family")
             (= (home.one "street") road.id)))
(assert (and (= (road.attribute "access") "open")
             (in home.id (road.targets "buildings"))))
(assert (and (in ivy.id (lena.targets "sibling"))
             (in lena.id (hal.targets "child"))))

(setv entry-room road.id
      anchor-facts #("lena-amin-rain-hat" "lena-amin" "hal-amin"
                     "ivy-amin" "fernwick-21-fern-road" "fern-road")
      sheet "rain-secret-sheet"
      ribbon "rain-secret-ribbon"
      stone "rain-secret-stone"
      patch "rain-secret-patch"
      box "rain-secret-box"
      frame "rain-secret-frame")

(defn picture-place [w]
  (at-item w sheet))

(defn hat-place [w]
  (at-item w hat.id))

(defn ribbon-place [w]
  (at-item w ribbon))

(defn stone-place [w]
  (at-item w stone))

(defn ivy-knows [w]
  (cond
    (in "frame-gust" w.story)
      "Ivy saw the drawing when the wind opened the sheet. She knows the surprise early."
    (in "hat-show" w.story)
      "Ivy has seen Lena's drawing of her in the rain."
    True
      "Ivy knows Lena has a surprise, but she hasn't seen the drawing."))

(defn hal-knows [w]
  (cond
    (or (in "frame-gust" w.story) (in "hat-show" w.story))
      "Hal has seen the drawing of Ivy in the rain."
    (in "frame-tell" w.story)
      "Lena told Hal what the drawing shows so he could help with the frame."
    (in "boundary" w.story)
      "Hal knows the sheet is light and must stay folded toward Ivy. Lena hasn't told him what is on it."
    True
      "Hal knows Lena wants to keep a surprise. He doesn't know what is on the sheet."))

(defn wind-state [w]
  (cond
    (in "frame-gust" w.story)
      "A gust opened the sheet and carried it off the frame. Ivy saw the drawing before Lena meant to show her."
    (in "slip" w.story)
      "Hal let the light sheet slip onto the paving. It didn't open in the fall."
    True
      "Hal hasn't yet tried to hold the sheet."))

(defn plan-state [w]
  (cond
    (in "choose-hat" w.story)
      "Lena chose to use her rain hat to hold the folded sheet."
    (in "choose-frame" w.story)
      "Lena chose the frame and agreed to tell Hal enough to help."
    (in "offer-hat" w.story)
      "Lena has offered her hat or Hal's frame. She hasn't chosen either."
    True
      "Lena hasn't offered the two ways to set out the surprise yet."))

(setv story-type
  (connected-story
    "Lena's Hat Holds a Secret"
    road.id
    "A sheet of paper snaps in Lena's hand. ‘Don't let Ivy see!’ she calls, and Ivy turns at once with a laugh, her hands over her glasses. Hal catches at the air but stops short of the paper. Lena has brought her cream rain hat from its hook at home; she holds it herself. On the paving beside them are a small box, a ribbon, and Hal's folding frame."
    "Help Lena set out her surprise for Ivy, using either her rain hat or Hal's frame."
    {"hat-end" #("surprise-in-hat" "The drawing stays inside Lena's hat on the box, where Ivy can see it.")
     "frame-end" #("surprise-in-wind" "The drawing lies on the paving and the ribbon hangs from the frame.")}

    #((Beat "signal" "signal-lena" lena.id
       "Lena holds the folded sheet against her coat. ‘Ivy, can you face the other way for a little while?’ Ivy turns toward the road and spreads her fingers over her eyes. ‘I can still hear you,’ she says. Lena smiles, then asks you for a signal when everyone is ready. The paper makes a dry sound against her sleeve."
       "Lena asked Ivy to turn while she prepares the surprise."
       :pattern "signal ?thing before she turns")

      (Beat "boundary" "settle-boundary" hal.id
       "Hal holds out a hand, then waits. ‘I can help, but I need to know which side not to show.’ Lena points to the fold. ‘Keep that side in, please. It's very light.’ She doesn't say what she drew. Hal nods, and Ivy, still facing away, calls, ‘I heard the word drew!’ Lena puts a finger to her lips."
       "Hal learned how to hold the folded sheet, but not what it shows."
       :after #("signal") :pattern "settle the fold with ?thing")

      (Beat "catch" "pass-sheet" lena.id
       "You hold the box steady while Lena passes the folded sheet to Hal. His fingers close on one corner; Lena lets go. ‘Just until I can set out the hat,’ she says. Hal holds the paper against his palm, with the fold toward him. Ivy taps one boot on the paving and asks whether she can turn yet. ‘Not yet!’ Lena says."
       "Lena passed the folded sheet to Hal."
       :after #("boundary") :reveal #(#(sheet hal.id))
       :pattern "steady the box for ?thing")

      (Beat "slip" "watch-slip" hal.id
       "Hal thinks he can hold the sheet by its corner while he opens the frame. The corner slides between his fingers. The paper drops onto the paving with a soft thump, still folded. ‘Oh! I thought I had it,’ he says. Lena reaches toward it, then stops as a little breeze lifts one edge. Ivy keeps her back turned."
       "Hal let the folded sheet slip onto the paving."
       :after #("catch") :reveal #(#(sheet patch))
       :pattern "watch the corner with ?thing")

      (Beat "pin" "weight-sheet" sheet
       "You set a small stone on the folded sheet. Its raised edge settles, and Lena lets out a breath. The stone is only just heavy enough; it rests near the fold rather than on the hidden drawing. Hal holds the frame still with both hands. ‘I can open this,’ he says, ‘but I don't know which way you want the paper to face.’"
       "The stone holds the folded sheet on the paving."
       :after #("slip") :reveal #(#(stone sheet))
       :pattern "weight the fold of ?thing")

      (Beat "offer-hat" "offer-hat" lena.id
       "Lena sets her rain hat on the box, open side up. Its cream nylon is soft in the light, with gray trim around the edge. ‘The sheet could go in there, still folded,’ she says. ‘Or Hal could put it on his frame.’ Hal glances at the frame. ‘For that, I need to know what I'm setting up.’ Ivy hums to herself."
       "Lena set her hat on the box and offered two ways to hold the sheet."
       :after #("pin") :reveal #(#(hat.id box))
       :pattern "make room for the hat with ?thing")

      (Beat "ivy-song" "hear-ivy" ivy.id
       "Ivy hums three notes, stops, and starts them again, louder this time. ‘That is my waiting song,’ she says. ‘It can be short or it can be long.’ Her glasses have slipped down her nose, and she pushes them up with one finger. Lena laughs at the last note. Ivy asks if the song was good; Lena says it was very good."
       "Ivy shared her waiting song."
       :after #("signal") :pattern "hear the waiting song from ?thing")

      (Beat "hal-corner" "hear-hal" hal.id
       "Hal rubs his finger and thumb together. ‘That corner felt firm for a moment,’ he says. ‘Then it was gone.’ He shows you the space between his fingers, no wider than the edge of the paper. ‘I was trying to do two things at once.’ Ivy hears his voice and asks if he is telling a joke. ‘Not this time,’ he says."
       "Hal described how the paper slipped from his fingers."
       :after #("slip") :pattern "hear about the corner from ?thing")

      (Beat "lena-fold" "hear-lena" lena.id
       "Lena shows you with her empty hands how she folded the sheet: one side over, then the other. ‘I wanted Ivy to have something from me,’ she says quietly. ‘I didn't want her to see it before I was ready.’ She presses her palms together to show where the fold lies, then gives Ivy a quick smile when she hears the waiting song."
       "Lena explained why she folded the sheet."
       :after #("slip") :pattern "hear about the fold from ?thing")

      (Beat "hat-detail" "notice-trim" hat.id
       "The hat is small and light, with a round edge and gray trim. Lena touches the seam with one finger. ‘I brought it out from my hook,’ she says. ‘I thought I might need it if there was rain.’ The nylon makes a faint sound under her hand. Ivy calls that she likes the sound; Lena answers with another little tap."
       "Lena showed the seam of her rain hat."
       :after #("offer-hat") :pattern "notice the trim of ?thing")

      (Beat "choose-hat" "choose-hat" lena.id
       "‘Let's use my hat,’ Lena says after you point to it. ‘The fold can stay shut until Ivy is ready to see.’ She asks you to lift the stone and tuck the sheet inside. Hal lets the frame rest where it is. Nothing has moved yet: the stone still holds the paper, and Lena's hat is open on the box."
       "Lena chose her hat; the paper remains under the stone."
       :after #("offer-hat") :group "rain-secret-choice"
       :pattern "choose the hat with ?thing")

      (Beat "hat-shelter" "shelter-sheet" sheet
       "You lift the stone off the fold and set it beside the patch. Lena holds the hat open while you tuck the sheet inside, keeping the drawing turned in. The paper fits, though one corner stands a little high. ‘That looks like a tiny sail,’ Hal says. Lena presses the corner gently down and asks for the ribbon."
       "The sheet moved into Lena's hat; the stone is on the paving."
       :after #("choose-hat")
       :reveal #(#(stone patch) #(sheet hat.id))
       :pattern "shelter the folded ?thing")

      (Beat "hat-ribbon" "tuck-ribbon" ribbon
       "You lay the ribbon across the folded sheet and tuck its ends inside the hat. The corner no longer rises up. Lena tips the box a little, then sets it flat again; the paper stays in place. ‘Don't tie it,’ she says. ‘Ivy can lift it off herself.’ Hal smiles. ‘A hat with a ribbon inside. That's a new one.’"
       "The ribbon rests across the folded sheet inside the hat."
       :after #("hat-shelter") :reveal #(#(ribbon hat.id))
       :pattern "tuck the ends of ?thing")

      (Beat "hat-invite" "invite-ivy" ivy.id
       "You ask Ivy to come close to the box without looking yet. She takes two careful steps, one hand over her glasses and the other held out in front. Hal guides her hand to the edge of the box. ‘It's not moving,’ Ivy says. ‘Is the surprise going to jump?’ Lena has to cover her mouth to keep her laugh quiet."
       "Ivy came close to the box, still waiting to look."
       :after #("hat-ribbon") :pattern "invite ?thing to the box")

      (Beat "hat-show" "show-hat" lena.id
       "Lena says, ‘Now!’ Ivy turns, lifts the ribbon, and opens the sheet in the hat. It is a drawing of Ivy in the rain, with great blue drops and boots nearly as big as her legs. ‘Those are my best boots,’ Ivy says. Hal bends to look. Lena leaves the drawing in her hat so Ivy can point to every drop."
       "Ivy saw the drawing inside Lena's hat."
       :after #("hat-invite") :pattern "uncover the surprise with ?thing")

      (Beat "hat-end" "finish-hat" ivy.id
       "Ivy counts the blue drops, loses her place, and begins again. ‘That one is going into my boot,’ she says, pointing. Lena leans over the box beside her. The drawing and ribbon remain inside the hat; its gray edge frames the paper. Hal folds his hands behind his back and lets the two sisters choose which drop to count next."
       "The drawing and ribbon remain in Lena's hat on the box."
       :after #("hat-show") :pattern "count the drops with ?thing")

      (Beat "choose-frame" "choose-frame" lena.id
       "You point to Hal's folding frame. Lena looks at Ivy, then at the sheet under the stone. ‘All right. I'll tell Hal what it is, so he can help me set it out.’ Hal opens his hands and waits for her to tell him. The choice hasn't moved the paper or the stone; both are still on the paving."
       "Lena chose the frame and agreed to tell Hal about the drawing."
       :after #("offer-hat") :group "rain-secret-choice"
       :pattern "choose the frame with ?thing")

      (Beat "frame-tell" "tell-hal" hal.id
       "Lena goes close to Hal and tells him in a low voice that she drew Ivy in the rain. ‘The boots are at the bottom,’ she adds. ‘I want it the right way up.’ Hal nods. Ivy is singing her waiting song again and doesn't hear the words. ‘I can find the top now,’ Hal says, ‘but I'll need a hand with the ribbon.’"
       "Hal learned what the drawing shows and which way is up."
       :after #("choose-frame") :pattern "hear the plan with ?thing")

      (Beat "frame-raise" "raise-sheet" sheet
       "You lift the stone and put it beside the patch. Hal takes the folded sheet from the paving and lays it on the frame, with the fold still closed. ‘The boots will be down here,’ he says softly, pointing to the lower edge. Lena reaches for the ribbon on the box. Ivy's song ends on a long, rather loud note."
       "Hal moved the folded sheet from the paving onto the frame."
       :after #("frame-tell")
       :reveal #(#(stone patch) #(sheet frame))
       :pattern "raise the folded ?thing")

      (Beat "frame-gust" "steady-frame" hal.id
       "You reach to steady the frame for Hal, but a gust catches the loose fold first. The sheet opens, flies off the frame, and lands on the paving with its drawing facing up. Ivy turns at the sudden sound. ‘Those are my boots!’ she cries. Lena's face falls for a moment. She had wanted to choose when Ivy saw it."
       "The wind carried the sheet to the paving and Ivy saw the drawing early."
       :after #("frame-raise") :reveal #(#(sheet patch))
       :pattern "steady the frame with ?thing")

      (Beat "frame-ribbon" "fasten-ribbon" ribbon
       "Lena picks up the ribbon and lets you tie it to the frame. One end hangs down, moving in the breeze. The drawing remains on the paving; Hal puts the stone near its edge so it won't travel again. Ivy crouches beside the blue drops. ‘One is going into my boot,’ she says. Lena looks, and a small smile comes back."
       "The ribbon is tied to the frame and the stone holds the drawing."
       :after #("frame-gust")
       :reveal #(#(ribbon frame) #(stone sheet))
       :pattern "fasten the loose ?thing")

      (Beat "frame-end" "finish-frame" lena.id
       "Lena crouches beside Ivy. ‘I wanted to show you when it was all ready,’ she says. ‘I saw it early,’ Ivy answers, ‘but I can look again.’ She points out the big boots and a drop over each one. The ribbon hangs from Hal's frame, while the drawing stays under the stone on the paving. Lena points to one more drop."
       "The drawing remains on the paving and the ribbon hangs from the frame."
       :after #("frame-ribbon") :pattern "find another drop with ?thing"))

    :rooms [road.id home.id]
    :closed [home.id]
    :cast {lena.id road.id hal.id road.id ivy.id road.id}
    :props {hat.id lena.id
            sheet lena.id ribbon box stone None
            patch road.id box road.id frame road.id}
    :local {sheet (Entity "feature" "the folded sheet" #("sheet" "paper")
                    "A sheet of paper with a square crease.")
            ribbon (Entity "feature" "the blue ribbon" #("ribbon")
                     "A narrow blue ribbon with two loose ends.")
            stone (Entity "feature" "the small stone" #("stone")
                    "A small, smooth stone.")
            patch (Entity "feature" "the clear patch" #("patch")
                    "A clear patch of paving beside the box.")
            box (Entity "feature" "the small box" #("box")
                  "A small box with a flat top.")
            frame (Entity "feature" "the folding frame" #("frame")
                    "Hal's light folding frame stands beside the box.")}
    :fixtures [hat.id sheet ribbon stone patch box frame]
    :open-holders {patch "on" box "on" frame "on" hat.id "in" sheet "on"}
    :aliases {lena.id #("lena") hal.id #("hal") ivy.id #("ivy")
              hat.id #("hat" "rain hat")}
    :answers {"where is the picture" picture-place
              "where is lenas hat" hat-place
              "where is the ribbon" ribbon-place
              "where is the stone" stone-place
              "what does ivy know" ivy-knows
              "what does hal know" hal-knows
              "what happened in the wind" wind-state
              "what is lenas plan" plan-state}
    :village v))

(setv common
  #("signal lena before she turns"
    "settle the fold with hal"
    "steady the box for lena"
    "watch the corner with hal"
    "weight the fold of sheet"
    "make room for the hat with lena"))

(setv walkthroughs
  {"hat-end"
    (+ common
       #("choose the hat with lena"
         "shelter the folded sheet"
         "tuck the ends of ribbon"
         "invite ivy to the box"
         "uncover the surprise with lena"
         "count the drops with ivy"))
   "frame-end"
    (+ common
       #("choose the frame with lena"
         "hear the plan with hal"
         "raise the folded sheet"
         "steady the frame with hal"
         "fasten the loose ribbon"
         "find another drop with lena"))})

(setv optional-walkthroughs
  {"hat-end"
    (+ common
       #("hear the waiting song from ivy"
         "hear about the corner from hal"
         "hear about the fold from lena"
         "notice the trim of hat"
         "choose the hat with lena"
         "shelter the folded sheet"
         "tuck the ends of ribbon"
         "invite ivy to the box"
         "uncover the surprise with lena"
         "count the drops with ivy"))
   "frame-end"
    (+ common
       #("hear the waiting song from ivy"
         "hear about the corner from hal"
         "hear about the fold from lena"
         "notice the trim of hat"
         "choose the frame with lena"
         "hear the plan with hal"
         "raise the folded sheet"
         "steady the frame with hal"
         "fasten the loose ribbon"
         "find another drop with lena"))})
