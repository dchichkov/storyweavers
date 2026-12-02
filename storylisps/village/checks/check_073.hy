"The Names on the Walk. Lena tests a way to remember the Fernwick streets."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [at-item connected-story])
(import storylisps.village.checks.replay [run-story-check])

(setv village (Village)
      fern (village.fact "fern-road")
      cress (village.fact "cress-lane")
      brae (village.fact "school-brae")
      hill (village.fact "bracken-hill")
      amin (village.fact "fernwick-21-fern-road")
      hal (village.fact "hal-amin")
      lena (village.fact "lena-amin")
      ivy (village.fact "ivy-amin")
      flint (village.fact "fernwick-23-cress-lane")
      sam (village.fact "sam-flint")
      gravel (village.fact "gravel-cross")
      amin-table "amin-hall-table"
      flint-table "flint-door-table"
      first-card "fernwick-four-corners-card"
      second-card "fernwick-spare-corners-card")

(assert (= fern.district cress.district brae.district hill.district "fernwick"))
(assert (= gravel.district "eastgate"))
(assert (= (amin.one "street") fern.id))
(assert (= (flint.one "street") cress.id))
(assert (= (get hal.fields "role") "librarian"))
(assert (= (get sam.fields "role") "mechanic"))
(assert (= (get lena.fields "age") 10))
(assert (= (get ivy.fields "age") 4))
(assert (= (lena.one "parent") (ivy.one "parent") hal.id))
(assert (= (lena.one "sibling") ivy.id))
(assert (= (lena.one "home") (ivy.one "home") (hal.one "home") amin.id))
(assert (= (sam.one "home") flint.id))
(assert (in sam.id (hal.targets "neighbor")))
(for [[near next-road] [[gravel fern] [fern cress] [cress brae] [brae hill] [hill fern]]]
  (assert (in next-road.id (near.targets "joins")))
  (assert (in near.id (next-road.targets "joins"))))

(defn game-answer [world]
  (cond
    (= (.get world.positions first-card) ivy.id)
      "Ivy led the loop with Hal alongside. She has the card at 21 Fern Road and can start from either side now."
    (= (.get world.positions first-card) amin-table)
      "There's one set of the game on the table at 21 Fern Road and a second on the table at 23 Cress Lane."
    True "Lena is still trying out the names and the four signs."))

(defn border-answer [world]
  (if (in "name-the-border" world.story)
    (+ gravel.name " is in Eastgate. It joins " fern.name ", which is in Fernwick.")
    "Lena hasn't asked Hal about the district line yet."))

