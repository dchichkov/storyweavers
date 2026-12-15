(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      pencil (v.fact "lena-amin-pencil")
      lena (v.fact "lena-amin")
      ivy (v.fact "ivy-amin")
      hal (v.fact "hal-amin")
      home (v.fact "fernwick-21-fern-road")
      road (v.fact "fern-road"))

(assert (and (= (pencil.one "owner") lena.id)
             (= (pencil.attribute "base") "wood")))
(assert (pencil.allowed? "lend" lena.id))
(assert (= (get home.fields "access") "family"))
(assert (= (road.attribute "access") "open"))
(assert (and (= (get lena.fields "pronouns") "she")
             (= (get ivy.fields "pronouns") "she")
             (= (get hal.fields "pronouns") "he")))

(setv entry-room road.id
      anchor-facts #("lena-amin-pencil" "lena-amin" "ivy-amin" "hal-amin"
                     "fernwick-21-fern-road" "fern-road")
      board "pencil-round-board"
      trial "pencil-round-trial-sheet"
      test-mark "pencil-round-test-mark"
      sheet "pencil-round-fresh-sheet"
      whole-lena "pencil-round-whole-lena-line"
      whole-ivy-a "pencil-round-whole-ivy-first"
      whole-ivy-b "pencil-round-whole-ivy-second"
      pieces-lena "pencil-round-pieces-lena-line"
      pieces-ivy-a "pencil-round-pieces-ivy-first"
      pieces-ivy-b "pencil-round-pieces-ivy-second"
      whole-card "pencil-round-whole-card"
      pieces-card "pencil-round-pieces-card")

(defn pencil-place [w]
  (at-item w pencil.id))

(defn count-state [w]
  (if (in "trace-count" w.story)
    (if (in "follow-gap" w.story)
      "Hal first counted three pieces for Lena and two for Ivy. Lena showed that her three pieces came from two pencil strokes."
      "Hal counted three pieces for Lena and two for Ivy, calling each piece a stroke.")
    "Hal has called Lena the winner, but you have not followed his count yet."))

(defn test-state [w]
  (if (in "test-skip" w.story)
    "Lena made one stroke across the rough patch. It left two separate pieces."
    "Lena has not yet tried a stroke across the rough patch."))

(defn rule-state [w]
  (cond
    (in "choose-whole" w.story)
      "The final round counts lines without gaps. A line with a gap gets no point."
    (in "choose-pieces" w.story)
      "The final round counts separate pieces. A gap can make two pieces."
    (in "agree-round" w.story)
      "Both players accept either rule, but the visitor has not chosen one."
    (in "weigh-rules" w.story)
      "Ivy and Lena have suggested two rules. They have not settled the final round."
    True "The final round has no agreed rule yet."))

(defn sheet-state [w]
  (cond
    (in "pieces-second" w.story)
      "The round sheet has Lena's single line and Ivy's two separate pieces."
    (in "pieces-first" w.story)
      "The round sheet has Lena's single line. Ivy's turn has not been drawn."
    (in "whole-second" w.story)
      "The round sheet has Lena's line without a gap and Ivy's line in two pieces."
    (in "whole-first" w.story)
      "The round sheet has Lena's line without a gap. Ivy's turn has not been drawn."
    (in "set-sheet" w.story)
      "The fresh round sheet is on the board, with no marks on it."
    True "The fresh round sheet has not been set out."))

(defn score-state [w]
  (cond
    (in "count-whole" w.story)
      "Under the unbroken line rule, Lena has one point and Ivy has none."
    (in "count-pieces" w.story)
      "Under the separate pieces rule, Ivy has two points and Lena has one."
    True "The final round has not been given a score."))

(defn ivy-state [w]
  (cond
    (in "weigh-rules" w.story)
      "Ivy objected to counting pieces as strokes. She offered an unbroken line rule, and she also agreed that pieces could be a different game if everyone knew."
    (in "offer-pieces" w.story)
      "Ivy didn't agree with calling every piece a stroke. A gap can make two pieces from one stroke."
    True "You have not yet offered Ivy a rule for the final round."))

