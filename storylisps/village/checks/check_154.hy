"The Two Brushes, a Mirror Turn story about recognizing an animal and its things."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [at-item connected-story])
(import storylisps.village.checks.replay [run-story-check])

(setv village (Village)
      bea (village.fact "bea-cruz")
      bottle (village.fact "bea-cruz-water-bottle")
      frost (village.fact "northmere-frost")
      frost-brush (village.fact "northmere-frost-brush")
      knot (village.fact "northmere-knot")
      knot-brush (village.fact "northmere-knot-brush")
      mat (village.fact "northmere-23-mirror-turn-doormat")
      ruler (village.fact "bryn-lake-pocket-ruler")
      gloves (village.fact "bryn-lake-gloves")
      notebook (village.fact "bryn-lake-notebook")
      tin (village.fact "bryn-lake-pocket-tin")
      bryn (village.one frost.id "owner")
      lake-home (village.one frost.id "home")
      bea-home (village.one bea.id "home")
      lane (village.one bea-home.id "street")
      mirror (village.one lake-home.id "street")
      frost-box "frost-quiet-box"
      knot-rug "knot-hall-rug"
      sill "lake-outside-work-sill"
      hooks "lake-brush-hook-row"
      high-ledge "lake-daylight-brush-ledge"
      frost-tab "frost-one-notch-tab"
      knot-tab "knot-two-notch-tab"
      outlines "lake-measured-brush-outlines")

