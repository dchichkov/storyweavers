"An interrupted game on Milk Row."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      tin (v.fact "lia-kent-pocket-tin")
      lia (v.fact "lia-kent")
      mel (v.fact "mel-kent")
      enzo (v.fact "enzo-lane")
      home (v.fact "eastgate-25-milk-row")
      road (v.fact "milk-row")
      board "kent-game-board"
      tray "kent-game-tray"
      patch "kent-game-patch"
      stone "kent-game-stone")

(assert (= (tin.one "owner") lia.id))
(assert (and (tin.allowed? "shift" lia.id) (tin.allowed? "lend" lia.id)))
(assert (and (= (get lia.fields "pronouns") "she")
             (= (get mel.fields "pronouns") "they")
             (= (get enzo.fields "pronouns") "he")))
(assert (and (= (get home.fields "access") "family")
             (= (tin.one "kept-at") home.id)))
(assert (and (= (road.attribute "access") "open")
             (in "market-walk" (road.targets "joins"))
             (in enzo.id (lia.targets "neighbor"))))

(setv entry-room road.id
      anchor-facts #("lia-kent-pocket-tin" "lia-kent" "mel-kent"
                     "enzo-lane" "eastgate-25-milk-row" "milk-row"
                     "market-walk"))

(defn tin-place [w] (at-item w tin.id))
(defn stone-place [w] (at-item w stone))

(defn promise-state [w]
  (if (in "promise" w.story)
    "Lia remembers promising to move her own tin. The players also promised not to play Mel's turn for them; Mel can ask the visitor to move the stone."
    "Lia has not yet explained the promise. The tin is hers, and she is holding it."))

(defn guess-state [w]
  (cond
    (in "test-guess" w.story)
      "Enzo tried to go twice. Mel noticed that their turn had been missed, and Enzo accepted the mistake."
    (in "wrong-middle" w.story)
      "Enzo has moved the stone to the patch, but Mel has not yet tested his guess."
    True
      "Enzo cannot remember the middle of the game. He has not yet tried a move."))

(defn game-state [w]
  (cond
    (in "old-end" w.story) "The players finished a game with the middle Enzo remembered."
    (in "new-end" w.story) "The players finished their new game, with Mel choosing the turn."
    (in "old-play" w.story) "Mel has played the remembered turn; Enzo has not yet finished the game."
    (in "new-play" w.story) "Mel has played the new turn; Lia has not yet finished the game."
    (in "old-choice" w.story) "The players chose to try to recover the old middle."
    (in "new-choice" w.story) "The players chose to make a new middle."
    (in "test-guess" w.story) "The wrong guess has been tested. The players have not chosen what to try next."
    True "The game has stopped in the middle."))

(defn turn-state [w]
  (cond
    (in "old-play" w.story) "Mel chose the remembered turn and asked the visitor to move the stone."
    (in "new-play" w.story) "Mel chose the new turn and asked the visitor to move the stone."
    (in "old-start" w.story) "Mel chose a place to begin again and asked the visitor to move the stone there."
    (in "new-start" w.story) "Mel chose a new starting place and asked the visitor to move the stone there."
    (in "test-guess" w.story) "Mel has found the missed turn, but has not yet chosen a move to repair it."
    True "Mel is waiting for a turn that Enzo cannot quite remember."))

