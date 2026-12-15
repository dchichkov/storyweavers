"A brush, a dirty card, and two turns on Haw Lane."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      brush (v.fact "well-steps-joinery-saw-bench-bench-brush")
      shop (v.fact "well-steps-joinery")
      bench (v.fact "well-steps-joinery-saw-bench")
      street (v.fact "haw-lane")
      dev (v.fact "dev-patel")
      jemal (v.fact "jemal-kade")
      board "haw-brush-board"
      card "haw-brush-card"
      tray "haw-brush-tray"
      dust "haw-brush-fine-dust"
      shavings "haw-brush-shavings"
      strip "haw-brush-marked-strip")

(assert (= (brush.one "owner") shop.id))
(assert (and (= (brush.attribute "base") "wood")
             (brush.allowed? "lend" dev.id)
             (brush.allowed? "shift" dev.id)))
(assert (= (brush.one "kept-at") bench.id))
(assert (and (= (get shop.fields "access") "staff")
             (= (get bench.fields "access") "staff")))
(assert (and (= (street.attribute "access") "open")
             (= (get dev.fields "pronouns") "he")
             (= (get jemal.fields "pronouns") "he")))

(setv entry-room street.id
      anchor-facts #("well-steps-joinery-saw-bench-bench-brush"
                     "well-steps-joinery"
                     "well-steps-joinery-saw-bench"
                     "haw-lane"
                     "dev-patel"
                     "jemal-kade"))

(defn brush-place [w] (at-item w brush.id))
(defn dust-place [w] (at-item w dust))
(defn shavings-place [w] (at-item w shavings))
(defn strip-place [w] (at-item w strip))

(defn promise-state [w]
  (cond
    (in "contrast-card" w.story)
      "Jemal had the brush first for his board. Dev has now had his turn for the card."
    (in "clean-board" w.story)
      "Dev had the brush first for his card. Jemal has now had his turn for the board."
    (in "contrast-board" w.story)
      "Jemal has had the brush for his board. Dev's turn for the card is still to come."
    (in "clean-card" w.story)
      "Dev has had the brush for his card. Jemal's turn for the board is still to come."
    (in "promise" w.story)
      "You promised Dev and Jemal that each would get a turn with the brush."
    True
      "You have not yet promised either man a turn with the brush."))

(defn card-state [w]
  (cond
    (in "contrast-card" w.story)
      "The card has been brushed after Jemal's shavings went across it. The marked strip keeps a trace of the shallow line."
    (in "contrast-board" w.story)
      "Fine dust and Jemal's shavings are on the card. Dev's shallow line has not yet been brushed clear."
    (in "clean-card" w.story)
      "The fine dust has been brushed off the card. Dev can see the pencil line."
    (in "scatter" w.story)
      "Fine dust from Jemal's board is on the card, over Dev's pencil line."
    True
      "Dev's card is clear. Fine dust is still on Jemal's board."))

(defn jemal-memory [w]
  (if (in "scatter" w.story)
    "Jemal saw fine dust leave his board and settle on Dev's card when he shook the board. That was earlier; ask where the dust is to find it now."
    "Jemal has not yet given his board a shake."))

