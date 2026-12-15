"An edge changes its shape between Basin Edge and Dock Leaf."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      board (v.fact "dock-leaf-food-store-kit-inventory-board")
      store (v.fact "dock-leaf-food-store")
      basin (v.fact "basin-edge")
      dock (v.fact "dock-leaf")
      orla (v.fact "orla-finn")
      asha (v.fact "asha-finn")
      stand "leaf-edge-high-stand"
      stool "leaf-edge-low-stool"
      tray "leaf-edge-paper-tray"
      sheet "leaf-edge-list-sheet")

(assert (= (board.one "owner") store.id))
(assert (and (= (board.attribute "base") "wood")
             (= (board.attribute "mark") "none")))
(assert (board.allowed? "shift" orla.id))
(assert (and (= (basin.attribute "access") "open")
             (in dock.id (basin.targets "joins"))))
(assert (and (= (get orla.fields "pronouns") "she")
             (= (get asha.fields "pronouns") "she")
             (in orla.id (asha.targets "parent"))))

(setv entry-room basin.id
      anchor-facts #("dock-leaf-food-store-kit-inventory-board"
                     "dock-leaf-food-store" "basin-edge" "dock-leaf"
                     "orla-finn" "asha-finn"))

(defn board-place [w]
  (at-item w board.id))

(defn sheet-place [w]
  (at-item w sheet))

(defn line-state [w]
  (cond
    (in "lift-edge" w.story)
      "The dark line moved when Asha lifted the fold. It was a shadow from the list, not a mark on the board."
    (in "side-view" w.story)
      "From the side, the dark line seems to meet the raised fold. Asha has not yet tested whether it moves with the fold."
    (in "dock-view" w.story)
      "From Dock Leaf, the line and the edge of the list seem to meet. That view alone has not settled what the line is."
    (in "near-view" w.story)
      "Asha thought the dark line was drawn on the board. The list still covers part of the face."
    (in "bring-board" w.story)
      "There is a dark line beside the list, but nobody has tested it yet."
    True
      "Through the window, the dark detail was too hard to read."))

(defn asha-memory [w]
  (cond
    (in "lift-edge" w.story)
      "Asha first thought the line was drawn. When she lifted the fold, she saw the shadow move and changed her mind."
    (in "near-view" w.story)
      "Asha thought she saw a drawn line beside the list. She has not yet tested it."
    (in "window-try" w.story)
      "Asha saw a dark detail through the window, but neither of you could make it out."
    True
      "Asha has not yet tried to read the detail with you."))

(defn plan-state [w]
  (cond
    (in "tray-end" w.story)
      "The list rests on the tray, and the board remains on the high stand."
    (in "rest-sheet" w.story)
      "The folded list is on the tray. The board is still on the high stand."
    (in "accept-sheet" w.story)
      "Orla has passed you the list. The board remains on the high stand."
    (in "choose-clear" w.story)
      "You and Orla chose to clear the board. The list has not been handed over yet."
    (in "tilt-end" w.story)
      "The board rests tilted on the low stool, with the list still on it."
    (in "tilt-board" w.story)
      "Orla moved and tilted the board on the low stool. The list remains on it."
    (in "choose-tilt" w.story)
      "You and Orla chose to tilt the board. She has not moved it yet."
    (in "compare-plans" w.story)
      "Orla offered to clear the list from the board or move the board to the low stool."
    True
      "No plan for the board has been chosen yet."))

(defn view-place [w]
  (cond
    (= w.location dock.id)
      "You are looking from Dock Leaf, across the junction toward the store."
    (= w.location basin.id)
      (if (in "side-view" w.story)
        "You are on Basin Edge. Your close comparison was from beside the stand."
        "You are on Basin Edge, outside the store.")
    True
      "You are away from the two viewing places."))

