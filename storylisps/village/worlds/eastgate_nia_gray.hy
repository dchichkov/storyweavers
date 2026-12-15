"Three cards and a missing middle on Gravel Cross."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      nia (v.fact "nia-gray")
      jem (v.fact "jem-nash")
      bina (v.fact "bina-gray")
      road (v.fact "gravel-cross")
      home (v.fact "eastgate-27-gravel-cross"))

(assert (= (get nia.fields "age") 9))
(assert (and (= (get nia.fields "pronouns") "she")
             (= (get jem.fields "pronouns") "they")
             (= (get bina.fields "pronouns") "she")))
(assert (and (in bina.id (jem.targets "neighbor"))
             (in nia.id (bina.targets "child"))))
(assert (= (road.attribute "access") "open"))
(assert (= (get home.fields "access") "family"))

(setv entry-room road.id
      anchor-facts #("nia-gray" "jem-nash" "bina-gray" "gravel-cross"
                     "eastgate-27-gravel-cross")
      start-card "nia-game-start-card"
      middle-card "nia-game-middle-card"
      end-card "nia-game-end-card"
      red "nia-game-red-counter"
      blue "nia-game-blue-counter")

(defn red-place [w] (at-item w red))
(defn blue-place [w] (at-item w blue))

(defn mistake-state [w]
  (cond
    (in "correction" w.story)
    "Jem sent red to the end without waiting for blue. Nia remembered that red had to wait. Jem accepted the correction, though neither of them had all the old words."
    (in "wrong-jump" w.story)
    "Jem sent red straight to the end. Nia has not yet had her say about that move."
    True
    "Jem has not yet tried the move they have in mind."))

(defn choice-state [w]
  (cond
    (in "choose-old" w.story)
    "They chose to try the old game. The choice itself did not move a counter."
    (in "choose-new" w.story)
    "They chose to make a new game. The choice itself did not move a counter."
    True
    "They have not chosen which game to play."))

(defn words-state [w]
  (cond
    (in "old-words" w.story)
    "Jem remembered the words ‘red waits while blue speaks’. They are not sure those were the exact old words."
    (in "new-word" w.story)
    "Jem chose ‘wind’ for the new game. It is a new word for this turn, not a recovered piece of the old game."
    (in "correction" w.story)
    "Nia remembers that red had to wait for blue. The exact words for the middle are still missing."
    True
    "Jem has lost the words for the middle of the game."))

(defn game-state [w]
  (cond
    (in "old-end" w.story)
    "They played the remembered waiting turn. Red rests on the middle card and blue is on the end card."
    (in "new-end" w.story)
    "They played their new turn. Blue rests on the middle card and red is on the start card."
    (in "old-blue" w.story)
    "Blue has passed red to the end card. Nia has not yet finished the turn."
    (in "old-red" w.story)
    "Red is on the middle card for the waiting turn. Blue has not yet been sent past it."
    (in "new-red" w.story)
    "Red has gone back to the start card. Jem has not yet finished the new turn."
    (in "new-blue" w.story)
    "Blue is on the middle card for the new turn. Red has not yet gone back."
    (in "wrong-jump" w.story)
    "Jem sent red to the end; blue stayed on the start card."
    True
    "Both counters are on the start card."))

