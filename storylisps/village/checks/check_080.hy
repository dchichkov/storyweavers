"The Stamp on the Step. Lena gets the library envelopes through a rainy afternoon."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [at-item connected-story])
(import storylisps.village.checks.replay [run-story-check])

(setv village (Village)
      box-tag (village.fact "school-brae-kiosk-tin-box-location-marker")
      overhang (village.fact "school-brae-kiosk-overhang")
      overhang-tag (village.fact "school-brae-kiosk-overhang-location-marker")
      clip (village.fact "school-brae-kiosk-kit-price-holder")
      twig (village.fact "fernwick-twig")
      hay (village.fact "fernwick-twig-hay-basket")
      thistle (village.fact "fernwick-thistle")
      brush (village.fact "fernwick-thistle-brush")
      mat (village.fact "fernwick-21-fern-road-doormat")
      stamp (village.fact "hal-amin-date-stamp")
      hal (village.one stamp.id "owner")
      lena (village.fact "lena-amin")
      home (village.one hal.id "home")
      kiosk (village.one clip.id "kept-at")
      box (village.one box-tag.id "kept-at")
      ava (village.one kiosk.id "stewards")
      fern (village.one home.id "street")
      lane (village.one kiosk.id "street")
      period "autumn-afternoon"
      today "14 October"
      tomorrow "15 October"
      hook "hal-threshold-hook"
      shelf "amin-hay-shelf"
      hutch "twig-hutch"
      feed-side "twig-inner-hay-side"
      nook "thistles-dry-box"
      towel "thistle-front-towel"
      now-slip "collection-14-october"
      later-slip "collection-15-october"
      envelopes "blank-library-envelopes")

(assert (= (lena.one "parent") hal.id))
(assert (= (get hal.fields "role") "librarian"))
(assert (in lane.id (fern.targets "joins")))
(for [place [box overhang]]
  (assert (= (place.one "building") kiosk.id))
  (assert (= (get place.fields "access") "public")))
(for [[animal equipment species] [[twig hay "rabbit"] [thistle brush "cat"]]]
  (assert (= (animal.one "owner") (equipment.one "owner") hal.id))
  (assert (= (animal.one "home") home.id))
  (assert (= (equipment.one "used-with") animal.id))
  (assert (= (get animal.fields "species") species)))
