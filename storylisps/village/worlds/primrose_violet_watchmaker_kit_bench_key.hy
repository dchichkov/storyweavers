"A forgotten middle outside Violet Watchmaker."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      key (v.fact "violet-watchmaker-kit-bench-key")
      shop (v.fact "violet-watchmaker")
      street (v.fact "violet-row")
      meadow (v.fact "low-meadow")
      home (v.fact "primrose-25-violet-row")
      dian (v.fact "dian-webb")
      ella (v.fact "ella-webb")
      zo (v.fact "zo-webb"))

(assert (= (key.attribute "base") "steel"))
(assert (and (= (key.one "owner") shop.id)
             (= (key.one "kept-at") shop.id)))
(assert (and (key.allowed? "take" dian.id)
             (key.allowed? "lend" dian.id)
             (key.allowed? "shift" dian.id)))
(assert (and (= (street.attribute "access") "open")
             (in meadow.id (street.targets "joins"))))
(assert (and (= (get dian.fields "pronouns") "she")
             (= (get ella.fields "pronouns") "she")
             (= (get zo.fields "pronouns") "they")
             (in zo.id (ella.targets "grandchild"))))

(setv entry-room street.id
      anchor-facts #("violet-watchmaker-kit-bench-key"
                     "violet-watchmaker" "violet-row" "low-meadow"
                     "primrose-25-violet-row" "dian-webb" "ella-webb" "zo-webb")
      board "violet-game-board"
      start-square "violet-game-start-square"
      middle-square "violet-game-middle-square"
      old-line "violet-game-old-line"
      new-circle "violet-game-new-circle"
      counter "violet-game-counter"
      crease "violet-game-crease"
      turning "violet-game-turning")

(defn counter-place [w]
  (at-item w counter))

(defn key-place [w]
  (at-item w key.id))

(defn correction-state [w]
  (cond
    (.get w.story "correction")
      "Zo said the old middle had two taps, not one. They remember turning the counter after the taps."
    (.get w.story "wrong-middle")
      "Ella has tried one tap. Zo has not yet said what they remember."
    True
      "Ella has not yet tried her guess at the middle."))

(defn middle-state [w]
  (cond
    (.get w.story "old-test")
      "The old middle has been played with two taps and a turn."
    (.get w.story "new-test")
      "The new middle has been played with a long pause and a slide."
    (.get w.story "old-choice")
      "Ella chose to try the old middle; it has not yet been played."
    (.get w.story "new-choice")
      "Ella chose a new middle; it has not yet been played."
    (.get w.story "correction")
      "Zo remembers two taps and a turn. Ella can try that or make a new middle."
    True
      "The middle is still in doubt."))

(defn guess-state [w]
  (cond
    (.get w.story "correction")
      "Ella tried one tap and put the counter on the middle square. Zo said she had missed a tap."
    (.get w.story "wrong-middle")
      "Ella tried one tap and put the counter on the middle square. She is waiting to hear what Zo thinks."
    True
      "Ella has a guess, but she has not tried it."))

(defn dian-plan [w]
  (cond
    (or (.get w.story "old-return") (.get w.story "new-return"))
      "Dian has returned the bench key to its hook at Violet Watchmaker. She can adjust the bench another time."
    (.get w.story "bring-key")
      "Dian took the bench key from its hook and has it in her hand. She wants to return it before they leave."
    (.get w.story "key-plan")
      "Dian wants the bench key for an adjustment at the watchmaker. It is still at the workshop."
    True
      "Dian has not yet explained what she wants to do at the watchmaker."))

