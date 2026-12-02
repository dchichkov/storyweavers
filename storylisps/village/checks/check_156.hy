"The Count by the Tank, two ways to keep an observation of Pond intelligible."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [at-item connected-story])
(import storylisps.village.checks.replay [run-story-check])

(setv village (Village)
      asha (village.fact "asha-finn")
      orla (village.one asha.id "parent")
      finn-home (village.one asha.id "home")
      orla-pencil (village.fact "orla-finn-pencil")
      bottle (village.fact "orla-finn-water-bottle")
      notebook (village.fact "orla-finn-notebook")
      beads (village.fact "asha-finn-tally-beads")
      satchel (village.fact "asha-finn-satchel")
      cloth (village.fact "asha-finn-cloth-bag")
      pencil (village.fact "asha-finn-pencil")
      pond (village.fact "northmere-pond")
      spoon (village.fact "northmere-pond-food-spoon")
      mat (village.fact "northmere-27-basin-edge-doormat")
      aled (village.one pond.id "owner")
      pond-home (village.one pond.id "home")
      dock (village.one finn-home.id "street")
      basin (village.one pond-home.id "street")
      lookout "pond-side-window"
      seat "pond-bench-off-mat"
      tank "pond-familiar-tank"
      stem "pond-tank-plant"
      clear "pond-open-part-of-tank"
      movement-record "asha-one-minute-record"
      interval-record "asha-five-check-record")

