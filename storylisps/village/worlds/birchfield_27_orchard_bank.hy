"A shared board on Orchard Bank."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      home (v.fact "birchfield-27-orchard-bank")
      road (v.fact "orchard-bank")
      noel (v.fact "noel-kim")
      ari (v.fact "ari-kim"))

(assert (= (get home.fields "access") "family"))
(assert (= (road.attribute "access") "open"))
(assert (= (home.one "street") road.id))
(assert (and (= (get noel.fields "pronouns") "he")
             (= (get ari.fields "pronouns") "they")))
(assert (in noel.id (ari.targets "parent")))

(setv entry-room road.id
      anchor-facts #("birchfield-27-orchard-bank" "orchard-bank"
                     "noel-kim" "ari-kim")
      crate "orchard-board-crate"
      mat "orchard-board-mat"
      patch "orchard-board-patch"
      board "orchard-board-board"
      sheet "orchard-board-sheet"
      card "orchard-board-card"
      pencil "orchard-board-pencil"
      chalk "orchard-board-chalk")

(defn board-place [w] (at-item w board))
(defn sheet-place [w] (at-item w sheet))
(defn card-place [w] (at-item w card))

(defn prediction [w]
  (cond
    (in "tip-crate" w.story)
      "You predicted that the sheet would stay on the board. It slid off when the crate tipped."
    (in "predict-stay" w.story)
      "You predicted that the sheet would stay on the board. You haven't tested that yet."
    True
      "You haven't made a prediction about the sheet yet."))

(defn sheet-history [w]
  (if (in "tip-crate" w.story)
    (+ "The sheet slid off the board when you tipped the crate. "
       (sheet-place w))
    (+ "The sheet hasn't fallen. " (sheet-place w))))

(defn first-turn [w]
  (cond
    (in "choose-noel" w.story)
      "You promised Noel the first turn and Ari the next turn."
    (in "choose-ari" w.story)
      "You promised Ari the first turn and Noel the next turn."
    (in "promise" w.story)
      "You promised both of them a turn. You haven't chosen who goes first."
    True
      "Noel and Ari both want a turn with the board. You haven't promised either turn yet."))

(defn board-users [w]
  (setv noel-used (or (in "noel-write-first" w.story)
                      (in "noel-write-last" w.story))
        ari-used (or (in "ari-draw-first" w.story)
                     (in "ari-draw-last" w.story)))
  (cond
    (and noel-used ari-used) "Noel and Ari have both used the board."
    noel-used "Noel has used the board; Ari hasn't used it yet."
    ari-used "Ari has used the board; Noel hasn't used it yet."
    True "Neither Noel nor Ari has used the board yet."))

