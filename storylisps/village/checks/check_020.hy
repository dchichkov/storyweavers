"The Trestle Bay, an afternoon at the Lime Fold bus shelter."

(import random sys)
(import collections [Counter])
(import storylisps.adventures.runtime [AdventureSession Beat Entity])
(import storylisps.adventures.sampling [sample-one])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story instance play-connected])

(setv village (Village)
      period "autumn-afternoon"
      stock-tag (village.fact "orchard-press-crate-room-stock-tag")
      apron (village.fact "orchard-press-wash-apron")
      apron-marker (village.fact "orchard-press-wash-apron-location-marker")
      key (village.fact "orchard-press-kit-bench-key")
      shelter (village.fact "lime-fold-shelter")
      glass (village.fact "lime-fold-shelter-timetable-glass")
      wipe (village.fact "lime-fold-shelter-timetable-glass-wipe")
      tickets (village.fact "lime-fold-shelter-ticket-box")
      ticket-marker (village.fact "lime-fold-shelter-ticket-box-location-marker")
      bay (village.fact "lime-fold-shelter-trestle-bay")
      press (village.one key.id "owner")
      crates (village.one stock-tag.id "kept-at")
      lime (village.one press.id "street")
      bank (village.one shelter.id "street")
      mae (village.one press.id "stewards")
      anwar (village.one shelter.id "stewards")
      tess (village.fact "tess-lark")
      frame "loose-trestle"
      rack "bay-wall-rack"
      square "bay-floor-square"
      hook "press-keeper-hook"
      mending "school-hems"
      next-bus "16:25")

