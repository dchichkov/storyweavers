"The Seeds Near the Vent, a Northmere Greenhouse episode about a useful first check."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [at-item connected-story])
(import storylisps.village.checks.replay [run-story-check])

(setv village (Village)
      gita-home (village.fact "northmere-31-mirror-turn")
      gita (village.fact "gita-sen")
      house (village.fact "northmere-greenhouse")
      stand (village.fact "northmere-greenhouse-plant-stand")
      stand-marker (village.fact "northmere-greenhouse-plant-stand-location-marker")
      tray (village.fact "northmere-greenhouse-potting-tray")
      scoop (village.fact "northmere-greenhouse-potting-tray-sorting-scoop")
      vent (village.fact "northmere-greenhouse-side-vent")
      vent-marker (village.fact "northmere-greenhouse-side-vent-location-marker")
      bench (village.fact "northmere-greenhouse-seed-bench")
      pavel (village.one house.id "stewards")
      bea (village.one pavel.id "child")
      lane (village.one house.id "street")
      mirror (village.one gita-home.id "street")
      pot "pavel-seed-test-pot"
      spare "pavel-spare-soil-pot"
      label "gita-test-date-label"
      cover "pavel-bench-cover"
      note "bea-checked-surface"
      sill "greenhouse-observation-sill")

(assert (= gita-home.id (gita.one "home")))
(assert (in pavel.id (gita.targets "neighbor")))
(assert (= "bea-cruz" bea.id))
(assert (= house.id (pavel.one "works-at")))
(assert (= pavel.id (house.one "workers")))
(assert (= "gardener" (get pavel.fields "role")))
(assert (house.allowed? "manage" pavel.id))
(assert (in lane.id (mirror.targets "joins")))
(for [room [house stand tray vent bench]]
  (assert (= "staff" (get room.fields "access"))))
