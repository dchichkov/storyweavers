"A blue hat over a wet line."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      hat (v.fact "erin-cole-rain-hat")
      erin (v.fact "erin-cole")
      mae (v.fact "mae-cole")
      home (v.fact "birchfield-23-kite-rise")
      street (v.fact "kite-rise")
      road (v.fact "birch-walk")
      patch "rain-line-patch"
      board "rain-line-board"
      tray "rain-line-tray"
      satchel "rain-line-satchel"
      sheet "rain-line-sheet"
      blot "rain-line-blot"
      cloth "rain-line-cloth"
      stone "rain-line-stone")

(assert (and (= (hat.one "owner") erin.id)
             (= (hat.attribute "base") "nylon")))
(assert (and (hat.allowed? "lend" erin.id)
             (hat.allowed? "shift" erin.id)))
(assert (and (= (get erin.fields "pronouns") "she")
             (= (get mae.fields "pronouns") "she")))
(assert (and (= (get home.fields "access") "family")
             (= (home.one "street") street.id)))
(assert (in road.id (street.targets "joins")))

(setv entry-room street.id
      anchor-facts #("erin-cole-rain-hat" "erin-cole" "mae-cole"
                     "birchfield-23-kite-rise" "kite-rise" "birch-walk"))

(defn hat-place [w]
  (at-item w hat.id))

(defn paper-state [w]
  (cond
    (in "cover-with-hat" w.story)
      "The paper is on the tray, under Erin's hat. Its last line was added before the hat went over it."
    (in "cover-with-cloth" w.story)
      "The paper is on the board, under the folded cloth. The last line is still to be drawn."
    (in "shift-to-tray" w.story)
      (if (in "last-line" w.story)
        "The paper is on the tray. Its last line has been drawn, but the hat is not over it yet."
        "The paper is on the tray. Its last line is still to be drawn.")
    (in "steady-paper" w.story)
      "The paper is on the board. Its last line is still to be drawn."
    True
      "The paper has fallen onto the patch beside the path."))

(defn loan-state [w]
  (cond
    (in "return-hat" w.story)
      "Mae has returned the hat to Erin."
    (in "choose-loan" w.story)
      "Erin agreed that Mae may use the hat over the drawing until its wet line dries. Erin will ask for it then."
    (in "choose-return" w.story)
      "Erin asked for the hat back now. Mae has not yet handed it to her."
    True
      "Erin lent Mae the hat to keep the drawing dry, with the agreement that Erin could have it back for her walk. They have not changed that agreement."))

(defn mistake-state [w]
  (cond
    (in "erin-corrects" w.story)
      "Mae saw a wet mark and thought the whole drawing had run. Erin looked at the edge and showed her that the middle was still clear."
    (in "test-shelter" w.story)
      "Mae tipped the hat; water reached one edge of the drawing. She thinks the whole drawing may have run."
    True
      "Mae has not yet tipped the hat over the paper."))

(defn cloth-place [w]
  (at-item w cloth))

(defn owner-answer [w]
  "The blue nylon rain hat belongs to Erin. Mae borrowed it from her; Erin can decide whether to lend it again.")

