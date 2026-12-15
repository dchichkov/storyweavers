"A card, a ruler, and two endings on Gorse Way."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      ruler (v.fact "lou-hart-pocket-ruler")
      lou (v.fact "lou-hart")
      kit (v.fact "kit-hart")
      usha (v.fact "usha-patel")
      home (v.fact "gorsewell-21-gorse-way")
      street (v.fact "gorse-way")
      board "bun-ending-board"
      card "bun-ending-card")

(assert (and (= (ruler.one "owner") lou.id)
             (= (ruler.attribute "base") "wood")
             (ruler.allowed? "lend" lou.id)
             (ruler.allowed? "shift" lou.id)))
(assert (and (= (get lou.fields "pronouns") "they")
             (= (get kit.fields "pronouns") "he")
             (= (get usha.fields "pronouns") "she")))
(assert (in lou.id (kit.targets "parent")))
(assert (and (= (get home.fields "access") "family")
             (= (home.one "street") street.id)))
(assert (and (= (street.attribute "access") "open")
             (in usha.id (lou.targets "neighbor"))))

(setv entry-room street.id
      anchor-facts #("lou-hart-pocket-ruler" "lou-hart" "kit-hart"
                     "usha-patel" "gorsewell-21-gorse-way" "gorse-way"))

(defn ruler-place [w]
  (at-item w ruler.id))

(defn card-place [w]
  (at-item w card))

(defn card-mistake [w]
  (cond
    (in "show-card" w.story)
      "Kit thought the blank back was a vote for Lou. He found no mark there, so the card did not choose an ending."
    (in "hear-kit" w.story)
      "Kit thinks the blank back of the card is a vote for Lou. He has not checked it yet."
    True
      "Kit has called the blank back a vote for Lou, but nobody has checked it yet."))

(defn ending-choice [w]
  (cond
    (in "kit-end" w.story)
      "Kit told the ending about a bird that sailed on the bun."
    (in "lou-end" w.story)
      "Lou told the ending about the bun being shared."
    (in "choose-kit" w.story)
      "You chose Kit's bird ending. The choice itself did not move the ruler."
    (in "choose-lou" w.story)
      "You chose Lou's shared-bun ending. The choice itself did not move the ruler."
    True
      "Neither ending has been chosen."))

(defn ruler-loan [w]
  (cond
    (in "kit-end" w.story)
      (+ "Lou lent the ruler for the telling. " (ruler-place w))
    (in "lou-end" w.story)
      (+ "Lou lent the ruler for the telling. " (ruler-place w))
    (in "lend-ruler" w.story)
      (+ "Lou lent the ruler to you for the choice. " (ruler-place w))
    (in "fetch-ruler" w.story)
      (+ "Lou brought their ruler outside but has not lent it yet. " (ruler-place w))
    True
      "Lou has not brought their ruler outside."))

(defn voice-state [w]
  (cond
    (in "kit-end" w.story) "Kit has told his bird ending."
    (in "lou-end" w.story) "Lou has told their shared-bun ending."
    (in "pass-kit" w.story) "Kit has the ruler for his turn; he has not told the ending yet."
    (in "pass-lou" w.story) "Lou has the ruler for their turn; they have not told the ending yet."
    (in "choose-kit" w.story) "Kit is waiting for the ruler before he tells his ending."
    (in "choose-lou" w.story) "Lou is waiting for the ruler before they tell their ending."
    True "No one has been given the telling turn yet."))

