"A folded scrap gives Tofu's bowl a surprising tilt."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      bowl (v.fact "hazelcross-tofu-hay-bowl")
      pio (v.fact "pio-kish")
      aki (v.fact "aki-kish")
      hana (v.fact "hana-kish")
      tofu (v.fact "hazelcross-tofu")
      home (v.fact "hazelcross-25-long-paddock")
      road (v.fact "long-paddock")
      mat "tofu-tilt-mat"
      tray "tofu-tilt-tray"
      board "tofu-tilt-board"
      scrap "tofu-tilt-scrap"
      card "tofu-tilt-card")

(assert (= (bowl.attribute "base") "clay"))
(assert (and (= (bowl.one "owner") pio.id)
             (bowl.allowed? "shift" pio.id)))
(assert (= (get aki.fields "pronouns") "they"))
(assert (and (= (get home.fields "access") "family")
             (= (home.one "street") road.id)
             (= (road.attribute "access") "open")
             (in "clock-lane" (road.targets "joins"))))
(assert (and (= (get tofu.fields "species") "guinea")
             (= (bowl.one "used-with") tofu.id)
             (= (get pio.fields "pronouns") "he")
             (= (get hana.fields "pronouns") "she")))

(setv entry-room road.id
      anchor-facts #("hazelcross-tofu-hay-bowl" "pio-kish" "aki-kish"
                     "hana-kish" "hazelcross-tofu" "hazelcross-25-long-paddock"
                     "long-paddock" "clock-lane"))

(defn bowl-place [w]
  (at-item w bowl.id))

(defn scrap-place [w]
  (cond
    (in "clear-scrap" w.story)
      "Pio has the scrap in his hand. It isn't visible on the mat now."
    (in "first-test" w.story)
      "The scrap is visible on the mat, beside the bowl."
    True "No scrap is visible yet."))

(defn prediction [w]
  (if (in "predict-still" w.story)
    "Aki predicted that the bowl would stay still when pushed."
    "Aki hasn't made a prediction yet."))

(defn choice-state [w]
  (cond
    (in "choose-flat" w.story)
      "Aki chose the flat board test."
    (in "choose-fold" w.story)
      "Hana chose the folded card test."
    (in "clear-scrap" w.story)
      "The flat board and the folded card are both ready to be chosen."
    True "Neither test has been chosen."))

(defn result-state [w]
  (cond
    (in "fold-press" w.story)
      "On the folded card, the bowl tipped when Aki pressed its edge."
    (in "flat-press" w.story)
      "On the flat board, the bowl stayed level when Aki pressed its edge."
    (in "first-test" w.story)
      "The bowl tipped on the mat when Aki pushed it. The later test hasn't been made."
    True "The bowl hasn't been tested yet."))

(defn card-place [w]
  (at-item w card))

