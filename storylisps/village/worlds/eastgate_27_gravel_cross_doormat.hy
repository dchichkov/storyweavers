"A mark from the mat at 27 Gravel Cross."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      mat (v.fact "eastgate-27-gravel-cross-doormat")
      home (v.fact "eastgate-27-gravel-cross")
      road (v.fact "gravel-cross")
      bina (v.fact "bina-gray")
      meg (v.fact "meg-gray")
      nia (v.fact "nia-gray")
      milk "milk-row"
      slab "gravel-impression-slab"
      sheet "gravel-impression-sheet"
      clue "gravel-impression-clue"
      blot "gravel-impression-blot"
      line "gravel-impression-line"
      pencil "gravel-impression-pencil"
      stand "gravel-impression-stand"
      border "gravel-impression-border"
      tab "gravel-impression-tab")

(assert (and (= (mat.attribute "base") "coir")
             (= (mat.one "owner") home.id)))
(assert (not (mat.allowed? "shift" bina.id)))
(assert (= (get home.fields "access") "family"))
(assert (and (= (road.attribute "access") "open")
             (in milk (road.targets "joins"))))
(assert (= #((get bina.fields "pronouns")
             (get meg.fields "pronouns")
             (get nia.fields "pronouns"))
           #("she" "she" "she")))

(setv entry-room road.id
      anchor-facts #("eastgate-27-gravel-cross-doormat"
                     "eastgate-27-gravel-cross"
                     "gravel-cross"
                     "bina-gray"
                     "meg-gray"
                     "nia-gray"
                     "milk-row"))

(defn sheet-place [w]
  (at-item w sheet))

(defn clue-place [w]
  (if (in "first-try" w.story)
    "The dark pencil patch covers the little mark. You can no longer inspect the clue."
    "The little mark is visible on the paper, before Nia makes her first try."))

(defn first-result [w]
  (if (in "first-try" w.story)
    "Nia pressed hard. Her pencil made a dark patch rather than the broken line she wanted."
    "Nia has not tried her line yet."))

(defn lesson-state [w]
  (cond
    (in "make-line" w.story)
      "Bina showed a light touch, and you made a broken line beside the dark patch."
    (in "teach-touch" w.story)
      "Bina has shown you how to let the pencil lift between short marks. You have not tried it yet."
    (in "first-try" w.story)
      "The first try made a dark patch. Bina has not shown her way yet."
    True "The paper is ready for a first try."))

(defn plan-state [w]
  (cond
    (in "fold-paper" w.story)
      "Nia has folded the paper and holds it."
    (in "show-paper" w.story)
      "The paper is open on the little stand."
    (in "choose-fold" w.story)
      "Nia chose a fold, but the paper has not been folded or moved yet."
    (in "choose-show" w.story)
      "Nia chose the stand, but the paper has not been moved yet."
    (in "compare-plans" w.story)
      "Nia has two ideas: show the paper open, or fold it to carry."
    True "Nia has not chosen what to do with the paper."))

(defn paper-state [w]
  (cond
    (in "add-border" w.story)
      "The open paper has a dark patch, a light broken line and a border."
    (in "tuck-tab" w.story)
      "Nia has tucked a tab into the folded paper. She holds it, so its marks are not visible from here."
    (in "fold-paper" w.story)
      "Nia holds the folded paper. Its marks are inside and are not visible from here."
    (in "make-line" w.story)
      "The paper has a dark patch and a light broken line beside it."
    (in "first-try" w.story)
      "The paper has a dark patch where the little mark was."
    True "A little mark is visible on the paper."))

(defn mat-place [w]
  (at-item w mat.id))

