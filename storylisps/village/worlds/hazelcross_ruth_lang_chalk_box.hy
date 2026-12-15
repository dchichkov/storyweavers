"Ruth's picture and the sliding chalk box."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      box (v.fact "ruth-lang-chalk-box")
      ruth (v.fact "ruth-lang")
      huw (v.fact "huw-lang")
      home (v.fact "hazelcross-23-clock-lane")
      lane (v.fact "clock-lane")
      board "chalk-picture-board"
      paper "chalk-picture-paper"
      card "chalk-picture-card"
      chalk "chalk-picture-chalk"
      patch "chalk-picture-patch")

(assert (and (= (box.one "owner") ruth.id)
             (= (box.one "kept-at") home.id)
             (box.allowed? "shift" ruth.id)))
(assert (= (box.attribute "base") "card"))
(assert (and (= (get ruth.fields "pronouns") "she")
             (= (get huw.fields "pronouns") "he")
             (in ruth.id (huw.targets "child"))))
(assert (and (= (get home.fields "access") "family")
             (= (lane.attribute "access") "open")))
(assert (in "hazel-crescent" (lane.targets "joins")))

(setv entry-room lane.id
      anchor-facts #("ruth-lang-chalk-box" "ruth-lang" "huw-lang"
                     "hazelcross-23-clock-lane" "clock-lane" "hazel-crescent"))

(defn box-place [w]
  (at-item w box.id))

(defn paper-place [w]
  (at-item w paper))

(defn card-place [w]
  (at-item w card))

(defn chalk-place [w]
  (at-item w chalk))

(defn box-story [w]
  (cond
    (in "settle-box" w.story)
      "Ruth set her box in the folded card, on the paper."
    (in "clear-box" w.story)
      "Ruth moved her box onto the clear patch beside the board."
    (in "try-box" w.story)
      "Huw tried the box as a weight. It slid off the paper and stopped on the board."
    True
      "Ruth is holding her box. Huw hasn't tried it as a weight."))

(defn picture-plan [w]
  (cond
    (in "cradle-end" w.story)
      "The folded card holds the box on the paper, and Ruth has finished her picture."
    (in "turn-end" w.story)
      "Huw is holding the paper; Ruth's box is on the patch, and the picture is finished."
    (in "settle-box" w.story)
      "The box is in the folded card on the paper. The cradle still needs a test."
    (in "fold-card" w.story)
      "The card is folded on the paper. Ruth hasn't set her box in it yet."
    (in "trade-places" w.story)
      "Huw holds the paper while you make a line with Ruth's chalk."
    (in "hold-sheet" w.story)
      "You held the paper for Ruth's first line. Huw is ready to take a turn."
    (in "clear-box" w.story)
      "The box is on the patch. Ruth is ready to draw while you hold the paper."
    (in "choose-cradle" w.story)
      "You chose to make a cradle. The box and card haven't moved yet."
    (in "choose-turns" w.story)
      "You chose to take turns. The box is still on the board."
    (in "weigh-ideas" w.story)
      "Ruth has offered a choice: take turns holding the paper, or make a cradle."
    True
      "Ruth wants to draw on the large sheet, but the paper needs a steady hand."))

(defn slide-story [w]
  (if (in "try-box" w.story)
      "Huw put the box on the sloping paper. It slid onto the board. Ruth noticed the slope and corrected him."
      "Huw hasn't tried the box on the paper."))

