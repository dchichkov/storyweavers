"A promise beside the grocer's window."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      slip (v.fact "red-sill-grocer-fruit-shelf-stock-slip")
      shop (v.fact "red-sill-grocer")
      shelf (v.fact "red-sill-grocer-fruit-shelf")
      moss (v.fact "moss-dan")
      tom (v.fact "tom-soto")
      road (v.fact "acorn-row")
      red-sill (v.fact "red-sill")
      window "sill-promise-window"
      cloth "sill-promise-cloth"
      hook "sill-promise-hook"
      tray "sill-promise-tray"
      buttons "sill-promise-buttons")

(assert (= (slip.one "owner") shop.id))
(assert (and (= (get slip.fields "count") 3)
             (= (slip.attribute "base") "paper")
             (= (slip.one "kept-at") shelf.id)))
(assert (and (slip.allowed? "lend" moss.id)
             (slip.allowed? "shift" moss.id)))
(assert (and (= (get moss.fields "pronouns") "they")
             (= (get tom.fields "pronouns") "he")))
(assert (and (in red-sill.id (road.targets "joins"))
             (= (road.attribute "access") "open")
             (= (get shelf.fields "setting") "inside")))

(setv entry-room road.id
      anchor-facts #("red-sill-grocer-fruit-shelf-stock-slip"
                     "red-sill-grocer"
                     "red-sill-grocer-fruit-shelf"
                     "moss-dan"
                     "tom-soto"
                     "acorn-row"
                     "red-sill"))

(defn slip-place [w]
  (at-item w slip.id))

(defn cloth-place [w]
  (at-item w cloth))

(defn button-place [w]
  (at-item w buttons))

(defn promise-state [w]
  (cond
    (in "hand-return" w.story)
      "Tom has counted his buttons and returned the slip to Moss."
    (in "tray-clear" w.story)
      "Tom has counted and taken back his buttons. The slip remains on the tray, where Moss agreed to leave it for the moment."
    (in "hand-count" w.story)
      "Tom has counted his buttons against the slip. He has not returned it to Moss yet."
    (in "tray-count" w.story)
      "Tom has counted his buttons on the slip. He has not taken them back yet."
    (in "lend-slip" w.story)
      "Moss counted the fruit and lent you the slip. Tom still needs his turn with it before Moss puts it away."
    (in "count-fruit" w.story)
      "Moss has counted the fruit. You promised Tom a turn with the slip before Moss puts it away."
    True
      "You promised Moss the first turn to count the fruit, and Tom a turn with the same slip afterward."))

(defn fruit-state [w]
  (if (in "lift-cloth" w.story)
    "The cloth is on the hook. Three apples can be seen through the window."
    "The cloth hangs across part of the window. Tom can see two apples, but the rest of the display is hidden."))

(defn button-count [w]
  (cond
    (or (in "hand-count" w.story) (in "tray-count" w.story))
      "Tom counted three buttons against the gray slip."
    (in "hear-tom" w.story)
      "Tom first thought he had two buttons. He has not counted them against the slip yet."
    True
      "Tom has not yet told you what he thinks about his buttons."))

(defn plan-state [w]
  (cond
    (in "hand-return" w.story)
      "Tom used the slip in his hand and returned it to Moss."
    (in "tray-clear" w.story)
      "Tom used the slip on the tray. Moss has agreed to leave it there for the moment."
    (in "hand-choice" w.story)
      "You chose to pass the slip to Tom. That choice alone did not move it."
    (in "tray-choice" w.story)
      "You chose the tray. That choice alone did not move the slip."
    (in "compare-plans" w.story)
      "Tom can hold the slip, or use it on the tray. You have not chosen yet."
    True
      "No plan for Tom's turn has been chosen."))

