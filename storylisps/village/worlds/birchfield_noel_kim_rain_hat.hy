"Peep chooses a place for Noel's rain hat."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      hat (v.fact "noel-kim-rain-hat")
      noel (v.fact "noel-kim")
      ari (v.fact "ari-kim")
      home (v.fact "birchfield-27-orchard-bank")
      street (v.fact "orchard-bank")
      patch "rain-hat-patch"
      board "rain-hat-board"
      cloth "rain-hat-cloth"
      peep "rain-hat-peep")

(assert (and (= (hat.one "owner") noel.id)
             (hat.allowed? "shift" noel.id)))
(assert (= (hat.attribute "base") "nylon"))
(assert (= (get home.fields "access") "family"))
(assert (and (= (get noel.fields "pronouns") "he")
             (= (get ari.fields "pronouns") "they")))
(assert (and (= (street.attribute "access") "open")
             (in "birch-walk" (street.targets "joins"))
             (in "birchfield-peep" (noel.targets "pets"))))

(setv entry-room street.id
      anchor-facts #("noel-kim-rain-hat" "noel-kim" "ari-kim"
                     "birchfield-27-orchard-bank" "orchard-bank" "birch-walk"))

(defn hat-and-peep [w]
  (+ (at-item w hat.id) " " (at-item w peep)))

(defn cloth-place [w]
  (at-item w cloth))

(defn peep-choice [w]
  (cond
    (.get w.story "invite-again")
    "Peep stepped off the hat onto the cloth after the cloth was moved beside the board."
    (.get w.story "second-choice")
    "On the next try, Peep stepped from the cloth onto the hat."
    (.get w.story "tap-board")
    "Peep stepped from the hat onto the cloth on the board."
    (.get w.story "offer-cloth")
    "Peep stayed on the hat when Ari offered the folded cloth."
    True
    "Peep has stepped onto Noel's hat. Ari has not offered the cloth yet."))

(defn next-try [w]
  (cond
    (.get w.story "wear-end")
    "Noel has his hat on; Peep is on the cloth."
    (.get w.story "wear-hat")
    "Noel has put his hat on. Peep is on the cloth."
    (.get w.story "invite-again")
    "Peep has stepped onto the cloth. Noel has not put his hat on yet."
    (.get w.story "wear-choice")
    "Noel and Ari chose to bring the cloth beside the board, then give Peep another chance to step onto it."
    (.get w.story "board-end")
    "The hat remains on the board with Peep on it; the cloth is beside the board."
    (.get w.story "board-cloth")
    "The hat and Peep remain on the board; the cloth is beside it."
    (.get w.story "board-choice")
    "Noel and Ari chose to leave the hat on the board for a little while."
    (.get w.story "plans")
    "Noel and Ari have two ideas, but have not chosen one."
    True
    "Noel and Ari have not settled on a next try."))

(defn hat-owner [w]
  "The rain hat is Noel's. He brought it from home and will handle it himself.")

(defn first-offer [w]
  (if (.get w.story "offer-cloth")
    "Ari offered the folded cloth. Peep stayed on the hat; Ari saw the edge of the cloth bend."
    "Ari has not offered the cloth yet."))