(setv story-type
 (connected-story
  "A Board for Two Turns"
  road.id
  "A sheet slips across a board outside 27 Orchard Bank, and Noel catches one corner just before it reaches the edge. The board rests on a crate, with a mat and a clear patch of paving beside it. Ari holds a card and a piece of chalk. ‘My bird!’ they say. Noel needs the same board for his route sheet. Both are looking at you."
  "Keep a promise to Noel and Ari by giving each of them a turn with the board."
  {"noel-first-end" #("board-with-bird" "Ari's card remains on the board, and Noel has his route sheet.")
   "ari-first-end" #("board-with-route" "Noel's route sheet remains on the board, and Ari's card rests on the mat.")}
  #(
   (Beat "promise" "promise-turns" noel.id
    "Noel holds the corner of the sheet down. ‘I need a firm place to write one turn on my route,’ he says. Ari raises their card. ‘Bird first!’ You promise that both will get the board, one after the other. Noel smiles, though he doesn't let go of the paper. ‘Thank you. We can decide the order in a moment.’"
    "You promised each person a turn with the board."
    :pattern "promise two turns to ?thing")

   (Beat "predict-stay" "predict-stay" noel.id
    "Noel points to the crate. One side rests on a fold in the mat, and the board is a little uneven. ‘I think the sheet will stay if we tip the crate a bit,’ he says. You predict that it will stay too. Ari watches the loose corner lift in the breeze. Noel takes his hand away so you can test the idea."
    "You predicted that the sheet would stay on the board."
    :after #("promise")
    :pattern "predict the sheet will stay with ?thing")

   (Beat "tip-crate" "tip-crate" noel.id
    "You lift one edge of the crate a little. The board tips with it, and the sheet slides off onto the clear patch of paving. ‘Oh!’ says Noel. He had been sure it would stay. Ari reaches toward the falling sheet but stops as it lands. The board is still on the crate; the sheet is on the patch beside it."
    "The sheet slid from the board to the patch."
    :after #("predict-stay")
    :reveal #(#(sheet patch))
    :pattern "tip the crate beside ?thing")

   (Beat "ari-wish" "hear-ari" ari.id
    "Ari points at their card. ‘Big bird. Here.’ They hold the card against their coat and make a wide curve in the air with the chalk. Noel says the board would give them a firm place to draw, just as it would help him write. Ari looks at the mat. ‘Not up there,’ they say, pointing at the tilted crate."
    "Ari wants a firm place to draw a bird."
    :after #("tip-crate")
    :pattern "ask ?thing what they need")

   (Beat "compare-turns" "compare-turns" noel.id
    "Noel looks from the sheet on the paving to Ari's card. ‘The mat is flat. We can move the board there,’ he says. ‘I can write first and give Ari the board, or Ari can draw first and give it to me.’ Ari taps the chalk against their boot. You can choose the order; neither paper has moved since the sheet fell."
    "Noel offered two orders for using the board."
    :after #("ari-wish")
    :pattern "weigh the two turns with ?thing")

   (Beat "choose-noel" "choose-noel" noel.id
    "You offer Noel the first turn. He nods and looks at Ari. ‘Then the board is yours,’ he says. Ari makes a small face, but holds up one finger and then another. ‘Me next.’ You agree. The board is still on the crate, the route sheet is still on the patch, and Ari still has their card."
    "Noel has the first turn; Ari has the second."
    :after #("compare-turns") :group "first-turn"
    :pattern "choose the first turn for ?thing")

   (Beat "noel-board" "settle-noel-board" noel.id
    "You lift the board off the uneven crate and set it flat on the mat. The board gives a small wooden knock against the paving beneath. Noel crouches and presses one corner; it stays level. Ari keeps the card close, watching the space where the board was. The route sheet remains on the clear patch, away from the mat."
    "You moved the board from the crate to the mat."
    :after #("choose-noel")
    :reveal #(#(board mat))
    :pattern "settle the board on the mat for ?thing")

   (Beat "noel-sheet" "place-noel-sheet" noel.id
    "You pick the route sheet up from the patch and lay it on the board. Noel puts a fingertip on its edge while a little breeze passes. This time the flat board doesn't send the paper sliding. ‘That's better,’ he says, and brings out his pencil. Ari watches from beside him, their chalk held carefully in one small hand."
    "You moved the route sheet from the patch to the board."
    :after #("noel-board")
    :reveal #(#(sheet board))
    :pattern "lay the route sheet for ?thing")

   (Beat "noel-write-first" "write-first" noel.id
    "Noel writes a turn on the route sheet, pressing the pencil against the board. The point makes a faint scratch. He checks what he has written and gives a quick smile. ‘I can read that later,’ he says. Ari leans close to see the line, then looks at their own card. Noel lifts his pencil and leaves the sheet on the board."
    "Noel used the board to write on his route sheet."
    :after #("noel-sheet")
    :pattern "invite ?thing to write first")

   (Beat "noel-swap" "swap-to-ari" ari.id
    "You lift the route sheet and hand it to Noel. He takes it without folding it. Ari offers you their card, and you place it on the board in the space the sheet left. ‘My turn now,’ they say. The board stays on the mat. Noel holds his sheet while Ari brings the chalk down toward the card."
    "Noel received his sheet, and Ari's card went onto the board."
    :after #("noel-write-first")
    :reveal #(#(sheet noel.id) #(card board))
    :pattern "change the board over to ?thing")

   (Beat "ari-draw-last" "draw-last" ari.id
    "Ari makes a long chalk curve across the card. Another curve joins it, and a small mark becomes an eye. ‘Big bird,’ they say, pleased. Noel bends to see without taking the card. The board stays flat under Ari's hand, and a little chalk dust gathers near one corner. Ari lifts the chalk and looks up at you."
    "Ari used the board to draw on their card."
    :after #("noel-swap")
    :pattern "invite ?thing to draw next")

   (Beat "noel-first-end" "show-bird" ari.id
    "Ari points to the eye and gives the bird a short tail. ‘There!’ They leave the card on the board so Noel can see it. He holds his route sheet beside him and smiles at the picture. The mat lies flat beneath the board. You kept the second turn for Ari, and they have made something they want to show."
    "Ari left the drawing on the board for Noel to see."
    :after #("ari-draw-last")
    :pattern "show the bird with ?thing")

   (Beat "choose-ari" "choose-ari" ari.id
    "You offer Ari the first turn. Their face lights up. ‘Bird now!’ Noel nods. ‘And my route after that, please.’ You agree to keep his turn for him. Ari holds the card up, but doesn't put it down yet. The board remains on the crate, and the route sheet is still on the clear patch of paving."
    "Ari has the first turn; Noel has the second."
    :after #("compare-turns") :group "first-turn"
    :pattern "choose the drawing turn for ?thing")

   (Beat "ari-board" "settle-ari-board" ari.id
    "You lift the board off the crate and set it on the flat mat. Ari gives you the card, and you lay it on the board. They kneel beside it, chalk ready. Noel presses the other side of the board to see that it is level. The route sheet remains on the patch, where you can pick it up for his turn."
    "You moved the board to the mat and Ari's card onto it."
    :after #("choose-ari")
    :reveal #(#(board mat) #(card board))
    :pattern "settle the drawing board for ?thing")

   (Beat "ari-draw-first" "draw-first" ari.id
    "Ari draws two broad chalk curves and adds a little eye between them. ‘Bird!’ they say. The chalk makes a soft sound against the card, and the board stays still under their hand. Noel smiles at the picture. Ari adds one short line for a tail, then lifts the chalk and looks toward the sheet waiting on the paving."
    "Ari used the board to draw on their card."
    :after #("ari-board")
    :pattern "invite ?thing to draw first")

   (Beat "ari-swap" "swap-to-noel" noel.id
    "You move Ari's card from the board onto the mat. Ari points out the bird to Noel while you lift the board onto the wide patch of paving, beside the route sheet. The card stays flat on the mat, clear of the chalk in Ari's hand. ‘My turn,’ says Noel. He takes out his pencil and waits for the sheet."
    "Ari's card moved to the mat and the board moved to the patch."
    :after #("ari-draw-first")
    :reveal #(#(card mat) #(board patch))
    :pattern "change the board over for ?thing")

   (Beat "ari-sheet" "place-last-sheet" noel.id
    "You lift the route sheet from the paving and lay it on the board. Noel holds the paper at one edge and tests the board with his other hand. It rests flat on the patch. Ari stays by the mat, looking from their bird to the sheet. ‘A different picture,’ they say. Noel laughs quietly. ‘More of a line, I think.’"
    "You moved Noel's route sheet onto the board."
    :after #("ari-swap")
    :reveal #(#(sheet board))
    :pattern "lay the waiting sheet for ?thing")

   (Beat "noel-write-last" "write-last" noel.id
    "Noel writes the turn on his route sheet. His pencil scratches across the paper, and he pauses to check the line. Ari traces the shape of their bird in the air without touching his sheet. ‘That's the one I wanted,’ Noel says. He lifts the pencil, leaving the route sheet on the board while he looks at Ari's drawing."
    "Noel used the board to write on his route sheet."
    :after #("ari-sheet")
    :pattern "invite ?thing to write next")

   (Beat "ari-first-end" "show-route" noel.id
    "Noel points out the turn he has written. Ari follows the line with a finger held above the sheet, then points back at their bird on the mat. ‘Two lines,’ they say. Noel agrees. He leaves the sheet on the board for a moment, with the board on the paving. His promised turn came after Ari's, just as you said."
    "Noel left his written sheet on the board."
    :after #("noel-write-last")
    :pattern "show the route with ?thing")

   (Beat "bird-talk" "talk-bird" ari.id
    "You ask Ari about birds. They spread both arms and make a low, long sound. ‘Big and wide,’ they say. Noel tries a smaller flap with one hand, and Ari shakes their head. ‘Bigger!’ He tries again, nearly losing his balance, and Ari laughs. Their idea of a bird has room for a very wide spread."
    "Ari described the bird they like."
    :pattern "talk about birds with ?thing")

   (Beat "route-talk" "talk-route" noel.id
    "Noel rolls his pencil between his fingers. ‘When I'm driving, I like a clear line I can read at a stop,’ he says. ‘If I try to keep every turn in my head, I start thinking about the next one too soon.’ Ari draws a line in the air. Noel follows it with his eyes and makes a careful turn at the end."
    "Noel explained why a clear route line helps him."
    :pattern "talk about driving with ?thing")

   (Beat "fall-talk" "recall-fall" noel.id
    "Noel looks toward the patch where the sheet landed earlier. ‘I was sure a little tip wouldn't matter,’ he says. He holds his hands apart to show how little he meant. ‘I didn't allow for the smooth board.’ Ari tips one hand and lets an imaginary sheet slide off it. Noel follows the fall with his eyes and laughs."
    "Noel recalled his mistaken guess about the tipped board."
    :after #("tip-crate")
    :pattern "recall the falling sheet with ?thing")
   )
  :rooms [road.id home.id]
  :closed [home.id]
  :cast {noel.id road.id ari.id road.id}
  :props {crate road.id mat road.id patch road.id
          board crate sheet board card ari.id pencil noel.id chalk ari.id}
  :local {crate (Entity "feature" "the wooden crate" #("crate")
                 "A wooden crate with a broad side.")
          mat (Entity "feature" "the flat mat" #("mat")
               "A small mat on the paving.")
          patch (Entity "feature" "the clear patch" #("patch")
                 "A wide, clear patch of paving beside the mat.")
          board (Entity "feature" "the shared board" #("board")
                 "A smooth board, large enough for a sheet or a card.")
          sheet (Entity "feature" "the route sheet" #("sheet")
                 "A sheet of paper for Noel's route.")
          card (Entity "feature" "the drawing card" #("card")
                "A card for Ari's drawing.")
          pencil (Entity "feature" "the pencil" #("pencil")
                  "Noel's pencil.")
          chalk (Entity "feature" "the chalk" #("chalk")
                 "A piece of chalk for Ari.")}
  :fixtures [crate mat patch board sheet card pencil chalk]
  :open-holders {crate "on" mat "on" patch "on" board "on"}
  :aliases {noel.id #("noel") ari.id #("ari")}
  :answers {"where is the board" board-place
            "where is the route sheet" sheet-place
            "where is the drawing card" card-place
            "what did i predict" prediction
            "what happened to the route sheet" sheet-history
            "who goes first" first-turn
            "who has used the board" board-users}
  :village v))

(setv common
 #("promise two turns to noel"
   "where is the route sheet"
   "predict the sheet will stay with noel"
   "tip the crate beside noel"
   "where is the route sheet"
   "what did i predict"
   "ask ari what they need"
   "weigh the two turns with noel"))

