"A pair of gloves and a sheet on Wren Lane."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      gloves (v.fact "kit-vale-gloves")
      kit (v.fact "kit-vale")
      nora (v.fact "nora-vale")
      home (v.fact "four-wren-lane")
      street (v.fact "wren-lane")
      kit-pronouns (get kit.fields "pronouns")
      nora-pronouns (get nora.fields "pronouns")
      patch "kit-sheet-patch"
      sheet "kit-sheet-drawing"
      tray "kit-sheet-tray"
      rail "kit-sheet-rail"
      stone "kit-sheet-stone"
      clip "kit-sheet-clip")

(assert (= (gloves.one "owner") kit.id))
(assert (and (gloves.allowed? "take" kit.id)
             (gloves.allowed? "lend" kit.id)
             (gloves.allowed? "shift" kit.id)))
(assert (and (= (gloves.attribute "base") "wool")
             (= (gloves.attribute "care") "wipe")))
(assert (and (= kit-pronouns "he") (= nora-pronouns "she")))
(assert (and (= (get home.fields "access") "family")
             (= (street.attribute "access") "open")
             (= (home.one "street") street.id)))

(setv entry-room street.id
      anchor-facts #("kit-vale-gloves" "kit-vale" "nora-vale"
                     "four-wren-lane" "wren-lane"))

(defn gloves-place [w]
  (at-item w gloves.id))

(defn sheet-place [w]
  (at-item w sheet))

(defn grit-state [w]
  (cond
    (.get w.story "brush") "Kit brushed the grit from his gloves."
    (.get w.story "spot") "You and Kit saw grit on the gloves. It has not been brushed off yet."
    (.get w.story "fall") "The gloves fell on the patch. Kit has not looked closely at them yet."
    True "Kit has not dropped his gloves."))

(defn sheet-plan [w]
  (cond
    (.get w.story "clip-sheet") "The sheet is clipped to the rail."
    (.get w.story "weight-sheet") "The sheet is on the tray with a stone holding it."
    (.get w.story "lift-sheet") "The sheet is on the rail, but the clip has not been moved over it."
    (.get w.story "slide-sheet") "The sheet is on the tray, but the stone has not been moved onto it."
    (.get w.story "choose-rail") "Kit chose the rail. The sheet has not been lifted there yet."
    (.get w.story "choose-tray") "Kit chose the tray. The sheet has not been slid there yet."
    (.get w.story "compare") "Kit is thinking about the tray and the rail."
    True "Kit has not chosen a place for the sheet."))

(defn glove-plan [w]
  (cond
    (.get w.story "loan-end") (+ "Kit lent you the gloves. " (gloves-place w))
    (.get w.story "nora-end") (+ "Kit passed the gloves to Nora to hold. " (gloves-place w))
    (.get w.story "prepare-loan") "Kit offered to lend you the gloves, but has not handed them over yet."
    (.get w.story "prepare-hold") "Kit asked Nora to hold the gloves, but has not handed them over yet."
    True "Kit has not decided to hand the gloves to anyone."))

(defn edge-test [w]
  (cond
    (.get w.story "test-edge") "When the corner was free, the sheet began to slide. You caught it before it left the patch."
    (.get w.story "catch") "You caught a corner of the sheet. Its free edge has not been tested yet."
    True "The sheet has fallen on the patch; nobody has tested its free edge yet."))

