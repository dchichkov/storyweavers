"The Button Beyond the Bend."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      folder (v.fact "vik-crow-receipt-folder")
      vik (v.fact "vik-crow")
      tara (v.fact "tara-crow")
      liv (v.fact "liv-aster")
      home (v.fact "kingfisher-25-willow-run")
      road (v.fact "willow-run")
      dock (v.fact "dock-end"))

(assert (and (= (folder.one "owner") vik.id)
             (folder.allowed? "shift" vik.id)))
(assert (and (= (folder.attribute "base") "card")
             (= (get home.fields "access") "family")))
(assert (and (= (get vik.fields "pronouns") "he")
             (= (get tara.fields "pronouns") "she")
             (= (get liv.fields "pronouns") "she")))
(assert (and (in liv.id (vik.targets "neighbor"))
             (= (road.attribute "access") "open")))
(assert (in dock.id (road.targets "joins")))

(setv entry-room road.id
      anchor-facts #("vik-crow-receipt-folder" "vik-crow" "tara-crow"
                     "liv-aster" "kingfisher-25-willow-run" "willow-run"
                     "dock-end")
      button "crow-game-button"
      start-stone "crow-game-start-stone"
      bend-stone "crow-game-bend-stone"
      far-stone "crow-game-far-stone"
      crate "crow-game-crate"
      card "crow-game-card")

(defn button-place [w]
  (at-item w button))

(defn folder-place [w]
  (at-item w folder.id))

(defn guess-state [w]
  (cond
    (in "test-guess" w.story)
      "Tara guessed another move forward. At the bend she found that she couldn't see where it would land."
    (in "move-bend" w.story)
      "Tara guessed that the button should go forward again, but she hasn't tested that guess."
    True
      "Tara hasn't yet made her guess about the middle."))

(defn plan-state [w]
  (cond
    (in "old-choice" w.story)
      "You chose to look for the old turn at Dock End."
    (in "new-choice" w.story)
      "You chose Tara's new turn on Willow Run."
    (in "find-card" w.story)
      "The card shows the ends but not the middle. Vik and Tara have two ways to continue."
    True
      "Vik wants to remember the middle of the game; Tara wants to keep playing."))

(defn card-state [w]
  (if (in "find-card" w.story)
    (+ "The card shows the start and the far end, with a gap between them. "
       (at-item w card))
    "Vik hasn't yet looked for the game card in his folder."))

(defn turn-state [w]
  (cond
    (in "read-mark" w.story)
      "At Dock End you saw an old arrow and the words one back before forward."
    (in "call-new" w.story)
      "Tara called the new turn: back to the start, then forward to the crate."
    (in "new-choice" w.story)
      "Tara's new turn has been chosen, but she hasn't called it yet."
    True
      "No turn has been read or called yet."))