(assert (= pond-home.id (aled.one "home")))
(assert (= pond.id (spoon.one "used-with")))
(assert (= "fish" (get pond.fields "species")))
(assert (in aled.id (orla.targets "neighbor")))
(assert (= 5 (get beads.fields "count")))
(assert (= (village.initial-placement mat.id) #(pond-home.id "floor")))
(assert (not (mat.allowed? "shift" aled.id)))
(assert (in basin.id (dock.targets "joins")))
(for [[thing owner home slot] [[orla-pencil orla finn-home "desk"] [bottle orla finn-home "shelf"]
                               [notebook orla finn-home "desk"] [beads asha finn-home "hook"]
                               [satchel asha finn-home "hook"] [cloth asha finn-home "hook"]
                               [pencil asha finn-home "desk"] [spoon aled pond-home "shelf"]]]
  (assert (= owner.id (thing.one "owner")))
  (assert (= (village.initial-placement thing.id) #(home.id slot)))
  (assert (thing.allowed? "shift" owner.id)))

(defn count-answer [world]
  (cond
    (in "finish-crossings" world.story)
      "Asha and Orla separately counted four complete crossings from the plant to the open glass during one minute."
    (in "finish-checks" world.story)
      "They made five checks one minute apart. Pond was visible in three of those checks."
    True "Asha and Orla are deciding what one mark will mean."))

(setv CountByTank
  (connected-story
    "The Count by the Tank" finn-home.id
    "You are Asha Finn. You saw Pond swim across the glass last time you were at number 27. Orla said she saw the fish twice, but when you ask what she counted, she says she only looked up twice. You want to come back with two records somebody can read without asking where you were looking."
    "Agree on what to count. Make two records at the tank quietly enough for Pond to carry on as usual."
    {"finish-crossings" #("four-crossings-in-one-minute" "Orla turns her notebook only after you've written your number. Both pages say four, and both say what went across.")
     "finish-checks" #("seen-at-three-checks" "You run your finger along the spaces between the marks. Orla can tell where you looked and saw only the plant.")}
    #((Beat "chose-counting-tools" "pack-the-count" satchel.id
         "You put your pencil in the front of your satchel and your five tally beads in the big pocket. You take the cloth bag for Orla's bottle so it can stay away from the paper. “I can move a bead without telling you what I just saw,” you say."
         "Asha packed her own pencil, tally beads and bags so the two records can be made independently."
         :reveal #(#(satchel.id "pack") #(cloth.id "pack") #(pencil.id "pack") #(beads.id "pack"))
         :pattern "pack the counting things with ?thing")
      (Beat "got-orlas-copy" "check-independent-notes" orla.id
         "Orla takes her notebook and pencil off the desk and gives you her closed water bottle for the cloth bag. “We can turn our papers over after writing,” she says. “Ask Aled when he last fed Pond, so we know whether that happened just before we start.”"
         "Orla brought a separate notebook and pencil. Her bottle is in Asha's cloth bag."
         :after #("chose-counting-tools")
         :reveal #(#(notebook.id orla.id) #(orla-pencil.id orla.id) #(bottle.id cloth.id) #(orla.id basin.id))
         :pattern "ask ?thing how to keep your own record")
      (Beat "checked-feed-time" "ask-fish-routine" aled.id
         "At 27 Basin Edge, Aled wipes his shoes on the mat and goes in to feed Pond with its own food spoon. He returns the spoon to the shelf, then points out the side seat by the window. “You can see without standing over the tank. Give the fish time to finish eating before you start.”"
         "Aled fed Pond as usual and put away its spoon. The two observers can sit quietly outside the mat."
         :after #("got-orlas-copy") :reveal #(#(pond.id clear) #(spoon.id pond-home.id))
         :pattern "ask ?thing where to watch quietly")
      (Beat "agreed-on-marks" "pick-count-marks" orla.id
         "Orla waits where the window reflection is out of the way. She draws an example line. “If we watch the whole minute, make a mark only when Pond goes all the way from the plant to the bare glass. If we look once a minute, make one mark every time we look, even if there's no fish to see.” Aled offers to show when the time has passed from indoors."
         "They agreed that a continuous crossing count and spaced looks need different marks."
         :after #("checked-feed-time") :pattern "agree on what one mark means with ?thing")

      (Beat "started-short-count" "choose-a-minute" orla.id
         "You agree to watch for one minute without turning away. Aled holds up a hand at the window when it begins. You move the first bead when Pond comes all the way past the plant to the bare glass. When the fish turns halfway back, you leave the next bead where it is. Orla makes her own marks below the sill."
         "The short count covers complete crossings only, with Orla and Asha counting separately."
         :after #("agreed-on-marks") :group "count-method" :carry #(beads.id)
         :reveal #(#(pond.id clear)) :pattern "start the continuous count with ?thing")
      (Beat "finish-crossings" "read-short-count" lookout
         "After the fourth crossing, Aled shows that the minute is up. You write FOUR, PLANT TO GLASS on your slip and show it to Orla. Her four pencil strokes agree. Pond has turned back into the plant by the time you close the satchel. Both records say you counted trips, even if the same fish made them."
         "Both records counted four complete crossings in the same minute. Asha kept her slip in her satchel."
         :after #("started-short-count") :carry #(pencil.id)
         :reveal #(#(movement-record satchel.id) #(pond.id stem))
         :pattern "compare the crossing count at ?thing")

      (Beat "started-spaced-count" "choose-five-looks" orla.id
         "You choose five looks, one minute apart. At the first look you can see Pond near the bare glass. At the next two, all you can see is the plant. You move a bead at each look and pencil the marks separately. Orla writes her own three answers in the notebook without turning it toward you."
         "Asha recorded three checks with the beads. Pond was visible in the first and out of sight in the next two."
         :after #("agreed-on-marks") :group "count-method" :carry #(beads.id pencil.id)
         :reveal #(#(pond.id stem) #(interval-record "pack"))
         :pattern "start the spaced looks with ?thing")
      (Beat "finish-checks" "read-spaced-count" seat
         "At the fourth and fifth looks, the fish is where you can see it. You leave the two missed looks in the row and show Orla. Her page has the same pattern. You label each position with a time and tuck your own slip into her notebook. The other two marks still say you looked."
         "Both separate records found the fish visible at three of five checks. Orla kept the slips together."
         :after #("started-spaced-count") :carry #(interval-record)
         :reveal #(#(pond.id clear) #(interval-record notebook.id) #(beads.id seat))
         :pattern "compare the five timed looks at ?thing"))
    :rooms [finn-home.id dock.id basin.id pond-home.id]
    :cast {orla.id finn-home.id aled.id basin.id}
    :props {orla-pencil.id None bottle.id None notebook.id None beads.id None satchel.id None cloth.id None pencil.id None
            pond.id tank spoon.id None mat.id None lookout basin.id seat basin.id tank pond-home.id
            stem tank clear tank movement-record None interval-record None}
    :local {lookout (Entity "feature" "the quiet side window" #("window") "A place to watch Pond without approaching the tank.")
            seat (Entity "feature" "the seat beside the window" #("seat") "Off the approach to the mat.")
            tank (Entity "feature" "Pond's tank" #("tank") "Pond lives and eats here.")
            stem (Entity "feature" "the tank plant" #("plant") "A place where Pond can swim out of view.")
            clear (Entity "feature" "the open glass" #("open glass") "The clear part opposite the plant.")
            movement-record (Entity "item" "the crossing slip" #("crossing slip") "Four whole trips in one minute, from the plant to the bare glass.")
            interval-record (Entity "item" "the timed looks slip" #("looks slip") "Five checks. Visible at the first, fourth and fifth.")}
    :aliases {orla.id #("orla") aled.id #("aled")}
    :fixtures [orla-pencil.id bottle.id notebook.id beads.id satchel.id cloth.id pencil.id spoon.id mat.id]
    :closed [pond-home.id]
    :open-holders {satchel.id "in" cloth.id "in" notebook.id "in" tank "in" seat "on"}
    :answers {"what did you count by the tank" count-answer
              "where is the crossing slip" (fn [world] (at-item world movement-record))
              "where is the timed looks slip" (fn [world] (at-item world interval-record))
              "where are the tally beads" (fn [world] (at-item world beads.id True))
              "where is pond" (fn [world]
                (cond
                  (= (.get world.positions pond.id) clear) "Pond is visible at the open glass in its tank."
                  (= (.get world.positions pond.id) stem) "Pond is behind the tank plant."
                  True (at-item world pond.id)))
              "where is the food spoon" (fn [world] (at-item world spoon.id))}
    :village village))

(when (= __name__ "__main__")
  (run-story-check CountByTank
    {"finish-crossings" [["What did you count by the tank?" "four complete crossings"]
                         ["Where is the crossing slip?" "in Asha's satchel"]
                         ["Where is the timed looks slip?" "haven't found"]
                         ["Where are the tally beads?" "You're carrying"]
                         ["Where is Pond?" "behind the tank plant"]
                         ["Where is the food spoon?" "at 27 Basin Edge"]]
     "finish-checks" [["What did you count by the tank?" "five checks one minute apart"]
                      ["Where is the crossing slip?" "haven't found"]
                      ["Where is the timed looks slip?" "in Orla's notebook"]
                      ["Where are the tally beads?" "on the seat beside the window"]
                      ["Where is Pond?" "visible at the open glass"]
                      ["Where is the food spoon?" "at 27 Basin Edge"]]}))
