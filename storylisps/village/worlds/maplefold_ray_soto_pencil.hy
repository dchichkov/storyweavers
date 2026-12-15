"A seed card finds two ways to stay."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      pencil (v.fact "ray-soto-pencil")
      ray (v.fact "ray-soto")
      moss (v.fact "moss-dan")
      tom (v.fact "tom-soto")
      home (v.fact "maplefold-21-maple-drive")
      road (v.fact "maple-drive")
      card "seed-turn-card"
      board "seed-turn-board"
      peg "seed-turn-peg"
      patch "seed-turn-patch")

(assert (and (= (pencil.one "owner") ray.id)
             (pencil.allowed? "lend" ray.id)
             (pencil.allowed? "shift" ray.id)))
(assert (and (= (pencil.attribute "base") "wood")
             (= (pencil.attribute "loan") "ask")))
(assert (and (= (get home.fields "access") "family")
             (= (home.one "street") road.id)))
(assert (and (in moss.id (tom.targets "neighbor"))
             (in tom.id (moss.targets "neighbor"))))
(assert (and (= (get moss.fields "pronouns") "they")
             (= (get ray.fields "pronouns") "he")
             (= (road.attribute "access") "open")))

(setv entry-room road.id
      anchor-facts #("ray-soto-pencil" "ray-soto" "moss-dan"
                     "tom-soto" "maplefold-21-maple-drive" "maple-drive"))

(defn card-place [w]
  (at-item w card))

(defn pencil-place [w]
  (at-item w pencil.id))

(defn first-reach [w]
  (if (in "miss-card" w.story)
    "You and Moss tried to reach the card without stepping onto the patch. Your fingers missed; the card stayed on the stones."
    "The card is on the stones. You haven't tried to reach it with Moss yet."))

(defn pencil-trial [w]
  (cond
    (in "trial-roll" w.story)
    "Ray's pencil gave the card a round fold. The fold was loose on the peg, which means the card can turn."
    (in "lend-pencil" w.story)
    "Ray has lent the pencil for the card, but you haven't tried the round fold yet."
    (in "fetch-pencil" w.story)
    "Ray has brought his pencil out, but he hasn't lent it yet."
    True "Nobody has tried the pencil on the card yet."))

(defn card-plan [w]
  (cond
    (in "stand-peg" w.story)
    "The card is on the peg, and the peg stands in a gap in the paving."
    (in "wrap-card" w.story)
    "The card is on the peg, which is still on the board."
    (in "weigh-card" w.story)
    "The card is flat on the board, with Ray's pencil resting on it."
    (in "choose-sleeve" w.story)
    "You chose a turning sleeve. The card is still on the board."
    (in "choose-flat" w.story)
    "You chose the flat card. The pencil isn't on the card yet."
    (in "trial-roll" w.story)
    "The card has a round fold, but Moss hasn't chosen how to keep it in place."
    True "Moss hasn't chosen a way to keep the card in place."))

(defn seed-reading [w]
  (cond
    (in "turn-sleeve" w.story)
    "Moss turned the sleeve to bring each seed name into view. It stays loose enough to turn again."
    (in "wrap-card" w.story)
    "The names are on the outside of the sleeve. Moss can turn it to bring either name into view."
    (in "read-flat" w.story)
    "Moss read both names on the flat card, one at each end of the pencil."
    (in "weigh-card" w.story)
    "Both names are on the flat card. The pencil rests between them."
    True "The card has peas at one end and bean seeds at the other; Moss wants to keep both names for the two rows."))

(defn loan-state [w]
  (cond
    (in "wrap-card" w.story)
    "Ray lent the pencil for the fold. He has it back in his hand."
    (in "lend-pencil" w.story)
    "Ray lent the pencil for this job. He wants to take it back to his desk afterward."
    (in "fetch-pencil" w.story)
    "Ray brought his pencil outside. He hasn't lent it yet."
    True "Ray hasn't brought his pencil out or lent it."))

