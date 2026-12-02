"The Bench by the Window. Tim finds a quiet way to teach a pottery lesson."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [at-item connected-story])
(import storylisps.village.checks.replay [run-story-check])

(setv village (Village)
      period "spring-afternoon"
      beads (village.fact "tim-dean-tally-beads")
      bag (village.fact "tim-dean-cloth-bag")
      hat (village.fact "tim-dean-rain-hat")
      bottle (village.fact "tim-dean-water-bottle")
      bird (village.fact "dovecote-seed")
      cup (village.fact "dovecote-seed-seed-cup")
      mat (village.fact "dovecote-29-dove-street-doormat")
      sponge (village.fact "tari-okoro-rim-sponge")
      satchel (village.fact "tari-okoro-satchel")
      pencil (village.fact "tari-okoro-pencil")
      tim (village.one beads.id "owner")
      tari (village.one sponge.id "owner")
      origin (village.one tim.id "home")
      home (village.one tari.id "home")
      arch (village.one origin.id "street")
      street (village.one home.id "street")
      bead-count (get beads.fields "count")
      perch "seed-window-perch"
      feeding "seed-feeding-mat"
      hook "tari-front-hook"
      shelf "tari-pottery-shelf"
      drawing-desk "tari-drawing-desk"
      bench "dove-street-window-bench"
      stand "stone-arch-drawing-stand"
      sample "pottery-practice-ring"
      sketch "pottery-rim-sketch")

