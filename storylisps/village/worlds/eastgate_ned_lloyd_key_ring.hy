"Faris and the Bird That Wouldn't Stay"

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      ring (v.fact "ned-lloyd-key-ring")
      ned (v.fact "ned-lloyd")
      faris (v.fact "faris-moss")
      reem (v.fact "reem-moss")
      home (v.fact "eastgate-31-market-walk")
      street (v.fact "market-walk")
      road (v.fact "east-avenue")
      board "ned-bird-board"
      patch "ned-bird-patch"
      dish "ned-bird-dish"
      bird "ned-bird-paper-bird"
      tray "ned-bird-water-tray"
      near-end "ned-bird-near-end"
      far-end "ned-bird-far-end")

(assert (= (ring.one "owner") ned.id))
(assert (and (= (ring.attribute "base") "steel")
             (ring.allowed? "shift" ned.id)
             (ring.allowed? "lend" ned.id)))
(assert (= (get home.fields "access") "family"))
(assert (and (= (get ned.fields "pronouns") "he")
             (= (get faris.fields "pronouns") "he")
             (= (get reem.fields "pronouns") "she")
             (in reem.id (faris.targets "parent"))))
(assert (and (= (street.attribute "access") "open")
             (in road.id (street.targets "joins"))))

(setv entry-room street.id
      anchor-facts #("ned-lloyd-key-ring" "ned-lloyd" "faris-moss"
                     "reem-moss" "eastgate-31-market-walk"
                     "market-walk" "east-avenue"))

(defn ring-place [w]
  (at-item w ring.id))

(defn bird-place [w]
  (at-item w bird))

(defn prediction [w]
  (if (in "predict-stay" w.story)
    "You predicted that the paper bird would stay on the board when one end was lifted."
    "You haven't made a prediction about the bird and the board yet."))

(defn first-test [w]
  (cond
    (in "recover-bird" w.story)
    "The bird slid onto the patch in the first test. Faris picked it up himself afterward."
    (in "tilt-board" w.story)
    "The bird slid off the board onto the patch in the first test. It is still there."
    (in "predict-stay" w.story)
    "You predicted that the bird would stay, but the board hasn't been tilted for the test yet."
    True
    "The board hasn't been tilted for the test yet."))

(defn play-choice [w]
  (cond
    (in "choose-water" w.story)
    "Faris chose the water tray for his next game."
    (in "choose-board" w.story)
    "Faris chose another run on the board."
    (in "compare-games" w.story)
    "Faris has two ideas, but hasn't chosen one yet."
    True
    "Faris hasn't chosen a second game yet."))

(defn faris-action [w]
  (cond
    (in "water-return" w.story)
    "Faris sent the paper bird across the water and brought it back to the near end himself."
    (in "water-sail" w.story)
    "Faris sent the paper bird from the near end to the far end of the water tray."
    (in "board-again" w.story)
    "Faris picked up the bird, set it on the board and sent it down again himself."
    (in "board-run" w.story)
    "Faris sent the bird down the board himself."
    (in "recover-bird" w.story)
    "After the first test, Faris picked up the bird himself. He hasn't made his next run yet."
    (in "tilt-board" w.story)
    "You tilted the board for the first test. Faris hasn't picked up the bird yet."
    True
    "Faris wants to make the bird move himself; he hasn't made the first test yet."))

