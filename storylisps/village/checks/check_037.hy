"The Small Mending Circle, a Coppermead story about how people like to learn."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [at-item connected-story])
(import storylisps.village.checks.replay [run-story-check])

(setv village (Village)
      period "autumn-afternoon"
      bench-brush (village.fact "copper-notice-room-long-bench-bench-brush")
      slate (village.fact "copper-notice-room-kit-booking-slate")
      button (village.fact "coppermead-button")
      cat-brush (village.fact "coppermead-button-brush")
      hush (village.fact "coppermead-hush")
      scoop (village.fact "coppermead-hush-feed-scoop")
      mat (village.fact "coppermead-21-copper-way-doormat")
      needles (village.fact "selma-kaur-needle-case")
      bag (village.fact "selma-kaur-cloth-bag")
      hat (village.fact "selma-kaur-rain-hat")
      selma (village.one needles.id "owner")
      ravi (village.one button.id "owner")
      nila (village.fact "nila-kaur")
      mira (village.fact "mira-kaur")
      home (village.one selma.id "home")
      way (village.one home.id "street")
      hall (village.one slate.id "kept-at")
      green (village.one hall.id "street")
      bench (village.one bench-brush.id "kept-at")
      ula (village.one hall.id "stewards")
      home-hook "kaur-hook"
      home-shelf "kaur-shelf"
      cushion "button-cushion"
      hen-run "hush-run"
      shade "hush-shade"
      keeper-shelf "keeper-shelf"
      hall-prop "hall-slate-hook"
      bench-table "bench-table"
      porch-seat "porch-seat"
      card "mending-card"
      swatch "practice-swatch"
      cuff "nila-cuff")

