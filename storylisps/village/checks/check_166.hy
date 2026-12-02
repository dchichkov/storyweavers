"The Pot That Tilts. Arno helps test two ways to hold one pot steady."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [at-item connected-story])
(import storylisps.village.checks.replay [run-story-check])

(setv village (Village)
      shop (village.fact "primrose-potting-house")
      stack (village.fact "primrose-potting-house-terracotta-stack")
      marker (village.fact "primrose-potting-house-terracotta-stack-location-marker")
      tray (village.fact "primrose-potting-house-sand-tray")
      scoop (village.fact "primrose-potting-house-sand-tray-sorting-scoop")
      bench (village.fact "primrose-potting-house-sowing-bench")
      brush (village.fact "primrose-potting-house-sowing-bench-bench-brush")
      key (village.fact "primrose-potting-house-kit-bench-key")
      clap (village.fact "primrose-clap")
      feed (village.fact "primrose-clap-feed-scoop")
      abel (village.one shop.id "stewards")
      sacha (village.one clap.id "owner")
      arno (village.fact "arno-noel")
      home (village.one clap.id "home")
      road (village.one home.id "street")
      meadow (village.one shop.id "street")
      seed-shelf "noel-hen-feed-shelf"
      hen-yard "noel-hen-yard"
      marker-ledge "stack-visitor-ledge"
      scoop-shelf "sand-tray-scoop-shelf"
      brush-shelf "sowing-brush-shelf"
      key-hook "potting-bench-key-hook"
      sand-bed "sand-cradle"
      flat-rest "flat-label-rest"
      pot "used-terracotta-pot"
      sand "trial-portion-of-sand"
      liner "pot-sand-liner"
      tracing "pot-number-tracing"
      labels "sacha-paper-labels")

(assert (= (get clap.fields "species") "hen"))
(assert (= (feed.one "used-with") clap.id))
(assert (= (get arno.fields "age") 10))
(assert (= (arno.one "parent") sacha.id))
(assert (= (sacha.one "home") home.id))
(assert (= (get shop.fields "access") "staff"))
(assert (in meadow.id (road.targets "joins")))
(for [place [stack tray bench]]
  (assert (= (place.one "building") shop.id))
  (assert (= (get place.fields "access") "staff")))