(setv story-type
  (connected-story
    "Faris and the Bird That Wouldn't Stay"
    street.id
    "A paper bird tips sideways on a short board on Market Walk. ‘It needs a weight,’ Faris says, reaching toward Ned's hand. Something small clicks there. Ned closes his fingers. Reem stops beside them, and Faris pulls his hand back. The bird's wings lift in the breeze. Faris wants a game he can make work himself, but nobody is quite sure what the bird will do."
    "Find out what the paper bird does, then help Faris make a game of his own."
    {"board-end" #("bird-on-patch" "The paper bird rests on the patch after Faris's second run. Ned has his key ring.")
     "water-end" #("bird-on-water" "The paper bird floats at the near end of the tray. Ned has his key ring.")}
    #(
      (Beat "meet-bird" "meet-bird" faris.id
        "Faris touches a folded wing with one finger. ‘I made it this morning. I want it to go, and I want to be the one who makes it go.’ He points at the board, then at Ned's closed hand. ‘That round thing could hold it still until I'm ready.’ Reem bends to see the bird without touching it."
        "Faris wants to make his paper bird move by himself."
        :pattern "ask ?thing about the bird")

      (Beat "show-ring" "show-ring" ned.id
        "Ned opens his hand. His small steel key ring is gray and blue in the soft light. ‘It's for my keys, not for holding a bird,’ he says in a low voice. He sets it in his little dish beside the board. Faris can see it there, but Ned hasn't lent it. ‘Let's see what the bird does without it.’"
        "Ned put his key ring in the dish without lending it."
        :after #("meet-bird")
        :reveal #(#(ring.id dish))
        :pattern "ask ?thing to show the ring")

      (Beat "predict-stay" "predict-stay" faris.id
        "You point to the bird and say, ‘I think it will stay there if I lift this end.’ Faris looks along the board. ‘I think it might go all the way down.’ He keeps his hands at his sides so you can try. Reem watches the folded feet, which are two small points against the wood."
        "You predicted that the bird would stay when the board was tilted."
        :after #("show-ring")
        :pattern "predict the bird will stay with ?thing")

      (Beat "tilt-board" "tilt-board" board
        "You lift one end of the board a little. The bird hangs there for a breath, then slides with a dry whisper and falls onto the clear patch. You lower the board again. ‘All the way!’ Faris says, surprised. Your prediction was wrong this time. Ned's ring stays in its dish; nobody had to touch it for the test."
        "The bird slid off the tilted board onto the patch."
        :after #("predict-stay")
        :reveal #(#(bird patch))
        :pattern "tilt ?thing for the test")

      (Beat "recover-bird" "recover-bird" faris.id
        "Faris crouches and picks the bird up from the patch. One wing has bent, so he presses its fold between his finger and thumb. ‘I can do that part,’ he says. He holds it up for you to see the wing, now straight. Reem smiles but keeps her hands in her pockets. The board lies flat again beside the empty patch."
        "Faris picked up the bird and made its wing straight."
        :after #("tilt-board")
        :reveal #(#(bird faris.id))
        :pattern "invite ?thing to recover the bird")

      (Beat "compare-games" "compare-games" reem.id
        "Reem points first to the board and then to a shallow tray of water beside it. ‘You could send it down again, or see if it floats,’ she says. Faris studies the paper. ‘Water might make it soft.’ Ned says the patch leaves room for another run. Faris holds his bird while he thinks; neither game has started."
        "Reem offered a board run or a game on the water."
        :after #("recover-bird")
        :pattern "compare the games with ?thing")

      (Beat "choose-board" "choose-board" faris.id
        "‘The board,’ Faris says. ‘I want to make it go twice.’ He points to its higher end and asks you to set the bird there for the first run. After that, he wants to pick it up and set it himself. The bird is still in his hand while he tells you his plan. Ned shifts the dish out of Faris's way."
        "Faris chose the board; he still holds the bird."
        :after #("compare-games")
        :group "bird-game"
        :pattern "choose the board game with ?thing")

      (Beat "set-board" "set-board" board
        "Faris offers you the bird. You take it and set its folded feet on the board where he points. A wing brushes your hand with a small crackle. You let go, and Faris puts his hand beside the low end, ready to lift the other end himself. The bird waits on the wood; Ned's ring remains in the dish."
        "You placed the bird on the board for Faris."
        :after #("choose-board")
        :reveal #(#(bird board))
        :pattern "set the bird on ?thing")

      (Beat "board-run" "board-run" faris.id
        "Faris raises the end of the board with both hands. The bird begins to slide, turns halfway round and lands on the patch with one wing up. ‘It went sideways!’ he says. He lowers the board without being asked. Reem laughs at the turn, and Ned leans forward to see where the little paper point has come to rest."
        "Faris sent the bird from the board to the patch."
        :after #("set-board")
        :reveal #(#(bird patch))
        :pattern "invite ?thing to send the bird down")

      (Beat "board-again" "board-again" faris.id
        "Faris picks the bird up, sets it on the board himself and raises the end again. This time it slides with its beak ahead and stops on the patch. ‘I didn't need a weight,’ he says, and grins. He looks at the two little lines in the dust and leaves the bird where it stopped. Reem gives him room to stand."
        "Faris set and launched the bird a second time by himself."
        :after #("board-run")
        :reveal #(#(bird patch))
        :pattern "invite ?thing to make another run")

      (Beat "board-end" "board-end" ned.id
        "Ned picks his key ring up from the dish and closes his hand around it. Faris crouches by the patch, comparing the way the bird points now with the way it turned on the first run. ‘One more later,’ he says. Ned's quick smile appears. ‘I'll be interested to see which way it goes next.’"
        "Ned took back his ring while the bird remained on the patch."
        :after #("board-again")
        :reveal #(#(ring.id ned.id))
        :pattern "finish the board game with ?thing")

      (Beat "choose-water" "choose-water" faris.id
        "‘The water,’ Faris says. ‘Just a little, so I can get it back.’ He asks you to set the bird at the near end of the shallow tray. He wants to send it across without anyone holding it for him. The bird is still in his hand. Reem touches the water and says the tray is shallow enough to see its bottom."
        "Faris chose the water tray; he still holds the bird."
        :after #("compare-games")
        :group "bird-game"
        :pattern "choose the water game with ?thing")

      (Beat "set-water" "set-water" near-end
        "Faris offers you the bird, and you lower it onto the water at the near end of the tray. The paper touches the surface and stays up. Faris bends close, his hands on either side of the tray but not on the bird. ‘It floats!’ he says. A small wet line begins to show along the folded bottom."
        "You placed the paper bird at the near end of the water."
        :after #("choose-water")
        :reveal #(#(bird near-end))
        :pattern "settle the bird at ?thing")

      (Beat "water-sail" "water-sail" faris.id
        "Faris blows gently behind the bird. It turns, so he moves his head and blows again. This time it travels to the far end, leaving little lines on the water. ‘I can guide it!’ he says. Reem watches the wet fold without taking the bird out. Ned's ring lies still in the dish beside the tray."
        "Faris blew the bird to the far end of the tray."
        :after #("set-water")
        :reveal #(#(bird far-end))
        :pattern "invite ?thing to sail the bird")

      (Beat "water-return" "water-return" faris.id
        "Faris walks round the tray and blows from the far end. The bird comes back more slowly, its bottom darker now. He touches one wing to bring it to the near edge. ‘It got wet,’ he says, ‘but it still came back.’ Reem nods. Faris leaves his finger beside the bird, ready to lift it when he wants."
        "Faris brought the wet paper bird back to the near end."
        :after #("water-sail")
        :reveal #(#(bird near-end))
        :pattern "invite ?thing to bring the bird back")

      (Beat "water-end" "water-end" ned.id
        "Ned takes his key ring from the dish and closes his hand around it. Faris looks at the dark line on the bird's bottom and then at the water. ‘I want to see it dry later,’ he says. For now he leaves it floating at the near end. Reem smiles at the little wet wing beside his finger."
        "Ned took back his ring while the bird remained on the water."
        :after #("water-return")
        :reveal #(#(ring.id ned.id))
        :pattern "finish the water game with ?thing")

      (Beat "ring-story" "ring-story" ned.id
        "Ned taps the side of the dish, not the ring itself. ‘It stays with me,’ he says. ‘I brought it out because I thought I might need my keys.’ He turns his palm upward to show how small the ring is. ‘I can move it, and I can decide whether to lend it. Today I'd rather keep it for its own job.’"
        "Ned explained why he did not lend his key ring."
        :after #("show-ring")
        :pattern "ask ?thing why he kept the ring")

      (Beat "fold-story" "fold-story" faris.id
        "Faris holds up two fingers like the points of the bird's folded feet. ‘I made those by pressing here and here. They don't look the same, but it stood up.’ He tries to make his fingers even and laughs when one is still higher. ‘Next time I might make a bird with a very wide bottom.’"
        "Faris described the folds he made for the bird."
        :after #("meet-bird")
        :pattern "ask ?thing about the folds")

      (Beat "watch-story" "watch-story" reem.id
        "‘I saw it wait for a moment before it slid,’ Reem says. She holds one hand flat, then tips it slightly. ‘I thought that first moment meant it would stay. I was wrong too.’ Faris watches her hand and makes a small sliding sound. Reem lets him finish the sound before she lowers her hand."
        "Reem described her mistaken prediction during the first test."
        :after #("tilt-board")
        :pattern "ask ?thing what she saw")

      (Beat "patch-story" "patch-story" patch
        "You crouch beside the clear patch. Its dusty surface has a few small lines where paper has brushed it. Faris points out a bent mark from the first fall. ‘That was the wing I had to press,’ he says. He traces the shape in the air, keeping his finger above the ground rather than rubbing the mark away."
        "Faris showed you the mark from the bird's first fall."
        :after #("recover-bird")
        :pattern "study the first mark on ?thing")

      (Beat "water-story" "water-story" reem.id
        "Reem dips a fingertip into the tray and lifts it again. A drop hangs there before falling back. ‘Paper can float for a while and still get wet,’ she says. Faris asks whether a wet fold can be pressed flat again. ‘We can see later,’ she answers. She leaves the choice of a game to him."
        "Reem spoke about what water might do to the paper."
        :after #("compare-games")
        :pattern "ask ?thing about wet paper")

      (Beat "own-way" "own-way" faris.id
        "Faris puts his hands behind his back and rocks on his heels. ‘I like it when you wait for me to try,’ he says. ‘You can still watch.’ He shows you how he can lift one end of the board with both hands, then lowers it. The little board makes a soft tap against the paving."
        "Faris said he likes to try while someone watches."
        :after #("recover-bird")
        :pattern "ask ?thing about trying")
      )
    :rooms [street.id road.id home.id]
    :closed [home.id]
    :cast {ned.id street.id faris.id street.id reem.id street.id}
    :props {ring.id ned.id
            board street.id
            patch street.id
            dish street.id
            bird board
            tray street.id
            near-end tray
            far-end tray}
    :local {board (Entity "feature" "the short board" #("board")
                    "A short wooden board, small enough for Faris to lift at one end.")
            patch (Entity "feature" "the clear patch" #("patch")
                    "A clear patch of paving beside the board.")
            dish (Entity "feature" "Ned's little dish" #("dish")
                    "A little dish Ned has set beside the board.")
            bird (Entity "feature" "the paper bird" #("bird")
                    "A small bird folded from paper, with pointed feet and two wings.")
            tray (Entity "feature" "the water tray" #("tray")
                    "A shallow tray with water in it.")
            near-end (Entity "feature" "the near end" #("near end")
                    "The near end of the shallow water tray.")
            far-end (Entity "feature" "the far end" #("far end")
                    "The far end of the shallow water tray.")}
    :fixtures [ring.id board patch dish bird tray near-end far-end]
    :open-holders {board "on" patch "on" dish "in" tray "in"
                   near-end "on" far-end "on"}
    :aliases {ned.id #("ned") faris.id #("faris") reem.id #("reem")
              ring.id #("ring" "key ring")}
    :answers {"where is neds key ring" ring-place
              "where is the paper bird" bird-place
              "what did you predict" prediction
              "what happened in the first test" first-test
              "what has faris chosen" play-choice
              "what has faris done" faris-action}
    :village v))

(setv common
  #("ask faris about the bird"
    "where is neds key ring"
    "where is the paper bird"
    "ask ned to show the ring"
    "where is neds key ring"
    "where is the paper bird"
    "predict the bird will stay with faris"
    "what did you predict"
    "what happened in the first test"
    "where is the paper bird"
    "tilt board for the test"
    "where is the paper bird"
    "what happened in the first test"
    "invite faris to recover the bird"
    "where is the paper bird"
    "compare the games with reem"))

