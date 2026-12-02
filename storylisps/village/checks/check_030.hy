"The Room to Try, a Coppermead story about making space for a first attempt."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [at-item connected-story])
(import storylisps.village.checks.replay [run-story-check])

(setv village (Village)
      period "spring-afternoon"
      pond (village.fact "pond-walk")
      nettle (village.fact "nettle-end")
      kaur-home (village.fact "coppermead-21-copper-way")
      selma (village.fact "selma-kaur")
      ravi (village.fact "ravi-kaur")
      mira (village.fact "mira-kaur")
      nila (village.fact "nila-kaur")
      cope-home (village.fact "coppermead-23-bell-green")
      june (village.fact "june-cope")
      lew (village.fact "lew-cope")
      copper (village.one kaur-home.id "street")
      bell (village.one cope-home.id "street")
      screen "folding-screen"
      passage "kaur-passage"
      shelf "cope-porch-shelf"
      bench "pond-end-bench"
      turn "nettle-turn")

(for [resident [selma ravi mira nila]]
  (assert (= (resident.one "home") kaur-home.id)))
(for [resident [june lew]]
  (assert (= (resident.one "home") cope-home.id)))
(assert (= (ravi.one "parent") selma.id))
(assert (= (mira.one "parent") (nila.one "parent") ravi.id))
(assert (= (mira.one "sibling") nila.id))
(assert (= (lew.one "parent") june.id))
(assert (in june.id (selma.targets "neighbor")))
(assert (= (get june.fields "role") "electrician"))
(assert (in nettle.id (pond.targets "joins")))
(assert (in copper.id (nettle.targets "joins")))

(defn helpers [world]
  (setv holder (.get world.positions screen))
  (cond
    (and (= holder shelf) (= (.get world.positions lew.id) cope-home.id)
         (= (.get world.positions mira.id) cope-home.id))
      (+ "Lew is holding the porch frame at " cope-home.name ". Nila is running the rehearsal with Mira.")
    (and (= holder bench) (= (.get world.positions selma.id) pond.id)
         (= (.get world.positions mira.id) pond.id))
      (+ "Nila is holding the frame at " pond.name ". Selma is sitting beside it to see Mira's first fish.")
    True "They haven't chosen a place to try the screen yet."))

(defn way-home [world]
  (cond
    (= (.get world.positions screen) passage) "The screen is still across the passage."
    (and (= (.get world.positions selma.id) pond.id) (in "checked-turn" world.story))
      (+ "Selma came out by " copper.name " and joined them by the bench via " nettle.name ". Her passage is clear.")
    True (+ "Selma can walk through the passage at " kaur-home.name " without turning sideways.")))

