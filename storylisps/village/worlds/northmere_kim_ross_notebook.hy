"A folded sheet gives Kim and their neighbors two ways to make a show."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      notebook (v.fact "kim-ross-notebook")
      kim (v.fact "kim-ross")
      aled (v.fact "aled-pond")
      gita (v.fact "gita-sen")
      home (v.fact "northmere-29-northmere-lane")
      lane (v.fact "northmere-lane")
      sheet "fold-show-sheet"
      board "fold-show-board"
      patch "fold-show-patch"
      ledge "fold-show-ledge"
      rack "fold-show-rack")

(assert (and (= (notebook.attribute "base") "paper")
             (= (notebook.one "owner") kim.id)))
(assert (and (notebook.allowed? "shift" kim.id)
             (notebook.allowed? "take" kim.id)))
(assert (and (= (get kim.fields "pronouns") "they")
             (= (get aled.fields "pronouns") "he")
             (= (get gita.fields "pronouns") "she")))
(assert (and (in aled.id (kim.targets "neighbor"))
             (in gita.id (kim.targets "neighbor"))))
(assert (and (= (lane.attribute "access") "open")
             (= (home.one "street") lane.id)))

(setv entry-room lane.id
      anchor-facts #("kim-ross-notebook" "kim-ross" "aled-pond" "gita-sen"
                     "northmere-29-northmere-lane" "northmere-lane"))

(defn sheet-place [w] (at-item w sheet))
(defn notebook-place [w] (at-item w notebook.id))

(defn sheet-face [w]
  (cond
    (in "fold-sheet" w.story)
      "The sheet is folded on the rack. Its pale side faces out; the drawn pattern is inside."
    (in "flat-sheet" w.story)
      "The sheet is spread on the ledge, with its drawn pattern facing out."
    (in "spread-sheet" w.story)
      "The sheet is open on the board, with the drawn pattern facing out."
    True
      "The sheet is partly folded. Its pale side faces out, and the drawn pattern is hidden."))

(defn aled-saw [w]
  (cond
    (in "spread-sheet" w.story)
      "Aled saw the pale side and guessed that the pattern had gone. When the sheet was opened, he saw it inside the fold."
    (in "trace-fold" w.story)
      "Aled saw the pale side and guessed that the pattern had gone. The edge of a line now shows inside the fold."
    True
      "Aled saw the pale side as Kim folded the sheet. He thinks the pattern may have gone."))

(defn show-plan [w]
  (cond
    (in "fold-sheet" w.story)
      "They are making a folded show: the pale side is out on the rack, and the pattern is inside."
    (in "flat-sheet" w.story)
      "They are making a flat show: the pattern faces out on the ledge."
    (in "choose-fold" w.story)
      "They chose a folded show, but have not folded and moved the sheet yet."
    (in "choose-flat" w.story)
      "They chose a flat show, but have not moved the sheet to the ledge yet."
    (in "plan-show" w.story)
      "Gita offered a flat show or a folded show. No one has chosen between them yet."
    True
      "They have not settled on a show."))

(defn notebook-use [w]
  (if (in "set-notebook" w.story)
    "Kim has opened their notebook to the lines they recorded. The notebook and the separate sheet can be compared."
    "Kim has their notebook. They have not yet set it out for the others to read."))

(defn fold-discovery [w]
  (cond
    (in "spread-sheet" w.story)
      "The pattern was inside the fold, not gone. Opening the sheet showed the lines again."
    (in "trace-fold" w.story)
      "A line shows at the edge of the fold, but the sheet has not been opened yet."
    (in "turn-sheet" w.story)
      "The sheet is on the patch. No one has checked inside the fold yet."
    True
      "The sheet is still partly folded; no one has checked inside it yet."))

