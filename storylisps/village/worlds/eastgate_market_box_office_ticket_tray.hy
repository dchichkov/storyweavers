"A chalk line and a borrowed board on Market Walk."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      tray (v.fact "market-box-office-ticket-tray")
      street (v.fact "market-walk")
      office (v.fact "market-box-office")
      shed (v.fact "market-repair-shed")
      jem (v.fact "jem-nash")
      enzo (v.fact "enzo-lane"))

(assert (and (= (get tray.fields "use") "sort")
             (= (get tray.fields "access") "staff")
             (= (get tray.fields "setting") "inside")))
(assert (and (= (tray.one "building") office.id)
             (= (tray.one "street") street.id)))
(assert (and (office.allowed? "manage" jem.id)
             (shed.allowed? "manage" enzo.id)))
(assert (= (street.attribute "access") "open"))
(assert (and (= (get jem.fields "pronouns") "they")
             (= (get enzo.fields "pronouns") "he")
             (in shed.id (enzo.targets "works-at"))))

(setv entry-room street.id
      anchor-facts #("market-box-office-ticket-tray"
                     "market-walk"
                     "market-box-office"
                     "jem-nash"
                     "enzo-lane"
                     "market-repair-shed")
      stand "chalk-board-sorting-stand"
      mat "chalk-board-ground-mat"
      board "chalk-board-borrowed-board"
      cards "chalk-board-ticket-cards"
      paper "chalk-board-paper-strip"
      divider "chalk-board-pencil-divider")

(defn board-place [w] (at-item w board))
(defn card-place [w] (at-item w cards True))
(defn paper-place [w] (at-item w paper))
(defn chalk-state [w]
  (cond
    (.get w.story "rub-corner")
      "Jem rubbed the chalk line at one end. That end is faint now; the other end is still clear."
    (.get w.story "signal-jem")
      "There is a chalk line on the board. Jem has not rubbed it."
    True "There is a pale line on the board, but you have not yet asked about it."))

(defn enzo-plan [w]
  (cond
    (.get w.story "copy-width")
      "Enzo has a paper copy of the width. He has agreed that Jem may use the board a little longer."
    (.get w.story "return-board")
      "Enzo has his board back. He can use its chalk line for the width."
    (.get w.story "choose-loan")
      "Enzo will extend the loan if the width is copied onto the paper first."
    (.get w.story "choose-return")
      "Enzo is waiting for the board. Jem has chosen to return it."
    (.get w.story "check-ends")
      "Enzo needs the width marked by the chalk line. A copy with both ends could serve him."
    (.get w.story "ask-line")
      "Enzo needs the chalk line to set a width at the shed."
    True "Enzo has come for his board. You have not yet asked why he needs it."))

(defn jem-plan [w]
  (cond
    (.get w.story "sort-board") "Jem has sorted the cards on the borrowed board."
    (.get w.story "sort-paper") "Jem has sorted the cards on the folded paper."
    (.get w.story "choose-loan") "Jem wants to sort on the board after Enzo has his copy."
    (.get w.story "choose-return") "Jem wants to return the board and use the paper instead."
    True "Jem has not chosen where to sort the cards."))

