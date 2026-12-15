"Jo's Arrow and Nell's Satchel"

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      satchel (v.fact "nell-reed-satchel")
      nell (v.fact "nell-reed")
      jo (v.fact "jo-reed")
      home (v.fact "dovecote-21-dove-street")
      hall (v.fact "dove-parish-hall")
      road (v.fact "dove-street"))

(assert (= (satchel.one "owner") nell.id))
(assert (and (= (satchel.attribute "base") "cloth")
             (satchel.allowed? "shift" nell.id)
             (satchel.allowed? "take" nell.id)))
(assert (and (= (get nell.fields "pronouns") "she")
             (= (get jo.fields "pronouns") "they")))
(assert (and (= (road.attribute "access") "open")
             (= (get home.fields "access") "family")
             (= (home.one "street") road.id)))
(assert (and (in nell.id (hall.targets "stewards"))
             (in hall.id (road.targets "buildings"))))

(setv entry-room road.id
      anchor-facts #("nell-reed-satchel" "nell-reed" "jo-reed"
                     "dovecote-21-dove-street" "dove-parish-hall" "dove-street")
      board "arrow-test-board"
      mat "arrow-test-mat"
      tray "arrow-test-tray"
      arrow "arrow-test-paper-arrow"
      sheet "arrow-test-smooth-sheet")

(defn satchel-place [w] (at-item w satchel.id))
(defn arrow-place [w] (at-item w arrow))
(defn sheet-place [w] (at-item w sheet))

(defn prediction [w]
  (if (in "predict" w.story)
    "Jo guessed that the satchel would slide before the paper arrow. You made the same prediction. The guess came before the board was tilted."
    "Jo hasn't made a prediction about the board yet."))

(defn first-result [w]
  (if (in "first-tilt" w.story)
    "On the first tilt, the paper arrow slid onto the mat. The satchel stayed on the board. That was one try, not a promise about another."
    "The board hasn't had its first tilt yet."))

(defn test-result [w]
  (cond
    (in "stand-test" w.story)
      "On the standing test, the satchel tipped off the board onto the mat. The first try had left it lying on the board."
    (in "sheet-test" w.story)
      "On the sheet test, the sheet slid off the board with the satchel on it. The first try had left the satchel on the board without the sheet."
    (in "stand-choice" w.story)
      "You chose to try the satchel standing up. The standing test hasn't happened yet."
    (in "sheet-choice" w.story)
      "You chose to try the smooth sheet under the satchel. The sheet test hasn't happened yet."
    (in "first-tilt" w.story)
      "The first tilt is over. You haven't tested either change yet."
    True "No tilt test has happened yet."))

