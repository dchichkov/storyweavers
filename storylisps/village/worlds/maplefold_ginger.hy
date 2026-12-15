"A small show made from Ginger's two colors."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      ginger (v.fact "maplefold-ginger")
      lise (v.fact "lise-clay")
      sid (v.fact "sid-clay")
      home (v.fact "maplefold-25-acorn-row")
      road (v.fact "acorn-row")
      sheet "ginger-show-sheet"
      crate "ginger-show-crate"
      cover "ginger-show-cover"
      board "ginger-show-board"
      stand "ginger-show-stand")

(assert (= (ginger.one "owner") lise.id))
(assert (and (= (ginger.attribute "front") "white")
             (= (ginger.attribute "back") "gray")))
(assert (and (= (get lise.fields "pronouns") "she")
             (= (get lise.fields "role") "turner")
             (= (get sid.fields "pronouns") "he")))
(assert (= (get home.fields "access") "family"))
(assert (and (= (road.attribute "access") "open")
             (in "elm-turn" (road.targets "joins"))))

(setv entry-room road.id
      anchor-facts #("maplefold-ginger" "lise-clay" "sid-clay"
                     "maplefold-25-acorn-row" "acorn-row"))

(defn sheet-place [w]
  (at-item w sheet))

(defn cover-place [w]
  (at-item w cover))

(defn sheet-view [w]
  (cond
    (and (= (.get w.positions sheet) crate)
         (= (.get w.positions cover) crate))
      "The cover is over the sheet. You can't see either panel."
    (in "turn-fold" w.story)
      "The gray panel faces out from the folded sheet. The white panel is inside."
    (in "mount-fold" w.story)
      "The folded sheet stands on the low stand. Its white panel faces out; the gray panel is inside."
    (in "mount-board" w.story)
      "The sheet is open on the tall board. Both the white and gray panels face out."
    (in "fold-test" w.story)
      "The sheet is folded on the crate. The white panel is on top; the gray panel is inside."
    (= (.get w.positions sheet) "pack")
      "You're holding the open sheet. Its white and gray panels are side by side."
    True
      "The open sheet has a white panel and a gray panel side by side."))

(defn show-plan [w]
  (cond
    (in "fold-end" w.story)
      "The folded sheet stands with its gray panel facing out. Sid has shown how a turn changes the view."
    (in "board-end" w.story)
      "The open sheet is on the tall board, with both panels facing out."
    (in "turn-fold" w.story)
      "Sid has turned the folded sheet to show gray. He still wants to try the close view."
    (in "mount-fold" w.story)
      "The folded sheet is on the low stand. Sid plans to turn it."
    (in "mount-board" w.story)
      "The open sheet is on the tall board. Lise wants to try the view from farther away."
    (in "choose-fold" w.story)
      "Sid chose a close show with the fold. The sheet has not been moved to the stand yet."
    (in "choose-board" w.story)
      "Sid chose the tall board. The sheet has not been moved to it yet."
    (in "compare" w.story)
      "Sid has two ideas: open the sheet on the tall board, or show its two panels one at a time on the low stand."
    True
      "Sid hasn't settled on a show yet."))

(defn sid-guess [w]
  (if (in "fold-test" w.story)
    "Sid thought the gray part of his drawing had gone. Lise found it inside the fold."
    "Sid hasn't made his guess about the fold yet."))

(defn distance-view [w]
  (if (in "distance" w.story)
    "From farther along the pavement, Lise couldn't make out the small panel on the crate. Then the cover fell over the sheet."
    "Lise hasn't tried the view from farther along the pavement yet."))

