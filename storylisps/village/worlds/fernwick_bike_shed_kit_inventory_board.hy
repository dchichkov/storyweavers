"A sheet, a list, and two ways to cover it."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      board (v.fact "fernwick-bike-shed-kit-inventory-board")
      shed (v.fact "fernwick-bike-shed")
      road (v.fact "bracken-hill")
      beth (v.fact "beth-knox")
      sam (v.fact "sam-flint")
      table "kit-cover-street-table"
      list-card "kit-cover-list-card"
      sheet "kit-cover-sheet"
      weight "kit-cover-stone")

(assert (and (= (get shed.fields "access") "staff")
             (= (road.attribute "access") "open")))
(assert (and (= (board.attribute "base") "wood")
             (= (board.one "owner") shed.id)))
(assert (board.allowed? "shift" beth.id))
(assert (and (= (get beth.fields "pronouns") "she")
             (= (get sam.fields "pronouns") "they")))
(assert (and (in sam.id (shed.targets "workers"))
             (= (shed.one "street") road.id)))

(setv entry-room road.id
      anchor-facts #("fernwick-bike-shed-kit-inventory-board"
                     "fernwick-bike-shed" "bracken-hill"
                     "beth-knox" "sam-flint"))

(defn list-place [w]
  (cond
    (= (.get w.positions board.id) beth.id)
    "Beth has the board. The list card is on it, but she is holding it toward herself."
    (= (.get w.positions sheet) board.id)
    "The list card is on the board, under the cover sheet. Its words are hidden."
    (= (.get w.positions board.id) table)
    "The list card is on the board on the street table. Its words are visible."
    True (at-item w list-card)))

(defn sheet-place [w]
  (cond
    (= (.get w.positions sheet) board.id)
    "The cover sheet is on the board, over the list card."
    (= (.get w.positions sheet) table)
    "The cover sheet is on the street table, beside the board."
    True (at-item w sheet)))

(defn stone-place [w]
  (cond
    (= (.get w.positions weight) sheet)
    "The smooth stone is on the cover sheet."
    (= (.get w.positions weight) board.id)
    "The smooth stone is on the board, at the edge of the list card."
    True (at-item w weight)))

(defn reading [w]
  (cond
    (= (.get w.positions board.id) beth.id)
    "Beth is holding the board toward herself; you cannot read the card yet."
    (= (.get w.positions sheet) board.id)
    "The sheet hides the writing on the card."
    True
    "You can read the card: pump, chain, and spare, with an empty space after spare."))

(defn discovery [w]
  (cond
    (in "notice-space" w.story)
    "Beth found an empty space after spare. Sam says they had not yet written what was needed there."
    (in "read-card" w.story)
    "Sam has read the card aloud, including the word spare. No one has checked the space after it yet."
    (in "notice-cover" w.story)
    "The sheet kept the card covered, but Sam could not read through it."
    True
    "No one has tested both meanings of cover yet."))

(defn plan [w]
  (cond
    (in "cover-end" w.story)
    "Beth and Sam chose the cover sheet. It is weighted over the list."
    (in "open-end" w.story)
    "Beth and Sam chose to leave the list visible, with the stone at its edge."
    (in "choose-cover" w.story)
    "They chose the cover sheet; the choice itself did not move it."
    (in "choose-open" w.story)
    "They chose the visible list; the choice itself did not move the stone."
    (in "compare" w.story)
    "Both ways have been discussed, but neither has been chosen."
    True
    "They have not chosen how to leave the list."))