(setv story-type
 (connected-story
  "Ruth and the Sliding Chalk Box"
  lane.id
  "A sheet of paper snaps in the breeze on Clock Lane. Huw has one corner, but the other is lifting away from the board at his feet. Ruth holds her brown chalk box against her coat. ‘My picture!’ she says. She needs another pair of hands before the paper goes any farther."
  "Help Ruth keep her paper steady long enough to make her picture."
  {"turn-end" #("picture-by-turns" "Huw keeps a hand on the paper while Ruth looks at the finished lines.")
   "cradle-end" #("picture-with-cradle" "The chalk box rests in the folded card on Ruth's finished picture.")}
  #(
    (Beat "steady-paper" "steady-paper" ruth.id
      "You catch the lifting edge and press it against the board. Huw lowers his corner beside yours. The paper gives a last dry flap, then lies flat under your hands. Ruth lets out a breath and holds her box a little closer in her arms. ‘I thought it would go right into the lane,’ she says. Her boots are planted beside the board, ready to draw."
      "The paper reached the board."
      :reveal #(#(paper board))
      :pattern "steady the paper with ?thing")

    (Beat "try-box" "try-box" huw.id
      "Huw offers to find a weight. Ruth lets him try her light box, and he sets it on the paper. For a moment he smiles. Then the box slides down the paper and lands on the bare board with a soft bump. The paper lifts again at one corner. Huw catches it. ‘Well,’ he says, ‘that didn't hold it for long.’"
      "Huw's attempt left the box on the board."
      :after #("steady-paper")
      :reveal #(#(box.id board))
      :pattern "try the box with ?thing")

    (Beat "notice-slope" "notice-slope" ruth.id
      "‘The board goes down that way,’ Ruth says, pointing with her left hand. ‘The box went down with it.’ Huw bends to look along the edge. ‘You're right. I was looking at the box, not the board.’ Ruth grins at him. The board rests on a low curb at one end, and its other end is on the paving."
      "Ruth showed Huw the slope."
      :after #("try-box")
      :pattern "listen to ?thing about the slide")

    (Beat "hear-picture" "hear-picture" ruth.id
      "Ruth points to the clean paper. She wants to draw a long street with a clock at one end and three people walking along it. ‘The people can be us,’ she says, ‘but I want the clock to be bigger than all of us.’ Huw laughs. ‘That sounds like a clock worth looking at.’ He keeps the paper from lifting while she talks."
      "Ruth described the picture she wants."
      :after #("notice-slope")
      :pattern "hear the picture from ?thing")

    (Beat "weigh-ideas" "weigh-ideas" ruth.id
      "Ruth looks from the box to a piece of card beside the paper. ‘We could take turns holding it,’ she says. ‘Or we could fold that card so the box can't slide off.’ Huw says he can help with either. He leaves the box where it stopped. Ruth asks you to choose which way to try; neither of them moves it while you think."
      "Ruth offered two ways to hold the paper."
      :after #("hear-picture")
      :pattern "weigh the ideas with ?thing")

    (Beat "choose-turns" "choose-turns" ruth.id
      "‘Turns, then,’ Ruth says. She likes the thought of watching someone else draw a line on her street. Huw offers to hold the paper after you do, so you can have a turn with the chalk too. The box stays on the board for now. Ruth points out a clear patch of paving beside it where she could set the box."
      "The group chose to take turns."
      :after #("weigh-ideas") :group "paper-choice"
      :pattern "choose turns with ?thing")

    (Beat "clear-box" "clear-box" ruth.id
      "At your suggestion Ruth lifts her box from the board and sets it on the clear patch beside her boot. She keeps its lid in place. Now there is room for the long street on the paper, and the box is not being used as a weight. Huw holds the top corner while you reach for the other edge. ‘Ready when you are,’ Ruth says."
      "Ruth moved her box onto the patch."
      :after #("choose-turns")
      :reveal #(#(box.id patch))
      :pattern "clear the paper with ?thing")

    (Beat "hold-sheet" "hold-sheet" ruth.id
      "You press the lower edge of the sheet against the board. Ruth takes her chalk in her left hand and draws a long, pale line. It bends around your fingers. ‘That's the side of the street,’ she says. Chalk dust settles on the board. Huw holds the other corner until Ruth lifts the chalk and asks him to change places with you."
      "You held the paper for Ruth's first line."
      :after #("clear-box")
      :pattern "hold the sheet for ?thing")

    (Beat "trade-places" "trade-places" huw.id
      "Huw puts his hand where yours was, keeping the edge flat. Ruth offers you the piece of chalk. ‘Make the other side,’ she says, ‘but leave room for the clock.’ You draw beside her line, and a little white dust catches on your finger. Huw looks along the two lines. ‘I could walk there,’ he says. Ruth points to the wide end."
      "Huw took a turn holding the paper; Ruth lent you her chalk."
      :after #("hold-sheet")
      :reveal #(#(chalk "pack"))
      :pattern "trade places with ?thing")

    (Beat "turn-end" "turn-end" ruth.id
      "You give the chalk back to Ruth. With Huw still holding the sheet, she draws a great round clock and three small people beneath it. One has a very long arm. ‘That's you holding the paper,’ she tells Huw. He looks at his arm and laughs. The box stays on the patch, and the picture stays on the board under his hand."
      "Ruth finished the picture while Huw held the paper."
      :after #("trade-places")
      :reveal #(#(chalk ruth.id))
      :pattern "finish the turns with ?thing")

    (Beat "choose-cradle" "choose-cradle" ruth.id
      "Ruth chooses the folded card idea with you. ‘A little bed for the box,’ she says, and draws two short lines in the air to show its sides. Huw watches her hands, then nods. The card and box are still on the board. Ruth wants to put the card on the paper first, so the box can hold both down."
      "The group chose to make a cradle."
      :after #("weigh-ideas") :group "paper-choice"
      :pattern "choose a cradle with ?thing")

    (Beat "fold-card" "fold-card" huw.id
      "You fold one edge of the card upward while Huw holds the other. He presses a crease with his thumb, and you make a second raised edge. The card now has a flat middle and two low sides. Together you set it on the paper. Ruth measures the space between the folds with her hands. ‘My box will fit,’ she says."
      "The folded card was set on the paper."
      :after #("choose-cradle")
      :reveal #(#(card paper))
      :pattern "fold the card with ?thing")

    (Beat "settle-box" "settle-box" ruth.id
      "Ruth lifts her box from the board and lowers it between the folded sides of the card. The card presses down on the paper, and one raised edge faces the low end of the board. Huw lets go of his corner for a moment. The box stays where Ruth put it. She keeps her hand close, watching the fold rather than the clock."
      "Ruth set her box in the folded card."
      :after #("fold-card")
      :reveal #(#(box.id card))
      :pattern "settle the box with ?thing")

    (Beat "test-cradle" "test-cradle" huw.id
      "Huw gives the board a very small push, then stops. The paper moves a little, but the box stays between the card's sides. Ruth puts a finger on the low fold. ‘That side caught it,’ she says. Huw agrees, and asks you to press the card flat while he smooths the free edge of the paper. There is space to draw again."
      "The low fold caught the box during a small test."
      :after #("settle-box")
      :pattern "test the cradle with ?thing")

    (Beat "cradle-end" "cradle-end" ruth.id
      "Ruth draws a long street, a clock much too large for it, and three people beneath the clock. She works around the card without moving her box. Huw holds the free edge while she finishes the last boot. Then he eases his hand away. The folded card and box remain on the paper. ‘It's a very big clock,’ he says. Ruth smiles."
      "Ruth finished the picture with the box in its cradle."
      :after #("test-cradle")
      :pattern "finish the picture with ?thing")

    (Beat "left-hand" "left-hand" ruth.id
      "Ruth shows you how she holds the chalk in her left hand. She makes a small circle in the air, then opens her fingers to show you the pale dust on them. ‘I like a big line,’ she says. ‘A little one is hard to see from up here.’ She stands as tall as she can and looks down at the board."
      "Ruth showed how she holds her chalk."
      :after #("steady-paper")
      :pattern "ask ?thing about her chalk hand")

    (Beat "folding" "folding" huw.id
      "Huw runs a thumb along an imaginary fold. At the bookbindery, he says, he pays attention to where a crease begins and where it ends. ‘A crooked fold can send the rest crooked too.’ He smiles at Ruth. ‘She has a good eye for that sort of thing.’ Ruth says she prefers making a crease to waiting for one."
      "Huw described making a fold."
      :after #("notice-slope")
      :pattern "ask ?thing about folding card")

    (Beat "clock-shape" "clock-shape" ruth.id
      "‘A round clock,’ Ruth says, holding her hands apart. ‘Not a little one. A clock that can see all the way along the street.’ Huw asks if it will have a face. ‘Of course,’ she says. ‘How else will it see?’ He gives you a quick look, as if he has just learned something important about clocks."
      "Ruth described the clock in her picture."
      :after #("hear-picture")
      :pattern "ask ?thing about the clock")

    (Beat "wind" "wind" huw.id
      "Huw watches a leaf turn near the curb. ‘It isn't much of a breeze until it gets under paper,’ he says. He holds his palm out and lets the air pass over it. Ruth makes a quiet flapping sound and lifts her elbows like a sheet. Huw tries the same thing, looking rather less like paper and rather more like a bird."
      "Huw and Ruth noticed the breeze."
      :after #("notice-slope")
      :pattern "ask ?thing about the breeze")

    (Beat "box-owner" "box-owner" ruth.id
      "Ruth says the chalk box is hers. Its brown card feels light in her hands, and she likes its rounded edge. She keeps it on a shelf at home when she is not using it. ‘You can ask me if you want me to move it,’ she says. ‘I want to know where it goes so I can find my chalk again.’"
      "Ruth explained that the chalk box is hers."
      :after #("try-box")
      :pattern "ask ?thing about her box")

    (Beat "huw-mistake" "huw-mistake" huw.id
      "‘I thought the box would stay just where I set it,’ Huw says. He tips one hand to show the way it slid. ‘Ruth saw the slope before I did.’ Ruth says she saw the box moving first and the slope second. ‘That still counts,’ Huw replies. She gives him a quick smile and makes the same tipping motion with her hand."
      "Huw recalled the slide and Ruth's correction."
      :after #("notice-slope")
      :pattern "ask ?thing what he missed")
   )
  :rooms [lane.id "hazel-crescent" home.id]
  :closed [home.id]
  :cast {ruth.id lane.id huw.id lane.id}
  :props {box.id ruth.id
          board lane.id
          paper huw.id
          card board
          chalk ruth.id
          patch lane.id}
  :local {board (Entity "feature" "the sloping board" #("board")
                  "A board rests with one end on the low curb and the other on the paving.")
          paper (Entity "feature" "the picture paper" #("paper" "sheet")
                  "A large sheet of pale paper for Ruth's picture.")
          card (Entity "feature" "the folding card" #("card")
                 "A light piece of card, wide enough for Ruth's box.")
          chalk (Entity "feature" "Ruth's chalk" #("chalk")
                  "A piece of pale chalk for the picture.")
          patch (Entity "feature" "the clear patch" #("patch")
                  "A clear patch of paving beside the board.")}
  :fixtures [box.id board paper card chalk patch]
  :open-holders {board "on" paper "on" card "on" patch "on"}
  :aliases {ruth.id #("ruth") huw.id #("huw") box.id #("chalk box" "box")}
  :answers {"where is ruths chalk box" box-place
            "where is the paper" paper-place
            "where is the folding card" card-place
            "where is the chalk" chalk-place
            "what happened to the box" box-story
            "what is the picture plan" picture-plan
            "what did huw try" slide-story}
  :village v))

(setv common
  #("steady the paper with ruth"
    "where is ruths chalk box?"
    "try the box with huw"
    "where is ruths chalk box?"
    "listen to ruth about the slide"
    "hear the picture from ruth"
    "weigh the ideas with ruth"))

