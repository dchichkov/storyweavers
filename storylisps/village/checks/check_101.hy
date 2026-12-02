"The Clock Lane Turn. Enid and Jemal try a winter errand with both hands warm."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [at-item connected-story])
(import storylisps.village.checks.replay [run-story-check])

(setv village (Village)
      satchel (village.fact "jemal-kade-satchel")
      jemal-hat (village.fact "jemal-kade-rain-hat")
      jemal-gloves (village.fact "jemal-kade-gloves")
      mat (village.fact "gorsewell-31-well-steps-doormat")
      needles (village.fact "enid-pike-needle-case")
      bottle (village.fact "enid-pike-water-bottle")
      enid-gloves (village.fact "enid-pike-gloves")
      enid-hat (village.fact "enid-pike-rain-hat")
      crescent (village.fact "hazel-crescent")
      clock-lane (village.fact "clock-lane")
      jemal (village.one satchel.id "owner")
      enid (village.one needles.id "owner")
      origin (village.one jemal.id "home")
      home (village.one enid.id "home")
      gorse (village.one origin.id "street")
      well (village.one home.id "street")
      whitepath (village.fact "whitepath")
      table "pike-hall-table"
      pocket "jemal-paper-pattern"
      wallet "enid-cloth-wallet"
      long-band "padded-satchel-band"
      short-loop "separate-wallet-loop"
      wall "clock-lane-waiting-wall")

(assert (= whitepath.district "gorsewell"))
(assert (= crescent.district clock-lane.district "hazelcross"))
(assert (= (get jemal.fields "role") "carpenter"))
(assert (= (get enid.fields "age") 73))
(assert (in jemal.id (enid.targets "neighbor")))
(for [[left right] [[gorse well] [gorse whitepath] [whitepath crescent] [crescent clock-lane]]]
  (assert (in right.id (left.targets "joins")))
  (assert (in left.id (right.targets "joins"))))
