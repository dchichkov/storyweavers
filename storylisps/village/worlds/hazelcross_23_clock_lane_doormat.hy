"Ruth's Quiet Landing."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      mat (v.fact "hazelcross-23-clock-lane-doormat")
      home (v.fact "hazelcross-23-clock-lane")
      lane (v.fact "clock-lane")
      crescent (v.fact "hazel-crescent")
      huw (v.fact "huw-lang")
      ruth (v.fact "ruth-lang")
      inez (v.fact "inez-vega")
      board "quiet-landing-board"
      cloth "quiet-landing-cloth"
      puck "quiet-landing-puck")

(assert (and (= (mat.one "owner") home.id)
             (= (mat.one "kept-at") home.id)
             (= (mat.attribute "base") "coir")))
(assert (not (mat.allowed? "shift" huw.id)))
(assert (and (= (get home.fields "access") "family")
             (= (home.one "street") lane.id)))
(assert (and (= (get huw.fields "pronouns") "he")
             (= (get ruth.fields "pronouns") "she")
             (= (get inez.fields "pronouns") "she")))
(assert (and (= (lane.attribute "access") "open")
             (in crescent.id (lane.targets "joins"))
             (in inez.id (huw.targets "neighbor"))))

(setv entry-room lane.id
      anchor-facts #("hazelcross-23-clock-lane-doormat"
                     "hazelcross-23-clock-lane"
                     "clock-lane"
                     "hazel-crescent"
                     "huw-lang"
                     "ruth-lang"
                     "inez-vega"))

(defn puck-place [w]
  (at-item w puck))

(defn mat-place [w]
  (at-item w mat.id))

(defn listener-state [w]
  (cond
    (in "swap" w.story) "Huw took the listening part. Ruth became the caller; at the end Huw can turn and look."
    (in "begin" w.story) "Ruth is listening with her back to the board. Huw is beside it."
    True "The round has not begun. Ruth wants to listen first."))

(defn first-slide-state [w]
  (cond
    (in "find-error" w.story) "Ruth first thought the puck had landed on the board. Huw told her it had fallen onto the lane."
    (in "wrong-slide" w.story) "The first slide sent the puck off the board onto the lane. Ruth has not heard where it landed yet."
    True "The first slide has not happened."))

(defn landing-choice [w]
  (cond
    (in "choose-board" w.story) "The board is the chosen landing."
    (in "choose-cloth" w.story) "The cloth is the chosen landing."
    True "No landing has been chosen for Huw's turn."))

(defn call-state [w]
  (cond
    (in "cloth-call" w.story) "Ruth called that the puck had stopped on the cloth."
    (in "board-call" w.story) "Ruth called that the puck had stopped on the board after a bounce."
    (in "practice-cues" w.story) "Ruth has tried a loud cue and a soft cue, but has not yet called the landing."
    True "Ruth has not yet tried her landing cues."))