(setv story-type
  (connected-story
    "Peep and the Tan Hat"
    street.id
    "Peep has stepped right onto Noel's rain hat. Noel had set the hat on a clear patch of pavement while he unfolded a cloth for Peep, but Peep chose the hat instead. Ari stops with one boot in the air. ‘That's Dad's hat!’ they say. Noel gives a quiet laugh, then looks at the gray sky. He had brought the hat from home to wear."
    "Help Noel and Ari make room for Peep and decide what to do with the hat."
    {"wear-end" #("hat-worn" "Noel has his hat on, and Peep has the cloth.")
     "board-end" #("hat-on-board" "Peep stays on the hat on the board for a little while.")}
    #(
      (Beat "offer-cloth" "offer-cloth" ari.id
        "You offer Ari the folded cloth. They hold it close to the hat. ‘Here, Peep. This one is soft.’ Peep stays on the hat. The edge of the cloth bends against the pavement, and Ari pulls it back. ‘It doesn't look like a place yet,’ they say. Noel looks at the fold rather than reaching for his hat."
        "Peep did not leave the hat for the folded cloth."
        :pattern "offer the cloth with ?thing")

      (Beat "spread-cloth" "spread-cloth" ari.id
        "Ari points to the small board beside the patch. Together you unfold the cloth and spread it on the board. One corner curls up; you turn it under, and Ari presses it flat. The cloth makes a pale square beside the tan hat. Peep is still standing on the hat. ‘Now it looks like a place,’ Ari says."
        "The visitor and Ari spread the cloth on the board."
        :after #("offer-cloth")
        :reveal #(#(cloth board))
        :pattern "spread the cloth with ?thing")

      (Beat "tap-board" "tap-board" ari.id
        "You tap the clear edge of the board. Ari taps it too, once, and waits. Peep steps off the hat and onto the cloth. The hat rises a little as the weight leaves it. ‘Peep came!’ Ari says. Noel smiles, though he keeps his hands still until Peep has settled. The cloth is still spread on the board."
        "Peep stepped from the hat onto the cloth."
        :after #("spread-cloth")
        :reveal #(#(peep cloth))
        :pattern "tap the board with ?thing")

      (Beat "lift-hat" "lift-hat" noel.id
        "Noel picks up his hat from the patch. Its round edge is a little bent, and he eases it back with his fingers. ‘It's only a light nylon cap,’ he says. ‘I thought I'd wear it if the rain came.’ Ari watches his hands. Peep remains on the cloth, while Noel holds the hat away from the board."
        "Noel picked up his hat."
        :after #("tap-board")
        :reveal #(#(hat.id noel.id))
        :pattern "ask ?thing to lift his hat")

      (Beat "set-hat" "set-hat" noel.id
        "Ari asks to see the hat beside the cloth. Noel sets it on the open side of the board, with its round edge close to the folded corner. ‘Just for a moment,’ he says. ‘I still want it for my head.’ Peep stays on the cloth. Ari looks from one place to the other and gives a small nod."
        "Noel placed his hat beside the cloth on the board."
        :after #("lift-hat")
        :reveal #(#(hat.id board))
        :pattern "ask ?thing to set the hat beside the cloth")

      (Beat "second-choice" "second-choice" ari.id
        "You invite Ari to tap the cloth again. ‘Here, Peep,’ they say, touching its flat corner. Peep steps onto the hat instead. Ari's hand stops in the air. ‘But that was the hat!’ Noel had thought the flat cloth would keep Peep's attention. Now he can see that Peep will choose the hat even with the cloth beside it."
        "Peep chose the hat when the cloth and hat were side by side."
        :after #("set-hat")
        :reveal #(#(peep hat.id))
        :pattern "invite peep with ?thing")

      (Beat "plans" "plans" noel.id
        "Noel looks up at the gray sky, then down at Peep. ‘I can wait a little, or I can try for my hat now.’ Ari wants Peep to keep the place they picked. You point out that the cloth could go beside the board again, not beside the hat on it. Noel considers both ideas. Neither one moves Peep yet."
        "Noel and Ari considered waiting or inviting Peep off the hat."
        :after #("second-choice")
        :pattern "discuss the next try with ?thing")

      (Beat "wear-choice" "wear-choice" noel.id
        "You suggest another try for the hat. Noel agrees; the sky is getting darker, and he wants to wear it. Ari touches the cloth. ‘First make Peep's place,’ they say. Noel nods. The plan is to move the cloth beside the board and invite Peep over, not to lift the hat from under Peep. Nothing has moved yet."
        "Noel chose to try to wear the hat."
        :after #("plans")
        :group "hat-choice"
        :pattern "choose the hat for ?thing")

      (Beat "wear-cloth" "wear-cloth" ari.id
        "You and Ari lift the cloth by two corners and spread it on the clear patch beside the board. Ari presses the curled corner down again. There is a little space between cloth and board now. Peep stays on the hat as the cloth moves. ‘Not right next to the hat this time,’ Ari says, pointing at the gap."
        "The visitor and Ari moved the cloth beside the board."
        :after #("wear-choice")
        :reveal #(#(cloth patch))
        :pattern "make the cloth place with ?thing")

      (Beat "invite-again" "invite-again" ari.id
        "Ari taps the cloth, then takes their hand away. You wait beside them. After a moment Peep steps off the hat, across the edge of the board, and onto the cloth. ‘There!’ Ari whispers. Noel doesn't reach in at once; he lets the cloth stop moving first. The hat is now empty on the board."
        "Peep stepped from the hat onto the cloth beside the board."
        :after #("wear-cloth")
        :reveal #(#(peep cloth))
        :pattern "tap the new place with ?thing")

      (Beat "wear-hat" "wear-hat" noel.id
        "At your nod, Noel picks up his hat and puts it on. He adjusts the round edge with one hand. ‘That's better for the rain,’ he says. Ari looks at Peep, then at the space the hat left on the board. Peep remains on the cloth. A cool drop lands on Noel's sleeve, and he smiles up at the sky."
        "Noel took his hat from the board and put it on."
        :after #("invite-again")
        :reveal #(#(hat.id noel.id))
        :pattern "ask ?thing to wear his hat")

      (Beat "wear-end" "wear-end" ari.id
        "Ari stands beside the cloth and points at Noel's head. ‘The hat went up!’ They touch their own hair and smile. Noel tips the edge of the cap to them, then leaves it where it is. Peep stays on the cloth. You fold the empty corner of the board toward the patch so Ari can see the place Peep chose."
        "Noel wears his hat while Peep stays on the cloth."
        :after #("wear-hat")
        :pattern "finish the hat try with ?thing")

      (Beat "board-choice" "board-choice" ari.id
        "You suggest letting Peep keep the hat for a little while. Ari's face lights up. ‘Peep picked it!’ Noel glances at the sky. ‘I may get a wet head, but I can wait here a bit.’ He agrees to leave the hat on the board. Peep is still on the hat; the choice itself has not moved either one."
        "Noel and Ari chose to leave Peep on the hat for a while."
        :after #("plans")
        :group "hat-choice"
        :pattern "choose the board for ?thing")

      (Beat "board-shift" "board-shift" noel.id
        "You take hold of the empty edge of the board. Noel steadies the other side, and together you slide it onto the clear patch. The hat travels with the board, and Peep stays on the hat. Ari watches the whole short trip. ‘Like a boat,’ they say. Noel lets go once the board is flat on the pavement."
        "The visitor and Noel slid the board, hat and Peep onto the patch."
        :after #("board-choice")
        :reveal #(#(board patch))
        :pattern "slide the board with ?thing")

      (Beat "board-cloth" "board-cloth" ari.id
        "Ari helps you lift the cloth from the empty side of the board and spread it on the pavement beside the patch. The board no longer has two things crowded together on it. Peep stays on the hat. Ari leaves a small gap between the cloth and the board. ‘Peep can see both,’ they say, standing back to look."
        "The cloth is beside the board; Peep remains on the hat."
        :after #("board-shift")
        :reveal #(#(cloth street.id))
        :pattern "spread the spare place with ?thing")

      (Beat "board-wait" "board-wait" noel.id
        "A drop touches Noel's hair. He looks ruefully at the hat, then at Peep. ‘I'd rather have a dry head,’ he says, ‘but now I can see how Peep likes that place.’ Ari points out the empty cloth beside the board. Noel agrees to keep it there. They can watch what Peep does without moving the hat again just now."
        "Noel noticed the benefit of leaving the hat in view."
        :after #("board-cloth")
        :pattern "watch the two places with ?thing")

      (Beat "board-end" "board-end" ari.id
        "Ari crouches beside the patch, leaving the board clear. ‘Hat boat,’ they say softly. Noel rubs a drop from his forehead and laughs. His hat remains under Peep on the board, and the cloth remains beside it. He can see both places from where he stands. For this little wait, Peep has the place they chose and Noel has a damp head."
        "Peep stays on Noel's hat on the board."
        :after #("board-wait")
        :pattern "finish the board try with ?thing")

      (Beat "hat-detail" "hat-detail" noel.id
        "Noel describes his cap: tan nylon, with a gray trim and a round edge. ‘It hangs on a hook at home,’ he says. ‘I brought it out because the sky looked like rain.’ He makes a little circle with his finger as he talks. Ari copies the circle in the air and says, ‘Round like a boat.’"
        "Noel described his rain hat and why he brought it."
        :pattern "ask ?thing about his rain hat")

      (Beat "offer-detail" "offer-detail" ari.id
        "Ari folds their hands as if holding the cloth again. ‘I said here, Peep, but it was all little.’ They show you how the folded corner bent when they held it out. ‘Peep didn't come then.’ Noel says he saw it too. Ari opens their hands wide. ‘A big place is better to see.’"
        "Ari described the first offer of the folded cloth."
        :after #("offer-cloth")
        :pattern "ask ?thing about the first offer")

      (Beat "witness-detail" "witness-detail" ari.id
        "You ask what Ari saw when the two places were together. They point first to an imaginary cloth, then to an imaginary hat. ‘I tapped here. Peep went there.’ Noel says he expected the cloth to be enough after Peep had stood on it once. Ari shakes their head with great care. ‘Peep picked the hat.’"
        "Ari described Peep's choice between the two places."
        :after #("second-choice")
        :pattern "ask ?thing what peep picked")

      (Beat "weather-detail" "weather-detail" noel.id
        "Noel holds out his hand to the air. ‘I brought the hat to wear, not to make Peep a seat,’ he says, with a quick smile. ‘But I can wait a little if that's what we decide.’ Ari asks if rain makes hats grow. ‘Not this one,’ Noel says. ‘It just keeps some of the rain off me.’"
        "Noel explained why he wanted the hat."
        :after #("plans")
        :pattern "ask ?thing about the rain")
      )
    :rooms [street.id "birch-walk" home.id]
    :closed [home.id]
    :cast {noel.id street.id ari.id street.id}
    :props {hat.id patch
            patch street.id
            board street.id
            cloth street.id
            peep hat.id}
    :local {patch (Entity "feature" "the clear patch" #("patch")
                    "A clear patch of pavement beside the path.")
            board (Entity "feature" "the small board" #("board")
                    "A small flat board with room for the hat and cloth.")
            cloth (Entity "feature" "the soft cloth" #("cloth")
                    "A pale cloth with a corner that tends to curl.")
            peep (Entity "feature" "Peep" #("peep")
                   "Peep is Noel's pet.")}
    :details {street.id "Orchard Bank is a paved public street. The path is open beneath a wide gray sky."
              "birch-walk" "Birch Walk joins Orchard Bank."
              hat.id "Noel's rain hat is a light tan nylon cap with gray trim and a round edge."}
    :aliases {noel.id #("noel")
              ari.id #("ari")
              hat.id #("hat" "rain hat")}
    :fixtures [hat.id patch board cloth peep]
    :open-holders {patch "on" board "on" cloth "on" hat.id "on"}
    :answers {"where are the hat and peep" hat-and-peep
              "where is the cloth" cloth-place
              "what did peep choose" peep-choice
              "what is the next try" next-try
              "who owns the hat" hat-owner
              "what happened to the first offer" first-offer}
    :village v))

(setv q "where are the hat and peep"
      common #("offer the cloth with ari"
               "where are the hat and peep"
               "spread the cloth with ari"
               "where are the hat and peep"
               "tap the board with ari"
               "where are the hat and peep"
               "ask noel to lift his hat"
               "where are the hat and peep"
               "ask noel to set the hat beside the cloth"
               "where are the hat and peep"
               "invite peep with ari"
               "where are the hat and peep"
               "discuss the next try with noel"))

