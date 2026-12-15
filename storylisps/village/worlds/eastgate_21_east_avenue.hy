"A neighbor finds room for a drawing at Reem's front path."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      home (v.fact "eastgate-21-east-avenue")
      road (v.fact "east-avenue")
      reem (v.fact "reem-moss")
      enzo (v.fact "enzo-lane")
      sheet "porch-curve-sheet"
      patch "porch-curve-patch"
      tray "porch-curve-tray"
      rail "porch-curve-rail"
      board "porch-curve-board"
      weight "porch-curve-weight"
      clip "porch-curve-clip"
      strip "porch-curve-strip")

(assert (= (get home.fields "access") "family"))
(assert (= (home.attribute "porch") "deep"))
(assert (= (home.attribute "rail") "wood"))
(assert (and (= (get reem.fields "pronouns") "she")
             (= (get enzo.fields "pronouns") "he")
             (in enzo.id (reem.targets "neighbor"))))
(assert (and (= (home.one "street") road.id)
             (= (reem.one "home") home.id)
             (= (road.attribute "access") "open")))

(setv entry-room road.id
      anchor-facts #("eastgate-21-east-avenue" "east-avenue"
                     "reem-moss" "enzo-lane"))

(defn sheet-place [w]
  (at-item w sheet))

(defn board-place [w]
  (at-item w board))

(defn rail-story [w]
  (cond
    (in "sheet-fell" w.story)
      "Enzo tried the bare rail. The sheet slipped onto the patch; that happened before it was rescued."
    (in "try-rail" w.story)
      "Enzo has laid the sheet over the bare rail. It has not yet slipped."
    (in "suggest-rail" w.story)
      "You suggested the rail. Reem thought a sheet could slip there; nobody has tried it yet."
    True
      "Nobody has suggested using the rail yet."))

(defn porch-plan [w]
  (cond
    (in "see-porch" w.story)
      "Reem offered the sheltered outside of her deep porch, with the front door left clear."
    (in "suggest-rail" w.story)
      "Reem has questioned the bare rail, but has not yet offered another place."
    True
      "Reem has not yet offered a place for the drawing."))

(defn choice-state [w]
  (cond
    (in "choose-flat" w.story)
      "You chose to spread the sheet on the board."
    (in "choose-hanging" w.story)
      "You chose to hang the sheet from the rail with a clip."
    True
      "You have not chosen between the board and the clipped rail."))

(defn enzo-purpose [w]
  (if (in "greet-enzo" w.story)
      "Enzo wants to compare a wooden strip with the curve on his paper before he cuts it."
      "Enzo is holding a rolled sheet and a wooden strip; you have not asked what they are for."))

