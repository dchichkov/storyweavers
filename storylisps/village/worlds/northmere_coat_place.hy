"A wet coat finds a place without blocking the shop."
(import sys)
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story play-connected at-item])
(setv v (Village) shop (v.fact "northmere-barber-shop") road (v.one shop.id "street") peg (v.fact "northmere-barber-shop-coat-peg") marker (v.fact "northmere-barber-shop-coat-peg-location-marker") aled (v.fact "aled-pond") luka (v.fact "luka-pond") irma (v.fact "irma-pond")
 coat "coat-place-luka-coat" hook "coat-place-hook" chair "coat-place-chair" tray "coat-place-drip-tray" bag "coat-place-bag" hook-note "coat-place-hook-note" bag-note "coat-place-bag-note" test-note "coat-place-test-note" below "coat-place-below-hook")
(assert (= "public" (get shop.fields "access")))
(assert (= "public" (get peg.fields "access")))
(assert (shop.allowed? "manage" aled.id))
(assert (= shop.id (marker.one "owner")))
(assert (= peg.id (marker.one "kept-at")))
(assert (marker.allowed? "shift" aled.id))
(assert (not (marker.allowed? "take" luka.id)))
(assert (= aled.id (luka.one "parent")))
(assert (= irma.id (aled.one "parent")))
(defn test-answer [w] (cond (in "test-bag" w.story) "The actual coat loop fits the hook with the tray underneath; the coat also fits Luka's separate bag without being folded tightly." (in "test-hook" w.story) "The actual coat loop fits the hook with the tray underneath; the bag has not yet been tested." True "Neither coat place has yet been tested with Luka's coat."))
(defn plan-answer [w] (cond (in "finish-hook" w.story) "Luka's wet coat hangs from its loop at the peg, above the tray; the route is clear." (in "finish-bag" w.story) "Luka's wet coat rests in his separate bag beside the chair; the peg stays free." (in "choose-hook" w.story) "Luka chose the hook and tray; the final path check remains." (in "choose-bag" w.story) "Luka chose his separate bag; the final path check remains." True "Luka has not yet chosen where his coat will wait."))
(defn access-answer [w] "The coat peg is public. Aled manages the shop and can move the location marker for work; Luka cannot take it.")
(setv story-type (connected-story "Luka's Wet Coat" road.id
 "Luka arrives at the public Northmere Barber Shop with a damp coat. He first plans to hang it at the Coat Peg, but notices that water from its edge could reach the walking route. Aled and Irma help him test a tray under the hook and a separate bag beside a chair before he chooses where his own coat will wait."
 "Check the coat and route, test two places, and let Luka choose a clear arrangement."
 {"finish-hook" #("finish-hook" "Luka's coat hangs above a tray at the checked peg.") "finish-bag" #("finish-bag" "Luka's coat waits in his separate bag beside the chair.")}
 #(
 (Beat "ask-aled" "ask-aled" aled.id
 (+ "Aled manages the public shop at " (get shop.fields "address") ". He welcomes Luka and Irma and points to the Coat Peg. ‘You may decide what to do with your own coat,’ he tells Luka. ‘We should keep the route past the peg clear and check where any water might fall.’ The shop's location marker belongs to the shop and remains on its shelf.")
 "Aled offers the public peg and asks Luka to keep the route clear." :pattern "ask ?thing about the coat")
 (Beat "ask-luka" "ask-luka" luka.id
 "Luka says he planned to hang his damp coat by its loop. He notices a drop at the lower edge and changes his mind about hanging it without a check. ‘I can use the peg if a tray fits below, or put it in my own bag by the chair,’ he says. He asks Aled and Irma to help him compare the actual places before moving the coat."
 "Luka wants to test the hook and a bag before choosing." :after #("ask-aled") :pattern "ask ?thing about his coat" :reveal #(#(coat luka.id)))
 (Beat "ask-irma" "ask-irma" irma.id
 "Irma offers to walk past each proposed arrangement while Luka checks his coat. She says she can report whether the route stays clear, but Luka should decide how his own coat is kept. Aled agrees to handle shop items and leave the location marker where it belongs. They will use a separate tray or Luka's own bag, not the marker, to address the damp coat."
 "Irma will check the route; Luka keeps the choice about his coat." :after #("ask-luka") :pattern "ask ?thing about the route")
 (Beat "visit-peg" "visit-peg" aled.id
 "Aled leads Luka and Irma to the public Coat Peg. Its location marker stays on the shop shelf: Aled may move it for shop work, but Luka cannot take it. A separate hook is available for a coat. Aled checks that the customer path passes beside the hook, then brings a shallow tray and a chair for the two tests. Luka keeps his coat in his hands for now."
 "The peg is public, its marker remains on the shelf, and two tests can begin." :after #("ask-irma") :pattern "visit the coat peg with ?thing" :reveal #(#(aled.id peg.id) #(luka.id peg.id) #(irma.id peg.id) #(hook peg.id) #(below peg.id) #(chair peg.id) #(tray peg.id) #(bag peg.id)))
 (Beat "check-path" "check-path" irma.id
 "Irma walks from the shop door past the hook and chair while the two places are empty. She can pass without stepping around either. Aled places the shallow tray below the hook, keeping it beside rather than across the route. Luka agrees to check the coat's actual loop and length before calling the peg plan ready. The separate bag remains by the chair."
 "The hook, tray and chair leave a clear route before the coat is placed." :after #("visit-peg") :pattern "check the path with ?thing" :reveal #(#(tray below) #(bag chair)))
 (Beat "inspect-loop" "inspect-loop" luka.id
 "Luka holds up the loop inside his coat collar. It is attached at both ends and large enough to try on the separate hook. Irma asks whether the loop alone tells them where the damp edge will hang. Luka says no: he wants to place the coat and see whether the tray is under that edge. He keeps hold of the coat while Aled steadies the tray."
 "Luka checks his actual coat loop and will also check its lower edge." :after #("check-path") :pattern "inspect the coat loop with ?thing")
 (Beat "test-hook" "test-hook" luka.id
 "Luka places his coat loop on the hook while Aled holds the tray steady below. The loop fits, and the coat's damp lower edge hangs over the tray rather than over the walking route. Irma walks past again without touching the coat. Luka lifts the coat down and holds it while they try the bag. The test shows this coat fits here; it does not establish that every coat would."
 "The actual coat loop fits the hook and its damp edge hangs over the tray." :after #("inspect-loop") :pattern "test the hook with ?thing" :reveal #(#(test-note peg.id)))
 (Beat "test-bag" "test-bag" luka.id
 "Luka opens his separate bag beside the chair and puts the coat inside loosely, without pressing it tightly. It fits, and Irma walks past without moving the chair or bag. Luka lifts the coat out again so he can still choose either arrangement. Aled says the bag belongs to Luka and need not be left at the shop if he prefers the peg."
 "The actual coat fits Luka's separate bag and the route stays clear." :after #("test-hook") :pattern "test the bag with ?thing")
 (Beat "compare-plans" "compare-plans" irma.id
 "Irma compares the tests. At the hook the coat hangs above the tray, with the route beside it clear. In Luka's bag it waits beside the chair, leaving the hook free. Luka says he can use either and wants to decide where he will find his coat after the visit. Aled agrees not to move it to a different place without telling him."
 "Both tested places fit Luka's coat and leave a clear route." :after #("test-bag") :pattern "compare the coat places with ?thing")
 (Beat "discuss-choice" "discuss-choice" luka.id
 "Luka weighs the two plans. Hanging leaves the coat open above the tray; the bag keeps it beside his chair and leaves the hook available. Irma will walk the chosen route one more time. Aled says he will tell Luka if the arrangement must change for another customer. Luka chooses the place for his own coat."
 "Luka can choose either tested arrangement and get a final route check." :after #("compare-plans") :pattern "discuss the coat plan with ?thing")
 (Beat "choose-hook" "choose-hook" luka.id
 "Luka chooses the hook. He hangs his coat by its loop above the shallow tray and checks the damp edge is still over it. Aled leaves a HOOK ABOVE TRAY note beside the peg; the separate bag stays by the chair. Irma is ready to walk the route once more. The coat has not been moved without Luka's agreement."
 "Luka hangs his coat above the tray at the checked hook." :after #("discuss-choice") :group "choice" :pattern "choose the coat hook with ?thing" :reveal #(#(coat hook) #(hook-note peg.id)))
 (Beat "finish-hook" "finish-hook" irma.id
 "Irma walks past the actual hanging coat and tray without stepping into either. Luka checks that his coat loop is still on the hook and its damp edge is over the tray. Aled confirms the shop marker remains on its shelf. The coat will wait there during Luka's visit, and Aled will tell him if another customer needs the space."
 "Luka's coat hangs above the tray and Irma confirms the route is clear." :after #("choose-hook") :group "ending" :pattern "finish the hook plan with ?thing")
 (Beat "choose-bag" "choose-bag" luka.id
 "Luka chooses his separate bag. He places the coat loosely inside and sets the bag beside his chair, leaving the hook free. Aled moves the unused tray beside the peg and writes COAT IN LUKA'S BAG on a note. Irma is ready to walk the route once more. Luka knows where his coat is and can lift the bag himself."
 "Luka's coat is in his bag beside the chair; the hook is free." :after #("discuss-choice") :group "choice" :pattern "choose the coat bag with ?thing" :reveal #(#(coat bag) #(bag-note peg.id) #(tray peg.id)))
 (Beat "finish-bag" "finish-bag" irma.id
 "Irma walks past the actual bag and chair without needing to move either. Luka opens the bag enough to see his coat and confirms he can lift it himself. Aled checks the hook is free and the shop marker remains on its shelf. The coat will wait in the bag during Luka's visit, and Aled will tell him if the arrangement must change."
 "Luka's coat waits in his bag and Irma confirms the route is clear." :after #("choose-bag") :group "ending" :pattern "finish the bag plan with ?thing")
 (Beat "ask-marker" "ask-marker" aled.id
 "Aled points out the Coat Peg location marker on its shop shelf. It identifies the place and belongs to the barber shop. Aled may shift it for his work, but Luka cannot take it. Irma asks whether the marker could be used under the damp coat. Aled says the separate tray is for that check; the marker stays where people can find it."
 "The shop marker remains at the peg and is not used as a drip tray." :after #("visit-peg") :pattern "ask ?thing about the marker")
 (Beat "ask-loop" "ask-loop" luka.id
 "Luka describes his coat loop: it is attached at both ends, and he can place it on or lift it off the separate hook himself. Irma says the loop check alone does not show where the wet edge will fall. Luka agrees to inspect the lower edge during the actual hook test and again if he chooses that plan. The coat remains his to handle."
 "The attached coat loop needs an actual hook and edge check." :after #("inspect-loop") :pattern "ask ?thing about the loop")
 (Beat "ask-hook" "ask-hook" aled.id
 "Aled describes the hook test: Luka's loop fit, and the coat's damp lower edge hung above the separate tray. Irma could walk past during that short check. Aled says those observations are about Luka's coat and this place, not every coat. The route and tray matter during any final check of the hook arrangement."
 "The hook test fit this coat and put its damp edge over the tray." :after #("test-hook") :pattern "ask ?thing about the hook test")
 (Beat "ask-bag" "ask-bag" luka.id
 "Luka describes the bag test: his coat fit loosely, and Irma could pass the chair while the bag was beside it. He can lift the bag without asking someone else to handle his coat. Aled says the empty hook would remain available if Luka chooses this plan. The test is about this bag and coat, not a promise that any bag would fit."
 "The bag test fit this coat and left the route clear." :after #("test-bag") :pattern "ask ?thing about the bag test")
 (Beat "ask-water" "ask-water" irma.id
 "Irma points to the damp edge Luka noticed before the tests. A tray below the hook catches any water from that edge, while the bag plan keeps the coat inside Luka's own bag. She does not claim the coat has already dried or that a short test proves no more water will fall. Aled agrees to check the actual final arrangement before Luka settles."
 "The plans address the damp edge without claiming the coat is dry." :after #("compare-plans") :pattern "ask ?thing about the damp edge")
 (Beat "ask-choice" "ask-choice" aled.id
 "Aled repeats Luka's two options: coat on the hook above the tray, or coat in Luka's bag beside the chair. The first uses the peg; the second leaves it free. Irma will walk the route after Luka chooses, and Aled will tell him before changing the arrangement. Luka says he has enough information from the actual tests to decide."
 "The chosen place will be checked and Aled will tell Luka before moving the coat." :after #("discuss-choice") :pattern "ask ?thing about the choice")
 ) :rooms [road.id shop.id peg.id] :cast {aled.id road.id luka.id road.id irma.id road.id} :props {marker.id peg.id coat None hook None chair None tray None bag None hook-note None bag-note None test-note None below None}
 :local {coat (Entity "item" "Luka's damp coat" #("coat") "Luka's damp coat, with an attached loop at the collar.") hook (Entity "feature" "separate coat hook" #("hook") "A coat hook beside the shop's location marker.") chair (Entity "feature" "coat waiting chair" #("chair") "A chair with room beside it for Luka's separate bag.") below (Entity "feature" "place below the coat hook" #("below hook") "The place below the coat hook for the separate drip tray.") tray (Entity "feature" "shallow drip tray" #("tray") "A shallow tray that fits below Luka's hanging coat.") bag (Entity "feature" "Luka's coat bag" #("bag") "Luka's separate bag, large enough for his coat to rest loosely.") hook-note (Entity "item" "hook plan note" #("hook note") "HOOK ABOVE TRAY: keep the walking route clear.") bag-note (Entity "item" "bag plan note" #("bag note") "COAT IN LUKA'S BAG beside the chair.") test-note (Entity "item" "coat test note" #("test note") "The coat loop fit the hook and its damp edge hung above the tray.")}
 :fixtures [marker.id coat hook chair tray bag hook-note bag-note test-note below] :open-holders {hook "on" below "on" chair "on" tray "on" bag "in"} :aliases {aled.id #("aled") luka.id #("luka") irma.id #("irma") marker.id #("marker")} :answers {"tests" test-answer "plan" plan-answer "access" access-answer "where is the coat" (fn [w] (at-item w coat)) "where is the marker" (fn [w] (at-item w marker.id))} :village v))
(setv entry-room road.id anchor-facts #("northmere-barber-shop" "northmere-barber-shop-coat-peg" "northmere-barber-shop-coat-peg-location-marker" "aled-pond" "luka-pond" "irma-pond" "northmere-lane"))
(setv walkthroughs {"finish-hook" #("ask aled about the coat" "ask luka about his coat" "ask irma about the route" "visit the coat peg with aled" "go to northmere barber shop" "go to coat peg" "check the path with irma" "inspect the coat loop with luka" "test the hook with luka" "test the bag with luka" "compare the coat places with irma" "discuss the coat plan with luka" "choose the coat hook with luka" "finish the hook plan with irma") "finish-bag" #("ask aled about the coat" "ask luka about his coat" "ask irma about the route" "visit the coat peg with aled" "go to northmere barber shop" "go to coat peg" "check the path with irma" "inspect the coat loop with luka" "test the hook with luka" "test the bag with luka" "compare the coat places with irma" "discuss the coat plan with luka" "choose the coat bag with luka" "finish the bag plan with irma")})
(setv optional-walkthroughs {"finish-bag" #("ask aled about the coat" "ask luka about his coat" "ask irma about the route" "visit the coat peg with aled" "go to northmere barber shop" "go to coat peg" "ask aled about the marker" "check the path with irma" "inspect the coat loop with luka" "ask luka about the loop" "test the hook with luka" "ask aled about the hook test" "test the bag with luka" "ask luka about the bag test" "compare the coat places with irma" "ask irma about the damp edge" "discuss the coat plan with luka" "ask aled about the choice" "choose the coat bag with luka" "finish the bag plan with irma")})
(when (and (= __name__ "__main__") (in "--play" sys.argv)) (play-connected story-type))
