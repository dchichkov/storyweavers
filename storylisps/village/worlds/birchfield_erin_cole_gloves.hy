"Erin's gloves give a paper fish two very different surprises."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      gloves (v.fact "erin-cole-gloves")
      erin (v.fact "erin-cole")
      mae (v.fact "mae-cole")
      lee (v.fact "lee-bell")
      home (v.fact "birchfield-23-kite-rise")
      street (v.fact "kite-rise")
      board "fish-trick-board"
      fish "fish-trick-paper-fish"
      card "fish-trick-folded-card"
      mat "fish-trick-blue-mat")

(assert (= (gloves.attribute "base") "wool"))
(assert (and (= (gloves.one "owner") erin.id)
             (gloves.allowed? "shift" erin.id)))
(assert (and (= (get erin.fields "pronouns") "she")
             (= (get mae.fields "pronouns") "she")
             (= (get lee.fields "pronouns") "they")))
(assert (= (get home.fields "access") "family"))
(assert (and (= (street.attribute "access") "open")
             (= (home.one "street") street.id)))

(setv entry-room street.id
      anchor-facts #("erin-cole-gloves" "erin-cole" "mae-cole" "lee-bell"
                     "birchfield-23-kite-rise" "kite-rise"))

(defn gloves-place [w] (at-item w gloves.id))
(defn fish-place [w] (at-item w fish))

(defn lee-mistake [w]
  (if (in "rescue" w.story)
    "Lee thought the fish needed water, then found out that it was paper."
    "Lee thinks the little fish on the board needs water. They haven't found out what it is yet."))

(defn erin-answer [w]
  (if (in "hide-idea" w.story)
    "Erin said no to hiding her gloves. She wanted to know where they were when her hands got cold."
    "Erin hasn't heard the idea of hiding her gloves."))

(defn return-plan [w]
  (cond
    (in "show-standing" w.story)
      "Mae has seen the fish standing on the card, with its smile toward her."
    (in "show-fins" w.story)
      "Mae has seen the fish between Erin's green gloves, as if it had very large fins."
    (in "stand-fish" w.story)
      "The fish is standing on the card. Lee plans to show Mae its smile."
    (in "slide-fish" w.story)
      "The fish is between the gloves on the blue mat. Lee plans to show Mae its new fins."
    (in "choose-standing" w.story)
      "Lee chose a fish that stands up. The rest of the trick isn't ready yet."
    (in "choose-fins" w.story)
      "Lee chose to give the fish green fins. The rest of the trick isn't ready yet."
    (in "plan" w.story)
      "Lee has two ideas for Mae: a standing fish or a fish with green fins. They haven't chosen yet."
    (in "invite" w.story)
      "Mae agreed to a return trick, but Lee hasn't made a plan yet."
    True "Lee hasn't invited Mae to a return trick yet."))

(defn mae-view [w]
  (cond
    (in "show-standing" w.story)
      "Mae turned around and saw the standing fish."
    (in "show-fins" w.story)
      "Mae turned around and saw the fish between the green gloves."
    (in "invite" w.story)
      "Mae is facing away while Lee prepares the return trick."
    (in "rescue" w.story)
      "Mae saw Lee discover that the fish was paper."
    True
      "Mae can see the board, the paper fish and Erin's gloves. Lee is reaching toward the fish."))