(assert (= (bird.one "owner") (cup.one "owner") tari.id))
(assert (= (bird.one "home") home.id))
(assert (= (get bird.fields "species") "canary"))
(assert (= (cup.one "used-with") bird.id))
(assert (= (get tari.fields "role") "potter"))
(assert (in street.id (arch.targets "joins")))
(for [[item owner building slot use] [[beads tim origin "hook" "count"] [bag tim origin "hook" "shop"]
                                     [hat tim origin "hook" "wear"] [bottle tim origin "shelf" "drink"]
                                     [cup tari home "feeding-mat" "feed"] [mat home home "floor" "wipe"]
                                     [sponge tari home "hook" "wipe"] [satchel tari home "hook" "carry"]
                                     [pencil tari home "desk" "write"]]]
  (assert (= (item.one "owner") owner.id))
  (assert (= (village.initial-placement item.id) #(building.id slot)))
  (assert (= (get item.fields "use") use)))

(defn lesson-answer [world]
  (cond
    (= (.get world.positions sample) (.get world.positions sketch) bench)
      "Tari has left the real practice ring on the covered bench by her window. Start at the rough half."
    (and (= (.get world.positions sketch) stand) (= (.get world.positions sample) shelf))
      "Tim has put the pencil guide across at Stone Arch. Tari has the real practice ring on her shelf."
    True "Tim and Tari are still deciding how to share the lesson."))

(defn seed-answer [world]
  (if (and (= (.get world.positions bird.id) perch)
           (= (.get world.positions cup.id) feeding)
           (= (.get world.positions mat.id) home.id))
    "Seed is on its window perch. Its cup is on the feeding mat, and the doorway mat is clear."
    "Something has changed around Seed's corner."))

(defn beads-answer [world]
  (if (in "try-the-quiet-count" world.story)
    f"{bead-count}. You slid them all across without knocking the ring down."
    "You haven't made the quiet count yet."))

(setv BenchByTheWindow
  (connected-story
    "The Bench by the Window" origin.id
    "You're Tim Dean. At the kiln last week Tari showed you what a wet sponge does to a clay edge. You went to try it and rounded off the very bit you were meant to leave square. Today she's made a practice ring with a good half and a rough half. You promised to help her put it out where the other children can see what you missed."
    "Help Tari share the pottery lesson without turning Seed's window into a gathering place."
    {"leave-the-ring" #("a-lesson-you-can-feel" "Next time you pass, a child traces the rough half and then the smooth half. She does it twice. Across the glass, Seed goes on preening.")
     "leave-the-sketch" #("a-lesson-across-the-road" "A child copies the two arrows onto a scrap. You add a second pair, farther apart, for fingers bigger than yours. Nobody has had to knock at Tari's door.")}
    #((Beat "pack-the-visit" "pack-for-tari" bag.id
        (+ "You pull on your " (hat.attribute "hue" period) " rain hat and tuck your water bottle into the cloth bag. "
           "Before you go, you pocket the tally beads. Last time, you lost count with clay on both hands.")
        "Tim fetched his hat, bag, bottle, and beads before walking to Dove Street."
        :reveal #(#(hat.id "pack") #(bag.id "pack") #(bottle.id bag.id) #(beads.id "pack"))
        :pattern "pack ?thing for dove street")
      (Beat "ask-about-the-bench" "ask-where-to-work" tari.id
        (+ "You wipe your soles on the " (mat.attribute "base" period) " mat. Tari is tipping seed from the cup into the canary's dish. "
           "Seed hops sideways on the perch. Tari puts the cup back on its feeding mat. “They were knocking on the glass yesterday,” she says. "
           "“If the ring goes out there, I'd like it to be something you can learn without my opening the door.”")
        "Tari fed Seed, kept the cup in its own place, and asked Tim for a self-guided lesson."
        :after #("pack-the-visit") :carry #(hat.id bag.id)
        :pattern "ask ?thing where to put the lesson")
      (Beat "try-the-quiet-count" "count-quiet-breaths" beads.id
        (+ "You drink, return the bottle to your bag, and balance the fired ring on a folded cloth. At each slow breath you slide one bead across. "
           "After " (str bead-count) " breaths, the ring is still there. Seed rustles its feathers and goes back to preening. "
           "“That's about how long it took me to find where the two edges meet,” you tell Tari.")
        "Tim tried a quiet turn with all his tally beads and kept the bottle clear of the pottery."
        :after #("ask-about-the-bench") :carry #(beads.id bag.id) :reveal #(#(sample drawing-desk))
        :pattern "count quiet breaths with ?thing")
      (Beat "make-a-pencil-guide" "ask-for-a-sketch" tari.id
        "Tari takes her rim sponge off its hook. On a wet piece of clay she wipes the edge in one long stroke. You feel the two sides of the fired ring again to see where she stopped. With her pencil she draws the ring and puts an arrow at each place for a thumb. “If they can't come one at a time, the picture could go somewhere else,” she says."
        "Tari demonstrated with her sponge, returned it to the hook, and drew a separate guide."
        :after #("try-the-quiet-count") :reveal #(#(sponge.id hook) #(sketch drawing-desk))
        :pattern "ask ?thing to draw the two edges")
      (Beat "prepare-the-ring" "choose-the-real-ring" tari.id
        "“I'll show the first one how to go round with a single finger,” you say. Tari slips the dry ring and the pencil guide into her satchel so nothing has to clink on the way out. She puts on the strap. “Put the arrows where they can read them without getting up to the window.”"
        "Tari agreed to take the fired ring and its guide to her own outdoor bench."
        :after #("make-a-pencil-guide") :group "where-to-share"
        :reveal #(#(sample satchel.id) #(sketch satchel.id) #(satchel.id tari.id) #(tari.id street.id))
        :pattern "ask ?thing to bring the ring to the bench")
      (Beat "leave-the-ring" "leave-ring-on-bench" bench
        "Tari takes the ring out of her satchel. You wedge the folded cloth beneath it and put the guide on the end where people approach. There is space for one hand on either side of the ring, and nobody needs to stand on the door mat to read it."
        "The guide and real ring are on the covered bench away from the doorstep."
        :after #("prepare-the-ring") :reveal #(#(sample bench) #(sketch bench))
        :pattern "set out the practice ring on ?thing")
      (Beat "prepare-the-sketch" "choose-the-drawing" tari.id
        "“If the picture goes across to the arch, you won't get a crowd here,” you say. Tari slides the ring back on the pottery shelf. You fold the drawing once, around the pencil arrows, and slip it inside your cloth bag where the rain can't get at it."
        "Tim chose a drawing for Stone Arch and Tari kept the real practice ring indoors."
        :after #("make-a-pencil-guide") :carry #(bag.id) :group "where-to-share"
        :reveal #(#(sample shelf) #(sketch bag.id))
        :pattern "ask ?thing to send the drawing to stone arch")
      (Beat "leave-the-sketch" "pin-up-the-drawing" stand
        "You take the guide out of your bag and clip it under the little board's ledge. Viewed together, the two arrows look like a pair of hands. You write a line underneath with the board's stub of chalk. Try it on your own cup."
        "Tim put the pencil guide up at Stone Arch, away from Seed's window."
        :after #("prepare-the-sketch") :carry #(bag.id) :reveal #(#(sketch stand))
        :pattern "clip the pencil guide to ?thing"))
    :rooms [origin.id arch.id street.id home.id]
    :cast {tari.id home.id bird.id perch}
    :props {beads.id None bag.id None hat.id None bottle.id None cup.id feeding mat.id None
            sponge.id hook satchel.id hook pencil.id drawing-desk perch home.id feeding home.id
            hook home.id shelf home.id drawing-desk home.id bench street.id stand arch.id
            sample shelf sketch None}
    :local {perch (Entity "feature" "the window perch" #("perch") "Seed can hop from one end to the other.")
            feeding (Entity "feature" "the feeding mat" #() "The seed cup has its place beside the packet.")
            hook (Entity "feature" "the potter's hook" #("hook") "Tari hangs the sponge up to dry here.")
            shelf (Entity "feature" "the pottery shelf" #("shelf") "The fired practice ring fits among the sample pieces.")
            drawing-desk (Entity "feature" "the drawing desk" #("desk") "A sheet of paper and a pencil have been laid out.")
            bench (Entity "feature" "the covered bench" #("bench") "The left end faces the path, away from the doorstep.")
            stand (Entity "feature" "the little drawing board" #("board") "Its ledge keeps the rain off a small sheet.")
            sample (Entity "item" "the practice ring" #("ring") "One edge is smooth and one still catches a thumbnail.")
            sketch (Entity "item" "the pencil guide" #("guide") "Two arrows show where to run a thumb.")}
    :open-holders {perch "on" feeding "on" hook "on" shelf "on" drawing-desk "on"
                   bench "on" stand "on" bag.id "in" satchel.id "in"}
    :fixtures [beads.id bag.id hat.id bottle.id mat.id cup.id sponge.id satchel.id pencil.id sample sketch]
    :details {home.id "The step at 29 Dove Street leads straight into a little front room. The perch sits behind the window."
              street.id "The bench by Tari's window is set back from the front step."
              arch.id "At the turn, a little board makes a handy place for a sheet of paper."}
    :answers {"where can children try the lesson" lesson-answer
              "is seed's corner clear" seed-answer
              "how many beads did you count" beads-answer
              "where is the rim sponge" (fn [world] (at-item world sponge.id))
              "where is my water bottle" (fn [world] (at-item world bottle.id))}
    :village village))

(when (= __name__ "__main__")
  (run-story-check BenchByTheWindow
    {"leave-the-ring" [["Where can children try the lesson?" "the covered bench"]
                       ["Is Seed's corner clear?" "Its cup is on the feeding mat"]
                       ["How many beads did you count?" f"{bead-count}."]
                       ["Where is the rim sponge?" "on the potter's hook"]]
     "leave-the-sketch" [["Where can children try the lesson?" "the pencil guide across at Stone Arch"]
                         ["Is Seed's corner clear?" "the doorway mat is clear"]
                         ["How many beads did you count?" f"{bead-count}."]
                         ["Where is my water bottle?" "in Tim's cloth bag"]]}))