(setv story-type
 (connected-story
  "Sam's Two Meanings of Cover"
  road.id
  "‘Cover the list!’ Sam calls. Beth stops with the little red inventory board in her hands. Sam reaches for a sheet of paper, then stops too. ‘I meant the list for the next shift,’ they say, but Beth is already looking at the sheet. A breeze lifts one corner of the card on the board. Outside the Bike Shed, a small table gives all three of you room to find out what Sam meant."
  "Try both meanings of cover, then help Beth and Sam choose what to leave on the board."
  {"cover-end" #("covered-list"
                  "The sheet stays over the list, held by the stone.")
   "open-end" #("visible-list"
                 "The list stays visible, held at its edge by the stone.")}
  #(
    (Beat "call" "hear-call" sam.id
     "Sam catches the lifting card with one finger. ‘That came out wrong,’ they say. ‘I wanted us to cover the list before the next shift. I could mean put something over it, or go through every line.’ Beth gives a quick smile. ‘Both sound like work for a sheet of paper, until you try them.’ Sam asks you to help them try."
     "Sam named two possible meanings of the instruction."
     :pattern "hear ?thing call out")

    (Beat "set-board" "set-board" beth.id
     "Beth brings the board down from her hands and sets it on the street table. Its red edge is smooth and round. A separate card lies on the board; the sheet and a smooth stone are beside it. ‘There,’ she says. ‘We can all see it now.’ Sam holds their hands clear while Beth settles the board flat."
     "Beth set the actual inventory board on the table."
     :after #("call") :reveal #(#(board.id table))
     :pattern "ask ?thing to set out the board")

    (Beat "agree-test" "agree-test" beth.id
     "Beth points to the loose sheet. ‘Please try it over the card first. Then we can lift it and read the lines.’ Sam nods, though they look at the moving corner again. ‘I do want to know what needs doing, but I don't want the card in the road.’ Beth leaves the sheet for you to move."
     "Beth invited the visitor to test the sheet and then read."
     :after #("set-board")
     :pattern "settle the test with ?thing")

    (Beat "spread-sheet" "spread-sheet" board.id
     "You lay the sheet across the card on the board. The paper makes a soft sound against the wood. The list vanishes, but the corner that had been lifting is underneath the sheet. Sam leans over it and squints. ‘I thought I could still see enough,’ they say. Beth waits for them to try rather than answering for them."
     "The visitor covered the card with the sheet."
     :after #("agree-test") :reveal #(#(sheet board.id))
     :pattern "spread the sheet over ?thing")

    (Beat "notice-cover" "notice-cover" sam.id
     "Sam follows the edge of the sheet with a finger. ‘I can't read a single line. I was wrong about seeing through it.’ Another breath of air moves the sheet, but the card underneath stays flat. Beth taps the table. ‘That is useful, even if it isn't the reading you wanted.’ Sam admits the covered card has stayed in place."
     "Sam discovered that the sheet hides the words but holds down the card."
     :after #("spread-sheet")
     :pattern "ask ?thing what the sheet did")

    (Beat "lift-sheet" "lift-sheet" board.id
     "You lift the sheet away and set it beside the board. The card is still there, with its three lines facing up. Sam catches the edge before the breeze can lift it again. ‘Now I can read,’ they say. Beth puts the stone close to Sam's hand, without setting it on the card or deciding where it belongs."
     "The visitor moved the sheet back to the table."
     :after #("notice-cover") :reveal #(#(sheet table))
     :pattern "lift the sheet from ?thing")

    (Beat "read-card" "read-card" sam.id
     "Sam reads slowly: ‘Pump. Chain. Spare.’ They stop and look up. ‘That last line sounds as if I know what the spare is.’ Beth bends closer. The pencil writing is clear enough in the soft light, but there is room after the last word. Sam keeps a finger on the corner and asks you to look at that space."
     "Sam read the three lines aloud."
     :after #("lift-sheet")
     :pattern "read the card with ?thing")

    (Beat "notice-space" "notice-space" beth.id
     "You trace the empty space after spare without marking the card. Beth sees it too. ‘There isn't a name there.’ Sam lets out a short laugh. ‘I left it for later and then read it as if it were finished.’ They want the next person to see the gap, not think a spare part has already been named."
     "Beth and the visitor found the unfinished line."
     :after #("read-card")
     :pattern "trace the empty space with ?thing")

    (Beat "compare" "compare-ways" sam.id
     "‘Covering every line aloud showed us the gap,’ Sam says. ‘Covering the card kept the breeze off it.’ Beth looks from the sheet to the stone. The sheet would hide the gap, but the stone could hold the card at one edge while the writing stays open. Sam wants the gap seen; Beth is thinking about the moving air."
     "Sam compared the two results and the available ways to leave the card."
     :after #("notice-space")
     :pattern "compare the meanings with ?thing")

    (Beat "choose-cover" "choose-cover" beth.id
     "Beth chooses the sheet for now. ‘The air keeps moving, and I would rather have the card covered until someone is ready to write on it.’ Sam would prefer to see the gap, but agrees to tell the next person about it. Beth points to the sheet; she has not moved it onto the board yet."
     "Beth chose a covered list; the sheet is still beside the board."
     :after #("compare") :group "leave-choice"
     :pattern "choose the sheet with ?thing")

    (Beat "cover-board" "cover-board" board.id
     "You lay the sheet over the list again, bringing its edges inside the round edge of the board. The word spare and the empty space disappear beneath it. Beth presses the sheet briefly with her palm, then lifts her hand. Sam watches the edge rise a little. ‘It needs the stone too,’ they say."
     "The visitor placed the sheet over the list for the chosen arrangement."
     :after #("choose-cover") :reveal #(#(sheet board.id))
     :pattern "lay the cover across ?thing")

    (Beat "weight-sheet" "weight-sheet" board.id
     "You set the smooth stone on the sheet. Its weight makes a shallow hollow in the paper, and the edge settles. Beth blows gently across the table; the sheet shifts at one corner but does not leave the board. Sam cannot see the list through it. They repeat the unfinished line aloud so Beth knows what to pass on."
     "The stone now holds the cover sheet on the board."
     :after #("cover-board") :reveal #(#(weight sheet))
     :pattern "weight the cover on ?thing")

    (Beat "cover-end" "finish-cover" beth.id
     "Beth leaves the stone where it is and puts a finger beside the board. ‘When the next person is ready, I'll lift the sheet and show them the space.’ Sam nods. ‘Say spare is unfinished, not that we have one.’ The card stays under its cover while the breeze passes along the street."
     "Beth will show the hidden gap when the sheet is lifted."
     :after #("weight-sheet")
     :pattern "finish the covered list with ?thing")

    (Beat "choose-open" "choose-open" beth.id
     "Beth chooses to leave the writing open. ‘If the stone holds the edge, the next person can see that spare still needs a name.’ Sam smiles. ‘Good. I nearly read past it myself.’ Beth points to a clear part of the card's edge. The stone is still on the table; choosing has not moved it."
     "Beth chose a visible list; the stone is still on the table."
     :after #("compare") :group "leave-choice"
     :pattern "choose the open list with ?thing")

    (Beat "weight-edge" "weight-edge" board.id
     "You set the stone at the edge of the card, clear of the writing. It holds down the corner Sam caught before. The sheet stays beside the board. Sam reads the last line again and leaves a little pause after spare. The empty space is visible, and the stone has not been placed over any of the words."
     "The stone now holds the card at its edge."
     :after #("choose-open") :reveal #(#(weight board.id))
     :pattern "weight the edge of ?thing")

    (Beat "test-edge" "test-edge" sam.id
     "Sam blows gently across the table. The free edge of the card lifts, but the corner under the stone stays down. ‘Not as covered as the sheet,’ they say, ‘but I can see what I need to finish.’ Beth watches the edge settle. She agrees that the visible gap is worth the little movement for now."
     "Sam tested the weighted edge and found the gap still visible."
     :after #("weight-edge")
     :pattern "test the open edge with ?thing")

    (Beat "open-end" "finish-open" sam.id
     "Sam leaves the unfinished line facing up. ‘I won't fill that space until I know what belongs there,’ they say. Beth moves her hand away from the card, leaving the stone in place. The sheet lies ready beside the board if they need it later; for now the next person can read the gap without lifting anything."
     "The visible list remains weighted at its edge."
     :after #("test-edge")
     :pattern "finish the open list with ?thing")

    (Beat "spare-detail" "spare-detail" sam.id
     "Sam rubs a thumb over their sleeve. ‘I wrote spare as a place to come back to, not as a count. Reading it out made it sound finished to me, too.’ They would rather leave the space empty than guess at a part. The next person can ask what is needed before adding a name."
     "Sam explained why the last line has an empty space."
     :after #("notice-space")
     :pattern "ask ?thing about the spare space")

    (Beat "board-detail" "board-detail" beth.id
     "Beth runs a finger along the air beside the board's round edge. ‘It is light enough for me to carry, and the wood is easy to wipe,’ she says. She brought it out from its hook for this work. ‘The card is separate. I can change a list without making a mark on the board itself.’"
     "Beth described the board and its separate list card."
     :after #("set-board")
     :pattern "ask ?thing about the red board")

    (Beat "wind-detail" "wind-detail" sam.id
     "Sam looks along Bracken Hill. ‘It doesn't take a great wind to lift one corner of a card,’ they say. ‘I would rather watch the paper than guess from my coat.’ Beth smiles at that. Sam adds that a sheet can shelter the writing, while a small weight can leave more of it visible."
     "Sam explained why the moving air matters to the card."
     :after #("call")
     :pattern "ask ?thing about the moving air")

    (Beat "sheet-detail" "sheet-detail" sam.id
     "‘I saw the card stay flat under the sheet,’ Sam says. ‘I also saw that I couldn't read it there. Both things happened at once.’ They raise their shoulders a little. ‘I called one result wrong too quickly. It could be the right result when keeping the paper covered matters more than reading it.’"
     "Sam remembered both results of the first sheet test."
     :after #("lift-sheet")
     :pattern "ask ?thing why the sheet helped")

    (Beat "shift-detail" "shift-detail" beth.id
     "‘The next person needs to know the last line isn't complete,’ Beth says. ‘That can be shown on the card or spoken when the sheet comes off.’ She does not claim to know the missing part. ‘We can leave a space honestly. Someone who knows the kit can add the right word later.’"
     "Beth described what the next person needs to know."
     :after #("compare")
     :pattern "ask ?thing about the next shift")
   )
  :rooms [road.id shed.id]
  :closed [shed.id]
  :cast {beth.id road.id sam.id road.id}
  :props {board.id beth.id
          table road.id
          list-card board.id
          sheet table
          weight table}
  :local {table (Entity "feature" "the street table" #("table")
                       "A small table set outside the Bike Shed.")
          list-card (Entity "feature" "the list card" #("card" "list")
                            "A separate card with three short lines of writing.")
          sheet (Entity "feature" "the cover sheet" #("sheet" "cover")
                        "A plain sheet large enough to cover the list card.")
          weight (Entity "feature" "the smooth stone" #("stone" "weight")
                         "A small, smooth stone, heavy enough to hold paper.")}
  :details {board.id "A small red wooden board with a round edge."
            road.id "Bracken Hill is a paved public street. The Bike Shed stands beside it."
            shed.id "The Bike Shed has brick walls and a wooden door."
            beth.id "Beth watches the board with a quick, warm smile."
            sam.id "Sam has a quick way of speaking and a ready laugh."}
  :aliases {beth.id #("beth") sam.id #("sam") board.id #("board" "inventory board")}
  :fixtures [board.id table list-card sheet weight]
  :open-holders {table "on" board.id "on" sheet "on"}
  :holder-covers {board.id sheet}
  :answers {"where is the list" list-place
            "where is the cover sheet" sheet-place
            "where is the stone" stone-place
            "what can be read" reading
            "what was discovered" discovery
            "what is the plan" plan}
  :village v))