(setv turns
  #("choose turns with ruth"
    "clear the paper with ruth"
    "hold the sheet for ruth"
    "trade places with huw"
    "finish the turns with ruth"))

(setv cradle
  #("choose a cradle with ruth"
    "fold the card with huw"
    "settle the box with ruth"
    "test the cradle with huw"
    "finish the picture with ruth"))

(setv walkthroughs
  {"turn-end" (+ common turns)
   "cradle-end" (+ common cradle)})

(setv optional-walkthroughs
  {"turn-end"
   (+ common
      #("ask ruth about her chalk hand"
        "ask huw about folding card"
        "ask ruth about the clock"
        "ask huw about the breeze"
        "ask ruth about her box"
        "ask huw what he missed"
        "what is the picture plan?"
        "choose turns with ruth"
        "what is the picture plan?"
        "where is ruths chalk box?"
        "clear the paper with ruth"
        "where is ruths chalk box?"
        "hold the sheet for ruth"
        "where is the chalk?"
        "trade places with huw"
        "where is the chalk?"
        "finish the turns with ruth"))
   "cradle-end"
   (+ common
      #("ask ruth about her chalk hand"
        "ask huw about folding card"
        "ask ruth about the clock"
        "ask huw about the breeze"
        "ask ruth about her box"
        "ask huw what he missed"
        "what is the picture plan?"
        "choose a cradle with ruth"
        "what is the picture plan?"
        "where is the folding card?"
        "fold the card with huw"
        "where is the folding card?"
        "where is ruths chalk box?"
        "settle the box with ruth"
        "where is ruths chalk box?"
        "test the cradle with huw"
        "finish the picture with ruth"))})
