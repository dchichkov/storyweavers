"A wet edge at Elm Turn changes the way a paper strip is carried."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      mat (v.fact "maplefold-27-elm-turn-doormat")
      home (v.fact "maplefold-27-elm-turn")
      street (v.fact "elm-turn")
      sami (v.fact "sami-park")
      tao (v.fact "tao-park")
      lise (v.fact "lise-clay")
      strip "turn-wet-strip"
      board "turn-wet-board"
      rail "turn-wet-rail"
      cloth "turn-wet-cloth"
      cup "turn-wet-cup"
      test-piece "turn-wet-test-piece")

(assert (and (= (mat.attribute "base") "coir")
             (= (mat.one "owner") home.id)
             (= (mat.one "kept-at") home.id)))
(assert (= (get home.fields "access") "family"))
(assert (and (= (get sami.fields "pronouns") "he")
             (= (get tao.fields "pronouns") "he")
             (= (get lise.fields "pronouns") "she")))
(assert (and (in tao.id (sami.targets "child"))
             (in sami.id (lise.targets "neighbor"))))
(assert (and (= (street.attribute "access") "open")
             (= (home.one "street") street.id)
             (not (mat.allowed? "shift" sami.id))))

(setv entry-room street.id
      anchor-facts #("maplefold-27-elm-turn-doormat"
                     "maplefold-27-elm-turn"
                     "elm-turn"
                     "sami-park"
                     "tao-park"
                     "lise-clay"))

(defn strip-place [w]
  (at-item w strip))

(defn cup-place [w]
  (at-item w cup))

(defn test-place [w]
  (at-item w test-piece))

(defn mat-report [w]
  (cond
    (in "check-mat" w.story)
      "Sami pressed the mat at its edge and found it dry at that time. The mat stayed at his door."
    (in "sami-guess" w.story)
      "Sami thought the mat might be wet. He hasn't checked it yet."
    True
      "The strip was on the mat earlier, but no one has checked the mat for this problem yet."))

(defn edge-report [w]
  (cond
    (in "compare-marks" w.story)
      "The wet cup made a similar edge on the test piece. That fits what Tao remembers, though the test can't show exactly when the first edge got wet."
    (in "test-cup" w.story)
      "Tao pressed the wet bottom of the cup against a test piece and made a wet edge like the one on the strip."
    (in "check-mat" w.story)
      "Sami found the mat dry when he checked it. The cause of the wet edge is still uncertain."
    (in "sami-guess" w.story)
      "Sami thinks the mat may be the cause, but he hasn't tested his guess."
    True
      "Tao has found a wet edge on his strip. Its cause isn't known yet."))

(defn sami-report [w]
  (cond
    (in "compare-marks" w.story)
      "Sami first thought the mat was the cause. After the checks, he thinks the wet cup is a better explanation, but he can't be sure about the earlier moment."
    (in "check-mat" w.story)
      "Sami thought the mat was wet, then found its edge dry. He wants to try another explanation."
    (in "sami-guess" w.story)
      "Sami thinks the strip's edge may have got wet on the mat. He hasn't checked."
    True
      "Sami hasn't yet said what he thinks made the edge wet."))

(defn plan-report [w]
  (cond
    (in "hand-sami" w.story)
      "You handed the strip to Sami. He has it, and Tao is free to carry his cup."
    (in "hand-tao" w.story)
      "You handed the strip to Tao. He has it after its time on the rail."
    (in "cloth-strip" w.story)
      "The strip is on the cloth. Tao and Sami chose for Sami to carry it, but it hasn't changed hands yet."
    (in "rail-strip" w.story)
      "The strip is on the rail. Tao chose to carry it, but it hasn't been handed to him yet."
    (in "choose-cloth" w.story)
      "Sami and Tao chose the cloth and Sami's hand. The strip hasn't moved from the board yet."
    (in "choose-rail" w.story)
      "Tao chose the rail and his own hand. The strip hasn't moved from the board yet."
    (in "compare-marks" w.story)
      "Tao can use the rail and carry the strip himself, or use the cloth and ask Sami to carry it."
    True
      "No carrying plan has been chosen."))

