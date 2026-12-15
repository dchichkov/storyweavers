"A blank turn for Mina's show."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      rope (v.fact "mina-dari-jump-rope")
      mina (v.fact "mina-dari")
      salim (v.fact "salim-dari")
      kit (v.fact "kit-vale")
      home (v.fact "six-alder-close")
      street (v.fact "alder-close")
      board "blank-turn-board"
      mat "blank-turn-mat"
      patch "blank-turn-patch"
      card "blank-turn-card")

(assert (= (rope.attribute "base") "cotton"))
(assert (and (= (rope.one "owner") mina.id)
             (rope.allowed? "shift" mina.id)))
(assert (and (= (get mina.fields "pronouns") "she")
             (= (get salim.fields "pronouns") "he")
             (= (get kit.fields "pronouns") "he")))
(assert (= (get home.fields "access") "family"))
(assert (= (street.attribute "access") "open"))

(setv entry-room street.id
      anchor-facts #("mina-dari-jump-rope" "mina-dari" "salim-dari"
                     "kit-vale" "six-alder-close" "alder-close"))

(defn card-face [w]
  (cond
    (in "open-card" w.story)
      "The card is open, with its dots up on the board."
    (in "fold-card" w.story)
      "The card is folded, with its dots inside. The outside is blank."
    (in "restore-card" w.story)
      "The card is open, with its dots up on the board."
    (in "turn-card" w.story)
      "The blank back is up on the mat. The dots are underneath."
    True
      "The card is open on the board, with its dots up."))

(defn kit-thought [w]
  (cond
    (in "restore-card" w.story)
      "Kit thought the dots had gone. Turning the card back showed him where they were."
    (in "read-blank" w.story)
      "Kit thinks the dots have gone. He has only seen the blank back since the turn."
    (in "turn-card" w.story)
      "Kit is looking at the blank back; he hasn't said what he thinks yet."
    True
      "Kit is trying to remember the order of the dots."))

(defn show-plan [w]
  (cond
    (in "wide-end" w.story)
      "Mina made the wide show beside the rope on the paving."
    (in "coil-end" w.story)
      "Mina made the small show beside the coiled rope on the board."
    (in "choose-wide" w.story)
      "Mina chose a wide show: the rope will be an oval on the paving."
    (in "choose-coil" w.story)
      "Mina chose a small show: the rope will be coiled on the board."
    (in "plan-show" w.story)
      "Mina has two ideas: a wide oval on the paving or a small coil on the board."
    True
      "Mina wants a little show, but hasn't settled on its shape."))

(defn rope-place [w] (at-item w rope.id))
(defn card-place [w] (at-item w card))

