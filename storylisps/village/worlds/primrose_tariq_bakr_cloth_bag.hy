"Rain at the edge of Farah's porch."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      bag-fact (v.fact "tariq-bakr-cloth-bag")
      tariq (v.fact "tariq-bakr")
      farah (v.fact "farah-bakr")
      sacha (v.fact "sacha-noel")
      home (v.fact "primrose-23-low-meadow")
      hall (v.fact "meadow-board-room")
      street (v.fact "low-meadow"))

(assert (and (= (bag-fact.one "owner") tariq.id)
             (= (bag-fact.attribute "base") "cloth")
             (bag-fact.allowed? "shift" tariq.id)))
(assert (and (= (get tariq.fields "pronouns") "he")
             (= (get farah.fields "pronouns") "she")
             (= (get sacha.fields "pronouns") "they")))
(assert (and (= (bag-fact.one "kept-at") home.id)
             (= (get home.fields "access") "family")))
(assert (and (hall.allowed? "manage" farah.id)
             (= (hall.one "street") street.id)))
(assert (and (= (street.attribute "access") "open")
             (in "violet-row" (street.targets "joins"))))

(setv entry-room street.id
      anchor-facts #("tariq-bakr-cloth-bag" "tariq-bakr" "farah-bakr"
                     "sacha-noel" "primrose-23-low-meadow"
                     "meadow-board-room" "low-meadow")
      porch "porch-rain-shelter"
      door-edge "porch-rain-door-edge"
      curb "porch-rain-curb"
      wet-patch "porch-rain-wet-patch"
      box "porch-rain-box"
      tray "porch-rain-tray"
      boat "porch-rain-paper-boat")

(defn bag-place [w] (at-item w bag-fact.id))
(defn boat-place [w] (at-item w boat))
(defn box-place [w] (at-item w box))
(defn tray-place [w] (at-item w tray))

(defn shelter-state [w]
  (cond
    (in "bag-end" w.story) "Tariq and Sacha have stepped under the porch. The boat is in Tariq's open bag."
    (in "tray-end" w.story) "Tariq and Sacha have stepped under the porch. The boat is on the tray."
    (in "clear-box" w.story) "The entrance is clear, but Tariq and Sacha have not stepped under the porch yet."
    (in "warn-box" w.story) "The box is at the entrance. Tariq and Sacha are still outside."
    True "Tariq is trying to make room under the porch. Sacha is still outside with him."))

(defn boat-story [w]
  (cond
    (in "boat-in-bag" w.story) "The boat is in the open cloth bag, under the porch."
    (in "boat-on-tray" w.story) "The boat is on the tray, under the porch."
    (in "lift-boat" w.story) "You lifted the boat from the wet patch and are holding it."
    (in "warn-box" w.story) "The boat slipped from the tray onto the wet patch."
    True "The paper boat is on the tray, above the box."))

(defn plan-state [w]
  (cond
    (in "choose-bag" w.story) "Tariq chose to open his bag for the boat."
    (in "choose-tray" w.story) "Sacha chose the tray as a place for the boat."
    (in "weigh-places" w.story) "The open bag and the tray are both possible places for the boat."
    True "Nobody has chosen a new place for the boat yet."))

