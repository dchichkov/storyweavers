"The Gap Between Steps. Luka finds a place for the pencils by Gita's door."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [at-item connected-story])
(import storylisps.village.checks.replay [run-story-check])

(setv village (Village)
      tin (village.fact "luka-pond-pocket-tin")
      gloves (village.fact "luka-pond-gloves")
      roar (village.fact "northmere-roar")
      lead (village.fact "northmere-roar-lead")
      kim-mat (village.fact "northmere-29-northmere-lane-doormat")
      caliper (village.fact "kim-ross-caliper")
      notebook (village.fact "kim-ross-notebook")
      satchel (village.fact "kim-ross-satchel")
      bottle (village.fact "kim-ross-water-bottle")
      gita-mat (village.fact "northmere-31-mirror-turn-doormat")
      luka (village.one tin.id "owner")
      kim (village.one caliper.id "owner")
      gita (village.fact "gita-sen")
      origin (village.one luka.id "home")
      kim-home (village.one kim-mat.id "kept-at")
      gita-home (village.one gita-mat.id "kept-at")
      basin (village.one origin.id "street")
      lane (village.one kim-home.id "street")
      mirror (village.one gita-home.id "street")
      hook "ross-roar-hook"
      dog-bed "ross-dog-rug"
      work "ross-tryout-table"
      gita-table "sen-hall-table"
      side-gap "sen-narrow-side-gap"
      low-gap "sen-low-shelf-gap"
      stub "luka-pencil-stub"
      cup "narrow-upright-pencil-cup"
      tray "short-flat-pencil-tray"
      measurements "kim-clearance-notes"
      width 48
      overhead 50
      cup-width 42
      upright-height 76
      tray-height 24)