(setv story-type
 (connected-story
  "Jem and the Chalk Line"
  street.id
  "A little blue card sails past your boot. Jem catches another against a folding stand, but a whole stack has slipped onto a mat on Market Walk. Enzo is coming from the repair shed for the board Jem borrowed. The cards were meant to be sorted on it, and Jem has barely begun."
  "Help Jem and Enzo decide what to do with the board and finish sorting the cards."
  {"return-end" #("paper-sort" "The cards stay on the paper while Enzo takes his board back.")
   "loan-end" #("board-sort" "The cards stay on the board while Enzo keeps the paper copy.")}
  #(
   (Beat "signal-jem" "signal-jem" jem.id
    "Jem catches the last card before it can follow the others off the mat. ‘That was a good idea,’ they say, looking at their empty hands. The folding stand is steady, but the cards had been balanced on its edge. Enzo stops beside them. ‘I came for my board,’ he says. ‘I need the mark on the back.’"
    "Jem caught a card and Enzo asked for his board."
    :pattern "hear the news from ?thing")

   (Beat "rub-corner" "rub-corner" jem.id
    "Jem turns the board enough to see a pale line. ‘I thought that was an old smudge,’ they say. They rub one end with a thumb. Chalk comes away, leaving a faint break. Enzo's bright ‘Oh!’ stops them before they rub any more. Jem holds up the white thumb. ‘I should have asked. Is the end still there?’"
    "Jem rubbed one end of the chalk line faint."
    :after #("signal-jem") :pattern "show the pale mark to ?thing")

   (Beat "ask-line" "ask-line" enzo.id
    "Enzo bends over the board without lifting it. ‘That line is the width I need at the shed. I made it before I lent Jem the board.’ He points to the faint end, then to the clear one. ‘I can still see both. I came now because I thought I'd need the board itself to carry the width back.’"
    "Enzo explained why he came for the marked board."
    :after #("rub-corner") :pattern "ask ?thing about the chalk")

   (Beat "test-paper" "test-paper" jem.id
    "Jem takes a strip of paper from their pocket and lays it on the stand beside the board. You rub a little of the loose chalk onto one end. A pale mark shows against the paper. ‘It takes chalk,’ Jem says. Enzo leans close. ‘Perhaps it can take my width too. But a mark at only one end won't tell me enough.’"
    "The paper takes chalk and is now on the stand."
    :after #("ask-line") :reveal #(#(paper stand))
    :pattern "try the paper with ?thing")

   (Beat "check-ends" "check-ends" enzo.id
    "Enzo points out the faint end of the line and asks you to find the clear end. You point to it. He smiles. ‘Yes. If we copy both ends onto the strip, I can use the distance between them. I don't have to carry the board just to keep that distance.’ He taps the strip, then draws his hand away."
    "Enzo found a reason to accept a paper copy of the width."
    :after #("test-paper") :pattern "find the ends with ?thing")

   (Beat "weigh-plans" "weigh-plans" jem.id
    "Jem looks from the cards on the mat to the paper on the stand. ‘I can fold the strip into a little channel if Enzo takes the board. Or, if he agrees to wait, I can sort on the board as I meant to.’ Enzo nods. ‘A proper copy first, if it stays.’ Neither reaches for the board yet."
    "Jem considered returning the board or asking for more time."
    :after #("check-ends") :pattern "weigh the plans with ?thing")

   (Beat "choose-return" "choose-return" jem.id
    "‘Let's give it back,’ Jem says. They hold the paper strip up by one end. ‘This isn't as wide, but I can fold it and work in smaller groups.’ Enzo is ready to take the board, though it still rests on the stand. The cards remain on the mat. Jem waits for you to help with the handover."
    "Jem chose to return the board and use the paper."
    :after #("weigh-plans") :group "board-choice"
    :pattern "choose the return with ?thing")

   (Beat "return-board" "return-board" jem.id
    "You steady the stand while Jem lifts the board clear and passes it to Enzo, chalk side up. He takes it by the edges, keeping his fingers away from the faint end. ‘That will do,’ he says, and holds it close. Jem looks at the bare space on the stand. The cards are still on the mat."
    "Jem returned the board to Enzo."
    :after #("choose-return") :reveal #(#(board enzo.id))
    :pattern "hand back the board with ?thing")

   (Beat "fold-paper" "fold-paper" jem.id
    "Jem folds up the long edges of the paper while you hold down the middle. The strip makes a shallow channel on the stand. One end pops out again, so Jem presses it with a thumbnail until it stays. ‘Not a tray,’ they say, ‘but it has edges where I need them.’ The cards have not been moved yet."
    "Jem folded the paper into a channel on the stand."
    :after #("return-board") :pattern "fold the paper with ?thing")

   (Beat "sort-paper" "sort-paper" jem.id
    "You lift the cards from the mat in small groups and pass them to Jem. They set the blue cards at one end of the paper channel and the red cards at the other. The paper bends under the last group but does not open. ‘There,’ Jem says. ‘I can see which is which without balancing them on the edge again.’"
    "The sorted ticket cards are on the paper."
    :after #("fold-paper") :reveal #(#(cards paper))
    :pattern "sort on paper with ?thing")

   (Beat "return-end" "return-end" jem.id
    "Jem touches the raised paper edge and gives it one more firm crease. Enzo tips his board so the chalk line faces him, then holds it by the clean side again. ‘I nearly wiped away your width,’ Jem says. ‘Nearly,’ Enzo replies, with a quick smile. The two groups of cards remain on the paper while they talk."
    "The paper channel holds the sorted cards; Enzo has the board."
    :after #("sort-paper") :pattern "finish the paper plan with ?thing")

   (Beat "choose-loan" "choose-loan" enzo.id
    "Enzo looks again at the strip. ‘I came thinking I had to take the board now. If we put both ends of the width on that paper, I'll have what I need. Jem can keep the board a little longer.’ Jem lets out a breath. The board stays on the stand; Enzo has not yet received the copy."
    "Enzo offered a longer loan if the width is copied first."
    :after #("weigh-plans") :group "board-choice"
    :pattern "choose a longer loan with ?thing")

   (Beat "copy-width" "copy-width" enzo.id
    "You hold the paper strip along the chalk line. Enzo marks the clear end, then carefully matches the faint end and marks that too. He lifts the strip and compares the distance once more with the board. ‘That's the width,’ he says. He keeps the marked paper in his hand. The board remains on the stand for Jem."
    "Enzo copied both ends of the width and took the paper."
    :after #("choose-loan") :reveal #(#(paper enzo.id))
    :pattern "copy the width with ?thing")

   (Beat "sort-board" "sort-board" jem.id
    "You bring the cards from the mat in small groups. Jem spreads them on the borrowed board, blue on one side and red on the other. The board is wide enough to leave a clear space between the groups. Enzo holds up his paper strip to catch the light and checks that both marks can still be seen."
    "The sorted ticket cards are on the board."
    :after #("copy-width") :reveal #(#(cards board))
    :pattern "sort on the board with ?thing")

   (Beat "space-groups" "space-groups" jem.id
    "Jem slides the nearest blue card a little farther from the red group. ‘I was trying to do the whole stack in one go,’ they say. ‘That's how it went over the edge.’ They leave a hand's width between the groups now. Enzo folds his fingers around the ends of his strip, taking care not to cover either mark."
    "Jem spaced the two groups on the board."
    :after #("sort-board") :pattern "space the groups with ?thing")

   (Beat "loan-end" "loan-end" enzo.id
    "Enzo holds the paper strip beside his hand and smiles at Jem. ‘I can use this at the shed. Keep the board while you finish here, then bring it back.’ Jem agrees and rests a hand beside the sorted cards. A breeze moves one corner of the paper in Enzo's grip, but he has both marked ends."
    "Enzo has the paper copy and Jem has more time with the board."
    :after #("space-groups") :pattern "finish the longer loan with ?thing")

   (Beat "ask-cards" "ask-cards" jem.id
    "‘Blue for one group, red for the other,’ Jem says. ‘I don't need to read each one for this job. I just need the colours apart before I take them inside.’ They point toward the box office. ‘The Ticket Tray is in there. I brought these out to sort while I had the board, not for you to go inside.’"
    "Jem explained the two groups and the indoor ticket tray."
    :after #("signal-jem") :pattern "ask ?thing about the colours")

   (Beat "ask-spill" "ask-spill" jem.id
    "Jem shows you with two fingers how the stack had leaned over the edge of the stand. ‘I pushed the bottom card and thought the rest would stay. They didn't.’ Their quick smile returns. ‘The mat caught most of them. You caught the one that made a run for your boot, so I won't ask it to do any more work.’"
    "Jem described how the cards slipped."
    :after #("signal-jem") :pattern "ask ?thing about the spill")

   (Beat "ask-shed" "ask-shed" enzo.id
    "Enzo points along Market Walk toward the repair shed. ‘I marked a width for a job there. The chalk was quick, and I meant to use it before it rubbed off.’ He looks at Jem's white thumb and then at his own clean hands. ‘I didn't tell you what the line was when I lent you the board. That's on me.’"
    "Enzo explained where he meant to use the width."
    :after #("ask-line") :pattern "ask ?thing about the shed")

   (Beat "ask-fold" "ask-fold" jem.id
    "Jem holds their hands apart to show a narrow channel. ‘A fold at each long edge would keep a small group from sliding sideways. Paper won't hold as much as the board, so I'd have to work a few cards at a time.’ They glance at the stand. ‘It's a way to sort, not another board with the same width.’"
    "Jem described how a paper channel could work."
    :after #("test-paper") :pattern "ask ?thing about folding")

   (Beat "ask-width" "ask-width" enzo.id
    "‘The useful part is the space between the ends,’ Enzo says. He holds a finger and thumb apart, then brings them together. ‘One mark alone would only tell me where we started. Two give me something I can compare at the shed.’ He does not ask for the paper or the board as he speaks."
    "Enzo explained why the copy needs two ends."
    :after #("check-ends") :pattern "ask ?thing about the width")

   (Beat "make-divider" "make-divider" jem.id
    "Jem takes a pencil and draws a short dividing line on a small scrap, then sets it on the stand. ‘A reminder for my eyes,’ they say. ‘Blue on one side, red on the other.’ The scrap is separate from Enzo's paper strip and does not cover the chalk line. Jem leaves it where you can see it."
    "Jem made a visible divider for the two colours."
    :after #("signal-jem") :reveal #(#(divider stand))
    :pattern "make a colour reminder with ?thing")
   )
  :rooms [street.id office.id shed.id tray.id]
  :closed [office.id shed.id tray.id]
  :cast {jem.id street.id enzo.id street.id}
  :props {stand street.id mat street.id board stand cards mat
          paper jem.id divider None}
  :local {
   stand (Entity "feature" "folding stand" #("stand")
          "Jem's small folding stand has a flat top.")
   mat (Entity "feature" "ground mat" #("mat")
        "A small mat lies beside the folding stand.")
   board (Entity "feature" "borrowed board" #("board")
          "A flat board with a pale chalk line on one side.")
   cards (Entity "feature" "ticket cards" #("cards")
          "Small blue and red ticket cards.")
   paper (Entity "feature" "paper strip" #("paper" "strip")
          "A long, narrow strip of paper.")
   divider (Entity "feature" "colour reminder" #("reminder")
            "A small scrap with a pencil line across it.")}
  :fixtures [stand mat board cards paper divider]
  :open-holders {stand "on" mat "on" board "on" paper "on"}
  :aliases {jem.id #("jem") enzo.id #("enzo")}
  :answers {"where is the borrowed board" board-place
            "where are the ticket cards" card-place
            "where is the paper strip" paper-place
            "what happened to the chalk" chalk-state
            "what does enzo need" enzo-plan
            "what has jem decided" jem-plan
            "where is the colour reminder" (fn [w] (at-item w divider))}
  :village v))

(setv common
 #("hear the news from jem"
   "what happened to the chalk"
   "show the pale mark to jem"
   "what happened to the chalk"
   "ask enzo about the chalk"
   "where is the paper strip"
   "try the paper with jem"
   "where is the paper strip"
   "find the ends with enzo"
   "weigh the plans with jem"
   "where is the borrowed board"
   "where are the ticket cards"
   "what has jem decided"))

(setv walkthroughs
 {"return-end"
  (+ common
     #("choose the return with jem"
       "what has jem decided"
       "where is the borrowed board"
       "hand back the board with jem"
       "where is the borrowed board"
       "fold the paper with jem"
       "where are the ticket cards"
       "sort on paper with jem"
       "where are the ticket cards"
       "finish the paper plan with jem"))
  "loan-end"
  (+ common
     #("choose a longer loan with enzo"
       "what does enzo need"
       "where is the paper strip"
       "copy the width with enzo"
       "where is the paper strip"
       "where are the ticket cards"
       "sort on the board with jem"
       "where are the ticket cards"
       "space the groups with jem"
       "finish the longer loan with enzo"))})

(setv optional-walkthroughs
 {"return-end"
  (+ #("hear the news from jem"
       "ask jem about the colours"
       "ask jem about the spill"
       "make a colour reminder with jem"
       "where is the colour reminder"
       "show the pale mark to jem"
       "ask enzo about the chalk"
       "ask enzo about the shed"
       "try the paper with jem"
       "ask jem about folding"
       "find the ends with enzo"
       "ask enzo about the width"
       "weigh the plans with jem")
     #("choose the return with jem"
       "hand back the board with jem"
       "fold the paper with jem"
       "sort on paper with jem"
       "finish the paper plan with jem"))
  "loan-end"
  (+ #("hear the news from jem"
       "ask jem about the spill"
       "show the pale mark to jem"
       "ask enzo about the chalk"
       "try the paper with jem"
       "find the ends with enzo"
       "weigh the plans with jem")
     #("choose a longer loan with enzo"
       "copy the width with enzo"
       "sort on the board with jem"
       "ask jem about the colours"
       "ask enzo about the shed"
       "ask jem about folding"
       "ask enzo about the width"
       "make a colour reminder with jem"
       "space the groups with jem"
       "finish the longer loan with enzo"))})
