"An interrupted turn outside 23 Kite Rise."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      home (v.fact "birchfield-23-kite-rise")
      road (v.fact "kite-rise")
      mae (v.fact "mae-cole")
      erin (v.fact "erin-cole")
      lee (v.fact "lee-bell"))

(assert (= (get home.fields "access") "family"))
(assert (= (home.one "street") road.id))
(assert (and (in erin.id (home.targets "residents"))
             (in mae.id (erin.targets "parent"))))
(assert (= (road.attribute "access") "open"))
(assert (and (= (get mae.fields "pronouns") "she")
             (= (get erin.fields "pronouns") "she")
             (= (get lee.fields "pronouns") "they")))

(setv entry-room road.id
      anchor-facts #("birchfield-23-kite-rise" "kite-rise" "mae-cole" "erin-cole" "lee-bell")
      board "kite-turn-board"
      paper "kite-turn-paper"
      red "kite-turn-red-tile"
      blue "kite-turn-blue-stone"
      red-circle "kite-turn-red-circle"
      blue-circle "kite-turn-blue-circle"
      tray "kite-turn-tray"
      mat "kite-turn-mat")

(defn paper-place [w]
  (at-item w paper))

(defn red-place [w]
  (if (= (.get w.positions paper) board)
    "The red tile was on the board before the paper fell. The paper covers it now."
    (at-item w red)))

(defn blue-place [w]
  (if (= (.get w.positions paper) board)
    "The blue stone was on the board before the paper fell. The paper covers it now."
    (at-item w blue)))

(defn interrupted-turn [w]
  (cond
    (in "trace-marks" w.story)
      "Erin's turn was interrupted. Lee had finished with the blue stone, and Erin was reaching for the red tile."
    (in "mae-memory" w.story)
      "Mae remembers Lee finishing and Erin reaching. The marks under the paper may help Lee see the order."
    True
      "The players have not yet agreed whose turn was interrupted."))

(defn lee-choice [w]
  (cond
    (in "choose-continue" w.story)
      "Lee chose to let Erin finish her interrupted turn, then take their own turn."
    (in "choose-clear" w.story)
      "Lee chose to clear the board and start again with Erin going first."
    (in "trace-marks" w.story)
      "Lee knows it was Erin's turn but has not chosen how to resume."
    True
      "Lee has not chosen how to resume."))

(defn board-place [w]
  (at-item w board))