(setv story-type
  (connected-story
    "Kit's Gloves and the Sliding Sheet"
    street.id
    "A sheet slides across Wren Lane and stops against a patch of grit. Kit Vale makes a grab for it and misses. His gray gloves are in one hand, and a blue line shows on the sheet. Nora has a small tray beside the wooden rail. ‘My drawing!’ Kit says. Its loose corner lifts again."
    "Help Kit find a place for his drawing, then let him decide who will hold his gloves."
    {"loan-end" #("gloves-lent" "The drawing stays on the weighted tray as Kit lends you his gloves.")
     "nora-end" #("gloves-with-nora" "The drawing stays clipped to the rail as Nora takes the gloves from Kit.")}
    #(
      (Beat "catch" "catch-sheet" kit.id
        "You press the loose corner before it can lift again. Kit crouches beside you, keeping his gloves in his other hand. ‘That's the line I drew,’ he says, pointing to the blue mark. Nora sets the tray down near the rail and watches the edge of the sheet. The grit feels rough under your fingertips."
        "You held the corner of the sheet on the patch."
        :pattern "catch the sheet with ?thing")

      (Beat "fall" "pocket-gloves" kit.id
        "Kit tries to tuck both gloves into his pocket, as he often does when he wants a hand free. The wool catches on his cuff. He gives a quick tug, misses the pocket, and the pair falls onto the gritty patch. ‘Oh,’ he says. Nora starts to reach down, then waits for Kit. You keep your finger on the sheet."
        "Kit dropped his gloves on the patch."
        :after #("catch")
        :reveal #(#(gloves.id patch))
        :pattern "watch ?thing free his hand")

      (Beat "spot" "spot-grit" kit.id
        "You point to a little grit caught against the gray wool. Kit bends close enough to see it too. ‘I thought they landed on the smooth bit,’ he says. He turns his head toward the patch and finds the rough strip he missed. The gloves are still where they fell, and the drawing is still under your finger."
        "You and Kit noticed grit on the gloves."
        :after #("fall")
        :pattern "spot the grit with ?thing")

      (Beat "brush" "brush-gloves" kit.id
        "Kit brushes the gloves with his palm, working from the cuff toward the fingers. A few grains fall onto the patch. He checks both sides and leaves the pair there for the moment, clear of the rough strip. ‘Better,’ he says. Nora smiles. ‘You saw the grains before I did.’ Your finger still holds the sheet."
        "Kit brushed the grit off his gloves."
        :after #("spot")
        :pattern "brush the wool with ?thing")

      (Beat "test-edge" "test-sheet-edge" nora.id
        "‘The air feels still,’ Kit says. Nora asks you to lift your finger for a moment while she watches. The free corner curls, and the sheet begins to slide down the gentle rise. You catch it again before it leaves the patch. Kit's eyes grow wider. ‘I thought it would stay. It needs more than a flat place.’"
        "The sheet began to slide during the test and was caught."
        :after #("brush")
        :pattern "test the free edge with ?thing")

      (Beat "compare" "compare-supports" kit.id
        "Kit looks from Nora's tray to the wooden rail. The tray has a shallow rim, and a smooth stone lies near it. A small clip rests by the rail. ‘The stone could hold the sheet on the tray,’ he says, ‘or the clip could hold it on the rail.’ Nora lets him consider both. The sheet has not moved."
        "Kit considered the tray and the rail."
        :after #("test-edge")
        :pattern "compare the places with ?thing")

      (Beat "choose-tray" "choose-tray" kit.id
        "‘The tray,’ Kit says. ‘I want to see the whole blue line without a clip across it.’ Nora nods toward the smooth stone. You keep the corner down while Kit makes room beside you. Choosing has not moved the drawing; it remains on the patch until you and Kit slide it together."
        "Kit chose the tray; the sheet remains on the patch."
        :after #("compare") :group "sheet-choice"
        :pattern "choose the tray with ?thing")

      (Beat "slide-sheet" "slide-sheet" kit.id
        "Kit takes the far edge while you hold the near corner. Together you slide the sheet onto the tray. Its blue line is clear, and the shallow rim keeps one edge from slipping off, but the paper lifts a little when Kit lets go. He puts a finger on it. ‘The stone next, please,’ he says."
        "You and Kit slid the sheet onto the tray."
        :after #("choose-tray")
        :reveal #(#(sheet tray))
        :pattern "slide the drawing with ?thing")

      (Beat "weight-sheet" "weight-sheet" nora.id
        "You lift the smooth stone from beside the patch and set it on a blank corner of the sheet. Kit takes his finger away. This time the edge stays on the tray, and the blue line remains in sight. Nora taps the rim, not the paper. ‘That's enough weight for now,’ she says. Kit gives the stone a careful look."
        "You placed the stone on the tray to hold the sheet."
        :after #("slide-sheet")
        :reveal #(#(stone tray))
        :pattern "weight the drawing with ?thing")

      (Beat "prepare-loan" "prepare-loan" kit.id
        "Kit notices you rubbing your hands after holding the cold corner. ‘Would you like my gloves for a while?’ he asks. ‘They're wool, and I've brushed them.’ He points to the pair on the patch. You say you would, and he smiles. He has offered a loan, but the gloves are still on the patch."
        "Kit offered to lend you his gloves."
        :after #("weight-sheet")
        :pattern "accept the loan from ?thing")

      (Beat "loan-end" "receive-loan" kit.id
        "Kit picks up his gloves and places the pair in your hands. The wool feels soft after the gritty patch. ‘Please give them back when we've finished,’ he says. You agree and hold them together. Nora keeps an eye on the drawing; the stone stays on its blank corner, leaving Kit's blue line clear."
        "Kit lent you his gloves."
        :after #("prepare-loan")
        :reveal #(#(gloves.id "pack"))
        :pattern "receive the gloves from ?thing")

      (Beat "choose-rail" "choose-rail" kit.id
        "‘The rail,’ Kit says. ‘I want the drawing up where I can stand and see it.’ Nora points out the little clip beside it. Kit measures the sheet with his eyes, then looks to you for help with the far corner. The choice has not moved the drawing; it is still on the patch."
        "Kit chose the rail; the sheet remains on the patch."
        :after #("compare") :group "sheet-choice"
        :pattern "choose the rail with ?thing")

      (Beat "lift-sheet" "lift-sheet" kit.id
        "You and Kit lift the sheet by its corners and lay it against the rail. Kit holds it there with one hand; the blue line rises into view. The loose edge begins to curl again. ‘Don't let go yet,’ Nora says, reaching toward the clip. The drawing is on the rail, but it is not clipped."
        "You and Kit lifted the sheet onto the rail."
        :after #("choose-rail")
        :reveal #(#(sheet rail))
        :pattern "lift the drawing with ?thing")

      (Beat "clip-sheet" "clip-sheet" nora.id
        "While Kit holds the sheet, you pass Nora the little clip. She fastens it over the paper and the rail, then asks Kit to ease his hand away. The edge flutters but stays in place. Kit steps back to see his blue line. ‘That's higher than I drew it,’ he says, pleased by the change."
        "Nora clipped the sheet to the rail."
        :after #("lift-sheet")
        :reveal #(#(clip rail))
        :pattern "fasten the drawing with ?thing")

      (Beat "prepare-hold" "prepare-hold" kit.id
        "Kit looks down at his gloves on the patch, then at the drawing on the rail. ‘Nora, could you hold these while I stand back and look?’ he asks. Nora holds out an empty hand. She says she will keep the pair together. Kit has made his request, but he has not picked up the gloves yet."
        "Kit asked Nora to hold his gloves."
        :after #("clip-sheet")
        :pattern "arrange the gloves with ?thing")

      (Beat "nora-end" "pass-to-nora" kit.id
        "Kit picks up the brushed gloves and puts them into Nora's waiting hand. She folds the pair together and holds them while he steps back from the rail. The clip keeps the drawing up, and Kit follows the blue line with one finger in the air. ‘There,’ he says. ‘I can see where I stopped.’"
        "Kit passed his gloves to Nora."
        :after #("prepare-hold")
        :reveal #(#(gloves.id nora.id))
        :pattern "pass the gloves to nora with ?thing")

      (Beat "drawing-story" "recall-drawing" kit.id
        "‘I drew the blue line this morning,’ Kit says. ‘I wanted it to turn, but I stopped before I decided which way.’ He makes a small turn in the air with his finger. ‘I was bringing it outside to see it in the light.’ He smiles at the thought of the line taking a whole morning."
        "Kit described his unfinished blue line."
        :after #("catch")
        :pattern "ask ?thing about the blue line")

      (Beat "tray-story" "describe-tray" nora.id
        "Nora runs a finger along the tray's shallow rim. ‘I brought this out with us,’ she says. ‘It's useful when a sheet wants a broad place, though the rim alone won't hold a corner down.’ She looks at the smooth stone nearby. ‘A little weight can leave most of a drawing clear to see.’"
        "Nora described the tray and its shallow rim."
        :after #("catch")
        :pattern "ask ?thing about the tray")

      (Beat "fall-story" "recall-fall" kit.id
        "Kit shows you the pocket he was reaching for, then the cuff that caught the wool. ‘I usually do that without looking,’ he says. ‘This time I was looking at the paper.’ He tries the movement again with an empty hand and laughs when his fingers stop at the edge of his pocket."
        "Kit described how his cuff caught the gloves."
        :after #("fall")
        :pattern "ask ?thing about the missed pocket")

      (Beat "wool-story" "describe-wool" nora.id
        "‘The pair is Kit's,’ Nora says. ‘He brought them out to keep warm.’ She rubs her thumb over her own sleeve to show a short brushing movement. ‘I would brush wool along the surface rather than rub the grit farther in.’ Kit watches her hand and makes the same little movement in the air."
        "Nora described Kit's wool gloves and a brushing movement."
        :after #("spot")
        :pattern "ask ?thing about the wool")

      (Beat "edge-story" "recall-edge" kit.id
        "Kit holds one hand level and tips the other a little. ‘I couldn't see the slope when I was trying to catch the sheet,’ he says. ‘Then it started moving as soon as we let its corner go.’ He looks at your finger and grins. ‘You were quicker than I was that time.’"
        "Kit recalled the sheet moving during the edge test."
        :after #("test-edge")
        :pattern "ask ?thing about the sliding edge")
      )
    :rooms [street.id home.id]
    :closed [home.id]
    :cast {kit.id street.id nora.id street.id}
    :props {gloves.id kit.id
            patch street.id
            sheet patch
            tray street.id
            rail street.id
            stone patch
            clip patch}
    :local {patch (Entity "feature" "the gritty patch" #("patch")
                         "A rough strip beside a smooth part of the paved lane.")
            sheet (Entity "feature" "the drawing" #("drawing" "sheet")
                         "A sheet with an unfinished blue line.")
            tray (Entity "feature" "the small tray" #("tray")
                        "Nora's small tray has a shallow rim.")
            rail (Entity "feature" "the wooden rail" #("rail")
                        "A wooden rail beside the lane.")
            stone (Entity "feature" "the smooth stone" #("stone")
                         "A small, smooth stone.")
            clip (Entity "feature" "the little clip" #("clip")
                        "A little clip that can fit over the sheet and rail.")}
    :fixtures [gloves.id patch sheet tray rail stone clip]
    :open-holders {patch "on" tray "on" rail "on"}
    :aliases {kit.id #("kit") nora.id #("nora") gloves.id #("gloves")}
    :answers {"where are kits gloves" gloves-place
              "where is the drawing" sheet-place
              "what happened to the grit" grit-state
              "what is the plan for the drawing" sheet-plan
              "what is the plan for the gloves" glove-plan
              "what happened to the loose edge" edge-test}
    :village v))

(setv common #("catch the sheet with kit"
               "watch kit free his hand"
               "spot the grit with kit"
               "brush the wool with kit"
               "test the free edge with nora"
               "compare the places with kit"))

(setv walkthroughs
  {"loan-end" (+ common #("choose the tray with kit"
                          "slide the drawing with kit"
                          "weight the drawing with nora"
                          "accept the loan from kit"
                          "receive the gloves from kit"))
   "nora-end" (+ common #("choose the rail with kit"
                          "lift the drawing with kit"
                          "fasten the drawing with nora"
                          "arrange the gloves with kit"
                          "pass the gloves to nora with kit"))})

(setv optional-walkthroughs
  {"loan-end" (+ common #("ask kit about the blue line"
                          "ask nora about the tray"
                          "ask kit about the missed pocket"
                          "ask nora about the wool"
                          "ask kit about the sliding edge"
                          "choose the tray with kit"
                          "slide the drawing with kit"
                          "weight the drawing with nora"
                          "accept the loan from kit"
                          "receive the gloves from kit"))
   "nora-end" (+ common #("choose the rail with kit"
                          "lift the drawing with kit"
                          "fasten the drawing with nora"
                          "ask kit about the blue line"
                          "ask nora about the tray"
                          "ask kit about the missed pocket"
                          "ask nora about the wool"
                          "ask kit about the sliding edge"
                          "arrange the gloves with kit"
                          "pass the gloves to nora with kit"))})