(assert (= (get luka.fields "age") 8))
(assert (= (get kim.fields "role") "turner"))
(assert (= (get roar.fields "species") "dog"))
(assert (= (roar.one "owner") kim.id))
(assert (= (roar.one "home") (kim.one "home") kim-home.id))
(assert (= (lead.one "used-with") roar.id))
(assert (= (gita.one "home") gita-home.id))
(assert (in gita.id (kim.targets "neighbor")))
(assert (in lane.id (basin.targets "joins")))
(assert (in mirror.id (lane.targets "joins")))
(assert (< cup-width width))
(assert (< tray-height overhead upright-height))
(for [[item owner room slot use] [[tin luka origin "shelf" "keep"] [gloves luka origin "hook" "warm"]
                                  [lead kim kim-home "hook" "walk"] [kim-mat kim-home kim-home "floor" "wipe"]
                                  [caliper kim kim-home "hook" "measure"] [notebook kim kim-home "desk" "record"]
                                  [satchel kim kim-home "hook" "carry"] [bottle kim kim-home "shelf" "drink"]
                                  [gita-mat gita-home gita-home "floor" "wipe"]]]
  (assert (= (item.one "owner") owner.id))
  (assert (= (village.initial-placement item.id) #(room.id slot)))
  (assert (= (get item.fields "use") use)))

(defn fit-answer [world]
  (cond
    (and (= (.get world.positions cup) side-gap)
         (= (.get world.positions stub) cup))
      f"The {cup-width}-millimetre cup fits in the {width}-millimetre slot. Gita can see a pencil standing up and reach it from above."
    (and (= (.get world.positions tray) low-gap)
         (= (.get world.positions stub) tray))
      f"The {tray-height}-millimetre tray slides under the shelf with the pencil flat. There are {overhead} millimetres of headroom."
    True "Gita hasn't tried either holder in its intended position yet."))

(defn dog-answer [world]
  (if (and (= (.get world.positions roar.id) dog-bed)
           (= (.get world.positions lead.id) hook)
           (= (.get world.positions kim-mat.id) kim-home.id)
           (= (.get world.positions gita-mat.id) gita-home.id))
    "Roar is on its rug after its walk. Kim hung up the lead, and the two doormats are clear."
    "Kim hasn't finished with Roar at the step yet."))

(setv GapBetweenSteps
  (connected-story
    "The Gap Between Steps" origin.id
    "You're Luka Pond. Gita would like a place for a pencil at the door where people borrow one to write a note. She tried a mug on the mat and kicked it with the edge of her shoe. Kim said to bring one of the actual pencils. You've put the shortest one you could find in your tin."
    "Help make a pencil holder Gita can use while leaving both doorways clear."
    {"try-the-upright-cup" #("the-pencil-you-can-see" "Gita opens the door and looks straight at the pencil sticking up beside the shelf. “I could tell it was there before I took a step.” She writes a note and puts the stub back the same way.")
     "try-the-low-tray" #("the-pencil-under-the-shelf" "Gita slides the tray out with one finger. You can still set a folded note on the ledge above it. She writes her first word, pushes the tray back, and reaches for her coat without moving either one.")}
    #((Beat "bring-the-short-pencil" "bring-the-tin-and-gloves" tin.id
        "You put on your gloves and open the tin once to check the stub. It really is short. You close the lid before the walk to Northmere Lane. Kim asked you to wait at the outside of the mat until Roar is in."
        "Luka brought the pencil stub in his own tin and wore his gloves."
        :reveal #(#(tin.id "pack") #(gloves.id "pack")) :pattern "bring the pencil in ?thing")
      (Beat "bring-roar-in" "wait-for-the-doorway" kim.id
        "At number 29 you wait at one edge of the mat. Kim comes back with Roar on its lead and goes straight to the dog rug to unclip it. They hang the lead up before waving you in. You wipe your shoes and set the tin beside a narrow paper cup and a low card tray."
        "Kim finished Roar's walk and cleared the threshold before Luka could set up the trial."
        :after #("bring-the-short-pencil") :carry #(tin.id)
        :reveal #(#(roar.id dog-bed) #(lead.id hook)) :pattern "wait for roar with ?thing")
      (Beat "check-the-two-holders" "ask-what-to-measure" kim.id
        "Kim takes a drink, tightens the cap on their bottle, and puts it into their satchel. They measure across the cup with the caliper. Then they set your stub upright and measure to its top. You thought the cup would be the smaller one because it takes up less of the table."
        "Kim showed that a narrower holder can be taller once the pencil is in it."
        :after #("bring-roar-in") :carry #(tin.id)
        :reveal #(#(caliper.id satchel.id) #(notebook.id satchel.id) #(satchel.id kim.id)
                   #(bottle.id satchel.id) #(cup "pack") #(tray "pack") #(kim.id gita-home.id))
        :pattern "compare the two holders with ?thing")
      (Beat "measure-the-openings-at-gitas" "check-the-slot-and-ledge" kim.id
        (+ "You wipe your soles on Gita's mat at 31 Mirror Turn. Kim takes out the notebook and caliper. The open slot to one side is "
           (str width) " millimetres wide, enough for the cup. The shelf is only " (str overhead)
           " millimetres above its ledge. Kim puts in the pencil upright to show why it won't go underneath. They record both openings while Gita holds the tin.")
        "Kim measured the side slot and the overhead clearance and wrote them separately."
        :after #("check-the-two-holders") :carry #(cup tray tin.id)
        :reveal #(#(caliper.id gita-table) #(notebook.id gita-table) #(measurements notebook.id) #(stub cup))
        :pattern "measure both openings with ?thing")
      (Beat "hear-what-gita-needs" "ask-which-gap-helps" gita.id
        "“I like seeing which pencils are there,” Gita says. She takes one from the cup and puts it back without looking down. Then she tries the empty tray under the shelf. “This one leaves the top free for letters. I'll be able to find it if it slides out far enough.” You hold both up while she makes room beside the door."
        "Gita tried the accessibility of the upright cup and the sliding tray before choosing."
        :after #("measure-the-openings-at-gitas")
        :pattern "ask ?thing what she needs beside the door")
      (Beat "try-the-upright-cup" "fit-the-cup-beside-the-ledge" gita.id
        "“Let's put the pencil where you can see it when you come in.” You put the cup in the narrow slot. Gita takes the stub out and drops it back in without moving the cup. Kim underlines SLOT WIDTH in the notebook so the next person measures across first."
        "Luka fitted the cup into the narrow open slot and Gita tried taking the upright pencil."
        :after #("hear-what-gita-needs") :group "pencil-holder"
        :reveal #(#(cup side-gap) #(tray gita-table))
        :pattern "try the upright holder with ?thing")
      (Beat "try-the-low-tray" "fit-the-tray-under-the-ledge" gita.id
        "“Save the top for notes.” You move the stub from the cup to the tray. The pencil lies all the way flat. Gita slides it in under the ledge, then pulls it out by its short tab and picks up the stub. Kim underlines HEADROOM in the notebook so the next person checks above the tray first."
        "Luka fitted a low tray and Gita tested pulling out its flat pencil."
        :after #("hear-what-gita-needs") :group "pencil-holder"
        :reveal #(#(stub tray) #(tray low-gap) #(cup gita-table))
        :pattern "try the low sliding holder with ?thing"))
    :rooms [origin.id basin.id lane.id kim-home.id mirror.id gita-home.id]
    :cast {kim.id kim-home.id gita.id gita-home.id roar.id kim-home.id}
    :props {tin.id None gloves.id None lead.id hook kim-mat.id None caliper.id None notebook.id None
            satchel.id None bottle.id None gita-mat.id None hook kim-home.id dog-bed kim-home.id work kim-home.id
            gita-table gita-home.id side-gap gita-home.id low-gap gita-home.id stub tin.id cup work tray work
            measurements None}
    :local {hook (Entity "feature" "Roar's lead hook" #("hook") "Kim hangs the lead clear of the mat.")
            dog-bed (Entity "feature" "Roar's rug" #("rug") "Roar can lie here out of the doorway.")
            work (Entity "feature" "Kim's tryout table" #("table") "Two paper holders can sit here.")
            gita-table (Entity "feature" "Gita's hall table" #("table") "Kim can lay the caliper down here.")
            side-gap (Entity "feature" "the narrow slot beside the shelf" #("slot") "Pencils can stick up here.")
            low-gap (Entity "feature" "the low gap beneath the shelf" #("gap") "A tray can slide out of this space.")
            stub (Entity "item" "the short pencil stub" #("pencil") "Luka carried this in his tin.")
            cup (Entity "item" "the narrow pencil cup" #("cup") "A pencil sits upright in it.")
            tray (Entity "item" "the low pencil tray" #("tray") "Pencils lie flat, with a tab for pulling it out.")
            measurements (Entity "item" "Kim's two measurements" #("measurements") "One width and one headroom figure.")}
    :open-holders {hook "on" dog-bed "on" work "on" gita-table "on" side-gap "in" low-gap "in"
                   tin.id "in" satchel.id "in" notebook.id "in" cup "in" tray "in"}
    :fixtures [tin.id gloves.id lead.id kim-mat.id caliper.id notebook.id satchel.id bottle.id gita-mat.id
               stub cup tray measurements]
    :details {kim-home.id "Kim is bringing Roar in at 29 Northmere Lane before the trial."
              gita-home.id "Gita invited you in at 31 Mirror Turn to check the space beside the door."}
    :answers {"which measurement made the holder fit" fit-answer
              "is roar back from the walk" dog-answer
              "where is the pencil stub" (fn [world] (at-item world stub))
              "where are the measurements" (fn [world] (at-item world measurements :plural True))}
    :village village))

(when (= __name__ "__main__")
  (run-story-check GapBetweenSteps
    {"try-the-upright-cup" [["Which measurement made the holder fit?" "42-millimetre cup fits in the 48-millimetre slot"]
                            ["Is Roar back from the walk?" "Kim hung up the lead"]
                            ["Where is the pencil stub?" "in the narrow pencil cup"]
                            ["Where are the measurements?" "in Kim's notebook"]]
     "try-the-low-tray" [["Which measurement made the holder fit?" "24-millimetre tray slides under the shelf"]
                         ["Is Roar back from the walk?" "the two doormats are clear"]
                         ["Where is the pencil stub?" "in the low pencil tray"]
                         ["Where are the measurements?" "in Kim's notebook"]]}))
