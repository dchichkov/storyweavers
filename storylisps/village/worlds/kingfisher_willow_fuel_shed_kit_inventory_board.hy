"Liv's Board and the Two Doors"
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      board (v.fact "willow-fuel-shed-kit-inventory-board")
      shed (v.fact "willow-fuel-shed")
      street (v.fact "willow-run")
      road (v.fact "leat-road")
      liv (v.fact "liv-aster")
      mo (v.fact "mo-aster")
      vik (v.fact "vik-crow"))

(assert (and (= (board.one "owner") shed.id)
             (= (board.one "kept-at") shed.id)))
(assert (and (board.allowed? "shift" liv.id)
             (board.allowed? "take" liv.id)
             (= (board.attribute "base") "wood")
             (= (get board.fields "slot") "hook")))
(assert (and (= (get shed.fields "access") "staff")
             (= (shed.one "street") street.id)))
(assert (and (= (street.attribute "access") "open")
             (in road.id (street.targets "joins"))
             (in street.id (road.targets "joins"))))
(assert (and (= (get liv.fields "pronouns") "she")
             (= (get mo.fields "pronouns") "they")
             (= (get vik.fields "pronouns") "he")
             (in liv.id (mo.targets "parent"))
             (in liv.id (vik.targets "neighbor"))))

(setv entry-room street.id
      anchor-facts #("willow-fuel-shed-kit-inventory-board"
                     "willow-fuel-shed" "willow-run" "leat-road"
                     "liv-aster" "mo-aster" "vik-crow")
      tray "willow-door-tray"
      stand "willow-door-stand"
      map-sheet "willow-door-paper-map"
      inside-square "willow-door-inside-square"
      outside-square "willow-door-outside-square"
      marker "willow-door-red-marker"
      card "willow-door-word-card")

(defn board-place [w]
  (at-item w board.id))

(defn marker-place [w]
  (at-item w marker))

(defn card-place [w]
  (at-item w card))

(defn intended-meaning [w]
  (cond
    (in "liv-meaning" w.story)
      "Liv meant the hook inside the shed when she said by the door. She has since heard another possible meaning."
    (in "hear-words" w.story)
      "Liv has not yet explained which side of the door she meant."
    True
      "Liv has not yet repeated the instruction for you."))

(defn readings [w]
  (cond
    (in "outside-reading" w.story)
      "You have shown both readings on the paper map: the inside hook first, then the outside stand."
    (in "inside-reading" w.story)
      "You have shown the inside hook on the paper map. The outside reading has not yet been shown."
    (in "liv-meaning" w.story)
      "Liv has explained her meaning, but neither reading has been shown on the paper map yet."
    True
      "The two readings have not yet been shown on the paper map."))

(defn chosen-plan [w]
  (cond
    (in "inside-return" w.story)
      "Liv has returned the board to the shed and its hook."
    (in "inside-lift" w.story)
      "Liv is holding the board for the trip to the inside hook."
    (in "inside-choice" w.story)
      "You suggested the inside hook. Liv has not moved the board for that choice yet."
    (in "outside-card" w.story)
      "The board is on the outside stand, with Vik's word card on it."
    (in "outside-place" w.story)
      "Liv has placed the board on the outside stand. Vik's word card is not on it yet."
    (in "outside-choice" w.story)
      "You suggested the outside stand. Liv has not moved the board for that choice yet."
    (in "compare-readings" w.story)
      "Both readings have been compared. You have not suggested a place yet."
    True
      "There is no suggestion yet."))

(defn first-attempt [w]
  (cond
    (in "set-board" w.story)
      "Your first attempt failed when the board was held edge-on. Liv then set it on the tray."
    (in "try-reading" w.story)
      "Your first attempt failed: Liv was holding the board edge-on, so you could not read its face."
    True
      "You have not yet tried to read the board."))