(for [[item owner place slot use keeper] [[marker shop stack "shelf" "mark" abel]
                                         [scoop shop tray "shelf" "sort" abel]
                                         [brush shop bench "shelf" "sweep" abel]
                                         [key shop shop "hook" "adjust" abel]
                                         [feed sacha home "shelf" "feed" sacha]]]
  (assert (= (item.one "owner") owner.id))
  (assert (= (village.initial-placement item.id) #(place.id slot)))
  (assert (= (get item.fields "use") use))
  (assert (in keeper.id (get item.permissions "shift"))))

(defn setup-answer [world]
  (cond
    (and (= (.get world.positions pot) sand-bed)
         (= (.get world.positions sand) sand-bed)
         (= (.get world.positions tracing) abel.id))
      "The sand cradles the pot from outside. Abel has the tracing that could be made while the side stayed turned up."
    (and (= (.get world.positions pot) flat-rest)
         (= (.get world.positions sand) liner)
         (= (.get world.positions liner) pot)
         (= (.get world.positions labels) sand))
      "Sand inside the pot keeps it upright and holds Sacha's labels. They tried taking one without the pot tipping."
    True "Arno hasn't chosen which job the pot should do."))

(defn feed-answer [world]
  (if (and (= (.get world.positions clap.id) hen-yard)
           (= (.get world.positions feed.id) seed-shelf)
           (in "feed-clap-first" world.story))
    "Sacha fed Clap in the hen yard and put its feed scoop on the shelf at home."
    "Sacha hasn't finished feeding Clap yet."))

(setv PotThatTilts
  (connected-story
    "The Pot That Tilts" home.id
    "You're Arno Noel. Abel asked if you could help him make out an old number on a terracotta pot. The number is down by the foot, which is the bit that rolls away when you put the pot on its side. Sacha would like to stand the row labels in the same pot afterward. You want to see whether the same thing can hold it still both ways."
    "Try holding the pot with sand and choose which job you will finish today."
    {"copy-the-pot-number" #("the-side-that-stays-up" "Abel holds your rubbing against the window. One of the digits still has a gap in it, but he can see where its curve comes back. “That's my old seven,” he says. “I'd forgotten I drew it like that.”")
     "try-the-upright-labels" #("a-pot-to-pull-from" "Sacha pulls out a label and sets it back one space away. The others stand just where you left them. You put the next one low enough that the name sticks out all on its own.")}
    #((Beat "feed-clap-first" "ask-when-you-can-go" sacha.id
        "Sacha takes Clap's scoop to the hen yard and tips feed into its dish. Clap goes across on quick feet and begins to peck. Sacha puts the scoop back on the shelf and hands you the blank labels from the hall. “Sand can wait till the shop. We don't need to take the hen's scoop anywhere.”"
        "Sacha fed Clap with its own scoop and brought the unused labels to the trial."
        :reveal #(#(clap.id hen-yard) #(feed.id seed-shelf) #(labels "pack") #(sacha.id bench.id))
        :pattern "ask ?thing when the pot can be checked")
      (Beat "find-the-old-pot" "ask-for-the-scratched-pot" abel.id
        "Abel lets you into the Potting House at 50 Low Meadow. He moves the Terracotta Stack marker down to the front ledge and takes out the old pot. As soon as he tips it into your hands it turns toward the chipped bit. You lay your thumb by the faint number. “I need this side up.”"
        "Abel marked the stack and authorized Arno to use the loose pot."
        :after #("feed-clap-first")
        :reveal #(#(marker.id marker-ledge) #(pot "pack") #(abel.id tray.id))
        :pattern "ask ?thing to find the old pot")
      (Beat "try-the-sand-around-it" "sort-a-sand-cradle" abel.id
        "At Sand Tray Abel uses the sorting scoop to lift a little sand away from the stones. He pats a low pile down and lets you lay the pot in it with the number up. It takes the curve of the pot. When you press a piece of scrap paper against the side, it doesn't roll. He puts the sand scoop back before you move to the other test."
        "Abel shaped sand around the outside of the pot and showed that it could hold the side up."
        :after #("find-the-old-pot") :carry #(pot)
        :reveal #(#(pot sand-bed) #(sand sand-bed) #(scoop.id scoop-shelf) #(abel.id bench.id))
        :pattern "make the outside support with ?thing")
      (Beat "compare-the-bench-setup" "prepare-the-upright-trial" abel.id
        "Abel brings the pot to the Sowing Bench. He brushes the grit that stuck to it into a pan and puts the brush aside. With the bench key he adjusts the small rest to lie flat. Sacha lowers a paper liner into the pot. “Sand can go here instead. It will keep the labels upright and it won't run out of the hole.”"
        "Abel prepared a flat rest and Sacha showed a liner for holding sand inside the pot."
        :after #("try-the-sand-around-it")
        :reveal #(#(brush.id brush-shelf) #(key.id flat-rest) #(pot flat-rest) #(liner pot))
        :pattern "prepare the flat bench with ?thing")
      (Beat "restore-the-side-up-pot" "ask-to-finish-the-copy" abel.id
        "“Let's do your number first.” Abel takes the liner out and hangs the bench key back up. He shows you the hollow the pot left in the sand. You set it back in that hollow and his hand comes away. You can put the paper against the number without also having to stop it rolling."
        "Arno restored the outside sand cradle for Abel's rubbing."
        :after #("compare-the-bench-setup") :group "pot-job"
        :reveal #(#(pot sand-bed) #(liner flat-rest) #(key.id key-hook) #(abel.id tray.id))
        :pattern "set the pot on its side with ?thing")
      (Beat "copy-the-pot-number" "rub-over-the-stamp" abel.id
        "You rub the side of the pencil over the paper. The rough patch shows up first, then two lines that meet. Abel waits for you to find the last mark before he takes the rubbing. The empty pot hasn't had to move at all."
        "Arno made a readable trace of the stamp while the pot stayed cradled."
        :after #("restore-the-side-up-pot")
        :reveal #(#(tracing abel.id)) :pattern "copy the number with ?thing")
      (Beat "put-the-sand-inside" "prepare-the-label-pot" abel.id
        "“Let's finish the labels.” Abel brings the trial sand in a little pan and tips it into the liner. Sacha presses the first paper label down and lets go. It stays up where you can read it. Abel puts the bench key back on its hook. The sand stays inside when you lift the pot once to turn the label toward you."
        "The same trial sand went into the lined pot to hold it and to hold the labels."
        :after #("compare-the-bench-setup") :carry #(labels) :group "pot-job"
        :reveal #(#(sand liner) #(labels sand) #(key.id key-hook))
        :pattern "fill the lined pot with ?thing")
      (Beat "try-the-upright-labels" "offer-one-label" sacha.id
        "Sacha holds one label by its top and pulls it out slowly. The pot stays flat on its rest. They turn the label to read the name and push it back next to the other ones. You used the sand to hold something still inside this time."
        "Sacha tested a removable label in the stable upright pot."
        :after #("put-the-sand-inside") :pattern "try a label with ?thing"))
    :rooms [home.id road.id meadow.id shop.id stack.id tray.id bench.id]
    :cast {sacha.id home.id clap.id home.id abel.id stack.id}
    :props {marker.id None scoop.id scoop-shelf brush.id brush-shelf key.id key-hook feed.id seed-shelf
            seed-shelf home.id hen-yard home.id marker-ledge stack.id scoop-shelf tray.id brush-shelf bench.id
            key-hook shop.id sand-bed tray.id flat-rest bench.id pot stack.id sand tray.id liner None
            tracing None labels home.id}
    :local {seed-shelf (Entity "feature" "the hen feed shelf" #("shelf") "Clap's scoop belongs here.")
            hen-yard (Entity "feature" "the hen yard" #("yard") "Clap can peck at its dish here.")
            marker-ledge (Entity "feature" "the front stack ledge" #("ledge") "Abel puts the marker here to show where to wait.")
            scoop-shelf (Entity "feature" "the sand scoop shelf" #("shelf") "The sorting scoop stays at its tray.")
            brush-shelf (Entity "feature" "the bench brush shelf" #("shelf") "A dry shelf away from the grit.")
            key-hook (Entity "feature" "the keeper's key hook" #("hook") "Abel keeps the fitting key at this hook.")
            sand-bed (Entity "feature" "the hollow in the sand" #("hollow") "It can hold the curved side without rolling.")
            flat-rest (Entity "feature" "the flat bench rest" #("rest") "A level place for a loaded pot.")
            pot (Entity "item" "the old terracotta pot" #("pot") "The side has a rubbed-down number near its foot.")
            sand (Entity "feature" "the trial sand" #("sand") "A small amount of loose sand for the two trials.")
            liner (Entity "feature" "the paper liner" #("liner") "It covers the pot's drain hole during the label test.")
            tracing (Entity "item" "the number rubbing" #("rubbing") "The pencilled shapes meet at the corner.")
            labels (Entity "item" "Sacha's row labels" #("labels") "The names can stand above the sand.")}
    :open-holders {seed-shelf "on" hen-yard "in" marker-ledge "on" scoop-shelf "on" brush-shelf "on"
                   key-hook "on" sand-bed "in" flat-rest "on" pot "in" liner "in" sand "in"}
    :fixtures [marker.id scoop.id brush.id key.id feed.id pot tracing labels]
    :details {home.id "At 21 Primrose Road, Sacha has to feed Clap before leaving."
              shop.id "Abel is supervising your visit to the staff Potting House at 50 Low Meadow."}
    :answers {"what is steady now" setup-answer
              "has clap been fed" feed-answer
              "where is the sand" (fn [world] (at-item world sand))
              "where is the key" (fn [world] (at-item world key.id))}
    :village village))

(when (= __name__ "__main__")
  (run-story-check PotThatTilts
    {"copy-the-pot-number" [["What is steady now?" "sand cradles the pot from outside"]
                            ["Has Clap been fed?" "put its feed scoop on the shelf at home"]
                            ["Where is the sand?" "in the hollow in the sand"]
                            ["Where is the key?" "on the keeper's key hook"]]
     "try-the-upright-labels" [["What is steady now?" "holds Sacha's labels"]
                              ["Has Clap been fed?" "fed Clap in the hen yard"]
                              ["Where is the sand?" "in the paper liner"]
                              ["Where is the key?" "on the keeper's key hook"]]}))
