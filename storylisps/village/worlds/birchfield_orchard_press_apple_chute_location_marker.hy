"An outside show beside Orchard Press."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      marker (v.fact "orchard-press-apple-chute-location-marker")
      press (v.fact "orchard-press")
      chute (v.fact "orchard-press-apple-chute")
      street (v.fact "lime-fold")
      rise (v.fact "kite-rise")
      mae (v.fact "mae-cole")
      erin (v.fact "erin-cole"))

(assert (and (= (marker.one "owner") press.id)
             (= (marker.one "kept-at") chute.id)
             (marker.allowed? "shift" mae.id)))
(assert (and (= (marker.attribute "base") "wood")
             (= (marker.attribute "face") "plain")
             (= (marker.attribute "back") "plain")))
(assert (and (= (get press.fields "access") "staff")
             (= (get chute.fields "access") "staff")
             (= (street.attribute "access") "open")))
(assert (and (= (get mae.fields "pronouns") "she")
             (= (get erin.fields "pronouns") "she")))
(assert (and (= (press.one "street") street.id)
             (in rise.id (street.targets "joins"))))

(setv entry-room street.id
      anchor-facts #("orchard-press-apple-chute-location-marker"
                     "orchard-press" "orchard-press-apple-chute"
                     "lime-fold" "kite-rise" "mae-cole" "erin-cole")
      paper "orchard-show-paper"
      tray "orchard-show-tray"
      mat "orchard-show-mat"
      board "orchard-show-board"
      stand "orchard-show-stand")

(defn paper-view [w]
  (cond
    (in "tent-fold" w.story)
      "The red dots are on the outside of the folded paper."
    (in "open-paper" w.story)
      "The paper is open, with its red dots showing on one side."
    True
      "The paper is folded with its plain side outside. The red dots are hidden inside."))

(defn paper-place [w] (at-item w paper))
(defn marker-place [w] (at-item w marker.id))

(defn show-plan [w]
  (cond
    (in "flat-place" w.story)
      "The paper is open on the board, with its dots showing."
    (in "tent-place" w.story)
      "The folded paper stands on the small stand, with dots outside."
    (in "tent-fold" w.story)
      "The paper is folded dots out; it has not yet been set on the stand."
    (in "flat-choice" w.story)
      "Erin chose the open board show. The choice did not move the paper."
    (in "tent-choice" w.story)
      "Erin chose the folded show. The choice did not move the paper."
    (in "compare" w.story)
      "Erin has two ideas: an open show on the board or a folded show on the stand."
    True
      "Erin has not settled on a way to show the paper yet."))

(defn marker-view [w]
  (cond
    (in "turn-marker" w.story)
      "Mae turned the marker. Its other face is plain too."
    (in "bring-marker" w.story)
      "Mae brought the wooden marker outside. Its visible face is plain."
    True
      "Mae has not brought the marker outside. It is kept at the Apple Chute."))

(defn erin-guess [w]
  (cond
    (in "open-paper" w.story)
      "Erin thought the dots had gone. Opening the fold showed that they were inside."
    (in "trace-fold" w.story)
      "Erin thought the dots had gone. You found a folded edge, but have not opened it yet."
    True
      "Erin thinks the dots have gone; the paper is still folded."))

