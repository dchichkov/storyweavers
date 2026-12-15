"An open seam on Market Walk."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      book (v.fact "ned-lloyd-notebook")
      ned (v.fact "ned-lloyd")
      jem (v.fact "jem-nash")
      reem (v.fact "reem-moss")
      home (v.fact "eastgate-31-market-walk")
      street (v.fact "market-walk")
      table "ned-seam-table"
      board "ned-seam-board"
      strip "ned-seam-strip"
      drawing "ned-seam-drawing")

(assert (and (= (book.one "owner") ned.id)
             (book.allowed? "shift" ned.id)))
(assert (and (= (book.attribute "base") "paper")
             (= (book.attribute "state") "ready")
             (= (book.attribute "loan") "ask")))
(assert (and (= (get home.fields "access") "family")
             (= (home.one "street") street.id)))
(assert (and (= (get ned.fields "pronouns") "he")
             (= (get jem.fields "pronouns") "they")
             (= (get reem.fields "pronouns") "she")))
(assert (and (= (street.attribute "access") "open")
             (in ned.id (jem.targets "neighbor"))
             (in ned.id (reem.targets "neighbor"))))

(setv entry-room street.id
      anchor-facts #("ned-lloyd-notebook" "ned-lloyd" "jem-nash"
                     "reem-moss" "eastgate-31-market-walk" "market-walk"))

(defn notebook-place [w]
  (at-item w book.id))

(defn strip-place [w]
  (at-item w strip))

(defn drawing-place [w]
  (at-item w drawing))

(defn seam-state [w]
  (cond
    (in "bridge" w.story)
      "Ned's paper bridge holds the loose fold for now. It covers the faint crossing line."
    (in "raise" w.story)
      "The open notebook rests on the board. Its loose loop and crossing line remain visible."
    (in "catch" w.story)
      "The notebook is open on the table, with a loose loop at the parted seam."
    True
      "The seam has just parted, and the notebook is slipping from Ned's hands."))

(defn jem-view [w]
  (cond
    (in "bridge" w.story)
      "The paper bridge covers the crossing line. Jem saw it before the bridge went on."
    (in "compare" w.story)
      "Jem can see the faint line crossing the loose loop and the page."
    (in "catch" w.story)
      "Jem can see the loose loop, but has not yet compared the faint line across it."
    True
      "Jem saw the notebook slip, but has not yet had a close view of the seam."))

(defn choice-state [w]
  (cond
    (in "choose-fix" w.story)
      (if (in "bridge" w.story)
        "Ned chose a paper bridge, and the bridge is now in place."
        "Ned chose a paper bridge; the strip has not yet been moved.")
    (in "choose-keep" w.story)
      (if (in "raise" w.story)
        "Ned chose to keep the seam open as evidence; the notebook is now on the board."
        "Ned chose to keep the seam open; the notebook has not yet been moved to the board.")
    True
      "Ned has not chosen between a bridge and keeping the seam open."))

(defn test-state [w]
  (if (in "trial" w.story)
    "Jem tried to smooth the fold. It shifted the loop instead of closing the gap."
    "Jem has not tried to smooth the fold."))