(setv story-type
  (connected-story
    "Lee and the Fish with Green Fins"
    street.id
    "‘It needs water!’ Lee says, reaching for a little fish on a board at the edge of Kite Rise. Mae has set a paper fish beside Erin's small green gloves, meaning to surprise Erin. From where Lee stood, the fish looked real. Erin has brought her gloves out from home herself. The blue mat and a folded card wait beside the board."
    "Find out what Lee saw, then help them make a return trick for Mae."
    {"standing-end" #("standing-fish" "The paper fish stands on the card, and Erin holds her gloves.")
     "fins-end" #("fish-with-fins" "The paper fish rests between Erin's gloves on the blue mat.")}
    #(
      (Beat "rescue" "rescue-fish" lee.id
        "Lee reaches for the fish. ‘I'll get it into water,’ they say. Erin puts out a hand before they touch it. ‘Wait. It's paper!’ Lee bends close, sees the cut edge and stops. The fish stays on the board beside the gloves. Mae's quick smile slowly disappears. ‘Oh, Lee. I meant to surprise Erin, not make you afraid. I'm sorry.’"
        "Lee's attempt to rescue the fish stopped when Erin showed them it was paper."
        :pattern "try to rescue the fish with ?thing")

      (Beat "hide-idea" "suggest-hiding" erin.id
        "You suggest hiding the gloves so Mae won't find them. Erin shakes her head. ‘No. They're mine, and I want them where I can get them if my hands are cold.’ She presses a finger to one green cuff but leaves both gloves on the board. Lee looks from Erin to Mae. ‘Then the surprise can be something we can all see,’ they say."
        "Erin declined to have her gloves hidden."
        :after #("rescue")
        :pattern "suggest hiding the gloves to ?thing")

      (Beat "invite" "invite-return" mae.id
        "Lee asks Mae if she would like a return trick. ‘I might jump,’ Mae says, ‘but yes, please.’ She turns her back to the board and closes her eyes. Lee tells her they will call when the surprise is ready. Erin smiles at the back of Mae's head, where her hair is woven together. The fish and gloves are still on the board; Lee hasn't chosen a trick yet."
        "Mae agreed to wait facing away for Lee's return trick."
        :after #("hide-idea")
        :pattern "invite ?thing to a return trick")

      (Beat "glove-talk" "hear-glove-owner" erin.id
        "Erin touches the soft green wool. ‘I brought these out myself. I can move them for the game, but I don't want them lost.’ The gray trim shows against the pale board. Lee asks whether gloves can be part of a fish. ‘Maybe,’ Erin says, ‘if I get to decide where they go.’ Mae gives a small, interested cough without turning around."
        "Erin offered to move her own gloves for the game."
        :after #("invite")
        :pattern "ask ?thing about her gloves")

      (Beat "plan" "design-return" lee.id
        "Lee picks two possibilities without touching the fish. ‘We could stand it on the folded card, with its smile facing Mae. She'll think it got up by itself!’ They tap the blue mat. ‘Or Erin could spread her gloves here, and we could give the fish enormous green fins.’ Erin likes both ideas. Mae stays facing away, trying not to laugh at the word enormous."
        "Lee designed a standing fish and a fish with glove fins."
        :after #("glove-talk")
        :pattern "design the return trick with ?thing")

      (Beat "choose-standing" "choose-standing" lee.id
        "‘The standing fish,’ Lee says when you choose the card. ‘It can look as if it got up while Mae wasn't watching.’ Erin agrees to lift her gloves first, so the board will be clear. Lee points to the fish's smile. For now the fish and gloves remain beside each other on the board, and the folded card is empty."
        "Lee chose the standing fish; nothing has moved yet."
        :after #("plan") :group "fish-choice"
        :pattern "choose the standing fish with ?thing")

      (Beat "lift-gloves" "lift-owned-gloves" erin.id
        "Erin lifts both gloves from the board and holds them by their gray cuffs. ‘There. I can still find them,’ she says. The paper fish is left on the board, its tail near the edge. Lee checks that Mae is still facing away, then points to the little fold in the card. There is a place for the fish to stand."
        "Erin lifted and holds her gloves."
        :after #("choose-standing")
        :reveal #(#(gloves.id erin.id))
        :pattern "ask ?thing to lift her gloves")

      (Beat "stand-fish" "stand-paper-fish" fish
        "You slide the paper fish from the board into the fold of the card. It tips once; Lee steadies the card, and you set the fish upright with its smile facing Mae. Erin holds her gloves close and watches over Lee's shoulder. From the other side the fish has a round, surprised mouth. Mae hears the paper rustle but stays turned away."
        "The visitor stood the fish on the folded card."
        :after #("lift-gloves")
        :reveal #(#(fish card))
        :pattern "stand ?thing on the card")

      (Beat "show-standing" "show-standing-fish" mae.id
        "‘Ready!’ Lee calls. Mae turns and finds the fish standing up, its paper smile broad and bright. She looks at the empty board, then at the card. ‘Did it walk there?’ she asks. Lee nods with a very straight face until Erin makes a sudden noise through her nose. Mae laughs too. Erin still holds her gloves; no one has had to search for them."
        "Mae saw Lee's standing fish and gave a laugh."
        :after #("stand-fish")
        :pattern "turn ?thing toward the standing fish")

      (Beat "standing-end" "finish-standing" lee.id
        "Lee bends down until their eyes are level with the fish. ‘It walked all the way across the board,’ they tell Mae. ‘In one very long step.’ Mae offers a finger for the fish to shake, and Erin nearly drops her gloves as she laughs. The card holds. The fish stays upright, and Erin keeps the gloves in her hands."
        "The fish remains on the card while Erin holds her gloves."
        :after #("show-standing")
        :pattern "finish the standing fish with ?thing")

      (Beat "choose-fins" "choose-fins" lee.id
        "Lee grins at your choice. ‘A fish with hands for fins. Mae won't expect that.’ Erin says she will arrange her gloves on the blue mat herself. Lee points to the space they want between them, wide enough for the paper fish. Nothing has moved yet: the fish and gloves are still on the board, and the mat is clear."
        "Lee chose glove fins; nothing has moved yet."
        :after #("plan") :group "fish-choice"
        :pattern "choose the glove fins with ?thing")

      (Beat "spread-gloves" "spread-owned-gloves" erin.id
        "Erin carries her gloves from the board to the blue mat and spreads them with the fingers pointing out. She leaves a fish-sized space between their gray cuffs. ‘Those are very funny fins,’ she says. Lee crouches to see them from Mae's side. The paper fish is still on the board, and Erin can see both gloves plainly on the mat."
        "Erin moved her gloves onto the blue mat."
        :after #("choose-fins")
        :reveal #(#(gloves.id mat))
        :pattern "ask ?thing to spread her gloves")

      (Beat "slide-fish" "slide-paper-fish" fish
        "You slide the paper fish off the board and onto the blue mat, between the gray cuffs. Lee turns the mat a little so the wide green fingers show on both sides. The fish with a smile seems to have more fins than it knows what to do with. Erin presses her lips together. Mae hears a small rustle but does not turn yet."
        "The visitor moved the fish between the gloves on the mat."
        :after #("spread-gloves")
        :reveal #(#(fish mat))
        :pattern "slide ?thing between the fins")

      (Beat "show-fins" "show-fish-fins" mae.id
        "‘Ready!’ Lee calls. Mae turns and looks steadily at the fish. ‘That's a lot of fins,’ she says. Lee waves their own hands like the green fingers, and Mae gives an enormous, silent wave back. Erin laughs so hard she has to catch her breath. The fish stays on the blue mat between her gloves, and Mae can see every part of it."
        "Mae saw Lee's fish with glove fins and gave a laugh."
        :after #("slide-fish")
        :pattern "turn ?thing toward the glove fins")

      (Beat "fins-end" "finish-fins" lee.id
        "Lee asks Mae what the fish should do with so many fins. ‘Wave at everyone,’ Mae says, and waves again. Erin points out that the fish has no water at all. ‘It doesn't need any,’ Lee says, with a glance at the paper edge. The fish remains between the gloves on the mat, in full view of Lee, Mae and Erin, who are all having a laugh."
        "The fish remains between Erin's gloves on the mat."
        :after #("show-fins")
        :pattern "finish the finned fish with ?thing")

      (Beat "lee-view" "recall-fish-view" lee.id
        "‘From over there, I saw the green and the little shape,’ Lee says. ‘I thought it had fallen out of a bowl. I didn't see the cut edge until Erin pointed it out.’ They hold two fingers close together to show how small the fish looked. ‘I was going to ask for water. I'm glad I didn't pour any on the paper.’"
        "Lee described what they saw before they knew the fish was paper."
        :after #("rescue")
        :pattern "ask ?thing what they saw")

      (Beat "erin-reason" "hear-hiding-reason" erin.id
        "‘I don't mind a surprise,’ Erin says, ‘but I don't like having to search for my things when I want them.’ She rubs her hands together. ‘These get cold quickly.’ Lee says that a trick can have an answer everyone gets to see. Erin nods. ‘And if you want to use my gloves, ask me. I might have an idea too.’"
        "Erin explained why she did not want her gloves hidden."
        :after #("hide-idea")
        :pattern "ask ?thing why hiding is no good")

      (Beat "mae-story" "hear-mae-trick" mae.id
        "Mae says she had meant Erin to see the fish beside the gloves and wonder whether it had grown green fins. ‘I thought Erin knew I was cutting paper fish. I didn't know Lee was coming from the other way.’ She lets out a long breath. ‘I should have looked up.’ Lee says, ‘Now you get a turn to be surprised.’ Mae says she is looking forward to it."
        "Mae explained whom she had meant to surprise."
        :after #("invite")
        :pattern "ask ?thing about her trick")

      (Beat "paper-detail" "hear-paper-detail" lee.id
        "Lee describes the two faces they drew on the paper fish. ‘One looks as if it just heard a very funny word. The other looks as if it can't believe it heard the word at all.’ They make the round mouth themselves. Erin tries it too, and Lee nearly laughs before remembering that Mae is waiting for a surprise."
        "Lee described the two faces on their paper fish."
        :after #("plan")
        :pattern "ask ?thing about the paper faces")

      (Beat "wool-detail" "hear-wool-detail" erin.id
        "‘The wool is soft,’ Erin says. ‘And look at the gray bits at the cuffs.’ She explains that the gloves are for keeping her hands warm, not for keeping a real fish warm. Lee says a real fish would need a very different coat. ‘A wet one,’ Erin says, and Lee makes a face at the thought of wet wool."
        "Erin described her wool gloves and their gray trim."
        :after #("glove-talk")
        :pattern "ask ?thing about the wool")

      (Beat "surprise-detail" "hear-surprise-detail" lee.id
        "‘I want Mae to laugh when she sees it,’ Lee says. ‘Not to think she has to find something or fetch anything.’ They glance toward Erin. ‘And Erin gets to say what happens to her gloves.’ Erin says that sounds much better than a search. Lee draws a tiny fish in the air with one finger, then gives it a very large smile."
        "Lee described the kind of surprise they wanted for Mae."
        :after #("plan")
        :pattern "ask ?thing about the surprise")
      )
    :rooms [street.id home.id]
    :closed [home.id]
    :cast {erin.id street.id mae.id street.id lee.id street.id}
    :props {gloves.id board board street.id fish board card street.id mat street.id}
    :local {
      board (Entity "feature" "the small board" #("board")
                    "A pale board with room for a paper fish and a pair of small gloves.")
      fish (Entity "feature" "the paper fish" #("fish" "paper fish")
                   "A little paper fish with a different face on each side.")
      card (Entity "feature" "the folded card" #("card" "folded card")
                   "A folded card with a narrow place where a paper fish can stand.")
      mat (Entity "feature" "the blue mat" #("mat" "blue mat")
                  "A small blue mat with room for the fish and the gloves.")}
    :fixtures [gloves.id board fish card mat]
    :open-holders {board "on" card "on" mat "on"}
    :aliases {erin.id #("erin") mae.id #("mae") lee.id #("lee")
              gloves.id #("gloves")}
    :answers {
      "where are erins gloves" gloves-place
      "where is the paper fish" fish-place
      "what did lee mistake" lee-mistake
      "what did erin say about hiding" erin-answer
      "what is the return trick" return-plan
      "what can mae see" mae-view}
    :village v))

(setv common
  #("try to rescue the fish with lee"
    "what did lee mistake"
    "suggest hiding the gloves to erin"
    "invite mae to a return trick"
    "ask erin about her gloves"
    "design the return trick with lee"
    "where are erins gloves"
    "where is the paper fish"
    "what is the return trick"))

