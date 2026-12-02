"The Dispatch Order. Faris keeps his place without sending his parcel ahead of someone else's."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [at-item connected-story])
(import storylisps.village.checks.replay [run-story-check])

(setv village (Village)
      counter (village.fact "eastgate-parcel-room")
      queue (village.fact "eastgate-parcel-room-hatch-queue")
      queue-tag (village.fact "eastgate-parcel-room-hatch-queue-location-marker")
      label-box (village.fact "eastgate-parcel-room-lost-label-box")
      box-tag (village.fact "eastgate-parcel-room-lost-label-box-location-marker")
      shelf (village.fact "eastgate-parcel-room-dispatch-shelf")
      slip (village.fact "eastgate-parcel-room-dispatch-shelf-stock-slip")
      scale (village.fact "eastgate-parcel-room-street-scale")
      weight (village.fact "eastgate-parcel-room-street-scale-check-weight")
      clip (village.fact "eastgate-parcel-room-kit-price-holder")
      shed (village.fact "market-repair-shed")
      tray (village.fact "market-repair-shed-brass-tray")
      reem (village.one counter.id "stewards")
      enzo (village.one shed.id "stewards")
      faris (village.fact "faris-moss")
      avenue (village.one counter.id "street")
      walk (village.one shed.id "street")
      period "spring-afternoon"
      count (get slip.fields "count")
      parcel "faris-theatre-parcel"
      job-card "faris-repair-note")

