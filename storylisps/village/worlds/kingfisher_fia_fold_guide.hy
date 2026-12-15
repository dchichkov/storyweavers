"Fia makes a fold guide from a test of her own paper."
(import sys)
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [at-item connected-story play-connected])
(setv v (Village) notebook (v.fact "fia-saab-notebook") fia (v.one notebook.id "owner")
 pencil (v.fact "fia-saab-pencil") beni (v.fact "beni-saab") home (v.one fia.id "home")
 way (v.one home.id "street") workshop (v.fact "leat-boat-workshop")
 jetty (v.fact "leat-boat-workshop-short-jetty") marker (v.fact "leat-boat-workshop-short-jetty-location-marker")
 oars (v.fact "leat-boat-workshop-oar-stand") oar-marker (v.fact "leat-boat-workshop-oar-stand-location-marker")
 ropes (v.fact "leat-boat-workshop-rope-shelf") slip (v.fact "leat-boat-workshop-rope-shelf-stock-slip")
 key (v.fact "leat-boat-workshop-kit-bench-key")
 paper "fia-fold-paper" flat "fia-fold-flat" fold "fia-fold-standing" card "fia-fold-card" tray "fia-fold-tray" guide "fia-fold-guide")
(assert (= (notebook.one "owner") fia.id))
(assert (= (pencil.one "owner") fia.id))
(assert (notebook.allowed? "shift" fia.id))
(assert (not (notebook.allowed? "take" beni.id)))
(assert (= (v.initial-placement notebook.id) #(home.id "desk")))
(assert (in beni.id (fia.targets "parent")))
(assert (= (get workshop.fields "access") "staff"))
(assert (= (get jetty.fields "access") "public"))
(assert (= (jetty.one "building") workshop.id))
(assert (workshop.allowed? "manage" beni.id))
(for [item [marker oar-marker slip key]] (assert (= (item.one "owner") workshop.id))
 (assert (item.allowed? "shift" beni.id)) (assert (not (item.allowed? "take" fia.id))))

(defn result-answer [w]
 (cond (in "stand-card" w.story) "Fia's folded card stands on the tray for visitors to read; the flat trial remains beside it."
       (in "teach-fold" w.story) "Fia teaches the fold one step at a time while Beni holds the paper for a learner."
       (in "keep-notes" w.story) "Fia keeps her notebook and takes the test papers home to try another fold later."
       True "Fia has not chosen what to do with the fold test."))
(defn comparison-answer [w]
 (if (in "compare-folds" w.story) "The flat paper fell over when the tray moved; the paper folded at its foot stood for the same gentle movement." "Fia has not yet compared both papers under the same movement."))
(defn guide-answer [w]
 (cond (in "give-guide" w.story) "Fia gave you a separate fold guide showing where to make the foot; her notebook remains hers."
       True "Fia has not made a guide for you to carry."))
(setv story-type
 (connected-story "The Fold That Stands" way.id
  (+ "Fia is outside " (get workshop.fields "address") " with a sheet of paper and her notebook. She wants a card to stand where a visitor can read it, but each time she sets the paper on a tray it falls flat. Beni offers to hold it up. ‘I want to find a way that doesn't need your hand there all afternoon,’ Fia says. He agrees to help her test the paper rather than solve it for her. The workshop itself is for staff; the short jetty outside is public.")
  "Help Fia compare a flat sheet with a folded foot, then decide how to share what she learns."
  {"stand-card" #("a-card-that-stands" "The card rocks once when the tray moves and then settles on its folded foot. A visitor reads it without asking Beni to hold it. Fia puts her pencil down and checks the fold one more time.")
   "teach-fold" #("a-fold-made-together" "Fia points to the first line and waits while the learner folds. Beni holds the other edge only when asked. The learner sets the paper down, and it stands without either of them holding it.")
   "keep-notes" #("a-test-for-another-day" "Fia closes her notebook with both trial papers inside. She has a result she can repeat and a question about a different fold to try at home. Beni carries the tray back to the workshop.")}
  #((Beat "ask-fia" "ask-about-card" fia.id
     "‘The words are easy,’ Fia says. ‘I want people to read them without the card falling over.’ Beni sets the sheet upright, and it immediately curls down. Fia catches it and lays it flat. ‘If I change the paper each time, I won't know which change helped.’ You suggest keeping one sheet flat for comparison. She agrees and takes another equal sheet from her own stack."
     "Fia wants a card to stand without a hand and chooses a flat sheet for comparison." :pattern "ask ?thing about the card")
    (Beat "ask-notebook" "ask-about-notes" fia.id
     (+ "Fia brought her " (notebook.attribute "hue" "spring-morning") " notebook and pencil from their desk at home. Both belong to her; Beni asks before turning a page. Fia writes FLAT on one line and FOLD on another. ‘I'll write what happens, not just what I wanted to happen,’ she says. She leaves the notebook open where she can reach it and keeps her own pencil beside the page.")
     "Fia uses her own notebook and pencil to record both tests." :after #("ask-fia") :pattern "ask ?thing about her notes")
    (Beat "ask-beni" "ask-about-space" beni.id
     (+ "Beni points to the staff door of " workshop.name ". ‘The tools inside need to stay where workers can find them. We can use the public Short Jetty, and I can bring out a tray for the paper.’ He checks the path to the water and offers a place beside the jetty marker, away from the edge and the route through. Fia agrees to move the test if anyone needs to pass.")
     "Beni offers a tray at the public jetty while keeping the staff workshop closed to visitors." :after #("ask-notebook") :pattern "ask ?thing about the space")
    (Beat "check-jetty" "check-jetty-space" marker.id
     (+ "The " (marker.attribute "hue" "spring-morning") " marker stays on its shelf at Short Jetty. It belongs to the workshop, and Beni can shift it, but Fia cannot take it. You carry an imaginary tray past the marked place while Fia stands aside. There is room when the tray is at the side, not in the route. Beni brings a separate tray out and sets it there. The marker remains available to visitors.")
     "A tray fits beside the jetty marker while the public route stays clear." :after #("ask-beni") :reveal #(#(tray jetty.id) #(paper jetty.id) #(fia.id jetty.id) #(beni.id jetty.id) #(notebook.id jetty.id) #(pencil.id jetty.id)) :pattern "check the space by ?thing")
    (Beat "test-flat" "test-flat-paper" paper
     "Fia places the first sheet upright on the tray. It bends and lies down before Beni touches the tray. She tries propping it with her hand, then removes her hand and watches it fall again. ‘Flat: needs a hand,’ she writes. Beni asks whether a wall would count. ‘It would work against a wall,’ Fia says, ‘but the tray has no wall. Let's test that problem first.’"
     "The flat sheet cannot stand on the tray without support." :after #("check-jetty") :reveal #(#(flat jetty.id)) :pattern "test whether ?thing stands")
    (Beat "make-fold" "fold-paper-foot" fia.id
     "Fia folds a short strip along the bottom of the second sheet and presses the line with her thumb. She opens the strip at a right angle and sets it on the tray. The sheet stands. Beni leans down to see whether his hand is secretly holding it; both hands are behind his back. ‘Good test,’ Fia says. She draws the fold as a line in her notebook and leaves the first sheet flat beside it."
     "Fia makes a folded foot on the second sheet and records the line in her notebook." :after #("test-flat") :reveal #(#(fold jetty.id)) :pattern "fold a paper foot with ?thing")
    (Beat "compare-folds" "compare-the-papers" fia.id
     "Beni moves the tray a finger's width, gently and once. The flat sheet falls; the folded sheet rocks and stands. Fia changes their sides and asks for the same movement again. The result is the same. ‘For these sheets and that small movement,’ she says. ‘Not proof that this will stand in every wind.’ She writes two short lines, then draws a box around the fact that the tray moved the same amount each time."
     "The folded foot stands through two gentle tray movements; Fia records the limited comparison." :after #("make-fold") :pattern "compare the papers with ?thing")
    (Beat "check-oars" "ask-about-oar-stand" beni.id
     "Beni points through the staff doorway to the oar stand and its location marker. ‘The marker stays there so workers can put the oars back,’ he says. Fia notices that the stand keeps long things upright by giving them a wider support. Beni says the paper foot is not an oar stand, but both give something a base. They leave the marker and oars inside and return to the tray."
     "Fia compares the idea of a wider base with the oar stand without moving its staff marker." :after #("compare-folds") :pattern "ask ?thing about the oar stand")
    (Beat "check-rope" "ask-about-rope-shelf" beni.id
     (+ "Beni reads the rope shelf stock slip inside. It lists " (str (get slip.fields "count")) " items. Fia suggests tying her card upright, then shakes her head. ‘That would use something the workshop needs, and I haven't shown the fold on its own yet.’ Beni leaves the slip on its shelf and says another test could use a separate string later, with its own result. For today they keep the materials the same.")
     "The rope stock stays in the staff room; Fia keeps this comparison to paper and the same tray." :after #("compare-folds") :pattern "ask ?thing about the rope shelf")
    (Beat "make-card" "write-standing-card" fia.id
     "Fia writes PLEASE LEAVE THE PATH CLEAR on a separate card and folds its foot the same way. You stand where a visitor would approach; the words can be read without stepping into the path. Beni carries an imaginary long board past it. The card is visible but close enough to the tray that it does not narrow the route. Fia keeps the tested papers beside her notebook so the card is not mistaken for a third measurement."
     "A separate standing card fits beside the path without narrowing it." :after #("compare-folds") :reveal #(#(card jetty.id)) :pattern "write a standing card with ?thing")
    (Beat "practice-teaching" "practice-the-fold" beni.id
     "Beni pretends he has never made the fold. Fia points to the bottom edge and says, ‘Bring this part up to the line, then press it.’ Beni folds the top instead. Fia does not take the paper from him; she turns her own sheet so he can see the foot. He tries again, opens the fold, and sets it down. ‘Now I understand the line,’ he says. They agree a learner should make the final fold themselves."
     "Fia practices explaining the fold while the learner keeps control of their paper." :after #("compare-folds") :pattern "practice the fold with ?thing")
    (Beat "discuss-result" "discuss-the-result" fia.id
     "Fia looks at the flat sheet and the one with the folded foot. ‘I can put up the card, teach the fold, or take the papers home and try a new shape,’ she says. Beni adds that he will return the tray if she goes. You ask what belongs in her notebook. ‘The two tests we actually did,’ she says. ‘The new shape can have a blank line until I try it.’"
     "Fia can use the fold on a card, teach it, or save the trial for another day." :after #("compare-folds") :pattern "discuss the result with ?thing")
    (Beat "give-guide" "ask-for-fold-guide" fia.id
     "You ask whether Fia would make a small guide you could carry. She draws a sheet with a line at its foot, then adds arrows showing the fold opening out. She checks it against the standing paper and writes FIA on the back so the maker is clear. ‘You may take this separate guide,’ she says. ‘My notebook stays with me.’ You put the paper guide in your pack. Fia keeps her pencil and the original notes."
     "Fia gave you a separate fold guide, with her name and the fold line, while keeping her notebook." :after #("compare-folds") :reveal #(#(guide "pack")) :pattern "ask ?thing for a fold guide")
    (Beat "stand-card" "set-standing-card" fia.id
     "Fia places her written card on its folded foot at the side of the tray. Beni moves the tray the same small distance as before; the card rocks and stays up. They check the words from the public path and leave enough room for a visitor to pass. Fia records ‘card stood on tray’ beneath her two test lines. She keeps the notebook and pencil, while Beni remains responsible for the separate tray."
     "Fia sets a standing card on the tray and records that it stood during a gentle test." :after #("discuss-result" "make-card") :group "fold-result" :reveal #(#(card tray) #(notebook.id fia.id) #(pencil.id fia.id)) :pattern "set the standing card with ?thing")
    (Beat "teach-fold" "teach-the-fold" fia.id
     "Fia takes a fresh sheet and asks Beni to be the learner again. She points to the line, waits for him to fold, and shows the open foot on her own paper when he asks. Beni makes the final fold himself and sets it on the tray. They leave the two test sheets beside it so another learner can compare flat and folded paper. Fia keeps her notebook, and Beni will return the tray after the lesson."
     "Fia teaches the fold while Beni makes his own; the comparison remains visible." :after #("discuss-result" "practice-teaching") :group "fold-result" :reveal #(#(fold jetty.id) #(flat jetty.id) #(notebook.id fia.id) #(pencil.id fia.id)) :pattern "teach the fold with ?thing")
    (Beat "keep-notes" "save-fold-tests" fia.id
     "Fia places the two trial sheets inside her notebook, with the flat one first and the folded one second. She writes a question for later: would a wider foot stand through a larger movement? Beni carries the separate tray back through the staff door. Fia takes her notebook and pencil home. She does not label the unanswered question as a result."
     "Fia keeps the two test papers and records a new question for another day." :after #("discuss-result") :group "fold-result" :reveal #(#(flat notebook.id) #(fold notebook.id) #(notebook.id fia.id) #(pencil.id fia.id) #(tray workshop.id)) :pattern "save the fold tests with ?thing"))
  :rooms [way.id home.id workshop.id jetty.id oars.id ropes.id] :closed [home.id workshop.id oars.id ropes.id]
  :cast {fia.id way.id beni.id way.id}
  :props {notebook.id way.id pencil.id way.id marker.id None oar-marker.id None slip.id None key.id None paper None flat None fold None card None tray None guide None}
  :local {paper (Entity "item" "the first paper" #("paper") "A flat sheet for the first trial.") flat (Entity "item" "the flat trial sheet" #("flat sheet") "The sheet needs support to stand.") fold (Entity "item" "the folded trial sheet" #("folded sheet") "A short foot lets the sheet stand on the tray.") card (Entity "item" "the standing card" #("card") "A separate card carries a path reminder.") tray (Entity "feature" "the paper tray" #("tray") "A flat tray Beni brings out for the paper test.") guide (Entity "item" "Fia's fold guide" #("fold guide") "A separate paper guide Fia drew, showing the line and open foot.")}
  :fixtures [notebook.id pencil.id marker.id oar-marker.id slip.id key.id paper flat fold card] :open-holders {tray "on" notebook.id "in"}
  :aliases {fia.id #("fia") beni.id #("beni") notebook.id #("notebook") pencil.id #("pencil") marker.id #("jetty marker")}
  :answers {"what happened to the fold" result-answer "what did the comparison show" comparison-answer "what guide did fia give me" guide-answer "where is fia's notebook" (fn [w] (at-item w notebook.id)) "where is the jetty marker" (fn [w] (at-item w marker.id))}
  :village v))
(setv entry-room way.id anchor-facts #("fia-saab-notebook" "fia-saab-pencil" "fia-saab" "beni-saab" "leat-boat-workshop" "leat-boat-workshop-short-jetty-location-marker" "leat-boat-workshop-oar-stand-location-marker" "leat-boat-workshop-rope-shelf-stock-slip" "leat-boat-workshop-kit-bench-key"))
(setv walkthroughs {"stand-card" #("Ask Fia Saab about the card." "Ask Fia Saab about her notes." "Ask Beni Saab about the space." "Go to Short Jetty." "Check the space by Short Jetty location marker." "Test whether the first paper stands." "Fold a paper foot with Fia Saab." "Compare the papers with Fia Saab." "Discuss the result with Fia Saab." "Write a standing card with Fia Saab." "Set the standing card with Fia Saab.")
 "teach-fold" #("Ask Fia Saab about the card." "Ask Fia Saab about her notes." "Ask Beni Saab about the space." "Go to Short Jetty." "Check the space by Short Jetty location marker." "Test whether the first paper stands." "Fold a paper foot with Fia Saab." "Compare the papers with Fia Saab." "Discuss the result with Fia Saab." "Practice the fold with Beni Saab." "Teach the fold with Fia Saab.")
 "keep-notes" #("Ask Fia Saab about the card." "Ask Fia Saab about her notes." "Ask Beni Saab about the space." "Go to Short Jetty." "Check the space by Short Jetty location marker." "Test whether the first paper stands." "Fold a paper foot with Fia Saab." "Compare the papers with Fia Saab." "Discuss the result with Fia Saab." "Save the fold tests with Fia Saab.")})
(setv optional-walkthroughs {"keep-notes" #("Ask Fia Saab about the card." "Ask Fia Saab about her notes." "Ask Beni Saab about the space." "Go to Short Jetty." "Check the space by Short Jetty location marker." "Test whether the first paper stands." "Fold a paper foot with Fia Saab." "Compare the papers with Fia Saab." "Ask Fia Saab for a fold guide." "Discuss the result with Fia Saab." "Save the fold tests with Fia Saab.")})
(when (and (= __name__ "__main__") (in "--play" sys.argv)) (play-connected story-type))
