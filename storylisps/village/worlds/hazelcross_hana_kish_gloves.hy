"A sudden shower catches Hana and Aki beside a canvas shelter."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      gloves (v.fact "hana-kish-gloves")
      hana (v.fact "hana-kish")
      aki (v.fact "aki-kish")
      home (v.fact "hazelcross-25-long-paddock")
      street (v.fact "long-paddock"))

(assert (= (gloves.attribute "base") "wool"))
(assert (= (gloves.one "owner") hana.id))
(assert (and (gloves.allowed? "shift" hana.id)
             (gloves.allowed? "lend" hana.id)))
(assert (and (= (get hana.fields "pronouns") "she")
             (= (get aki.fields "pronouns") "they")
             (in aki.id (hana.targets "sibling"))))
(assert (and (= (get home.fields "access") "family")
             (= (street.attribute "access") "open")
             (= (gloves.one "kept-at") home.id)))

(setv entry-room street.id
      anchor-facts #("hana-kish-gloves" "hana-kish" "aki-kish"
                     "hazelcross-25-long-paddock" "long-paddock")
      frame "kish-shower-canvas"
      board "kish-shower-board"
      sheet "kish-shower-drawing"
      patch "kish-shower-wet-patch"
      curb "kish-shower-curb"
      tray "kish-shower-tray"
      tube "kish-shower-tube"
      hook "kish-shower-hook")

(defn drawing-place [w]
  (+ (at-item w sheet)
     (if (in "slip" w.story)
       " Earlier, one corner touched the wet paving."
       " The corner has not touched the wet paving.")))

(defn glove-place [w] (at-item w gloves.id))
(defn board-place [w] (at-item w board))

(defn promise-state [w]
  (cond
    (in "lend-gloves" w.story)
      "Aki asked, and Hana lent them her gloves for this job."
    (in "remember" w.story)
      "Aki promised to ask before using Hana's gloves. Hana has not lent them for this job yet."
    True
      "Aki has not yet spoken about a promise about Hana's gloves."))

(defn shelter-state [w]
  (if (or (in "clear-flat" w.story) (in "clear-roll" w.story))
    "Hana and Aki are under the canvas. The board is at the curb."
    "Hana and Aki are still beside the canvas. The board is in the way."))

(defn plan-state [w]
  (cond
    (in "choose-flat" w.story) "Hana chose the flat tray for the drawing."
    (in "choose-roll" w.story) "Hana chose the tube for the drawing."
    (in "compare" w.story) "The tray and the tube are both possible; Hana has not chosen."
    True "Nobody has settled on a place for the drawing."))

