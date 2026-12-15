"Morgan lends a square for a small piece of work."
(import sys)
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item play-connected])
(setv village (Village) square (village.fact "morgan-dill-square") morgan (village.fact "morgan-dill")
      ada (village.fact "ada-firth") home (village.one morgan.id "home") street (village.one home.id "street")
      bench "square-work-bench" board "square-paper-board" strip "square-paper-strip" card "square-measure-card")
(assert (= (square.one "owner") morgan.id))
(assert (= (get square.fields "use") "mark"))
(assert (square.allowed? "lend" morgan.id))
(assert (square.allowed? "shift" morgan.id))
(assert (not (square.allowed? "take" ada.id)))
(assert (= (get morgan.fields "role") "carpenter"))
(assert (in ada.id (morgan.targets "neighbor")))
(setv entry-room street.id anchor-facts #("morgan-dill-square" "morgan-dill" "ada-firth" "alderbank-27-alder-close" "alder-close"))
(defn result [w]
 (cond (in "square-finished" w.story) "Ada marked the board using Morgan's lent square, then returned the square to Morgan."
       (in "fold-finished" w.story) "Ada made a corner guide by folding paper. Morgan kept the square, and the guide is on the bench."
       True "Ada has not yet finished a guide for the board."))
(defn method [w]
 (cond (in "borrow" w.story) "Morgan agreed to lend the square for one mark, and Ada agreed to return it."
       (in "paper" w.story) "Ada chose to make a paper guide; the square stays with Morgan."
       True "Ada has not yet chosen how to make the corner."))
(setv story-type
 (connected-story "The Corner We Can Check" street.id
  "Outside Morgan's home on Alder Close, Ada has a paper board for a small sign. Its corner looks uneven. Morgan has a carpenter's square and offers to lend it for one mark, or to show Ada a fold that makes a corner guide from spare paper. Ada wants to understand the check well enough to repeat it."
  "Choose a method, make the guide, and check it before Ada uses it on the sign."
  {"square-finished" #("square-mark" "Ada marked the board and returned Morgan's square.") "fold-finished" #("paper-guide" "Ada made and kept a paper corner guide.")}
  #((Beat "hear-task" "ask-task" ada.id
      "Ada holds up the paper board. ‘One side of the sign seems to lean. I could trim it, but I would rather know where a straight corner belongs first.’ Morgan sets a work bench outside and offers two methods: borrow their square for a mark, or fold a separate paper strip into a guide. The board itself can wait until Ada understands the test."
      "Ada wants to check the corner before cutting or marking the board." :pattern "ask ?thing about the board")
    (Beat "hear-offer" "ask-offer" morgan.id
      "Morgan takes their square out and holds it by the handle. ‘This belongs to me. I can lend it to Ada for one mark if she returns it when we finish. Or I can show her a folded guide, which she can keep.’ Ada says both sound useful. Morgan sets the spare paper on the bench and waits for her choice before passing the tool."
      "Morgan explicitly offered a limited loan or a paper guide Ada can keep." :after #("hear-task") :reveal #(#(bench street.id) #(board bench) #(strip bench) #(square.id morgan.id)) :pattern "ask ?thing about the two methods")
    (Beat "ask-owner" "ask-owner" morgan.id
      "Ada asks where the square normally belongs. Morgan says it is their own tool and is kept at home when not in use. ‘Please ask before taking it, even if you see it on this bench,’ they say. Ada agrees. Morgan explains that the offered loan lasts for the single mark and does not give permission to take it away. The two of them can agree a new loan later if Ada needs it again."
      "Morgan described the square's ownership and the boundary of the offered loan." :after #("hear-offer") :pattern "ask ?thing where the square belongs")
    (Beat "ask-board" "ask-board" ada.id
      "Ada shows you the board's long straight edge and the corner that seems to lean. ‘I used the edge of a table as a guide, but the paper moved while I drew.’ Morgan asks whether the board must be cut today. ‘No. It is a sign for next week, and a checked mark is enough for now.’ Ada sets the board flat instead of holding it up by one corner."
      "Ada has time to check the sign before any cut, and knows which edge she used." :after #("hear-offer") :pattern "ask ?thing about the leaning edge")
    (Beat "ask-fold" "ask-fold" morgan.id
      "Morgan folds a small blank scrap without marking the sign. ‘The first fold gives two matching halves. Bringing that crease back over itself can make a crossing line.’ Ada asks whether the guide lasts as long as the square. ‘No. Paper can bend or wear, so check the folds each time. You can make another if this one loses its shape.’ Ada likes that the material is easy to replace."
      "A folded guide can be replaced, but its edges must be checked for wear." :after #("hear-offer") :pattern "ask ?thing about a paper fold")
    (Beat "ask-use" "ask-use" ada.id
      "Ada explains that the finished sign will point people toward a garden visit. She wants its edge to look deliberate, not necessarily perfect. Morgan says the group should keep the direction and time clear even if the edge is left as it is. They turn the board over to its blank side for the check, keeping the sign words safe from stray pencil marks."
      "Ada wants a clear garden sign and keeps its words away from the test." :after #("hear-offer") :pattern "ask ?thing what the sign is for")
    (Beat "ask-flat" "ask-flat" morgan.id
      "Morgan presses a hand on the work bench to show that it sits level enough for the paper. A small dry leaf is caught beneath the board. Ada removes it and sees the board lie flatter. ‘A lump under the paper could make either guide move,’ Morgan says. Ada checks the surface with her palm before replacing the board. Nothing on the board has been cut."
      "Ada cleared a leaf from beneath the board before either method." :after #("hear-offer") :pattern "ask ?thing about the work surface")
    (Beat "ask-line" "ask-line" morgan.id
      "Ada asks whether one line will make the whole board square. Morgan turns the board over. ‘It gives a line across the edge we used. The other three edges could still be uneven. We can check them later, but we should label this one so no one thinks we checked the whole board.’ Ada writes the word ‘first’ beside the place for the reminder."
      "One checked line does not establish that every edge of the board is square." :after #("hear-offer") :pattern "ask ?thing what one line proves")
    (Beat "ask-pause" "ask-pause" ada.id
      "Ada says she likes to stop before a cut because a pencil line can be changed more easily than a paper edge can be put back. Morgan agrees to leave the scissors in their pocket. The group can check, mark, and talk without committing to a cut. Ada puts the board in the middle of the bench where both can see it and leaves room for whichever guide she chooses."
      "Ada will postpone cutting until after the guide and line have been checked." :after #("hear-offer") :pattern "ask ?thing why the cut can wait")
    (Beat "ask-return" "ask-return" morgan.id
      "Morgan explains how the loan will end: Ada can hand the square directly back after the mark, rather than leaving it on the public bench. If she chooses the folded guide, the square stays with Morgan throughout. Ada says she likes having a clear finish to the loan. She will ask again on another day rather than assuming today's offer lasts forever."
      "A square loan ends with a direct return to Morgan." :after #("hear-offer") :pattern "ask ?thing how the loan ends")
    (Beat "borrow" "choose-loan" morgan.id
      "Ada chooses the square. Morgan agrees to lend it for one mark and places it on the bench for her to use. ‘Keep the short arm against the edge,’ Morgan says. ‘Then the other arm gives you a line across it.’ Ada repeats the loan back: one mark, then return it. The paper strip remains spare."
      "Morgan lent the square for one mark, to be returned afterward." :after #("hear-offer") :group "method" :reveal #(#(square.id bench)) :pattern "ask ?thing to lend the square")
    (Beat "square-align" "align-square" square.id
      "Ada presses the short arm of the square against the board's straight edge. A gap appears because a paper corner is tucked underneath. She lifts the square, flattens the paper, and sets it down again. Morgan asks her to look for a gap before drawing. This time the arm lies against the edge along its length."
      "Ada removed a trapped paper corner and seated the square against the edge." :after #("borrow") :pattern "align ?thing")
    (Beat "square-practice" "practice-line" square.id
      "Morgan offers a separate scrap before Ada touches the sign board with a pencil. Ada holds the short arm against the scrap's straight edge and draws along the other arm. The pencil slips away at the end, making a small bend. She does it again, holding the pencil against the edge without moving the square. Morgan asks her which line she trusts and why. Ada chooses the second: she watched the tool and pencil stay in place."
      "Ada practiced on scrap and learned to watch both the square and pencil." :after #("square-align") :pattern "practice a line with ?thing")
    (Beat "square-mark" "mark-board" board
      "Ada draws one line along the square's long arm. She lifts the tool and compares the line to the board's old sloping edge. The difference is plain near the far end. Morgan asks her not to trim until she has checked the other side of the line. Ada agrees: a mark can guide a later cut, but it does not require one now."
      "Ada marked one line and left the board uncut." :after #("square-practice") :pattern "mark ?thing with the square")
    (Beat "square-check" "check-mark" board
      "Ada places the square on the other side of the line. It meets the same mark when its short arm is against the same edge. Morgan says this is a useful check that the square stayed seated, not a test of every edge of the board. Ada circles the end of the line and writes ‘check this edge first’ on a small card."
      "Ada checked the line from the other side and noted which edge it uses." :after #("square-mark") :reveal #(#(card bench)) :pattern "check the mark on ?thing")
    (Beat "square-finished" "return-square" morgan.id
      "Ada returns the square to Morgan. ‘I could repeat that if I can borrow it again,’ she says. Morgan hangs on to it and points at the card: ‘You also know which edge to start from.’ Ada keeps the marked board and card on the bench. She has made the promised one mark and has not cut the sign."
      "Ada returned the square; the board has a checked line but remains uncut." :after #("square-check") :reveal #(#(square.id morgan.id)) :pattern "return the square to ?thing")
    (Beat "paper" "choose-paper" ada.id
      "Ada chooses a paper guide she can keep. Morgan keeps the square in their own hand and shows her the spare strip. Ada folds the strip in half, matching the long edges before pressing it flat. ‘The edges meeting are the check before the crease,’ she says. Morgan nods and lets her make the fold herself."
      "Ada chose the paper method and matched the edges before folding." :after #("hear-offer") :group "method" :pattern "choose a paper guide with ?thing")
    (Beat "paper-fold" "fold-strip" strip
      "Ada opens the first fold and brings it over itself, matching the two halves of the crease. She presses the second fold. When she opens the paper, the new crease crosses the first. Morgan asks which corner she will use. Ada points to the place where the folded edges meet and checks that no corner has curled under."
      "Ada made crossing folds and checked the paper lay flat." :after #("paper") :pattern "fold ?thing")
    (Beat "paper-practice" "practice-fold" strip
      "Morgan gives Ada another small scrap to check whether she can repeat the fold. She matches the long edges, presses the first crease, then brings the two halves of that crease together. The second crossing is close to the first guide's corner. Ada notices a wrinkle and starts again on the loose end. ‘I can see when it is not flat,’ she says. Morgan leaves the choice of which guide to keep to her."
      "Ada repeated the fold on scrap and rejected a wrinkled corner." :after #("paper-fold") :pattern "practice the fold with ?thing")
    (Beat "paper-align" "align-guide" board
      "Ada puts one folded edge against the board's straight side and follows the crossing edge with a finger. The guide shows where a line could go. Morgan asks her to turn the paper over and try again. It meets the same place when she uses the same board edge. Ada marks the useful corner on the guide so she can find it later."
      "Ada checked the folded guide from both sides and marked its useful corner." :after #("paper-practice") :reveal #(#(card bench)) :pattern "place the paper guide on ?thing")
    (Beat "fold-finished" "save-guide" ada.id
      "Ada places the paper guide beside the board and writes ‘match this edge first’ on the card. She has not marked or cut the board yet. Morgan keeps the square, and Ada keeps the guide to practice with another piece before deciding where to draw. ‘Now I have a way to check without asking for your tool each time,’ she says."
      "Ada kept a folded guide and a reminder; Morgan kept the square." :after #("paper-align") :reveal #(#(strip bench) #(card ada.id)) :pattern "save the guide with ?thing"))
  :rooms [street.id] :cast {morgan.id street.id ada.id street.id}
  :props {square.id morgan.id bench None board None strip None card None}
  :local {bench (Entity "feature" "the work bench" #("bench") "A flat bench outside Morgan's home.") board (Entity "item" "the sign board" #("board") "A paper board with one uncertain corner.") strip (Entity "item" "the spare paper strip" #("strip" "paper") "A strip for making a folded guide.") card (Entity "item" "the edge reminder" #("card" "reminder") "A reminder of which edge to match.")}
  :fixtures [square.id bench board strip card] :open-holders {bench "on"} :aliases {morgan.id #("morgan") ada.id #("ada") square.id #("square")}
  :answers {"how was the corner checked" result "what was agreed about the square" method "where is the square" (fn [w] (at-item w square.id)) "where is the reminder" (fn [w] (at-item w card))} :village village))
(setv walkthroughs {"square-finished" #("ask ada about the board" "ask morgan about the two methods" "ask morgan to lend the square" "align square" "practice a line with square" "mark board with the square" "check the mark on board" "return the square to morgan")
 "fold-finished" #("ask ada about the board" "ask morgan about the two methods" "choose a paper guide with ada" "fold strip" "practice the fold with strip" "place the paper guide on board" "save the guide with ada")})
(setv optional-walkthroughs {"square-finished" #("ask ada about the board" "ask morgan about the two methods" "ask morgan where the square belongs" "ask ada about the leaning edge" "ask morgan about a paper fold" "ask ada what the sign is for" "ask morgan about the work surface" "ask morgan to lend the square" "align square" "practice a line with square" "mark board with the square" "check the mark on board" "return the square to morgan")})
(when (and (= __name__ "__main__") (in "--play" sys.argv)) (play-connected story-type))