(setv story-type
  (connected-story
    "Erin's Hat and the Wet Line"
    street.id
    "A sheet of paper slides off a board on Kite Rise. Mae catches at it too late; the last line of a drawing is still wet, and the rain has started. She has Erin's small blue rain hat in her hand. Erin holds out her own hand for it. ‘I need that for my walk,’ she says. Mae looks from the hat to the fallen paper."
    "Help Erin and Mae deal with the borrowed hat and the unfinished drawing."
    {"return-end" #("hat-returned" "Erin has her hat, and the cloth shelters the unfinished drawing.")
     "loan-end" #("loan-renewed" "Erin has agreed to a little more time, and her hat shelters the finished line.")}
    #((Beat "steady-paper" "steady-paper" mae.id
        "You catch the near edge of the paper before it can slide farther. Mae holds the board still with her free hand, and together you lay the sheet flat on it. A blue line crosses the page, stopping just short of a small kite. ‘I only had that last bit to do,’ Mae says. Erin keeps her hand out for the hat."
        "The paper moved from the patch to the board."
        :reveal #(#(sheet board))
        :pattern "steady the paper with ?thing")

      (Beat "ask-erin" "ask-erin" erin.id
        "‘I lent it to Mae while she drew,’ Erin says. ‘She said I could have it back for my walk. I'm ready now.’ She points to the blue cap in Mae's hand, then to the paper. ‘I don't want her drawing wet either.’ Mae smiles at her. ‘I thought the rain would wait for one more line,’ she says."
        "Erin explained the loan and why she wants her hat."
        :after #("steady-paper")
        :pattern "ask ?thing about her hat")

      (Beat "test-shelter" "test-shelter" mae.id
        "Mae tips the hat toward the paper, hoping its round edge will keep the rain off while she finishes. A drop runs off the brim and lands on the blue line. The ink spreads at one edge. ‘Oh no,’ she says. ‘The whole thing has run.’ She lifts the hat again. The paper stays on the board, with the wet mark visible."
        "Mae tipped the hat and a drop made a mark."
        :after #("ask-erin")
        :reveal #(#(blot sheet))
        :pattern "test the shelter with ?thing")

      (Beat "erin-corrects" "erin-corrects" erin.id
        "Erin bends close, keeping her sleeve clear of the paper. ‘Not the whole thing, Mae. Look at the middle.’ The little kite and most of the blue line are still clear; only the edge has spread. Mae follows Erin's finger without touching the wet mark. ‘You're right. I saw the drop and guessed the rest.’ Erin gives a quick smile."
        "Erin corrected Mae's guess about the wet mark."
        :after #("test-shelter")
        :pattern "show the edge to ?thing")

      (Beat "lift-edge" "lift-edge" mae.id
        "At Mae's suggestion you lift a dry corner of the sheet, just enough to feel underneath. The board is dry there. You lower the corner again without dragging it across the ink. ‘We can leave it flat,’ Mae says. ‘I was about to pick the whole thing up by the wet end.’ Erin watches the corner settle and nods."
        "You checked the dry corner without moving the sheet away."
        :after #("erin-corrects")
        :pattern "lift the corner with ?thing")

      (Beat "find-cloth" "find-cloth" erin.id
        "Erin opens her satchel and finds a small folded cloth. She sets it inside the open top where everyone can see it. ‘This was for my hands,’ she says. ‘We could use it over the paper instead, if there's a way to keep it from touching the wet line.’ Mae looks at the board's raised edge and then at Erin."
        "Erin found a cloth and left it in the open satchel."
        :after #("lift-edge")
        :reveal #(#(cloth satchel))
        :pattern "find another cover with ?thing")

      (Beat "weigh-time" "weigh-time" mae.id
        "Mae points to the raised edges of the board. The cloth could rest across them, leaving a little space above the drawing, though the last line would have to wait. Or Erin could let Mae use the hat a little longer while Mae finishes and shelters the wet ink. ‘I can wait for an answer,’ Mae says. ‘I shouldn't decide for your hat.’"
        "Mae offered two ways to shelter the drawing."
        :after #("find-cloth")
        :pattern "weigh the time with ?thing")

      (Beat "choose-return" "choose-return" erin.id
        "Erin looks along the street, then holds out both hands. ‘I want my hat now, please. We can use the cloth for the drawing.’ Mae nods, and you point out the raised edges where the cloth can rest. Mae still has the hat; Erin's choice has not moved it. The paper remains on the board, with its last line unfinished."
        "Erin chose to have her hat returned now."
        :after #("weigh-time") :group "hat-choice"
        :pattern "agree to return with ?thing")

      (Beat "return-hat" "return-hat" erin.id
        "You ask Mae to pass the hat back. She puts its round brim into Erin's hands, and Erin checks the blue nylon for the drop that ran off it. ‘There you are,’ Mae says. Erin holds the hat by its edge. The paper is still uncovered on the board; the cloth waits in the satchel for the next move."
        "Mae returned the actual hat to Erin."
        :after #("choose-return")
        :reveal #(#(hat.id erin.id))
        :pattern "return the hat to ?thing")

      (Beat "cover-with-cloth" "cover-with-cloth" mae.id
        "You take the folded cloth from the satchel and stretch it across the raised edges of the board. Mae holds one end while you settle the other. The cloth makes a little roof over the sheet without lying on the ink. The drawing is hidden beneath it now. ‘The last line can wait,’ Mae says, listening to the rain on the cloth."
        "The cloth moved from the satchel to the board."
        :after #("return-hat")
        :reveal #(#(cloth board))
        :pattern "shelter the drawing with ?thing")

      (Beat "weight-cloth" "weight-cloth" erin.id
        "A breeze lifts one corner of the cloth. Erin points to a small stone beside the satchel. You set it on that corner, and the cloth settles again against the board's edge. It still makes a space over the paper. Erin keeps her hat in her hands and watches the corner for another moment. This time it stays down."
        "The stone moved onto the cloth."
        :after #("cover-with-cloth")
        :reveal #(#(stone cloth))
        :pattern "weight the corner with ?thing")

      (Beat "return-pause" "return-pause" erin.id
        "Erin turns the hat in her hands. ‘My walk can start with this,’ she says. ‘Mae can finish when the rain stops.’ Mae touches the board's dry edge rather than lifting the cloth. She wants to see the line again, but she lets it rest. You can still see the stone on the cloth and the brim in Erin's hands."
        "Erin is ready for her walk while the drawing waits."
        :after #("weight-cloth")
        :pattern "share the waiting with ?thing")

      (Beat "return-end" "return-end" mae.id
        "Mae looks at the small roof of cloth and laughs. ‘I wanted one more line so badly that I nearly lost the rest.’ Erin tips her hat toward her, then holds it close again. The stone keeps the cloth in place; the unfinished drawing stays beneath it. Mae can come back to the line when she can remove the cloth from the paper."
        "The hat is with Erin and the unfinished drawing is sheltered."
        :after #("return-pause")
        :pattern "leave the drawing resting with ?thing")

      (Beat "choose-loan" "choose-loan" erin.id
        "Erin thinks for a moment. ‘All right. You can use it until that wet line dries, and then I'll ask for it.’ She points to the shallow tray beside the board. ‘Could the paper go there? The edge is higher.’ Mae thanks her, but keeps the hat in her hand for now. The paper has not moved from the board."
        "Erin agreed to a longer, limited loan."
        :after #("weigh-time") :group "hat-choice"
        :pattern "agree to more time with ?thing")

      (Beat "shift-to-tray" "shift-to-tray" mae.id
        "You and Mae lift the paper by two dry corners and carry it the short distance to the tray. It lies flat inside the raised edge. Erin watches the wet mark, ready to point if a corner comes near it. ‘Good,’ Mae says. ‘Now the brim can rest on the tray instead of on the drawing.’ The hat is still in Mae's hand."
        "The paper moved from the board to the tray."
        :after #("choose-loan")
        :reveal #(#(sheet tray))
        :pattern "shift the sheet with ?thing")

      (Beat "last-line" "last-line" mae.id
        "Mae offers you her pencil. You draw the last short line from the blue curve to the little kite, keeping clear of the spread ink. Erin leans in to see. ‘Now it has somewhere to go,’ she says. Mae smiles at the line and takes the pencil back. The new mark needs a little time before anything rests over it."
        "You added the last line while the paper was uncovered."
        :after #("shift-to-tray")
        :pattern "draw the last line with ?thing")

      (Beat "cover-with-hat" "cover-with-hat" mae.id
        "Mae lowers Erin's hat over the drawing, resting its brim on the raised edge of the tray. The cap makes a blue roof; it does not touch the paper. The sheet disappears beneath it, and the rain taps softly on the nylon. Erin watches where Mae puts it. ‘I can see where it is,’ she says, ‘even if I can't see the kite.’"
        "Mae placed Erin's hat on the tray over the paper."
        :after #("last-line")
        :reveal #(#(hat.id tray))
        :pattern "set the hat over the sheet with ?thing")

      (Beat "loan-pause" "loan-pause" erin.id
        "Erin puts a finger near the tray but leaves the hat where it is. ‘I said until the line dries,’ she tells Mae. ‘I'll ask before I lift it.’ Mae agrees to wait with her and listen to the rain. The cloth is still in the satchel, unused, and the blue cap is visible on the tray."
        "Erin and Mae left the hat over the new line."
        :after #("cover-with-hat")
        :pattern "keep the time with ?thing")

      (Beat "loan-end" "loan-end" mae.id
        "A last drop clicks on the hat. Mae sets her pencil down and waits beside the tray with Erin. ‘I won't take it away without telling you,’ Erin says. ‘And I won't keep it past our new time,’ Mae replies. The hat remains over the paper for now, with the completed line hidden beneath its blue crown."
        "The renewed loan continues while the line dries."
        :after #("loan-pause")
        :pattern "leave the hat sheltering with ?thing")

      (Beat "ask-mark" "ask-mark" erin.id
        "‘I saw the drop spread at the edge,’ Erin says. ‘The little kite in the middle was clear when I looked. Mae thought it had all run, so I showed her.’ She makes a small shape in the air with one finger. ‘I like that bit best. It looks as if the kite is just starting to pull.’"
        "Erin described what she saw when she checked the paper."
        :after #("erin-corrects")
        :pattern "ask ?thing about the wet mark")

      (Beat "ask-borrowing" "ask-borrowing" mae.id
        "Mae rubs a little blue ink from her finger. ‘Erin lent me the hat because I wanted to keep the paper dry while I drew. I said she could have it back for her walk.’ She glances at Erin. ‘When she asked for it, I had to listen, even though I still wanted to finish that line.’"
        "Mae described the original loan."
        :after #("ask-erin")
        :pattern "ask ?thing about borrowing"))
    :rooms [street.id road.id home.id]
    :closed [home.id]
    :cast {erin.id street.id mae.id street.id}
    :props {hat.id mae.id
            patch street.id board street.id tray street.id satchel street.id
            sheet patch blot None cloth None stone street.id}
    :local {patch (Entity "feature" "the clear patch" #("patch")
                    "A clear patch beside the paved path.")
            board (Entity "feature" "the drawing board" #("board")
                    "A flat board with raised edges.")
            tray (Entity "feature" "the shallow tray" #("tray")
                   "A tray with a raised edge, beside the board.")
            satchel (Entity "feature" "Erin's satchel" #("satchel")
                      "Erin's satchel is open at the top.")
            sheet (Entity "feature" "the drawing" #("drawing" "sheet" "paper")
                    "A sheet with a blue line and a little kite.")
            blot (Entity "feature" "the wet mark" #("mark" "blot")
                   "A small spread of blue ink at the edge of the drawing.")
            cloth (Entity "feature" "the folded cloth" #("cloth")
                    "A small cloth that can reach across the board's raised edges.")
            stone (Entity "feature" "the small stone" #("stone")
                    "A small stone from beside the satchel.")}
    :fixtures [hat.id patch board tray satchel sheet blot cloth stone]
    :open-holders {patch "on" board "on" tray "on" satchel "in"
                   sheet "on" cloth "on"}
    :holder-covers {board cloth tray hat.id}
    :aliases {erin.id #("erin") mae.id #("mae") hat.id #("hat" "rain hat")}
    :answers {"where is erins hat" hat-place
              "what happened to the paper" paper-state
              "what is the loan" loan-state
              "what did erin notice" mistake-state
              "where is the cloth" cloth-place
              "who owns the hat" owner-answer}
    :village v))

