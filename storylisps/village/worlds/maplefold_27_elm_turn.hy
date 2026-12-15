"Two strips on a damp board outside 27 Elm Turn."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      home (v.fact "maplefold-27-elm-turn")
      street (v.fact "elm-turn")
      sami (v.fact "sami-park")
      tao (v.fact "tao-park"))

(assert (and (= (get home.fields "access") "family")
             (= (home.attribute "step") "high")))
(assert (= (home.one "street") street.id))
(assert (= (street.attribute "access") "open"))
(assert (and (= (get sami.fields "pronouns") "he")
             (= (get tao.fields "pronouns") "he")))
(assert (= (tao.one "parent") sami.id))

(setv entry-room street.id
      anchor-facts #("maplefold-27-elm-turn" "elm-turn" "sami-park" "tao-park")
      board "damp-board-board"
      sheet "damp-board-sheet"
      tray "damp-board-tray"
      cup "damp-board-cup"
      strip-a "damp-board-first-strip"
      strip-b "damp-board-second-strip")

(defn sheet-place [w]
  (at-item w sheet))

(defn strips-place [w]
  (+ (at-item w strip-a) " " (at-item w strip-b)))

(defn test-state [w]
  (cond
    (in "compare-strips" w.story)
    "The strips were together in the same air. The strip on the darker patch took up water; the other did not."
    (in "lay-strips" w.story)
    "The two strips are on different patches of the board. No one has compared them yet."
    (in "get-strips" w.story)
    "Tao gave you two dry strips. They have not been used to test the board."
    True
    "No strips have been used to test the board yet."))

(defn tao-view [w]
  (cond
    (in "change-mind" w.story)
    "Tao now thinks the damp board made the wet edge. He remembers he spilled a little water there."
    (in "compare-strips" w.story)
    "Tao has seen the strips compared, but has not yet said what he thinks caused the wet edge."
    (in "get-strips" w.story)
    "Tao thinks the breeze made the edge wet, though he has agreed to test the board."
    True
    "Tao thinks the breeze has something to do with the wet edge."))

(defn sheet-plan [w]
  (cond
    (in "tray-end" w.story)
    "Tao has left the sheet on the tray for now."
    (in "hand-end" w.story)
    "Tao is holding the folded sheet."
    (in "move-tray" w.story)
    "The sheet is on the tray; Tao has not yet finished with it."
    (in "pass-sheet" w.story)
    "Tao has the sheet in his hands."
    (in "choose-tray" w.story)
    "Tao chose the tray, but the sheet is still on the board."
    (in "choose-hand" w.story)
    "Tao chose to hold the sheet, but it is still on the board."
    True
    "Tao has not chosen where to keep the sheet."))

(defn wet-edge [w]
  (cond
    (in "change-mind" w.story)
    "The test showed a wet patch on the board. Tao remembers spilled water there; the edge of the sheet touched that patch."
    (in "compare-strips" w.story)
    "One strip took up water from the board. Tao has not yet explained the earlier spill."
    (in "trace-edge" w.story)
    "Sami noticed that the wet edge touched a darker part of the board. The cause has not been tested."
    True
    "One edge of Tao's sheet is wet. Its cause is not yet clear."))

