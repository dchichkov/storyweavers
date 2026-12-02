"The Bird in the Margin. Fia and Rami decide what their two glimpses can tell them."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [at-item connected-story])
(import storylisps.village.checks.replay [run-story-check])

(setv village (Village)
      bay-marker (village.fact "leat-boat-workshop-keel-bay-location-marker")
      jetty (village.fact "leat-boat-workshop-short-jetty")
      jetty-marker (village.fact "leat-boat-workshop-short-jetty-location-marker")
      key (village.fact "leat-boat-workshop-kit-bench-key")
      hide (village.fact "kingfisher-bird-hide")
      sighting (village.fact "kingfisher-bird-hide-sighting-desk")
      desk-marker (village.fact "kingfisher-bird-hide-sighting-desk-location-marker")
      window (village.fact "kingfisher-bird-hide-low-window")
      bell (village.fact "kingfisher-bird-hide-low-window-desk-bell")
      reeds (village.fact "kingfisher-bird-hide-reed-rail")
      workshop (village.one key.id "owner")
      bay (village.one bay-marker.id "kept-at")
      beni (village.one workshop.id "stewards")
      salma (village.one hide.id "stewards")
      fia (village.fact "fia-saab")
      rami (village.fact "rami-saab")
      kingfisher (village.one workshop.id "street")
      leat (village.one hide.id "street")
      cradle "keel-bay-cradle"
      bay-ledge "keel-bay-visitors-ledge"
      jetty-post "jetty-landward-post"
      centre "desk-page-holder"
      padded-shelf "low-window-felt-shelf"
      top-page "sighting-record"
      sightings-line "sighting-record-main-line"
      margin "sighting-record-margin"
      blue "fia-blue-flash-slip"
      pale "rami-pale-wing-slip"
      verified "fia-and-rami-movement-slip")

