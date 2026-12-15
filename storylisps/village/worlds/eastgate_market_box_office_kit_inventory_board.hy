"Jem Tests Moving Air."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      board (v.fact "market-box-office-kit-inventory-board")
      office (v.fact "market-box-office")
      road (v.fact "market-walk")
      jem (v.fact "jem-nash")
      bina (v.fact "bina-gray"))

(assert (and (= (board.one "owner") office.id)
             (board.allowed? "shift" jem.id)))
(assert (and (= (board.attribute "base") "wood")
             (= (board.attribute "shape") "oval")))
(assert (and (= (get jem.fields "pronouns") "they")
             (= (get bina.fields "pronouns") "she")))
(assert (and (= (road.attribute "access") "open")
             (= (office.one "street") road.id)))
(assert (= (get office.fields "access") "staff"))

(setv entry-room road.id
      anchor-facts #("market-box-office-kit-inventory-board"
                     "market-box-office" "market-walk" "jem-nash" "bina-gray")
      table "jem-air-table"
      list-sheet "jem-air-list"
      dry-strip "jem-air-dry-strip"
      wet-strip "jem-air-wet-strip"
      wet-patch "jem-air-wet-patch"
      sample-tray "jem-air-sample-tray"
      cup "jem-air-cup"
      cloth "jem-air-cloth"
      box "jem-air-box"
      lid "jem-air-lid")

(defn list-place [w]
  (if (= (.get w.positions lid) box)
    "The list is in the small box, under its lid."
    (at-item w list-sheet)))

(defn board-place [w] (at-item w board.id))

(defn sample-state [w]
  (cond
    (in "wipe-board" w.story)
      "Both strips are on the sample tray. Jem wiped the wet patch off the board."
    (in "fan-test" w.story)
      "The dry strip is on the table. The damp strip is still on the wet patch."
    (in "reset-strips" w.story)
      "Both strips are back on the board: one on the dry face, one on the wet patch."
    (in "tilt-test" w.story)
      "The dry strip slid onto the table. The damp strip stayed on the wet patch."
    (in "wet-strip" w.story)
      "One strip is dry on the board; the other is damp on a wet patch."
    (in "make-strips" w.story)
      "Two dry strips are on the board."
    True "Bina has not made the test strips yet."))

(defn test-result [w]
  (cond
    (in "fan-test" w.story)
      "On the level board, moving air sent the dry strip across the face. The damp strip stayed. That does not tell you what every gust will do."
    (in "tilt-test" w.story)
      "On the tilted board, the dry strip slid and the damp one stayed. The air test has not happened yet."
    (in "wet-strip" w.story)
      "The strips are ready, but neither test has happened yet."
    True "There is no test result yet."))

(defn jem-plan [w]
  (cond
    (in "hand-end" w.story)
      "Jem holds the board with the list on it."
    (in "box-end" w.story)
      "Jem has left the board on the table and the list in the covered box."
    (in "cover-list" w.story)
      "The list is covered in the box. The board remains on the table."
    (in "slide-list" w.story)
      "The list is in the box, but the lid is not on yet."
    (in "seat-list" w.story)
      "The list is on the board, and Jem is holding one edge of it."
    (in "wipe-board" w.story)
      "Jem has wiped the board; the list is still on the table."
    (in "choose-box" w.story)
      "Jem agreed to the box plan; the list will not be covered until the lid is on."
    (in "choose-hand" w.story)
      "Jem chose to carry the list on the board, after wiping the test water away."
    (in "compare" w.story)
      "Jem is ready to choose between carrying the list on the board and covering it in the box."
    True "Jem wants to keep the list from getting away, but has not chosen a new arrangement."))

(defn cover-state [w]
  (cond
    (= (.get w.positions lid) box) "The lid is on the box."
    (in "slide-list" w.story) "The list is in the box, but the lid is not on it yet."
    True "The box is not covered."))

