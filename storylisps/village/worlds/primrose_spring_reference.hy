"Two small coils are compared without claiming a repair."
(import sys)
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story play-connected at-item])
(setv v (Village) shop (v.fact "violet-watchmaker") road (v.one shop.id "street") place (v.fact "violet-watchmaker-tiny-spring-tray") scoop (v.fact "violet-watchmaker-tiny-spring-tray-sorting-scoop") dian (v.fact "dian-webb") abel (v.fact "abel-nunn") zo (v.fact "zo-webb")
 tray "spring-reference-tray" first "spring-reference-first" second "spring-reference-second" guide "spring-reference-guide" left "spring-reference-left" right "spring-reference-right" match-place "spring-reference-match-place" wait-place "spring-reference-wait-place" match-note "spring-reference-match-note" wait-note "spring-reference-wait-note" compare-note "spring-reference-compare-note" cover "spring-reference-cover")
(assert (= "staff" (get shop.fields "access")))
(assert (= "staff" (get place.fields "access")))
(assert (shop.allowed? "manage" dian.id))
(assert (in abel.id (shop.targets "workers")))
(assert (= dian.id (zo.one "parent")))
(assert (= shop.id (scoop.one "owner")))
(assert (= place.id (scoop.one "kept-at")))
(assert (scoop.allowed? "shift" dian.id))
(assert (not (scoop.allowed? "take" zo.id)))
(defn comparison-answer [w] (cond (in "check-second" w.story) "The first spring matched the reference slot in this resting-length test; the second was too long for it." (in "check-first" w.story) "The first spring matched the reference slot; the second spring has not yet been checked." True "Neither spring has yet been compared with the reference slot."))
(defn result-answer [w] (cond (in "finish-match" w.story) "Dian keeps the first spring beside the reference and the second in its separate place; no watch has been repaired." (in "finish-wait" w.story) "Dian keeps both coils in their separate places with a note to check the actual case later." (in "choose-match" w.story) "Dian chose to keep the first spring beside the reference; the final check remains." (in "choose-wait" w.story) "Dian chose to keep both separate for a later case check; the final check remains." True "Dian has not yet chosen how to keep the coils after the comparison."))
(defn access-answer [w] "The watchmaker and Tiny Spring Tray are staff places. Dian may handle the shop scoop; Zo cannot take it.")
(setv story-type (connected-story "A Match With a Limit" road.id
 "Dian has two small coils at the Violet Watchmaker and a separate reference showing the resting length needed for a later job. Zo wonders which one to call the right spring. Dian says they can compare the actual pieces with the reference, but the customer's case is not here, so a length match alone cannot establish a finished repair."
 "Compare both coils with the actual reference and choose how Dian will keep them for the later case check."
 {"finish-match" #("finish-match" "The matching-length spring waits beside the reference for a later case check.") "finish-wait" #("finish-wait" "Both coils wait separately until the actual case can be checked.")}
 #(
 (Beat "ask-dian" "ask-dian" dian.id
 (+ "Dian manages the staff watchmaker at " (get shop.fields "address") ". She has two small coils and a separate length reference for a later job. ‘I can bring them outside in a covered tray,’ she tells Zo. ‘The customer's case is not here, so we can check the reference but we cannot fit a spring to that case today.’")
 "Dian can compare the actual coils with a reference, but the case is not here." :pattern "ask ?thing about the coils")
 (Beat "ask-zo" "ask-zo" zo.id
 "Zo says the two coils look similar and asks whether the one that fits the reference is automatically the right repair. Dian says a resting-length match is useful evidence, not a complete fit in the case that is not here. Abel agrees to watch the comparison and keep the two places distinct. Zo asks to point to each result rather than take the small pieces."
 "Zo will observe the actual comparison without taking a spring." :after #("ask-dian") :pattern "ask ?thing about the match")
 (Beat "ask-abel" "ask-abel" abel.id
 "Abel works at the watchmaker and offers a separate outside table clear of the door. He can hold the reference steady while Dian handles each spring. Zo says they will describe which end reaches the mark. Dian agrees that neither spring should be stretched or installed during the test; both are being compared at rest with one particular reference."
 "Abel will steady the reference while Dian handles the coils at rest." :after #("ask-zo") :pattern "ask ?thing about the test")
 (Beat "check-access" "check-access" dian.id
 "Dian explains that the shop and Tiny Spring Tray are staff spaces. The sorting scoop belongs to the watchmaker; Dian may shift it for work, but Zo may not take it. She leaves it on its staff shelf and brings a separate covered tray outside. Showing the reference does not open the staff workroom or give visitors permission to take the coils."
 "The staff shop stays closed, and the sorting scoop stays on its shelf." :after #("ask-abel") :pattern "ask ?thing about access")
 (Beat "bring-tray" "bring-tray" dian.id
 "Dian places a separate tray on the outside table and opens its cover while she remains beside it. She sets one spring at the left place and one at the right, then lays the reference between them. Abel checks the table is clear of the walking route. Zo can see both small pieces without entering the staff room or putting a hand over the tray."
 "The actual coils and reference are at separate outside tray places under Dian's care." :after #("check-access") :pattern "bring the spring tray with ?thing" :reveal #(#(tray road.id) #(left tray) #(right tray) #(first left) #(second right) #(guide tray)))
 (Beat "inspect-guide" "inspect-guide" zo.id
 "Zo looks at the reference while Abel holds it steady. Its short slot has a start edge and an end mark; it records one resting length for the later job. Zo asks if it is the customer's case. Dian says no: it is a separate reference, so a match here still needs a check against the real case. The coils remain at their own places."
 "The separate reference gives one resting length, not a complete case fit." :after #("bring-tray") :pattern "inspect the length guide with ?thing")
 (Beat "check-first" "check-first" dian.id
 "Dian places the first spring at rest in the reference slot without stretching it. Zo points to the start edge and the end mark; this spring reaches the mark without going past it. Abel confirms the same view. Dian returns the spring to its left place. The second spring has not yet been checked, and no one calls either one installed."
 "The first spring matches the reference slot at rest." :after #("inspect-guide") :pattern "check the first spring with ?thing")
 (Beat "check-second" "check-second" dian.id
 "Dian places the second spring at rest beside the same start edge. Its far end goes past the reference mark. Zo points to the extra length, and Abel confirms it. Dian returns it to the right place without bending it. The first spring matched this reference; the second did not. The case that is not here still needs its own fit check before any repair claim."
 "The second spring is longer than the reference slot at rest." :after #("check-first") :pattern "check the second spring with ?thing" :reveal #(#(compare-note tray)))
 (Beat "compare-results" "compare-results" zo.id
 "Zo compares the two observations: the first spring reached the mark, and the second went past it. They ask whether the first is now shown to work in the customer's case. Dian says no; they only know it matched this resting-length reference. Abel agrees to keep the two actual coils separate so the useful comparison is not lost before the later case check."
 "The first length matches the reference, but no case fit has been shown." :after #("check-second") :pattern "compare the spring results with ?thing")
 (Beat "discuss-plan" "discuss-plan" dian.id
 "Dian offers two ways to keep the work. She can place the first spring beside the reference with a MATCHED LENGTH, CASE NOT CHECKED note, leaving the second in its own place. Or she can keep both in their original separate places with a note to check the actual case later. Zo says both avoid calling a length test a repair. Abel can close the tray after the final check."
 "Dian can keep the length match by the guide or preserve both original places." :after #("compare-results") :pattern "discuss the spring plan with ?thing")
 (Beat "choose-match" "choose-match" dian.id
 "Dian chooses to keep the first spring beside the reference for the later case check. She moves only that spring to the marked reference place and leaves the second at its right place. Zo reads a separate MATCHED LENGTH, CASE NOT CHECKED note. Abel checks the note does not say the spring has been installed. The actual pieces remain under Dian's care."
 "The first spring is beside the reference, with the case check still pending." :after #("discuss-plan") :group "choice" :pattern "choose the reference place with ?thing" :reveal #(#(match-place tray) #(first match-place) #(match-note tray)))
 (Beat "finish-match" "finish-match" zo.id
 "Zo points to the first spring beside the reference and reads MATCHED LENGTH, CASE NOT CHECKED. Dian confirms it is the spring that reached the mark in their test. Abel checks the second spring is still at its separate right place, then puts a clear cover over the tray for later staff work. No watch has been opened or repaired during this visit."
 "The length match is kept beside the guide without claiming a case fit." :after #("choose-match") :group "ending" :pattern "finish the reference plan with ?thing" :reveal #(#(cover tray)))
 (Beat "choose-wait" "choose-wait" dian.id
 "Dian chooses to keep both coils in their original separate places until the customer's case is available. She writes BOTH KEPT APART, CHECK CASE LATER on a note. Zo points to each spring and confirms the first was the length match and the second was longer. Abel will close the tray without moving either piece to the reference place."
 "Both coils stay in their separate original places for a later case check." :after #("discuss-plan") :group "choice" :pattern "choose to keep both apart with ?thing" :reveal #(#(wait-note tray) #(wait-place tray)))
 (Beat "finish-wait" "finish-wait" zo.id
 "Zo reads BOTH KEPT APART, CHECK CASE LATER and points to the actual left and right coils. Dian confirms that the first matched the reference length and that the case is still not here. Abel puts a clear cover over the tray for later staff work. The two coils remain separate, and no one claims that either has been installed or that a watch has been repaired."
 "Both coils remain separate with a note for the later case check." :after #("choose-wait") :group "ending" :pattern "finish the separate coils with ?thing" :reveal #(#(cover tray)))
 (Beat "ask-scoop" "ask-scoop" dian.id
 "Dian names the shop's Tiny Spring Tray sorting scoop and its staff shelf. She may move it for work, but Zo cannot take it. The group is looking at two coils on a separate tray today, so the scoop stays at its proper place. Abel says they do not need to borrow a shop tool to point at the start and end of the reference."
 "The staff sorting scoop remains on its shelf." :after #("check-access") :pattern "ask ?thing about the scoop")
 (Beat "ask-reference" "ask-reference" zo.id
 "Zo describes the reference as a short slot with a start edge and an end mark. It records a resting length for this job; it is not the customer's actual case. Dian agrees that a spring can match the slot and still need other checks before it is used. Abel holds the reference steady and leaves both coils at rest."
 "The guide tests one resting length, not every part of a repair." :after #("inspect-guide") :pattern "ask ?thing about the reference")
 (Beat "ask-first" "ask-first" dian.id
 "Dian recalls the first comparison: the spring reached the reference end mark while resting at the start edge. That is a match to this slot, not proof it fits a case that is not here. Zo could point to the spring without taking it, and Abel kept the reference steady during that test. The result can be recorded whether Dian keeps the spring beside the guide or leaves it in its original place."
 "The first spring matched this reference length in the test." :after #("check-first") :pattern "ask ?thing about the first test")
 (Beat "ask-second" "ask-second" zo.id
 "Zo recalls the second comparison: the spring went past the reference end mark while resting at the same start edge. It was not bent or cut to make it fit. Dian says a different length does not make it useless for every job; it simply failed this one reference comparison. Abel keeps the two pieces distinct."
 "The second spring exceeded this reference length in the test." :after #("check-second") :pattern "ask ?thing about the second test")
 (Beat "ask-case" "ask-case" abel.id
 "Abel says the customer's actual case is not present. The reference helps the group compare a resting length, but they cannot see whether either spring fits the case that is not here or completes a repair. Dian agrees to write CASE NOT CHECKED on a note rather than using the word ready for the whole job. Zo says an honest limit is useful information for the next worker."
 "The case that is not here needs its own later check." :after #("compare-results") :pattern "ask ?thing about the case")
 (Beat "ask-choice" "ask-choice" dian.id
 "Dian compares the two keeping plans. The reference-place plan makes the tested length match easy to find; the separate-place plan leaves both coils where the group started. Either way, a note says the actual case still needs checking. Abel will close the tray after Zo identifies the pieces, and no visitor is asked to carry a spring."
 "Both keeping plans preserve the limit of the reference test." :after #("discuss-plan") :pattern "ask ?thing about the choice")
 ) :rooms [road.id shop.id place.id] :closed [shop.id place.id] :cast {dian.id road.id abel.id road.id zo.id road.id} :props {scoop.id place.id tray None first None second None guide None left None right None match-place None wait-place None match-note None wait-note None compare-note None cover None}
 :local {tray (Entity "feature" "covered spring tray" #("spring tray" "tray") "Dian's separate tray for two small coils and a reference.") first (Entity "item" "first small spring" #("first spring") "The spring compared first with the resting-length reference.") second (Entity "item" "second small spring" #("second spring") "The spring compared second with the same reference.") guide (Entity "feature" "resting length guide" #("length guide" "guide") "A separate slot with a start edge and an end mark.") left (Entity "feature" "left spring place" #("left place") "The initial place for the first spring.") right (Entity "feature" "right spring place" #("right place") "The initial place for the second spring.") match-place (Entity "feature" "reference spring place" #("reference place") "A marked place beside the length guide for the first spring.") wait-place (Entity "feature" "later case place" #("later place") "A place for the note about the case that is not here.") match-note (Entity "item" "length match note" #("match note") "MATCHED LENGTH, CASE NOT CHECKED.") wait-note (Entity "item" "separate coils note" #("wait note") "BOTH KEPT APART, CHECK CASE LATER.") cover (Entity "feature" "clear spring tray cover" #("tray cover") "A clear cover set above the tray after the final check.") compare-note (Entity "item" "spring comparison note" #("comparison note") "The first spring reached the reference mark; the second went past it.")}
 :fixtures [scoop.id tray first second guide left right match-place wait-place match-note wait-note compare-note cover] :open-holders {tray "on" left "on" right "on" match-place "on" wait-place "on" guide "on"} :aliases {dian.id #("dian") abel.id #("abel") zo.id #("zo") scoop.id #("sorting scoop")} :answers {"comparison" comparison-answer "result" result-answer "access" access-answer "where is the first spring" (fn [w] (at-item w first)) "where is the second spring" (fn [w] (at-item w second)) "where is the scoop" (fn [w] (at-item w scoop.id))} :village v))
(setv entry-room road.id anchor-facts #("violet-watchmaker" "violet-watchmaker-tiny-spring-tray" "violet-watchmaker-tiny-spring-tray-sorting-scoop" "dian-webb" "abel-nunn" "zo-webb" "violet-row"))
(setv walkthroughs {"finish-match" #("ask dian about the coils" "ask zo about the match" "ask abel about the test" "ask dian about access" "bring the spring tray with dian" "inspect the length guide with zo" "check the first spring with dian" "check the second spring with dian" "compare the spring results with zo" "discuss the spring plan with dian" "choose the reference place with dian" "finish the reference plan with zo") "finish-wait" #("ask dian about the coils" "ask zo about the match" "ask abel about the test" "ask dian about access" "bring the spring tray with dian" "inspect the length guide with zo" "check the first spring with dian" "check the second spring with dian" "compare the spring results with zo" "discuss the spring plan with dian" "choose to keep both apart with dian" "finish the separate coils with zo")})
(setv optional-walkthroughs {"finish-wait" #("ask dian about the coils" "ask zo about the match" "ask abel about the test" "ask dian about access" "ask dian about the scoop" "bring the spring tray with dian" "inspect the length guide with zo" "ask zo about the reference" "check the first spring with dian" "ask dian about the first test" "check the second spring with dian" "ask zo about the second test" "compare the spring results with zo" "ask abel about the case" "discuss the spring plan with dian" "ask dian about the choice" "choose to keep both apart with dian" "finish the separate coils with zo")})
(when (and (= __name__ "__main__") (in "--play" sys.argv)) (play-connected story-type))
