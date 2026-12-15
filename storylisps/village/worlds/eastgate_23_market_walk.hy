"A borrowed board on Market Walk."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      home (v.fact "eastgate-23-market-walk")
      street (v.fact "market-walk")
      enzo (v.fact "enzo-lane")
      ciro (v.fact "ciro-lane")
      shed (v.fact "market-repair-shed")
      board "board-day-board"
      stand "board-day-stand"
      ledge "board-day-ledge"
      patch "board-day-patch"
      sheet "board-day-sheet"
      pegs "board-day-pegs"
      box "board-day-box")

(assert (= (get home.fields "access") "family"))
(assert (= (street.attribute "access") "open"))
(assert (and (= (get enzo.fields "pronouns") "he")
             (= (get ciro.fields "pronouns") "he")))
(assert (in enzo.id (ciro.targets "parent")))
(assert (and (in shed.id (enzo.targets "works-at"))
             (shed.allowed? "manage" enzo.id)))

(setv entry-room street.id
      anchor-facts #("eastgate-23-market-walk" "market-walk" "enzo-lane"
                     "ciro-lane" "market-repair-shed"))

(defn board-place [w]
  (at-item w board))

(defn sheet-place [w]
  (at-item w sheet))

(defn pegs-place [w]
  (at-item w pegs True))

(defn promise-state [w]
  (cond
    (in "promise" w.story)
      "You promised to lend the board to both Ciro and Enzo, one after the other."
    True
      "You have not yet promised the board to either of them."))

(defn paper-state [w]
  (cond
    (in "sheet-for-ciro" w.story)
      "Ciro's sheet is on the board. He can finish his drawing with the board under it."
    (in "paper-to-ledge" w.story)
      "Ciro lifted the sheet off the board and left it on the dry ledge."
    (in "smooth-paper" w.story)
      "Ciro has smoothed the sheet on the board; he has not lifted it onto the ledge yet."
    (in "slip" w.story)
      "Enzo tried to hold the sheet, but his sleeve pushed it onto the wet patch."
    True
      "Ciro's sheet is on the ledge, with one corner lifting in the breeze."))

(defn peg-state [w]
  (cond
    (in "unload-pegs" w.story)
      "Enzo has put the pegs back in their box."
    (or (in "load-for-enzo" w.story) (in "load-first" w.story))
      "Enzo has gathered the pegs onto the board."
    True
      "The pegs are still on the patch beside the ledge."))

(defn turn-state [w]
  (cond
    (in "end-enzo" w.story)
      "Ciro used the board first. Enzo has it now, with the pegs on it."
    (in "end-ciro" w.story)
      "Enzo used the board first. Ciro has it now, with his sheet on it."
    (in "choose-paper" w.story)
      "Ciro has the first turn. Enzo's turn comes afterward."
    (in "choose-pegs" w.story)
      "Enzo has the first turn. Ciro's turn comes afterward."
    True
      "No first turn has been chosen."))