(setv common
 #("hear sam call out"
   "where is the list"
   "where is the cover sheet"
   "ask beth to set out the board"
   "where is the list"
   "where is the cover sheet"
   "settle the test with beth"
   "spread the sheet over board"
   "where is the list"
   "where is the cover sheet"
   "ask sam what the sheet did"
   "lift the sheet from board"
   "where is the list"
   "where is the cover sheet"
   "read the card with sam"
   "trace the empty space with beth"
   "compare the meanings with sam"))

(setv cover-route
 #("choose the sheet with beth"
   "where is the list"
   "where is the cover sheet"
   "lay the cover across board"
   "where is the list"
   "where is the cover sheet"
   "where is the stone"
   "weight the cover on board"
   "where is the list"
   "where is the stone"
   "finish the covered list with beth"))

(setv open-route
 #("choose the open list with beth"
   "where is the list"
   "where is the stone"
   "weight the edge of board"
   "where is the list"
   "where is the stone"
   "test the open edge with sam"
   "finish the open list with sam"))

(setv walkthroughs
 {"cover-end" (+ common cover-route)
  "open-end" (+ common open-route)})

(setv optional-talk
 #("ask sam about the spare space"
   "ask beth about the red board"
   "ask sam about the moving air"
   "ask sam why the sheet helped"
   "ask beth about the next shift"
   "what was discovered"
   "what is the plan"))

(setv optional-walkthroughs
 {"cover-end" (+ common optional-talk cover-route)
  "open-end" (+ common optional-talk open-route)})