(setv story-type
  (connected-story
    "Ned's Line Across the Fold"
    street.id
    "A small green notebook slips from Ned's hands on Market Walk. Its seam has just parted, and a loop of paper catches the light as the book tips toward the paving. Jem has a small table out beside the path, and Reem is close enough to see the fall. Ned reaches after the book. ‘Please catch the other side!’ he calls."
    "Help Ned decide what to do with the open seam, then carry out his choice."
    {"fix-end" #("paper-bridge" "The notebook rests on the table with a paper bridge across its fold.")
     "keep-end" #("open-evidence" "The notebook rests open on the board, with a drawing beside it.")}

    #((Beat "catch" "catch-notebook" ned.id
       "You catch the low side while Ned takes the other. Together you set the notebook open on Jem's table. It smells slightly of wood; a little paper loop stands up at the seam. Ned keeps a hand near the page. ‘That was nearly on the paving,’ he says. ‘Thank you. I brought it out to write, not to take it apart.’"
       "Ned and the visitor caught the notebook and set it on the table."
       :reveal #(#(book.id table))
       :pattern "catch the notebook with ?thing")

      (Beat "trial" "test-fold" jem.id
       "Jem thinks the loop is a loose fastening. ‘Perhaps it just needs to lie flat,’ they say. With Ned's nod, they ease the fold down. The loop shifts sideways and the gap opens wider instead. Jem lifts their hand at once. ‘No, that didn't work. I thought it was holding the page, but something has pulled it out.’"
       "Jem's attempt to smooth the fold shifted the loop instead."
       :after #("catch")
       :pattern "test the fold with ?thing")

      (Beat "point" "point-loop" reem.id
       "You point to the pale loop without touching it. Reem bends close, her voice soft. ‘There's a line on it, and another on the page. They almost meet.’ Ned turns his head to catch the light. Jem moves aside for him. From here the marks are faint enough that none of them is ready to say what made them."
       "The visitor directed Reem's attention to two faint marks."
       :after #("trial")
       :pattern "point to the loop for ?thing")

      (Beat "compare" "compare-marks" reem.id
       "Reem follows the line with her eye from the page to the loop. ‘It goes across both, but the ends don't meet now.’ Ned blinks. ‘My pencil was across the fold when I closed it. I pulled the book free.’ Jem looks again. Their fastening idea no longer fits so well; the line suggests the loop moved when Ned pulled."
       "Reem compared the crossing marks; Ned remembered pulling the book free."
       :after #("point")
       :pattern "compare the marks with ?thing")

      (Beat "lift" "lift-page" ned.id
       "Ned lifts the outer edge of the page just enough to show the fold underneath. The loop rises with it. ‘I felt a catch, then gave a little pull,’ he says. ‘I didn't see exactly what caught.’ He lowers the page where it was. Reem agrees that the line is useful evidence, not a full view of what happened inside."
       "Ned showed that the loop rises with the page."
       :after #("compare")
       :pattern "lift the page with ?thing")

      (Beat "screen" "screen-strip" jem.id
       "A breeze lifts the end of a paper strip on the table. You put a hand beside it, and Jem sets the end back down. ‘I brought that for a label,’ they say. ‘Ned can use it if he wants.’ The strip is long enough to cross the fold. Reem notes that it would also cover part of the faint line."
       "The visitor stopped the strip from blowing off the table."
       :after #("lift")
       :pattern "screen the strip with ?thing")

      (Beat "weigh" "weigh-options" ned.id
       "Ned runs a finger along the table, away from the book. ‘I want to write in it today. But I'd also like to know what caught, so I don't do it again.’ Jem offers the strip as a bridge. Reem points to a board beside the table: the book could rest open there while she draws the marks. Ned asks which you would try."
       "Ned considered a paper bridge or leaving the seam open for a drawing."
       :after #("screen")
       :pattern "weigh the options with ?thing")

      (Beat "choose-fix" "choose-bridge" ned.id
       "‘Let's try the bridge,’ Ned says after hearing your suggestion. He wants a fold that will hold still while he writes, even if he has to look at the covered line later. Jem offers to show him where the strip can fit. Ned has not touched the strip yet; the notebook remains open on the table, with the marks showing."
       "Ned chose the bridge without moving the strip."
       :after #("weigh") :group "seam-choice"
       :pattern "choose the bridge with ?thing")

      (Beat "bridge" "bridge-seam" ned.id
       "Ned asks you to hold one end of the strip. Together you slide its ends under the two sound folds, laying its middle across the loose loop. Ned presses gently. The loop stays down when he lifts his finger. ‘There,’ he says, and tries a small movement of the page. The strip stays in place, though it is only a paper bridge."
       "Ned and the visitor fitted the strip across the loose fold."
       :after #("choose-fix")
       :reveal #(#(strip book.id))
       :pattern "bridge the seam with ?thing")

      (Beat "cost" "find-cost" jem.id
       "Jem leans in, ready to compare the line once more. ‘Oh. The middle has gone.’ The strip covers the very place where the marks crossed the fold. Ned had hoped to write now and study that crossing afterward; he cannot see it with the bridge in place. Reem can still see the ends, but they don't show the whole line."
       "The bridge covers the crossing that Jem wanted to compare."
       :after #("bridge")
       :pattern "find the covered mark with ?thing")

      (Beat "fix-end" "finish-bridge" ned.id
       "Ned rests his hand on the clear part of the page and writes a short note. The fold holds through those few words. ‘That will do for today,’ he says, though he looks once at the strip. Jem offers to help him look under it another time. The notebook stays on the table, the paper bridge still across its seam."
       "Ned wrote with the temporary bridge in place."
       :after #("cost")
       :pattern "finish the bridge with ?thing")

      (Beat "choose-keep" "choose-evidence" ned.id
       "Ned listens to your suggestion and looks again at the faint crossing. ‘Leave it open, then. I can write somewhere else for now.’ Reem offers to draw what she can see, and Jem turns the board so its broad side faces him. Nobody moves the notebook yet. The loose loop and the two parts of the line remain where they are."
       "Ned chose to keep the seam open without moving the notebook."
       :after #("weigh") :group "seam-choice"
       :pattern "choose the open seam with ?thing")

      (Beat "raise" "raise-notebook" ned.id
       "You steady the board while Ned lifts his notebook by its outer edges and places it open on the board. The board supports both pages without pressing the loop flat. Jem turns it a little toward the soft daylight. ‘I can see the crossing from here,’ they say. Ned keeps the notebook open rather than testing the fold again."
       "Ned moved the open notebook from the table to the board."
       :after #("choose-keep")
       :reveal #(#(book.id board))
       :pattern "raise the notebook with ?thing")

      (Beat "draw" "draw-crossing" reem.id
       "Reem sets a sheet on the table and draws the page, the loop and the two faint ends of the line. She leaves a gap where she cannot see underneath. ‘This is what I can see now,’ she says. ‘It isn't a picture of the inside.’ You point out the angle of the loop, and she adds it to the drawing."
       "Reem drew the visible crossing and left the hidden part blank."
       :after #("raise")
       :reveal #(#(drawing table))
       :pattern "draw the crossing with ?thing")

      (Beat "keep-end" "finish-evidence" ned.id
       "Ned studies Reem's drawing beside the open notebook. ‘That gap belongs in the picture,’ he says. ‘We didn't see under there.’ He leaves the book on the board and accepts that he cannot use its fold for writing just yet. Jem smiles at the loose loop. ‘One thing: I won't call it a fastening again without looking.’"
       "Ned left the seam open and kept Reem's drawing beside it."
       :after #("draw")
       :pattern "finish the open seam with ?thing")

      (Beat "paper-talk" "ask-paper" ned.id
       "Ned taps the table beside the notebook, not the page. ‘It's a small book, and the paper is light. I like carrying it because it fits my hand.’ He smiles at the thought of the fall. ‘I usually keep it at my desk. Today I wanted to make a note out here, while I could still remember the words.’"
       "Ned explained why he brought his notebook outside."
       :after #("catch")
       :pattern "ask ?thing about the paper")

      (Beat "jem-talk" "ask-guess" jem.id
       "Jem rubs a thumb against the edge of the table. ‘I saw a loop and thought fastening. That was a quick guess, not something Ned told me.’ They smile at him. ‘You were right to ask me to use only one finger.’ Ned says the small movement was enough to show that the fold would not simply lie flat."
       "Jem explained the guess behind their failed test."
       :after #("trial")
       :pattern "ask ?thing about the guess")

      (Beat "reem-talk" "ask-line" reem.id
       "‘A line can tell us where two surfaces met,’ Reem says, holding two fingers close together. ‘It doesn't tell us everything that happened before or after.’ She remembers Ned's account of the pencil and the pull. ‘I would draw the parts I can actually see, and leave the rest blank. A neat picture isn't worth a made up answer.’"
       "Reem explained what a visible line can and cannot show."
       :after #("compare")
       :pattern "ask ?thing about the line")

      (Beat "wish-talk" "ask-writing" ned.id
       "‘I had a few words in mind,’ Ned says. ‘Nothing that has to be sent today. I just don't want to lose them while we're all peering at a fold.’ Reem offers him a spare sheet if he needs one. He thanks her. Jem says a little delay is better than making him write on a page that won't stay still."
       "Ned explained why writing matters to him today."
       :after #("catch")
       :pattern "ask ?thing about writing")

      (Beat "board-talk" "ask-board" jem.id
       "Jem points toward the board. ‘I brought it along with the table. It has a broad, plain face, so there's room for both sides of a small book.’ They don't claim it will mend anything. ‘It can hold the book open while we look. I would still want Ned to decide when he's ready to close it.’"
       "Jem described the board as a support, not a repair."
       :after #("catch")
       :pattern "ask ?thing about the board")

      (Beat "memory-talk" "ask-pull" ned.id
       "Ned closes his fingers around an imaginary pencil. ‘I remember the catch and the pull. I didn't look at the seam before I pulled, so I can't say where the loop was then.’ He pauses, then adds, ‘I was in a hurry to get the words down.’ Reem thanks him for separating what he felt from what he saw."
       "Ned distinguished his memory of the pull from an unseen detail."
       :after #("compare")
       :pattern "ask ?thing about the pull"))

    :rooms [street.id home.id]
    :closed [home.id]
    :cast {ned.id street.id jem.id street.id reem.id street.id}
    :props {book.id ned.id
            table street.id
            board street.id
            strip table
            drawing None}
    :local {table (Entity "feature" "the small table" #("table")
                    "Jem's small table stands beside the public path.")
            board (Entity "feature" "the broad board" #("board")
                    "A broad, plain board rests beside the table.")
            strip (Entity "feature" "the paper strip" #("strip")
                    "A narrow strip of paper, long enough to cross the fold of the notebook.")
            drawing (Entity "feature" "the crossing drawing" #("drawing")
                      "Reem's drawing shows the visible page, loop and ends of the line.")}
    :details {ned.id "Ned Lloyd has a low voice and wire glasses."
              jem.id "Jem Nash has a quick smile and a low voice."
              reem.id "Reem Moss has a soft voice and is welcoming."
              book.id "Ned's small green notebook has a plain cover and rounded edges."
              street.id "The paved walk rises gently past Ned's home. Jem's table stands beside the path."}
    :aliases {ned.id #("ned")
              jem.id #("jem")
              reem.id #("reem")
              book.id #("notebook" "book")}
    :fixtures [book.id table board strip drawing]
    :open-holders {table "on" board "on" book.id "in"}
    :answers {"where is neds notebook" notebook-place
              "where is the paper strip" strip-place
              "where is the drawing" drawing-place
              "what happened to the seam" seam-state
              "what can jem see" jem-view
              "what did ned choose" choice-state
              "what did the test show" test-state}
    :village v))

