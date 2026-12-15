"Salim and Mara test a wet edge on Miller Row."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      paddle (v.fact "mill-bakehouse-kit-order-paddle")
      bakehouse (v.fact "mill-bakehouse")
      road (v.fact "miller-row")
      salim (v.fact "salim-dari")
      mara (v.fact "mara-venn"))

(assert (= (paddle.attribute "base") "wood"))
(assert (= (paddle.one "owner") bakehouse.id))
(assert (and (paddle.allowed? "shift" salim.id)
             (in salim.id (bakehouse.targets "stewards"))))
(assert (and (= (get salim.fields "pronouns") "he")
             (= (get mara.fields "pronouns") "she")))
(assert (and (= (road.attribute "access") "open")
             (in road.id (bakehouse.targets "street"))
             (in bakehouse.id (mara.targets "works-at"))))

(setv entry-room road.id
      anchor-facts #("mill-bakehouse-kit-order-paddle" "mill-bakehouse"
                     "miller-row" "salim-dari" "mara-venn")
      sheet "wet-edge-order-sheet"
      patch "wet-edge-paving"
      board "wet-edge-board"
      stand "wet-edge-test-stand"
      tray "wet-edge-tray"
      wet "wet-edge-wet-sample"
      dry "wet-edge-dry-sample"
      rack "wet-edge-rack"
      clip "wet-edge-clip")

(defn sheet-place [w]
  (at-item w sheet))

(defn paddle-place [w]
  (at-item w paddle.id))

(defn dry-place [w]
  (at-item w dry))

(defn rack-place [w]
  (at-item w rack))

(defn prediction [w]
  (cond
    (in "puff-test" w.story)
      "You predicted that both samples would move. The dry one slid into the tray; the wet one stayed on the stand."
    (in "predict-wind" w.story)
      "You predicted that a puff would move both samples. The test has not happened yet."
    True
      "You haven't made a prediction about the samples yet."))

(defn test-state [w]
  (cond
    (in "peel-sample" w.story)
      "The wet sample stayed on the stand during the puff. You then lifted it onto the board."
    (in "puff-test" w.story)
      "The dry sample slid into the tray. The wet sample stayed against the damp mark."
    (in "set-dry" w.story)
      "Both samples are on the stand. You haven't given them the same puff yet."
    (in "set-wet" w.story)
      "The wet sample is on the stand; the dry sample is still on the board."
    (in "prepare-samples" w.story)
      "Salim has made a wet sample and a dry sample. Both are on the board."
    True
      "The samples haven't been made yet."))

(defn plan-state [w]
  (cond
    (in "rack-end" w.story)
      "The order sheet is clipped upright on the rack."
    (in "clip-sheet" w.story)
      "The sheet is upright and clipped to the rack."
    (in "raise-sheet" w.story)
      "The sheet is upright on the rack, but the clip hasn't been set."
    (in "bring-rack" w.story)
      "Salim has brought the rack out. The sheet is still on the board."
    (in "choose-rack" w.story)
      "You chose the rack. The sheet is still on the board."
    (in "flat-end" w.story)
      "The order sheet is lying in the tray for Mara to read."
    (in "lay-sheet" w.story)
      "The sheet is lying in the cleared tray."
    (in "clear-tray" w.story)
      "You cleared the tray. The sheet is still on the board."
    (in "choose-tray" w.story)
      "You chose the tray. The sheet is still on the board."
    (in "discuss-place" w.story)
      "The rack and the tray are both possible. You haven't chosen either."
    True
      "Nobody has chosen where to leave the order sheet."))