(setv story-type
  (connected-story
    "Hana's Gloves and the Wet Corner"
    street.id
    "A gust lifts the edge of a drawing on a board in Long Paddock. Aki catches the board with both hands, while Hana holds her cream gloves and tries to keep a small canvas shelter from tipping. Rain taps the paving. The board blocks the shelter's opening, and there is only room for Hana and Aki if it moves. Aki's drawing is too fine to leave in the rain."
    "Help Hana and Aki protect the drawing and make room under the canvas."
    {"flat-end" #("drawing-in-tray"
                  "The drawing rests flat in the tray, and Hana and Aki have room under the canvas.")
     "roll-end" #("drawing-in-tube"
                  "The drawing rests in the tube, and Hana and Aki have room under the canvas.")}

    #(
      (Beat "brace" "brace-canvas" aki.id
        "You brace the canvas frame while Aki keeps both hands on the board. The cloth snaps once above you, then settles into a softer patter. ‘Thanks,’ Aki says. ‘I thought the drawing would fly right over the curb.’ Hana shifts her feet beside the opening. She wants both of them out of the rain, but the board is still across their way."
        "The visitor steadied the canvas while Aki held the board."
        :pattern "brace the canvas with ?thing")

      (Beat "slip" "tilt-board" aki.id
        "Aki tips the board, thinking its high edge will catch the drawing. Instead the sheet slides down the smooth wood and lands with one corner on the wet paving. ‘Oh. I made it worse,’ they say. Hana stops the board before it can follow. The drawing is still close enough to reach, but the corner is beginning to darken."
        "Aki tipped the board and the drawing slid onto the wet patch."
        :after #("brace")
        :reveal #(#(sheet patch))
        :pattern "tilt the board with ?thing")

      (Beat "rescue" "lift-drawing" sheet
        "You lift the drawing by its dry edges and lay it back on the board. Aki catches a breath. The wet corner has a small dark mark; the rest of the fine lines are still clear. ‘That's the old tree,’ they say, pointing without touching. ‘I spent all morning on its branches.’ Hana holds the board level while you let go."
        "The visitor lifted the drawing from the wet paving onto the board."
        :after #("slip")
        :reveal #(#(sheet board))
        :pattern "lift ?thing onto the board")

      (Beat "remember" "recall-promise" hana.id
        "Aki reaches toward Hana's gloves, then stops. ‘I promised I'd ask first, even if we were in a hurry.’ Hana nods. She brought the wool gloves from their hook at home because the air was cold. ‘You remembered before touching them,’ she says. ‘Ask me if you want them. They won't help the drawing unless we have a plan.’"
        "Aki remembered promising to ask before using Hana's gloves."
        :after #("slip")
        :pattern "recall the promise with ?thing")

      (Beat "compare" "compare-shelter" aki.id
        "Aki points to a shallow tray under the canvas, then to a wide cardboard tube beside it. ‘Flat in the tray, or rolled in the tube?’ The tray would show the drawing while it dries; the tube would keep its marked corner away from the cloth. Hana studies the narrow opening. Either way, the board must move before both of them can get in."
        "Aki compared the tray and the tube; the board still blocks the opening."
        :after #("rescue" "remember")
        :pattern "compare the shelter plans with ?thing")

      (Beat "choose-flat" "choose-flat" hana.id
        "Hana points to the tray. ‘Let's keep it flat. I want Aki to be able to see that corner without opening anything.’ Aki likes being able to see the tree too. Hana decides to keep her gloves out of the way on the little hook. She has only chosen the plan; the gloves and the drawing are still where they were."
        "Hana chose the flat tray without moving the drawing or gloves."
        :after #("compare")
        :group "drawing-choice"
        :pattern "choose the flat tray with ?thing")

      (Beat "hang-gloves" "hang-gloves" hana.id
        "Hana reaches under the canvas and hangs her gloves on the little hook. The cream wool shows against the dark cloth, with the gray trim folded over the top. ‘There. My hands are free, and they can stay dry,’ she says. Aki watches the board while she steps back. The drawing remains on the board, not yet in the tray."
        "Hana moved her gloves to the hook under the canvas."
        :after #("choose-flat")
        :reveal #(#(gloves.id hook))
        :pattern "hang the gloves with ?thing")

      (Beat "tray-drawing" "slide-drawing" sheet
        "You lift the drawing at its dry edges and slide it into the shallow tray. Aki steadies the tray, keeping the marked corner clear of its raised edge. The tree lies open to view beneath the canvas. ‘I can see every branch,’ they say, with a small smile. Hana holds the board still until your hands are clear of it."
        "The visitor moved the drawing from the board into the tray."
        :after #("hang-gloves")
        :reveal #(#(sheet tray))
        :pattern "slide ?thing into the tray")

      (Beat "clear-flat" "clear-flat" aki.id
        "You and Aki lift the empty board together and carry it to the curb. Hana steps under the canvas, and Aki joins her without having to turn sideways. Rain makes little circles on the paving beyond their boots. The drawing stays visible in its tray, and Hana's gloves hang above it. Aki lets out a long breath and gives you the clear side of the path."
        "The board moved to the curb; Hana and Aki entered the canvas shelter."
        :after #("tray-drawing")
        :reveal #(#(board curb) #(hana.id frame) #(aki.id frame))
        :pattern "clear the opening with ?thing")

      (Beat "flat-end" "finish-flat" aki.id
        "Aki leans close enough to see the wet mark without touching the paper. ‘The tree still has all its branches,’ they say. Hana looks too, then listens to the rain on the canvas. ‘We'll give that corner time,’ she says. Aki makes room for her beside the tray. The drawing stays flat and open while the two of them wait."
        "Hana and Aki settled beside the drawing in the tray."
        :after #("clear-flat")
        :pattern "finish beside the tray with ?thing")

      (Beat "choose-roll" "choose-roll" hana.id
        "Hana points to the tube. ‘Let's keep the wet corner away from the canvas. A loose roll will fit.’ Aki asks whether they may use her gloves to handle the drawing. ‘Yes,’ Hana says, ‘for this job.’ She still holds the gloves; Aki has not put them on, and the drawing is still on the board. The tube waits under the canvas."
        "Hana chose the tube and agreed to lend the gloves, without moving either object."
        :after #("compare")
        :group "drawing-choice"
        :pattern "choose the wide tube with ?thing")

      (Beat "lend-gloves" "lend-gloves" hana.id
        "Hana passes her gloves to Aki, who draws them on. The cream wool covers their hands, and the gray trim sits a little loose at their wrists. ‘I'll give them back,’ Aki says. ‘I know,’ Hana replies. She holds the board level while Aki tests a gentle grip on its bare edge. The drawing has not yet gone into the tube."
        "Hana lent her gloves to Aki, who put them on."
        :after #("choose-roll")
        :reveal #(#(gloves.id aki.id))
        :pattern "lend the gloves with ?thing")

      (Beat "tube-drawing" "roll-drawing" sheet
        "You and Aki roll the drawing loosely, starting at the dry edge. Aki's gloved hands guide the paper while you hold the tube still. Together you slide the roll inside, with the marked corner clear of the end. ‘It isn't a tight little stick,’ Aki says, feeling better. Hana keeps the board level until the drawing is safely in the tube."
        "The visitor and Aki moved the drawing from the board into the tube."
        :after #("lend-gloves")
        :reveal #(#(sheet tube))
        :pattern "roll ?thing into the tube")

      (Beat "clear-roll" "clear-roll" aki.id
        "You and Aki lift the empty board and carry it to the curb. Hana steps under the canvas, and Aki joins her, still wearing the borrowed gloves. The tube rests out of the rain; its open end lets them see the edge of the rolled paper. Aki bends their fingers and smiles. There is room for both of them without a board across their feet."
        "The board moved to the curb; Hana and Aki entered the canvas shelter."
        :after #("tube-drawing")
        :reveal #(#(board curb) #(hana.id frame) #(aki.id frame))
        :pattern "move the board aside with ?thing")

      (Beat "roll-end" "finish-roll" hana.id
        "Hana looks at the open end of the tube. ‘We can let the rain pass before we unroll it,’ she says. Aki nods and holds up the borrowed gloves. ‘And then these go back to you.’ Hana smiles at the wet street beyond the canvas. The drawing remains loosely rolled, with its marked corner inside the shelter and clear of the tube's end."
        "Hana and Aki settled beside the drawing in the tube."
        :after #("clear-roll")
        :pattern "finish beside the tube with ?thing")

      (Beat "canvas-detail" "study-canvas" frame
        "The canvas is stretched over a small frame. Rain gathers along one edge and falls in a line beyond the opening. There is enough covered space for Hana and Aki to stand together, but the board reaches across the way in. Hana points to the curb as a place where the board could rest without sending it back into the opening."
        "The visitor noticed the space under the canvas and the curb beside it."
        :pattern "study ?thing for space")

      (Beat "tree-detail" "hear-tree" aki.id
        "‘It started as one branch,’ Aki says. ‘Then I saw another behind it, and another. I kept drawing until I couldn't see the first one for all the others.’ They laugh softly. ‘I was going to show Hana the whole tree at once.’ Hana says she likes the little gaps between the lines, where the light can still get through."
        "Aki described drawing the tree."
        :after #("rescue")
        :pattern "hear the tree story from ?thing")

      (Beat "promise-detail" "hear-promise" hana.id
        "Hana remembers the day Aki first asked about her gloves. ‘I said I might lend them, but I wanted to know where they were going. Aki said they'd ask each time.’ She rubs a drop of rain from her sleeve. ‘It wasn't a promise that I'd always say yes. It was a way to make sure we could talk before either of us reached for them.’"
        "Hana explained the promise Aki made about asking."
        :after #("remember")
        :pattern "hear the promise from ?thing")

      (Beat "mistake-detail" "hear-mistake" aki.id
        "Aki looks at the rain beyond the canvas. ‘I thought the raised edge would stop the paper. I forgot which way the board would slope when I lifted it.’ They draw a little angle in the air with a finger. ‘The corner went down first.’ Hana says she saw it happen too. Aki gives a short, sorry laugh at their own quick idea."
        "Aki explained why tilting the board sent the drawing down."
        :after #("slip")
        :pattern "hear what went wrong from ?thing")

      (Beat "tray-detail" "test-tray" tray
        "You press a fingertip against the tray's raised edge. It is low enough to see over and firm enough to keep a sheet from slipping off that side. Aki watches your finger and makes a little frame with their hands. ‘Like a picture, only without the glass,’ they say. Hana notices that the tray itself is sheltered by the canvas."
        "The visitor tested the raised edge of the sheltered tray."
        :after #("compare")
        :pattern "test the edge of ?thing")

      (Beat "tube-detail" "study-tube" tube
        "The cardboard tube is wide, with both ends open. Hana holds a hand beside one end to show Aki how much space a loose roll would have. ‘Not folded, and not squeezed,’ she says. Aki peers through from the other side and sees a small circle of gray sky. ‘The tree could travel in there,’ they say, ‘though nobody could see it all at once.’"
        "Hana and Aki considered the space inside the tube."
        :after #("compare")
        :pattern "study the width of ?thing")
    )

    :rooms [street.id]
    :cast {hana.id street.id aki.id street.id}
    :props {gloves.id hana.id
            frame street.id
            board street.id
            sheet board
            patch street.id
            curb street.id
            tray frame
            tube frame
            hook frame}
    :local {
      frame (Entity "feature" "the canvas shelter" #("canvas" "shelter" "frame")
                    "A small canvas shelter stands beside the public path.")
      board (Entity "feature" "the board" #("board")
                    "A smooth board is large enough to support Aki's drawing.")
      sheet (Entity "feature" "the drawing" #("drawing" "sheet")
                    "Fine lines show the branches of a tree on a sheet that is easy to tear.")
      patch (Entity "feature" "the wet patch" #("wet patch" "patch")
                    "Rain has gathered on this patch of paving.")
      curb (Entity "feature" "the curb" #("curb")
                   "A clear place beside the curb has room for the board.")
      tray (Entity "feature" "the shallow tray" #("tray" "shallow tray")
                   "A shallow tray has a low raised edge.")
      tube (Entity "feature" "the wide tube" #("tube" "wide tube")
                   "A wide cardboard tube is open at both ends.")
      hook (Entity "feature" "the little hook" #("hook" "little hook")
                   "A little hook is fixed beneath the canvas.")}
    :fixtures [gloves.id frame board sheet patch curb tray tube hook]
    :open-holders {frame "in" board "on" patch "on" curb "on"
                   tray "in" tube "in" hook "on"}
    :aliases {hana.id #("hana") aki.id #("aki") gloves.id #("gloves")}
    :answers {
      "where is the drawing" drawing-place
      "where are hanas gloves" glove-place
      "where is the board" board-place
      "what did aki promise" promise-state
      "who is under the canvas" shelter-state
      "what is the plan" plan-state}
    :village v))