(setv common
  #("catch the notebook with ned"
    "where is neds notebook"
    "what happened to the seam"
    "test the fold with jem"
    "what did the test show"
    "point to the loop for reem"
    "compare the marks with reem"
    "what can jem see"
    "lift the page with ned"
    "screen the strip with jem"
    "weigh the options with ned"
    "what did ned choose"))

(setv walkthroughs
  {"fix-end"
   (+ common
      #("choose the bridge with ned"
        "what did ned choose"
        "where is the paper strip"
        "what can jem see"
        "bridge the seam with ned"
        "where is the paper strip"
        "what happened to the seam"
        "what can jem see"
        "find the covered mark with jem"
        "finish the bridge with ned"))
   "keep-end"
   (+ common
      #("choose the open seam with ned"
        "what did ned choose"
        "where is neds notebook"
        "what can jem see"
        "raise the notebook with ned"
        "where is neds notebook"
        "what happened to the seam"
        "what can jem see"
        "draw the crossing with reem"
        "where is the drawing"
        "finish the open seam with ned"))})

(setv optional-commands
  #("ask ned about the paper"
    "ask jem about the guess"
    "ask reem about the line"
    "ask ned about writing"
    "ask jem about the board"
    "ask ned about the pull"))

(setv optional-walkthroughs
  {"fix-end"
   (+ common optional-commands
      #("choose the bridge with ned"
        "where is the paper strip"
        "bridge the seam with ned"
        "where is the paper strip"
        "what can jem see"
        "find the covered mark with jem"
        "finish the bridge with ned"))
   "keep-end"
   (+ common optional-commands
      #("choose the open seam with ned"
        "where is neds notebook"
        "raise the notebook with ned"
        "where is neds notebook"
        "draw the crossing with reem"
        "where is the drawing"
        "finish the open seam with ned"))})