(setv story-type
  (connected-story
    "Tao's Two Paper Strips"
    street.id
    "A corner of Tao's plant drawing lifts in a small breeze, then sticks to the board. When he frees it, the edge is wet. ‘It was dry a moment ago!’ he says. Sami catches the board before it tips on the paving outside their home. A cup and a shallow tray stand nearby. Tao wants to keep his drawing, but first he wants to know what happened to it."
    "Help Tao test the wet edge, then give his drawing a different place to rest."
    {"tray-end" #("sheet-on-tray" "The drawing rests on the tray, with its wet edge open to the air.")
     "hand-end" #("sheet-with-tao" "Tao holds the folded drawing, keeping the wet edge outside the fold.")}
    #(
      (Beat "steady-board" "steady-board" board
        "You press the board down on the paving as the breeze lifts the drawing again. The wet corner comes free with a soft sound, but the sheet stays on the board. Tao crouches beside you, his glasses slipping down his nose. ‘I thought the wind was taking it,’ he says. Sami keeps the cup from tipping with the side of his boot."
        "You steadied the board without moving the drawing."
        :pattern "steady ?thing against the breeze")

      (Beat "get-strips" "get-strips" tao.id
        "Tao takes two narrow strips of plain paper from his pocket and gives them to you. ‘I was going to use these beside my drawing,’ he says. ‘Now they can tell us something first.’ He thinks the breeze must have brought the water across the board. Sami looks doubtful. ‘Then let's give the breeze two chances,’ he says."
        "Tao gave you two dry paper strips for a test."
        :after #("steady-board")
        :reveal #(#(strip-a "pack") #(strip-b "pack"))
        :pattern "ask ?thing for the strips")

      (Beat "trace-edge" "trace-edge" sami.id
        "Sami follows the wet edge with one finger, stopping just short of the paper. The part of the board beneath it looks darker than the other side. ‘That's where it touched,’ he says. ‘It might tell us more than the air does.’ Tao leans close enough for his glasses to catch the light. Neither of them lifts the drawing away yet."
        "Sami noticed a darker patch beneath the wet edge."
        :after #("get-strips")
        :pattern "trace the wet edge with ?thing")

      (Beat "lay-strips" "lay-strips" board
        "You lay one strip on the darker patch beside the drawing and the other on a paler patch of the same board. Both lie in the open air, a little way apart. Tao presses each down once with a fingertip, then takes his hands away. A light breath of wind moves both free ends. Sami waits instead of calling the result at once."
        "You placed both strips on the board in the same air."
        :after #("trace-edge")
        :carry #(strip-a strip-b)
        :reveal #(#(strip-a board) #(strip-b board))
        :pattern "lay the strips on ?thing")

      (Beat "compare-strips" "compare-strips" sami.id
        "Sami lifts the ends of the strips just enough for you and Tao to see. The first has a dark, damp mark where it touched the board. The second is still pale. He lets both ends rest again. ‘Same breeze,’ he says, ‘different patch.’ Tao touches the first strip, then the board beside it. His finger comes away wet."
        "The strip on the darker patch took up water."
        :after #("lay-strips")
        :pattern "compare the strips with ?thing")

      (Beat "change-mind" "change-mind" tao.id
        "‘Oh,’ says Tao. ‘I put my cup on that side. A little water came over the rim when I set it down.’ He had thought he caught it all. Now he can see the mark on the strip and feel the damp board. ‘The breeze moved my drawing, but the board wet it. I was wrong about the wind.’ Sami smiles. ‘Good test.’"
        "Tao remembered the spill and changed his mind about the wet edge."
        :after #("compare-strips")
        :pattern "tell ?thing what the strips show")

      (Beat "discuss-plans" "discuss-plans" sami.id
        "Sami points to the shallow tray on the paving. ‘That side is dry. We could give the drawing room there.’ Tao holds out his hands instead. He wants to take it with him and keep the wet edge clear. Sami looks at the narrow way past the board. ‘Either will work for now,’ he says. ‘Tao, which do you want?’"
        "Sami and Tao considered the tray and Tao's hands."
        :after #("change-mind")
        :pattern "weigh the two places with ?thing")

      (Beat "choose-tray" "choose-tray" tao.id
        "Tao studies the drawing without touching it. ‘The tray, please. I want to see the whole plant while the edge has some air.’ Sami turns the tray so its dry inside faces up, but he does not move the sheet. Tao points to the middle, away from the rim. The drawing is still on the board where the wet edge touched it."
        "Tao chose the tray; the sheet remained on the board."
        :after #("discuss-plans")
        :group "sheet-choice"
        :pattern "choose the tray with ?thing")

      (Beat "move-tray" "move-tray" sheet
        "You lift the sheet by its dry sides and carry it the short distance to the tray. The wet edge hangs clear of your fingers. You lower the drawing into the middle, just where Tao pointed; it lies open on the dry surface. Tao lets out a breath. The board still holds the two test strips, but it no longer holds his drawing."
        "You moved the drawing from the board to the tray."
        :after #("choose-tray")
        :reveal #(#(sheet tray))
        :pattern "set ?thing on the tray")

      (Beat "tray-corner" "tray-corner" tao.id
        "Tao bends to see the underside of the corner without lifting the whole sheet. ‘The green line is still there,’ he says. A little colour has spread into the wet edge, making a pale shape beside the leaf. He looks disappointed for a moment, then grins. ‘It can be another leaf. I won't draw it in until this is dry.’"
        "Tao found a little colour spread at the wet edge."
        :after #("move-tray")
        :pattern "inspect the tray corner with ?thing")

      (Beat "tray-space" "tray-space" sami.id
        "Sami moves his boot away from the tray and shows you the clear path around it. ‘We can stand on this side,’ he says. Tao shifts beside him and looks down at the open drawing. The tray is low, but its rim gives the paper a little room. Sami keeps an eye on the corner as the air moves it once."
        "Sami made room around the tray."
        :after #("tray-corner")
        :pattern "find space beside the tray with ?thing")

      (Beat "tray-end" "tray-end" tao.id
        "Tao leaves the drawing open on the tray. He crouches and follows the stem of the plant with a finger in the air, stopping before the wet edge. ‘I can see where I want the next leaf,’ he says. ‘I'll wait to add it.’ Sami sits back on his heels. The two test strips remain on the board beside the small dark patch."
        "Tao left the drawing open on the tray."
        :after #("tray-space")
        :pattern "leave the drawing open with ?thing")

      (Beat "choose-hand" "choose-hand" tao.id
        "Tao shakes his head at the tray. ‘I'd rather hold it. I want to take the drawing along when we go.’ He shows you how he can keep one hand under the dry part and leave the wet edge free. Sami nods, but neither of them picks it up yet. The sheet remains on the board while Tao gets his hands ready."
        "Tao chose to hold the sheet; it remained on the board."
        :after #("discuss-plans")
        :group "sheet-choice"
        :pattern "choose to hold the drawing with ?thing")

      (Beat "pass-sheet" "pass-sheet" sheet
        "You lift the drawing by its dry sides and pass it to Tao. He slides one hand beneath the middle and takes the other dry side with his fingertips. The wet edge hangs beyond his hand. ‘I've got it,’ he says, and you let go. The board is left with the two test strips lying across its darker and paler patches."
        "You passed the drawing from the board to Tao."
        :after #("choose-hand")
        :reveal #(#(sheet tao.id))
        :pattern "pass ?thing to tao")

      (Beat "fold-sheet" "fold-sheet" tao.id
        "Tao makes a loose fold in the dry part of the drawing, leaving the wet edge outside. He holds it up so Sami can see the plant. ‘It's smaller to carry now,’ he says, ‘but I can still keep this bit clear.’ A green line has spread a little at the edge. He looks at it, then adds, ‘Maybe that's another leaf.’"
        "Tao loosely folded the dry part and kept the wet edge outside."
        :after #("pass-sheet")
        :pattern "help ?thing fold the dry side")

      (Beat "hand-space" "hand-space" sami.id
        "Sami takes a step alongside Tao and checks that the folded sheet has room between them. Tao turns it once in his hands, keeping the damp corner away from his coat. ‘I can walk like this,’ he says. Sami answers in his bright voice, ‘And I can see where I'm going.’ Tao laughs and holds the drawing a little higher."
        "Tao found room to carry the drawing clear of his coat."
        :after #("fold-sheet")
        :pattern "check the carrying space with ?thing")

      (Beat "hand-end" "hand-end" tao.id
        "Tao keeps the folded drawing in his hands. He looks at the edge once more, then turns toward the open street beside Sami. ‘I'll add the next leaf when the paper is dry,’ he says. The strips stay on the board, where the test left them. Tao's drawing is no longer there, and the wet corner is not caught inside his fold."
        "Tao kept the folded drawing in his hands."
        :after #("hand-space")
        :pattern "finish with the drawing held by ?thing")

      (Beat "home-step" "home-step" sami.id
        "Sami glances toward the cream trim of the home he shares with Tao. ‘That front step is high,’ he says. ‘We brought the board out to the paving so Tao could have a flat place to draw.’ He gives Tao a quick smile. ‘I thought I'd have a quiet moment beside him. Instead, I've had two paper strips for company.’"
        "Sami explained why they brought the board outside."
        :after #("steady-board")
        :pattern "ask ?thing about the front step")

      (Beat "drawing-story" "drawing-story" tao.id
        "‘It's a plant I saw,’ Tao says. ‘I wanted to get the shape of the leaves before I forgot.’ He holds a hand in the air and draws a long curve with his finger. ‘The small one goes here. Well, it did in my head.’ He laughs at himself. ‘I can change the picture if I find a better place for it.’"
        "Tao explained what he wanted from his drawing."
        :after #("steady-board")
        :pattern "ask ?thing about the plant")

      (Beat "breeze-memory" "breeze-memory" sami.id
        "Sami holds up two fingers, side by side. ‘I saw both ends move in that little breeze,’ he says. ‘Then we found water on only one strip. That gave us a reason to feel the board instead of guessing from the moving paper.’ He lowers his hand. ‘I like a test I can see for myself, even a small one.’"
        "Sami recalled what the two strips showed."
        :after #("compare-strips")
        :pattern "ask ?thing about the breeze")

      (Beat "spill-memory" "spill-memory" tao.id
        "Tao tips an empty hand as if setting down the cup again. ‘It wasn't much water,’ he says. ‘I saw a drop go over and thought it had landed on the paving.’ He makes a face. ‘Then I put the drawing down without feeling the board.’ He looks at you over his glasses. ‘Next time I'll look at the board too.’"
        "Tao described the small spill he remembered."
        :after #("change-mind")
        :pattern "ask ?thing about the spill")
    )
    :rooms [street.id home.id]
    :closed [home.id]
    :cast {sami.id street.id tao.id street.id}
    :props {board street.id
            sheet board
            tray street.id
            cup street.id
            strip-a None
            strip-b None}
    :local {board (Entity "feature" "the board" #("board")
                    "A small board resting on the paving, with a darker patch on one side.")
            sheet (Entity "feature" "the drawing" #("drawing" "sheet")
                    "Tao's paper drawing of a plant has a wet edge.")
            tray (Entity "feature" "the tray" #("tray")
                   "A shallow tray with a dry inside.")
            cup (Entity "feature" "the cup" #("cup")
                  "Tao's cup stands beside the board.")
            strip-a (Entity "feature" "the first strip" #("first strip")
                      "A narrow strip of plain paper.")
            strip-b (Entity "feature" "the second strip" #("second strip")
                      "A narrow strip of plain paper.")}
    :fixtures [board sheet tray cup strip-a strip-b]
    :open-holders {board "on" tray "on"}
    :aliases {sami.id #("sami") tao.id #("tao")}
    :answers {"where is the drawing" sheet-place
              "where are the strips" strips-place
              "what did the test show" test-state
              "what does tao think" tao-view
              "what is the plan for the drawing" sheet-plan
              "what made the edge wet" wet-edge}
    :village v))

(setv common
  #("steady the board against the breeze"
    "where are the strips"
    "ask tao for the strips"
    "where are the strips"
    "trace the wet edge with sami"
    "where are the strips"
    "lay the strips on the board"
    "where are the strips"
    "compare the strips with sami"
    "tell tao what the strips show"
    "weigh the two places with sami"))

(setv tray-route
  #("where is the drawing"
    "choose the tray with tao"
    "where is the drawing"
    "set the drawing on the tray"
    "where is the drawing"
    "inspect the tray corner with tao"
    "find space beside the tray with sami"
    "leave the drawing open with tao"))

(setv hand-route
  #("where is the drawing"
    "choose to hold the drawing with tao"
    "where is the drawing"
    "pass the drawing to tao"
    "where is the drawing"
    "help tao fold the dry side"
    "check the carrying space with sami"
    "finish with the drawing held by tao"))

(setv extra
  #("ask sami about the front step"
    "ask tao about the plant"
    "ask sami about the breeze"
    "ask tao about the spill"))

(setv walkthroughs
  {"tray-end" (+ common tray-route)
   "hand-end" (+ common hand-route)})

(setv optional-walkthroughs
  {"tray-end" (+ common extra tray-route)
   "hand-end" (+ common extra hand-route)})
