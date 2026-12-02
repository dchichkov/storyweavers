"The First Look at Northmere, a crossing from Maplefold and a loop read by foot or by touch."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [at-item connected-story])
(import storylisps.village.checks.replay [run-story-check])

(setv village (Village)
      elm (village.fact "elm-turn")
      lane (village.fact "northmere-lane")
      mirror (village.fact "mirror-turn")
      dock (village.fact "dock-leaf")
      basin (village.fact "basin-edge")
      cruz-home (village.fact "northmere-21-northmere-lane")
      pavel (village.fact "pavel-cruz")
      celia (village.fact "celia-cruz")
      bea (village.fact "bea-cruz")
      lake-home (village.fact "northmere-23-mirror-turn")
      bryn (village.fact "bryn-lake")
      crossing "northmere-boundary-stone"
      doorstep "cruz-guide-step"
      bend "mirror-gravel-bend"
      verge "dock-leaf-grass-edge"
      rise "basin-edge-black-rise"
      marks "northmere-wooden-marker-set"
      rail "cruz-three-slats"
      first "cruz-first-slot"
      second "cruz-second-slot"
      last-slot "cruz-last-slot"
      gravel-block "marker-gravel"
      grass-block "marker-grass"
      rise-block "marker-rise")

(assert (= #{pavel.id celia.id} (set (bea.targets "parent"))))
(assert (= 11 (get bea.fields "age")))
(assert (= cruz-home.id (pavel.one "home") (celia.one "home") (bea.one "home")))
(assert (= lake-home.id (bryn.one "home")))
(assert (= lane.id (cruz-home.one "street")))
(assert (= mirror.id (lake-home.one "street")))
(assert (and (in pavel.id (bryn.targets "neighbor")) (= "host" (get bryn.fields "role"))))
(assert (!= elm.district lane.district))
(for [[street next-street] [[elm lane] [lane mirror] [mirror dock] [dock basin] [basin lane]]]
  (assert (in next-street.id (street.targets "joins"))))
(assert (= "gravel" (mirror.attribute "verge" "baseline")))
(assert (= "grass" (dock.attribute "verge" "baseline")))
(assert (= "rise" (basin.attribute "slope" "baseline")))

(defn route-answer [world]
  (cond
    (= (.get world.positions gravel-block) first)
      "The guide starts with Mirror Turn's gravel bend, then the Dock Leaf grass edge, then the rise on Basin Edge."
    (= (.get world.positions marks) bryn.id)
      "Bryn kept the three pieces after Bea walked the first leg with them. They chose to point out the gravel bend in person."
    True "Bea is still choosing between a guide and a walk together."))

(setv FirstLookNorthmere
  (connected-story
    "The First Look at Northmere" elm.id
    "You are Bea Cruz. Celia has just come back from Elm Turn. She says Bryn is expecting somebody who has never walked into Northmere before. The visitor remembers a black strip at the first turn. You remember gravel. You want to find out whether one of you has been looking in the wrong place."
    "Cross into Northmere and check the whole loop. Decide whether to teach the first leg aloud or set the clues in order at your gate."
    {"guide-the-first-leg" #("look-back-at-the-bend" "Bryn turns back while the pale bend is still in sight. “Now I can show somebody where it starts,” they say.")
     "set-the-wood-guide" #("three-marks-from-elm-turn" "The visitor touches gravel, grass, then the little slant. Before moving, they look from the first mark to the pale bend.")}
    #((Beat "heard-celia" "look-from-elm" celia.id
         "Celia points along Elm Turn toward the change in street name. “From the driver's seat I notice the dark road up by Basin Edge. Walking in the other way, you might see the light bend first. Start where your visitor starts and see which bit comes into sight.”"
         "Celia distinguished what she sees from the road from what someone sees walking in from Elm Turn."
         :reveal #(#(celia.id lane.id)) :pattern "ask ?thing what a visitor sees first")
      (Beat "crossed-the-line" "check-boundary" crossing
         "You follow the paving into Northmere Lane. There's no gap in the pavement when the street name changes. From the first clear place to stand on this side you can see a pale bend one way and a darker rise the other. You turn until your shoulders face into Northmere. That is where the person from Elm Turn will be looking."
         "Bea physically crossed into Northmere and found two different landmarks from the approach."
         :after #("heard-celia") :pattern "look into northmere from ?thing")
      (Beat "brought-wood-clues" "get-markers" pavel.id
         "At number 21 Pavel brings out three offcuts he uses to try his plant markers. One is rough like a handful of gravel. He has cut long shallow lines into another and a slant into the third. “See if the grassy edge and the rise still help after that first bend,” he says. “The names can wait till you know what to point at.”"
         "Pavel lent Bea three small wooden clues to try against the local loop."
         :after #("crossed-the-line")
         :reveal #(#(marks "pack") #(gravel-block marks) #(grass-block marks) #(rise-block marks))
         :pattern "ask ?thing for three walking marks")
      (Beat "heard-bryn" "ask-about-visitor" bryn.id
         "At 23 Mirror Turn, Bryn comes out to the gate. “They got to the dark bit last time and started looking for my door there. I told them to look for a turn, so I helped make that happen.” They point to the gravel on the inside of the flat curve. “That's what I can show from here.”"
         "Bryn recognized the wrong clue sent their visitor toward Basin Edge. Gravel identifies the bend by their house."
         :after #("brought-wood-clues") :carry #(marks)
         :pattern "ask ?thing where the visitor turned")
      (Beat "saw-gravel-bend" "read-first-bend" bend
         "You hold the rough block just inside the gate and look both ways. Heading away from the lane, the gravel curves in toward the house. Coming back, you see the same curve open out before you see the street name. You decide the rough block should start the route from Elm Turn."
         "Mirror Turn's gravel is the first clue when the visitor starts from Elm Turn."
         :after #("heard-bryn") :pattern "test the rough block by ?thing")
      (Beat "saw-grass-edge" "read-second-edge" verge
         "At Dock Leaf you can feel the slope ease as grass comes back beside the path. The straight long cuts on Pavel's block are a little like the spaces between dry stems. It's a clue to where you are, even when it doesn't point you to a house."
         "Dock Leaf's grass edge follows the gravel bend on the full loop."
         :after #("saw-gravel-bend") :pattern "test the marked grass by ?thing")
      (Beat "saw-black-rise" "read-last-rise" rise
         "On Basin Edge the pavement runs up beside a darker road. There it is, the strip the visitor thought meant turn first. You hear your own steps slow on the rise. You put the slanted piece last. From here the short way back is straight along Northmere Lane to your own step."
         "The dark rise is on Basin Edge after Dock Leaf. It returns the loop to Northmere Lane."
         :after #("saw-grass-edge") :pattern "test the last clue by ?thing")
      (Beat "chose-walk" "offer-walk" bryn.id
         "You bring the three pieces to Bryn. “Let me show you where somebody coming from Elm Turn ought to look.” Bryn goes ahead to meet you at the boundary. “Make me find it myself,” they say over their shoulder."
         "Bryn agreed to test the first leg of the walk starting from the boundary."
         :after #("saw-black-rise") :group "way-to-teach" :carry #(marks)
         :reveal #(#(bryn.id lane.id)) :pattern "offer to walk the first leg with ?thing")
      (Beat "started-together" "start-first-leg" crossing
         "At the boundary, you ask Bryn to walk as if they've just come from Elm Turn. They turn away from the dark road and wait until the pale curve comes into sight. You let them set the pace."
         "Bea and Bryn started from the same place the visitor would approach."
         :after #("chose-walk") :pattern "start the first leg at ?thing")
      (Beat "guide-the-first-leg" "lead-to-gravel" bend
         "You and Bryn reach the pale curve. They stop and look back, then tell you to try not naming the street until the gravel comes into view. You give Bryn the set of pieces so they can take the pale bend first when they meet their visitor. They say they'll start where you started."
         "Bea taught Bryn to find the first bend on foot. Bryn kept the marker set for the next guided walk."
         :after #("started-together") :carry #(marks)
         :reveal #(#(marks bryn.id) #(bryn.id mirror.id)) :pattern "show the first turn at ?thing")
      (Beat "set-the-wood-guide" "place-ordered-clues" rail
         "Back at number 21 you lay the rough piece in the first slot facing Elm Turn, the cut grass in the middle, and the slant at the end. Celia checks the first sight line from the pavement. You call Bryn over and ask them to follow the pieces with a finger from the end where the visitor will start. The slant comes last this time."
         "Bea left all three tactile clues in walking order. Bryn checked the order outside number 21."
         :after #("saw-black-rise") :group "way-to-teach" :carry #(marks)
         :reveal #(#(marks rail) #(gravel-block first) #(grass-block second) #(rise-block last-slot) #(bryn.id lane.id))
         :pattern "put the clues in order on ?thing"))
    :rooms [elm.id lane.id mirror.id dock.id basin.id cruz-home.id lake-home.id]
    :cast {celia.id elm.id pavel.id lane.id bryn.id mirror.id}
    :props {crossing lane.id doorstep lane.id bend mirror.id verge dock.id rise basin.id marks None
            rail lane.id first rail second rail last-slot rail gravel-block None grass-block None rise-block None}
    :local {crossing (Entity "feature" "the first paving stone in Northmere" #("boundary") "The surface continues across the street-name boundary.")
            doorstep (Entity "feature" "the Cruz front step" #("step") "A place outside number 21 where Pavel can meet people.")
            bend (Entity "feature" "the pale gravel bend" #("bend") "A flat bend beside the gate at 23 Mirror Turn.")
            verge (Entity "feature" "the Dock Leaf grass edge" #("grass edge") "Grass follows the path at this end of Dock Leaf.")
            rise (Entity "feature" "the dark Basin Edge rise" #("rise") "A noticeable dark strip on the way back to Northmere Lane.")
            marks (Entity "item" "the set of wooden clues" #("clues") "Three small pieces that Pavel can lend for the loop.")
            rail (Entity "feature" "the gate guide rail" #("rail") "Three low slots that can be read from the Elm Turn approach.")
            first (Entity "feature" "the first guide slot" #("first slot") "The beginning from Elm Turn.")
            second (Entity "feature" "the middle guide slot" #("middle slot") "The second part of the loop.")
            last-slot (Entity "feature" "the last guide slot" #("last slot") "The climb back toward the lane.")
            gravel-block (Entity "item" "the rough block" #("rough block") "Its face feels like small gravel.")
            grass-block (Entity "item" "the grass-line block" #("grass block") "Long shallow lines run through it.")
            rise-block (Entity "item" "the slanted block" #("slant block") "One side rises.")}
    :aliases {celia.id #("celia") pavel.id #("pavel") bryn.id #("bryn")}
    :fixtures [marks gravel-block grass-block rise-block]
    :closed [lake-home.id]
    :open-holders {marks "in" rail "on" first "in" second "in" last-slot "in"}
    :answers {"how does the first look work" route-answer
              "where is bryn" (fn [world] (at-item world bryn.id))
              "where are the clues" (fn [world] (at-item world marks))
              "where is the rough block" (fn [world] (at-item world gravel-block))
              "where is the slanted block" (fn [world] (at-item world rise-block))}
    :village village))

(when (= __name__ "__main__")
  (run-story-check FirstLookNorthmere
    {"guide-the-first-leg" [["How does the first look work?" "Bryn kept the three pieces"]
                            ["Where is Bryn?" "at Mirror Turn"]
                            ["Where are the clues?" "Bryn Lake has"]
                            ["Where is the rough block?" "in the set of wooden clues"]
                            ["Where is the slanted block?" "in the set of wooden clues"]]
     "set-the-wood-guide" [["How does the first look work?" "starts with Mirror Turn's gravel bend"]
                          ["Where is Bryn?" "at Northmere Lane"]
                          ["Where are the clues?" "on the gate guide rail"]
                          ["Where is the rough block?" "in the first guide slot"]
                          ["Where is the slanted block?" "in the last guide slot"]]}))
