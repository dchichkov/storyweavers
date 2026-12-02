"The Log Outside, a garden visit with a public task and a quiet animal encounter."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [at-item connected-story])
(import storylisps.village.checks.replay [run-story-check])

(setv village (Village)
      hut (village.fact "haw-garden-hut")
      tool-hook (village.fact "haw-garden-hut-tool-hook")
      loop (village.fact "haw-garden-hut-tool-hook-loop")
      drip (village.fact "haw-garden-hut-drip-tray")
      scoop (village.fact "haw-garden-hut-drip-tray-sorting-scoop")
      log (village.fact "haw-garden-hut-outside-log")
      wedge (village.fact "haw-garden-hut-outside-log-log-wedge")
      route (village.fact "haw-garden-hut-kit-route-card")
      pecan (village.fact "gorsewell-pecan")
      brush (village.fact "gorsewell-pecan-brush")
      jemal (village.one hut.id "stewards")
      lou (village.one pecan.id "owner")
      home (village.one pecan.id "home")
      kit (village.fact "kit-hart")
      kiran (village.fact "kiran-patel")
      well (village.one hut.id "street")
      gorse (village.one home.id "street")
      dry-row "garden-dry-row"
      tray "garden-pot-tray"
      cover "garden-folded-cover"
      outside-sill "hart-outside-sill"
      cat-box "pecan-bedroom-box"
      rug "pecan-window-rug")