(setv story-type
 (connected-story
  "Ella's Missing Middle"
  street.id
  "‘That's not the middle!’ Zo calls. Ella's hand stops above a little game board on Violet Row. She knows how their game starts and how it ends, but the part between has gone. Dian is outside Violet Watchmaker with them; she has a job waiting inside. Ella offers a guess, and Zo leans in, ready to answer."
  "Help Ella and Zo find a middle for their game, and leave Dian's bench key where she wants it."
  {"old-end" #("old-middle" "The counter rests on the two tap line, ready for the old game to continue.")
   "new-end" #("new-middle" "The counter rests in the pause circle, ready for their new game to continue.")}
  #(
   (Beat "listen" "hear-start" ella.id
    "Ella draws a little square in the air with her finger. ‘We start here, and at the end we come home. In the middle we do something with the counter. I know I liked that bit.’ She laughs, then looks at the board again. Zo says, ‘Try it. I want to see which bit you've got.’ Dian waits by the workshop door."
    "Ella offered to try her remembered middle."
    :pattern "listen to ?thing begin")

   (Beat "wrong-middle" "try-guess" ella.id
    "Ella taps the counter once and slides it from the start square onto the middle square. ‘Then straight home?’ she asks. Zo's mouth opens, but the counter is already there. Ella looks pleased for a moment; then she sees Zo shaking their head. ‘Oh. I may have missed something.’ The counter stays on the middle square while she listens."
    "Ella's one tap guess moved the counter to the middle square."
    :after #("listen") :reveal #(#(counter middle-square))
    :pattern "try the middle with ?thing")

   (Beat "correction" "hear-correction" zo.id
    "‘Two taps, Gran, not one,’ Zo says. They tap the board twice, then turn their hand. ‘And we turned it before we went on. If you go straight home, the other person doesn't get a turn there.’ Ella tries the two taps on her knee. ‘Yes! I remember the sound, though I couldn't find it on my own.’ Neither touches the counter."
    "Zo corrected Ella's guess: two taps and a turn."
    :after #("wrong-middle") :pattern "hear ?thing correct the guess")

   (Beat "key-plan" "hear-key-plan" dian.id
    "Dian smiles at the tapping, then glances toward the workshop. ‘I came to adjust the bench. The small steel key is on its hook inside. I can get it, but I don't want to lose the game while I do.’ Ella offers to wait. Zo wants Dian to hear the middle too, so they can all decide what to play."
    "Dian wants the bench key for an adjustment."
    :after #("correction") :pattern "hear ?thing explain the key")

   (Beat "bring-key" "fetch-key" dian.id
    "Dian slips into Violet Watchmaker and comes back with the small, plain key in her hand. ‘I can do the adjustment later,’ she says. ‘I'll put this back on its hook before we go.’ She keeps it in her own hand, away from the game. Zo makes two quiet taps on the board to show her the sound Ella had missed."
    "Dian brought the bench key out and holds it."
    :after #("key-plan") :reveal #(#(key.id dian.id))
    :pattern "ask ?thing to fetch the key")

   (Beat "discuss" "offer-middles" ella.id
    "Ella listens to Zo's two taps. ‘We could play it as you remember,’ she says. ‘Or we could make a new middle for today. I like the idea of a long pause, then a slide into that circle.’ Zo considers both. ‘I want a turn either way. You choose, Gran, and let our visitor move the counter.’"
    "Ella offered the old middle or a new pause and slide."
    :after #("bring-key") :pattern "offer the choice to ?thing")

   (Beat "old-choice" "choose-old" ella.id
    "Ella points to the two tap line. ‘Let's find our old game again. Zo's sound brought it back to me.’ Zo grins. ‘I'll count, but you can turn it.’ Ella asks you to move the counter to the line when they are ready. For now it remains on the middle square, just where her first guess left it."
    "Ella chose the old middle without moving the counter."
    :after #("discuss") :group "middle-choice"
    :pattern "choose the old middle with ?thing")

   (Beat "old-move" "move-old" middle-square
    "At Ella's nod, you slide the counter from the middle square to the two tap line. Its edge makes a little sound against the board. Zo puts a finger beside the line but leaves the counter to you. ‘That's the place,’ they say. Ella holds up two fingers, ready to count the taps rather than hurry to the end."
    "The visitor moved the counter onto the two tap line."
    :after #("old-choice") :reveal #(#(counter old-line))
    :pattern "slide the counter from ?thing")

   (Beat "old-test" "play-old" zo.id
    "Zo counts, ‘One, two,’ as you tap the counter twice. Ella turns it where it rests on the line. ‘Now the other player has a turn,’ she says, and offers Zo the board. Zo shakes their head with a smile. ‘You remembered the end first. I remembered this bit. We can play the rest together.’ The counter remains on the line."
    "They played the old middle with two taps and a turn."
    :after #("old-move") :pattern "play the two taps with ?thing")

   (Beat "old-return" "return-old-key" dian.id
    "Dian closes her hand around the key. ‘I know that sound now,’ she says. ‘Let me put this away before I join you.’ She goes into the workshop alone, returns the key to its hook, and comes back outside. Ella is keeping the counter on the line for Zo. Dian holds out an empty hand for her next turn."
    "Dian returned the bench key to its hook."
    :after #("old-test") :reveal #(#(key.id shop.id))
    :pattern "ask ?thing to return the key after the taps")

   (Beat "old-end" "finish-old" ella.id
    "Ella offers Dian the next turn. ‘Two taps, then turn. I can hear it even with my eyes shut.’ Zo gives the board a gentle tap and waits for Dian to begin. The counter is still on the two tap line; nobody has sent it home yet. Ella makes room beside her, and Dian takes the place."
    "The old game is ready to continue."
    :after #("old-return") :pattern "continue the old game with ?thing")

   (Beat "new-choice" "choose-new" ella.id
    "Ella points to the circle. ‘I'd like to make a middle for today. Let's pause, then slide into that little round place.’ Zo nods. ‘Can the pause last as long as a breath?’ Ella takes a slow breath to try it and laughs. The counter is still on the middle square; she asks you to move it when they begin."
    "Ella chose a new middle without moving the counter."
    :after #("discuss") :group "middle-choice"
    :pattern "choose a new middle with ?thing")

   (Beat "new-move" "move-new" middle-square
    "You wait for Ella's breath, then slide the counter from the middle square into the pause circle. It stops just inside the round line. Zo leans close to see whether it crossed the edge. ‘It fits!’ they say. Dian watches with the key in her hand. Ella holds her own hand still, pleased with the pause before the next turn."
    "The visitor moved the counter into the pause circle."
    :after #("new-choice") :reveal #(#(counter new-circle))
    :pattern "slide the counter through ?thing")

   (Beat "new-test" "play-new" zo.id
    "Zo takes a breath, then asks Ella to take one too. They wait together, and you give the counter a short slide within the circle. ‘The next person can choose how long to pause,’ Zo says. Ella likes that. ‘Then every turn might sound different.’ The counter stops inside the circle, not on the two tap line."
    "They played the new middle with a pause and a slide."
    :after #("new-move") :pattern "play the long pause with ?thing")

   (Beat "new-return" "return-new-key" dian.id
    "‘A breath is just enough time for me to remember my key,’ Dian says. She goes into the workshop alone and puts it back on the hook. When she comes outside, Zo is holding a breath and making Ella laugh. Dian takes a place beside the board. Her hand is empty, and she asks for the next pause."
    "Dian returned the bench key to its hook."
    :after #("new-test") :reveal #(#(key.id shop.id))
    :pattern "ask ?thing to return the key after the pause")

   (Beat "new-end" "finish-new" ella.id
    "Ella gives Dian the next turn. ‘You can make your pause as long as you like, but I might laugh before it's over.’ Zo draws a breath and holds it, looking at Dian. The counter waits in the pause circle. Dian makes a very stern face, and Ella has to cover her mouth with her hand."
    "The new game is ready to continue."
    :after #("new-return") :pattern "continue the new game with ?thing")

   (Beat "board-mark" "find-crease" board
    "You smooth a lifted corner of the game board. A small crease shows beside the two tap line, with two pale marks close together. Ella bends to see them. ‘We must have pressed there often,’ she says. Zo is pleased with the marks, though they point out that a mark alone doesn't say what anyone did with the counter."
    "The visitor revealed a crease with two pale marks."
    :after #("correction") :reveal #(#(crease board))
    :pattern "smooth the corner of ?thing")

   (Beat "zo-memory" "hear-memory" zo.id
    "Zo holds two fingers close together. ‘I remember the taps because Ella made them sound like little feet. I thought one foot had gone missing when she tried just one.’ They make the sound on their sleeve and smile at her. Ella answers with two taps on her knee. Zo says the turn came after both taps, not between them."
    "Zo explained how they remembered the two taps."
    :after #("correction") :pattern "ask ?thing about the sound")

   (Beat "ella-ending" "hear-ending" ella.id
    "‘At the end we bring the counter home,’ Ella says. ‘I remembered that part from the first. It was the bit in between that went away.’ She makes a small circle with her finger in the air. ‘I don't mind having help with it. I do mind when people finish a game for me before I've had my turn.’"
    "Ella described the ending she remembered."
    :after #("listen") :pattern "ask ?thing about the ending")

   (Beat "dian-key-detail" "hear-key-detail" dian.id
    "Dian describes the key she brought from the workshop: small, plain and made of steel. ‘It's for an adjustment, not a game piece. I took it off its hook so I could use it later, and I want it back there before we go.’ Zo says a key would make a very odd counter. Dian agrees, and keeps the key in her hand."
    "Dian explained the key's use and her plan for it."
    :after #("bring-key") :pattern "ask ?thing about the small key")

   (Beat "turning-sound" "hear-turning" turning
    "At the turning into Low Meadow, you can still hear two faint taps from Violet Row. A breeze moves along the hedge, carrying the sound away and then letting it come back. Ella calls that she will wait for you before the next part of the game. Zo calls back, ‘It was two!’ You can return to the board with that sound in mind."
    "The visitor heard the two taps from the turning."
    :after #("correction") :pattern "listen at ?thing")
   )
  :rooms [street.id meadow.id shop.id home.id]
  :closed [shop.id home.id]
  :cast {dian.id street.id ella.id street.id zo.id street.id}
  :props {key.id shop.id
          board street.id
          start-square street.id
          middle-square street.id
          old-line street.id
          new-circle street.id
          counter start-square
          crease None
          turning meadow.id}
  :local {board (Entity "feature" "the game board" #("board")
                   "A small board with a start square, a middle square, a two tap line and a pause circle.")
          start-square (Entity "feature" "the start square" #("start square")
                          "The square where Ella and Zo begin their game.")
          middle-square (Entity "feature" "the middle square" #("middle square")
                           "A square between the start and the places for the middle.")
          old-line (Entity "feature" "the two tap line" #("two tap line" "line")
                     "A short line on the board, with room for the counter.")
          new-circle (Entity "feature" "the pause circle" #("pause circle" "circle")
                       "A small round place on the board, with room for the counter.")
          counter (Entity "feature" "the game counter" #("counter")
                    "A small, round game piece with a smooth edge.")
          crease (Entity "feature" "the board crease" #("crease")
                   "A crease beside the two tap line has two pale marks close together.")
          turning (Entity "feature" "the meadow turning" #("turning")
                    "The turning between Low Meadow and Violet Row.")}
  :fixtures [key.id board start-square middle-square old-line new-circle counter crease turning]
  :open-holders {board "on" start-square "on" middle-square "on"
                 old-line "on" new-circle "in"}
  :aliases {dian.id #("dian") ella.id #("ella") zo.id #("zo")
            key.id #("bench key" "key")}
  :answers {"where is the counter" counter-place
            "where is the key" key-place
            "what did zo correct" correction-state
            "what is the middle" middle-state
            "what happened to ellas guess" guess-state
            "what does dian want" dian-plan}
  :village v))

(setv common #("listen to ella begin"
               "where is the counter"
               "try the middle with ella"
               "where is the counter"
               "hear zo correct the guess"
               "hear dian explain the key"
               "where is the key"
               "ask dian to fetch the key"
               "where is the key"
               "offer the choice to ella"))

(setv old-route #("choose the old middle with ella"
                  "where is the counter"
                  "slide the counter from middle square"
                  "where is the counter"
                  "play the two taps with zo"
                  "where is the key"
                  "ask dian to return the key after the taps"
                  "where is the key"
                  "continue the old game with ella"))

(setv new-route #("choose a new middle with ella"
                  "where is the counter"
                  "slide the counter through middle square"
                  "where is the counter"
                  "play the long pause with zo"
                  "where is the key"
                  "ask dian to return the key after the pause"
                  "where is the key"
                  "continue the new game with ella"))

(setv walkthroughs
 {"old-end" (+ common old-route)
  "new-end" (+ common new-route)})

(setv optional-walkthroughs
 {"old-end" (+ common
               #("smooth the corner of board"
                 "ask zo about the sound"
                 "ask ella about the ending"
                 "ask dian about the small key"
                 "go to low meadow"
                 "listen at turning"
                 "go to violet row")
               old-route)
  "new-end" (+ common
               #("ask zo about the sound"
                 "smooth the corner of board"
                 "ask dian about the small key"
                 "go to low meadow"
                 "listen at turning"
                 "go to violet row")
               new-route)})
