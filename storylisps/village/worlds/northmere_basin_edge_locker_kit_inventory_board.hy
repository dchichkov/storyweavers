"An afternoon remembered at the locker."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      board (v.fact "basin-edge-locker-kit-inventory-board")
      locker (v.fact "basin-edge-locker")
      road (v.fact "mirror-turn")
      kim (v.fact "kim-ross")
      aled (v.fact "aled-pond")
      gita (v.fact "gita-sen")
      ledge "afternoon-slip-ledge"
      stand "afternoon-board-stand"
      slip "afternoon-mat-slip")

(assert (= (board.attribute "base") "wood"))
(assert (= (board.one "owner") locker.id))
(assert (board.allowed? "shift" kim.id))
(assert (= (locker.one "street") road.id))
(assert (= (get kim.fields "pronouns") "they"))

(setv entry-room road.id
      anchor-facts #("basin-edge-locker-kit-inventory-board"
                     "basin-edge-locker" "mirror-turn"
                     "kim-ross" "aled-pond" "gita-sen"))

(defn slip-place [w]
  (at-item w slip))

(defn board-place [w]
  (at-item w board.id))

(defn afternoon-evidence [w]
  (cond
    (in "read-slip" w.story)
      "The slip says one mat went out and one stayed. Gita says she wrote it that afternoon. The blank board doesn't say how many went out."
    (in "turn-slip" w.story)
      "The writing is visible, but Gita hasn't yet read it aloud."
    (in "hear-gita" w.story)
      "Gita remembers one mat going out; Aled remembers two. The slip hasn't been read yet."
    True
      "Aled remembers two mats going out. Gita hasn't yet told you what she remembers."))

(defn telling-state [w]
  (cond
    (in "tell-count" w.story)
      "You told Kim what the slip says: one mat went out and one stayed."
    (in "tell-memory" w.story)
      "You told Kim that Aled remembers two mats going out, and that the slip says otherwise."
    (in "choose-count" w.story)
      "You chose to tell Kim the count on the slip; you haven't told them yet."
    (in "choose-memory" w.story)
      "You chose to tell Kim about Aled's memory; you haven't told them yet."
    True
      "You haven't chosen what to tell Kim."))

(defn wait-state [w]
  (if (in "return-board" w.story)
    "Kim returned the board to its hook. The next inventory count will have to wait until they bring it out again."
    "Kim hasn't returned the board to its hook during this visit."))