(setv story-type
 (connected-story
  "The Bun at the End of Gorse Way"
  street.id
  "A card glides across Gorse Way and lands blank side up. ‘That means Lou wins,’ Kit says, though the story hasn't ended. Lou reaches for the card, then stops. Usha, their neighbour, has been listening to the story of a bun with a mind of its own. Kit and Lou each have an ending. The visitor is their audience, and both are waiting to see what the card means."
  "Hear both endings and use Lou's ruler to give Kit or Lou the last turn."
  {"kit-end" #("bird-on-the-bun" "Kit has the ruler for the end of his story. The story card stays on the board.")
   "lou-end" #("bun-for-everyone" "Lou's ruler rests beside the story card on the board.")}

  #((Beat "hear-kit" "hear-kit" kit.id
     "Kit points at the card on the paving. ‘Blank means Lou gets the end,’ he says, in a small, certain voice. Lou blinks. ‘Does it? I thought we were waiting for our audience.’ Usha bends to see the card without picking it up. A breeze lifts one corner and lets it fall again. Kit puts his boot near it, ready to stop another flight."
     "Kit said the blank side gave Lou the last turn."
     :pattern "listen to ?thing about the card")

    (Beat "catch-card" "catch-card" kit.id
     "You catch the card before the breeze can send it away and set it on the little board, picture side up. A round bun, drawn in pencil, looks back at you. Kit moves his boot and gives a short laugh. ‘It nearly had an ending without us.’ Lou holds the board steady while you let go. The card stays there, beside a pale knot in the wood."
     "The visitor caught the card and set it on the board."
     :after #("hear-kit") :reveal #(#(card board))
     :pattern "catch the card with ?thing")

    (Beat "show-card" "show-card" kit.id
     "Kit lifts one edge of the card and looks at the back. ‘Oh. There's nothing there.’ He lets it settle picture side up again. He had taken the blank side for a vote, but there is no mark to say who should speak. Usha smiles and does not laugh at him. ‘A blank is just a blank,’ she says. Kit nods and looks at you instead."
     "Kit checked the blank back and found no vote."
     :after #("catch-card")
     :pattern "check the blank side with ?thing")

    (Beat "fetch-ruler" "fetch-ruler" lou.id
     "Lou says, ‘I have something we can use for a turn.’ They go to their home and return with their small wooden pocket ruler, taking it from the hook where they keep it. Outside again, they hold it in their left hand. Its brown face is plain and its edge is round. Kit reaches toward it, then waits for Lou to say what they have in mind."
     "Lou brought their ruler from its hook and holds it."
     :after #("show-card") :reveal #(#(ruler.id lou.id))
     :pattern "ask ?thing for the ruler")

    (Beat "hear-bird" "hear-bird" kit.id
     "Kit traces a small arc in the air. ‘My bun reaches a puddle, and a bird gets on. The bun is a boat!’ His quiet voice grows louder at the last word. Lou asks whether the bird gets wet. ‘A little,’ Kit says, ‘but it gets across.’ He doesn't tell the whole ending yet; he wants the last bit to be a surprise."
     "Kit offered an ending in which a bird sails on the bun."
     :after #("fetch-ruler")
     :pattern "hear the bird idea from ?thing")

    (Beat "hear-sharing" "hear-sharing" lou.id
     "Lou turns the ruler in their hand. ‘My bun comes back to the baker. She breaks it, and everyone gets a piece.’ Usha looks surprised. ‘Even the bird?’ Lou grins. ‘A crumb for the bird, too.’ Kit says that a bun can do more than come back. Lou agrees, but they like the thought of hungry people they care about getting something to eat."
     "Lou offered an ending in which the bun is shared."
     :after #("hear-bird")
     :pattern "hear the sharing idea from ?thing")

    (Beat "audience" "audience" usha.id
     "Usha holds out her empty hands. ‘I'm a baker, so I might choose the crumbs. But I've been listening beside you. You be the audience this time.’ She asks Lou and Kit to let the visitor choose after hearing both ideas. Kit looks at the card, then at you. Lou nods. Neither Kit nor Lou has the last turn just because of the blank back."
     "Usha invited the visitor to choose between the two endings."
     :after #("hear-sharing")
     :pattern "invite ?thing to name the audience")

    (Beat "lend-ruler" "lend-ruler" lou.id
     "Lou offers you their ruler, and you take it. The wood feels smooth and light in your hand. ‘Use it for the speaking turn,’ they say. ‘Choose first, then pass it to the person you want to hear. It's still mine, but I'm lending it for our story.’ Kit holds his hands behind his back and waits. The bun card remains on the board."
     "Lou lent the ruler to the visitor for the speaking turn."
     :after #("audience") :reveal #(#(ruler.id "pack"))
     :pattern "borrow the speaking ruler from ?thing")

    (Beat "choose-kit" "choose-kit" kit.id
     "You point to Kit. ‘I'd like the bird ending.’ He opens his mouth, then catches himself. ‘First the ruler,’ he says with a smile. Lou makes a little bow toward him. You are still holding the ruler; pointing has not passed it to anyone. Kit stands by the board, ready to take the speaking turn when you give it to him."
     "The visitor chose Kit's ending without moving the ruler."
     :after #("lend-ruler") :group "ending-choice"
     :pattern "choose the bird ending with ?thing")

    (Beat "pass-kit" "pass-kit" kit.id
     "You place Lou's ruler in Kit's hand. He closes his fingers around the smooth wood, and Lou watches the handoff with a smile. ‘It's a boat too, if I hold it like this,’ Kit says, balancing it across his palm. Usha asks him not to tell the ending until everyone is ready. He draws the ruler close and takes a breath."
     "The visitor gave Lou's ruler to Kit for his turn."
     :after #("choose-kit") :carry #(ruler.id)
     :reveal #(#(ruler.id kit.id))
     :pattern "give the speaking ruler to ?thing")

    (Beat "bird-ready" "bird-ready" kit.id
     "Kit tries the sound of the puddle under his breath: ‘Plip. Plop.’ Usha answers with a soft splash of her own, and he laughs. Lou asks where the bird is when the bun reaches the water. ‘On the edge, looking for a way across,’ Kit says. He keeps the ruler in his hand. The ending itself is still his to tell."
     "Kit prepared the puddle sound for his ending."
     :after #("pass-kit")
     :pattern "make the puddle sound with ?thing")

    (Beat "kit-end" "kit-end" kit.id
     "Kit lifts the ruler like a tiny boat. ‘The bird hops on the bun. The bun floats all the way across, and the bird steps off with wet feet. Then the bun is too soft to sail again, so the bird gets a crumb.’ Usha claps, pleased. Lou asks for another plip, and Kit gives them two. He keeps the ruler in his hand for now."
     "Kit told the bird ending while holding Lou's ruler."
     :after #("bird-ready")
     :pattern "hear the bird ending from ?thing")

    (Beat "choose-lou" "choose-lou" lou.id
     "You point to Lou. ‘I'd like the ending with the shared bun.’ Lou gives Kit a quick smile. ‘Only if you still get to make the bird noise.’ Kit nods, though he looks a little disappointed. You still have the ruler in your hand; the choice has not moved it. Lou waits for you to pass it before beginning their last turn."
     "The visitor chose Lou's ending without moving the ruler."
     :after #("lend-ruler") :group "ending-choice"
     :pattern "choose the sharing ending with ?thing")

    (Beat "pass-lou" "pass-lou" lou.id
     "You put the ruler back into Lou's hand. ‘Thank you,’ they say, curling their fingers around it. Kit makes a small chirp, and Usha answers with another. Lou looks from the card to their two listeners. ‘The bird can have a place in this ending too,’ they say. The ruler has come back to its owner for the speaking turn."
     "The visitor returned Lou's ruler to Lou for their turn."
     :after #("choose-lou") :carry #(ruler.id)
     :reveal #(#(ruler.id lou.id))
     :pattern "return the speaking ruler to ?thing")

    (Beat "lay-ruler" "lay-ruler" lou.id
     "Lou lays their ruler on the board beside the card. Its plain brown face catches the soft light. ‘I need both hands for this part,’ they say, holding their palms as if around a warm bun. Kit leans closer but doesn't touch the ruler. Usha folds her arms and waits. The ruler and the pencilled bun are both in sight."
     "Lou set their ruler on the board beside the card."
     :after #("pass-lou") :reveal #(#(ruler.id board))
     :pattern "make room for the bun with ?thing")

    (Beat "lou-end" "lou-end" lou.id
     "Lou cups their hands. ‘The bun rolls right back to the baker. She breaks it into pieces and shares them with people she cares about. The bird gets the smallest crumb, and asks for another.’ Kit chirps so sharply that Usha laughs. Lou pretends to hand the bird a second crumb. Their ruler stays on the board, next to the card with its round pencilled bun."
     "Lou told the sharing ending; their ruler remains on the board."
     :after #("lay-ruler")
     :pattern "hear the sharing ending from ?thing")

    (Beat "kit-first" "kit-first" kit.id
     "Kit tells you how the story began. ‘The bun was on a table, and it wanted to see the street. It rolled past a chair and out of the door.’ He rolls his hand down his sleeve to show you. ‘Lou said a bun can't want things, so I said this one can.’ His eyes are bright at the memory of that first argument."
     "Kit described the beginning of the bun story."
     :after #("hear-kit")
     :pattern "ask ?thing how the bun began")

    (Beat "lou-wood" "lou-wood" lou.id
     "Lou tells you that their ruler is small enough to fit in a hand. ‘I use it to measure things. Today it can give the person telling the story a turn without making a mark on the card.’ They describe its smooth, round edge and plain faces. ‘It doesn't have a picture on it. You have to listen to the person holding it, not read the wood.’"
     "Lou described their wooden ruler and its use for the story."
     :after #("fetch-ruler")
     :pattern "ask ?thing about the smooth wood")

    (Beat "usha-heard" "usha-heard" usha.id
     "Usha remembers hearing Kit call the blank side a vote. ‘I nearly thought he was right,’ she admits. ‘He sounded so sure.’ She looks at Kit. ‘You were the one who checked.’ He gives her a quick smile. Usha says she likes a story with room for a mistake, particularly when the person who made it gets to speak again."
     "Usha remembered Kit's mistaken call and his check."
     :after #("show-card")
     :pattern "ask ?thing what she heard")

    (Beat "kit-bird" "kit-bird" kit.id
     "‘I chose a bird because it can see over the puddle,’ Kit says. ‘It could fly, but I want it to try the bun first.’ He gives a soft chirp and makes his fingers hop along the edge of his sleeve. Usha says she has heard birds outside while bread cools. Kit asks whether they sound like him. ‘Almost,’ she says."
     "Kit explained why he imagined a bird."
     :after #("hear-bird")
     :pattern "ask ?thing about the bird")

    (Beat "usha-bun" "usha-bun" usha.id
     "Usha says a warm bun smells best when it has just been broken open. She holds her hands apart and takes an imaginary breath. ‘Of course, a bun in a story can do things a real one can't. I'd like to see one roll itself across this street.’ Lou laughs. Kit says his might, if it found a good slope."
     "Usha imagined the smell and movement of the bun."
     :after #("hear-sharing")
     :pattern "ask ?thing about a warm bun"))

  :rooms [street.id home.id]
  :closed [home.id]
  :cast {lou.id street.id kit.id street.id usha.id street.id}
  :props {ruler.id home.id board street.id card street.id}
  :local {board (Entity "feature" "the story board" #("board")
                  "A small wooden board with a pale knot.")
          card (Entity "feature" "the story card" #("card")
                 "A small card with a pencilled bun on one side and a blank back.")}
  :fixtures [board card]
  :open-holders {board "on"}
  :aliases {lou.id #("lou") kit.id #("kit") usha.id #("usha")
            ruler.id #("ruler" "pocket ruler")}
  :answers {"where is the ruler" ruler-place
            "where is the card" card-place
            "what happened to the card" card-mistake
            "which ending was chosen" ending-choice
            "what did lou lend" ruler-loan
            "who has the speaking turn" voice-state}
  :village v))