(setv story-type
  (connected-story
    "Erin's Dots Go Inside"
    street.id
    "‘They've gone!’ Erin says. On a tray outside Orchard Press is a folded paper, plain as a cloud. A moment ago she could see red dots on it. Mae bends beside her, holding down one corner of the tray as a breeze passes. Erin wants to make a little show of the dots, but first she wants to know where they went."
    "Find the dots and help Erin make one of two small shows outside the press."
    {"flat-end" #("dots-on-board" "The open paper stays on the board, its dots showing.")
     "tent-end" #("dots-on-stand" "The folded paper stays on the stand, its dots showing outside.")}

    #((Beat "hear-mae" "hear-mae" mae.id
       "Mae lets go of the tray when the breeze drops. ‘I saw the dots before Erin folded it,’ she says. Erin holds both hands out, palms up. ‘I only made it smaller. I didn't take anything off.’ Mae smiles, but doesn't answer for the paper. She asks you to help Erin find out what the fold has done."
       "Mae and Erin want to find the missing pattern."
       :pattern "hear ?thing call")

      (Beat "trace-fold" "trace-fold" erin.id
       "Erin points to a sharp line across the little rectangle. You follow it with a finger without opening the paper. Two edges meet at one side, but the other side bends round in a fold. ‘So there is an inside,’ Erin says. She sounds surprised, then laughs at herself. The plain outside is still all you can see."
       "You found the folded edge without moving the paper."
       :after #("hear-mae") :pattern "trace the fold with ?thing")

      (Beat "open-paper" "open-paper" paper
       "You lift the folded paper from the tray and open it on the mat. Three red dots appear on one side, bright against the pale paper. Erin leans so close that her hair brushes the edge. ‘I thought I'd made them go away!’ she says. Mae turns up her palms. ‘They were inside all the time.’ Erin counts the dots aloud."
       "You opened the paper on the mat and found the dots."
       :after #("trace-fold") :reveal #(#(paper mat))
       :pattern "unfold ?thing carefully")

      (Beat "bring-marker" "bring-marker" mae.id
       "Mae has an idea. She goes into the press and comes back with the Apple Chute location marker from its high shelf. She sets the light wooden oval on the tray. ‘This belongs to the press,’ she says. ‘I can shift it for a moment.’ Erin looks from the marker to her paper. The marker has a plain face, without dots or a symbol."
       "Mae brought the press marker outside and set it on the tray."
       :after #("open-paper") :reveal #(#(marker.id tray))
       :pattern "invite ?thing to bring the marker")

      (Beat "turn-marker" "turn-marker" mae.id
       "‘Perhaps its dots are underneath,’ Erin says. Mae turns the marker over on the tray. Its other face is plain as well. Erin waits, then gives the wood a gentle tap. Nothing else appears. ‘Not every plain side is hiding a pattern,’ Mae says. Erin turns toward her open paper, where the three dots are still showing."
       "Mae turned the marker and found its other face plain."
       :after #("bring-marker") :pattern "watch ?thing turn the marker")

      (Beat "compare" "compare" erin.id
       "Erin points at the paper and then at the oval. ‘Mine has a dot side and a plain side. That one has two plain sides.’ She wants a little show for Mae: either open the paper on the board so all three dots can be seen, or fold it with the dots outside and stand it up. She looks at you for help choosing."
       "Erin proposed an open board show or a folded stand show."
       :after #("turn-marker") :pattern "compare the sides with ?thing")

      (Beat "flat-choice" "flat-choice" erin.id
       "‘The big open side,’ Erin says when you suggest the board. She spreads her hands to show how wide she means. Mae holds the board steady while Erin considers where the paper could go. The paper remains open on the mat; choosing a place has not put it there. Erin asks you to help her set it up."
       "Erin chose the open board show; the paper is still on the mat."
       :after #("compare") :group "show-choice"
       :pattern "choose the open show with ?thing")

      (Beat "flat-place" "flat-place" paper
       "You lift the open paper from the mat and set it against the board. Mae holds the board while Erin slips the paper under its small clips. All three red dots face the street. Erin steps back, then sideways, and finds she can still see them. ‘It looks bigger than it did on the tray,’ she says."
       "You and Erin secured the open paper to the board."
       :after #("flat-choice") :reveal #(#(paper board))
       :pattern "clip ?thing to the board")

      (Beat "flat-show" "flat-show" mae.id
       "Mae takes two small steps away and turns back toward the board. Erin raises one hand. ‘Welcome to the dots,’ she says, and waits until Mae has counted them. Mae points to each red circle in turn, then closes one eye and tries again. Erin is very pleased that the paper can be seen from a little way off."
       "Mae watched Erin's open board show."
       :after #("flat-place") :pattern "welcome ?thing to the board")

      (Beat "flat-end" "flat-end" erin.id
       "Erin leaves the paper open on the board and gives Mae a small bow. ‘You can come back and count them again,’ she says. Mae gives a bow too, taking care not to bump the tray. The wooden marker rests there beside the board. Erin looks at her three dots and says quietly, ‘They've grown very good at standing still.’"
       "Erin completed her show with the open paper on the board."
       :after #("flat-show") :pattern "finish the open show with ?thing")

      (Beat "tent-choice" "tent-choice" erin.id
       "‘A little tent,’ Erin says when you suggest the stand. She bends her hands together above the mat, leaving a space between them. ‘But I want the dots outside this time.’ Mae points to the clear stand and asks Erin which way the paper should fold. The paper is still open on the mat; nobody has folded it yet."
       "Erin chose the folded stand show; the paper is still open on the mat."
       :after #("compare") :group "show-choice"
       :pattern "choose the folded show with ?thing")

      (Beat "tent-fold" "tent-fold" paper
       "You lift the paper from the mat and fold it over the other way, leaving the red dots on the outside. You set it on the tray beside the wooden marker. Erin bends down to see both sloping sides. ‘There they are, even when it's small,’ she says. The paper has not yet been placed on the stand."
       "You folded the paper dots out and set it on the tray."
       :after #("tent-choice") :reveal #(#(paper tray))
       :pattern "fold ?thing dots outward")

      (Beat "tent-place" "tent-place" paper
       "Erin holds the stand while you lift the folded paper from the tray and set it over the top. It wobbles once, then stays with its two sides sloping down. The red dots face outward. Erin walks around the stand to see the other side. ‘It's a show you can walk round,’ she says, pleased."
       "You set the folded paper on the stand with its dots outside."
       :after #("tent-fold") :reveal #(#(paper stand))
       :pattern "set ?thing astride the stand")

      (Beat "tent-show" "tent-show" mae.id
       "Erin invites Mae to walk slowly around the stand. Mae counts the dots she can see, changes sides, and finds the rest. Erin makes a small sound like a bell when Mae comes back to the beginning. ‘Again?’ Mae asks. ‘Only if you want,’ Erin says, trying not to smile. Mae goes round once more."
       "Mae walked around Erin's folded paper show."
       :after #("tent-place") :pattern "guide ?thing around the stand")

      (Beat "tent-end" "tent-end" erin.id
       "Erin leaves the little paper tent on its stand. Mae puts her hands in her pockets and looks at it from one side, then the other. ‘I like a show with room to walk,’ she says. Erin looks at the dots and answers very quietly, ‘They've got a better tent than mine.’ Mae laughs without touching it."
       "Erin completed her show with the folded paper on the stand."
       :after #("tent-show") :pattern "finish the folded show with ?thing")

      (Beat "erin-guess" "erin-guess" erin.id
       "‘I really did think I'd lost them,’ Erin tells you. She had seen the red dots before making the fold, and then she saw only the plain outside. She presses a finger to her own nose. ‘I nearly asked Mae for more red.’ Now she knows where the first three went, she wants to keep them for her show."
       "Erin explained why she thought the dots had gone."
       :after #("open-paper") :pattern "hear ?thing explain her guess")

      (Beat "mae-wood" "mae-wood" mae.id
       "Mae points out the brown wood and the round edge of the marker. It is light enough for her to lift in one hand. ‘I brought it out to compare, not to change it,’ she says. Erin makes an oval in the air with one finger. Mae follows the shape with her eyes and gives Erin a quick smile."
       "Mae showed Erin the shape of the wooden marker."
       :after #("bring-marker") :pattern "ask ?thing about the wood")

      (Beat "feel-rim" "feel-rim" marker.id
       "You trace the round edge of the wooden marker where it rests on the tray. The edge feels smooth beneath your finger. Erin traces an oval in the air beside you, stopping just short of the wood. ‘That one doesn't have corners,’ she says. Mae asks her whether a paper oval would fold as neatly as her rectangle."
       "You felt the round edge of the marker."
       :after #("bring-marker") :pattern "trace the rim of ?thing")

      (Beat "mae-shelf" "mae-shelf" mae.id
       "Mae tells you that the marker is usually kept on a high shelf at the Apple Chute. She brought it outside herself for this comparison and intends to return it when they are finished. ‘It's not a sign for our show,’ she says. Erin nods. ‘My dots can be the sign.’ Mae lets her decide what that sign will say."
       "Mae explained where she will return the marker."
       :after #("bring-marker") :pattern "ask ?thing about the shelf")

      (Beat "erin-count" "erin-count" erin.id
       "Erin counts to three on her fingers, then starts again in a very proud voice. On the last number she lets out a squeak instead. Mae tries not to laugh and fails. ‘That's the voice for the show,’ Erin says. She practices once more, keeping the squeak on purpose. Even Mae can hear that this time it was part of the plan."
       "Erin practiced counting for her show."
       :after #("open-paper") :pattern "practise counting with ?thing")

      (Beat "erin-audience" "erin-audience" erin.id
       "Erin says a show needs someone to watch, even if there is only one watcher. She chooses Mae, who gives a very firm nod without a smile. ‘I can count and walk,’ Mae says. ‘I'm ready for either sort of show.’ Erin tries the same nod herself, then breaks into a smile. She asks you to stay for it too."
       "Erin invited Mae and the visitor to watch."
       :after #("compare") :pattern "ask ?thing about the audience"))

    :rooms [street.id rise.id press.id chute.id]
    :closed [press.id chute.id]
    :cast {mae.id street.id erin.id street.id}
    :props {marker.id chute.id paper tray tray street.id mat street.id
            board street.id stand street.id}
    :local {paper (Entity "feature" "show paper" #("paper")
                    "A sheet of paper with three red dots on one side and a plain other side.")
            tray (Entity "feature" "show tray" #("tray")
                   "A shallow tray beside the press.")
            mat (Entity "feature" "show mat" #("mat")
                  "A small mat with room for a sheet of paper.")
            board (Entity "feature" "show board" #("board")
                    "A board with small clips for holding paper.")
            stand (Entity "feature" "show stand" #("stand")
                    "A small stand with a narrow top.")}
    :fixtures [marker.id paper tray mat board stand]
    :open-holders {tray "on" mat "on" board "on" stand "on"}
    :aliases {mae.id #("mae") erin.id #("erin") marker.id #("marker")}
    :answers {"what is showing on the paper" paper-view
              "where is the show paper" paper-place
              "where is the marker" marker-place
              "what is the show plan" show-plan
              "what is on the marker" marker-view
              "what did erin think" erin-guess}
    :village v))

(setv common
  #("hear mae call"
    "what is showing on the paper"
    "where is the show paper"
    "trace the fold with erin"
    "what is showing on the paper"
    "where is the show paper"
    "unfold show paper carefully"
    "what is showing on the paper"
    "where is the show paper"
    "where is the marker"
    "what is on the marker"
    "invite mae to bring the marker"
    "where is the marker"
    "what is on the marker"
    "watch mae turn the marker"
    "what is on the marker"
    "compare the sides with erin"))

(setv flat-route
  #("what is the show plan"
    "where is the show paper"
    "choose the open show with erin"
    "what is the show plan"
    "where is the show paper"
    "clip show paper to the board"
    "what is the show plan"
    "where is the show paper"
    "what is showing on the paper"
    "welcome mae to the board"
    "finish the open show with erin"))

(setv tent-route
  #("what is the show plan"
    "where is the show paper"
    "choose the folded show with erin"
    "what is the show plan"
    "where is the show paper"
    "what is showing on the paper"
    "fold show paper dots outward"
    "what is the show plan"
    "where is the show paper"
    "what is showing on the paper"
    "set show paper astride the stand"
    "what is the show plan"
    "where is the show paper"
    "what is showing on the paper"
    "guide mae around the stand"
    "finish the folded show with erin"))

(setv walkthroughs
  {"flat-end" (+ common flat-route)
   "tent-end" (+ common tent-route)})

(setv longer
  #("hear erin explain her guess"
    "ask mae about the wood"
    "trace the rim of marker"
    "ask mae about the shelf"
    "practise counting with erin"
    "ask erin about the audience"
    "go to kite rise"
    "go to lime fold"))

(setv optional-walkthroughs
  {"flat-end" (+ common longer flat-route)
   "tent-end" (+ common longer tent-route)})
