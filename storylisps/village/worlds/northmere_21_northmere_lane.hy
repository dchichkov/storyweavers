"A game in Northmere Lane, interrupted between two taps."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      home (v.fact "northmere-21-northmere-lane")
      lane (v.fact "northmere-lane")
      pavel (v.fact "pavel-cruz")
      celia (v.fact "celia-cruz")
      bea (v.fact "bea-cruz")
      greenhouse (v.fact "northmere-greenhouse"))

(assert (= (get home.fields "access") "family"))
(assert (= (lane.attribute "access") "open"))
(assert (and (= (get pavel.fields "pronouns") "he")
             (= (get celia.fields "pronouns") "she")
             (= (get bea.fields "pronouns") "she")))
(assert (and (in pavel.id (bea.targets "parent"))
             (in celia.id (bea.targets "parent"))))
(assert (greenhouse.allowed? "manage" pavel.id))

(setv entry-room lane.id
      anchor-facts #("northmere-21-northmere-lane" "northmere-lane"
                     "pavel-cruz" "celia-cruz" "bea-cruz"
                     "northmere-greenhouse")
      board "cruz-tap-board"
      third "cruz-tap-third"
      fourth "cruz-tap-fourth"
      red "cruz-tap-red"
      blue "cruz-tap-blue"
      strip "cruz-tap-strip"
      tray "cruz-tap-tray")

(defn red-place [w]
  (at-item w red))

(defn strip-place [w]
  (at-item w strip))

(defn interrupted-turn [w]
  (cond
    (in "play-slide" w.story)
      "Pavel's turn was interrupted. He has now finished it; Bea is next."
    (in "pause-place" w.story)
      "Pavel's turn was interrupted. Bea has chosen to save it for later."
    (in "reconsider" w.story)
      "Pavel's turn was interrupted, before he moved red."
    True
      "They have not yet worked out whose turn the call interrupted."))

(defn bea-mind [w]
  (cond
    (in "reconsider" w.story)
      "Bea now thinks Pavel was next. The red line without a tick and Celia's memory changed her mind."
    (in "bea-memory" w.story)
      "Bea thinks she was next, though she is not sure what happened at the call."
    True
      "Bea has not yet told you whose turn she thinks was interrupted."))

(defn marks-state [w]
  (cond
    (in "marks" w.story)
      "Celia says she ticked the blue line when Bea moved. The red line has no tick."
    (in "turn-strip" w.story)
      "The blue line has a pencil tick; the red line has none. Celia has not yet explained who made them."
    True
      "The writing on the back of the strip has not yet been read."))

(defn tap-state [w]
  (cond
    (in "play-slide" w.story)
      "After the mistaken tap was put right, Pavel moved red to the fourth space as his turn."
    (in "pause-place" w.story)
      "After the mistaken tap was put right, red was set on the tray for a later turn."
    (in "restore" w.story)
      "Pavel's mistaken tap moved red to the fourth space. You returned it to its ring on the third."
    (in "pavel-tap" w.story)
      "Pavel tried a tap and moved red to the fourth space. It was a guess, not a completed turn."
    True
      "Pavel has not yet tried to show the tap he remembers."))

(defn celia-saw [w]
  (if (in "marks" w.story)
    "At the call, Celia saw Bea finish moving blue. She saw Pavel's hand above red, not red moving."
    "Celia has not yet said what she saw at the call."))

