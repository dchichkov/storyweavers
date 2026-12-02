"The Game with a Quiet End. Suri makes a finish you can see."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [at-item connected-story])
(import storylisps.village.checks.replay [run-story-check])

(setv village (Village)
      book (village.fact "arno-noel-notebook")
      rope (village.fact "suri-noel-jump-rope")
      bottle (village.fact "suri-noel-water-bottle")
      bag (village.fact "suri-noel-cloth-bag")
      satchel (village.fact "suri-noel-satchel")
      dandy (village.fact "primrose-dandy")
      hay (village.fact "primrose-dandy-hay-basket")
      holly (village.fact "primrose-holly")
      cup (village.fact "primrose-holly-seed-cup")
      mat (village.fact "primrose-23-low-meadow-doormat")
      arno (village.one book.id "owner")
      suri (village.one rope.id "owner")
      sacha (village.one suri.id "parent")
      farah (village.one hay.id "owner")
      origin (village.one suri.id "home")
      home (village.one mat.id "kept-at")
      primrose (village.one origin.id "street")
      meadow (village.one home.id "street")
      hutch "dandy-hutch"
      perch "holly-perch"
      shelf "farah-hay-basket-shelf"
      feeding "holly-seed-cup-mat"
      bench "farah-low-garden-bench"
      skipping "soft-skipping-space"
      caller "quiet-finish-stone"
      path "still-rope-path"
      finish "cloth-bag-circle"
      signal-rule "suri-signal-game-note"
      walking-rule "suri-walking-game-note")