(setv story-type
  (connected-story
    "The Curve Under Reem's Eaves"
    road.id
    "A sheet of paper pops open in Enzo's hands on East Avenue. A long wooden strip taps against the curb, and he catches both before either can fall. ‘I need to see the curve and the strip together,’ he says. Reem comes along the front path of number 21, with a tray in her hands."
    "Help Enzo compare his strip with the curve, using a place Reem offers outside her home."
    {"flat-end" #("curve-on-board" "The sheet stays flat on the board, held by the weight.")
     "rail-end" #("curve-on-rail" "The sheet hangs from the rail, held by the clip.")}
    #(
      (Beat "greet-enzo" "hear-curve" enzo.id
        "Enzo opens the sheet enough to show a broad pencil curve. ‘It's for a repair. I want to see where this strip meets the line before I cut it.’ He holds the strip against the paper, but the paper bends around his hand. Reem sets her tray by the path. A clip and a small weight sit on it."
        "Enzo showed the curve and explained the strip."
        :pattern "ask ?thing about the sheet")

      (Beat "suggest-rail" "propose-rail" reem.id
        "You point to the wooden rail at Reem's front path. ‘Could the paper go there?’ Reem runs a hand along its smooth top. ‘Maybe, but not just laid over it. Paper can slide, and I want the way to my door clear.’ Enzo looks at the rail and then at his strip. ‘It might stay long enough for a look,’ he says."
        "You suggested the rail; Reem wasn't sure the bare rail would hold the sheet."
        :after #("greet-enzo")
        :pattern "suggest the rail to ?thing")

      (Beat "try-rail" "test-bare-rail" enzo.id
        "Enzo says, ‘Let me try it for a moment.’ He lays the sheet over the top of the rail, with the curve facing the street, and keeps the strip in his hand. The paper hangs on both sides. Reem stays near its edge without holding it. You can see the pencil line, though the fold crosses part of it."
        "Enzo laid the sheet over the bare rail."
        :after #("suggest-rail")
        :reveal #(#(sheet rail))
        :pattern "try the bare rail with ?thing")

      (Beat "sheet-fell" "watch-slip" enzo.id
        "Enzo moves the strip toward the line. Its end brushes the paper, and the sheet slides off the smooth rail onto a clear patch by the path. The strip stays in his hand. ‘Oh. You were right,’ he tells Reem. She gives a quick smile. ‘The rail is still useful. It just needs something to hold the paper.’"
        "The sheet slipped from the rail to the patch."
        :after #("try-rail")
        :reveal #(#(sheet patch))
        :pattern "watch the paper with ?thing")

      (Beat "rescue-sheet" "lift-sheet" sheet
        "You lift the sheet from the patch and lay it in Reem's shallow tray. A little grit stays behind on the paving. Enzo holds one corner while you smooth the paper; the pencil curve is still clear. ‘I thought I had it balanced,’ he says. Reem picks up the clip from the tray and sets it beside the weight."
        "You moved the sheet from the patch to the tray."
        :after #("sheet-fell")
        :reveal #(#(sheet tray))
        :pattern "lift ?thing into the tray")

      (Beat "see-porch" "offer-shelter" reem.id
        "Reem points up at the deep porch of number 21. ‘The outside is sheltered here. We could use my rail, or that board by the path, and still leave the front door clear.’ She reaches the board from her side of the path. You can work from the pavement while she helps at the sheltered edge; nobody needs to go inside."
        "Reem offered the sheltered area in front and asked that her door stay clear."
        :after #("rescue-sheet")
        :pattern "ask ?thing for a sheltered place")

      (Beat "weigh-plans" "compare-places" enzo.id
        "Enzo holds his strip across the tray without pressing it onto the paper. ‘Flat on the board, I can lay this beside the line. Clipped to the rail, I can hold it up and see the curve at eye height.’ Reem taps the weight and then the clip. ‘Choose one. We haven't moved the sheet again yet.’"
        "Enzo compared the board with the clipped rail."
        :after #("see-porch")
        :pattern "compare the places with ?thing")

      (Beat "choose-flat" "choose-board" enzo.id
        "You choose the board. Enzo turns the wooden strip in his hands, looking for the side he wants to compare. ‘Flat will let me see the whole line at once,’ he says. Reem points to the clear part of the board under the porch edge. The sheet is still in the tray; choosing has not moved it."
        "You chose the board; the sheet remained in the tray."
        :after #("weigh-plans")
        :group "curve-place"
        :pattern "choose the board with ?thing")

      (Beat "spread-sheet" "spread-curve" sheet
        "You lift the sheet from the tray and spread it on the board. Reem steadies the board from the front path while you reach from the pavement. The broad curve lies open rather than folding over itself. One corner rises a little in the air. Enzo keeps the strip clear while you make room for the weight."
        "You spread the sheet on the board."
        :after #("choose-flat")
        :reveal #(#(sheet board))
        :pattern "spread ?thing on the board")

      (Beat "weight-sheet" "weight-corner" weight
        "You set the small weight on the raised corner of the sheet. The corner settles without covering the pencil curve. Reem lets go of the board, and the paper stays open. ‘That's better than my hand in the middle,’ Enzo says. He brings the strip close, then waits for you to move your fingers away."
        "You moved the weight from the tray to the board."
        :after #("spread-sheet")
        :reveal #(#(weight board))
        :pattern "set ?thing on the corner")

      (Beat "flat-compare" "trace-flat" enzo.id
        "Enzo lays the strip beside the curve and follows the line with one finger. Near the far end, the wood sits outside the pencil mark. ‘There. I nearly cut that side straight,’ he says. He lifts the strip again, keeping the paper under the weight. Reem looks from the line to the end he indicates and nods."
        "Enzo found where the strip lay outside the curve."
        :after #("weight-sheet")
        :pattern "follow the flat curve with ?thing")

      (Beat "flat-end" "finish-board" reem.id
        "Reem leaves the board under the porch edge, with the sheet flat and its corner weighted. Enzo holds his strip above the pencil line and makes a small mark on the wood. ‘Now I know which side needs work,’ he says. Reem smiles at the mark. The front door remains clear, and the tray is by the path."
        "The sheet remained weighted on the board while Enzo marked his strip."
        :after #("flat-compare")
        :pattern "finish at the board with ?thing")

      (Beat "choose-hanging" "choose-clip" enzo.id
        "You choose the rail and the clip. Enzo raises the strip to eye height. ‘I can stand here and see the curve without bending over it,’ he says. Reem touches the top of the rail where the clip can grip. The sheet is still in the tray; this time it will not have to balance there by itself."
        "You chose the clipped rail; the sheet remained in the tray."
        :after #("weigh-plans")
        :group "curve-place"
        :pattern "choose the clip with ?thing")

      (Beat "hang-sheet" "hang-curve" sheet
        "You lift the sheet from the tray and lay its top edge over the rail. Reem holds that edge in place while you reach for the clip. The rest of the paper hangs toward the pavement, with the pencil curve facing Enzo. He keeps the strip back. ‘Don't let me brush it this time,’ he says."
        "You moved the sheet from the tray to the rail; Reem held its edge."
        :after #("choose-hanging")
        :reveal #(#(sheet rail))
        :pattern "hang ?thing over the rail")

      (Beat "clip-sheet" "fasten-clip" clip
        "You fasten the clip over the paper and the wooden rail. Reem slowly takes her hand away. The sheet swings once and settles, its curve facing the street. Enzo keeps the strip a little way from the paper. ‘A very different look from the first try,’ he says, and Reem gives the clip a gentle tap."
        "You moved the clip from the tray to the rail to hold the sheet."
        :after #("hang-sheet")
        :reveal #(#(clip rail))
        :pattern "fasten ?thing over the paper")

      (Beat "rail-compare" "trace-hanging" enzo.id
        "Enzo holds the strip beside the hanging curve, leaving a little air between wood and paper. He shifts his head to line them up. ‘The far end is outside the mark,’ he says. Reem looks along the rail from his side. The paper moves slightly, but the clip holds, and Enzo can see the line again when it settles."
        "Enzo found where the strip lay outside the hanging curve."
        :after #("clip-sheet")
        :pattern "follow the hanging curve with ?thing")

      (Beat "rail-end" "finish-rail" reem.id
        "Reem leaves the sheet clipped to the rail beneath the porch edge. Enzo steps back with his strip and makes a small mark on the wood. ‘That end needs work,’ he says. He looks up once more at the hanging curve before putting his pencil away. The paper stays visible from the pavement, and the door is clear."
        "The sheet remained clipped to the rail while Enzo marked his strip."
        :after #("rail-compare")
        :pattern "finish at the rail with ?thing")

      (Beat "ask-cut" "hear-cut" enzo.id
        "‘Why look before cutting?’ you ask. Enzo turns the strip so you can see its narrow edge. ‘I can take wood off, but I can't put it back on in the same piece. The pencil line is the shape I want to compare it with.’ He smiles. ‘I was ready to hurry until the paper had other ideas.’"
        "Enzo explained why he wanted to compare before cutting."
        :after #("greet-enzo")
        :pattern "ask ?thing about cutting")

      (Beat "ask-sight" "hear-sight" reem.id
        "Reem looks along the front of her house. ‘The rail is easy to see from the pavement, and I can reach it from the path. That's why I liked the idea of using it, even though I didn't trust a loose sheet on the smooth wood.’ She points toward the door. ‘I want to be able to open that too.’"
        "Reem explained what she liked about the rail and why she wasn't sure about it."
        :after #("suggest-rail")
        :pattern "ask ?thing about the rail")

      (Beat "ask-slip" "hear-slip" enzo.id
        "Enzo holds up the end of his strip. ‘I brushed the paper with this when I tried to line them up. I saw it slide, and then it was on the paving.’ He looks at the smooth wood of the rail. ‘I thought the fold would hold it. I didn't think about what would happen when I moved.’"
        "Enzo described the earlier slip and his mistake."
        :after #("sheet-fell")
        :pattern "ask ?thing about the slip")

      (Beat "ask-door" "hear-door" reem.id
        "‘I use that door every day,’ Reem says. ‘A sheltered place is no help to me if I have to step over a board to get home.’ She shows you the open way between the path and the door. ‘The porch edge gives us room to work at the side, and you can stay on the pavement.’"
        "Reem explained why she wanted the doorway clear."
        :after #("see-porch")
        :pattern "ask ?thing about the doorway")
     )
    :rooms [road.id home.id]
    :closed [home.id]
    :cast {reem.id road.id enzo.id road.id}
    :props {sheet enzo.id patch road.id tray road.id rail road.id
            board road.id weight tray clip tray strip enzo.id}
    :local {
      sheet (Entity "feature" "the curve sheet" #("sheet" "paper")
                    "A sheet with a broad pencil curve on it.")
      patch (Entity "feature" "the clear patch" #("patch")
                    "A clear patch of paving beside the front path.")
      tray (Entity "feature" "Reem's tray" #("tray")
                   "A shallow tray with room for the sheet.")
      rail (Entity "feature" "the wooden rail" #("rail")
                   "The smooth wooden rail at Reem's front path.")
      board (Entity "feature" "the flat board" #("board")
                    "A flat board beside the path, under the porch edge.")
      weight (Entity "feature" "the small weight" #("weight")
                     "A small weight for holding down a corner.")
      clip (Entity "feature" "the paper clip" #("clip")
                   "A clip large enough to grip paper and the rail.")
      strip (Entity "feature" "the wooden strip" #("strip")
                    "Enzo's narrow strip of wood, ready to compare with the curve.")}
    :fixtures [sheet patch tray rail board weight clip strip]
    :open-holders {patch "on" tray "in" rail "on" board "on"}
    :aliases {reem.id #("reem") enzo.id #("enzo")}
    :answers {"where is the sheet" sheet-place
              "where is the board" board-place
              "what happened at the rail" rail-story
              "what did reem offer" porch-plan
              "what has been chosen" choice-state
              "what does enzo want" enzo-purpose}
    :village v))

(setv common
  #("ask enzo about the sheet"
    "suggest the rail to reem"
    "where is the sheet"
    "try the bare rail with enzo"
    "where is the sheet"
    "where is the sheet"
    "watch the paper with enzo"
    "where is the sheet"
    "where is the sheet"
    "lift sheet into the tray"
    "where is the sheet"
    "ask reem for a sheltered place"
    "compare the places with enzo"))

