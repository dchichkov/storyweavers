"Reem's Brush and the Noisy Wheel"

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      brush (v.fact "eastgate-minx-brush")
      reem (v.fact "reem-moss")
      faris (v.fact "faris-moss")
      rana (v.fact "rana-moss")
      minx (v.fact "eastgate-minx")
      home (v.fact "eastgate-21-east-avenue")
      road (v.fact "east-avenue")
      sheet "minx-wheel-sheet"
      tray "minx-wheel-tray"
      patch "minx-wheel-patch"
      cloth "minx-wheel-cloth")

(assert (and (= (brush.one "owner") reem.id)
             (= (brush.one "used-with") minx.id)
             (= (brush.one "kept-at") home.id)))
(assert (and (= (brush.attribute "base") "wood")
             (= (brush.attribute "form") "comb")
             (brush.allowed? "shift" reem.id)))
(assert (and (= (get reem.fields "pronouns") "she")
             (= (get faris.fields "pronouns") "he")
             (= (get rana.fields "pronouns") "she")
             (= (get minx.fields "pronouns") "it")))
(assert (and (> (get faris.fields "age") (get rana.fields "age"))
             (in rana.id (reem.targets "child"))
             (in faris.id (reem.targets "child"))))
(assert (and (= (get home.fields "access") "family")
             (= (home.one "street") road.id)
             (= (road.attribute "access") "open")
             (in "market-walk" (road.targets "joins"))))

(setv entry-room road.id
      anchor-facts #("eastgate-minx-brush" "reem-moss" "faris-moss"
                     "rana-moss" "eastgate-minx"
                     "eastgate-21-east-avenue" "east-avenue"))

(defn brush-place [w]
  (at-item w brush.id))

(defn sheet-place [w]
  (at-item w sheet))

(defn cloth-place [w]
  (at-item w cloth))

(defn faris-reply [w]
  (cond
    (in "rana-notices" w.story)
      "Faris first said the paper was dry. Rana noticed water underneath it; Faris had only looked at the top."
    (in "faris-answers" w.story)
      "Faris said the paper was dry, but he only looked at its top."
    True
      "Faris hasn't answered Reem's question about the paper yet."))

(defn rana-discovery [w]
  (if (in "rana-notices" w.story)
    "Rana saw water under the paper and told Reem. She was talking about what she saw when the brush was on it."
    "Rana hasn't yet told Reem what she saw under the paper."))

(defn next-place [w]
  (cond
    (in "brush-on-cloth" w.story)
      "Reem chose the cloth and placed the brush on it."
    (in "brush-in-hand" w.story)
      "Reem chose to hold the brush and picked it up."
    (in "choose-cloth" w.story)
      "Reem chose the cloth; she hasn't put the brush there yet."
    (in "choose-hand" w.story)
      "Reem chose to hold the brush; she hasn't picked it up yet."
    (in "next-places" w.story)
      "Reem has named two places for the brush, but hasn't chosen one."
    True
      "Reem hasn't yet discussed the next place for the brush."))

