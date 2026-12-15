"A borrowed board and a boot mat on Milk Row."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      mat (v.fact "eastgate-25-milk-row-doormat")
      home (v.fact "eastgate-25-milk-row")
      street (v.fact "milk-row")
      lia (v.fact "lia-kent")
      mel (v.fact "mel-kent")
      enzo (v.fact "enzo-lane")
      board "mat-pattern-board"
      sheet "mat-pattern-sheet"
      box "mat-pattern-box"
      patch "mat-pattern-patch"
      stone "mat-pattern-stone"
      outline "mat-pattern-outline")

(assert (= (mat.attribute "base") "coir"))
(assert (and (= (mat.one "owner") home.id)
             (= (mat.one "kept-at") home.id)))
(assert (not (mat.allowed? "shift" lia.id)))
(assert (and (= (get home.fields "access") "family")
             (= (home.one "street") street.id)))
(assert (and (= (get lia.fields "pronouns") "she")
             (= (get mel.fields "pronouns") "they")
             (= (get enzo.fields "pronouns") "he")))

(setv entry-room street.id
      anchor-facts #("eastgate-25-milk-row-doormat" "eastgate-25-milk-row"
                     "milk-row" "lia-kent" "mel-kent" "enzo-lane"))

(defn board-place [w] (at-item w board))
(defn sheet-place [w] (at-item w sheet))
(defn mat-place [w] (at-item w mat.id))
(defn stone-place [w] (at-item w stone))

(defn plan-state [w]
  (cond
    (in "flat-end" w.story)
      "Mel's marked sheet is on the board. Enzo agreed to leave the board until Mel finishes."
    (in "folded-end" w.story)
      "Mel's marked sheet is on the box. Enzo has his board back."
    (in "board-returned" w.story)
      "Enzo has his board back. Mel is working on the sheet on the box."
    (in "sheet-on-board" w.story)
      "Enzo agreed to a little more time. Mel has the sheet on the board again."
    (in "time-agreed" w.story)
      "Enzo agreed to a little more time. The sheet is still on the paving."
    (in "extend-choice" w.story)
      "Mel has asked for more time, but Enzo has not yet agreed."
    (in "sheet-on-box" w.story)
      "Mel chose to return the board. The sheet is on the box; Enzo has not yet taken the board."
    (in "return-choice" w.story)
      "Mel chose to return the board and work on the box. The board has not been returned yet."
    True "Mel has not chosen whether to return the board now or ask Enzo for more time."))

(defn outline-state [w]
  (cond
    (in "straight-outline" w.story)
      "Mel marked a straight edge on the sheet using the board."
    (in "free-outline" w.story)
      "Mel marked the edge on the sheet by hand. It has a small bend."
    True "Mel has not yet marked the edge of the pattern."))

(defn paper-state [w]
  (cond
    (in "sheet-on-board" w.story)
      "The sheet fell onto the paving. Mel has since put it back on the board."
    (in "sheet-on-box" w.story)
      "The sheet fell onto the paving. Mel has since put it on the box."
    (in "steady" w.story)
      "The sheet slipped off the board onto the paving."
    True "The sheet is on the borrowed board."))

(defn agreement-state [w]
  (cond
    (in "board-returned" w.story)
      "Enzo asked for his board back and has it now."
    (in "time-agreed" w.story)
      "Enzo agreed that Mel can keep the board a little longer for the pattern."
    (in "extend-choice" w.story)
      "Mel has asked to keep the board a little longer. Enzo has not answered yet."
    (in "hear-enzo" w.story)
      "Enzo asked for his board back now."
    True "Enzo is waiting beside Mel; he has not yet explained why he needs the board."))

