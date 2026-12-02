"The Space at the Vote Table. Sacha and Farah try two ways to show a room plan."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [at-item connected-story])
(import storylisps.village.checks.replay [run-story-check])

(setv village (Village)
      spike-tag (village.fact "primrose-cake-shop-order-spike-location-marker")
      window (village.fact "primrose-cake-shop-window-shelf")
      slip (village.fact "primrose-cake-shop-window-shelf-stock-slip")
      nook (village.fact "primrose-cake-shop-delivery-nook")
      nook-tag (village.fact "primrose-cake-shop-delivery-nook-location-marker")
      paddle (village.fact "primrose-cake-shop-kit-order-paddle")
      hall (village.fact "meadow-board-room")
      bay (village.fact "meadow-board-room-stacking-bay")
      bay-tag (village.fact "meadow-board-room-stacking-bay-location-marker")
      vote (village.fact "meadow-board-room-vote-table")
      shop (village.one paddle.id "kept-at")
      spike (village.one spike-tag.id "kept-at")
      sacha (village.one shop.id "stewards")
      farah (village.one hall.id "stewards")
      tari (village.one shop.id "workers")
      prim (village.one shop.id "street")
      meadow (village.one hall.id "street")
      count (get slip.fields "count")
      parcel-size (// count 2)
      period "autumn-afternoon"
      long-plan "plan-for-one-shared-serving-table"
      pair-plan "plan-for-two-short-serving-spots"
      first-bundle "first-covered-roll-parcel"
      second-bundle "second-covered-roll-parcel"
      crate "sachas-roll-carry-crate"
      left-seat "first-meeting-chair"
      right-seat "second-meeting-chair"
      by-table "beside-the-shared-table"
      first-spot "first-small-serving-spot"
      second-spot "second-small-serving-spot"
      checked "one-display-comparison-note")

(assert (shop.allowed? "manage" sacha.id))
(assert (hall.allowed? "manage" farah.id))
(assert (= (tari.one "works-at") shop.id))
(assert (in meadow.id (prim.targets "joins")))
(assert (= (get slip.fields "commodity") "rolls"))
(assert (= count 8))
(for [[place building] [[spike shop] [window shop] [nook shop] [bay hall] [vote hall]]]
  (assert (= (place.one "building") building.id))
  (assert (= (get place.fields "access") "public")))
(for [[item place keeper slot] [[spike-tag spike sacha "shelf"] [slip window sacha "shelf"]
                                 [nook-tag nook sacha "shelf"] [paddle shop sacha "hook"]
                                 [bay-tag bay farah "shelf"]]]
  (assert (= (village.initial-placement item.id) #(place.id slot)))
  (assert (item.allowed? "shift" keeper.id)))

(defn comparison-answer [world]
  (cond
    (and (= (.get world.positions long-plan) (.get world.positions pair-plan) vote.id)
         (= (.get world.positions left-seat) (.get world.positions right-seat) by-table)
         (= (.get world.positions first-bundle) (.get world.positions second-bundle) by-table))
      "Guests compared both diagrams side by side and chose one shared table."
    (and (= (.get world.positions long-plan) bay.id) (= (.get world.positions pair-plan) vote.id)
         (= (.get world.positions first-bundle) first-spot)
         (= (.get world.positions second-bundle) second-spot)
         (= (.get world.positions checked) vote.id))
      "Guests tried one arrangement at a time and chose two short serving spots."
    True "The room plans are ready for a test, and the group has yet to choose."))

(setv SpaceAtTheVoteTable
  (connected-story
    "The Space at the Vote Table" shop.id
    "You're Sacha Noel. The board room asked you to bring eight rolls and help work out where people should collect them. Farah would like to show two plans before anybody moves the chairs. Tari wants to know whether you can tell what a queue will do just by looking at the drawing. You set the two order sketches aside so you can take both."
    "Bring the whole order to the board room. Let people see enough of the two plans to choose."
    {"choose-from-both-drawings" #("one-shared-serving-table" "Farah leaves both pictures where the next arrivals can compare them. One of them points to the table she's actually set and asks where she should stand. Tari shows her the space between the two chairs.")
     "choose-after-two-trials" #("two-short-spots-after-a-try" "Tari carries a parcel to the farther spot. Farah stands where a new person would come in and points to the other one. For once neither of them has to move behind a chair.")}
    #((Beat "separate-the-order-sketches" "take-two-plans-from-the-spike" spike-tag.id
        (+ "You find the folded order sheets below the " (spike-tag.attribute "hue" period) " spike marker. "
           "One has a long table. The other has two small places to stop. Tari puts a pencil line under the words eight rolls on both. "
           "“The number's the same whichever one they choose,” he says.")
        "Sacha separated two plans for the same order."
        :reveal #(#(long-plan "pack") #(pair-plan "pack")) :pattern "collect both plans below ?thing")
      (Beat "check-the-whole-order" "count-the-eight-rolls" slip.id
        f"The window slip says {count} rolls. You count two parcels of {parcel-size} while Tari holds the corners open. You fold both again before you put them in the crate. Each side of the table could have the same number."
        "Sacha confirmed the stock count and packed two equal parcels."
        :after #("separate-the-order-sketches")
        :reveal #(#(first-bundle crate) #(second-bundle crate) #(crate "pack"))
        :pattern "count the rolls against ?thing")
      (Beat "use-the-nook-to-compare" "test-how-much-space-two-plans-need" nook-tag.id
        (+ "At the " (nook-tag.attribute "hue" period) " marker you pull the two plans out over the crate. "
           "The same edge will take them both, but you'll have less room to move a chair if everybody gets close to look. "
           "Tari tries turning one plan over with you still reading the other. You lose the first one for a moment.")
        "Sacha compared simultaneous display with turning one plan over."
        :after #("check-the-whole-order") :carry #(long-plan pair-plan crate)
        :pattern "compare the two plan sizes near ?thing")
      (Beat "check-the-paddles-width" "keep-the-gap-by-the-order" paddle.id
        "You hold the order paddle over the crate to show Tari how wide an arm might reach when a parcel is passed. He asks you to picture two people doing that at once. You write leave a gap on both plans, hang the paddle back and ask him to help you carry the crate to Low Meadow."
        "Sacha checked arm space with the authorized paddle and returned it before the walk."
        :after #("use-the-nook-to-compare")
        :reveal #(#(paddle.id shop.id) #(tari.id hall.id)) :pattern "mark the room to pass with ?thing")
      (Beat "take-two-chairs-out" "make-a-place-to-try" bay-tag.id
        (+ "Farah clears a space below the " (bay-tag.attribute "hue" period) " stacking-bay marker for the two chairs you need. "
           "She leaves the other chairs stacked. “If we read both drawings first,” she says, “we'll know where we want to look.” Tari lifts one chair by its back. “I want to see what happens when I have a bag and somebody is already sitting.”")
        "Farah made two chairs available and proposed comparing drawings or seating trials."
        :after #("check-the-paddles-width") :carry #(crate) :pattern "get two test chairs below ?thing")
      (Beat "show-both-plans-together" "lay-the-drawings-side-by-side" vote.id
        "You lay out both drawings at once. Farah sits below their near edge and points to each place a person could reach from a chair. Tari notices the longer table can take both parcels with a gap in the middle. “I can see both places from this chair,” Farah says. Tari asks you to hold that bit of the paper still until he can put a finger on the gap."
        "Farah and Tari compared two simultaneous diagrams before moving the seating."
        :after #("take-two-chairs-out") :group "display-order" :carry #(long-plan pair-plan)
        :reveal #(#(long-plan vote.id) #(pair-plan vote.id)) :pattern "compare both drawings on ?thing")
      (Beat "choose-from-both-drawings" "set-the-shared-table" farah.id
        "Farah calls for one shared table after she and Tari have both pointed to the middle space. You slide the two chairs back so nobody reaching for a parcel has to go round them. Both parcels go down beside the same table, far enough apart that someone can see where to wait between them."
        "Farah chose the shared table and Sacha placed both parcels and chairs around it."
        :after #("show-both-plans-together") :carry #(crate)
        :reveal #(#(left-seat by-table) #(right-seat by-table) #(first-bundle by-table) #(second-bundle by-table))
        :pattern "set the shared arrangement with ?thing")
      (Beat "test-the-first-arrangement" "try-the-long-table-first" vote.id
        "You set the long-table drawing out by itself and put both test chairs where it shows. Farah tries bringing an empty hand from the door to the middle place. Tari can get past her only after she sits. “My sleeve would be your shopping bag if you did it yourself,” he says. You draw one line on the plan where it stopped."
        "Farah and Tari enacted the long-table plan and noted an interference before seeing the second plan."
        :after #("take-two-chairs-out") :group "display-order" :carry #(long-plan pair-plan)
        :reveal #(#(long-plan vote.id) #(left-seat by-table) #(right-seat by-table))
        :pattern "try the first arrangement on ?thing")
      (Beat "choose-after-two-trials" "try-and-keep-the-two-spots" vote.id
        "You put the first drawing aside and show the second one. This time Farah waits at the first chair while Tari takes the turn behind the other. Each has room for a parcel. They agree to keep this setup. You put one parcel at each place and leave a record that the first layout was tried too."
        "Farah and Tari chose two serving spots after physically trying both layouts."
        :after #("test-the-first-arrangement") :carry #(pair-plan crate)
        :reveal #(#(long-plan bay.id) #(pair-plan vote.id) #(left-seat first-spot) #(right-seat second-spot)
                  #(first-bundle first-spot) #(second-bundle second-spot) #(checked vote.id))
        :pattern "try the other arrangement on ?thing"))
    :rooms [shop.id spike.id window.id nook.id prim.id meadow.id hall.id bay.id vote.id]
    :cast {farah.id hall.id tari.id shop.id}
    :props {spike-tag.id None slip.id None nook-tag.id None paddle.id None bay-tag.id None
            long-plan None pair-plan None first-bundle window.id second-bundle window.id crate None
            left-seat bay.id right-seat bay.id by-table vote.id first-spot hall.id second-spot hall.id checked None}
    :local {long-plan (Entity "item" "the shared-table drawing" #("first drawing") "One long table with a gap between two parcels.")
            pair-plan (Entity "item" "the two-spot drawing" #("second drawing") "Two small serving places with a chair near each.")
            first-bundle (Entity "item" "the first roll parcel" #() f"{parcel-size} rolls.")
            second-bundle (Entity "item" "the second roll parcel" #() f"{parcel-size} rolls.")
            crate (Entity "item" "the covered roll crate" #("crate") "Both parcels fit inside.")
            left-seat (Entity "feature" "the first test chair" #() "Farah can move it while the rest stay stacked.")
            right-seat (Entity "feature" "the second test chair" #() "Farah can move it while the rest stay stacked.")
            by-table (Entity "feature" "the shared serving place" #("shared table") "Two parcels can go here while readers compare both plans.")
            first-spot (Entity "feature" "the first serving spot" #() "A separate place for one parcel.")
            second-spot (Entity "feature" "the second serving spot" #() "A separate place for one parcel.")
            checked (Entity "item" "the two trials note" #() "The long table was tried first. The two spots left room for both walkers.")}
    :aliases {farah.id #("farah") tari.id #("tari") slip.id #("stock slip") paddle.id #("order paddle")}
    :details {hall.id "At 42 Low Meadow, Farah has left a path between the Stacking Bay and the Vote Table."}
    :fixtures [spike-tag.id slip.id nook-tag.id paddle.id bay-tag.id long-plan pair-plan first-bundle second-bundle crate checked]
    :open-holders {crate "in" by-table "on" first-spot "on" second-spot "on"}
    :answers {"how did the group choose the layout" comparison-answer
              "where is the first roll parcel" (fn [world] (at-item world first-bundle))
              "where is the order paddle" (fn [world] (at-item world paddle.id))}
    :village village))

(when (= __name__ "__main__")
  (run-story-check SpaceAtTheVoteTable
    {"choose-from-both-drawings" [["How did the group choose the layout?" "compared both diagrams side by side"]
                                  ["Where is the first roll parcel?" "on the shared serving place"]
                                  ["Where is the order paddle?" "at Primrose Cake Shop"]]
     "choose-after-two-trials" [["How did the group choose the layout?" "tried one arrangement at a time"]
                                 ["Where is the first roll parcel?" "on the first serving spot"]
                                 ["Where is the order paddle?" "at Primrose Cake Shop"]]}))