(setv story-type
  (connected-story
    "Ginger's Missing Gray"
    road.id
    "A sheet of paper lifts at one corner on Acorn Row. Sid has drawn Ginger on it, white in front and gray at the back, and a breath of wind is about to take it off his crate. Lise reaches toward the other corner. Ginger stands beside her in its blue collar, watching. Sid's tall board and low stand wait on the pavement."
    "Save Sid's drawing and help him make a show from the part that seems to go missing."
    {"board-end" #("both-panels" "The open drawing stays on the tall board, where both panels face the street.")
     "fold-end" #("turning-panel" "The folded drawing stays on the low stand, with its gray panel facing out.")}
    #(
      (Beat "catch" "steady-sheet" sid.id
        "You catch the lifting corner before the paper can sail off the crate. Sid takes the other edge, then lets you hold the open sheet. Two panels meet at a pencil line: one white, one gray. ‘That's Ginger going past,’ he says. The paper gives a little snap in your hands, and Ginger's ears lift at the sound."
        "You caught Sid's open drawing and hold it."
        :reveal #(#(sheet "pack"))
        :pattern "steady the sheet with ?thing")

      (Beat "design" "hear-design" sid.id
        "Sid points to the pencil line without taking the sheet. ‘First the white comes by, then the gray. I wanted it to look as if Ginger had turned.’ Lise smiles. ‘A turn can change what you see without changing the wood,’ she says, then taps the air above his paper. ‘Or the paper, I think.’ Sid wants a little show for people on the pavement."
        "Sid explained the two panels of his drawing."
        :after #("catch")
        :pattern "hear the plan from ?thing")

      (Beat "fold-test" "try-fold" sid.id
        "Sid asks for the sheet and folds it along the pencil line. You help him lay it on the crate, white side up. He squints. ‘Oh. The gray is gone. I must have rubbed it off.’ Lise reaches for the edge, but waits for him to see what he has done. The gray panel is inside the fold, out of sight."
        "Sid folded the sheet and thought the hidden gray was a lost drawing."
        :after #("design")
        :carry #(sheet)
        :reveal #(#(sheet crate))
        :pattern "try the fold with ?thing")

      (Beat "find-gray" "find-gray" lise.id
        "Lise lifts just the edge of the fold, enough for you and Sid to see gray between the folded parts. She lets the edge settle again. ‘There it is,’ she says. Sid gives a short laugh. ‘I was ready to draw it all over again.’ The sheet remains folded, with white on top; finding the gray hasn't opened it for a show."
        "Lise found the gray panel inside the fold."
        :after #("fold-test")
        :pattern "find the gray with ?thing")

      (Beat "distance" "test-distance" sid.id
        "Lise walks a little way along the pavement while Sid stays by the crate. From there she can see the white patch, but not the small pencil line that tells her it is a folded drawing. ‘It looks like one plain piece,’ she calls. A breeze tips the card cover over the crate and across the sheet. Now neither panel can be seen."
        "The distant view was unclear, and the cover fell over the sheet."
        :after #("find-gray")
        :reveal #(#(cover crate))
        :pattern "test the distance with ?thing")

      (Beat "clear-cover" "lift-cover" lise.id
        "You lift the card cover off the crate while Lise steadies its edge. The folded sheet is still underneath, white side up. You set the cover beside the crate, where it no longer hides the paper. ‘That was a good test of the cover, anyway,’ Lise says. Sid smiles, though he keeps one hand near the sheet when the air moves."
        "You moved the cover off the drawing."
        :after #("distance")
        :reveal #(#(cover road.id))
        :pattern "lift the cover with ?thing")

      (Beat "compare" "weigh-views" sid.id
        "Sid holds a hand above the folded paper. ‘I could open it on the tall board so both colors show from farther away. Or I could stand it on the low stand and turn it for people who come close.’ Lise likes the clear view; Sid likes the surprise of the turn. Neither touches the drawing while you help them weigh the two ideas."
        "Sid compared an open distant view with a close turning show."
        :after #("clear-cover")
        :pattern "weigh the views with ?thing")

      (Beat "choose-board" "choose-board" sid.id
        "You suggest the tall board, and Sid nods. ‘Both colors at once, then. People won't have to guess what went missing.’ Lise offers to hold the board while you and Sid open the paper. The decision hasn't moved anything: the sheet is still folded on the crate, and the board is still waiting beside it."
        "Sid chose to open the sheet on the tall board."
        :after #("compare")
        :group "show-choice"
        :pattern "choose the tall view with ?thing")

      (Beat "mount-board" "mount-board" lise.id
        "Lise holds the tall board steady. You lift the folded sheet from the crate, and Sid opens it along the pencil line. Together you set it on the board with both panels facing the pavement. White and gray sit side by side again. Ginger turns its head at the rustle; Sid grins at the real dog and then at his drawing."
        "You and Sid opened the sheet on the tall board."
        :after #("choose-board")
        :reveal #(#(sheet board))
        :pattern "mount the open sheet with ?thing")

      (Beat "far-test" "try-far-view" lise.id
        "Lise goes a little way along the pavement again and looks back. ‘I can see both blocks of color now,’ she calls. Sid stands by the board, watching her rather than covering either panel with his hand. From close up, the pencil line is plain too. He had wanted a turn, but he likes the way the two colors meet."
        "Lise saw both panels from farther along the pavement."
        :after #("mount-board")
        :pattern "try the far view with ?thing")

      (Beat "board-end" "finish-board" sid.id
        "Sid steps back from the board and gives the drawing a small bow. ‘Ginger before and after the turn,’ he says, pointing first to white and then to gray. Lise laughs at his bow and gives one of her own. The paper stays open on the board; the empty crate and its cover are beside the little show."
        "The open drawing remains on the tall board."
        :after #("far-test")
        :pattern "finish the tall show with ?thing")

      (Beat "choose-fold" "choose-fold" sid.id
        "You suggest keeping the fold, and Sid's face lights up. ‘Come close, see white, then see gray. That's a better surprise.’ Lise agrees to help him use the low stand, though she points out that people farther away may miss the change. Sid accepts that. The folded sheet is still on the crate; choosing hasn't put it on the stand."
        "Sid chose a close show with the folded sheet."
        :after #("compare")
        :group "show-choice"
        :pattern "choose the turning view with ?thing")

      (Beat "mount-fold" "mount-fold" lise.id
        "You lift the folded sheet from the crate while Lise holds the low stand. Sid sets the paper upright on it, white panel facing the place where a viewer can stand. The gray panel stays inside. ‘Don't turn it yet,’ he says, holding up a finger. He wants you to see the first part before he changes the view."
        "You and Sid set the folded sheet on the low stand."
        :after #("choose-fold")
        :reveal #(#(sheet stand))
        :pattern "mount the folded sheet with ?thing")

      (Beat "turn-fold" "turn-fold" sid.id
        "Sid turns the folded sheet on the stand so that gray faces you instead of white. The paper gives a soft crackle. ‘There! It didn't go anywhere after all.’ Lise leans down for the close view and sees the change. The sheet stays on the stand, still folded, with its white panel now inside and the gray panel out."
        "Sid turned the folded sheet to show gray."
        :after #("mount-fold")
        :pattern "turn the folded sheet with ?thing")

      (Beat "close-test" "try-close-view" lise.id
        "Lise moves a step back, then comes close again. From farther away, the low stand is hard to see past the crate; close to it, the gray panel is plain. ‘I'll tell people where to stand,’ she says. Sid tries a quiet voice for his show: ‘First white, then gray.’ He leaves the sheet with gray facing out."
        "Lise found a close place from which to see the gray panel."
        :after #("turn-fold")
        :pattern "try the close view with ?thing")

      (Beat "fold-end" "finish-fold" sid.id
        "Sid gives a bow to Ginger, whose long tail gives a slow movement beside Lise. ‘You were my idea,’ he tells it. Lise takes the place she chose for a viewer, and Sid points to the gray panel now facing her. He doesn't turn the paper again. The folded drawing remains on the low stand, ready for another close look."
        "The folded drawing remains on the low stand with gray facing out."
        :after #("close-test")
        :pattern "finish the turning show with ?thing")

      (Beat "ginger-colors" "ask-colors" lise.id
        "Lise points out Ginger's short coat: white at the front, gray at the back. ‘Sid saw the difference when it walked past him,’ she says. Ginger looks up at her voice, brown eyes bright. ‘It doesn't have to stand still for us. He's made his own drawing, and we can look at that as long as we like.’"
        "Lise described Ginger's colors and Sid's idea."
        :pattern "ask ?thing about ginger")

      (Beat "turner-talk" "talk-turning" lise.id
        "Lise rubs a thumb along the edge of the tall board. She works as a turner at Acorn Woodshop, and likes watching a shape change as it turns. ‘Sometimes a mark is still there, only on the other side,’ she says. ‘Paper isn't wood, of course. But Sid's line gives his drawing a side to turn around.’"
        "Lise compared the fold in the drawing with a turn."
        :pattern "talk about turning with ?thing")

      (Beat "panel-talk" "ask-panels" sid.id
        "Sid explains that the pencil line is part of his drawing, not a mark on Ginger. ‘I wanted a place where the two colors could meet,’ he says. He holds two fingers together and then parts them. ‘You can show them together, or hide one and show it later.’ Lise says she likes being able to see his thinking."
        "Sid explained why he drew the line between the panels."
        :after #("design")
        :pattern "ask ?thing about the pencil line")

      (Beat "guess-talk" "ask-guess" sid.id
        "‘I really thought I'd rubbed the gray away,’ Sid says. ‘I saw white and stopped looking.’ He makes a face at his own mistake, then laughs. Lise reminds him that lifting the edge gave them a way to find out. Sid says he wants the surprise to be part of the show, not a reason to draw the panel again."
        "Sid recalled his mistake about the hidden gray."
        :after #("fold-test")
        :pattern "ask ?thing about his guess")

      (Beat "cover-talk" "ask-cover" lise.id
        "Lise remembers the card cover tipping over the crate during the distant test. ‘For a moment I couldn't see the drawing at all,’ she says. ‘That was different from seeing only the white side of the fold.’ Sid nods. He had been near the crate and heard the card fall before he saw what it had covered."
        "Lise and Sid described the cover falling during the test."
        :after #("distance")
        :pattern "ask ?thing about the falling cover")
    )
    :rooms [road.id home.id]
    :closed [home.id]
    :cast {lise.id road.id sid.id road.id ginger.id road.id}
    :props {sheet crate crate road.id cover road.id board road.id stand road.id}
    :local {
      sheet (Entity "item" "the drawing sheet" #("sheet" "drawing")
              "Sid's paper drawing has two panels and a pencil line.")
      crate (Entity "feature" "the crate" #("crate")
              "A low crate used for Sid's paper.")
      cover (Entity "feature" "the card cover" #("cover" "card")
              "A light card cover, large enough to cover the sheet on the crate.")
      board (Entity "feature" "the tall board" #("board")
              "Sid's tall board has room for the open sheet.")
      stand (Entity "feature" "the low stand" #("stand")
              "Sid's low stand can support the folded sheet upright.")}
    :details {
      road.id "The paved walk on Acorn Row has room for Sid's small show."
      home.id "25 Acorn Row has a green-trimmed door."
      ginger.id "Ginger is a small dog with a short coat, brown eyes, a long tail and a blue collar."
      lise.id "Lise Clay has a quick smile and a low voice."
      sid.id "Sid Clay has brown curls and a quiet voice."}
    :aliases {lise.id #("lise") sid.id #("sid") ginger.id #("ginger")}
    :fixtures [ginger.id sheet crate cover board stand]
    :open-holders {crate "on" board "on" stand "on"}
    :holder-covers {crate cover}
    :answers {
      "where is the sheet" sheet-place
      "where is the cover" cover-place
      "what can be seen on the sheet" sheet-view
      "what is the plan for the show" show-plan
      "what did sid think" sid-guess
      "what did lise see from farther away" distance-view}
    :village v))

(setv view-question "what can be seen on the sheet"
      common #("steady the sheet with sid"
               view-question
               "hear the plan from sid"
               view-question
               "try the fold with sid"
               view-question
               "find the gray with lise"
               view-question
               "test the distance with sid"
               view-question
               "lift the cover with lise"
               view-question
               "weigh the views with sid"
               view-question)
      board-route #("choose the tall view with sid"
                    view-question
                    "mount the open sheet with lise"
                    view-question
                    "try the far view with lise"
                    view-question
                    "finish the tall show with sid")
      fold-route #("choose the turning view with sid"
                   view-question
                   "mount the folded sheet with lise"
                   view-question
                   "turn the folded sheet with sid"
                   view-question
                   "try the close view with lise"
                   view-question
                   "finish the turning show with sid")
      optional-common #("steady the sheet with sid"
                        "ask lise about ginger"
                        "talk about turning with lise"
                        "hear the plan from sid"
                        "ask sid about the pencil line"
                        "try the fold with sid"
                        "find the gray with lise"
                        "test the distance with sid"
                        "lift the cover with lise"
                        "ask lise about the falling cover"
                        "weigh the views with sid"
                        "ask sid about his guess"))

(setv walkthroughs
  {"board-end" (+ common board-route)
   "fold-end" (+ common fold-route)})

(setv optional-walkthroughs
  {"board-end" (+ optional-common board-route)
   "fold-end" (+ optional-common fold-route)})
