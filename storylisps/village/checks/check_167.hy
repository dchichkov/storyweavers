"The Box That Stays Level. Arno decides what his model needs to carry outside."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [at-item connected-story])
(import storylisps.village.checks.replay [run-story-check])

(setv village (Village)
      snow (village.fact "primrose-snow")
      lead (village.fact "primrose-snow-lead")
      mat (village.fact "primrose-21-primrose-road-doormat")
      ruler (village.fact "sacha-noel-pocket-ruler")
      bag (village.fact "sacha-noel-cloth-bag")
      notebook (village.fact "sacha-noel-notebook")
      sacha-tin (village.fact "sacha-noel-pocket-tin")
      boat (village.fact "arno-noel-toy-boat")
      tin (village.fact "arno-noel-pocket-tin")
      gloves (village.fact "arno-noel-gloves")
      sacha (village.one lead.id "owner")
      arno (village.one boat.id "owner")
      home (village.one mat.id "kept-at")
      road (village.one home.id "street")
      hooks "noel-lead-hook"
      rug "snow-hall-rug"
      table "noel-model-table"
      outside "noel-outer-wall-ledge"
      box "clear-lidded-water-box"
      wrap "soft-boat-wrap"
      tab "dry-boat-tab"
      stripes "paired-level-stripes"
      card "sacha-water-test-page")