(setv story-type
  (connected-story
    "The Boat at the Porch Edge"
    street.id
    "A tray rattles above a box as Tariq tries to make room under the deep porch of the Meadow Board Room. Sacha has a small paper boat on the tray, and rain is beginning to spot the pavement. Both of them want to get under the porch. Farah stands nearby; she reaches out, but the box is already moving. Tariq's blue cloth shopping bag hangs from his hand."
    "Help Tariq and Sacha make room under the porch and find a place for the paper boat."
    {"bag-end" #("boat-in-bag" "Rain taps on the porch while the paper boat rests in Tariq's open bag.")
     "tray-end" #("boat-on-tray" "Rain taps on the porch while the paper boat rests on Sacha's tray.")}

    #((Beat "warn-box" "warn-box" tariq.id
       "‘The tray!’ you call. Tariq has already shifted the box toward the entrance. Its edge catches, the tray tips, and Sacha's paper boat slides onto a wet patch. Tariq stops with both hands on the box. ‘I thought I could move the whole thing,’ he says. Sacha looks down at the boat. ‘Please don't step on it.’"
       "Tariq shifted the box and the boat slipped."
       :reveal #(#(box door-edge) #(boat wet-patch))
       :pattern "warn ?thing about the box")

      (Beat "lift-boat" "lift-boat" boat
       "You lift the paper boat by its folded sides. A little water shines on the bottom, but the folds still hold. Sacha bends close without taking it from you. ‘That was a quick launch,’ they say, then give a short laugh. ‘Could you keep it level while we find somewhere dry?’ You hold the boat in both hands."
       "You lifted the boat from the wet patch."
       :after #("warn-box")
       :reveal #(#(boat "pack"))
       :pattern "lift ?thing gently")

      (Beat "assess-porch" "assess-porch" farah.id
       "Farah looks from the box to the porch. ‘There's room for two if that entrance is clear,’ she says. She manages the hall and knows the deep porch well. The box is across the way in, with the tray still resting on top. Tariq's bag is in his hand. Farah points to a clear place beside the curb."
       "Farah identified the box as the obstacle."
       :after #("warn-box")
       :pattern "ask ?thing about the porch space")

      (Beat "clear-box" "clear-box" box
       "You slide the box to the clear place beside the curb. The tray rattles but stays on top this time. Tariq walks alongside, ready to steady it, while Sacha watches your hands and the boat. The entrance is open now. Farah puts a hand on the porch post and smiles. ‘That's better. We still need a dry place for that boat.’"
       "You moved the box and its tray to the curb."
       :after #("assess-porch" "lift-boat")
       :reveal #(#(box curb))
       :pattern "clear the entrance with ?thing")

      (Beat "weigh-places" "weigh-places" tariq.id
       "Tariq looks at the boat in your hands. ‘My bag is cloth. I could open it and set it under the porch,’ he says. Sacha points to the tray on the box. ‘Or we could bring that in. It has a lip, so the boat won't slide straight off.’ Farah leaves the choice to them. Neither the bag nor the tray has moved."
       "Tariq and Sacha offered two places for the boat."
       :after #("clear-box")
       :pattern "discuss the dry places with ?thing")

      (Beat "choose-bag" "choose-bag" tariq.id
       "Tariq looks at the blue bag, then at Sacha. ‘Let's use this. It's light, and there's room to open it wide.’ Sacha nods. ‘I'd like the boat where I can see it, though.’ Tariq says he can leave the top open. He still has the bag in his hand; the boat remains in yours."
       "Tariq chose his bag for the boat."
       :after #("weigh-places")
       :group "boat-place-choice"
       :pattern "choose the bag with ?thing")

      (Beat "open-bag" "open-bag" tariq.id
       "Tariq sets his own bag on the dry porch and opens it wide. The blue cloth settles into a low oval, with the gray trim clear against the floor. ‘There,’ he says. ‘You can place it in the middle, not against the side.’ Sacha crouches to see the opening. The boat is still in your hands."
       "Tariq set his bag on the porch and opened it."
       :after #("choose-bag")
       :reveal #(#(bag-fact.id porch))
       :pattern "ask ?thing to open his bag")

      (Beat "boat-in-bag" "boat-in-bag" tariq.id
       "You lower the paper boat into Tariq's open bag. Its damp bottom touches the cloth, and the sides of the bag fall away from its folds. Sacha leans over and can still see the little pointed bow. ‘It fits,’ they say. Tariq keeps the opening wide. The tray remains on the box beside the curb."
       "You placed the boat in Tariq's open bag."
       :after #("open-bag")
       :carry #(boat)
       :reveal #(#(boat bag-fact.id))
       :pattern "shelter the boat with ?thing")

      (Beat "bag-end" "bag-end" sacha.id
       "Sacha steps under the porch with Tariq. They stand side by side without touching the open bag, and Farah stays near the post. Rain makes dark circles on the pavement beyond their feet. Sacha looks down at the boat. ‘It didn't need a long journey,’ they say. Tariq laughs. ‘Not from a box to a puddle, anyway.’"
       "Tariq and Sacha stepped under the porch."
       :after #("boat-in-bag")
       :reveal #(#(tariq.id porch) #(sacha.id porch))
       :pattern "join the porch with ?thing")

      (Beat "choose-tray" "choose-tray" sacha.id
       "Sacha studies the tray. ‘I'd rather have the boat on that. I can see the whole thing, and it won't press against the cloth.’ Tariq nods and keeps hold of his bag. Sacha has chosen the tray, but it is still on the box by the curb. You continue to hold the boat level."
       "Sacha chose the tray for the boat."
       :after #("weigh-places")
       :group "boat-place-choice"
       :pattern "choose the tray with ?thing")

      (Beat "bring-tray" "bring-tray" sacha.id
       "Sacha lifts the tray from the box and sets it on the dry porch, leaving room on both sides for their feet and Tariq's. The tray is flat now, with its raised edge facing up. Tariq holds his bag close so it doesn't brush the paper. ‘Ready when you are,’ Sacha says, looking at the boat in your hands."
       "Sacha moved the tray onto the porch."
       :after #("choose-tray")
       :reveal #(#(tray porch))
       :pattern "ask ?thing to bring the tray")

      (Beat "boat-on-tray" "boat-on-tray" sacha.id
       "You lower the boat onto the middle of the tray. Sacha watches the damp bottom settle and runs a finger along the tray's edge, well away from the paper. ‘Now I can see where it got wet,’ they say. The boat stands with its bow raised. Tariq still holds his bag; the box stays beside the curb."
       "You placed the boat on the tray."
       :after #("bring-tray")
       :carry #(boat)
       :reveal #(#(boat tray))
       :pattern "settle the boat with ?thing")

      (Beat "tray-end" "tray-end" tariq.id
       "Tariq steps under the porch beside Sacha, holding his bag against his side. They leave the tray between them where both can see it. A drop falls from the edge of the roof and lands beyond the porch. ‘That's a better place to watch the rain,’ Tariq says. Sacha tips their head toward the boat. ‘For all three of us.’"
       "Tariq and Sacha stepped under the porch."
       :after #("boat-on-tray")
       :reveal #(#(tariq.id porch) #(sacha.id porch))
       :pattern "stand under the porch with ?thing")

      (Beat "bag-owner" "bag-owner" tariq.id
       "Tariq rubs the gray trim between his fingers. ‘It's my shopping bag,’ he says. ‘I keep it at home on a hook. I brought it out with me today.’ He likes that the cloth folds small when he isn't using it. ‘If we need to move it, ask me. I don't mind helping with my own things.’"
       "Tariq spoke about his cloth bag."
       :after #("warn-box")
       :pattern "ask ?thing about his bag")

      (Beat "boat-witness" "boat-witness" sacha.id
       "Sacha shows you with two fingers how the boat slid. ‘I saw the bow go first, then the whole thing turned. I thought it might come apart when it hit the wet patch.’ They smile at the memory of Tariq's surprised face. ‘The folds held. I'm glad you called before anyone took another step.’"
       "Sacha described seeing the boat slip."
       :after #("warn-box")
       :pattern "ask ?thing what they saw")

      (Beat "porch-owner" "porch-owner" farah.id
       "Farah touches the wooden post. ‘I help manage the hall,’ she says. ‘This porch is deep enough to wait under when a shower comes over.’ She looks out at Low Meadow, where the pavement has begun to darken. ‘I like to leave the entrance open. People shouldn't have to step around a box to get to the door.’"
       "Farah spoke about the hall porch."
       :after #("assess-porch")
       :pattern "ask ?thing about the hall")

      (Beat "rain-sound" "rain-sound" sacha.id
       "Sacha listens to the rain on the roof. ‘I heard it before I felt it,’ they say. ‘It was soft at first, like someone tapping a finger on a tray.’ A heavier drop lands on their sleeve. They hold the sleeve out for you to see, then shake their hand. ‘I would rather listen from a dry place.’"
       "Sacha noticed the rain and wanted shelter."
       :after #("warn-box")
       :pattern "listen to the rain with ?thing")

      (Beat "fold-story" "fold-story" tariq.id
       "Tariq makes a little triangle with his fingers. ‘That fold at the bow held when the boat fell,’ he says. ‘I thought the paper would open right out.’ He keeps his hands away from the boat. ‘Sacha can see more of it than I can. I'm not going to press it flat just to find out what's underneath.’"
       "Tariq described the fold he saw after the fall."
       :after #("lift-boat")
       :pattern "ask ?thing about the fold")

      (Beat "entrance-width" "entrance-width" farah.id
       "Farah stretches her hands apart to show the width of the entrance. ‘Two people can stand under the roof without blocking the door if they keep the middle clear,’ she says. ‘A tray needs less room than that box, but it still needs a flat place.’ She brings her hands together again. ‘Look at the space as well as the thing.’"
       "Farah described the room at the entrance."
       :after #("assess-porch")
       :pattern "ask ?thing about the entrance")

      (Beat "tray-edge" "tray-edge" tray
       "You run a finger along the empty edge of the tray. Its low lip is smooth, and the middle is broad enough for the little boat. Sacha watches and nods. ‘That edge might stop a slide on a flat floor,’ they say. ‘It didn't stop the boat when the whole tray tipped.’ The tray gives a small wooden tap."
       "You felt the tray's low edge."
       :after #("lift-boat")
       :pattern "feel the edge of ?thing")

      (Beat "box-seam" "box-seam" box
       "You trace the folded seam of the box. The box is broad enough to support the tray, but its sides leave little room beside it. Tariq watches your finger reach the corner. ‘I was looking at how much I could lift, not at what was on top,’ he says. He gives the box a careful tap instead of moving it again."
       "You followed the seam of the box."
       :after #("warn-box")
       :pattern "trace the seam of ?thing"))

    :rooms [street.id]
    :cast {tariq.id street.id farah.id street.id sacha.id street.id}
    :props {bag-fact.id tariq.id
            porch street.id
            door-edge street.id
            curb street.id
            wet-patch street.id
            box porch
            tray box
            boat tray}
    :local {porch (Entity "feature" "the dry porch" #("porch")
                    "A deep porch beside the hall entrance, with a dry floor.")
            door-edge (Entity "feature" "the entrance edge" #("entrance edge")
                        "The place just outside the porch entrance.")
            curb (Entity "feature" "the clear curb" #("curb")
                   "A clear place beside the curb, away from the entrance.")
            wet-patch (Entity "feature" "the wet patch" #("wet patch")
                        "A small wet patch on the pavement.")
            box (Entity "feature" "the broad box" #("box")
                  "A broad box with folded sides and a flat top.")
            tray (Entity "feature" "the wooden tray" #("tray")
                   "A flat wooden tray with a low raised edge.")
            boat (Entity "item" "the paper boat" #("paper boat" "boat")
                   "A small folded paper boat with a pointed bow.")}
    :fixtures [bag-fact.id porch door-edge curb wet-patch box tray boat]
    :open-holders {porch "on" door-edge "on" curb "on" wet-patch "on"
                   box "on" tray "on" bag-fact.id "in"}
    :aliases {tariq.id #("tariq") farah.id #("farah") sacha.id #("sacha")
              bag-fact.id #("bag" "cloth bag")}
    :answers {"where is tariqs bag" bag-place
              "where is the boat" boat-place
              "where is the box" box-place
              "where is the tray" tray-place
              "who is under the porch" shelter-state
              "what happened to the boat" boat-story
              "what is the plan for the boat" plan-state}
    :village v))

(setv common
  #("warn tariq about the box"
    "lift paper boat gently"
    "ask farah about the porch space"
    "clear the entrance with box"
    "discuss the dry places with tariq"))

(setv bag-route
  #("choose the bag with tariq"
    "ask tariq to open his bag"
    "shelter the boat with tariq"
    "join the porch with sacha"))

(setv tray-route
  #("choose the tray with sacha"
    "ask sacha to bring the tray"
    "settle the boat with sacha"
    "stand under the porch with tariq"))

(setv walkthroughs
  {"bag-end" (+ common bag-route)
   "tray-end" (+ common tray-route)})

(setv longer-common
  #("warn tariq about the box"
    "ask tariq about his bag"
    "ask sacha what they saw"
    "listen to the rain with sacha"
    "trace the seam of box"
    "lift paper boat gently"
    "ask tariq about the fold"
    "feel the edge of tray"
    "ask farah about the porch space"
    "ask farah about the hall"
    "ask farah about the entrance"
    "clear the entrance with box"
    "discuss the dry places with tariq"))

(setv optional-walkthroughs
  {"bag-end" (+ longer-common bag-route)
   "tray-end" (+ longer-common tray-route)})