(setv story-type
 (connected-story
  "Salim's Sticking Test"
  road.id
  "A sheet slides off Salim's green order paddle and lands on the paving. His cup has tipped against the edge of the sheet; a little water shines beside it. ‘Oh, no,’ says Mara. The baker bends to read the writing, then stops. Salim holds the paddle and looks up at the air. The order must be readable, and neither of them wants to make the wet edge worse."
  "Find out what the damp edge does, then help Mara and Salim place the order sheet."
  {"rack-end" #("sheet-on-rack" "The sheet is upright on the rack, with its writing visible.")
   "flat-end" #("sheet-in-tray" "The sheet lies flat in the tray, ready for Mara to read.")}

  #((Beat "notice-edge" "notice-edge" mara.id
     "You point to the dark edge of the sheet. Mara crouches without touching the writing. ‘That was my cup,’ she says. ‘I thought it was farther from the paddle.’ The water has reached one corner, not the whole page. Salim watches a loose corner lift and settle. ‘The wind did that,’ he says. Mara wants the order where she can read it without rubbing the ink."
     "Mara noticed the wet corner and wants to keep the writing readable."
     :pattern "point out the wet edge to ?thing")

    (Beat "lift-sheet" "lift-sheet" sheet
     "You lift the sheet by its dry corners and carry it a short way to the board. The damp edge leaves a dark line on the paving. Mara leans close enough to see the writing. ‘It's still there,’ she says, with a breath, no longer worried. You lay the sheet writing side up on the board; the wet corner curls away from the wood."
     "You moved the order sheet from the paving to the board."
     :after #("notice-edge")
     :reveal #(#(sheet board))
     :pattern "lift ?thing from the paving")

    (Beat "predict-wind" "predict-wind" salim.id
     "Salim holds the green paddle by its firm grip. ‘I reckon the wind made the sheet slide,’ he says. You predict that a puff of air will move a wet piece of paper as well as a dry one. Mara isn't so sure. ‘The wet edge caught for a moment when I tried to lift my cup,’ she says. Salim looks at the board. ‘Let's try both.’"
     "You predicted that a puff would move both samples."
     :after #("lift-sheet")
     :pattern "predict the puff with ?thing")

    (Beat "prepare-samples" "prepare-samples" mara.id
     "Mara tears two small pieces from a spare sheet, well away from the order. Salim touches the edge of one piece to the water by the cup; the other stays dry. Mara sets both on the board, clear of the writing. ‘Same size, near enough,’ she says. Salim tips the little test stand so that its lower edge rests above the empty tray."
     "Mara made wet and dry samples for a comparison."
     :after #("predict-wind")
     :reveal #(#(wet board) #(dry board))
     :pattern "make the paper samples with ?thing")

    (Beat "set-wet" "set-wet" wet
     "You place the wet sample on the sloping stand. Its damp edge meets a small wet mark that Salim makes with a fingertip. The paper lies with its other edge free. Mara watches from the side, her hand over the order sheet so it won't lift while you work. ‘Don't press it hard,’ she says. You let go gently."
     "You placed the wet sample on the damp mark."
     :after #("prepare-samples")
     :reveal #(#(wet stand))
     :pattern "set ?thing on the wet mark")

    (Beat "set-dry" "set-dry" dry
     "You set the dry sample alongside the wet one, at the same height on the slope. Both free edges point toward the tray. Salim moves his face back to give you room. ‘One puff across both,’ he says. Mara lifts her hand from the order sheet only when Salim stands beside it, ready to keep it on the board."
     "You placed the dry sample beside the wet one."
     :after #("set-wet")
     :reveal #(#(dry stand))
     :pattern "set ?thing beside the wet sample")

    (Beat "puff-test" "puff-test" stand
     "You blow once across the two pieces. The dry sample skips down the slope and lands in the tray with a soft tap. The wet sample lifts at its free edge, but the damp edge stays against the stand. Salim's eyes open wider. ‘I was ready to blame the air for all of it.’ Mara smiles. ‘The air moved both. It didn't carry both away.’"
     "The puff moved the dry sample into the tray; the wet edge stayed."
     :after #("set-dry")
     :reveal #(#(dry tray))
     :pattern "blow across ?thing")

    (Beat "peel-sample" "peel-sample" wet
     "You lift the wet sample by its free edge. It holds for a moment, then comes away from the wet mark. You lay it back on the board. A little water remains on the stand. Salim touches the mark, then wipes his finger on his own sleeve. ‘So a damp edge can hold, too. I didn't see that when the order fell.’"
     "You lifted the wet sample from the stand and placed it on the board."
     :after #("puff-test")
     :reveal #(#(wet board))
     :pattern "lift ?thing from the test stand")

    (Beat "discuss-place" "discuss-place" mara.id
     "Mara studies the order sheet without sliding it. ‘I need to read this soon,’ she says. ‘Flat in the tray would be easy for me. Or we could clip it upright and let the edge get some air.’ Salim likes the upright idea: the wet edge wouldn't rest against the paddle. Mara points at the dry sample in the tray. ‘Either way, let's leave room for the writing.’"
     "Mara offered a flat tray or an upright rack for the sheet."
     :after #("peel-sample")
     :pattern "discuss a place for the sheet with ?thing")

    (Beat "choose-rack" "choose-rack" salim.id
     "You choose the upright rack. Salim nods toward the bakehouse. ‘There's a little rack I can bring out. The sheet can stand with the wet edge down and the writing facing us.’ Mara asks for the clip to go on a dry corner, away from the words. The order sheet remains on the board while Salim goes to get the rack."
     "You chose the rack; the sheet has not moved."
     :after #("discuss-place")
     :group "sheet-place"
     :pattern "choose the upright rack with ?thing")

    (Beat "bring-rack" "bring-rack" salim.id
     "Salim comes back with a small rack and sets it on the paving beside the board. He keeps the paddle in his other hand. The rack has a broad foot and a low rail. Mara checks it with a fingertip. ‘Dry,’ she says. Salim offers you a small clip, keeping it ready while you decide how to hold the sheet."
     "Salim brought the rack to the street."
     :after #("choose-rack")
     :reveal #(#(rack road.id))
     :pattern "bring the rack with ?thing")

    (Beat "raise-sheet" "raise-sheet" sheet
     "You take the order sheet by its dry corners and raise it against the rack. The wet edge hangs below the writing instead of lying against the board. Salim steadies the rack's foot with his boot. Mara reads a line from where she stands. ‘I can see it, but it needs that clip before either of you lets go.’"
     "You moved the order sheet from the board to the rack."
     :after #("bring-rack")
     :reveal #(#(sheet rack))
     :pattern "raise ?thing against the rack")

    (Beat "clip-sheet" "clip-sheet" sheet
     "You take the clip Salim offers and fasten the dry upper corner to the rack. He takes his boot away; the rack stays upright. The sheet moves a little in the air, but the wet edge hangs free. Mara bends and reads the next line. ‘That's the one I couldn't see from the paving,’ she says. Salim turns the paddle in his hand."
     "You clipped the sheet to the rack by a dry corner."
     :after #("raise-sheet")
     :reveal #(#(clip rack))
     :pattern "clip ?thing to the rack")

    (Beat "rack-end" "rack-end" salim.id
     "Salim stands beside the rack while Mara reads the order aloud, one line at a time. He gives a small nod at the last line. ‘I can leave the paddle with me for now,’ he says. The sheet stays clipped upright, its wet edge clear of the wood. Mara goes back to the first line, this time without having to hold the page."
     "The clipped sheet remains upright for Mara to read."
     :after #("clip-sheet")
     :pattern "read the upright order with ?thing")

    (Beat "choose-tray" "choose-tray" mara.id
     "You choose the tray. Mara likes being able to read the order flat. ‘I can see the small writing that way,’ she says. Salim points out the dry test sample still lying in the tray. Mara nods. ‘Let's move that first, so it doesn't cover a word.’ The order sheet stays on the board while you make space."
     "You chose the tray; the sheet has not moved."
     :after #("discuss-place")
     :group "sheet-place"
     :pattern "choose the flat tray with ?thing")

    (Beat "clear-tray" "clear-tray" tray
     "You lift the dry sample from the tray and put it on the board beside the wet sample. The tray is empty now. Mara turns it so the broad side is nearest her, then checks its surface with the back of a finger. ‘Still dry,’ she says. Salim holds the paddle out of the way while you reach for the order."
     "You moved the dry sample from the tray to the board."
     :after #("choose-tray")
     :reveal #(#(dry board))
     :pattern "clear the sample from ?thing")

    (Beat "lay-sheet" "lay-sheet" sheet
     "You carry the sheet by its dry corners and lay it writing side up in the tray. The damp edge rests near one side, with no other paper over it. Mara leans in and reads a small line that she couldn't make out from the paving. ‘There it is,’ she says. Salim holds the tray steady while you let go."
     "You moved the order sheet from the board into the tray."
     :after #("clear-tray")
     :reveal #(#(sheet tray))
     :pattern "lay ?thing in the tray")

    (Beat "flat-end" "flat-end" mara.id
     "Mara reads the order from the tray, keeping her hands at its edges. Salim listens and nods at the last line. ‘I was going to put the sheet straight back on the paddle,’ he says. Mara looks at its damp corner. ‘I'm glad we tried the little pieces first.’ She starts again at the top, with the sheet flat before her."
     "The sheet remains flat in the tray for Mara to read."
     :after #("lay-sheet")
     :pattern "read the flat order with ?thing")

    (Beat "witness" "witness" salim.id
     "‘I saw the free edge of the wet piece lift,’ Salim says, ‘and I saw the dry piece go into the tray. I didn't see the wet edge come away in that puff.’ He holds his fingers a short distance apart. ‘I was too quick to say the air did the whole job. The wet mark mattered in our little test.’"
     "Salim described what he saw during the puff."
     :after #("puff-test")
     :pattern "ask ?thing what he saw")

    (Beat "ink" "ink" mara.id
     "Mara shows you how close one line of writing is to the damp corner, without touching the sheet. ‘I can still read it,’ she says. ‘If I rub that edge against something, I might not be able to.’ She wants to read the order, not make a new mark on it. Her voice gets softer on the smallest words."
     "Mara explained why she wants the damp writing left clear."
     :after #("lift-sheet")
     :pattern "ask ?thing about the ink")

    (Beat "paddle-talk" "paddle-talk" salim.id
     "Salim turns the paddle so you can see its plain green face and round edge. ‘It belongs to the bakehouse,’ he says. ‘I can shift it, and I'll keep hold of it while we deal with the paper.’ The wood smells a little of wood even near the wet cup. Mara asks him not to lay the damp sheet against it just yet; he agrees."
     "Salim described the bakehouse paddle and kept hold of it."
     :after #("notice-edge")
     :pattern "ask ?thing about the paddle"))

  :rooms [road.id]
  :cast {salim.id road.id mara.id road.id}
  :props {paddle.id salim.id
          patch road.id board road.id stand road.id tray road.id
          sheet patch wet None dry None rack None clip None}
  :local {patch (Entity "feature" "the paving patch" #("paving patch" "patch")
                        "A small patch of paving beside the board.")
          board (Entity "feature" "the dry board" #("board")
                        "A broad board with room for paper.")
          stand (Entity "feature" "the test stand" #("stand")
                        "A small sloping stand above the tray.")
          tray (Entity "feature" "the shallow tray" #("tray")
                       "A shallow tray with a broad flat base.")
          sheet (Entity "feature" "the order sheet" #("sheet" "order sheet")
                        "A sheet of writing with a damp edge.")
          wet (Entity "feature" "the wet sample" #("wet sample")
                      "A small piece of paper with a wet edge.")
          dry (Entity "feature" "the dry sample" #("dry sample")
                      "A small dry piece of paper.")
          rack (Entity "feature" "the little rack" #("rack")
                       "A small rack with a broad foot and a low rail.")
          clip (Entity "feature" "the small clip" #("clip")
                       "A small clip for holding a corner of paper.")}
  :fixtures [paddle.id patch board stand tray sheet wet dry rack clip]
  :open-holders {patch "on" board "on" stand "on" tray "in" rack "on"}
  :aliases {salim.id #("salim") mara.id #("mara") paddle.id #("paddle")}
  :answers {"where is the order sheet" sheet-place
            "where is the paddle" paddle-place
            "where is the dry sample" dry-place
            "where is the rack" rack-place
            "what did i predict" prediction
            "what happened in the test" test-state
            "what is the plan for the sheet" plan-state}
  :village v))

(setv common
 #("point out the wet edge to mara"
   "lift order sheet from the paving"
   "predict the puff with salim"
   "make the paper samples with mara"
   "set wet sample on the wet mark"
   "set dry sample beside the wet sample"
   "blow across stand"
   "lift wet sample from the test stand"
   "discuss a place for the sheet with mara"))

(setv rack-route
 #("choose the upright rack with salim"
   "bring the rack with salim"
   "raise order sheet against the rack"
   "clip order sheet to the rack"
   "read the upright order with salim"))

(setv tray-route
 #("choose the flat tray with mara"
   "clear the sample from tray"
   "lay order sheet in the tray"
   "read the flat order with mara"))

(setv walkthroughs
 {"rack-end" (+ common rack-route)
  "flat-end" (+ common tray-route)})

(setv optional-walkthroughs
 {"rack-end" (+ common
                #("ask salim what he saw"
                  "ask mara about the ink"
                  "ask salim about the paddle")
                rack-route)
  "flat-end" (+ common
                #("ask salim what he saw"
                  "ask mara about the ink"
                  "ask salim about the paddle")
                tray-route)})
