"Two marks and one piece of chalk on Birch Walk."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      box (v.fact "oona-bell-chalk-box")
      oona (v.fact "oona-bell")
      lee (v.fact "lee-bell")
      home (v.fact "birchfield-21-birch-walk")
      road (v.fact "birch-walk")
      rise (v.fact "kite-rise")
      patch "chalk-promise-patch"
      card "chalk-promise-card"
      board "chalk-promise-board"
      chalk "chalk-promise-chalk"
      sun "chalk-promise-sun"
      sun-edge "chalk-promise-sun-edge"
      arrow "chalk-promise-arrow"
      crease "chalk-promise-crease"
      pressed "chalk-promise-pressed-crease"
      stone "chalk-promise-stone")

(assert (and (= (box.one "owner") oona.id)
             (= (box.one "kept-at") home.id)))
(assert (and (box.allowed? "lend" oona.id)
             (box.allowed? "shift" oona.id)))
(assert (and (= (box.attribute "base") "card")
             (= (box.attribute "loan") "ask")))
(assert (and (= (get oona.fields "pronouns") "she")
             (= (get lee.fields "pronouns") "they")))
(assert (and (= (road.attribute "access") "open")
             (= (get home.fields "access") "family")
             (in rise.id (road.targets "joins"))))

(setv entry-room road.id
      anchor-facts #("oona-bell-chalk-box" "oona-bell" "lee-bell"
                     "birchfield-21-birch-walk" "birch-walk" "kite-rise"))

(defn box-place [w] (at-item w box.id))
(defn chalk-place [w] (at-item w chalk))
(defn card-place [w] (at-item w card))

(defn card-marks [w]
  (cond
    (in "board-arrow" w.story)
      "The card has Oona's finished sun and Lee's arrow. Lee drew the arrow after Oona finished."
    (in "ground-arrow" w.story)
      "The card has Oona's finished sun and Lee's arrow. Lee drew the arrow after Oona finished."
    (or (in "board-sun" w.story) (in "ground-sun" w.story))
      "Oona has finished the sun. Lee has not drawn the arrow yet."
    (in "turn-card" w.story)
      "The sun Oona started is showing. Its edge is not finished, and Lee has not drawn an arrow."
    (in "steady-card" w.story)
      "The blank side is up. Oona's earlier sun is on the other side."
    True
      "Oona's earlier sun is on one side of the card. Lee turned that side away."))

(defn promise-state [w]
  (cond
    (or (in "board-end" w.story) (in "ground-end" w.story))
      "Oona finished her sun first. Lee used the same piece of chalk for an arrow afterward, and the chalk is back in Oona's box."
    (or (in "board-arrow" w.story) (in "ground-arrow" w.story))
      "Oona finished her sun first. Lee has drawn the arrow and still has the chalk."
    (or (in "board-sun" w.story) (in "ground-sun" w.story))
      "Oona has finished her sun. The chalk is for Lee's arrow next."
    (in "agree-order" w.story)
      "You promised Oona the first turn with the chalk and Lee the next turn."
    (in "ask-chalk" w.story)
      "Oona has agreed to lend the chalk after her turn. Lee has not yet agreed to the order."
    True
      "Oona wants to finish her sun, and Lee wants the same piece of chalk later. The order is not settled."))

(defn lee-memory [w]
  (cond
    (in "test-card" w.story)
      "Lee turned the sun away earlier. Later they rubbed the card, and it creased; they found that a loose corner was not a good place to press."
    (in "turn-card" w.story)
      "Lee turned the card over earlier, thinking Oona had finished. The sun was still unfinished."
    True
      "Lee turned the card over, thinking the sun was finished. Oona says it was not."))

(defn crease-state [w]
  (cond
    (in "smooth-crease" w.story)
      "The crease has been pressed flatter. A faint line is still visible."
    (in "test-card" w.story)
      "Lee's test left a raised crease in the card."
    True
      "Lee has not yet tested the loose corner."))