(for [room [stand tray vent bench]] (assert (= house.id (room.one "building"))))
(for [[item room] [[stand-marker stand] [scoop tray] [vent-marker vent]]]
  (assert (= house.id (item.one "owner")))
  (assert (= (village.initial-placement item.id) #(room.id "shelf")))
  (assert (item.allowed? "shift" pavel.id)))

(defn test-answer [world]
  (cond
    (in "check-vent-trial" world.story)
      "The vent pot's surface went paler than the reference. Pavel moved it to the Plant Stand and Gita took the observation."
    (in "check-bench-trial" world.story)
      "The covered pot stayed darker at the Seed Bench than the uncovered one. Pavel left both there for another check."
    True "The pots are waiting for their first comparison."))

(setv SeedsNearVent
  (connected-story
    "The Seeds Near the Vent" mirror.id
    "You are Bea Cruz. Gita has two old notes on starting peas. One says to put the pot by the open vent. The other says to set it by the bench under a loose cover. She wants to know which difference she could actually see this afternoon. Pavel will let you observe from outside his greenhouse while he moves the pots."
    "Let the two notes suggest one test. Come back later to check what happened to the soil."
    {"check-vent-trial" #("the-paler-vent-pot" "Gita holds the front of your label up to see where you wrote the two words. Then she looks into the darker part of the greenhouse to find the pot Pavel moved.")
     "check-bench-trial" #("two-shades-at-the-bench" "Pavel takes the cover off long enough for you to see both surfaces together. You could miss the shade if you didn't know which one to compare it with.")}
    #((Beat "heard-gita" "ask-two-notes" gita.id
         "Gita brings the notes to the gate at 31 Mirror Turn. “I used to bring pots inside if the top looked pale,” she says. “Somebody else watched the one under the cover and always looked at it next to an open one. Both of them paid attention. Write where the pot went as well as what you saw.” She hands you a blank label for the starting time."
         "Gita gave Bea a blank label. The old notes suggest comparing a vent position or a loose cover."
         :reveal #(#(label "pack")) :pattern "ask ?thing what the two notes mean")
      (Beat "made-matched-pots" "ask-starting-pots" pavel.id
         "Pavel waits for you at 40 Northmere Lane. You stand on the path while he works at the Potting Tray. He uses the scoop to fill both pots from the same damp batch and returns it to the shelf. He starts ordinary peas in each. From above, the soil in both looks the same dark shade."
         "Pavel prepared two pots with the same damp soil and kind of seed."
         :after #("heard-gita") :reveal #(#(pot tray.id) #(spare tray.id)) :pattern "ask ?thing to start a matched pair")
      (Beat "saw-air-at-vent" "check-open-vent" sill
         "From outside, you see Pavel turn the Side Vent marker so he can tell which space he is working in. He opens the vent a little more. A paper corner lifts. The Seed Bench is farther back and the paper there stays flat. The Plant Stand marker shows you the still corner where Pavel can put a pot back after a trial."
         "The side vent has moving air. The Seed Bench and the Plant Stand are quieter positions."
         :after #("made-matched-pots") :pattern "watch the air by ?thing")
      (Beat "picked-a-comparison" "ask-test-design" pavel.id
         "Pavel comes to the door. “I could set one pot near the vent and leave the reference on the bench. Or we can keep both on the bench and change just the cover. We'll come back after the same length of time.” You give him Gita's label and he writes the starting time."
         "Pavel offered two comparisons. In either he will move the pots and check their surfaces later."
         :after #("saw-air-at-vent") :carry #(label)
         :reveal #(#(label pavel.id)) :pattern "ask ?thing what to compare")

      (Beat "set-vent-trial" "start-vent-pots" pavel.id
         "You ask to try the moving air. Pavel puts one pot near the vent and the other on the Seed Bench, both uncovered. He lays the label by the vent pot so he knows which one you're comparing when you return. You go back across to tell Gita where to look from the path."
         "The two open pots are in different air. The label marks the vent pot."
         :after #("picked-a-comparison") :group "which-test"
         :reveal #(#(pot vent.id) #(spare bench.id) #(label vent.id))
         :pattern "ask ?thing to start by the vent")
      (Beat "told-gita-about-vent" "wait-for-vent-result" gita.id
         "You and Gita wait at her gate until the time Pavel wrote down for another look. She asks you how a pale patch could be different from a pale rim. You draw both with your finger on your sleeve, then she comes over to the window with you."
         "Bea waited for a later observation. Gita joined her at the greenhouse sill."
         :after #("set-vent-trial") :reveal #(#(gita.id lane.id))
         :pattern "wait for the vent check with ?thing")
      (Beat "check-vent-trial" "read-vent-result" sill
         "Pavel brings both pots to the glass on his side. The soil nearest the open vent is paler around the rim. The uncovered pot from the bench still looks dark there. He puts the seed pot in the still corner by the Plant Stand marker. You give Gita a note about the pale rim so she can tell which thing you saw."
         "The pot by the vent had a paler rim in this check. Pavel moved it to the Plant Stand and Bea gave Gita the observation."
         :after #("told-gita-about-vent")
         :reveal #(#(pot stand.id) #(label stand.id) #(note gita.id))
         :pattern "compare the two rims at ?thing")

      (Beat "set-bench-trial" "start-bench-pots" pavel.id
         "You ask Pavel to compare the cover instead. He puts both pots on the Seed Bench away from the moving air. He sets a loose cover over the seed pot and leaves the other open. He puts the starting label in front of both where he can reach it again."
         "Both pots are on the bench with one under a loose cover and the other uncovered."
         :after #("picked-a-comparison") :group "which-test"
         :reveal #(#(pot bench.id) #(spare bench.id) #(cover pot) #(label bench.id))
         :pattern "ask ?thing to start both on the bench")
      (Beat "told-gita-about-bench" "wait-for-bench-result" gita.id
         "At number 31, you tell Gita you used the bench and left the vent alone for the comparison. You wait out the interval there. Gita comes back with you and asks Pavel to hold the pots side by side before he says which one was covered."
         "Gita and Bea waited, then returned to make the later comparison at the greenhouse."
         :after #("set-bench-trial") :reveal #(#(gita.id lane.id))
         :pattern "wait for the bench check with ?thing")
      (Beat "check-bench-trial" "read-bench-result" sill
         "From the glass you can see that one surface is still dark all the way out. Pavel lifts the loose cover so Gita can see which one it was. Bea writes 'darker under cover' on a card and Pavel leaves it on the bench beside both pots. Gita says she can come back for another look before she copies a whole set of directions."
         "The covered pot looked darker in this check. Both pots, the cover and the note remain at the Seed Bench."
         :after #("told-gita-about-bench")
         :reveal #(#(note bench.id)) :pattern "compare the two surfaces at ?thing"))
    :rooms [mirror.id lane.id gita-home.id house.id stand.id tray.id vent.id bench.id]
    :cast {gita.id mirror.id pavel.id lane.id}
    :props {stand-marker.id None scoop.id None vent-marker.id None pot None spare None
            label None cover None note None sill lane.id}
    :local {pot (Entity "item" "the seed pot" #("pot") "Pavel started peas in this pot.")
            spare (Entity "item" "the reference pot" #("other pot") "Peas and soil from the same batch as the labeled pot.")
            label (Entity "item" "Gita's starting label" #("label") "The starting time travels with the test.")
            cover (Entity "item" "the loose pot cover" #("cover") "The cover can be lifted to see the surface underneath.")
            note (Entity "item" "the surface observation" #("note") "A record of what was visible at the later check.")
            sill (Entity "feature" "the outside observation sill" #("sill") "A place to see the pots through the greenhouse glass.")}
    :aliases {gita.id #("gita") pavel.id #("pavel")}
    :fixtures [stand-marker.id scoop.id vent-marker.id pot spare label cover note]
    :closed [gita-home.id house.id stand.id tray.id vent.id bench.id]
    :open-holders {pot "on"}
    :answers {"what changed during the test" test-answer
              "where is the seed pot" (fn [world] (at-item world pot))
              "where is the cover" (fn [world] (at-item world cover))
              "where is the starting label" (fn [world] (at-item world label))
              "where is the observation" (fn [world] (at-item world note))
              "where is the potting scoop" (fn [world] (at-item world scoop.id))}
    :village village))

(when (= __name__ "__main__")
  (run-story-check SeedsNearVent
    {"check-vent-trial" [["What changed during the test?" "surface went paler"]
                         ["Where is the seed pot?" "at Plant Stand"]
                         ["Where is the cover?" "haven't found"]
                         ["Where is the starting label?" "at Plant Stand"]
                         ["Where is the observation?" "Gita Sen has"]
                         ["Where is the potting scoop?" "at Potting Tray"]]
     "check-bench-trial" [["What changed during the test?" "covered pot stayed darker"]
                          ["Where is the seed pot?" "at Seed Bench"]
                          ["Where is the cover?" "on the seed pot"]
                          ["Where is the starting label?" "at Seed Bench"]
                          ["Where is the observation?" "at Seed Bench"]
                          ["Where is the potting scoop?" "at Potting Tray"]]}))