(setv story-type
  (connected-story
    "The Two Taps on Northmere Lane"
    lane.id
    "A paper strip slides across the paving beside a little game board. Bea reaches for it, but Pavel's boot is nearer. ‘Don't let the wind take our turns with it!’ she says. Celia holds an empty tray steady while the two players look at the stones. A call stopped their game, and now Bea and Pavel remember the last tap differently."
    "Save the strip, find out whose turn was interrupted, and let Bea decide how the game will resume."
    {"play-end" #("turn-finished" "The red stone stays on the fourth space, and Bea has the next turn.")
     "pause-end" #("turn-saved" "The red stone and score strip stay on the tray until Pavel is ready to take his turn.")}
    #(
      (Beat "rules" "explain-game" bea.id
        "Bea points at the painted spaces. ‘Blue is mine and red is Pavel's. We take turns moving one space, and we keep a tick for each move on the paper.’ She smiles at the small board. ‘It's not a race. I like getting to the end, but I like knowing whose turn it is even more.’"
        "Bea explained the game and why the order matters."
        :pattern "ask ?thing how the game works")

      (Beat "catch-strip" "catch-strip" strip
        "You catch the strip against the paving before it can slide farther, then set it on the board. Its arrow shows on top; the writing on the other side is still hidden. Bea lets out a breath. ‘That was close.’ Celia shifts the empty tray out of the way, and Pavel keeps his boot clear of the board."
        "You caught the strip and set it on the board."
        :reveal #(#(strip board))
        :pattern "catch ?thing before it blows")

      (Beat "bea-memory" "hear-bea" bea.id
        "‘I was reaching for blue,’ Bea says. She holds her hand over the board without touching either stone. ‘Then the call came, and I turned around. So I think I still get my move.’ Pavel opens his mouth, then closes it. Bea looks at him over her glasses. ‘You don't remember it that way, do you?’"
        "Bea first thought her own move had been interrupted."
        :after #("catch-strip")
        :pattern "ask ?thing about the last turn")

      (Beat "pavel-tap" "try-tap" pavel.id
        "‘I heard a tap just before the call,’ Pavel says. ‘Perhaps it was red arriving here.’ He slides the red stone from the third space to the fourth with a neat little click. Bea frowns. A pale chalk ring shows where red had been. Pavel lifts his hand. ‘Oh. I meant to show what I thought, not take a turn.’"
        "Pavel's guess moved red to the fourth space."
        :after #("bea-memory")
        :reveal #(#(red fourth))
        :pattern "try the remembered tap with ?thing")

      (Beat "turn-strip" "turn-strip" strip
        "You turn the strip over on the board. A blue line has a pencil tick beside it; a red line below it is blank. The paper is creased where someone folded it around a finger. Bea leans close. ‘I thought the arrow was the important side,’ she says. ‘Celia, are those your ticks, or ours?’"
        "You exposed a tick beside blue and no tick beside red."
        :after #("catch-strip")
        :pattern "turn ?thing over")

      (Beat "marks" "hear-marks" celia.id
        "Celia touches the pencil tick with one finger. ‘Mine. I made it when Bea moved blue to four.’ Her voice is soft, so the others lean in. ‘The call came just after that. Pavel's hand was over red, but I didn't see him move it. I hadn't made a red tick.’ Bea looks from the paper to Pavel's hand."
        "Celia identified her tick and described what she saw at the call."
        :after #("turn-strip" "bea-memory")
        :pattern "ask ?thing about the pencil marks")

      (Beat "trace-ring" "trace-ring" third
        "You trace the chalk ring with a fingertip. It is just wide enough for the red stone. ‘I drew that round red when we stopped,’ Bea says. ‘I wanted to remember where it was.’ A little chalk comes away on your finger. Pavel looks at the fourth space, where his remembered tap has left red, and gives an awkward laugh."
        "Bea identified the ring as the place red occupied at the stop."
        :after #("pavel-tap")
        :pattern "trace ?thing with a finger")

      (Beat "reconsider" "reconsider" bea.id
        "Bea studies the tick and the ring. ‘I did reach for blue,’ she says, ‘but I moved it before the call. I forgot the little click when it landed.’ She turns to Pavel. ‘Your hand was waiting over red. It was your turn, not mine.’ Pavel nods. ‘And my guess moved it. Sorry, Bea.’"
        "Bea changed her mind: Pavel's turn was interrupted."
        :after #("marks" "trace-ring")
        :pattern "ask ?thing to join the clues")

      (Beat "restore" "restore-red" red
        "You slide the red stone back into Bea's chalk ring on the third space. It makes a small scrape and covers the ring again. Pavel watches your hand. ‘That's where it was when the call came,’ he says. Bea checks that blue is still on four. The mistaken tap has not become a move in their game."
        "You returned red to the third space."
        :after #("reconsider")
        :reveal #(#(red third))
        :pattern "return ?thing to its ring")

      (Beat "invite" "invite-bea" bea.id
        "Pavel rests his hands on his knees. ‘I was ready to finish, but I can wait. Bea, what would you like?’ She looks at the board and then at the tray Celia is holding. ‘I want to choose now that I know,’ she says. ‘Let me think. Red can move, or we can save your turn for later.’"
        "Pavel invited Bea to decide how to resume."
        :after #("restore")
        :pattern "offer the next decision to ?thing")

      (Beat "choose-play" "choose-play" bea.id
        "‘Please finish your turn now,’ Bea says. ‘I want to see where red goes before I take blue again.’ She makes room beside the board. Pavel holds a finger above the red stone, but does not touch it yet. ‘One space,’ he says. Bea grins. ‘I know. I'm watching this time.’"
        "Bea chose to have Pavel finish his turn now."
        :after #("invite")
        :group "resume-choice"
        :pattern "choose to finish the turn with ?thing")

      (Beat "play-slide" "slide-red" red
        "At Pavel's request, you slide red one space, from the chalk ring to the fourth space. It comes to rest beside blue. ‘That's the move I was about to make,’ he says. Bea bends until her glasses catch the light. ‘Now they're together. I thought mine would be ahead for longer.’ Pavel's turn is finished."
        "You moved red to the fourth space for Pavel's turn."
        :after #("choose-play")
        :reveal #(#(red fourth))
        :pattern "slide ?thing onward")

      (Beat "play-tick" "tick-move" celia.id
        "Celia picks up the strip and adds a pencil tick beside the red line, then lays it back on the board. ‘There,’ she says, showing the two marks to Bea. ‘This one is for the move you just saw.’ Bea checks both stones and gives a quick nod. Pavel pulls his hand back to make room for her."
        "Celia ticked Pavel's completed move and returned the strip."
        :after #("play-slide")
        :pattern "ask ?thing to tick the move")

      (Beat "play-end" "begin-blue" bea.id
        "Bea rests a finger beside blue, without moving it. ‘My turn next,’ she says. ‘I might go slowly, just to make Pavel wait.’ He gives a warm laugh. Celia holds the tray at her side while Bea studies the next painted space. The stones sit together on four, and the marked strip lies beside them."
        "Bea is ready for her next turn."
        :after #("play-tick")
        :pattern "start the next turn with ?thing")

      (Beat "choose-pause" "choose-pause" bea.id
        "Bea shakes her head. ‘Let's save your turn. I want time to think about blue before you finish.’ Pavel looks surprised, then smiles. ‘I can wait.’ She points to Celia's empty tray. ‘Red can go there with the paper, so we won't mistake a tap for a move again.’ Neither stone moves while she chooses."
        "Bea chose to save Pavel's turn for later."
        :after #("invite")
        :group "resume-choice"
        :pattern "choose to save the turn with ?thing")

      (Beat "pause-place" "shelve-red" red
        "You lift red from its chalk ring and set it on the tray. It gives a small click against the wood. Bea watches the empty third space. ‘That's not your move,’ she tells Pavel. ‘When we come back, red goes in the ring first.’ He agrees and keeps blue where it is. Celia holds the tray level."
        "You set red on the tray, saving rather than playing the turn."
        :after #("choose-pause")
        :reveal #(#(red tray))
        :pattern "set ?thing aside for later")

      (Beat "pause-strip" "shelve-strip" strip
        "You lay the strip on the tray beside red, with the ticks showing. Celia puts a finger on one end until it lies flat. ‘Blue has a tick; red still needs one,’ she says. Bea points at the chalk ring and then the tray. ‘That tells us where to start, and this tells us who goes.’ Pavel nods."
        "You placed the score strip beside red on the tray."
        :after #("pause-place")
        :reveal #(#(strip tray))
        :pattern "save ?thing beside red")

      (Beat "pause-end" "leave-turn" pavel.id
        "Pavel lifts the tray a little, keeping the strip and red stone in view. ‘I'll leave my turn waiting,’ he says. Bea settles beside the board and follows the painted spaces with her eyes, stopping before she touches blue. ‘I have a plan already,’ she says. ‘I'm not telling you yet.’ Pavel smiles and waits."
        "Pavel's turn remains saved on the tray."
        :after #("pause-strip")
        :pattern "leave the turn waiting with ?thing")

      (Beat "pavel-memory" "hear-pavel" pavel.id
        "‘I was so sure about that sound,’ Pavel says. He taps a finger against his knee, not the board. ‘A click can tell you that something landed, but it can't tell you which stone it was.’ He glances at Bea. ‘Next time I'll ask before I show my guess with a piece. Your face was quite something.’"
        "Pavel explained why he had mistaken the tap."
        :after #("pavel-tap")
        :pattern "ask ?thing about the sound")

      (Beat "celia-call" "hear-call" celia.id
        "Celia remembers the call carrying along the lane just as blue landed. ‘All three of us turned our heads,’ she says. ‘I kept hold of the pencil, but I stopped making ticks.’ She rubs a little pencil from her thumb. ‘I didn't know the sound had made Pavel think red had landed too, until he showed us.’"
        "Celia described the interruption and her unfinished marks."
        :after #("marks" "pavel-tap")
        :pattern "ask ?thing about the call")

      (Beat "bea-ring" "hear-ring" bea.id
        "‘I drew the ring because the stones are nearly the same size,’ Bea says. ‘If the board got bumped, I wanted a place to put red back.’ She rubs her thumb, covered in chalk, against a finger. ‘I didn't think I'd need it because of a sound.’ She gives Pavel a quick smile. ‘I'm glad we looked before carrying on.’"
        "Bea explained why she drew the ring."
        :after #("trace-ring")
        :pattern "ask ?thing why she drew the ring")
    )
    :rooms [lane.id home.id greenhouse.id]
    :closed [home.id greenhouse.id]
    :cast {pavel.id lane.id celia.id lane.id bea.id lane.id}
    :props {board lane.id third board fourth board
            red third blue fourth strip lane.id tray lane.id}
    :local {
      board (Entity "feature" "game board" #("board")
        "A small board with painted spaces stands beside the lane.")
      third (Entity "feature" "third space" #("third")
        "The third painted space has a chalk ring on it.")
      fourth (Entity "feature" "fourth space" #("fourth")
        "The fourth painted space has room for both stones.")
      red (Entity "feature" "red stone" #("red")
        "A small red stone is Pavel's game piece.")
      blue (Entity "feature" "blue stone" #("blue")
        "A small blue stone is Bea's game piece.")
      strip (Entity "feature" "score strip" #("strip" "paper")
        "A folded strip of paper has an arrow on one side and lines on the other.")
      tray (Entity "feature" "wooden tray" #("tray")
        "A shallow wooden tray has room for the strip and a stone.")
    }
    :fixtures [board third fourth red blue strip tray]
    :open-holders {board "on" third "on" fourth "on" tray "on"}
    :aliases {pavel.id #("pavel") celia.id #("celia") bea.id #("bea")}
    :answers {
      "where is the red stone" red-place
      "where is the score strip" strip-place
      "whose turn was interrupted" interrupted-turn
      "what does bea think" bea-mind
      "what do the marks show" marks-state
      "what happened to the red stone" tap-state
      "what did celia see" celia-saw
    }
    :village v))

(setv red-question "where is the red stone"
      strip-question "where is the score strip"
      turn-question "whose turn was interrupted"
      mind-question "what does bea think"
      marks-question "what do the marks show")

(setv common
  #("ask bea how the game works"
    "where is the score strip"
    "catch score strip before it blows"
    "where is the score strip"
    "ask bea about the last turn"
    "what does bea think"
    "where is the red stone"
    "try the remembered tap with pavel"
    "where is the red stone"
    "what happened to the red stone"
    "what do the marks show"
    "turn score strip over"
    "what do the marks show"
    "ask celia about the pencil marks"
    "what did celia see"
    "trace third space with a finger"
    "whose turn was interrupted"
    "what does bea think"
    "ask bea to join the clues"
    "whose turn was interrupted"
    "what does bea think"
    "where is the red stone"
    "return red stone to its ring"
    "where is the red stone"
    "offer the next decision to bea"))

(setv walkthroughs
  {"play-end"
    (+ common
      #("where is the red stone"
        "choose to finish the turn with bea"
        "where is the red stone"
        "slide red stone onward"
        "where is the red stone"
        "whose turn was interrupted"
        "ask celia to tick the move"
        "start the next turn with bea"))
   "pause-end"
    (+ common
      #("where is the red stone"
        "choose to save the turn with bea"
        "where is the red stone"
        "set red stone aside for later"
        "where is the red stone"
        "whose turn was interrupted"
        "where is the score strip"
        "save score strip beside red"
        "where is the score strip"
        "leave the turn waiting with pavel"))})

(setv optional-walkthroughs
  {"play-end"
    (+ common
      #("ask pavel about the sound"
        "ask celia about the call"
        "ask bea why she drew the ring"
        "where is the red stone"
        "choose to finish the turn with bea"
        "where is the red stone"
        "slide red stone onward"
        "where is the red stone"
        "ask celia to tick the move"
        "start the next turn with bea"))})