(setv story-type
 (connected-story
  "Ruth's Quiet Landing"
  lane.id
  "A wooden puck darts across a little board and stops at its edge. Ruth catches her breath. ‘Don't tell me yet!’ she calls, facing away. Huw holds his hand above the board, and Inez waits beside a folded cloth. The three have made a game on the paved side of Clock Lane. Ruth wants to tell where the puck lands by sound alone."
  "Help the players find out what a sound can tell them, then give Huw a listening turn."
  {"board-end" #("board-landing" "The puck stays on the board as the players finish their round.")
   "cloth-end" #("cloth-landing" "The puck stays on the cloth as the players finish their round.")}
  #(
   (Beat "begin" "begin-round" huw.id
    "Huw draws his hand back from the puck. ‘That was only the start,’ he says in his low voice. Ruth stands with her back to the board, ready to listen rather than look. Inez keeps the cloth beside the board. Huw wants one clear landing sound; Ruth wants to name the landing before anyone tells her."
    "Ruth began as the listener."
    :pattern "begin the round with ?thing")

   (Beat "test-sound" "test-first-sound" ruth.id
    "Huw taps the wooden board. The sound is short and sharp. Ruth lifts one finger without turning. ‘Board,’ she says, and smiles. Inez taps the cloth with a fingertip; this time Ruth hears almost nothing. ‘I like the loud one,’ she says. Huw asks you to slide the puck for the first real try."
    "Ruth heard a board tap and a soft cloth tap."
    :after #("begin") :pattern "try the sounds with ?thing")

   (Beat "wrong-slide" "slide-first-puck" huw.id
    "You give the puck a small push. It clicks on the board, rolls over the edge and drops onto the lane with a second, thinner clack. ‘Board!’ Ruth calls at once. Huw opens his mouth, then stops. Inez bends to see the puck on the paving. Ruth is still facing away and cannot see the result."
    "The first slide missed the board; the puck fell onto the lane."
    :after #("test-sound") :reveal #(#(puck lane.id))
    :pattern "try the first slide with ?thing")

   (Beat "find-error" "tell-first-result" ruth.id
    "‘There were two sounds,’ Inez says. Huw tells Ruth that the first was the board and the second was the puck falling onto the paving. Ruth turns and sees it there. ‘I answered too soon,’ she says. She isn't cross, but she wants another way to know when the puck has really stopped."
    "Ruth learned where the first slide ended."
    :after #("wrong-slide") :pattern "share the first result with ?thing")

   (Beat "recover-puck" "reset-first-puck" board
    "You pick the puck up from the paving and set it back on the board. It gives a small click under your fingers. Ruth watches this time. ‘That wasn't the sound I thought I heard,’ she says. Inez points out that a click can happen before the end as well as at the end."
    "The puck returned to the board."
    :after #("find-error") :reveal #(#(puck board))
    :pattern "reset the puck on ?thing")

   (Beat "swap" "swap-listener" huw.id
    "‘My turn not to look,’ Huw says. He turns his back to the board. Ruth takes his place beside it and raises her hand as if she has a very important job. ‘I'm the caller now,’ she says. Inez asks her to say what happened only after the puck has stopped. Ruth nods."
    "Huw became the listener and Ruth became the caller."
    :after #("recover-puck") :pattern "change places with ?thing")

   (Beat "practice-cues" "practice-landing-cues" ruth.id
    "Ruth tries a sharp tap on the board, then presses her finger into the cloth. Huw hears the tap but asks whether she has touched the cloth yet. ‘Yes,’ Ruth says. ‘I could call it instead.’ Inez asks you to choose a landing for the next slide. The puck is still on the board."
    "Ruth found that the cloth needs a spoken cue."
    :after #("swap") :pattern "practice the cues with ?thing")

   (Beat "choose-board" "choose-board-landing" ruth.id
    "‘Let's use the board,’ you say. Ruth points to its wide middle. ‘A good loud click for Dad.’ Inez asks whether a click by itself will tell him that the puck has stopped. Ruth looks at the edge where it fell off before. She has a thought, but the puck has not moved."
    "The board was chosen; the puck has not moved."
    :after #("practice-cues") :group "landing-choice"
    :pattern "choose the board with ?thing")

   (Beat "board-slide" "send-puck-board" board
    "You slide the puck along the board. It hits the far edge with a clack, bounces back a little and comes to rest on the wood. Huw hears the clack from where he stands, facing away. Ruth watches the last small movement before she speaks. The puck is now still on the board."
    "The puck bounced and stopped on the board."
    :after #("choose-board") :reveal #(#(puck board))
    :pattern "slide the puck across ?thing")

   (Beat "board-listen" "hear-board-clack" huw.id
    "‘I heard it hit something,’ Huw says. ‘Is it still moving?’ He keeps his back turned. Ruth nearly answers with the name of the board, then looks again at the puck. Inez smiles at her and waits. The clack was easy to hear, but it came before the little bounce had finished."
    "Huw heard the clack but could not tell when the puck stopped."
    :after #("board-slide") :pattern "hear the clack with ?thing")

   (Beat "board-call" "call-board-stop" ruth.id
    "Ruth waits a moment longer. ‘It hit the edge, bounced back and stopped on the board,’ she calls. Huw repeats the words, keeping his hands at his sides. ‘So the loud sound wasn't the whole answer.’ Ruth laughs. ‘You wanted a clear sound. I gave you a clear sentence too.’"
    "Ruth called the board landing after the bounce."
    :after #("board-listen") :pattern "call the board landing with ?thing")

   (Beat "board-end" "finish-board-round" huw.id
    "Huw turns and finds the puck on the board, a little way back from the far edge. He puts a finger beside it without shifting it. ‘I heard the hit, not the bounce,’ he says. Ruth points to where it stopped. Inez gives the board a gentle tap, and all three hear that sharp sound again."
    "Huw saw the puck at rest on the board."
    :after #("board-call") :pattern "finish the board round with ?thing")

   (Beat "choose-cloth" "choose-cloth-landing" ruth.id
    "‘Let's use the cloth,’ you say. Ruth looks doubtful. ‘But Dad won't hear it land.’ Inez smooths a corner of the cloth with her hand and asks Ruth to watch the puck instead of waiting for a clack. Huw stays turned away. The choice has not moved the puck from the board."
    "The cloth was chosen; the puck has not moved."
    :after #("practice-cues") :group "landing-choice"
    :pattern "choose the cloth with ?thing")

   (Beat "cloth-slide" "send-puck-cloth" cloth
    "You slide the puck off the board and onto the folded cloth. Its edge brushes the fabric with a soft rustle, and the puck stops without bouncing back. Huw tilts his head, still facing away. Ruth watches closely. The puck rests on the cloth; the board is clear where it had been."
    "The puck stopped on the cloth without bouncing."
    :after #("choose-cloth") :reveal #(#(puck cloth))
    :pattern "slide the puck onto ?thing")

   (Beat "cloth-listen" "hear-cloth-rustle" huw.id
    "‘Did it go?’ Huw asks. He heard a little rustle but no clear clack. Ruth starts to say the cloth is no good, then notices how the puck has stayed where it stopped. On the board it bounced; here it did not. Inez looks at Ruth. ‘What could you tell him now?’"
    "Huw heard a rustle but was unsure the puck had landed."
    :after #("cloth-slide") :pattern "hear the rustle with ?thing")

   (Beat "cloth-call" "call-cloth-stop" ruth.id
    "‘It stopped on the cloth,’ Ruth calls. ‘It didn't bounce back.’ Huw repeats her words and asks if that was the soft sound. ‘Yes,’ she says. ‘I thought the cloth was worse because it was quiet. But the puck stayed close to where it landed.’ Inez pats the paving beside the cloth, pleased."
    "Ruth called the quiet landing and noticed that the puck did not bounce."
    :after #("cloth-listen") :pattern "call the cloth landing with ?thing")

   (Beat "cloth-end" "finish-cloth-round" huw.id
    "Huw turns and sees the puck resting on the folded cloth. He leans close, then smiles at Ruth. ‘I needed your words for that one.’ Ruth puts her finger beside the puck without moving it. ‘And I needed to watch until it stopped.’ Inez says she would like to try the quiet landing herself next."
    "Huw saw the puck at rest on the cloth."
    :after #("cloth-call") :pattern "finish the cloth round with ?thing")

   (Beat "mat-talk" "recall-home-mat" huw.id
    "Huw says their doormat at home is made of coir, not the soft cloth Inez brought. ‘It's for wiping boots, and it stays at home,’ he says. Ruth remembers the rough feel under her boots. ‘Would a puck make a sound on it?’ she asks. ‘We haven't tried,’ Huw answers. He leaves the question open."
    "Huw described the coir doormat and its use."
    :after #("begin") :pattern "ask ?thing about the home mat")

   (Beat "cloth-talk" "discuss-folded-cloth" inez.id
    "Inez pinches a corner of the folded cloth. ‘I brought this because I wanted to see what a soft landing would do,’ she says. ‘I didn't know whether anyone would like it in a sound game.’ Ruth says she likes a good clack. Inez grins. ‘Then we have two things to listen for: a sound and a voice.’"
    "Inez explained why she brought the cloth."
    :after #("begin") :pattern "ask ?thing about the folded cloth")

   (Beat "memory-talk" "recall-first-sounds" ruth.id
    "Ruth remembers the first slide. ‘I heard a click and then another one. I said board before I knew what the second meant.’ She makes two small sounds with her tongue, one after the other. ‘I thought being quick was the point.’ Inez asks if she still thinks so. Ruth shakes her head."
    "Ruth described her early guess."
    :after #("find-error") :pattern "ask ?thing about her first guess")

   (Beat "fold-talk" "discuss-bookbinder-folds" huw.id
    "Huw keeps his back to the board as he talks. As a bookbinder, he likes a fold that stays where he puts it. ‘A sound can tell me my hand has touched the paper,’ he says, ‘but not always where the edge has ended up.’ Ruth says her calls can tell him about this puck."
    "Huw compared a sound with knowing where an edge stopped."
    :after #("swap") :pattern "ask ?thing about a fold")

   (Beat "inez-talk" "discuss-two-clicks" inez.id
    "Inez recalls the two clicks from the first slide. ‘I saw the puck fall, but Ruth heard both sounds before she knew what they meant.’ She taps one boot against the paving. ‘If I hadn't been watching, I might have made the same guess.’ Ruth says she'd like Inez to have a listening turn later."
    "Inez described what she saw during the first slide."
    :after #("find-error") :pattern "ask ?thing about the two clicks")
   )
  :rooms [lane.id crescent.id home.id]
  :closed [home.id]
  :cast {huw.id lane.id ruth.id lane.id inez.id lane.id}
  :props {mat.id home.id board lane.id cloth lane.id puck board}
  :local {board (Entity "feature" "the wooden board" #("board")
                        "A small wooden board with a raised edge.")
          cloth (Entity "feature" "the folded cloth" #("cloth")
                        "A soft folded cloth beside the board.")
          puck (Entity "feature" "the wooden puck" #("puck")
                       "A small round wooden puck for the game.")}
  :details {mat.id "A plain brown coir doormat with a gray trim, kept at 23 Clock Lane."
            lane.id "The paved lane joins Hazel Crescent. A small board and a folded cloth lie beside the path."}
  :aliases {huw.id #("huw") ruth.id #("ruth") inez.id #("inez")
            mat.id #("doormat" "mat")}
  :fixtures [mat.id board cloth puck]
  :open-holders {board "on" cloth "on"}
  :answers {"where is the puck" puck-place
            "where is the doormat" mat-place
            "who is listening" listener-state
            "what happened on the first slide" first-slide-state
            "which landing was chosen" landing-choice
            "what has ruth called" call-state}
  :village v))

(setv common
 #("begin the round with huw"
   "try the sounds with ruth"
   "try the first slide with huw"
   "share the first result with ruth"
   "reset the puck on board"
   "change places with huw"
   "practice the cues with ruth"))

(setv walkthroughs
 {"board-end"
  (+ common #("choose the board with ruth"
              "slide the puck across board"
              "hear the clack with huw"
              "call the board landing with ruth"
              "finish the board round with huw"))
  "cloth-end"
  (+ common #("choose the cloth with ruth"
              "slide the puck onto cloth"
              "hear the rustle with huw"
              "call the cloth landing with ruth"
              "finish the cloth round with huw"))})

(setv optional-walkthroughs
 {"cloth-end"
  (+ common #("ask huw about the home mat"
              "ask inez about the folded cloth"
              "ask ruth about her first guess"
              "ask huw about a fold"
              "ask inez about the two clicks"
              "choose the cloth with ruth"
              "slide the puck onto cloth"
              "hear the rustle with huw"
              "call the cloth landing with ruth"
              "finish the cloth round with huw"))})
