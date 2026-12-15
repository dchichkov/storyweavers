"Peg chooses the bag instead of the blue cloth."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      bag (v.fact "huw-lang-cloth-bag")
      huw (v.fact "huw-lang")
      ruth (v.fact "ruth-lang")
      home (v.fact "hazelcross-23-clock-lane")
      lane (v.fact "clock-lane")
      huw-pronouns (get huw.fields "pronouns")
      ruth-pronouns (get ruth.fields "pronouns")
      peg "bag-try-peg"
      patch "bag-try-patch"
      mat "bag-try-mat"
      board "bag-try-board"
      cloth "bag-try-cloth")

(assert (= (bag.attribute "base") "cloth"))
(assert (= (bag.one "owner") huw.id))
(assert (bag.allowed? "shift" huw.id))
(assert (and (= (get home.fields "access") "family")
             (= huw-pronouns "he")
             (= ruth-pronouns "she")))
(assert (and (= (lane.attribute "access") "open")
             (in "hazel-crescent" (lane.targets "joins"))))

(setv entry-room lane.id
      anchor-facts #("huw-lang-cloth-bag" "huw-lang" "ruth-lang"
                     "hazelcross-23-clock-lane" "clock-lane"))

(defn places [w]
  (+ (at-item w bag.id) " " (at-item w cloth) " " (at-item w peg)))

(defn promise [w]
  (cond
    (in "ask-owner" w.story)
      "Ruth remembers promising to ask Huw before anyone moved his bag. Huw has said he will move it himself."
    (in "remember-promise" w.story)
      "Ruth remembers promising to ask Huw before anyone moved his bag. She has not asked him yet."
    True
      "Ruth has not yet told you about her promise to Huw."))

(defn peg-choice [w]
  (+ "At the first try, Peg chose the bag rather than the blue cloth. "
     (at-item w peg)))

(defn next-try [w]
  (cond
    (in "mat-end" w.story)
      "The blue cloth is on the mat, Peg is there, and Huw has set the bag on the board."
    (in "hand-end" w.story)
      "The blue cloth is on the board, Peg has stepped clear, and Huw holds the bag."
    (in "board-bag" w.story)
      "Peg has come to the mat, and Huw has set the bag on the board."
    (in "hold-bag" w.story)
      "Huw has picked up the bag. The blue cloth is on the board."
    (in "invite-peg" w.story)
      "Peg has come to the blue cloth. Huw has not yet moved the bag."
    (in "clear-patch" w.story)
      "Peg has stepped clear of the patch. Huw has not yet picked up the bag."
    (in "spread-cloth" w.story)
      "The blue cloth is on the mat. Peg has not yet come to it."
    (in "park-cloth" w.story)
      "The blue cloth is on the board. Peg is still beside the bag."
    (in "choose-mat" w.story)
      "Ruth wants to try the blue cloth on the mat. Nothing moved when she chose."
    (in "choose-hand" w.story)
      "Huw wants to carry the bag. Nothing moved when he chose."
    (in "compare" w.story)
      "Ruth wants to try the mat again. Huw would rather carry the bag."
    True
      "The next try has not yet been settled."))

(defn cloth-plan [w]
  (+ (cond
       (in "spread-cloth" w.story) "You spread the blue cloth on the mat. "
       (in "park-cloth" w.story) "You laid the blue cloth on the board. "
       (in "lift-cloth" w.story) "You picked up the blue cloth. "
       True "Ruth set the blue cloth on the mat for the first try. ")
     (at-item w cloth)))

