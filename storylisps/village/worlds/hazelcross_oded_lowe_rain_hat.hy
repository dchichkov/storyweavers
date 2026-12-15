"A little show with Oded's rain hat."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      hat (v.fact "oded-lowe-rain-hat")
      oded (v.fact "oded-lowe")
      deniz (v.fact "deniz-lowe")
      home (v.fact "hazelcross-27-cross-piece")
      street (v.fact "cross-piece")
      road (v.fact "long-paddock")
      paper "oded-show-paper"
      board "oded-show-board"
      stand "oded-show-stand"
      arrow "oded-show-arrow")

(assert (and (= (hat.attribute "base") "nylon")
             (= (hat.attribute "face") "plain")
             (= (hat.attribute "back") "plain")
             (= (hat.attribute "mark") "none")))
(assert (and (= (hat.one "owner") oded.id)
             (hat.allowed? "shift" oded.id)))
(assert (= (get home.fields "access") "family"))
(assert (and (= (get oded.fields "pronouns") "he")
             (= (get deniz.fields "pronouns") "they")))
(assert (and (= (street.attribute "access") "open")
             (= (home.one "street") street.id)
             (in road.id (street.targets "joins"))))

(setv entry-room street.id
      anchor-facts #("oded-lowe-rain-hat" "oded-lowe" "deniz-lowe"
                     "hazelcross-27-cross-piece" "cross-piece" "long-paddock"))

(defn paper-place [w] (at-item w paper))
(defn hat-place [w] (at-item w hat.id))
(defn arrow-place [w] (at-item w arrow))

(defn pattern-state [w]
  (cond
    (in "tuck-paper" w.story)
      "The circles are inside the fold. The folded paper is in Oded's hat."
    (in "fold-paper" w.story)
      "The circles are inside the fold. The folded paper is on the board."
    (in "turn-dots" w.story)
      "The blue circles are face up on the paper on the board."
    (in "turn-paper" w.story)
      "The plain side of the paper is face up on the board; the circles are underneath."
    (in "unfold-paper" w.story)
      "Oded unfolded the paper. Its blue circles are face up on the board."
    (in "separate" w.story)
      "The paper is folded on the board. Its circles are inside the fold."
    True
      "Oded holds the folded paper. Its circles are inside the fold."))

(defn deniz-memory [w]
  (if (in "brush-hat" w.story)
    "Deniz saw blue circles before the fold and thought they were on the hat. When they brushed the hat, it stayed plain."
    "Deniz saw blue circles before the fold. They think the circles were on the hat."))

(defn show-plan [w]
  (cond
    (in "fold-end" w.story)
      "Oded has shown the folded paper in his hat. The circles are hidden inside the fold."
    (in "dots-end" w.story)
      "Oded has shown the circles on the board, with his plain hat on the stand."
    (in "choose-fold" w.story)
      "Oded chose the fold show. He plans to hide the circles inside the paper and place it in his hat."
    (in "choose-dots" w.story)
      "Oded chose the circle show. He plans to show the circles on the board and his plain hat on the stand."
    (in "plan-show" w.story)
      "Oded can show the circles beside his hat, or fold the paper and hide the circles in the hat. He has not chosen."
    True
      "Oded has not settled on a show yet."))

(defn hat-description [w]
  "Oded's tan nylon rain hat is plain on both sides. Its owner can shift it.")