(setv story-type
  (connected-story
    "Nia and the Missing Middle"
    road.id
    "‘It's gone!’ Jem says, looking at three cards on the paving of Gravel Cross. Two counters sit on the first card, but Jem has forgotten the middle of the game. Nia crouches beside them; Bina stands close enough to hear. The cards belong to this game, not to the road. A little wind lifts one corner and lets it fall."
    "Help Nia and Jem find a way through the missing middle."
    {"old-end" #("waiting-turn" "The old words are not quite certain, but the waiting turn has been played.")
     "new-end" #("wind-turn" "The new turn has a word of its own and a different place for each counter.")}
    #(
      (Beat "greet-nia" "hear-nia" nia.id
        "Nia catches the lifting corner with one boot. ‘Don't let Jem finish without me,’ she says with a smile. ‘Last time the red one had to wait for the blue one. I remember that bit.’ Jem raises both hands. ‘I remember the start and the end. In the middle I've got nothing but a very good blank.’ Bina gives a quiet laugh."
        "Nia remembers a wait between the counters."
        :pattern "hear ?thing about the game")

      (Beat "hear-jem" "hear-jem" jem.id
        "Jem points to the three cards in a row. ‘Start, middle, end. We used the red and blue counters to get from one to the other. I thought I could show Nia again, and now look at me.’ They lower their voice. ‘I want the old game back if we can find it. I don't want to make up a memory and call it true.’"
        "Jem wants to recover the old game without pretending."
        :after #("greet-nia")
        :pattern "listen to ?thing describe the cards")

      (Beat "wrong-jump" "try-jump" jem.id
        "Jem picks up red and sends it straight to the end card. ‘There. Blue follows, perhaps?’ The counter clicks against the thick paper. Nia's smile goes away. Bina leans down, watching Nia rather than touching either piece. Jem looks pleased for a moment, then sees Nia's face. Blue is still on the start card; red is alone at the end."
        "Jem tried sending red straight to the end."
        :after #("hear-jem")
        :reveal #(#(red end-card))
        :pattern "try the jump with ?thing")

      (Beat "correction" "hear-correction" nia.id
        "‘No, Jem. You said red had to wait for blue,’ Nia says. ‘If red goes all the way without blue having a turn, what is it waiting for?’ Jem looks from one counter to the other. ‘You're right. I missed the wait.’ They leave red where it landed. Nia cannot remember the exact middle words either, but she is sure about the wait."
        "Nia corrected Jem's jump; red is still at the end."
        :after #("wrong-jump")
        :pattern "hear ?thing correct the jump")

      (Beat "bina-witness" "hear-bina" bina.id
        "Bina taps a finger against her own knee. ‘I heard Nia say “wait” before Jem made that jump,’ she says. ‘I didn't hear the missing words.’ She is a painter, and the three pale cards have given her an idea: the spaces between the cards can matter as much as the cards themselves. Nia stretches a finger across one gap."
        "Bina heard Nia name the wait before the jump."
        :after #("correction")
        :pattern "hear what ?thing noticed")

      (Beat "point-gap" "point-gap" middle-card
        "You point to the middle card, then to the space on either side. Nia follows your finger. ‘Red could stop here instead of going all the way,’ she says. Jem nods, but does not touch the counter. ‘That might be how the old turn worked. Or we could use the middle for something new.’ The corner of the card lifts and settles again."
        "The visitor pointed out a place for a waiting turn."
        :after #("bina-witness")
        :pattern "point out the gap beside ?thing")

      (Beat "discuss" "weigh-games" nia.id
        "Nia holds her hands over the cards without moving them. ‘We could bring red back to the middle and try the wait I remember. Or blue could go to the middle first, and we could make a new turn.’ Jem likes the first idea; Nia is curious about the second. Bina says she will watch either game. Both counters stay where they are."
        "Nia offered a remembered turn or a new turn."
        :after #("point-gap")
        :pattern "weigh the two games with ?thing")

      (Beat "choose-old" "choose-wait" nia.id
        "‘Let's try the wait,’ you say. Nia nods, pleased to have her remembered piece used. Jem bends closer. ‘I'll see if the words come back when red is in the middle.’ No one moves a counter yet. Bina holds the edge of the middle card with one finger so the breeze will not lift it while you reach across."
        "The group chose the remembered waiting turn."
        :after #("discuss")
        :group "game-choice"
        :pattern "choose the waiting game with ?thing")

      (Beat "old-red" "return-red" red
        "You slide red from the end card back to the middle card. It makes a small dry sound on the paper. ‘That's better,’ Nia says. She holds blue still with a fingertip. Jem watches the space between the counters, then closes their eyes for a moment. Bina takes her finger off the card; this time its corner stays down."
        "The visitor moved red from the end to the middle."
        :after #("choose-old")
        :reveal #(#(red middle-card))
        :pattern "slide ?thing back to the middle")

      (Beat "old-words" "recover-words" jem.id
        "‘Red waits while blue speaks,’ Jem says at last. ‘That feels close. I can't say it is exactly what we used before.’ Nia tries the words in a bright voice, leaving a space after ‘waits’. She likes how the pause sounds. Jem points toward the end card. ‘Blue can pass red after the words. Shall we try that?’"
        "Jem found possible words for the waiting turn."
        :after #("old-red")
        :pattern "recover the middle words with ?thing")

      (Beat "old-blue" "send-blue" blue
        "You send blue from the start card past the waiting red counter to the end. Nia says the words as blue travels: ‘Red waits while blue speaks.’ Red stays on the middle card. Jem gives the end card a little nod, as if it has answered a difficult question. Bina smiles. ‘That pause has a shape now,’ she says."
        "The visitor sent blue past red to the end."
        :after #("old-words")
        :reveal #(#(blue end-card))
        :pattern "send ?thing past the waiting counter")

      (Beat "old-end" "finish-wait" nia.id
        "Nia repeats the turn with her hands in the air, leaving the counters where they are. ‘Red waits, blue speaks, and blue goes past.’ Jem tries it too and almost says ‘jumps’ instead. Nia catches the word and they both laugh. ‘We found a way through,’ Jem says. ‘I'll keep the part we're not sure of a little loose.’"
        "Nia and Jem finished the waiting turn."
        :after #("old-blue")
        :pattern "finish the waiting turn with ?thing")

      (Beat "choose-new" "choose-wind" nia.id
        "‘Let's make a new turn,’ you say. Nia grins. ‘Blue first, then!’ Jem looks a little doubtful, but makes room beside the cards. ‘All right. I can miss the old middle and still try a new one.’ Bina asks what the pieces should do. Nia points, without touching them: blue to the middle, then red back to the start."
        "The group chose a new turn for the counters."
        :after #("discuss")
        :group "game-choice"
        :pattern "choose the new game with ?thing")

      (Beat "new-blue" "advance-blue" blue
        "You slide blue from the start card onto the middle card. Nia gives a quick clap. ‘Blue gets to go first this time.’ Jem watches it settle and stops looking doubtful. ‘But what happens in the middle?’ they ask. Nia says the player whose turn it is can give the turn a word. Red remains at the end for now."
        "The visitor moved blue from the start to the middle."
        :after #("choose-new")
        :reveal #(#(blue middle-card))
        :pattern "slide ?thing into the middle")

      (Beat "new-word" "name-wind" jem.id
        "Jem considers the cards, then says, ‘Wind.’ At once a corner flutters against Bina's boot. ‘A good word,’ she says quietly. Nia decides that the word goes between the two moves: blue comes in, somebody says a word, and red goes back. Jem repeats ‘wind’ in a low voice. It is a new rule, not a claim about the old game."
        "Jem gave the new turn the word wind."
        :after #("new-blue")
        :pattern "find a new word with ?thing")

      (Beat "new-red" "send-red" red
        "You move red from the end card back to the start. It passes the middle card without touching blue. ‘Wind!’ Jem says, a little louder this time. Nia points to the two separated counters. ‘Now we can start another turn from there, if we want.’ Bina presses down the moving corner and lets it go when the air is still."
        "The visitor moved red from the end to the start."
        :after #("new-word")
        :reveal #(#(red start-card))
        :pattern "send ?thing back to the start")

      (Beat "new-end" "finish-wind" jem.id
        "Jem says ‘wind’ once more and holds out a hand for Nia to choose the next word. She thinks for a long moment, then says, ‘Boot.’ Bina laughs at that. The counters stay on their cards while the three of them try saying the two words together. Jem is still not sure of the old middle, but wants another turn of this one."
        "Jem and Nia finished the new wind turn."
        :after #("new-red")
        :pattern "finish the wind turn with ?thing")

      (Beat "nia-sound" "hear-rhythm" nia.id
        "Nia taps her knee, waits, and taps it again. ‘I remember a space like that,’ she says. ‘I don't know if we used the same words every time.’ She offers you a turn at the little rhythm. When you leave too short a space, she gives you a curious look and tries it again, slower. Jem listens without filling in the silence."
        "Nia shared the rhythm she remembers."
        :after #("correction")
        :pattern "hear the rhythm from ?thing")

      (Beat "jem-memory" "hear-memory" jem.id
        "‘I can see us playing with the colors,’ Jem says, ‘but I can't see every move.’ They make a small circle in the air with one finger. ‘I was so sure the end came next that I stopped listening to the middle.’ Nia says she has forgotten games too. Jem gives her a smile to thank her and lets the circle fall."
        "Jem described the gap in their memory."
        :after #("correction")
        :pattern "hear the missing memory from ?thing")

      (Beat "bina-cards" "hear-shapes" bina.id
        "Bina points to the dots on the cards: one, two, three. ‘I like that you can see the order without a lot of words,’ she says. ‘The spaces are wide enough to show a move, too.’ She works with color, but today she likes the little dark dots. Nia asks whether Bina would choose red or blue; Bina says blue, because it looks like the sky."
        "Bina described the cards and chose a favorite color."
        :after #("bina-witness")
        :pattern "hear about the card shapes from ?thing")

      (Beat "trace-middle" "trace-border" middle-card
        "You trace the border of the middle card with a finger, without moving it. The paper has a soft, rough edge. Nia traces a border in the air beside yours. ‘A place can be small and still have room for a turn,’ she says. Jem tries the same motion with a broad hand and almost draws a circle instead of a square."
        "The visitor followed the edge of the middle card without moving it."
        :after #("point-gap")
        :pattern "trace the border of ?thing")
    )
    :rooms [road.id home.id]
    :closed [home.id]
    :cast {nia.id road.id jem.id road.id bina.id road.id}
    :props {start-card road.id middle-card road.id end-card road.id
            red start-card blue start-card}
    :local {
      start-card (Entity "feature" "start card" #("start card")
                         "A thick pale card with one dark dot.")
      middle-card (Entity "feature" "middle card" #("middle card")
                          "A thick pale card with two dark dots and a soft edge.")
      end-card (Entity "feature" "end card" #("end card")
                       "A thick pale card with three dark dots.")
      red (Entity "feature" "red counter" #("red counter")
                  "A small red counter, smooth on one side.")
      blue (Entity "feature" "blue counter" #("blue counter")
                   "A small blue counter, smooth on one side.")}
    :fixtures [start-card middle-card end-card red blue]
    :open-holders {start-card "on" middle-card "on" end-card "on"}
    :aliases {nia.id #("nia") jem.id #("jem") bina.id #("bina")}
    :answers {
      "where is the red counter" red-place
      "where is the blue counter" blue-place
      "what did nia correct" mistake-state
      "which game did they choose" choice-state
      "what words do they remember" words-state
      "how is the game going" game-state}
    :village v))

(setv common
  #("hear nia about the game"
    "where is the red counter"
    "where is the blue counter"
    "listen to jem describe the cards"
    "try the jump with jem"
    "where is the red counter"
    "where is the blue counter"
    "hear nia correct the jump"
    "hear what bina noticed"
    "point out the gap beside middle card"
    "weigh the two games with nia"))