(setv story-type
  (connected-story
    "Dev and Jemal's Dusty Line"
    street.id
    "A board knocks against a tray on Haw Lane. Fine dust jumps, and Dev catches a card just before it falls. Jemal has brought the board outside to look at a thin split; Dev needs the line on his card. Jemal lifts the board to shake off the dust. ‘Wait,’ Dev says, but Jemal has already begun."
    "Keep a promise to give Dev and Jemal each a turn with the same brush."
    {"clean-end" #("clear-line" "Dev has his clear card, and Jemal has seen the split in his board.")
     "contrast-end" #("marked-line" "The card is clear again, and the marked strip keeps the line the dust brought out.")}
    #(
      (Beat "hear-call" "hear-call" jemal.id
        "‘This is only a little dust,’ Jemal says. He holds the board at an angle, ready to shake it, while Dev reaches for his card. ‘That card has a line I need,’ Dev says. Jemal looks from the board to the card, but his hands are already moving. The tray gives a little metal sound beside them."
        "Jemal is about to shake his dusty board near Dev's card."
        :pattern "hear the call from ?thing")

      (Beat "scatter" "scatter" jemal.id
        "Jemal gives the board one quick shake. Fine dust lifts in the air and lands across Dev's card. Dev looks down at the pale patch. ‘I meant to clear the board, not cover your line,’ Jemal says. He sets the board down beside the tray. Some larger shavings remain on it; the fine dust is now on the card."
        "Jemal's shake moved fine dust from the board to the card."
        :after #("hear-call")
        :reveal #(#(dust card))
        :pattern "watch the shake with ?thing")

      (Beat "card-line" "card-line" dev.id
        "Dev holds the edge of the card steady on the pavement. ‘I made a pencil line here,’ he says, pointing beside the dust. ‘I need to see where it ends. If I rub with my hand, I might spread the dust across the rest of it.’ He wants the brush for the card before he uses the line."
        "Dev needs a clear view of the pencil line."
        :after #("scatter")
        :pattern "ask ?thing about the card")

      (Beat "board-split" "board-split" jemal.id
        "Jemal bends over his board. ‘There's a thin split by this edge. I want to see how far it goes before I work on the board again.’ He points to the shavings still lying across the wood. ‘A brush would do better than another shake. You may tell me that twice if I forget.’ His smile is a little less quick now."
        "Jemal needs to see the split under the shavings."
        :after #("scatter")
        :pattern "ask ?thing about the split")

      (Beat "promise" "promise-turns" dev.id
        "You promise that both Dev and Jemal will have a turn with the brush: one for the card and one for the board. Dev nods, then looks at Jemal. ‘I don't mind waiting for my turn if we know it is coming.’ Jemal taps the edge of the tray. ‘And I won't call the job finished just because I get mine first.’"
        "The visitor promised a brush turn to both Dev and Jemal."
        :after #("card-line" "board-split")
        :pattern "promise both turns to ?thing")

      (Beat "lend" "lend-brush" dev.id
        "Dev goes into the joinery and returns with the Saw Bench bench brush from its shelf. Its cream wood is light in his hand. ‘The joinery owns it, and I can lend it,’ he says. He places the brush in your hand. Jemal makes room by the tray. Neither the card nor the board has been brushed yet."
        "Dev lent the joinery brush to the visitor."
        :after #("promise")
        :reveal #(#(brush.id "pack"))
        :pattern "request the brush from ?thing")

      (Beat "compare" "compare-turns" jemal.id
        "Jemal points first at the card, then at his board. ‘We can clear Dev's line first and sweep my shavings into the tray afterward. Or we can sweep my board toward the card first.’ Dev looks doubtful. Jemal adds, ‘It will make the card less clean, but the shavings may show that shallow line as well as the pencil.’"
        "Jemal offered a clean first turn or a dusty first turn."
        :after #("lend")
        :pattern "weigh the turns with ?thing")

      (Beat "choose-clean" "choose-clean" dev.id
        "You choose to give Dev the first turn. He slides the tray close to the card without moving the card itself. ‘Let's see the pencil as it is,’ he says. Jemal keeps his board where it is and holds its edge still. The brush remains in your hand; choosing the order has not moved any dust."
        "Dev's card was chosen for the first turn."
        :after #("compare")
        :group "first-turn"
        :pattern "offer the first turn to ?thing")

      (Beat "clean-card" "sweep-card" dev.id
        "At Dev's nod, you sweep the fine dust from the card into the tray. The brush makes a soft sound on the card, and a dark pencil line appears. Dev leans close without touching it. ‘There. It ends at the little mark, not the edge.’ Jemal watches the dust settle in the tray and keeps his board steady."
        "The fine dust was swept from the card into the tray."
        :after #("choose-clean")
        :carry #(brush.id)
        :reveal #(#(dust tray))
        :pattern "sweep the card with ?thing")

      (Beat "read-pencil" "read-pencil" dev.id
        "Dev follows the pencil line with a finger held just above the card. At its end is a short mark he had almost missed. ‘That gives me the length I wanted,’ he says. He turns the card a little so Jemal can see. Jemal nods, then looks back at the shavings on his own board. He is ready for his turn."
        "Dev read the end of his pencil line."
        :after #("clean-card")
        :pattern "read the pencil line with ?thing")

      (Beat "clean-board" "sweep-board-clean" jemal.id
        "You turn the brush toward Jemal's board and sweep the larger shavings into the tray. The wood beneath them is pale, with a thin dark split running in from the edge. Jemal puts his finger beside it, not across it. ‘Shorter than I expected,’ he says. The card stays clear where Dev set it, away from the brush."
        "The board shavings were swept into the tray."
        :after #("read-pencil")
        :carry #(brush.id)
        :reveal #(#(shavings tray))
        :pattern "sweep the board clear with ?thing")

      (Beat "clean-return" "return-clean-brush" dev.id
        "Jemal has seen both ends of the split and asks for no more sweeping. You pass the brush back to Dev. He holds it by its firm wooden back and looks at the card once more. ‘I can see my line, and Jemal has seen his split. I'll return the brush to its shelf when I go inside.’"
        "The visitor returned the brush to Dev after both turns."
        :after #("clean-board")
        :carry #(brush.id)
        :reveal #(#(brush.id dev.id))
        :pattern "return the clear brush to ?thing")

      (Beat "clean-end" "finish-clean" jemal.id
        "Jemal lifts one edge of the board and studies the split in the light. ‘I'll work from this end,’ he says. Dev keeps the card flat and holds the brush in his other hand. A faint smell of wood rises from the tray. Jemal looks at you. ‘Two turns, just as you said. And I won't shake it again.’"
        "Dev and Jemal finished with the card and board clear."
        :after #("clean-return")
        :pattern "finish the clear turn with ?thing")

      (Beat "choose-contrast" "choose-contrast" jemal.id
        "You choose to give Jemal the first turn. Dev leaves his card near the edge of the board and waits. ‘It will be worse for a moment,’ he says, ‘but I want to see what the shavings show.’ Jemal points to the side of the board nearest the card. The brush is still in your hand; nothing has been swept yet."
        "Jemal's board was chosen for the first turn."
        :after #("compare")
        :group "first-turn"
        :pattern "offer the board turn to ?thing")

      (Beat "contrast-board" "sweep-board-dusty" jemal.id
        "You brush the shavings from Jemal's board onto the card. They join the fine dust, and for a moment Dev's pencil line is harder to see. Jemal can now see the split in his board. Dev bends over the card instead of brushing it at once. A narrow shallow line has caught the shavings along one edge."
        "The board shavings moved onto the card, bringing out a shallow line."
        :after #("choose-contrast")
        :carry #(brush.id)
        :reveal #(#(shavings card))
        :pattern "brush the board toward the card with ?thing")

      (Beat "make-strip" "make-line-strip" dev.id
        "‘Wait. That shallow line is not the pencil line,’ Dev says. He brings out a small strip and presses it along the edge where the shavings have gathered. When he lifts it, a dark trace shows on the strip. He lays it on the tray. ‘I wouldn't have seen that line so well on the clean card.’"
        "Dev made a marked strip from the line shown by the shavings."
        :after #("contrast-board")
        :reveal #(#(strip tray))
        :pattern "save the shallow line with ?thing")

      (Beat "read-strip" "read-line-strip" jemal.id
        "Jemal leans over the tray. The trace on the strip runs a little beyond the end Dev expected. ‘There's your extra bit,’ he says. Dev compares it with the card without lifting the strip from the tray. ‘I thought the card was only dirty,’ he admits. ‘Now I want the pencil line clear as well, so I can compare the two.’"
        "Dev and Jemal read the saved trace before clearing the card."
        :after #("make-strip")
        :pattern "read the marked strip with ?thing")

      (Beat "contrast-card" "sweep-card-after" dev.id
        "You sweep the fine dust and the larger shavings from Dev's card into the tray, taking care not to brush the marked strip. The pencil line shows again. Dev compares its end with the trace on the strip. You lay the brush on the tray beside the strip. Jemal has seen his split, and Dev has had his turn."
        "The card was cleared and the brush was laid on the tray."
        :after #("read-strip")
        :carry #(brush.id)
        :reveal #(#(dust tray) #(shavings tray) #(brush.id tray))
        :pattern "clear the dusty card with ?thing")

      (Beat "contrast-end" "finish-contrast" dev.id
        "Dev sets the card beside the tray and smiles at the strip. ‘A card with more dirt gave me something I didn't know to look for.’ Jemal peers at his board again. ‘And the split is short. I can work from this end.’ The brush and the marked strip remain on the tray while Dev and Jemal compare the lines."
        "The marked strip remains on the tray beside the brush."
        :after #("contrast-card")
        :pattern "finish the marked turn with ?thing")

      (Beat "earlier-shake" "recall-shake" jemal.id
        "‘I thought the dust would fall beside the board,’ Jemal says. ‘I didn't look at where Dev's card was.’ He holds his hands apart to show the angle at which he shook it. ‘I saw the fine dust leave the wood and land on the card. That's what I saw then; I can look at where it is now.’"
        "Jemal recalled the shake and what he saw at the time."
        :after #("scatter")
        :pattern "ask ?thing what he saw")

      (Beat "line-talk" "discuss-lines" dev.id
        "Dev shows you the corner of the card where he made his pencil mark. ‘A pencil line and a shallow line aren't quite the same thing,’ he says. ‘One is dark; the other can be hard to see unless light or dust catches its edge.’ He smiles. ‘I want to know where each one ends, not simply call them one line.’"
        "Dev explained the difference between the two lines."
        :after #("card-line")
        :pattern "discuss the lines with ?thing")
    )
    :rooms [street.id shop.id]
    :closed [shop.id]
    :cast {dev.id street.id jemal.id street.id}
    :props {brush.id shop.id
            board street.id
            card street.id
            tray street.id
            dust board
            shavings board
            strip None}
    :local {
      board (Entity "feature" "Jemal's board" #("board")
                    "A pale board with a thin split near one edge.")
      card (Entity "feature" "Dev's card" #("card")
                   "A card with a pencil line and a shallow line.")
      tray (Entity "feature" "the metal tray" #("tray")
                   "A shallow metal tray beside the board.")
      dust (Entity "feature" "the fine dust" #("fine dust" "dust")
                   "Fine pale dust from the board.")
      shavings (Entity "feature" "the larger shavings" #("shavings")
                       "Larger pale shavings from Jemal's board.")
      strip (Entity "feature" "the marked strip" #("marked strip" "strip")
                    "A small strip with a trace of a shallow line.")}
    :fixtures [board card tray dust shavings strip]
    :open-holders {board "on" card "on" tray "on"}
    :aliases {dev.id #("dev") jemal.id #("jemal") brush.id #("brush" "bench brush")}
    :answers {"where is the brush" brush-place
              "where is the fine dust" dust-place
              "where are the shavings" shavings-place
              "where is the marked strip" strip-place
              "what was promised" promise-state
              "what is on the card" card-state
              "what did jemal see" jemal-memory}
    :village v))

(setv common
  #("hear the call from jemal"
    "where is the fine dust"
    "watch the shake with jemal"
    "where is the fine dust"
    "ask dev about the card"
    "ask jemal about the split"
    "promise both turns to dev"
    "where is the brush"
    "request the brush from dev"
    "where is the brush"
    "weigh the turns with jemal"))

