"The View from the Stool. Mo waits for a clear view or watches what the cart cannot hide."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [at-item connected-story])
(import storylisps.village.checks.replay [run-story-check])

(setv village (Village)
      clip (village.fact "kingfisher-bird-hide-reed-rail-spring-clip")
      stool (village.fact "kingfisher-bird-hide-spare-stool")
      stool-marker (village.fact "kingfisher-bird-hide-spare-stool-location-marker")
      route (village.fact "kingfisher-bird-hide-kit-route-card")
      shed (village.fact "willow-fuel-shed")
      bin (village.fact "willow-fuel-shed-dry-bin")
      bin-marker (village.fact "willow-fuel-shed-dry-bin-location-marker")
      scoops (village.fact "willow-fuel-shed-scoop-shelf")
      slip (village.fact "willow-fuel-shed-scoop-shelf-stock-slip")
      barred (village.fact "willow-fuel-shed-barred-door")
      hide (village.one route.id "owner")
      reeds (village.one clip.id "kept-at")
      liv (village.one shed.id "stewards")
      mo (village.one liv.id "child")
      salma (village.one hide.id "stewards")
      leat (village.one hide.id "street")
      willow (village.one shed.id "street")
      bundles-count (get slip.fields "count")
      reed-edge "reed-rail-upper-view"
      seat-edge "stool-lower-view"
      bin-ledge "dry-bin-marker-ledge"
      tally-ledge "scoop-stock-slip-ledge"
      cart "willow-fuel-cart"
      crossing "willow-loading-strip"
      bay "willow-back-loading-bay"
      checklist "liv-loading-card"
      water-note "mo-floating-leaf-note"
      reeds-note "mo-bending-reeds-note"
      bundles (tuple (gfor index (range bundles-count) f"closed-fuel-bundle-{index}")))

(assert (= (get mo.fields "age") 5))
(assert (= (mo.one "parent") liv.id))
(assert (= (get hide.fields "access") "public"))
(assert (= (get shed.fields "access") "staff"))
(assert (in willow.id (leat.targets "joins")))
(assert (= bundles-count 3))
(for [place [reeds stool]]
  (assert (= (place.one "building") hide.id))
  (assert (= (get place.fields "access") "public")))
(for [place [bin scoops barred]]
  (assert (= (place.one "building") shed.id))
  (assert (= (get place.fields "access") "staff")))
