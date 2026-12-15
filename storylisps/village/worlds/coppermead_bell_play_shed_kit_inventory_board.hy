"A counter catches at the edge of an interrupted turn."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      board (v.fact "bell-play-shed-kit-inventory-board")
      shed (v.fact "bell-play-shed")
      way (v.fact "copper-way")
      ren (v.fact "ren-tan")
      mika (v.fact "mika-north")
      ula (v.fact "ula-dunn")
      stand "turn-counter-stand"
      line "turn-counter-line"
      edge "turn-counter-edge"
      counter "turn-counter-piece")

(assert (= (board.attribute "base") "wood"))
(assert (= (board.one "owner") shed.id))
(assert (board.allowed? "shift" ren.id))
(assert (= (get shed.fields "access") "staff"))
(assert (and (= (way.attribute "access") "open")
             (= (get ren.fields "pronouns") "he")
             (= (get mika.fields "pronouns") "they")
             (= (get ula.fields "pronouns") "she")))

(setv entry-room way.id
      anchor-facts #("bell-play-shed-kit-inventory-board"
                     "bell-play-shed" "copper-way" "ren-tan"
                     "mika-north" "ula-dunn"))

(defn board-place [w]
  (at-item w board.id))

(defn counter-place [w]
  (at-item w counter))

(defn interrupted-turn [w]
  (cond
    (in "settle-turn" w.story)
    "Mika had started the interrupted turn. Ula handed the counter to Mika after they worked that out."
    (in "ren-memory" w.story)
    "Ren remembers Mika beginning a turn before the bell. Ula remembers hearing the bell, but thought it meant her turn."
    (in "mika-mark" w.story)
    "Mika remembers starting a turn, but the others have not yet compared all they saw."
    True
    "Ula thinks the turn is hers. Mika has not yet explained what they remember."))

(defn failed-try [w]
  (if (in "try-slide" w.story)
    "Ula tried to slide the counter across the chalk line. It caught against a raised edge and did not cross; that attempt did not settle whose turn it was."
    "Ula has not yet tried her slide."))

(defn resume-plan [w]
  (cond
    (in "finish-end" w.story)
    "Mika finished the interrupted turn and passed the counter to Ula for her next turn."
    (in "mika-recover" w.story)
    "Mika finished the interrupted turn and has the counter. Ula's turn is next."
    (in "mika-slide" w.story)
    "Mika has slid the counter across the raised edge to the line; they have not yet picked it up."
    (in "choose-finish" w.story)
    "Mika chose to finish their own turn, then give Ula the counter. The choice itself did not move it."
    (in "ula-slide" w.story)
    "Mika lent the interrupted turn to Ula. She slid the counter onto the chalk line."
    (in "lend-counter" w.story)
    "Mika lent the interrupted turn to Ula and passed her the counter; she has not yet slid it."
    (in "choose-lend" w.story)
    "Mika chose to let Ula play the interrupted turn. The choice itself did not move the counter."
    (in "invite-choice" w.story)
    "Mika can finish their turn or let Ula play it. They have not chosen yet."
    True
    "No way to resume has been chosen yet."))

(defn bell-memory [w]
  (cond
    (in "ren-memory" w.story)
    "Ren saw Mika begin before the bell. Ula heard the bell and took it for the end of the turn; Mika remembers their turn was not finished."
    (in "ula-memory" w.story)
    "Ula heard a bell and thought it ended the turn. She did not see the start of Mika's slide."
    True
    "The bell interrupted the game. The players have not yet compared what they remember."))

