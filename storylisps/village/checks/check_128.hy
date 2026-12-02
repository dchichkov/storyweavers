"The Space in the Bags, a Dock End packing decision that changes how two people keep a record."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [at-item connected-story])
(import storylisps.village.checks.replay [run-story-check])

(setv village (Village)
      tara (village.fact "tara-crow")
      tara-home (village.one tara.id "home")
      satchel (village.fact "tara-crow-satchel")
      tara-water (village.fact "tara-crow-water-bottle")
      bag (village.fact "tara-crow-cloth-bag")
      click (village.fact "kingfisher-click")
      scoop (village.fact "kingfisher-click-seed-scoop")
      mat (village.fact "kingfisher-27-dock-end-doormat")
      pad (village.fact "zora-fay-route-pad")
      zora-water (village.fact "zora-fay-water-bottle")
      tin (village.fact "zora-fay-pocket-tin")
      hat (village.fact "zora-fay-rain-hat")
      zora (village.one click.id "owner")
      zora-home (village.one click.id "home")
      willow (village.one tara-home.id "street")
      dock (village.one zora-home.id "street")
      way (village.fact "kingfisher-way")
      doorstep "fay-bag-test-step"
      perch "click-indoor-perch"
      board "fay-flat-writing-board"
      road-mark "kingfisher-lettered-turn"
      final-mark "kingfisher-clear-turn"
      record "fay-checked-route-record"
      first-slip "fay-first-landmark-slip"
      second-slip "fay-second-landmark-slip")

