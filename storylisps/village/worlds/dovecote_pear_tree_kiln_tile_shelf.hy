"A wet edge interrupts a count at Pear Tree Kiln."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      shelf (v.fact "pear-tree-kiln-tile-shelf")
      street (v.fact "church-spinney")
      kiln (v.fact "pear-tree-kiln")
      hamid (v.fact "hamid-reed")
      tari (v.fact "tari-okoro")
      jo (v.fact "jo-reed"))

(assert (= (get shelf.fields "use") "count"))
(assert (and (= (get shelf.fields "access") "staff")
             (= (get shelf.fields "setting") "inside")))
(assert (in hamid.id (kiln.targets "stewards")))
(assert (in kiln.id (tari.targets "works-at")))
(assert (and (= (get hamid.fields "pronouns") "he")
             (= (get tari.fields "pronouns") "she")
             (= (get jo.fields "pronouns") "they")
             (= (street.attribute "access") "open")))

(setv entry-room street.id
      anchor-facts #("pear-tree-kiln-tile-shelf" "church-spinney"
                     "pear-tree-kiln" "hamid-reed" "tari-okoro" "jo-reed")
      board "wet-edge-sample-board"
      rack "wet-edge-drying-rack"
      tray "wet-edge-wide-tray"
      peg "wet-edge-cloth-peg"
      tile "wet-edge-count-tile"
      cloth "wet-edge-damp-cloth"
      edge-paper "wet-edge-edge-paper"
      shade-paper "wet-edge-shade-paper"
      cloth-paper "wet-edge-cloth-paper"
      label "wet-edge-rack-label")

(defn tile-place [w]
  (at-item w tile))

(defn cloth-place [w]
  (at-item w cloth))

(defn cause-state [w]
  (cond
    (in "compare-marks" w.story)
    "The cloth left a wet mark on clean paper. Paper on the shaded dry part of the board stayed dry during the short test. The cloth is a likely source; the test cannot tell how every part of the edge got wet."
    (in "press-cloth" w.story)
    "The cloth has left a wet mark on clean paper. The marks have not yet been compared."
    (in "test-shade" w.story)
    "Paper on the shaded dry part of the board stayed dry during the short test. The cloth has not yet been tested against clean paper."
    (in "lift-cloth" w.story)
    "The cloth is damp, but no clean paper has yet been pressed against it. Shade has not yet been tested."
    (in "try-edge" w.story)
    "The paper used on the edge became wet. That shows the edge is wet, not why."
    True
    "The edge looks wet. Its cause has not been tested."))

(defn plan-state [w]
  (cond
    (in "rack-end" w.story)
    "The tile is on the drying rack. Its place there is marked, and the rack space cannot be used for the next tiles yet."
    (in "label-rack" w.story)
    "The tile is on the drying rack, with a label beside it. The next tiles must wait for that space."
    (in "rack-tile" w.story)
    "The tile is on the drying rack. The space Hamid expected to use for the next tiles is occupied."
    (in "choose-rack" w.story)
    "You chose the rack. The tile has not been moved there yet."
    (in "tray-end" w.story)
    "The tile is on the wide tray, and the cloth hangs on the peg. The rack remains free for the next tiles."
    (in "hang-cloth" w.story)
    "The tile is on the wide tray, and the cloth hangs on the peg. The rack remains free."
    (in "tray-tile" w.story)
    "The tile is on the wide tray. Tari still has the cloth, and the rack remains free."
    (in "choose-tray" w.story)
    "You chose the tray. The tile has not been moved there yet."
    (in "weigh-places" w.story)
    "The rack and the tray are both possible places. No place has been chosen."
    True
    "No place has been chosen for the tile."))

(defn paper-state [w]
  (cond
    (in "press-cloth" w.story)
    "The edge paper and the cloth paper have wet marks. The shade paper stayed dry during its short test. All three papers are on the sample board."
    (in "test-shade" w.story)
    "The edge paper has a wet mark. The shade paper stayed dry during its short test. Both papers are on the sample board."
    (in "try-edge" w.story)
    "The edge paper has a wet mark and is on the sample board. The other papers have not been used yet."
    True
    "No paper has been used on the edge yet."))

(defn count-state [w]
  (if (or (in "rack-end" w.story) (in "tray-end" w.story))
    "Hamid has kept this tile separate from the count he will finish inside. The outside test did not finish the shelf count."
    "Hamid has kept this tile separate from the count he will finish inside. He has not finished that count during the outside test."))

