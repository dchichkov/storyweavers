"Four Balls for the Sorting Tray"
(import sys)
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.adventures.network [ItemView])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story play-connected])
(setv village (Village) tray (village.fact "spinney-seed-house-sorting-tray") house (village.one tray.id "building") tari (village.one house.id "stewards") scoop (village.fact "spinney-seed-house-sorting-tray-sorting-scoop") street (village.one house.id "street") ivo (village.fact "ivo-daw") small-a "spinney-small-a" small-b "spinney-small-b" large-a "spinney-large-a" large-b "spinney-large-b" small-place "spinney-small-place" large-place "spinney-large-place" mixed "spinney-mixed-place" ref-small "spinney-local-small" ref-large "spinney-local-large" note "spinney-sort-note")
(assert (= "staff" (get house.fields "access") (get tray.fields "access")))
(assert (= tray.id (get (village.initial-placement scoop.id) 0)))
(assert (house.allowed? "manage" tari.id))
(assert (scoop.allowed? "shift" tari.id))
(defn result-answer [w] (cond (in "finish-sorted" w.story) "Tari took two small and two large practice balls in separate groups to the Sorting Tray; Ivo kept the size note." (in "finish-mixed" w.story) "Tari took the four practice balls mixed to the Sorting Tray; Ivo kept a note that sorting remains to do." True "The practice balls have not been put away."))
(defn method-answer [w] (cond (in "used-sieve" w.story) "The matched 3 mm balls passed the 4 mm openings and the matched 5 mm balls stayed; Ivo checked both groups by hand." (in "sort-hand" w.story) "Ivo compared each practice ball by hand and checked the two groups." True "The group has not sorted the practice balls."))
(defn limit-answer [w] "The balls are dry wooden practice pieces, not seed; the result does not show whether a seed will grow.")
(setv story-type
 (connected-story "A Set for the Next Learner" street.id
 "Outside the staff Spinney Seed House, Tari has four dry wooden practice balls for Ivo. Two are small and two are large. She can take them inside in size groups for a lesson, or keep them mixed for a later learner to sort. The balls are not seed, and the visitor remains outside the staff house."
 "Check the practice pieces and decide whether to sort them now or keep them mixed."
 {"finish-sorted" #("finish-sorted" "Two small and two large balls go to the staff tray in groups.") "finish-mixed" #("finish-mixed" "The four balls remain mixed for a later learner.")}
 #((Beat "ask-tari" "ask-tari" tari.id
    "Tari brings four dry round wooden balls outside Spinney Seed House. ‘The Sorting Tray and its scoop are for staff,’ she says. ‘These are separate practice pieces, not seed. Ivo can compare the sizes here; then I can take either sorted groups or a mixed set inside for the lesson.’ She keeps the staff scoop in its place."
    "Tari offered four wooden practice balls outside while retaining the staff tray and scoop." :pattern "ask ?thing about the practice pieces" :reveal #(#(small-a street.id) #(small-b street.id) #(large-a street.id) #(large-b street.id) #(mixed street.id) #(ref-small street.id) #(ref-large street.id) #(note street.id)))
   (Beat "ask-ivo" "ask-ivo" ivo.id
    "Ivo rolls one small and one large wooden ball gently on the table. ‘I want to find the small ones without calling the big ones seeds,’ he says. Tari says two balls are 3 mm across and two are 5 mm across; all are round. Ivo asks to compare the actual pieces before deciding how to put them away."
    "Ivo wants to compare two 3 mm and two 5 mm round practice balls." :pattern "ask ?thing about the sizes" :after #("ask-tari"))
   (Beat "check-space" "check-space" tari.id
    "Tari puts a shallow practice tray beside Church Spinney, away from the walking path, so the balls cannot roll into it. The staff Sorting Tray and scoop remain inside. Ivo can feel the four offered pieces at the outside tray. Tari points out that sorting wooden sizes does not show whether any seed will grow."
    "Tari set a separate outside tray for dry practice pieces and kept the path clear." :pattern "check the practice space with ?thing" :after #("ask-ivo"))
   (Beat "check-pieces" "check-pieces" ivo.id
    "Ivo compares each ball against Tari's separate local size examples. The two small balls match the 3 mm example; the two large balls match the 5 mm example. Tari asks whether that shows whether a seed will grow. Ivo says no: they are checking the sizes of these round wooden balls only."
    "Ivo matched the local practice balls to the two stated sizes." :pattern "check the practice sizes with ?thing" :after #("check-space"))
   (Beat "sort-hand" "sort-hand" ivo.id
    "Ivo handles one ball at a time and compares it with the local size examples. He puts the two 3 mm balls at the small place and the two 5 mm balls at the large place. Tari keeps the shallow tray steady. The pieces have been separated by hand; they will check both groups before recording the result."
    "Ivo hand-sorted the two small and two large practice balls." :pattern "sort the balls by hand with ?thing" :after #("check-pieces") :group "method" :reveal #(#(small-a small-place) #(small-b small-place) #(large-a large-place) #(large-b large-place)))
   (Beat "check-groups" "check-groups" tari.id
    "Tari asks Ivo to check both groups against the local examples again. Each small-place ball matches the 3 mm example, and each large-place ball matches the 5 mm example. They count two in each group. This checks the result for the four round wooden balls in this practice, not whether a seed will grow."
    "Tari and Ivo checked two matched balls in each size group." :pattern "check both groups with ?thing" :after #("check-pieces"))
   (Beat "choose-sorted" "choose-sorted" tari.id
    "You choose to keep the size groups for the lesson. Ivo labels the two places ‘small, 3 mm’ and ‘large, 5 mm’ and writes the same on a note. Tari will carry both groups into the staff Sorting Tray without mixing them. The group has checked the actual pieces, not seed."
    "Ivo labeled the two checked groups and Tari prepared the staff tray." :pattern "choose the size groups with ?thing" :after #("check-groups") :group "plan" :reveal #(#(note ivo.id)))
   (Beat "finish-sorted" "finish-sorted" ivo.id
    "Tari carries the two groups into the staff Sorting Tray, keeping the small and large places apart. She returns outside and tells Ivo where each group went. Ivo keeps the note of the two checked sizes. The separate wooden practice pieces are ready for a staff lesson; the staff scoop remains inside."
    "The two checked groups are in the staff Sorting Tray and Ivo keeps the note." :pattern "finish the sorted lesson with ?thing" :after #("choose-sorted") :group "ending" :reveal #(#(small-place tray.id) #(large-place tray.id)))
   (Beat "choose-mixed" "choose-mixed" ivo.id
    "You choose to leave a mixed set for a later learner. Ivo gathers the four balls in the mixed place and writes ‘two sizes, not sorted’ on the note. Tari agrees to carry the set inside without labeling any individual ball as small or large. A learner will still need to compare them."
    "Ivo gathered the practice balls mixed and recorded that sorting remains." :pattern "choose the mixed set with ?thing" :after #("check-pieces") :group "plan" :reveal #(#(small-a mixed) #(small-b mixed) #(large-a mixed) #(large-b mixed) #(note ivo.id)))
   (Beat "finish-mixed" "finish-mixed" tari.id
    "Tari takes the mixed place with all four wooden balls into the staff Sorting Tray. She tells Ivo that the set remains mixed for another learner. Ivo keeps the note; no one claims the balls have been sorted. The scoop stays in its staff place."
    "The four practice balls remain mixed in the staff Sorting Tray." :pattern "finish the mixed lesson with ?thing" :after #("choose-mixed") :group "ending" :reveal #(#(mixed tray.id)))
   (Beat "ask-size" "ask-size" ivo.id
    "Ivo rolls a small ball beside the 3 mm local example and a large ball beside the 5 mm example. The small pair match, and the large pair match. Tari asks whether 3 mm describes a flat edge. Ivo says these are round balls and the numbers describe how far across each ball is. The group will check all four rather than assume they are alike."
    "Ivo compared one ball of each size with Tari's local examples." :pattern "ask ?thing about the local examples" :after #("check-pieces"))
   (Beat "ask-round" "ask-round" tari.id
    "Tari asks Ivo to turn a practice ball. It remains the same round shape from each side. A flat piece could present a different edge, but these particular wooden pieces are balls. The stated 3 mm and 5 mm sizes describe their round widths; the group does not use the result for other shapes."
    "Tari and Ivo checked that the practice pieces are round." :pattern "ask ?thing about the round pieces" :after #("check-pieces"))
   (Beat "ask-count" "ask-count" ivo.id
    "Ivo points to the two small pieces and then to the two large pieces. He counts four in all. Tari asks if the two local size examples are part of the four. Ivo says no: those are separate examples used to check the set. He leaves them beside the tray, not in either final group."
    "Ivo counted four practice balls separately from the local examples." :pattern "ask ?thing how many pieces" :after #("check-pieces"))
   (Beat "ask-seed" "ask-seed" tari.id
    "Tari says the Seed House normally handles seed, but these four dry wooden balls are only a practice set. Sorting them by size can teach a way to compare objects; it does not tell anyone whether a real seed will grow. Ivo agrees not to describe the wooden pieces as actual seed."
    "Tari distinguished a wooden size exercise from a test of seed." :pattern "ask ?thing about real seed" :after #("check-pieces"))
   (Beat "ask-hand" "ask-hand" ivo.id
    "Ivo compares a practice ball with each local example before moving it. A match to the small example goes to one place; a match to the large example goes to the other. Tari asks him to check both groups afterward rather than trust a single quick pass. They can complete the exercise without any extra tool."
    "Ivo explained the independent hand comparison against local size examples." :pattern "ask ?thing about sorting by hand" :after #("check-pieces"))
   (Beat "ask-mixed" "ask-mixed" tari.id
    "Tari says a mixed set can be useful when the next learner needs to do the comparison. Ivo asks whether that would count as a finished sort. Tari says no: the note must say the set remains mixed. She can carry it inside without claiming that the learner has already separated it."
    "Tari will label the mixed set as still needing a size sort." :pattern "ask ?thing about leaving them mixed" :after #("check-pieces"))
   (Beat "ask-count-again" "ask-count-again" ivo.id
    "Ivo points once to each checked group: two small and two large. Tari asks where the four came from. Ivo points back to the four wooden practice pieces, not the separate local examples. They have not added an extra ball during the sort. The group can keep those two places separate for the staff lesson."
    "Ivo counted two balls in each checked group without adding the examples." :pattern "ask ?thing to count the groups" :after #("check-groups"))
   (Beat "ask-tray" "ask-tray" tari.id
    "Tari explains that she can carry the outside groups to the staff Sorting Tray while leaving the scoop in its own place. If they choose the mixed set, she will carry that instead. The visitor does not enter the staff house. Tari will report which arrangement went inside so Ivo's note matches the actual result."
    "Tari will carry the chosen arrangement into the staff tray." :pattern "ask ?thing about the staff tray" :after #("check-pieces"))
   (Beat "ask-scoop" "ask-scoop" tari.id
    "You ask to use the Sorting Tray scoop outside. Tari says the Seed House and its tray are for staff; the scoop belongs there. She may shift or lend it, but has not offered it today. The separate dry wooden pieces and outside tray are enough for a hand comparison, and she will carry the chosen set inside herself."
    "Tari retained the staff scoop and offered a separate outside practice set." :pattern "ask ?thing about the sorting scoop" :after #("ask-tari")))
 :rooms [street.id house.id tray.id] :cast {tari.id street.id ivo.id street.id}
 :props {scoop.id None small-a None small-b None large-a None large-b None small-place street.id large-place street.id mixed None ref-small None ref-large None note None}
 :local {ref-small (Entity "feature" "the local small example" #("small example") "A 3 mm round example for checking the small practice balls.") ref-large (Entity "feature" "the local large example" #("large example") "A 5 mm round example for checking the large practice balls.") small-a (Entity "feature" "the first small ball" #("first small") "A dry round wooden practice ball, 3 mm across.") small-b (Entity "feature" "the second small ball" #("second small") "A dry round wooden practice ball, 3 mm across.") large-a (Entity "feature" "the first large ball" #("first large") "A dry round wooden practice ball, 5 mm across.") large-b (Entity "feature" "the second large ball" #("second large") "A dry round wooden practice ball, 5 mm across.") small-place (Entity "feature" "the small group place" #("small place") "A place for the checked small practice balls.") large-place (Entity "feature" "the large group place" #("large place") "A place for the checked large practice balls.") mixed (Entity "feature" "the mixed set place" #("mixed place") "A place for all four practice balls without separating sizes.") note (Entity "feature" "Ivo's sorting note" #("note") "A note of whether the wooden practice balls were grouped or left mixed.")}
 :fixtures [scoop.id ref-small ref-large small-a small-b large-a large-b small-place large-place mixed note] :closed [house.id tray.id] :open-holders {small-place "on" large-place "on" mixed "on"} :aliases {tari.id #("tari") ivo.id #("ivo")}
 :answers {"how were the practice balls put away" result-answer "how were the balls sorted" method-answer "what does the practice show about seeds" limit-answer} :village village))
(defclass SortingTray [story-type]
 (setv import-views {#("coppermead-number-sieve" "zaki-sieve-practice-set") (ItemView "borrowed-practice-set" (Entity "item" "Zaki's sieve practice set" #("sieve practice set" "practice sieve") "A small sieve with fixed round 4 mm openings and separate round 3 mm and 5 mm reference balls."))}
       beats (+ story-type.beats #((Beat "match-reference" "match-reference" ivo.id
          "You show Ivo Zaki's practice set. He compares both local examples and all four local balls against the two separate round reference balls in the set: each small local ball matches the 3 mm reference, and each large one matches the 5 mm reference. Tari agrees this is a match for these round practice pieces, not evidence about seed or other shapes. The references stay with the set."
          "Ivo matched both sizes of local round practice balls against Zaki's separate references." :pattern "match the sieve references with ?thing" :after #("check-pieces") :carry #("borrowed-practice-set"))
         (Beat "used-sieve" "used-sieve" ivo.id
          "Ivo places the four matched round wooden balls in the small practice sieve. The two 3 mm balls pass through its fixed round 4 mm openings; the two 5 mm balls stay above. He puts the two results in their separate places. Tari asks him to check both groups against the local examples before choosing what to keep. You retain Zaki's set and both reference balls."
          "Ivo used Zaki's sieve on the matched practice balls, leaving two groups to check." :pattern "sort with the practice sieve with ?thing" :after #("match-reference") :carry #("borrowed-practice-set") :group "method" :reveal #(#(small-a small-place) #(small-b small-place) #(large-a large-place) #(large-b large-place)))))
       answers (| story-type.answers {"how did zaki's set help" (fn [w] (if (in "used-sieve" w.story) "After matching both sizes to the reference balls, Ivo used the sieve to separate these four round wooden practice balls; the result says nothing about seeds." "Ivo has not used Zaki's practice set to sort the balls."))}))
 (defn beat-blocker [self beat] (or (.beat-blocker (super) beat) (when (and (in beat.id #("sort-hand" "match-reference" "used-sieve" "check-groups")) (in "choose-mixed" self.story)) "The mixed set is already chosen for the lesson.") (when (and (= beat.id "check-groups") (not (and (= (.get self.positions small-a) small-place) (= (.get self.positions small-b) small-place) (= (.get self.positions large-a) large-place) (= (.get self.positions large-b) large-place)))) "Sort the balls into the two places before checking them.")))
 (defn toward-beat [self id] (if (and (= id "check-groups") (in "check-pieces" self.story) (not (or (in "sort-hand" self.story) (in "used-sieve" self.story)))) (self.toward-beat "sort-hand") (.toward-beat (super) id))))
(setv story-type SortingTray entry-room street.id anchor-facts #("spinney-seed-house-sorting-tray" "spinney-seed-house-sorting-tray-sorting-scoop" "spinney-seed-house" "tari-okoro" "ivo-daw" "church-spinney")
 walkthroughs {"finish-sorted" #("ask tari about the practice pieces" "ask ivo about the sizes" "check the practice space with tari" "check the practice sizes with ivo" "sort the balls by hand with ivo" "check both groups with tari" "choose the size groups with tari" "finish the sorted lesson with ivo") "finish-mixed" #("ask tari about the practice pieces" "ask ivo about the sizes" "check the practice space with tari" "check the practice sizes with ivo" "choose the mixed set with ivo" "finish the mixed lesson with tari")})
(setv optional-walkthroughs {"finish-sorted" #("ask tari about the practice pieces" "ask tari about the sorting scoop" "ask ivo about the sizes" "check the practice space with tari" "check the practice sizes with ivo" "ask ivo about the local examples" "ask tari about the round pieces" "ask ivo how many pieces" "ask tari about real seed" "ask ivo about sorting by hand" "ask tari about leaving them mixed" "ask tari about the staff tray" "sort the balls by hand with ivo" "check both groups with tari" "ask ivo to count the groups" "choose the size groups with tari" "finish the sorted lesson with ivo")})
(when (and (= __name__ "__main__") (in "--play" sys.argv)) (play-connected story-type))