(for [[item holder keeper slot] [[box-tag box ava "shelf"] [overhang-tag overhang ava "shelf"]
                                 [clip kiosk ava "hook"] [hay home hal "shelf"]
                                 [brush home hal "hook"] [stamp home hal "hook"]]]
  (assert (= (village.initial-placement item.id) #(holder.id slot)))
  (assert (item.allowed? "shift" keeper.id))
  (assert (not (item.allowed? "take" lena.id))))
(assert (= (village.initial-placement mat.id) #(home.id "floor")))
(assert (not (mat.allowed? "shift" hal.id)))

(defn pickup-answer [world]
  (cond
    (= (.get world.positions now-slip) clip.id)
      f"You collected the library envelopes on {today}. Ava clipped up the stamped receipt."
    (and (= (.get world.positions later-slip) clip.id) (= (.get world.positions envelopes) box.id))
      f"Ava is holding the library envelopes for {tomorrow}. They'll be in the Tin Box."
    True "You haven't agreed the pickup day with Ava yet."))

(defn animal-answer [world]
  (if (and (= (.get world.positions twig.id) feed-side) (= (.get world.positions thistle.id) towel))
    "Twig is on the inner side of its hutch with fresh hay. Thistle came out to the dry towel."
    "Hal hasn't finished the afternoon animal round."))

(setv StampOnTheStep
  (connected-story
    "The Stamp on the Step" home.id
    "You're Lena Amin. Ava has brought a packet of blank library envelopes to the kiosk, and Dad said he would collect them on his way round. He hasn't got as far as the step. Rain is blowing under Twig's hutch lid and Thistle has tracked a row of wet paws inside. Dad calls Ava to say you might come yourself if she'll take a dated slip. Ava says she'll keep the packet till tomorrow if the rain stays like this."
    "Help Dad finish at home and give Ava a dated plan for the library's packet."
    {"collect-on-the-fourteenth" #("the-envelopes-come-home-today" "You tuck the packet flat inside your coat. This time you can tell why Dad always puts the date near a corner. It's the first thing you see when you turn the paper back.")
     "book-the-fifteenth" #("tomorrow-in-the-tin-box" "From under the overhang you watch Ava write tomorrow beside the stamped date. The rain has gone from big drops to a noise you can hear all the way across Cress Lane. Nobody has to hurry home with a paper packet in it.")}
    #((Beat "clear-a-dry-threshold" "check-the-mat-and-towel" mat.id
        (+ "You wipe your soles on the " (mat.attribute "base" period) " mat and look along Thistle's wet footprints. "
           "The last one is on the edge of the towel Dad laid out for the cat. You put the dry half nearer the cat's box. "
           "“Now we can get to the door without putting a shoe there,” Dad says.")
        "Lena and Hal made room at the threshold and set a dry place beside Thistle's box."
        :pattern "clear the threshold beside ?thing")
      (Beat "bring-in-the-wet-hay" "ask-dad-to-feed-twig" hal.id
        (+ "Dad closes the hutch flap on the windward side and takes down Twig's "
           (hay.attribute "base" period) " hay basket. You hold the door for him while he puts fresh hay in the inner part. "
           "Twig gives the tray one thump, then hops round the divider to eat. Dad returns the basket to the shelf.")
        "Hal put fresh hay behind the divider, moved Twig to the dry side and returned the basket."
        :after #("clear-a-dry-threshold") :reveal #(#(twig.id feed-side) #(hay.id shelf))
        :pattern "help ?thing put dry hay to the hutch")
      (Beat "give-thistle-a-choice" "settle-thistle" hal.id
        (+ "Dad takes Thistle's " (brush.attribute "base" period) " brush off the hook and waits beside the towel with it. "
           "Thistle puts one paw out, then climbs onto the dry half and settles. Dad draws the brush once along its back. "
           "When it turns to look at him he hangs the brush back up. “We can finish that later if it comes back for more.”")
        "Thistle came onto the towel. Hal kept the grooming brief and replaced the brush."
        :after #("bring-in-the-wet-hay") :reveal #(#(thistle.id towel) #(brush.id hook))
        :pattern "ask ?thing to wait for thistle")
      (Beat "make-both-dated-slips" "date-the-two-choices" stamp.id
        (+ "With the animals in, Dad sits on the step and sets the " (stamp.attribute "hue" period) " date stamp beside him. "
           f"He presses {today} onto one slip for you to sign if you collect it yourself, and rolls the date on to {tomorrow} on another for Ava to keep if she holds it. "
           "“Ava is free to ask for either one,” he says. You wait for the ink to dry before you put one slip behind the other.")
        "Hal authorized a same-day collection or a next-day hold on two separately dated slips."
        :after #("give-thistle-a-choice") :reveal #(#(now-slip "pack") #(later-slip "pack") #(stamp.id hook))
        :pattern "watch dad date both slips with ?thing")
      (Beat "get-under-the-overhang" "find-the-dry-side" overhang-tag.id
        (+ "You step in below the " (overhang-tag.attribute "hue" period) " marker and take the slips out from the dry side of your coat. "
           "Ava leans over just far enough to see the dates. “Let's look at the packet before you tell me which date you want.”")
        "Lena took both dry slips into shelter and showed Ava the two dates."
        :after #("make-both-dated-slips") :carry #(now-slip later-slip)
        :pattern "shelter both slips at ?thing")
      (Beat "check-the-packet" "compare-the-dry-storage" box-tag.id
        (+ "The packet is in a brown wrapper beside the "
           (box-tag.attribute "hue" period) " marker. Ava opens the tin to show you how it shuts. "
           "“It kept my receipts dry last week. If your jacket won't take that whole packet, it'll keep here another night.” "
           "You hold the packet against the front of your coat without taking it off the counter.")
        "Ava showed Lena the dry Tin Box and checked that the packet was small enough to carry."
        :after #("get-under-the-overhang") :pattern "check the packet by ?thing")
      (Beat "collect-on-the-fourteenth" "sign-for-today" clip.id
        (+ "You sign under the " today " stamp. Ava clips the receipt into the "
           (clip.attribute "hue" period) " holder and hands you the packet. “That date says the envelope left with you,” she says. "
           "You make sure the wrapper is fully inside your coat before you move toward the door.")
        "Ava recorded today's pickup and handed Lena the library envelopes."
        :after #("check-the-packet") :group "collection-day" :carry #(now-slip)
        :reveal #(#(now-slip clip.id) #(envelopes "pack")) :pattern "sign for pickup today at ?thing")
      (Beat "book-the-fifteenth" "leave-tomorrows-slip" clip.id
        (+ "You give Ava the slip stamped " tomorrow ". “I'll bring Dad,” you tell her. "
           "Ava clips the slip out where she'll see it before opening. She lowers the packet into the Tin Box and shuts the lid on it. "
           "You keep today's blank signature line in your pocket, where it can't be mistaken for the receipt.")
        "Ava recorded the next-day hold and put the unopened packet in the Tin Box."
        :after #("check-the-packet") :group "collection-day" :carry #(later-slip)
        :reveal #(#(later-slip clip.id) #(envelopes box.id)) :pattern "arrange a hold until tomorrow at ?thing"))
    :rooms [home.id fern.id lane.id kiosk.id overhang.id box.id]
    :cast {hal.id home.id ava.id overhang.id twig.id hutch thistle.id nook}
    :props {mat.id None stamp.id hook hay.id shelf brush.id hook hook home.id shelf home.id hutch home.id
            feed-side hutch nook home.id towel home.id box-tag.id None overhang-tag.id None clip.id None
            now-slip None later-slip None envelopes box.id}
    :local {hook (Entity "feature" "the front hook" #("hook") "Hal keeps his date stamp and brush here.")
            shelf (Entity "feature" "the hay shelf" #("shelf") "The basket lives above the dry side of the hutch.")
            hutch (Entity "feature" "Twig's hutch" #("hutch") "Rain comes in when the flap on the windward side stays open.")
            feed-side (Entity "feature" "the inner hay side" #("dry side") "A divider keeps the inside sheltered.")
            nook (Entity "feature" "Thistle's box" #("cat box") "Thistle can watch the rain from here.")
            towel (Entity "feature" "the dry towel" #("towel") "The dry half is next to Thistle's box.")
            now-slip (Entity "item" "the same-day receipt" #("today's slip") f"Stamped {today}, with a line for the signature.")
            later-slip (Entity "item" "the next-day hold slip" #("tomorrow's slip") f"Stamped {tomorrow}, with a space for the name.")
            envelopes (Entity "item" "the library envelopes" #("packet") "A paper packet of blank envelopes.")}
    :aliases {hal.id #("dad" "hal") ava.id #("ava") box-tag.id #("tin box marker")
              overhang-tag.id #("overhang marker") clip.id #("price holder") stamp.id #("date stamp")}
    :details {home.id "At 21 Fern Road, there's a dry strip beside the mat."
              overhang.id "Just inside the kiosk the overhang gives you room to fold your coat away from the rain."
              box.id "The public waiting counter has the Tin Box on the far end."}
    :fixtures [mat.id stamp.id hay.id brush.id box-tag.id overhang-tag.id clip.id now-slip later-slip envelopes]
    :open-holders {hook "on" shelf "on" hutch "in" feed-side "on" nook "in" towel "on" clip.id "in"}
    :answers {"when does the packet leave the kiosk" pickup-answer
              "have we settled the animals" animal-answer
              "where are the library envelopes" (fn [world] (at-item world envelopes True))
              "where is the date stamp" (fn [world] (at-item world stamp.id))
              "where is today's receipt" (fn [world] (at-item world now-slip))}
    :village village))

(when (= __name__ "__main__")
  (run-story-check StampOnTheStep
    {"collect-on-the-fourteenth" [["When does the packet leave the kiosk?" today]
                                 ["Have we settled the animals?" "Thistle came out to the dry towel"]
                                 ["Where are the library envelopes?" "You're carrying"]
                                 ["Where is the date stamp?" "on the front hook"]
                                 ["Where is today's receipt?" "in School Brae Kiosk price holder"]]
     "book-the-fifteenth" [["When does the packet leave the kiosk?" tomorrow]
                          ["Have we settled the animals?" "Twig is on the inner side"]
                          ["Where are the library envelopes?" "at Tin Box"]
                          ["Where is the date stamp?" "on the front hook"]
                          ["Where is today's receipt?" "You're carrying"]]}))
