"Patch and the Paper Bed."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      trowel (v.fact "shed-trowel")
      salim (v.fact "salim-dari")
      mina (v.fact "mina-dari")
      road (v.fact "alder-close")
      window (v.fact "tool-window")
      shed (v.fact "alderbank-garden-shed")
      patch "alderbank-patch"
      paving "patch-paper-paving"
      drawing "patch-paper-drawing"
      board "patch-paper-board"
      box "patch-paper-box"
      lid "patch-paper-lid"
      stone "patch-paper-stone"
      stand "patch-paper-stand"
      tray "patch-paper-tray"
      rack "patch-paper-rack")

(assert (and (= (trowel.one "owner") salim.id)
             (trowel.allowed? "take" salim.id)
             (trowel.allowed? "borrow" "mei-vale")))
(assert (= (trowel.attribute "base") "steel"))
(assert (and (= (get salim.fields "pronouns") "he")
             (= (get mina.fields "pronouns") "she")))
(assert (and (= (road.attribute "access") "open")
             (= (get window.fields "access") "public")))
(assert (and (= (window.one "street") road.id)
             (= (get shed.fields "access") "staff")))

(setv entry-room road.id
      anchor-facts #("shed-trowel" "salim-dari" "mina-dari"
                     "alder-close" "tool-window" "alderbank-garden-shed"
                     "alderbank-patch"))

(defn drawing-place [w]
  (cond
    (= (.get w.positions drawing) box)
      (if (= (.get w.positions lid) box)
        "Mina's drawing is in the box, under the lid. You can't see it now."
        "Mina's drawing is in the open box.")
    True (at-item w drawing)))

(defn patch-place [w]
  (at-item w patch))

(defn trowel-place [w]
  (if (= (.get w.positions trowel.id) rack)
    "Salim's trowel is in the covered rack at the tool window."
    (at-item w trowel.id)))

(defn promise-state [w]
  (cond
    (in "remember" w.story)
      "Salim remembers promising Mina that she would say when her drawing could be moved. She has agreed that you may help once Patch is off it."
    True
      "Salim has not yet told you what he promised Mina about her drawing."))

(defn choice-state [w]
  (cond
    (in "board-choice" w.story)
      (if (in "board-move" w.story)
        "Mina chose the board, and you moved the drawing there."
        "Mina chose the board. The drawing has not been moved there yet.")
    (in "box-choice" w.story)
      (if (in "box-move" w.story)
        "Mina chose the box, and you moved the drawing into it."
        "Mina chose the box. The drawing has not been moved there yet.")
    True "Mina has not chosen where to move the drawing."))

(defn try-state [w]
  (cond
    (in "board-test" w.story)
      "Salim made a small hollow in the soil while Mina could see her drawing on the board."
    (in "box-test" w.story)
      "Salim made a small hollow in the soil with Mina's drawing covered in the box."
    True "Salim has not yet tried the trowel in the soil tray."))

