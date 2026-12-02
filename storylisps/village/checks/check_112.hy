"The Turning Circle, a Hazelcross rope lesson designed around a real doorway."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [at-item connected-story])
(import storylisps.village.checks.replay [run-story-check])

(setv village (Village)
      ruth (village.fact "ruth-lang")
      aki (village.fact "aki-kish")
      pio (village.one aki.id "parent")
      ruth-home (village.one ruth.id "home")
      kish-home (village.one pio.id "home")
      clock (village.one ruth-home.id "street")
      paddock (village.one kish-home.id "street")
      bag (village.fact "ruth-lang-satchel")
      gloves (village.fact "ruth-lang-gloves")
      tofu (village.fact "hazelcross-tofu")
      bowl (village.fact "hazelcross-tofu-hay-bowl")
      mat (village.fact "hazelcross-25-long-paddock-doormat")
      ruler (village.fact "pio-kish-pocket-ruler")
      notebook (village.fact "pio-kish-notebook")
      keys (village.fact "pio-kish-key-ring")
      tin (village.fact "pio-kish-pocket-tin")
      rope (village.fact "aki-kish-jump-rope")
      entrance "kish-entrance-strip"
      corner "kish-side-flagstones"
      small-seat "kish-practice-seat"
      hutch "kish-tofu-hutch"
      feed "kish-hay-feeding-mat"
      line "kish-chalk-limit"
      chart "kish-entrance-sketch")

