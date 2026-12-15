"An oval, a fold, and a pebble on Long Paddock."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      mat (v.fact "hazelcross-25-long-paddock-doormat")
      home (v.fact "hazelcross-25-long-paddock")
      road (v.fact "long-paddock")
      pio (v.fact "pio-kish")
      huw (v.fact "huw-lang")
      aki (v.fact "aki-kish"))

(assert (= (mat.one "owner") home.id))
(assert (= (mat.attribute "base") "coir"))
(assert (= (get home.fields "access") "family"))
(assert (in huw.id (pio.targets "neighbor")))
(assert (and (= (road.attribute "access") "open")
             (= #((get pio.fields "pronouns")
                  (get huw.fields "pronouns")
                  (get aki.fields "pronouns"))
                #("he" "he" "they"))))

(setv entry-room road.id
      anchor-facts #("hazelcross-25-long-paddock-doormat"
                     "hazelcross-25-long-paddock"
                     "long-paddock"
                     "pio-kish"
                     "huw-lang"
                     "aki-kish")
      paper "oval-game-paper"
      tray "oval-game-tray"
      pebble "oval-game-pebble"
      fold "oval-game-fold"
      far "oval-game-far-mark"
      bowl "oval-game-bowl"
      ring "oval-game-ring")

(defn paper-place [w]
  (at-item w paper))

(defn pebble-place [w]
  (at-item w pebble))

(defn mat-place [w]
  (+ (at-item w mat.id)
     " Pio spoke about seeing it inside; it hasn't been brought out for the game."))

(defn prediction [w]
  (cond
    (in "first-roll" w.story)
    "You predicted that the pebble would cross the fold. On that roll it stopped at the fold."
    (in "predict-cross" w.story)
    "You predicted that the pebble would cross the fold. The roll hasn't been tried yet."
    True
    "You haven't made a prediction about the roll yet."))

(defn fold-state [w]
  (cond
    (in "flatten-fold" w.story)
    "Huw pressed the fold flat for the old round. The raised fold is gone."
    (in "make-fold" w.story)
    "The paper has a raised fold across its middle."
    True
    "Huw hasn't made a fold across the paper yet."))

(defn middle-plan [w]
  (cond
    (in "choose-old" w.story)
    "Pio chose to try the old round with a flat middle."
    (in "choose-new" w.story)
    "Aki chose a new round in which the fold is the stopping place."
    (in "compare-middle" w.story)
    "The old round and Aki's new stopping game are both possible. Neither has been chosen."
    True
    "The middle of the old game is still uncertain."))

(defn stopping-mark [w]
  (if (in "mark-stop" w.story)
    "Aki's ring marks where the pebble stopped on its first roll, not necessarily where it is now."
    "Aki hasn't made a ring to mark the first stopping place."))

(setv story-type
  (connected-story
    "Pio's Missing Middle"
    road.id
    "A sheet of paper lifts off a tray on Long Paddock. Pio catches one corner, misses the other, and laughs as it flaps toward you. A pebble waits on the tray. Pio's neighbor Huw and Pio's child Aki are close by. They were trying to play a game Pio remembers from long ago, but he has forgotten what happened in the middle."
    "Save the paper, make a prediction, and help the neighbors finish a round."
    {"old-end" #("old-round" "The pebble has reached the far mark on the flattened paper.")
     "new-end" #("new-round" "The pebble is in the bowl after Aki's new stopping game.")}
    #((Beat "call-huw" "call-huw" huw.id
       "‘Huw, a hand?’ Pio calls. His neighbor comes over, but the paper is still trying to escape. ‘You're older than me,’ Huw says, ‘and you said you knew this game.’ Pio grins. ‘I knew the start and the end. The middle went missing somewhere on the way out.’ Aki holds the tray steady and looks at you with hope."
       "Huw joined Pio and Aki at the tray."
       :pattern "call ?thing over to the paper")

      (Beat "catch-paper" "catch-paper" paper
       "You catch the loose corner before the paper can turn over the curb. It rustles between your fingers. Aki keeps the tray level while you lay the sheet on it, beside the pebble. Pio lets go of his corner. ‘Good catch. I'd rather lose the rules than have to run after them down the street.’"
       "You caught the paper and laid it on the tray."
       :after #("call-huw")
       :reveal #(#(paper tray))
       :pattern "catch ?thing before it blows")

      (Beat "remember-mat" "remember-mat" pio.id
       "Pio draws an oval in the air with a finger. ‘I wiped my boots on our doormat inside this morning. It's tan coir, plain on both sides. That shape made me think of a paper game with a pebble.’ He pauses. ‘I remember starting here and ending there. I don't know what we did between the two.’"
       "The oval shape of the mat brought a game to Pio's mind."
       :after #("catch-paper")
       :pattern "ask ?thing about the oval")

      (Beat "make-fold" "make-fold" huw.id
       "Huw bends over the tray. ‘I think there was a fold,’ he says in his low voice. He folds the middle of the paper up, then opens the ends so a little ridge remains. The pebble stays where it is on the tray. Aki watches the ridge. ‘That's a hill, not just a line,’ they say."
       "Huw made a raised fold across the paper."
       :after #("remember-mat")
       :reveal #(#(fold tray))
       :pattern "ask ?thing to make the middle")

      (Beat "predict-cross" "predict-cross" pio.id
       "You predict that the pebble will roll across the raised fold. Pio nods at once. ‘That's what I was going to say. It's only paper.’ Aki crouches for a closer view, with their chin almost level with the tray. ‘It's a small pebble too,’ they say. Nobody has rolled it yet; the guess is still only a guess."
       "You predicted that the pebble would cross the fold."
       :after #("make-fold")
       :pattern "predict the pebble will cross with ?thing")

      (Beat "first-roll" "first-roll" pebble
       "You give the pebble a gentle roll along the paper. It taps the raised fold and stops there, short of the far mark. Pio blinks. ‘Oh. I thought it would go straight over.’ Aki points at the little ridge. ‘The hill won that time.’ Huw leans down to see the pebble resting against the paper."
       "The pebble stopped at the raised fold."
       :after #("predict-cross")
       :reveal #(#(pebble fold))
       :pattern "roll ?thing across the fold")

      (Beat "compare-middle" "compare-middle" huw.id
       "Huw rubs his thumb along the edge of the tray. ‘Maybe we flattened the paper before the long roll. I remember saying “half” somewhere, but I can't promise that was this game.’ Aki has another idea: make stopping at the fold the whole game. Pio wants to try the old round; Aki wants a new one they can teach again."
       "Huw suggested a flat middle; Aki suggested a stopping game."
       :after #("first-roll")
       :pattern "compare the middle with ?thing")

      (Beat "choose-old" "choose-old" pio.id
       "You ask Pio to try the old round. He points from the start to the far mark. ‘Let's use Huw's half, even if we can't be sure where it came from.’ Aki agrees to watch the pebble at the middle. Huw puts a finger near the fold, ready to press it. The paper and pebble haven't moved yet."
       "Pio chose a flat middle for the old round."
       :after #("compare-middle")
       :group "middle-choice"
       :pattern "choose the old round with ?thing")

      (Beat "flatten-fold" "flatten-fold" huw.id
       "Huw lifts the pebble back onto the tray and presses the ridge down with the side of his hand. The paper makes a soft crackle. A line remains, but the raised fold has gone. ‘There,’ he says. ‘The pebble still has to cross the middle, but it won't meet the same little hill.’ Pio sets the tray level."
       "Huw returned the pebble to the tray and flattened the fold."
       :after #("choose-old")
       :reveal #(#(pebble tray) #(fold None))
       :pattern "flatten the middle with ?thing")

      (Beat "old-roll" "old-roll" pebble
       "You roll the pebble again. It crosses the flat line, and Aki calls, ‘Half!’ It keeps going and comes to rest at the far mark. Pio's face lights up. ‘That sounds right. I can't tell you if we always played it like this, but I remember that call.’ Huw gives the edge of the paper a pleased tap."
       "The pebble crossed the flat middle and reached the far mark."
       :after #("flatten-fold")
       :reveal #(#(pebble far))
       :pattern "roll ?thing to the far mark")

      (Beat "old-end" "old-end" pio.id
       "Pio leans over the tray without disturbing the pebble. ‘Half!’ he says, trying the word once more. Aki answers, ‘And the far side!’ Huw laughs at how quickly the call has become loud. Pio thanks you for trying his old round with him. The pebble stays at the far mark, and the pressed line remains on the paper."
       "The old round ended with the pebble at the far mark."
       :after #("old-roll")
       :pattern "finish the old round with ?thing")

      (Beat "choose-new" "choose-new" aki.id
       "You ask Aki to make a new game of the fold. ‘Good,’ they say. ‘We can call half when the pebble stops, then give it a bowl for the end.’ Pio considers the paper and smiles. ‘That isn't the ending I remember, but I want to see it.’ The pebble is still at the fold; choosing hasn't moved it."
       "Aki chose a new game with the fold as its stopping place."
       :after #("compare-middle")
       :group "middle-choice"
       :pattern "choose the stopping game with ?thing")

      (Beat "reset-new" "reset-new" aki.id
       "Aki lifts the pebble away from the fold and sets it back on the tray at the start. They leave Huw's little paper ridge standing. ‘One roll to the hill,’ they say. ‘Then we can move it to the bowl. If it doesn't stop at the hill, we'll have to think again.’ Pio steadies the tray with one hand."
       "Aki returned the pebble to the start and left the fold raised."
       :after #("choose-new")
       :reveal #(#(pebble tray))
       :pattern "reset the stopping game with ?thing")

      (Beat "new-roll" "new-roll" pebble
       "You roll the pebble toward the middle. It taps the fold and stays against it. ‘Half!’ Aki calls, so suddenly that Huw jumps. Pio laughs and calls it too. Aki points to the bowl beside the paper. ‘Now that's the end in our version. The pebble doesn't have to climb the hill to get there.’"
       "The pebble stopped at the fold in Aki's new round."
       :after #("reset-new")
       :reveal #(#(pebble fold))
       :pattern "roll ?thing to the hill")

      (Beat "new-end" "new-end" aki.id
       "Aki picks up the pebble from the fold and drops it into the small bowl. It lands with a bright click. ‘Half and bowl,’ they say. ‘I can remember that.’ Pio tries the words, then gives them a quick smile. Huw leaves the fold standing, and Aki leaves the pebble in the bowl for the next round."
       "Aki finished the new round by placing the pebble in the bowl."
       :after #("new-roll")
       :reveal #(#(pebble bowl))
       :pattern "finish the stopping game with ?thing")

      (Beat "neighbor-memory" "neighbor-memory" huw.id
       "Huw says Pio was already trying to remember the game when he came along the street. ‘He showed me the start with one finger and the end with another. Then his fingers just stood there.’ He holds up both hands and waits. Pio laughs. ‘I was thinking!’ Aki says the waiting was the best part of the show."
       "Huw described Pio's search for the missing middle."
       :after #("call-huw")
       :pattern "ask ?thing about the missing middle")

      (Beat "mat-memory" "mat-memory" pio.id
       "‘The mat isn't a game board,’ Pio says. ‘I only saw its shape when I wiped my boots. It has a gray edge, and the middle is plain.’ He draws another oval in the air, this time with his left hand. ‘I thought of a pebble moving from one end to the other, and then I wanted to remember why.’"
       "Pio described what he saw on his mat earlier."
       :after #("remember-mat")
       :pattern "ask ?thing what the mat looked like")

      (Beat "pebble-story" "pebble-story" aki.id
       "Aki shows you the space between finger and thumb. ‘It's small enough to give the fold a real chance,’ they say. ‘I thought Pio would pick a bigger stone, but he chose that one.’ Pio says he liked its round side. Huw looks at the paper and says a little thing can still make a very clear sound."
       "Aki explained why the little pebble interested them."
       :after #("make-fold")
       :pattern "ask ?thing about the little pebble")

      (Beat "mark-stop" "mark-stop" aki.id
       "Aki draws a small ring on the tray beside the paper. ‘That's where I saw it stop on the first roll,’ they say. The ring marks that earlier place; it isn't tied to the pebble and won't move with it. Huw checks the mark against the middle line. ‘That will help me remember which roll we meant,’ he says."
       "Aki marked the first stopping place on the tray."
       :after #("first-roll")
       :reveal #(#(ring tray))
       :pattern "mark the first stop with ?thing")

      (Beat "guess-talk" "guess-talk" pio.id
       "Pio holds his hands apart, as if showing the pebble's first trip. ‘I thought it would cross because the paper looked so light. I didn't think about the shape of the fold.’ He gives Aki a quick smile. ‘You saw a hill before I did.’ Aki says they weren't certain either until the pebble made its little tap."
       "Pio explained why the first result surprised him."
       :after #("first-roll")
       :pattern "ask ?thing about the first guess")

      (Beat "half-talk" "half-talk" huw.id
       "‘Half,’ Huw says quietly, then louder. ‘That's the word I remember. I don't know if it belonged to Pio's old game or another one.’ He likes how short it is: anyone watching can call it before the pebble has time to go much farther. Aki tries the word in a whisper, and Pio pretends not to hear."
       "Huw shared the word he remembers without claiming the whole rule."
       :after #("compare-middle")
       :pattern "ask ?thing about the word half"))
    :rooms [road.id home.id]
    :closed [home.id]
    :cast {pio.id road.id
           huw.id road.id
           aki.id road.id}
    :props {mat.id home.id
            paper road.id
            tray road.id
            pebble tray
            fold None
            far tray
            bowl tray
            ring None}
    :local {paper (Entity "feature" "folded paper" #("paper" "sheet")
                    "A sheet of paper for the pebble game.")
            tray (Entity "feature" "game tray" #("tray")
                   "A small tray with room for the paper and the game pieces.")
            pebble (Entity "feature" "pebble" #("stone")
                     "A small pebble with a round side.")
            fold (Entity "feature" "raised fold" #("fold" "ridge" "hill")
                   "A raised fold across the middle of the paper.")
            far (Entity "feature" "far mark" #("mark")
                  "A mark at the far end of the game.")
            bowl (Entity "feature" "small bowl" #("bowl")
                   "A small bowl for the end of Aki's game.")
            ring (Entity "feature" "stopping ring" #("ring")
                   "A ring marking where the pebble stopped on its first roll.")}
    :fixtures [mat.id paper tray pebble fold far bowl ring]
    :open-holders {tray "on" fold "on" far "on" bowl "in"}
    :aliases {pio.id #("pio")
              huw.id #("huw")
              aki.id #("aki")
              mat.id #("doormat" "mat")}
    :answers {"where is the paper" paper-place
              "where is the pebble" pebble-place
              "where is the mat" mat-place
              "what was the prediction" prediction
              "what happened to the fold" fold-state
              "what is the plan for the middle" middle-plan
              "what does the ring mark" stopping-mark}
    :village v))

(setv common
  #("call huw over to the paper"
    "where is the paper"
    "catch folded paper before it blows"
    "where is the paper"
    "ask pio about the oval"
    "what happened to the fold"
    "ask huw to make the middle"
    "what happened to the fold"
    "predict the pebble will cross with pio"
    "what was the prediction"
    "where is the pebble"
    "roll pebble across the fold"
    "where is the pebble"
    "what was the prediction"
    "compare the middle with huw"))

(setv old-route
  #("what is the plan for the middle"
    "choose the old round with pio"
    "what is the plan for the middle"
    "where is the pebble"
    "what happened to the fold"
    "flatten the middle with huw"
    "where is the pebble"
    "what happened to the fold"
    "roll pebble to the far mark"
    "where is the pebble"
    "finish the old round with pio"))

(setv new-route
  #("what is the plan for the middle"
    "choose the stopping game with aki"
    "what is the plan for the middle"
    "where is the pebble"
    "reset the stopping game with aki"
    "where is the pebble"
    "roll pebble to the hill"
    "where is the pebble"
    "finish the stopping game with aki"))

(setv walkthroughs
  {"old-end" (+ common old-route)
   "new-end" (+ common new-route)})

(setv optional-prefix
  #("ask huw about the missing middle"
    "ask pio what the mat looked like"
    "where is the mat"
    "ask aki about the little pebble"
    "what does the ring mark"
    "mark the first stop with aki"
    "what does the ring mark"
    "ask pio about the first guess"
    "ask huw about the word half"))

(setv optional-walkthroughs
  {"old-end" (+ common optional-prefix old-route)
   "new-end" (+ common optional-prefix new-route)})