(setv story-type
  (connected-story
    "Three Apples in the Window"
    road.id
    "A cloth flaps across the grocer's window, and Tom says, ‘Two! I was sure there were two.’ Moss has a plain gray slip in their hand and is looking at the partly hidden apples. You promised Moss the first turn with the slip for the fruit count, and Tom a turn afterward for his buttons. Now Tom is ready to leave, and both turns still matter."
    "Keep both promises, and help Tom use the slip after Moss has counted."
    {"hand-end" #("slip-with-moss" "Moss has the slip, and Tom has his buttons.")
     "tray-end" #("slip-on-tray" "The slip rests on the tray while Moss and Tom stand beside it.")}
    #((Beat "answer-moss" "answer-moss" moss.id
       "Moss catches the edge of the flapping cloth, then lets it fall when it catches on the window frame. ‘I need to count the apples before I put the stock slip away,’ they say in a low voice. ‘You said you'd help me first, and then give Tom his turn. Do you still have time?’ You do. Tom rocks back on his heels, listening."
       "You confirmed the two promises."
       :pattern "answer ?thing at the window")

      (Beat "hear-tom" "hear-tom" tom.id
       "Tom opens his hand just enough to show two pale buttons against his palm. ‘Two apples, two buttons. That was easy,’ he says brightly. Then one button shifts, and he closes his hand again. ‘I need to count these before I go. They're hard to see against my hand. Moss said I could use the gray slip, once the fruit count was done.’"
       "Tom thought he had two buttons and wants to count them against the slip."
       :after #("answer-moss")
       :pattern "hear ?thing count")

      (Beat "lift-cloth" "lift-cloth" moss.id
       "Moss points to a hook beside the window. You lift the loose cloth from the frame and hang it there. Sunlight reaches the glass, and a third apple appears behind the other two. Tom gives a short laugh. ‘I was ready to go with two.’ Moss leans close to the window, holding the stock slip flat in their hand."
       "You moved the cloth from the window frame to the hook."
       :after #("hear-tom")
       :reveal #(#(cloth hook))
       :pattern "lift the cloth with ?thing")

      (Beat "count-fruit" "count-fruit" moss.id
       "Moss points to each apple through the glass: one, two, three. ‘Three for the Fruit Shelf,’ they say. The plain slip is the one ready for that count; they keep it in their hand while they say the number again. Tom looks from the apples to his closed hand. ‘I shouldn't have guessed from what I could see,’ he says."
       "Moss counted three apples with the stock slip in hand."
       :after #("lift-cloth")
       :pattern "count the fruit with ?thing")

      (Beat "remind-tom" "remind-tom" tom.id
       "‘Your turn is next,’ you tell Tom. ‘I promised Moss the fruit count first, and I promised you a chance with the slip before it goes away.’ Tom nods. ‘I remember. I wasn't asking you to take it from Moss.’ He opens his hand a little, then closes it again. ‘I'd like to know how many buttons I really have.’"
       "Tom heard that the fruit count is done and his turn is next."
       :after #("count-fruit")
       :pattern "remind ?thing of the promise")

      (Beat "lend-slip" "lend-slip" moss.id
       "You ask Moss for the slip. They pass the actual gray paper to you, keeping one finger under it until you have a firm grip. ‘Please let Tom use it, then either bring it back to me or leave it on the tray beside me,’ they say. The slip is plain on both sides. Moss watches Tom make room for his buttons."
       "Moss lent you the slip for Tom's turn."
       :after #("remind-tom")
       :reveal #(#(slip.id "pack"))
       :pattern "request the slip from ?thing")

      (Beat "compare-plans" "compare-plans" tom.id
       "Tom holds out his closed hand. ‘You could pass the slip to me. I can count with it in my hand and then give it back to Moss.’ He points to the small tray. ‘Or set it there and I can spread the buttons out. I'd leave the slip there for Moss. Which would you rather do?’ Nothing changes hands yet."
       "Tom offered a hand count or a tray count."
       :after #("lend-slip")
       :pattern "compare the places with ?thing")

      (Beat "hand-choice" "hand-choice" tom.id
       "You choose to pass the slip to Tom for a count in his hand. He moves closer and turns his palm up, keeping the buttons in his other hand. ‘I'll be careful not to let one roll,’ he says. Moss stays beside the window, ready to receive the slip afterward. You still have the slip; Tom is waiting for you to pass it."
       "You chose a hand count without moving the slip."
       :after #("compare-plans")
       :group "count-place"
       :pattern "choose the hand count with ?thing")

      (Beat "hand-pass" "hand-pass" tom.id
       "You pass the gray slip to Tom. He holds it flat in one hand and keeps the buttons cupped in the other. The paper bends a little at its round edge, then settles. ‘That's better than my palm,’ he says. Moss watches from beside the window. Tom has not spread the buttons out yet, and the slip is no longer in your hand."
       "You passed the slip to Tom."
       :after #("hand-choice")
       :carry #(slip.id)
       :reveal #(#(slip.id tom.id))
       :pattern "pass the slip to ?thing")

      (Beat "hand-count" "hand-count" tom.id
       "Tom tips the buttons onto the slip in his palm. Two had been lying together; the third separates as he moves a fingertip between them. ‘One, two, three! I nearly left with the wrong number in my head.’ He laughs at himself, then holds his hand steady so none can roll away. Moss sees him finish the count and waits."
       "Tom counted three buttons on the slip in his hand."
       :after #("hand-pass")
       :reveal #(#(buttons slip.id))
       :pattern "watch the hand count by ?thing")

      (Beat "hand-return" "hand-return" tom.id
       "Tom gathers the three buttons into his free hand. Then he passes the slip back to Moss, who takes it by the edge. ‘The apples were hiding one another, and so were my buttons,’ he says. Moss smiles. ‘At least neither of us has to guess now.’ Tom closes his fingers around the buttons, and the slip is in Moss's hand."
       "Tom took his buttons and returned the slip to Moss."
       :after #("hand-count")
       :reveal #(#(buttons tom.id) #(slip.id moss.id))
       :pattern "return the slip with ?thing")

      (Beat "hand-end" "hand-end" moss.id
       "Moss holds the slip beside their coat while Tom slips the buttons into his pocket. ‘I can put this back at the Fruit Shelf when I go in,’ they say. Tom gives you a quick smile. ‘And I can go without counting the same two twice.’ The cloth hangs still on its hook, and all three apples show through the glass."
       "Moss has the slip after Tom's hand count."
       :after #("hand-return")
       :pattern "finish the hand count with ?thing")

      (Beat "tray-choice" "tray-choice" tom.id
       "You choose the tray. Tom smiles and opens his hand a little. ‘Good. They won't have so far to fall if one gets away.’ Moss moves beside the tray and says they can keep an eye on the slip there after Tom has finished. You still have the paper. Choosing the tray has not put it down, and Tom has not counted."
       "You chose a tray count without moving the slip."
       :after #("compare-plans")
       :group "count-place"
       :pattern "choose the tray count with ?thing")

      (Beat "tray-place" "tray-place" moss.id
       "You lay the slip flat on the small tray. Its gray surface shows clearly against the wood. Moss steadies the tray with one hand while Tom brings his closed hand over it. ‘There's room for all of them,’ Moss says. The slip is no longer in your hand, but Tom has not opened his hand or set down a button yet."
       "You placed the slip on the tray."
       :after #("tray-choice")
       :carry #(slip.id)
       :reveal #(#(slip.id tray))
       :pattern "place the slip beside ?thing")

      (Beat "tray-count" "tray-count" tom.id
       "Tom opens his hand over the slip and spreads the buttons across its gray face. One was lying behind another. ‘Three!’ he says. ‘I told you two because I didn't see this one.’ He moves the buttons apart so Moss can count them too. Moss points from one to the next without touching them, and Tom gives a pleased little nod."
       "Tom counted three buttons on the slip on the tray."
       :after #("tray-place")
       :reveal #(#(buttons slip.id))
       :pattern "watch the tray count by ?thing")

      (Beat "tray-clear" "tray-clear" tom.id
       "Tom picks up his three buttons, one at a time, leaving the slip flat on the tray. ‘I'll keep them together,’ he says, closing his hand around them. Moss takes their hand off the tray but stays beside it. They can see the plain slip from where they stand. Tom checks the tray once more for a button before he steps back."
       "Tom took his buttons; the slip remains on the tray."
       :after #("tray-count")
       :reveal #(#(buttons tom.id))
       :pattern "gather the buttons with ?thing")

      (Beat "tray-end" "tray-end" moss.id
       "Moss looks down at the slip on the tray. ‘I'll take it inside when I go back to the Fruit Shelf,’ they say. For now they stay beside the tray, with Tom still close enough to see the paper. Tom pockets his buttons and gives the window a last glance. ‘Three there and three here. I like knowing which is which.’"
       "The slip remains on the tray beside Moss."
       :after #("tray-clear")
       :pattern "finish the tray count with ?thing")

      (Beat "slip-detail" "slip-detail" moss.id
       "‘The slip belongs to the shop,’ Moss says. ‘It's for the Fruit Shelf count, and I can lend it for Tom's little job.’ They describe the paper with a finger in the air: a round edge, a plain gray face. ‘It doesn't need a new mark for this. I can say the count, and Tom can use the plain side to see his buttons.’"
       "Moss explained the shop slip and its plain face."
       :pattern "ask ?thing about the stock slip")

      (Beat "button-detail" "button-detail" tom.id
       "Tom tells you the buttons are pale and small enough to lie on top of one another. ‘I use them for my work,’ he says. ‘When I count them in my hand, my fingers get in the way. A plain dark bit of paper helps me see the edges.’ He grins. ‘I can sew a button on more easily than I can count a stack of them.’"
       "Tom explained why he wants a plain backing."
       :pattern "ask ?thing about the buttons")

      (Beat "cloth-detail" "cloth-detail" moss.id
       "Moss glances at the cloth on the hook. ‘It was across the frame when Tom looked earlier. From the street, one apple was behind it.’ They point through the glass without reaching for the cloth. ‘Now we can see all three.’ A little breeze lifts one corner on the hook, but the cloth does not fall back over the window."
       "Moss described the earlier cover and the clear window now."
       :after #("lift-cloth")
       :pattern "ask ?thing about the cloth")

      (Beat "mistake-detail" "mistake-detail" tom.id
       "‘I saw two apples before the cloth moved,’ Tom says. ‘That was true, but I said there were only two. I couldn't see the third.’ He taps the window frame. ‘The buttons might be like that too. I want to separate them when I count, not just say the first number that comes into my head.’ Moss nods without interrupting."
       "Tom separated what he saw earlier from his guess."
       :after #("count-fruit")
       :pattern "ask ?thing about the first guess"))
    :rooms [road.id red-sill.id]
    :cast {moss.id road.id tom.id road.id}
    :props {slip.id moss.id
            window road.id
            cloth window
            hook road.id
            tray road.id
            buttons tom.id}
    :local {window (Entity "feature" "the grocer window" #("window" "window frame")
                    "A broad shop window with apples behind the glass.")
            cloth (Entity "feature" "the loose cloth" #("cloth")
                   "A light cloth that can hang from the frame or the hook.")
            hook (Entity "feature" "the window hook" #("hook")
                  "A small hook beside the grocer's window.")
            tray (Entity "feature" "the small tray" #("tray")
                  "A small wooden tray beside the window.")
            buttons (Entity "feature" "the counting buttons" #("buttons")
                     "Tom's small pale buttons.")}
    :fixtures [slip.id window cloth hook tray buttons]
    :open-holders {window "on" hook "on" tray "on" slip.id "on"}
    :aliases {moss.id #("moss")
              tom.id #("tom")
              slip.id #("stock slip" "slip")}
    :answers {"where is the stock slip" slip-place
              "where is the cloth" cloth-place
              "where are the buttons" button-place
              "what was promised" promise-state
              "what can be seen in the window" fruit-state
              "how many buttons did tom count" button-count
              "what is the plan for the slip" plan-state}
    :village v))