(setv story-type
 (connected-story
  "Lia's Tin and the Missing Middle"
  road.id
  "Enzo says, ‘And then you—oh.’ He stops with his hand over a little stone. On Milk Row, Mel waits beside a chalk board, while Lia holds a small blue tin. Enzo is older than Lia and has played this game with them before, but the middle has gone from his mind. A breeze runs along the paved street. Mel says, ‘Please don't finish my turn for me.’"
  "Help the players recover the missing middle, or make a new one together."
  {"old-end" #("remembered-middle" "The tin is beside the board, and the stone rests on the tray.")
   "new-end" #("new-middle" "The tin rests on the tray, and the stone is on the board.")}
  #(
    (Beat "opening" "hear-game" mel.id
      "Mel points to the little board. ‘We start with the stone on the tray. At the end, somebody says a word. It's the bit between that Enzo can't remember.’ They want a real turn, not just a chance to watch the others. Enzo gives a bright, uncertain laugh. ‘I know there was a pause. I just can't see where it went.’"
      "Mel explained the gap in the game."
      :pattern "ask ?thing about the game")

    (Beat "wrong-middle" "try-middle" enzo.id
      "‘I've got it,’ Enzo says. He lifts the stone from the tray and sets it on the patch beside the board. ‘My turn, then my turn again, and then the word!’ Mel's mouth opens, but Enzo is already looking pleased with himself. Lia says nothing yet. The stone stays on the patch while Mel studies the board."
      "Enzo moved the stone and guessed that he played twice."
      :after #("opening")
      :reveal #(#(stone patch))
      :pattern "try the middle with ?thing")

    (Beat "promise" "recall-promise" lia.id
      "Lia turns the blue tin in her hand. ‘We made a promise when we started. I move my own tin, and nobody plays Mel's turn for them.’ Mel nods. ‘I can still ask for help with a move.’ Lia smiles. ‘Of course. Asking is different from somebody deciding for you.’ Enzo draws his hand back and looks at Mel."
      "Lia recalled who may move the tin and choose Mel's turn."
      :after #("wrong-middle")
      :pattern "recall the promise with ?thing")

    (Beat "test-guess" "test-guess" mel.id
      "Mel points first at Enzo, then at their own empty hand. ‘If you go twice, when do I get a turn?’ Enzo starts to answer, stops, and looks at the stone on the patch. ‘I missed you out. That can't be our middle.’ His voice no longer sounds so bright and certain. Mel doesn't move the stone yet; they want to decide what happens next."
      "Mel found the missed turn in Enzo's guess."
      :after #("promise")
      :pattern "test the guess with ?thing")

    (Beat "old-choice" "choose-memory" enzo.id
      "‘Let's try to find the old middle,’ Enzo says when you suggest listening for it. He taps his knee once and waits, but no answer comes straight away. Mel agrees to try, provided they can choose their own move. Lia keeps the tin in her hand. The stone is still on the patch; choosing to remember has not moved it."
      "The players chose to recover the old middle."
      :after #("test-guess") :group "middle-choice"
      :pattern "follow the old rhythm with ?thing")

    (Beat "old-start" "start-memory" mel.id
      "Mel studies the squares on the board. ‘Put the stone on the first square for me, please. I want to see where we were.’ You lift it from the patch and place it where they point. The chalk feels rough under your finger. Enzo watches without reaching across. ‘That looks right,’ he says, though he still can't remember what comes next."
      "At Mel's request, the visitor moved the stone to the board."
      :after #("old-choice")
      :reveal #(#(stone board))
      :pattern "set the remembered start with ?thing")

    (Beat "old-sound" "hear-memory" enzo.id
      "Enzo taps his knee again. This time Mel waits instead of supplying an answer. ‘One tap, then a pause,’ he says slowly. ‘The next player chooses where the stone goes during the pause. After that, we say a word together.’ His face clears. ‘I was trying to fill the pause with another turn of mine.’ Mel grins. ‘That's the bit.’"
      "Enzo remembered a tap, a pause, and the next player's choice."
      :after #("old-start")
      :pattern "listen for the middle with ?thing")

    (Beat "old-tin" "place-memory-tin" lia.id
      "Lia lowers her tin beside the chalk squares. Its blue face catches a little soft light. ‘There. I used to set it here so we could see where the board ended.’ She keeps her hand clear once it is down. Mel looks from the tin to the stone. Enzo waits for them, his hands folded against his coat."
      "Lia moved her tin onto the board."
      :after #("old-sound")
      :reveal #(#(tin.id board))
      :pattern "set the tin beside the board with ?thing")

    (Beat "old-play" "play-memory" mel.id
      "Enzo taps once. In the quiet that follows, Mel points to the tray. ‘There, please.’ You move the stone from the board to the tray. Mel watches it settle, then says, ‘Ready.’ Enzo lets out the breath he was holding. The blue tin remains beside the squares, and the first square is clear again."
      "Mel chose the remembered turn; the visitor moved the stone to the tray."
      :after #("old-tin")
      :reveal #(#(stone tray))
      :pattern "play the remembered turn with ?thing")

    (Beat "old-end" "finish-memory" enzo.id
      "Enzo looks at Mel. ‘Together?’ They nod, and the two of them say, ‘Home!’ at the same time. Lia laughs at the sudden noise. Enzo doesn't reach for the stone or the tin; he lets the little pause last a moment longer. ‘I remember that part now,’ he says. Mel asks if he wants to play again sometime."
      "The players finished the game with the remembered middle."
      :after #("old-play")
      :pattern "finish the old game with ?thing")

    (Beat "new-choice" "choose-new" mel.id
      "Mel considers Enzo's guess, then shakes their head. ‘We could spend all afternoon looking for the old middle. I'd rather make one we can play now.’ Enzo seems surprised, but his smile returns. Lia says she would like to see what Mel makes. The stone remains on the patch; they have chosen a new game, not yet made a move."
      "The players chose to make a new middle."
      :after #("test-guess") :group "middle-choice"
      :pattern "offer a fresh game to ?thing")

    (Beat "new-start" "start-new" mel.id
      "‘The tray is our start this time,’ Mel says. They ask you to move the stone from the patch onto it. You do, and the stone makes a small click against the tray. ‘Now we can see it clearly,’ Mel says. Enzo bends to look, then catches himself before reaching for it. ‘Your game,’ he says, and straightens up."
      "At Mel's request, the visitor moved the stone to the tray."
      :after #("new-choice")
      :reveal #(#(stone tray))
      :pattern "mark a new start with ?thing")

    (Beat "new-sound" "offer-sound" enzo.id
      "Enzo taps the edge of the tray with one finger. ‘What if that means the next player can choose a square?’ Mel tries the sound with a fingertip. It is a small, sharp click, quite different from Enzo's earlier tap on his knee. ‘Yes,’ they say. ‘But no second tap until I've chosen.’ Enzo lifts both hands and waits."
      "Enzo offered a sound for the new game, and Mel accepted it."
      :after #("new-start")
      :pattern "offer a new sound with ?thing")

    (Beat "new-tin" "place-new-tin" lia.id
      "Lia looks at the tray. ‘Shall my tin be the far edge of the starting place?’ Mel nods, and Lia sets the tin on the tray beside the stone. There is room for both. The blue tin sits still while Enzo tests his little click on the other edge. ‘Now it sounds like a game of ours,’ Lia says."
      "Lia moved her tin onto the tray."
      :after #("new-sound")
      :reveal #(#(tin.id tray))
      :pattern "make a place for the new game with ?thing")

    (Beat "new-play" "play-new" mel.id
      "Enzo gives one click. Mel looks over the chalk squares and points to the one most distant from the tray. ‘Please put it there.’ You carry the stone across and set it on the board. Mel gives a quick nod. ‘That's my turn. Now the next player gets to choose a word that begins with the same sound as the click.’"
      "Mel chose the new turn; the visitor moved the stone to the board."
      :after #("new-tin")
      :reveal #(#(stone board))
      :pattern "play the new turn with ?thing")

    (Beat "new-end" "finish-new" lia.id
      "Lia thinks for a moment, then says, ‘Cake.’ Enzo says, ‘Now I want cake.’ Mel laughs and answers, ‘That's a different game.’ The stone stays on its square, and Lia's tin stays on the tray. Enzo tries the little click once more, then stops before taking another turn. Mel is already thinking of another word."
      "The players finished their new game with a word."
      :after #("new-play")
      :pattern "finish the new game with ?thing")

    (Beat "about-turn" "discuss-turn" mel.id
      "‘A turn isn't just moving a thing,’ Mel says. ‘I want to choose what happens, even if someone else moves it for me.’ They point at a chalk square without touching it. ‘I could ask you to help, or I could change my mind first.’ Enzo listens. ‘I thought going quickly would help,’ he says. ‘I see why it didn't.’"
      "Mel explained what choosing their own turn means."
      :after #("test-guess")
      :pattern "discuss a turn with ?thing")

    (Beat "about-guess" "discuss-guess" enzo.id
      "‘I was so pleased to think of a move that I didn't listen for Mel,’ Enzo says. He rubs his thumb against his coat. ‘I saw a place for the stone and thought that must be the answer. It was only a place for the stone.’ He gives Mel a small smile. ‘Next time I can wait for the question.’"
      "Enzo thought about his earlier guess."
      :after #("test-guess")
      :pattern "discuss the wrong guess with ?thing")

    (Beat "about-tin" "discuss-tin" lia.id
      "Lia says, ‘The tin is mine. I brought it out from home for the game.’ She describes its round edge with a finger in the air. ‘I like that it fits in my hand. I promised to move it myself, so nobody needs to guess whether I've lent it.’ Mel says the blue is easy to see beside the chalk."
      "Lia described her tin and her promise."
      :after #("promise")
      :pattern "discuss the blue tin with ?thing")

    (Beat "about-pause" "discuss-pause" enzo.id
      "Enzo holds up one finger, then lets a few quiet moments pass. ‘I used to think a pause was the empty bit between the interesting parts,’ he says. ‘Mel has shown me it can be the part where somebody gets to decide.’ A step sounds on the pavement farther along Milk Row. Enzo listens to it fade before speaking again."
      "Enzo considered what a pause can offer another player."
      :after #("test-guess")
      :pattern "discuss a pause with ?thing")

    (Beat "about-word" "discuss-word" mel.id
      "Mel says the word at the end doesn't need to be a special one. ‘A word can be funny just because everyone says it at once. Or one person can pick it and make everyone else guess why.’ They give Enzo a look. ‘It doesn't have to be the same every time.’ He tries not to smile and doesn't quite manage it."
      "Mel suggested different ways to use a word in a game."
      :after #("test-guess")
      :pattern "discuss the last word with ?thing")
   )
  :rooms [road.id "market-walk" home.id]
  :closed [home.id]
  :cast {lia.id road.id mel.id road.id enzo.id road.id}
  :props {tin.id lia.id board road.id tray road.id patch road.id stone tray}
  :local
   {board (Entity "feature" "the chalk board" #("board")
            "A small board with chalk squares, set beside the path.")
    tray (Entity "feature" "the game tray" #("tray")
           "A flat tray with room for a small stone and a tin.")
    patch (Entity "feature" "the clear patch" #("patch")
            "A clear patch beside the board.")
    stone (Entity "feature" "the game stone" #("stone")
            "A little round stone used for the game.")}
  :fixtures [tin.id board tray patch stone]
  :open-holders {board "on" tray "on" patch "on"}
  :aliases {lia.id #("lia") mel.id #("mel") enzo.id #("enzo")
            tin.id #("tin" "blue tin")}
  :details {tin.id "Lia's small blue tin has a plain face and a round edge."}
  :answers {"where is the tin" tin-place
            "where is the stone" stone-place
            "what was the promise" promise-state
            "what happened to the guess" guess-state
            "what game are they playing" game-state
            "who chose the turn" turn-state}
  :village v))

(setv common
  #("ask mel about the game"
    "where is the stone"
    "try the middle with enzo"
    "where is the stone"
    "recall the promise with lia"
    "test the guess with mel"))