(setv story-type
  (connected-story
    "Jo's Arrow and Nell's Satchel"
    road.id
    "A green paper arrow jumps from Nell's satchel, points at her nose and falls back against the flap. Jo can't keep a straight face. Nell stops outside Dove Parish Hall with the satchel in her hand, and the two of them stare at its moving edge. A low board, a mat and a tray stand nearby; Jo brought them out for a small test."
    "Find out what moved, make a prediction, and choose one way to test the surprising result."
    {"sheet-end" #("sheet-on-mat" "Nell leaves her satchel on the sheet for a moment, with the sheet on the mat.")
     "stand-end" #("satchel-in-hand" "Nell has her satchel in her hand again.")}
    #(
      (Beat "surprise" "notice-surprise" jo.id
        "Jo goes red. ‘I folded an arrow and slipped it into the flap. I thought it would point at Nell when she opened the satchel.’ Nell's quick smile helps them feel more sure of themselves. You draw the arrow out and set it on the board. It is only a folded piece of paper, but one end still jumps up. ‘I didn't think it would jump quite so soon,’ Jo says."
        "Jo admitted the joke; the paper arrow is on the board."
        :reveal #(#(arrow board))
        :pattern "notice the surprise with ?thing")

      (Beat "predict" "predict-slide" jo.id
        "Jo looks from the paper to Nell's green cloth satchel. ‘The bag's heavier. If we tip the board, it'll slide first. The paper might stay where it is.’ You predict that the satchel will slide first too. Nell raises one side of her forehead but doesn't give an answer. Jo puts a finger beside the arrow, then takes it away so nothing holds the paper in place."
        "You and Jo predicted that the satchel would slide first."
        :after #("surprise")
        :pattern "predict the satchel will slide with ?thing")

      (Beat "set-bag" "set-satchel" nell.id
        "Nell lays her satchel flat on the board, a little way from the arrow. She keeps its flap closed. ‘This is the bag I use to carry things,’ she says. ‘I'll move it myself when we need to.’ The green cloth has a round edge and a plain face. Jo bends down until their eyes are level with the board, ready to see which thing moves."
        "Nell placed her satchel flat on the board."
        :after #("predict")
        :reveal #(#(satchel.id board))
        :pattern "set the satchel with ?thing")

      (Beat "first-tilt" "tilt-first" jo.id
        "You lift one end of the board while Jo watches the two things on it. The paper arrow slides down and comes to rest on the mat with a little rustle. Nell's satchel stays on the board. ‘Oh!’ says Jo. ‘I was sure it would be the other way round.’ You lower the board again. The arrow remains on the mat, and the satchel remains on the board."
        "The paper arrow slid onto the mat; the satchel stayed on the board."
        :after #("set-bag")
        :reveal #(#(arrow mat))
        :pattern "tilt the board with ?thing")

      (Beat "compare" "compare-movements" nell.id
        "Nell points to where the arrow stopped, then to her satchel. ‘We saw the paper move. We didn't see the bag move on that tilt.’ Jo presses their lips together. ‘So heavier doesn't always mean first.’ Nell nods. She doesn't claim to know exactly why the two behaved differently. The board is flat again, and there is room to make one change and try it."
        "Nell and Jo compared what moved on the first tilt."
        :after #("first-tilt")
        :pattern "compare the movements with ?thing")

      (Beat "options" "weigh-tests" jo.id
        "Jo points to a smooth sheet on the tray. ‘We could put that under the satchel and tip the board again.’ Nell has another idea: stand the satchel on its round edge before the next tilt. ‘I'd like to see whether it stays up,’ she says. Jo wants to see the sheet move. Both look at you. Neither has changed the satchel or the sheet yet."
        "Jo offered a sheet test; Nell offered a standing test."
        :after #("compare")
        :pattern "weigh the tests with ?thing")

      (Beat "sheet-choice" "choose-sheet" jo.id
        "‘The smooth sheet, please,’ you say. Jo grins and points to the tray, but leaves the sheet where it is. Nell rests her hand beside the satchel. ‘I'll lift my bag while you get the sheet underneath,’ she says. Jo wants to know whether the sheet will stay on the board with the bag on top. You can try that without also standing the bag up."
        "You chose the sheet test; nothing moved yet."
        :after #("options") :group "test-choice"
        :pattern "choose the smooth sheet with ?thing")

      (Beat "spread-sheet" "spread-sheet" nell.id
        "Nell lifts her satchel just clear of the board. You take the smooth sheet from the tray and spread it flat where the bag was. Nell lowers the satchel onto the middle of the sheet, still lying flat. The pale edge of the sheet shows all the way around the green cloth. Jo leans close. ‘Now the board will be touching the sheet, not the bottom of the bag.’"
        "You placed the sheet on the board; Nell set her satchel on it."
        :after #("sheet-choice")
        :reveal #(#(sheet board) #(satchel.id sheet))
        :pattern "spread the sheet with ?thing")

      (Beat "sheet-test" "tilt-sheet" jo.id
        "You raise the same end of the board while Jo watches. The sheet begins to slide, carrying Nell's satchel with it. It slips down onto the mat with a soft scrape, and the satchel comes to rest on the sheet. Nell catches her breath, then laughs. ‘That wasn't what happened without the sheet.’ You lower the board. This time both the sheet and the bag have left it."
        "The sheet slid onto the mat with the satchel on it."
        :after #("spread-sheet")
        :reveal #(#(sheet mat) #(satchel.id sheet))
        :pattern "tilt for the sheet with ?thing")

      (Beat "sheet-evidence" "study-sheet" nell.id
        "Nell crouches beside the mat without picking anything up. The sheet sticks out from under the satchel, and its pale edge shows where it came to rest. ‘We changed what was under my bag,’ she says. Jo runs a finger along the empty board. ‘And the sheet moved with the bag on it. I didn't expect that much to move together.’ Nell asks you to leave both where they are for a moment."
        "Nell and Jo saw the satchel resting on the moved sheet."
        :after #("sheet-test")
        :pattern "study the sheet result with ?thing")

      (Beat "sheet-end" "finish-sheet" jo.id
        "Jo bends to look along the mat. ‘First my arrow went, and the bag stayed. Then the sheet went with the bag.’ Nell smiles at the empty board. ‘I can pick up my satchel when I've had another look.’ For now the bag stays on the sheet and the sheet stays on the mat. Jo offers to carry the board when they are ready to leave."
        "Nell left her satchel on the sheet on the mat."
        :after #("sheet-evidence")
        :pattern "finish the sheet test with ?thing")

      (Beat "stand-choice" "choose-standing" nell.id
        "‘Let's try it standing,’ you say. Nell looks at the round edge of her satchel. ‘It may need a little care to balance, but I can set it up.’ Jo steps to the end of the board, eager to watch. The satchel is still lying flat; Nell hasn't stood it up yet. The smooth sheet remains on the tray, ready for another day."
        "You chose the standing test; nothing moved yet."
        :after #("options") :group "test-choice"
        :pattern "choose the standing test with ?thing")

      (Beat "stand-bag" "stand-satchel" nell.id
        "Nell lifts her satchel and sets it on its round edge on the flat board. She takes her hand away slowly. The bag wobbles, then stays up. Jo puts both hands behind their back. ‘I thought it would fall before we even tipped the board.’ You both watch its plain green side while Nell keeps her hand close, without holding the bag in place."
        "Nell stood her satchel on its round edge on the board."
        :after #("stand-choice")
        :pattern "stand the satchel with ?thing")

      (Beat "stand-test" "tilt-standing" jo.id
        "You lift the same end of the board. The standing satchel wobbles, tips onto its side and falls onto the mat. Nell reaches toward it, but it is already down. Jo lets out a breath. ‘It didn't slide along like the arrow. It fell over.’ You lower the board. The bag lies on the mat now, while the smooth sheet is still on the tray."
        "The standing satchel tipped off the board onto the mat."
        :after #("stand-bag")
        :reveal #(#(satchel.id mat))
        :pattern "tilt for the standing bag with ?thing")

      (Beat "recover-bag" "recover-satchel" nell.id
        "Nell picks her satchel up from the mat and holds it by its firm grip. She checks the flap, then pats the bag gently. ‘I wanted to see if it would stay standing. Now I know what happened on this board today.’ Jo looks at the round edge. ‘It stayed up on the flat board longer than I thought it would,’ they say."
        "Nell picked her satchel up from the mat."
        :after #("stand-test")
        :reveal #(#(satchel.id nell.id))
        :pattern "recover the satchel with ?thing")

      (Beat "stand-end" "finish-standing" jo.id
        "Jo holds the board level and tries to balance the tip of one finger on its edge. ‘That fell too,’ they say, pulling their hand away before Nell can answer. Nell laughs and keeps her satchel in her hand. The mat is clear of the bag, and the sheet is still on the tray. Jo offers to carry the board when they are ready to leave."
        "Nell holds her satchel after the standing test."
        :after #("recover-bag")
        :pattern "finish the standing test with ?thing")

      (Beat "joke-detail" "hear-joke" jo.id
        "‘I wanted Nell to find an arrow pointing at her,’ Jo says. ‘I didn't want to make her drop the satchel. I folded the paper too tight, and it jumped before she even opened the flap.’ Nell says the surprise was funny once she saw what it was. Jo turns a little red again. ‘Next time I'll tell you before I put anything in your bag.’"
        "Jo explained the joke and their mistake."
        :after #("surprise")
        :pattern "hear the joke from ?thing")

      (Beat "florist-detail" "hear-florist" nell.id
        "Nell rubs a thumb over her sleeve. ‘At the florist I spend a lot of time looking at stems. A small bend can change how one sits beside another.’ She smiles. ‘That doesn't tell me what a satchel will do on a board. It does make me want to look before I decide.’ Jo says Nell can make a test out of almost anything."
        "Nell described how she likes to look closely at things."
        :after #("surprise")
        :pattern "hear about stems from ?thing")

      (Beat "prediction-detail" "hear-guess" jo.id
        "Jo taps their forehead. ‘I saw a heavy bag and a little piece of paper, and I thought the bag had to go first. It felt like a good guess.’ They smile at Nell. ‘You didn't tell me the answer.’ Nell says she wanted to see the tilt too. Jo agrees that a guess made beforehand is more interesting than one made after a thing has happened."
        "Jo explained why they guessed the satchel would slide first."
        :after #("predict")
        :pattern "hear about the guess from ?thing")

      (Beat "cloth-detail" "discuss-cloth" nell.id
        "Nell holds out her sleeve so you can feel the soft cloth there. ‘My satchel has a cloth base too,’ she says. ‘The paper arrow and the bag don't have the same sort of bottom.’ Jo asks if that alone explains the first result. ‘I don't know,’ Nell says. ‘We saw a difference. We can try changing one thing and see what happens next.’"
        "Nell noted the cloth base without claiming it explained the result."
        :after #("compare")
        :pattern "discuss the cloth with ?thing")

      (Beat "fold-arrow" "fold-arrow" jo.id
        "You lift the paper arrow from the mat and fold down its end that jumps up. It gives a small crackle but doesn't jump again. Jo holds out the tray, and you set the arrow on it. ‘I can keep that for another joke,’ they say. Nell gives them a look. Jo adds, ‘A joke that doesn't mean putting it in your satchel without asking.’"
        "You folded the arrow and placed it on the tray."
        :after #("compare")
        :reveal #(#(arrow tray))
        :pattern "fold the arrow with ?thing")
     )
    :rooms [road.id home.id]
    :closed [home.id]
    :cast {nell.id road.id jo.id road.id}
    :props {satchel.id nell.id board road.id mat road.id tray road.id
            arrow nell.id sheet tray}
    :local {
      board (Entity "feature" "the low board" #("board")
        "A low board with an end that can be raised. Jo brought it out for a test.")
      mat (Entity "feature" "the mat" #("mat")
        "A mat beside the low board, spread on the paved street.")
      tray (Entity "feature" "the tray" #("tray")
        "A shallow tray beside the board, with room for paper.")
      arrow (Entity "feature" "the paper arrow" #("arrow")
        "A green paper arrow folded by Jo. One end has a fold that jumps up.")
      sheet (Entity "feature" "the smooth sheet" #("sheet")
        "A pale smooth sheet, large enough for Nell's satchel to lie on.")}
    :fixtures [satchel.id board mat tray arrow sheet]
    :open-holders {board "on" mat "on" tray "on" sheet "on"}
    :aliases {nell.id #("nell") jo.id #("jo") satchel.id #("satchel")}
    :answers {
      "where is the satchel" satchel-place
      "where is the paper arrow" arrow-place
      "where is the sheet" sheet-place
      "what did jo predict" prediction
      "what happened on the first tilt" first-result
      "what happened in the second test" test-result}
    :village v))

(setv common
  #("notice the surprise with jo"
    "predict the satchel will slide with jo"
    "set the satchel with nell"
    "tilt the board with jo"
    "compare the movements with nell"
    "weigh the tests with jo"))

(setv walkthroughs
  {"sheet-end"
    (+ common #("choose the smooth sheet with jo"
                "spread the sheet with nell"
                "tilt for the sheet with jo"
                "study the sheet result with nell"
                "finish the sheet test with jo"))
   "stand-end"
    (+ common #("choose the standing test with nell"
                "stand the satchel with nell"
                "tilt for the standing bag with jo"
                "recover the satchel with nell"
                "finish the standing test with jo"))})

(setv optional-walkthroughs
  {"sheet-end"
    (+ common #("hear the joke from jo"
                "hear about stems from nell"
                "hear about the guess from jo"
                "discuss the cloth with nell"
                "fold the arrow with jo"
                "choose the smooth sheet with jo"
                "spread the sheet with nell"
                "tilt for the sheet with jo"
                "study the sheet result with nell"
                "finish the sheet test with jo"))})
