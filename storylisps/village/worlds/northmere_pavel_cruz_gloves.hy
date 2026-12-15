(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      gloves (v.fact "pavel-cruz-gloves")
      pavel (v.fact "pavel-cruz")
      bea (v.fact "bea-cruz")
      home (v.fact "northmere-21-northmere-lane")
      lane (v.fact "northmere-lane")
      greenhouse (v.fact "northmere-greenhouse")
      mat "cruz-corner-mat"
      board "cruz-corner-board"
      rack "cruz-corner-rack"
      card "cruz-corner-card")

(assert (and (= (gloves.attribute "base") "wool")
             (= (gloves.one "owner") pavel.id)
             (gloves.allowed? "shift" pavel.id)))
(assert (and (= (get pavel.fields "pronouns") "he")
             (= (get bea.fields "pronouns") "she")))
(assert (and (= (get home.fields "access") "family")
             (= (get greenhouse.fields "access") "staff")))
(assert (and (= (lane.attribute "access") "open")
             (in "mirror-turn" (lane.targets "joins"))))
(assert (and (= (pavel.one "home") home.id)
             (= (gloves.one "kept-at") home.id)
             (in pavel.id (bea.targets "parent"))))

(setv entry-room lane.id
      anchor-facts #("pavel-cruz-gloves" "pavel-cruz" "bea-cruz"
                     "northmere-21-northmere-lane" "northmere-lane"
                     "northmere-greenhouse"))

(defn card-place [w]
  (at-item w card))

(defn glove-place [w]
  (at-item w gloves.id))

(defn prediction [w]
  (if (in "predict" w.story)
    "You predicted that the card would fall off when Pavel lifted the wool. Bea thought it would stay for a moment."
    "You haven't made a prediction about lifting the card with the wool yet."))

(defn first-result [w]
  (cond
    (in "first-trial" w.story)
    "In the first test, a loose corner caught in the wool and the card rose with the glove. Pavel then set the gloves down. That was what happened in that lift."
    (in "arrange" w.story)
    "The gloves and card are ready on the mat, but the first lift hasn't happened."
    True
    "The first lift hasn't happened yet."))

(defn chosen-test [w]
  (cond
    (in "compare-choice" w.story)
    "You and Bea chose to try the card's smooth edge. The choice itself didn't move the card."
    (in "mend-choice" w.story)
    "You and Pavel chose to fold the loose corner. The choice itself didn't move the card."
    (in "consider" w.story)
    "The smooth edge and the folded corner are both possible tests. You haven't chosen one."
    True
    "You haven't chosen a second test."))

(defn second-result [w]
  (cond
    (in "edge-test" w.story)
    "When Pavel lifted the wool against the smooth edge, the card fell onto the board. That edge didn't catch on this lift."
    (in "fold-test" w.story)
    "When Pavel lifted the wool against the folded corner, the card fell onto the board. The fold stayed in place during that lift."
    (in "edge-place" w.story)
    "The smooth edge is against the wool, but Pavel hasn't lifted it yet."
    (in "crease-card" w.story)
    "The loose corner is folded, but Pavel hasn't tested the fold yet."
    True
    "The second lift hasn't happened yet."))