(setv old-route
  #("follow the old rhythm with enzo"
    "where is the stone"
    "set the remembered start with mel"
    "where is the stone"
    "listen for the middle with enzo"
    "where is the tin"
    "set the tin beside the board with lia"
    "where is the tin"
    "where is the stone"
    "play the remembered turn with mel"
    "where is the stone"
    "finish the old game with enzo"))

(setv new-route
  #("offer a fresh game to mel"
    "where is the stone"
    "mark a new start with mel"
    "where is the stone"
    "offer a new sound with enzo"
    "where is the tin"
    "make a place for the new game with lia"
    "where is the tin"
    "where is the stone"
    "play the new turn with mel"
    "where is the stone"
    "finish the new game with lia"))

(setv walkthroughs
  {"old-end" (+ common old-route)
   "new-end" (+ common new-route)})

(setv optional-walkthroughs
  {"old-end"
    (+ common
       #("discuss a turn with mel"
         "discuss the wrong guess with enzo"
         "discuss the blue tin with lia"
         "discuss a pause with enzo"
         "discuss the last word with mel")
       old-route)
   "new-end"
    (+ common
       #("discuss a turn with mel"
         "discuss the wrong guess with enzo"
         "discuss the blue tin with lia"
         "discuss a pause with enzo"
         "discuss the last word with mel")
       new-route)})
