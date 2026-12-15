"An unfinished drawing and a borrowed ruler on Birch Walk."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      oona (v.fact "oona-bell")
      lee (v.fact "lee-bell")
      mae (v.fact "mae-cole")
      iona (v.fact "iona-bell")
      home (v.fact "birchfield-21-birch-walk")
      street (v.fact "birch-walk")
      rise (v.fact "kite-rise"))

(assert (= (get oona.fields "pronouns") "she"))
(assert (and (= (get lee.fields "pronouns") "they")
             (in lee.id (oona.targets "sibling"))))
(assert (and (= (get mae.fields "pronouns") "she")
             (in mae.id (iona.targets "neighbor"))))
(assert (and (= (get home.fields "access") "family")
             (= (home.one "street") street.id)))
(assert (and (= (street.attribute "access") "open")
             (in rise.id (street.targets "joins"))))

(setv entry-room street.id
      anchor-facts #("oona-bell" "lee-bell" "mae-cole" "iona-bell"
                     "birchfield-21-birch-walk" "birch-walk" "kite-rise")
      board "oona-line-board"
      sheet "oona-line-sheet"
      ruler "oona-line-ruler"
      strip "oona-line-strip"
      smudge "oona-line-smudge"
      crease "oona-line-crease"
      line "oona-line-finished")

(defn everything [w]
  (+ (at-item w ruler) " " (at-item w sheet) " " (at-item w strip) " "
     (cond
       (= (.get w.positions sheet) oona.id)
       "Oona holds the sheet; the marks on it are hidden from you."
       (in "strip-line" w.story)
       "The first smudge and the new line are visible on the sheet."
       (in "ruler-line" w.story)
       "The first smudge and the new line are visible on the sheet."
       (in "quick-line" w.story)
       "The first smudge is visible on the sheet; there is no finished line yet."
       True
       "The sheet has no new line or smudge yet.")))

(defn first-line [w]
  (cond
    (in "strip-line" w.story)
    "The quick try left a smudge. Oona later drew a line beside the folded strip."
    (in "ruler-line" w.story)
    "The quick try left a smudge. Oona later drew a line beside the ruler."
    (in "quick-line" w.story)
    "Oona tried the quick idea. The ruler slipped and left a smudge, not a finished line."
    True
    "Oona has not tried the quick line yet."))

(defn mae-agreement [w]
  (cond
    (in "more-time" w.story)
    "Mae agreed that Oona could keep the ruler until the line was drawn, then return it."
    (in "return-choice" w.story)
    "Oona chose to return the ruler now. Mae has not agreed to more time."
    True
    "Mae wants the ruler back for her card. No new time has been agreed."))

(defn lee-witness [w]
  (if (in "quick-line" w.story)
    "Lee saw the ruler slip during the quick try. That was earlier; it does not tell you where the ruler is now."
    "Lee has not yet seen the quick try."))

(defn oona-plan [w]
  (cond
    (in "strip-end" w.story)
    "Oona has a line on the sheet, with the folded strip still beside it."
    (in "ruler-end" w.story)
    "Oona has drawn her line and holds the sheet."
    (in "return-choice" w.story)
    "Oona chose to return the ruler and try the spare strip."
    (in "more-time" w.story)
    "Oona has agreed to return the ruler after drawing her line."
    True
    "Oona wants a straight line for her paper game."))