(setv story-type
 (connected-story
  "The Button Beyond the Bend"
  road.id
  "A button clicks against a stone on Willow Run. Vik looks at it. ‘We had a game for this,’ he says, ‘but I've lost the middle.’ Tara wants a turn now. Liv, their neighbor, remembers a mark beyond the bend but can't see it from here. Vik has brought his green receipt folder outside, with a game card among his papers."
  "Find the old middle of the game, or make a new one with Tara."
  {"old-end" #("old-turn" "The button rests by the old mark at Dock End.")
   "new-end" #("new-turn" "The button rests on the crate beside Vik's folder.")}

  #((Beat "ask-game" "ask-game" vik.id
     "Vik holds his green folder against his coat and looks down at the button. ‘Start here, finish over there. I used to know what came between.’ Tara points toward the bend. ‘We could just try it.’ Liv smiles. ‘You can try, but the far end isn't visible from this side. I'll be interested to hear what you find.’"
     "Vik remembers the ends of the game but not its middle."
     :pattern "ask ?thing about the game")

    (Beat "move-bend" "move-bend" button
     "You slide the button from the start stone to the bend stone. It makes a small, dry sound against the paving. Tara crouches beside it. ‘Then forward again,’ she says, pointing past the bend. Vik opens his mouth, stops, and shakes his head. ‘That might be right. I don't remember enough to say.’"
     "The button moved from the start to the bend."
     :after #("ask-game")
     :reveal #(#(button bend-stone))
     :pattern "slide ?thing to the bend")

    (Beat "test-guess" "test-guess" tara.id
     "Tara follows her pointing finger to the bend and stops. The next part of the route is out of sight on Dock End; from here, she can't tell where another forward move would land. ‘Oh. I thought I could see the end,’ she says. She comes back without moving the button. Liv suggests looking for a better clue."
     "Tara found that her forward guess couldn't be checked from the bend."
     :after #("move-bend")
     :pattern "test the guess with ?thing")

    (Beat "ask-folder" "ask-folder" vik.id
     "Vik taps the folder. ‘My receipts live in here, but I put a little game card with them. I brought it out to check a receipt and forgot the card was there.’ The folder has a firm grip and rounded edges. He wants to keep the receipts together while he looks for the game."
     "Vik remembered a game card among his receipts."
     :after #("test-guess")
     :pattern "ask ?thing about the folder")

    (Beat "set-folder" "set-folder" vik.id
     "Vik sets his folder on the low crate beside the start stone. Its green card face lies flat in the soft light. He keeps one hand near the seam as a breeze crosses the street. ‘There,’ he says. ‘I can look without letting the papers go all over Willow Run.’ The button stays at the bend."
     "Vik set his folder on the crate."
     :after #("ask-folder")
     :reveal #(#(folder.id crate))
     :pattern "set the folder beside ?thing")

    (Beat "find-card" "find-card" vik.id
     "Vik opens the folder, finds a small card and sets it beside the folder on the crate. He closes the folder again. A start stone and a far stone are drawn on the card, but a pale gap lies between them. ‘The middle again,’ he says. Liv recalls an old arrow at Dock End. Tara offers to make a new turn instead."
     "Vik found the card; its middle is unclear."
     :after #("set-folder")
     :reveal #(#(card crate))
     :pattern "find the game card with ?thing")

    (Beat "ask-liv" "ask-liv" liv.id
     "Liv looks along the street toward the bend. ‘I remember seeing an arrow at the far end before today. I can't read it from here, and I wouldn't want you to take my memory for the words on it.’ She likes the old game, but she is curious about Tara's idea as well."
     "Liv separated her earlier sighting from what she can see here."
     :after #("test-guess")
     :pattern "ask ?thing about the arrow")

    (Beat "ask-tara" "ask-tara" tara.id
     "Tara rubs a finger over her palm. ‘I said forward because I wanted a quick turn. Then I went to the bend and found I couldn't see where forward went.’ She gives a short laugh. ‘Next time I'll check first. Or I'll make a turn I can see from here.’"
     "Tara described her guess and what she found."
     :after #("test-guess")
     :pattern "ask ?thing about her guess")

    (Beat "ask-vik-card" "ask-vik-card" vik.id
     "Vik points at the pale gap on the card. ‘I drew the ends because I thought the middle was easy to remember. That wasn't a very good plan.’ He smiles at Tara. ‘You were right to try it, even if your first guess didn't work. The card alone doesn't tell us the turn.’"
     "Vik explained the gap on his game card."
     :after #("find-card")
     :pattern "ask ?thing about the gap")

    (Beat "ask-liv-bend" "ask-liv-bend" liv.id
     "Liv points toward the bend, then lowers her hand. ‘Earlier I thought the arrow might be enough to help Vik remember. Then Tara went to look and found she couldn't see the far end from there.’ Liv lifts her shoulders a little. ‘I still remember the arrow, not the words beside it.’"
     "Liv described why her memory of the arrow is incomplete."
     :after #("test-guess")
     :pattern "discuss the bend with ?thing")

    (Beat "old-choice" "old-choice" vik.id
     "‘Let's try the old way,’ you say. Vik looks toward Dock End. ‘If the arrow is still there, perhaps it will tell us what to do at the bend.’ Tara agrees to wait by the button while you look. Choosing the old way hasn't moved it; it is still beside the bend stone."
     "You chose to look for the old turn."
     :after #("find-card")
     :group "game-choice"
     :pattern "choose the old way with ?thing")

    (Beat "read-mark" "read-mark" far-stone
     "Around the bend at Dock End, the far stone has a shallow arrow and small words cut beside it: ONE BACK BEFORE FORWARD. The letters are worn but readable. From here the start stone is out of sight. You remember the button at the bend and can take the words back to Vik and Tara."
     "You read the old turn at Dock End."
     :after #("old-choice")
     :pattern "read the old mark on ?thing")

    (Beat "old-back" "old-back" button
     "You tell Vik and Tara what the far stone says, then slide the button back from the bend to the start stone. ‘One back,’ Vik says, testing the words aloud. His face changes. ‘Yes. Then we take it forward to the far stone.’ Tara watches the button settle against the start stone."
     "You moved the button back for the old turn."
     :after #("read-mark")
     :reveal #(#(button start-stone))
     :pattern "slide ?thing back to the start")

    (Beat "old-lift" "old-lift" button
     "You lift the button from the start stone for the walk to Dock End. Vik calls after you, ‘That's the part I couldn't find!’ Tara says she wants to see the far stone herself later. For now she stays with Vik and Liv, while you carry the button around the bend."
     "You lifted the button to carry it to the far stone."
     :after #("old-back")
     :reveal #(#(button "pack"))
     :pattern "lift ?thing for the crossing")

    (Beat "old-end" "old-end" far-stone
     "You set the button beside the arrow at the far stone. It rests there in the light, beyond the bend that hid the mark from Willow Run. When you call back the last words of the turn, Vik's answer comes around the corner: ‘One back before forward. Now I remember.’"
     "You placed the button beside the old arrow."
     :after #("old-lift")
     :carry #(button)
     :reveal #(#(button far-stone))
     :pattern "set the button by ?thing")

    (Beat "new-choice" "new-choice" tara.id
     "‘Let's make a turn here,’ you say. Tara points between the start stone and the crate. ‘A short one, so we can see all of it.’ Vik nods, though he still wonders about the old arrow. The choice hasn't moved the button. It remains at the bend while Tara works out her call."
     "You chose to make Tara's new turn."
     :after #("find-card")
     :group "game-choice"
     :pattern "choose a new way with ?thing")

    (Beat "new-back" "new-back" button
     "At Tara's suggestion, you roll the button back from the bend to the start stone. It wobbles, then comes to rest against the stone. ‘That's the first part,’ she says. Liv leans down to see it. Vik looks from the button to the crate, waiting for Tara to call the next move."
     "You moved the button back for Tara's new game."
     :after #("new-choice")
     :reveal #(#(button start-stone))
     :pattern "roll ?thing back for the new game")

    (Beat "call-new" "call-new" tara.id
     "Tara calls, ‘Back to the start, then forward to the crate!’ She points to each place in turn. Liv follows her finger without having to go around the bend. Vik tries the words once in his low voice, then grins. ‘I can remember that middle. Let's see the button do it.’"
     "Tara called the new turn."
     :after #("new-back")
     :pattern "hear the new turn from ?thing")

    (Beat "new-forward" "new-forward" button
     "You slide the button forward and lift it onto the low crate, beside Vik's folder and the game card. Tara watches it settle. ‘That's the finish for this turn,’ she says. The button and both ends of the new route can be seen from where Liv stands. Vik keeps the folder closed."
     "You placed the button on the crate for the new turn."
     :after #("call-new")
     :reveal #(#(button crate))
     :pattern "slide ?thing to the crate")

    (Beat "new-end" "new-end" vik.id
     "Vik looks at the button on the crate and says Tara's words again, this time without stopping. ‘Back to the start, then forward to the crate.’ Tara gives him a quick smile. Liv asks whether she may have the next turn, and Vik moves aside to give her a view."
     "Vik repeated Tara's new turn."
     :after #("new-forward")
     :pattern "finish the new game with ?thing"))

  :rooms [road.id dock.id home.id]
  :closed [home.id]
  :cast {vik.id road.id tara.id road.id liv.id road.id}
  :props {folder.id vik.id
          button start-stone
          start-stone road.id
          bend-stone road.id
          far-stone dock.id
          crate road.id
          card None}
  :local {button (Entity "item" "the button" #("button")
                   "A small button used for the street game.")
          start-stone (Entity "feature" "the start stone" #("start stone")
                        "A stone marking the start of the game.")
          bend-stone (Entity "feature" "the bend stone" #("bend stone")
                       "A stone marking the bend in the street game.")
          far-stone (Entity "feature" "the far stone" #("far stone")
                      "A stone at Dock End with a shallow arrow and small words.")
          crate (Entity "feature" "the low crate" #("crate")
                  "A low crate with a flat top.")
          card (Entity "feature" "the game card" #("game card" "card")
                 "A small card showing a start stone, a gap and a far stone.")}
  :fixtures [folder.id button start-stone bend-stone far-stone crate card]
  :open-holders {start-stone "on" bend-stone "on" far-stone "on" crate "on"}
  :aliases {vik.id #("vik") tara.id #("tara") liv.id #("liv")
            folder.id #("folder" "receipt folder")}
  :answers {"what is the button position" button-place
            "what is the folder position" folder-place
            "what did tara guess" guess-state
            "what is the plan" plan-state
            "what does the card show" card-state
            "what is the turn" turn-state}
  :village v))

