"An unexpected turn on Church Spinney."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      tin (v.fact "emmett-reed-pocket-tin")
      emmett (v.fact "emmett-reed")
      tari (v.fact "tari-okoro")
      nell (v.fact "nell-reed")
      home (v.fact "dovecote-31-church-spinney")
      street (v.fact "church-spinney")
      dove "dove-street"
      board "turn-test-near-side"
      far-side "turn-test-far-side"
      lip "turn-test-lip"
      cloth "turn-test-cloth"
      mat "turn-test-mat"
      paper "turn-test-paper"
      wedge "turn-test-wedge"
      strip "turn-test-strip")

(assert (and (= (tin.one "owner") emmett.id)
             (tin.allowed? "shift" emmett.id)))
(assert (and (= (tin.attribute "base") "tin")
             (= (tin.attribute "shape") "oval")
             (= (get tin.fields "portable") True)))
(assert (and (= (get emmett.fields "pronouns") "he")
             (= (get tari.fields "pronouns") "she")
             (= (get nell.fields "pronouns") "she")))
(assert (and (in tari.id (emmett.targets "neighbor"))
             (in nell.id (emmett.targets "neighbor"))))
(assert (and (= (get home.fields "access") "family")
             (= (home.one "street") street.id)
             (= (street.attribute "access") "open")
             (in dove (street.targets "joins"))))

(setv entry-room street.id
      anchor-facts #("emmett-reed-pocket-tin" "emmett-reed" "tari-okoro"
                     "nell-reed" "dovecote-31-church-spinney"
                     "church-spinney" "dove-street"))

(defn tin-place [w]
  (at-item w tin.id))

(defn paper-place [w]
  (if (in "first-slide" w.story)
    (at-item w paper)
    "You haven't seen any paper under the tin."))

(defn prediction [w]
  (if (in "predict-straight" w.story)
    "You predicted that the tin would slide straight down the board. Emmett expected that too."
    "You haven't made a prediction yet. Emmett wants to know which way you think the tin will go."))

(defn result [w]
  (cond
    (in "measure-slide" w.story)
      "With the paper off the board, the tin slid straight in this test. Earlier, with the paper under one side, it turned."
    (in "feel-slide" w.story)
      "With the folded paper on the other side, the tin turned toward the cloth in this test. Earlier it turned toward the lip."
    (in "first-slide" w.story)
      "The tin turned toward the lip. A folded paper was left on the board where the tin had been."
    (in "set-tin" w.story)
      "The tin is in place, but the first slide hasn't happened yet."
    True "The slide hasn't happened yet."))

(defn plan [w]
  (cond
    (in "choose-measure" w.story)
      "You chose Nell's measuring test: move the paper off the board and compare another slide."
    (in "choose-feel" w.story)
      "You chose Tari's touch test: turn the paper so its fold is on the other side and compare another slide."
    (in "offer-tests" w.story)
      "Nell offers a measuring test; Tari offers a touch test. Neither has been chosen yet."
    True "The two tests haven't been offered yet."))

(defn wedge-place [w]
  (at-item w wedge))