(setv story-type
  (connected-story
    "Liv's Board and the Two Doors"
    street.id
    "A red edge gleams in Liv's hand outside Willow Fuel Shed. Vik points at a little stand; Liv turns toward him, and the board's face disappears from your view. ‘That's not where I meant,’ she says. Mo has a sheet of paper ready and a question in their eyes. A small instruction has suddenly become a problem with two answers."
    "Help the three neighbors show both meanings, then suggest where Liv should put the board."
    {"inside-end" #("board-inside" "The board is back on its hook inside. The paper map stays outside with the two readings still there to talk about.")
     "outside-end" #("board-outside" "The board stands outside for a short time, with a card that says exactly where Liv wants it returned.")}
    #((Beat "try-reading" "try-reading" liv.id
        "You lean to read the board, but Liv is holding it edge-on, close against her coat. You can see the red edge, not the face. ‘Oh,’ she says, turning her head rather than the board. ‘Vik pointed outside, and I followed his hand. I thought he knew which side I meant.’ Mo raises the paper. ‘I don't,’ they say."
        "The first attempt to read the board failed while Liv held it edge-on."
        :pattern "try reading with ?thing")
      (Beat "set-board" "set-board" liv.id
        "Liv sets the board flat on the little tray beside her. Its red wood is dull, with gray trim and a rounded edge; the plain face is easy to see in the soft light. ‘There. Now we can talk without my arm getting in the way.’ Vik lets his pointing hand fall. The board has actually moved; nobody has yet chosen its next place."
        "Liv moved the board from her hand onto the tray."
        :after #("try-reading")
        :reveal #(#(board.id tray))
        :pattern "set the board out with ?thing")
      (Beat "hear-words" "hear-words" vik.id
        "Vik repeats Liv's instruction in his low voice: ‘Put the board by the door.’ He points to the stand outside. ‘That was the door I could see, so I thought she meant here.’ Liv looks at the stand, then at the shed. Mo draws a line down the paper with one finger. ‘But a door has two sides,’ they say."
        "Vik repeated the instruction and showed his first reading."
        :after #("set-board")
        :pattern "hear the words from ?thing")
      (Beat "liv-meaning" "liv-meaning" liv.id
        "‘I meant the hook just inside,’ Liv says. ‘I was thinking about where the board is kept, not about what Vik could see from the street.’ She smiles at him. ‘Your stand is by the door too. I should have said inside.’ Vik looks at the tray. ‘Good thing you didn't hand it to me before we asked.’"
        "Liv explained that she meant the hook inside."
        :after #("hear-words")
        :pattern "ask ?thing what she meant")
      (Beat "inside-reading" "inside-reading" mo.id
        "Mo spreads their paper map on a clear patch. One square is inside the line for the door; one is outside. At your suggestion, they let you slide the little red paper marker onto the inside square. ‘The hook side,’ they say, pressing the paper flat. Liv nods. The marker stands for the board; the real board remains on the tray."
        "The visitor showed the inside reading with the paper marker."
        :after #("liv-meaning")
        :reveal #(#(marker inside-square))
        :pattern "show the inside reading with ?thing")
      (Beat "outside-reading" "outside-reading" mo.id
        "You slide the same red marker across the drawn door line to the outside square. Mo watches it stop. ‘Now it's by the door again,’ they say, ‘but it's not on the hook.’ Vik gives a short laugh. ‘That's where my hand went.’ The paper makes his mistake easy to see, and the real board is still on the tray."
        "The visitor showed the outside reading with the same marker."
        :after #("inside-reading")
        :reveal #(#(marker outside-square))
        :pattern "show the outside reading with ?thing")
      (Beat "compare-readings" "compare-readings" liv.id
        "Liv studies both squares. ‘For putting it away, the inside hook is better. But if we want a short time to see the board together, the outside stand would do.’ Vik wants the words on his card to make the return clear; Mo wants the map to stay where everyone can see it. Liv asks you which purpose to choose now."
        "Liv compared putting the board away with showing it outside."
        :after #("outside-reading")
        :pattern "compare the readings with ?thing")
      (Beat "mo-map" "mo-map" mo.id
        "Mo taps the line on their paper. ‘This is the door when it's shut. The squares don't move when it opens.’ They turn the sheet a little so you can see both sides without standing over it. ‘I made the red bit small because the real board wouldn't fit on my paper.’ Their smile arrives a moment after the words."
        "Mo explained the paper map and its small marker."
        :after #("set-board")
        :pattern "ask ?thing about the paper map")
      (Beat "vik-card" "vik-card" vik.id
        "Vik takes a small card from his pocket and holds it between two fingers. ‘I like words that say which place,’ he says. ‘I could write inside hook on this, if we need a reminder after looking at the board.’ He puts the card back in his pocket for now. His first guess about the instruction is not what Liv meant."
        "Vik offered a card for a clear return instruction."
        :after #("hear-words")
        :pattern "ask ?thing about clear words")
      (Beat "liv-board" "liv-board" liv.id
        "Liv traces an oval in the air, without touching the board. ‘It's light enough for my hand, and the edge is round. The board belongs to the shed and is kept on its hook.’ She likes the plain face because it is easy to see. ‘I can move it myself while we decide what we want to do with it.’"
        "Liv described the shed's light wooden board and its hook."
        :after #("set-board")
        :pattern "ask ?thing about the board")
      (Beat "mo-guess" "mo-guess" mo.id
        "‘I thought by meant beside,’ Mo says. They hold two fingers close together, then put one finger on each side of the door line. ‘Those are both beside.’ They look at Vik to see whether he agrees. He nods, and Mo moves their fingers apart again. ‘It isn't a very big word for a choice this big.’"
        "Mo explained why both sides can seem to be beside the door."
        :after #("hear-words")
        :pattern "ask ?thing about beside")
      (Beat "vik-mistake" "vik-mistake" vik.id
        "Vik rubs his chin. ‘I pointed before I asked. I could see the stand and I couldn't see the hook, so the stand felt like the only place.’ He glances at Liv. ‘That was my guess, not something she said.’ Liv gives him a quick smile. Mo says, very softly, ‘The hook didn't have a chance to point.’"
        "Vik explained how his view led to his mistaken guess."
        :after #("liv-meaning")
        :pattern "ask ?thing about his guess")
      (Beat "liv-purpose" "liv-purpose" liv.id
        "‘The two places can both be useful,’ Liv says. ‘The hook is where the board is kept. The stand gives us a little time to see it together outside.’ She looks toward Mo's paper. ‘I don't want a visitor to have to guess which job I mean. Tell me the job as well as the place, and I'll know what you're asking.’"
        "Liv explained the different uses of the hook and stand."
        :after #("compare-readings")
        :pattern "ask ?thing about the two jobs")
      (Beat "inside-choice" "inside-choice" liv.id
        "You suggest putting the board away on its inside hook now. Liv considers the tray, then nods. ‘We'll finish looking at it here another day. Say inside hook, not just by the door.’ Vik puts his card away; he can keep it for another use. The suggestion has not moved the board. Liv reaches toward it but waits for you to speak."
        "The visitor suggested the inside hook; the board has not moved."
        :after #("compare-readings") :group "door-choice"
        :pattern "recommend the inside hook to ?thing")
      (Beat "inside-lift" "inside-lift" liv.id
        "At your word, Liv lifts the board off the tray and holds it by its rounded edge. The tray is empty. Mo follows the movement with a finger on the map, stopping at the inside square, but leaves the red paper marker where it is. ‘I'll take the real one in,’ Liv says. Vik steps aside to give her room."
        "Liv lifted the actual board from the tray and holds it."
        :after #("inside-choice")
        :reveal #(#(board.id liv.id))
        :pattern "lift the board with ?thing")
      (Beat "inside-return" "inside-return" liv.id
        "Liv carries the board through the shed door herself. You and the others wait on the street. There is a small sound from inside, then she comes back with empty hands. ‘On the hook,’ she says, and pulls the door shut. The board is no longer on the tray or visible outside; Mo's paper marker still shows the other reading."
        "Liv returned the board to its hook inside the shed."
        :after #("inside-lift")
        :reveal #(#(board.id shed.id))
        :pattern "return the board with ?thing")
      (Beat "inside-end" "inside-end" mo.id
        "Mo looks from the empty tray to the paper map. ‘The little board stayed outside,’ they say, pointing at the red marker. Liv tells them they can keep the map for a while. Vik folds his unused card and slips it into his pocket. Mo leans close to the drawn door and says quietly, ‘This hook doesn't need a key, anyway.’"
        "The board is inside; Mo keeps the paper map outside."
        :after #("inside-return")
        :pattern "finish the inside plan with ?thing")
      (Beat "outside-choice" "outside-choice" liv.id
        "You suggest a short time on the outside stand so the three of them can see the board together. Liv agrees, provided the card says where it goes afterward. ‘Outside stand now, inside hook later,’ she says. Vik takes out his card. The board is still on the tray; agreeing to a place has not put it there."
        "The visitor suggested the outside stand; the board has not moved."
        :after #("compare-readings") :group "door-choice"
        :pattern "recommend the outside stand to ?thing")
      (Beat "outside-place" "outside-place" liv.id
        "Liv lifts the board from the tray and sets it flat on the little stand outside the shed. The tray is empty, and the red board can be seen from the street. Vik holds his card ready, but has not put it on the board. Mo checks their outside square and says, ‘That one is the same side as us.’"
        "Liv moved the actual board from the tray to the outside stand."
        :after #("outside-choice")
        :reveal #(#(board.id stand))
        :pattern "place the board outside with ?thing")
      (Beat "outside-card" "outside-card" vik.id
        "Vik writes ‘inside hook later’ on his card. You set it on the board where the words can be read without covering the whole face. ‘That's much better than my finger,’ he says. Liv reads the card aloud and nods. Mo keeps the paper map open, with the red marker on the outside square, beside the real outside view."
        "The visitor placed Vik's return card on the board."
        :after #("outside-place")
        :reveal #(#(card board.id))
        :pattern "set the word card with ?thing")
      (Beat "outside-end" "outside-end" mo.id
        "Mo stands back to see the board and the card together. ‘Now is outside and later is inside,’ they say. Liv agrees to return the board to its hook after their short look; for now it stays on the stand. Vik folds his hands instead of pointing. Mo gives him a quick smile. ‘Your fingers can have a rest.’"
        "The board remains outside with a clear card for its return."
        :after #("outside-card")
        :pattern "finish the outside plan with ?thing"))
    :rooms [street.id road.id shed.id]
    :closed [shed.id]
    :cast {liv.id street.id mo.id street.id vik.id street.id}
    :props {board.id liv.id
            tray street.id
            stand street.id
            map-sheet street.id
            inside-square map-sheet
            outside-square map-sheet
            marker map-sheet
            card vik.id}
    :local {tray (Entity "feature" "the little tray" #("tray")
                   "A small, clear tray beside the shed.")
            stand (Entity "feature" "the outside stand" #("stand")
                    "A low stand outside the shed door.")
            map-sheet (Entity "feature" "the paper map" #("map" "paper")
                        "Mo's paper has a door line and a square on each side.")
            inside-square (Entity "feature" "the inside square" #("inside square")
                            "A square on the inside of the drawn door line.")
            outside-square (Entity "feature" "the outside square" #("outside square")
                             "A square on the outside of the drawn door line.")
            marker (Entity "feature" "the red paper marker" #("marker" "red marker")
                     "A small red paper piece for showing the board's place on the map.")
            card (Entity "feature" "Vik's word card" #("card" "word card")
                   "A small card for a clear instruction.")}
    :details {board.id "A small, light, red wooden board with gray trim and a rounded edge. Its face and back are plain."}
    :aliases {liv.id #("liv") mo.id #("mo") vik.id #("vik")
              board.id #("board" "inventory board")}
    :fixtures [board.id tray stand map-sheet inside-square outside-square marker card]
    :open-holders {tray "on" stand "on" map-sheet "on"
                   inside-square "on" outside-square "on" board.id "on"}
    :answers {"where is the board" board-place
              "where is the marker" marker-place
              "where is the card" card-place
              "what did liv mean" intended-meaning
              "which readings have been shown" readings
              "what is the plan" chosen-plan
              "what happened when i tried to read" first-attempt}
    :village v))