(setv story-type
  (connected-story
    "Kim's Vanishing Lines"
    lane.id
    "‘It was there!’ Kim turns a partly folded sheet on a board in Northmere Lane. The side facing Aled is pale, with no pattern in sight. Aled reaches toward an edge; Gita leans in with a smile, but is not quite sure. Kim has brought their notebook outside and holds it against their light coat. A breeze moves the paper. The three neighbors want to make a little show from the lines, if they can find them."
    "Find the pattern and help the neighbors make either a flat show or a folded show."
    {"flat-end" #("flat-show" "The pattern faces out on the ledge, ready for a flat show.")
     "fold-end" #("folded-show" "The folded sheet waits on the rack, ready for a show with a hidden pattern.")}
    #(
      (Beat "recall-aled" "recall-aled" aled.id
        "Aled keeps his voice low. ‘I saw the lines just before Kim folded it. Then I saw this pale side, and I thought the lines had gone.’ He holds a finger near the edge without touching it. ‘Perhaps a turn will bring them back.’ Gita looks doubtful. Kim says, ‘Try, but let me see what you do.’"
        "Aled described the pale side and suggested a turn."
        :pattern "ask ?thing what he saw")

      (Beat "turn-sheet" "turn-sheet" aled.id
        "Aled takes the edge and tries to turn the sheet on the board. He moves too quickly: the fold catches, the paper slides off, and the sheet lands on a clear patch of paving. ‘Oh. I thought it would turn in place,’ he says. The pale side still faces up. Kim stops reaching for it and waits for you to look."
        "Aled's attempt to turn the folded sheet sent it onto the patch."
        :after #("recall-aled") :reveal #(#(sheet patch))
        :pattern "ask ?thing to turn the sheet")

      (Beat "trace-fold" "trace-fold" sheet
        "You crouch by the sheet and follow the folded edge with a fingertip. A short dark line peeps out where the folds meet. It does not run across the pale side. ‘There you are,’ Gita says, then stops herself. ‘Or a bit of you, anyway.’ Aled bends down too. The paper stays folded on the patch."
        "A line showed at the edge of the fold."
        :after #("turn-sheet")
        :pattern "trace the fold on ?thing")

      (Beat "spread-sheet" "spread-sheet" sheet
        "You lift the sheet from the patch, carry it back to the board, and carefully spread it open. Three dark lines run across the inside, with a small circle beside them. The pale outside has no marks like those. Aled lets out a breath. ‘I was looking at the other side!’ Kim laughs, a little surprised, and holds the corners still."
        "The sheet is open on the board with its pattern visible."
        :after #("trace-fold") :reveal #(#(sheet board))
        :pattern "spread ?thing")

      (Beat "set-notebook" "set-notebook" kim.id
        "Kim opens their tan notebook and sets it on the board beside the sheet. Its gray trim rests against the wood. ‘I put the lines in here before I made the sheet,’ they say. ‘I wanted to remember where the circle went.’ They turn the notebook so the others can read it. Aled keeps his hands in his pockets."
        "Kim set their notebook on the board beside the sheet."
        :after #("spread-sheet") :reveal #(#(notebook.id board))
        :pattern "ask ?thing to set out the notebook")

      (Beat "compare-lines" "compare-lines" sheet
        "You compare the sheet with Kim's notebook. Both have three lines and a circle, but on the sheet the circle sits closer to the last line. Kim bends over the board. ‘I moved it when I drew it again,’ they say. ‘I like the space better this way.’ Gita follows the gap with her finger, without covering either drawing."
        "The circle on the sheet sits closer to the last line."
        :after #("set-notebook")
        :pattern "compare the lines on ?thing")

      (Beat "plan-show" "plan-show" gita.id
        "Gita points first to a low ledge, then to a narrow rack beside the board. ‘We could leave the sheet open on the ledge. Everyone would see the lines at once. Or we could fold it on the rack and let the pale side make them wonder.’ Kim likes both ideas. Aled wants a chance to tell what he got wrong."
        "Gita offered a flat show and a folded show."
        :after #("compare-lines")
        :pattern "plan the show with ?thing")

      (Beat "choose-flat" "choose-flat" gita.id
        "You choose the flat show. Gita nods toward the ledge. ‘Then the circle gets to be seen at once. We can still tell people about the fold.’ Kim smiles at the sheet but leaves it on the board for now. Aled steps aside to make room. The notebook remains open beside the sheet; the choice has moved neither of them."
        "The neighbors chose the flat show; the sheet is still on the board."
        :after #("plan-show") :group "show-choice"
        :pattern "choose the flat show with ?thing")

      (Beat "flat-sheet" "flat-sheet" sheet
        "You lift the open sheet by two corners and lay it on the low ledge, pattern facing out. The circle and all three lines can be seen together. Kim watches the near edge settle. ‘That looks like the space I wanted,’ they say. The board now holds their open notebook, while the sheet rests separately on the ledge."
        "The open sheet moved from the board to the ledge."
        :after #("choose-flat") :reveal #(#(sheet ledge))
        :pattern "lay out ?thing for the flat show")

      (Beat "flat-read" "flat-read" aled.id
        "Aled stands back and reads the sheet from the other side of the lane. ‘Three lines, then a circle. I can see the gap.’ He comes close again and looks at the notebook. ‘And that gap is different.’ Kim says they meant to change it on the sheet. Aled grins. ‘Good. I won't call that another missing line.’"
        "Aled read the open pattern and noticed the changed gap."
        :after #("flat-sheet")
        :pattern "test the flat view with ?thing")

      (Beat "flat-end" "flat-end" kim.id
        "Kim stands beside the ledge and tries a first line for the show. ‘I drew this circle twice, and moved it the second time.’ Gita answers as if she were an audience of one: ‘I can see the space.’ Aled offers to tell the part about his wrong turn. The sheet stays open on the ledge, and Kim leaves the notebook on the board."
        "Kim began the flat show with the pattern visible."
        :after #("flat-read")
        :pattern "begin the flat show with ?thing")

      (Beat "choose-fold" "choose-fold" gita.id
        "You choose the folded show. Gita smiles. ‘Let the pale side have its turn first. Then we can tell people where to look.’ Kim agrees, though they want the lines shown later rather than kept secret. Aled offers to play the person who thinks they have gone. For the moment the sheet and notebook are still open on the board."
        "The neighbors chose the folded show; the sheet is still on the board."
        :after #("plan-show") :group "show-choice"
        :pattern "choose the folded show with ?thing")

      (Beat "fold-sheet" "fold-sheet" sheet
        "You fold the sheet along its old crease and set it on the narrow rack. The pale side faces out; the three lines and circle are tucked inside. The open notebook stays on the board, where Kim can use it while speaking. Gita peers at the rack. ‘Now I can see why Aled thought it was empty,’ she says."
        "The folded sheet moved from the board to the rack."
        :after #("choose-fold") :reveal #(#(sheet rack))
        :pattern "fold ?thing for the show")

      (Beat "fold-rehearse" "fold-rehearse" aled.id
        "Aled looks at the pale side and says, in an important voice, ‘The lines have gone!’ Gita laughs. Kim points to the drawing in their notebook instead of opening the sheet. ‘They are still somewhere on the paper,’ they say. Aled tries again more quietly. This time he leaves a pause for someone to guess where the lines might be."
        "Aled tried a line for the folded show while Kim used the notebook."
        :after #("fold-sheet")
        :pattern "rehearse the surprise with ?thing")

      (Beat "fold-end" "fold-end" gita.id
        "Gita stands beside the rack and asks the empty stretch of lane, ‘Where did the lines go?’ She leaves a good long pause, then points to the fold. ‘Inside. We can open it when someone wants to see.’ Kim likes that answer. The sheet remains folded on the rack for the next viewer, with the notebook open on the board."
        "Gita began the folded show with the pattern hidden inside."
        :after #("fold-rehearse")
        :pattern "begin the folded show with ?thing")

      (Beat "ask-turn" "ask-turn" aled.id
        "Aled rubs his thumb against his palm. ‘I thought a turn and an opening were the same thing,’ he says. ‘They weren't, not with that fold in the way.’ He remembers the paper sliding from the board and gives a short laugh at himself. ‘Next time I want to see which edge I'm moving before I give it a push.’"
        "Aled described the mistake he made at the board."
        :after #("turn-sheet")
        :pattern "ask ?thing about his turn")

      (Beat "ask-work" "ask-work" kim.id
        "Kim tells you they like to make a record before trying a different arrangement. ‘I turn things for my work, but I use paper to think with too,’ they say. ‘A line in the notebook can stay where I first put it while I try another line on a sheet.’ Their warm voice drops. ‘Then I can choose the one I like.’"
        "Kim explained why they recorded the first arrangement."
        :after #("set-notebook")
        :pattern "ask ?thing about the record")

      (Beat "ask-gap" "ask-gap" gita.id
        "‘A small gap can make you look twice,’ Gita says. She holds her finger and thumb a little way apart. ‘Kim's circle is still a circle in either drawing, but the space beside it feels different to me.’ She lets her hand fall. ‘I don't need to decide which drawing is best. I like knowing Kim made a choice.’"
        "Gita described the space beside the circle."
        :after #("compare-lines")
        :pattern "ask ?thing about the gap")

      (Beat "ask-edge" "ask-edge" aled.id
        "Aled remembers the little line at the folded edge. ‘It wasn't enough to show the whole pattern,’ he says. ‘But it was enough to make me stop saying the paper was empty.’ He draws a short line in the air with one finger, then stops. ‘I was glad you looked close. I had been looking only at the broad pale side.’"
        "Aled remembered the line at the edge of the fold."
        :after #("trace-fold")
        :pattern "ask ?thing about the edge")

      (Beat "feel-paper" "feel-paper" sheet
        "You run a finger lightly along the old crease. The paper rises a little under your hand, then settles. Kim says they made that fold while trying to see what a viewer would notice first. ‘I didn't expect it to fool us as well,’ they say. The crease gives the sheet a second way to show itself, without adding another mark."
        "The old crease gives the sheet a second face."
        :after #("spread-sheet")
        :pattern "feel the crease in ?thing")

      (Beat "ask-audience" "ask-audience" gita.id
        "Gita imagines someone stopping for just a moment. ‘They might see the lines at once, or they might see only pale paper and ask a question. Either way, we should give them time to look.’ She turns to Aled. ‘Don't tell the whole thing in one breath.’ He takes a very long breath, and she laughs before he can speak."
        "Gita wanted to give a viewer time to look."
        :after #("plan-show")
        :pattern "ask ?thing about the audience")

      (Beat "ask-circle" "ask-circle" kim.id
        "Kim makes a small circle in the air. ‘The first gap was all right,’ they say. ‘The closer one made the circle look as if it belonged with the lines, so I kept it on the sheet.’ They glance at Gita. ‘You can like the other one better.’ Gita answers, ‘I like that I can see what you changed.’"
        "Kim explained why they moved the circle in the second drawing."
        :after #("compare-lines")
        :pattern "ask ?thing about the circle")
      )
    :rooms [lane.id home.id]
    :closed [home.id]
    :cast {kim.id lane.id aled.id lane.id gita.id lane.id}
    :props {notebook.id kim.id sheet board board lane.id patch lane.id
            ledge lane.id rack lane.id}
    :local {
      sheet (Entity "feature" "the pattern sheet" #("pattern sheet" "sheet")
              "A separate sheet of paper with an old crease.")
      board (Entity "feature" "the small board" #("board")
              "A small board with a smooth wooden surface.")
      patch (Entity "feature" "the clear patch" #("patch")
              "A clear patch of paving beside the board.")
      ledge (Entity "feature" "the low ledge" #("ledge")
              "A low ledge with room for an open sheet.")
      rack (Entity "feature" "the narrow rack" #("rack")
              "A narrow rack that can hold a folded sheet.")}
    :fixtures [notebook.id sheet board patch ledge rack]
    :open-holders {board "on" patch "on" ledge "on" rack "on"}
    :aliases {kim.id #("kim") aled.id #("aled") gita.id #("gita")
              notebook.id #("notebook" "kims notebook")}
    :answers {
      "where is the pattern sheet" sheet-place
      "where is kims notebook" notebook-place
      "what can be seen on the sheet" sheet-face
      "what did aled see" aled-saw
      "what show will they make" show-plan
      "what is the notebook for" notebook-use
      "where did the pattern go" fold-discovery}
    :village v))

(setv common
  #("ask aled what he saw"
    "where is the pattern sheet"
    "ask aled to turn the sheet"
    "where is the pattern sheet"
    "trace the fold on pattern sheet"
    "where is the pattern sheet"
    "spread pattern sheet"
    "where is the pattern sheet"
    "where is kims notebook"
    "ask kim to set out the notebook"
    "where is kims notebook"
    "compare the lines on pattern sheet"
    "plan the show with gita"))