(setv story-type
  (connected-story
    "Mel's Edge on Milk Row"
    street.id
    "Mel is trying to keep a large sheet flat on a borrowed board outside 25 Milk Row. The board slides on a low box as Enzo reaches for it. ‘I need that back now,’ he says. Mel catches one corner, but the sheet is beginning to curl. Lia stands beside them, holding a piece of chalk. The family doormat is inside the house, not out on the street."
    "Help Mel save the sheet and finish a pattern while working with Enzo's borrowed board."
    {"folded-end" #("board-returned" "Enzo has his board. Mel's hand-drawn pattern rests on the box.")
     "flat-end" #("board-borrowed" "Mel's pattern lies on the board, which Enzo has agreed to lend a little longer.")}
    #(
      (Beat "mat-with-lia" "mat-with-lia" lia.id
        "Lia gives the chalk a turn between her fingers. ‘The mat at home is coir, and it's good for wiping boots,’ she says. ‘It stays on our floor. We don't need to bring it out to make another one.’ She remembers its plain gray face and rounded edge. ‘Mel can draw what they remember. It doesn't have to be the very same shape.’"
        "Lia described the family mat without offering it for a loan."
        :pattern "ask ?thing about the family mat")

      (Beat "steady" "steady" mel.id
        "You catch the low box as Mel lifts the board's near edge. They thought the sheet would stay against it, but the paper slips free and lands on the paving with a dry flap. ‘Oh! I should have held the sheet, not the board,’ Mel says. Enzo stops reaching. The board is still on the box; the sheet is on the street."
        "Mel lifted the board and the sheet slipped onto the paving."
        :reveal #(#(sheet patch))
        :pattern "steady the box with ?thing")

      (Beat "hear-enzo" "hear-enzo" enzo.id
        "Enzo bends to see the paper without stepping on it. ‘I lent Mel the board for this pattern. I need it back for my own drawing now,’ he says. He holds his hands apart to show how his paper keeps folding without a firm surface. ‘I can wait while you deal with that sheet, but I can't pretend I didn't ask for the board.’"
        "Enzo explained why he asked for his board back."
        :after #("steady")
        :pattern "hear the request from ?thing")

      (Beat "test-paper" "test-paper" mel.id
        "Mel kneels and lifts just one corner of the sheet. A few grains of grit fall away; the paper has a crease but no tear. They lower the corner again. ‘It'll still work,’ they say, their voice less worried. Lia offers the chalk, then keeps it in her hand while Mel looks at the empty part of the box beside the board."
        "Mel found a crease but no tear in the fallen sheet."
        :after #("hear-enzo")
        :pattern "test the fallen paper with ?thing")

      (Beat "weigh-plans" "weigh-plans" mel.id
        "Mel points first to the box, then to Enzo's board. ‘I could give it back and draw on the box. The edge might be a bit bent. Or I could ask Enzo for more time and use his straight edge.’ Lia says the pattern is for a new boot mat, not a tracing of the one indoors. Enzo waits for Mel to choose what to ask."
        "Mel compared returning the board with asking for more time."
        :after #("test-paper")
        :pattern "weigh the two plans with ?thing")

      (Beat "return-choice" "return-choice" mel.id
        "‘Let's give the board back,’ Mel says. They point to a clear part of the box, where the sheet could rest once there is room to work. ‘I'll draw the edge myself. You can tell me if it goes too far round.’ Enzo nods but leaves the board where it is while Mel gets ready. The paper remains on the paving."
        "Mel chose to return the board and draw by hand."
        :after #("weigh-plans") :group "board-choice"
        :pattern "choose the box with ?thing")

      (Beat "clear-box" "clear-box" mel.id
        "You hold the box steady while Mel brushes a little grit from its open side with their sleeve. The box has no long straight edge like Enzo's board, but there is enough flat space for the sheet. Lia passes Mel the chalk. ‘A bend isn't the end of the world,’ she says. Mel smiles and reaches toward the paper."
        "Mel made a place on the box for the sheet."
        :after #("return-choice")
        :pattern "clear the box with ?thing")

      (Beat "sheet-on-box" "sheet-on-box" mel.id
        "You lift one end of the sheet while Mel takes the other. Together you lay it on the clear side of the box, away from Enzo's board. Mel smooths the crease with an open hand, leaving the corners where they can be seen. ‘There,’ they say. ‘It won't be quite flat, but I can reach all the way across it.’"
        "The sheet moved from the paving to the box."
        :after #("clear-box") :reveal #(#(sheet box))
        :pattern "lift the paper to the box with ?thing")

      (Beat "board-returned" "board-returned" enzo.id
        "You slide the clear board toward Enzo, and he takes it in both hands. Its edge gives a soft scrape against the box before it comes free. ‘That's the one,’ he says. He turns it upright beside him, ready for his own drawing, and looks back at Mel's sheet. The paper stays on the box; the board is in Enzo's hands."
        "Enzo took back the borrowed board."
        :after #("sheet-on-box") :reveal #(#(board enzo.id))
        :pattern "return the board to ?thing")

      (Beat "free-outline" "free-outline" mel.id
        "Mel sets the chalk to the paper and draws slowly along the box. Halfway across, the line bends. They stop, then keep going rather than rub it out. You hold the far corner so it doesn't curl under their hand. ‘A boot won't mind that bit,’ Mel says. Lia leans closer to see the new line without touching it."
        "Mel drew an edge by hand; it has a small bend."
        :after #("board-returned") :reveal #(#(outline sheet))
        :pattern "draw the free edge with ?thing")

      (Beat "folded-end" "folded-end" mel.id
        "Mel folds one corner of the sheet back to see how wide the pattern will be, then opens it again on the box. The bent chalk line is still visible. ‘I can use that,’ they say. Enzo salutes with a little lift of his board and heads a step toward his own work. Lia hands Mel the chalk cap."
        "Mel finished a hand-drawn pattern on the box."
        :after #("free-outline")
        :pattern "finish the box pattern with ?thing")

      (Beat "extend-choice" "extend-choice" enzo.id
        "You help Mel put the question to Enzo. ‘Could I keep your board a little longer?’ they ask. ‘I only need to mark this edge.’ Enzo looks at his hands, then at the sheet. He hasn't answered yet, and he doesn't reach for the board. Lia waits too, with the chalk ready if Mel needs it."
        "Mel asked Enzo for more time with the board."
        :after #("weigh-plans") :group "board-choice"
        :pattern "request more board time from ?thing")

      (Beat "time-agreed" "time-agreed" enzo.id
        "‘All right,’ Enzo says. ‘Finish that edge, then bring the board to me. I'll start my drawing in my notebook while you work.’ He gives Mel a quick smile. Mel thanks him and checks that the board is steady on the box. The agreement changes the time of the return, not the board's place; it is still on the box."
        "Enzo agreed to lend the board until the edge is finished."
        :after #("extend-choice")
        :pattern "agree on the extra time with ?thing")

      (Beat "sheet-on-board" "sheet-on-board" mel.id
        "You take one end of the sheet and Mel takes the other. Together you lift it from the paving and spread it on the board. The crease makes a small ridge. Mel presses it down with their palm while you hold the board still. Enzo watches the corner rather than reaching for it, and Lia offers Mel the chalk."
        "The sheet moved from the paving back onto the board."
        :after #("time-agreed") :reveal #(#(sheet board))
        :pattern "lift the paper to the board with ?thing")

      (Beat "straight-outline" "straight-outline" mel.id
        "Mel sets the chalk against the board's long edge. You hold the sheet flat while they draw; the chalk makes a faint, dry sound all the way across. Mel lifts it and peers along the line. ‘That is much closer to straight than my first try,’ they say. Enzo opens his notebook beside the box and starts a small drawing of his own."
        "Mel marked a straight edge using the borrowed board."
        :after #("sheet-on-board") :reveal #(#(outline sheet))
        :pattern "mark the straight edge with ?thing")

      (Beat "flat-end" "flat-end" mel.id
        "Mel lifts the chalk and puts a finger at each end of the line. ‘There. I can use that edge for the rest of the pattern.’ The sheet remains flat on the board while they look at it. Enzo closes his notebook for a moment. ‘Bring the board when you're done,’ he says, and Mel nods."
        "Mel finished the straight edge while the board remained on loan."
        :after #("straight-outline")
        :pattern "finish the board pattern with ?thing")

      (Beat "mel-memory" "mel-memory" mel.id
        "‘I saw the mat inside before I came out,’ Mel says. ‘It's gray and round at the ends. I like that shape, but I want a new mat to be a little longer for muddy boots.’ They draw the shape in the air with one finger. ‘I'm making a paper pattern first, so I can see if it looks right.’"
        "Mel described the mat they remembered and the pattern they want."
        :pattern "ask ?thing about the shape")

      (Beat "enzo-drawing" "enzo-drawing" enzo.id
        "Enzo taps the cover of his notebook. ‘I wanted the board under a larger drawing. This little book will do for a start, but the pages don't give me much room.’ He opens his hands as if measuring a sheet. ‘Mel asked before borrowing the board. I should have said sooner when I would need it again.’"
        "Enzo described his own drawing and the loan."
        :pattern "ask ?thing about his drawing")

      (Beat "lia-step" "lia-step" lia.id
        "Lia points toward the house. ‘There's a high step at the front,’ she says. ‘That's one reason I like a dry mat where it belongs, ready for boots.’ She turns back to Mel's work outside. ‘A paper pattern can stay out here with us. We can decide what to do with it without going inside.’"
        "Lia explained why the dry family mat is useful at home."
        :pattern "ask ?thing about the step")

      (Beat "mel-pattern" "mel-pattern" mel.id
        "Mel holds their hands a little way apart. ‘I want a mat wide enough for both boots,’ they say, ‘but not so wide that it takes up the whole place.’ They look at Lia and add, ‘And I want to make my own shape. The one at home gave me the idea; it doesn't have to be a copy.’"
        "Mel explained the size and purpose of the new pattern."
        :pattern "ask ?thing about the pattern")

      (Beat "enzo-edge" "enzo-edge" enzo.id
        "‘A straight edge helps if you want a straight line,’ Enzo says, ‘but it isn't the only way to make a useful pattern.’ He runs a finger through the air, first straight, then in a curve. ‘I'd mark the length before worrying about the corners. Mel can decide how round those should be after that.’"
        "Enzo offered an idea for drawing the pattern."
        :after #("hear-enzo")
        :pattern "ask ?thing about a straight edge")

      (Beat "lia-chalk" "lia-chalk" lia.id
        "Lia shows you the chalk. Its end is broad and a little uneven from use. ‘A light line first,’ she suggests. ‘If Mel wants to change the shape, it will be easier to see the new line beside it.’ She smiles at Mel. ‘It's your pattern. I can hold a corner or pass the chalk, but you make the marks.’"
        "Lia offered the chalk and left the drawing to Mel."
        :pattern "ask ?thing about the chalk")

      (Beat "move-stone" "move-stone" lia.id
        "Lia notices a small stone on the paving. With her free hand she picks it up and sets it on the corner of the box, leaving the working space clear. ‘There if a corner needs a little weight,’ she says. Mel touches the stone and nods. It stays on the box; nobody has put it on the paper."
        "Lia moved a small stone from the paving to the box."
        :reveal #(#(stone box))
        :pattern "save the small stone with ?thing")
    )
    :rooms [street.id home.id]
    :closed [home.id]
    :cast {lia.id street.id mel.id street.id enzo.id street.id}
    :props {mat.id home.id board box sheet board box street.id patch street.id
            stone patch outline None}
    :local {
      board (Entity "feature" "borrowed board" #("board")
        "Enzo's board has a long straight edge and a smooth face.")
      sheet (Entity "feature" "pattern sheet" #("sheet" "paper")
        "A large sheet of paper for Mel's boot mat pattern.")
      box (Entity "feature" "low box" #("box")
        "A low box with a flat top and room to work.")
      patch (Entity "feature" "paved patch" #("patch" "paving")
        "A clear patch of paving beside the low box.")
      stone (Entity "feature" "small stone" #("stone")
        "A small stone, heavy enough to hold a paper corner.")
      outline (Entity "feature" "chalk edge" #("edge" "line")
        "A chalk mark on Mel's pattern sheet.")}
    :fixtures [mat.id board sheet box patch stone outline]
    :open-holders {box "on" patch "on" board "on" sheet "on"}
    :aliases {lia.id #("lia") mel.id #("mel") enzo.id #("enzo")
              mat.id #("doormat" "mat")}
    :answers {
      "where is the board" board-place
      "where is the sheet" sheet-place
      "where is the mat" mat-place
      "where is the stone" stone-place
      "what is the plan" plan-state
      "what is on the pattern" outline-state
      "what happened to the sheet" paper-state
      "what did enzo agree" agreement-state}
    :village v))

(setv common
  #("ask lia about the family mat"
    "where is the sheet"
    "where is the board"
    "what happened to the sheet"
    "steady the box with mel"
    "where is the sheet"
    "what happened to the sheet"
    "hear the request from enzo"
    "test the fallen paper with mel"
    "weigh the two plans with mel"
    "what is the plan"))

