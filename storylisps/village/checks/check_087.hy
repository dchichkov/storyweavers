"The Seam Over the Hill, a first visit to Gorsewell to try two uses for a cloth strip."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [at-item connected-story])
(import storylisps.village.checks.replay [run-story-check])

(setv village (Village)
      joan (village.fact "joan-fox")
      home (village.one joan.id "home")
      cress (village.one home.id "street")
      brae (village.fact "school-brae")
      hill (village.fact "bracken-hill")
      gorse (village.fact "gorse-way")
      well (village.fact "well-steps")
      haw (village.fact "haw-lane")
      white (village.fact "whitepath")
      gorse-home (village.fact "gorsewell-21-gorse-way")
      lou (village.fact "lou-hart")
      needles (village.fact "joan-fox-needle-case")
      tin (village.fact "joan-fox-pocket-tin")
      gloves (village.fact "joan-fox-gloves")
      pencil (village.fact "joan-fox-pencil")
      strip "joan-half-sewn-strip"
      bucket "lou-cleaning-pail"
      bag "lou-cleaning-bag"
      brush "lou-cleaning-brush"
      well-mark "well-steps-gate"
      haw-mark "haw-lane-end"
      white-mark "whitepath-verge"
      step "gorse-front-step")

(assert (= gorse-home.id (lou.one "home")))
(assert (= gorse.id (gorse-home.one "street")))
(assert (= "cleaner" (get lou.fields "role")))
(assert (!= hill.district gorse.district))
(for [[road next-road] [[cress brae] [brae hill] [hill gorse] [gorse well] [well haw] [haw white] [white gorse]]]
  (assert (in next-road.id (road.targets "joins"))))