(setv NamesOnTheWalk
  (connected-story
    "The Names on the Walk" gravel.id
    "You're Lena Amin. Where Gravel Cross meets Fern Road, Ivy asks when she'll see the line. She remembers Hal saying this was the edge of Eastgate. You say there isn't a line painted on the ground. She looks down again, in case there might be a very thin one."
    "Help Ivy learn the four Fernwick names by sound and make a game she can lead."
    {"leave-the-home-game" #("four-corners-on-the-table" "Ivy gets as far as the last name, then asks Hal to start again where he is sitting. This time she gives him the wrong corner on purpose. He says it twice before he sees her smile.")
     "finish-the-loop" #("the-guide-is-four" "At 21 Fern Road Ivy lets go of Hal's hand long enough to turn the card the other way up. “Now start from where we are,” she says. You start to answer, and she covers your mouth with the card. It's her turn.")}
    #((Beat "name-the-border" "ask-where-fernwick-starts" hal.id
        "Hal points from the end of Gravel Cross to the Fern Road sign. “Eastgate this side, Fernwick as soon as we're on Fern Road.” Ivy asks whether you can hear the difference. You say FERN twice. She puts her fingers out like flat leaves. Maybe that would do for a start."
        "Lena and Ivy found the Eastgate boundary with Hal and gave Fern Road a sign they could make by hand."
        :reveal #(#(hal.id amin.id) #(ivy.id amin.id)) :pattern "ask ?thing where fernwick starts")
      (Beat "make-the-first-card" "find-the-four-signs" ivy.id
        "At home you deal four scraps onto the hall table. You give Fern Road a flat leaf and Cress Lane two steps up. For School Brae Ivy draws a gate. You start to put another leaf on Bracken Hill, then draw it half closed like a curled fist so the two won't come out the same."
        "Lena and Ivy made a game card with four signs for real streets."
        :after #("name-the-border") :reveal #(#(first-card "pack")) :pattern "make four street signs with ?thing")
      (Beat "test-the-corners" "ask-for-a-turn" sam.id
        "Sam wipes their fingers on a rag at 23 Cress Lane and leans down for a look. “If you get to School Brae, can I tell you to go straight back to Fern Road?” “You have to say Bracken Hill or Cress Lane in between,” you say. Sam draws a second set of marks on a clean card. “Then it works even if we start at my door.” Hal and Ivy arrive just in time to try that one."
        "Sam checked that the game followed real turns and made a second card for Cress Lane."
        :after #("make-the-first-card") :carry #(first-card)
        :reveal #(#(second-card flint-table) #(ivy.id flint.id) #(hal.id flint.id))
        :pattern "ask ?thing to try the four corners")
      (Beat "ask-for-the-home-game" "choose-the-table-game" sam.id
        "“Could you start the game at your door when somebody stops by?” Sam sets their copy where a visitor can reach it. From the hall, Ivy calls out CRESS LANE as if she's answering a doorbell. Then she points her whole arm the way you should go if you want to get back to Fern Road."
        "Sam kept one card at 23 Cress Lane and agreed to start an indoor round there."
        :after #("test-the-corners") :group "game-choice"
        :reveal #(#(hal.id amin.id) #(ivy.id amin.id))
        :pattern "ask ?thing to keep a game at home")
      (Beat "leave-the-home-game" "set-the-second-game" amin-table
        "You put your card down on the hall table at home and let Ivy point to a mark with her eyes closed. Hal starts the round from her gate. “If we're at School Brae, where to next?” There is a pause while Ivy curls her fingers into a fist. She says Bracken Hill before either of you has time to help."
        "Lena left the other card at 21 Fern Road so Ivy could lead a game from home."
        :after #("ask-for-the-home-game") :carry #(first-card)
        :reveal #(#(first-card amin-table))
        :pattern "set the game card on ?thing")
      (Beat "choose-a-walk" "arrange-the-loop" hal.id
        "“Can Ivy try it with her feet?” you ask. Hal promises to walk beside her, and Sam waves the second card from the doorway. Ivy takes the Cress Lane side first. “Steps up,” she tells you, bending her knees while Hal waits for you to catch up."
        "Hal joined Ivy for a supervised trial from Cress Lane to School Brae and Bracken Hill."
        :after #("test-the-corners") :group "game-choice"
        :reveal #(#(hal.id brae.id) #(ivy.id brae.id))
        :pattern "ask ?thing to walk the loop")
      (Beat "turn-at-the-gate" "call-the-next-turn" ivy.id
        "At School Brae you nearly give Ivy the name. She touches the gate mark on your card and says, “I found this one. Now this one,” curling her fist. Hal walks with her toward Bracken Hill as you follow with the card."
        "Ivy chose the Bracken Hill turn instead of guessing a shortcut."
        :after #("choose-a-walk") :carry #(first-card)
        :reveal #(#(ivy.id hill.id) #(hal.id hill.id))
        :pattern "ask ?thing for the next turn")
      (Beat "take-the-fern-turn" "follow-ivy-home" ivy.id
        "Ivy looks at the card on Bracken Hill, then puts both hands out leaf-flat. “Fern next.” You ask what happens if you keep going. She says home, because this time she knows which side of Fern Road you mean. Hal goes with her to number 21."
        "Ivy led the last turn from Bracken Hill to Fern Road and 21 Fern Road."
        :after #("turn-at-the-gate") :reveal #(#(hal.id amin.id) #(ivy.id amin.id))
        :pattern "ask ?thing to find fern road again")
      (Beat "finish-the-loop" "give-ivy-her-card" ivy.id
        "You hand back the card. Ivy walks into the hall showing Hal the gate, the leaf, and the curled fist in the wrong order. When he pretends to head for the door, she blocks him. “I'm just telling them to you. I'm not taking you out again.”"
        "Lena gave Ivy the card after Ivy led the real loop."
        :after #("take-the-fern-turn") :carry #(first-card)
        :reveal #(#(first-card ivy.id))
        :pattern "give ?thing the loop card"))
    :rooms [gravel.id fern.id cress.id brae.id hill.id amin.id flint.id]
    :cast {hal.id gravel.id ivy.id gravel.id sam.id flint.id}
    :props {amin-table amin.id flint-table flint.id first-card None second-card None}
    :local {amin-table (Entity "feature" "the Amin hall table" #("table") "You can reach it as soon as you come in.")
            flint-table (Entity "feature" "the Flint door table" #("table") "Sam leaves things here for people who knock.")
            first-card (Entity "item" "Ivy's game card" #("card") "A flat leaf, two steps, a gate, and a curled fist.")
            second-card (Entity "item" "Sam's game card" #("card") "The same four signs, starting from Cress Lane.")}
    :open-holders {amin-table "on" flint-table "on"}
    :fixtures [first-card second-card]
    :details {gravel.id "Gravel Cross is still in Eastgate. Fern Road is just ahead."
              fern.id "Fern Road joins Cress Lane and Bracken Hill. The Amin home is number 21."
              cress.id "Cress Lane runs past number 23 and turns up toward School Brae."
              brae.id "School Brae meets Cress Lane on one side and Bracken Hill on the other."
              hill.id "From Bracken Hill you can take Fern Road back to number 21."
              flint.id "Sam has asked you in at number 23 for a look at the game."}
    :answers {"where is the street names game" game-answer
              "where does eastgate meet fernwick" border-answer
              "where is sam's card" (fn [world] (at-item world second-card))
              "where is ivy" (fn [world] (at-item world ivy.id))}
    :village village))

(when (= __name__ "__main__")
  (run-story-check NamesOnTheWalk
    {"leave-the-home-game" [["Where is the street names game?" "a second on the table at 23 Cress Lane"]
                            ["Where does Eastgate meet Fernwick?" "Gravel Cross is in Eastgate"]
                            ["Where is Sam's card?" "on the Flint door table"]]
     "finish-the-loop" [["Where is the street names game?" "Ivy led the loop with Hal alongside"]
                        ["Where does Eastgate meet Fernwick?" "Fern Road, which is in Fernwick"]
                        ["Where is Ivy?" "at 21 Fern Road"]]}))