(setv story-type
  (connected-story
    "Peg and the Bag on Clock Lane"
    lane.id
    "Peg has chosen the bag. A moment ago Huw set his tan cloth bag on a clear patch of Clock Lane, while Ruth spread a blue cloth on a mat nearby. Ruth thought Peg would go to the cloth. Instead, Huw's pet went straight to the bag and settled beside it. Huw stops with one hand in the air. Ruth looks from Peg to the empty mat. ‘Oh,’ she says. ‘That wasn't my plan.’"
    "Help Ruth and Huw make a different next try without moving Huw's bag for him."
    {"mat-end" #("peg-on-mat"
                 "The blue cloth stays on the mat with Peg beside it. The bag is on the board, where Huw set it.")
     "hand-end" #("bag-in-hand"
                  "Huw carries his bag. The blue cloth stays on the board, and Peg is clear of the patch.")}

    #((Beat "notice-peg" "notice-peg" ruth.id
       "Ruth crouches beside the mat, leaving a little space around Peg. ‘I thought the blue would be better,’ she says. ‘It's bigger than the bag, and I put it right here.’ A breeze lifts one corner of the cloth. Peg stays by the tan bag. Huw lets his raised hand fall to his side and gives Ruth time to look."
       "Ruth noticed that Peg chose the bag."
       :pattern "notice peg with ?thing")

      (Beat "remember-promise" "remember-promise" ruth.id
       "Ruth starts toward the bag, then stops. ‘I promised I'd ask Dad before anyone moved it,’ she says. ‘I nearly picked it up without asking.’ Huw gives her a quick smile. ‘You remembered in time.’ Ruth turns to you. ‘Please don't pick it up for me. I want to ask him, even if it would only take a moment.’"
       "Ruth remembered her promise to ask about Huw's bag."
       :after #("notice-peg") :pattern "remember the promise with ?thing")

      (Beat "ask-owner" "ask-owner" huw.id
       "Huw looks at the bag and then at Peg. ‘It's mine, and I'll move it myself when we've made some room,’ he says in his low voice. ‘I need it for the shop, but there's no hurry to pull it away.’ He is happy for you to help with Ruth's blue cloth. Ruth nods, keeping her hands in her pockets."
       "Huw agreed to move his own bag and welcomed help with the blue cloth."
       :after #("remember-promise") :pattern "ask ?thing about his bag")

      (Beat "tap-mat" "tap-mat" ruth.id
       "Ruth taps the edge of the mat with one finger. ‘Here, Peg. Look, it's right here.’ Peg lifts its head but stays beside the bag. Ruth gives a small laugh. ‘I was so sure.’ Huw doesn't call Peg away. He asks Ruth what might make the mat easier to notice, and she watches the blue corner lift again."
       "Ruth tapped the mat; Peg stayed by the bag."
       :after #("ask-owner") :pattern "test the mat with ?thing")

      (Beat "lift-cloth" "lift-cloth" cloth
       "You lift the blue cloth from the mat. It is light, and the breeze catches it before you bring the corners together in your hands. Ruth holds out her palms as if to catch the air. ‘Maybe Peg couldn't see all of it when it was folded,’ she says. Huw watches Peg rather than reaching for the bag."
       "You picked up Ruth's blue cloth."
       :after #("tap-mat") :reveal #(#(cloth "pack"))
       :pattern "lift ?thing for ruth")

      (Beat "offer-cloth" "offer-cloth" peg
       "You hold the blue cloth low enough for Peg to see without putting it over the bag. Peg turns toward the moving blue edge and brings its nose near, then looks back at the bag. ‘That got a look,’ Ruth says. Huw smiles. ‘A look isn't a move, though.’ You keep the cloth in your hands while they think."
       "Peg looked at the offered cloth but did not leave the patch."
       :after #("lift-cloth") :carry #(cloth)
       :pattern "offer the cloth to ?thing")

      (Beat "compare" "compare" huw.id
       "Ruth wants the blue cloth spread out on the mat for another try. ‘I can ask Peg to come and see it,’ she says. Huw has another idea: set the cloth aside, give Peg room to step back, and carry the bag himself. ‘Then we don't need Peg to choose the mat,’ he says. Both look to you; the bag remains on the patch."
       "Ruth and Huw offered different ways to prepare the next try."
       :after #("offer-cloth") :pattern "weigh the next try with ?thing")

      (Beat "choose-mat" "choose-mat" ruth.id
       "‘Let's try your mat,’ you say. Ruth's face grows brighter, though she looks at Peg before she moves. ‘Spread the blue cloth all the way out this time,’ she says. Huw agrees to wait and see where Peg goes before he touches the bag. The choice has not moved the cloth, Peg, or the bag. The blue corners are still in your hands."
       "Ruth chose another try with the mat."
       :after #("compare") :group "next-try" :pattern "choose the mat with ?thing")

      (Beat "spread-cloth" "spread-cloth" cloth
       "You spread the blue cloth across the mat, pulling its corners apart so more blue shows. One edge curls back. Ruth presses it flat with her fingertips and sits back on her heels. Peg watches from the patch beside the bag. Huw stays where he is. The cloth lies on the mat now; nobody has moved the bag."
       "You spread the blue cloth on the mat."
       :after #("choose-mat") :carry #(cloth) :reveal #(#(cloth mat))
       :pattern "spread ?thing on the mat")

      (Beat "invite-peg" "invite-peg" peg
       "Ruth gives the mat a gentle tap. ‘Peg, come and see.’ Peg leaves the bag, crosses the little space, and settles beside the blue cloth. Ruth's mouth opens in surprise. ‘This time!’ she says, keeping her voice soft. Huw can see the clear patch around his bag. He waits for Ruth to stop tapping before he steps forward."
       "Peg left the bag and settled on the mat."
       :after #("spread-cloth") :reveal #(#(peg mat))
       :pattern "invite ?thing to the blue cloth")

      (Beat "board-bag" "board-bag" huw.id
       "Huw bends to his bag, lifts it by its firm handle, and sets it on the small board. The tan cloth rests flat, with its gray trim showing against the wood. ‘There,’ he says. Ruth watches his hands, then looks back at Peg. The patch is clear; the bag is visible on the board, not in anyone else's hands."
       "Huw moved his bag from the patch to the board."
       :after #("invite-peg") :reveal #(#(bag.id board))
       :pattern "ask ?thing to set the bag on the board")

      (Beat "mat-end" "mat-end" ruth.id
       "Ruth sits beside the mat without covering the blue cloth. Peg stays near her for this moment, and Huw rests a hand on the board beside his bag. ‘I want to see if Peg stays while I count to three,’ Ruth says. She counts quietly, one finger at a time. Huw waits through the last number before he answers, ‘I saw.’"
       "Ruth and Huw watched Peg at the mat."
       :after #("board-bag") :pattern "count beside the mat with ?thing")

      (Beat "choose-hand" "choose-hand" huw.id
       "‘Let's carry it,’ you say. Huw nods. ‘First we can put the blue cloth somewhere it won't catch at our feet. Then Ruth can give Peg a little room to step away.’ Ruth looks at the mat but agrees to try his way. The choice itself has moved nothing: you still hold the cloth, and Peg remains beside the bag."
       "Huw chose to carry his bag after making room."
       :after #("compare") :group "next-try" :pattern "choose the hand with ?thing")

      (Beat "park-cloth" "park-cloth" cloth
       "You lay the blue cloth on the small board and tuck its loose corners in. The wood holds it above the paved street, and the breeze no longer lifts it. Ruth runs a finger along one folded edge. ‘I can still see it from here,’ she says. Peg remains beside the bag on the patch; Huw has not reached down yet."
       "You laid the blue cloth on the board."
       :after #("choose-hand") :carry #(cloth) :reveal #(#(cloth board))
       :pattern "settle ?thing on the board")

      (Beat "clear-patch" "clear-patch" ruth.id
       "Ruth moves a little way along the street and calls, ‘Peg, over here.’ Peg rises and follows her off the patch. Ruth stops when there is a clear space between Peg and the bag. ‘I won't pull,’ she says. Huw watches until Peg is beside Ruth, then steps nearer the patch. The bag is still where he first set it."
       "Ruth called Peg off the patch."
       :after #("park-cloth") :reveal #(#(peg lane.id))
       :pattern "make room with ?thing")

      (Beat "hold-bag" "hold-bag" huw.id
       "Huw picks up his bag by its handle and brings it against his side. The patch is clear. He turns the bag so the gray trim faces out, then tests the handle with a small lift. ‘That feels right for the walk,’ he says. Ruth stands with Peg a little way off. The blue cloth remains folded on the board."
       "Huw picked up and holds his bag."
       :after #("clear-patch") :reveal #(#(bag.id huw.id))
       :pattern "ask ?thing to lift his bag")

      (Beat "hand-end" "hand-end" huw.id
       "Huw takes one easy step with the bag against his side. Ruth comes alongside with Peg, leaving the blue cloth on the board for the moment. ‘I still like the mat,’ she says. ‘We can try it another time,’ Huw answers. He keeps the bag in his own hand, and Ruth points out the folded blue corner so they won't forget it."
       "Huw kept the bag in his hand for the walk."
       :after #("hold-bag") :pattern "try one step with ?thing")

      (Beat "first-try" "first-try" ruth.id
       "‘I asked Dad to set the bag down,’ Ruth says, ‘because I wanted to see which place Peg would choose. I put the blue cloth on the mat first.’ She draws a little square in the air. ‘I thought I knew the answer before Peg even moved.’ Her smile returns. ‘Peg didn't ask me what the answer was.’"
       "Ruth described what she expected at the first try."
       :after #("notice-peg") :pattern "ask ?thing about the first try")

      (Beat "work-talk" "work-talk" huw.id
       "Huw rubs a thumb along his cuff. ‘I'm a bookbinder, and I use that bag for the shop,’ he says. ‘It's light, so I notice when the handle slips. Today I set it down on purpose.’ Ruth asks whether a book would fit inside. ‘A small one would,’ he says, ‘but I'm not putting one in just to find out.’"
       "Huw described his bag and his work."
       :after #("notice-peg") :pattern "ask ?thing about his work")

      (Beat "cloth-talk" "cloth-talk" ruth.id
       "Ruth holds her hands apart to show the width of the blue cloth. ‘I folded it small before. I thought the color would be enough, even with only a little bit showing.’ She tilts her head. ‘Maybe Peg liked the bag better for some other reason. I can't ask and get an answer in words, can I?’"
       "Ruth considered what Peg might have noticed."
       :after #("tap-mat") :pattern "ask ?thing about the blue cloth")

      (Beat "promise-talk" "promise-talk" huw.id
       "‘Ruth made that promise to me after she wanted to borrow the bag,’ Huw says. ‘I was pleased she asked.’ Ruth presses her lips together, then says, ‘I nearly forgot today.’ Huw shakes his head. ‘You stopped and told us.’ He doesn't ask you to take the bag; he has already said he will handle it himself."
       "Huw told how Ruth's promise began."
       :after #("ask-owner") :pattern "ask ?thing how the promise began"))

    :rooms [lane.id home.id]
    :closed [home.id]
    :cast {huw.id lane.id ruth.id lane.id peg patch}
    :props {bag.id patch patch lane.id mat lane.id board lane.id cloth mat}
    :local
      {peg (Entity "feature" "Peg" #() "Huw's pet, Peg.")
       patch (Entity "feature" "the clear patch" #("patch")
                     "A clear patch of paving beside the mat.")
       mat (Entity "feature" "the small mat" #("mat")
                   "A small mat beside the clear patch.")
       board (Entity "feature" "the small board" #("board")
                     "A small wooden board beside the mat.")
       cloth (Entity "item" "the blue cloth" #("blue cloth" "cloth")
                     "A light blue cloth with four corners.")}
    :fixtures [bag.id peg patch mat board cloth]
    :open-holders {patch "on" mat "on" board "on"}
    :aliases {huw.id #("huw") ruth.id #("ruth") bag.id #("bag" "cloth bag")}
    :answers
      {"where are the bag and cloth" places
       "where is huws bag" (fn [w] (at-item w bag.id))
       "where is the blue cloth" (fn [w] (at-item w cloth))
       "what did ruth promise" promise
       "what did peg choose" peg-choice
       "what is the next try" next-try
       "what happened to the blue cloth" cloth-plan}
    :village v))

(setv q "where are the bag and cloth"
      common
      #("notice peg with ruth" q
        "remember the promise with ruth" q
        "ask huw about his bag" q
        "test the mat with ruth" q
        "lift blue cloth for ruth" q
        "offer the cloth to peg" q
        "weigh the next try with huw" q)
      mat-route
      #("choose the mat with ruth" q
        "spread blue cloth on the mat" q
        "invite peg to the blue cloth" q
        "ask huw to set the bag on the board" q
        "count beside the mat with ruth")
      hand-route
      #("choose the hand with huw" q
        "settle blue cloth on the board" q
        "make room with ruth" q
        "ask huw to lift his bag" q
        "try one step with huw")
      extra
      #("ask ruth about the first try" q
        "ask huw about his work" q
        "ask ruth about the blue cloth" q
        "ask huw how the promise began" q))

(setv walkthroughs
  {"mat-end" (+ common mat-route)
   "hand-end" (+ common hand-route)}
  optional-walkthroughs
  {"mat-end" (+ common extra mat-route)
   "hand-end" (+ common extra hand-route)})