(setv story-type
  (connected-story
    "Bea's Card and Pavel's Wool"
    lane.id
    "A pale card skips across Northmere Lane and lands on a small mat. Bea runs after it, her hair swinging. ‘It was meant to drop, not fly!’ Pavel catches the mat before the breeze can turn it over. The card has a loose corner, and Bea wants to know what it will do against Pavel's wool gloves."
    "Make a prediction, watch the first lift, and help test the surprising result."
    {"compare-end" #("smooth-edge" "The card remains on the board, with its smooth edge ready to see.")
     "fold-end" #("folded-corner" "The folded card remains in the little rack.")}
    #((Beat "why-card" "hear-card" bea.id
        "Bea presses a finger on the card before the breeze can take it again. ‘I was making a label. I bent one corner by mistake, and now it keeps turning up.’ She wants a label that will stay where she puts it. Pavel smiles. ‘First let's find out what that corner does. We have a little time.’"
        "Bea wants to understand the loose corner."
        :pattern "ask ?thing why the card flew")

      (Beat "predict" "predict-fall" bea.id
        "You say the card will fall off if Pavel lifts it with wool. Bea tips her head. ‘I think it might stay for a moment. The corner caught on my sleeve.’ Pavel holds up a bare hand. ‘Then we'll see. A guess is more interesting when we say it before the lift.’ Bea keeps her finger on the card."
        "You predicted a fall; Bea predicted a brief catch."
        :after #("why-card")
        :pattern "predict the fall with ?thing")

      (Beat "fetch-gloves" "fetch-wool" pavel.id
        "Pavel goes to his door and returns with his own gray gloves from their hook. Their wool is soft and plain, with a seam at each edge. ‘I use these to keep warm,’ he says. ‘You can watch me use them for this. I'll keep them here with us.’ Bea makes space on the mat for him."
        "Pavel brought his gloves from their hook."
        :after #("predict")
        :reveal #(#(gloves.id pavel.id))
        :pattern "ask ?thing to bring the gloves")

      (Beat "arrange" "arrange-wool" pavel.id
        "Pavel lays the pair of gloves on the mat beside Bea's card. The pale card is easy to see against the gray wool. You set the little board beside the mat so there is somewhere for a falling card to land. ‘No pushing it into the wool,’ Bea says. Pavel nods and rests his hand beside the gloves."
        "Pavel set the gloves on the mat for the test."
        :after #("fetch-gloves")
        :reveal #(#(gloves.id mat))
        :pattern "arrange the wool with ?thing")

      (Beat "first-trial" "lift-corner" pavel.id
        "Pavel lays the loose corner against the wool and lifts the pair gently. The card rises too, hanging from one glove instead of falling. Bea's mouth opens. ‘It really stayed!’ Pavel lowers the gloves onto the mat; the card is still caught there. ‘I thought I had only touched it,’ he says. ‘Let's see what held it.’"
        "The loose corner caught in the wool during the first lift."
        :after #("arrange")
        :reveal #(#(card gloves.id))
        :pattern "ask ?thing to lift the corner")

      (Beat "notice" "trace-corner" card
        "You lean close without pulling. A tiny turned edge of paper is caught among the wool at the seam of the glove. Bea points, then stops short of touching it. ‘I thought the whole card was holding on,’ she says. Pavel can see the small catch too. The card is still on the gloves; nobody has freed it yet."
        "You found the turned edge caught near the seam."
        :after #("first-trial")
        :pattern "trace the caught corner of ?thing")

      (Beat "consider" "weigh-tests" bea.id
        "Bea offers two ideas. ‘We could turn the card and try its smooth edge. That would tell us whether this edge catches too.’ Pavel suggests folding the loose corner under and trying that instead. ‘I'd like to make the label useful,’ he says. Bea wants a fair comparison. Both look at you; the card stays where it is."
        "Bea and Pavel offered two different tests."
        :after #("notice")
        :pattern "weigh the two tests with ?thing")

      (Beat "compare-choice" "choose-edge" bea.id
        "‘Let's try the smooth edge,’ you say. Bea grins and points to the side opposite the bent corner. ‘Then we can watch that side instead.’ Pavel agrees to lift the wool as he did before. For now the caught corner remains on the glove. Bea waits for you to free it and turn the card."
        "You chose the smooth-edge comparison."
        :after #("consider")
        :group "corner-test"
        :pattern "choose the smooth edge with ?thing")

      (Beat "turn-card" "turn-smooth" card
        "You ease the loose corner out of the wool and lay the card on the board, with its smooth edge nearest the mat. It comes free without a tear. Bea crouches beside you and follows the turn with one finger in the air. ‘That side looks straight,’ she says. The gloves remain on the mat beside the board."
        "You freed the card and turned its smooth edge toward the wool."
        :after #("compare-choice")
        :reveal #(#(card board))
        :pattern "turn ?thing to the smooth edge")

      (Beat "edge-place" "set-smooth" card
        "You slide the smooth edge onto the wool, leaving the loose corner clear. Bea checks from the side. ‘That isn't the corner that caught,’ she says. Pavel steadies the mat with one hand, ready to lift the gloves with the other. The card rests on the wool now, but the lift has not begun."
        "You set the smooth edge against the wool."
        :after #("turn-card")
        :reveal #(#(card gloves.id))
        :pattern "rest the smooth edge of ?thing on the wool")

      (Beat "edge-test" "test-smooth" pavel.id
        "Pavel lifts the gloves gently. This time the card slips away and lands flat on the board with a light tap. He lowers the wool onto the mat again. Bea looks from the board to the seam. ‘The smooth edge didn't catch. I was watching the wrong part before.’ Pavel lets her look as long as she likes."
        "The smooth edge fell onto the board during the second lift."
        :after #("edge-place")
        :reveal #(#(card board))
        :pattern "ask ?thing to lift the smooth edge")

      (Beat "compare-end" "finish-comparison" bea.id
        "Bea points to the loose corner, then to the straight edge on the board. ‘Now I know which bit to watch when I make another label.’ She leaves this card flat so she can see both edges. Pavel rests his hand beside his gloves. ‘And I know why it surprised me,’ he says, with a quick smile."
        "Bea kept the card on the board for comparison."
        :after #("edge-test")
        :pattern "finish the edge test with ?thing")

      (Beat "mend-choice" "choose-fold" pavel.id
        "‘Let's fold the corner,’ you say. Pavel nods. ‘If it stays down, Bea may be able to use the card.’ Bea agrees to watch the lift rather than hold the fold herself. The card is still caught on the glove. Pavel waits while you work out how to free that small edge without tearing it."
        "You chose to fold and test the loose corner."
        :after #("consider")
        :group "corner-test"
        :pattern "choose the corner fold with ?thing")

      (Beat "free-card" "free-corner" card
        "You ease the turned edge out of the wool, a little at a time, and lay the card flat on the mat. The gloves stay beside it. Bea watches the corner rise again. ‘There it goes,’ she says. Pavel offers the little board as a firm place to press; he doesn't reach for the card."
        "You freed the corner and set the card on the mat."
        :after #("mend-choice")
        :reveal #(#(card mat))
        :pattern "free the corner of ?thing")

      (Beat "crease-card" "crease-corner" card
        "You move the card onto the board and fold the loose corner under. Your thumb makes a firm crease along the little flap. Bea bends close, her glasses catching the light. ‘It's flatter than it was,’ she says, ‘but will it stay that way?’ Pavel brings his hand to the gloves, ready to try the folded edge."
        "You folded the loose corner under on the board."
        :after #("free-card")
        :reveal #(#(card board))
        :pattern "crease the corner of ?thing")

      (Beat "fold-test" "test-fold" pavel.id
        "Pavel touches the wool to the folded corner and lifts as before. The card slips free and taps the board; the fold stays down. He returns the gloves to the mat. Bea presses the corner once. ‘I thought it would spring up again straight away.’ Pavel says it held for this lift, and offers her the small rack."
        "The folded corner slipped free and stayed folded during the lift."
        :after #("crease-card")
        :pattern "ask ?thing to lift the folded corner")

      (Beat "shelve-card" "shelve-fold" card
        "You slide the folded card into the little rack. Its top edge remains visible, and the folded corner is down inside the slot. Bea gives the rack a gentle tap; the card stays upright. ‘I can write the label when I know what I want to call the plant,’ she says. Pavel leaves his gloves on the mat."
        "You placed the folded card in the rack."
        :after #("fold-test")
        :reveal #(#(card rack))
        :pattern "slide ?thing into the rack")

      (Beat "fold-end" "finish-folding" bea.id
        "Bea peers at the pale edge in the rack. ‘I nearly pulled that corner off when it caught on my sleeve,’ she says. ‘I'm glad you made a fold instead.’ Pavel smiles and offers her the board for writing later. The card stays upright in the rack, and the gray gloves lie on the mat beside it."
        "Bea kept the folded card upright in the rack."
        :after #("shelve-card")
        :pattern "finish the folded label with ?thing")

      (Beat "label-wish" "hear-label" bea.id
        "‘I like labels I can read without turning a pot,’ Bea says. She traces a short line in the air, as if writing a name. ‘But I haven't picked the plant for this one yet.’ She wants the card to stay useful until she does. Pavel says there is no need to hurry the name."
        "Bea wants a readable label for a plant she has not yet chosen."
        :pattern "ask ?thing about the label")

      (Beat "wool-detail" "hear-wool" pavel.id
        "Pavel rubs a thumb against a finger. ‘Wool has little loops. I use my gloves for warmth, not for catching paper.’ He laughs softly. ‘Still, a turned edge might find a loop.’ He would rather watch a small test than pull at the paper and guess. Bea says a torn label would be a bad prize for being quick."
        "Pavel described the wool and his wish to avoid tearing the card."
        :pattern "ask ?thing about the wool")

      (Beat "earlier-sight" "recall-catch" bea.id
        "‘At the first lift I saw the card rise, but I didn't see the little edge catch,’ Bea says. ‘I was looking at the middle.’ She holds her hands apart to show how much of the card she watched. Pavel says he missed the edge too. What they saw then is not a claim about where the card is now."
        "Bea recalled missing the small catch during the first lift."
        :after #("notice")
        :pattern "ask ?thing what she saw first")

      (Beat "test-detail" "explain-tests" pavel.id
        "‘The smooth-edge test changes which part touches the wool,’ Pavel says. ‘The fold changes the loose part itself.’ He holds one hand flat and bends a finger on the other. ‘Those are different jobs. Looking closely helps with one; making a neat crease helps with the other.’ Bea tries both shapes with her own hands."
        "Pavel explained the different work needed for the two tests."
        :after #("consider")
        :pattern "ask ?thing how the tests differ"))
    :rooms [lane.id home.id greenhouse.id]
    :closed [home.id greenhouse.id]
    :cast {pavel.id lane.id bea.id lane.id}
    :props {gloves.id home.id
            mat lane.id
            board lane.id
            rack lane.id
            card mat}
    :local {mat (Entity "feature" "the small mat" #("mat")
                        "A small mat beside the public path.")
            board (Entity "feature" "the little board" #("board")
                          "A flat board beside the mat.")
            rack (Entity "feature" "the little rack" #("rack")
                         "A small rack with a slot for a card.")
            card (Entity "feature" "the pale card" #("card")
                         "A pale paper card with one soft corner and a smooth opposite edge.")}
    :fixtures [gloves.id mat board rack card]
    :open-holders {mat "on" board "on" rack "in" gloves.id "on"}
    :aliases {pavel.id #("pavel")
              bea.id #("bea")
              gloves.id #("gloves")}
    :answers {"where is the card" card-place
              "where are pavels gloves" glove-place
              "what did we predict" prediction
              "what happened in the first test" first-result
              "which test did we choose" chosen-test
              "what happened in the second test" second-result}
    :village v))

(setv q #("where is the card")
      common (+ #("ask bea why the card flew") q
                #("predict the fall with bea") q
                #("ask pavel to bring the gloves") q
                #("arrange the wool with pavel") q
                #("ask pavel to lift the corner") q
                #("trace the caught corner of card") q
                #("weigh the two tests with bea") q)
      comparison (+ #("choose the smooth edge with bea") q
                    #("turn card to the smooth edge") q
                    #("rest the smooth edge of card on the wool") q
                    #("ask pavel to lift the smooth edge") q
                    #("finish the edge test with bea"))
      folding (+ #("choose the corner fold with pavel") q
                 #("free the corner of card") q
                 #("crease the corner of card") q
                 #("ask pavel to lift the folded corner") q
                 #("slide card into the rack") q
                 #("finish the folded label with bea")))

(setv walkthroughs
  {"compare-end" (+ common comparison)
   "fold-end" (+ common folding)})

(setv optional-walkthroughs
  {"compare-end" (+ common
                    #("ask bea about the label"
                      "ask pavel about the wool"
                      "ask bea what she saw first"
                      "ask pavel how the tests differ")
                    comparison)})
