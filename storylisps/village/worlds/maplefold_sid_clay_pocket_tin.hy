"Sid makes a little show with a sheet from his pocket tin."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      tin (v.fact "sid-clay-pocket-tin")
      sid (v.fact "sid-clay")
      lise (v.fact "lise-clay")
      home (v.fact "maplefold-25-acorn-row")
      street (v.fact "acorn-row")
      tray "sid-show-tray"
      rail "sid-show-rail"
      board "sid-show-board"
      screen "sid-show-screen"
      mat "sid-show-mat"
      sheet "sid-show-sheet"
      chalk "sid-show-chalk"
      dots "sid-show-dots")

(assert (= (tin.attribute "base") "tin"))
(assert (and (= (tin.one "owner") sid.id)
             (tin.allowed? "shift" sid.id)))
(assert (and (= (get sid.fields "pronouns") "he")
             (= (get lise.fields "pronouns") "she")))
(assert (and (= (get home.fields "access") "family")
             (= (tin.one "kept-at") home.id)))
(assert (and (= (street.attribute "access") "open")
             (= (home.one "street") street.id)))

(setv entry-room street.id
      anchor-facts #("sid-clay-pocket-tin" "sid-clay" "lise-clay"
                     "maplefold-25-acorn-row" "acorn-row"))

(defn tin-place [w] (at-item w tin.id))
(defn sheet-place [w] (at-item w sheet))
(defn screen-place [w] (at-item w screen))

(defn sheet-face [w]
  (cond
    (not (in "open-tin" w.story))
      "The sheet is still inside the closed tin, so neither side is showing."
    (in "fold-sheet" w.story)
      "The sheet is folded across the dots. Its plain outside is showing, and the dots are inside the fold."
    (in "turn-back" w.story)
      "The side with three blue dots is showing."
    (in "turn-sheet" w.story)
      "The plain side is showing. The three blue dots are on the other side."
    True "The side with three blue dots is showing."))

(defn show-plan [w]
  (cond
    (in "fold-end" w.story)
      "Sid has shown Lise the folded sheet on the rail. The dots are inside the fold."
    (in "flat-end" w.story)
      "Sid's sheet is flat on the board, beside the larger chalk dots."
    (in "stand-fold" w.story)
      "The folded sheet is on the rail. Lise has not yet been invited closer for the show."
    (in "draw-dots" w.story)
      "The sheet and three larger chalk dots are on the board."
    (in "mount-flat" w.story)
      "The sheet is on the board, but the larger chalk dots have not been drawn yet."
    (in "fold-sheet" w.story)
      "The sheet is folded on the tray; it has not yet been stood on the rail."
    (in "choose-fold" w.story)
      "Sid has chosen a close show with a fold. The sheet has not been folded yet."
    (in "choose-flat" w.story)
      "Sid has chosen a flat show with larger chalk dots. The sheet has not been moved to the board yet."
    (in "compare-shows" w.story)
      "Sid has two ideas: a close show with a fold, or a flat show with larger chalk dots."
    True "Sid has not yet settled on a way to show the pattern."))

(defn lise-view [w]
  (cond
    (in "test-big" w.story)
      "Lise saw the larger chalk dots from a few paces away. The sheet remains on the board beside them."
    (in "draw-dots" w.story)
      "The larger dots are on the board, but Lise has not yet tested them from a few paces away."
    (in "invite-close" w.story)
      "Lise came close to the rail and saw the plain outside of the folded sheet."
    (in "stand-fold" w.story)
      "The folded sheet is on the rail. Lise has not yet come close for the show."
    (in "distant-view" w.story)
      "Earlier, Lise tried to see the little sheet from a few paces away. She could not make out its small pattern."
    True "Lise has not yet tried to make out the sheet from a few paces away."))

(defn chalk-place [w]
  (if (in "draw-dots" w.story)
      "The chalk and three large chalk dots are on the board."
      "The chalk is on the tray. There are no large chalk dots on the board yet."))

