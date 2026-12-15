"A short vent plan and a real follow-up."
(import sys)
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story play-connected at-item])
(setv v (Village) house (v.fact "northmere-greenhouse") road (v.one house.id "street") vent (v.fact "northmere-greenhouse-side-vent") marker (v.fact "northmere-greenhouse-side-vent-location-marker") pavel (v.fact "pavel-cruz") bea (v.fact "bea-cruz") celia (v.fact "celia-cruz")
 plant "vent-followup-plant" leaf "vent-followup-leaf" shade "vent-followup-shade" open-place "vent-followup-open" shut-place "vent-followup-shut" panel "vent-followup-panel" clock "vent-followup-time" open-note "vent-followup-open-note" shade-note "vent-followup-shade-note" report "vent-followup-report")
(assert (= "staff" (get house.fields "access")))
(assert (= "staff" (get vent.fields "access")))
(assert (house.allowed? "manage" pavel.id))
(assert (= house.id (marker.one "owner")))
(assert (= vent.id (marker.one "kept-at")))
(assert (marker.allowed? "shift" pavel.id))
(assert (not (marker.allowed? "take" bea.id)))
(assert (in pavel.id (bea.targets "parent")))
(defn observation-answer [w] (cond (in "check-leaf" w.story) "Pavel checked the actual plant: one leaf is turned toward the glass and its pot feels warm on the sunny side." (in "ask-plant" w.story) "Bea noticed the plant by the sunny glass; Pavel has not yet checked the leaf and pot." True "The plant has not yet been checked."))
(defn vent-answer [w] (cond (= (.get w.positions panel) open-place) "Pavel left the Side Vent open a little for the agreed short interval." (= (.get w.positions panel) shut-place) "The Side Vent is shut; Pavel can change it from the staff side." True "The vent position has not yet been checked."))
(defn plan-answer [w] (cond (in "finish-open" w.story) "Pavel opens the vent a little and Bea will return at the agreed time while Celia keeps the follow-up note." (in "finish-shade" w.story) "Pavel keeps the vent shut and uses the checked shade; Bea will return at the agreed time while Celia keeps the follow-up note." (in "choose-open" w.story) "The short vent plan is chosen; the final follow-up check remains." (in "choose-shade" w.story) "The shade plan is chosen; the final follow-up check remains." True "Pavel and Bea have not yet chosen a follow-up plan."))
(setv story-type (connected-story "A Time to Look Again" road.id
 "Bea notices a plant in a sunny spot beside the greenhouse glass and asks Pavel whether the Side Vent should be opened. Pavel manages the staff greenhouse and wants to inspect the actual plant before changing anything. Celia can keep a note of a short follow-up while Bea watches from the public lane."
 "Check the plant and vent, compare two temporary plans, and agree who will look again."
 {"finish-open" #("finish-open" "Pavel opens the vent a little and the group keeps a follow-up time.") "finish-shade" #("finish-shade" "Pavel keeps the vent shut, uses the checked shade, and keeps a follow-up time.")}
 #(
 (Beat "ask-pavel" "ask-pavel" pavel.id
 (+ "Pavel manages the staff greenhouse at " (get house.fields "address") ". The Side Vent is inside and he alone will handle it for this visit. ‘Bea has noticed the sun on a pot,’ he says. ‘Before I change the vent, I will look at that plant and tell you what I find.’ Celia and Bea can watch through the clear glass from the public lane.")
 "Pavel will inspect the plant and handle the staff vent himself." :pattern "ask ?thing about the vent")
 (Beat "ask-bea" "ask-bea" bea.id
 "Bea points through the glass to a plant beside the sunny side. She thinks opening the vent might help, but she cannot tell from outside how the pot feels. ‘Could you check it instead of guessing for me?’ she asks Pavel. He agrees, and Celia offers to write down what he actually sees. Bea stays outside rather than entering the staff room."
 "Bea asks Pavel to check the actual plant before deciding on the vent." :after #("ask-pavel") :pattern "ask ?thing about the plant")
 (Beat "ask-plant" "ask-plant" celia.id
 "Celia looks through the glass with Bea. They can see a leaf turned toward the glass but cannot feel the pot from here. Pavel says he will check the plant and report the leaf and pot separately. Celia prepares a blank note rather than writing that the plant needs a particular change before he has looked. The pot remains in its own place."
 "Bea and Celia noticed the sunny plant; Pavel's closer check remains." :after #("ask-bea") :pattern "ask ?thing about the sunny plant")
 (Beat "check-access" "check-access" pavel.id
 "Pavel points out that the greenhouse and Side Vent are staff spaces. The location marker belongs to the greenhouse and remains on its staff shelf. Pavel may move it for work, but Bea may not take it. He will go inside to check the plant and handle the vent, while Bea, Celia and the visitor remain on the public lane."
 "Pavel handles the staff room; the location marker remains on its shelf." :after #("ask-plant") :pattern "ask ?thing about access")
 (Beat "check-leaf" "check-leaf" pavel.id
 "Pavel goes inside and looks at the actual plant. One leaf is turned toward the glass, and the sunny side of its pot feels warm to his hand. He does not move the plant or claim that a single touch measures how warm it was. He returns outside and reports both observations to Bea and Celia. Celia records LEAF TOWARD GLASS, SUNNY SIDE WARM on a separate card."
 "Pavel observed the leaf direction and felt the warm side of this pot." :after #("check-access") :pattern "check the plant with ?thing" :reveal #(#(plant house.id) #(leaf plant) #(report road.id)))
 (Beat "check-vent" "check-vent" pavel.id
 "Pavel checks the Side Vent from inside: it is shut. He points out the fixed position to Bea through the glass and returns outside. The staff location marker remains on its shelf. Celia records the starting position on their separate note. Pavel says a vent setting is an action they can observe; it is not by itself proof of what will happen to this plant later."
 "The Side Vent is shut at the start of the plan." :after #("check-leaf") :pattern "check the vent with ?thing" :reveal #(#(open-place house.id) #(shut-place house.id) #(panel shut-place)))
 (Beat "agree-time" "agree-time" celia.id
 "Celia offers to keep the follow-up note for a short agreed interval. Bea says she can return with Pavel at the end of that interval and look again through the glass. Pavel can check the pot from inside and report whether anything has changed. They write the time and names on a separate card. A later check is promised, not treated as a result that has already happened."
 "Bea and Pavel agree on a later check; Celia keeps the time card." :after #("check-vent") :pattern "agree the check time with ?thing" :reveal #(#(clock celia.id)))
 (Beat "try-shade" "try-shade" pavel.id
 "Pavel takes a separate small shade inside and holds it beside the sunny side of the pot. Bea can still see the plant through the glass, and the shade does not touch the leaf or close the vent. Celia asks whether the shade itself proves the pot has cooled. Pavel says no; it only shows that this placement fits without touching the plant. He removes it again while they choose."
 "The separate shade fits beside this pot without touching the leaf." :after #("agree-time") :pattern "test the shade with ?thing" :reveal #(#(shade road.id)))
 (Beat "compare-plans" "compare-plans" bea.id
 "Bea compares two temporary plans. Pavel can open the vent a little for the agreed interval, or keep it shut and place the tested shade beside the pot. Both require the same later check by Pavel, with Bea present and Celia keeping the note. Bea asks whether either plan guarantees a change. Pavel says no: they will report what they find at the later time rather than write a result now."
 "Both temporary plans require an actual later check and make no prediction of its result." :after #("try-shade") :pattern "compare the two plans with ?thing")
 (Beat "discuss-plan" "discuss-plan" pavel.id
 "Pavel says he can handle the vent himself or place the tested shade himself. Celia checks that the time card names who will return, not just a time with nobody responsible. Bea says she can attend the later check and wants to know which plan they choose now. Pavel agrees that the note should name the actual setting and keep the initial plant observations separate from the future result."
 "The group can choose a vent or shade plan with the same named follow-up." :after #("compare-plans") :pattern "discuss the follow up with ?thing")
 (Beat "choose-open" "choose-open" pavel.id
 "Pavel chooses to open the Side Vent a little for the agreed interval. He goes into the staff greenhouse, moves the vent panel to the open position, and returns outside. The separate shade remains unused. Celia writes VENT OPEN A LITTLE, CHECK LATER on a note, and Bea repeats who will return. The plant has not yet been checked again."
 "Pavel opens the vent a little and records a later check." :after #("discuss-plan") :group "choice" :pattern "choose the vent plan with ?thing" :reveal #(#(panel open-place) #(open-note road.id)))
 (Beat "finish-open" "finish-open" celia.id
 "Celia reads the note to Bea and Pavel: the vent is open a little, Bea and Pavel will return at the agreed time, and the later plant check is still to come. Pavel confirms the panel is in the open position. The shade stays outside unused, the plant stays in its place, and the location marker remains on the staff shelf. No later result is claimed."
 "The vent is open for the short plan and the named follow-up remains pending." :after #("choose-open") :group "ending" :pattern "finish the vent plan with ?thing")
 (Beat "choose-shade" "choose-shade" pavel.id
 "Pavel chooses to keep the Side Vent shut and use the tested shade. He goes inside, places the shade beside the sunny side of the pot without touching the leaf, checks the panel remains shut, and returns outside. Celia writes VENT SHUT, SHADE BESIDE POT, CHECK LATER on a note. Bea repeats who will return. The plant has not yet been checked again."
 "Pavel keeps the vent shut and places the tested shade beside the pot." :after #("discuss-plan") :group "choice" :pattern "choose the shade plan with ?thing" :reveal #(#(panel shut-place) #(shade plant) #(shade-note road.id)))
 (Beat "finish-shade" "finish-shade" celia.id
 "Celia reads the note to Bea and Pavel: the vent is shut, the shade is beside the pot, and Bea and Pavel will return at the agreed time. Pavel confirms the panel and shade positions through the glass. The leaf remains untouched, the location marker stays on its staff shelf, and the later plant check is still to come. No later result is claimed."
 "The shade is in place with the vent shut and the named follow-up remains pending." :after #("choose-shade") :group "ending" :pattern "finish the shade plan with ?thing")
 (Beat "ask-marker" "ask-marker" pavel.id
 "Pavel names the Side Vent location marker and its staff shelf. It belongs to the greenhouse; he may shift it for work, while Bea cannot take it. Celia asks whether it could hold the follow-up card. Pavel says it identifies the staff place and stays on its shelf. Celia uses a separate card that she can keep outside and read at the later check."
 "The staff location marker stays at the vent; Celia keeps a separate time card." :after #("check-access") :pattern "ask ?thing about the marker")
 (Beat "ask-leaf" "ask-leaf" bea.id
 "Bea repeats Pavel's observation: one leaf was turned toward the glass, and the sunny side of the pot felt warm to him. She says they did not measure how warm it was or prove a cause. Pavel agrees that the same actual plant can be checked again later. The first note preserves what was observed now rather than filling in a future answer."
 "The first plant note records a leaf direction and a touch, not how warm it was reading." :after #("check-leaf") :pattern "ask ?thing about the leaf")
 (Beat "ask-start" "ask-start" pavel.id
 "Pavel describes the starting vent position as shut. He can open it a little from inside if that plan is chosen, or leave it shut if the group uses the shade. The location marker is not the moving panel and remains on its staff shelf. Bea can see the separate panel position through the glass without entering the greenhouse."
 "The initial vent setting was shut; Pavel controls the panel." :after #("check-vent") :pattern "ask ?thing about the starting vent")
 (Beat "ask-time" "ask-time" celia.id
 "Celia reads the agreed time card and names Bea and Pavel as the people who will return. She will keep the card outside so they can find the agreement. Bea says the card does not mean the second observation has already occurred. Pavel agrees to report the actual plant at the later visit, including if he sees no change."
 "The time card names the people and time but does not invent the later result." :after #("agree-time") :pattern "ask ?thing about the time card")
 (Beat "ask-shade" "ask-shade" bea.id
 "Bea describes the shade test: Pavel put the separate shade beside the sunny side of this pot without touching the leaf, and she could still see the plant. The test did not show whether the pot would cool. Pavel removed the shade after the test while they considered the plans. The observation remains about the fit of this shade at this plant."
 "The shade test checked placement and whether Bea could see, not a later change in the plant." :after #("try-shade") :pattern "ask ?thing about the shade test")
 (Beat "ask-followup" "ask-followup" celia.id
 "Celia says the follow-up note should name the chosen vent setting, whether the shade is used, and the time when Bea and Pavel will return. It should not say the plant has improved before anyone looks again. Bea agrees that an unchanged observation would still be useful to report. Pavel will be the one who enters the staff greenhouse for the later check."
 "The follow-up note records a plan rather than a predicted result." :after #("discuss-plan") :pattern "ask ?thing about the note")
 ) :rooms [road.id house.id vent.id] :closed [house.id vent.id] :cast {pavel.id road.id bea.id road.id celia.id road.id} :props {marker.id vent.id plant None leaf None shade None open-place None shut-place None panel None clock None open-note None shade-note None report None}
 :local {plant (Entity "feature" "sunny greenhouse plant" #("plant") "A plant beside the sunny glass, checked by Pavel from the staff side.") leaf (Entity "item" "turned plant leaf" #("leaf") "One leaf Pavel saw turned toward the glass.") shade (Entity "item" "small pot shade" #("shade") "A separate shade tested beside the sunny side of this pot.") open-place (Entity "feature" "open vent position" #("open position") "The place showing the Side Vent open a little.") shut-place (Entity "feature" "shut vent position" #("shut position") "The place showing the Side Vent shut.") panel (Entity "item" "side vent panel" #("vent panel") "The staff vent panel, moved only by Pavel.") clock (Entity "item" "follow up time card" #("time card") "Celia's card naming the later time and the people who will return.") open-note (Entity "item" "open vent note" #("vent note") "VENT OPEN A LITTLE, CHECK LATER.") shade-note (Entity "item" "shade plan note" #("shade note") "VENT SHUT, SHADE BESIDE POT, CHECK LATER.") report (Entity "item" "first plant observation" #("observation card") "LEAF TOWARD GLASS, SUNNY SIDE WARM.")}
 :fixtures [marker.id plant leaf shade open-place shut-place panel clock open-note shade-note report] :open-holders {plant "on" open-place "on" shut-place "on"} :aliases {pavel.id #("pavel") bea.id #("bea") celia.id #("celia") marker.id #("vent marker")} :answers {"observation" observation-answer "vent" vent-answer "plan" plan-answer "where is the panel" (fn [w] (at-item w panel)) "where is the shade" (fn [w] (at-item w shade)) "where is the marker" (fn [w] (at-item w marker.id))} :village v))
(setv entry-room road.id anchor-facts #("northmere-greenhouse" "northmere-greenhouse-side-vent" "northmere-greenhouse-side-vent-location-marker" "pavel-cruz" "bea-cruz" "celia-cruz" "northmere-lane"))
(setv walkthroughs {"finish-open" #("ask pavel about the vent" "ask bea about the plant" "ask celia about the sunny plant" "ask pavel about access" "check the plant with pavel" "check the vent with pavel" "agree the check time with celia" "test the shade with pavel" "compare the two plans with bea" "discuss the follow up with pavel" "choose the vent plan with pavel" "finish the vent plan with celia") "finish-shade" #("ask pavel about the vent" "ask bea about the plant" "ask celia about the sunny plant" "ask pavel about access" "check the plant with pavel" "check the vent with pavel" "agree the check time with celia" "test the shade with pavel" "compare the two plans with bea" "discuss the follow up with pavel" "choose the shade plan with pavel" "finish the shade plan with celia")})
(setv optional-walkthroughs {"finish-shade" #("ask pavel about the vent" "ask bea about the plant" "ask celia about the sunny plant" "ask pavel about access" "ask pavel about the marker" "check the plant with pavel" "ask bea about the leaf" "check the vent with pavel" "ask pavel about the starting vent" "agree the check time with celia" "ask celia about the time card" "test the shade with pavel" "ask bea about the shade test" "compare the two plans with bea" "discuss the follow up with pavel" "ask celia about the note" "choose the shade plan with pavel" "finish the shade plan with celia")})
(when (and (= __name__ "__main__") (in "--play" sys.argv)) (play-connected story-type))
