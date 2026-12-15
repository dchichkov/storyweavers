"An arrow, a drip, and Mira's reply."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      box (v.fact "mira-kaur-chalk-box")
      mira (v.fact "mira-kaur")
      nila (v.fact "nila-kaur")
      home (v.fact "coppermead-21-copper-way")
      road (v.fact "copper-way"))

(assert (= (box.one "owner") mira.id))
(assert (and (box.allowed? "shift" mira.id) (box.allowed? "lend" mira.id)))
(assert (= (box.attribute "base") "card"))
(assert (and (= (get mira.fields "pronouns") "she")
             (= (get nila.fields "pronouns") "she")))
(assert (and (= (get home.fields "access") "family")
             (= (road.attribute "access") "open")
             (in home.id (road.targets "buildings"))
             (= (home.one "street") road.id)))

(setv entry-room road.id
      anchor-facts #("mira-kaur-chalk-box" "mira-kaur" "nila-kaur"
                     "coppermead-21-copper-way" "copper-way")
      paving "drip-arrow-paving"
      board "drip-arrow-board"
      wrong "drip-arrow-right-mark"
      left "drip-arrow-left-mark"
      wet "drip-arrow-wet-patch"
      chalk "drip-arrow-chalk"
      card "drip-arrow-reply-card")

(defn box-place [w]
  (at-item w box.id))

(defn heard-state [w]
  (cond
    (in "hear-nila" w.story)
      "Nila says she heard way, not wait. She thought the call meant she should mark the right turn."
    (in "call-nila" w.story)
      "The call went out as the van rattled past. Nila hasn't yet said what she heard."
    True
      "The call hasn't been made yet."))

(defn turn-state [w]
  (cond
    (in "show-mira" w.story)
      "Mira wants to meet at the left turn. She changed her mind after seeing the wet patch."
    (in "ask-mira" w.story)
      "Mira wants the right turn for its shade. She hasn't seen the wet patch yet."
    True
      "Mira hasn't yet said which turn she wants."))

(defn reply-state [w]
  (cond
    (in "signal-end" w.story)
      "Nila saw the left arrow and agreed to meet at the left turn."
    (in "card-deliver" w.story)
      "Nila read Mira's card and agreed to meet at the left turn."
    (in "signal-draw" w.story)
      "The left arrow has been drawn, but Nila hasn't yet given her reply."
    (in "card-write" w.story)
      "Mira has written her question, but Nila hasn't yet read it."
    True
      "Nila hasn't yet answered the question about the left turn."))

(defn card-place [w]
  (if (in "card-write" w.story)
    (at-item w card)
    "Mira hasn't written a reply card."))

(defn paving-state [w]
  (cond
    (in "signal-draw" w.story)
      "The right arrow was wiped away. A left arrow is on the paving."
    (in "wipe-arrow" w.story)
      "The right arrow was wiped away; there isn't a new arrow."
    (in "wrong-arrow" w.story)
      "Nila's right arrow is on the paving."
    True
      "There isn't an arrow on the paving yet."))

(defn changes [w]
  (+ (paving-state w) " "
     (if (in "test-drip" w.story)
       "A wet patch shows where the water falls. "
       "The wet patch hasn't been found. ")
     (box-place w) " " (card-place w)))

