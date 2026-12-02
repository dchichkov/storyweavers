"The Pocket Clue, a Coppermead story about how much help to leave."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [at-item connected-story])
(import storylisps.village.checks.replay [run-story-check])

(setv village (Village)
      period "autumn-dusk"
      selma (village.fact "selma-kaur")
      ravi (village.fact "ravi-kaur")
      mira (village.fact "mira-kaur")
      nila (village.fact "nila-kaur")
      home (village.one nila.id "home")
      street (village.one home.id "street")
      selma-water (village.fact "selma-kaur-water-bottle")
      stamp (village.fact "ravi-kaur-stamp")
      hat (village.fact "ravi-kaur-rain-hat")
      satchel (village.fact "ravi-kaur-satchel")
      tin (village.fact "ravi-kaur-pocket-tin")
      chalk (village.fact "mira-kaur-chalk-box")
      mira-water (village.fact "mira-kaur-water-bottle")
      gloves (village.fact "mira-kaur-gloves")
      pencil (village.fact "mira-kaur-pencil")
      book (village.fact "nila-kaur-puzzle-book")
      shelf "kaur-door-shelf"
      hook "kaur-coat-hook"
      desk "kaur-sitting-room-desk"
      clue "folded-clue"
      shelf-line "shelf-line"
      bottle-loop "bottle-loop")