(for [[item holder slot] [[stock-tag crates "shelf"] [apron-marker apron "shelf"]
                          [key press "hook"] [wipe glass "shelf"] [ticket-marker tickets "shelf"]]]
  (assert (= (village.initial-placement item.id) #(holder.id slot))))
(for [place [glass tickets bay]]
  (assert (in place.id (shelter.targets "places")))
  (assert (= (place.one "building") shelter.id)))
(assert (= (apron.one "building") press.id))
(assert (in bank.id (lime.targets "joins")))
(assert (and (key.allowed? "lend" mae.id) (wipe.allowed? "shift" anwar.id)
             (ticket-marker.allowed? "shift" anwar.id) (not (wipe.allowed? "take" tess.id))))
(assert (= (get key.fields "use") "adjust"))
(assert (= (get tess.fields "role") "tailor"))

(defn bus-time [world]
  (if (in "read-time" world.story)
    (+ "The next bus leaves " (get shelter.fields "address") " at " next-bus ".")
    "The departure time is hard to read through the condensation."))

(defn trestle-position [world]
  (setv position (get world.positions frame))
  (cond
    (= position square) "The repaired trestle stands inside the floor square in Trestle Bay."
    (= position rack) "The trestle is folded against the wall. It still needs repair."
    True "The trestle is in Trestle Bay, where one leg rocks into the waiting aisle."))

(defn key-holder [world]
  (setv position (get world.positions key.id))
  (cond
    (= position "pack") "You're carrying Mae's borrowed bench key."
    (= position anwar.id) "Anwar has the bench key. He agreed to return it to Mae."
    (= position hook) "The bench key is on its hook at Orchard Press."
    True (+ "The bench key is at " (world.name position) ".")))

(defn mending-plan [world]
  (setv position (get world.positions mending))
  (cond
    (= position tess.id) "Tess has the hems and will finish them at home. The shelter aisle is clear."
    (= position square) "Tess is finishing the hems on the repaired trestle."
    True "The mending is still wrapped while Tess waits for the trestle."))

(setv beats
  #((Beat "read-time" "clear-glass" anwar.id
      (+ "“Would you clear the last line, please?” you ask.\n"
         "Anwar takes the " (wipe.attribute "base" period) " wipe off the high shelf and draws it "
         "across the glass. A whole departure appears in the space he has made. “"
         next-bus ", same stop. Everybody comes in a bunch when the rain's like this.”\n"
         "He puts the wipe back. “Would you see what Tess thinks of that trestle before they come? "
         "I had to turn it sideways to let a woman with two shopping bags through.”")
      "Anwar cleared the glass and read the next departure aloud."
      :pattern "ask ?thing to clear the glass")
    (Beat "heard-tess" "ask-trestle" tess.id
      (+ "Tess looks up from a line of pins she'd been moving from one hand to the other. "
         "Beside the Ticket Box marker, there's a little run of clean shelf where she hasn't put anything.\n"
         "“Only two hems left,” she says. “It's the choir children. They want an inch to grow into, "
         "and they want to be able to walk today. I thought I could finish here before the bus. "
         "The table will hold if you can stop the leg from swinging.”\n"
         "You tell her what Anwar said about the bags. She tucks the pins into the fold of her tape. "
         "“Then we need the table inside its square or folded against the wall. Don't leave it halfway.”")
      "Tess asked you to leave enough room for passengers, whether or not she could finish here."
      :pattern "ask ?thing about the trestle" :after #("read-time"))
    (Beat "checked-foot" "test-trestle" frame
      (+ "You hold the top steady with one palm and work the loose leg back and forth. "
         "The sound isn't split wood. It's the little square-headed adjuster knocking in its plate. "
         "There are two old chalk lines on the floor where the trestle's feet used to go. "
         "Folded against the wall it would be out of everyone's way.\n"
         "Mae told you this morning that you could come to the press for tools. "
         "You remember the square end on the bench key.")
      "You found the loose adjuster and saw two ways to clear the aisle."
      :pattern "test ?thing" :after #("heard-tess"))
    (Beat "found-key-entry" "read-stock" stock-tag.id
      (+ "The crate tag has the workshop entries crowded against its lower edge. "
         "The little box next to BENCH KEY is blank. Nobody has signed it out, then. "
         "The tally for yesterday's crates carries on across the back, in a much neater hand. "
         "You leave the tag where you found it, square on its shelf.")
      "The Crate Room stock tag showed that the bench key had not been lent out."
      :pattern "read ?thing" :after #("checked-foot"))
    (Beat "borrowed-key" "borrow-key" mae.id
      (+ "The Wash Apron marker is above the spot where the damp stops. Mae is hanging up her apron "
         "there, with both ties in one hand. You show her how far the trestle leg swings.\n"
         "“A quarter turn, then see if it holds,” she says. “You don't need to drive it in.” "
         "She steps back through the press for the key on the hook. When she comes back, "
         "she puts the " (key.attribute "hue" period) " handle across your palm. "
         "“Give it to Anwar when you're finished. He comes round here to pass me the shelter count.”")
      "Mae lent you the bench key and agreed that Anwar could bring it back."
      :pattern "ask ?thing to lend the bench key" :after #("found-key-entry")
      :reveal #(#(key.id "pack")) :group "table-use")
    (Beat "steadied-table" "steady-trestle" frame
      (+ "The key catches just before it sits square. You take it off and try again. Then you give "
         "the adjuster the little turn Mae showed you and test the leg before you put any weight on it. "
         "The catch stays put this time. You draw the trestle back inside its chalk marks.\n"
         "Tess comes over with the wrapped hems. She sets them on the top and rests one finger "
         "against the edge while a bus passenger passes behind her. There's room. "
         "“Good,” she says. “Now I can make the second one the same as the first.”")
      "You steadied the trestle inside its floor marks and left Tess a place to sew."
      :pattern "tighten ?thing" :after #("borrowed-key") :carry #(key.id)
      :reveal #(#(frame square) #(mending square) #(tess.id bay.id)))
    (Beat "left-key" "return-key" anwar.id
      (+ "You put the key down by Anwar's hand instead of making him reach across the glass. "
         "He turns it so the square end points out from under his list.\n"
         "“Mae likes to see what she's getting back,” he says. “The passage is clear now? "
         "That's one less thing for everybody to work out at the same time.”")
      "Anwar took the borrowed key to return to Mae after you repaired the table."
      :pattern "give the bench key to ?thing" :after #("steadied-table") :carry #(key.id)
      :reveal #(#(key.id anwar.id)))
    (Beat "folded-table" "fold-trestle" frame
      (+ "You call to Tess before putting a hand on the top. She comes for the hems and tucks the "
         "parcel under her elbow. Then you tip the trestle just enough to fold its legs and "
         "walk the light end to the wall rack. The unfinished adjuster gives one last knock.\n"
         "“I'll take these home and spread them over the kitchen table,” Tess says. "
         "She raises the parcel to make room for a child getting out of a wet coat. "
         "“They can grow that inch there just as well.”")
      "You cleared the aisle by folding the trestle, and Tess took the hems home to finish."
      :pattern "fold ?thing" :after #("checked-foot") :group "table-use"
      :reveal #(#(frame rack) #(mending tess.id)))))

(setv TheTrestleBay
  (connected-story "The Trestle Bay" glass.id
    (+ "Rain follows you into the shelter at " (get shelter.fields "address")
       " in beads on your cuffs. The sign over the door says Lime Fold, but the running water "
       "outside is in Orchard Bank. You can make out the bus route through the damp glass. "
       "The last two digits are a blur. Anwar is by the shelf with his wipe. "
       "Every time somebody sits down in Trestle Bay there is a little knock, like a shoe striking wood.")
    "Find the departure time and clear the aisle. You can repair the worktable for Tess or fold it away before passengers arrive."
    {"left-key" #("worked-under-cover" "Beyond the glass, a pair of headlights shows in the rain. You can still hear Tess's scissors.")
     "folded-table" #("made-room-to-wait" "The rain brings everybody to the door at once. The first person in steps well clear so the next can follow.")}
    beats
    :rooms [glass.id shelter.id tickets.id bay.id bank.id lime.id press.id apron.id crates.id]
    :cast {anwar.id glass.id tess.id tickets.id mae.id apron.id}
    :props {stock-tag.id None apron-marker.id None key.id hook wipe.id None ticket-marker.id None
            frame bay.id rack bay.id square bay.id hook press.id mending frame}
    :local {frame (Entity "feature" "the trestle" #("table") "One leg has a little square-headed adjuster.")
            rack (Entity "feature" "the wall rack" #("rack") "A shallow rack leaves the middle of the bay clear.")
            square (Entity "feature" "the floor square" #("square") "Two old chalk marks show where the feet go.")
            hook (Entity "feature" "the keeper's hook" #("hook") "The bench key hangs behind the keeper's rail.")
            mending (Entity "feature" "the wrapped hems" #("hems" "mending") "Tess has wrapped two lengths of cloth so the wet won't get at them.")}
    :fixtures [stock-tag.id apron-marker.id wipe.id ticket-marker.id]
    :aliases {anwar.id #("Anwar") tess.id #("Tess") mae.id #("Mae")
              stock-tag.id #("stock tag") apron-marker.id #("Apron marker")
              key.id #("bench key") wipe.id #("wipe") ticket-marker.id #("ticket marker")}
    :details
    {shelter.id "The inside of the shelter is narrow enough that an open umbrella stops the whole queue."
     glass.id "A timetable and a hand-written stop name are behind the glass. The shelf is set well above a child's elbow."
     tickets.id "There is a faint shadow under the Ticket Box marker. Tess is waiting here with her sewing tape."
     bay.id "You can see the chalk marks on the floor of the bay. The rack on the wall is just the width of the trestle when folded."
     bank.id "The rain runs away down Orchard Bank in stripes. The shelter door is at number 46."
     lime.id "The press is uphill on Lime Fold. You can smell the wood of the wet crates."
     press.id "The staff door is under the sign at 44 Lime Fold. Mae told you that you could come through to fetch tools today."
     apron.id "At the Wash Apron the Apron marker is up out of the splash. Mae keeps the ties of her apron clear of the wet floor."
     crates.id "The stock tag is on the Crate Room shelf, clear of the worn rims of the crates."
     stock-tag.id "The stock tag lists yesterday's crates and a line for the borrowed bench key."
     apron-marker.id "The wooden Apron marker shows where to hang the damp cloths."
     key.id "The bench key has a square end and a worn stripe across one side."
     wipe.id "The shelf wipe is folded into a thin strip."
     ticket-marker.id "The little Ticket Box marker sits where the queue starts."
     tess.id "Tess has her tape looped once around her wrist."
     anwar.id "Anwar is smoothing the same crease in his passenger list."
     mae.id "Mae rolls the wet cuff of her apron up out of the way."}
    :answers {"when is the next bus" bus-time "where is the trestle" trestle-position
              "who has the bench key" key-holder "where will tess finish the hems" mending-plan}
    :village village))

(defn verify-route [ending]
  (setv session (AdventureSession (instance TheTrestleBay)))
  (defn turn [command expected]
    (setv reply (session.turn command))
    (assert (in expected reply) #(command expected reply))
    (print (+ "> " command "\n" reply "\n")))
  (print (+ "PLAYTHROUGH " ending "\n\n" (session.look) "\n"))
  (turn "When is the next bus?" "condensation")
  (turn "Take the wipe." "belongs where it is")
  (turn "Ask Anwar to clear the glass." next-bus)
  (turn "When is the next bus?" (+ (get shelter.fields "address") " at " next-bus))
  (turn "Go to Lime Fold Shelter." "open umbrella")
  (turn "Go to Ticket Box." "Tess is waiting")
  (turn "Examine the ticket marker." "queue starts")
  (turn "Ask Tess about the trestle." "an inch to grow into")
  (turn "Go to Lime Fold Shelter." "open umbrella")
  (turn "Go to Trestle Bay." "chalk marks")
  (turn "Where is the trestle?" "rocks into the waiting aisle")
  (turn "Test the trestle." "adjuster knocking")
  (if (= ending "worked-under-cover")
    (do
      (turn "Go to Lime Fold Shelter." "open umbrella")
      (turn "Go to Orchard Bank." "number 46")
      (turn "Go to Lime Fold." "wet crates")
      (turn "Go to 44 Lime Fold." "staff door")
      (turn "Take the bench key." "out of reach")
      (assert (= (get session.world.positions key.id) hook))
      (turn "Go to Crate Room." "stock tag")
      (turn "Read the stock tag." "Nobody has signed it out")
      (turn "Go to Orchard Press." "staff door")
      (turn "Go to Wash Apron." "Apron marker")
      (turn "Examine the Apron marker." "hang the damp cloths")
      (turn "Ask Mae to lend the bench key." "quarter turn")
      (turn "Who has the bench key?" "You're carrying")
      (turn "Drop the bench key." "set down")
      (turn "Who has the bench key?" "at Wash Apron")
      (turn "Take the bench key." "pick up")
      (turn "Go to Orchard Press." "staff door")
      (turn "Go to Lime Fold." "wet crates")
      (turn "Go to Orchard Bank." "number 46")
      (turn "Go to 46 Orchard Bank." "open umbrella")
      (turn "Go to Trestle Bay." "chalk marks")
      (turn "Fold the trestle." "already made your choice")
      (turn "Tighten the trestle." "There's room")
      (turn "Go to Lime Fold Shelter." "open umbrella")
      (turn "Go to Timetable Glass." "hand-written stop name")
      (turn "Give the bench key to Anwar." "Tess's scissors")
      (assert (= (get session.world.positions frame) square))
      (assert (= (get session.world.positions mending) square))
      (assert (= (get session.world.positions key.id) anwar.id))
      (turn "Where is the trestle?" "inside the floor square")
      (turn "Who has the bench key?" "Anwar has")
      (turn "Where will Tess finish the hems?" "on the repaired trestle"))
    (do
      (turn "Fold the trestle." "kitchen table")
      (assert (= (get session.world.positions frame) rack))
      (assert (= (get session.world.positions mending) tess.id))
      (assert (= (get session.world.positions key.id) hook))
      (turn "Where is the trestle?" "still needs repair")
      (turn "Who has the bench key?" "on its hook")
      (turn "Where will Tess finish the hems?" "will finish them at home")))
  (assert (= session.world.ending ending)))

(defn verify-sampler []
  (setv rng (random.Random 2046)
        results (Counter (gfor n (range 36) (get (sample-one TheTrestleBay rng None "story") "ending"))))
  (assert (= (set results) #{"worked-under-cover" "made-room-to-wait"}) results)
  (print (dict results)))

(when (= __name__ "__main__")
  (cond
    (= (cut sys.argv 1 None) ["--play"]) (play-connected TheTrestleBay)
    (= (cut sys.argv 1 None) ["--check-sampler"]) (verify-sampler)
    True (do (verify-route "worked-under-cover") (verify-route "made-room-to-wait") (verify-sampler))))