(setv common
  #("answer moss at the window"
    "hear tom count"
    "where is the cloth"
    "what can be seen in the window"
    "lift the cloth with moss"
    "where is the cloth"
    "what can be seen in the window"
    "count the fruit with moss"
    "remind tom of the promise"
    "where is the stock slip"
    "what was promised"
    "request the slip from moss"
    "where is the stock slip"
    "what was promised"
    "compare the places with tom"))

(setv hand-route
  #("choose the hand count with tom"
    "what is the plan for the slip"
    "where is the stock slip"
    "pass the slip to tom"
    "where is the stock slip"
    "where are the buttons"
    "watch the hand count by tom"
    "where are the buttons"
    "how many buttons did tom count"
    "where is the stock slip"
    "return the slip with tom"
    "where is the stock slip"
    "where are the buttons"
    "finish the hand count with moss"))

(setv tray-route
  #("choose the tray count with tom"
    "what is the plan for the slip"
    "where is the stock slip"
    "place the slip beside moss"
    "where is the stock slip"
    "where are the buttons"
    "watch the tray count by tom"
    "where are the buttons"
    "how many buttons did tom count"
    "where are the buttons"
    "gather the buttons with tom"
    "where are the buttons"
    "where is the stock slip"
    "finish the tray count with moss"))

(setv walkthroughs
  {"hand-end" (+ common hand-route)
   "tray-end" (+ common tray-route)})

(setv optional-walkthroughs
  {"hand-end"
    (+ #("ask moss about the stock slip"
         "ask tom about the buttons")
       common
       #("ask moss about the cloth"
         "ask tom about the first guess")
       hand-route)
   "tray-end"
    (+ #("ask tom about the buttons"
         "ask moss about the stock slip")
       common
       #("ask tom about the first guess"
         "ask moss about the cloth")
       tray-route)})