(assert (= (get snow.fields "species") "dog"))
(assert (= (snow.one "owner") sacha.id))
(assert (= (lead.one "used-with") snow.id))
(assert (= (snow.one "home") (sacha.one "home") (arno.one "home") home.id))
(assert (= (arno.one "parent") sacha.id))
(assert (= (get arno.fields "age") 10))
(for [[item owner slot use] [[lead sacha "hook" "walk"] [mat home "floor" "wipe"]
                            [ruler sacha "hook" "measure"] [bag sacha "hook" "shop"]
                            [notebook sacha "desk" "record"] [sacha-tin sacha "shelf" "keep"]
                            [boat arno "shelf" "float"] [tin arno "shelf" "keep"] [gloves arno "hook" "warm"]]]
  (assert (= (item.one "owner") owner.id))
  (assert (= (village.initial-placement item.id) #(home.id slot)))
  (assert (= (get item.fields "use") use)))

(defn carrying-answer [world]
  (cond
    (and (= (.get world.positions box) table)
         (= (.get world.positions boat.id) wrap)
         (= (.get world.positions wrap) bag.id)
         (= (.get world.positions tab) wrap)
         (= (.get world.positions bag.id) outside))
      "The water box stayed on the table. Arno carried the dry wrapped boat and checked that its bow was still by the tab."
    (and (= (.get world.positions boat.id) box)
         (= (.get world.positions box) outside)
         (= (.get world.positions stripes) box)
         (= (.get world.positions card) notebook.id))
      "Arno carried the floating boat in the clear box. Sacha watched the water against two stripes and noted where Arno stopped to level it."
    True "Arno hasn't finished the carrying test yet."))

(defn dog-answer [world]
  (if (and (= (.get world.positions snow.id) rug)
           (= (.get world.positions lead.id) hooks)
           (= (.get world.positions mat.id) home.id))
    "Snow is on its rug after the walk. Sacha put away its lead and the mat is free."
    "Sacha is still getting back with Snow."))

(setv BoxThatStaysLevel
  (connected-story
    "The Box That Stays Level" home.id
    "You're Arno Noel. Your boat floated in a clear box on the table. When you tried to carry the box as far as the door, the water rose all the way up one side and the boat bumped the lid. The lid kept everything in. You want to bring the model out to the wall without the boat knocking about inside."
    "Test a way to carry the boat past the doorway and show what happened on the way."
    {"check-the-dry-carry" #("leave-the-water-on-the-table" "You open the wrap and see the bow right beside the little tab. Sacha asks where the water is. “On the table,” you say. You can tell them exactly which part of the test you left behind.")
     "check-the-level-carry" #("two-stripes-in-view" "You put the box down and the water touches both stripes again. Sacha points at the stop they marked in the book. You hadn't felt your left elbow go down. Now you know where it happened.")}
    #((Beat "wait-for-snow" "make-room-for-the-lead" sacha.id
        "You pick the box up off the doormat before Sacha comes back. They bring Snow in on its lead, wipe their boots, and unclip it on the rug. When the lead is back on its hook, they come to the table. “We need that clear route if we're going to try it. Snow can lie here while we walk to the wall.”"
        "Sacha settled Snow in its own place and cleared the doorway."
        :reveal #(#(box table) #(snow.id rug) #(lead.id hooks)) :pattern "ask ?thing to clear the way")
      (Beat "draw-the-water-line" "measure-where-it-floats" sacha.id
        "Sacha takes the lid off and holds their pocket ruler against the clear side. You set the boat in the water again. When the box is flat they write down the height in their notebook. They dig two strips of tape from their tin. You pull on your gloves for the walk, then open your own tin and take out a paper tab for the boat's dry place."
        "Sacha measured the level line and Arno prepared a reference tab for a dry trial."
        :after #("wait-for-snow")
        :reveal #(#(ruler.id table) #(notebook.id table) #(sacha-tin.id table) #(boat.id box)
                   #(stripes table) #(gloves.id "pack") #(tab table) #(tin.id table) #(card notebook.id))
        :pattern "measure the still water with ?thing")
      (Beat "compare-the-carries" "ask-what-needs-to-move" sacha.id
        "Sacha puts the lid back. You lift one end just a little and watch the water cover the first mark. “I couldn't see that from above,” you say. They lay their cloth bag beside an old dry wrap. “The boat can go dry if that's all you want out there. If you take it floating, let me watch the sides while you look where you're going.”"
        "Sacha and Arno saw the difference between carrying the model dry and observing the water level."
        :after #("draw-the-water-line") :reveal #(#(bag.id table) #(wrap table))
        :pattern "ask ?thing what has to go to the wall")
      (Beat "pack-the-boat-dry" "keep-the-boat-tucked" sacha.id
        "“I only need to bring the boat out.” Sacha helps you lift it out and blot it. You fold the wrap round its sides and put your paper tab at the bow. Sacha lends you their cloth bag and you lay the bundle flat inside. The clear box stays where you floated it."
        "Arno made a dry supported bundle and left the water box on the table."
        :after #("compare-the-carries") :carry #(gloves.id) :group "carry-plan"
        :reveal #(#(boat.id wrap) #(tab wrap) #(wrap bag.id) #(bag.id "pack") #(sacha.id road.id))
        :pattern "pack just the dry boat with ?thing")
      (Beat "check-the-dry-carry" "open-the-dry-bundle-at-the-wall" outside
        "You hold the cloth bag underneath instead of letting it swing by one handle. At the wall you set it down and lift one corner of the wrap. The bow hasn't slipped away from the tab. Sacha lets you fold it back up so you can take it in again."
        "Arno carried the dry boat to the wall and checked that it stayed aligned in the wrap."
        :after #("pack-the-boat-dry") :carry #(bag.id)
        :reveal #(#(bag.id outside)) :pattern "check the dry bundle on ?thing")
      (Beat "attach-the-level-stripes" "put-a-mark-on-each-side" sacha.id
        "“I'd like to see it float all the way.” Sacha helps you put two strips at the ruler height, one at each end. The water touches both when the box is level on the table. Sacha keeps the notebook so they can watch and make a mark if the water goes above a stripe. You take the closed box in both gloved hands."
        "Arno kept the floating model and added two calibrated visible reference stripes."
        :after #("compare-the-carries") :carry #(gloves.id) :group "carry-plan"
        :reveal #(#(stripes box) #(notebook.id sacha.id) #(box "pack") #(sacha.id road.id))
        :pattern "mark both ends for the walk with ?thing")
      (Beat "check-the-level-carry" "let-sacha-watch-the-water" outside
        "You walk a few steps with Sacha. At the last one they say “Left,” and you stop. The water is above that stripe. You lift your left elbow a little and wait until Sacha can see both lines again. Then you carry it to the wall and set it down. They put a dot beside the place you stopped."
        "Sacha observed a tilt by the stripes, Arno levelled the box, and Sacha recorded the stop."
        :after #("attach-the-level-stripes") :carry #(box)
        :reveal #(#(box outside)) :pattern "check the floating boat on ?thing"))
    :rooms [home.id road.id]
    :cast {sacha.id home.id snow.id home.id}
    :props {lead.id hooks mat.id None ruler.id None bag.id None notebook.id None sacha-tin.id None
            boat.id None tin.id None gloves.id None hooks home.id rug home.id table home.id outside road.id
            box mat.id wrap None tab tin.id stripes sacha-tin.id card None}
    :local {hooks (Entity "feature" "the lead hook" #("hook") "Snow's lead stays clear of the step.")
            rug (Entity "feature" "Snow's rug" #("rug") "Snow can settle here when the two people go out.")
            table (Entity "feature" "the model table" #("table") "The water is still here while the box stands flat.")
            outside (Entity "feature" "the low outside wall" #("wall") "A bundle or flat box can rest here.")
            box (Entity "item" "the clear water box" #("box") "A lid keeps the shallow water in.")
            wrap (Entity "item" "the dry boat wrap" #("wrap") "A soft fold holds both sides.")
            tab (Entity "item" "the paper bow tab" #("tab") "The bow should stay next to it.")
            stripes (Entity "feature" "the two level stripes" #("stripes") "The still water touches both at the same height.")
            card (Entity "item" "Sacha's water note" #("note") "There is space to record the water against the marks.")}
    :open-holders {hooks "on" rug "on" table "on" outside "on" mat.id "on" box "in" wrap "in"
                   tin.id "in" sacha-tin.id "in" bag.id "in" notebook.id "in"}
    :fixtures [lead.id mat.id ruler.id bag.id notebook.id sacha-tin.id boat.id tin.id gloves.id
               box wrap tab card]
    :details {home.id "The front mat at 21 Primrose Road must be clear for Snow."
              road.id "Just outside the Noel home there's a level spot on a low wall."}
    :answers {"what did you carry to the wall" carrying-answer
              "is snow back from the walk" dog-answer
              "where is the clear water box" (fn [world] (at-item world box))
              "where is the boat" (fn [world] (at-item world boat.id))}
    :village village))

(when (= __name__ "__main__")
  (run-story-check BoxThatStaysLevel
    {"check-the-dry-carry" [["What did you carry to the wall?" "dry wrapped boat"]
                            ["Is Snow back from the walk?" "the mat is free"]
                            ["Where is the clear water box?" "on the model table"]
                            ["Where is the boat?" "in the dry boat wrap"]]
     "check-the-level-carry" [["What did you carry to the wall?" "watched the water against two stripes"]
                              ["Is Snow back from the walk?" "Sacha put away its lead"]
                              ["Where is the clear water box?" "on the low outside wall"]
                              ["Where is the boat?" "in the clear water box"]]}))