(setv story-type
 (connected-story
  "Mira's Arrow Under the Drip"
  road.id
  "A van rattles along Copper Way just as Mira calls to Nila. At the far end of the pavement, Nila lifts a bit of chalk and points toward the right turn. Mira waves both hands. ‘Wait! I haven't asked you yet!’ The van is too loud for Nila to hear. Mira has her small red chalk box; Nila has one loose piece of chalk."
  "Help Mira and Nila agree on a turn, and leave a reply they can use."
  {"signal-end" #("arrow-reply" "Nila's left arrow remains on the paving, and Mira's chalk box rests on the board.")
   "card-end" #("card-reply" "Nila's reply card rests on the board, and Mira keeps her chalk box.")}
  #(
   (Beat "call-nila" "call-through" nila.id
    "You call, ‘Wait, Nila!’ The van gives a last loud rattle, and your word is lost under it. Nila raises her chalk as if she has understood, but she doesn't call back. Mira presses a hand to her red box. ‘Oh, she thinks we're ready,’ she says. Nila is still at the far end of the pavement, with the chalk just above the ground."
    "The call failed in the noise." :pattern "call through the noise to ?thing")

   (Beat "wrong-arrow" "watch-arrow" nila.id
    "Nila draws a short arrow pointing right. Chalk makes a rasp on the paving, and white dust catches in the little gaps. She stands back, pleased with the clear mark. Mira's smile goes at once. ‘I wanted her to wait for my question,’ she says. Nila looks across the road and gives a bright wave, not yet knowing that the mark is wrong."
    "Nila drew a right arrow by mistake."
    :after #("call-nila") :reveal #(#(wrong paving))
    :pattern "watch the arrow with ?thing")

   (Beat "hear-nila" "hear-mistake" nila.id
    "You go along the pavement to Nila and ask what she heard. ‘Way!’ she says. ‘I thought you wanted me to show the way.’ She looks at the arrow and then at your face. ‘Was it wait?’ She gives a short laugh, though she isn't happy. She had heard Mira talk about the right turn earlier, so the arrow had seemed like a good answer."
    "Nila explained why she drew the right arrow."
    :after #("wrong-arrow") :pattern "ask ?thing what she heard")

   (Beat "ask-mira" "ask-shade" mira.id
    "Mira points toward the right. ‘I thought we could meet there, where there's shade by the low eaves. I wanted to ask Nila first.’ She turns the red box in her hands. ‘She likes to know where we're going before we start drawing.’ Mira has a small flat board on the pavement beside her, ready for a game they have not yet begun."
    "Mira wanted the shaded right turn."
    :after #("wrong-arrow") :pattern "ask ?thing about the right turn")

   (Beat "test-drip" "test-water" mira.id
    "You notice a small drop fall from the edge of the eaves. You touch the paving beneath it, then hold up a wet fingertip for Mira. Another drop lands with a soft plip. The wet patch is small, but it is right where Mira wanted to stand with the board. She bends to look, keeping the chalk box against her coat."
    "The visitor found water falling at the right turn."
    :after #("ask-mira") :reveal #(#(wet paving))
    :pattern "test the drip with ?thing")

   (Beat "show-mira" "show-water" mira.id
    "You show Mira where the next drop lands. She holds the board out, then pulls it back before the water can touch it. ‘I chose the shade, but I didn't see that,’ she says. ‘Let's ask for the left turn instead. It gets more sun, but our board can stay dry.’ She hasn't yet got that question to Nila."
    "Mira changed her mind after seeing the drip."
    :after #("test-drip") :pattern "show the wet place to ?thing")

   (Beat "wipe-arrow" "wipe-error" nila.id
    "You tell Nila that the right arrow isn't the question Mira meant to send. Nila gives you a dry cloth from her pocket, and you rub the mark from the paving. A little white dust stays in the gaps, but the arrow can no longer be read. ‘I should have asked what you said,’ Nila says. ‘I can ask now.’"
    "The visitor wiped away the mistaken arrow."
    :after #("hear-nila" "show-mira") :reveal #(#(wrong None))
    :pattern "wipe the wrong arrow with ?thing")

   (Beat "discuss" "plan-reply" mira.id
    "You return to Mira. She wants to ask Nila to meet at the left turn and get a clear yes or no. ‘We could use an arrow,’ she says, ‘or I could write the question on a card for you to carry.’ She taps her box. ‘If we draw, I'll set this down. If we write, I'll keep it with me.’ Neither plan has started."
    "Mira offered an arrow or a written question."
    :after #("wipe-arrow") :pattern "plan the reply with ?thing")

   (Beat "choose-signal" "choose-arrow" mira.id
    "You choose the arrow. Mira points to a clear part of the paving. ‘Draw it to the left, and I'll know you've sent my question. Then ask Nila to tell you what it means before she answers.’ She still holds her chalk box. The board lies beside her, with enough room on it for the little oval box."
    "The visitor chose an arrow; the box has not moved."
    :after #("discuss") :group "reply-choice"
    :pattern "choose an arrow with ?thing")

   (Beat "set-box" "rest-box" mira.id
    "Mira puts her red chalk box on the flat board. Its round edge rocks once and settles, the gray trim bright against the wood. She keeps the box closed. ‘There,’ she says. ‘I can see it while you draw, and it won't get the wet patch on it.’ She leaves room beside it for a hand but doesn't offer the box to anyone."
    "Mira set her own box on the board."
    :after #("choose-signal") :reveal #(#(box.id board))
    :pattern "ask ?thing to rest the box")

   (Beat "borrow-chalk" "borrow-piece" nila.id
    "You explain the arrow plan to Nila without pointing to either turn. She gives you the loose piece of chalk from her hand. ‘Make it big enough for me to see from here,’ she says. Her fingers are white at the tips. She steps back from the clear paving and waits, leaving you space to make the new mark."
    "Nila lent the visitor her loose piece of chalk."
    :after #("set-box") :reveal #(#(chalk "pack"))
    :pattern "borrow chalk from ?thing")

   (Beat "signal-draw" "draw-left" mira.id
    "With Nila's chalk, you draw a broad arrow pointing left. The chalk catches on a rough bit of paving, so you go over the point once more. Mira follows the line with her eyes. ‘That's the turn I want now,’ she says. Nila can see the mark from the far end, but she hasn't yet said what she thinks it asks."
    "The visitor drew the left arrow."
    :after #("borrow-chalk") :carry #(chalk) :reveal #(#(left paving))
    :pattern "draw the left arrow with ?thing")

   (Beat "signal-end" "read-arrow" nila.id
    "Nila follows the arrow with one finger held in the air. ‘Left turn. Are you asking me to meet Mira there?’ You say yes. ‘Then yes,’ she calls, bright and clear. Mira lifts a hand in answer. The arrow stays on the paving where both can see it, and the loose chalk is still in your hand."
    "Nila read the arrow and agreed to the left turn."
    :after #("signal-draw") :pattern "read the arrow with ?thing")

   (Beat "choose-card" "choose-writing" mira.id
    "You choose a written question. Mira nods and finds a small blank card in her pocket. ‘I'll write the turn and ask Nila to answer. You can carry it to her.’ She holds the card against the board for a moment to make a flat place to write. Her chalk box stays in her other hand; she hasn't written anything yet."
    "The visitor chose a card; the box has not moved."
    :after #("discuss") :group "reply-choice"
    :pattern "choose a card with ?thing")

   (Beat "card-write" "write-question" mira.id
    "Mira writes, ‘Meet at the left turn?’ on the card, making the letters large. She reads it aloud to you, then adds two little boxes for yes and no. ‘That way I can see her answer too,’ she says. She keeps the card in her hand for now, along with her chalk box. The board stays clear."
    "Mira wrote a question with spaces for Nila's reply."
    :after #("choose-card") :reveal #(#(card mira.id))
    :pattern "ask ?thing to write the question")

   (Beat "card-carry" "carry-question" mira.id
    "Mira passes you the card. You hold it by the edge so your thumb doesn't cover the question. ‘Please let her choose either answer,’ Mira says. ‘I don't want another mark that only looks like an answer.’ The letters are dark and easy to read. Mira keeps her red box while you go toward Nila along the pavement."
    "Mira gave the visitor the written question."
    :after #("card-write") :reveal #(#(card "pack"))
    :pattern "carry the question from ?thing")

   (Beat "card-deliver" "deliver-question" nila.id
    "You give Nila the card. She reads the question twice, then makes a clear tick in the yes box with her chalk. ‘Left, not right. Yes, I'll meet her there.’ She turns the card so you can see the tick. ‘I like this,’ she says. ‘Even if another van comes, the question won't get lost in the noise.’"
    "Nila read the card and marked yes."
    :after #("card-carry") :carry #(card) :reveal #(#(card nila.id))
    :pattern "deliver the question to ?thing")

   (Beat "card-place" "display-reply" nila.id
    "Nila brings the card to Mira and lays it on the flat board, with the tick facing up. Mira leans close enough to read it and gives Nila a quick smile. The card is separate from the chalk box, which Mira still holds. Nila keeps her piece of chalk. The board now gives the written answer a place where both sisters can see it."
    "Nila placed her answered card on the board."
    :after #("card-deliver") :reveal #(#(card board))
    :pattern "display the answer with ?thing")

   (Beat "card-end" "finish-card" mira.id
    "Mira reads the tick and looks up. ‘Left it is.’ Nila shades her eyes and points toward the turn. ‘I can go there without guessing this time.’ Mira laughs and asks her to wait while the board is ready. Nila says she will. The question has an answer, and the sisters have not had to shout it over another van."
    "Mira saw Nila's written yes."
    :after #("card-place") :pattern "finish the card reply with ?thing")

   (Beat "why-shade" "remember-shade" mira.id
    "Mira remembers why she had wanted the right turn. ‘The wall makes a long bit of shade there. I thought our drawing would be easier to see.’ She rubs a bit of chalk from her sleeve. ‘I didn't know about the drop when I said that.’ She is talking about her earlier choice, before you showed her the wet paving."
    "Mira explained her earlier choice of shade."
    :after #("ask-mira") :pattern "ask ?thing why she wanted shade")

   (Beat "why-arrow" "remember-arrow" nila.id
    "Nila holds her hands apart to show how long she made the first arrow. ‘I thought a big mark would help Mira see which way I meant. I didn't know she was asking me to wait.’ She smiles, though her face is warm. ‘Next time I don't hear a word, I can ask for it again before I draw.’"
    "Nila explained the size of her first arrow."
    :after #("hear-nila") :pattern "ask ?thing about the first arrow")

   (Beat "board-story" "notice-board" mira.id
    "Mira shows you a pale chalk line along the edge of her board. ‘That's from the last game. I like having a place we can both see.’ She doesn't explain the old game, and you don't need to know it for this one. The board is broad enough for a small card or her chalk box, with a little space left over."
    "Mira showed an old chalk line on her board."
    :after #("ask-mira") :pattern "notice the board with ?thing")

   (Beat "listen-again" "remember-noise" nila.id
    "Nila listens as the sound of the van grows faint. ‘I heard the end of your word, but not the beginning,’ she says. She makes a little shape with her mouth. ‘Wait and way are close when a van is rattling. I was so sure I knew what you meant that I didn't ask.’ She taps the chalk dust from one finger."
    "Nila described what the van covered."
    :after #("hear-nila") :pattern "listen to the noise with ?thing")
  )
  :rooms [road.id home.id]
  :closed [home.id]
  :cast {mira.id road.id nila.id road.id}
  :props {box.id mira.id
          paving road.id board road.id chalk nila.id
          wrong None left None wet None card None}
  :local {paving (Entity "feature" "the clear paving" #("paving")
                   "A clear stretch of pavement with little gaps between the stones.")
          board (Entity "feature" "Mira's flat board" #("board")
                  "A small flat board Mira brought for a drawing game.")
          wrong (Entity "feature" "the right arrow" #("right arrow")
                  "A chalk arrow pointing toward the right turn.")
          left (Entity "feature" "the left arrow" #("left arrow")
                 "A broad chalk arrow pointing toward the left turn.")
          wet (Entity "feature" "the wet patch" #("wet patch")
                "A small patch of paving beneath the dripping eaves.")
          chalk (Entity "item" "the loose chalk" #("chalk" "piece of chalk")
                  "A loose piece of white chalk.")
          card (Entity "item" "the reply card" #("card" "reply card")
                 "A small card with Mira's question and spaces for an answer.")}
  :fixtures [box.id paving board wrong left wet]
  :open-holders {paving "on" board "on"}
  :aliases {mira.id #("mira") nila.id #("nila") box.id #("chalk box" "box")}
  :answers {"where is miras chalk box" box-place
            "what did nila hear" heard-state
            "which turn does mira want" turn-state
            "what is nilas reply" reply-state
            "where is the reply card" card-place
            "what is on the paving" paving-state
            "what has changed" changes}
  :village v))

(setv question "what has changed"
      common
      #("call through the noise to nila"
        "what has changed"
        "watch the arrow with nila"
        "what has changed"
        "ask nila what she heard"
        "ask mira about the right turn"
        "what has changed"
        "test the drip with mira"
        "what has changed"
        "show the wet place to mira"
        "what has changed"
        "wipe the wrong arrow with nila"
        "what has changed"
        "plan the reply with mira")
      arrow-route
      #("choose an arrow with mira"
        "what has changed"
        "ask mira to rest the box"
        "what has changed"
        "borrow chalk from nila"
        "what has changed"
        "draw the left arrow with mira"
        "what has changed"
        "read the arrow with nila")
      card-route
      #("choose a card with mira"
        "what has changed"
        "ask mira to write the question"
        "what has changed"
        "carry the question from mira"
        "what has changed"
        "deliver the question to nila"
        "what has changed"
        "display the answer with nila"
        "what has changed"
        "finish the card reply with mira")
      optional-prefix
      #("call through the noise to nila"
        "what has changed"
        "watch the arrow with nila"
        "what has changed"
        "ask nila what she heard"
        "ask nila about the first arrow"
        "listen to the noise with nila"
        "ask mira about the right turn"
        "ask mira why she wanted shade"
        "notice the board with mira"
        "what has changed"
        "test the drip with mira"
        "what has changed"
        "show the wet place to mira"
        "which turn does mira want"
        "what has changed"
        "wipe the wrong arrow with nila"
        "what has changed"
        "plan the reply with mira"))

(setv walkthroughs
      {"signal-end" (+ common arrow-route)
       "card-end" (+ common card-route)}
      optional-walkthroughs
      {"signal-end" (+ optional-prefix arrow-route)
       "card-end" (+ optional-prefix card-route)})