(setv common
  #("steady the paper with mae"
    "what happened to the paper"
    "ask erin about her hat"
    "where is erins hat"
    "test the shelter with mae"
    "what did erin notice"
    "show the edge to erin"
    "what did erin notice"
    "lift the corner with mae"
    "find another cover with erin"
    "where is the cloth"
    "weigh the time with mae"))

(setv return-route
  #("agree to return with erin"
    "what is the loan"
    "return the hat to erin"
    "where is erins hat"
    "what is the loan"
    "shelter the drawing with mae"
    "where is the cloth"
    "what happened to the paper"
    "weight the corner with erin"
    "share the waiting with erin"
    "leave the drawing resting with mae"))

(setv loan-route
  #("agree to more time with erin"
    "what is the loan"
    "shift the sheet with mae"
    "what happened to the paper"
    "draw the last line with mae"
    "what happened to the paper"
    "set the hat over the sheet with mae"
    "where is erins hat"
    "what happened to the paper"
    "keep the time with erin"
    "leave the hat sheltering with mae"))

(setv walkthroughs
  {"return-end" (+ common return-route)
   "loan-end" (+ common loan-route)})

(setv optional-walkthroughs
  {"return-end"
    (+ common #("ask erin about the wet mark"
                "ask mae about borrowing"
                "go to birch walk"
                "go to kite rise")
       return-route)
   "loan-end"
    (+ common #("ask mae about borrowing"
                "ask erin about the wet mark")
       loan-route)})
