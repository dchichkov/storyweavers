"The First Dock Note. Rosa and Fia decide what a new visitor needs to notice."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [at-item connected-story])
(import storylisps.village.checks.replay [run-story-check])

(setv village (Village)
      tin (village.fact "rosa-dale-pocket-tin")
      bottle (village.fact "rosa-dale-water-bottle")
      king (village.fact "kingfisher-way")
      leat (village.fact "leat-road")
      willow (village.fact "willow-run")
      dock (village.fact "dock-end")
      saab-home (village.fact "kingfisher-21-kingfisher-way")
      beni (village.fact "beni-saab")
      salma (village.fact "salma-saab")
      fia (village.fact "fia-saab")
      rosa (village.one tin.id "owner")
      home (village.one rosa.id "home")
      clock (village.one home.id "street")
      crescent (village.fact "hazel-crescent")
      cross (village.fact "cross-piece")
      period "spring-afternoon"
      border "cross-piece-kingfisher-corner"
      stones "leat-road-paving"
      toe "willow-run-verge"
      hedge "dock-end-hedge"
      shelf "saab-door-shelf"
      draft "first-blank-dock-note"
      turnout "fia-surface-instructions"
      noticing "fia-noticing-list")

(assert (= (village.initial-placement tin.id) #(home.id "shelf")))
(assert (= (village.initial-placement bottle.id) #(home.id "shelf")))
(assert (= (bottle.one "owner") rosa.id))
(assert (= (set (fia.targets "parent")) #{beni.id salma.id}))
(assert (= (saab-home.one "street") king.id))
(for [person [beni salma fia]]
  (assert (= (person.one "home") saab-home.id)))
(for [[from to] [[clock crescent] [crescent cross] [cross king] [king leat]
                 [leat willow] [willow dock] [dock king]]]
  (assert (in to.id (from.targets "joins"))))
(assert (!= cross.district king.district))

(defn dock-answer [world]
  (cond
    (and (= (.get world.positions turnout) shelf) (= (.get world.positions beni.id) saab-home.id)
         (in "check-benis-return" world.story))
      "Beni followed Fia's note alone. It uses the change of paving to tell him which turn to take."
    (and (= (.get world.positions noticing) fia.id) (= (.get world.positions salma.id) saab-home.id)
         (in "bring-the-noticing-walk-home" world.story))
      "Fia led the return with Salma and paused to help her spot the hedge and the change underfoot."
    True "You haven't chosen how to pass Fia's route to someone else."))

(defn circuit-answer [world]
  (if (in "get-to-dock-end" world.story)
    "Kingfisher Way, Leat Road, Willow Run and Dock End. Dock End joins Kingfisher Way again."
    "You haven't reached Dock End from Willow Run yet."))

(setv FirstDockNote
  (connected-story
    "The First Dock Note" home.id
    "You're Rosa Dale. The next time you walk to the Saabs' with someone who doesn't know the way, you'd like to have one good thing to tell them about each turn. Fia says she can tell where she is while she's looking at the road. Her dad has asked if she can manage without saying there. If you bring a blank card, she says she'll show you."
    "Walk Fia's four streets and test how one other person can use what she notices."
    {"check-benis-return" #("a-note-you-can-follow-alone" "Beni taps the first turn with one finger and the second with another. Fia leaves the card where he won't have to ask her next time. She doesn't take her eyes off him while he reads it.")
     "bring-the-noticing-walk-home" #("a-walk-you-can-pass-on" "Salma says the list could have room for another person's answer. Fia keeps it open a little wider when she takes it in. You can hear them adding a line as the door swings shut.")}
    #((Beat "bring-a-blank-and-water" "pack-one-dock-card" tin.id
        (+ "You put a blank card in your " (tin.attribute "hue" period) " tin. The "
           (bottle.attribute "base" period) " bottle goes alongside it. You turn the two things once in your hands before you go. "
           "It's a small space for four streets. Fia says you only need to leave room for what you notice.")
        "Rosa took her water bottle and sheltered a blank card in the pocket tin."
        :reveal #(#(tin.id "pack") #(bottle.id "pack") #(draft tin.id))
        :pattern "pack a blank card in ?thing")
      (Beat "cross-into-kingfisher" "find-the-change-of-name" border
        "You follow Cross Piece up to the turn into Kingfisher Way. There's no need to cross into the next yard. You use the two names out loud, once as you leave one street and again as you reach the other. It helps to have two places where the same corner is named."
        "Rosa crossed from Hazelcross by the Cross Piece–Kingfisher Way connection."
        :after #("bring-a-blank-and-water") :pattern "find the new district at ?thing")
      (Beat "listen-at-number-21" "ask-the-saabs-for-two-ideas" fia.id
        "At 21 Kingfisher Way, Beni wants a note he can follow without anybody saying look over there. Salma wants to know why Fia stops where she does. Fia asks you to do the first lap with her. Beni and Salma will meet you at Dock End by the direct way in case you want to try both ideas."
        "Fia agreed to guide the first loop and her parents made plans to meet near Dock End."
        :after #("cross-into-kingfisher")
        :reveal #(#(fia.id leat.id) #(beni.id dock.id) #(salma.id dock.id))
        :pattern "ask ?thing what the other walkers need")
      (Beat "find-the-leat-surface" "notice-where-the-surface-changes" stones
        (+ "Fia points out that the " (leat.attribute "surface" period) " under your shoes starts where you leave Kingfisher Way. "
           "Farther round, the path bends again without changing streets. You ask her which notice you could write on a tiny card. "
           "“Leave out the bend,” she says. “That's not where you're turning.”")
        "Rosa and Fia looked for the surface change and rejected a bend as an ambiguous cue."
        :after #("listen-at-number-21") :reveal #(#(fia.id willow.id))
        :pattern "tell one turn from another at ?thing")
      (Beat "find-the-willow-verge" "keep-the-next-name" toe
        (+ "There is " (willow.attribute "verge" period) " at the edge of Willow Run. Fia steps aside so someone can pass before she says the name. "
           "“I stop here because you can wait without being in somebody's way,” she says. You didn't ask her why she stopped the first time. You write that part down as well.")
        "Fia identified a sensible pause on the route and Rosa recorded why it helped."
        :after #("find-the-leat-surface") :reveal #(#(fia.id dock.id))
        :pattern "find a place to pause by ?thing")
      (Beat "get-to-dock-end" "finish-the-loop-notes" hedge
        (+ "Dock End has a " (dock.attribute "verge" period) " along the side where Fia asks you to stop. "
           "You drink, turn the card over and say the four streets back to her. She shows you the way the last one goes straight back into Kingfisher Way. "
           "Beni and Salma come round the last corner from the other side.")
        "Rosa and Fia reached Dock End and identified the final connection back to Kingfisher Way."
        :after #("find-the-willow-verge") :carry #(tin.id bottle.id) :pattern "finish the circuit at ?thing")
      (Beat "make-the-self-guided-card" "give-beni-the-plain-directions" beni.id
        "Fia copies the draft onto her card. She shortens the line about the hedge and writes the word paving where Beni's thumb won't cover it. He asks you to leave ahead of him. When he gets to the turn from Dock End he wants to find it on his own. Salma and Fia wait at the hedge while you go round."
        "Fia gave Beni a short surface-based note and left him to test it independently."
        :after #("get-to-dock-end") :group "kind-of-note"
        :reveal #(#(turnout beni.id) #(beni.id saab-home.id)) :pattern "offer the short written directions to ?thing")
      (Beat "check-benis-return" "compare-his-turn-at-home" beni.id
        "At the Saabs' door Beni hands the note back, folded once along the middle. The line about reaching Kingfisher Way was the one he kept on the outside. He asks if you can leave it on the door shelf for whoever comes next. Fia and Salma come in as you put it there with that line still showing."
        "Beni completed the return using Fia's written note and left it accessible for the next guest."
        :after #("make-the-self-guided-card")
        :reveal #(#(turnout shelf) #(fia.id saab-home.id) #(salma.id saab-home.id)) :pattern "check the note worked with ?thing")
      (Beat "give-fia-the-noticing-list" "offer-a-guided-return" salma.id
        "You copy the street names onto Fia’s card, leaving a half-line after each one, and give it to her. She asks Salma to tell her what she notices before Fia says her own clue. Salma feels along the hedge without taking any leaves and describes the gap she would stop at. Fia has enough room to add it."
        "Fia kept an open list, asking Salma to add an observation before hearing her cue."
        :after #("get-to-dock-end") :group "kind-of-note"
        :reveal #(#(noticing fia.id) #(fia.id king.id) #(salma.id king.id) #(beni.id saab-home.id))
        :pattern "try a noticing walk with ?thing")
      (Beat "test-the-last-name-together" "compare-the-last-surface" fia.id
        "On Kingfisher Way Fia lets Salma describe the change under her heel before saying the street name. Salma gives it back and asks whether they've left anybody out of the note. Fia says you get the last space. You choose the corner where she told you not to write down the bend."
        "Fia used the return leg to collect a fresh observation from each walker."
        :after #("give-fia-the-noticing-list")
        :reveal #(#(fia.id saab-home.id) #(salma.id saab-home.id)) :pattern "try the last turn with ?thing")
      (Beat "bring-the-noticing-walk-home" "save-fias-live-guide" fia.id
        "At number 21, Fia keeps hold of the list. “I can come next time and see what the next person puts here,” she says. She points to the blank place under the last name. Salma asks her to save the last line for someone who hasn't walked it yet."
        "Fia kept the live guide and agreed to lead another noticing walk."
        :after #("test-the-last-name-together") :pattern "save a space for another walker with ?thing"))
    :rooms [home.id clock.id crescent.id cross.id king.id leat.id willow.id dock.id saab-home.id]
    :cast {beni.id saab-home.id salma.id saab-home.id fia.id saab-home.id}
    :props {tin.id None bottle.id None border king.id stones leat.id toe willow.id hedge dock.id
            shelf saab-home.id draft None turnout None noticing None}
    :local {border (Entity "feature" "the corner into Kingfisher Way" #("corner") "Both districts meet on this street corner.")
            stones (Entity "feature" "the Leat Road paving" #("paving") "The new surface begins before a bend.")
            toe (Entity "feature" "the Willow Run verge" #("verge") "Someone can wait beside the verge without blocking the way.")
            hedge (Entity "feature" "the Dock End hedge" #("hedge") "The hedge runs up to the return toward Kingfisher Way.")
            shelf (Entity "feature" "the Saabs' door shelf" #("shelf") "Visitors can see a note with a street name on it.")
            draft (Entity "item" "the blank dock card" #("blank card") "Just enough space for four names.")
            turnout (Entity "item" "the written directions" #("directions") "Street names and a change from paving at the last turn.")
            noticing (Entity "item" "the noticing list" #("list") "Four street names, observations, and room for another one.")}
    :aliases {beni.id #("beni") salma.id #("salma") fia.id #("fia")}
    :details {saab-home.id "At 21 Kingfisher Way, the Saabs have invited Rosa to the doorstep."}
    :fixtures [tin.id bottle.id draft turnout noticing]
    :open-holders {tin.id "in" shelf "on"}
    :answers {"how did we pass on the route" dock-answer
              "what streets make up the loop" circuit-answer
              "where is the bottle" (fn [world] (at-item world bottle.id))}
    :village village))

(when (= __name__ "__main__")
  (run-story-check FirstDockNote
    {"check-benis-return" [["How did we pass on the route?" "Beni followed Fia's note alone"]
                            ["What streets make up the loop?" "Dock End joins Kingfisher Way again"]
                            ["Where is the bottle?" "You're carrying"]]
     "bring-the-noticing-walk-home" [["How did we pass on the route?" "Fia led the return with Salma"]
                                    ["What streets make up the loop?" "Leat Road, Willow Run and Dock End"]
                                    ["Where is the bottle?" "You're carrying"]]}))