(setv story-type
 (connected-story
  "Lena's Pencil and the Extra Line"
  road.id
  "‘Three to two!’ Hal calls. Ivy looks at the paper. ‘But Lena only drew twice!’ On the pavement outside 21 Fern Road, a sheet rests on a low board. One of Lena's lines has a gap in it. Lena holds her tan wooden pencil, and Hal points at the marks he has just counted. The sisters want a final round; first they need to decide what the count is for."
  "Find out what Hal counted, then help Lena and Ivy agree on and play a final round."
  {"whole-end" #("whole-line-round" "The final sheet stays on the board with the unbroken line score beside it.")
   "pieces-end" #("separate-pieces-round" "The final sheet stays on the board with the separate pieces score beside it.")}
  #(
    (Beat "trace-count" "trace-count" hal.id
     "Hal puts a finger beside each dark piece without touching the paper. ‘One, two, three for Lena. One, two for Ivy.’ Ivy folds her arms. Lena's side has three separate pieces, but two of them point toward each other across a pale gap. Hal looks from the gap to Ivy. ‘I called each piece a stroke. Is that what we meant?’"
     "Hal counted separate pieces as strokes."
     :pattern "trace the count with ?thing")

    (Beat "follow-gap" "follow-gap" lena.id
     "Lena follows the two pieces on her side with a finger. ‘I went this way once, then I drew the other line. The pencil skipped here.’ The board has a rough patch under the paper at the gap. Hal bends closer. ‘Then I counted three pieces, not three strokes.’ Ivy gives the board a small, pleased tap."
     "Lena showed that two strokes made three visible pieces."
     :after #("trace-count") :pattern "follow the gap with ?thing")

    (Beat "offer-pieces" "offer-pieces" ivy.id
     "You suggest counting each separate piece in the final round. Ivy shakes her curls. ‘Then a gap is worth more! I thought we were drawing lines, not making gaps.’ Lena starts to say that counting pieces is easy, then stops. Hal asks what would happen if the pencil skipped again. Ivy points to the rough patch instead of answering him."
     "Ivy didn't agree with treating separate pieces as pencil strokes."
     :after #("follow-gap") :pattern "offer a pieces rule to ?thing")

    (Beat "test-skip" "test-skip" lena.id
     "Lena keeps her pencil in her own hand and draws once across the rough patch on a clear part of the trial sheet. The tip makes a faint scratch, then a dark mark, a gap, and another mark. ‘I didn't lift it,’ she says. Ivy puts one finger in the air for the stroke and two fingers beside the paper for the pieces."
     "One test stroke left two pieces on the rough patch."
     :after #("offer-pieces") :reveal #(#(test-mark trial))
     :pattern "test the rough patch with ?thing")

    (Beat "weigh-rules" "weigh-rules" ivy.id
     "‘One point for a line with no gap,’ Ivy says. ‘A broken one gets none.’ Lena considers the test. ‘Or we could count pieces, as long as we know gaps help.’ Ivy looks doubtful, then nods. ‘That would be a different game. Tell me before I draw.’ Hal offers to keep the two rules straight while you choose."
     "The sisters considered lines without gaps and separate pieces as different rules."
     :after #("test-skip") :pattern "weigh the rules with ?thing")

    (Beat "set-sheet" "set-sheet" hal.id
     "Hal slides the trial sheet to one side of the board and brings out a fresh sheet for the final round. He leaves enough of the old sheet showing for Ivy to point at the gap. The new paper lies flat on the other side. ‘One turn each,’ he says. Lena asks you to help make the marks where the players say."
     "Hal set a fresh round sheet on the board."
     :after #("weigh-rules") :reveal #(#(sheet board))
     :pattern "set out a fresh sheet with ?thing")

    (Beat "lend-pencil" "lend-pencil" lena.id
     "Lena rolls her pencil between her fingers. ‘You can borrow it for this round,’ she says. ‘Please give it back to me afterward.’ She places the small tan pencil on the board beside the fresh sheet. Ivy watches it settle without rolling off. The pencil is within your reach now, but it is still on the board until you take it."
     "Lena lent her pencil and placed it on the board."
     :after #("set-sheet") :reveal #(#(pencil.id board))
     :pattern "ask ?thing to lend the pencil")

    (Beat "agree-round" "agree-round" ivy.id
     "Ivy points to the two clear spaces on the fresh sheet. ‘Mine there, Lena's there. You can draw for us if we tell you what to do.’ Lena agrees. Hal says the visitor may choose either rule before the marks are made. Ivy wants to hear the choice first; Lena wants the score to fit the game they actually play."
     "The players agreed to let the visitor choose between the two stated rules."
     :after #("lend-pencil") :pattern "settle the turns with ?thing")

    (Beat "choose-whole" "choose-whole" lena.id
     "You choose one point for each line without a gap. A line with a gap gets no point, even if it has two dark pieces. Lena repeats the rule to Ivy, who nods. ‘All right. A gap won't help me this time.’ Hal keeps his hands off the fresh sheet. No one has drawn a mark for the final round yet."
     "The players chose to count lines without gaps."
     :after #("agree-round") :group "round-rule"
     :pattern "choose unbroken lines with ?thing")

    (Beat "whole-first" "whole-first" sheet
     "At Lena's direction, you draw a long line across her space. The pencil moves steadily, and the dark line stays together from end to end. Lena leans low enough to see the whole mark. ‘That's one line with no gap,’ she says. Ivy points to her own space and asks for her turn. The pencil remains in your hand."
     "The visitor drew Lena's line without a gap."
     :after #("choose-whole") :carry #(pencil.id)
     :reveal #(#(whole-lena sheet))
     :pattern "draw lena unbroken line on ?thing")

    (Beat "whole-second" "whole-second" sheet
     "Ivy asks for a line beside Lena's. You start across her space, but the pencil catches at the rough patch and leaves a small gap before the dark mark starts again. Ivy's mouth opens. ‘I didn't ask for a gap!’ Lena looks closely and agrees. The two pieces stay on the paper; nobody fills the space between them."
     "The visitor drew Ivy's line in two pieces."
     :after #("whole-first") :carry #(pencil.id)
     :reveal #(#(whole-ivy-a sheet) #(whole-ivy-b sheet))
     :pattern "draw ivy broken line on ?thing")

    (Beat "count-whole" "count-whole" ivy.id
     "Ivy follows Lena's line from one end to the other. ‘One point.’ She follows her own mark, stops at the gap, and pulls her finger back. ‘None for mine.’ She sounds disappointed, but she doesn't ask Hal to count the pieces instead. Lena waits until Ivy finishes, then says, ‘Next time we could put the paper somewhere smooth.’"
     "Under the unbroken line rule, Lena scored one and Ivy scored none."
     :after #("whole-second") :pattern "count unbroken lines with ?thing")

    (Beat "whole-end" "whole-end" hal.id
     "Hal writes the score on a small card and sets it beside the sheet: Lena one, Ivy none. You give Lena's pencil back to her hand. Ivy looks again at the gap. ‘I still like my line,’ she says. Lena turns the board a little so Ivy can see both ends, and the card remains beside their marks."
     "Hal displayed the unbroken line score and the visitor returned the pencil."
     :after #("count-whole") :carry #(pencil.id)
     :reveal #(#(whole-card board) #(pencil.id lena.id))
     :pattern "finish the line round with ?thing")

    (Beat "choose-pieces" "choose-pieces" ivy.id
     "You choose to count separate pieces, with gaps allowed to make more than one. Ivy repeats the rule and smiles. ‘Then I can ask for a gap on purpose!’ Lena agrees; she knows a single line without a gap will count as one piece. Hal leaves the fresh sheet alone. The choice has not made any marks on it."
     "The players chose to count separate pieces."
     :after #("agree-round") :group "round-rule"
     :pattern "choose separate pieces with ?thing")

    (Beat "pieces-first" "pieces-first" sheet
     "Lena asks for one long line in her space. You draw it slowly, keeping clear of the rough patch, and the mark comes out in one piece. ‘I like it that way,’ Lena says, though she knows it scores only one. Ivy puts two fingers up. ‘I want two pieces with a space between them, please.’"
     "The visitor drew Lena's single piece."
     :after #("choose-pieces") :carry #(pencil.id)
     :reveal #(#(pieces-lena sheet))
     :pattern "draw lena single piece on ?thing")

    (Beat "pieces-second" "pieces-second" sheet
     "Following Ivy's directions, you draw a short mark, lift the pencil, and draw another with a clear space between them. Ivy checks that the pieces don't touch. Lena holds the edge of the board while Ivy points at each mark in turn. The gap was deliberate this time, not a skip across the rough patch."
     "The visitor drew two separate pieces for Ivy."
     :after #("pieces-first") :carry #(pencil.id)
     :reveal #(#(pieces-ivy-a sheet) #(pieces-ivy-b sheet))
     :pattern "draw ivy separate pieces on ?thing")

    (Beat "count-pieces" "count-pieces" ivy.id
     "Ivy counts her two dark pieces, then Lena's one. ‘Two to one!’ she says, and jumps up and down in her boots. Lena checks the space between Ivy's marks and agrees with the count. Hal asks whether the marks would score the same under the other rule. Ivy shakes her head: her two pieces would not be one line without a gap."
     "Under the separate pieces rule, Ivy got two points and Lena got one."
     :after #("pieces-second") :pattern "count separate pieces with ?thing")

    (Beat "pieces-end" "pieces-end" hal.id
     "Hal writes the score on a small card and sets it beside the sheet: Ivy two, Lena one. You give Lena's pencil back to her hand. Ivy points to the space she asked for and grins. Lena traces her own long line in the air above the paper. The score card stays beside the marks they chose to make."
     "Hal displayed the separate pieces score and the visitor returned the pencil."
     :after #("count-pieces") :carry #(pencil.id)
     :reveal #(#(pieces-card board) #(pencil.id lena.id))
     :pattern "finish the pieces round with ?thing")

    (Beat "hal-memory" "hal-memory" hal.id
     "Hal taps his own forehead. ‘I saw three dark pieces and said three strokes. That was quick, but I hadn't watched Lena draw them.’ He looks at the trial sheet. ‘A mark can tell me where the pencil left something. It doesn't always tell me how many times the pencil went across the paper.’ Ivy nods at that."
     "Hal separated what he saw from what he had assumed."
     :after #("trace-count") :pattern "ask ?thing about his count")

    (Beat "lena-pencil" "lena-pencil" lena.id
     "‘It's mine,’ Lena says of the pencil. ‘I brought it out from my desk because I wanted to write the scores as well as draw.’ She likes the firm feel of it in her hand. The wood is tan, with a little gray. She looks at the board and adds, ‘The paper makes a difference too, not just the pencil.’"
     "Lena described her pencil and why she brought it outside."
     :after #("follow-gap") :pattern "ask ?thing about her pencil")

    (Beat "ivy-winning" "ivy-winning" ivy.id
     "Ivy raises both hands. ‘I like to win!’ Then she lowers one. ‘But I wanted to know what we were counting. Lena's gap didn't mean she drew three times.’ She points toward the trial sheet rather than any later marks. ‘If we play the pieces game, I can make a gap because we all know it counts.’"
     "Ivy explained why the counting rule matters to her."
     :after #("offer-pieces") :pattern "ask ?thing about winning")
    )
  :rooms [road.id home.id]
  :closed [home.id]
  :cast {lena.id road.id ivy.id road.id hal.id road.id}
  :props {pencil.id lena.id
          board road.id
          trial board
          test-mark None
          sheet None
          whole-lena None
          whole-ivy-a None
          whole-ivy-b None
          pieces-lena None
          pieces-ivy-a None
          pieces-ivy-b None
          whole-card None
          pieces-card None}
  :local {
    board (Entity "feature" "the low board" #("board")
      "A low board on the pavement has room for the sheets and pencil.")
    trial (Entity "feature" "the trial sheet" #("trial sheet")
      "The trial sheet has two marks on Ivy's side and three pieces on Lena's side. Two of Lena's pieces face each other across a gap.")
    test-mark (Entity "feature" "the test mark" #("test mark")
      "Two dark pieces with a gap between them mark Lena's single test stroke.")
    sheet (Entity "feature" "the round sheet" #("round sheet")
      "A sheet with a space for each player. Ask what is on the round sheet to follow the marks.")
    whole-lena (Entity "feature" "Lena's unbroken mark" #("lena unbroken mark")
      "A long dark line with no gap.")
    whole-ivy-a (Entity "feature" "Ivy's broken mark start" #("ivy broken mark start")
      "The first dark piece of Ivy's line.")
    whole-ivy-b (Entity "feature" "Ivy's broken mark end" #("ivy broken mark end")
      "The second dark piece of Ivy's line, across a gap from the first.")
    pieces-lena (Entity "feature" "Lena's single mark" #("lena single mark")
      "A long line in one dark piece.")
    pieces-ivy-a (Entity "feature" "Ivy's first piece" #("ivy first piece")
      "A short dark mark in Ivy's space.")
    pieces-ivy-b (Entity "feature" "Ivy's second piece" #("ivy second piece")
      "A short dark mark with a clear space between it and Ivy's first piece.")
    whole-card (Entity "feature" "the line score card" #("line score card")
      "The card says Lena one and Ivy none for lines without gaps.")
    pieces-card (Entity "feature" "the pieces score card" #("pieces score card")
      "The card says Ivy two and Lena one for separate pieces.")}
  :fixtures [board trial test-mark sheet whole-lena whole-ivy-a whole-ivy-b
             pieces-lena pieces-ivy-a pieces-ivy-b whole-card pieces-card]
  :open-holders {board "on" trial "on" sheet "on"}
  :aliases {lena.id #("lena") ivy.id #("ivy") hal.id #("hal")
            pencil.id #("pencil")}
  :answers {"where is the pencil" pencil-place
            "what did hal count" count-state
            "what did the test show" test-state
            "what rule is chosen" rule-state
            "what is on the round sheet" sheet-state
            "who is ahead" score-state
            "what did ivy say" ivy-state}
  :village v))

(setv common
  #("trace the count with hal"
    "follow the gap with lena"
    "offer a pieces rule to ivy"
    "what did the test show"
    "test the rough patch with lena"
    "what did the test show"
    "weigh the rules with ivy"
    "what is on the round sheet"
    "set out a fresh sheet with hal"
    "what is on the round sheet"
    "where is the pencil"
    "ask lena to lend the pencil"
    "where is the pencil"
    "settle the turns with ivy"
    "what rule is chosen"))

(setv walkthroughs
  {"whole-end"
   (+ common
      #("choose unbroken lines with lena"
        "what rule is chosen"
        "where is the pencil"
        "take pencil"
        "where is the pencil"
        "what is on the round sheet"
        "draw lena unbroken line on round sheet"
        "what is on the round sheet"
        "draw ivy broken line on round sheet"
        "what is on the round sheet"
        "who is ahead"
        "count unbroken lines with ivy"
        "who is ahead"
        "finish the line round with hal"))
   "pieces-end"
   (+ common
      #("choose separate pieces with ivy"
        "what rule is chosen"
        "where is the pencil"
        "take pencil"
        "where is the pencil"
        "what is on the round sheet"
        "draw lena single piece on round sheet"
        "what is on the round sheet"
        "draw ivy separate pieces on round sheet"
        "what is on the round sheet"
        "who is ahead"
        "count separate pieces with ivy"
        "who is ahead"
        "finish the pieces round with hal"))})

(setv optional-common
  #("trace the count with hal"
    "ask hal about his count"
    "follow the gap with lena"
    "ask lena about her pencil"
    "offer a pieces rule to ivy"
    "ask ivy about winning"
    "what did ivy say"
    "test the rough patch with lena"
    "weigh the rules with ivy"
    "set out a fresh sheet with hal"
    "ask lena to lend the pencil"
    "settle the turns with ivy"))

(setv optional-walkthroughs
  {"whole-end"
   (+ optional-common
      #("choose unbroken lines with lena"
        "take pencil"
        "draw lena unbroken line on round sheet"
        "draw ivy broken line on round sheet"
        "count unbroken lines with ivy"
        "finish the line round with hal"))
   "pieces-end"
   (+ optional-common
      #("choose separate pieces with ivy"
        "take pencil"
        "draw lena single piece on round sheet"
        "draw ivy separate pieces on round sheet"
        "count separate pieces with ivy"
        "finish the pieces round with hal"))})
