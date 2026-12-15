"A turn interrupted beside the Meadow Board Room."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
  slate (v.fact "meadow-board-room-kit-booking-slate")
  hall (v.fact "meadow-board-room")
  road (v.fact "low-meadow")
  farah (v.fact "farah-bakr")
  tariq (v.fact "tariq-bakr")
  sacha (v.fact "sacha-noel")
  stand "turn-pause-stand"
  board "turn-pause-board"
  left "turn-pause-left"
  middle "turn-pause-middle"
  right "turn-pause-right"
  rack "turn-pause-rack"
  red "turn-pause-red"
  blue "turn-pause-blue")

(assert (= (slate.one "owner") hall.id))
(assert (= (slate.attribute "base") "stone"))
(assert (slate.allowed? "shift" farah.id))
(assert (= (hall.one "street") road.id))
(assert (= (get sacha.fields "pronouns") "they"))

(setv entry-room road.id
  anchor-facts #("meadow-board-room-kit-booking-slate" "meadow-board-room"
                 "low-meadow" "farah-bakr" "tariq-bakr" "sacha-noel"))

(defn slate-place [w]
  (at-item w slate.id))

(defn red-place [w]
  (at-item w red))

(defn blue-place [w]
  (at-item w blue))

(defn turn-state [w]
  (cond
    (in "restore" w.story)
      "Tariq's interrupted turn was restored. The red counter was returned to the left square before he moved it again."
    (in "reconstruct" w.story)
      "It was Tariq's turn. Sacha moved the red counter by mistake; it has not yet been returned to the left square."
    True
      "The turn is in question. Tariq, Sacha and Farah may each have seen a different part."))

(defn choice-state [w]
  (cond
    (in "choose-count" w.story)
      "Sacha chose the counting game: red one square from the left, blue two squares from the left."
    (in "choose-shape" w.story)
      "Sacha chose the shape game: red and blue at opposite ends, with the middle square clear."
    (in "options" w.story)
      "Sacha can choose counting or shape. Neither choice has been made yet."
    True
      "Sacha has not yet chosen how the game will resume."))

(defn mistake-state [w]
  (cond
    (in "reconstruct" w.story)
      "Sacha moved red from the left square to the middle, thinking it was their turn. Farah saw Tariq reach for it first."
    (in "sacha-account" w.story)
      "Sacha says they moved red from the left square to the middle. They thought it was their turn."
    True
      "Sacha has not yet explained the move."))