(setv story-type
 (connected-story
  "Oona's Sun, Lee's Arrow"
  road.id
  "The card slips between Oona Bell's fingers as she tries to turn it over. Lee Bell reaches for the other edge. ‘I thought you'd finished,’ they say. ‘I only turned it so I could use the blank side later.’ Oona's small gray chalk box is tucked against her coat. ‘My sun isn't finished,’ she says. The card is about to touch the pavement."
  "Help Oona finish her sun, then keep your promise to bring the same chalk to Lee for their arrow."
  {"board-end" #("sun-and-arrow-on-board"
                 "The card and Oona's box rest on the low board. The sun and arrow are both visible.")
   "ground-end" #("sun-and-arrow-on-ground"
                  "The weighted card stays on the patch. Oona holds her box, with the chalk inside.")}

  #((Beat "steady-card" "steady-card" oona.id
     "You catch the card's lower edge before it folds under Oona's boot. Together you lay it blank side up on a clear patch of pavement. Oona keeps her box against her coat. Lee pulls their hand back. ‘I didn't mean to hide it,’ they say. Oona kneels beside the card and points to the edge. ‘It's on the other side.’"
     "The visitor and Oona laid the card blank side up on the patch."
     :reveal #(#(card patch))
     :pattern "steady the card with ?thing")

    (Beat "turn-card" "turn-card" lee.id
     "You and Lee turn the card over by its corners. A white sun appears: a round center and a few short lines, with a gap on one side. ‘Oh,’ Lee says. ‘I saw the round bit and thought that was all.’ Oona touches the gap without rubbing it. ‘I want the rest of the lines,’ she says. The card stays on the patch."
     "The unfinished sun is visible on the card."
     :after #("steady-card")
     :reveal #(#(sun card))
     :pattern "turn the card with ?thing")

    (Beat "hear-wishes" "hear-wishes" oona.id
     "Oona points along the empty edge of the card. ‘I want my sun to reach here. Then Lee can have the chalk.’ Lee has a different plan: an arrow beside the sun, pointing toward the reading room. ‘Not over your lines,’ they say. ‘Beside them.’ Oona nods, but keeps the little box against her coat while she thinks."
     "Oona wants to finish her sun; Lee wants an arrow afterward."
     :after #("turn-card")
     :pattern "hear the wishes from ?thing")

    (Beat "test-card" "test-card" lee.id
     "Lee presses a fingertip along the empty edge, trying to show where the arrow could go. The loose corner rises and folds. A sharp little crease crosses the blank space. ‘I pressed too hard,’ they say, lifting their finger at once. Oona looks closely. Her sun is still there, but the raised fold would make a chalk line jump."
     "Lee's test left a raised crease in the card."
     :after #("hear-wishes")
     :reveal #(#(crease card))
     :pattern "test the corner with ?thing")

    (Beat "find-board" "find-board" oona.id
     "A low board rests beside the path. You bring it closer and set it on the pavement, beside the patch rather than over the card. Its broad top is dry and smooth. Oona runs a finger across one edge. ‘We could use that,’ she says. Lee looks at the card. ‘Or I could hold the corner down right here.’"
     "The visitor set a low board beside the card."
     :after #("test-card")
     :reveal #(#(board road.id))
     :pattern "offer the board to ?thing")

    (Beat "ask-chalk" "ask-chalk" oona.id
     "Oona opens her small box just enough to show you the chalk. ‘This is mine,’ she says. ‘I'll use it for the sun, and then you can bring it to Lee. Please bring it back to my box when they're done.’ The box is light, with a plain gray card surface. She closes it again and keeps hold of it."
     "Oona agreed to lend the chalk after finishing her sun."
     :after #("find-board")
     :pattern "ask ?thing to lend the chalk")

    (Beat "agree-order" "agree-order" lee.id
     "You tell Lee what Oona offered. ‘First the sun, then my arrow,’ they say. ‘I can wait that long.’ You promise to bring them the chalk when Oona has finished. Oona asks you not to forget her box at the end, and you promise that too. Lee studies the board and the pavement. Neither of you has moved the card again."
     "The visitor promised Oona the first turn and Lee the next."
     :after #("ask-chalk")
     :pattern "agree the order with ?thing")

    (Beat "choose-board" "choose-board" lee.id
     "Lee holds a hand above the board. ‘Let's use this. It's flat enough for both marks, and we can leave the card where we can see it.’ Oona agrees, provided you help with the corners. You choose the board; the card is still on the patch. Lee waits for you before touching it, remembering the fold their finger made."
     "The board was chosen; the card has not moved."
     :after #("agree-order") :group "card-place-choice"
     :pattern "choose the board with ?thing")

    (Beat "lift-board" "lift-board" oona.id
     "You lift one corner while Oona lifts the other, and together you carry the card the short distance onto the board. The unfinished sun faces up. Lee keeps their hands clear until it settles. The board supports the loose edge, though the crease still shows. Oona leans in and finds room for the missing lines without reaching across Lee."
     "The card was moved from the patch onto the board."
     :after #("choose-board")
     :reveal #(#(card board))
     :pattern "lift the card onto the board with ?thing")

    (Beat "board-sun" "board-sun" oona.id
     "Oona takes the chalk from her box. You steady the card on the board while she adds short white lines in the gap. One ray starts a little crooked; she smiles and makes the next one shorter. ‘Now it looks like mine,’ she says. She lifts the chalk away and holds it out toward you. Lee watches without reaching across the drawing."
     "Oona finished the sun on the board and holds the chalk out."
     :after #("lift-board")
     :reveal #(#(chalk oona.id) #(sun-edge card))
     :pattern "finish the sun on the board with ?thing")

    (Beat "board-loan" "board-loan" oona.id
     "Oona places the chalk in your hand. It leaves a pale mark on your fingertips. ‘Lee can use it now,’ she says, keeping the box herself. Lee points to the space beside the sun instead of touching the card. You have the piece Oona used, not another one, and Lee is waiting on the other side of the board."
     "Oona lent the visitor the chalk for Lee."
     :after #("board-sun")
     :reveal #(#(chalk "pack"))
     :pattern "bring the board chalk from ?thing")

    (Beat "board-arrow" "board-arrow" lee.id
     "You hand Lee the chalk. They brace the edge of the card against the board with one hand and draw an arrow beside Oona's sun with the other. Its point faces toward the reading room. ‘There,’ they say. ‘The sun doesn't have to point anywhere.’ Oona laughs. Lee lifts the chalk from the card and keeps it in their hand for a moment."
     "Lee drew an arrow beside the sun and holds the chalk."
     :after #("board-loan") :carry #(chalk)
     :reveal #(#(chalk lee.id) #(arrow card))
     :pattern "draw the board arrow with ?thing")

    (Beat "board-end" "board-end" lee.id
     "Lee passes the chalk to Oona, who puts it back in her box. She sets the box on the board beside the card, leaving both marks clear. ‘We can see them from here,’ Lee says, stepping back. Oona bends to look from the same place. The sun has its short lines; the arrow points along the street, just as Lee wanted."
     "The chalk is in Oona's box on the board, beside the marked card."
     :after #("board-arrow")
     :reveal #(#(chalk box.id) #(box.id board))
     :pattern "finish beside the board with ?thing")

    (Beat "choose-ground" "choose-ground" lee.id
     "Lee points to the patch. ‘Let's leave it here. I can keep the corner from lifting, and Oona won't have to carry the card again.’ Oona likes being able to kneel close to her sun. You choose the patch; nothing moves yet. Lee looks for a small stone, rather than pressing a finger into the card as they did before."
     "The patch was chosen; the card has not moved."
     :after #("agree-order") :group "card-place-choice"
     :pattern "choose the patch with ?thing")

    (Beat "brace-ground" "brace-ground" lee.id
     "Lee finds a small flat stone beside the pavement and offers it to you. You set it on the card's far corner, away from the sun and the blank space. The corner stays down when Lee lets go. ‘That works better than my finger,’ they say. Oona can reach her unfinished lines, and the card remains on the patch."
     "The visitor weighted the card's corner with a stone."
     :after #("choose-ground")
     :reveal #(#(stone card))
     :pattern "brace the corner with ?thing")

    (Beat "ground-sun" "ground-sun" oona.id
     "Oona takes the chalk from her box and kneels at the patch. You steady the near edge while she adds the missing lines. She makes one short and one long, then adds another between them. ‘That's the sunny side,’ she says. The stone keeps the far corner down. Oona lifts the chalk and turns toward you, leaving the drawing undisturbed."
     "Oona finished the sun on the patch and holds the chalk out."
     :after #("brace-ground")
     :reveal #(#(chalk oona.id) #(sun-edge card))
     :pattern "finish the sun on the patch with ?thing")

    (Beat "ground-loan" "ground-loan" oona.id
     "Oona places the chalk in your hand, and a little white dust settles on your fingers. ‘Lee's turn,’ she says. She holds her box open beside her knee, ready for the chalk afterward. Lee crouches by the weighted corner and points out the clear space beside the sun. You carry the same piece across to them, as you promised."
     "Oona lent the visitor the chalk for Lee."
     :after #("ground-sun")
     :reveal #(#(chalk "pack"))
     :pattern "bring the patch chalk from ?thing")

    (Beat "ground-arrow" "ground-arrow" lee.id
     "You hand Lee the chalk. With the stone holding the far corner, they draw an arrow beside the sun, its point facing toward the reading room. The chalk makes a soft scratch against the card. ‘I thought I'd need a whole blank side,’ they say. ‘This space is enough.’ They lift the chalk and keep it in their hand for a moment."
     "Lee drew an arrow beside the sun and holds the chalk."
     :after #("ground-loan") :carry #(chalk)
     :reveal #(#(chalk lee.id) #(arrow card))
     :pattern "draw the patch arrow with ?thing")

    (Beat "ground-end" "ground-end" oona.id
     "Lee passes the chalk to Oona, who puts it back in her box and closes the lid. She keeps the box in her hand. The stone stays on the card's corner, leaving the sun and arrow visible on the patch. Lee crouches beside Oona. ‘I can see the point from here,’ they say, and trace its direction in the air without touching it."
     "The chalk is in Oona's hand-held box; the card stays weighted on the patch."
     :after #("ground-arrow")
     :reveal #(#(chalk box.id))
     :pattern "finish beside the patch with ?thing")

    (Beat "smooth-crease" "smooth-crease" lee.id
     "You hold the card near the fold while Lee presses gently along it with the flat of their hand. The raised part settles. A faint line remains, but a fingertip can pass over it without catching. ‘That's better than pushing one corner,’ Lee says. They lift their hand and let you see the line, rather than claiming the fold has gone."
     "The raised crease was pressed flatter, leaving a faint line."
     :after #("test-card")
     :reveal #(#(crease None) #(pressed card))
     :pattern "smooth the crease with ?thing")

    (Beat "box-story" "box-story" oona.id
     "Oona tells you that the box has a place on a shelf at home. She likes its rounded edge because it fits in her hand. ‘I asked for it before we came out,’ Lee says. Oona shakes her head. ‘You asked about the chalk. I said I'd tell you when my sun was done.’ She smiles at the difference."
     "Oona described her box and the earlier request."
     :after #("hear-wishes")
     :pattern "ask ?thing about her box")

    (Beat "turn-story" "turn-story" lee.id
     "‘I saw the round center and thought the sun was finished,’ Lee says. ‘I turned the card because I wanted a clean place for my arrow.’ They look at Oona. ‘I should have asked about the lines first.’ Oona shows you the gap she meant, holding her finger just above it. Lee nods and keeps their hands to themselves."
     "Lee explained why they turned the card earlier."
     :after #("turn-card")
     :pattern "ask ?thing about turning the card"))

  :rooms [road.id rise.id home.id]
  :closed [home.id]
  :cast {oona.id road.id lee.id road.id}
  :props {box.id oona.id
          patch road.id
          card oona.id
          board None
          chalk box.id
          sun None
          sun-edge None
          arrow None
          crease None
          pressed None
          stone None}
  :local
  {patch (Entity "feature" "the clear patch" #("patch")
           "A clear patch of pavement beside the path.")
   card (Entity "feature" "the drawing card" #("card")
          "A card with room for Oona's sun and Lee's arrow.")
   board (Entity "feature" "the low board" #("board")
           "A low board with a broad, smooth top.")
   chalk (Entity "item" "the white chalk" #("chalk" "piece of chalk")
           "A short piece of white chalk from Oona's box.")
   sun (Entity "feature" "the sun center" #("sun center" "sun")
         "A white round center with some short lines.")
   sun-edge (Entity "feature" "the new sun rays" #("rays" "new rays")
              "Short white lines finish the edge of the sun.")
   arrow (Entity "feature" "the white arrow" #("arrow")
           "A chalk arrow points toward the reading room.")
   crease (Entity "feature" "the raised crease" #("crease")
            "A fold rises across a blank part of the card.")
   pressed (Entity "feature" "the faint crease" #("faint crease")
             "A faint line remains where the fold was pressed flatter.")
   stone (Entity "feature" "the flat stone" #("stone")
           "A small flat stone holds down one corner of the card.")}
  :fixtures [box.id patch card board sun sun-edge arrow crease pressed stone]
  :open-holders {patch "on" board "on" card "on" box.id "in"}
  :aliases {oona.id #("oona") lee.id #("lee") box.id #("chalk box" "box")}
  :answers {"where is oonas chalk box" box-place
            "where is the chalk" chalk-place
            "where is the card" card-place
            "what is on the card" card-marks
            "what was promised" promise-state
            "what did lee do" lee-memory
            "what happened to the crease" crease-state}
  :village v))