(assert (= (faris.one "parent") reem.id))
(assert (= (reem.one "works-at") counter.id))
(assert (= (enzo.one "works-at") shed.id))
(assert (in walk.id (avenue.targets "joins")))
(assert (= (tray.one "building") shed.id))
(assert (= (get tray.fields "access") "staff"))
(for [[object holder slot] [[queue-tag queue "shelf"] [box-tag label-box "shelf"]
                            [slip shelf "shelf"] [weight scale "shelf"] [clip counter "hook"]]]
  (assert (= (village.initial-placement object.id) #(holder.id slot)))
  (assert (= (object.one "owner") counter.id))
  (assert (object.allowed? "shift" reem.id))
  (assert (not (object.allowed? "take" faris.id))))

(defn dispatch-answer [world]
  (if (= (.get world.positions parcel) shelf.id)
    f"{(+ count 1)}. Your parcel is after the first {count} on the dispatch shelf."
    f"{count}. Your parcel hasn't joined the dispatch shelf."))

(defn note-answer [world]
  (match (.get world.positions job-card)
    x :if (= x tray.id) "Enzo put your note in the Brass Tray with the theatre parcel."
    x :if (= x clip.id) "Reem kept your note in the price holder until the round goes out."
    _ "Your repair note isn't booked in yet."))

(setv DispatchOrder
  (connected-story
    "The Dispatch Order" counter.id
    "You're Faris Moss. The two brackets that hold up your cardboard theatre have bent. Tomorrow your sister is bringing three people to see the first show, so you have wrapped the brackets in a parcel for Enzo at the repair shed. Mum sees you come into the parcel room on her shift and gives you the little wave she gives every person who comes through the door."
    "Get the brackets to the repair shed without moving ahead of anyone in Reem's queue."
    {"book-the-round" #("seventh-in-the-round" "From the hatch you can see Mum wheel the cart up to the shelf. You watch her check the first six labels in order. Yours is next, facing out like all the others.")
     "give-enzo-the-parcel" #("on-the-brass-tray" "Enzo props the paper lid up with a finger. “Two bends, then test both at once,” he says. Though you're already out on Market Walk, you can hear him repeat it to himself.")}
    #((Beat "mark-your-turn" "join-the-line" queue-tag.id
        (+ "You take your place under the " (queue-tag.attribute "hue" period) f" tag. From here you can see {count} parcels on the shelf and two people still at the hatch. “I can wait,” you say. "
           "Mum holds her pencil in the air a moment. “I know. I didn't think you'd practiced saying it in your shop voice.”")
        "Faris queued at the marked hatch rather than asking Reem to bring him forward."
        :pattern "wait under ?thing")
      (Beat "check-the-address" "check-the-spelling" box-tag.id
        (+ "At your turn Mum points out a loose address on the counter below the " (box-tag.attribute "hue" period) " marker. “That one's for another parcel. Read me the street on yours without turning it around.” "
           "You say Market Walk before she can look. You underline the address yourself and fold a separate note showing how far apart the brackets go.")
        "Faris kept the loose label separate and drew an assembly note for his own parcel."
        :after #("mark-your-turn") :reveal #(#(job-card "pack")) :pattern "check the address beside ?thing")
      (Beat "check-the-zero" "test-the-scale" weight.id
        (+ "Mum puts the " (weight.attribute "base" period) " check weight on the scale. The needle comes back to its mark when she lifts it. "
           "She weighs your parcel next and puts the check weight back where children can't drop it. “Small enough for the round,” she says. “Small enough to carry yourself, too.”")
        "Reem checked the scale and confirmed that Faris's parcel could go either way."
        :after #("check-the-address") :carry #(parcel) :pattern "check the scale with ?thing")
      (Beat "read-the-dispatch" "read-the-count" slip.id
        f"Mum holds the stock slip flat so you can see the {count}. “Those are before yours if you send it with me. Enzo said he'd be out sweeping until the cart gets there.” You think of the corners of the brackets poking each other in the box. If you take them yourself you can show him which way they bend."
        "Faris read the dispatch count and learned where he could meet Enzo directly."
        :after #("check-the-zero") :pattern "read the count on ?thing")
      (Beat "choose-the-cart" "keep-the-note" clip.id
        "“I'll give the paper actors some faces while I wait,” you say. Mum clips your drawing into the holder. “I'll tuck it under the string when I load the cart. Tell me which side is up so I don't cover the address.” You draw a little arrow on the tape."
        "Reem agreed to secure the repair note with the parcel on the round."
        :after #("read-the-dispatch") :carry #(job-card) :group "dispatch-route"
        :reveal #(#(job-card clip.id)) :pattern "ask mum to hold the drawing in ?thing")
      (Beat "book-the-round" "put-after-six" shelf.id
        f"You put your parcel after the first {count} and turn it so the arrow points up. Mum adds one short pencil stroke to today's tally and pushes the label down where the tape had lifted. “Seventh,” you say, so you can tell your sister without starting the whole story again."
        "Faris booked his parcel seventh, with the drawing held at the parcel room."
        :after #("choose-the-cart") :carry #(parcel)
        :reveal #(#(parcel shelf.id)) :pattern "book the parcel at ?thing")
      (Beat "choose-to-walk" "leave-the-line" reem.id
        "“I'll show him the bends,” you say. Mum draws a small line through the space she was about to use for your parcel. “It isn't anybody's job to save that spot,” she says. “If you come back, join the end.” She points you toward the door without taking the note."
        "Faris left his space free and kept the parcel and note for the walk."
        :after #("read-the-dispatch") :group "dispatch-route"
        :pattern "tell ?thing you will carry the parcel yourself")
      (Beat "give-enzo-the-parcel" "bring-the-brackets" enzo.id
        (+ "Enzo draws the broom to his feet when he hears you. From the pavement you lay the brackets out on the open box. “Like a door you want to open both ways,” he says. "
           "You show him the space between them with two fingers. He takes the box and your drawing inside, sets both in the Brass Tray, and comes back to sweep the last strip.")
        "Enzo took the parcel and repair note at the threshold and put both in his staff tray."
        :after #("choose-to-walk") :carry #(parcel job-card)
        :reveal #(#(parcel tray.id) #(job-card tray.id)) :pattern "show ?thing the bent brackets"))
    :rooms [counter.id queue.id label-box.id shelf.id scale.id shed.id tray.id avenue.id walk.id]
    :cast {reem.id counter.id enzo.id walk.id}
    :props {queue-tag.id None box-tag.id None slip.id None weight.id None clip.id None
            parcel "pack" job-card None}
    :local {parcel (Entity "item" "the theatre parcel" #("parcel") "A small box with two bent brackets beneath its string.")
            job-card (Entity "item" "the repair note" #("note" "drawing") "Two lines show how far apart the brackets go.")}
    :details {counter.id "You are at 40 East Avenue. Through the hatch you can see Mum sorting the afternoon round."
              queue.id "The cream sign above the hatch shows where to wait."
              label-box.id "The lost label box sits below its green tag."
              shelf.id "The dispatch shelf has just enough room for another small package."
              scale.id "The scale has a large hand and a single black mark for zero."
              walk.id "Enzo is by the door of the repair shed here, sweeping up to its white trim."}
    :aliases {queue-tag.id #("cream tag") box-tag.id #("green marker") slip.id #("stock slip")
              weight.id #("check weight") clip.id #("price holder") reem.id #("mum") enzo.id #("enzo")}
    :fixtures [queue-tag.id box-tag.id slip.id weight.id clip.id parcel job-card]
    :closed [shed.id tray.id]
    :open-holders {clip.id "in"}
    :answers {"how many parcels are on the dispatch shelf" dispatch-answer
              "where is my repair note" note-answer
              "where are the brackets" (fn [world] (at-item world parcel))
              "where is the check weight" (fn [world] (at-item world weight.id))}
    :village village))

(when (= __name__ "__main__")
  (run-story-check DispatchOrder
    {"book-the-round" [["How many parcels are on the dispatch shelf?" f"{(+ count 1)}."]
                       ["Where is my repair note?" "in the price holder"]
                       ["Where are the brackets?" "at Dispatch Shelf"]
                       ["Where is the check weight?" "at Street Scale"]]
     "give-enzo-the-parcel" [["How many parcels are on the dispatch shelf?" f"{count}."]
                             ["Where is my repair note?" "in the Brass Tray"]
                             ["Where are the brackets?" "at Brass Tray"]
                             ["Where is the check weight?" "at Street Scale"]]}))