(setv story-type
  (connected-story
    "Reem's Brush and the Noisy Wheel"
    road.id
    "A wheel rattles over East Avenue, and Reem calls a question that almost disappears in the noise. She has brought Minx's small red brush outside and wants somewhere to set it while she gets a cloth ready. Faris points at a sheet of paper. Rana, beside him, is watching the edge of the sheet."
    "Help the family get a useful answer across the noise and find a place for Minx's brush."
    {"hand-end" #("brush-in-reems-hand"
                   "Reem has the brush in her hand. The paper rests on the tray.")
     "cloth-end" #("brush-on-the-cloth"
                    "The brush rests on the cloth beside the tray.")}
    #(
      (Beat "catch-question" "catch-question" reem.id
        "A cart wheel clatters past, loud enough to break Reem's soft question in two. She holds Minx's red brush and points toward the paper Faris has found. ‘Is that sheet dry underneath?’ she calls. Faris catches the word ‘dry’ and bends to look. Rana holds one hand near his sleeve, waiting for a gap in the noise."
        "Reem asked whether the paper was dry underneath."
        :pattern "catch ?thing at the curb")

      (Beat "faris-answers" "faris-answers" faris.id
        "Faris feels the top of the paper with one finger. ‘Dry!’ he calls. The wheel rattles again just as he adds, ‘On this side.’ Reem hears the first word and nods. Faris is pleased to have helped; he hasn't lifted the sheet or looked underneath. Rana points at its edge, but both of them are still listening to the road."
        "Faris reported that the top was dry; the rest was lost in the noise."
        :after #("catch-question")
        :pattern "hear the answer from ?thing")

      (Beat "paper-place" "paper-place" reem.id
        "Reem takes the short answer for an answer about the whole sheet. She sets the brush on it, with the plain back down, and reaches for a cloth. A dark line spreads from under the paper. ‘Oh,’ says Faris. He hadn't seen that side at all. Reem stops reaching and looks at the line rather than picking up the brush at once."
        "Reem placed the brush on the paper after hearing only part of Faris's answer."
        :after #("faris-answers")
        :reveal #(#(brush.id sheet))
        :pattern "offer the paper to ?thing")

      (Beat "rana-notices" "rana-notices" rana.id
        "‘Wet under!’ Rana says, pointing again. Reem bends low enough to see the dark edge. Rana had watched a drop run under the paper before the cart passed; Faris had checked only the upper side. ‘You were right to tell me,’ Reem says. Faris touches the dry corner once more and looks at the darker line beneath it."
        "Rana corrected Reem about the water under the paper."
        :after #("paper-place")
        :pattern "listen to the edge with ?thing")

      (Beat "raise-brush" "raise-brush" reem.id
        "You point out the little tray beside Reem's cloth. She lifts her brush by its firm grip and sets it on the tray, clear of the paper. A small damp mark remains where the back rested. ‘There. I can see both things now,’ she says. Faris leans closer to the mark, and Rana watches the brush instead of the wheel."
        "Reem moved the brush from the paper to the tray."
        :after #("rana-notices")
        :reveal #(#(brush.id tray))
        :pattern "show the tray to ?thing")

      (Beat "turn-paper" "turn-paper" sheet
        "You lift the paper by its dry corner and turn it over onto the clear patch beside the tray. A thin wet line runs along its other side. Faris gives a low ‘Oh.’ Reem keeps her hands away so he can see what he missed. The brush stays on the tray while the paper lies with its damp side showing."
        "You turned the paper onto the patch, showing its damp side."
        :after #("raise-brush")
        :reveal #(#(sheet patch))
        :pattern "turn ?thing onto the patch")

      (Beat "next-places" "next-places" reem.id
        "The wheel has gone, and Reem can speak without calling. ‘I could hold the brush while we go back, or leave it on this dry cloth for a little while,’ she says. Faris wants to see the plain back in the light. Rana wants the cloth spread flat. Reem looks at you, then at both children, without moving the brush."
        "Reem named two possible places for the brush."
        :after #("turn-paper")
        :pattern "ask ?thing about the next place")

      (Beat "choose-hand" "choose-hand" reem.id
        "‘I'll hold it,’ Reem decides. Faris asks if she can show him the back first. ‘Once I've picked it up,’ she says, with a smile. Rana presses a finger into the air above the tray, as if drawing the round edge of the brush. Reem leaves the brush where it is for now; the choice has not put it into her hand."
        "Reem chose to hold the brush."
        :after #("next-places")
        :group "brush-place-choice"
        :pattern "choose the hand with ?thing")

      (Beat "brush-in-hand" "brush-in-hand" reem.id
        "Reem picks up the brush from the tray. She turns the plain wooden back toward Faris, keeping the grip in her own hand. The damp mark from the paper is easy to see in the soft light. ‘I thought dry on top meant dry all over,’ Faris says. Reem lets him look for a moment before turning the brush back."
        "Reem lifted the brush from the tray and holds it."
        :after #("choose-hand")
        :reveal #(#(brush.id reem.id))
        :pattern "lift the brush with ?thing")

      (Beat "paper-to-tray" "paper-to-tray" sheet
        "You fold the paper so its damp side is inside, then lay it on the empty tray. Faris presses one corner flat. The wet line no longer faces up, though the paper is still damp inside the fold. Rana taps the edge of the tray and says, ‘Paper there.’ Reem holds the brush clear while you make room beside her."
        "You folded the paper and moved it onto the tray."
        :after #("brush-in-hand")
        :reveal #(#(sheet tray))
        :pattern "fold ?thing onto the tray")

      (Beat "hand-end" "hand-end" reem.id
        "Reem keeps the brush in her hand as the family turns toward home. ‘I'll wipe it before it goes back on its hook,’ she says. Faris walks beside her, looking back once at the folded paper on the tray. Rana gives you a small wave and repeats, ‘Under too.’ Reem laughs softly. ‘Yes, I'll ask about under too.’"
        "Reem kept the brush in hand and plans to wipe it."
        :after #("paper-to-tray")
        :pattern "finish the hand plan with ?thing")

      (Beat "choose-cloth" "choose-cloth" reem.id
        "‘Let's use the cloth,’ Reem says. Rana pats her own sleeve flat to show what she means. Faris offers to point out a clear place beside the tray. Reem agrees to wait while you spread the cloth; she doesn't move the brush yet. The children both lean toward the patch, then give you room for your hands."
        "Reem chose to place the brush on the cloth."
        :after #("next-places")
        :group "brush-place-choice"
        :pattern "choose the cloth with ?thing")

      (Beat "spread-cloth" "spread-cloth" cloth
        "You spread the dry cloth on the clear patch, beside the paper rather than over it. Rana smooths one corner with her palm. Faris checks the edge nearest the paper and says he can see a gap between them. Reem watches with the brush still on the tray. ‘That gives it a place of its own,’ she says."
        "You spread the cloth on the patch beside the paper."
        :after #("choose-cloth")
        :reveal #(#(cloth patch))
        :pattern "spread ?thing on the patch")

      (Beat "brush-on-cloth" "brush-on-cloth" reem.id
        "Reem lifts the brush from the tray and lays it on the spread cloth, with its plain back up. Faris can see the small damp mark without anyone holding the brush. Rana points to the gap between cloth and paper. ‘There,’ she says. Reem nods and leaves both surfaces uncovered, so the two sides are easy to tell apart."
        "Reem moved the brush from the tray onto the cloth."
        :after #("spread-cloth")
        :reveal #(#(brush.id cloth))
        :pattern "settle the brush with ?thing")

      (Beat "cloth-end" "cloth-end" rana.id
        "Rana crouches beside the patch and looks at the brush on the cloth. ‘Back up,’ she says. Faris crouches too, keeping his hands in his lap. Reem says she will wipe the brush before taking it home; for this moment she leaves it where all three can see it. The damp paper lies separately, with its underside still showing."
        "The brush remains visible on the cloth while the family looks."
        :after #("brush-on-cloth")
        :pattern "finish the cloth plan with ?thing")

      (Beat "faris-heard" "faris-heard" faris.id
        "‘I did hear her ask about dry,’ Faris says. ‘I thought she wanted to know about the top. Then I tried to say which side, but that wheel was so loud.’ He makes a little rattling sound and stops. ‘Next time I can wait for her to hear all of it, or show her the side I mean.’"
        "Faris explained what he heard and tried to say."
        :after #("faris-answers")
        :pattern "ask ?thing what he heard")

      (Beat "rana-drop" "rana-drop" rana.id
        "Rana points to the place where the paper had been. ‘Drop went under,’ she says. She makes a short line with her finger in the air, from the edge inward. Reem follows the line with her eyes. ‘You saw it before I put the brush down,’ she says. Rana nods once, pleased that the line has reached her."
        "Rana showed how she saw water run under the paper."
        :after #("rana-notices")
        :pattern "ask ?thing about the drop")

      (Beat "reem-brush" "reem-brush" reem.id
        "‘It's Minx's brush, and I keep it at home,’ Reem says. ‘The red part is wood. It feels good in my hand, and the edge is round.’ She smiles at Rana. ‘I brought it out with the cloth because I wanted to give it a wipe. Minx is at home; it isn't waiting beside this noisy road.’"
        "Reem described the brush and why she brought it outside."
        :after #("catch-question")
        :pattern "ask ?thing about the red brush")

      (Beat "faris-side" "faris-side" faris.id
        "Faris holds one palm over the other without quite touching. ‘I only felt this side,’ he says, lifting the upper hand. ‘The other one could be different.’ He turns his hands over and grins at the new arrangement. ‘If I don't know, I can say I don't know. That's longer than dry, but it's a better answer.’"
        "Faris distinguished the side he checked from the side he missed."
        :after #("rana-notices")
        :pattern "ask ?thing about the two sides")

      (Beat "reem-noise" "reem-noise" reem.id
        "Reem makes her voice a little louder, then lets it fall again. ‘I heard dry and thought I had the whole answer. Faris was still speaking when the wheel went by.’ She looks along the avenue. ‘I could have waited and asked him to say it again. I was the one who set the brush down.’"
        "Reem acknowledged that she took action on an incomplete answer."
        :after #("rana-notices")
        :pattern "ask ?thing about the wheel")

      (Beat "rana-line" "rana-line" rana.id
        "Rana traces another small line in the air. Faris tries to follow it with his finger, but goes the other way. She catches his hand and turns it. ‘Under,’ she says, and he follows her line this time. Reem watches them with a quick smile. The two children have found a quiet way to say the same thing."
        "Rana showed Faris the direction the drop had taken."
        :after #("rana-notices")
        :pattern "follow the little line with ?thing")
    )
    :rooms [road.id home.id]
    :closed [home.id]
    :cast {reem.id road.id faris.id road.id rana.id road.id}
    :props {brush.id reem.id sheet road.id tray road.id
            patch road.id cloth road.id}
    :local {
      sheet (Entity "feature" "the paper" #("paper" "sheet")
        "A sheet of paper with a pale upper side.")
      tray (Entity "feature" "the small tray" #("tray")
        "A small tray with a flat surface.")
      patch (Entity "feature" "the clear patch" #("patch")
        "A clear patch beside the tray.")
      cloth (Entity "feature" "the dry cloth" #("cloth")
        "A soft cloth for wiping the brush.")}
    :fixtures [brush.id sheet tray patch cloth]
    :open-holders {sheet "on" tray "on" patch "on" cloth "on"}
    :aliases {reem.id #("reem") faris.id #("faris") rana.id #("rana")
              brush.id #("brush")}
    :answers {
      "where is the brush" brush-place
      "where is the paper" sheet-place
      "where is the cloth" cloth-place
      "what did faris say" faris-reply
      "what did rana notice" rana-discovery
      "what did reem choose" next-place}
    :village v))

(setv common
  #("catch reem at the curb"
    "hear the answer from faris"
    "offer the paper to reem"
    "listen to the edge with rana"
    "show the tray to reem"
    "turn paper onto the patch"
    "ask reem about the next place"))

(setv walkthroughs
  {"hand-end"
    (+ common #("choose the hand with reem"
                "lift the brush with reem"
                "fold paper onto the tray"
                "finish the hand plan with reem"))
   "cloth-end"
    (+ common #("choose the cloth with reem"
                "spread cloth on the patch"
                "settle the brush with reem"
                "finish the cloth plan with rana"))})

(setv optional-common
  (+ common #("ask faris what he heard"
              "ask rana about the drop"
              "ask reem about the red brush"
              "ask faris about the two sides"
              "ask reem about the wheel"
              "follow the little line with rana")))

(setv optional-walkthroughs
  {"hand-end"
    (+ optional-common #("choose the hand with reem"
                         "lift the brush with reem"
                         "fold paper onto the tray"
                         "finish the hand plan with reem"))
   "cloth-end"
    (+ optional-common #("choose the cloth with reem"
                         "spread cloth on the patch"
                         "settle the brush with reem"
                         "finish the cloth plan with rana"))})