(setv story-type
  (connected-story
    "Bina and the Vanishing Weave"
    road.id
    "A sheet of paper slips from Nia's hand and lands on a low slab beside Gravel Cross. A faint little pattern is on it. Nia catches her breath. ‘That's the bit I wanted!’ Bina crouches beside her, quiet as Meg comes over. The paper holds a mark Bina made earlier from the doormat inside their home. Now Nia wants to draw a line that looks like it."
    "Help Nia learn from her first try, then decide how she wants to keep the paper."
    {"show-end" #("paper-on-stand" "The paper stays open on the stand, where its marks can be seen.")
     "fold-end" #("paper-with-nia" "Nia holds the folded paper, with its marks tucked inside.")}
    #((Beat "notice-clue" "notice-weave" clue
       "Close up, the mark is a row of tiny pale breaks, not one smooth line. Near one end there is a wider gap. Nia leans down beside you. ‘I thought it was all the same,’ she says. Bina lets her look without filling the silence. A breeze lifts the corner of the sheet, then lets it fall back against the slab."
       "You noticed the breaks and the wider gap before the first try."
       :pattern "study ?thing closely")

      (Beat "first-try" "try-rubbing" nia.id
       "Nia takes the pencil and presses hard, trying to make the little pattern darker. Instead, a thick black patch spreads over it. She lifts the pencil. ‘Oh. I can't see the little gaps now.’ She puts the pencil back on the slab. The first try has changed the paper, and the faint impression can no longer be inspected under the dark marks."
       "Nia pressed hard, covering the mark with a dark patch."
       :reveal #(#(clue None) #(blot sheet))
       :pattern "ask ?thing to try the rubbing")

      (Beat "meg-response" "hear-meg" meg.id
       "Meg bends toward the sheet, her glasses slipping down her nose. ‘I can see that from here,’ she says, then pauses. ‘But it isn't the line you wanted, is it?’ Nia shakes her head. Meg wants to see a mark clearly without having to touch the paper. She doesn't reach for the pencil; she waits for Nia to decide what to try next."
       "Meg saw the dark patch and listened to what Nia wanted."
       :after #("first-try")
       :pattern "hear what ?thing thinks")

      (Beat "teach-touch" "invite-lesson" bina.id
       "Bina picks up the pencil and holds it near the end. ‘May I show you?’ Nia moves over. Bina makes a few short marks on a spare corner of the slab, lifting the point between them. ‘You don't have to press all the way across.’ Her voice is quiet, but Nia brings her ear close. Bina returns the pencil to the slab."
       "Bina showed how a light touch can leave breaks between marks."
       :after #("meg-response")
       :pattern "invite ?thing to teach")

      (Beat "make-line" "draw-broken-line" slab
       "You take the pencil and try Bina's short marks beside Nia's patch. The first two join, so you lift your hand and begin again. This time little spaces show between the marks. Nia follows the line with her eyes. ‘It can be dark and still have gaps!’ You leave the pencil on the slab. The new line is on the same paper as the patch."
       "You drew a broken line beside Nia's dark patch."
       :after #("teach-touch")
       :reveal #(#(line sheet))
       :pattern "draw a broken line on ?thing")

      (Beat "read-line" "read-new-line" nia.id
       "Nia looks from the dark patch to your line. ‘Mine went on and on. Yours stops.’ She makes a little lift with her finger in the air, not on the paper. Bina nods. The first try has given her something to teach from: she points out the difference between pressing across a whole space and making separate small marks."
       "Nia compared the continuous patch with the broken line."
       :after #("make-line")
       :pattern "read the new line with ?thing")

      (Beat "compare-plans" "compare-paper-plans" nia.id
       "Nia turns to the little stand and then to her own hands. ‘I could leave it open for Meg to see. Or I could fold it and carry it with me.’ Meg likes the idea of seeing the marks from a little way off, but says Nia should choose. Bina waits, pencil resting on the slab. Neither plan has moved the paper yet."
       "Nia considered showing the paper open or folding it to carry."
       :after #("read-line")
       :pattern "compare the paper plans with ?thing")

      (Beat "ask-mat" "hear-mat-memory" bina.id
       "Bina describes the doormat she used for the mark earlier. ‘It's cream, with a gray edge. The coir has lots of little parts, so a pencil doesn't always make one smooth mark over it.’ She keeps her hands in her lap. The mat is still at home; she isn't asking anyone to bring it out or to lift it for the lesson."
       "Bina described the mat and how its coir helped make the mark."
       :after #("first-try")
       :pattern "ask ?thing about the mat")

      (Beat "ask-meg" "hear-meg-wish" meg.id
       "Meg holds one hand a little way from her glasses. ‘I like marks I can make out from here. Tiny ones are lovely too, but sometimes I have to come close.’ She smiles at Nia. ‘You don't have to make every mark for my eyes.’ She is talking about what she likes, not claiming she can see marks that might be folded away."
       "Meg explained why a clear mark matters to her."
       :after #("first-try")
       :pattern "ask ?thing about seeing marks")

      (Beat "ask-nia" "hear-nia-wish" nia.id
       "Nia makes a small oval in the air with her finger. ‘I wanted Meg to see the little bits, not just a big black bit.’ She gives a quick laugh at her own words. ‘I thought pushing harder would help.’ Bina listens without taking the pencil. Nia says she would still like to make something from the paper, even after that mistake."
       "Nia explained what she had wanted from her first try."
       :after #("first-try")
       :pattern "ask ?thing what she wanted")

      (Beat "ask-bina" "hear-bina-tip" bina.id
       "Bina holds her hand above the slab and lets her fingers rise and fall. ‘A space is part of the line too,’ she says. ‘You can stop before the next mark instead of trying to fill every bit.’ Nia copies the movement in the air. Bina doesn't say the new line is an exact copy of the mark they saw earlier."
       "Bina gave Nia another way to think about the spaces."
       :after #("make-line")
       :pattern "ask ?thing about the spaces")

      (Beat "choose-show" "choose-open-paper" nia.id
       "Nia points at the stand. ‘Open, please. I want Meg to see both lines at once.’ Meg steps back a little to give her a view of it. Nia hasn't picked up the sheet; it is still on the slab. Bina asks where Nia would like the dark patch, and Nia points to the side nearest the edge of the stand."
       "Nia chose to show the paper open; it remains on the slab."
       :after #("compare-plans")
       :group "paper-choice"
       :pattern "choose the open paper with ?thing")

      (Beat "show-paper" "place-open-paper" nia.id
       "You lift the sheet by its corners with Nia and set it open on the little stand. The patch and the broken line face up. Nia moves one corner until the paper sits flat; the stand is broad enough to hold it. Meg stays where she is and tips her head. The slab is clear of the sheet, though the pencil remains there."
       "You and Nia moved the open paper from the slab to the stand."
       :after #("choose-show")
       :reveal #(#(sheet stand))
       :pattern "set the open paper with ?thing")

      (Beat "add-border" "frame-open-paper" nia.id
       "Nia offers you a narrow paper strip for the edge. Together you lay it beside the marks as a border, without covering either line. ‘That makes it look like a picture,’ she says. The strip stays on the open sheet. Bina looks from the border to Nia, then lets Nia adjust the end until she is happy with it."
       "You and Nia added a border to the open sheet."
       :after #("show-paper")
       :reveal #(#(border sheet))
       :pattern "frame the open paper with ?thing")

      (Beat "view-open" "view-open-paper" meg.id
       "Meg takes one step back and squints. ‘I can see the big dark patch from here. For the little breaks, I need to come closer.’ She does, and follows the new line without touching it. Nia looks pleased rather than disappointed. ‘Then you get two looks,’ she says. Bina smiles at that and makes room beside the stand."
       "Meg compared what she could see from far and near."
       :after #("add-border")
       :pattern "view the open paper with ?thing")

      (Beat "show-end" "finish-open-paper" nia.id
       "Nia leaves the sheet open on the stand. She points out the dark patch first, then the line beside it. ‘This is where we stopped the pencil,’ she tells Meg. Bina listens to Nia explain and gives her the pencil to hold. The border stays on the paper, and the little spaces in the new line remain in view."
       "The paper with a border remains open on the stand."
       :after #("view-open")
       :reveal #(#(pencil nia.id))
       :pattern "finish the open picture with ?thing")

      (Beat "choose-fold" "choose-folded-paper" nia.id
       "Nia cups her hands around the air above the sheet. ‘I'd rather carry it. I can open it for Meg when I want to show her.’ Meg nods, though she had liked seeing it spread out. The paper is still on the slab, and nobody has made a fold yet. Bina asks Nia which way she wants the marks to face."
       "Nia chose to fold and carry the paper; it remains on the slab."
       :after #("compare-plans")
       :group "paper-choice"
       :pattern "choose the folded paper with ?thing")

      (Beat "fold-paper" "fold-paper-inward" nia.id
       "You lift one edge while Nia brings the other across it. She folds the marks inward and takes the paper in her hands. ‘Now the dark bit can't rub on my sleeve,’ she says. The sheet is no longer on the slab, and the patch and broken line are hidden inside the fold. Nia presses only the edge to make the crease."
       "Nia holds the folded sheet with its marks inside."
       :after #("choose-fold")
       :reveal #(#(sheet nia.id))
       :pattern "fold the paper inward with ?thing")

      (Beat "tuck-tab" "tuck-paper-tab" nia.id
       "Nia asks you for the small paper tab. You pass it to her, and she slips it into the fold so she can find the opening again. A little end of the tab sticks out between her fingers. She keeps hold of the sheet; she hasn't opened it to show the marks. Bina says the tab is a good place to start when Nia does."
       "Nia tucked a tab into the folded sheet and still holds it."
       :after #("fold-paper")
       :reveal #(#(tab sheet))
       :pattern "tuck the tab with ?thing")

      (Beat "hear-fold" "hear-fold-plan" meg.id
       "Meg points to the end of the tab. ‘That's the place to open it?’ Nia nods and shows her the edge without opening the sheet. ‘I'll show you the lines when we stop,’ she says. Meg accepts not knowing for now. She remembers seeing the marks earlier, but cannot see them now inside Nia's folded paper."
       "Meg learned where the fold opens; the marks remain hidden."
       :after #("tuck-tab")
       :pattern "hear the fold plan from ?thing")

      (Beat "fold-end" "finish-folded-paper" nia.id
       "Nia holds the folded sheet against her palm, with the tab easy to find. ‘I can show you the big bit first and the little line after,’ she tells Meg. Bina offers her the pencil, and Nia takes it in her free hand. The sheet stays folded. Meg walks a step beside her, waiting for the next look."
       "Nia holds the folded paper and the pencil."
       :after #("hear-fold")
       :reveal #(#(pencil nia.id))
       :pattern "finish the folded picture with ?thing"))
    :rooms [road.id home.id milk]
    :closed [home.id]
    :cast {bina.id road.id meg.id road.id nia.id road.id}
    :props {mat.id home.id
            slab road.id
            sheet slab
            clue sheet
            blot None
            line None
            pencil slab
            stand road.id
            border None
            tab None}
    :local {slab (Entity "feature" "the low slab" #("slab")
                   "A low, flat slab beside the public path.")
            sheet (Entity "feature" "the paper" #("sheet" "paper")
                    "A small sheet of paper with a long edge and a short edge.")
            clue (Entity "feature" "the weave clue" #("clue" "impression")
                   "Tiny pale breaks make a faint row, with a wider gap near one end.")
            blot (Entity "feature" "the dark patch" #("patch")
                   "A thick patch of pencil marks.")
            line (Entity "feature" "the broken line" #("line")
                   "Short pencil marks with little spaces between them.")
            pencil (Entity "feature" "the lesson pencil" #("pencil")
                     "A pencil with a dark point.")
            stand (Entity "feature" "the little stand" #("stand")
                    "A low stand with a flat top.")
            border (Entity "feature" "the paper border" #("border")
                     "A narrow strip of paper.")
            tab (Entity "feature" "the paper tab" #("tab")
                  "A small tab of paper for finding a fold.")}
    :fixtures [mat.id slab sheet clue blot line pencil stand border tab]
    :open-holders {slab "on" sheet "on" stand "on"}
    :aliases {bina.id #("bina")
              meg.id #("meg")
              nia.id #("nia")
              mat.id #("doormat" "mat")}
    :answers {"where is the paper" sheet-place
              "where is the clue" clue-place
              "what did nia try" first-result
              "what is the lesson" lesson-state
              "what is the plan" plan-state
              "what is on the paper" paper-state
              "where is the mat" mat-place}
    :village v))

(setv common
  #("ask nia to try the rubbing"
    "hear what meg thinks"
    "invite bina to teach"
    "draw a broken line on slab"
    "read the new line with nia"
    "compare the paper plans with nia"))

(setv open-route
  #("choose the open paper with nia"
    "set the open paper with nia"
    "frame the open paper with nia"
    "view the open paper with meg"
    "finish the open picture with nia"))

(setv fold-route
  #("choose the folded paper with nia"
    "fold the paper inward with nia"
    "tuck the tab with nia"
    "hear the fold plan from meg"
    "finish the folded picture with nia"))

(setv walkthroughs
  {"show-end" (+ common open-route)
   "fold-end" (+ common fold-route)})

(setv optional-walkthroughs
  {"show-end"
    (+ #("study weave clue closely"
         "examine weave clue")
       common
       #("ask bina about the mat"
         "ask meg about seeing marks"
         "ask nia what she wanted"
         "ask bina about the spaces"
         "go to milk row"
         "go to gravel cross")
       open-route)
   "fold-end"
    (+ #("study weave clue closely")
       common
       #("ask nia what she wanted"
         "ask bina about the spaces"
         "ask meg about seeing marks"
         "ask bina about the mat")
       fold-route)})