(setv board-route
  #("what has faris chosen"
    "choose the board game with faris"
    "what has faris chosen"
    "where is the paper bird"
    "set the bird on board"
    "where is the paper bird"
    "invite faris to send the bird down"
    "where is the paper bird"
    "invite faris to make another run"
    "where is the paper bird"
    "what has faris done"
    "where is neds key ring"
    "finish the board game with ned"))

(setv water-route
  #("what has faris chosen"
    "choose the water game with faris"
    "what has faris chosen"
    "where is the paper bird"
    "settle the bird at near end"
    "where is the paper bird"
    "invite faris to sail the bird"
    "where is the paper bird"
    "invite faris to bring the bird back"
    "where is the paper bird"
    "what has faris done"
    "where is neds key ring"
    "finish the water game with ned"))

(setv walkthroughs
  {"board-end" (+ common board-route)
   "water-end" (+ common water-route)})

(setv optional-walkthroughs
  {"board-end"
   (+ common
      #("ask ned why he kept the ring"
        "ask faris about the folds"
        "ask reem what she saw"
        "study the first mark on patch"
        "ask reem about wet paper"
        "ask faris about trying"
        "go to east avenue"
        "go to market walk")
      board-route)
   "water-end"
   (+ common
      #("ask faris about the folds"
        "ask reem what she saw"
        "study the first mark on patch"
        "ask ned why he kept the ring"
        "ask faris about trying"
        "ask reem about wet paper")
      water-route)})