(setv walkthroughs
  {"flat-end"
   (+ common
      #("choose the board with enzo"
        "where is the sheet"
        "spread sheet on the board"
        "where is the sheet"
        "where is the sheet"
        "set weight on the corner"
        "where is the sheet"
        "follow the flat curve with enzo"
        "finish at the board with reem"))
   "rail-end"
   (+ common
      #("choose the clip with enzo"
        "where is the sheet"
        "hang sheet over the rail"
        "where is the sheet"
        "where is the sheet"
        "fasten clip over the paper"
        "where is the sheet"
        "follow the hanging curve with enzo"
        "finish at the rail with reem"))})

(setv optional-walkthroughs
  {"flat-end"
   (+ common
      #("ask enzo about cutting"
        "ask reem about the rail"
        "ask enzo about the slip"
        "ask reem about the doorway"
        "choose the board with enzo"
        "where is the sheet"
        "spread sheet on the board"
        "where is the sheet"
        "where is the sheet"
        "set weight on the corner"
        "where is the sheet"
        "follow the flat curve with enzo"
        "finish at the board with reem"))
   "rail-end"
   (+ common
      #("ask enzo about cutting"
        "ask reem about the rail"
        "ask enzo about the slip"
        "ask reem about the doorway"
        "choose the clip with enzo"
        "where is the sheet"
        "hang sheet over the rail"
        "where is the sheet"
        "where is the sheet"
        "fasten clip over the paper"
        "where is the sheet"
        "follow the hanging curve with enzo"
        "finish at the rail with reem"))})