(setv clean-route
  #("offer the first turn to dev"
    "where is the fine dust"
    "sweep the card with dev"
    "where is the fine dust"
    "read the pencil line with dev"
    "where are the shavings"
    "sweep the board clear with jemal"
    "where are the shavings"
    "where is the brush"
    "return the clear brush to dev"
    "where is the brush"
    "finish the clear turn with jemal"))

(setv contrast-route
  #("offer the board turn to jemal"
    "where are the shavings"
    "brush the board toward the card with jemal"
    "where are the shavings"
    "where is the marked strip"
    "save the shallow line with dev"
    "where is the marked strip"
    "read the marked strip with jemal"
    "where is the fine dust"
    "where are the shavings"
    "where is the brush"
    "clear the dusty card with dev"
    "where is the fine dust"
    "where are the shavings"
    "where is the brush"
    "finish the marked turn with dev"))

(setv walkthroughs
  {"clean-end" (+ common clean-route)
   "contrast-end" (+ common contrast-route)})

(setv optional-walkthroughs
  {"clean-end" (+ common
                  #("ask jemal what he saw"
                    "discuss the lines with dev"
                    "what was promised"
                    "what is on the card")
                  clean-route)
   "contrast-end" (+ common
                     #("ask jemal what he saw"
                       "discuss the lines with dev"
                       "what did jemal see"
                       "what was promised")
                     contrast-route)})