(setv story-type
 (connected-story
  "Jem Tests Moving Air"
  road.id
  "A sheet slips across a small gray board outside the Market Box Office. Jem Nash catches the board against a table, but the sheet is still sliding toward its round edge. Bina Gray reaches out and stops just short of it. ‘Was that water?’ Jem asks. A cup stands nearby, and a little air moves along Market Walk."
  "Keep Jem's list from getting away, and test what makes a strip move before choosing where the list should rest."
  {"hand-end" #("list-with-jem" "Jem holds the board and its list beside the table.")
   "box-end" #("list-in-box" "The list rests under the box lid; the board remains on the table.")}
  #(
    (Beat "ask-slip" "ask-slip" jem.id
      "Jem keeps one hand on the small oval board. The sheet is almost at its edge, and a corner lifts again. ‘That's my list for the box office,’ they say. ‘I brought the board out to read it in the light. Can you catch the sheet before we decide what went wrong?’ Bina watches the corner rather than reaching across you."
      "Jem asked for help with the slipping list."
      :pattern "ask ?thing about the slip")

    (Beat "catch-list" "catch-list" jem.id
      "You catch the sheet by its near corner and draw it onto the table. It lies beside the board, with its writing facing up. Jem lets out a breath and takes their hand off the board. ‘I thought the damp edge pushed it along,’ they say. Bina points to the cup, then to the open street, and looks doubtful."
      "The visitor moved the list from the board to the table."
      :after #("ask-slip") :reveal #(#(list-sheet table))
      :pattern "catch the list with ?thing")

    (Beat "suggest-water" "suggest-water" bina.id
      "You suggest that a wet edge made the paper slide. Bina shakes her head. ‘Perhaps, but I saw the corner lift. I don't think a wet mark can tell us that by itself.’ She speaks quietly, then smiles at Jem. ‘Let's try small pieces instead of sending your list over the edge again.’ Jem moves the cup within reach."
      "Bina didn't agree with the first idea and proposed a test."
      :after #("catch-list") :pattern "suggest water to ?thing")

    (Beat "make-strips" "make-strips" bina.id
      "Bina tears two narrow strips from a spare sheet and lays them side by side on the board. They are much the same size. ‘One can be dry and one damp,’ she says. Jem leans close to see their ends against the gray wood. The list stays on the table, well away from the two small pieces."
      "Bina placed two dry test strips on the board."
      :after #("suggest-water")
      :reveal #(#(dry-strip board.id) #(wet-strip board.id))
      :pattern "prepare strips with ?thing")

    (Beat "wet-strip" "wet-strip" bina.id
      "At your suggestion, Bina touches a little water from the cup to the board, then presses one strip onto the wet patch. Its end darkens. The other strip stays dry on the plain face. ‘Only a little water,’ she says. ‘We want to see the difference, not float the whole thing away.’ Jem holds the cup steady for her."
      "Bina made one strip damp and left it on the wet patch."
      :after #("make-strips")
      :reveal #(#(wet-patch board.id) #(wet-strip wet-patch))
      :pattern "dampen one strip with ?thing")

    (Beat "tilt-test" "tilt-test" jem.id
      "Jem lifts one side of the board a little, then sets it level again. The dry strip slides down onto the table; the damp strip stays on its patch. ‘Oh,’ Jem says. ‘I had it the wrong way round. Wet paper held on here.’ Bina nods, but she taps the table. ‘We still haven't tried the air.’"
      "The dry strip slid during the tilt; the damp strip stayed."
      :after #("wet-strip") :reveal #(#(dry-strip table))
      :pattern "tilt the board with ?thing")

    (Beat "reset-strips" "reset-strips" bina.id
      "You lift the dry strip back onto the level board, next to the damp one. Bina lines up their ends without moving the wet strip off its patch. ‘Now we can try a little air across both,’ she says. Jem holds the board level against the table. The dry strip is not touching the wet patch."
      "The visitor returned the dry strip to the board."
      :after #("tilt-test") :reveal #(#(dry-strip board.id))
      :pattern "reset the strips with ?thing")

    (Beat "fan-test" "fan-test" bina.id
      "Bina holds her hand low and uses it to fan air across the level board. The dry strip flutters, travels over the round edge and lands on the table. The damp strip lifts at its free end but stays on the patch. ‘There,’ she says. Jem laughs. ‘I thought the water was to blame. That little bit of air did more than I expected.’"
      "Moving air carried the dry strip off the level board."
      :after #("reset-strips") :reveal #(#(dry-strip table))
      :pattern "fan the strips with ?thing")

    (Beat "compare" "compare" jem.id
      "Jem looks from the table to the cup. ‘The first sheet moved when the air came along, but I didn't watch closely enough to prove that was the whole cause,’ they say. ‘Still, I don't want to leave it loose again.’ They point to a small box and then to the board. ‘Which would you use for the list now?’"
      "Jem offered a choice after comparing the tests."
      :after #("fan-test") :pattern "compare the results with ?thing")

    (Beat "choose-hand" "choose-hand" jem.id
      "You suggest that Jem carry the list on the board. Jem considers the round edge and agrees, provided the test water is wiped away first. ‘I'll hold the list against the board, not balance it there,’ they say. The list is still on the table. Bina moves her hand away so Jem has room to reach the cloth."
      "Jem chose to hold the list against the board."
      :after #("compare") :group "list-plan"
      :pattern "choose the board with ?thing")

    (Beat "wipe-board" "wipe-board" jem.id
      "Jem lifts the damp strip onto the sample tray, adds the dry strip, and wipes the wet patch off the board with the cloth. The gray face looks dry again. ‘I'd rather not press the list onto that water,’ they say. Bina holds the tray still while Jem wipes. The list has not yet been moved from the table."
      "Jem moved the samples to the tray and wiped the board."
      :after #("choose-hand")
      :reveal #(#(wet-strip sample-tray) #(dry-strip sample-tray) #(wet-patch None))
      :pattern "wipe the board with ?thing")

    (Beat "seat-list" "seat-list" jem.id
      "You lift the list from the table and lay it on the dry board. Jem places a hand over one edge of the sheet while the board still rests on the table. ‘That's better than relying on it to stay by itself,’ they say. The sample strips remain on their tray. Bina watches the free corner settle against the wood."
      "The visitor placed the list on the dry board."
      :after #("wipe-board") :reveal #(#(list-sheet board.id))
      :pattern "seat the list with ?thing")

    (Beat "hand-end" "hand-end" jem.id
      "Jem lifts the board and keeps their hand over the list. The board leaves a clear oval of table between the tray and the box. ‘I'll carry it like this for now,’ they say. Bina gives the free corner one last look. It stays against the wood as Jem turns toward the office, and the list is hidden beneath their hand."
      "Jem lifted and now holds the board with its list."
      :after #("seat-list") :reveal #(#(board.id jem.id))
      :pattern "lift the list with ?thing")

    (Beat "choose-box" "choose-box" jem.id
      "You suggest putting the list in the small box and closing its lid. Jem looks at the box, then at the dry strip on the table. ‘Yes. I can leave the board here until I've taken care of the water,’ they say. Nothing has gone into the box yet. Bina holds its empty lid ready beside it."
      "Jem chose the covered box for the list."
      :after #("compare") :group "list-plan"
      :pattern "choose the box with ?thing")

    (Beat "slide-list" "slide-list" bina.id
      "You slide the list into the shallow box, writing side up. It fits without folding, though its corner comes close to the side. Bina holds the box steady and waits with the lid beside it. Jem keeps the wet test strip on the board for the moment. The list can still be seen inside the open box."
      "The visitor placed the list inside the open box."
      :after #("choose-box") :reveal #(#(list-sheet box))
      :pattern "slide the list in with ?thing")

    (Beat "cover-list" "cover-list" bina.id
      "Bina lowers the lid onto the box. It rests flat, and the list disappears from sight beneath it. She taps one corner of the lid with a finger; it does not lift. ‘Now the air can move the little strips without taking the list,’ she says. The board remains on the table, with the damp strip on its patch."
      "Bina covered the box containing the list."
      :after #("slide-list") :reveal #(#(lid box))
      :pattern "cover the box with ?thing")

    (Beat "box-end" "box-end" jem.id
      "Jem presses the lid once and smiles at Bina. ‘I'll wipe the board before I use it for the list again. For now the box can stay here with us.’ A little air brushes the dry strip on the table. The covered list does not show, and the board stays beside the box rather than going into Jem's hand."
      "Jem left the covered list and the board on the table."
      :after #("cover-list") :pattern "settle the box plan with ?thing")

    (Beat "ask-paper" "ask-paper" jem.id
      "Jem points to the writing they made for the box office. ‘I wanted to read it outside while there was light,’ they say. ‘The board is small enough to hold, but I set it down to free a hand.’ They smile at the memory of the moving corner. ‘I should have watched the sheet as well as the board.’"
      "Jem explained why the list was outside."
      :after #("catch-list") :pattern "ask ?thing about the writing")

    (Beat "ask-edge" "ask-edge" bina.id
      "Bina draws an oval in the air with one finger. ‘A round edge gives the paper no corner to catch against,’ she says. ‘That doesn't mean the edge pushed it. We saw a dry strip travel over it when Jem tilted the board. Air might move a strip too, but the edge wouldn't be doing the pushing.’"
      "Bina distinguished the board's edge from a cause of movement."
      :after #("tilt-test") :pattern "ask ?thing about the edge")

    (Beat "ask-neighbor" "ask-neighbor" bina.id
      "Bina gives Jem a quick smile. ‘We're neighbors. I was passing and saw them reach for the sheet.’ She says she likes a test she can see rather than an answer chosen too quickly. ‘Jem is good at saying when something surprises them. That makes it easier for me to say when I disagree.’ Jem gives a small bow."
      "Bina explained why she stopped to help Jem."
      :after #("suggest-water") :pattern "ask ?thing why she stopped")

    (Beat "ask-air" "ask-air" bina.id
      "Bina spreads her fingers. ‘My hand made the air move for that test. It wasn't a measure of the air that first came along the street.’ She remembers the dry strip passing the edge and the damp one holding on. ‘It showed us one way the paper could move. It didn't show us everything that happened earlier.’"
      "Bina separated the hand test from the earlier slip."
      :after #("fan-test") :pattern "ask ?thing about the air")

    (Beat "ask-later" "ask-later" jem.id
      "Jem glances toward the office. ‘The board belongs at the box office, and I'm the one looking after it today. I can put it back when I'm ready.’ They look at Bina and smile. ‘Next time I want to read a loose sheet outside, I'll think about where the air can reach it first. I don't want another chase.’"
      "Jem explained their plan for the office board."
      :after #("compare") :pattern "ask ?thing about later")
   )
  :rooms [road.id office.id]
  :closed [office.id]
  :cast {jem.id road.id bina.id road.id}
  :props {board.id table
          table road.id list-sheet board.id
          dry-strip None wet-strip None wet-patch None
          sample-tray table cup table cloth table box table lid table}
  :local {
    table (Entity "feature" "the small table" #("table")
      "A small table on the public walk, with room for the board and a box.")
    list-sheet (Entity "feature" "the list" #("list" "sheet")
      "A sheet with Jem's writing for the box office.")
    dry-strip (Entity "feature" "the dry strip" #("dry strip")
      "A narrow strip of dry paper for the test.")
    wet-strip (Entity "feature" "the damp strip" #("damp strip" "wet strip")
      "A narrow strip used for the damp side of the test.")
    wet-patch (Entity "feature" "the wet patch" #("wet patch" "patch")
      "A little water on the board.")
    sample-tray (Entity "feature" "the sample tray" #("sample tray")
      "A small tray for the test strips.")
    cup (Entity "feature" "the water cup" #("cup")
      "A cup with a little water in it.")
    cloth (Entity "feature" "the wiping cloth" #("cloth")
      "A cloth for wiping the board.")
    box (Entity "feature" "the small box" #("box")
      "A shallow box large enough for the list.")
    lid (Entity "feature" "the box lid" #("lid")
      "A flat lid that fits the small box.")}
  :fixtures [board.id table list-sheet dry-strip wet-strip wet-patch
             sample-tray cup cloth box lid]
  :open-holders {table "on" board.id "on" wet-patch "on"
                 sample-tray "on" box "in"}
  :holder-covers {box lid}
  :aliases {jem.id #("jem") bina.id #("bina")
            board.id #("board" "inventory board")}
  :answers {"where is the list" list-place
            "where is the board" board-place
            "where are the strips" sample-state
            "what did the test show" test-result
            "what is jem planning" jem-plan
            "is the box covered" cover-state}
  :village v))

(setv q #("where is the list")
      common
      (+ #("ask jem about the slip") q
         #("catch the list with jem") q
         #("suggest water to bina"
           "prepare strips with bina") q
         #("dampen one strip with bina") q
         #("tilt the board with jem") q
         #("reset the strips with bina") q
         #("fan the strips with bina") q
         #("compare the results with jem") q)
      hand-route
      (+ #("choose the board with jem") q
         #("wipe the board with jem") q
         #("seat the list with jem") q
         #("lift the list with jem"))
      box-route
      (+ #("choose the box with jem") q
         #("slide the list in with bina") q
         #("cover the box with bina") q
         #("settle the box plan with jem")))

(setv walkthroughs
  {"hand-end" (+ common hand-route)
   "box-end" (+ common box-route)})

(setv optional-walkthroughs
  {"box-end"
   (+ #("ask jem about the slip") q
      #("catch the list with jem") q
      #("ask jem about the writing"
        "suggest water to bina"
        "ask bina why she stopped"
        "prepare strips with bina") q
      #("dampen one strip with bina") q
      #("tilt the board with jem") q
      #("ask bina about the edge"
        "reset the strips with bina") q
      #("fan the strips with bina") q
      #("ask bina about the air"
        "compare the results with jem"
        "ask jem about later")
      box-route)})