(assert (= lou.id (kit.one "parent") (brush.one "owner")))
(assert (= home.id (lou.one "home") (kit.one "home")))
(assert (= well.id (.one (village.one kiran.id "home") "street")))
(assert (in gorse.id (well.targets "joins")))
(assert (= "shy" (pecan.attribute "mood" "baseline")))
(assert (= pecan.id (brush.one "used-with")))
(assert (brush.allowed? "shift" lou.id))
(assert (= (village.initial-placement brush.id) #(home.id "hook")))
(assert (hut.allowed? "manage" jemal.id))
(for [[item room slot] [[loop tool-hook "shelf"] [scoop drip "shelf"] [wedge log "shelf"] [route hut "hook"]]]
  (assert (= hut.id (item.one "owner")))
  (assert (= (village.initial-placement item.id) #(room.id slot)))
  (assert (item.allowed? "shift" jemal.id)))
(for [room [tool-hook drip log]]
  (assert (= hut.id (room.one "building")))
  (assert (= "public" (get room.fields "access"))))

(defn activity-answer [world]
  (cond
    (= (.get world.positions tray) dry-row)
      "The tray is ready for visitors to sort the empty pots at the hut. Kit is helping Jemal."
    (= (.get world.positions tray) outside-sill)
      "Kiran and Kit sorted the empty pots at the Hart window and saw Pecan come to Lou's brush on its own."
    True "Kit is still deciding where to sort the pots."))

(setv LogOutside
  (connected-story
    "The Log Outside" hut.id
    "You are Kiran Patel. At Haw Garden Hut, Jemal has a little stack of empty clay pots from last year. Some are good enough to use for seedlings. Kit promised to help sort them, but he also wants you to see Pecan come up to Lou's brush at home. Pecan went straight into its box the last time somebody came to the window."
    "Find out where the pots can be sorted and decide what you and Kit will do."
    {"finish-public-sort" #("pots-by-the-log" "Kit turns a pot open end up. A visitor sets theirs the same way, sees the crack, and turns it back.")
     "finish-sill-sort" #("pecan-came-to-the-window" "For a moment you can see the ridge of the brush moving and the rain behind your own reflection in the window. Kit keeps his voice down until Pecan has had enough.")}
    #((Beat "read-dry-route" "read-hut-route" route.id
         "Jemal runs his finger along the route card from Tool Hook to Drip Tray. “Come in under cover this way, with coats off before the tray. The pots can go out by the log once I've checked it. If you stay by the door with a wet sleeve they all get wet again.”"
         "The route keeps wet coats away from the empty pots and takes the sorted ones to the log."
         :pattern "read the dry way on ?thing")
      (Beat "cleared-the-hook" "hang-cover" tool-hook.id
         "Jemal uses the loop on the Tool Hook for the damp cover so it clears the path. He leaves the loose clay pots where they are. Kit puts his sleeves up. “It's heavier now. It looked just like a towel till he lifted it.”"
         "Jemal hung the wet cover on the loop. The path to the pots is clear."
         :after #("read-dry-route") :reveal #(#(cover loop.id) #(kit.id tool-hook.id)) :pattern "check the hanging cover at ?thing")
      (Beat "sorted-loose-clay" "check-pots" drip.id
         "At the Drip Tray Jemal uses the little scoop to lift broken chips away from the empty pots. He puts the scoop back, then lets you turn two pots over by their rims. One has a thin crack that catches the light. He stacks the pots for visitors to check without reaching into the chips."
         "Jemal separated loose chips and got an intact stack ready for sorting."
         :after #("cleared-the-hook") :reveal #(#(tray drip.id)) :pattern "check the empty pots at ?thing")
      (Beat "braced-the-log" "try-log" log.id
         "Jemal fits the wedge so the Outside Log stays steady at the open side of the shelter. He sets an empty pot where the dry row would go and takes both hands away. “If we sort here, visitors can lay sound ones rim up and cracked ones rim down. There's room for that and enough light to check.”"
         "Jemal braced the Outside Log and showed a place to run a public sort."
         :after #("sorted-loose-clay") :reveal #(#(kit.id log.id)) :pattern "try a dry row on ?thing")
      (Beat "heard-kit" "hear-pecan-plan" kit.id
         "Kit picks soil out of a pot's rim. “People keep watching the box till Pecan won't come out. Lou puts the brush on the rug and looks down at their book. Pecan comes up by itself.” Jemal says you can take the tray to the wide sill outside Kit's place if you want to sort quietly there. He can show people the log himself later."
         "Kit offered a quiet sort at his window. Jemal agreed to lend the tray for it."
         :after #("braced-the-log") :pattern "ask ?thing what pecan does")
      (Beat "keep-tray-at-hut" "choose-hut" kit.id
         "You ask Kit to stay and show people his way of finding the small cracks. He takes the tray from Jemal and settles it on the dry row. “I'll start with the one that looks all right,” he says. “Then they'll know what the crack looks like when there is one.” Lou leaves Pecan to its rest at home."
         "The tray stayed at the hut and Kit prepared to show first-time sorters."
         :after #("heard-kit") :group "where-to-sort"
         :reveal #(#(tray dry-row)) :pattern "ask ?thing to lead at the log")
      (Beat "finish-public-sort" "sort-pots" dry-row
         "You hold a second pot beside the one Kit turned. A person waiting for their coat comes over and spots the fine line near its base. Kit sets that pot upside down and waits for the person to do the next. Jemal leaves the tray where the next visitor can reach it."
         "Kit and Kiran started the public sorting row and left the pots reachable."
         :after #("keep-tray-at-hut") :pattern "sort the pots at ?thing")
      (Beat "take-tray-to-window" "choose-sill" kit.id
         "You take the tray Jemal offered. Kit walks with you across to Gorse Way and asks Lou from the path if you can use the sill. Lou points to the wide end. “Put the pots down before you come close. I'll let you know if Pecan gets up.”"
         "Kiran carried the tray to the Hart window. Kit met Lou there."
         :after #("heard-kit") :group "where-to-sort"
         :reveal #(#(tray "pack") #(kit.id gorse.id)) :pattern "ask ?thing to sort by the window")
      (Beat "finish-sill-sort" "sort-pots" outside-sill
         "You set the tray on the sill. Kit turns a cracked pot over without letting it ring against the rest. In the glass behind it you see Lou put Pecan's brush on the rug and sit back. Pecan takes its time crossing from the box. Lou waits for it to rub its cheek against the brush before lifting it. You and Kit sort the last pot without knocking at the window."
         "The tray is sorted at the window. Pecan approached Lou's brush in the familiar room."
         :after #("take-tray-to-window") :carry #(tray)
         :reveal #(#(tray outside-sill) #(pecan.id rug) #(brush.id lou.id) #(lou.id home.id))
         :pattern "sort the pots at ?thing"))
    :rooms [hut.id tool-hook.id drip.id log.id well.id gorse.id home.id]
    :cast {jemal.id hut.id kit.id log.id lou.id gorse.id}
    :props {loop.id None scoop.id None wedge.id None route.id None pecan.id cat-box brush.id None
            tray None cover tool-hook.id dry-row log.id outside-sill gorse.id cat-box home.id rug home.id}
    :local {tray (Entity "item" "the tray of empty pots" #("tray") "Old clay pots, some with fine cracks around the base.")
            cover (Entity "item" "the wet pot cover" #("cover") "Heavy cloth damp enough to drip.")
            dry-row (Entity "feature" "the dry row by the log" #("row") "Two places to sort clay pots in good light.")
            outside-sill (Entity "feature" "the broad outside sill" #("sill") "Pots can sit here while the room inside stays quiet.")
            cat-box (Entity "feature" "Pecan's box" #("box") "Pecan goes here when the room is busy.")
            rug (Entity "feature" "the window rug" #("rug") "A familiar rug where Lou sometimes sets down the brush.")}
    :aliases {kit.id #("kit") lou.id #("lou") jemal.id #("jemal")}
    :closed [home.id]
    :fixtures [loop.id scoop.id wedge.id route.id brush.id cover tray]
    :open-holders {loop.id "on" dry-row "on" outside-sill "on" cat-box "in" rug "on"}
    :answers {"where did you sort the pots" activity-answer
              "where is the tray" (fn [world] (at-item world tray))
              "where is pecan" (fn [world] (at-item world pecan.id))
              "where is the cat brush" (fn [world] (at-item world brush.id))
              "where is the wet cover" (fn [world] (at-item world cover))}
    :village village))

(when (= __name__ "__main__")
  (run-story-check LogOutside
    {"finish-public-sort" [["Where did you sort the pots?" "visitors to sort the empty pots"]
                           ["Where is the tray?" "on the dry row by the log"]
                           ["Where is Pecan?" "in Pecan's box"]
                           ["Where is the cat brush?" "at 21 Gorse Way"]
                           ["Where is the wet cover?" "on Tool Hook loop"]]
     "finish-sill-sort" [["Where did you sort the pots?" "saw Pecan come to Lou's brush"]
                         ["Where is the tray?" "on the broad outside sill"]
                         ["Where is Pecan?" "on the window rug"]
                         ["Where is the cat brush?" "Lou Hart has"]
                         ["Where is the wet cover?" "on Tool Hook loop"]]}))