(assert (= pio.id (tofu.one "owner") (bowl.one "owner")))
(assert (= kish-home.id (aki.one "home") (tofu.one "home")))
(assert (= tofu.id (bowl.one "used-with")))
(assert (= (village.initial-placement mat.id) #(kish-home.id "floor")))
(assert (not (mat.allowed? "shift" pio.id)))
(assert (in paddock.id (clock.targets "joins")))
(for [[thing owner home slot] [[bag ruth ruth-home "hook"] [gloves ruth ruth-home "hook"]
                               [bowl pio kish-home "feeding-mat"] [ruler pio kish-home "hook"]
                               [notebook pio kish-home "desk"] [keys pio kish-home "hook"]
                               [tin pio kish-home "shelf"] [rope aki kish-home "hook"]]]
  (assert (= owner.id (thing.one "owner")))
  (assert (= (village.initial-placement thing.id) #(home.id slot)))
  (assert (thing.allowed? "shift" owner.id)))

(defn practice-answer [world]
  (cond
    (= (.get world.positions line) corner)
      "The chalk limit marks the full rope swing on the side flagstones. Pio crossed from the gate to the mat without needing anyone to stop."
    (= (.get world.positions line) small-seat)
      "The chalk strokes mark a short rhythm drill. Ruth practiced the turn without using the doorway, and Aki coiled the rope."
    True "The first turning circle reached into the route to the mat."))

(setv TurningCircle
  (connected-story
    "The Turning Circle" ruth-home.id
    "You are Ruth Lang. Aki said you can try their skipping rope, if you can find a place to turn it. The bit beside their front step looks huge when nobody is walking to the door. Pio needs that way clear while he carries a fresh bag of hay in for Tofu."
    "Test how far the rope reaches. Set up a real turn to the side or practice the starting rhythm beside the doorway."
    {"check-full-circle" #("a-circle-clear-of-the-door" "The rope makes a whole circle and lands back on the same stones. Pio is already past the mat by the time you hear it come down.")
     "keep-rhythm" #("a-turn-in-three-beats" "Aki counts the space before the jump. You feel where the rope should come through even with nothing in your hands.")}
    #((Beat "ruth-ready" "gather-bag" bag.id
         "You take your satchel and put your gloves into the top of it. They keep your hands warm, but you can still curl your fingers around a handle. You leave the bit behind them empty in case Aki gives you something to remember the practice by."
         "Ruth brought her satchel and gloves to Long Paddock."
         :reveal #(#(bag.id "pack") #(gloves.id bag.id)) :pattern "get ready with ?thing")
      (Beat "heard-aki" "try-the-first-turn" aki.id
         "Aki brings the rope out of number 25. “Turn it once and feel where it lands,” they say, then see Pio with an armful at the gate. You stop before starting. Pio takes his keys out and sets the hay down to open the door. The mat is where he needs to put both feet when he turns with the bag."
         "Aki offered to lend the rope. Pio needs a clear way from the gate to the mat."
         :after #("ruth-ready") :reveal #(#(keys.id pio.id) #(rope.id aki.id))
         :pattern "ask ?thing where to try a turn")
      (Beat "settled-tofu" "watch-doorway" entrance
         "Pio carries the hay in and tops up Tofu's bowl on the feeding mat. Tofu comes out and pulls a stem back into its corner. Pio sets his key ring on its hook. “That was one trip. I need to get by with the empty bag again. Keep the door free till we've checked.”"
         "Pio fed Tofu and hung up his keys, then returned to check a clear approach."
         :after #("heard-aki")
         :reveal #(#(bowl.id feed) #(tofu.id feed) #(keys.id kish-home.id))
         :pattern "watch pio come through ?thing")
      (Beat "measured-rope-space" "test-limit" pio.id
         "Pio opens his pocket tin and takes out a chalk stub. He lays his short ruler along one paving stone to check that the others are the same width. Aki stretches the folded rope from your standing mark to find how far the middle will go. It reaches four stone widths out. The strip people use to get to the mat starts after the third. Pio draws both lines in his notebook."
         "The rope reaches four stone widths. At the first standing mark, the entrance starts after three."
         :after #("settled-tofu")
         :reveal #(#(ruler.id pio.id) #(notebook.id pio.id) #(tin.id pio.id) #(chart notebook.id))
         :pattern "measure the rope against the entrance with ?thing")
      (Beat "tried-two-designs" "choose-practice" aki.id
         "Aki counts five stone widths from the side mark to the entrance strip. “Here I can turn the whole thing sideways to the door and it'll still fall short. Or I can show you the start in three beats by the seat. Bring your wrists round on two and jump on three. I can count without turning the rope.”"
         "The side mark allows a full swing with one stone width to spare. The rhythm drill needs no swinging rope."
         :after #("measured-rope-space") :pattern "ask ?thing how to change the practice")
      (Beat "made-circle" "set-side-mark" aki.id
         "You ask Aki to try the full circle. Pio puts a new chalk mark at the side and copies it onto the sketch. Aki takes two slow practice turns while you watch where it comes down. A whole stone lies between the new edge and Pio's way in. They hand the rope over, handles first."
         "The full-size turning area moved to the side flagstones. Ruth has Aki's rope for a trial."
         :after #("tried-two-designs") :group "practice-design"
         :reveal #(#(line corner) #(rope.id "pack")) :pattern "set the full circle with ?thing")
      (Beat "check-full-circle" "try-side-circle" corner
         "Your rope comes through just as Pio takes the empty hay bag past. He walks the straight way to the mat and keeps going. Aki says to let the rope land before you turn again. You stop on the mark and give their ends back."
         "Ruth completed a full turn while the entrance stayed open. Aki took back the rope."
         :after #("made-circle") :carry #(rope.id)
         :reveal #(#(rope.id aki.id)) :pattern "try a full turn from ?thing")
      (Beat "made-rhythm-marks" "set-rhythm" aki.id
         "You ask Aki for the three beats. They coil their rope on the side seat. Pio uses the chalk from his tin to draw three short strokes on the side of it. He tears the sketch from the notebook so you can take home the bit that shows where to stand."
         "The rope is coiled and the side seat marks the rhythm drill. Ruth has a copy of the sketch."
         :after #("tried-two-designs") :group "practice-design"
         :reveal #(#(line small-seat) #(rope.id small-seat) #(chart "pack"))
         :pattern "set the three beat start with ?thing")
      (Beat "keep-rhythm" "try-rhythm" small-seat
         "You stand away from the mat and turn your empty wrists on Aki's count. One is the wait. On two your hands turn and on three you jump. You do it again while Pio walks the straight way past the mat. The rope stays coiled. You fold the sketch and put it in your satchel behind your gloves."
         "Ruth repeated the start for timing alone. The rope stayed coiled and Pio could pass."
         :after #("made-rhythm-marks")
         :reveal #(#(chart bag.id)) :pattern "try the three beats beside ?thing"))
    :rooms [ruth-home.id clock.id paddock.id kish-home.id]
    :cast {pio.id paddock.id aki.id paddock.id}
    :props {bag.id None gloves.id None tofu.id hutch bowl.id None mat.id None ruler.id None notebook.id None
            keys.id None tin.id None rope.id None entrance paddock.id corner paddock.id small-seat paddock.id
            hutch kish-home.id feed hutch line None chart None}
    :local {entrance (Entity "feature" "the entrance strip" #("entrance") "A straight path from the gate to the mat.")
            corner (Entity "feature" "the side flagstones" #("flagstones") "A standing mark here leaves room for the whole swing.")
            small-seat (Entity "feature" "the side seat" #("seat") "An out-of-the-way seat beside the long edge of the path.")
            hutch (Entity "feature" "Tofu's hutch" #("hutch") "Tofu can eat here without coming near the doormat.")
            feed (Entity "feature" "Tofu's feeding mat" #("feeding mat") "The place Pio can reach to refill the bowl.")
            line (Entity "feature" "the chalk limit" #("chalk") "A mark for the practical limit of the chosen exercise.")
            chart (Entity "item" "the entrance sketch" #("sketch") "Three widths at the first mark, four for the rope and five at the side.")}
    :aliases {pio.id #("pio") aki.id #("aki")}
    :fixtures [bag.id gloves.id bowl.id mat.id ruler.id notebook.id keys.id tin.id rope.id chart]
    :closed [kish-home.id]
    :open-holders {bag.id "in" corner "on" small-seat "on" hutch "in" feed "on" notebook.id "in"}
    :answers {"how did you practice" practice-answer
              "where is the rope" (fn [world] (at-item world rope.id))
              "where is the sketch" (fn [world] (at-item world chart))
              "where is the hay bowl" (fn [world] (at-item world bowl.id))
              "where is the key ring" (fn [world] (at-item world keys.id))}
    :village village))

(when (= __name__ "__main__")
  (run-story-check TurningCircle
    {"check-full-circle" [["How did you practice?" "full rope swing on the side flagstones"]
                          ["Where is the rope?" "Aki Kish has"]
                          ["Where is the sketch?" "in Pio's notebook"]
                          ["Where is the hay bowl?" "on Tofu's feeding mat"]
                          ["Where is the key ring?" "at 25 Long Paddock"]]
     "keep-rhythm" [["How did you practice?" "short rhythm drill"]
                     ["Where is the rope?" "on the side seat"]
                     ["Where is the sketch?" "in Ruth's satchel"]
                     ["Where is the hay bowl?" "on Tofu's feeding mat"]
                     ["Where is the key ring?" "at 25 Long Paddock"]]}))