(setv story-type
  (connected-story
    "Oona and the Crooked First Line"
    street.id
    "A ruler flies sideways across a drawing board on Birch Walk. Oona catches it before it reaches the curb. ‘Oh! That isn't even my line,’ she says. She has borrowed the ruler from Mae, who needs it back for a card. Lee holds a sheet in place while Oona considers the blank space. The three are outside, where the paved walk has room for their small board."
    "Help Oona draw a line and settle what happens to Mae's borrowed ruler."
    {"strip-end" #("line-with-strip" "The sheet stays on the board with its folded paper edge; Mae has her ruler.")
     "ruler-end" #("line-with-ruler" "Oona holds her marked sheet; Mae has her ruler back.")}
    #(
      (Beat "hear-oona" "hear-oona" oona.id
        "Oona points to the blank sheet. ‘I want a long straight line, then Lee and I can make a paper game on either side of it.’ Her voice is soft, but her finger makes a firm path through the air. She sets the borrowed ruler on the board again. Mae waits beside them, with a small card held against her coat."
        "Oona wants a straight line for a paper game."
        :pattern "ask ?thing about the paper")

      (Beat "quick-line" "quick-line" oona.id
        "You suggest sliding the ruler while Oona draws. ‘I don't think it'll stay straight,’ she says, but she tries a short stroke. The ruler slips under her hand, and the chalk makes a pale smudge instead of the line she wanted. She stops. The ruler is still on the board. Lee lifts their hand from the sheet and gives you a rather pointed look."
        "The quick try failed and left a smudge."
        :after #("hear-oona")
        :reveal #(#(smudge sheet))
        :pattern "try a quick line with ?thing")

      (Beat "hear-lee" "hear-lee" lee.id
        "‘The paper moved too,’ Lee says. They press two fingers near its corner to show you where it lifted. ‘I want a game with room for both of us, not a line that goes off the edge.’ Oona looks at the smudge and then at you. ‘We can draw beside that,’ she says. Lee agrees, if the next edge stays still."
        "Lee noticed the paper lift during the first try."
        :after #("quick-line")
        :pattern "ask ?thing about the slip")

      (Beat "find-strip" "find-strip" lee.id
        "Lee reaches into their bag and finds a spare strip of paper. They lay it on the board beside the sheet. It is longer than the space Oona wants to mark, but it bends when Lee picks up one end. ‘Maybe a fold would make it stand up to the chalk,’ they say. Oona taps the strip and waits for Mae to answer."
        "Lee found a spare paper strip."
        :after #("hear-lee")
        :reveal #(#(strip board))
        :pattern "find a spare edge with ?thing")

      (Beat "compare-time" "compare-time" mae.id
        "Mae holds up her card. ‘I need the ruler back for a straight fold. I said Oona could use it until now, and now has come.’ She looks at the strip. ‘You could return my ruler and try that. Or you can ask me for a little more time. Please ask before you carry on with mine.’ Oona considers the board without moving either edge."
        "Mae offered a return or a request for more time."
        :after #("find-strip")
        :pattern "compare the two edges with ?thing")

      (Beat "return-choice" "return-choice" oona.id
        "‘Let's give it back now,’ Oona says. She touches the spare strip, then looks at Lee. ‘Will you help me fold this one? I still want my game.’ Mae smiles and holds out her free hand, but Oona does not move the ruler yet. Lee turns the strip so its long side is easy to reach. The sheet stays on the board."
        "Oona chose to return the ruler and try the strip."
        :after #("compare-time") :group "edge-choice"
        :pattern "choose the spare edge with ?thing")

      (Beat "return-now" "return-now" oona.id
        "Oona picks up the borrowed ruler and places it in Mae's waiting hand. Mae closes her fingers around it and holds it with her card. The space on the board is suddenly wide enough for Lee to turn the spare strip. ‘Thank you,’ Mae says. Oona watches the ruler go, then puts her hand on the sheet to stop its corner lifting again."
        "Oona returned the ruler to Mae."
        :after #("return-choice")
        :reveal #(#(ruler mae.id))
        :pattern "return the ruler with ?thing")

      (Beat "fold-strip" "fold-strip" lee.id
        "Lee folds the strip lengthwise, pressing from the middle toward each end. A narrow crease catches the light. ‘It isn't as hard as the ruler,’ they say, ‘but it doesn't bend so much now.’ Oona tests the edge with one finger while Lee keeps the other end flat. The folded strip is still on the board, not yet on the sheet."
        "Lee folded the spare strip."
        :after #("return-now")
        :reveal #(#(crease strip))
        :pattern "fold the spare strip with ?thing")

      (Beat "set-strip" "set-strip" oona.id
        "Oona lifts the folded strip onto her sheet and sets it beside the smudge. Lee holds one end while Oona adjusts the other. There is a little space between the old mark and the folded edge. ‘There,’ she says. ‘Don't let me push it.’ The ruler remains in Mae's hand; the paper edge is the one Oona will use now."
        "Oona placed the folded strip on the sheet."
        :after #("fold-strip")
        :reveal #(#(strip sheet))
        :pattern "set the folded edge with ?thing")

      (Beat "strip-line" "strip-line" oona.id
        "Lee holds the folded edge down. Oona draws slowly along it, leaving a white line on the sheet. At the far end she lifts the chalk rather than pushing past Lee's fingers. The line has a small bend, but it stays on the paper. ‘That's enough room for both sides,’ Lee says. Oona grins at the bend. ‘The game can have a corner.’"
        "Oona drew a line beside the folded strip."
        :after #("set-strip")
        :reveal #(#(line sheet))
        :pattern "draw beside the strip with ?thing")

      (Beat "strip-end" "strip-end" lee.id
        "Lee points to one side of the new line. ‘I'll start here. You get the side by the smudge.’ Oona puts a chalk dot on her side and laughs when Lee gives the dot a very stern stare. The sheet and folded strip remain on the board. Mae turns her card in her hand, with the returned ruler ready for her fold."
        "The sheet and folded strip remain on the board."
        :after #("strip-line")
        :pattern "begin the paper game with ?thing")

      (Beat "more-time" "more-time" mae.id
        "You ask Mae for a little longer with the ruler. She studies her card, then nods. ‘All right. Draw this one line, then give it back to me. I can wait for that.’ Oona thanks her and looks at Lee. The ruler has not moved from the board. Lee puts a hand near the sheet, ready to hold it without covering the place Oona wants."
        "Mae agreed to wait until the line is drawn."
        :after #("compare-time") :group "edge-choice"
        :pattern "request a little time from ?thing")

      (Beat "set-ruler" "set-ruler" lee.id
        "Lee lifts the borrowed ruler onto the sheet. They hold it beside the smudge, with enough room for Oona's chalk along its edge. ‘I'll keep it still this time,’ they say. Oona puts one hand at the other end, and the sheet lies flat between them. Mae watches over the top of her card, waiting for the line they asked time to draw."
        "Lee placed the ruler on the sheet."
        :after #("more-time")
        :reveal #(#(ruler sheet))
        :pattern "steady the ruler with ?thing")

      (Beat "ruler-line" "ruler-line" oona.id
        "Oona draws along the ruler in one slow stroke. The chalk whispers against the paper, and Lee keeps the edge from sliding. At the end Oona lifts her hand and leans back. A straight white line sits beside the earlier smudge. ‘That one stayed,’ she says. Mae smiles, though her hand is already open for the ruler when Oona is ready."
        "Oona drew a line beside the ruler."
        :after #("set-ruler")
        :reveal #(#(line sheet))
        :pattern "draw beside the ruler with ?thing")

      (Beat "check-line" "check-line" lee.id
        "Lee looks from one end of the line to the other. ‘There's room on both sides,’ they say, and show Oona with a finger that does not touch the chalk. Oona nods. The smudge is still there too, a pale little cloud beside the line. Lee leaves the ruler where it is and waits for Oona to hand it back."
        "Lee checked that the line leaves room for the game."
        :after #("ruler-line")
        :pattern "check the game space with ?thing")

      (Beat "return-after" "return-after" oona.id
        "Oona lifts the ruler from the sheet and gives it to Mae. ‘One line, like we said.’ Mae takes it and lays it against her card, holding both in her hands. Lee keeps the sheet on the board while Oona looks at the finished mark. The spare strip is still beside the sheet; nobody needed to fold it for this line."
        "Oona returned the ruler after drawing."
        :after #("check-line")
        :reveal #(#(ruler mae.id))
        :pattern "hand the ruler back with ?thing")

      (Beat "ruler-end" "ruler-end" oona.id
        "Oona picks up the sheet by its corners and holds it against her coat, with the chalk marks turned toward her. ‘Lee, come and see my side first.’ Lee moves close enough to see. Mae has her ruler and card, while the spare strip stays on the board. Oona turns her head toward you and gives you a quick smile."
        "Oona holds the marked sheet."
        :after #("return-after")
        :reveal #(#(sheet oona.id))
        :pattern "lift the game sheet with ?thing")

      (Beat "game-idea" "game-idea" oona.id
        "‘The line is the middle of the game,’ Oona explains. ‘Lee can make a place on one side and I can make one on the other. Then we can join them.’ She draws an imaginary path in the air, stopping just short of Lee's nose. Lee bends down anyway. ‘I'm going to make a very small door,’ they say. Oona laughs."
        "Oona described the game she wants to make."
        :after #("hear-oona")
        :pattern "ask ?thing about the game")

      (Beat "remember-slip" "remember-slip" lee.id
        "Lee holds up two fingers. ‘First the paper lifted here. Then the ruler went sideways.’ They tilt their hand to show the movement they saw during the quick try. ‘Oona said it might slip, and she was right.’ They do not point to where the ruler is now; their little demonstration is about the first attempt, not what happened afterward."
        "Lee described the earlier slip."
        :after #("quick-line")
        :pattern "hear the first try from ?thing")

      (Beat "card-idea" "card-idea" mae.id
        "Mae turns her card so you can see its blank side. ‘I want a straight fold down the middle,’ she says. ‘Then I can write inside it.’ She runs a finger down the air in front of the card rather than folding it. ‘A crooked fold would still hold words, I know. I just like the two sides to meet.’"
        "Mae described the card she wants to fold."
        :after #("compare-time")
        :pattern "ask ?thing about the card")

      (Beat "feel-strip" "feel-strip" lee.id
        "Lee touches the spare strip lightly. ‘Paper can be an edge, but it isn't the same as a ruler,’ they say. ‘A fold can make it firmer. Someone still has to hold it.’ Oona puts a finger against her own sleeve, making a pretend line. Lee follows it with an imaginary piece of chalk, then stops before reaching her hand."
        "Lee described how the paper strip could work."
        :after #("find-strip")
        :pattern "discuss the paper edge with ?thing")
    )
    :rooms [street.id rise.id home.id]
    :closed [home.id]
    :cast {oona.id street.id lee.id street.id mae.id street.id}
    :props {board street.id sheet board ruler board strip None
            smudge None crease None line None}
    :local {
      board (Entity "feature" "drawing board" #("board")
        "A small drawing board rests beside the paved walk.")
      sheet (Entity "feature" "game sheet" #("sheet" "paper")
        "A sheet of paper for Oona and Lee's game.")
      ruler (Entity "feature" "borrowed ruler" #("ruler")
        "A straight ruler that Oona borrowed from Mae for the drawing.")
      strip (Entity "feature" "spare strip" #("strip")
        "A long strip of spare paper from Lee's bag.")
      smudge (Entity "feature" "chalk smudge" #("smudge")
        "A pale chalk smudge from the first try.")
      crease (Entity "feature" "paper crease" #("crease")
        "A narrow crease along the spare strip.")
      line (Entity "feature" "game line" #("line")
        "A chalk line for the middle of the paper game.")}
    :fixtures [board sheet ruler strip smudge crease line]
    :open-holders {board "on" sheet "on" strip "on"}
    :aliases {oona.id #("oona") lee.id #("lee") mae.id #("mae")}
    :answers {
      "where is everything" everything
      "where is the ruler" (fn [w] (at-item w ruler))
      "where is the sheet" (fn [w] (at-item w sheet))
      "where is the strip" (fn [w] (at-item w strip))
      "what happened to the first line" first-line
      "what did mae agree" mae-agreement
      "what did lee see" lee-witness
      "what is oona planning" oona-plan}
    :village v))

(setv common
  #("ask oona about the paper"
    "where is everything"
    "try a quick line with oona"
    "where is everything"
    "ask lee about the slip"
    "find a spare edge with lee"
    "where is everything"
    "compare the two edges with mae"
    "where is everything"))

(setv strip-route
  #("choose the spare edge with oona"
    "where is everything"
    "return the ruler with oona"
    "where is everything"
    "fold the spare strip with lee"
    "where is everything"
    "set the folded edge with oona"
    "where is everything"
    "draw beside the strip with oona"
    "where is everything"
    "begin the paper game with lee"))

(setv ruler-route
  #("request a little time from mae"
    "where is everything"
    "steady the ruler with lee"
    "where is everything"
    "draw beside the ruler with oona"
    "where is everything"
    "check the game space with lee"
    "where is everything"
    "hand the ruler back with oona"
    "where is everything"
    "lift the game sheet with oona"))

(setv walkthroughs
  {"strip-end" (+ common strip-route)
   "ruler-end" (+ common ruler-route)})

(setv optional-walkthroughs
  {"strip-end"
   (+ common
      #("ask oona about the game"
        "hear the first try from lee"
        "ask mae about the card"
        "discuss the paper edge with lee"
        "what did lee see")
      strip-route)
   "ruler-end"
   (+ common
      #("ask oona about the game"
        "hear the first try from lee"
        "ask mae about the card"
        "discuss the paper edge with lee"
        "what did mae agree")
      ruler-route)})
