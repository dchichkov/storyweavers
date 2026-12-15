"Two Sides of Usha's Door."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      tray (v.fact "haw-lane-lunch-room-kit-tray")
      lunch (v.fact "haw-lane-lunch-room")
      street (v.fact "well-steps")
      usha (v.fact "usha-patel")
      kiran (v.fact "kiran-patel"))

(assert (= (tray.one "owner") lunch.id))
(assert (and (= (tray.attribute "base") "wood")
             (= (tray.attribute "shape") "oval")
             (= (tray.attribute "store") "hook")))
(assert (tray.allowed? "shift" usha.id))
(assert (and (= (get usha.fields "pronouns") "she")
             (= (get kiran.fields "pronouns") "they")))
(assert (and (= (get lunch.fields "access") "public")
             (= (street.attribute "access") "open")
             (in street.id (lunch.targets "street"))
             (in "haw-lane" (street.targets "joins"))))

(setv entry-room street.id
      anchor-facts #("haw-lane-lunch-room-kit-tray"
                     "haw-lane-lunch-room"
                     "well-steps"
                     "usha-patel"
                     "kiran-patel")
      board "door-sides-board"
      card "door-sides-card"
      street-square "door-sides-street-square"
      room-square "door-sides-room-square"
      door-stand "door-sides-door-stand"
      window-stand "door-sides-window-stand"
      hook "door-sides-hook")

(defn tray-place [w]
  (at-item w tray.id))

(defn card-place [w]
  (at-item w card))

(defn instruction-state [w]
  (cond
    (in "compare" w.story)
      "Usha meant the hook inside. Kiran first heard a place outside. Both were ways to leave the tray by the door."
    (in "room-test" w.story)
      "The card has been at both squares. Usha has not yet explained which place she meant."
    (in "street-test" w.story)
      "The card has been at the street square. The other reading has not been tried yet."
    True
      "Usha said to leave the tray by the door. Kiran and Usha have not yet tried both readings."))

(defn kiran-memory [w]
  (cond
    (in "compare" w.story)
      "Kiran saw the card at each square and heard Usha name the hook. That was the test, not a claim about where the tray is now."
    (in "room-test" w.story)
      "Kiran saw the card at the street square and then at the room square."
    (in "street-test" w.story)
      "Kiran saw the card at the street square; the room square has not been tried yet."
    (in "notice" w.story)
      "Kiran heard Usha say to leave the tray by the door and reached toward the street side."
    True
      "Kiran has heard the instruction, but has not yet explained what they thought it meant."))

(defn plan-state [w]
  (cond
    (in "window-end" w.story)
      "The tray is on the window stand for serving outside."
    (in "hook-end" w.story)
      "The tray is on its hook inside until Usha needs it."
    (in "window-move" w.story)
      "Usha has moved the tray to the window stand."
    (in "hook-move" w.story)
      "Usha has hung the tray on the hook inside."
    (in "choose-window" w.story)
      "The window stand was chosen. The tray has not been moved there yet."
    (in "choose-hook" w.story)
      "The inside hook was chosen. The tray has not been hung there yet."
    (in "set-tray" w.story)
      "The tray is on the door stand while the two places are considered."
    True
      "Usha has not yet set the tray down for the decision."))

(defn step-state [w]
  (cond
    (in "window-move" w.story)
      "The door stand no longer holds the tray. Usha set it on the window stand, away from the high step."
    (in "hook-move" w.story)
      "The door stand no longer holds the tray. Usha hung it inside, leaving the step clear of the tray."
    (in "set-tray" w.story)
      "The tray is on the door stand beside the step, not yet at either chosen place."
    True
      "The tray has not been set on the door stand."))