(for [[thing slot] [[needles "shelf"] [tin "shelf"] [gloves "hook"] [pencil "desk"]]]
  (assert (= joan.id (thing.one "owner")))
  (assert (= (village.initial-placement thing.id) #(home.id slot)))
  (assert (thing.allowed? "shift" joan.id)))

(defn seam-answer [world]
  (cond
    (= (.get world.positions strip) bucket)
      "The strip is a padded grip on Lou's pail. Lou tested the weight without the wire on their palm."
    (= (.get world.positions strip) bag)
      "The strip is a brush pocket on Lou's bag. The pail still has its ordinary handle."
    True "The strip is still open at one edge."))

(setv SeamOverHill
  (connected-story
    "The Seam Over the Hill" home.id
    "You are Joan Fox at 31 Cress Lane. You have a strip of strong cloth left from an old curtain. Lou Hart, who cleans several houses on the other side of Bracken Hill, said their pail handle leaves a line across their palm. You have sewn one edge of the strip so it won't fray. You want to see what Lou carries before you join the second edge."
    "Walk across to Gorsewell and try the strip on Lou's round. Finish the seam where it will help most."
    {"finish-grip" #("a-padded-pail-handle" "Lou carries the pail to the gate and back, slow enough to count steps. They open their hand to show where the wire used to press.")
     "finish-pocket" #("a-pocket-for-the-brush" "Lou puts the brush away without even looking down. It lands in its pocket with the same quick sound as a pencil going back into a case.")}
    #((Beat "made-one-edge" "prepare-seam" needles.id
         "You open the wooden needle case, thread one needle, and turn the cloth along its first edge. You put the needle back into the case and drop two safety pins into the pocket tin for trying the fit. The pencil shows you where that fold ended yesterday. You pull your gloves on to see if you can feel the seam through them."
         "Joan finished the first edge and packed her case, tin, pencil and gloves for the fitting."
         :reveal #(#(needles.id "pack") #(tin.id "pack") #(gloves.id "pack") #(pencil.id "pack") #(strip "pack"))
         :pattern "prepare a seam with ?thing")
      (Beat "asked-lou" "show-seam" lou.id
         "At 21 Gorse Way, Lou comes out with the work things they use together. The pail has a bare wire handle and the bag has an empty side. “One cleaner I worked with kept her brush on the outside of her bag, where it wouldn't get lint in the clean cloths. She made the pocket from the hem of an apron.” They put a finger under your turned edge. “This could do that, too.”"
         "Lou showed Joan the pail, work bag and brush, and explained the old apron pocket."
         :after #("made-one-edge") :carry #(strip)
         :reveal #(#(bucket lou.id) #(bag lou.id) #(brush bag) #(lou.id well.id))
         :pattern "show the half sewn strip to ?thing")
      (Beat "tried-handle" "test-weight" well-mark
         "On the straight path at Well Steps, Lou folds the cloth over the wire and lifts the pail. Their hand sits on the thick edge instead of the wire. You mark the width of the grip with your pencil. The rest sticks out far enough to brush against the pail unless you trim it back."
         "Joan marked the width of a grip that would take the wire off Lou's palm."
         :after #("asked-lou") :carry #(strip pencil.id)
         :reveal #(#(lou.id haw.id))
         :pattern "test the weight by ?thing")
      (Beat "tried-brush" "test-pocket" haw-mark
         "At the end of Haw Lane, Lou sets the bag clear of the gritty verge and you try the second fold. Lou puts the brush in bristles first, then takes the handle out without opening the bag. The pocket needs the full strip and a deeper seam at the bottom. You mark the lower fold with the pencil while Lou keeps the pail off the cloth."
         "The full strip can hold Lou's brush outside the bag. The brush stays clear of the clean cloths inside."
         :after #("tried-handle") :carry #(strip pencil.id)
         :reveal #(#(lou.id white.id))
         :pattern "test the brush fold at ?thing")
      (Beat "picked-job" "compare-marks" white-mark
         "On the level bend of Whitepath, you hold the two pencil marks up for Lou. The short one makes a thick grip. The long one holds the entire brush with its handle showing. Lou tries the bag on one shoulder. “If the brush is there, I can put it away while my other hand's busy. If I've got a full pail I'll feel that wire at the bottom of the hill.” You open the tin to check you've brought both pins, then walk back toward their step."
         "Joan and Lou chose between relieving the pail grip and making the brush usable one-handed."
         :after #("tried-brush") :carry #(tin.id strip)
         :reveal #(#(lou.id gorse.id))
         :pattern "compare both folds at ?thing")
      (Beat "finish-grip" "sew-grip" step
         "Back at number 21, you take the pins and the needle out and fold the cloth to the short pencil mark. Lou keeps the pail still while you finish the seam around the handle. The dark stripe in the cloth sits under their palm now. You put the needle away. Lou has to lift the flap of the bag to put the brush back in with the cloths."
         "Lou's pail now has the padded handle. The brush still goes inside the old bag."
         :after #("picked-job") :group "seam-job" :carry #(strip needles.id tin.id)
         :reveal #(#(strip bucket) #(brush bag))
         :pattern "finish the padded grip at ?thing")
      (Beat "finish-pocket" "sew-pocket" step
         "Back at number 21, you fold the long edge to your second mark and stitch it to the side of the bag. Lou holds the brushed end up while you close the bottom seam. They slide the brush into the new pocket, handle up, then lift the pail with their other hand. You check the thread and put the needle back in its case."
         "The new outside pocket holds the brush. Lou can use it with one hand while carrying the pail."
         :after #("picked-job") :group "seam-job" :carry #(strip needles.id tin.id)
         :reveal #(#(strip bag) #(brush strip))
         :pattern "finish the brush pocket at ?thing"))
    :rooms [home.id cress.id brae.id hill.id gorse.id well.id haw.id white.id gorse-home.id]
    :cast {lou.id gorse.id}
    :props {needles.id None tin.id None gloves.id None pencil.id None strip None bucket None bag None brush None
            well-mark well.id haw-mark haw.id white-mark white.id step gorse.id}
    :local {strip (Entity "item" "the cloth strip" #("strip") "Strong curtain cloth with a double fold along one edge.")
            bucket (Entity "feature" "Lou's pail" #("pail") "The narrow wire handle has worn bare.")
            bag (Entity "feature" "Lou's work bag" #("bag") "Clean cloths go inside. The outside has a spare panel.")
            brush (Entity "item" "Lou's brush" #("brush") "A work brush with a plain wooden handle.")
            well-mark (Entity "feature" "the Well Steps gate" #("gate") "The path straightens here.")
            haw-mark (Entity "feature" "the Haw Lane end" #("end") "A bit of paved ground clear of the gravel verge.")
            white-mark (Entity "feature" "the level Whitepath verge" #("verge") "Light from the bend is even enough to see the pencil marks.")
            step (Entity "feature" "the step at 21 Gorse Way" #("step") "A patch out of the wind just in front of Lou's door.")}
    :aliases {lou.id #("lou")}
    :fixtures [needles.id tin.id gloves.id pencil.id brush]
    :closed [gorse-home.id]
    :open-holders {bucket "on" bag "on"}
    :answers {"what did joan make" seam-answer
              "where did you test the folds" (fn [world]
                (if (in "picked-job" world.story)
                  "We tried the pail grip at Well Steps and the brush pocket on Haw Lane, then compared the marks on Whitepath."
                  "We haven't finished comparing both folds."))
              "where is the cloth strip" (fn [world] (at-item world strip))
              "where is the brush" (fn [world]
                (cond
                  (= (.get world.positions brush) strip) "Lou's brush is in the new outside pocket."
                  (= (.get world.positions brush) bag) "Lou's brush is still inside the work bag."
                  True "Lou hasn't shown Joan the brush yet."))}
    :village village))

(when (= __name__ "__main__")
  (run-story-check SeamOverHill
    {"finish-grip" [["What did Joan make?" "padded grip on Lou's pail"]
                    ["Where did you test the folds?" "compared the marks on Whitepath"]
                    ["Where is the cloth strip?" "on Lou's pail"]
                    ["Where is the brush?" "still inside the work bag"]]
     "finish-pocket" [["What did Joan make?" "brush pocket on Lou's bag"]
                      ["Where did you test the folds?" "brush pocket on Haw Lane"]
                      ["Where is the cloth strip?" "on Lou's work bag"]
                      ["Where is the brush?" "in the new outside pocket"]]}))
