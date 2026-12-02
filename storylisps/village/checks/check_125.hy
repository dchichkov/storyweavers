"The Line Fia Kept. Fia and Rami compare a bag's path with the path of someone's feet."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [at-item connected-story])
(import storylisps.village.checks.replay [run-story-check])

(setv village (Village)
      book (village.fact "fia-saab-notebook")
      pencil (village.fact "fia-saab-pencil")
      hat (village.fact "fia-saab-rain-hat")
      rope (village.fact "rami-saab-jump-rope")
      satchel (village.fact "rami-saab-satchel")
      bag (village.fact "rami-saab-cloth-bag")
      gloves (village.fact "rami-saab-gloves")
      rusk (village.fact "kingfisher-rusk")
      brush (village.fact "kingfisher-rusk-brush")
      bob (village.fact "kingfisher-bob")
      fia (village.one book.id "owner")
      rami (village.one rope.id "owner")
      liv (village.one rusk.id "owner")
      home (village.one fia.id "home")
      aster-home (village.one liv.id "home")
      king (village.one home.id "street")
      leat (village.one aster-home.id "street")
      period "spring-afternoon"
      hook "saab-front-hook-for-leat"
      desk "saab-notebook-desk-for-leat"
      aster-hook "aster-cat-brush-hook"
      cat-seat "rusk-indoor-cushion"
      hen-yard "bobs-side-yard"
      threshold "aster-front-threshold"
      wide-path "aster-wide-side-of-path"
      tote-spot "aster-bag-place"
      first-drawing "fias-bag-line"
      curve "ramis-foot-line"
      correction "fias-two-path-key"
      new-drawing "fias-second-carry-sketch")