(setv story-type
  (connected-story
    "The Counter That Went Too Soon" road.id
    "A red counter clicks onto the middle square, and Tariq says, ‘Wait. Wasn't that mine?’ Sacha's hand is still above the little board. Farah stands beside them with the Meadow Board Room booking slate in her hand. Outside on Low Meadow, the three look at the counter and then at one another."
    "Find whose turn was interrupted, restore the counter, and help Sacha choose how the game continues."
    {"count-end" #("counted-pair" "The red counter stays in the middle and the blue counter at the right. Sacha can see the two counted places.")
     "shape-end" #("shaped-pair" "The red and blue counters stay at opposite ends. The middle square is clear between them.")}

    #((Beat "settle-slate" "settle-slate" farah.id
       "Farah sets the small green slate on the stand beside the board. Its round stone edge makes a soft sound against the wood. ‘Someone asked me about booking the room, so I brought it out,’ she says. ‘I can wait a minute.’ Sacha lowers their hand, but nobody touches the counter."
       "Farah set the booking slate on the stand."
       :reveal #(#(slate.id stand))
       :pattern "ask ?thing about the slate")

      (Beat "tariq-account" "tariq-account" tariq.id
       "Tariq holds his hand just above the left square, where a faint ring of dust shows. ‘I was going to move red. Then Farah called to us, and I looked up.’ He frowns at the middle square. ‘I don't remember moving it myself. I don't want to start again if I was nearly ready.’"
       "Tariq remembers reaching for red before the interruption."
       :after #("settle-slate")
       :pattern "ask ?thing about the turn")

      (Beat "sacha-account" "sacha-account" sacha.id
       "‘I moved it,’ Sacha says, very quietly. ‘Red was on the left. I thought I'd been waiting for my turn, so I slid it to the middle while Tariq looked up.’ They press their hands together. ‘Now I'm not sure what happened just before that. I didn't mean to take his turn.’"
       "Sacha admits moving red from left to middle."
       :after #("settle-slate")
       :pattern "ask ?thing about the counter")

      (Beat "farah-account" "farah-account" farah.id
       "Farah points to the left end of the board without touching it. ‘I saw Tariq reach for red before I called. He stopped and looked at me. Then Sacha moved it.’ She smiles at them. ‘I was asking about the slate, not calling a new turn. I'm sorry I broke your talk in the middle.’"
       "Farah saw Tariq reach before Sacha moved red."
       :after #("settle-slate")
       :pattern "ask ?thing what she saw")

      (Beat "reconstruct" "reconstruct-turn" sacha.id
       "You put the three accounts together: Tariq reached first, Farah called, and Sacha moved red while he looked away. Sacha nods. ‘Then it was his turn. I saw his hand go back and thought he'd finished.’ Tariq lets out a breath. ‘I hadn't even touched it. Can we put it back?’"
       "The accounts show that Tariq's turn was interrupted."
       :after #("tariq-account" "sacha-account" "farah-account")
       :pattern "piece together the turn with ?thing")

      (Beat "restore" "restore-counter" sacha.id
       "At your suggestion, Sacha slides the red counter from the middle back to the left square. It makes a small dry scrape across the board. Tariq watches the counter settle inside the faint ring. ‘There,’ Sacha says. ‘That's where it was before my mistake.’ The middle square is clear again."
       "Sacha returned red to its earlier square."
       :after #("reconstruct")
       :reveal #(#(red left))
       :pattern "restore the counter with ?thing")

      (Beat "options" "discuss-options" sacha.id
       "Sacha studies the three squares. ‘It's Tariq's move, but I can choose what we try next. Shall we count places, or make a shape?’ Tariq likes both ideas. In the counting game red will go one square from the left and blue two; in the shape game the counters will stand at opposite ends."
       "Sacha offers counting or making a shape."
       :after #("restore")
       :pattern "discuss the game with ?thing")

      (Beat "choose-count" "choose-counting" sacha.id
       "You offer counting, and Sacha's face lights up. ‘Yes. I want to hear the numbers as we move.’ Tariq points to the left square as the place to count from. Sacha leaves both counters where they are for now. ‘One for red, two for blue. You move first, Tariq; I'll follow.’"
       "Sacha chose counting without moving a counter."
       :after #("options")
       :group "resume-choice"
       :pattern "offer counting to ?thing")

      (Beat "count-red" "count-red-move" tariq.id
       "Tariq touches the red counter at last. ‘One,’ he says, sliding it from the left square to the middle. He takes his hand away and looks at Sacha rather than moving again. The red counter rests flat on its new square. Sacha counts the single space from the left with one finger."
       "Tariq moved red one square from the left."
       :after #("choose-count")
       :reveal #(#(red middle))
       :pattern "count the red move with ?thing")

      (Beat "count-blue" "count-blue-move" sacha.id
       "Sacha lifts the blue counter from the little rack and counts from the left square. ‘One, two.’ They set blue on the right square, two places from the left. Tariq checks the spaces aloud with them. Farah leans close enough to see, keeping her hands around her own cup of tea."
       "Sacha placed blue two squares from the left."
       :after #("count-red")
       :reveal #(#(blue right))
       :pattern "count the blue place with ?thing")

      (Beat "count-end" "finish-counting" tariq.id
       "Tariq points from the left square to red, then from the left square past red to blue. ‘One and two. I got my move after all.’ Sacha laughs. ‘And I managed to wait for mine.’ They leave the counters in place so Farah can count the spaces for herself."
       "The counted pair remains visible on the board."
       :after #("count-blue")
       :pattern "finish the counting game with ?thing")

      (Beat "choose-shape" "choose-shape-game" sacha.id
       "You offer the shape game. Sacha nods at once. ‘I want to see the space between them. Let's make the ends match.’ Tariq looks from one end of the board to the other. Neither player moves a counter yet. ‘Your red first,’ Sacha says, ‘and then I'll place blue.’"
       "Sacha chose the shape game without moving a counter."
       :after #("options")
       :group "resume-choice"
       :pattern "offer the shape to ?thing")

      (Beat "shape-red" "shape-red-move" tariq.id
       "Tariq slides red from the left square, across the middle, to the right end. ‘As far as it can go,’ he says. He pulls his hand back. The counter sits inside the right square, with the other two squares clear. Sacha looks at the empty left end and reaches toward the rack."
       "Tariq moved red to the right end."
       :after #("choose-shape")
       :reveal #(#(red right))
       :pattern "shape the red move with ?thing")

      (Beat "shape-blue" "shape-blue-move" sacha.id
       "Sacha takes blue from the rack and puts it on the left square. They lower their head until their eyes are level with the board. ‘An end here and an end there, with a space between.’ Tariq checks from the other side. Neither counter covers the middle square; the two ends match."
       "Sacha placed blue at the opposite end from red."
       :after #("shape-red")
       :reveal #(#(blue left))
       :pattern "shape the blue place with ?thing")

      (Beat "shape-end" "finish-shape" sacha.id
       "Sacha holds a finger over the clear middle square, then lifts it away. ‘I like that gap,’ they say. Tariq looks along the row and grins. ‘It looks the same from my end.’ They leave red and blue at opposite ends for Farah to see, and the middle stays empty."
       "The pair remains at opposite ends with a clear middle."
       :after #("shape-blue")
       :pattern "finish the shape game with ?thing")

      (Beat "sacha-extra" "recall-interruption" sacha.id
       "Sacha gives a little shake of their head. ‘I saw Tariq's hand move away and made a guess. I didn't see whether he'd touched red before that.’ They look toward Farah. ‘It helped to hear what she'd seen before I made my move. I was sure of less than I thought.’"
       "Sacha distinguishes what they saw from what they guessed."
       :after #("reconstruct")
       :pattern "ask ?thing about the interruption")

      (Beat "farah-extra" "hear-room-plan" farah.id
       "Farah runs a finger along the stand, away from the slate. ‘The room is for people to use, and I help look after it. I brought the slate out because someone wanted to ask about a booking.’ She glances toward the board. ‘The question can wait until these two have their turn.’"
       "Farah explains why she brought the booking slate outside."
       :after #("settle-slate")
       :pattern "ask ?thing about the room"))

    :rooms [road.id]
    :cast {farah.id road.id tariq.id road.id sacha.id road.id}
    :props {slate.id farah.id
            stand road.id board stand
            left board middle board right board
            rack stand red middle blue rack}
    :local {stand (Entity "feature" "the wooden stand" #("stand") "A small wooden stand beside the public path.")
            board (Entity "feature" "the game board" #("board") "A little board with three squares in a row.")
            left (Entity "feature" "the left square" #("left square") "The square at the left end of the board.")
            middle (Entity "feature" "the middle square" #("middle square") "The square between the two ends.")
            right (Entity "feature" "the right square" #("right square") "The square at the right end of the board.")
            rack (Entity "feature" "the counter rack" #("rack") "A little rack beside the board.")
            red (Entity "feature" "the red counter" #("red counter" "red") "A small, flat red counter.")
            blue (Entity "feature" "the blue counter" #("blue counter" "blue") "A small, flat blue counter.")}
    :fixtures [slate.id stand board left middle right rack red blue]
    :open-holders {stand "on" board "on" left "on" middle "on" right "on" rack "on"}
    :aliases {farah.id #("farah") tariq.id #("tariq") sacha.id #("sacha")
              slate.id #("slate" "booking slate")}
    :answers {"where is the booking slate" slate-place
              "where is the red counter" red-place
              "where is the blue counter" blue-place
              "whose turn was interrupted" turn-state
              "what did sacha choose" choice-state
              "what did sacha move" mistake-state}
    :village v))

(setv common #("ask farah about the slate"
               "ask tariq about the turn"
               "ask sacha about the counter"
               "ask farah what she saw"
               "piece together the turn with sacha"
               "restore the counter with sacha"
               "discuss the game with sacha"))

(setv walkthroughs
  {"count-end" (+ common #("offer counting to sacha"
                           "count the red move with tariq"
                           "count the blue place with sacha"
                           "finish the counting game with tariq"))
   "shape-end" (+ common #("offer the shape to sacha"
                           "shape the red move with tariq"
                           "shape the blue place with sacha"
                           "finish the shape game with sacha"))})

(setv optional-walkthroughs
  {"shape-end" (+ common #("ask sacha about the interruption"
                           "ask farah about the room"
                           "offer the shape to sacha"
                           "shape the red move with tariq"
                           "shape the blue place with sacha"
                           "finish the shape game with sacha"))})