(for [[item owner place slot use] [[satchel jemal origin "hook" "carry"]
                                   [jemal-hat jemal origin "hook" "wear"]
                                   [jemal-gloves jemal origin "hook" "warm"]
                                   [mat home home "floor" "wipe"]
                                   [needles enid home "shelf" "store"] [bottle enid home "shelf" "drink"]
                                   [enid-gloves enid home "hook" "warm"] [enid-hat enid home "hook" "wear"]]]
  (assert (= (item.one "owner") owner.id))
  (assert (= (village.initial-placement item.id) #(place.id slot)))
  (assert (= (get item.fields "use") use)))

(defn carry-answer [world]
  (cond
    (and (= (.get world.positions long-band) satchel.id)
         (= (.get world.positions wallet) satchel.id)
         (= (.get world.positions enid.id) clock-lane.id))
      "Jemal padded the shared satchel and carries both wallets in it. He and Enid keep the same pace all the way to Clock Lane."
    (and (= (.get world.positions short-loop) wallet)
         (= (.get world.positions wallet) enid.id)
         (= (.get world.positions enid.id) wall))
      "Enid carries her own wallet on a short strap. Enid waits out of the wind at the Clock Lane wall and Jemal is meeting her there."
    True "Jemal and Enid haven't decided how to carry both jobs comfortably yet."))

(defn border-answer [world]
  (if (in "reach-the-crescent" world.story)
    "Whitepath is in Gorsewell. It joins Hazel Crescent in Hazelcross before the turn into Clock Lane."
    "Jemal hasn't crossed into Hazelcross with Enid yet."))

(setv ClockLaneTurn
  (connected-story
    "The Clock Lane Turn" origin.id
    "You're Jemal Kade. You're taking a paper pattern to a neighbor on Clock Lane. Enid promised to take her cloth wallet to the same door. She said you might as well walk together, then said you never hear her when she says she wants to stop. The wind is loud enough this morning that she may be right."
    "Make a comfortable way to carry both errands to Clock Lane and agree how to walk the last part."
    {"walk-in-step" #("one-bag-two-walkers" "At Clock Lane you nearly take the last turn at your old speed. Enid says your name once, softly. You're close enough to hear, and there is room to wait level with her.")
     "meet-at-the-wall" #("two-hands-free" "Enid reaches the wall before you. She says she took a drink before she rounded the turn and didn't hurry the last bit. You hold up your empty hand. She holds up hers. Neither of you is carrying the other person's work.")}
    #((Beat "dress-for-the-walk" "pack-the-pattern" satchel.id
        "You put the folded paper pattern in the satchel, then put your gloves and rain hat on. With the coat buttoned, the strap sits flatter than it did yesterday. You go to 31 Well Steps to see how much room Enid needs."
        "Jemal packed his pattern and wore his own gloves and hat."
        :reveal #(#(pocket satchel.id) #(satchel.id "pack") #(jemal-hat.id "pack") #(jemal-gloves.id "pack"))
        :pattern "pack the pattern in ?thing")
      (Beat "ask-about-the-stop" "listen-to-enid" enid.id
        "You wipe the wet off your shoes on Enid's mat. She has her gloves and rain hat on but her cloth wallet under one elbow. “If I take my hand out to hold this, it goes cold before the turn,” she says. She puts her closed needle case into the wallet so its contents won't jab the cloth, then takes a drink from her bottle."
        "Enid packed her needle case and explained that she wanted to keep her hands warm and free."
        :after #("dress-for-the-walk") :carry #(satchel.id)
        :reveal #(#(enid-gloves.id enid.id) #(enid-hat.id enid.id) #(needles.id wallet)
                   #(wallet enid.id) #(bottle.id enid.id) #(enid.id whitepath.id))
        :pattern "ask ?thing what makes the turn hard")
      (Beat "test-the-wind" "stop-before-the-turn" enid.id
        "On Whitepath Enid stops to push her hat down. You go on two strides before you notice. The satchel swings out as you turn back. Enid folds a wide scrap of felt over your strap while you hold it. “If both jobs go in that bag, it could sit better. If I keep mine, give me a little loop I can catch with a glove.” She cuts you a short strip from the scrap. You pocket both pieces before they blow away."
        "They tested both ways of improving the carry at Whitepath."
        :after #("ask-about-the-stop") :carry #(jemal-hat.id jemal-gloves.id)
        :reveal #(#(long-band "pack") #(short-loop "pack") #(enid.id crescent.id))
        :pattern "check the carrying straps with ?thing")
      (Beat "reach-the-crescent" "name-the-hazelcross-turn" enid.id
        "You cross from Whitepath onto Hazel Crescent. “Gorsewell behind us. Hazelcross here.” Enid turns so she can hear you without taking her hat off. Clock Lane goes off ahead. From the sheltered side of the turn, she points out a low wall where either of you could wait without standing in the wind."
        "Enid and Jemal crossed the district border and chose a sheltered meeting place on Clock Lane."
        :after #("test-the-wind") :pattern "find the clock lane turn with ?thing")
      (Beat "set-a-shared-pace" "put-both-in-one-bag" enid.id
        "Enid hands you the closed wallet. You set it beside the paper pattern and fold the wide felt band around the strap where it meets your shoulder. The weight stops pulling on one small spot. “You take both,” she says, “but walk where you can hear me. We'll take the turn when I say.”"
        "Jemal padded his satchel and Enid let him carry her wallet so they could keep the same pace."
        :after #("reach-the-crescent") :carry #(long-band) :group "last-leg"
        :reveal #(#(wallet satchel.id) #(long-band satchel.id) #(enid.id clock-lane.id))
        :pattern "share the padded satchel with ?thing")
      (Beat "walk-in-step" "stop-at-the-turn-together" enid.id
        "You come up level with Enid before you pass the turn. She tucks one glove into the other hand for a moment and steers you round with her elbow. There is nothing to pick up or pass across when you stop."
        "Jemal and Enid reached Clock Lane together carrying the shared satchel."
        :after #("set-a-shared-pace") :carry #(satchel.id) :pattern "finish the walk beside ?thing")
      (Beat "make-the-small-loop" "attach-the-own-strap" enid.id
        "“Keep yours with you,” you say. “We can meet by the wall.” Enid threads the short cloth loop through the tab on her wallet and keeps it against her coat. She can catch the loop in a glove and let the wallet rest against her without holding it under her elbow. “You don't have to wait at the turn for me,” she says. “I'll be there when I get there.”"
        "Enid added a glove-sized loop to her own wallet and chose a sheltered rendezvous."
        :after #("reach-the-crescent") :carry #(short-loop) :group "last-leg"
        :reveal #(#(short-loop wallet) #(enid.id wall))
        :pattern "make the short loop for ?thing")
      (Beat "meet-at-the-wall" "rejoin-enid" wall
        "You take the last stretch at your own stride and stop at the wall she pointed out. Enid shifts over. Her wallet rests on its loop against her coat and your satchel hasn't had to carry more than the pattern. You have time to knock on the door together."
        "Jemal met Enid at the sheltered Clock Lane wall after each carried their own work."
        :after #("make-the-small-loop") :pattern "meet enid at ?thing"))
    :rooms [origin.id gorse.id well.id home.id whitepath.id crescent.id clock-lane.id]
    :cast {enid.id home.id}
    :props {satchel.id None jemal-hat.id None jemal-gloves.id None mat.id None needles.id None
            bottle.id None enid-gloves.id None enid-hat.id None table home.id pocket origin.id wallet table
            long-band None short-loop None wall clock-lane.id}
    :local {table (Entity "feature" "Enid's hall table" #("table") "It gives her a dry place to pack her wallet.")
            pocket (Entity "item" "Jemal's paper pattern" #("pattern") "It folds neatly under the strap.")
            wallet (Entity "item" "Enid's cloth wallet" #("wallet") "Its tab can take a short loop.")
            long-band (Entity "item" "the felt shoulder band" #("band") "Wide enough to pad the satchel strap.")
            short-loop (Entity "item" "the short broad loop" #("loop") "Big enough for a gloved finger.")
            wall (Entity "feature" "the low sheltered wall" #("wall") "There's room in the lee for two people to stand.")}
    :open-holders {table "on" satchel.id "in" wallet "in" wall "on"}
    :fixtures [satchel.id jemal-hat.id jemal-gloves.id mat.id needles.id bottle.id enid-gloves.id enid-hat.id
               pocket wallet long-band short-loop]
    :details {home.id "Enid is expecting you inside 31 Well Steps."
              whitepath.id "Whitepath bends toward the district boundary."
              crescent.id "Hazel Crescent is on the Hazelcross side of the border."
              clock-lane.id "At the turn into Clock Lane there's a low wall out of the direct wind."}
    :answers {"how are jemal and enid carrying things" carry-answer
              "where is the border" border-answer
              "where is the needle case" (fn [world] (at-item world needles.id))
              "where is enid's wallet" (fn [world] (at-item world wallet))}
    :village village))

(when (= __name__ "__main__")
  (run-story-check ClockLaneTurn
    {"walk-in-step" [["How are Jemal and Enid carrying things?" "padded the shared satchel"]
                     ["Where is the border?" "Hazel Crescent in Hazelcross"]
                     ["Where is the needle case?" "in Enid's cloth wallet"]
                     ["Where is Enid's wallet?" "in Jemal's satchel"]]
     "meet-at-the-wall" [["How are Jemal and Enid carrying things?" "her own wallet on a short strap"]
                        ["Where is the border?" "Whitepath is in Gorsewell"]
                        ["Where is the needle case?" "in Enid's cloth wallet"]
                        ["Where is Enid's wallet?" "Enid Pike has Enid's cloth wallet"]]}))