(setv story-type
 (connected-story
  "Tao's Wet Blue Edge"
  street.id
  "A blue edge is spreading across Tao's paper strip. He stands on Elm Turn with the strip in one hand and a cup in the other. ‘It wasn't like that when I wrote it!’ he says. Sami points toward their door; Lise stops beside a small board and rail Tao brought out for his plant writing. A folded cloth rests on the board. The strip was on the doormat earlier, but that may not be the whole story."
  "Find out what might have wet the strip, then help Tao choose who will carry it."
  {"rail-end" #("strip-with-tao" "Tao carries the strip himself, with its wet edge clear of the cup.")
   "cloth-end" #("strip-with-sami" "Sami carries the strip, while Tao has his hands free for the cup.")}

  #((Beat "notice-edge" "notice-edge" tao.id
     "Tao holds up the strip by its dry end. A blue line has spread into the paper at the other end, close to one of his plant names. ‘I wanted Lise to read it, not guess it,’ he says. Sami bends closer, and Tao pulls the strip back before either of them touches the wet edge. Lise waits beside the board, her glasses low on her nose."
     "Tao showed the wet edge without giving up the strip."
     :pattern "notice the wet edge with ?thing")

    (Beat "board-strip" "board-strip" board
     "Tao offers you the dry end. You take the strip and lay it flat on the small board, writing up, beside the folded cloth. Its blue edge is easy to see against the wood. Tao sets his empty hand on his hip. ‘There. Nobody has to hold it while we work out what happened.’ The cup is still in his other hand."
     "You moved Tao's strip from his hand to the board."
     :after #("notice-edge")
     :reveal #(#(strip board))
     :pattern "lay the strip on ?thing")

    (Beat "sami-guess" "sami-guess" sami.id
     "Sami points toward the house. ‘He put the strip on our doormat while he came out. Maybe the mat was wet.’ He starts to reach for the paper, then stops short of its blue edge. Tao frowns. ‘I only left it there for a moment.’ Lise says a moment could be enough, but she would like to know whether the mat is actually wet."
     "Sami guessed that the doormat wet the strip."
     :after #("board-strip")
     :pattern "ask ?thing what he suspects")

    (Beat "check-mat" "check-mat" sami.id
     "At your suggestion, Sami goes to his own door and presses the edge of the blue coir mat with two fingers. He comes back, rubbing them together. ‘Dry now,’ he says. ‘I was too quick to blame it.’ The mat stays where it belongs. Lise notes that a dry edge now doesn't tell them everything about the earlier moment, but it gives them a reason to look again."
     "Sami found the edge of the mat dry at the check."
     :after #("sami-guess")
     :pattern "check the mat with ?thing")

    (Beat "test-cup" "test-cup" tao.id
     "Tao looks at his cup. ‘I held it against the strip after I picked the strip up.’ Its bottom feels wet. He sets the cup on the board, brings out a clean scrap and presses one edge against the damp base. A blue line on the scrap spreads just as the line on the strip did. ‘Oh,’ he says softly. The test piece stays beside the cup."
     "The wet cup made a similar mark on a clean test piece."
     :after #("check-mat")
     :reveal #(#(cup board) #(test-piece board))
     :pattern "test the cup with ?thing")

    (Beat "compare-marks" "compare-marks" lise.id
     "Lise leans over the board without touching either piece of paper. ‘Those edges look alike. The cup can do it, and Tao remembers holding it against the strip.’ Sami nods. ‘Better than my mat idea.’ Lise doesn't say they have seen the earlier wetting happen. Tao wants to save the writing now. He points to the rail, then to the cloth, and asks which plan you would try."
     "Lise compared the marks and kept the earlier cause uncertain."
     :after #("test-cup")
     :pattern "compare the marks with ?thing")

    (Beat "choose-rail" "choose-rail" tao.id
     "‘The rail,’ Tao says when you point it out. ‘The edge can hang clear, and then I'd like to carry the strip myself.’ Sami would rather have a hand free to help, but Tao says he can take the strip by its dry end. Lise agrees to watch the edge as it goes onto the rail. For now the strip remains flat on the board."
     "Tao chose the rail and plans to carry the strip."
     :after #("compare-marks")
     :group "carrying-plan"
     :pattern "choose the rail with ?thing")

    (Beat "rail-strip" "rail-strip" rail
     "You lift the strip by its dry end and lay it across the little rail. The damp blue edge hangs down without touching the wood. Tao crouches to read the plant name from the side. ‘Still there,’ he says. A faint breeze moves the free end, but it doesn't blow the strip away. The board now holds the cup, the cloth and the test piece."
     "You moved the strip from the board onto the rail."
     :after #("choose-rail")
     :reveal #(#(strip rail))
     :pattern "rest the strip across ?thing")

    (Beat "rail-check" "rail-check" lise.id
     "Lise looks along the rail while Tao holds his hands behind his back. ‘The writing is above the edge,’ she says. ‘You can take it from the other end without rubbing the blue line.’ She points out the dry end rather than taking the strip herself. Tao smiles. ‘I can do that. And I'll keep it away from the cup this time.’"
     "Lise showed Tao where to hold the strip."
     :after #("rail-strip")
     :pattern "check the hanging edge with ?thing")

    (Beat "hand-tao" "hand-tao" tao.id
     "You lift the strip from the rail by its dry end. Tao opens his hand beneath it, and you pass it to him without touching the wet line. He holds it up to the light, pleased that the plant name can still be read. Sami picks up the cup, leaving Tao's other hand free. The rail is empty where the strip had been."
     "You handed the strip to Tao."
     :after #("rail-check")
     :reveal #(#(strip tao.id) #(cup sami.id))
     :pattern "hand the strip to ?thing")

    (Beat "rail-end" "rail-end" tao.id
     "Tao reads the name aloud, then folds his fingers around the dry end without folding the paper. ‘I wanted to carry my own writing,’ he says. Sami raises the cup in answer. ‘And I can carry this.’ Lise gives the blue edge one last glance. The breeze catches Tao's hair as he turns the writing toward her for a closer read."
     "Tao carries the strip and Sami holds the cup."
     :after #("hand-tao")
     :pattern "finish the rail plan with ?thing")

    (Beat "choose-cloth" "choose-cloth" sami.id
     "You point to the cloth. Sami says he can carry the strip while Tao takes the cup. Tao pauses, then nods. ‘Only until I've got the cup away from it. Please hold the dry end.’ Sami agrees. Lise opens a corner of the cloth on the board so there is room for the strip. The paper itself has not moved yet."
     "Tao agreed that Sami should carry the strip after the cloth."
     :after #("compare-marks")
     :group "carrying-plan"
     :pattern "choose the cloth with ?thing")

    (Beat "cloth-strip" "cloth-strip" cloth
     "You slide the strip from the board onto the open cloth, keeping the blue edge clear of its fold. The pale cloth makes the spreading line easy to see. Tao puts a finger near the plant name, then draws it back. ‘That's the one I wanted to show you,’ he tells Lise. Sami waits at the other side of the board, ready but not reaching."
     "You moved the strip from the board onto the cloth."
     :after #("choose-cloth")
     :reveal #(#(strip cloth))
     :pattern "slide the strip onto ?thing")

    (Beat "cloth-check" "cloth-check" tao.id
     "Tao reads the plant name to Lise from the cloth. ‘The last letter is a bit blue, but you can see it, can't you?’ She can. Sami offers to hold the dry end while Tao takes the cup in both hands. Tao looks at the wet base, then at the strip, and says yes. The strip stays on the cloth until you lift it."
     "Tao confirmed that Sami can hold the strip."
     :after #("cloth-strip")
     :pattern "read the cloth strip with ?thing")

    (Beat "hand-sami" "hand-sami" sami.id
     "You lift the strip from the cloth by its dry end and pass it to Sami. He holds it where Tao asked, with the writing facing out. Tao takes the cup from the board in both hands and keeps its damp base away from the paper. ‘That's better,’ he says. The cloth stays open on the board, with the test piece beside it."
     "You handed the strip to Sami, and Tao took the cup."
     :after #("cloth-check")
     :reveal #(#(strip sami.id) #(cup tao.id))
     :pattern "pass the strip to ?thing")

    (Beat "cloth-end" "cloth-end" sami.id
     "Sami turns the writing toward Lise, careful to keep his fingers on the dry end. Tao carries the cup a little way from the paper and reads the name aloud. ‘You can give it back when I've set this down,’ he tells Sami. ‘I'm glad to,’ Sami says. Lise smiles at the clear letters, and the open cloth moves on the board."
     "Sami carries the strip for Tao while Tao holds the cup."
     :after #("hand-sami")
     :pattern "finish the cloth plan with ?thing")

    (Beat "tao-writing" "tao-writing" tao.id
     "Tao tells you he wrote the plant name in blue because he wanted Lise to see it from a little way off. ‘I made the letters big, too. I didn't think about what water would do to them.’ He grins at his own mistake. He remembers the strip resting on the mat only briefly while he came out, before he held it with the cup."
     "Tao explained his writing and remembered the order of his actions."
     :after #("board-strip")
     :pattern "ask ?thing about the writing")

    (Beat "sami-memory" "sami-memory" sami.id
     "‘I saw the strip on the mat,’ Sami says. ‘That's why I thought of the mat first. I didn't see the wet edge appear, though.’ He holds up two fingers, a little apart. ‘Those are different things, aren't they?’ His voice is bright again. He remembers Tao picking up the strip, but can't say what touched it after that."
     "Sami separated what he saw from his guess."
     :after #("sami-guess")
     :pattern "ask ?thing what he saw")

    (Beat "lise-work" "lise-work" lise.id
     "Lise runs a thumb along the edge of the little rail. ‘In the woodshop I look at an edge before I work on it,’ she says. ‘A small mark can tell you where to look, but it doesn't always tell you how it got there.’ Tao asks if she can read blue writing as well as wood. ‘Let's find out,’ she says."
     "Lise described how she looks closely at an edge."
     :after #("notice-edge")
     :pattern "ask ?thing about edges")

    (Beat "tao-test" "tao-test" tao.id
     "Tao holds up the finger he used at the test. ‘The bottom of the cup felt wet before I touched the scrap with it. Then the blue line spread.’ He rubs his finger against his thumb. ‘I didn't notice the bottom when I held the cup against my strip.’ He knows what he felt during the test, not what he felt before it."
     "Tao described what he felt during the cup test."
     :after #("test-cup")
     :pattern "ask ?thing about the cup test")

    (Beat "lise-doubt" "lise-doubt" lise.id
     "‘We made a mark with the cup,’ Lise says. ‘That's worth knowing. We also found the mat dry when Sami checked it. Neither of us watched the first wet edge appear.’ She taps the board, not the paper. ‘I think the cup is a good guess now. I wouldn't pretend the test took us back to that first moment.’ Sami gives a small nod."
     "Lise explained what the test did and did not show."
     :after #("compare-marks")
     :pattern "ask ?thing about the test"))

  :rooms [street.id home.id]
  :closed [home.id]
  :cast {sami.id street.id tao.id street.id lise.id street.id}
  :props {mat.id home.id
          strip tao.id
          board street.id
          rail street.id
          cloth board
          cup tao.id
          test-piece None}
  :local {strip (Entity "feature" "plant strip" #("strip")
                       "A paper strip with a plant name in blue and a wet blue edge.")
          board (Entity "feature" "drying board" #("board")
                       "A small wooden board with room for Tao's paper and cloth.")
          rail (Entity "feature" "little rail" #("rail")
                      "A little rail set out beside the board, with room for a strip of paper.")
          cloth (Entity "feature" "folded cloth" #("cloth")
                       "A pale cloth on the board.")
          cup (Entity "feature" "water cup" #("cup")
                     "Tao's small water cup.")
          test-piece (Entity "feature" "test piece" #("scrap")
                             "A scrap of paper with a blue line at one edge.")}
  :details {street.id "Elm Turn bends past the houses. The paved public way has room beside it for Tao's board and little rail."
            home.id "A family home at 27 Elm Turn."
            mat.id "A plain blue oval doormat made of coir, with gray trim."
            sami.id "Sami Park has gray hair and a quick smile."
            tao.id "Tao Park wears wire glasses and has a quick smile."
            lise.id "Lise Clay has brown hair and wire glasses."}
  :aliases {sami.id #("sami")
            tao.id #("tao")
            lise.id #("lise")
            mat.id #("doormat" "mat")}
  :fixtures [mat.id strip board rail cloth cup test-piece]
  :open-holders {board "on" rail "on" cloth "on"}
  :answers {"where is the strip" strip-place
            "where is the cup" cup-place
            "where is the test piece" test-place
            "what happened to the mat" mat-report
            "why is the edge wet" edge-report
            "what did sami think" sami-report
            "what is the plan" plan-report}
  :village v))