(setv snapshot #("where is the drawing"
                 "where are hanas gloves"
                 "where is the board"
                 "who is under the canvas")
      common (+ #("brace the canvas with aki")
                snapshot
                #("tilt the board with aki")
                snapshot
                #("lift drawing onto the board")
                snapshot
                #("recall the promise with hana"
                  "compare the shelter plans with aki"))
      flat-route (+ #("choose the flat tray with hana")
                    snapshot
                    #("hang the gloves with hana")
                    snapshot
                    #("slide drawing into the tray")
                    snapshot
                    #("clear the opening with aki")
                    snapshot
                    #("finish beside the tray with aki"))
      roll-route (+ #("choose the wide tube with hana")
                    snapshot
                    #("lend the gloves with hana")
                    snapshot
                    #("roll drawing into the tube")
                    snapshot
                    #("move the board aside with aki")
                    snapshot
                    #("finish beside the tube with hana"))
      optional-talk #("study canvas for space"
                      "hear the tree story from aki"
                      "hear the promise from hana"
                      "hear what went wrong from aki"
                      "test the edge of tray"
                      "study the width of tube"
                      "what did aki promise"
                      "what is the plan"))

(setv walkthroughs
  {"flat-end" (+ common flat-route)
   "roll-end" (+ common roll-route)})

(setv optional-walkthroughs
  {"flat-end" (+ common optional-talk flat-route)
   "roll-end" (+ common optional-talk roll-route)})