(setv story-type
  (connected-story
    "Emmett's Tin Takes a Turn"
    street.id
    "Emmett's small brown tin is in his hand, but the paper arrow on the board points the wrong way. A gust has blown it across the paving, turning it. ‘That was meant to show a straight slide,’ he says. Tari catches the arrow with her boot; Nell holds the board before it can follow. They are on Church Spinney, outside, with a little room to try again."
    "Predict the path of the tin, watch the first slide, and choose a way to test its unexpected turn."
    {"measure-end" #("paper-off" "The paper stays on the mat, and the tin rests at the lip after the straight slide.")
     "feel-end" #("fold-turned" "The turned paper stays on the far side, and the tin rests on the cloth after the other slide.")}
    #(
      (Beat "steady" "steady-board" tari.id
        "You hold the board while Tari slips a small wooden wedge under its low edge. The board stops knocking against the paving. ‘There,’ she says softly. ‘Now I can lift this end without chasing the whole thing.’ Nell sets the arrow beside the board. Emmett holds his tin close and watches the little gap beneath the wood."
        "The visitor and Tari steadied the board with a wedge."
        :reveal #(#(wedge street.id))
        :pattern "steady the board with ?thing")

      (Beat "predict-straight" "predict-straight" emmett.id
        "You point along the arrow and predict that the tin will slide straight down the board. Emmett smiles. ‘That's what I thought. It's an oval, but its bottom feels flat in my hand.’ Nell puts a finger at the end of the arrow. Tari raises one end of the board a little, then lets it rest again."
        "The visitor and Emmett predicted a straight slide."
        :after #("steady")
        :pattern "predict a straight slide with ?thing")

      (Beat "set-tin" "set-tin" emmett.id
        "Emmett sets his tin at the high end of the near side, with its long way along the arrow. As he takes his hand away, a small folded paper is caught under one side; the tin covers it, and nobody notices. ‘Ready,’ he says. Nell keeps her finger away from the board, so it won't guide the tin."
        "Emmett placed his tin on the near side, over a hidden folded paper."
        :after #("predict-straight")
        :reveal #(#(tin.id board) #(paper board))
        :pattern "ask ?thing to set the tin")

      (Beat "first-slide" "first-slide" tari.id
        "You help Tari lift the high end. The tin starts along the arrow, then turns toward the near lip with a soft scrape. It stops against the lip instead of going straight. ‘Oh!’ Emmett bends to see. A folded paper lies where the tin started, with one edge thicker than the other. Tari lowers the board again."
        "The tin turned toward the lip, leaving a folded paper visible."
        :after #("set-tin")
        :reveal #(#(tin.id lip))
        :pattern "tilt the board with ?thing")

      (Beat "offer-tests" "offer-tests" nell.id
        "Nell studies the paper without moving it. ‘We could measure where it was, take it away, and try the tin again.’ Tari touches the board beside it. ‘Or feel the fold, turn it to the other side, and see which way the tin goes.’ Emmett looks from one to the other. ‘I want to know, not just guess twice.’"
        "Nell and Tari offered different comparison tests."
        :after #("first-slide")
        :pattern "compare the tests with ?thing")

      (Beat "choose-measure" "choose-measure" nell.id
        "You choose Nell's measuring test. She nods toward the narrow paper strip on the mat. ‘We'll mark the start and the end, then take the folded paper away. The arrow can stay where it is.’ Emmett agrees to move his tin when you are ready. For now it remains against the lip, and the folded paper remains on the board."
        "The visitor chose the measuring test; nothing moved."
        :after #("offer-tests")
        :group "test-choice"
        :pattern "choose the measuring test with ?thing")

      (Beat "measure-lift" "measure-lift" emmett.id
        "At your request, Emmett lifts his tin from the lip and sets it on the mat. You can see the whole folded paper now: one narrow side is doubled over. ‘I didn't mean to put that under it,’ he says. ‘I thought the board was clear.’ Nell brings out the measuring strip rather than moving the paper yet."
        "Emmett moved the tin from the lip to the mat."
        :after #("choose-measure")
        :reveal #(#(tin.id mat) #(strip mat))
        :pattern "ask ?thing to lift the tin")

      (Beat "measure-fold" "measure-fold" nell.id
        "You lay the strip beside the folded paper and mark where its thick edge sits across the arrow. Nell helps you line up the strip with the board, not with the crooked fold. ‘We need the same start for the next slide,’ she says. Emmett points to the high end; you add a second small mark there."
        "The visitor and Nell marked the fold and the starting place."
        :after #("measure-lift")
        :pattern "mark the fold with ?thing")

      (Beat "measure-clear" "measure-clear" nell.id
        "You slide the folded paper onto the mat beside the marked strip. Emmett returns his tin to the marked start on the near side, with its long way along the arrow as before. Nell checks the two marks. ‘Same start, no paper underneath,’ she says. Tari has her hands ready at the high end of the board."
        "The paper moved to the mat and Emmett reset the tin on the board."
        :after #("measure-fold")
        :reveal #(#(paper mat) #(tin.id board))
        :pattern "clear the fold with ?thing")

      (Beat "measure-slide" "measure-slide" tari.id
        "You lift the board with Tari again. This time the tin slides along the arrow and reaches the lip without turning aside. Nell holds up the marked strip. ‘That's different from the first slide,’ she says. Emmett looks at the paper on the mat. ‘I was wrong about the first one being a clear board.’"
        "Without the paper under it, the tin slid straight to the lip."
        :after #("measure-clear")
        :reveal #(#(tin.id lip))
        :pattern "repeat the clear slide with ?thing")

      (Beat "measure-end" "finish-measuring" emmett.id
        "Emmett leaves his tin at the lip while he looks at Nell's marks. ‘I like having the two starts to compare,’ he says. You set the strip beside the folded paper on the mat. Nell points out that two slides don't tell them everything, but the paper is a good reason to try another day. Tari lets the board rest."
        "The measuring test ended with the tin at the lip and paper on the mat."
        :after #("measure-slide")
        :pattern "finish the measured test with ?thing")

      (Beat "choose-feel" "choose-feel" tari.id
        "You choose Tari's touch test. She points to the fold. ‘Let's find the thick edge, then put it on the other side of the tin. If that edge matters, perhaps the turn will change too.’ Emmett agrees to reset his tin after you turn the paper. It is still at the lip; the paper is still on the near side."
        "The visitor chose the touch test; nothing moved."
        :after #("offer-tests")
        :group "test-choice"
        :pattern "choose the touch test with ?thing")

      (Beat "feel-fold" "feel-fold" tari.id
        "You run a finger from the thin edge of the paper toward the fold. The doubled edge makes a small step under your fingertip. Tari tries it too, then smiles. ‘I can feel that without looking. The tin had one side higher than the other.’ Nell watches the arrow. Emmett keeps his hands off the board while you feel."
        "The visitor and Tari felt the paper's doubled edge."
        :after #("choose-feel")
        :pattern "feel the fold with ?thing")

      (Beat "turn-fold" "turn-fold" tari.id
        "You turn the paper and place it on the far side of the board, with the thick edge opposite the way it faced before. Emmett lifts his tin from the lip and sets it over the paper at the same height as the first start. The fold is hidden again. Tari points to the cloth at the far edge to catch the tin."
        "The paper moved to the far side and Emmett reset the tin over it."
        :after #("feel-fold")
        :reveal #(#(paper far-side) #(tin.id far-side))
        :pattern "turn the fold with ?thing")

      (Beat "feel-slide" "feel-slide" tari.id
        "You lift the high end with Tari. The tin starts down, turns the other way, and slides onto the cloth at the far edge. The folded paper stays behind on the far side of the board. ‘It changed sides!’ Emmett says. Tari lowers the board and runs her finger along the exposed fold once more."
        "With the fold turned, the tin moved toward the cloth."
        :after #("turn-fold")
        :reveal #(#(tin.id cloth))
        :pattern "repeat the turned slide with ?thing")

      (Beat "feel-end" "finish-touching" emmett.id
        "Emmett looks from his tin on the cloth to the paper on the far side. ‘I thought a flat bottom meant a straight slide,’ he says. ‘I didn't think about what was under it.’ Tari lets him feel the doubled edge. Nell asks to try the fold herself, and Emmett grins as she closes her eyes to find it."
        "The touch test ended with the tin on the cloth and the paper on the far side."
        :after #("feel-slide")
        :pattern "finish the touch test with ?thing")

      (Beat "tin-detail" "ask-tin-detail" emmett.id
        "Emmett turns his hand as if holding the little tin. ‘It's mine. I keep things in it, and I brought it out for this.’ He describes the plain brown face and the rounded edge. ‘It fits my hand well. I thought that would make it easy to tell which way it would slide. I didn't know about the paper.’"
        "Emmett described his own small tin."
        :after #("steady")
        :pattern "ask ?thing about his tin")

      (Beat "board-detail" "ask-board-detail" tari.id
        "Tari points to the two sides of the board. ‘We can lift the high end and let it rest again. The lip is on this side, and the cloth is on the other.’ She speaks quietly, but her hands make the directions clear. ‘A turn toward either edge should be easier to see than a very small turn in the middle.’"
        "Tari explained how the two sides make a turn visible."
        :after #("steady")
        :pattern "ask ?thing about the board")

      (Beat "measure-detail" "ask-measure-detail" nell.id
        "Nell holds her hands a little way apart. ‘I like a mark I can come back to. If the start changes, a different end might not mean what we think it means.’ She smiles at Emmett. ‘That doesn't mean my eyes are better than Tari's fingers. It just gives us another way to compare what happens.’"
        "Nell explained why she likes a marked starting place."
        :after #("steady")
        :pattern "ask ?thing about marks")

      (Beat "prediction-detail" "ask-prediction-detail" emmett.id
        "‘We both said straight,’ Emmett remembers. ‘I felt the bottom of the tin and thought the board was clear. I didn't check underneath when I set it down.’ He rubs a thumb over his other palm. ‘It's easy to be certain while the tin is still in your hand. I wanted to see what happened when it moved.’"
        "Emmett recalled the prediction and what he assumed."
        :after #("first-slide")
        :pattern "ask ?thing what he expected")

      (Beat "witness-detail" "ask-witness-detail" tari.id
        "‘I saw the tin turn toward the near lip on the first slide,’ Tari says. ‘When it moved, there was a folded paper at the start. I hadn't seen it go underneath.’ She makes a small step with two fingers. ‘One side was doubled. Feeling that edge gave me the idea of turning the fold around.’"
        "Tari recalled the first slide and the paper she found afterward."
        :after #("first-slide")
        :pattern "ask ?thing what she saw")
    )
    :rooms [street.id dove home.id]
    :closed [home.id]
    :cast {emmett.id street.id tari.id street.id nell.id street.id}
    :props {tin.id emmett.id
            board street.id far-side street.id lip street.id
            cloth street.id mat street.id paper None wedge None strip None}
    :local {
      board (Entity "feature" "the near side of the board" #("near side" "board")
        "The near side of a small board. An arrow points down its length.")
      far-side (Entity "feature" "the far side of the board" #("far side")
        "The far side of the same board, beside the cloth.")
      lip (Entity "feature" "the near lip" #("lip")
        "A low lip at the near edge of the board.")
      cloth (Entity "feature" "the cloth" #("cloth")
        "A soft cloth at the far edge of the board.")
      mat (Entity "feature" "the mat" #("mat")
        "A small mat on the paving beside the board.")
      paper (Entity "feature" "the folded paper" #("paper" "fold")
        "A small paper with one edge doubled over.")
      wedge (Entity "feature" "the wooden wedge" #("wedge")
        "A small wooden wedge under the low edge of the board.")
      strip (Entity "feature" "the measuring strip" #("strip")
        "A narrow strip of paper for marking places on the board.")}
    :fixtures [tin.id board far-side lip cloth mat paper wedge strip]
    :open-holders {board "on" far-side "on" lip "on" cloth "on" mat "on"}
    :holder-covers {board tin.id far-side tin.id}
    :aliases {emmett.id #("emmett") tari.id #("tari") nell.id #("nell")
              tin.id #("tin" "pocket tin")}
    :answers {
      "where is the tin" tin-place
      "where is the paper" paper-place
      "what did we predict" prediction
      "what did the test show" result
      "what is the plan" plan
      "where is the wedge" wedge-place}
    :village v))

(setv common
  #("steady the board with tari"
    "where is the wedge"
    "what did we predict"
    "predict a straight slide with emmett"
    "what did we predict"
    "where is the tin"
    "ask emmett to set the tin"
    "where is the tin"
    "where is the paper"
    "tilt the board with tari"
    "where is the tin"
    "where is the paper"
    "what did the test show"
    "compare the tests with nell"
    "what is the plan"))