(assert (= bryn.id (knot.one "owner")))
(assert (= lake-home.id (bryn.one "home") (knot.one "home")))
(assert (= "shy" (frost.attribute "mood" "baseline")))
(assert (= "alert" (knot.attribute "mood" "baseline")))
(assert (= frost.id (frost-brush.one "used-with")))
(assert (= knot.id (knot-brush.one "used-with")))
(assert (= (village.initial-placement mat.id) #(lake-home.id "floor")))
(assert (not (mat.allowed? "shift" bryn.id)))
(assert (in mirror.id (lane.targets "joins")))
(for [[thing owner home slot] [[bottle bea bea-home "shelf"] [frost-brush bryn lake-home "hook"]
                               [knot-brush bryn lake-home "hook"] [ruler bryn lake-home "hook"]
                               [gloves bryn lake-home "hook"] [notebook bryn lake-home "desk"] [tin bryn lake-home "shelf"]]]
  (assert (= owner.id (thing.one "owner")))
  (assert (= (village.initial-placement thing.id) #(home.id slot)))
  (assert (thing.allowed? "shift" owner.id)))

(defn brush-answer [world]
  (cond
    (and (= (.get world.positions frost-tab) frost-brush.id)
         (= (.get world.positions knot-tab) knot-brush.id))
      "Bryn can feel one notch for Frost and two for Knot on the handles. Both brushes hang by the door."
    (= (.get world.positions outlines) high-ledge)
      "Bryn can match each brush to its measured outline at the high ledge in daylight."
    True "Bea and Bryn are still comparing the two brushes."))

(setv TwoBrushes
  (connected-story
    "The Two Brushes" bea-home.id
    "You are Bea Cruz. You know Frost is gray and Knot is black when they're standing in daylight. At Bryn's door earlier, you watched one little shape pass the other and got them both mixed up. Bryn says even the two brushes feel much alike when you reach for them in the dim hall."
    "Watch what Bryn does for each cat. Make a way to check which brush is which."
    {"test-by-touch" #("a-notch-for-each-brush" "Bryn finds two ridges with the pad of a gloved thumb and lifts the brush for Knot. Frost hasn't had to get out of the box once more.")
     "test-by-outline" #("both-outlines-in-the-light" "Bryn sets each handle down in its own outline. You see the small white gap by the short one as soon as the two are side by side.")}
    #((Beat "got-bottle" "prepare-visit" bottle.id
         "You pick up your water bottle and take a drink before you leave. You close it tightly. Bryn asked you to wait off the mat at 23 Mirror Turn because Knot watches what hands are doing around the door."
         "Bea brought her bottle across from Northmere Lane and knew to leave the mat free."
         :reveal #(#(bottle.id "pack")) :pattern "get ready for the visit with ?thing")
      (Beat "watched-knot-and-frost" "ask-how-to-watch" bryn.id
         "Bryn wipes their boots at the mat and goes inside. They settle Frost by the box with its own brush, then use the other brush on Knot when it comes up to the hall rug. You watch through the glass. Frost keeps close to the box edge. Knot stands up before Bryn has even put the brush down."
         "Bryn handled both brushes and both cats. Frost stayed at the box and Knot came to the rug."
         :after #("got-bottle") :carry #(bottle.id)
         :reveal #(#(frost.id frost-box) #(knot.id knot-rug) #(frost-brush.id bryn.id) #(knot-brush.id bryn.id))
         :pattern "ask ?thing what the cats do when they are ready")
      (Beat "measured-brushes" "compare-handles" bryn.id
         "Bryn brings the brushes to the outside sill and puts both handles against the end of their pocket ruler. Frost's is a little shorter. The difference is plain when you line them up. Bryn writes which is which in their notebook. They take two stiff tabs from their pocket tin and ask you to weigh the notebook with your closed bottle."
         "Bryn measured the handles and recorded the difference. Bea held the page flat with her bottle."
         :after #("watched-knot-and-frost") :carry #(bottle.id)
         :reveal #(#(frost-brush.id sill) #(knot-brush.id sill) #(ruler.id sill) #(notebook.id sill)
                   #(tin.id sill) #(bottle.id sill))
         :pattern "ask ?thing to measure the two brushes")
      (Beat "found-two-checks" "check-by-glove" sill
         "Bryn pulls on one glove and runs a thumb along your first paper notch. “I can feel that. Two cut edges would be different enough.” They turn the notebook to catch the light. “Or we trace each brush where the ledge gets the daylight. I can see the two outlines there before I lift either.”"
         "Bryn tested one notch through a glove and found a lit place to compare the two outlines."
         :after #("measured-brushes") :reveal #(#(gloves.id bryn.id))
         :pattern "try both ways to tell at ?thing")

      (Beat "attached-tabs" "make-notch-tabs" bryn.id
         "You cut one notch in Frost's tab and two in Knot's. Bryn fits them snugly at the handle ends and returns both brushes to their high hooks. They check the labels sit above the cats' reach. You keep your bottle off the notebook while Bryn writes down what the two tabs mean."
         "The two brush handles now have distinct touch tabs. Bryn hung them out of reach."
         :after #("found-two-checks") :group "brush-check"
         :reveal #(#(frost-tab frost-brush.id) #(knot-tab knot-brush.id) #(frost-brush.id hooks)
                   #(knot-brush.id hooks) #(bottle.id "pack") #(notebook.id lake-home.id) #(tin.id lake-home.id))
         :pattern "ask ?thing to use the notched tabs")
      (Beat "test-by-touch" "try-tab-test" sill
         "Bryn stands at the doorway and keeps their eyes on the cats while they reach up. One notch. They tell you that's Frost's and hold it out where you can see the short handle. Then they feel the two notches before putting Knot's brush back beside it."
         "Bryn identified both brushes by touch and checked the short handle before rehanging them."
         :after #("attached-tabs") :pattern "check both notches from ?thing")
      (Beat "drew-outline-card" "make-outlines" bryn.id
         "You ask Bryn to trace both handles onto one long card. They use the ruler to draw a common starting line. You put Frost's name under the shorter shape and Knot's under the other. Bryn lays the card on the high ledge where both handles will be visible in the daylight."
         "One outline card gives both brushes the same starting line. Bryn moved the brushes to the ledge."
         :after #("found-two-checks") :group "brush-check"
         :reveal #(#(outlines high-ledge) #(frost-brush.id high-ledge) #(knot-brush.id high-ledge)
                   #(notebook.id high-ledge) #(ruler.id high-ledge) #(tin.id lake-home.id))
         :pattern "ask ?thing to use the measured outlines")
      (Beat "test-by-outline" "try-outline-test" sill
         "You look in from the side of the mat. Bryn puts the shorter handle on the longer outline first. You can see the gap from outside and show it to them through the glass. Bryn switches it to the right length, checks the other end, and hands back your bottle."
         "Bea and Bryn matched both brushes to their outlines and used the visible length gap to correct one switch."
         :after #("drew-outline-card") :reveal #(#(bottle.id "pack"))
         :pattern "check both outlines from ?thing"))
    :rooms [bea-home.id lane.id mirror.id lake-home.id]
    :cast {bryn.id mirror.id}
    :props {bottle.id None frost.id lake-home.id knot.id lake-home.id frost-brush.id None knot-brush.id None mat.id None
            ruler.id None gloves.id None notebook.id None tin.id None frost-box lake-home.id knot-rug lake-home.id
            sill mirror.id hooks lake-home.id high-ledge lake-home.id frost-tab None knot-tab None outlines None}
    :local {frost-box (Entity "feature" "Frost's box" #("box") "Frost can stay here when the hallway is busy.")
            knot-rug (Entity "feature" "the hall rug" #("rug") "Knot can sit here away from the entrance.")
            sill (Entity "feature" "the outside work sill" #("sill") "A dry work surface just off the path.")
            hooks (Entity "feature" "the brush hooks" #("hooks") "High hooks where Bryn can hang both brushes.")
            high-ledge (Entity "feature" "the high daylight ledge" #("ledge") "Both brushes are visible here in the window light.")
            frost-tab (Entity "item" "the single-notch tab" #("one notch") "One notch that Bryn can feel through a glove.")
            knot-tab (Entity "item" "the double-notch tab" #("two notches") "Two notches along its edge.")
            outlines (Entity "item" "the brush outline card" #("outlines") "Two handle shapes with a shared starting line.")}
    :aliases {bryn.id #("bryn")}
    :fixtures [bottle.id frost-brush.id knot-brush.id mat.id ruler.id gloves.id notebook.id tin.id frost-tab knot-tab outlines]
    :closed [lake-home.id]
    :open-holders {frost-box "in" knot-rug "on" sill "on" hooks "on" high-ledge "on" frost-brush.id "on" knot-brush.id "on"}
    :answers {"how can bryn tell the brushes apart" brush-answer
              "where is frost's brush" (fn [world] (at-item world frost-brush.id))
              "where is frost" (fn [world] (at-item world frost.id))
              "where is knot" (fn [world] (at-item world knot.id))
              "where is the notebook" (fn [world] (at-item world notebook.id))
              "where is the double notch" (fn [world] (at-item world knot-tab))}
    :village village))

(when (= __name__ "__main__")
  (run-story-check TwoBrushes
    {"test-by-touch" [["How can Bryn tell the brushes apart?" "one notch for Frost and two for Knot"]
                      ["Where is Frost's brush?" "on the brush hooks"]
                      ["Where is Frost?" "in Frost's box"]
                      ["Where is Knot?" "on the hall rug"]
                      ["Where is the notebook?" "at 23 Mirror Turn"]
                      ["Where is the double notch?" "on Knot's brush"]]
     "test-by-outline" [["How can Bryn tell the brushes apart?" "match each brush to its measured outline"]
                        ["Where is Frost's brush?" "on the high daylight ledge"]
                        ["Where is Frost?" "in Frost's box"]
                        ["Where is Knot?" "on the hall rug"]
                        ["Where is the notebook?" "on the high daylight ledge"]
                        ["Where is the double notch?" "haven't found"]]}))