(assert (= (get suri.fields "age") 3))
(assert (= (get arno.fields "age") 10))
(assert (= (suri.one "sibling") arno.id))
(assert (= (arno.one "parent") sacha.id))
(assert (= (get dandy.fields "species") "rabbit"))
(assert (= (get holly.fields "species") "canary"))
(assert (= (dandy.one "owner") (holly.one "owner") farah.id))
(assert (= (dandy.one "home") (holly.one "home") (farah.one "home") home.id))
(assert (= (hay.one "used-with") dandy.id))
(assert (= (cup.one "used-with") holly.id))
(assert (in farah.id (sacha.targets "neighbor")))
(assert (in meadow.id (primrose.targets "joins")))
(for [[item owner place slot use] [[book arno origin "desk" "record"] [rope suri origin "hook" "skip"]
                                   [bottle suri origin "shelf" "drink"] [bag suri origin "hook" "shop"]
                                   [satchel suri origin "hook" "carry"] [hay farah home "shelf" "feed"]
                                   [cup farah home "feeding-mat" "feed"] [mat home home "floor" "wipe"]]]
  (assert (= (item.one "owner") owner.id))
  (assert (= (village.initial-placement item.id) #(place.id slot)))
  (assert (= (get item.fields "use") use)))

(defn game-answer [world]
  (cond
    (and (= (.get world.positions rope.id) skipping)
         (= (.get world.positions bag.id) caller)
         (= (.get world.positions signal-rule) book.id))
      "Suri signalled the finish with her cloth bag. Arno skipped in the soft space and stopped when she lowered it."
    (and (= (.get world.positions rope.id) path)
         (= (.get world.positions bag.id) finish)
         (= (.get world.positions walking-rule) book.id))
      "Suri walked beside the still rope and finished by setting her bag in the circle. Arno took the next turn under the same rule."
    True "The children haven't settled a quiet finish yet."))

(defn care-answer [world]
  (if (and (= (.get world.positions dandy.id) hutch)
           (= (.get world.positions holly.id) perch)
           (= (.get world.positions hay.id) shelf)
           (= (.get world.positions cup.id) feeding)
           (= (.get world.positions mat.id) home.id))
    "Farah fed Dandy at the hutch and filled Holly's seed cup. The basket and cup are back in their separate places."
    "Farah hasn't finished both feeding jobs yet."))

(setv GameWithAQuietEnd
  (connected-story
    "The Game with a Quiet End" origin.id
    "You're Suri Noel. You want to bring your skipping rope when you go with Sacha to see Farah. Arno draws a place to stop in his notebook. You put your finger on it and say “Bang.” Arno puts his pencil down. “Let's ask where we can finish. That might be the loudest bit.”"
    "Play a rope game with Arno without crowding Dandy and Holly's feeding places."
    {"give-the-finish-signal" #("suri-gets-to-stop-it" "You lift your bag once more, then change your mind and bring it down halfway. Arno stops in the middle of a little step. “I saw that,” he says. You know he was looking at you.")
     "walk-it-to-the-circle" #("a-finish-you-put-down" "You set your bag down and take both hands off it. The little handles fall inward. Arno waits for you to take a bow before he picks it up for his turn.")}
    #((Beat "pack-the-quiet-game" "bring-arno-and-the-rope" arno.id
        "Arno holds the notebook up while you coil the rope into your cloth bag. You take a drink, screw the cap back on with Sacha's help, and put the bottle in your satchel. Arno brings his notebook to write down how the turn finishes. Sacha takes both of you over to Low Meadow."
        "Suri put the rope and bottle in different bags and Arno brought his notebook."
        :reveal #(#(rope.id bag.id) #(bottle.id satchel.id) #(bag.id "pack") #(satchel.id "pack")
                   #(book.id arno.id) #(arno.id home.id) #(sacha.id home.id))
        :pattern "get the rope game ready with ?thing")
      (Beat "give-dandy-his-hay" "ask-where-the-rabbit-eats" farah.id
        "At Farah's door you wipe your shoes on the mat and hold the cloth bag close instead of dropping it. Farah carries the hay basket to Dandy's hutch. The rabbit pulls one strand in. “This is where Dandy needs the ground quiet,” Farah says. They take the basket back to the shelf before you open your bag."
        "Farah used Dandy's own basket to feed it away from the game."
        :after #("pack-the-quiet-game") :carry #(bag.id)
        :reveal #(#(dandy.id hutch) #(hay.id shelf)) :pattern "ask ?thing where dandy has its hay")
      (Beat "fill-hollys-cup" "see-the-bird-side" farah.id
        "Farah goes to the other corner for Holly. They fill the canary's seed cup and put it back on the little feeding mat. Holly hops to its perch. You hear a thin note. “I want that,” you say. Farah opens the garden side so the noise of your turn won't be next to Holly's cage."
        "Farah handled Holly's seed cup separately and opened space away from the bird."
        :after #("give-dandy-his-hay")
        :reveal #(#(holly.id perch) #(cup.id feeding)) :pattern "ask ?thing where holly can sing")
      (Beat "try-a-loud-finish" "compare-two-quiet-finishes" arno.id
        "You take the rope out. One handle knocks against the hard step. Arno puts his hand under it before you try again. “You could let me skip over there while you stop me with the bag. Or put the rope down so it stays there. We can both walk beside it and finish without a hop.” You put your satchel on the bench where the bottle won't fall out."
        "Arno and Suri compared a visual signal with a different game that leaves the rope still."
        :after #("fill-hollys-cup") :carry #(bag.id satchel.id)
        :reveal #(#(rope.id bench) #(satchel.id bench))
        :pattern "try the finish with ?thing")
      (Beat "agree-to-call-the-finish" "set-the-bag-signal" arno.id
        "“I do stop.” You stand by the flat stone and hold your cloth bag up. Sacha takes one little step back to give you room. Arno carries the rope to the softer side. He opens the notebook once to draw the bag up high for GO and down low for STOP."
        "Suri took the signal role and Arno set the moving rope on the soft side."
        :after #("try-a-loud-finish") :group "quiet-game"
        :reveal #(#(rope.id skipping) #(bag.id caller)) :pattern "show the quiet signal to ?thing")
      (Beat "give-the-finish-signal" "call-the-stop-without-shouting" arno.id
        "Arno makes two slow skips while your bag is up. You put it down before you say anything. His third skip waits. Farah watches the space where the rope lands. It goes down soft, far from both feeding corners. Arno writes your first stop in the notebook."
        "Suri actually gave the finish signal without a stomp or shout."
        :after #("agree-to-call-the-finish")
        :reveal #(#(signal-rule book.id)) :pattern "finish the skip with ?thing")
      (Beat "set-up-the-walking-rule" "keep-the-rope-still" arno.id
        "“I go.” You help Arno lay the rope flat with a curve at the end. He puts his finger on the place just beside it. “Walk here. Put your bag in the circle when you get there.” Farah holds one handle still while Sacha shows you where to plant your first foot."
        "Suri chose a walking game with a still rope and a cloth bag finish."
        :after #("try-a-loud-finish") :group "quiet-game"
        :reveal #(#(rope.id path)) :pattern "make the rope path with ?thing")
      (Beat "walk-it-to-the-circle" "take-the-soft-finish" finish
        "You carry the empty bag beside the rope, one foot and then the other. In the circle you sink down and let the bag touch first. Arno picks it up and takes the same walk. He puts a circle in the book to remember what your hands did at the finish."
        "Suri and Arno both played the changed walking rule and used the bag to end a turn softly."
        :after #("set-up-the-walking-rule") :carry #(bag.id)
        :reveal #(#(bag.id finish) #(walking-rule book.id)) :pattern "set the bag down in ?thing"))
    :rooms [origin.id primrose.id meadow.id home.id]
    :cast {sacha.id origin.id arno.id origin.id farah.id home.id dandy.id home.id holly.id home.id}
    :props {book.id None rope.id None bottle.id None bag.id None satchel.id None hay.id shelf cup.id feeding mat.id None
            hutch home.id perch home.id shelf home.id feeding home.id bench home.id skipping home.id caller home.id
            path home.id finish home.id signal-rule None walking-rule None}
    :local {hutch (Entity "feature" "Dandy's hutch" #("hutch") "The rabbit can pull hay through from inside.")
            perch (Entity "feature" "Holly's perch" #("perch") "The canary can hop up here after feeding.")
            shelf (Entity "feature" "the hay basket shelf" #("shelf") "Farah puts the hay basket back here.")
            feeding (Entity "feature" "the seed cup mat" #("seed mat") "The seed cup is kept by itself here.")
            bench (Entity "feature" "the low garden bench" #("bench") "Suri's satchel can rest here upright.")
            skipping (Entity "feature" "the soft skipping space" #("space") "The rope will hit soft ground here.")
            caller (Entity "feature" "the flat signal stone" #("stone") "Arno can see the bag go down from here.")
            path (Entity "feature" "the still rope path" #("path") "One person can walk beside the curve.")
            finish (Entity "feature" "the finish circle" #("circle") "The cloth bag can end a turn here.")
            signal-rule (Entity "item" "the bag signal in the notebook" #("signal") "The bag goes down to finish.")
            walking-rule (Entity "item" "the circle in the notebook" #("drawing") "Set the bag down to finish.")}
    :open-holders {hutch "in" perch "on" shelf "on" feeding "on" bench "on" skipping "on" caller "on"
                   path "on" finish "in" bag.id "in" satchel.id "in" book.id "in"}
    :fixtures [book.id rope.id bottle.id bag.id satchel.id hay.id cup.id mat.id signal-rule walking-rule]
    :details {home.id "Farah has invited you in at 23 Low Meadow. The feeding corners stay separate from the game."}
    :answers {"how did the game finish" game-answer
              "have dandy and holly been fed" care-answer
              "where is the rope" (fn [world] (at-item world rope.id))
              "where is suri's bottle" (fn [world] (at-item world bottle.id))}
    :village village))

(when (= __name__ "__main__")
  (run-story-check GameWithAQuietEnd
    {"give-the-finish-signal" [["How did the game finish?" "Suri signalled the finish"]
                               ["Have Dandy and Holly been fed?" "Farah fed Dandy at the hutch and filled Holly's seed cup"]
                               ["Where is the rope?" "on the soft skipping space"]
                               ["Where is Suri's bottle?" "in Suri's satchel"]]
     "walk-it-to-the-circle" [["How did the game finish?" "Suri walked beside the still rope"]
                             ["Have Dandy and Holly been fed?" "back in their separate places"]
                             ["Where is the rope?" "on the still rope path"]
                             ["Where is Suri's bottle?" "in Suri's satchel"]]}))