(setv story-type
  (connected-story
    "Orla and Asha's Dark Line"
    basin.id
    "Asha stops at the store window. ‘Orla, what's that line?’ A dark stroke seems to run across the little red board inside, but the glass gives you back a pale shape from the street. Orla comes up beside you. The three of you are outside on Basin Edge; the store is closed. Asha wants to read the list, and Orla wants to know what has happened to the board."
    "Find out what makes the dark line, then help Orla leave the board and its list where they can be read."
    {"tray-end" #("list-on-tray" "The list is on the tray beside the board.")
     "tilt-end" #("board-on-low-stool" "The board is tilted on the low stool, with the list on its face.")}
    #(
      (Beat "window-try" "try-window" asha.id
        "You lean toward the glass and try to read the dark detail with Asha. Your own pale shape lies over it. You move your head; the shape moves too, but the dark detail stays where it was. ‘I can't tell where it starts,’ Asha says. You try once more from the other side of the window and still can't make it out."
        "The window view did not settle what the dark detail was."
        :pattern "try the window with ?thing")
      (Beat "crack-idea" "suggest-crack" orla.id
        "‘Could it be a crack?’ you ask. Orla looks through the glass, then shakes her head. ‘I don't think we can say that from here. The list covers part of the board, and that window is giving us the street as well as the room.’ Asha presses a finger against the outside of the glass. ‘Then let's see it without the window.’"
        "Orla did not agree that the window view showed a crack."
        :after #("window-try")
        :pattern "suggest a crack to ?thing")
      (Beat "bring-board" "bring-board" orla.id
        "Orla unlocks the store and goes in alone. She brings out the small red board and sets it on the high stand beside the junction. A paper list is tucked under its gray trim, with one fold standing up. Orla closes the store again. ‘There,’ she says. ‘We can all see it here.’ The wood smells a little warm in the soft light."
        "Orla brought the board and its list outside."
        :after #("crack-idea")
        :reveal #(#(board.id stand) #(sheet board.id))
        :pattern "ask ?thing to bring the board")
      (Beat "near-view" "read-near" asha.id
        "Asha bends close to the stand. ‘It's a pencil line,’ she says. ‘It goes right down the board.’ You can see a dark stroke beside the raised fold, but the fold hides its upper end. Orla touches neither paper nor board. ‘Maybe,’ she says softly. ‘I'd like another view before I try to wipe anything.’ Asha straightens, looking less certain."
        "Asha thought the dark stroke was a pencil line."
        :after #("bring-board")
        :pattern "read the near edge with ?thing")
      (Beat "dock-view" "compare-dock" dock.id
        "From Dock Leaf the red oval looks narrow against the stand. The dark stroke appears to meet the edge of the paper, although from here you can't see whether it is on the wood. Asha calls from Basin Edge, ‘It looked separate when I was close!’ You call back what you can see. A passing breeze moves the tip of her hair."
        "The view from Dock Leaf made the stroke and paper edge appear to meet."
        :after #("near-view")
        :pattern "compare the board from ?thing")
      (Beat "side-view" "try-side" asha.id
        "Back on Basin Edge, you step beside the stand instead of facing it. Asha joins you, her head tilted. From here a thin space shows beneath the raised fold, and the dark stroke begins just beyond it. ‘Oh,’ she says. ‘It could be a shadow.’ Orla asks you both to keep watching while Asha tries the edge."
        "The side view revealed a space under the raised fold."
        :after #("dock-view")
        :pattern "try the side view with ?thing")
      (Beat "lift-edge" "lift-edge" asha.id
        "Asha lifts only the folded edge with one finger. The dark stroke slides across the red face. She lets the edge settle, and the stroke returns. ‘I was wrong. It isn't pencil,’ she says, bright with surprise. Orla smiles. ‘No crack either.’ The list stays tucked under the trim; neither the sheet nor the board has changed places."
        "Asha moved the fold and saw its shadow move."
        :after #("side-view")
        :pattern "test the fold with ?thing")
      (Beat "compare-plans" "weigh-plans" orla.id
        "Orla holds out a hand toward the tray and then toward the low stool. ‘We could take the list off and set it beside the board. Or I could tilt the whole board toward the light, with the list still on it.’ Asha likes having the list close to the board. Orla wants the face easy to see. She asks which you would try."
        "Orla offered two different ways to make the view better."
        :after #("lift-edge")
        :pattern "weigh the two plans with ?thing")

      (Beat "choose-clear" "choose-clear" orla.id
        "You suggest clearing the board and resting the list beside it. Orla nods. ‘Then we can see the whole face, and the list will still be close.’ Asha points to the empty tray. ‘I'd fold that edge down first. It keeps getting in the way.’ Orla agrees to free the paper for you. For now it remains on the board."
        "You chose the tray plan; the list has not moved."
        :after #("compare-plans") :group "leaf-edge-choice"
        :pattern "choose to clear the board with ?thing")
      (Beat "accept-sheet" "accept-sheet" orla.id
        "Orla eases the paper from under the gray trim and passes it to you. The board stays on the high stand. Without the sheet, its plain red face is clear, and the dark stroke is gone. Asha leans in, then laughs. ‘I was going to look for a pencil mark there.’ Orla points to the tray, leaving the paper in your hands."
        "Orla handed you the list, leaving the board clear."
        :after #("choose-clear")
        :reveal #(#(sheet "pack"))
        :pattern "receive the list from ?thing")
      (Beat "fold-sheet" "fold-sheet" asha.id
        "You press the raised fold down with your thumb while Asha holds one corner steady. The paper gives a dry little crackle. ‘That's better,’ she says, running a finger along the fold without covering the writing. You still hold the list. From the stand, Orla can see the board's whole face and does not reach for a cloth."
        "You flattened the raised fold while holding the list."
        :after #("accept-sheet") :carry #(sheet)
        :pattern "flatten the fold with ?thing")
      (Beat "rest-sheet" "rest-sheet" asha.id
        "You set the list on the tray beside the stand. Asha turns the tray a little so the writing faces the path; the paper stays where you put it. ‘Now I can read it and see the board,’ she says. Orla looks from one to the other. The red face is uncovered, and the flattened fold lies on the tray."
        "You placed the list on the tray beside the board."
        :after #("fold-sheet") :carry #(sheet)
        :reveal #(#(sheet tray))
        :pattern "rest the list beside ?thing")
      (Beat "tray-end" "finish-tray" orla.id
        "Orla reads across the uncovered board and then down at the list. ‘I can tell which is which now,’ she says. Asha traces a line of writing in the air above the tray, careful not to move the paper. A breeze touches its corner, but the sheet stays flat. Orla leaves the board on the stand and the list beside it."
        "The board remains on the high stand and the list on the tray."
        :after #("rest-sheet")
        :pattern "finish beside the tray with ?thing")

      (Beat "choose-tilt" "choose-tilt" orla.id
        "You suggest keeping the list with the board and changing its angle. Asha smiles. ‘Yes. I want them together.’ Orla tests the low stool with her hand. ‘I can move the board there and lean it toward the light. Then you can check it from Dock Leaf again.’ She has not moved the board yet, and the list is still tucked under the trim."
        "You chose the tilt plan; the board has not moved."
        :after #("compare-plans") :group "leaf-edge-choice"
        :pattern "choose to tilt the board with ?thing")
      (Beat "tilt-board" "tilt-board" orla.id
        "Orla lifts the board from the high stand and settles it at an angle on the low stool. The list stays tucked under the gray trim. As the face turns toward the light, the dark stroke shortens and slips away from the open red area. Asha crouches. ‘It's still the same fold,’ she says. Orla lets go only when the board is steady."
        "Orla moved the board to the low stool and tilted it."
        :after #("choose-tilt")
        :reveal #(#(board.id stool))
        :pattern "ask ?thing to tilt the board")
      (Beat "tilt-dock" "check-tilt" dock.id
        "You return to Dock Leaf and look across the junction. The board is lower now, but its red face is easy to pick out above the stool. The list is still on it, and you cannot see the dark stroke in the open area beside the paper. You call this back to Asha. ‘Keep looking while I wave,’ she calls, and lifts one hand."
        "From Dock Leaf you checked the board in its new position."
        :after #("tilt-board")
        :pattern "check the tilted board from ?thing")
      (Beat "tilt-near" "read-tilt" asha.id
        "Back beside the stool, you and Asha compare the view up close. She points to the same raised fold, then to the clear red area beside it. ‘The fold didn't go away. The board turned,’ she says. Orla nods. Asha can read the list without taking it off, and the open part of the board is no longer crossed by the dark stroke."
        "Asha checked the fold and the clear area from nearby."
        :after #("tilt-dock")
        :pattern "read the tilted face with ?thing")
      (Beat "tilt-end" "finish-tilt" orla.id
        "Orla gives the stool a light tap; the board stays steady. ‘That's the view I wanted,’ she says. Asha stands beside it and reads the list, then looks up toward Dock Leaf. She waves once more, this time at you. Orla leaves the board tilted on the low stool, with the list still tucked beneath its trim."
        "The tilted board and its list remain together on the stool."
        :after #("tilt-near")
        :pattern "finish beside the stool with ?thing")

      (Beat "window-memory" "recall-window" asha.id
        "Asha looks toward the glass. ‘When we first tried, I could see the dark bit, but I couldn't tell where it began. Your shape kept crossing it too.’ She lifts a hand to show how she moved her head at the window. ‘I thought a closer look would settle it. Then I was sure it was pencil, and that was wrong.’"
        "Asha recalled the uncertain view through the window."
        :after #("lift-edge")
        :pattern "recall the window with ?thing")
      (Beat "board-detail" "ask-board" orla.id
        "Orla describes the board she brought out: small and light, red with gray trim, and plain on both sides. ‘It's for the store list,’ she says. ‘The store keeps it on a hook. I wanted to see that dark line before I did anything to the face.’ She rubs her thumb against her own sleeve, not against the wood."
        "Orla described the store board and why she wanted another look."
        :after #("bring-board")
        :pattern "ask ?thing about the board")
      (Beat "fold-memory" "recall-fold" asha.id
        "Asha holds up one finger. ‘When I lifted the fold, the dark line moved with it. I let go and it came back. That's when I knew it wasn't a pencil line.’ She makes the small movement again in the air. ‘From the front I couldn't see the space under the paper. From the side, I could.’"
        "Asha recalled what the fold test showed."
        :after #("lift-edge")
        :pattern "recall the fold with ?thing")
      (Beat "hook-talk" "ask-hook" orla.id
        "‘The board has a hook at the store,’ Orla says. ‘I brought it outside because we couldn't make out that detail through the glass. I can deal with the board when we're finished here.’ Asha asks whether the list can stay close while they read. ‘That's what we're working out,’ Orla says, with a quick smile."
        "Orla explained why she brought the board outside."
        :after #("bring-board")
        :pattern "ask ?thing about the hook")
    )
    :rooms [basin.id dock.id store.id]
    :closed [store.id]
    :cast {orla.id basin.id asha.id basin.id}
    :props {board.id store.id
            stand basin.id
            stool basin.id
            tray basin.id
            sheet None}
    :local {
      stand (Entity "feature" "high stand" #("stand")
              "A small stand beside the junction, high enough to hold the board.")
      stool (Entity "feature" "low stool" #("stool")
              "A low, steady stool with room for the small board.")
      tray (Entity "feature" "paper tray" #("tray")
              "A shallow tray beside the stand, with room for a sheet of paper.")
      sheet (Entity "item" "list sheet" #("list" "sheet" "paper")
              "A paper list with a fold along one edge.")}
    :details {
      basin.id "Basin Edge is paved. The store window faces the street near the Dock Leaf junction."
      dock.id "Dock Leaf joins Basin Edge. From here you can look across the junction toward the store."
      store.id "The store is closed. Its wide window faces Basin Edge."
      board.id "The store's small oval board is red wood with gray trim and plain faces."
      orla.id "Orla Finn speaks softly. Her gray hair is woven together."
      asha.id "Asha Finn has a bright voice and a quick smile."}
    :aliases {orla.id #("orla")
              asha.id #("asha")
              board.id #("board" "inventory board")
              store.id #("store" "food store")}
    :fixtures [board.id stand stool tray sheet]
    :open-holders {stand "on" stool "on" tray "on" board.id "on"}
    :answers {
      "where is the board" board-place
      "where is the list" sheet-place
      "what is the dark line" line-state
      "what did asha see" asha-memory
      "what has orla chosen" plan-state
      "where am i looking from" view-place}
    :village v))

(setv common
  #("try the window with asha"
    "suggest a crack to orla"
    "where is the board"
    "where is the list"
    "ask orla to bring the board"
    "where is the board"
    "where is the list"
    "read the near edge with asha"
    "where am i looking from"
    "go to dock leaf"
    "where am i looking from"
    "compare the board from dock leaf"
    "where am i looking from"
    "go to basin edge"
    "where am i looking from"
    "try the side view with asha"
    "test the fold with asha"
    "weigh the two plans with orla"))

(setv clear-route
  #("choose to clear the board with orla"
    "where is the list"
    "receive the list from orla"
    "where is the list"
    "flatten the fold with asha"
    "where is the list"
    "rest the list beside asha"
    "where is the list"
    "finish beside the tray with orla"))

(setv tilt-route
  #("choose to tilt the board with orla"
    "where is the board"
    "ask orla to tilt the board"
    "where is the board"
    "where am i looking from"
    "go to dock leaf"
    "where am i looking from"
    "check the tilted board from dock leaf"
    "where am i looking from"
    "go to basin edge"
    "where am i looking from"
    "read the tilted face with asha"
    "finish beside the stool with orla"))

(setv walkthroughs
  {"tray-end" (+ common clear-route)
   "tilt-end" (+ common tilt-route)})

(setv optional-walkthroughs
  {"tray-end"
   (+ common
      #("recall the window with asha"
        "ask orla about the board"
        "recall the fold with asha"
        "ask orla about the hook"
        "what did asha see"
        "what is the dark line")
      clear-route)})