(assert (= (get fia.fields "age") 10))
(assert (= (get rami.fields "age") 16))
(assert (= (fia.one "sibling") rami.id))
(assert (= (set (fia.targets "parent")) #{beni.id salma.id}))
(assert (= (beni.one "works-at") workshop.id))
(assert (= (get workshop.fields "access") "staff"))
(assert (= (get hide.fields "access") "public"))
(assert (in leat.id (kingfisher.targets "joins")))
(for [place [sighting window reeds]]
  (assert (= (place.one "building") hide.id))
  (assert (= (get place.fields "access") "public")))
(assert (= (get jetty.fields "access") "public"))
(assert (= (jetty.one "building") workshop.id))
(for [[item owner place slot use keeper] [[bay-marker workshop bay "shelf" "mark" beni]
                                         [jetty-marker workshop jetty "shelf" "mark" beni]
                                         [key workshop workshop "hook" "adjust" beni]
                                         [desk-marker hide sighting "shelf" "mark" salma]
                                         [bell hide window "shelf" "ring" salma]]]
  (assert (= (item.one "owner") owner.id))
  (assert (= (village.initial-placement item.id) #(place.id slot)))
  (assert (= (get item.fields "use") use))
  (assert (in keeper.id (get item.permissions "shift"))))

(defn record-answer [world]
  (cond
    (= (.get world.positions verified) sightings-line)
      "The shared line says a bird moved low from the post into the reeds. They left the species blank."
    (and (= (.get world.positions blue) (.get world.positions pale) margin)
         (= (.get world.positions top-page) centre))
      "Both sightings are in the margin with their separate viewpoints. The main line stays blank until someone can join the evidence."
    True "Fia and Rami haven't submitted a record yet."))

(defn viewpoints-answer [world]
  (if (in "compare-the-two-views" world.story)
    "Fia saw blue from the Short Jetty. Rami saw a pale edge at the Low Window. That doesn't establish the same bird."
    "They haven't compared the Jetty and Low Window views yet."))

(setv BirdInTheMargin
  (connected-story
    "The Bird in the Margin" bay.id
    "You're Fia Saab. From the Short Jetty yesterday you saw a flash of blue go past the post. You have already put KINGFISHER at the top of your scrap. Rami says he saw something pale move low into the reeds at the Low Window. You want to know if that lets you both write down the same bird."
    "Check what can be seen from the marked places and put down a sighting the next watcher can trust."
    {"enter-the-shared-line" #("one-flight-on-the-line" "You turn your scrap over before you write the line with Rami. It is shorter than KINGFISHER. Next to it is enough blank space for somebody who has time to wait for another look.")
     "file-both-glimpses" #("two-glimpses-in-the-margin" "You make the arrow on your note a little longer so it reaches the word JETTY. Rami leaves his pointing the other way. The two arrows do not have to meet to tell somebody where to look.")}
    #((Beat "set-a-viewing-edge" "ask-about-moving-colour" beni.id
        "Beni moves his Keel Bay marker to the visitors' ledge. With the bench key he adjusts a padded cradle so the hull stays still. From the marked side you can see a patch of blue move across the wood as he moves a bright scrap on the bench. “Colour can travel,” he says. “You want to know what moved with it.” He puts the key away before taking you outside."
        "Beni supervised Fia on the safe visitor side and demonstrated a moving reflection."
        :reveal #(#(bay-marker.id bay-ledge) #(key.id workshop.id) #(beni.id jetty.id))
        :pattern "ask ?thing what makes a flash")
      (Beat "check-the-jetty-view" "look-from-the-short-jetty" beni.id
        "At the Short Jetty, Beni puts its marker on the landward post. You stand behind it and hold your scrap at the angle you held it yesterday. From here you can see a narrow band of water and the top of the reed edge, but not where Rami says the bird went. You write BLUE FLASH FROM HERE and keep your first word on the other side."
        "Fia checked what her Jetty position could actually show and made a location-specific note."
        :after #("set-a-viewing-edge")
        :reveal #(#(jetty-marker.id jetty-post) #(blue "pack"))
        :pattern "check the jetty view with ?thing")
      (Beat "find-the-sighting-desk" "ask-where-to-write" salma.id
        "At the hide on Leat Road, Salma sets the Sighting Desk marker at the page holder. She slides a new sheet under it. “There's room up here for what you can both say. Use the edge for what one of you saw from one place.” She takes you to the Low Window so Rami can show you where he was looking."
        "Salma set out the shared sighting page with space for separate observations."
        :after #("check-the-jetty-view") :carry #(blue)
        :reveal #(#(desk-marker.id centre) #(top-page centre) #(salma.id window.id))
        :pattern "ask ?thing how to set out the record")
      (Beat "compare-the-two-views" "check-ramis-angle" rami.id
        "Rami bends until his eyes are exactly where they were. He points at a gap you couldn't see from the Jetty. Salma moves the Low Window bell onto its felt shelf. “Leave that to me. If you want me now, wave.” Rami writes PALE EDGE FROM LOW WINDOW. “I didn't see blue,” he says. “I saw this bit turn.”"
        "Rami recorded his Low Window viewpoint and Salma kept the bell out of the quiet watch."
        :after #("find-the-sighting-desk")
        :reveal #(#(bell.id padded-shelf) #(pale "pack") #(salma.id reeds.id) #(rami.id reeds.id))
        :pattern "check the low window angle with ?thing")
      (Beat "check-the-reed-gap" "ask-where-the-views-meet" salma.id
        "At the Reed Rail, Salma points out the post in the narrow gap. You can see it from both places, just on different sides. Rami puts a finger on your scrap where his line ends. “We could wait here to see the movement once together. Or keep both scraps where someone can tell which part each of us could see.”"
        "The Reed Rail showed a common point, and both children agreed how to keep uncertainty visible."
        :after #("compare-the-two-views") :carry #(blue pale)
        :pattern "ask ?thing what both views can show")
      (Beat "watch-one-flight" "wait-for-shared-movement" rami.id
        "You set down your two scraps and hold still at the rail. Something small slips low from the post into the reeds. This time you both point toward the same gap with one finger. There is no blue or pale edge you can agree on. You write the movement on a third scrap and walk back to Salma."
        "Fia and Rami both saw a low movement and recorded only what they could agree on."
        :after #("check-the-reed-gap") :group "sighting-choice"
        :reveal #(#(verified "pack") #(salma.id sighting.id) #(blue reeds.id) #(pale reeds.id))
        :pattern "watch the gap again with ?thing")
      (Beat "enter-the-shared-line" "write-the-confirmed-line" salma.id
        "You copy the movement onto the main line at the Sighting Desk. Under SPECIES, Salma rests the tip of her pencil for a moment. You ask her to leave it. Rami points back at the rail so you can write exactly where you both stood."
        "Fia filed the corroborated movement and left identification blank."
        :after #("watch-one-flight") :carry #(verified)
        :reveal #(#(verified sightings-line)) :pattern "enter the movement with ?thing")
      (Beat "carry-both-glimpses" "preserve-the-two-views" salma.id
        "“Put both in,” you say. “I don't want someone to read my scrap and say Rami saw blue.” Salma gives you two corners of the margin. You keep JETTY with your blue arrow and Rami puts LOW WINDOW beside his pale edge. She goes to the desk to let you finish the page."
        "Fia and Rami prepared separately labelled observations to avoid treating them as one sighting."
        :after #("check-the-reed-gap") :group "sighting-choice"
        :reveal #(#(salma.id sighting.id)) :pattern "keep the two notes separate with ?thing")
      (Beat "file-both-glimpses" "add-the-margin-notes" salma.id
        "You tuck the two scraps into opposite corners of the margin. The middle line could take either name, but you leave it bare. “Next time can I put where the bird went, even if I don't see what kind?” Salma holds her hand across both scraps so they don't slide."
        "Fia filed the two uncertain glimpses as separately sourced notes."
        :after #("carry-both-glimpses") :carry #(blue pale)
        :reveal #(#(blue margin) #(pale margin)) :pattern "file the two views with ?thing"))
    :rooms [bay.id workshop.id jetty.id kingfisher.id leat.id hide.id sighting.id window.id reeds.id]
    :cast {beni.id bay.id salma.id sighting.id rami.id window.id}
    :props {bay-marker.id None jetty-marker.id None key.id None desk-marker.id None bell.id None
            cradle bay.id bay-ledge bay.id jetty-post jetty.id centre sighting.id padded-shelf window.id
            top-page None sightings-line top-page margin top-page blue None pale None verified None}
    :local {cradle (Entity "feature" "the padded cradle" #("cradle") "Beni can adjust this from the staff side.")
            bay-ledge (Entity "feature" "the visitors' ledge" #("ledge") "Beni keeps you behind its line.")
            jetty-post (Entity "feature" "the landward post" #("post") "There is a view without going to the end of the jetty.")
            centre (Entity "feature" "the sighting page holder" #("holder") "Salma puts a sighting page here.")
            padded-shelf (Entity "feature" "the felt shelf" #("shelf") "The bell can sit here without clattering.")
            top-page (Entity "feature" "the sighting page" #("page") "It has a main line and a wide edge.")
            sightings-line (Entity "feature" "the main line" #("line") "An entry can include movement without a species.")
            margin (Entity "feature" "the wide margin" #("margin") "Separate notes fit here without sharing a label.")
            blue (Entity "item" "Fia's flash note" #("flash") "A blue flash from the Short Jetty.")
            pale (Entity "item" "Rami's edge note" #("edge") "A pale edge from the Low Window.")
            verified (Entity "item" "the shared movement note" #("note") "A bird moved low from the post into the reeds.")}
    :open-holders {bay-ledge "on" jetty-post "on" centre "on" padded-shelf "on"
                   top-page "on" sightings-line "on" margin "in"}
    :fixtures [bay-marker.id jetty-marker.id key.id desk-marker.id bell.id blue pale verified]
    :details {bay.id "Beni is supervising your visit to the staff workshop."
              jetty.id "The landward end gives a narrow view of the water."
              hide.id "The bird hide's public viewing places are open at 42 Leat Road."
              window.id "The Low Window shows a gap between the reeds."
              reeds.id "From the Reed Rail you can see the post from a third angle."}
    :answers {"what went into the bird record" record-answer
              "what did each person see" viewpoints-answer
              "where is the bell" (fn [world] (at-item world bell.id))
              "where is the jetty marker" (fn [world] (at-item world jetty-marker.id))}
    :village village))

(when (= __name__ "__main__")
  (run-story-check BirdInTheMargin
    {"enter-the-shared-line" [["What went into the bird record?" "a bird moved low from the post into the reeds"]
                              ["What did each person see?" "Fia saw blue from the Short Jetty"]
                              ["Where is the bell?" "on the felt shelf"]
                              ["Where is the jetty marker?" "on the landward post"]]
     "file-both-glimpses" [["What went into the bird record?" "Both sightings are in the margin"]
                           ["What did each person see?" "Rami saw a pale edge at the Low Window"]
                           ["Where is the bell?" "on the felt shelf"]
                           ["Where is the jetty marker?" "on the landward post"]]}))
