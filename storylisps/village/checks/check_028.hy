"The Small Measure, a Birchfield story about doing a job small enough to do yourself."

(import random)
(import collections [Counter])
(import storylisps.adventures.runtime [AdventureSession Beat Entity])
(import storylisps.adventures.sampling [sample-one])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [at-item connected-story instance])
(import storylisps.village.checks.replay [replay-route run-story-check])

(setv village (Village)
      context "spring-afternoon"
      bottle (village.fact "noel-kim-water-bottle")
      noel-hat (village.fact "noel-kim-rain-hat")
      beads (village.fact "ari-kim-tally-beads")
      ari-hat (village.fact "ari-kim-rain-hat")
      notebook (village.fact "ari-kim-notebook")
      gloves (village.fact "ari-kim-gloves")
      glint (village.fact "birchfield-glint")
      basket (village.fact "birchfield-glint-hay-basket")
      mat (village.fact "birchfield-29-birch-walk-doormat")
      tape (village.fact "tess-lark-tape-measure")
      noel (village.one bottle.id "owner")
      ari (village.one beads.id "owner")
      tess (village.one tape.id "owner")
      kim-home (village.one ari.id "home")
      tess-home (village.one tess.id "home")
      orchard (village.one kim-home.id "street")
      birch (village.one tess-home.id "street")
      kim-hook "kim-hat-hook"
      kim-shelf "kim-shelf"
      kim-desk "kim-desk"
      tess-hook "tess-tape-hook"
      tess-shelf "tess-hay-shelf"
      table "tess-worktable"
      low-peg "low-door-peg"
      canvas "spare-canvas"
      pocket "door-pocket"
      roll "travel-roll")