(setv walkthroughs
  {"flat-end"
    (+ common
      #("choose the flat show with gita"
        "where is the pattern sheet"
        "lay out pattern sheet for the flat show"
        "where is the pattern sheet"
        "test the flat view with aled"
        "begin the flat show with kim"))
   "fold-end"
    (+ common
      #("choose the folded show with gita"
        "where is the pattern sheet"
        "fold pattern sheet for the show"
        "where is the pattern sheet"
        "rehearse the surprise with aled"
        "begin the folded show with gita"))})

(setv optional-walkthroughs
  {"flat-end"
    (+ common
      #("ask aled about his turn"
        "ask kim about the record"
        "ask gita about the gap"
        "ask aled about the edge"
        "feel the crease in pattern sheet"
        "ask gita about the audience"
        "ask kim about the circle"
        "choose the flat show with gita"
        "where is the pattern sheet"
        "lay out pattern sheet for the flat show"
        "where is the pattern sheet"
        "test the flat view with aled"
        "begin the flat show with kim"))
   "fold-end"
    (+ common
      #("ask aled about his turn"
        "ask kim about the record"
        "ask gita about the gap"
        "ask aled about the edge"
        "ask gita about the audience"
        "ask kim about the circle"
        "choose the folded show with gita"
        "where is the pattern sheet"
        "fold pattern sheet for the show"
        "where is the pattern sheet"
        "feel the crease in pattern sheet"
        "rehearse the surprise with aled"
        "begin the folded show with gita"))})