(for [[item owner slot] [[selma-water selma "shelf"] [stamp ravi "hook"] [hat ravi "hook"]
                        [satchel ravi "hook"] [tin ravi "shelf"] [chalk mira "shelf"]
                        [mira-water mira "shelf"] [gloves mira "hook"] [pencil mira "desk"] [book nila "desk"]]]
  (assert (= (item.one "owner") owner.id))
  (assert (= (village.initial-placement item.id) #(home.id slot)))
  (assert (and (item.allowed? "take" owner.id) (item.allowed? "lend" owner.id))))
(assert (= (nila.one "sibling") mira.id))
(assert (= (nila.one "parent") ravi.id))
(assert (= (mira.one "grandparent") selma.id))

(defn clue-location [world]
  (cond
    (= (.get world.positions clue) shelf)
      "The clue is on the door shelf. Anyone in the family can unfold it."
    (and (= (.get world.positions clue) tin.id)
         (= (.get world.positions tin.id) satchel.id)
         (= (.get world.positions satchel.id) ravi.id))
      "The clue is in Ravi's pocket tin, inside the satchel he is carrying."
    True (at-item world clue)))

(defn puzzle-answer [world]
  (cond
    (= (.get world.positions book.id) desk)
      "The puzzle book is on Nila's desk and its answer is still private."
    True (at-item world book.id)))

(defn bottle-answer [world]
  (cond
    (and (= (.get world.positions shelf-line) shelf)
         (= (.get world.positions selma-water.id) shelf-line)
         (= (.get world.positions mira-water.id) shelf))
      "A raised line on the shelf marks Selma's bottle. Mira's bottle is beside it."
    (and (= (.get world.positions bottle-loop) mira-water.id)
         (= (.get world.positions mira-water.id) satchel.id)
         (= (.get world.positions selma-water.id) shelf))
      "Mira's bottle has a loop around it and is in the satchel. Selma's bottle stays on the shelf."
    True "Selma's bottle and Mira's bottle are both on the shelf and have no marks yet."))

(setv PocketClue
  (connected-story
    "The Pocket Clue" home.id
    (+ "You are Nila Kaur. At " home.name " the light is going out of the hall a little too quickly. "
       "Your father is due to take Mira across the road in the rain and has called out twice for the same things. "
       "You call back, “On the hook,” and hear three things knock against each other. "
       "Mira opens your puzzle book with one careful finger. “How come you're allowed to give people one clue and no more?” "
       "She slides the book back toward you before you can ask her to close it.")
    "Help Mira make a clue Selma can use at home or Ravi can try on the way out. Keep the puzzle answer to yourself."
    {"leave-for-the-family" #("clue-on-the-shelf"
      "Selma turns out the hall light. You hear one bottle slide across the shelf. “I can put it back myself too,” she says, keeping a finger in place while she drinks.")
     "leave-in-the-pocket" #("clue-in-the-pocket"
      "Ravi folds the satchel flap over the tin. Mira takes his free hand. “I wonder how far I get with one clue,” she says.")}
    #((Beat "looked-at-puzzle" "read-margin" book.id
        (+ "You read the corner Mira has left open. It asks you to find which of two paths comes back to the door. "
           "The next page is blank except for the pencil line where you worked it out earlier. "
           "“One clue makes me want to find out the rest,” you tell Mira. “And I was saving this one for when you asked.” "
           "Mira nods. “We'll use the idea without showing the path.”")
        "Nila and Mira agreed to use the one-clue idea without sharing the puzzle answer."
        :pattern "read the margin in ?thing")
      (Beat "heard-selma" "ask-bottles" selma.id
        (+ "“All I want is to know which one's mine at dusk,” Selma tells you. She holds your hand over the shelf "
           "until you can feel the two tops side by side. “I know the colours. Blue doesn't help much with the light off.” "
           "She puts both bottles down again. “Give me the one clue and let me finish the rest.”")
        "Selma asked for a mark she could find by touch without turning on the light."
        :after #("looked-at-puzzle") :pattern "ask ?thing about the bottles")
      (Beat "learned-mark" "try-line" mira.id
        (+ "Mira lays a piece of chalk across the lid of her box where it won't roll off. "
           "“One stroke,” she tells you. “If you put a cross on everything I have to look at every cross.” "
           "She holds her pencil like a length of string and folds one glove over two fingers. "
           "With the cuff between her and the desk, she can feel the pencil but loses the chalk line. "
           "She takes off the glove and tries a fold of thick card. “This one stays up. We could use it for a line on the shelf or a loop on the other bottle.”")
        "Mira showed the difference between a drawn line and an edge you can feel."
        :after #("heard-selma") :pattern "try the raised line with ?thing")
      (Beat "made-clue" "make-clue" ravi.id
        (+ "Ravi turns his rain hat upside down and slides the pocket tin into it so it won't click across the desk. "
           "He lends you his stamp and holds down a corner while you press it onto Mira's folded card. Mira writes underneath in pencil. "
           "She reads as she writes. “Feel the edge. If there's a line on the shelf, start there. If there's a loop on my bottle, the other one's yours.” "
           "Ravi fits the folded card in the tin and takes it out again. “One for everybody here or one dry practice run in my satchel. We only need one card.” "
           "He hooks up the stamp and the hat, sets the tin back on the shelf, and gives you the clue.")
        "The family made a single removable clue with two ways to use it. Ravi put his tools back."
        :after #("learned-mark") :reveal #(#(clue "pack"))
        :pattern "make one clue with ?thing")
      (Beat "leave-for-the-family" "leave-clue" mira.id
        (+ "Mira folds a strip of stiff card into a coaster with a raised lip. You hold the crease upright while she sets Selma's bottle on it. "
           "She leaves her own bottle at the far end. “Now the line doesn't have to go out in the rain,” she says. "
           "You set the clue where anyone in the family can reach it. Mira tries to see what you do with the puzzle book, "
           "then catches herself and turns around. You lay it shut on the desk. “I'll ask after supper,” she says.")
        "Nila and Mira left a household clue and put Selma's bottle behind the raised line. The puzzle answer remained private."
        :after #("made-clue") :carry #(clue) :group "family-or-pocket"
        :reveal #(#(shelf-line shelf) #(selma-water.id shelf-line) #(mira-water.id shelf)
                  #(clue shelf) #(book.id desk))
        :pattern "leave a shelf clue with ?thing")
      (Beat "packed-trial" "pack-trial" ravi.id
        (+ "You tuck the clue in Ravi's tin. Mira ties a thick loop round her bottle, puts the bottle in the satchel, and closes the flap. "
           "“I'll bring it back,” she calls to Selma. “You'll only have yours to get while we're gone.” "
           "You close your book and set it on the desk. At the door Ravi lifts his hat and picks up the satchel. "
           "“Come and watch me try it from the step,” he says. “Don't tell me which pocket till I've had a go.”")
        "Ravi agreed to try the packed clue. Mira's marked bottle and the tin went into the satchel, and Nila put her puzzle book back."
        :after #("made-clue") :carry #(clue) :group "family-or-pocket"
        :reveal #(#(clue tin.id) #(tin.id satchel.id) #(mira-water.id satchel.id)
                  #(bottle-loop mira-water.id) #(satchel.id ravi.id) #(hat.id ravi.id)
                  #(ravi.id street.id) #(mira.id street.id) #(book.id desk))
        :pattern "pack a pocket clue with ?thing")
      (Beat "leave-in-the-pocket" "test-pocket" ravi.id
        (+ "Ravi pats the outside pocket, then stops and feels for the tin through the soft side of the satchel. "
           "He gets the card out far enough to turn it over. Mira waits with her chin tucked into her collar. "
           "“One raised loop,” Ravi reads. He puts the card back in the tin so it won't get damp. "
           "Mira slips a hand round the bottle to show him he's got it right. Back inside, Selma calls through the door that there was only one bottle to choose from.")
        "Ravi found the clue under cover and confirmed the loop on Mira's bottle without asking her to show him where the clue was."
        :after #("packed-trial") :pattern "try the pocket clue with ?thing"))
    :rooms [home.id street.id]
    :cast {selma.id home.id ravi.id home.id mira.id home.id}
    :props {selma-water.id shelf stamp.id hook hat.id hook satchel.id hook tin.id shelf chalk.id shelf
            mira-water.id shelf gloves.id hook pencil.id desk book.id desk
            hook home.id shelf home.id desk home.id clue None shelf-line None bottle-loop None}
    :local {hook (Entity "feature" "the coat hook" #("hook") "One hook has room for Ravi's things and Mira's gloves.")
            shelf (Entity "feature" "the door shelf" #("shelf") "The low shelf runs as far as Selma can reach without moving her feet.")
            desk (Entity "feature" "Nila's desk" #("desk") "A small desk just inside the sitting room.")
            clue (Entity "item" "Mira's folded clue" #("clue" "card") "One raised edge, a stamped dot, and two lines in pencil.")
            shelf-line (Entity "feature" "the raised line" #("line") "Stiff card forms a coaster with a lip just high enough to feel with a fingertip.")
            bottle-loop (Entity "feature" "the raised loop" #("loop") "A thick loop tied round Mira's bottle.")}
    :details {home.id (+ "At " home.name " a narrow hall joins the sitting room to the door. The low shelf is just inside.")
              street.id (+ "The houses on " street.name " are beginning to put their lights on. A last drop runs off the porch.")
              selma-water.id (+ "Selma's " (selma-water.attribute "hue" period) " bottle has a broad cap.")
              mira-water.id (+ "Mira's " (mira-water.attribute "hue" period) " bottle is small enough for her to hold in one glove.")
              satchel.id (+ "Ravi's " (satchel.attribute "hue" period) " satchel has a flap that folds over the pocket.")}
    :aliases {mira.id #("mira") ravi.id #("ravi") selma.id #("selma")
              book.id #("book" "puzzle book") selma-water.id #("selma bottle") mira-water.id #("mira bottle")}
    :fixtures [selma-water.id stamp.id hat.id satchel.id tin.id chalk.id mira-water.id gloves.id pencil.id]
    :open-holders {hook "on" shelf "on" desk "on" shelf-line "on"}
    :answers {"where is the clue" clue-location "where is the puzzle book" puzzle-answer
              "what marks the bottles" bottle-answer}
    :village village))

(setv questions
  {"leave-for-the-family" [["Where is the clue?" "on the door shelf"]
                           ["Where is the puzzle book?" "still private"]
                           ["What marks the bottles?" "raised line on the shelf marks Selma's bottle"]]
   "leave-in-the-pocket" [["Where is the clue?" "inside the satchel he is carrying"]
                          ["Where is the puzzle book?" "still private"]
                          ["What marks the bottles?" "loop around it and is in the satchel"]]})

(when (= __name__ "__main__") (run-story-check PocketClue questions))