(setv story-type
  (connected-story
    "The Slip That Said One"
    road.id
    "Aled stops on Mirror Turn with a folded slip in his hand. ‘Two mats went out that afternoon,’ he says. Gita turns so quickly that her pouch swings. ‘One,’ she says. Kim looks from one friend to the other. ‘I was going to count the kit. Which of you should I listen to?’"
    "Find what the slip can show, then decide what to tell Kim."
    {"count-end" #("count-visible" "The slip stays in view on the ledge, and the board is ready beside it.")
     "memory-end" #("memory-private" "Gita keeps the slip, and Kim's board is back inside.")}
    #(
      (Beat "hear-aled" "hear-aled" aled.id
        "Aled opens his hand to show you the slip, but a little breeze catches it. He reaches too late. It lands on the low ledge, blank side up. ‘I thought I had it,’ he says, his quiet voice suddenly sharp. He remembers carrying two mats away, though he can't remember what was left behind."
        "Aled dropped the slip on the ledge and described his memory."
        :reveal #(#(slip ledge))
        :pattern "hear the afternoon from ?thing")

      (Beat "hear-gita" "hear-gita" gita.id
        "Gita leans toward the ledge but doesn't turn the paper yet. ‘I remember one going out,’ she says. ‘Aled had his arms full, and I stayed to count what was left.’ She smiles at him. ‘Full arms can make one thing feel like two.’ Aled smiles back, though he still looks doubtful."
        "Gita remembered one mat going out."
        :after #("hear-aled")
        :pattern "hear the other memory from ?thing")

      (Beat "ask-board" "ask-board" kim.id
        "Kim points toward the locker. ‘The small inventory board is kept inside, on its hook. I can bring it out and set it here while we look at the slip.’ They want to make a fresh count afterward. Aled asks if the board can settle the old count; Kim says they should look first."
        "Kim offered to bring out the inventory board."
        :after #("hear-gita")
        :pattern "ask ?thing about the inventory board")

      (Beat "bring-board" "bring-board" kim.id
        "Kim goes into the locker and returns with the small red board. Its rounded wooden edge rests on their palm. They set it on the low stand beside the ledge, where all three can see it. ‘The board is ready for a list,’ Kim says. Its plain face has no writing on it now."
        "Kim brought the board outside and set it on the stand."
        :after #("ask-board")
        :reveal #(#(board.id stand))
        :pattern "ask ?thing to bring the board")

      (Beat "turn-slip" "turn-slip" aled.id
        "You ask Aled to turn the slip. He lifts it by a corner and lays it writing side up on the board. ‘There,’ he says. The paper is small enough to leave the red edge showing all around it. Gita bends close, shading the writing with her hand. Kim waits for her to read."
        "Aled turned the slip and placed it on the board."
        :after #("bring-board")
        :reveal #(#(slip board.id))
        :pattern "ask ?thing to turn the slip")

      (Beat "read-slip" "read-slip" gita.id
        "‘One mat out, one mat left,’ Gita reads. Below that is the afternoon's date. She touches the edge of the paper. ‘I wrote this when we finished. I didn't write who carried it.’ Aled draws a breath. ‘So I may have carried one and seen the other before we left.’"
        "Gita read her dated note: one mat out and one left."
        :after #("turn-slip")
        :pattern "ask ?thing to read the slip")

      (Beat "weigh-evidence" "weigh-evidence" kim.id
        "Kim looks at the blank board, then at Gita's writing. ‘The board doesn't give us the old count. The slip does, if Gita wrote it at the time.’ Gita nods. Aled asks you not to make him sound certain when he wasn't. Kim needs a short answer before starting the new count."
        "Kim distinguished the note from the blank board."
        :after #("read-slip")
        :pattern "weigh the evidence with ?thing")

      (Beat "choose-count" "choose-count" kim.id
        "You tell Kim you want to pass on the count written on the slip. ‘Good,’ they say. ‘Let me hear the words in a moment.’ Gita suggests leaving the paper where it can be read again. Aled agrees, and points to the ledge. The slip remains on the board for now."
        "You chose to tell Kim the written count."
        :after #("weigh-evidence") :group "telling-choice"
        :pattern "choose the written count with ?thing")

      (Beat "move-slip" "move-slip" aled.id
        "At your request, Aled lifts the slip from the board and lays it writing side up on the ledge. He presses the corners flat with his fingers. The red board is clear for Kim's new list. ‘One out, one left,’ he says softly, trying the words as he looks at the paper."
        "Aled moved the slip to the ledge, leaving the board clear."
        :after #("choose-count")
        :reveal #(#(slip ledge))
        :pattern "ask ?thing to set the slip on the ledge")

      (Beat "tell-count" "tell-count" kim.id
        "You tell Kim that Gita's slip says one mat went out and one stayed. Kim reads it from the ledge and nods. ‘That's useful for the old afternoon. I'll still count what's here today.’ Aled watches Kim's finger follow the words. He no longer insists that both mats went out."
        "You told Kim the count recorded on the slip."
        :after #("move-slip")
        :pattern "tell the written count to ?thing")

      (Beat "count-end" "count-end" gita.id
        "Gita leaves the slip on the ledge so Kim can look at it again. She draws her hand away from the paper and gives Aled a quick smile. ‘You carried the mat. I carried the count.’ Kim turns the clear board toward the locker, ready to begin a new list."
        "The slip remains visible and the board remains outside."
        :after #("tell-count")
        :pattern "leave the count visible with ?thing")

      (Beat "choose-memory" "choose-memory" kim.id
        "You tell Kim you want to explain what Aled remembers as well as what the slip says. Gita looks at the paper. ‘Then I'd rather hold my note,’ she says. ‘You can tell Kim the words, but I don't want it left out here.’ The slip is still on the board."
        "You chose to tell Kim about Aled's memory and the slip."
        :after #("weigh-evidence") :group "telling-choice"
        :pattern "choose the remembered afternoon with ?thing")

      (Beat "give-slip" "give-slip" gita.id
        "You lift the slip from the board, fold it along its old crease, and hand it to Gita. She closes her fingers around it. ‘Thank you. I didn't know I'd mind until I saw it lying out.’ The board is clear again, but the writing is no longer visible to everyone."
        "Gita took and holds her folded slip."
        :after #("choose-memory")
        :reveal #(#(slip gita.id))
        :pattern "hand the folded slip to ?thing")

      (Beat "return-board" "return-board" kim.id
        "Kim reaches for the clear board. ‘I thought we'd finish the new count together, but I have to go now.’ They take it inside and return without it. The board is back on its hook; the count must wait until Kim can bring it out again. Gita's hand tightens around her slip."
        "Kim returned the board to its hook; the new count must wait."
        :after #("give-slip")
        :reveal #(#(board.id locker.id))
        :pattern "ask ?thing to return the board")

      (Beat "tell-memory" "tell-memory" kim.id
        "You tell Kim that Aled remembers two mats going out, but Gita's dated slip says one went out and one stayed. ‘I can hold both parts of that,’ Kim says. Aled lets out a slow breath. Gita keeps the folded slip in her hand; Kim doesn't ask to see it again."
        "You told Kim Aled's memory and the different written count."
        :after #("return-board")
        :pattern "tell the remembered afternoon to ?thing")

      (Beat "memory-end" "memory-end" aled.id
        "Aled looks at Gita rather than at the empty stand. ‘I was sure about my arms, not the number,’ he says. She laughs and holds up one finger. Kim smiles too, then looks toward the locker. They will need another moment to bring the board out before the new count can start."
        "Gita holds the slip; the board is inside and the count awaits Kim."
        :after #("tell-memory")
        :pattern "finish the remembered afternoon with ?thing")

      (Beat "ask-arms" "ask-arms" aled.id
        "Aled holds his arms in front of him as if the mat were still there. ‘I remember not being able to see my boots,’ he says. ‘I made a number out of that feeling. Gita remembered standing by the other mat, and I didn't remember her there until she said so.’"
        "Aled explained why his arms led him to remember two."
        :after #("hear-gita")
        :pattern "ask ?thing about his arms")

      (Beat "ask-writing" "ask-writing" gita.id
        "Gita rubs a thumb against her finger. ‘I wrote the slip while the afternoon was fresh. I wanted to know what was still there, not just what Aled carried away.’ She looks at him. ‘I'm glad you kept it, even if you did nearly let the wind have it.’"
        "Gita explained why she wrote the slip."
        :after #("read-slip")
        :pattern "ask ?thing why she wrote")
      )
    :rooms [road.id locker.id]
    :closed [locker.id]
    :cast {kim.id road.id aled.id road.id gita.id road.id}
    :props {board.id locker.id ledge road.id stand road.id slip aled.id}
    :local {ledge (Entity "feature" "the low ledge" #("ledge")
                    "A low, flat ledge beside the public way.")
            stand (Entity "feature" "the low stand" #("stand")
                    "A low stand with room for the small board.")
            slip (Entity "feature" "Gita's slip" #("slip" "paper")
                   "A small folded slip with writing on one side.")}
    :fixtures [board.id ledge stand slip]
    :open-holders {ledge "on" stand "on" board.id "on"}
    :aliases {kim.id #("kim") aled.id #("aled") gita.id #("gita")
              board.id #("inventory board" "board")}
    :answers {"where is the slip" slip-place
              "where is the inventory board" board-place
              "what does the evidence say" afternoon-evidence
              "what have i told kim" telling-state
              "what happened to the new count" wait-state}
    :village v))

(setv common #("hear the afternoon from aled"
               "hear the other memory from gita"
               "ask kim about the inventory board"
               "ask kim to bring the board"
               "ask aled to turn the slip"
               "ask gita to read the slip"
               "weigh the evidence with kim")
      count-route #("choose the written count with kim"
                    "ask aled to set the slip on the ledge"
                    "tell the written count to kim"
                    "leave the count visible with gita")
      memory-route #("choose the remembered afternoon with kim"
                     "hand the folded slip to gita"
                     "ask kim to return the board"
                     "tell the remembered afternoon to kim"
                     "finish the remembered afternoon with aled")
      walkthroughs {"count-end" (+ common count-route)
                    "memory-end" (+ common memory-route)}
      optional-walkthroughs
        {"count-end" (+ common
                        #("ask aled about his arms"
                          "ask gita why she wrote")
                        count-route)
         "memory-end" (+ common
                         #("ask aled about his arms"
                           "ask gita why she wrote")
                         memory-route)})