(setv walkthroughs
  {"standing-end"
   (+ common
      #("choose the standing fish with lee"
        "what is the return trick"
        "ask erin to lift her gloves"
        "where are erins gloves"
        "where is the paper fish"
        "stand paper fish on the card"
        "where is the paper fish"
        "turn mae toward the standing fish"
        "what can mae see"
        "finish the standing fish with lee"))
   "fins-end"
   (+ common
      #("choose the glove fins with lee"
        "what is the return trick"
        "ask erin to spread her gloves"
        "where are erins gloves"
        "where is the paper fish"
        "slide paper fish between the fins"
        "where is the paper fish"
        "turn mae toward the glove fins"
        "what can mae see"
        "finish the finned fish with lee"))})

(setv optional-common
  #("try to rescue the fish with lee"
    "ask lee what they saw"
    "suggest hiding the gloves to erin"
    "ask erin why hiding is no good"
    "invite mae to a return trick"
    "ask erin about her gloves"
    "ask erin about the wool"
    "design the return trick with lee"
    "ask lee about the paper faces"))

(setv optional-walkthroughs
  {"standing-end"
   (+ optional-common
      #("choose the standing fish with lee"
        "ask erin to lift her gloves"
        "stand paper fish on the card"
        "ask mae about her trick"
        "ask lee about the surprise"
        "turn mae toward the standing fish"
        "finish the standing fish with lee"))
   "fins-end"
   (+ optional-common
      #("choose the glove fins with lee"
        "ask erin to spread her gloves"
        "slide paper fish between the fins"
        "ask mae about her trick"
        "ask lee about the surprise"
        "turn mae toward the glove fins"
        "finish the finned fish with lee"))})
