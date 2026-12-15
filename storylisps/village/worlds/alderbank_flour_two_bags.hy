"Two Bags at the Flour Door"
(import sys)
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.rules [RuleError])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story play-connected])
(setv v (Village) door (v.fact "mill-bakehouse-flour-door") bakery (v.one door.id "building") road (v.one bakery.id "street") salim (v.one bakery.id "stewards") mara (v.fact "mara-venn") elin (v.fact "elin-venn") marker (v.fact "mill-bakehouse-flour-door-location-marker") small "flour-small-bag" large "flour-large-bag" waiting "flour-waiting-place" scale "flour-check-scale" low "flour-two-mark" high "flour-three-mark" pointer "flour-scale-pointer" work "flour-work-place" card "flour-choice-card")
(assert (= "staff" (get door.fields "access")))
(assert (= "public" (get bakery.fields "access")))
(assert (bakery.allowed? "manage" salim.id))
(assert (in mara.id (bakery.targets "workers")))
(assert (in elin.id (mara.targets "child")))
(assert (marker.allowed? "shift" salim.id))
(assert (= door.id (get (v.initial-placement marker.id) 0)))
(defn weigh-answer [w] (cond (in "weigh-large" w.story) "The small sealed bag read two on this scale and the large sealed bag read three; both were checked separately." (in "weigh-small" w.story) "The small sealed bag read two on this scale. The large bag has not yet been checked." True "Neither sealed bag has been checked on the scale."))
(defn result-answer [w] (cond (in "move-small" w.story) "The small two-unit bag is at the work place; the large three-unit bag remains at the waiting place." (in "move-large" w.story) "The large three-unit bag is at the work place; the small two-unit bag remains at the waiting place." True "Neither bag has yet been moved to the work place."))
(defn scope-answer [w] "The bags remain sealed. A reading identifies their measured amounts for this choice; it does not say that any flour has been baked or used.")
(setv story-type (connected-story "Two Bags at the Flour Door" road.id
 "At Mill Bakehouse, Mara needs one sealed bag of flour at her work place. Two bags wait by the staff Flour Door, and their paper labels are hard to distinguish. Salim can invite the visitor for one supervised check. The group will weigh the actual bags separately, then Mara can choose the smaller or larger bag for work while the other remains at the door."
 "Enter by Salim's invitation, check both actual bags, and move the chosen one."
 {"finish-small" #("finish-small" "The smaller bag goes to work; the larger waits at the flour door.") "finish-large" #("finish-large" "The larger bag goes to work; the smaller waits at the flour door.")}
 #((Beat "ask-salim" "ask-salim" salim.id
  "Salim manages the public Mill Bakehouse. ‘The Flour Door is staff space,’ he says. ‘I can invite you in with me for one check, and Mara will handle the bags. After we leave, please ask staff again rather than going back into the flour room alone.’ Elin may watch with the visitor; the work stays with Mara and Salim."
  "Salim offered one supervised check at the staff Flour Door." :pattern "ask ?thing about the flour door")
 (Beat "ask-mara" "ask-mara" mara.id
  "Mara says she has a small work job and a larger later batch. One bag can go to the work place now; the other should stay at the flour door. The two closed bags have similar paper labels. She wants to compare the actual amounts before choosing, and she will move whichever bag is selected."
  "Mara wants to choose one sealed bag for work after checking both." :pattern "ask ?thing about the bags" :after #("ask-salim"))
 (Beat "ask-elin" "ask-elin" elin.id
  "Elin says she can read the scale for Mara, but she will not lift either bag. ‘I thought the larger-looking mark meant the heavier bag,’ she says. Salim asks her to wait for the scale rather than guess from the paper labels. The visitor can watch from a clear place beside the work."
  "Elin offered to read each bag's scale result without lifting it." :pattern "ask ?thing about the scale" :after #("ask-mara"))
 (Beat "invite" "invite" salim.id
  "Salim opens the staff Flour Door and invites the visitor, Mara and Elin for one supervised check. He will stay with them; the invitation does not open other staff areas. They go inside to the two waiting bags and the separate scale. After this visit, a person who leaves must ask staff again before returning."
  "Salim invited the group for one supervised visit to the flour door." :pattern "ask ?thing to invite us inside" :after #("ask-elin") :reveal #(#(salim.id door.id) #(mara.id door.id) #(elin.id door.id)))
 (Beat "prepare" "prepare" mara.id
  "At the Flour Door, Mara sets out the two sealed bags at a waiting place, with a clear work place nearby. Salim checks the empty scale reads zero and leaves the flour-door marker at its own place. Elin puts a separate note card beside the work place. The bags have not been opened or weighed in this check."
  "Mara prepared two sealed bags and Salim checked the empty scale." :pattern "prepare the flour check with ?thing" :after #("invite") :reveal #(#(waiting door.id) #(scale door.id) #(low scale) #(high scale) #(pointer scale) #(work door.id) #(small waiting) #(large waiting) #(marker.id door.id) #(card door.id)))
 (Beat "check-labels" "check-labels" elin.id
  "Elin looks at the two paper labels without opening either bag. Both have marks, but part of each is rubbed and she cannot use the labels alone to tell their amounts. Mara agrees to weigh the bags separately. Salim says an unclear mark is a reason to check, not a reason to assign a weight by guess."
  "Elin found the labels not enough to distinguish the two amounts." :pattern "check the bag labels with ?thing" :after #("prepare"))
 (Beat "weigh-small" "weigh-small" mara.id
  "Mara places the smaller-looking sealed bag on the empty scale. Elin reads the pointer at two units. Salim says they have measured this bag only; they should not decide the other bag's amount from the label. The second bag stays at the waiting place."
  "The first sealed bag is on the scale and reads two units." :pattern "weigh the first bag with ?thing" :after #("check-labels") :reveal #(#(small scale) #(pointer low)))
 (Beat "weigh-large" "weigh-large" mara.id
  "Mara returns the first bag to the waiting place, then puts the second sealed bag on the same scale. Elin reads the pointer at three units. She compares the two readings aloud: the first was two, the second three. The scale has checked each bag separately; no bag has been opened."
  "The second bag is on the scale and reads three units." :pattern "weigh the second bag with ?thing" :after #("weigh-small") :reveal #(#(small waiting) #(large scale) #(pointer high)))
 (Beat "clear-scale" "clear-scale" salim.id
  "Mara returns the second sealed bag to the waiting place. Salim sees the empty scale return to zero, and Elin repeats which bag read two and which read three. Both actual bags wait together for Mara's choice. A zero reading now means the scale is empty, not that either bag contains zero."
  "Both bags returned to the waiting place after separate readings." :pattern "clear the scale with ?thing" :after #("weigh-large") :reveal #(#(large waiting) #(pointer scale)))
 (Beat "compare" "compare" mara.id
  "Mara compares the measured bags with her plans. She could take the two-unit bag to work for the smaller job, leaving the three-unit bag here. Or she could take the three-unit bag for the larger batch and leave the two-unit bag here. The readings identify the bags; they do not decide her work for her."
  "Mara compared the measured bags against two work plans." :pattern "compare the flour plans with ?thing" :after #("clear-scale"))
 (Beat "choose-small" "choose-small" mara.id
  "Mara chooses the two-unit bag for the smaller work job. Salim agrees that the three-unit bag can remain at the waiting place. Elin points to the measured smaller bag, and Mara checks its position before lifting it. Neither bag has moved to work yet."
  "Mara chose the two-unit bag for work." :pattern "choose the small bag with ?thing" :after #("compare") :group "choice")
 (Beat "move-small" "move-small" mara.id
  "Mara carries the sealed two-unit bag from the waiting place to the work place. The sealed three-unit bag remains at the flour door. Elin checks the actual two positions and Salim records the choice on the separate card. Moving the bag does not mean flour has been opened or baked."
  "Mara moved the two-unit bag to work and left the other waiting." :pattern "move the small bag with ?thing" :after #("choose-small") :reveal #(#(small work)))
 (Beat "finish-small" "finish-small" elin.id
  "Elin points to the small sealed bag at work and the larger sealed bag at the waiting place. Salim's card names both positions. Mara says she will do the smaller work job later; the group has completed a measured placement, not a baking. The staff marker stays at the Flour Door."
  "The two-unit bag is at work and the three-unit bag waits." :pattern "finish the small bag plan with ?thing" :after #("move-small") :group "ending")
 (Beat "choose-large" "choose-large" mara.id
  "Mara chooses the three-unit bag for the larger batch. Salim agrees that the two-unit bag can remain at the waiting place. Elin points to the measured larger bag, and Mara checks its position before lifting it. Neither bag has moved to work yet."
  "Mara chose the three-unit bag for work." :pattern "choose the large bag with ?thing" :after #("compare") :group "choice")
 (Beat "move-large" "move-large" mara.id
  "Mara carries the sealed three-unit bag from the waiting place to the work place. The sealed two-unit bag remains at the flour door. Elin checks the actual two positions and Salim records the choice on the separate card. Moving the bag does not mean flour has been opened or baked."
  "Mara moved the three-unit bag to work and left the other waiting." :pattern "move the large bag with ?thing" :after #("choose-large") :reveal #(#(large work)))
 (Beat "finish-large" "finish-large" elin.id
  "Elin points to the large sealed bag at work and the smaller sealed bag at the waiting place. Salim's card names both positions. Mara says she will do the larger batch later; the group has completed a measured placement, not a baking. The staff marker stays at the Flour Door."
  "The three-unit bag is at work and the two-unit bag waits." :pattern "finish the large bag plan with ?thing" :after #("move-large") :group "ending")
 (Beat "ask-door" "ask-door" salim.id
  "Salim says the Flour Door is inside staff space even though the bakery itself is public. His invitation is for this supervised check; after a visitor leaves the flour room, they must ask staff again before entering it. The work and staff marker remain with the bakehouse."
  "Salim limited the invitation to one supervised flour-door visit." :pattern "ask ?thing about the visit" :after #("prepare"))
 (Beat "ask-marker" "ask-marker" salim.id
  "Salim points out the bakehouse Flour Door marker. As steward he may shift it, but it identifies this place and is not a label for either bag. The group leaves it where it belongs and uses a separate card for the chosen placement."
  "Salim retained the staff location marker at the flour door." :pattern "ask ?thing about the marker" :after #("prepare"))
 (Beat "ask-zero" "ask-zero" elin.id
  "Elin says the scale read zero while empty before Mara placed a bag on it. That is useful for the comparison, but does not tell them either bag's amount. She will read the first bag when it is on the scale, then read the second separately."
  "Elin distinguished an empty scale reading from a bag reading." :pattern "ask ?thing about zero" :after #("prepare"))
 (Beat "ask-labels" "ask-labels" elin.id
  "Elin says the rubbed labels do not give her enough information to tell the amounts. She will use the two separate scale readings before naming the bag for Mara. Salim agrees that a hard-to-read mark is not evidence of a particular amount."
  "Elin explained why the labels alone cannot settle the choice." :pattern "ask ?thing about the labels" :after #("check-labels"))
 (Beat "ask-work" "ask-work" mara.id
  "Mara explains that the smaller job can use the two-unit bag, while the larger batch calls for the three-unit bag. She has not chosen which work to start merely by describing both. Either bag can remain sealed at the waiting place while she moves the other to work."
  "Mara described two possible jobs without choosing one yet." :pattern "ask ?thing about the work" :after #("compare")))
 :rooms [road.id bakery.id door.id] :cast {salim.id road.id mara.id road.id elin.id road.id}
 :props {marker.id None small None large None waiting None scale None low None high None pointer None work None card None}
 :local {small (Entity "feature" "the small sealed flour bag" #("small bag") "The first sealed bag for the check.") large (Entity "feature" "the large sealed flour bag" #("large bag") "The second sealed bag for the check.") waiting (Entity "feature" "the flour waiting place" #("waiting place") "The place where the bags wait before a choice.") scale (Entity "feature" "the flour check scale" #("scale") "A scale that can hold one sealed bag at a time.") low (Entity "feature" "the two-unit scale mark" #("two mark") "The two-unit reading on the scale.") high (Entity "feature" "the three-unit scale mark" #("three mark") "The three-unit reading on the scale.") pointer (Entity "feature" "the scale pointer" #("pointer") "The pointer that shows the current scale reading.") work (Entity "feature" "the flour work place" #("work place") "The place for the bag Mara selects.") card (Entity "feature" "Salim's flour choice card" #("card" "note") "A card for the actual measured placement.")}
 :fixtures [marker.id small large waiting scale low high pointer work card] :open-holders {waiting "on" scale "on" low "on" high "on" work "on"} :aliases {salim.id #("salim") mara.id #("mara") elin.id #("elin")}
 :answers {"what did they weigh" weigh-answer "where are the flour bags" result-answer "was flour used" scope-answer} :village v))
(defclass FlourBags [story-type]
 (defn before-travel [self room]
  (when (= room door.id)
   (when (not (in "invite" self.story)) (raise (RuleError "Salim must invite you for the supervised flour-door check first.")))
   (when (in door.id self.visited) (raise (RuleError "That supervised flour-door visit has ended; the staff door is closed to this visitor."))))
  (.before-travel (super) room))
 (defn beat-blocker [self beat]
  (or (when (and (= beat.id "weigh-large") (not (in "weigh-small" self.story))) "First weigh the first bag with Mara before checking the second.")
      (.beat-blocker (super) beat)))
 (defn play-beat [self beat]
  (cond (and (= beat.id "ask-zero") (in "weigh-large" self.story)) (.play-beat (super) (beat._replace :reply "Elin says the scale read zero while empty before the separate checks. The first bag then read two and the second read three." :reason "Elin distinguished the empty scale from both completed readings."))
        (and (= beat.id "ask-labels") (in "weigh-large" self.story)) (.play-beat (super) (beat._replace :reply "Elin says the rubbed labels alone were unclear. The separate scale checks showed two for the first bag and three for the second." :reason "Elin distinguished the unclear labels from both completed readings."))
        (and (= beat.id "ask-labels") (in "weigh-small" self.story)) (.play-beat (super) (beat._replace :reply "Elin says the rubbed labels alone were unclear. The first bag has now read two; the second still needs its own check." :reason "Elin distinguished the first reading from the unchecked second bag."))
        (and (= beat.id "ask-zero") (in "weigh-small" self.story)) (.play-beat (super) (beat._replace :reply "Elin says the scale read zero while empty before either bag. The first bag then read two; a later reading must come from its own check." :reason "Elin distinguished the earlier zero from the actual first reading."))
        (and (= beat.id "ask-work") (in "choose-small" self.story)) (.play-beat (super) (beat._replace :reply "Mara chose the smaller job. Check the bag positions to see whether she has moved the two-unit bag yet; neither bag has been opened." :reason "Mara confirmed the smaller work plan and actual bag positions."))
        (and (= beat.id "ask-work") (in "choose-large" self.story)) (.play-beat (super) (beat._replace :reply "Mara chose the larger batch. Check the bag positions to see whether she has moved the three-unit bag yet; neither bag has been opened." :reason "Mara confirmed the larger work plan and actual bag positions."))
        True (.play-beat (super) beat)))
 (defn description [self item]
  (cond (= item work) (cond (in "move-small" self.story) "The work place holds the sealed two-unit bag."
                            (in "move-large" self.story) "The work place holds the sealed three-unit bag."
                            True "The work place is empty, ready for a selected bag.")
        (= item waiting) (cond (in "move-small" self.story) "The sealed three-unit bag remains at the waiting place."
                               (in "move-large" self.story) "The sealed two-unit bag remains at the waiting place."
                               True "This is the waiting place for the sealed bags.")
        (= item small) (cond (in "move-small" self.story) "The sealed two-unit bag is at the work place."
                             (in "weigh-small" self.story) "This sealed bag read two units on the scale."
                             True "The first sealed bag for the check.")
        (= item large) (cond (in "move-large" self.story) "The sealed three-unit bag is at the work place."
                             (in "weigh-large" self.story) "This sealed bag read three units on the scale."
                             True "The second sealed bag for the check.")
        (= item card)
   (cond (in "move-small" self.story) "Salim's card says the two-unit bag is at work and the three-unit bag waits."
         (in "move-large" self.story) "Salim's card says the three-unit bag is at work and the two-unit bag waits."
         True "Salim's card is ready for the measured placement.")
        True (.description (super) item))))
(setv story-type FlourBags entry-room road.id anchor-facts #("mill-bakehouse-flour-door" "mill-bakehouse-flour-door-location-marker" "mill-bakehouse" "miller-row" "salim-dari" "mara-venn" "elin-venn")
 walkthroughs {"finish-small" #("ask salim about the flour door" "ask mara about the bags" "ask elin about the scale" "ask salim to invite us inside" "go to mill bakehouse" "go to flour door" "prepare the flour check with mara" "check the bag labels with elin" "weigh the first bag with mara" "weigh the second bag with mara" "clear the scale with salim" "compare the flour plans with mara" "choose the small bag with mara" "move the small bag with mara" "finish the small bag plan with elin")
 "finish-large" #("ask salim about the flour door" "ask mara about the bags" "ask elin about the scale" "ask salim to invite us inside" "go to mill bakehouse" "go to flour door" "prepare the flour check with mara" "check the bag labels with elin" "weigh the first bag with mara" "weigh the second bag with mara" "clear the scale with salim" "compare the flour plans with mara" "choose the large bag with mara" "move the large bag with mara" "finish the large bag plan with elin")})
(setv optional-walkthroughs {"finish-small" #("ask salim about the flour door" "ask mara about the bags" "ask elin about the scale" "ask salim to invite us inside" "go to mill bakehouse" "go to flour door" "prepare the flour check with mara" "ask salim about the visit" "ask salim about the marker" "ask elin about zero" "check the bag labels with elin" "ask elin about the labels" "weigh the first bag with mara" "weigh the second bag with mara" "clear the scale with salim" "compare the flour plans with mara" "ask mara about the work" "choose the small bag with mara" "move the small bag with mara" "finish the small bag plan with elin")})
(when (and (= __name__ "__main__") (in "--play" sys.argv)) (play-connected story-type))