(setv return-route
  #("choose the box with mel"
    "what is the plan"
    "clear the box with mel"
    "where is the sheet"
    "lift the paper to the box with mel"
    "where is the sheet"
    "where is the board"
    "return the board to enzo"
    "where is the board"
    "what is on the pattern"
    "draw the free edge with mel"
    "what is on the pattern"
    "finish the box pattern with mel"))

(setv extend-route
  #("request more board time from enzo"
    "what did enzo agree"
    "agree on the extra time with enzo"
    "what did enzo agree"
    "where is the sheet"
    "lift the paper to the board with mel"
    "where is the sheet"
    "what is on the pattern"
    "mark the straight edge with mel"
    "what is on the pattern"
    "finish the board pattern with mel"))

(setv walkthroughs
  {"folded-end" (+ common return-route)
   "flat-end" (+ common extend-route)})

(setv optional-walkthroughs
  {"folded-end"
    (+ common
      #("ask mel about the shape"
        "ask enzo about his drawing"
        "ask lia about the step"
        "ask mel about the pattern"
        "ask enzo about a straight edge"
        "ask lia about the chalk"
        "where is the stone"
        "save the small stone with lia"
        "where is the stone")
      return-route)
   "flat-end"
    (+ common
      #("ask mel about the shape"
        "ask enzo about his drawing"
        "ask lia about the step"
        "ask mel about the pattern"
        "ask enzo about a straight edge"
        "ask lia about the chalk"
        "where is the stone"
        "save the small stone with lia"
        "where is the stone")
      extend-route)})