(assert (in rami.id (fia.targets "sibling")))
(assert (= (rusk.one "owner") (bob.one "owner") liv.id))
(assert (= (rusk.one "home") (bob.one "home") aster-home.id))
(assert (= (brush.one "used-with") rusk.id))
(assert (= (get rusk.fields "species") "cat"))
(assert (= (get bob.fields "species") "hen"))
(assert (in leat.id (king.targets "joins")))
(for [[item owner place slot] [[book fia home "desk"] [pencil fia home "desk"] [hat fia home "hook"]
                               [rope rami home "hook"] [satchel rami home "hook"]
                               [bag rami home "hook"] [gloves rami home "hook"]
                               [brush liv aster-home "hook"]]]
  (assert (= (item.one "owner") owner.id))
  (assert (= (village.initial-placement item.id) #(place.id slot)))
  (when (!= owner.id fia.id) (assert (not (item.allowed? "take" fia.id)))))

(defn lines-answer [world]
  (cond
    (and (= (.get world.positions first-drawing) book.id)
         (= (.get world.positions correction) first-drawing)
         (= (.get world.positions curve) first-drawing))
      "Fia kept the first line for the bag and added Rami's curved line for his feet."
    (and (= (.get world.positions first-drawing) book.id)
         (= (.get world.positions new-drawing) book.id)
         (= (.get world.positions bag.id) tote-spot))
      "The notebook keeps the first line and a new wider path, where the bag stayed above Rami's feet."
    (= (.get world.positions first-drawing) book.id)
      "There's one line in the notebook. Fia hasn't marked whether it follows the bag or the feet."
    True "Fia hasn't drawn the first carry yet."))

(defn animals-answer [world]
  (if (and (= (.get world.positions rusk.id) cat-seat)
           (= (.get world.positions bob.id) hen-yard)
           (= (.get world.positions brush.id) aster-hook))
    "Liv brushed Rusk on the indoor cushion. Bob stayed in the side yard."
    "Liv is still making room for the animals by the front path."))

(setv LineFiaKept
  (connected-story
    "The Line Fia Kept" home.id
    "You're Fia Saab. Rami offered to carry a bag of spare game pieces to Liv's door. You said you'd draw the way he got it past the narrow bit so you could do it yourself next time. He says you won't get it from one line. You put your pencil behind your ear so he won't have to wait while you find it."
    "Watch Rami carry the bag and decide what to keep in your drawing."
    {"add-the-line-for-feet" #("two-lines-for-one-carry" "You close the notebook with one finger between the two lines. Next time you look at it, you know which question Rami wanted you to ask.")
     "draw-the-second-carry" #("one-wider-line" "Rami reads your last line until he gets to the bit about two hands. He does the carry again in the air, slowly, and lets you decide if you've got it.")}
    #((Beat "pack-fias-notebook" "bring-the-record" book.id
        (+ "You put on your " (hat.attribute "hue" period) " rain hat and take the notebook and "
           (pencil.attribute "hue" period) " pencil. The page you've saved has enough space across the bottom for two people to write at the same time.")
        "Fia brought her notebook, pencil and rain hat to record the trip."
        :reveal #(#(book.id "pack") #(pencil.id "pack") #(hat.id "pack"))
        :pattern "get ready to draw with ?thing")
      (Beat "walk-with-rami" "check-who-carries-what" rami.id
        (+ "Rami pulls on his " (gloves.attribute "base" period) " gloves and puts the jump rope in his satchel for playing later. "
           "He takes the cloth bag in his other hand, where you can see its far corner. "
           "“Watch that bit,” he says. He holds it still until you know which corner he means.")
        "Rami carried the game pieces and kept his gloves and rope in his own care."
        :after #("pack-fias-notebook")
        :reveal #(#(gloves.id rami.id) #(satchel.id rami.id) #(rope.id satchel.id) #(bag.id rami.id) #(rami.id aster-home.id))
        :pattern "set off for leat road with ?thing")
      (Beat "keep-the-animals-clear" "let-liv-settle-the-yard" liv.id
        "Liv lets Rusk settle on the inside cushion before she draws the brush over its back. She hangs it up again, then looks past you to check Bob is still in the side yard. Rami leaves the rope in his satchel. “We're here to try carrying, not to try skipping,” he says, looking at the cat."
        "Liv brushed Rusk and kept Bob and the cat away from the carry."
        :after #("walk-with-rami") :reveal #(#(rusk.id cat-seat) #(bob.id hen-yard) #(brush.id aster-hook))
        :pattern "ask ?thing where to keep the path clear")
      (Beat "watch-the-first-carry" "draw-the-bag-you-see" threshold
        "You watch the corner of the cloth bag move in a straight line. Rami passes it from one hand to the other just before he sets it down, and you draw the whole passage before he comes back. He looks at your line. “That was the bag,” he says. “My feet went the other way round.”"
        "Fia drew the bag's straight path. Rami pointed out the separate path of his footsteps."
        :after #("keep-the-animals-clear") :carry #(book.id pencil.id)
        :reveal #(#(first-drawing book.id) #(bag.id tote-spot))
        :pattern "watch the first carry by ?thing")
      (Beat "hear-ramis-foot-line" "find-the-part-you-missed" rami.id
        "Rami points out that he stepped wide before he passed the bag between hands. He didn't want his heel to touch the cushion at the edge of the door. Liv says there's room to carry with two hands outside, if you don't need to put one hand on the latch. You can keep both accounts, or try that wider walk and draw again."
        "Rami explained the curve his feet took, and Liv pointed out a wider two-handed path."
        :after #("watch-the-first-carry") :pattern "ask ?thing to trace his footsteps")
      (Beat "prepare-two-ink-lines" "keep-the-original-line" rami.id
        "You ask Rami to put a finger where his path begins. He shows you the curve, and you draw it beneath the straight line instead of rubbing the old one out. He checks that his line starts before yours and helps you make one mark that means feet and another that means bag."
        "Fia and Rami kept both lines and labeled the two viewpoints."
        :after #("hear-ramis-foot-line") :group "how-to-record"
        :reveal #(#(curve first-drawing) #(correction first-drawing))
        :pattern "keep both lines with ?thing")
      (Beat "add-the-line-for-feet" "check-that-liv-can-read-it" liv.id
        "You ask Liv to look at the page without telling her which line you drew first. She points at the curved one and asks whether that was the foot that went past the cushion. Rami puts his own foot where she means. You leave the labels just as they are."
        "Liv read the corrected account and Rami verified what the foot line meant."
        :after #("prepare-two-ink-lines") :pattern "show the two lines to ?thing")
      (Beat "try-a-different-carry" "use-both-hands-on-the-bag" rami.id
        "Rami puts the strap of his satchel behind his back so he can keep both hands on the bag. Liv holds the latch while he turns out toward the wider side. You stand clear enough to see his shoes. This time the bag corner follows the same turn they do."
        "Liv held the latch for a two-handed carry. Rami widened his route and kept the bag above his feet."
        :after #("hear-ramis-foot-line") :group "how-to-record"
        :reveal #(#(bag.id rami.id) #(rami.id leat.id)) :pattern "ask ?thing to try a two handed carry")
      (Beat "draw-the-second-carry" "record-the-wider-path" wide-path
        "Rami brings the bag back and puts it where Liv can reach it. You draw the wide turn on the next part of the page and mark where Liv kept the latch open. The first line can stay, because this is a second carry. It isn't the same way round with the line fixed."
        "Fia recorded the new two-handed carry separately and kept her first drawing."
        :after #("try-a-different-carry") :carry #(book.id pencil.id)
        :reveal #(#(bag.id tote-spot) #(new-drawing book.id) #(rami.id aster-home.id))
        :pattern "record the second carry by ?thing"))
    :rooms [home.id king.id leat.id aster-home.id]
    :cast {rami.id home.id liv.id aster-home.id rusk.id aster-home.id bob.id hen-yard}
    :props {book.id desk pencil.id desk hat.id hook rope.id hook satchel.id hook bag.id hook gloves.id hook
            brush.id aster-hook hook home.id desk home.id aster-hook aster-home.id cat-seat aster-home.id
            hen-yard aster-home.id threshold aster-home.id wide-path aster-home.id tote-spot aster-home.id
            first-drawing None curve None correction None new-drawing None}
    :local {hook (Entity "feature" "the Saab front hook" #() "Rami keeps his outdoor things and bags here.")
            desk (Entity "feature" "Fia's desk" #("desk") "The blank page is still open.")
            aster-hook (Entity "feature" "Liv's brush hook" #() "The cat's brush is out of the path.")
            cat-seat (Entity "feature" "Rusk's indoor cushion" #("cushion") "The cat can stay off the path here.")
            hen-yard (Entity "feature" "Bob's side yard" #("yard") "The hen has room to go about its own business.")
            threshold (Entity "feature" "Liv's front threshold" #("threshold") "A narrow point between the latch and the step.")
            wide-path (Entity "feature" "the wider side of the path" #("wide path") "Someone can turn here while holding a bag with both hands.")
            tote-spot (Entity "feature" "the dry bag place" #("bag place") "A clear spot near Liv's side of the door.")
            first-drawing (Entity "item" "the first bag line" #() "One straight line follows the corner of the bag.")
            curve (Entity "item" "Rami's foot line" #() "The feet step wide before the bag goes through.")
            correction (Entity "item" "the key for two lines" #() "Straight is the bag. The curve is the feet.")
            new-drawing (Entity "item" "the second carry drawing" #() "Feet and bag take the same wide path, with Liv on the latch.")}
    :aliases {rami.id #("rami") liv.id #("liv")}
    :details {aster-home.id "At the Leat Road home, Liv has offered the front path for the carry."}
    :fixtures [book.id pencil.id hat.id rope.id satchel.id bag.id gloves.id brush.id first-drawing curve correction new-drawing]
    :open-holders {hook "on" desk "on" aster-hook "on" cat-seat "on" hen-yard "in"
                   tote-spot "on" book.id "in" first-drawing "on" satchel.id "in"}
    :answers {"what lines did we keep" lines-answer
              "where did the animals wait" animals-answer
              "where is the cloth bag" (fn [world] (at-item world bag.id))}
    :village village))

(when (= __name__ "__main__")
  (run-story-check LineFiaKept
    {"add-the-line-for-feet" [["What lines did we keep?" "Rami's curved line"]
                              ["Where did the animals wait?" "Bob stayed in the side yard"]
                              ["Where is the cloth bag?" "on the dry bag place"]]
     "draw-the-second-carry" [["What lines did we keep?" "a new wider path"]
                              ["Where did the animals wait?" "Liv brushed Rusk"]
                              ["Where is the cloth bag?" "on the dry bag place"]]}))