(setv story-type
  (connected-story
    "Mina and the Blank Turn"
    street.id
    "Mina is halfway through showing Kit a row of dots when the card slips against her sleeve. She catches it on a low board, but the jump rope in her other hand swings in a green curve. ‘Wait,’ she says. ‘Which side did you see?’ Kit points at the card. Salim crouches nearby, trying not to laugh before he knows the answer."
    "Find what happened to the dots and help Mina make a little show."
    {"wide-end" #("wide-show" "The rope lies in a wide oval on the paving.")
     "coil-end" #("small-show" "The rope rests in a coil on the board.")}
    #(
      (Beat "turn-card" "turn-card" card
        "You turn the card over onto the mat beside the board. The dots disappear from sight. Kit leans so close that his shadow falls across the clean, pale back. Mina keeps hold of her cotton rope. ‘That's odd,’ she says, very quietly. Salim puts a finger near the card, then draws it back to let Kit have a look."
        "The card is on the mat with its blank back up."
        :reveal #(#(card mat))
        :pattern "turn ?thing onto the mat")

      (Beat "read-blank" "read-blank" kit.id
        "Kit looks from one end of the card to the other. ‘There were five dots. Now there aren't any. Did they fall off?’ He checks the mat with a fingertip, then lifts it and finds only a little dust. Mina presses her lips together. She doesn't want him to feel bad, but she wants to see her dots again."
        "Kit guessed that the dots had fallen off."
        :after #("turn-card")
        :pattern "read the blank side with ?thing")

      (Beat "restore-card" "restore-card" card
        "You turn the card back onto the board. Five blue dots appear in a crooked row. Kit blinks, then laughs. ‘They didn't fall. I was looking at the back!’ Salim taps the bare mat. ‘I nearly looked for them there too.’ Mina runs a finger beside the row without covering it. The dots are a little uneven, just as she drew them."
        "The other face has five dots."
        :after #("read-blank")
        :reveal #(#(card board))
        :pattern "turn ?thing back to the board")

      (Beat "fold-card" "fold-card" card
        "Mina points to the middle of the card. You fold it there and set it on the mat, with the dots inside. Again the part on top is blank, though this time the dotted face hasn't simply been turned down. Mina gives the fold a gentle press. ‘Two ways to make them go,’ she says. ‘Or two ways to hide them,’ Salim answers."
        "The fold covers the dots inside the card."
        :after #("restore-card")
        :reveal #(#(card mat))
        :pattern "fold ?thing on the mat")

      (Beat "test-fold" "test-fold" kit.id
        "Kit studies the narrow folded edge. ‘If I turn this over, will I see them?’ Mina lets him turn the folded card in place. Both outside faces are blank. He turns it back the way it was. ‘Oh. I have to open it this time.’ He leaves it folded on the mat and waits to see what Mina wants to do."
        "Kit found that turning the folded card doesn't show the dots."
        :after #("fold-card")
        :pattern "test the fold with ?thing")

      (Beat "plan-show" "plan-show" mina.id
        "Mina looks at her rope, then at the folded card. ‘We could make the rope a big oval on the paving and let the blank card be a surprise in the middle. Or I could coil the rope on the board and we could open the card beside it.’ Kit wants a big turn. Salim likes the small one. Mina asks you to help her choose."
        "Mina offered a wide show and a small show."
        :after #("test-fold")
        :pattern "plan the little show with ?thing")

      (Beat "choose-wide" "choose-wide" mina.id
        "‘The big one,’ you say. Mina smiles at Kit, who holds his arms out as if he can already see the oval. ‘We'll need the clear patch,’ she says. Salim moves one foot out of the way and offers to watch the card. Mina still has her rope; she hasn't laid it down. The folded card remains on the mat."
        "Mina chose the wide show; nothing has moved yet."
        :after #("plan-show")
        :group "show-choice"
        :pattern "choose the wide show with ?thing")

      (Beat "spread-rope" "spread-rope" mina.id
        "Mina carries her rope to the clear patch and lays it in a wide oval. The green cotton settles against the pale paving, with a small bend where it first touched. She shifts that part herself until there is room inside. Kit puts one boot near the edge and stops. ‘Can the card go in there?’ he asks."
        "Mina laid her rope in an oval on the paving."
        :after #("choose-wide")
        :reveal #(#(rope.id patch))
        :pattern "spread the rope with ?thing")

      (Beat "set-wide-card" "set-wide-card" card
        "You lift the folded card from the mat and set it inside the rope oval. Its blank outside faces up. The card is small in all that space; Kit crouches to see it, then backs away so he can see the whole shape. Mina follows the green line with her eyes. ‘Don't open it yet,’ she says. ‘That's the surprise.’"
        "The folded card is inside the rope oval."
        :after #("spread-rope")
        :reveal #(#(card patch))
        :pattern "set ?thing inside the oval")

      (Beat "wide-cue" "wide-cue" kit.id
        "Kit tries out a cue in his quiet voice. ‘One, two, blank!’ He points into the oval and then looks up, waiting. Salim gives a warm little clap. Mina asks for a pause after the word blank, long enough for someone to wonder about the dots. Kit tries it again, leaving a small silence. This time Mina nods."
        "Kit found a cue with a pause."
        :after #("set-wide-card")
        :pattern "try the wide cue with ?thing")

      (Beat "wide-end" "wide-end" mina.id
        "Kit says, ‘One, two, blank!’ Mina steps into the oval without touching the rope and points to the folded card. Salim says, ‘Where are the dots?’ Mina grins but leaves the card shut. She steps back out, and Kit gives her a clap that makes him laugh at his own noise. The rope and card stay on the paving."
        "The wide show leaves the rope and folded card on the paving."
        :after #("wide-cue")
        :pattern "show the wide surprise with ?thing")

      (Beat "choose-coil" "choose-coil" mina.id
        "‘The small one,’ you say. Salim holds his hands close together to make a little frame, and Kit peers through it toward the board. Mina likes that he has to come close to see. She still has her rope in her hand; she hasn't coiled it yet. The card remains folded on the mat while she finds a place for the show."
        "Mina chose the small show; nothing has moved yet."
        :after #("plan-show")
        :group "show-choice"
        :pattern "choose the small show with ?thing")

      (Beat "coil-rope" "coil-rope" mina.id
        "Mina loops the rope into a loose coil and sets it on one side of the board. A gray bit of trim rests against the green cotton. She tucks an end inward herself, leaving the other side of the board clear. Kit bends to look. ‘It's like a little nest,’ he says. Mina laughs and asks him to make room for the card."
        "Mina placed her coiled rope on the board."
        :after #("choose-coil")
        :reveal #(#(rope.id board))
        :pattern "coil the rope with ?thing")

      (Beat "open-card" "open-card" card
        "You bring the folded card from the mat to the clear side of the board and open it beside the coil. The five dots show again. A crease crosses the middle of the row, but the dots are still easy to see. Kit counts them under his breath. ‘I thought they were gone,’ he says. ‘Now I can show where they went.’"
        "The open card shows its dots beside the coiled rope."
        :after #("coil-rope")
        :reveal #(#(card board))
        :pattern "open ?thing beside the coil")

      (Beat "coil-cue" "coil-cue" salim.id
        "Salim makes a small frame with his hands again. ‘First the coil, then the dots,’ he says. Kit tries pointing to each in turn, but his sleeve covers the last dot. He pulls his arm back and points from the edge instead. Mina can see the whole row now. She asks Kit to keep that little pause between the two points."
        "Kit found a way to point without covering the dots."
        :after #("open-card")
        :pattern "try the small cue with ?thing")

      (Beat "coil-end" "coil-end" mina.id
        "Kit points to the coil, pauses, and points to the five dots. Mina leans close as if she has never seen them before. ‘There they are!’ she says. Salim gives a tiny clap between his finger and thumb, and Kit answers with another. Mina leaves the card open beside the rope, so the dots remain in sight on the board."
        "The small show leaves the rope and open card on the board."
        :after #("coil-cue")
        :pattern "show the small surprise with ?thing")

      (Beat "rope-story" "rope-story" mina.id
        "Mina rubs her thumb and finger together as if feeling the cord again. ‘It's my skipping rope. I like the green part best, even though the gray is nice too.’ She says she brought it out for a skip, then noticed Kit watching her card. ‘I can do both today,’ she says. ‘The show doesn't have to last all afternoon.’"
        "Mina described her rope and her idea for the afternoon."
        :pattern "ask ?thing about her rope")

      (Beat "kit-mistake" "kit-mistake" kit.id
        "Kit makes a face at his own guess. ‘I really did think the dots had come off. I was ready to find five little blue bits on the mat.’ He holds up a fingertip to show how small he imagined them. Mina says she might have thought so too if she had only seen the blank side. Kit seems pleased by that."
        "Kit described his first guess about the dots."
        :after #("restore-card")
        :pattern "ask ?thing about his guess")

      (Beat "salim-turn" "salim-turn" salim.id
        "Salim holds one hand flat and turns it over. ‘I saw blue, then I saw nothing on the other side. My hand won't do the same trick, but it can help me remember which way the card went.’ Kit watches his palm and the back of his hand. ‘You haven't got dots either,’ he says. Salim checks both sides once more."
        "Salim showed how he remembers the turn."
        :after #("restore-card")
        :pattern "ask ?thing about the turn")

      (Beat "fold-memory" "fold-memory" mina.id
        "Mina makes a fold in the air with her two hands. ‘When we folded the card, the dots went inside. Kit turned it and still couldn't see them.’ She opens her hands again. ‘That was different from the first turn.’ She likes the silence just before someone finds out where the dots are. Kit says he likes the finding out best."
        "Mina recalled what Kit discovered about the fold."
        :after #("test-fold")
        :pattern "ask ?thing about the fold")

      (Beat "show-voices" "show-voices" kit.id
        "Kit tries saying ‘blank’ in a big voice, then in a very small one. The small one makes Mina lean toward him. ‘That one,’ she says. Salim says a pause can be part of a show too; he counts one on his fingers without making a sound. Kit tries the small voice again and leaves room for the pause."
        "Kit tried a small voice and a silent pause."
        :after #("plan-show")
        :pattern "practice a voice with ?thing")
      )
    :rooms [street.id home.id]
    :closed [home.id]
    :cast {mina.id street.id salim.id street.id kit.id street.id}
    :props {rope.id mina.id
            board street.id mat street.id patch street.id card board}
    :local {board (Entity "feature" "low board" #("board")
                    "A low board with room for the card and a small coil.")
            mat (Entity "feature" "small mat" #("mat")
                  "A small mat beside the board.")
            patch (Entity "feature" "clear patch" #("patch")
                    "A clear patch of pale paving with room for an oval.")
            card (Entity "feature" "dot card" #("card")
                   "A card with five blue dots on one face and a blank back.")}
    :fixtures [rope.id board mat patch card]
    :open-holders {board "on" mat "on" patch "on"}
    :aliases {mina.id #("mina") salim.id #("salim") kit.id #("kit")
              rope.id #("rope" "jump rope")}
    :answers {"what can we see on the card" card-face
              "where is the card" card-place
              "where is minas rope" rope-place
              "what did kit think" kit-thought
              "what is the show" show-plan}
    :village v))

(setv common
  #("turn dot card onto the mat"
    "read the blank side with kit"
    "turn dot card back to the board"
    "fold dot card on the mat"
    "test the fold with kit"
    "plan the little show with mina"))