(defn watched [command]
  #("where is the card" command "where is the card"))

(setv common
  (+ #("steady the card with oona")
     (watched "turn the card with lee")
     #("hear the wishes from oona")
     (watched "test the corner with lee")
     (watched "offer the board to oona")
     #("ask oona to lend the chalk"
       "agree the order with lee")))

(setv board-route
  (+ #("choose the board with lee")
     (watched "lift the card onto the board with oona")
     (watched "finish the sun on the board with oona")
     (watched "bring the board chalk from oona")
     (watched "draw the board arrow with lee")
     (watched "finish beside the board with lee")))

(setv ground-route
  (+ #("choose the patch with lee")
     (watched "brace the corner with lee")
     (watched "finish the sun on the patch with oona")
     (watched "bring the patch chalk from oona")
     (watched "draw the patch arrow with lee")
     (watched "finish beside the patch with oona")))

(setv walkthroughs
  {"board-end" (+ common board-route)
   "ground-end" (+ common ground-route)})

(setv optional-walkthroughs
  {"board-end"
   (+ common
      #("ask lee about turning the card"
        "ask oona about her box"
        "smooth the crease with lee"
        "what happened to the crease"
        "go to kite rise"
        "go to birch walk")
      board-route)
   "ground-end"
   (+ common
      #("smooth the crease with lee"
        "ask oona about her box"
        "ask lee about turning the card"
        "what did lee do"
        "go to kite rise"
        "go to birch walk")
      ground-route)})