(setv story-type
  (connected-story
    "Erin's Turn Under the Paper"
    road.id
    "A sheet of paper lands over a little chalk board on Kite Rise. Erin's hand stops just above it. Lee catches one edge, but the sheet settles flat before they can see the pieces. Mae, outside 23 Kite Rise with them, says, ‘Oh! That was my paper.’ Erin wants her turn back. Lee wants to be fair, but is not sure whose turn the paper stopped."
    "Work out whose turn the paper interrupted, then let Lee decide how the game continues."
    {"continue-end" #("turn-finished" "Erin's red tile rests in its circle, and Lee's blue stone rests in the other circle.")
     "clear-end" #("fresh-game" "The board rests on the mat, and both pieces wait on the tray.")}
    #(
      (Beat "suggest-fresh" "suggest-fresh" lee.id
        "You suggest starting a fresh game. Lee shakes their head. ‘Not yet. What if that takes away Erin's turn?’ They had thought the paper stopped them, but now they aren't sure. Erin folds her arms and looks at the covered board. Mae catches the paper's loose corner before it can lift again. The game stays just as it was."
        "Lee rejected a fresh game until they know whose turn was interrupted."
        :pattern "suggest a fresh game to ?thing")

      (Beat "erin-memory" "erin-memory" erin.id
        "Erin holds her hand above the paper again, with a finger bent toward the board. ‘I was going to move red. I hadn't touched it yet.’ She remembers Lee's blue stone making a little click, but the paper came down so quickly that she didn't see where it stopped. ‘I don't want to miss my go,’ she says."
        "Erin remembered reaching for red without touching it."
        :after #("suggest-fresh") :pattern "ask ?thing what her hand was doing")

      (Beat "lee-memory" "lee-memory" lee.id
        "Lee taps a finger against their boot. ‘I remember the click too. I thought I still had to move blue, but maybe that was the move I'd just made.’ They look at Erin. ‘I don't want to take your go. I just can't see it in my head.’ Erin nods, though she keeps her hand close to the paper."
        "Lee was unsure whether the blue move had been completed."
        :after #("erin-memory") :pattern "ask ?thing about the blue click")

      (Beat "mae-memory" "mae-memory" mae.id
        "Mae smiles, then lets out a breath. ‘I was watching both of you. Lee set blue down, and I said, “Your turn, Erin.” Then my paper slipped out of my hand.’ She points to the covered board without lifting the sheet. ‘I saw Erin reach, but I didn't see her move red. Perhaps the marks will help Lee remember too.’"
        "Mae saw Lee finish before Erin reached."
        :after #("lee-memory") :pattern "ask ?thing what she saw")

      (Beat "lift-paper" "lift-paper" paper
        "You lift the sheet by its corners and lay it on the empty tray. A little chalk dust clings to its underside. The red tile is still on the board, just short of its circle; the blue stone sits beside a short blue mark. Erin leans in. Lee puts their hands behind their back so that neither piece is touched."
        "The visitor moved the paper from the board to the tray."
        :after #("mae-memory") :reveal #(#(paper tray))
        :pattern "fold ?thing aside")

      (Beat "trace-marks" "trace-marks" board
        "You follow the short blue chalk mark with a finger, stopping before the stone. Lee's face lights up. ‘I made that line to show where I'd set blue. I did finish!’ Erin points to the red tile. Mae's words and the marks fit together: Erin was reaching to begin her turn when the paper fell. Lee looks rather surprised, then grins at Erin."
        "The marks and the people who saw it confirmed that Erin's turn was interrupted."
        :after #("lift-paper" "erin-memory" "lee-memory" "mae-memory")
        :pattern "trace the marks on ?thing")

      (Beat "choose-continue" "choose-continue" lee.id
        "You offer to let Erin finish from where she stopped. Lee looks from the red tile to Erin. ‘Yes. I want to see where you meant to put it. Then I'll have my go.’ Erin's finger hovers over the red circle, but she waits for Lee to move their hand clear. The pieces have not moved during the choice."
        "Lee chose to let Erin finish her interrupted turn."
        :after #("trace-marks") :group "resume-choice"
        :pattern "offer the interrupted turn to ?thing")

      (Beat "place-red" "place-red" erin.id
        "Erin takes the red tile between finger and thumb and slides it into the red circle. It makes a soft scrape over the chalk. ‘There! I was going to put it right in the middle.’ Lee bends down to see, then admits they had expected her to choose the edge. The board still carries the blue stone where Lee left it."
        "Erin moved the red tile into the red circle."
        :after #("choose-continue") :reveal #(#(red red-circle))
        :pattern "invite ?thing to finish her move")

      (Beat "lift-blue" "lift-blue" lee.id
        "Lee picks up the blue stone. It is small enough to disappear in their closed hand. ‘Now it's my turn,’ they say. Erin watches their hand rather than the empty blue mark. Lee holds the stone over the board for a moment, thinking about the other circle, and Mae waits without offering a place for it."
        "Lee lifted the blue stone and holds it."
        :after #("place-red") :reveal #(#(blue lee.id))
        :pattern "invite ?thing to lift blue")

      (Beat "place-blue" "place-blue" lee.id
        "Lee opens their hand and sets the blue stone inside the blue circle. It clicks against the board, just as it did before the paper fell. Erin laughs at the sound. ‘That was the click!’ Lee laughs too. This time they both see where the stone lands, beside the red tile in its own circle."
        "Lee placed the blue stone in the blue circle."
        :after #("lift-blue") :reveal #(#(blue blue-circle))
        :pattern "invite ?thing to set blue")

      (Beat "continue-end" "continue-end" erin.id
        "Erin puts one finger beside each circle, leaving both pieces where they are. ‘Mine first, then yours,’ she says. Lee nods and asks whether she wants another round. Mae picks a little chalk dust from her sleeve and watches Erin consider it. The two pieces remain visible on the board, each in its own circle."
        "Erin finished her turn and Lee followed with theirs."
        :after #("place-blue") :pattern "finish the played turns with ?thing")

      (Beat "choose-clear" "choose-clear" lee.id
        "You offer to clear the board and start again, with Erin first. Lee considers the two pieces. ‘I like that better now we know. Erin gets the first move, and I get to see what she'll do with a clear board.’ Erin agrees. Lee points to the tray for the pieces. Nothing has been lifted yet."
        "Lee chose a fresh game with Erin going first."
        :after #("trace-marks") :group "resume-choice"
        :pattern "offer a clear board to ?thing")

      (Beat "tray-red" "tray-red" erin.id
        "Erin lifts the red tile from the board and places it on the tray beside Mae's paper. ‘I was going to put it in the middle,’ she says, ‘but perhaps I'll try the edge in the new game.’ Lee watches it settle. The blue stone remains by its chalk mark until Lee is ready to move it."
        "Erin moved the red tile from the board to the tray."
        :after #("choose-clear") :reveal #(#(red tray))
        :pattern "invite ?thing to clear red")

      (Beat "tray-blue" "tray-blue" lee.id
        "Lee picks up the blue stone and sets it on the tray next to the red tile. The two pieces make a little clack. ‘There. I won't go first by mistake.’ Erin points at the clear board, eager to begin, but Lee asks for a moment to get it steady. Mae holds the paper down by one corner."
        "Lee moved the blue stone from the board to the tray."
        :after #("tray-red") :reveal #(#(blue tray))
        :pattern "invite ?thing to clear blue")

      (Beat "shift-board" "shift-board" board
        "You slide the board onto the small mat beside the tray. It stops without rocking. The chalk circles travel with the board; the red tile, blue stone and paper stay on the tray. Lee presses a corner of the board and finds it steady. Erin reaches toward red, then waits for Lee to say they are ready."
        "The visitor moved the cleared board onto the mat."
        :after #("tray-blue") :reveal #(#(board mat))
        :pattern "slide ?thing onto the mat")

      (Beat "clear-end" "clear-end" lee.id
        "Lee takes their hand away from the board. ‘Ready. Erin goes first.’ Erin gives a quick smile and reaches for the tray, but has not picked up the tile yet. Mae moves her hand from the paper and sits back on her heels. The board is clear on the mat; both pieces remain together on the tray."
        "The cleared game is ready for Erin's first move."
        :after #("shift-board") :pattern "finish the fresh setup with ?thing")

      (Beat "erin-game" "erin-game" erin.id
        "Erin shows you how she holds a tile by its edges. ‘Red is mine in this game. I like putting it right in the middle, but I don't have to.’ She makes a little circle in the air with her finger. ‘Lee likes making a line first.’ She smiles at Lee, who says a line makes a good path for a stone."
        "Erin described how the two players like to move their pieces."
        :after #("suggest-fresh") :pattern "ask ?thing how she plays red")

      (Beat "lee-game" "lee-game" lee.id
        "Lee holds out a finger with a little blue chalk on it. ‘I draw a short line before I set my stone down. Then I can see where I meant it to stop.’ They rub the chalk against their thumb. ‘It isn't a rule for Erin. It's just something I do when I play with blue.’"
        "Lee explained their blue chalk line."
        :after #("suggest-fresh") :pattern "ask ?thing about the chalk line")

      (Beat "mae-paper" "mae-paper" mae.id
        "Mae looks at her hands and gives a small laugh. ‘I thought I had the sheet under my arm. I let go to point at Erin, and down it came.’ She had wanted to see the game rather than hurry anyone inside. ‘I didn't mean to cover the board. I'm glad you stopped instead of moving the pieces for me.’"
        "Mae explained how her paper fell."
        :after #("suggest-fresh") :pattern "ask ?thing how the paper fell")

      (Beat "paper-mark" "paper-mark" paper
        "You notice a blue streak on the underside of the sheet. Lee leans closer. ‘That must have come from my chalk line when the paper landed.’ The streak doesn't show a whole move by itself. It does help explain why the blue mark on the board looked a little pale after the sheet was lifted."
        "The visitor found a blue chalk streak on the paper."
        :after #("lift-paper") :pattern "study the streak on ?thing")

      (Beat "lee-thought" "lee-thought" lee.id
        "Lee looks at the little blue mark. ‘I was sure for a moment that I'd been stopped before my move. But I remember drawing that line and setting the stone down. Mae saw it too.’ They smile at Erin, looking sorry. ‘You were already reaching. I nearly asked for another go before you'd had yours.’"
        "Lee recognized their mistake about the order of play."
        :after #("trace-marks") :pattern "ask ?thing why they changed their mind")
    )
    :rooms [road.id home.id]
    :closed [home.id]
    :cast {mae.id road.id erin.id road.id lee.id road.id}
    :props {board road.id paper board red board blue board
            red-circle board blue-circle board tray road.id mat road.id}
    :local {
      board (Entity "feature" "the chalk board" #("board")
        "A small board with a red circle, a blue circle and room for the pieces.")
      paper (Entity "feature" "the paper" #("sheet")
        "Mae's light sheet of paper has a blue chalk streak on one side.")
      red (Entity "feature" "the red tile" #("red tile" "red")
        "A small red tile with edges that Erin can hold.")
      blue (Entity "feature" "the blue stone" #("blue stone" "blue")
        "A small blue stone that clicks against the board.")
      red-circle (Entity "feature" "the red circle" #("red circle")
        "A red chalk circle on the board.")
      blue-circle (Entity "feature" "the blue circle" #("blue circle")
        "A blue chalk circle on the board.")
      tray (Entity "feature" "the small tray" #("tray")
        "A shallow tray beside the game, with room for the paper and pieces.")
      mat (Entity "feature" "the small mat" #("mat")
        "A flat mat beside the tray.")
    }
    :details {
      road.id "Kite Rise has a paved walk and a gravel verge. The little game is outside 23 Kite Rise."
      home.id "The Cole home stands beside Kite Rise."
      mae.id "Mae has a warm voice and a quick smile."
      erin.id "Erin has fair hair in a bob and a quick smile."
      lee.id "Lee has a bright voice and wears wire glasses."
    }
    :aliases {mae.id #("mae") erin.id #("erin") lee.id #("lee")}
    :fixtures [board paper red blue red-circle blue-circle tray mat]
    :open-holders {board "on" red-circle "on" blue-circle "on" tray "on" mat "on"}
    :holder-covers {board paper}
    :answers {
      "where is the paper" paper-place
      "where is the red tile" red-place
      "where is the blue stone" blue-place
      "where is the board" board-place
      "whose turn was interrupted" interrupted-turn
      "what did lee choose" lee-choice
    }
    :village v))

(setv survey #("where is the paper" "where is the red tile" "where is the blue stone"
               "where is the board" "whose turn was interrupted" "what did lee choose")
      common (+ #("suggest a fresh game to lee"
                  "ask erin what her hand was doing"
                  "ask lee about the blue click"
                  "ask mae what she saw")
                survey
                #("fold paper aside")
                survey
                #("trace the marks on board")
                survey)
      optional-common (+ #("suggest a fresh game to lee"
                           "ask erin how she plays red"
                           "ask lee about the chalk line"
                           "ask mae how the paper fell"
                           "ask erin what her hand was doing"
                           "ask lee about the blue click"
                           "ask mae what she saw")
                         survey
                         #("fold paper aside" "study the streak on paper")
                         survey
                         #("trace the marks on board" "ask lee why they changed their mind")
                         survey))

(setv walkthroughs
  {"continue-end"
    (+ common
       #("offer the interrupted turn to lee") survey
       #("invite erin to finish her move") survey
       #("invite lee to lift blue") survey
       #("invite lee to set blue") survey
       #("finish the played turns with erin"))
   "clear-end"
    (+ common
       #("offer a clear board to lee") survey
       #("invite erin to clear red") survey
       #("invite lee to clear blue") survey
       #("slide board onto the mat") survey
       #("finish the fresh setup with lee"))})

(setv optional-walkthroughs
  {"continue-end"
    (+ optional-common
       #("offer the interrupted turn to lee") survey
       #("invite erin to finish her move") survey
       #("invite lee to lift blue") survey
       #("invite lee to set blue") survey
       #("finish the played turns with erin"))
   "clear-end"
    (+ optional-common
       #("offer a clear board to lee") survey
       #("invite erin to clear red") survey
       #("invite lee to clear blue") survey
       #("slide board onto the mat") survey
       #("finish the fresh setup with lee"))})