(setv story-type
  (connected-story
    "Oded and the Vanishing Circles"
    street.id
    "‘My spots have run away!’ Oded holds his rain hat and a folded sheet close together. Deniz stops on the paving, ready to help, while Oded's quick smile gives the joke away. Deniz remembers blue circles, but where were they? A small board and a low stand wait beside the path. Oded wants to turn the surprise into a show for you."
    "Find the circles and help Oded make a little show with his hat."
    {"dots-end" #("circles-on-show" "The circles face the street from the board. Oded's plain hat rests on the stand.")
     "fold-end" #("circles-in-the-fold" "The folded paper sits inside Oded's hat on the board. Its circles are hidden.")}
    #(
      (Beat "catch-joke" "catch-joke" oded.id
        "Oded holds the folded sheet against his tan hat. ‘They were here a moment ago,’ he says, very quietly. Then he grins so hard that Deniz starts to laugh too. You play along and ask where the spots have gone. ‘That's what you have to find out,’ he says. He keeps both the paper and his hat in his own hands."
        "Oded invited you to find the missing circles."
        :pattern "catch the joke with ?thing")

      (Beat "brush-hat" "brush-hat" deniz.id
        "Deniz remembers blue circles from before Oded folded the sheet. ‘I thought they were on your hat,’ they say. They brush the plain nylon lightly with a fingertip, expecting to find a mark. Nothing blue comes away. ‘Oh. I was looking at the wrong thing.’ Oded tries not to laugh and holds the folded paper still against the hat."
        "Deniz discovered that the circles were not on the hat."
        :after #("catch-joke")
        :pattern "trace the missing spots with ?thing")

      (Beat "separate" "separate" oded.id
        "You ask Oded to separate the two things. He lifts the folded paper away and lays it on the small board beside the path. Its outside is plain. He keeps his hat in his hand. ‘Now the hat can't be hiding the paper,’ he says. Deniz leans down to see the fold, but neither of you can see any circles yet."
        "Oded placed the folded paper on the board."
        :after #("brush-hat")
        :reveal #(#(paper board))
        :pattern "separate the paper with ?thing")

      (Beat "unfold-paper" "unfold-paper" oded.id
        "At your suggestion Oded opens the paper on the board. Blue circles appear across one side, bright in the soft light. The other side is plain. Deniz puts a hand over their mouth, then laughs. ‘I saw the paper against the hat and thought it was the hat's pattern.’ Oded taps a circle. ‘They didn't run very far.’"
        "Oded unfolded the paper with its circles face up."
        :after #("separate")
        :pattern "open the folded paper with ?thing")

      (Beat "turn-paper" "turn-paper" deniz.id
        "Deniz turns the open sheet over on the board. The circles disappear from view again, though an edge of blue can just be seen under the paper. ‘That makes a good turn,’ they say. ‘I work with paint, and even I guessed wrong.’ Oded holds his plain hat beside the board and looks from the hat to the blank paper."
        "Deniz turned the paper plain side up."
        :after #("unfold-paper")
        :pattern "try the plain side with ?thing")

      (Beat "plan-show" "plan-show" oded.id
        "Oded wants you to be the audience for a little show. ‘I could turn the circles up and set my hat beside them,’ he says. ‘Or I could fold the circles inside and tuck the paper into my hat.’ Deniz likes the bright blue of the first plan; Oded likes the surprise of the second. He waits for your choice. Nothing has moved yet."
        "Oded offered two different shows."
        :after #("turn-paper")
        :pattern "make a show plan with ?thing")

      (Beat "choose-dots" "choose-dots" oded.id
        "You choose the show with the circles in sight. Oded nods toward the board. ‘The blue can face you, and my hat can have its own place.’ Deniz smiles at the idea of the two things, one plain and one with a pattern, side by side. The paper is still plain side up on the board, and Oded still holds his hat."
        "Oded chose the circle show; nothing moved yet."
        :after #("plan-show") :group "show-choice"
        :pattern "choose the circle show with ?thing")

      (Beat "turn-dots" "turn-dots" oded.id
        "Oded takes an edge of the paper and turns it over on the board. The blue circles appear again, a little uneven and all the more lively for it. He smooths the fold with his palm without covering the pattern. ‘There,’ he says. ‘Now you can see what Deniz saw before I made it disappear.’ His hat is still in his hand."
        "Oded turned the circles face up on the board."
        :after #("choose-dots")
        :pattern "bring back the circles with ?thing")

      (Beat "stand-hat" "stand-hat" oded.id
        "Oded sets his own hat on the low stand beside the board. The tan nylon and gray trim look quiet next to the blue circles. He turns the hat so its plain face is toward you. ‘People can see both at once,’ he says. Deniz steps back to give you a clear view. The paper stays open on the board."
        "Oded placed his hat on the stand."
        :after #("turn-dots")
        :reveal #(#(hat.id stand))
        :pattern "set the hat on the stand with ?thing")

      (Beat "circle-view" "circle-view" deniz.id
        "Deniz asks you to stand where the blue circles and the hat can both be seen. From there, the difference is easy to spot: the paper has the pattern, and the hat does not. ‘I was so sure,’ they say, with a small laugh. Oded gives the board a careful tap, leaving the paper and hat where they are."
        "Deniz found a clear place for the audience to see both."
        :after #("stand-hat")
        :pattern "find the circle view with ?thing")

      (Beat "dots-end" "dots-end" oded.id
        "Oded makes a small bow. ‘First the spots went away. Now they're back!’ He points to the blue circles on the open paper, then to his plain hat on the stand. Deniz gives him a warm clap, and he answers with a quick smile. The paper stays on the board and the hat stays on the stand for you to see."
        "Oded showed the circles beside his plain hat."
        :after #("circle-view")
        :pattern "see the circle show with ?thing")

      (Beat "choose-fold" "choose-fold" oded.id
        "You choose the show with a fold. Oded's eyes grow bright. ‘Then I won't show the circles straight away,’ he says. Deniz agrees to watch from your side of the board, where the outside of the paper will be visible. For now the open paper is still plain side up, and Oded still holds his hat. The fold is only a plan."
        "Oded chose the fold show; nothing moved yet."
        :after #("plan-show") :group "show-choice"
        :pattern "choose the fold show with ?thing")

      (Beat "board-hat" "board-hat" oded.id
        "Oded lays his hat on the board beside the paper, leaving its opening upward. He shifts the paper a little to give the hat room, but the sheet stays on the board, plain side up. ‘This is my hiding place,’ he says. Deniz peers into the empty hat. The low stand remains beside the board, ready but unused."
        "Oded placed his hat on the board."
        :after #("choose-fold")
        :reveal #(#(hat.id board))
        :pattern "lay the hat on the board with ?thing")

      (Beat "fold-paper" "fold-paper" deniz.id
        "Deniz helps Oded fold the paper so that the blue circles are inside. A plain half rests on the board beside the hat. Oded presses the fold down with one finger, then lifts his hand. ‘No blue,’ he says. ‘Not from here,’ Deniz agrees, taking care not to claim the circles have gone. The folded paper is still on the board."
        "Deniz and Oded folded the circles inside the paper."
        :after #("board-hat")
        :pattern "fold the circles inside with ?thing")

      (Beat "tuck-paper" "tuck-paper" oded.id
        "Oded lifts the folded sheet from the board and tucks it into his hat. You can see the plain outside of the paper inside the opening, but no blue circles show. He leaves the hat on the board rather than putting it on. ‘My hat can hold the secret for a moment,’ he says. Deniz watches the paper settle against the nylon."
        "Oded put the folded paper in his hat."
        :after #("fold-paper")
        :reveal #(#(paper hat.id))
        :pattern "tuck the paper into the hat with ?thing")

      (Beat "fold-end" "fold-end" oded.id
        "Oded points to the folded paper in the hat. ‘The spots have run away again!’ This time Deniz looks at you rather than at the hat. ‘I know where they went,’ they say with a smile. Oded lets you look into the opening: the plain outside of the fold is visible, while the circles remain hidden inside. He leaves the hat on the board."
        "Oded showed the folded paper inside his hat."
        :after #("tuck-paper")
        :pattern "see the fold show with ?thing")

      (Beat "joke-detail" "joke-detail" oded.id
        "Oded says he held the folded paper close to his hat because the two plain sides looked alike from where Deniz stood. ‘I wanted Deniz to wonder, not to lose my hat,’ he says. His voice is quiet, but his smile gives him away again. He asks whether you noticed the fold at first, then waits for your answer with interest."
        "Oded explained how he made the joke."
        :after #("catch-joke")
        :pattern "ask ?thing about the joke")

      (Beat "paint-detail" "paint-detail" deniz.id
        "‘I thought I had seen blue paint on the hat,’ Deniz says. They remember brushing the nylon and finding nothing. ‘I should have looked at both things before I guessed.’ They make a small circle in the air with a fingertip. ‘A pattern can change what your eye follows. I like that, even when it makes a fool of me.’"
        "Deniz described their mistaken guess."
        :after #("brush-hat")
        :pattern "ask ?thing about the blue")

      (Beat "circle-detail" "circle-detail" oded.id
        "Oded tells you he drew the circles on one side of the sheet, leaving the other side plain. ‘I tried to make them all the same,’ he says, ‘but I like the little ones too.’ When he opened the sheet on the board, the circles came into view together. He says a fold can hide them without rubbing out a single mark."
        "Oded described drawing the circles."
        :after #("unfold-paper")
        :pattern "ask ?thing about the circles")

      (Beat "turn-detail" "turn-detail" deniz.id
        "Deniz remembers turning the sheet on the board. ‘The pattern was there on the other side, even when the plain side faced up,’ they say. ‘For a moment you could see blue at the edge.’ They hold two hands back to back to show the two sides. Oded turns his head to follow the little movement and nods."
        "Deniz described the two sides of the sheet."
        :after #("turn-paper")
        :pattern "ask ?thing about the turn")

      (Beat "add-arrow" "add-arrow" oded.id
        "Oded pulls a small white arrow card from his pocket and places it at one edge of the board. It points toward the middle, where you can look during either show. ‘This is where the audience should look,’ he says. Deniz tests the view from your side and gives him a thumbs up. The arrow stays on the board."
        "Oded placed an arrow card on the board."
        :after #("plan-show")
        :reveal #(#(arrow board))
        :pattern "add an arrow with ?thing")
    )
    :rooms [street.id road.id home.id]
    :closed [home.id]
    :cast {oded.id street.id deniz.id street.id}
    :props {hat.id oded.id paper oded.id board street.id
            stand street.id arrow None}
    :local {
      paper (Entity "feature" "the circle paper" #("paper" "sheet")
        "A sheet with blue circles on one side and a plain other side.")
      board (Entity "feature" "the small board" #("board")
        "A small board beside the path, with room for Oded's show.")
      stand (Entity "feature" "the low stand" #("stand")
        "A low stand beside the board.")
      arrow (Entity "feature" "the arrow card" #("arrow")
        "A small white card shaped like an arrow.")}
    :fixtures [hat.id paper board stand arrow]
    :open-holders {board "on" stand "on" hat.id "in"}
    :aliases {oded.id #("oded") deniz.id #("deniz") hat.id #("hat")}
    :answers {
      "where is the paper" paper-place
      "where is the hat" hat-place
      "where is the arrow" arrow-place
      "where are the circles" pattern-state
      "what did deniz see" deniz-memory
      "what is the show plan" show-plan
      "what is the hat like" hat-description}
    :village v))

(setv common #("catch the joke with oded"
               "trace the missing spots with deniz"
               "where is the paper"
               "separate the paper with oded"
               "where is the paper"
               "open the folded paper with oded"
               "try the plain side with deniz"
               "make a show plan with oded")
      dots-route #("choose the circle show with oded"
                   "bring back the circles with oded"
                   "where is the hat"
                   "set the hat on the stand with oded"
                   "where is the hat"
                   "find the circle view with deniz"
                   "see the circle show with oded")
      fold-route #("choose the fold show with oded"
                   "where is the hat"
                   "lay the hat on the board with oded"
                   "where is the hat"
                   "fold the circles inside with deniz"
                   "where is the paper"
                   "tuck the paper into the hat with oded"
                   "where is the paper"
                   "see the fold show with oded"))

(setv walkthroughs
  {"dots-end" (+ common dots-route)
   "fold-end" (+ common fold-route)})

(setv optional-walkthroughs
  {"dots-end"
   (+ common
      #("ask oded about the joke"
        "ask deniz about the blue"
        "ask oded about the circles"
        "ask deniz about the turn"
        "where is the arrow"
        "add an arrow with oded"
        "where is the arrow"
        "go to long paddock"
        "go to cross piece")
      dots-route)
   "fold-end"
   (+ common
      #("ask oded about the joke"
        "ask deniz about the blue"
        "ask oded about the circles"
        "ask deniz about the turn"
        "add an arrow with oded")
      fold-route)})