(setv walkthroughs
  {"wear-end"
   (+ common #("choose the hat for noel"
               "where are the hat and peep"
               "make the cloth place with ari"
               "where are the hat and peep"
               "tap the new place with ari"
               "where are the hat and peep"
               "ask noel to wear his hat"
               "where are the hat and peep"
               "finish the hat try with ari"))
   "board-end"
   (+ common #("choose the board for ari"
               "where are the hat and peep"
               "slide the board with noel"
               "where are the hat and peep"
               "spread the spare place with ari"
               "where are the hat and peep"
               "watch the two places with noel"
               "finish the board try with ari"))})

(setv optional-walkthroughs
  {"wear-end"
   #("offer the cloth with ari"
     "ask noel about his rain hat"
     "ask ari about the first offer"
     "where are the hat and peep"
     "spread the cloth with ari"
     "where are the hat and peep"
     "tap the board with ari"
     "where are the hat and peep"
     "ask noel to lift his hat"
     "where are the hat and peep"
     "ask noel to set the hat beside the cloth"
     "where are the hat and peep"
     "invite peep with ari"
     "where are the hat and peep"
     "ask ari what peep picked"
     "discuss the next try with noel"
     "ask noel about the rain"
     "choose the hat for noel"
     "where are the hat and peep"
     "make the cloth place with ari"
     "where are the hat and peep"
     "tap the new place with ari"
     "where are the hat and peep"
     "ask noel to wear his hat"
     "where are the hat and peep"
     "finish the hat try with ari")})