(setv story-type
 (connected-story
  "Two Sides of Usha's Door"
  street.id
  "Kiran reaches for an oval wooden tray just as Usha says, ‘Leave it by the door.’ Usha catches the tray before it moves. ‘Wait. Which side did you mean?’ Kiran points to the street; Usha looks through the lunch room door. A high step stands between them. On the pavement is a little board with two squares and a loose card."
  "Try both readings of the instruction, then help Usha choose where the tray will actually go."
  {"window-end" #("tray-at-window" "The tray waits outside on the window stand, ready for Usha to serve.")
   "hook-end" #("tray-on-hook" "The tray hangs inside on its hook until Usha needs it.")}
  #(
    (Beat "notice" "notice-reach" kiran.id
     "Kiran pulls their hand back. ‘I thought you wanted it outside, right here,’ they say, pointing beside the step. Usha keeps hold of the tray. ‘I meant inside, but I didn't say that.’ Kiran looks at the board on the pavement. ‘We could try the words with this card before you move the real thing.’"
     "Kiran explains the first reading and suggests a test."
     :pattern "ask ?thing about the reach")

    (Beat "set-words" "set-words" usha.id
     "Usha repeats the words slowly: ‘Leave it by the door.’ She points to one square on the board for the street side and another for the room side. ‘Use the card as the tray. Don't move the real tray yet.’ Kiran crouches to see. The board is small enough that all three can reach it from the pavement."
     "Usha sets up a test of the two readings."
     :after #("notice")
     :pattern "ask ?thing to set the test")

    (Beat "street-test" "slide-street" card
     "You slide the card onto the street square. Kiran puts a finger beside it. ‘That's where I heard you say to leave it. I could bring things out to the tray there.’ The card stays on the square. Usha looks from the board to the high step, then back to Kiran rather than moving the tray."
     "The visitor moves the test card to the street square."
     :after #("set-words")
     :reveal #(#(card street-square))
     :pattern "slide ?thing to the street square")

    (Beat "street-witness" "hear-street" kiran.id
     "‘I wanted to help you serve outside,’ Kiran says. ‘I heard “by the door” and saw the space beside me.’ They hold their hand over the street square without covering the card. ‘But the space beside me isn't the only space by that door, is it?’ Usha gives a short laugh. ‘No. Let's see the other one.’"
     "Kiran explains why the street reading made sense."
     :after #("street-test")
     :pattern "hear ?thing explain the street side")

    (Beat "room-test" "slide-room" card
     "You slide the same card across the board to the room square. It makes a dry sound against the paper. Kiran follows it with one finger. Usha points through the door. ‘There's a hook inside. I was thinking of that.’ The card is still only a stand for the tray; Usha has not moved the tray."
     "The visitor moves the test card to the room square."
     :after #("street-witness")
     :reveal #(#(card room-square))
     :pattern "slide ?thing to the room square")

    (Beat "compare" "compare-readings" usha.id
     "Usha looks at Kiran. ‘Your place fits my words too. I should have said “hang it on the hook inside”.’ Kiran smiles. ‘And I could have asked which side.’ Usha turns the light tray in her hands. ‘Now we know what I meant, we can still decide whether that's what we need today.’"
     "Usha identifies the intended reading without dismissing Kiran's."
     :after #("room-test")
     :pattern "compare the readings with ?thing")

    (Beat "set-tray" "set-real-tray" usha.id
     "Usha sets the actual tray on a low stand beside the door, keeping its oval edge away from the step. The wood makes a soft sound against the stand. ‘There. We can see it while we decide.’ Kiran looks toward the window stand, then inside. The tray has not been put at either final place."
     "Usha places the real tray on the door stand."
     :after #("compare")
     :reveal #(#(tray.id door-stand))
     :pattern "ask ?thing to set the tray")

    (Beat "choose-window" "choose-window" usha.id
     "‘The window stand,’ you suggest. ‘You want to serve outside, and it leaves the step clear.’ Kiran nods at once. Usha considers the stand. ‘I can reach it when I come out, and I can see the tray from the door.’ She agrees to move it there. For now the tray remains on the door stand."
     "The visitor and Usha choose the window stand."
     :after #("set-tray") :group "tray-place-choice"
     :pattern "choose the window stand with ?thing")

    (Beat "window-move" "move-window" usha.id
     "Usha lifts the tray herself and carries it to the window stand. Its gray edge rests against the pale wood; the oval lies flat. Kiran steps back so she can set it down. ‘That's close enough for me to bring things out,’ they say. The door stand is clear of the tray, and so is the high step."
     "Usha moves the tray to the window stand."
     :after #("choose-window")
     :reveal #(#(tray.id window-stand))
     :pattern "ask ?thing to move the tray to the window")

    (Beat "window-card" "mark-window" card
     "You move the card back to the street square, so the little board shows the side chosen for the tray. Kiran looks from the card to the window stand. ‘Not right beside the step, though. The square only tells us which side.’ Usha agrees; the small model cannot show every bit of the real space."
     "The visitor marks the chosen street side with the card."
     :after #("window-move")
     :reveal #(#(card street-square))
     :pattern "mark the street side with ?thing")

    (Beat "window-view" "view-window" kiran.id
     "Kiran stands near the door and looks toward the tray. ‘I can see the whole edge from here,’ they say. They walk a short way toward the window stand and stop without touching it. Usha watches the space at the step. ‘And I can come out without reaching across you. That's useful for serving.’"
     "Kiran checks the view and the way to the window stand."
     :after #("window-card")
     :pattern "check the window view with ?thing")

    (Beat "window-end" "finish-window" usha.id
     "Usha rests a hand on the window stand, not on the tray. ‘When I'm ready, I'll bring the food out here.’ Kiran points to the room square and grins. ‘Next time I won't guess from one word.’ Usha answers, ‘Next time I'll say which side.’ The tray stays flat on the stand in the soft light."
     "The tray remains outside for serving."
     :after #("window-view")
     :pattern "finish the window plan with ?thing")

    (Beat "choose-hook" "choose-hook" usha.id
     "‘The hook inside,’ you suggest. ‘It will be clear of the step until you need to serve.’ Usha nods. Kiran looks once more at the window stand. ‘I can wait until you're ready to bring it out.’ Usha agrees to hang the tray. It remains on the door stand while they make the choice."
     "The visitor and Usha choose the inside hook."
     :after #("set-tray") :group "tray-place-choice"
     :pattern "choose the inside hook with ?thing")

    (Beat "hook-move" "hang-inside" usha.id
     "Usha lifts the tray from the door stand, opens the lunch room door and takes it inside. She hangs it on the hook, then comes back out to Kiran. Through the open door you can see its tan wooden face. ‘There,’ she says. ‘It can wait there until I need it.’ The door stand is clear."
     "Usha moves the tray from the door stand to the inside hook."
     :after #("choose-hook")
     :reveal #(#(tray.id hook))
     :pattern "ask ?thing to hang the tray inside")

    (Beat "hook-card" "mark-room" card
     "The card is already on the room square. You lift it, then set it back on that square to mark the chosen side. Kiran watches the little movement. ‘The card doesn't tell us it's on a hook,’ they say. Usha points through the open door. ‘That's why I should say the hook as well as the side.’"
     "The visitor marks the chosen room side with the card."
     :after #("hook-move")
     :reveal #(#(card room-square))
     :pattern "mark the room side with ?thing")

    (Beat "hook-view" "view-hook" kiran.id
     "Kiran looks through the open door. ‘I can see it from here, but I couldn't reach it from the street.’ Usha nods. ‘I'll bring it out myself when it's time.’ Kiran points at the clear door stand. ‘Then I won't wait there with things for the tray yet. I'll ask you when you're ready.’"
     "Kiran checks the view and agrees to wait for Usha."
     :after #("hook-card")
     :pattern "check the hook view with ?thing")

    (Beat "hook-end" "finish-hook" usha.id
     "Usha looks inside at the hanging tray. ‘I can find it there when I'm ready.’ Kiran puts a finger on the room square. ‘Inside, on the hook,’ they say. ‘That tells me more than “by the door”.’ Usha smiles. The tray stays on its hook, and the low stand outside is clear of it."
     "The tray remains on its hook until Usha needs it."
     :after #("hook-view")
     :pattern "finish the hook plan with ?thing")

    (Beat "word-detail" "hear-words" kiran.id
     "Kiran taps the edge of the board. ‘I didn't hear a word about a hook. I heard “door” and looked at the side where I was standing.’ They shake their head at their own quick reach. ‘I was already thinking about bringing things out. I didn't stop to ask where Usha was looking.’"
     "Kiran describes their earlier reading of the words."
     :after #("street-witness")
     :pattern "ask ?thing about the words")

    (Beat "wood-detail" "hear-wood" usha.id
     "‘It's a light wooden tray,’ Usha says. ‘The edge is round, and it fits my hand well.’ She shows you the size with her hands. ‘I use it for serving. When I put it away, the hook is its usual place.’ She is talking about the tray itself, not saying where it is at this moment."
     "Usha describes the tray and its usual hook."
     :after #("notice")
     :pattern "ask ?thing about the wood")

    (Beat "model-detail" "hear-model" kiran.id
     "Kiran points to both squares. ‘The card can show which side we mean, but it can't show how high the hook is or where the step begins.’ They hold their finger above the board. ‘It helped me see that I had another place in my head. We still have to look at the real places.’"
     "Kiran describes what the model can and cannot show."
     :after #("room-test")
     :pattern "ask ?thing about the little board")

    (Beat "step-detail" "hear-step" usha.id
     "Usha points toward the lunch room entrance. ‘That step is high. I'd rather have room to place my foot than have to reach round a stand as I come out.’ She looks at Kiran. ‘The window stand is farther from it; the hook is inside. Either place can leave the step clear.’"
     "Usha explains why the step matters to the choice."
     :after #("compare")
     :pattern "ask ?thing about the high step")
   )
  :rooms [street.id lunch.id]
  :cast {usha.id street.id kiran.id street.id}
  :props {tray.id usha.id
          board street.id
          card board
          street-square street.id
          room-square street.id
          door-stand street.id
          window-stand street.id
          hook lunch.id}
  :local {board (Entity "feature" "the little board" #("board")
                        "A little board on the pavement holds a test card.")
          card (Entity "feature" "the test card" #("card")
                       "A small card stands for the tray in Usha's test.")
          street-square (Entity "feature" "the street square" #("street square")
                                "A square on the board represents the street side of the door.")
          room-square (Entity "feature" "the room square" #("room square")
                              "A square on the board represents the room side of the door.")
          door-stand (Entity "feature" "the door stand" #("door stand")
                             "A low stand beside the lunch room door.")
          window-stand (Entity "feature" "the window stand" #("window stand")
                               "A low stand by the window, away from the high step.")
          hook (Entity "feature" "the inside hook" #("hook" "inside hook")
                       "The tray's hook is just inside the lunch room.")}
  :details {street.id "The paved way outside the lunch room has a high step at the door and a window beside it."
            lunch.id "The public lunch room has a wooden door and a wide window. A hook is just inside."}
  :aliases {usha.id #("usha")
            kiran.id #("kiran")
            tray.id #("tray" "wooden tray")
            lunch.id #("lunch room")}
  :fixtures [tray.id board card street-square room-square door-stand window-stand hook]
  :open-holders {board "on"
                 street-square "on"
                 room-square "on"
                 door-stand "on"
                 window-stand "on"
                 hook "on"}
  :answers {"where is the tray" tray-place
            "where is the card" card-place
            "what did the instruction mean" instruction-state
            "what did kiran see" kiran-memory
            "what is the plan for the tray" plan-state
            "what is beside the step" step-state}
  :village v))

(setv qtray "where is the tray"
      qcard "where is the card"
      common #("ask kiran about the reach"
               "ask usha to set the test"
               qcard
               "slide test card to the street square"
               qcard
               "hear kiran explain the street side"
               qcard
               "slide test card to the room square"
               qcard
               "compare the readings with usha"
               qtray
               "ask usha to set the tray"
               qtray)
      window-route #("choose the window stand with usha"
                     qtray
                     "ask usha to move the tray to the window"
                     qtray
                     qcard
                     "mark the street side with test card"
                     qcard
                     "check the window view with kiran"
                     "finish the window plan with usha")
      hook-route #("choose the inside hook with usha"
                   qtray
                   "ask usha to hang the tray inside"
                   qtray
                   qcard
                   "mark the room side with test card"
                   qcard
                   "go to haw lane lunch room"
                   "examine tray"
                   "go to well steps"
                   "check the hook view with kiran"
                   "finish the hook plan with usha"))

(setv walkthroughs
      {"window-end" (+ common window-route)
       "hook-end" (+ common hook-route)}
      optional-walkthroughs
      {"window-end" (+ common
                       #("ask kiran about the words"
                         "ask usha about the wood"
                         "ask kiran about the little board"
                         "ask usha about the high step"
                         "what did the instruction mean"
                         "what did kiran see")
                       window-route)
       "hook-end" (+ common
                     #("ask kiran about the words"
                       "ask usha about the wood"
                       "ask kiran about the little board"
                       "ask usha about the high step"
                       "what is beside the step"
                       "what is the plan for the tray")
                     hook-route)})