(setv story-type
  (connected-story
    "Ray's Pencil and the Turning Seed Card"
    road.id
    "A card slides across the paving on Maple Drive and stops at a gap between two stones. Moss makes a grab for it and misses. ‘Peas on one row, bean seeds on the other,’ they say. ‘I had the names ready, and now the wind wants them.’ Ray stands by a small board with a short peg on it. He has an idea, but first the card needs to come back."
    "Help Moss keep the seed names where they can read them."
    {"flat-end" #("weighted-card" "The seed card stays flat beneath Ray's pencil while Moss uses the names.")
     "sleeve-end" #("turning-card" "The seed card turns on its peg, and Ray has his pencil back.")}

    #((Beat "miss-card" "reach-card" moss.id
       "You and Moss lean toward the card from the edge of the patch. Your fingers fall short. Moss tries with one boot still beside the board, but their fingers miss too. The card gives a small flap and stays by the gap. ‘That's no good,’ they say. ‘I'll stop stretching. Could you step round and reach it from the other side?’"
       "The first reach missed; the card stayed on the stones."
       :pattern "reach for the card with ?thing")

      (Beat "rescue-card" "rescue-card" moss.id
       "You step round the patch, lift the card from the dry stones and set it on Moss's board. It has peas written at one end and bean seeds at the other. Moss holds the board steady while you smooth the card. The breeze lifts a corner at once. ‘There,’ they say, ‘that's better than chasing it into the road.’"
       "The visitor moved the seed card from the patch to the board."
       :after #("miss-card") :reveal #(#(card board))
       :pattern "rescue the card with ?thing")

      (Beat "first-fold" "fold-attempt" moss.id
       "Moss picks up the card and tries to curl it around the short peg. The fold comes out tight and uneven. When they ease the card over the peg, the edge catches and the names disappear around the back. They open it again on the board. ‘I thought a tight fit would be best,’ they say. ‘I can't even turn it to read it.’"
       "Moss found that a tight fold catches on the peg."
       :after #("rescue-card")
       :pattern "try a tight fold with ?thing")

      (Beat "fetch-pencil" "fetch-pencil" ray.id
       "Ray looks from the peg to the card. ‘My pencil is a little wider,’ he says in a low voice. ‘We could fold the card around that, then try the peg again.’ He goes into his home and comes back with his tan wooden pencil. He holds it out for Moss to see, but keeps it in his own hand while he waits for an answer."
       "Ray brought his pencil from home and holds it."
       :after #("first-fold") :reveal #(#(pencil.id ray.id))
       :pattern "hear the pencil idea from ?thing")

      (Beat "lend-pencil" "lend-pencil" ray.id
       "You ask Ray whether you may use his pencil for the card. ‘Yes, here on the board,’ he says. ‘I'd like it back when Moss has finished.’ He places the pencil beside the card, its gray trim bright against the wood. Moss makes room for your hands. The pencil is Ray's own; he has lent it for this job, not given it away."
       "Ray lent his pencil for the card and placed it on the board."
       :after #("fetch-pencil") :reveal #(#(pencil.id board))
       :pattern "borrow the pencil from ?thing")

      (Beat "trial-roll" "roll-trial" ray.id
       "With Ray beside you, you roll the card around his pencil and open it just enough to slide the pencil out. A soft round fold stays in the paper. You try the fold against the peg without leaving it there. It is loose. Ray watches the card turn under your thumb. ‘That isn't what I thought would happen,’ he says with a smile."
       "The pencil made a round fold that is loose on the peg."
       :after #("lend-pencil")
       :pattern "roll a trial fold with ?thing")

      (Beat "compare-plans" "compare-plans" moss.id
       "Moss tries the loose fold with one finger. It turns easily, bringing one seed name and then the other into view. ‘A worse fit for holding tight,’ they say, ‘but a better one for turning.’ They also flatten the card against the board: the pencil could hold it there, with both names showing. They ask which way you think would help them today."
       "Moss compared a turning sleeve with a card weighted flat."
       :after #("trial-roll")
       :pattern "compare the two plans with ?thing")

      (Beat "choose-flat" "choose-flat" moss.id
       "You suggest leaving the card flat under the pencil. Moss sets a finger between the two names. ‘I can see both at once that way,’ they say. Ray agrees that his pencil can stay there while Moss uses the card. No one has put the pencil on it yet; it lies beside the card on the board, ready for you to place."
       "The flat plan was chosen; the pencil remains beside the card."
       :after #("compare-plans") :group "card-plan"
       :pattern "choose the flat card with ?thing")

      (Beat "weigh-card" "weigh-card" ray.id
       "You smooth the card and lay Ray's pencil across its middle. Peas shows on one side of the pencil and bean seeds on the other. The breeze lifts the two ends a little, but the middle stays against the board. Ray puts his hands in his pockets and watches. ‘It's doing a different job from writing,’ he says. ‘I like that.’"
       "The visitor placed Ray's pencil on the flat seed card."
       :after #("choose-flat") :reveal #(#(pencil.id card))
       :pattern "weigh the card with ?thing")

      (Beat "read-flat" "read-flat" moss.id
       "Moss bends over the board and reads each end aloud. ‘Peas here. Bean seeds here.’ They point from the words toward the two rows they have in mind, then try reading again from the other side of the board. The pencil stays across the middle. ‘Both names together is handy,’ they say. ‘I don't have to turn anything to check.’"
       "Moss read both names on the weighted card."
       :after #("weigh-card")
       :pattern "read the flat names with ?thing")

      (Beat "set-flat-rows" "set-flat-rows" moss.id
       "You help Moss turn the board so its pea end points toward the first row and its bean end toward the second. The card and pencil turn with it and stay in place on the board. Moss steps back, then points again. ‘That's the way I want them,’ they say. Ray taps the board, not the pencil, and checks that nothing slides."
       "Moss set the board to point toward the two rows."
       :after #("read-flat")
       :pattern "line up the board with ?thing")

      (Beat "flat-end" "finish-flat" ray.id
       "Ray watches Moss read the card once more. ‘Keep the pencil there while you need it,’ he says. ‘I'll come back for it before I go in.’ Moss smiles. ‘Then I can get these rows started without the names blowing away.’ The pencil remains across the card, and the board stays outside where Moss can use it."
       "The weighted card remains on the board for Moss."
       :after #("set-flat-rows")
       :pattern "leave the weighted card with ?thing")

      (Beat "choose-sleeve" "choose-sleeve" moss.id
       "You suggest using the loose fold as a turning sleeve on the peg. Moss looks pleased. ‘I can bring the name I need to the front,’ they say. Ray agrees, and holds one hand ready for his pencil. For now the card and pencil are still on the board. Choosing the sleeve has not wrapped the card around the peg."
       "The turning sleeve was chosen; the card remains on the board."
       :after #("compare-plans") :group "card-plan"
       :pattern "choose the turning sleeve with ?thing")

      (Beat "wrap-card" "wrap-card" ray.id
       "You curl the card along its round fold and ease it over the short peg. Both seed names are on the outside, spaced apart. The sleeve is loose enough to move without tearing. Ray picks up his pencil from the board and holds it again. ‘The fold took the shape from my pencil,’ he says, ‘but it doesn't need the pencil inside now.’"
       "The visitor put the card on the peg; Ray took back his pencil."
       :after #("choose-sleeve")
       :reveal #(#(card peg) #(pencil.id ray.id))
       :pattern "wrap the card with ?thing")

      (Beat "turn-sleeve" "turn-sleeve" moss.id
       "Moss steadies the peg while you turn the card around it. Peas comes to the front. Another gentle turn brings bean seeds into view. The card slides a little as well, and Moss catches it before it reaches the end. ‘Loose enough to turn, loose enough to slip,’ they say. They point to a gap where the peg can stand upright."
       "The sleeve turned to show each seed name."
       :after #("wrap-card")
       :pattern "turn the sleeve with ?thing")

      (Beat "stand-peg" "stand-peg" moss.id
       "You lift the peg with the card still around it and set its lower end into the narrow gap between the paving stones. Moss presses it gently until it stands. The card rests above the stones and turns when they touch an edge. The board is clear. Ray holds his pencil and looks from the peg to the little round fold."
       "The visitor stood the peg in the paving gap with the card on it."
       :after #("turn-sleeve") :reveal #(#(peg patch))
       :pattern "stand the peg with ?thing")

      (Beat "sleeve-end" "finish-sleeve" moss.id
       "Moss turns peas to the front and points toward the first row. ‘I'll turn it when I start the bean seeds,’ they say. The sleeve stays on its upright peg, and the gap holds the peg in place. Ray rolls his pencil between his fingers. ‘Mine can go back to my desk,’ he says. He gives you a quick, pleased smile."
       "The turning card remains on the upright peg."
       :after #("stand-peg")
       :pattern "leave the turning card with ?thing")

      (Beat "ask-rows" "ask-rows" moss.id
       "‘I want one row of each,’ Moss says, holding up two fingers. ‘The names help me keep the ends straight while I work. I can read them; I just don't want the card to go flying away again.’ They look toward the two places they have chosen. ‘Peas first, I think. I like seeing something come up before I start wondering.’"
       "Moss explained what the two seed names are for."
       :after #("rescue-card")
       :pattern "ask ?thing about the rows")

      (Beat "ask-mistake" "ask-mistake" moss.id
       "Moss presses a finger and thumb close together. ‘I made that first fold too tight. I thought tight meant it would stay where I wanted it.’ They laugh softly. ‘It stayed all right, but I couldn't turn it to read the other name. I should have tried it before deciding it was done. I'm glad you were watching.’"
       "Moss described the trouble with their first tight fold."
       :after #("first-fold")
       :pattern "ask ?thing about the tight fold")

      (Beat "ask-pencil" "ask-pencil" ray.id
       "‘It's wood,’ Ray says. ‘I usually write with it. It's round enough to roll, though it isn't quite a circle if you look at the end.’ He makes a small oval in the air with one finger. ‘I thought the card might keep that shape for a bit. Moss's peg is thinner, so I hoped the card would fit over it.’"
       "Ray explained why he thought of his wooden pencil."
       :after #("fetch-pencil")
       :pattern "ask ?thing about the pencil shape")

      (Beat "ask-desk" "ask-desk" ray.id
       "Ray points toward his home. ‘My pencil has a place on my desk,’ he says. ‘I can carry it in myself when it's time.’ He looks at Moss and adds, ‘You can finish using it first. I don't mind waiting for a good idea.’ Moss gives him a quick smile. ‘I don't mind a little waiting either, now the card isn't running away.’"
       "Ray explained where he keeps his pencil."
       :after #("lend-pencil")
       :pattern "ask ?thing about the desk"))

    :rooms [road.id home.id]
    :closed [home.id]
    :cast {ray.id road.id moss.id road.id}
    :props {pencil.id home.id
            card patch
            board road.id
            peg board
            patch road.id}
    :local {card (Entity "feature" "the seed card" #("card" "seed card")
                    "A card with peas at one end and bean seeds at the other.")
            board (Entity "feature" "the flat board" #("board" "flat board")
                     "A small board Moss can use outside.")
            peg (Entity "feature" "the short peg" #("peg" "short peg")
                   "A short, thin wooden peg.")
            patch (Entity "feature" "the stone patch" #("patch" "stone patch")
                     "Dry paving stones with a narrow gap between them.")}
    :fixtures [pencil.id card board peg patch]
    :open-holders {patch "on" board "on" peg "on" card "on"}
    :aliases {ray.id #("ray") moss.id #("moss") pencil.id #("pencil" "rays pencil")}
    :answers {"where is the seed card" card-place
              "where is rays pencil" pencil-place
              "what happened to the first reach" first-reach
              "what did the pencil do" pencil-trial
              "what is the card plan" card-plan
              "how can moss read the names" seed-reading
              "what did ray agree" loan-state}
    :village v))