(setv noel-route
 #("choose the first turn for noel"
   "where is the board"
   "settle the board on the mat for noel"
   "where is the board"
   "where is the route sheet"
   "lay the route sheet for noel"
   "where is the route sheet"
   "invite noel to write first"
   "where is the route sheet"
   "where is the drawing card"
   "change the board over to ari"
   "where is the route sheet"
   "where is the drawing card"
   "invite ari to draw next"
   "who has used the board"
   "show the bird with ari"))

(setv ari-route
 #("choose the drawing turn for ari"
   "where is the board"
   "where is the drawing card"
   "settle the drawing board for ari"
   "where is the board"
   "where is the drawing card"
   "invite ari to draw first"
   "where is the board"
   "where is the drawing card"
   "change the board over for noel"
   "where is the board"
   "where is the drawing card"
   "where is the route sheet"
   "lay the waiting sheet for noel"
   "where is the route sheet"
   "invite noel to write next"
   "who has used the board"
   "show the route with noel"))

(setv walkthroughs
 {"noel-first-end" (+ common noel-route)
  "ari-first-end" (+ common ari-route)})

(setv optional-walkthroughs
 {"noel-first-end"
  (+ common #("talk about birds with ari"
              "talk about driving with noel"
              "recall the falling sheet with noel")
     noel-route)
  "ari-first-end"
  (+ common #("talk about birds with ari"
              "talk about driving with noel"
              "recall the falling sheet with noel")
     ari-route)})