(setv measured
  #("choose the measuring test with nell"
    "what is the plan"
    "ask emmett to lift the tin"
    "where is the tin"
    "mark the fold with nell"
    "clear the fold with nell"
    "where is the paper"
    "where is the tin"
    "repeat the clear slide with tari"
    "what did the test show"
    "where is the tin"
    "finish the measured test with emmett"))

(setv touched
  #("choose the touch test with tari"
    "what is the plan"
    "feel the fold with tari"
    "turn the fold with tari"
    "where is the paper"
    "where is the tin"
    "repeat the turned slide with tari"
    "what did the test show"
    "where is the paper"
    "where is the tin"
    "finish the touch test with emmett"))

(setv walkthroughs
  {"measure-end" (+ common measured)
   "feel-end" (+ common touched)})

(setv optional-walkthroughs
  {"measure-end"
    (+ #("steady the board with tari"
         "ask emmett about his tin"
         "ask tari about the board"
         "ask nell about marks"
         "go to dove street"
         "go to church spinney"
         "predict a straight slide with emmett"
         "ask emmett to set the tin"
         "tilt the board with tari"
         "ask emmett what he expected"
         "ask tari what she saw"
         "compare the tests with nell")
       measured)
   "feel-end"
    #("steady the board with tari"
      "ask tari about the board"
      "predict a straight slide with emmett"
      "ask emmett to set the tin"
      "tilt the board with tari"
      "ask tari what she saw"
      "compare the tests with nell"
      "choose the touch test with tari"
      "feel the fold with tari"
      "turn the fold with tari"
      "repeat the turned slide with tari"
      "ask emmett what he expected"
      "ask nell about marks"
      "ask emmett about his tin"
      "finish the touch test with emmett")})