(assert (= zora-home.id (zora.one "home")))
(assert (= click.id (scoop.one "used-with")))
(assert (= "finch" (get click.fields "species")))
(assert (= (village.initial-placement mat.id) #(zora-home.id "floor")))
(assert (not (mat.allowed? "shift" zora.id)))
(assert (= "driver" (get zora.fields "role")))
(assert (and (in dock.id (willow.targets "joins")) (in way.id (dock.targets "joins"))))
(for [[owner thing home slot] [[tara satchel tara-home "hook"] [tara tara-water tara-home "shelf"] [tara bag tara-home "hook"]
                               [zora scoop zora-home "shelf"] [zora pad zora-home "desk"] [zora zora-water zora-home "shelf"]
                               [zora tin zora-home "shelf"] [zora hat zora-home "hook"]]]
  (assert (= owner.id (thing.one "owner")))
  (assert (= (village.initial-placement thing.id) #(home.id slot)))
  (assert (thing.allowed? "shift" owner.id)))

(defn round-answer [world]
  (cond
    (= (.get world.positions record) board)
      "Tara wrote the checked turns on the flat board while Zora called the landmarks."
    (= (.get world.positions record) pad.id)
      "Tara kept the pad dry and read the route. Zora collected two marker slips in the tin and put them in order afterward."
    True "Tara and Zora are still working out what to carry."))

(setv SpaceInBags
  (connected-story
    "The Space in the Bags" tara-home.id
    "You are Tara Crow. Zora wants to check two landmarks for a route she has to drive tomorrow. You offered to walk the loop with her and write down what you find. Her writing board is bigger than your satchel. She thinks the two of you can still make a record even if the board won't come."
    "Fit what both of you need for the trip. Decide who will write or call the turns and make the record."
    {"finish-board-round" #("writing-at-the-turns" "Zora looks back at the second gate while you read its name aloud from the board. She puts her finger on the arrow she can follow tomorrow.")
     "finish-tin-round" #("two-slips-in-order" "The slips make only a little noise on the doorstep. Moved into order, they tell Zora exactly which turn comes first.")}
    #((Beat "brought-two-bags" "choose-own-kit" satchel.id
         "You take your satchel, your cloth bag and your water bottle. You try the bottle in the deep pocket and then in one of the satchel's loops. The loops leave room in the pocket, but nothing long and stiff will fit there."
         "Tara took both bags and her water bottle to Dock End."
         :reveal #(#(satchel.id "pack") #(bag.id "pack") #(tara-water.id satchel.id))
         :pattern "gather the two bags by ?thing")
      (Beat "fed-click" "wait-for-seed" zora.id
         "At 27 Dock End, Zora steps back over the mat to feed Click. The finch hops to the familiar perch while Zora uses its seed scoop, then stays there. She puts the scoop back on the shelf. From the doorway she asks you to leave the bags off the mat while she brings out her route pad."
         "Zora fed Click before leaving. The bird and scoop stayed inside, and the mat stayed clear."
         :after #("brought-two-bags")
         :reveal #(#(click.id perch) #(scoop.id zora-home.id) #(pad.id doorstep))
         :pattern "wait while ?thing feeds click")
      (Beat "compared-fit" "test-the-bags" doorstep
         "On the side of the step, you try the big board in your cloth bag. It fits upright from corner to corner. Put a bottle beside it and the top of the board bends. In the satchel, Zora's bottle stands in the other loop, but its shoulder pinches the pad against yours and the flap won't shut. If you take the board, you'll carry the pad by hand and leave the tin here."
         "The cloth bag can carry the board alone. The satchel can hold the two bottles, or a dry pad with slips sorted separately."
         :after #("fed-click")
         :reveal #(#(board doorstep) #(zora-water.id doorstep) #(tin.id doorstep))
         :pattern "try the two loads at ?thing")
      (Beat "set-writing-jobs" "ask-about-needed" zora.id
         "Zora puts on her rain hat and checks the wind from the edge of the mat. “If the board comes, you can write down each landmark as I call it. I'll point to the next turn after you've finished. If it stays, you read the pad when we stop and I'll draw the landmarks on loose slips. We'll put them in order here.” You both want water on the walk."
         "Both bottles have to come. A board gives Tara a writing job, and the small slips give Zora one."
         :after #("compared-fit") :reveal #(#(hat.id zora.id)) :pattern "ask ?thing what each of you needs")

      (Beat "packed-board-round" "choose-board" zora.id
         "You put the board in your cloth bag and both bottles into the satchel loops. Zora leaves the tin on the step and hands you the route pad. At the first safe place to stop, she will hold the board still while you write."
         "Tara packed the flat board and both bottles. She is responsible for the route pad."
         :after #("set-writing-jobs") :group "packing-choice"
         :reveal #(#(board bag.id) #(tara-water.id satchel.id) #(zora-water.id satchel.id) #(pad.id "pack") #(zora.id way.id))
         :pattern "pack for writing outside with ?thing")
      (Beat "wrote-first-turn" "write-first-landmark" road-mark
         "You stop on Kingfisher Way by the lettered gate. Zora holds the board out flat and reads the first name while you put it down in the pad. You draw a little gate beside it so you won't confuse it with the painted number at the next stop."
         "Zora called the first landmark and Tara recorded it outdoors on the board."
         :after #("packed-board-round") :carry #(pad.id)
         :reveal #(#(board zora.id) #(record board)) :pattern "write the first landmark by ?thing")
      (Beat "finish-board-round" "confirm-board-route" final-mark
         "At the end of the rail, Zora points out which gate the number belongs to. You add the second mark, then read both back while the board is still flat in her hands. You slide the completed page under the clip and leave the pad on the board. When she turns it toward herself, you ask which gate she'll get to first."
         "Tara finished both entries in the field. Zora can use the board and pad together."
         :after #("wrote-first-turn") :carry #(pad.id)
         :reveal #(#(pad.id board)) :pattern "finish the route notes at ?thing")

      (Beat "packed-tin-round" "choose-small-slips" zora.id
         "You leave the broad board by the door. Both bottles go in the cloth bag. The pad slides into your satchel with room to bring it out without catching either side. Zora pockets the tin with two slips inside. “You can read me the turn without the page flapping,” she says."
         "The small load carries both bottles and the dry pad. Zora has the slips in her tin."
         :after #("set-writing-jobs") :group "packing-choice"
         :reveal #(#(tara-water.id bag.id) #(zora-water.id bag.id) #(pad.id satchel.id) #(tin.id zora.id)
                   #(first-slip tin.id) #(second-slip tin.id) #(zora.id way.id))
         :pattern "pack for the two slips with ?thing")
      (Beat "collected-both-slips" "read-small-route" final-mark
         "You stop at the lettered gate to read the pad, then again at the end of the rail. Zora draws the gate on one slip and writes the painted number on the other. She puts each straight back in the tin. You can hold the bag of bottles against your hip while she closes it."
         "Tara read both turns aloud. Zora collected two observations in the tin."
         :after #("packed-tin-round") :pattern "read the last turn by ?thing")
      (Beat "finish-tin-round" "sort-small-record" doorstep
         "Back at Dock End, Zora tips the slips out. You open the pad and lay the drawing of the gate first. Then she puts the painted number below it and copies both into the pad. Click chirps from inside. You move the bag clear of the mat before anyone uses the door."
         "Tara ordered the slips at the doorstep. Zora copied the finished record into her route pad."
         :after #("collected-both-slips")
         :reveal #(#(first-slip doorstep) #(second-slip doorstep) #(record pad.id) #(pad.id zora.id) #(tin.id doorstep) #(zora.id dock.id))
         :pattern "put the two slips in order at ?thing"))
    :rooms [tara-home.id willow.id dock.id zora-home.id way.id]
    :cast {zora.id dock.id}
    :props {satchel.id None tara-water.id None bag.id None click.id zora-home.id scoop.id None mat.id None
            pad.id None zora-water.id None tin.id None hat.id None doorstep dock.id perch zora-home.id
            board None road-mark way.id final-mark way.id record None first-slip None second-slip None}
    :local {doorstep (Entity "feature" "the side of Zora's step" #("step") "A place to spread things out without covering the mat.")
            perch (Entity "feature" "Click's perch" #("perch") "Click stays here after Zora feeds it.")
            board (Entity "item" "the flat writing board" #("board") "A broad support for writing outdoors.")
            road-mark (Entity "feature" "the lettered gate" #("gate") "A name on the gate is visible from a sheltered spot.")
            final-mark (Entity "feature" "the end of the rail" #("rail") "A painted number beyond the gate marks the next turn.")
            record (Entity "item" "the checked route record" #("record") "Two landmarks and the turn each one identifies.")
            first-slip (Entity "item" "the gate sketch slip" #("gate slip") "A drawing of the first landmark.")
            second-slip (Entity "item" "the painted number slip" #("number slip") "The second landmark in small writing.")}
    :aliases {zora.id #("zora")}
    :fixtures [satchel.id tara-water.id bag.id scoop.id mat.id pad.id zora-water.id tin.id hat.id board]
    :closed [zora-home.id]
    :open-holders {satchel.id "in" bag.id "in" tin.id "in" pad.id "in" board "on" doorstep "on" perch "on"}
    :answers {"how did you record the route" round-answer
              "where is the writing board" (fn [world] (at-item world board))
              "where is the route record" (fn [world] (at-item world record))
              "where is zora's bottle" (fn [world] (at-item world zora-water.id))
              "where is click" (fn [world] (at-item world click.id))
              "where is the seed scoop" (fn [world] (at-item world scoop.id))}
    :village village))

(when (= __name__ "__main__")
  (run-story-check SpaceInBags
    {"finish-board-round" [["How did you record the route?" "Tara wrote the checked turns"]
                           ["Where is the writing board?" "Zora Fay has"]
                           ["Where is the route record?" "on the flat writing board"]
                           ["Where is Zora's bottle?" "in Tara's satchel"]
                           ["Where is Click?" "on Click's perch"]
                           ["Where is the seed scoop?" "at 27 Dock End"]]
     "finish-tin-round" [["How did you record the route?" "Zora collected two marker slips"]
                       ["Where is the writing board?" "on the side of Zora's step"]
                       ["Where is the route record?" "in Zora's route pad"]
                       ["Where is Zora's bottle?" "in Tara's cloth bag"]
                       ["Where is Click?" "on Click's perch"]
                       ["Where is the seed scoop?" "at 27 Dock End"]]}))