(setv story-type
  (connected-story
    "Tofu's Tilting Bowl"
    road.id
    "A gray bowl gives a small clack in the hand of Pio Kish. He has brought Tofu's hay bowl outside to wipe it, and Aki wants to know why it made that sound. Hana has a mat, a board and a folded card ready on Long Paddock. Tofu is at home. Pio looks at you: ‘What do you think will happen when we set it down?’"
    "Make a prediction, notice what the bowl does, and help the family test the surprise."
    {"flat-end" #("flat-board" "The bowl remains level on the flat board.")
     "fold-end" #("folded-card" "The bowl remains tilted on the folded card.")}
    #(
      (Beat "notice-bowl" "notice-bowl" pio.id
        "Pio turns the bowl in his hands. Its gray clay catches the soft light, and its round edge makes a quiet sound against his sleeve. ‘That wasn't a crack,’ he says, with a quick smile. ‘I heard it when I lifted the bowl, too.’ Aki leans closer. Hana smooths the mat on the paving and waits for a chance to use it."
        "Pio showed everyone the bowl and its quiet clack."
        :pattern "notice the bowl with ?thing")

      (Beat "predict-still" "predict-still" aki.id
        "Aki studies the oval bowl from the side. ‘I think it'll stay still,’ they say. You agree to try that as a prediction: set the bowl down, then give its edge one small nudge. Hana raises an eyebrow. ‘Even after that clack?’ Aki grins. ‘A sound isn't a wobble. Let's see which one we get.’"
        "Aki predicted that the bowl would stay still when pushed."
        :after #("notice-bowl")
        :pattern "guess the bowl will stay with ?thing")

      (Beat "set-bowl" "set-bowl" pio.id
        "Pio lowers the bowl onto the mat, keeping one hand at its edge until it rests. The mat lies on the paving beside the board. ‘There,’ he says. ‘Now we can all see it.’ Aki crouches to bring their eyes level with the gray rim. Hana holds her breath for a moment, then laughs at herself for doing it."
        "Pio set the bowl on the mat."
        :after #("predict-still")
        :reveal #(#(bowl.id mat))
        :pattern "set the bowl with ?thing")

      (Beat "first-test" "first-test" aki.id
        "Aki gives the rim a little push. The bowl tips and makes a clack; as it settles, a thin scrap slips out from under it onto the mat. ‘Oh!’ Aki says. ‘I thought the mat was clear.’ They had missed the paper. Hana points before it can be lost against the pale mat. Pio keeps his hands back so you can see."
        "Aki's push tipped the bowl and exposed a scrap."
        :after #("predict-still" "set-bowl")
        :reveal #(#(scrap mat))
        :pattern "test the bowl with ?thing")

      (Beat "trace-scrap" "trace-scrap" scrap
        "You follow the scrap's edge with a fingertip. One end has a sharp little fold; the rest lies almost flat. It is thin, but the folded end is thick enough to lift a small part of the bowl. ‘I missed that,’ Aki says softly. Hana bends down too. The scrap is still on the mat, where all three can see its fold."
        "You noticed the raised fold on the scrap."
        :after #("first-test")
        :pattern "trace the fold on ?thing")

      (Beat "clear-scrap" "clear-scrap" pio.id
        "A breeze moves the paper. Pio catches it between finger and thumb before it can slide away, then folds his hand around it. ‘It may have come out with the bowl,’ he says. ‘I didn't see it either.’ The mat is clear beside the bowl now. Hana points at the board and then at the card on the tray."
        "Pio picked up the scrap and holds it."
        :after #("first-test")
        :reveal #(#(scrap pio.id))
        :pattern "save the scrap with ?thing")

      (Beat "choose-flat" "choose-flat" aki.id
        "Aki points to the smooth board. ‘First I'd like to try it with nothing under the edge,’ they say. ‘If it still tips, the paper may not have made the difference.’ Hana agrees to watch the rim from the other side. The bowl is still on the mat; Pio waits for you to ask before moving it."
        "Aki chose a test on the flat board."
        :after #("clear-scrap")
        :group "tilt-choice"
        :pattern "choose the flat test with ?thing")

      (Beat "flat-move" "flat-move" pio.id
        "Pio lifts the bowl from the mat and sets it in the middle of the bare board. The clay makes a softer sound against the wood. Hana crouches at one end while Aki takes the other. ‘No paper under it this time,’ Pio says. You can see a narrow line of daylight at the board's edge, but not beneath the bowl."
        "Pio moved the bowl onto the bare board."
        :after #("choose-flat")
        :reveal #(#(bowl.id board))
        :pattern "place the bowl on the board with ?thing")

      (Beat "flat-press" "flat-press" aki.id
        "Aki presses the same part of the rim. The bowl stays level, and there is no clack. They lift their finger and try one more gentle press. Still nothing. ‘Well, that isn't what happened on the mat,’ they say. Hana puts her cheek near the board and watches the opposite edge, ready to say if it rises."
        "The bowl stayed level when Aki pressed it on the board."
        :after #("flat-move")
        :pattern "press the flat bowl with ?thing")

      (Beat "flat-compare" "flat-compare" hana.id
        "‘I couldn't see the far edge rise,’ Hana says. She points from the level rim to the mat, where she remembers the bowl tipping. ‘The scrap is one difference. We haven't tried the folded card in this test, though.’ Aki nods. ‘I was wrong about the first push. I want to remember both things we saw.’"
        "Hana compared the first tip with the level bowl."
        :after #("flat-press")
        :pattern "compare the level edge with ?thing")

      (Beat "flat-end" "flat-end" pio.id
        "Pio smiles at the level bowl. ‘I'll leave it there while I wipe the mat,’ he says. Aki rests their chin on a knee, still looking along the rim. Hana offers the cloth, and Pio takes it in his free hand. The bowl remains in the middle of the bare board, where its edge no longer makes a clack when touched."
        "The bowl remains on the bare board."
        :after #("flat-compare")
        :pattern "finish the flat test with ?thing")

      (Beat "choose-fold" "choose-fold" hana.id
        "Hana lifts a finger toward the folded card on the tray. ‘I'd try a fold under one edge,’ she says. ‘If it tips again, we'll have something to compare with the scrap.’ Aki likes the idea but asks to do the pressing. Pio agrees to move the bowl when the card is ready. Nothing has moved yet."
        "Hana chose a test with the folded card."
        :after #("clear-scrap")
        :group "tilt-choice"
        :pattern "choose the folded test with ?thing")

      (Beat "fold-place" "fold-place" card
        "You slide the folded card from the tray onto the board. Its crease stands up a little, with a flat end on either side. Hana points to one end. ‘The bowl can rest on that part, with the fold just under its edge.’ Aki puts a hand near the board, then pulls it back to give Pio room."
        "You moved the folded card onto the board."
        :after #("choose-fold")
        :reveal #(#(card board))
        :pattern "slide ?thing onto the board")

      (Beat "fold-bowl" "fold-bowl" pio.id
        "Pio lifts the bowl from the mat and lowers one edge onto the folded card. The other edge rests against the board. The gray rim now slopes a little. ‘It doesn't need a big fold,’ he says. Hana peers at the space below the raised edge, and Aki reaches toward the rim, waiting until Pio has let go."
        "Pio set the bowl with one edge on the folded card."
        :after #("fold-place")
        :reveal #(#(bowl.id card))
        :pattern "rest the bowl on the fold with ?thing")

      (Beat "fold-press" "fold-press" aki.id
        "Aki presses the raised side of the rim. The bowl tips against the board with a small clack, then settles back on the fold. ‘There it is again!’ they say. Hana laughs and presses the other side, making the sound once more. Pio watches the card rather than the rim; its crease stays in place beneath the edge."
        "The bowl tipped and made a clack on the folded card."
        :after #("fold-bowl")
        :pattern "press the tilted bowl with ?thing")

      (Beat "fold-end" "fold-end" hana.id
        "Hana holds her finger beside the raised rim without touching it. ‘That fold makes a difference here,’ she says. Aki looks from the card to Pio's closed hand. ‘And the scrap had a fold too.’ Pio nods, pleased at the second clack. The bowl stays tilted on the card while the three of you look along its edge."
        "The bowl remains tilted on the folded card."
        :after #("fold-press")
        :pattern "finish the folded test with ?thing")

      (Beat "clay-detail" "clay-detail" pio.id
        "Pio taps his own palm to show how gently he carried the bowl. ‘It's clay, and it's light enough for one hand,’ he says. ‘I brought it out to wipe it, not to leave it in the street.’ He glances toward home. ‘Tofu uses it for hay. I'll take it back when we've finished looking at it.’"
        "Pio explained why he brought Tofu's clay bowl outside."
        :after #("notice-bowl")
        :pattern "ask ?thing about the clay")

      (Beat "mistake-detail" "mistake-detail" aki.id
        "Aki rubs a thumb over their sleeve. ‘I looked at the mat before the bowl went down, but I didn't see that scrap. Then I thought the bowl would stay still.’ They smile at Hana. ‘I don't mind being wrong. I mind saying I saw an empty mat when I only thought I did.’ Hana gives them a quick nod."
        "Aki described missing the scrap before the first test."
        :after #("first-test")
        :pattern "ask ?thing about the missed scrap")

      (Beat "scrap-detail" "scrap-detail" hana.id
        "Hana holds up a finger and bends its tip. ‘The scrap wasn't thick all the way along. I saw that little fold when it slipped out.’ She straightens her finger again. ‘I'd like to know what a fold can do under the rim. I don't know where that scrap came from, and I didn't see it before the push.’"
        "Hana described the fold she saw on the scrap."
        :after #("clear-scrap")
        :pattern "ask ?thing about the paper fold")

      (Beat "tofu-detail" "tofu-detail" pio.id
        "‘Tofu is at home,’ Pio says. ‘The bowl goes on its feeding mat there. I brought the bowl out; I didn't bring Tofu along for our little test.’ He looks toward the house with a quick smile. ‘It likes hay, and I'd rather have the bowl ready when I take it back than make it wait here with us.’"
        "Pio explained that Tofu is at home and uses the bowl for hay."
        :after #("notice-bowl")
        :pattern "ask ?thing about tofu")

      (Beat "test-detail" "test-detail" hana.id
        "Hana points to the board and then makes a fold in the air with her fingers. ‘A bare board asks whether the bowl tips without paper under its edge. A folded card asks what happens when we lift that edge a little.’ She looks at Aki. ‘Either way, watch the rim, not just the hand doing the pressing.’"
        "Hana explained what the two tests can show."
        :after #("clear-scrap")
        :pattern "ask ?thing about the two tests")
      )
    :rooms [road.id "clock-lane" home.id]
    :closed [home.id]
    :cast {pio.id road.id aki.id road.id hana.id road.id}
    :props {bowl.id pio.id
            mat road.id
            tray road.id
            board road.id
            scrap None
            card tray}
    :local {mat (Entity "feature" "the testing mat" #("mat")
                   "A pale mat spread on the paving.")
            tray (Entity "feature" "the small tray" #("tray")
                    "A small tray beside the mat.")
            board (Entity "feature" "the flat board" #("board")
                     "A smooth wooden board with a broad, flat top.")
            scrap (Entity "feature" "the paper scrap" #("scrap")
                     "A thin paper scrap with a sharp fold at one end.")
            card (Entity "feature" "the folded card" #("card")
                    "A card with a raised crease and a flat end on either side.")}
    :details {bowl.id "Tofu's gray clay hay bowl has a round edge and an oval shape."}
    :aliases {pio.id #("pio") aki.id #("aki") hana.id #("hana")
              bowl.id #("bowl" "hay bowl")}
    :fixtures [bowl.id mat tray board scrap card]
    :open-holders {mat "on" tray "on" board "on" card "on"}
    :answers {"where is the bowl" bowl-place
              "where is the scrap" scrap-place
              "what did aki predict" prediction
              "which test was chosen" choice-state
              "what happened when the bowl was pressed" result-state
              "where is the card" card-place}
    :village v))

(setv common
  #("notice the bowl with pio"
    "what did aki predict?"
    "guess the bowl will stay with aki"
    "what did aki predict?"
    "where is the bowl?"
    "set the bowl with pio"
    "where is the bowl?"
    "where is the scrap?"
    "test the bowl with aki"
    "where is the scrap?"))