(setv common
 #("notice the wet edge with tao"
   "where is the strip"
   "lay the strip on drying board"
   "where is the strip"
   "ask sami what he suspects"
   "what happened to the mat"
   "check the mat with sami"
   "what happened to the mat"
   "where is the cup"
   "where is the test piece"
   "test the cup with tao"
   "where is the cup"
   "where is the test piece"
   "compare the marks with lise"
   "why is the edge wet"))

(setv rail-route
 #("what is the plan"
   "choose the rail with tao"
   "what is the plan"
   "where is the strip"
   "rest the strip across little rail"
   "where is the strip"
   "check the hanging edge with lise"
   "where is the strip"
   "hand the strip to tao"
   "where is the strip"
   "finish the rail plan with tao"))

(setv cloth-route
 #("what is the plan"
   "choose the cloth with sami"
   "what is the plan"
   "where is the strip"
   "slide the strip onto folded cloth"
   "where is the strip"
   "read the cloth strip with tao"
   "where is the strip"
   "pass the strip to sami"
   "where is the strip"
   "finish the cloth plan with sami"))

(setv extra
 #("ask tao about the writing"
   "ask sami what he saw"
   "ask lise about edges"
   "ask tao about the cup test"
   "ask lise about the test"
   "what did sami think"))

(setv walkthroughs
 {"rail-end" (+ common rail-route)
  "cloth-end" (+ common cloth-route)})

(setv optional-walkthroughs
 {"rail-end" (+ common extra rail-route)
  "cloth-end" (+ common extra cloth-route)})
