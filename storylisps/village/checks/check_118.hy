"The Short Oar. Niall finds out why a convincing drawing can make a poor model."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [at-item connected-story])
(import storylisps.village.checks.replay [run-story-check])

(setv village (Village)
      price-home (village.fact "kingfisher-29-kingfisher-way")
      niall (village.fact "niall-price")
      hale-home (village.fact "kingfisher-31-leat-road")
      sue (village.fact "sue-hale")
      workshop (village.fact "leat-boat-workshop")
      stand (village.fact "leat-boat-workshop-oar-stand")
      marker (village.fact "leat-boat-workshop-oar-stand-location-marker")
      ropes (village.fact "leat-boat-workshop-rope-shelf")
      slip (village.fact "leat-boat-workshop-rope-shelf-stock-slip")
      bay (village.fact "leat-boat-workshop-keel-bay")
      beni (village.one workshop.id "stewards")
      kingfisher (village.one price-home.id "street")
      leat (village.one hale-home.id "street")
      haul (get slip.fields "count")
      marker-ledge "oar-stand-marker-ledge"
      stock-ledge "rope-counting-ledge"
      work-stand "keel-bay-model-stand"
      hull "niall-tabletop-hull"
      short-oar "niall-short-model-oar"
      long-oar "beni-long-model-oar"
      first-pivot "normal-oar-pivot"
      second-pivot "moved-oar-pivot"
      cord "boat-model-rope-loop"
      line "model-waterline"
      depth 6
      original-reach 4
      short-adjusted-reach 7
      long-reach 8)

(assert (= (niall.one "home") price-home.id))
(assert (= (sue.one "home") hale-home.id))
(assert (= (get niall.fields "role") "librarian"))
(assert (= (get sue.fields "age") 74))
(assert (in sue.id (niall.targets "neighbor")))
(assert (in beni.id (sue.targets "neighbor")))
(assert (= (get beni.fields "role") "boatwright"))
(assert (= (beni.one "works-at") workshop.id))
(assert (= (get workshop.fields "access") "staff"))
(assert (in leat.id (kingfisher.targets "joins")))
(assert (= haul 8))
(assert (< original-reach depth (min short-adjusted-reach long-reach)))
(for [place [stand ropes bay]]
  (assert (= (place.one "building") workshop.id))
  (assert (= (get place.fields "access") "staff")))