(assert (= "cat" (get button.fields "species")))
(assert (= "hen" (get hush.fields "species")))
(assert (= ravi.id (hush.one "owner") (cat-brush.one "owner") (scoop.one "owner")))
(assert (= home.id (button.one "home") (hush.one "home") (ravi.one "home") (nila.one "home")))
(assert (and (in nila.id (selma.targets "grandchild")) (in mira.id (selma.targets "grandchild"))))
(assert (in green.id (way.targets "joins")))
(assert (= hall.id (bench.one "building")))
(assert (hall.allowed? "manage" ula.id))
(for [[item owner place slot use]
      [[bench-brush hall bench "shelf" "sweep"] [slate hall hall "hook" "book"]
       [cat-brush ravi home "hook" "groom"] [scoop ravi home "shelf" "feed"]
       [mat home home "floor" "wipe"] [needles selma home "shelf" "store"]
       [bag selma home "hook" "shop"] [hat selma home "hook" "wear"]]]
  (assert (= (item.one "owner") owner.id))
  (assert (= (village.initial-placement item.id) #(place.id slot)))
  (assert (= (get item.fields "use") use)))
(assert (= (cat-brush.one "used-with") button.id))
(assert (= (scoop.one "used-with") hush.id))
(assert (bag.allowed? "lend" selma.id))
(assert (needles.allowed? "shift" selma.id))
(assert (hat.allowed? "take" selma.id))
(for [fixture [slate bench-brush]]
  (assert (fixture.allowed? "shift" ula.id))
  (assert (not (fixture.allowed? "take" mira.id))))

(defn plan-answer [world]
  (cond
    (and (= (.get world.positions card) slate.id) (= (.get world.positions selma.id) bench.id))
      "Ula booked the Long Bench for a small mending circle, and Selma is giving a shared demonstration."
    (and (= (.get world.positions card) porch-seat) (= (.get world.positions needles.id) home-shelf))
      "There is no room booking. Selma is giving doorstep help one person at a time at 21 Copper Way."
    True "Selma hasn't started either kind of mending visit yet."))

(defn pet-answer [world]
  (if (and (= (.get world.positions button.id) cushion)
           (= (.get world.positions hush.id) shade)
           (= (.get world.positions scoop.id) home-shelf))
    "Button is settled on the window cushion. Hush is scratching under cover in the run, and the scoop is back on the shelf."
    "Button is on the doormat and Hush is at the gate of the run."))

(setv SmallMendingCircle
  (connected-story
    "The Small Mending Circle" home.id
    (+ "You are Mira Kaur. Your sister Nila has turned up one sleeve so the torn cuff won't drag over the "
       (mat.attribute "base" period) " doormat at " home.name ". Selma says she can mend it, but Nila keeps tucking her hand behind her back. "
       "She wants to try the stitch herself. You want to see how it works too. On the other side of the door Hush makes its impatient sound, "
       "and Button has spread across the only dry place for anybody's feet.")
    "Help Selma arrange a shared demonstration or offer Nila one stitch at a time on the doorstep."
    {"showed-circle" #("a-circle-at-long-bench"
       "For a while you hear only a brush of cloth against the bench. Then Nila holds up her first stitch. You don't have to crowd in to see it. Selma has left room for everyone to look from their own seat.")
     "tried-doorstep" #("one-at-a-time"
       "You can see Nila's shoulders loosen when nobody asks to see the stitch. She turns her own sleeve back and calls you over when she's ready. Selma closes the case before Button can get off the cushion.")}
    #((Beat "heard-nila" "ask-to-try" nila.id
        "“Can you show me the loop without doing my cuff?” Nila asks Selma. “When someone holds the cloth for me I end up waiting for them to finish.” Selma runs her thumb along the tear. “Then I'll use a scrap to show the stitch. Can you two work out whether we need a bench or just time?”"
        "Nila wanted to make her own stitch. Selma offered to demonstrate on a separate piece of cloth."
        :pattern "ask ?thing what she wants to mend")
      (Beat "cleared-door" "sort-the-door" ravi.id
        (+ "Ravi stoops for Button's " (cat-brush.attribute "base" period) " brush. Button follows the first stroke off the mat and jumps to the window cushion. "
           "Hush has heard the feed scoop rattling and is pecking at the gate. Ravi shakes a little grain into the covered end of the run, waits for the hen to start scratching, "
           "then returns the scoop to its shelf and the brush to its hook. “Neither of them needs to watch a needle,” he says.")
        "Ravi settled Button on the cushion and Hush under cover, leaving the doormat clear."
        :after #("heard-nila") :reveal #(#(button.id cushion) #(hush.id shade))
        :pattern "ask ?thing to clear the doorstep")
      (Beat "packed-bag" "borrow-sewing" selma.id
        (+ "Selma folds a square of cloth around her " (needles.attribute "base" period) " needle case and shuts its catch. Into the "
           (bag.attribute "hue" period) " bag it goes. “You can carry this to Ula so she can see how little table we need. "
           "Wait for me to open the case. If we stay here, bring it straight back and we'll try the loose stitch on the step.”")
        "Selma lent you the cloth bag containing her closed needle case and a square for practice."
        :after #("cleared-door") :reveal #(#(bag.id "pack") #(needles.id bag.id) #(swatch bag.id))
        :pattern "ask ?thing to pack for mending")
      (Beat "heard-ula" "view-booking" ula.id
        (+ "Ula takes the " (slate.attribute "base" period) " booking slate off its hook. A blank line shows where the last booking was rubbed away. "
           "“The room is free for a little while. Let's see what will fit at the bench. If Nila would rather have a turn on your step, I'll leave it free and write you a card for that.”")
        "Ula offered a spot at the bench or a doorstep arrangement, then brought the slate to the bench."
        :after #("packed-bag") :carry #(bag.id)
        :reveal #(#(ula.id bench.id) #(slate.id bench-table))
        :pattern "ask ?thing about the booking slate")
      (Beat "cleared-bench" "check-seat" bench-brush.id
        (+ "Ula gets her " (bench-brush.attribute "base" period) " bench brush down from the keeper's shelf. She sweeps the flakes off the gap between two seats so your bag can sit flat. "
           "“There would be room for Selma to show the loop from here,” Ula says. “It would be the same lesson even if she did it on her own step. "
           "Ask what would make it easier for Nila to try.” She puts the brush back before she reaches for the chalk.")
        "Ula cleared room at the bench and left her brush on its keeper's shelf."
        :after #("heard-ula") :carry #(bag.id) :pattern "ask about ?thing")
      (Beat "booked-circle" "book-bench" ula.id
        "“We could try it together if you leave us enough room to move our elbows,” you say. Ula writes ‘short stitches, Long Bench’ on the slate and tucks the booking card against it. “Come round with Selma. If Nila wants a minute of quiet first, ask her to save a seat on the end.”"
        "Ula reserved the Long Bench for a short shared demonstration and filed the card on the slate."
        :after #("cleared-bench") :carry #(bag.id) :group "mending-plan"
        :reveal #(#(card slate.id) #(slate.id hall-prop)) :pattern "book the bench with ?thing")
      (Beat "brought-family" "bring-family" selma.id
        (+ "Selma lifts her " (hat.attribute "hue" period) " rain hat from the hook. Nila pulls her ragged sleeve down just far enough to cover her watch. "
           "“I think I'm ready,” she says. “Let me watch the first loop and then ask me if I want to do it.” "
           "You hand Selma the bag for the walk. She and Nila go ahead together toward Bell Green.")
        "Selma took her hat and went with Nila to the Long Bench. You agreed to meet them there."
        :after #("booked-circle") :carry #(bag.id)
        :reveal #(#(selma.id bench.id) #(nila.id bench.id) #(bag.id selma.id) #(hat.id selma.id))
        :pattern "tell ?thing the bench is booked")
      (Beat "showed-circle" "start-circle" bench.id
        "Selma sets the bag and case side by side and pulls out the scrap. With her first stitch she leaves a loop big enough for you to see from two seats away. Nila tries it on her own cuff. “I left enough room to pull the thread through this time.” She turns her wrist, then holds it still so you can see where the needle went in."
        "Selma started the shared lesson at the Long Bench, then Nila stitched her own cuff."
        :after #("brought-family")
        :reveal #(#(bag.id bench-table) #(needles.id bench-table) #(swatch bench-table) #(cuff nila.id))
        :pattern "start the mending at ?thing")
      (Beat "chose-door" "leave-bench-free" ula.id
        "“I think she'd like to try one where it doesn't matter how long she takes.” Ula carries the slate back to its hook without putting a booking on it. She writes the address on a little card and draws one chair beside the number. “One at a time, then. That will tell people to leave space on the mat.”"
        "Ula left the hall unbooked and gave you a card for the doorstep."
        :after #("cleared-bench") :carry #(bag.id) :group "mending-plan"
        :reveal #(#(slate.id hall-prop) #(card "pack")) :pattern "ask ?thing to leave the bench free")
      (Beat "tried-doorstep" "arrange-door-help" selma.id
        "You and Selma put the card on the porch seat so someone at the gate can read it. “We'll save the bench for another day,” she tells Nila. “Try pulling only till the ends meet.” Nila draws the thread through her cuff, stops, and loosens it by half a finger. “That feels right,” she says, bending her wrist. Selma gives her the scrap for another try, then shuts the needle case and slides it back onto the shelf."
        "Selma arranged one-at-a-time doorstep help and returned the closed case to her shelf."
        :after #("chose-door") :carry #(bag.id card)
        :reveal #(#(card porch-seat) #(bag.id home-hook) #(needles.id home-shelf) #(swatch nila.id) #(cuff nila.id))
        :pattern "show the doorstep card to ?thing"))
    :rooms [home.id way.id green.id hall.id bench.id]
    :cast {selma.id home.id ravi.id home.id nila.id home.id ula.id hall.id
           button.id mat.id hush.id hen-run}
    :props {mat.id None bench-brush.id keeper-shelf slate.id hall-prop needles.id home-shelf
            bag.id home-hook hat.id home-hook cat-brush.id home-hook scoop.id home-shelf
            home-hook home.id home-shelf home.id cushion home.id hen-run home.id shade home.id
            keeper-shelf bench.id hall-prop hall.id bench-table bench.id porch-seat home.id
            card None swatch None cuff nila.id}
    :local {home-hook (Entity "feature" "the hall hook" #("hall hook") "Selma's bag and rain hat hang just inside, beside Button's brush.")
            home-shelf (Entity "feature" "the hall shelf" #("hall shelf") "Selma keeps her closed case and Ravi keeps the scoop here, above the mat.")
            cushion (Entity "feature" "the window cushion" #("window cushion") "Button can watch the street without lying across the mat.")
            hen-run (Entity "feature" "the gate of the hen run" #("hen run") "The run is alongside the path. The gate stays latched.")
            shade (Entity "feature" "the covered end of the run" #("covered end") "Hush likes to scratch in the dry earth here.")
            keeper-shelf (Entity "feature" "the keeper's shelf" #("keeper shelf") "The bench brush belongs on this high shelf.")
            hall-prop (Entity "feature" "the slate hook" #("slate hook") "The booking slate hangs here between visits.")
            bench-table (Entity "feature" "the table at the bench" #("bench table") "A narrow table lets you lay out a folded bag beside the bench.")
            porch-seat (Entity "feature" "the porch seat" #("porch seat") "There is room for a card and exactly one waiting person.")
            card (Entity "item" "the mending card" #("card") "Ula wrote down where to wait for mending.")
            swatch (Entity "item" "the practice scrap" #("swatch" "scrap") "A square of cloth for showing the stitch without touching the cuff.")
            cuff (Entity "feature" "Nila's cuff" #("cuff") "The seam has opened where her sleeve catches against her watch.")}
    :details {home.id "On the front path at 21 Copper Way, you can talk without having to squeeze through the door. Beyond the mat a chair stands under the porch roof."
              way.id "At the corner of Copper Way the gutter carries a thin thread of water away from the houses."
              green.id "There is enough dry pavement along Bell Green to stop and talk without standing in the road."
              hall.id (+ "Copper Notice Room is at " (get hall.fields "address") ". A hook for the booking slate is beside the entrance.")
              bench.id "A long bench has a small table at one end. A gap wide enough for two elbows still separates the middle seats."
              button.id "Button watches each moving hand from where it can see the front step."
              hush.id "Hush kicks grains and husks backwards when it scratches."}
    :aliases {selma.id #("selma") ravi.id #("ravi") ula.id #("ula") nila.id #("nila")
              slate.id #("booking slate" "slate") bench-brush.id #("bench brush")}
    :fixtures [mat.id cat-brush.id scoop.id needles.id hat.id bench-brush.id slate.id]
    :open-holders {slate.id "on" porch-seat "on" bench-table "on" bag.id "in"
                   mat.id "on" cushion "on" keeper-shelf "on" hall-prop "on"}
    :answers {"what sort of mending visit did we arrange" plan-answer
              "where is the mending card" (fn [world] (at-item world card))
              "where is the needle case" (fn [world] (at-item world needles.id))
              "where is selma's rain hat" (fn [world] (at-item world hat.id))
              "where did the animals settle" pet-answer}
    :village village))

(when (= __name__ "__main__")
  (run-story-check SmallMendingCircle
    {"showed-circle" [["What sort of mending visit did we arrange?" "booked the Long Bench"]
                      ["Where is the mending card?" "on Copper Notice Room booking slate"]
                      ["Where is the needle case?" "on the table at the bench"]
                      ["Where is Selma's rain hat?" "Selma Kaur has"]
                      ["Where did the animals settle?" "window cushion. Hush is scratching"]]
     "tried-doorstep" [["What sort of mending visit did we arrange?" "There is no room booking"]
                       ["Where is the mending card?" "on the porch seat"]
                       ["Where is the needle case?" "with the hall shelf"]
                       ["Where is Selma's rain hat?" "with the hall hook"]
                       ["Where did the animals settle?" "the scoop is back on the shelf"]]}))