(setv RoomToTry
  (connected-story
    "The Room to Try" kaur-home.id
    (+ "At " kaur-home.name ", Mira has made a shadow screen from a piece of white paper and two folding strips of card. "
       "Her paper fish looks enormous with the afternoon light behind it. When Selma comes to the passage she stops beside the screen. "
       "The trowel in one hand and the pot in the other make her look, for a moment, like somebody carrying her own big round shadow. "
       "“I can squeeze past,” she says. “But that's not a good plan for every time I want to go outside.”")
    "Find a place for Mira's first shadow play and free the passage. Help the sisters choose whom they want to show it to."
    {"porch-run" #("porch-rehearsal"
      "The first fish gets tangled in its own string. There are only four people to wait for it, and nobody claps until Mira nods.")
     "pond-run" #("pond-show"
      "The paper fish reaches the edge of the screen. Selma raises two fingers over the bench and makes it a smaller fish to swim beside.")}
    #((Beat "listened-selma" "ask-space" selma.id
        (+ "“Would it help if we moved it for you?” you ask. Selma puts down her pot and shakes the dirt out of one cuff. "
           "“It would help if there was a place for it and a place for me. The garden club put a folding bench out by the pond this afternoon. "
           "If you take it there, keep the near end free for me. I come by Nettle End, where I can stop without being on the road.”")
        "Selma asked for an open passage and offered to watch from the near end of the pond bench."
        :pattern "ask ?thing about the passage")
      (Beat "made-choices" "ask-fish" mira.id
        (+ "“I have worked out how it should end,” Mira says, moving the fish slowly as far as the paper will let it go. "
           "Nila catches the string. “She also worked out how it can get stuck. I want time to practice that part.” "
           "Mira tucks a second string behind the first one. “We could show Lew while we practice. Or we could give it one go by the pond. "
           "I don't want to wait until it's good enough that it doesn't feel like mine any more.”")
        "Mira wanted to try her own ending. Nila wanted an audience small enough to pause for repairs."
        :after #("listened-selma") :pattern "ask ?thing about the fish")
      (Beat "folded-screen" "fold-screen" ravi.id
        (+ "Ravi holds the back strip steady while Mira brings the two corners together. Nila puts her thumb between the folds so the string doesn't tear. "
           "“There,” Ravi says. “Now you can take it through your grandmother's doorway without taking the doorway with it.” "
           "He asks you to carry it over to June and Lew. The sisters wait to hear which way they'll go before they follow.")
        "Ravi and the sisters folded the screen. The player carries it and Selma has her passage again."
        :after #("made-choices") :reveal #(#(screen "pack"))
        :pattern "fold the screen with ?thing")
      (Beat "advice-at-cope" "ask-light" june.id
        (+ "At " cope-home.name ", June shades one end of the folded paper with her hand. "
           "“People ask me for lamps all the time,” she says. “You already have the sun. Turn the paper till you can see the shadow without looking at the light.” "
           "She taps the broad porch shelf. “You can try it here today. Lew can hold the corner, and I'll fetch the girls. "
           "Or put it on the far end of the pond bench where the shadow still falls behind you. Check the turn at Nettle End first and tell Selma when you're ready.”")
        "June offered her porch for a rehearsal and suggested how to test a daylight setup by the pond."
        :after #("folded-screen") :carry #(screen) :pattern "ask ?thing about the light")
      (Beat "porch-run" "set-porch" lew.id
        (+ "You and Lew set the screen on June's shelf. Lew leans one elbow against the wall so he can keep his fingers in the same place. "
           "June goes to tell the sisters and comes back with them, carrying a cup of water for whoever forgets to breathe. "
           "“You don't have to do the end if you don't want,” Lew tells Mira. Nila slips her hand behind the paper to find the loose string. "
           "“I think I do,” Mira says. “Could you all stay where you are just while I try it?”")
        "Lew and Nila helped Mira rehearse on June's porch. The passage is clear and Selma is still at home."
        :after #("advice-at-cope") :carry #(screen) :group "first-show"
        :reveal #(#(screen shelf) #(mira.id cope-home.id) #(nila.id cope-home.id))
        :pattern "rehearse on the porch with ?thing")
      (Beat "checked-turn" "inspect-turn" turn
        (+ "At " nettle.name " the bend leaves a little space between the wall and the edge of the street. "
           "You put the folded screen against your shoulder and walk around the turn without stepping into the road. "
           "You go back to the corner where somebody arriving from Copper Way can see you and hold a hand up for Selma and the girls. "
           "Selma calls back, “Don't wait for me to stand. Show it from the bench.”")
        "The player checked the Nettle End approach on foot and signaled which end of the bench to use."
        :after #("advice-at-cope") :carry #(screen) :pattern "check ?thing")
      (Beat "pond-run" "set-pond" bench
        (+ "You set the screen on the far end of the pond bench and turn it until the paper fish shows dark. "
           "Selma and the girls arrive by the Nettle End approach you just checked. Selma takes the near end without having to step over anything. "
           "Nila puts a flat hand against the back strip and says, “I can't see the fish from here.” "
           "“That's all right,” Mira says, turning it slightly. “I'll do the beginning again where you can see it.”")
        "The screen stayed at the far end of the bench. Selma joined and Nila helped Mira give the first showing."
        :after #("checked-turn") :carry #(screen) :group "first-show"
        :reveal #(#(screen bench) #(selma.id pond.id) #(mira.id pond.id) #(nila.id pond.id))
        :pattern "set up at ?thing"))
    :rooms [kaur-home.id copper.id bell.id cope-home.id pond.id nettle.id]
    :cast {selma.id kaur-home.id ravi.id kaur-home.id mira.id kaur-home.id nila.id kaur-home.id
           june.id cope-home.id lew.id cope-home.id}
    :props {screen passage passage kaur-home.id shelf cope-home.id bench pond.id turn nettle.id}
    :local {screen (Entity "item" "the folding screen" #("screen") "White paper between two folding strips of card.")
            passage (Entity "feature" "the passage" #() "The shared way from the front door to the back step.")
            shelf (Entity "feature" "the porch shelf" #("shelf") "A broad shelf June has said you can use.")
            bench (Entity "feature" "the far end of the pond bench" #("bench" "pond bench") "Keep the near end clear so Selma can sit easily.")
            turn (Entity "feature" "the Nettle End turn" #("turn") "Part of the path widens beside the wall.")}
    :fixtures [screen]
    :open-holders {passage "in" shelf "on" bench "on"}
    :aliases {selma.id #("selma") ravi.id #("ravi") mira.id #("mira") nila.id #("nila")
              june.id #("june") lew.id #("lew")}
    :details {kaur-home.id "The passage is narrow. A first shadow play has been set up just where it opens towards the back step."
              copper.id "Copper Way leads past the front paths and carries on to Bell Green. You can take the other turn toward Nettle End."
              bell.id "Light reaches the open front of June's porch. Pond Walk turns away just beyond the houses."
              cope-home.id (+ "The " (cope-home.attribute "trim" period) " trim on June's porch is in the shade. Its broad shelf faces out into the light.")
              pond.id (+ "The paving at " pond.name " is " (pond.attribute "grip" period)
                          ". The garden club's folding bench stands back from the puddles.")
              nettle.id (+ "At " nettle.name " the path bends beside a wall. You can see the way back to Copper Way and on to the pond.")
              mira.id "Mira holds a paper fish right up to her eye when someone speaks to her."
              nila.id "Nila has the spare string around two fingers and keeps checking how easily it unwinds."
              selma.id (+ "Selma sets down her plant pot. A thin line of dirt has caught on the cuff of her " (selma.attribute "coat" period) " coat.")
              lew.id "Lew tests how long he can stretch one arm without moving his shoulder."
              june.id "June looks at where the afternoon shadow falls across the porch."}
    :answers {"where is the screen" (fn [world] (at-item world screen))
              "who is helping mira" helpers
              "can selma get through" way-home}
    :village village))

(setv questions
  {"porch-run" [["Where is the screen?" "on the porch shelf"]
                ["Who is helping Mira?" "Lew is holding the porch frame at 23 Bell Green"]
                ["Can Selma get through?" "the passage at 21 Copper Way without turning sideways"]]
   "pond-run" [["Where is the screen?" "on the far end of the pond bench"]
               ["Who is helping Mira?" "Selma is sitting beside it"]
               ["Can Selma get through?" "via Nettle End"] ]})

(when (= __name__ "__main__") (run-story-check RoomToTry questions))