(setv old-path
  #("choose the waiting game with nia"
    "which game did they choose"
    "where is the red counter"
    "where is the blue counter"
    "slide red counter back to the middle"
    "where is the red counter"
    "where is the blue counter"
    "recover the middle words with jem"
    "where is the red counter"
    "where is the blue counter"
    "send blue counter past the waiting counter"
    "where is the red counter"
    "where is the blue counter"
    "finish the waiting turn with nia"))

(setv new-path
  #("choose the new game with nia"
    "which game did they choose"
    "where is the red counter"
    "where is the blue counter"
    "slide blue counter into the middle"
    "where is the red counter"
    "where is the blue counter"
    "find a new word with jem"
    "where is the red counter"
    "where is the blue counter"
    "send red counter back to the start"
    "where is the red counter"
    "where is the blue counter"
    "finish the wind turn with jem"))

(setv walkthroughs {
  "old-end" (+ common old-path)
  "new-end" (+ common new-path)})

(setv optional-walkthroughs {
  "old-end" (+ common
    #("hear the rhythm from nia"
      "hear the missing memory from jem"
      "hear about the card shapes from bina"
      "trace the border of middle card"
      "what did nia correct"
      "what words do they remember")
    old-path)
  "new-end" (+ common
    #("hear about the card shapes from bina"
      "trace the border of middle card"
      "hear the rhythm from nia"
      "hear the missing memory from jem"
      "how is the game going")
    new-path)})