(setv wide-steps
  #("choose the wide show with mina"
    "spread the rope with mina"
    "set dot card inside the oval"
    "try the wide cue with kit"
    "show the wide surprise with mina"))

(setv coil-steps
  #("choose the small show with mina"
    "coil the rope with mina"
    "open dot card beside the coil"
    "try the small cue with salim"
    "show the small surprise with mina"))

(setv walkthroughs
  {"wide-end" (+ common wide-steps)
   "coil-end" (+ common coil-steps)})

(setv optional-walkthroughs
  {"wide-end"
    (+ #("ask mina about her rope"
         "turn dot card onto the mat"
         "read the blank side with kit"
         "turn dot card back to the board"
         "ask kit about his guess"
         "ask salim about the turn"
         "fold dot card on the mat"
         "test the fold with kit"
         "ask mina about the fold"
         "plan the little show with mina"
         "practice a voice with kit")
       wide-steps)
   "coil-end"
    (+ #("ask mina about her rope"
         "turn dot card onto the mat"
         "read the blank side with kit"
         "turn dot card back to the board"
         "ask salim about the turn"
         "ask kit about his guess"
         "fold dot card on the mat"
         "test the fold with kit"
         "ask mina about the fold"
         "plan the little show with mina"
         "practice a voice with kit")
       coil-steps)})