(setv common
 #("listen to kit about the card"
   "where is the card"
   "catch the card with kit"
   "where is the card"
   "check the blank side with kit"
   "where is the ruler"
   "ask lou for the ruler"
   "where is the ruler"
   "hear the bird idea from kit"
   "hear the sharing idea from lou"
   "invite usha to name the audience"
   "borrow the speaking ruler from lou"
   "where is the ruler"))

(setv walkthroughs
 {"kit-end"
  (+ common
     #("which ending was chosen"
       "choose the bird ending with kit"
       "which ending was chosen"
       "where is the ruler"
       "give the speaking ruler to kit"
       "where is the ruler"
       "make the puddle sound with kit"
       "hear the bird ending from kit"))
  "lou-end"
  (+ common
     #("which ending was chosen"
       "choose the sharing ending with lou"
       "which ending was chosen"
       "where is the ruler"
       "return the speaking ruler to lou"
       "where is the ruler"
       "make room for the bun with lou"
       "where is the ruler"
       "hear the sharing ending from lou"))})

(setv optional-walkthroughs
 {"kit-end"
  (+ common
     #("ask kit how the bun began"
       "ask lou about the smooth wood"
       "ask usha what she heard"
       "ask kit about the bird"
       "ask usha about a warm bun"
       "choose the bird ending with kit"
       "give the speaking ruler to kit"
       "where is the ruler"
       "make the puddle sound with kit"
       "hear the bird ending from kit"))
  "lou-end"
  (+ common
     #("ask kit how the bun began"
       "ask lou about the smooth wood"
       "ask usha what she heard"
       "ask kit about the bird"
       "ask usha about a warm bun"
       "choose the sharing ending with lou"
       "return the speaking ruler to lou"
       "where is the ruler"
       "make room for the bun with lou"
       "where is the ruler"
       "hear the sharing ending from lou"))})