(setv common
 #("ask vik about the game"
   "what is the button position"
   "slide button to the bend"
   "what is the button position"
   "test the guess with tara"
   "ask vik about the folder"
   "what is the folder position"
   "set the folder beside vik"
   "what is the folder position"
   "what does the card show"
   "find the game card with vik"
   "what does the card show"))

(setv old-route
 #("choose the old way with vik"
   "go to dock end"
   "read the old mark on far stone"
   "go to willow run"
   "what is the button position"
   "slide button back to the start"
   "what is the button position"
   "lift button for the crossing"
   "what is the button position"
   "go to dock end"
   "set the button by far stone"))

(setv new-route
 #("choose a new way with tara"
   "what is the button position"
   "roll button back for the new game"
   "what is the button position"
   "hear the new turn from tara"
   "slide button to the crate"
   "what is the button position"
   "finish the new game with vik"))

(setv walkthroughs
 {"old-end" (+ common old-route)
  "new-end" (+ common new-route)})

(setv optional-walkthroughs
 {"old-end" (+ common
               #("ask liv about the arrow" "ask tara about her guess"
                 "ask vik about the gap" "discuss the bend with liv")
               old-route)
  "new-end" (+ common
               #("ask liv about the arrow" "ask tara about her guess"
                 "ask vik about the gap" "discuss the bend with liv")
               new-route)})