(setv story-type
  (connected-story
    "Tari and the Wet Tile Edge"
    street.id
    "A dark wet line shows along the edge of a tile on a board outside Pear Tree Kiln. A cloth lies across the tile. Tari was getting the tile ready for Hamid's shelf count, but she stops with her hand above it. ‘That wasn't there when I brought it out.’ Jo offers a sheet of paper, and Hamid looks from the shaded board to the cloth."
    "Test the wet edge, then choose where the tile should wait."
    {"rack-end" #("tile-on-rack" "The marked tile waits on the rack. Hamid has lost the space he wanted for the next tiles, but knows where this one is.")
     "tray-end" #("tile-on-tray" "The tile waits on the wide tray. The cloth hangs apart from it, and the rack is free.")}

    #(
      (Beat "notice-edge" "notice-edge" tari.id
        "Tari bends until the wet line catches the light. ‘I thought the shade might have done it,’ she says. ‘The board was in the sun when I set it out.’ Hamid holds back from the tile. He wants to count it with the others later, not guess whether the edge is ready. Jo offers you a corner of paper. ‘Let's find out first.’"
        "Tari noticed the wet line and suggested shade as a cause."
        :pattern "notice the edge with ?thing")

      (Beat "try-edge" "try-edge" jo.id
        "You try to dry the edge with Jo's paper. The paper goes dark, but the line on the tile is still wet. ‘That didn't do it,’ Jo says, holding the paper up by a dry corner. They set it on the board, away from the cloth. Hamid watches the mark spread. The attempt has shown you water, not where it came from."
        "The attempt to dry the edge failed; the paper became wet."
        :after #("notice-edge")
        :reveal #(#(edge-paper board))
        :pattern "try drying the edge with ?thing")

      (Beat "lift-cloth" "lift-cloth" tari.id
        "You ask Tari to lift the cloth, and she gathers it in her hand. A cool damp patch presses against her fingers. The tile stays on the board, with its dark edge clear to see. ‘I put this over it myself,’ she says. ‘I thought it was dry.’ Jo points to a shaded part of the board that the cloth never touched."
        "Tari lifted the damp cloth from the tile."
        :after #("try-edge")
        :reveal #(#(cloth tari.id))
        :pattern "lift the cloth with ?thing")

      (Beat "test-shade" "test-shade" jo.id
        "Jo gives you a clean piece of paper. You lay it on the dry shaded part of the board and wait while a soft breeze moves its corner. When you lift it, that side is still dry. Jo sets it beside the first paper. ‘Shade didn't wet this piece just now,’ they say. ‘It doesn't tell us everything about the tile.’"
        "Paper stayed dry during a short test on the shaded board."
        :after #("lift-cloth")
        :reveal #(#(shade-paper board))
        :pattern "test the shade with ?thing")

      (Beat "press-cloth" "press-cloth" tari.id
        "Tari holds out a fold of the cloth. You press another clean piece of paper against it, then draw the paper back. A dark mark appears at once. Tari's quick smile gives way as she frowns. ‘I was so sure it was dry,’ she says. She keeps hold of the cloth while you set the marked paper beside the other two."
        "The damp cloth left a wet mark on clean paper."
        :after #("test-shade")
        :reveal #(#(cloth-paper board))
        :pattern "press paper against the cloth with ?thing")

      (Beat "compare-marks" "compare-marks" hamid.id
        "Hamid leans over the papers without touching them. ‘The cloth can pass water to paper,’ he says softly. ‘The shaded board didn't, while we watched.’ Tari nods. She no longer wants to blame the shade. The cloth is a likely source of the wet edge, though the little test cannot show exactly how all the water reached it. Jo leaves the papers apart."
        "The tests made the cloth a likely source of the wet edge."
        :after #("press-cloth")
        :pattern "compare the marks with ?thing")

      (Beat "weigh-places" "weigh-places" tari.id
        "Tari points to a drying rack and a wide tray beside the board. ‘The rack gives the edge air. The tray keeps it separate and leaves the rack clear.’ Hamid had hoped to use the rack for the next tiles, but he wants this one kept apart until its edge is dry. Jo asks you to choose. The tile is still on the board."
        "Tari and Hamid described two places for the tile."
        :after #("compare-marks")
        :pattern "weigh the places with ?thing")

      (Beat "choose-rack" "choose-rack" tari.id
        "You choose the drying rack. Tari looks at its open bars, then at the tile. ‘It should get air there,’ she says. Hamid pauses, then agrees: he can wait for the rack space if this tile needs it. Jo finds a small blank label for the place. Nobody has lifted the tile yet; its wet edge remains on the sample board."
        "The rack was chosen; the tile remains on the board."
        :after #("weigh-places")
        :group "tile-place-choice"
        :pattern "choose the rack with ?thing")

      (Beat "rack-tile" "rack-tile" tari.id
        "At your request, Tari lifts the tile by its dry sides and sets it across the rack bars. Light shows beneath the wet edge. Hamid reaches toward the space, then stops. ‘Oh. That's where I meant to set the next tiles.’ He looks at the occupied rack and gives a short laugh. ‘They'll have to wait.’ The sample board is clear of the tile."
        "Tari moved the tile to the rack, taking space for the next tiles."
        :after #("choose-rack")
        :reveal #(#(tile rack))
        :pattern "set the tile on the rack with ?thing")

      (Beat "label-rack" "label-rack" hamid.id
        "You write ‘wet edge’ on Jo's label, and Hamid sets it beside the tile on the rack. He reads it once through his glasses. ‘Good. I won't mistake it for one ready to count.’ The label takes only a little space, but the tile itself fills the place he wanted. Tari runs a finger along a dry bar, clear of the tile."
        "A label beside the rack tile marks its wet edge."
        :after #("rack-tile")
        :reveal #(#(label rack))
        :pattern "label the rack with ?thing")

      (Beat "rack-end" "rack-end" hamid.id
        "Hamid looks toward the kiln, then back at the rack. ‘I'll leave the next tiles until this place is free,’ he says. Waiting was not in his plan, and he sounds a little sorry about it. Tari tells him where the wet edge faces, so he can see it without turning the tile. Jo holds the unused corner of the label paper up to the light."
        "The marked tile waits on the rack; the next tiles must wait."
        :after #("label-rack")
        :pattern "leave the rack tile with ?thing")

      (Beat "choose-tray" "choose-tray" tari.id
        "You choose the wide tray. Tari holds a hand above it. ‘There's room to leave the edge clear,’ she says. Hamid likes having the rack free for the next tiles, although the tray will need its own clear place. Jo moves a hand away from the tile so Tari can reach it. The choice has not moved the tile from the board."
        "The tray was chosen; the tile remains on the board."
        :after #("weigh-places")
        :group "tile-place-choice"
        :pattern "choose the tray with ?thing")

      (Beat "tray-tile" "tray-tile" tari.id
        "At your request, Tari lifts the tile by its dry sides and sets it in the wide tray, with the wet edge clear of the raised rim. The tray gives it a place of its own without using the rack. ‘I can bring the next tiles out when I'm ready,’ Hamid says. The tile is still damp; Tari does not turn it over."
        "Tari moved the tile with the wet edge to the wide tray."
        :after #("choose-tray")
        :reveal #(#(tile tray))
        :pattern "set the tile on the tray with ?thing")

      (Beat "hang-cloth" "hang-cloth" tari.id
        "You point out the wooden peg, and Tari hangs the cloth there. It opens into a long fold, well away from the tile and the papers. ‘I don't want to put that back over anything yet,’ she says. Jo taps the empty rack bar, pleased that it is free. The tile remains on the tray, its wet edge facing the open air."
        "Tari hung the damp cloth on the peg, apart from the tile."
        :after #("tray-tile")
        :reveal #(#(cloth peg))
        :pattern "hang the cloth with ?thing")

      (Beat "tray-end" "tray-end" jo.id
        "Jo looks along the tray rim. ‘I can still see the dark line,’ they say. Tari agrees to leave the tile there rather than call it dry by looking at the top. Hamid has room on the rack for the next tiles when he brings them out. A breeze lifts the end of the cloth on its peg; it does not reach the tray."
        "The tile waits on the tray and the rack remains free."
        :after #("hang-cloth")
        :pattern "leave the tray tile with ?thing")

      (Beat "ask-count" "ask-count" hamid.id
        "‘The shelf is where I count,’ Hamid says. ‘It's inside the kiln. I brought this tile out with Tari, and I've kept it separate from the count I still need to finish.’ He holds his hands apart as if to show two groups. ‘A place to wait isn't the same thing as a finished count. I don't want to lose track of this one.’"
        "Hamid explained how he is keeping the tile separate from the count."
        :after #("notice-edge")
        :pattern "ask ?thing about the count")

      (Beat "ask-paper" "ask-paper" jo.id
        "Jo points to the first paper on the board. ‘I thought we might dry the edge with that. Instead, the paper got wet and the line stayed dark.’ They turn a dry corner toward you without disturbing the mark. ‘It was still useful. We could see water on it. It just didn't tell us where the water came from.’"
        "Jo described what the failed drying attempt showed."
        :after #("try-edge")
        :pattern "ask ?thing about the first paper")

      (Beat "ask-shade" "ask-shade" jo.id
        "‘That bit of shade didn't make the clean paper wet while we watched,’ Jo says. They point to the place on the board where you tested it. ‘I wouldn't say shade can never come with water. We only tried one dry place for a short time.’ Jo likes being able to show the two papers rather than just remember which was which."
        "Jo described the limit of the shade test."
        :after #("test-shade")
        :pattern "ask ?thing about the shade test")

      (Beat "ask-mistake" "ask-mistake" tari.id
        "Tari rubs her fingertips together. ‘I picked up the cloth and thought it felt dry enough. Then I laid it over the tile.’ She gives a little shake of her head. ‘When the edge went dark, I looked at the shade first. You and Jo made me try the paper instead. I didn't expect the cloth to leave a mark this clear.’"
        "Tari described her mistake about the cloth."
        :after #("press-cloth")
        :pattern "ask ?thing about her mistake")

      (Beat "ask-shelf" "ask-shelf" hamid.id
        "Hamid points toward the kiln. ‘The tile shelf is inside, and I use it for counting. I can take care of the work in there.’ Outside, he says, a board and a little room to look at the edge have been enough for this test. He glances at the papers. ‘I'd rather know what happened here than hurry that tile back with the others.’"
        "Hamid explained the shelf's part in his work."
        :after #("compare-marks")
        :pattern "ask ?thing about the shelf")

      (Beat "ask-wish" "ask-wish" jo.id
        "Jo smiles at the three papers. ‘I wanted us to try something before picking a place. Otherwise we'd be moving a wet edge and still having an argument about the shade.’ They point to the separate marks, not touching them. ‘I like having something we can both see, even when it doesn't answer every question.’ Tari says the wet cloth mark was answer enough to change her mind."
        "Jo explained why they wanted a test before a choice."
        :after #("compare-marks")
        :pattern "ask ?thing why they wanted a test")
      )

    :rooms [street.id kiln.id shelf.id]
    :closed [kiln.id shelf.id]
    :cast {tari.id street.id hamid.id street.id jo.id street.id}
    :props {board street.id rack street.id tray street.id peg street.id
            tile board cloth tile edge-paper None shade-paper None
            cloth-paper None label None}
    :local
      {board (Entity "feature" "the sample board" #("board")
               "A board set outside for the tile and the papers.")
       rack (Entity "feature" "the drying rack" #("rack")
              "An open rack with bars and room for tiles.")
       tray (Entity "feature" "the wide tray" #("tray")
              "A wide tray with a raised rim.")
       peg (Entity "feature" "the wooden peg" #("peg")
             "A wooden peg beside the outside work area.")
       tile (Entity "feature" "the count tile" #("tile")
              "A tile with a dark line along one edge.")
       cloth (Entity "feature" "the damp cloth" #("cloth")
               "A cloth Tari laid over the tile.")
       edge-paper (Entity "feature" "the edge paper" #("edge paper")
                    "Paper used in the attempt to dry the tile edge.")
       shade-paper (Entity "feature" "the shade paper" #("shade paper")
                     "Paper used for the short shade test.")
       cloth-paper (Entity "feature" "the cloth paper" #("cloth paper")
                     "Paper pressed against the cloth.")
       label (Entity "feature" "the rack label" #("label")
               "A small label marked for the wet edge.")}
    :fixtures [board rack tray peg tile cloth edge-paper shade-paper cloth-paper label]
    :open-holders {board "on" rack "on" tray "in" peg "on" tile "on"}
    :aliases {tari.id #("tari") hamid.id #("hamid") jo.id #("jo")}
    :answers {"where is the tile" tile-place
              "where is the cloth" cloth-place
              "what made the edge wet" cause-state
              "what is the plan" plan-state
              "what happened to the papers" paper-state
              "what about the count" count-state}
    :village v))

(setv common
  #("notice the edge with tari"
    "where is the tile"
    "try drying the edge with jo"
    "where is the tile"
    "lift the cloth with tari"
    "where is the tile"
    "test the shade with jo"
    "where is the tile"
    "press paper against the cloth with tari"
    "where is the tile"
    "compare the marks with hamid"
    "weigh the places with tari"
    "where is the tile"))

(setv rack-route
  #("choose the rack with tari"
    "where is the tile"
    "set the tile on the rack with tari"
    "where is the tile"
    "label the rack with hamid"
    "where is the tile"
    "leave the rack tile with hamid"))

(setv tray-route
  #("choose the tray with tari"
    "where is the tile"
    "set the tile on the tray with tari"
    "where is the tile"
    "hang the cloth with tari"
    "where is the tile"
    "leave the tray tile with jo"))

(setv walkthroughs
  {"rack-end" (+ common rack-route)
   "tray-end" (+ common tray-route)})

(setv optional-talk
  #("ask hamid about the count"
    "ask jo about the first paper"
    "ask jo about the shade test"
    "ask tari about her mistake"
    "ask hamid about the shelf"
    "ask jo why they wanted a test"
    "what made the edge wet"
    "what happened to the papers"
    "what about the count"))

(setv optional-walkthroughs
  {"rack-end" (+ common optional-talk rack-route)
   "tray-end" (+ common optional-talk tray-route)})