(setv story-type
  (connected-story
    "The Board Between Two Hands"
    street.id
    "On Market Walk, Enzo's small box tips with a wooden clatter. Pegs scatter beside a wet patch, and Ciro's drawing lifts at one corner of a dry ledge. Enzo reaches for the paper with his sleeve. Your flat board rests on a low stand nearby. Ciro wants a firm place for his sheet; Enzo needs a way to gather the pegs without losing them again."
    "Keep a promise to lend your board to both Ciro and Enzo."
    {"end-enzo" #("board-with-enzo" "Enzo carries the board with the pegs on it. Ciro's sheet rests on the dry ledge.")
     "end-ciro" #("board-with-ciro" "Ciro holds the board with his sheet on it. Enzo's pegs are back in their box.")}

    #((Beat "slip" "watch-sleeve" enzo.id
        "Enzo puts out his sleeve to stop the sheet. ‘I've got it,’ he says in a bright voice. The cuff catches the corner instead, and the paper slides off the ledge onto the wet patch. Ciro gives a short, sharp breath. Enzo pulls his hand back. ‘No, I haven't. Sorry, Ciro.’ A dark mark spreads along one edge of the sheet."
        "Enzo accidentally pushed the sheet onto the wet patch."
        :reveal #(#(sheet patch))
        :pattern "watch ?thing try to hold the paper")

      (Beat "hear-ciro" "hear-ciro" ciro.id
        "Ciro crouches by the sheet without putting his knee in the water. ‘It's my drawing,’ he says. ‘I can lift it by the dry corners, but I need something flat under it. I don't want the wet edge folded over the picture.’ He glances at your board. His voice is quiet, but he keeps looking at it until you answer."
        "Ciro wants a flat surface for his drawing with a wet edge."
        :after #("slip")
        :pattern "hear ?thing describe the drawing")

      (Beat "hear-enzo" "hear-enzo" enzo.id
        "Enzo points to the little wooden pegs beside the paper. ‘They were in my box. I was bringing them out to sort, and I thought the lid was shut.’ He tries to gather the pegs in one hand, then stops before they can roll away again. ‘Your board has an edge I can hold. Could I use it as a tray?’"
        "Enzo wants the board to gather his loose pegs."
        :after #("hear-ciro")
        :pattern "hear ?thing describe the pegs")

      (Beat "promise" "promise-board" ciro.id
        "You tell Ciro and Enzo that both may use your board, one after the other. Ciro nods. Enzo says, ‘That's kind. I can wait for a turn, but please don't forget the pegs.’ The board stays on the stand while they think. Ciro asks whether it has room for the whole sheet; you show him its broad, flat side."
        "You promised the board to both people in turn."
        :after #("hear-enzo")
        :pattern "promise the board to both with ?thing")

      (Beat "consider" "weigh-turns" ciro.id
        "Ciro holds his hands apart over the paper. ‘If I go first, I can smooth it and leave it on the dry ledge.’ Enzo taps the side of his box. ‘If I go first, I can gather the pegs and return them to the box.’ Each can wait while the other uses the board. They look to you to choose the first turn."
        "Ciro and Enzo offered two workable orders."
        :after #("promise")
        :pattern "weigh the two turns with ?thing")

      (Beat "choose-paper" "choose-paper" ciro.id
        "‘Ciro first,’ you say. He nods once, then looks at the wet corner rather than reaching for it. Enzo steps aside and keeps his box on the ledge. ‘I'll wait,’ he says. ‘The pegs won't get far while I watch them.’ The board remains on its stand; choosing a turn has not put it into anyone's hands."
        "Ciro was chosen for the first turn."
        :after #("consider")
        :group "first-turn"
        :pattern "offer the first turn to ?thing")

      (Beat "lend-ciro" "lend-ciro" ciro.id
        "You lift the board from the stand and pass it to Ciro. He takes it with both hands, testing the weight before holding it close to the ground. ‘That will do,’ he says. Enzo stays beside the ledge with the open box. Ciro asks you to watch the loose corner while he reaches for the dry side of the sheet."
        "You lent the board to Ciro."
        :after #("choose-paper")
        :reveal #(#(board ciro.id))
        :pattern "lend the board to ?thing")

      (Beat "smooth-paper" "smooth-paper" ciro.id
        "Ciro lifts the sheet by its dry corners and lays it on the board in his hands. He presses gently from the middle toward the damp edge. A little water shines on the wood, but the picture does not fold into it. ‘It's a street with a very tall door,’ he says. ‘I can still see the door.’"
        "Ciro put his sheet on the board and smoothed it."
        :after #("lend-ciro")
        :reveal #(#(sheet board))
        :pattern "smooth the drawing with ?thing")

      (Beat "paper-to-ledge" "lift-paper" ciro.id
        "You clear a little space on the dry ledge. Ciro lifts his sheet off the board and lays it there, picture side up. The wet edge lies flat, away from the pegs. He leaves the corner open to the air rather than folding it. ‘I can finish it here later,’ he says, and gives the tall door one pleased look."
        "Ciro moved his sheet from the board to the dry ledge."
        :after #("smooth-paper")
        :reveal #(#(sheet ledge))
        :pattern "lift the drawing with ?thing")

      (Beat "return-from-ciro" "return-from-ciro" ciro.id
        "Ciro gives the empty board back to you, and you set it on the stand. He rubs a damp fingertip on his trouser leg and checks that his drawing has not curled. ‘Enzo can use it now,’ he says. Enzo smiles at him. The box is still open on the ledge, and the pegs remain where they fell."
        "Ciro returned the board to the stand."
        :after #("paper-to-ledge")
        :reveal #(#(board stand))
        :pattern "receive the board from ?thing")

      (Beat "load-for-enzo" "gather-for-enzo" enzo.id
        "You steady the board on the stand while Enzo picks up the pegs. He lays them across its flat surface, one beside another, so that he can see each one. A peg rolls toward the edge; he turns it across the others and it stays. ‘Much better than a fist,’ he says. The open box waits on the ledge."
        "Enzo gathered the pegs onto the board."
        :after #("return-from-ciro")
        :reveal #(#(pegs board))
        :pattern "gather the pegs with ?thing")

      (Beat "end-enzo" "hand-to-enzo" enzo.id
        "You lift the board carefully from the stand and pass it to Enzo. He puts both hands under it, keeping the pegs level. ‘My turn at last,’ he says, with a quick smile at Ciro. He carries the board toward his box, leaving Ciro's drawing on the dry ledge. The pegs make a soft wooden sound against one another."
        "You passed the loaded board to Enzo."
        :after #("load-for-enzo")
        :reveal #(#(board enzo.id))
        :pattern "hand the loaded board to ?thing")

      (Beat "choose-pegs" "choose-pegs" enzo.id
        "‘Enzo first,’ you say. He looks at Ciro, who nods and keeps an eye on the sheet. ‘I'll be quick, not hurried,’ Enzo says. He sets the open box where he can reach it. The board is still on its stand. Ciro's turn is coming afterward, and he has not yet moved his drawing."
        "Enzo was chosen for the first turn."
        :after #("consider")
        :group "first-turn"
        :pattern "give the first turn to ?thing")

      (Beat "lend-enzo" "lend-enzo" enzo.id
        "You take the board from the stand and pass it to Enzo. He holds it low and level beside the scattered pegs. ‘A little tray, just when I need one,’ he says. Ciro watches the wet edge of the sheet and leaves it where it lies for now. Enzo asks you to point out any peg he misses."
        "You lent the board to Enzo."
        :after #("choose-pegs")
        :reveal #(#(board enzo.id))
        :pattern "pass the board to ?thing")

      (Beat "load-first" "load-first" enzo.id
        "Enzo picks up the pegs and lays them across the board in his hands. You spot one close to the wet paper and point it out. He reaches around the sheet to get it. ‘There's the last one,’ he says. He holds the board still for a moment, watching to see whether any of the pegs will roll."
        "Enzo gathered the pegs onto the board in his hands."
        :after #("lend-enzo")
        :reveal #(#(pegs board))
        :pattern "find the last peg with ?thing")

      (Beat "unload-pegs" "unload-pegs" enzo.id
        "Enzo carries the board to the ledge and moves the pegs into his box. They knock softly against its wooden sides. He closes the lid and presses it until it stays down this time. ‘I thought I'd shut it before,’ he says, looking a little sorry. ‘That sound is different.’ The board is empty again."
        "Enzo returned the pegs to their box and shut it."
        :after #("load-first")
        :reveal #(#(pegs box))
        :pattern "return the pegs with ?thing")

      (Beat "return-from-enzo" "return-from-enzo" enzo.id
        "Enzo passes the empty board back, and you set it on the stand for Ciro. He keeps one hand on his closed box. ‘Thank you for waiting,’ he tells Ciro. Ciro answers, ‘I watched the corner. It didn't fold.’ He comes close to the stand, ready to lift the sheet by the parts that are still dry."
        "Enzo returned the board to the stand."
        :after #("unload-pegs")
        :reveal #(#(board stand))
        :pattern "receive the empty board from ?thing")

      (Beat "sheet-for-ciro" "place-sheet" ciro.id
        "You steady the board on the stand while Ciro lifts the sheet by its dry corners. He sets it down and smooths the wet edge with a careful fingertip. A tall door appears in his drawing, still clear despite the dark mark beside it. ‘I thought it might fold over,’ he says. ‘Now I can finish the windows.’"
        "Ciro placed his sheet on the board."
        :after #("return-from-enzo")
        :reveal #(#(sheet board))
        :pattern "settle the sheet with ?thing")

      (Beat "end-ciro" "hand-to-ciro" ciro.id
        "You lift the board from the stand and pass it to Ciro, keeping the sheet flat as he takes the weight. He holds it against his arm and looks for his pencil. Enzo rests a hand on the closed box and gives the lid one more tap. Ciro smiles at him. ‘A door first,’ he says, ‘then the windows.’"
        "You passed the board and sheet to Ciro."
        :after #("sheet-for-ciro")
        :reveal #(#(board ciro.id))
        :pattern "hand the drawing board to ?thing")

      (Beat "ask-door" "ask-door" ciro.id
        "‘The door is taller than the people,’ Ciro says when you ask about his picture. ‘That isn't a mistake. I wanted them to look very small beside it.’ He draws a shape in the air with one finger, then laughs at himself. ‘I haven't decided what color it is. Maybe blue, if I can find my blue pencil.’"
        "Ciro described the tall door in his drawing."
        :after #("hear-ciro")
        :pattern "ask ?thing about the tall door")

      (Beat "ask-box" "ask-box" enzo.id
        "Enzo taps his thumb against a fingertip. ‘The box lid felt down when I brought it out. I didn't listen for the little sound it makes when it catches.’ He gives you a quick smile. ‘A fine start for an engineer, isn't it?’ He says he wants to sort the pegs by size when he has them together."
        "Enzo explained how he thought the box lid was shut."
        :after #("hear-enzo")
        :pattern "ask ?thing about the box lid")

      (Beat "ask-promise" "ask-promise" ciro.id
        "Ciro considers the two uses for the board. ‘I don't need to keep it all day,’ he says. ‘I just need it under the paper while I work out what to do with the wet edge.’ He glances at Enzo. ‘And he needs both hands for the pegs.’ Enzo grins. ‘Both hands, and then some,’ he says."
        "Ciro explained why the two turns can fit together."
        :after #("promise")
        :pattern "ask ?thing about sharing the board"))

    :rooms [street.id home.id shed.id]
    :closed [home.id shed.id]
    :cast {enzo.id street.id ciro.id street.id}
    :props {board stand
            stand street.id
            ledge street.id
            patch street.id
            sheet ledge
            pegs patch
            box ledge}
    :local {board (Entity "feature" "the flat board" #("board")
                    "A broad wooden board with a small raised edge.")
            stand (Entity "feature" "the low stand" #("stand")
                    "A low stand beside the public path.")
            ledge (Entity "feature" "the dry ledge" #("ledge")
                    "A dry ledge with space for a sheet and a small box.")
            patch (Entity "feature" "the wet patch" #("patch")
                    "A shallow wet patch beside the ledge.")
            sheet (Entity "feature" "the drawing sheet" #("sheet" "drawing")
                    "A sheet of paper with Ciro's drawing of a tall door.")
            pegs (Entity "feature" "the wooden pegs" #("pegs")
                   "A handful of small wooden pegs.")
            box (Entity "feature" "the peg box" #("box")
                  "Enzo's small wooden box has a lid that makes a sound when it catches.")}
    :fixtures [board stand ledge patch sheet pegs box]
    :open-holders {stand "on" ledge "on" patch "on" board "on" box "in"}
    :aliases {enzo.id #("enzo") ciro.id #("ciro")}
    :answers {"where is the board" board-place
              "where is the drawing" sheet-place
              "where are the pegs" pegs-place
              "what did i promise" promise-state
              "what happened to the paper" paper-state
              "what happened to the pegs" peg-state
              "whose turn is it" turn-state}
    :village v))

(setv common
  #("watch enzo try to hold the paper"
    "hear ciro describe the drawing"
    "hear enzo describe the pegs"
    "promise the board to both with ciro"
    "weigh the two turns with ciro")
  paper-route
  #("offer the first turn to ciro"
    "lend the board to ciro"
    "smooth the drawing with ciro"
    "lift the drawing with ciro"
    "receive the board from ciro"
    "gather the pegs with enzo"
    "hand the loaded board to enzo")
  peg-route
  #("give the first turn to enzo"
    "pass the board to enzo"
    "find the last peg with enzo"
    "return the pegs with enzo"
    "receive the empty board from enzo"
    "settle the sheet with ciro"
    "hand the drawing board to ciro")
  extras
  #("ask ciro about the tall door"
    "ask enzo about the box lid"
    "ask ciro about sharing the board")
  walkthroughs
  {"end-enzo" (+ common paper-route)
   "end-ciro" (+ common peg-route)}
  optional-walkthroughs
  {"end-enzo" (+ common extras paper-route)
   "end-ciro" (+ common extras peg-route)})
