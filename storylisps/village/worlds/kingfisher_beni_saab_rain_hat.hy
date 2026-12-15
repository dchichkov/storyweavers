"Wind, grit, and Beni's rain hat."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      hat (v.fact "beni-saab-rain-hat")
      beni (v.fact "beni-saab")
      fia (v.fact "fia-saab")
      home (v.fact "kingfisher-21-kingfisher-way")
      street (v.fact "kingfisher-way")
      patch "hat-wind-patch"
      board "hat-wind-board"
      pad "hat-wind-pad"
      cloth "hat-wind-cloth")

(assert (= (hat.one "owner") beni.id))
(assert (hat.allowed? "shift" beni.id))
(assert (= (hat.attribute "base") "nylon"))
(assert (and (= (get beni.fields "pronouns") "he")
             (= (get fia.fields "pronouns") "she")))
(assert (and (= (street.attribute "access") "open")
             (= (get home.fields "access") "family")))

(setv entry-room street.id
      anchor-facts #("beni-saab-rain-hat" "beni-saab" "fia-saab"
                     "kingfisher-21-kingfisher-way" "kingfisher-way"))

(defn hat-place [w] (at-item w hat.id))
(defn pad-place [w] (at-item w pad))
(defn cloth-place [w] (at-item w cloth))

(defn plan-state [w]
  (cond
    (in "choose-support" w.story)
      "Fia chose a folded cloth support. The choice itself did not move the cap."
    (in "choose-turns" w.story)
      "Beni chose to take turns holding and wiping. The choice itself did not move the cap."
    (in "compare" w.story)
      "Fia has offered two ways: take turns or make a cloth support."
    True
      "Nobody has chosen how to clean the cap yet."))

(defn slide-state [w]
  (cond
    (in "recover" w.story)
      "The cap slid from the tilted board onto the patch. Beni brought it back to the board afterward."
    (in "tilt" w.story)
      "The cap slid from the tilted board onto the patch. It has not yet been brought back."
    True
      "Beni has not tilted the board."))

(defn support-state [w]
  (cond
    (in "support-place" w.story)
      "The cloth was folded into a support, and Beni placed the cap on it."
    (in "fold-support" w.story)
      "The cloth has been folded, but the cap has not been placed on it."
    (in "prepare" w.story)
      "The cloth is available, but it has not been folded into a support."
    True
      "Beni has not brought out the cloth."))

