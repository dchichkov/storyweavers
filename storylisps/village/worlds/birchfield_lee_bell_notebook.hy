"Two Short Ends on Birch Walk."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      book (v.fact "lee-bell-notebook")
      lee (v.fact "lee-bell")
      oona (v.fact "oona-bell")
      home (v.fact "birchfield-21-birch-walk")
      street (v.fact "birch-walk")
      board "short-ends-board"
      mat "short-ends-mat"
      blue "short-ends-blue-strip"
      yellow "short-ends-yellow-strip")

(assert (= (book.one "owner") lee.id))
(assert (and (= (book.attribute "base") "paper")
             (book.allowed? "shift" lee.id)))
(assert (and (= (get lee.fields "pronouns") "they")
             (= (get oona.fields "pronouns") "she")
             (in oona.id (lee.targets "sibling"))))
(assert (and (= (get home.fields "access") "family")
             (= (home.one "street") street.id)))
(assert (= (street.attribute "access") "open"))

(setv entry-room street.id
      anchor-facts #("lee-bell-notebook" "lee-bell" "oona-bell"
                     "birchfield-21-birch-walk" "birch-walk"))

(defn notebook-place [w]
  (at-item w book.id))

(defn blue-place [w]
  (at-item w blue))

(defn yellow-place [w]
  (at-item w yellow))

(defn blue-shape [w]
  (cond
    (in "open-blue" w.story)
      "The blue strip is flat again on the board."
    (in "fold-blue" w.story)
      "The blue strip is folded on the mat."
    True
      "The blue strip has an arch in it on the board."))

(defn yellow-shape [w]
  (if (in "fold-yellow" w.story)
    "The yellow strip is folded on the mat."
    "The yellow strip is flat on the board."))

(defn prediction [w]
  (cond
    (in "record-prediction" w.story)
      "Lee wrote your prediction: the blue strip will still be shorter when it is flat."
    (in "predict-short" w.story)
      "You predicted that the blue strip will still be shorter when it is flat. Lee has not written it down yet."
    True
      "You have not made a prediction yet."))

(defn test-choice [w]
  (cond
    (in "flat-end" w.story)
      "You tested the strips flat. Their ends matched when Lee lined them up."
    (in "match-flat" w.story)
      "Lee lined the flat strips up; their ends matched."
    (in "open-blue" w.story)
      "You opened the blue strip. Lee has not lined up the flat strips yet."
    (in "choose-open" w.story)
      "You chose to open the blue strip. It is still folded on the mat."
    (in "fold-end" w.story)
      "You tested the strips folded alike. Their folded ends matched; Lee has not tested them flat."
    (in "match-folds" w.story)
      "The two folded strips matched at the ends. That alone did not test their flat lengths."
    (in "fold-yellow" w.story)
      "Oona folded the yellow strip onto the mat. The folded strips have not been lined up yet."
    (in "choose-fold" w.story)
      "You chose to fold the yellow strip. It is still flat on the board."
    True
      "You have not chosen a test yet."))

(defn mistake [w]
  (cond
    (in "flat-end" w.story)
      "Oona thought the fold had made paper disappear. The flat test showed matching lengths, and Lee changed the note."
    (in "fold-end" w.story)
      "Oona thought the fold had made paper disappear. Matching folds did not settle the flat lengths, so Lee left that question open."
    (in "lost-paper" w.story)
      "Oona thought the fold had made paper disappear. Lee wrote that as a question, not as an answer."
    True
      "Oona has not yet said that the fold made paper disappear."))