(for [[item owner place slot use keeper] [[clip hide reeds "shelf" "clip" salma]
                                         [stool-marker hide stool "shelf" "mark" salma]
                                         [route hide hide "hook" "guide" salma]
                                         [bin-marker shed bin "shelf" "mark" liv]
                                         [slip shed scoops "shelf" "count" liv]]]
  (assert (= (item.one "owner") owner.id))
  (assert (= (village.initial-placement item.id) #(place.id slot)))
  (assert (= (get item.fields "use") use))
  (assert (in keeper.id (get item.permissions "shift"))))

(defn observation-answer [world]
  (cond
    (and (= (.get world.positions cart) bay)
         (= (.get world.positions water-note) seat-edge))
      "Mo and Salma waited on the stool side. With the cart gone, Mo saw a floating leaf go left past the dark stem."
    (and (= (.get world.positions cart) crossing)
         (= (.get world.positions reeds-note) clip.id))
      "Mo watched the reed tips bend right from the rail. Salma's low line was still blocked, so the note only shows what happened above it."
    True "Mo hasn't recorded a view yet."))

(defn shed-answer [world]
  (if (and (not (world.can-enter? barred.id))
           (= (.get world.positions bin-marker.id) bin-ledge)
           (= (.get world.positions slip.id) tally-ledge))
    f"Liv counted {bundles-count} bundles at the shed. The Barred Door and the stock rooms are still for staff."
    "Liv hasn't checked the markings and stock for this load yet."))

(setv ViewFromTheStool
  (connected-story
    "The View from the Stool" reeds.id
    "You're Mo Aster. On the low side of the hide you saw a brown leaf start to float past a dark stem. You want to know which way it went. Then the tall fuel cart stopped across part of your view. Salma did not see the leaf at all. She saw only the tops of the reeds, which were bending in the other direction."
    "Find out when the low view will open, or record what you can see while Liv works."
    {"draw-the-water-line" #("the-leaf-below-the-cart" "Salma puts her finger where the stem crosses your arrow. You move her finger back a little. “It started here, before the cart.” Then you can finish showing her.")
     "draw-the-reed-tops" #("the-part-above-the-cart" "You leave the bottom of the picture blank. Salma comes round to see the high line. A reed lets go of the others for a moment. You don't draw it until it bends again.")}
    #((Beat "show-the-hidden-line" "point-to-the-blocked-view" salma.id
        "You try to show Salma where the leaf went out of sight. She sets the spring clip from the Reed Rail shelf at the end where you can see the higher gap. It holds a corner of your page while you point. “We can still see the tops from here,” she says. “Come and show me where you saw the water.”"
        "Salma set the Reed Rail clip for a view above the cart."
        :reveal #(#(clip.id reed-edge) #(salma.id stool.id))
        :pattern "show ?thing the hidden bit of water")
      (Beat "find-the-sitting-height" "check-both-public-views" salma.id
        "Salma moves the Spare Stool marker to the edge you can use while sitting. She takes the route card from its hook and puts it flat on the seat ledge. You draw your finger along the public route out to Willow Run. “We can ask Liv at the outside gate. You stay with me, and we leave her stock rooms alone.”"
        "Salma marked the seated view and showed Mo the public route to Liv."
        :after #("show-the-hidden-line")
        :reveal #(#(stool-marker.id seat-edge) #(route.id seat-edge) #(salma.id willow.id))
        :pattern "ask ?thing how to get the low view")
      (Beat "ask-liv-about-the-cart" "listen-at-the-fuel-gate" liv.id
        (+ "Liv speaks to you at the public side of the gate at 44 Willow Run. “The cart stays until I finish those bundles. I can tell you how many.” "
           "You wait outside with Salma while Liv goes to the Dry Bin and shifts its marker onto the ledge by the ready bundles. She counts out "
           (str bundles-count) " against the stock slip at Scoop Shelf. Then she comes back by the Barred Door and leaves it secured behind her.")
        "Liv worked in the staff areas while Mo and Salma waited on the public side."
        :after #("find-the-sitting-height")
        :reveal #(#(bin-marker.id bin-ledge) #(slip.id tally-ledge) #(checklist "pack"))
        :pattern "ask ?thing when the cart will go")
      (Beat "choose-where-to-watch" "check-the-two-times" salma.id
        "Liv shows you three marks on a blank card. “One bundle each time I roll the cart past. You can see the stamps from the hide if you wait.” Salma points out the side of the rail that looks between the cart and the tall reeds. “Or we watch up there now. We won't be able to see your leaf, but we can see where the tops go.”"
        "Liv gave Mo three marks for the loading cycle, and Salma offered two observations from public viewing points."
        :after #("ask-liv-about-the-cart") :carry #(checklist)
        :reveal #(#(salma.id hide.id)) :pattern "ask ?thing where to watch while liv works")
      (Beat "wait-for-the-cart" "take-the-stool-side" salma.id
        "“I'll wait for the water.” Salma takes you back to the marked stool. You touch one mark on Liv's card each time the cart rolls into view and then stops. On the last trip Liv pushes it right through to the loading bay. The dark stem comes all the way back into view."
        "Mo and Salma waited through Liv's complete loading cycle from the marked seat."
        :after #("choose-where-to-watch") :carry #(checklist) :group "view-plan"
        :reveal (+ #(#(cart bay) #(salma.id stool.id)) (tuple (gfor item bundles #(item bay))))
        :pattern "wait for the last load with ?thing")
      (Beat "draw-the-water-line" "trace-the-floating-leaf" salma.id
        "You sit where the stool marker points. There is a brown leaf next to the dark stem again. It drifts left. The tops above it still bend the other way. You put a short mark for the stem and draw the arrow as far as you actually saw the leaf go."
        "Mo and Salma could see the floating leaf after the cart cleared the low line."
        :after #("wait-for-the-cart")
        :reveal #(#(water-note seat-edge)) :pattern "draw the leaf from the stool with ?thing")
      (Beat "use-the-higher-gap" "choose-the-reed-rail" salma.id
        "“I can draw the tops now.” Salma takes you round to the clip at the Reed Rail and shifts it a little higher for your page. She sits on the low side long enough to check the cart still covers the dark stem. “You do the arrows you can see. We'll leave the leaf till there's a clear seat.”"
        "Mo chose to record the nearer reed tips while Salma checked that the low line was still blocked."
        :after #("choose-where-to-watch") :group "view-plan"
        :reveal #(#(salma.id stool.id))
        :pattern "ask ?thing to watch the high gap")
      (Beat "draw-the-reed-tops" "trace-the-moving-reeds" reed-edge
        "You stretch the page under the clip and watch the tall line. The reeds all go one way at first. When the wind eases, the closest one straightens halfway. You draw only the tilt and the place it came back to. The cart still covers the water below."
        "Mo recorded reed movement above the cart without adding a guess about the hidden water."
        :after #("use-the-higher-gap")
        :reveal #(#(reeds-note clip.id)) :pattern "draw the reed tops at ?thing"))
    :rooms [hide.id reeds.id stool.id leat.id willow.id shed.id bin.id scoops.id barred.id]
    :closed [shed.id bin.id scoops.id barred.id]
    :cast {salma.id reeds.id liv.id willow.id}
    :props (| {clip.id None stool-marker.id None route.id None bin-marker.id None slip.id None
               reed-edge reeds.id seat-edge stool.id bin-ledge bin.id tally-ledge scoops.id
               crossing willow.id bay willow.id cart crossing checklist None water-note None reeds-note None}
              (dfor item bundles item bin.id))
    :local (| {reed-edge (Entity "feature" "the high end of the rail" #("rail") "The tips of the reeds are clear above the cart.")
               seat-edge (Entity "feature" "the marked stool edge" #("seat") "From here you can see the stem when the cart moves.")
               bin-ledge (Entity "feature" "the dry-bin ledge" #("ledge") "Liv set the marker by the bundles.")
               tally-ledge (Entity "feature" "the stock-slip ledge" #("ledge") "Only Liv handles the slip in this staff room.")
               crossing (Entity "feature" "the loading strip" #("strip") "The cart waits here between trips.")
               bay (Entity "feature" "the back loading bay" #("bay") "A parked cart here clears the water view.")
               cart (Entity "feature" "the tall fuel cart" #("cart") "The side comes high enough to block a low line of sight.")
               checklist (Entity "item" "Liv's loading card" #("card") "There is a mark for each bundle.")
               water-note (Entity "item" "the floating leaf picture" #("leaf") "The leaf drifted left past the stem.")
               reeds-note (Entity "item" "the reed tip picture" #("picture") "The tips lean right and then one straightens partway.")}
              (dfor [index item] (enumerate bundles 1)
                item (Entity "feature" f"closed bundle {index}" #() "One dry bundle ready to be moved.")))
    :open-holders {reed-edge "on" seat-edge "on" bin-ledge "on" tally-ledge "on" crossing "on" bay "in" clip.id "in"}
    :fixtures [clip.id stool-marker.id route.id bin-marker.id slip.id checklist water-note reeds-note]
    :details {hide.id "Salma can show you two quiet routes through the public hide."
              willow.id "Wait by the public side of the gate. Liv handles the staff rooms at 44 Willow Run."}
    :answers {"what did mo see" observation-answer
              "is the fuel shed open to visitors" shed-answer
              "where is the route card" (fn [world] (at-item world route.id))
              "where is the cart" (fn [world] (at-item world cart))}
    :village village))

(when (= __name__ "__main__")
  (run-story-check ViewFromTheStool
    {"draw-the-water-line" [["What did Mo see?" "a floating leaf go left"]
                            ["Is the fuel shed open to visitors?" "the stock rooms are still for staff"]
                            ["Where is the route card?" "on the marked stool edge"]
                            ["Where is the cart?" "in the back loading bay"]]
     "draw-the-reed-tops" [["What did Mo see?" "Mo watched the reed tips bend right"]
                           ["Is the fuel shed open to visitors?" "Liv counted 3 bundles"]
                           ["Where is the route card?" "on the marked stool edge"]
                           ["Where is the cart?" "on the loading strip"]]}))