(setv common
  #("reach for the card with moss"
    "what happened to the first reach"
    "where is the seed card"
    "rescue the card with moss"
    "where is the seed card"
    "try a tight fold with moss"
    "where is rays pencil"
    "hear the pencil idea from ray"
    "where is rays pencil"
    "what did ray agree"
    "borrow the pencil from ray"
    "where is rays pencil"
    "what did ray agree"
    "roll a trial fold with ray"
    "what did the pencil do"
    "compare the two plans with moss"
    "what is the card plan"))

(setv flat-route
  #("choose the flat card with moss"
    "what is the card plan"
    "where is rays pencil"
    "where is the seed card"
    "weigh the card with ray"
    "where is rays pencil"
    "where is the seed card"
    "what is the card plan"
    "read the flat names with moss"
    "how can moss read the names"
    "line up the board with moss"
    "leave the weighted card with ray"))

(setv sleeve-route
  #("choose the turning sleeve with moss"
    "what is the card plan"
    "where is rays pencil"
    "where is the seed card"
    "wrap the card with ray"
    "where is rays pencil"
    "where is the seed card"
    "what did ray agree"
    "what is the card plan"
    "turn the sleeve with moss"
    "how can moss read the names"
    "stand the peg with moss"
    "where is the seed card"
    "what is the card plan"
    "leave the turning card with moss"))

(setv walkthroughs
  {"flat-end" (+ common flat-route)
   "sleeve-end" (+ common sleeve-route)})

(setv optional-walkthroughs
  {"flat-end"
   (+ common
      #("ask moss about the rows"
        "ask moss about the tight fold"
        "ask ray about the pencil shape"
        "ask ray about the desk")
      flat-route)
   "sleeve-end"
   (+ common
      #("ask moss about the rows"
        "ask moss about the tight fold"
        "ask ray about the pencil shape")
      #("choose the turning sleeve with moss"
        "wrap the card with ray"
        "ask ray about the desk"
        "turn the sleeve with moss"
        "stand the peg with moss"
        "leave the turning card with moss"))})