(setv walkthroughs
  {"flat-end"
    (+ common
      #("save the scrap with pio"
        "where is the scrap?"
        "which test was chosen?"
        "choose the flat test with aki"
        "which test was chosen?"
        "where is the bowl?"
        "place the bowl on the board with pio"
        "where is the bowl?"
        "what happened when the bowl was pressed?"
        "press the flat bowl with aki"
        "what happened when the bowl was pressed?"
        "compare the level edge with hana"
        "finish the flat test with pio"))
   "fold-end"
    (+ common
      #("save the scrap with pio"
        "where is the scrap?"
        "which test was chosen?"
        "choose the folded test with hana"
        "which test was chosen?"
        "where is the card?"
        "slide card onto the board"
        "where is the card?"
        "where is the bowl?"
        "rest the bowl on the fold with pio"
        "where is the bowl?"
        "what happened when the bowl was pressed?"
        "press the tilted bowl with aki"
        "what happened when the bowl was pressed?"
        "finish the folded test with hana"))})

(setv optional-walkthroughs
  {"fold-end"
    (+ common
      #("trace the fold on scrap"
        "ask aki about the missed scrap"
        "ask pio about the clay"
        "ask pio about tofu"
        "save the scrap with pio"
        "where is the scrap?"
        "ask hana about the paper fold"
        "ask hana about the two tests"
        "go to clock lane"
        "go to long paddock"
        "which test was chosen?"
        "choose the folded test with hana"
        "which test was chosen?"
        "where is the card?"
        "slide card onto the board"
        "where is the card?"
        "where is the bowl?"
        "rest the bowl on the fold with pio"
        "where is the bowl?"
        "what happened when the bowl was pressed?"
        "press the tilted bowl with aki"
        "what happened when the bowl was pressed?"
        "finish the folded test with hana"))})