(setv story-type
  (connected-story
    "Two Short Ends on Birch Walk"
    street.id
    "A blue paper strip jumps up into an arch beside a flat yellow one. Oona lets out a small ‘Oh!’ Lee catches the edge of a board before the two strips slide off. They are outside on Birch Walk, with a folding mat beside the board. Oona wants the strips to match. Lee wants to know what happened before they write an answer."
    "Make a prediction, then choose a way to test the short-looking strip."
    {"flat-end" #("flat-ends" "The blue strip is flat on the board beside the yellow one.")
     "fold-end" #("folded-ends" "Both folded strips remain on the mat.")}
    #(
      (Beat "try-ends" "try-ends" oona.id
        "You try to line up the far ends while Oona holds the near ends together. The blue arch rocks under your finger, and its far end slides back before you can see where it would reach flat. ‘It won't stay there,’ Oona says. She lets go. The blue strip jumps up again; your first attempt has not settled which strip is longer."
        "The first attempt failed because the blue arch would not stay flat."
        :pattern "try lining up with ?thing")

      (Beat "predict-short" "predict-short" lee.id
        "‘Before we press it flat, what do you think?’ Lee asks. You predict that the blue strip will still be shorter when it is flat. Lee squints at the two ends. ‘I think it might reach as far as the yellow one. I want to remember which of us said what, not change my mind and say I knew it.’"
        "You predicted that the blue strip would remain shorter when flat."
        :after #("try-ends")
        :pattern "predict a short strip with ?thing")

      (Beat "fetch-notebook" "fetch-notebook" lee.id
        "Lee runs home and returns to Birch Walk with their small tan notebook. ‘It was on my desk,’ they say, holding it closed against their coat. Oona reaches toward the blue strip, then waits. Lee finds a pencil in their pocket. ‘Give me a moment. I want the guess on paper before we do anything to the strips.’"
        "Lee brought their notebook from home and holds it."
        :after #("predict-short")
        :reveal #(#(book.id lee.id))
        :pattern "ask ?thing to fetch the notebook")

      (Beat "record-prediction" "record-prediction" lee.id
        "Lee sets the notebook on the board, clear of the strips, and writes your prediction. Under it they write their own: ‘Maybe the same.’ The pencil makes a soft scratch. Oona reads over Lee's shoulder. ‘Can I make the blue one smaller now?’ she asks. Lee smiles. ‘You can fold it. Let's see what smaller means.’"
        "Lee placed the notebook on the board and recorded both predictions."
        :after #("fetch-notebook")
        :reveal #(#(book.id board))
        :pattern "record the guesses with ?thing")

      (Beat "fold-blue" "fold-blue" oona.id
        "You hold the mat steady while Oona lifts the blue strip onto it. She presses the arch down, then folds the paper back and forth in even little turns. When she lets go, it sits like a short set of steps. Beside it, the yellow strip stretches across the board. Oona puts one finger at each end of the folded blue paper and opens her eyes wide."
        "Oona moved the blue strip to the mat and folded it."
        :after #("record-prediction")
        :reveal #(#(blue mat))
        :pattern "fold the blue strip with ?thing")

      (Beat "lost-paper" "lost-paper" oona.id
        "‘Some paper has gone!’ Oona says. She points from the short blue set of steps to the long yellow strip. Lee starts to write ‘paper lost,’ then adds a question mark instead. Oona had meant the space between the ends, but Lee nearly put her guess down as a fact. ‘It looks gone,’ she says, more quietly. ‘I didn't see any bits fall.’"
        "Oona thought the short space between the folded ends meant paper was lost; Lee recorded it as a question."
        :after #("fold-blue")
        :pattern "hear the missing paper from ?thing")

      (Beat "offer-tests" "offer-tests" lee.id
        "Lee taps the question mark with the pencil. ‘We could open the blue one and line the strips up flat. Or we could fold the yellow one the same way and compare the two little sets of steps.’ Oona likes the second idea; she wants another set of steps. Lee leaves the pencil across the notebook. ‘You choose. We haven't moved either strip yet.’"
        "Lee offered a flat test and a folded test."
        :after #("lost-paper")
        :pattern "consider the tests with ?thing")

      (Beat "choose-open" "choose-open" oona.id
        "You choose to open the blue strip and compare both strips flat. Oona's finger rests on the mat, just short of the folds. ‘I'll lose my set of steps,’ she says, then grins. ‘All right. I can make another one later.’ The blue strip remains folded on the mat, and the yellow one remains flat on the board. Nothing has been opened yet."
        "You chose the flat test; the strips have not moved."
        :after #("offer-tests") :group "strip-test"
        :pattern "choose the flat test with ?thing")

      (Beat "open-blue" "open-blue" oona.id
        "You hold one end of the blue strip while Oona gently opens each fold. The paper makes a faint crackle. Together you lay the strip on the board beside the yellow one. Little creases still cross the blue paper, but it no longer stands like a set of steps. Oona draws her hands back. ‘There it is,’ she says. ‘I didn't find any extra bits.’"
        "You and Oona opened the blue strip and placed it on the board."
        :after #("choose-open")
        :reveal #(#(blue board))
        :pattern "open the blue strip with ?thing")

      (Beat "match-flat" "match-flat" lee.id
        "Lee brings the near ends together and smooths the blue creases just enough to lay the strip flat. The far ends meet too. Lee checks the near ends once more, then lifts both hands so you and Oona can see. ‘They match here,’ they say. Oona looks under the board for a moment anyway, then comes back with empty hands."
        "Lee lined up the flat strips; both pairs of ends matched."
        :after #("open-blue")
        :pattern "match the flat ends with ?thing")

      (Beat "flat-end" "flat-end" oona.id
        "Lee crosses out ‘paper lost?’ and writes that the flat ends matched. Your prediction was that the blue strip would stay shorter; it did not. Oona studies the creases, then rests her chin near the board without touching either strip. ‘The paper was hiding in the turns,’ she says. After a quiet moment she adds, ‘It isn't very good at staying lost.’"
        "The flat test showed matching lengths, and Lee changed the note."
        :after #("match-flat")
        :pattern "finish the flat test with ?thing")

      (Beat "choose-fold" "choose-fold" oona.id
        "You choose to fold the yellow strip like the blue one. Oona makes a little step shape in the air with her fingers. ‘Two sets of steps,’ she says. Lee asks her to make the turns as alike as she can, so the ends will be worth comparing. The yellow strip is still flat on the board; Oona has not picked it up yet."
        "You chose the folded test; the yellow strip is still flat."
        :after #("offer-tests") :group "strip-test"
        :pattern "choose the folded test with ?thing")

      (Beat "fold-yellow" "fold-yellow" oona.id
        "Oona lifts the yellow strip from the board and lays it on the mat. You point to each turn in the blue paper as she folds the yellow one back and forth. She adjusts one wide turn to match its neighbour, then sets the two little sets of steps side by side. The board has space where the yellow strip was; both strips are on the mat."
        "Oona moved the yellow strip to the mat and folded it like the blue strip."
        :after #("choose-fold")
        :reveal #(#(yellow mat))
        :pattern "fold the yellow strip with ?thing")

      (Beat "match-folds" "match-folds" lee.id
        "Lee lines up one end of each set of steps. Oona leans close as Lee lets go. The other ends meet too, though one yellow fold stands a little higher. ‘The spaces between the ends match when the folds are alike,’ Lee says. Oona tries to see between the turns. ‘That's a lot of paper for a little road,’ she says."
        "Lee lined up the folded strips and found matching spaces between the ends."
        :after #("fold-yellow")
        :pattern "match the folded ends with ?thing")

      (Beat "fold-end" "fold-end" oona.id
        "Lee writes that the folded ends matched. They leave ‘paper lost?’ as a question: matching folds alone have not shown the flat lengths. Oona keeps both sets of steps on the mat and puts a fingertip beside each, without opening them. She looks at Lee's pencil and says softly, ‘I think the yellow one wants a tiny passenger.’ Lee's pencil pauses."
        "The spaces between the folded ends matched; the flat lengths remain untested."
        :after #("match-folds")
        :pattern "finish the folded test with ?thing")

      (Beat "notebook-detail" "notebook-detail" lee.id
        "‘I keep that notebook on my desk at home,’ Lee says. ‘It's small enough for my hand, and I like having a place for a guess as well as an answer.’ They point to the plain tan cover. ‘A question mark is useful. It means I can come back and test something without pretending I already know.’"
        "Lee described their notebook and why they record questions."
        :after #("fetch-notebook")
        :pattern "ask ?thing about the notebook")

      (Beat "spring-detail" "spring-detail" oona.id
        "Oona cups her hands into an arch. ‘It jumped up when I let go,’ she says. ‘I thought it was going to jump off the board.’ She gives a small laugh and makes the shape again, this time keeping her hands still. ‘The yellow one didn't jump. I wanted their ends together, but the blue one had another idea.’"
        "Oona described the blue strip's earlier spring."
        :after #("try-ends")
        :pattern "ask ?thing about the spring")

      (Beat "guess-detail" "guess-detail" lee.id
        "Lee says, ‘Your guess was that the blue strip would stay shorter when flat. Mine was that it might reach as far as the yellow one.’ They tap the side of their pencil against a finger. ‘We said those things before Oona made the set of steps. I like writing a guess first, even when it turns out to be wrong.’"
        "Lee recalled the two predictions made before the fold."
        :after #("record-prediction")
        :pattern "ask ?thing about the guesses")

      (Beat "mistake-detail" "mistake-detail" oona.id
        "‘I said some paper had gone,’ Oona says. She holds her hands a short distance apart, then farther apart. ‘I saw the space between the ends get smaller. I didn't see paper fall off.’ She looks at Lee. ‘I'm glad you put a question mark.’ Lee answers, ‘Me too. I nearly wrote it without one.’"
        "Oona explained what she saw and what she did not see."
        :after #("lost-paper")
        :pattern "ask ?thing about the missing paper")

      (Beat "compare-detail" "compare-detail" lee.id
        "Lee holds two fingers level. ‘For either test, I want one pair of ends together before we look at the other pair. If we start with the ends apart, the far ends won't tell us much.’ They move one finger ahead of the other to show you. ‘That doesn't need a ruler. It does need us to look at both ends.’"
        "Lee explained why the near ends need to be lined up."
        :after #("offer-tests")
        :pattern "ask ?thing about matching ends")

      (Beat "sound-detail" "sound-detail" oona.id
        "‘The blue paper made a little sound when I pressed it,’ Oona says. She rubs her thumb over a fingertip to make a softer sound. ‘Not like a bell. More like this.’ Lee tries it too, much louder, and Oona laughs. ‘That's too big. You'll wake the yellow one.’ Lee puts their hands behind their back."
        "Oona recalled the sound of folding the blue strip."
        :after #("fold-blue")
        :pattern "ask ?thing about the paper sound")
    )
    :rooms [street.id home.id]
    :closed [home.id]
    :cast {lee.id street.id oona.id street.id}
    :props {book.id home.id
            board street.id
            mat street.id
            blue board
            yellow board}
    :local {board (Entity "feature" "the paper board" #("board")
                         "A small board with room for paper and a notebook.")
            mat (Entity "feature" "the folding mat" #("mat")
                       "A small mat beside the board.")
            blue (Entity "feature" "the blue strip" #("blue paper")
                        "A strip of blue paper.")
            yellow (Entity "feature" "the yellow strip" #("yellow paper")
                          "A strip of yellow paper.")}
    :details {street.id "The paved walk runs past the Bell home. A board and a small mat stand beside the path."
              home.id "The Bell home stands beside Birch Walk."
              book.id "Lee's small notebook has a plain tan cover and rounded edges."}
    :aliases {lee.id #("lee")
              oona.id #("oona")
              book.id #("notebook")}
    :fixtures [book.id board mat blue yellow]
    :open-holders {board "on" mat "on"}
    :answers {"where is lees notebook" notebook-place
              "where is the blue strip" blue-place
              "where is the yellow strip" yellow-place
              "what shape is the blue strip" blue-shape
              "what shape is the yellow strip" yellow-shape
              "what was the prediction" prediction
              "what test was chosen" test-choice
              "what did oona think" mistake}
    :village v))

(setv blue-question "where is the blue strip"
      common #("try lining up with oona"
               blue-question
               "predict a short strip with lee"
               "ask lee to fetch the notebook"
               "record the guesses with lee"
               blue-question
               "fold the blue strip with oona"
               blue-question
               "hear the missing paper from oona"
               "consider the tests with lee"
               blue-question)
      flat-route #("choose the flat test with oona"
                   blue-question
                   "open the blue strip with oona"
                   blue-question
                   "match the flat ends with lee"
                   "finish the flat test with oona")
      folded-route #("choose the folded test with oona"
                     blue-question
                     "fold the yellow strip with oona"
                     blue-question
                     "match the folded ends with lee"
                     "finish the folded test with oona")
      optional-common #("try lining up with oona"
                        "ask oona about the spring"
                        "predict a short strip with lee"
                        "ask lee to fetch the notebook"
                        "ask lee about the notebook"
                        "record the guesses with lee"
                        "ask lee about the guesses"
                        "fold the blue strip with oona"
                        "ask oona about the paper sound"
                        "hear the missing paper from oona"
                        "ask oona about the missing paper"
                        "consider the tests with lee"
                        "ask lee about matching ends"))

(setv walkthroughs
      {"flat-end" (+ common flat-route)
       "fold-end" (+ common folded-route)}
      optional-walkthroughs
      {"flat-end" (+ optional-common flat-route)
       "fold-end" (+ optional-common folded-route)})