(setv story-type
 (connected-story
  "Beni's Hat Takes a Slide" street.id
  "A brown cap slides across Kingfisher Way and stops on a clear patch beside the curb. Beni jumps after it, then stops as another breath of wind lifts the round edge. ‘That's my rain hat!’ Fia catches one end of a light board before it can follow. The cap was dry when Beni came out, but there is grit on the paving. He wants his hat clean for the rain."
  "Help Beni and Fia clean the cap, either by taking turns or by making a support."
  {"turn-end" #("hat-in-hand" "Beni has his cap in hand; the wiping pad is back on the board.")
   "support-end" #("hat-on-support" "The cap rests on the folded cloth; the wiping pad is beside it.")}
  #(
   (Beat "catch" "steady-board" beni.id
    "You hold the board down while Beni reaches for his cap. The wind lifts its edge once more, but he catches it and sets it on the board. ‘Thank you,’ he says in a low voice. Fia keeps a hand on the other end. A few grains of grit show against the plain brown nylon, close to the gray trim."
    "Beni recovered the cap onto the board."
    :reveal #(#(hat.id board))
    :pattern "steady the board with ?thing")

   (Beat "notice" "spot-grit" fia.id
    "Fia bends close without touching the cap. ‘There, under the edge too. You can't see it all from above.’ Beni turns his head and catches the faint scratch of grit as the edge shifts. He wants to wipe it before he wears the hat. Fia wants to do more than stand and watch, and she offers to help."
    "Fia noticed grit under the edge of the cap."
    :after #("catch")
    :pattern "spot the grit with ?thing")

   (Beat "prepare" "offer-wiping" beni.id
    "Beni brings a wiping pad and a soft cloth from his pocket and lays both on the board. ‘The pad will lift that grit,’ he says. ‘The cloth is spare.’ The cap is light enough to move when he touches its edge, and the board gives a little under his hand. Fia keeps watching the far side."
    "Beni set out a pad and a cloth."
    :after #("notice")
    :reveal #(#(pad board) #(cloth board))
    :pattern "set out the wiping things with ?thing")

   (Beat "tilt" "test-tilt" beni.id
    "Beni raises one end of the board, thinking the light will show the grit underneath. Instead, the cap slides away from him and drops onto the patch. ‘Oh! I made a slide,’ he says. Fia points. ‘You lifted that end, so it went the other way. Keep the board flat and bring the hat back.’ He gives her a quick smile."
    "Beni tilted the board and the cap slid onto the patch."
    :after #("prepare")
    :reveal #(#(hat.id patch))
    :pattern "test the angle with ?thing")

   (Beat "recover" "flatten-board" fia.id
    "At Fia's direction, you hold the board level while Beni picks up the cap again. He puts it in the middle, well away from the edge. ‘I thought I was helping myself see,’ he says. ‘You saw what the slope would do before I did.’ Fia brushes a grain off the board with her fingertip. The pad and cloth are still beside the cap."
    "Beni returned the cap to the level board."
    :after #("tilt")
    :reveal #(#(hat.id board))
    :pattern "flatten the board with ?thing")

   (Beat "compare" "weigh-ways" fia.id
    "Fia presses the edge of the cap very lightly. It bends, and the cap turns on the board. ‘One of us could hold it while another wipes, then change hands,’ she says. ‘Or we could fold the cloth to hold it still.’ Beni likes the quick sound of taking turns. Fia wants to try a support. Both look to you for a choice."
    "Fia offered taking turns or folding a support."
    :after #("recover")
    :pattern "weigh the two ways with ?thing")

   (Beat "choose-turns" "choose-turns" beni.id
    "You suggest taking turns. ‘All right,’ says Beni. ‘I'll hold first, and you can use the pad. Then Fia can hold while I reach the other edge.’ Fia nods, though she gives the spare cloth a last look. Nobody has picked up the cap or the pad yet; they remain together on the board."
    "Beni chose turns; the cap and pad stayed on the board."
    :after #("compare") :group "hat-method"
    :pattern "settle on turns with ?thing")

   (Beat "first-wipe" "wipe-first" beni.id
    "Beni lifts the cap and holds it open by the trim. You take the pad and wipe along the brown edge. A line of grit comes away on the pad rather than falling inside. ‘That's much better than chasing it across the board,’ Beni says. He keeps the cap in his hands while you stop at the far side."
    "Beni held the cap while you wiped the first edge."
    :after #("choose-turns")
    :reveal #(#(hat.id beni.id) #(pad "pack"))
    :pattern "wipe the first edge with ?thing")

   (Beat "change-hands" "change-hands" fia.id
    "Fia takes the cap from Beni, holding it open just as he did. You pass the pad to him, and he wipes the edge he could not reach before. ‘My turn to hold,’ she says, with a smile. Beni turns the pad over so the grit stays away from the nylon. Fia keeps hold of the clean cap."
    "Fia took the cap and Beni wiped the other edge."
    :after #("first-wipe")
    :reveal #(#(hat.id fia.id) #(pad beni.id))
    :pattern "change hands with ?thing")

   (Beat "turn-end" "finish-turns" fia.id
    "Fia gives Beni his cap, and he returns the pad to the board. He looks along the gray trim, then holds the cap ready at his side. ‘We got both edges,’ he says. Fia rubs her hands together and points at the little line of grit on the pad. ‘And that part didn't go back inside.’"
    "Beni has the cap; the used pad is on the board."
    :after #("change-hands")
    :reveal #(#(hat.id beni.id) #(pad board))
    :pattern "finish the turns with ?thing")

   (Beat "choose-support" "choose-support" fia.id
    "You suggest trying Fia's support. Her face lights up. ‘Fold the cloth thick at the sides, with a little hollow in the middle,’ she says. Beni looks at the light cap and agrees to give it a try before touching the pad. The cloth is still flat, and the cap is still on the board. The choice has not moved either one."
    "Fia chose a cloth support; nothing has been moved yet."
    :after #("compare") :group "hat-method"
    :pattern "settle on a support with ?thing")

   (Beat "fold-support" "fold-support" fia.id
    "You fold the cloth from both sides while Fia shows you how much to leave between the folds. The soft edges rise around a shallow hollow. Beni touches one side and finds it stays in place on the level board. ‘That might hold the round edge without pressing it flat,’ he says. The cap is still beside the cloth."
    "You folded the cloth into a shallow support."
    :after #("choose-support")
    :pattern "fold the support with ?thing")

   (Beat "support-place" "seat-cap" beni.id
    "Beni lifts his cap and sets it in the hollow. Its round edge rests against the folded cloth instead of sliding over the board. He lets go a little at a time. The cap stays where he put it, open enough to reach the trim. Fia points at the near edge. ‘Now both hands can be free for the pad.’"
    "Beni placed the cap on the folded cloth."
    :after #("fold-support")
    :reveal #(#(hat.id cloth))
    :pattern "seat the cap with ?thing")

   (Beat "support-wipe" "wipe-supported" fia.id
    "You take the pad and wipe around the edge of the cap while Fia watches the other side. The cloth gives slightly but keeps the cap in its hollow. Beni catches a loose grain on his fingertip before it can fall back inside. ‘I thought we'd have to hold it the whole time,’ he says. Fia smiles. ‘The cloth is holding it now.’"
    "You wiped the cap while it rested on the cloth."
    :after #("support-place")
    :reveal #(#(pad "pack"))
    :pattern "wipe the supported cap with ?thing")

   (Beat "support-end" "finish-support" beni.id
    "You return the pad to the board. Beni leaves his clean cap in its cloth hollow while he looks at the grit on the pad. ‘I'll take it with me in a moment,’ he says. Fia taps the board beside the support, not the cap. The folds stay up, and the cap remains plainly visible between them."
    "The cap remains on the cloth; the pad is on the board."
    :after #("support-wipe")
    :reveal #(#(pad board))
    :pattern "finish the support with ?thing")

   (Beat "owner-detail" "ask-owner" beni.id
    "Beni gives the cap a warm glance. ‘It's mine. I brought it out because the sky looked ready for rain.’ He likes the light nylon and the way the round edge sits. ‘Please ask me before taking it. I'm happy to handle it while we work.’ Fia says she knows the brown cap well, though it is not hers."
    "Beni explained that the cap is his."
    :after #("catch")
    :pattern "ask ?thing about his cap")

   (Beat "slide-detail" "hear-slide" fia.id
    "‘I saw the near end go up,’ Fia says, holding one hand at an angle. ‘Then the cap went toward the low end. I didn't know it would go quite so fast.’ She flattens her hand again. Beni says he had been looking underneath rather than watching the edge. Fia laughs softly. ‘I was watching the hat.’"
    "Fia described the earlier slide."
    :after #("tilt")
    :pattern "hear ?thing describe the slide")

   (Beat "pad-detail" "ask-pad" beni.id
    "Beni says the pad has a soft face for lifting grit from the nylon. ‘A hard brush might push the grains along instead. I brought this because I could see the paving wasn't clean.’ He turns his palm upward to show how little grit it takes to make a scratchy sound. Fia leans close to hear him rub a grain between his fingers."
    "Beni explained why he brought the soft pad."
    :after #("prepare")
    :pattern "ask ?thing about the pad")

   (Beat "wind-detail" "hear-wind" fia.id
    "‘I thought it was a bird at first,’ Fia says. ‘It came past my knees so fast.’ She shows you the short path the cap took across the paving before it stopped. Beni shakes his head. ‘I only reached for it when I saw the gray edge.’ Fia makes the same quick movement with her hand, then laughs."
    "Fia described seeing the cap blow across the paving."
    :after #("catch")
    :pattern "hear ?thing recall the wind")

   (Beat "work-detail" "ask-work" beni.id
    "Beni says that at the boat workshop he often needs another hand to hold a piece while he works on it. ‘A support can do that job too, if it fits the piece,’ he adds. He makes a small hollow with both hands. ‘This cap is much lighter than the things I usually handle, but it still needs to stay put.’"
    "Beni compared a helper's hand with a fitted support."
    :after #("compare")
    :pattern "ask ?thing about his work")

   (Beat "fia-detail" "ask-wish" fia.id
    "Fia says she wanted a part in the job from the start. ‘I could see the grit, and I could see the board tip. I'm not too small to notice things.’ Beni answers, ‘You were right about the slope.’ She grins at him. ‘Next time, look at the low end before you let go.’ He promises to look."
    "Fia explained that she wanted to help."
    :after #("compare")
    :pattern "ask ?thing what she wanted")
   )
  :rooms [street.id home.id]
  :closed [home.id]
  :cast {beni.id street.id fia.id street.id}
  :props {hat.id patch patch street.id board street.id pad beni.id cloth beni.id}
  :local {patch (Entity "feature" "the clear patch" #("patch")
                       "A patch of paving beside the curb.")
          board (Entity "feature" "the light board" #("board")
                       "A light board with room for the cap and the wiping things.")
          pad (Entity "feature" "the wiping pad" #("pad")
                     "A soft pad for lifting grit.")
          cloth (Entity "feature" "the soft cloth" #("cloth")
                       "A soft cloth, large enough to fold.")}
  :fixtures [hat.id patch board pad cloth]
  :open-holders {patch "on" board "on" cloth "on"}
  :aliases {beni.id #("beni") fia.id #("fia") hat.id #("cap" "rain hat")}
  :answers {"where is the cap" hat-place
            "where is the pad" pad-place
            "where is the cloth" cloth-place
            "what is the plan" plan-state
            "what happened to the cap" slide-state
            "what happened to the cloth" support-state}
  :village v))

(setv q "where is the cap"
      common #("steady the board with beni"
               q
               "spot the grit with fia"
               "set out the wiping things with beni"
               q
               "test the angle with beni"
               q
               "flatten the board with fia"
               q
               "weigh the two ways with fia")
      turn-route #("settle on turns with beni"
                   q
                   "wipe the first edge with beni"
                   q
                   "change hands with fia"
                   q
                   "finish the turns with fia")
      support-route #("settle on a support with fia"
                      q
                      "fold the support with fia"
                      q
                      "seat the cap with beni"
                      q
                      "wipe the supported cap with fia"
                      q
                      "finish the support with beni")
      extra #("ask beni about his cap"
              "hear fia describe the slide"
              "ask beni about the pad"
              "hear fia recall the wind"
              "ask beni about his work"
              "ask fia what she wanted"))

(setv walkthroughs
      {"turn-end" (+ common turn-route)
       "support-end" (+ common support-route)})

(setv optional-walkthroughs
      {"turn-end" (+ common extra turn-route)
       "support-end" (+ common extra support-route)})