(setv board-question #("where is the board?")
      marker-question #("where is the marker?")
      common
      (+ #("try reading with liv")
         board-question
         #("set the board out with liv")
         board-question
         #("hear the words from vik"
           "ask liv what she meant")
         marker-question
         #("show the inside reading with mo")
         marker-question
         #("show the outside reading with mo")
         marker-question
         #("compare the readings with liv"))
      inside-route
      (+ board-question
         #("recommend the inside hook to liv")
         board-question
         #("lift the board with liv")
         board-question
         #("return the board with liv")
         board-question
         #("finish the inside plan with mo"))
      outside-route
      (+ board-question
         #("recommend the outside stand to liv")
         board-question
         #("place the board outside with liv")
         board-question
         #("where is the card?"
           "set the word card with vik"
           "where is the card?"
           "finish the outside plan with mo"))
      extra
      #("ask mo about the paper map"
        "ask vik about clear words"
        "ask liv about the board"
        "ask mo about beside"
        "ask vik about his guess"
        "ask liv about the two jobs"
        "what did liv mean?"
        "which readings have been shown?"
        "what is the plan?"))

(setv walkthroughs
  {"inside-end" (+ common inside-route)
   "outside-end" (+ common outside-route)}
  optional-walkthroughs
  {"inside-end" (+ common extra inside-route)
   "outside-end" (+ common extra outside-route)})