(setv story-type
  (connected-story
    "Patch and the Paper Bed"
    road.id
    "A sheet of paper disappears under Patch. Mina had laid her drawing on the paving, certain that Patch would choose the empty box beside it. Instead, Patch settled right on the paper. ‘Oh,’ Mina says. Salim stops with a small tray of soil. The next try was to use his trowel while Mina watched her drawing. Now a corner of it sticks out from under their pet."
    "Help Mina and Salim prepare another try with the drawing and the trowel."
    {"board-end" #("drawing-on-board"
                   "The drawing stays visible on the board, held by the stone.")
     "box-end" #("drawing-in-box"
                 "The drawing stays inside the closed box while the little soil hollow remains in the tray.")}
    #(
      (Beat "notice" "hear-mina" mina.id
        "Mina points to the corner of the paper. ‘That's my little bed,’ she says. ‘I drew where the hollow should go. I thought Patch would like the box better than the paving.’ Salim bends to see the line she means. The paper gives a faint crackle under Patch, and Mina holds her breath. She wants the drawing back without pulling it out."
        "Mina explained her mistake and wants her drawing back."
        :pattern "ask ?thing about the drawing")

      (Beat "remember" "recall-promise" salim.id
        "Salim starts to reach for the paper, then stops. ‘I promised Mina I'd ask before moving her drawings,’ he says. Mina nods. ‘You did. I want it moved, but not with Patch on it.’ She asks you to help after Patch has stepped away. Salim lets his hand fall to his side. ‘That's fair. I'll call Patch first.’"
        "Salim remembered his promise; Mina agreed to help after Patch moves."
        :after #("notice")
        :pattern "remind ?thing about the promise")

      (Beat "guide" "call-patch" salim.id
        "Salim crouches beside the paving and calls, ‘Patch, over here.’ He waits, then taps the clear paving with his fingers. Patch gets up and comes across to him, leaving the sheet behind. A long crease runs through Mina's little bed, but the lines are still there. Mina looks closely without touching the paper. ‘It isn't torn,’ she says."
        "Salim called Patch off the drawing."
        :after #("remember")
        :reveal #(#(patch paving))
        :pattern "invite ?thing to call patch")

      (Beat "crease" "trace-crease" drawing
        "You follow the crease with one finger, keeping the sheet on the paving. One pencil line bends at the fold and then continues to the edge of the little bed. Mina crouches beside you. ‘That line is the side, not another hollow,’ she says. Salim looks from the drawing to the soil tray. He had nearly read the bend as a second mark."
        "The crease bent a line without adding another hollow."
        :after #("guide")
        :pattern "trace the crease on ?thing")

      (Beat "ask-tool" "request-trowel" salim.id
        "Salim listens to Mina describe the single hollow. ‘My small trowel will do for that,’ he says. ‘It's at the tool window. I'll bring it out.’ He owns the tool, and he means to handle it himself for this try. Mina holds a finger above her pencil mark. ‘Just one,’ she says. Salim smiles. ‘I'll count before I dig.’"
        "Salim agreed to bring and use his own trowel."
        :after #("crease")
        :pattern "ask ?thing to bring the trowel")

      (Beat "fetch" "bring-trowel" salim.id
        "Salim goes to the garden tool window and comes back with his trowel. Its dull steel scoop catches a little soft light; the wooden grip fits in his hand. He sets it on the small stand beside the soil tray. ‘There. It was ready on the rack.’ Mina compares its round end with the mark in her drawing, without moving the paper."
        "Salim brought his trowel from the rack to the stand."
        :after #("ask-tool")
        :reveal #(#(trowel.id stand))
        :pattern "welcome ?thing back with the trowel")

      (Beat "compare" "compare-places" mina.id
        "Mina looks at the board and then at the box. ‘On the board I can see my drawing while Dad tries. The stone could hold its corner.’ She touches the box lid. ‘In here it would be covered, but I couldn't see the line.’ Salim says either will leave him room at the tray. Mina asks which place you think she should choose."
        "Mina compared a visible drawing on the board with a covered drawing in the box."
        :after #("fetch")
        :pattern "compare the places with ?thing")

      (Beat "board-choice" "choose-board" mina.id
        "‘The board,’ you suggest. Mina looks at the stone and nods. ‘I want to see the line while he tries.’ She gives you the sheet to move, but it is still lying on the paving. Salim waits by the soil tray, his hands away from the trowel. Patch remains beside him. The board has a clear, flat place for the paper."
        "Mina chose the board; the drawing is still on the paving."
        :after #("compare")
        :group "paper-choice"
        :pattern "choose the board with ?thing")

      (Beat "board-move" "move-to-board" mina.id
        "With Mina's agreement, you lift the drawing by two corners and lay it on the board. The bent pencil line lies open again, although the crease remains. Mina leans over and points without putting her hand on the sheet. ‘There. The hollow goes just inside that side.’ Salim can see the mark from his place by the tray."
        "You moved Mina's drawing from the paving to the board."
        :after #("board-choice")
        :reveal #(#(drawing board))
        :pattern "lift the drawing with ?thing")

      (Beat "board-weight" "weight-drawing" mina.id
        "Mina chooses the clear corner, and you set the small stone there. It holds the paper against the board without hiding the pencil hollow. Mina gives the other corner a little tap; the sheet stays where it is. ‘Now I can point to it,’ she says. Salim moves the soil tray nearer the board, leaving the trowel on its stand."
        "You placed the stone on the board beside the visible mark."
        :after #("board-move")
        :reveal #(#(stone board))
        :pattern "steady the paper with ?thing")

      (Beat "board-test" "try-visible-line" salim.id
        "Salim picks up his trowel. Mina points to the line on the board, and he presses the round scoop into the soil once. The damp earth makes a soft scrape against steel. He lifts a small amount aside, leaving one hollow. Mina checks the visible drawing and grins. ‘That side, yes.’ Salim holds the trowel above the tray rather than making another mark."
        "Salim made one hollow while Mina watched the visible drawing."
        :after #("board-weight")
        :reveal #(#(trowel.id salim.id))
        :pattern "try the visible line with ?thing")

      (Beat "board-end" "finish-board" mina.id
        "Mina points from the hollow to her drawing once more. ‘I can see both at the same time,’ she says. Salim sets his trowel back on the stand and brushes a little soil from his fingers. Patch watches the movement from the paving. The drawing stays open on the board, its creased corner held down by the stone."
        "The drawing remains visible on the board after the try."
        :after #("board-test")
        :reveal #(#(trowel.id stand))
        :pattern "finish the board try with ?thing")

      (Beat "box-choice" "choose-box" mina.id
        "‘The box,’ you suggest. Mina considers the lid and nods. ‘I can remember the line for one little try. I don't want another crease.’ She agrees that you may move her drawing, but it is still on the paving. Salim stays beside the soil tray. Patch looks toward the box without going over to it."
        "Mina chose the box; the drawing is still on the paving."
        :after #("compare")
        :group "paper-choice"
        :pattern "choose the box with ?thing")

      (Beat "box-move" "move-to-box" mina.id
        "With Mina's agreement, you lift the sheet from the paving and ease it into the box. It fits with a little room at each end. The pencil bed is still visible inside, crease and all. Mina checks the position of the hollow once, then steps back. ‘I know which side,’ she says. Salim waits for her to cover the drawing."
        "You moved Mina's drawing from the paving into the open box."
        :after #("box-choice")
        :reveal #(#(drawing box))
        :pattern "slide the drawing inside with ?thing")

      (Beat "box-cover" "cover-drawing" mina.id
        "Mina holds one side of the box while you settle the lid over it. The pencil lines disappear. She presses the lid gently at both ends, then takes her hands away. ‘I'll tell you where I remember it,’ she says. Salim turns the soil tray so she can stand beside him. The trowel remains on the stand, ready for his hand."
        "You covered the box and hid the drawing beneath its lid."
        :after #("box-move")
        :reveal #(#(lid box))
        :pattern "cover the box with ?thing")

      (Beat "box-test" "try-remembered-line" salim.id
        "Mina points to a place in the soil. ‘Just inside this side,’ she says, without opening the box. Salim picks up his trowel and presses its round scoop down once. A small amount of earth lifts away, leaving one hollow. ‘I remember it there,’ Mina says. Salim holds the trowel above the tray and waits rather than making a second mark."
        "Salim made one hollow where Mina remembered the mark."
        :after #("box-cover")
        :reveal #(#(trowel.id salim.id))
        :pattern "try the remembered line with ?thing")

      (Beat "box-end" "finish-box" mina.id
        "Mina touches the closed lid. ‘I'll look at my drawing again when I'm ready,’ she says. Salim returns his trowel to the stand, and the small hollow stays in the soil tray. Patch turns toward Mina's voice. She smiles and leaves the box closed for now; the paper is inside, out of sight, with its earlier crease still there."
        "The drawing remains covered in the box after the try."
        :after #("box-test")
        :reveal #(#(trowel.id stand))
        :pattern "finish the box try with ?thing")

      (Beat "ask-crease" "discuss-crease" mina.id
        "Mina holds her hands in the air, showing how the pencil line bent at the crease. ‘For a moment I thought Dad might make two holes,’ she says. ‘I only drew one.’ She laughs a little at her own surprise. The crease is part of the paper now, not part of the bed she drew."
        "Mina explained how the crease could be mistaken for another mark."
        :after #("crease")
        :pattern "ask ?thing about the bent line")

      (Beat "ask-owner" "discuss-owner" salim.id
        "‘It's my trowel,’ Salim says. He shows you the size with his hands, a small scoop and a short wooden grip. ‘Mei can borrow it when we agree. Today I'm the one using it.’ He remembers the tool at the window, clean and ready on its rack, before he brought it out to the stand."
        "Salim explained whose trowel it is and recalled bringing it out."
        :after #("fetch")
        :pattern "ask ?thing who owns the trowel")

      (Beat "ask-patch" "discuss-patch" mina.id
        "‘I was so sure about the box,’ Mina says. ‘It was right there, and I thought Patch would go straight to it.’ She spreads her hands. ‘But Patch chose my drawing. I saw the corner stick out and knew I'd have to find another place for it.’ Her quiet laugh ends in a smile at Salim."
        "Mina remembered Patch choosing the drawing instead of the box."
        :after #("guide")
        :pattern "ask ?thing what patch chose")

      (Beat "ask-soil" "discuss-soil" salim.id
        "Salim points to the little tray. ‘One hollow is enough to show us the shape,’ he says. ‘I can lift a little soil out with the round end. Mina can tell me which side she means.’ He rubs his thumb and finger together. A few grains fall away. ‘It doesn't have to be a big bed for us to try.’"
        "Salim described the small soil try."
        :after #("fetch")
        :pattern "ask ?thing about the soil")
      )
    :rooms [road.id window.id shed.id]
    :closed [shed.id]
    :cast {salim.id road.id mina.id road.id patch drawing}
    :props {trowel.id rack
            paving road.id
            drawing paving
            board road.id
            box road.id
            lid paving
            stone paving
            stand road.id
            tray road.id
            rack window.id}
    :local {
      paving (Entity "feature" "the clear paving" #("paving")
                     "A clear patch of paving beside the path.")
      drawing (Entity "feature" "Mina's drawing" #("drawing" "paper")
                      "Mina's paper drawing shows a little bed and one pencil hollow.")
      board (Entity "feature" "the flat board" #("board")
                    "A flat board with room for Mina's sheet.")
      box (Entity "feature" "the paper box" #("box")
                  "A box large enough to hold Mina's drawing flat.")
      lid (Entity "feature" "the box lid" #("lid")
                  "A light lid that fits the paper box.")
      stone (Entity "feature" "the small stone" #("stone")
                    "A smooth little stone, heavy enough to hold a corner of paper.")
      stand (Entity "feature" "the small stand" #("stand")
                    "A low wooden stand beside the soil tray.")
      tray (Entity "feature" "the soil tray" #("tray")
                   "A shallow tray with a little soil in it.")
      rack (Entity "feature" "the covered rack" #("rack")
                   "The covered rack at the tool window is for the keeper to reach.")}
    :fixtures [trowel.id paving drawing board box lid stone stand tray rack]
    :open-holders {paving "on" drawing "on" board "on" box "in" stand "on"}
    :holder-covers {box lid}
    :aliases {salim.id #("salim")
              mina.id #("mina")
              patch #("patch")
              trowel.id #("trowel")
              window.id #("tool window")
              road.id #("alder close")}
    :answers {"where is the drawing" drawing-place
              "where is patch" patch-place
              "where is the trowel" trowel-place
              "what did salim promise" promise-state
              "what did mina choose" choice-state
              "what happened in the soil" try-state}
    :village v))

(setv common
  #("ask mina about the drawing"
    "remind salim about the promise"
    "invite salim to call patch"
    "trace the crease on drawing"
    "ask salim to bring the trowel"
    "welcome salim back with the trowel"
    "compare the places with mina"))

(setv board-route
  #("choose the board with mina"
    "lift the drawing with mina"
    "steady the paper with mina"
    "try the visible line with salim"
    "finish the board try with mina"))

(setv box-route
  #("choose the box with mina"
    "slide the drawing inside with mina"
    "cover the box with mina"
    "try the remembered line with salim"
    "finish the box try with mina"))

(setv extra-talk
  #("ask mina about the bent line"
    "ask salim who owns the trowel"
    "ask mina what patch chose"
    "ask salim about the soil"))

(setv walkthroughs
  {"board-end" (+ common board-route)
   "box-end" (+ common box-route)})

(setv optional-walkthroughs
  {"board-end" (+ common extra-talk board-route)
   "box-end" (+ common extra-talk box-route)})