(setv story-type
  (connected-story
    "Sid and the Vanishing Three"
    street.id
    "A soft rattle comes from Sid's red pocket tin. He gives it a shake, hoping to see the pattern he wants for a little show, but it does not appear. Lise waits a few paces away on Acorn Row. A tray, a low board, a standing rail and a small screen are ready beside the path. Sid wants a surprise; Lise wants to be able to see it."
    "Help Sid find his pattern and make a show Lise can see."
    {"fold-end" #("folded-show" "The folded sheet stays on the rail, with its dots hidden inside.")
     "flat-end" #("wide-show" "The sheet and the larger chalk dots stay on the board.")}
    #(
      (Beat "tip-tin" "tip-tin" sid.id
        "Sid tips the closed tin toward Lise. It gives a small rattle, but no blue dots appear. He tips it farther and catches it before it slips from his hand. ‘I thought the pattern might show through,’ he says, with a quick smile that disappears as he turns the plain tin over. Lise shades her eyes. ‘All I can see is red.’"
        "Sid tried to show the pattern through the closed tin; it did not appear."
        :pattern "tip the tin with ?thing")

      (Beat "set-tin" "set-tin" sid.id
        "You steady the little tray while Sid sets his tin on it. The tin makes a light tap against the wood. He leaves it closed for a moment, with its round edge toward you. ‘I keep it at home on a shelf,’ he says. ‘I brought it out myself for this.’ Lise leans forward, but the red outside gives nothing away."
        "Sid moved his tin from his hand to the tray."
        :after #("tip-tin") :reveal #(#(tin.id tray))
        :pattern "set the tin with ?thing")

      (Beat "open-tin" "open-tin" sid.id
        "Sid opens his tin and takes out a small sheet of paper. He lays it on the tray, blue side up: three dots make a crooked triangle. ‘There you are,’ he says. The paper has a crisp edge and a small crease from being inside the tin. Lise laughs. ‘That is a much better place to look than the outside.’"
        "Sid took the sheet from the tin and laid it on the tray."
        :after #("set-tin") :reveal #(#(sheet tray))
        :pattern "open the tin with ?thing")

      (Beat "turn-sheet" "turn-sheet" sid.id
        "You turn the sheet over on the tray. The dots disappear, leaving a plain white side. Sid blinks. ‘I thought they were on both sides. Did I lose them?’ He reaches toward the edge, then waits for you to look. Lise says she saw the blue dots before the turn. The sheet itself has not left the tray."
        "The turn put the plain side up; Sid discovered his mistake."
        :after #("open-tin") :pattern "turn the sheet with ?thing")

      (Beat "distant-view" "distant-view" lise.id
        "Lise stands a few paces back and looks toward the tray. ‘I can see the paper, but I can't make out a little pattern from here,’ she says. Sid holds up three fingers to tell her what he had drawn. She shakes her head. ‘That tells me what to expect. It isn't the same as seeing it for myself.’"
        "Lise tried the distant view and could not make out the small pattern."
        :after #("turn-sheet") :pattern "ask ?thing what she can see")

      (Beat "turn-back" "turn-back" sid.id
        "At Sid's nod, you turn the sheet back. The three blue dots are still there, just where he drew them. He lets out a breath and puts a finger beside the lowest dot without covering it. ‘I didn't lose them after all. I only turned them away.’ Lise comes near enough to see, then steps back again to give you room."
        "The turn back showed the original dots."
        :after #("distant-view") :pattern "turn back the sheet with ?thing")

      (Beat "compare-shows" "compare-shows" sid.id
        "Sid looks from the rail to the board. ‘I could fold the dots inside and ask Lise to come close. Then she could see them disappear when I unfold it and fold it again.’ Lise points at the chalk. ‘Or leave the sheet flat and draw the dots bigger for me.’ Sid likes both ideas. He asks you which show to make."
        "Sid offered a close folding show or a flat show with larger chalk dots."
        :after #("turn-back") :pattern "compare the shows with ?thing")

      (Beat "choose-fold" "choose-fold" sid.id
        "‘The fold,’ you say. Sid's quick smile returns. ‘Then Lise gets the surprise up close.’ He points to the standing rail as a place for the paper once it is folded. Lise agrees to come near when the show is ready. For now, the sheet remains flat on the tray, with its three dots showing."
        "Sid chose the folding show; the sheet is still flat on the tray."
        :after #("compare-shows") :group "show-choice"
        :pattern "choose the fold with ?thing")

      (Beat "fold-sheet" "fold-sheet" sid.id
        "You fold the sheet across the blue dots while Sid holds the far edge steady. The crease makes a faint crisp sound. When you press the two sides together, the plain outside faces up and the dots are inside. Sid peers at it. ‘Now it really does look as if they've gone. Don't unfold it until Lise is close.’"
        "The sheet was folded on the tray with the dots inside."
        :after #("choose-fold") :pattern "fold the sheet with ?thing")

      (Beat "stand-fold" "stand-fold" sid.id
        "Sid keeps the rail steady while you lift the folded sheet from the tray and stand it on the rail. Its two edges open just enough to hold it up, but the dots stay inside. A breeze moves one corner; Sid adjusts the sheet until it rests again. ‘That's our little curtain,’ he says. The tray is clear of paper."
        "The folded sheet moved from the tray to the rail."
        :after #("fold-sheet") :reveal #(#(sheet rail))
        :pattern "stand the fold with ?thing")

      (Beat "invite-close" "invite-close" lise.id
        "You invite Lise closer. She comes to the rail and bends to look at the plain outside of the fold. ‘No blue from here,’ she says. Sid grins but keeps his hands beside the paper. Lise points to the crease. ‘I can see where you might have hidden something. I still want to know what happens when it opens.’"
        "Lise came close and saw the plain outside of the folded sheet."
        :after #("stand-fold") :pattern "invite ?thing closer")

      (Beat "show-fold" "show-fold" sid.id
        "Sid opens the fold for Lise. The three dots appear between his fingers, and she gives a low, pleased laugh. He folds the sheet again and stands it back on the rail, plain outside. ‘Gone once more,’ he says. Lise points to the crease. ‘I know where they are now, but I like seeing them come back.’"
        "Sid opened the fold for Lise and returned it folded to the rail."
        :after #("invite-close") :pattern "show the fold with ?thing")

      (Beat "fold-end" "finish-fold" lise.id
        "Lise gives Sid a little clap. ‘From back there I would have missed the dots, but close up I saw the whole trick.’ Sid gives a bow over the rail and nearly laughs before he is upright again. The folded paper stays where he stood it. ‘Next time,’ he says, ‘I might try making them disappear without using the tin at all.’"
        "Lise saw the close folding show; the folded sheet remains on the rail."
        :after #("show-fold") :pattern "finish the fold show with ?thing")

      (Beat "choose-flat" "choose-flat" sid.id
        "‘The big dots,’ you say. Sid looks at the board, then at his little sheet. ‘All right. They can be the same pattern, only big enough for Lise to see from back there.’ Lise offers to watch while you make them. Nobody has moved the sheet yet; it is still flat on the tray."
        "Sid chose the flat show; the sheet is still on the tray."
        :after #("compare-shows") :group "show-choice"
        :pattern "choose the big dots with ?thing")

      (Beat "mount-flat" "mount-flat" sid.id
        "You lift the sheet from the tray and lay it flat on the low board, blue dots up. Sid holds one edge while you smooth the crease with your hand. The little triangle is easy to see close by, but it takes up only a corner of the board. ‘There's room for a much bigger one,’ Lise says."
        "The flat sheet moved from the tray to the board."
        :after #("choose-flat") :reveal #(#(sheet board))
        :pattern "lay the sheet out with ?thing")

      (Beat "draw-dots" "draw-dots" lise.id
        "Lise passes you the chalk from the tray. With Sid's sheet beside your hand, you draw three large blue dots on the board, keeping the same crooked triangle. A little chalk dust settles along the edge. Sid checks each dot against the sheet. ‘The low one goes there. Yes!’ You leave the chalk on the board beside the two patterns."
        "The visitor drew large chalk dots on the board beside Sid's sheet."
        :after #("mount-flat") :reveal #(#(dots board) #(chalk board))
        :pattern "draw the big dots with ?thing")

      (Beat "test-big" "test-big" lise.id
        "Lise walks back a few paces and turns toward the board. ‘Three blue dots,’ she calls. ‘One low, two high, and the top isn't quite straight.’ Sid compares them with his sheet and gives her a thumbs up. She comes back with a smile. The chalk is larger than the paper pattern, but its crooked shape is still there."
        "Lise saw the large chalk pattern from a few paces away."
        :after #("draw-dots") :pattern "test the big dots with ?thing")

      (Beat "flat-end" "finish-flat" sid.id
        "Sid stands beside the board and points to the small triangle, then the big one. Lise can step back and still see what he is showing. ‘I thought small was enough,’ Sid says, ‘but the big one looks good too.’ He leaves the sheet beside the chalk dots and asks Lise which dot she would draw first."
        "The flat sheet and large chalk pattern remain on the board."
        :after #("test-big") :pattern "finish the big dot show with ?thing")

      (Beat "shift-screen" "shift-screen" lise.id
        "Lise notices you looking past the small screen toward the tray. ‘Let's get a clearer view,’ she says. You help her lift the screen and rest it on the side mat, out of the way of the tray. It gives a wooden clack as it settles. She steps back to her place and looks again, with nothing to duck around."
        "The visitor and Lise moved the screen onto the side mat."
        :after #("tip-tin") :reveal #(#(screen mat))
        :pattern "shift the screen with ?thing")

      (Beat "tin-story" "tell-tin" sid.id
        "Sid traces an oval in the air with one finger. ‘It's my pocket tin. It fits my hand, and the edge is round. I keep it on a shelf at home, but sometimes I bring it out with something inside.’ He smiles. ‘The outside is plain, so I can surprise someone. Please ask me before borrowing it.’"
        "Sid explained why he likes his plain pocket tin."
        :pattern "ask ?thing about his tin")

      (Beat "lise-work" "tell-work" lise.id
        "Lise taps the wooden rail and listens to its small, hollow sound. ‘I work at the woodshop,’ she says. ‘When I make a turn, I like to see what the shape does from more than one side.’ She moves her hand around the rail without touching the paper. ‘A change of view can make a familiar thing look quite new.’"
        "Lise described how she looks at a shape from different sides."
        :pattern "ask ?thing about her work")

      (Beat "dot-story" "tell-dots" sid.id
        "‘I drew the dots this morning,’ Sid says. ‘I meant them to be a neat triangle, but the last one went a little low.’ He holds three fingers in the air, one lower than the others. ‘I liked it better that way. It looks as if it might tip over, even when the paper is lying quite still.’"
        "Sid explained the crooked pattern he drew."
        :after #("open-tin") :pattern "ask ?thing about his dots")
    )
    :rooms [street.id home.id]
    :closed [home.id]
    :cast {sid.id street.id lise.id street.id}
    :props {tin.id sid.id tray street.id rail street.id board street.id
            screen street.id mat street.id sheet None chalk tray dots None}
    :local {
      tray (Entity "feature" "the wooden tray" #("tray")
             "A small wooden tray with a flat top.")
      rail (Entity "feature" "the standing rail" #("rail")
             "A low standing rail with a narrow top.")
      board (Entity "feature" "the low board" #("board")
              "A low board with a broad, dark face.")
      screen (Entity "feature" "the small screen" #("screen")
               "A small wooden screen, light enough for two people to shift.")
      mat (Entity "feature" "the side mat" #("mat")
            "A flat mat beside the path.")
      sheet (Entity "feature" "the small sheet" #("sheet" "paper")
              "A small sheet of paper. One side has three blue dots; the other side is plain.")
      chalk (Entity "feature" "the blue chalk" #("chalk")
              "A short piece of blue chalk.")
      dots (Entity "feature" "the large chalk dots" #("large dots" "chalk dots")
             "Three large blue chalk dots in a crooked triangle.")}
    :details {tin.id "Sid's small red pocket tin has a plain face and a rounded edge."
              street.id "The paved path runs along Acorn Row, beside a low curb."
              sid.id "Sid has brown curls and a quick smile."
              lise.id "Lise wears wire glasses and speaks in a low voice."}
    :aliases {sid.id #("sid") lise.id #("lise") tin.id #("tin" "pocket tin")}
    :fixtures [tin.id tray rail board screen mat sheet chalk dots]
    :open-holders {tray "on" rail "on" board "on" mat "on"}
    :answers {"where is sids tin" tin-place
              "where is the sheet" sheet-place
              "where is the screen" screen-place
              "which side is showing" sheet-face
              "what is the show plan" show-plan
              "what has lise noticed" lise-view
              "where is the chalk" chalk-place}
    :village v))

(setv common
  #("tip the tin with sid"
    "where is sids tin"
    "set the tin with sid"
    "where is sids tin"
    "where is the sheet"
    "open the tin with sid"
    "where is the sheet"
    "which side is showing"
    "turn the sheet with sid"
    "which side is showing"
    "ask lise what she can see"
    "which side is showing"
    "turn back the sheet with sid"
    "which side is showing"
    "compare the shows with sid"))

(setv fold-route
  #("choose the fold with sid"
    "which side is showing"
    "fold the sheet with sid"
    "which side is showing"
    "where is the sheet"
    "stand the fold with sid"
    "where is the sheet"
    "invite lise closer"
    "show the fold with sid"
    "finish the fold show with lise"))

(setv flat-route
  #("choose the big dots with sid"
    "where is the sheet"
    "lay the sheet out with sid"
    "where is the sheet"
    "where is the chalk"
    "draw the big dots with lise"
    "where is the chalk"
    "test the big dots with lise"
    "finish the big dot show with sid"))

(setv walkthroughs
  {"fold-end" (+ common fold-route)
   "flat-end" (+ common flat-route)})

(setv optional-common
  #("tip the tin with sid"
    "ask sid about his tin"
    "ask lise about her work"
    "where is the screen"
    "shift the screen with lise"
    "where is the screen"
    "where is sids tin"
    "set the tin with sid"
    "where is sids tin"
    "where is the sheet"
    "open the tin with sid"
    "where is the sheet"
    "ask sid about his dots"
    "which side is showing"
    "turn the sheet with sid"
    "which side is showing"
    "ask lise what she can see"
    "which side is showing"
    "turn back the sheet with sid"
    "which side is showing"
    "compare the shows with sid"))

(setv optional-walkthroughs
  {"fold-end" (+ optional-common fold-route)
   "flat-end" (+ optional-common flat-route)})