(for [[item place use] [[marker stand "mark"] [slip ropes "count"]]]
  (assert (= (item.one "owner") workshop.id))
  (assert (= (village.initial-placement item.id) #(place.id "shelf")))
  (assert (= (get item.fields "use") use))
  (assert (in beni.id (get item.permissions "shift"))))

(defn fit-answer [world]
  (cond
    (and (= (.get world.positions cord) second-pivot)
         (= (.get world.positions short-oar) cord))
      f"The short oar now has {short-adjusted-reach} centimetres outside the loop. It reaches the line with less room for a hand on the inside."
    (and (= (.get world.positions cord) first-pivot)
         (= (.get world.positions long-oar) cord))
      f"The longer oar has {long-reach} centimetres outside the old loop. It reaches the line and keeps the original room for a hand."
    (in "try-the-model-in-the-bay" world.story)
      f"The short oar only reaches {original-reach} centimetres below its old loop. The line is {depth} centimetres down."
    True "Niall hasn't tried the oar against the line yet."))

(defn stock-answer [world]
  (if (= (.get world.positions slip.id) stock-ledge)
    f"Beni counted {haul} loops on his slip before lending one for the model."
    "Beni hasn't checked the rope stock yet."))

(setv TheShortOar
  (connected-story
    "The Short Oar" price-home.id
    "You're Niall Price. You've made a cardboard boat to go with a book about crossing the water. The model is small enough to carry to a reading. On the drawing the oar reaches the blue line. You'd like a child to be able to try it with a finger instead of taking your word for it. Sue said to bring it down to number 31 before you show it to anybody."
    "Make the dry model reach its waterline, and decide what the demonstration needs to show."
    {"rig-the-short-oar" #("a-model-that-travels" "You put one finger on your side of the oar. The blade taps the line. You leave a little chalk mark for where a hand can go. The whole model will still fit in your book bag.")
     "rig-the-long-oar" #("room-for-a-hand" "Sue puts two fingers where you had been trying to fit one. She asks you to look at the other end while she presses. The blade passes the line without her hand scraping the card.")}
    #((Beat "bring-the-model" "pack-the-book-model" hull
        "You slide the cardboard hull off the table and lay the short oar down inside it. On the walk to Leat Road you keep looking at the picture, where the bottom edge of the blue stripe is clear of the blade. You could swear the two touch."
        "Niall took the cardboard model and original oar from his home at 29 Kingfisher Way."
        :reveal #(#(hull "pack") #(short-oar hull))
        :pattern "pack ?thing for sue")
      (Beat "ask-sue-to-check" "compare-the-picture-to-the-model" sue.id
        "At 31 Leat Road, Sue puts a finger where the oar comes out of the hull. “You drew the boat from the side. Now put my finger where a hand would really go.” You try to move the oar through the drawing. It can't go below paper. Sue picks up her coat. “Let's ask Beni for a line underneath it that we can actually touch.”"
        "Sue showed why the flat drawing could not test the oar's vertical reach."
        :after #("bring-the-model") :carry #(hull)
        :reveal #(#(sue.id bay.id)) :pattern "ask ?thing to check the oar")
      (Beat "find-the-oar-stand" "ask-to-check-the-rest" beni.id
        "Beni lets you in at 40 Kingfisher Way and moves the Oar Stand marker to its ledge. From its safe side he points to the place where a real oar sits when it turns. He finds a longer strip of light wood for the model. “You can change what's outside the loop. Or you can move the loop along the short one. It will feel different on the other side.”"
        "Beni marked the Oar Stand and offered another strip as a model oar."
        :after #("ask-sue-to-check") :carry #(hull)
        :reveal #(#(marker.id marker-ledge) #(long-oar "pack") #(beni.id ropes.id))
        :pattern "ask ?thing about the oar rest")
      (Beat "count-the-rope-loops" "ask-for-a-dry-model-loop" beni.id
        (+ "At Rope Shelf Beni brings his stock slip forward. He counts " (str haul)
           " small loops against it and hands you just one. “This one will hold your strip while it turns.” He takes you to Keel Bay, where there is a low dry stand away from the boat, and asks Sue to wait beside it.")
        "Beni checked the canonical stock and authorized a loop for the model."
        :after #("find-the-oar-stand")
        :reveal #(#(slip.id stock-ledge) #(cord "pack") #(beni.id bay.id))
        :pattern "count the model loops with ?thing")
      (Beat "try-the-model-in-the-bay" "check-the-dry-waterline" beni.id
        (+ "Beni sets the hull on the dry stand and puts a thread where you drew the water, " (str depth)
           " centimetres below the loop. With the short oar the tip can go down only " (str original-reach)
           ". It stops clear of the string. Sue waits while you try the same stroke again. “I think the picture just put those marks next to each other,” she says.")
        "The dry model proved the original short reach could not touch the scale waterline."
        :after #("count-the-rope-loops") :carry #(hull cord)
        :reveal #(#(hull work-stand) #(line work-stand) #(cord first-pivot) #(short-oar cord))
        :pattern "test the short oar with ?thing")
      (Beat "rig-the-short-oar" "shift-the-loop-toward-the-handle" sue.id
        "“I want the one I can take to a reading.” Beni helps you move the loop to the place Sue is holding, nearer the handle. Now more of the same short strip sticks out over the thread. Sue puts one finger on the inside end and makes the blade touch the line. “It reaches. You have to tell them why my hand is tucked so far in.”"
        "Niall kept the short tabletop oar and moved its pivot to reach the waterline."
        :after #("try-the-model-in-the-bay") :group "oar-plan"
        :reveal #(#(cord second-pivot))
        :pattern "try the nearer loop with ?thing")
      (Beat "rig-the-long-oar" "keep-the-loop-fit-the-long-one" sue.id
        "“Leave room for the hand.” You hold the old loop steady while Beni slips the longer strip in. You keep the same length inside the hull. Sue presses it and the outer end reaches the thread with room to spare. “This one wants a wide table,” she says. “Bring the readers here to try it with Beni. We can all take turns.”"
        "Niall kept the original pivot and fitted a longer oar with clear hand space."
        :after #("try-the-model-in-the-bay") :carry #(long-oar) :group "oar-plan"
        :reveal #(#(short-oar work-stand) #(long-oar cord))
        :pattern "try the longer oar with ?thing"))
    :rooms [price-home.id kingfisher.id leat.id hale-home.id workshop.id stand.id ropes.id bay.id]
    :cast {sue.id hale-home.id beni.id stand.id}
    :props {marker.id None slip.id None marker-ledge stand.id stock-ledge ropes.id work-stand bay.id
            hull price-home.id short-oar price-home.id long-oar None first-pivot hull second-pivot hull
            cord None line None}
    :local {marker-ledge (Entity "feature" "the oar marker ledge" #("ledge") "The marker leaves the model side clear.")
            stock-ledge (Entity "feature" "the rope counting ledge" #("ledge") "Beni can compare his slip to the stock here.")
            work-stand (Entity "feature" "the dry model stand" #("stand") "The small hull stays level in Keel Bay.")
            hull (Entity "item" "the cardboard hull" #("hull") "A book-sized dry model.")
            short-oar (Entity "item" "the short oar" #("short oar") "A light strip that fits inside the hull.")
            long-oar (Entity "item" "the long model oar" #("long oar") "A longer blade leaves space at the inner end.")
            first-pivot (Entity "feature" "the original pivot mark" #("old mark") "Niall put this dot at the place for the loop.")
            second-pivot (Entity "feature" "the near pivot mark" #("near mark") "The loop can hold the shorter handle here.")
            cord (Entity "item" "the model rope loop" #("loop") "It holds the strip loosely enough to turn.")
            line (Entity "feature" "the thread waterline" #("waterline") "The dry target for the tip of a model oar.")}
    :open-holders {marker-ledge "on" stock-ledge "on" work-stand "on" hull "in"
                   first-pivot "on" second-pivot "on" cord "in"}
    :fixtures [marker.id slip.id hull short-oar long-oar cord]
    :details {price-home.id "The table at 29 Kingfisher Way has room for a book-sized model."
              hale-home.id "Sue has invited you in at 31 Leat Road to look at the oar."
              workshop.id "Beni is supervising the model trial inside the staff workshop."
              bay.id "The dry model stand is down low beside Keel Bay."}
    :answers {"why does the oar reach now" fit-answer
              "how many loops did beni count" stock-answer
              "where is the model rope loop" (fn [world] (at-item world cord))
              "where is the model waterline" (fn [world] (at-item world line))}
    :village village))

(when (= __name__ "__main__")
  (run-story-check TheShortOar
    {"rig-the-short-oar" [["Why does the oar reach now?" "7 centimetres outside the loop"]
                         ["How many loops did Beni count?" "counted 8 loops"]
                         ["Where is the model rope loop?" "on the near pivot mark"]
                         ["Where is the model waterline?" "on the dry model stand"]]
     "rig-the-long-oar" [["Why does the oar reach now?" "8 centimetres outside the old loop"]
                        ["How many loops did Beni count?" "before lending one"]
                        ["Where is the model rope loop?" "on the original pivot mark"]
                        ["Where is the model waterline?" "on the dry model stand"]]}))