(assert (= (ari.one "parent") noel.id))
(assert (in tess.id (noel.targets "neighbor")))
(assert (= (get ari.fields "age") 3))
(assert (= (get tess.fields "role") "tailor"))
(assert (in birch.id (orchard.targets "joins")))
(assert (= 4 (get beads.fields "count")))
(assert (= tess.id (glint.one "owner")))
(assert (= tess-home.id (glint.one "home")))
(assert (= "rabbit" (get glint.fields "species")))
(assert (= glint.id (basket.one "used-with")))
(assert (in basket.id (glint.targets "equipment")))
(assert (= tess-home.id (mat.one "owner")))
(assert (= (village.initial-placement mat.id) #(tess-home.id "floor")))
(assert (not (get mat.fields "portable")))
(for [[item owner place slot purpose]
      [[bottle noel kim-home "shelf" "drink"] [noel-hat noel kim-home "hook" "wear"]
       [beads ari kim-home "hook" "count"] [ari-hat ari kim-home "hook" "wear"]
       [notebook ari kim-home "desk" "record"] [gloves ari kim-home "hook" "warm"]
       [basket tess tess-home "shelf" "feed"] [tape tess tess-home "hook" "measure"]]]
  (assert (= slot (get item.fields "slot")))
  (assert (= place.id (get (village.initial-placement item.id) 0)))
  (assert (= owner.id (item.one "owner")))
  (assert (= purpose (get item.fields "use")))
  (assert (item.allowed? "shift" owner.id)))

(defn measure-answer [world]
  (if (in "counted-loops" world.story)
    (+ "Ari counted " (str (get beads.fields "count"))
       " places for fingers on the folded canvas. They drew one loop for each place in the notebook. "
       "Tess checked the folded width with her tape.")
    "Ari has brought the beads and notebook to count the places for fingers."))

(defn made-answer [world]
  (cond
    (= (.get world.positions canvas) pocket)
      (+ "Tess made a door pocket. It hangs on the low peg at " kim-home.name ".")
    (= (.get world.positions canvas) roll)
      "Tess made a travel roll. Noel is carrying it, and Ari knows which tie to pull."
    True "The spare canvas has not been made into anything yet."))

(setv SmallMeasure
  (connected-story
    "The Small Measure" kim-home.id
    (+ "At " kim-home.name " the cuffs of Ari's gloves are caught together on the door hook. "
       "Noel sees you at the door and holds up both empty hands. "
       "“Every time we get to the step, one of us is holding something the other one needs.” "
       "Ari is three. At the word holding, they hide both hands in their sleeves. "
       "Tess down on Birch Walk has offered them a scrap of canvas. They have been asked to come and tell her what it should do.")
    "Help Ari measure with Tess and choose a way to keep the gloves close at the door or on the way out."
    {"fixed-pocket" #("pocket-at-child-height"
       (+ "Back at the door, Ari puts in one hand without looking and comes up with both gloves. "
          "They do it again, slower, to be certain, then tuck the pair back in."))
     "packed-roll" #("gloves-ready-to-go"
       "Noel takes the roll by its strap. Ari walks out beside him with both hands empty. At the bottom of the step they ask to carry it together.")}
    #((Beat "heard-noel" "ask-door" noel.id
        (+ "You ask what happens at the door. Noel puts a hand under his "
           (bottle.attribute "base" context) " bottle just in time to stop it rolling off the shelf. "
           "“That's what happens. I reach up for our hats and start to run out of hands.” "
           "He puts the bottle upright and lifts down his " (noel-hat.attribute "hue" context)
           " hat. Ari puts on their " (ari-hat.attribute "hue" context)
           " one all the way, then pushes it back just enough to look out. "
           "“Would making a place for the gloves help,” Noel asks, “or would you like something you could bring along?”")
        "Noel explained the problem at the door and both Kims put on their rain hats."
        :reveal #(#(noel-hat.id noel.id) #(ari-hat.id ari.id))
        :pattern "ask ?thing about the doorstep")
      (Beat "packed-measuring-kit" "bring-measures" ari.id
        (+ "“Tess measures things,” you say. “What will you take?” Ari frees the beads from the hook, "
           "then holds the notebook closed against their chest. “This is what I write on.” "
           "Noel hands them both gloves. Neither hand will fit into a sleeve now, so they carry the armful with elbows out. "
           "“You can give me something if it gets too much,” Noel says. They look at him for a while. “I'll tell you when.”")
        "Ari brought the beads, notebook and gloves to use in the decision."
        :after #("heard-noel")
        :reveal #(#(beads.id ari.id) #(notebook.id ari.id) #(gloves.id ari.id))
        :pattern "ask ?thing about measuring")
      (Beat "walked-to-tess" "walk-to-tess" noel.id
        (+ "Noel lifts the bottle by its lid. “We can take it along. Tess will want to see what rolls.” "
           "They go down Orchard Bank and along Birch Walk, keeping to the drier side of the pavement. "
           "By " tess-home.name ", Ari has managed to put the notebook under the gloves without losing a bead.")
        "Noel took the bottle for comparison and walked with Ari to Tess's place."
        :after #("packed-measuring-kit")
        :reveal #(#(bottle.id noel.id) #(noel.id tess-home.id) #(ari.id tess-home.id))
        :pattern "walk to tess with ?thing")
      (Beat "checked-canvas" "check-canvas" tess.id
        (+ "Tess nudges the " (basket.attribute "base" context)
           " basket to the end of the shelf. Glint stops nosing the corner of the "
           (mat.attribute "base" context) " mat and hops out of the way. “That's my bit of canvas,” Tess says, "
           "smoothing it on the table. She marks a fold with her " (tape.attribute "hue" context)
           " tape measure. “A little hanging pocket would fit inside your door. Or I could make a roll wide enough "
           "for the bottle as well. There's enough for either. If we split it into two, nothing will have a bottom.”")
        "Tess cleared the worktable, checked the available canvas with her tape measure and explained the two possible projects."
        :after #("walked-to-tess") :reveal #(#(tape.id table))
        :pattern "ask ?thing to check the canvas")
      (Beat "counted-loops" "count-loops" ari.id
        (+ "When Tess says width, Ari puts the gloves on the folded cloth and counts "
           (str (get beads.fields "count")) " spots with the beads, one for each finger that needs room. "
           "They put four uneven loops on one page. “The little one is my finger,” they tell Tess. "
           "Tess puts the end of her tape where the first loop begins. “Then that is where we start.” "
           "Ari scribbles a short line below the loops. “At home I want to be able to reach up. Out walking I want to be able to open it.”")
        "Ari used the four tally beads to mark finger room and Tess used their starting line to place her tape."
        :after #("checked-canvas")
        :pattern "count the finger spaces with ?thing")
      (Beat "made-pocket" "make-pocket" tess.id
        (+ "“Let's leave the gloves at the door,” you say. Tess turns the fold up instead of over to one side. "
           "Ari holds one gloved hand to the page. “Low enough for my hand like this.” "
           "Tess stitches a loop onto the back and puts her tape back on its hook. As she offers the pocket to Noel, "
           "she tells him to use the low peg they already have. “Ask Ari how far down the glove should sit.”")
        "Tess used the canvas for a door pocket and handed it to Noel."
        :after #("counted-loops") :group "canvas-project"
        :reveal #(#(canvas pocket) #(pocket noel.id) #(tape.id tess-hook))
        :pattern "make a door pocket with ?thing")
      (Beat "took-pocket-home" "take-pocket-home" noel.id
        (+ "On the way back Ari tries the loop over a mittened thumb. Noel walks with the bottle and the pocket, "
           "the little notebook wedged into Ari's coat where it won't get wet. At " kim-home.name
           ", Noel puts his bottle upright on the shelf. “Here we are. Show me low.”")
        "Noel and Ari took the pocket home and put Noel's bottle back on the shelf."
        :after #("made-pocket")
        :reveal #(#(noel.id kim-home.id) #(ari.id kim-home.id) #(bottle.id kim-shelf))
        :pattern "walk home with ?thing")
      (Beat "fixed-pocket" "fit-pocket" ari.id
        (+ "Ari stretches to touch the low peg from the step. Noel hooks the pocket there with one finger. "
           "“Is that low?” he asks. Ari slides their gloves inside and takes a moment to push them back together as a pair. "
           "“I think you should write that one down,” Noel says. They put the notebook on the desk, open at the four loops.")
        "Noel hung the pocket at Ari's chosen height. Ari put the gloves inside it and set the notebook on the desk."
        :after #("took-pocket-home")
        :reveal #(#(pocket low-peg) #(gloves.id pocket) #(notebook.id kim-desk))
        :pattern "fit the pocket with ?thing")
      (Beat "made-roll" "make-roll" tess.id
        (+ "Ari spreads their fingers where they drew the four loops. “For the way out,” you say. "
           "Tess folds the canvas back over the bottle, with space alongside for the gloves, and stitches two ties on the outside. "
           "She brings the ends down to Ari's hands before she puts the tape back on its hook. "
           "“Try the short one first,” she says. “If that's in reach, the long one will follow.”")
        "Tess used the canvas for a travel roll with two ties that Ari can reach."
        :after #("counted-loops") :group "canvas-project"
        :reveal #(#(canvas roll) #(roll table) #(tape.id tess-hook))
        :pattern "make a travel roll with ?thing")
      (Beat "packed-roll" "pack-roll" ari.id
        (+ "Ari pushes the gloves beside Noel's bottle and pulls the short tie until it holds. "
           "“Look,” Noel says, letting one hand go. “I still have a hand.” "
           "Ari puts the notebook down on the table. “Leave it here. If you make another one for somebody, "
           "they can start where I started.” Tess promises to keep the page open. Noel lifts the roll by its strap.")
        "Ari packed the gloves and Noel's bottle together. Noel took the roll and Ari left the measurement page with Tess."
        :after #("made-roll")
        :reveal #(#(gloves.id roll) #(bottle.id roll) #(roll noel.id) #(notebook.id table)
                  #(noel.id birch.id) #(ari.id birch.id))
        :pattern "pack the roll with ?thing"))
    :rooms [kim-home.id orchard.id birch.id tess-home.id]
    :cast {noel.id kim-home.id ari.id kim-home.id tess.id tess-home.id}
    :props {bottle.id kim-shelf noel-hat.id kim-hook beads.id kim-hook ari-hat.id kim-hook
            notebook.id kim-desk gloves.id kim-hook glint.id tess-home.id basket.id tess-shelf
            mat.id None tape.id tess-hook kim-hook kim-home.id kim-shelf kim-home.id kim-desk kim-home.id
            tess-hook tess-home.id tess-shelf tess-home.id table tess-home.id low-peg kim-home.id
            canvas table pocket None roll None}
    :local {kim-hook (Entity "feature" "the hat hook" #("hook") "It's on the high rail by the door.")
            kim-shelf (Entity "feature" "the Kim shelf" #("shelf" "bottle shelf") "There is just enough space to stand the bottle on its base.")
            kim-desk (Entity "feature" "Ari's desk" #("desk") "A little table under the window where a notebook can lie open.")
            tess-hook (Entity "feature" "Tess's hook" #("tape hook") "A small brass hook within reach of the worktable.")
            tess-shelf (Entity "feature" "the hay shelf" #("hay shelf") "A shelf wide enough to slide Glint's basket to one side.")
            table (Entity "feature" "Tess's worktable" #("worktable" "table") "It has a smooth place for laying out cloth and paper.")
            low-peg (Entity "feature" "the low peg" #("peg") "Ari can touch it with one hand from the step.")
            canvas (Entity "item" "the spare canvas" #("canvas") "It's a whole rectangle with just one crease across the middle.")
            pocket (Entity "item" "the door pocket" #("pocket") "Tess sewed one broad opening and a hanging loop.")
            roll (Entity "item" "the travel roll" #("roll") "Two ties keep the bottle and gloves together. The shorter tie sits within Ari's reach.")}
    :details {kim-home.id "A low peg sits below the coat hooks. Near the door there is a shelf with a lip that doesn't quite stop a bottle."
              orchard.id "The pavement drops towards the gutter here. A little strip beside the shop wall gleams after rain."
              birch.id "Between the trees the kerb broadens. You can see the next number on the door without stepping off the path."
              tess-home.id (+ "Glint scrapes at the edge of the " (mat.attribute "base" context)
                              " mat. Glint's basket sits up on a shelf and Tess's tape is by the worktable.")
              glint.id "Glint is a rabbit with an alert nose and a habit of sitting just where someone wants to stand."
              bottle.id (+ "It's " (bottle.attribute "base" context) ". The handle is big enough for two of Noel's fingers.")
              beads.id "Four wooden beads on a short cord, all free to move one at a time."
              gloves.id (+ "Small " (gloves.attribute "hue" context) " gloves with enough wool on their cuffs to catch on a hook.")
              tape.id "Tess can bring the two ends together while keeping one finger on a measurement."}
    :aliases {noel.id #("noel") ari.id #("ari") tess.id #("tess") glint.id #("rabbit")
              bottle.id #("bottle") beads.id #("beads") notebook.id #("notebook")
              gloves.id #("gloves") tape.id #("tape") mat.id #("mat") basket.id #("hay basket")}
    :fixtures [bottle.id noel-hat.id beads.id ari-hat.id notebook.id gloves.id basket.id mat.id tape.id canvas pocket roll]
    :answers {"what did we make" made-answer
              "how did ari measure" measure-answer
              "where are ari's gloves" (fn [world] (at-item world gloves.id :plural True))
              "where is noel's bottle" (fn [world] (at-item world bottle.id))
              "where is ari's notebook" (fn [world] (at-item world notebook.id))
              "where is the tape" (fn [world] (at-item world tape.id))}
    :village village
    :open-holders {kim-hook "on" kim-shelf "on" kim-desk "on" tess-hook "on"
                   tess-shelf "on" table "on" low-peg "on" pocket "in" roll "in"}))

(setv ending-questions
  {"fixed-pocket" [["What did we make?" "hangs on the low peg at 27 Orchard Bank"]
                   ["Where are Ari's gloves?" "in the door pocket"]
                   ["Where is Noel's bottle?" "on the Kim shelf"]
                   ["Where is Ari's notebook?" "on Ari's desk"]
                   ["How did Ari measure?" "counted 4 places for fingers"]]
   "packed-roll" [["What did we make?" "Noel is carrying it"]
                  ["Where are Ari's gloves?" "in the travel roll"]
                  ["Where is Noel's bottle?" "in the travel roll"]
                  ["Where is Ari's notebook?" "on Tess's worktable"]
                  ["Where is the tape?" "on Tess's hook"]]})

(defn verify-state []
  (for [[ending expected] [["fixed-pocket" {canvas pocket pocket low-peg gloves.id pocket
                                           bottle.id kim-shelf notebook.id kim-desk
                                           ari.id kim-home.id noel.id kim-home.id roll None}]
                           ["packed-roll" {canvas roll roll noel.id gloves.id roll bottle.id roll
                                          notebook.id table ari.id birch.id noel.id birch.id pocket None}]]]
    (setv [world transcript] (replay-route SmallMeasure ending (get ending-questions ending)))
    (for [[id place] (.items (| expected {mat.id tess-home.id tape.id tess-hook
                                         beads.id ari.id ari-hat.id ari.id noel-hat.id noel.id}))]
      (assert (= place (get world.positions id)) #(ending id place (get world.positions id)))))
  (setv session (AdventureSession (instance SmallMeasure)))
  (assert (in "on the hat hook" (session.turn "Where are Ari's gloves?")))
  (assert (in "belongs where it is" (session.turn "Take Ari’s gloves.")))
  (for [command ["Ask Noel about the doorstep." "Ask Ari about measuring."
                 "Walk to Tess with Noel." "Go to Orchard Bank." "Go to Birch Walk." "Go to 29 Birch Walk."]]
    (setv previous session.world reply (session.turn command))
    (assert (is-not session.world previous) #(command reply)))
  (assert (in "something to discover" (session.turn "Make a travel roll with Tess.")))
  (for [command ["Ask Tess to check the canvas." "Count the finger spaces with Ari." "Make a travel roll with Tess."]]
    (setv previous session.world reply (session.turn command))
    (assert (is-not session.world previous) #(command reply)))
  (assert (in "already made your choice" (session.turn "Make a door pocket with Tess."))))

(defn verify-sampler []
  (setv endings (Counter (gfor seed (range 48)
                         (get (sample-one SmallMeasure (random.Random seed) None "story") "ending"))))
  (assert (= (set endings) #{"pocket-at-child-height" "gloves-ready-to-go"}) endings)
  endings)

(when (= __name__ "__main__")
  (run-story-check SmallMeasure ending-questions))