(setv story-type
  (connected-story
    "Mika's Counter at the Bell"
    way.id
    "A small wooden counter skips across Copper Way and catches near a chalk line. ‘My turn!’ says Ula, reaching after it. ‘Wait,’ says Mika, but their quiet voice is almost lost under the bell. Ren stands nearby with the Bell Play Shed inventory board in his hands. The three have been playing outside; now nobody is quite sure how to start again."
    "Work out whose turn was interrupted, then let Mika decide how the game continues."
    {"lend-end" #("turn-lent" "The counter rests on the chalk line after Ula plays the turn Mika lent her.")
     "finish-end" #("turn-finished" "Mika finishes their interrupted turn and gives the counter to Ula.")}
    #(
      (Beat "set-board" "set-board" ren.id
        "Ren shifts the small gray board onto a low stand beside the game. The wood makes a soft knock. ‘There. I can see the counter without holding this under my chin.’ He brought the inventory board out from the shed and plans to put it back on its hook later. The plain face catches a little light; it is not part of the game."
        "Ren set the inventory board on the stand."
        :reveal #(#(board.id stand))
        :pattern "ask ?thing to set the board aside")

      (Beat "try-slide" "try-slide" ula.id
        "Ula crouches and gives the counter a quick push. It catches against a raised bit of paving before it crosses the chalk line. ‘Oh, come on,’ she says, trying not to laugh. She leaves it where it stopped rather than pushing it again. Mika points at the line, but Ula is still looking at the little piece of wood."
        "Ula's first slide caught before the line."
        :after #("set-board")
        :reveal #(#(counter edge))
        :pattern "try the slide with ?thing")

      (Beat "mika-mark" "mika-mark" mika.id
        "Mika kneels by the chalk. ‘I had started,’ they say. ‘I was sending the counter to this line, and then the bell rang. I stopped before it got there.’ They draw a finger through the air above the pale curve without touching it. Ula looks from their hand to the counter. ‘I thought the bell meant you were done.’"
        "Mika said their turn had begun before the bell."
        :after #("try-slide")
        :pattern "ask ?thing about the chalk")

      (Beat "trace-line" "trace-line" line
        "You trace the curve beside the counter with a finger. One end is thick and bright; the other grows faint where the paving rises. The counter rests against that raised edge, not across the line. Mika nods. ‘That's where I meant it to go.’ The line shows the target, though it cannot by itself tell you who started the turn."
        "The chalk line is the target beyond the raised paving."
        :after #("mika-mark")
        :pattern "trace ?thing with a finger")

      (Beat "ula-memory" "ula-memory" ula.id
        "‘I heard the bell and turned round,’ Ula says. ‘When I looked back, the counter was near the line. I thought Mika had finished and I was next.’ She taps one boot against the other. ‘I didn't see the start. I was watching Ren carry the board out.’ Her quick answer has become a question, and she waits for yours."
        "Ula heard the bell but missed the start of the slide."
        :after #("mika-mark")
        :pattern "ask ?thing what she missed")

      (Beat "ren-memory" "ren-memory" ren.id
        "Ren rests a hand on the stand. ‘I saw Mika start the counter toward the line,’ he says softly. ‘The bell rang while it was still moving. Mika stopped it, and then I brought the board over.’ Ula opens her mouth, then shuts it. ‘So I saw it after you stopped it,’ she says to Mika. They give a small nod."
        "Ren saw Mika start before the bell."
        :after #("ula-memory")
        :pattern "ask ?thing what he saw")

      (Beat "settle-turn" "settle-turn" ula.id
        "You point from the counter to Mika, then back to the line. Ula follows your finger. ‘Your turn was still going. I made it mine too soon,’ she says. She picks up the counter and hands it to Mika, who closes their fingers around it. ‘You decide how we go on.’ The chalk stays where it is, pale against the paving."
        "Ula recognized Mika's interrupted turn and handed them the counter."
        :after #("trace-line" "ren-memory")
        :reveal #(#(counter mika.id))
        :pattern "show the interrupted turn to ?thing")

      (Beat "invite-choice" "invite-choice" mika.id
        "Mika weighs the counter in their palm. ‘I could finish my slide and then give it to Ula. Or Ula could play this turn for me, and we could leave the counter where she sends it.’ Ula grins. ‘I'll do either. I won't call the bell my turn again.’ Mika looks at you, waiting for you to offer the two ideas."
        "Mika considered two ways to resume."
        :after #("settle-turn")
        :pattern "discuss resuming with ?thing")

      (Beat "choose-lend" "choose-lend" mika.id
        "You suggest that Ula play the interrupted turn. Mika considers the line, then smiles. ‘Yes. You take this turn for me, Ula. I want to see whether a slower slide will get past that edge.’ Ula holds out an open hand, but Mika keeps the counter for the moment. They have chosen a plan; they have not yet passed it over."
        "Mika chose to let Ula play the interrupted turn."
        :after #("invite-choice") :group "resume-choice"
        :pattern "suggest lending the turn to ?thing")

      (Beat "lend-counter" "lend-counter" mika.id
        "Mika places the counter in Ula's waiting hand. Its smooth edge fits against her thumb. ‘Not a new turn yet,’ they say. ‘You're taking the rest of mine.’ Ula gives them a deliberately big nod, then crouches by the chalk. She holds the counter just above the paving while she studies the raised edge that stopped her first try."
        "Mika passed the counter to Ula for the interrupted turn."
        :after #("choose-lend")
        :reveal #(#(counter ula.id))
        :pattern "ask ?thing to pass the counter to ula")

      (Beat "ula-slide" "ula-slide" ula.id
        "Ula sets the counter down and sends it slowly over the raised edge. It reaches the chalk line and stops on the pale curve. ‘There!’ she says in a low, pleased voice. Mika crouches beside her to see where it landed. This time Ula leaves it there. A little chalk dust clings to one side of the wood."
        "Ula slid the counter onto the chalk line."
        :after #("lend-counter")
        :reveal #(#(counter line))
        :pattern "ask ?thing to play the lent turn")

      (Beat "lend-end" "lend-end" ula.id
        "Ula stands, leaving the counter on the line. ‘That was yours, Mika, even if I did the sliding.’ Mika laughs. ‘And now it's your turn to decide what to try next.’ Ren looks at the little piece on the chalk and moves his boot so its shadow no longer covers it. Ula studies the raised edge as if it might answer her."
        "Ula left the counter on the line after playing Mika's turn."
        :after #("ula-slide")
        :pattern "finish the lent turn with ?thing")

      (Beat "choose-finish" "choose-finish" mika.id
        "You suggest that Mika finish the slide they began. ‘I'd like that,’ they say. ‘Then Ula can have a proper turn of her own.’ Ula steps back from the line and folds her arms, ready to watch. The counter is still in Mika's hand. They bend their knees, taking time to find the place where they stopped before the bell."
        "Mika chose to finish their own interrupted turn."
        :after #("invite-choice") :group "resume-choice"
        :pattern "suggest finishing the turn to ?thing")

      (Beat "mika-slide" "mika-slide" mika.id
        "Mika sets the counter on the paving and gives it a gentle push. It bumps over the raised edge and comes to rest on the chalk line. Ula lets out a low, happy shout. ‘I pushed too hard before,’ she says. Mika does not pick the counter up yet. They lean close to see the little mark of chalk on its rim."
        "Mika slid the counter onto the chalk line."
        :after #("choose-finish")
        :reveal #(#(counter line))
        :pattern "ask ?thing to finish the slide")

      (Beat "mika-recover" "mika-recover" mika.id
        "Mika lifts the counter from the chalk line. The small mark comes away on their fingertip when they rub its edge. ‘I want Ula to start with it in her hand,’ they say. Ula watches the piece rather than reaching for it. Ren shifts beside the stand, giving the players a clear view of the line and the raised paving."
        "Mika picked up the counter after finishing the slide."
        :after #("mika-slide")
        :reveal #(#(counter mika.id))
        :pattern "ask ?thing to lift the counter")

      (Beat "finish-end" "finish-end" mika.id
        "Mika opens their hand to Ula. She takes the counter, turns it once between finger and thumb, and looks toward the chalk. ‘My turn now?’ she asks. ‘Now,’ Mika says. Ula laughs, but holds the piece rather than sending it off at once. Mika steps beside her to watch, and the chalk line lies clear on the paving."
        "Mika passed the counter to Ula for her next turn."
        :after #("mika-recover")
        :reveal #(#(counter ula.id))
        :pattern "ask ?thing to give ula her turn")

      (Beat "board-talk" "board-talk" ren.id
        "Ren runs a finger along the round edge of the inventory board. ‘It's light, but I nearly tucked it under my arm with the game in the way. I'd rather set it down where I can see it.’ He explains that it belongs to the shed and is used for a list. ‘I'll put it back on its hook when we're done here.’"
        "Ren explained why he set the shed's board aside."
        :after #("set-board")
        :pattern "ask ?thing about the board")

      (Beat "mika-target" "mika-target" mika.id
        "‘The line is only a target,’ Mika says. ‘We can see where the counter is, but not who sent it there just by looking at the chalk.’ They hold a finger above the curve, then lift it away. ‘That's why I wanted to tell you about the start. I was looking at the counter when the bell rang.’"
        "Mika distinguished the chalk target from a memory of the turn."
        :after #("mika-mark")
        :pattern "ask ?thing what the line shows")

      (Beat "ula-bell" "ula-bell" ula.id
        "Ula gives a short laugh. ‘That bell made me jump. I looked round, saw the counter near the line, and thought I knew the rest.’ She holds up a hand before anyone can answer. ‘I didn't see Mika start it. That bit matters.’ Her voice is easy again, though she still watches the little game with care."
        "Ula described how she thought the bell meant the end of a turn."
        :after #("ula-memory")
        :pattern "ask ?thing about the bell")

      (Beat "ren-edge" "ren-edge" ren.id
        "Ren crouches to look along the paving. ‘There's the little raised edge,’ he says. ‘From up here it nearly disappears.’ He puts one finger beside it, not on the counter or the chalk. Ula bends to see from his angle. ‘No wonder my quick push caught.’ Ren stands again, brushing a little dust from his knee."
        "Ren showed Ula the raised edge that caught her first push."
        :after #("try-slide")
        :pattern "ask ?thing about the paving")

      (Beat "mika-wish" "mika-wish" mika.id
        "Mika glances at Ula. ‘I don't mind sharing a turn,’ they say. ‘I just wanted us to know where we were before we decided.’ Ula smiles at them. ‘And I wanted to get playing again so much that I jumped in.’ A breeze lifts a little chalk dust from the paving. Neither reaches for the counter during the talk."
        "Mika explained why they wanted the interrupted turn recognized."
        :after #("settle-turn")
        :pattern "ask ?thing why the turn matters")
    )
    :rooms [way.id shed.id]
    :closed [shed.id]
    :cast {ren.id way.id mika.id way.id ula.id way.id}
    :props {board.id ren.id
            stand way.id
            line way.id
            edge way.id
            counter way.id}
    :local {stand (Entity "feature" "low stand" #("stand")
                    "A low stand beside the game, with a flat top.")
            line (Entity "feature" "chalk line" #("line")
                   "A pale curve of chalk on the paving, beyond a raised edge.")
            edge (Entity "feature" "raised edge" #("edge")
                   "A little raised edge in the paving, just before the chalk line.")
            counter (Entity "feature" "wooden counter" #("counter")
                      "A small, smooth wooden counter for the game.")}
    :fixtures [board.id stand line edge counter]
    :open-holders {stand "on" line "on" edge "on"}
    :aliases {ren.id #("ren") mika.id #("mika") ula.id #("ula")
              board.id #("inventory board" "board")}
    :answers {"where is the board" board-place
              "where is the counter" counter-place
              "whose turn was interrupted" interrupted-turn
              "what did ula try" failed-try
              "how will the game resume" resume-plan
              "what happened at the bell" bell-memory}
    :village v))

(setv common
  #("ask ren to set the board aside"
    "where is the board"
    "where is the counter"
    "try the slide with ula"
    "what did ula try"
    "ask mika about the chalk"
    "trace the chalk line with a finger"
    "ask ula what she missed"
    "ask ren what he saw"
    "whose turn was interrupted"
    "where is the counter"
    "show the interrupted turn to ula"
    "where is the counter"
    "discuss resuming with mika"
    "how will the game resume"))

(setv walkthroughs
  {"lend-end"
   (+ common #("suggest lending the turn to mika"
               "where is the counter"
               "how will the game resume"
               "ask mika to pass the counter to ula"
               "where is the counter"
               "ask ula to play the lent turn"
               "where is the counter"
               "finish the lent turn with ula"))
   "finish-end"
   (+ common #("suggest finishing the turn to mika"
               "where is the counter"
               "how will the game resume"
               "ask mika to finish the slide"
               "where is the counter"
               "ask mika to lift the counter"
               "where is the counter"
               "ask mika to give ula her turn"))})

(setv optional-walkthroughs
  {"lend-end"
   #("ask ren to set the board aside"
     "ask ren about the board"
     "try the slide with ula"
     "ask ren about the paving"
     "ask mika about the chalk"
     "ask mika what the line shows"
     "trace the chalk line with a finger"
     "ask ula what she missed"
     "ask ula about the bell"
     "ask ren what he saw"
     "show the interrupted turn to ula"
     "ask mika why the turn matters"
     "discuss resuming with mika"
     "suggest lending the turn to mika"
     "ask mika to pass the counter to ula"
     "ask ula to play the lent turn"
     "where is the counter"
     "finish the lent turn with ula")})
