"Two small parcels cross Primrose Road by an agreed method."
(import sys)
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story play-connected at-item])
(setv v (Village) road (v.fact "primrose-road") meadow (v.fact "low-meadow") rose (v.fact "rose-bend") basin (v.fact "basin-edge") sacha (v.fact "sacha-noel") arno (v.fact "arno-noel") suri (v.fact "suri-noel")
 near "primrose-cross-near" far "primrose-cross-far" near-table "primrose-cross-near-table" far-table "primrose-cross-far-table" cart "primrose-cross-cart" first "primrose-cross-first" second "primrose-cross-second" empty-note "primrose-cross-empty-note" fit-note "primrose-cross-fit-note" cart-note "primrose-cross-cart-note" carry-note "primrose-cross-carry-note")
(assert (= "paved" (get road.fields "surface")))
(assert (= "paved" (road.attribute "walk" "baseline")))
(assert (= "flat" (road.attribute "crossing" "baseline")))
(assert (= "low" (road.attribute "slope" "baseline")))
(assert (in meadow.id (road.targets "joins")))
(assert (in rose.id (road.targets "joins")))
(assert (in basin.id (road.targets "joins")))
(assert (= sacha.id (arno.one "parent")))
(assert (= sacha.id (suri.one "parent")))
(assert (= suri.id (arno.one "sibling")))
(defn test-answer [w] (cond (in "test-load" w.story) "The empty cart crossed and returned at the checked flat crossing; both small parcels then fit securely in it." (in "test-empty" w.story) "The empty cart crossed and returned at the checked flat crossing; the parcels have not yet been loaded." (in "check-crossing" w.story) "The family checked the flat crossing and clear waiting places; the cart has not yet been tried." True "The crossing and cart have not yet been checked."))
(defn plan-answer [w] (cond (in "finish-cart" w.story) "The loaded cart and both parcels reached the far place together." (in "finish-carry" w.story) "Both parcels reached the far table by hand; the empty cart remains at the near place." (in "choose-cart" w.story) "The loaded cart is at the far place; the final parcel check remains." (in "choose-carry" w.story) "The parcels are on the far table and the cart remains near; the final check remains." True "The family has not yet chosen how to move the parcels."))
(defn route-answer [w] (if (in "check-crossing" w.story) "Sacha checked the flat crossing and the near and far waiting places on Primrose Road; the group waits and stops if the way is needed." "The group has not yet checked the crossing and waiting places."))
(setv story-type (connected-story "Across the Flat Crossing" road.id
 "Sacha, Arno and Suri want to move two light closed parcels across Primrose Road for a family activity. The paved street has a flat crossing and a low slope. They can use a small cart or carry the parcels separately, but first Sacha wants to check the actual crossing and try the cart empty."
 "Check the crossing, test the empty cart and actual load, then choose how the parcels reach the far place."
 {"finish-cart" #("finish-cart" "The cart carries both parcels to the far place.") "finish-carry" #("finish-carry" "The parcels are carried to the far table while the cart stays near.")}
 #(
 (Beat "ask-sacha" "ask-sacha" sacha.id
 "Sacha says the two small parcels are closed supplies for a family activity. They need to reach a table across Primrose Road, but the family will not start until the crossing and waiting places are clear. ‘An empty cart test comes before we put either parcel in it,’ Sacha says. ‘If the way is needed, we stop and wait rather than claiming the street for the activity.’"
 "Sacha proposes an empty-cart test and a clear crossing before moving the parcels." :pattern "ask ?thing about the crossing")
 (Beat "ask-arno" "ask-arno" arno.id
 "Arno wants to push the small cart, but he agrees to test it empty first. He asks whether the low slope means the loaded cart will behave exactly as the empty one does. Sacha says no: they can check the load separately and keep a hand on the cart. Arno will wait for Suri and Sacha to agree before moving the real parcels."
 "Arno will test the empty cart and then check the actual load." :after #("ask-sacha") :pattern "ask ?thing about the cart")
 (Beat "ask-suri" "ask-suri" suri.id
 "Suri wants an active part rather than just watching Arno push. She can carry one light parcel if the family chooses to carry them, or check the second parcel in the cart if they choose the cart. She also offers to say whether the far table is clear. Sacha agrees that the two children can choose roles after both methods have been checked."
 "Suri will have an active role in either agreed plan." :after #("ask-arno") :pattern "ask ?thing about her turn")
 (Beat "check-crossing" "check-crossing" sacha.id
 "Sacha checks the flat crossing on Primrose Road and places a near and a far waiting mark, each clear of the walking route. Arno and Suri stand at the near mark while Sacha looks both ways and agrees to stop the activity if a person or car needs the crossing. Two light parcels wait on a near table, and the cart is empty. A far table is ready for a carried load."
 "The flat crossing and clear waiting places are checked; the cart is empty." :after #("ask-suri") :pattern "check the flat crossing with ?thing" :reveal #(#(near road.id) #(far road.id) #(near-table near) #(far-table far) #(cart near) #(first near-table) #(second near-table)))
 (Beat "agree-stop" "agree-stop" suri.id
 "Suri repeats the stop plan: if Sacha says STOP or someone needs the crossing, the group waits at the nearest safe place and does not push the cart into the way. Arno says he will keep a hand on the cart during its test. Sacha checks that both parcels remain on the near table, so the first trial will actually be empty."
 "The family agrees how to stop and confirms the cart is empty for the first trial." :after #("check-crossing") :pattern "agree the crossing stop with ?thing")
 (Beat "test-empty" "test-empty" arno.id
 "With Sacha watching the clear crossing, Arno rolls the empty cart from the near mark over the flat crossing to the far mark and back. Suri watches its wheels and says they reached both sides without catching in this short test. The two parcels remain on the near table. Sacha says an empty trip is useful evidence, but the loaded cart still needs its own check."
 "The empty cart crossed and returned; both parcels stayed on the near table." :after #("agree-stop") :pattern "test the empty cart with ?thing" :reveal #(#(empty-note near-table)))
 (Beat "test-load" "test-load" suri.id
 "Arno and Suri put the two actual light parcels in the cart at the near place. Suri checks that neither projects beyond its edge and that both stay in place when Arno moves the cart a short distance beside the near table. The cart has not crossed with the load yet. Sacha confirms the crossing remains clear and asks the children to compare this plan with carrying before choosing."
 "Both actual parcels fit in the cart during a short local move." :after #("test-empty") :pattern "test the cart load with ?thing" :reveal #(#(first cart) #(second cart) #(fit-note near-table)))
 (Beat "try-carry" "try-carry" arno.id
 "Arno lifts the first parcel from the cart, and Suri lifts the second. Each says their parcel is light enough for the short trip. They set both back in the cart at the near place so the family can still choose either method. Sacha says the children should carry only while the crossing is clear and put the parcels on the far table, not leave them in the walking route."
 "Both children tested lifting one actual parcel and returned them to the cart." :after #("test-load") :pattern "test carrying the parcels with ?thing")
 (Beat "compare-plans" "compare-plans" suri.id
 "Suri compares the two plans. Arno can push the checked cart with both parcels while she checks the load at the far mark. Or each child can carry one parcel to the far table while the cart stays near. Sacha will watch the crossing in either case, and everyone will stop if it is needed. Suri says both plans give her a real job."
 "The cart and hand-carry plans give each child an active role." :after #("try-carry") :pattern "compare the crossing plans with ?thing")
 (Beat "discuss-plan" "discuss-plan" sacha.id
 "Sacha asks the children to choose together. The empty cart crossed in their test, and the actual parcels fit during a short local move; those checks do not guarantee that every cart or load would work. Carrying has its own check: each child lifted one parcel. The crossing and route must remain clear whichever plan they choose."
 "The family can choose the checked cart or carrying the two actual parcels." :after #("compare-plans") :pattern "discuss the crossing plan with ?thing")
 (Beat "choose-cart" "choose-cart" arno.id
 "The children choose the cart. With Sacha watching the clear crossing, Arno pushes it from the near mark to the far mark with both actual parcels inside. Suri walks beside the group and checks that the load remains in place. Sacha writes CART AT FAR PLACE on a note. The family is across, but Suri has not yet made the final parcel check."
 "The loaded cart reaches the far place with both parcels inside." :after #("discuss-plan") :group "choice" :pattern "choose the cart crossing with ?thing" :reveal #(#(cart far) #(arno.id far) #(suri.id far) #(sacha.id far) #(cart-note far)))
 (Beat "finish-cart" "finish-cart" suri.id
 "Suri points to both closed parcels still inside the cart at the far place. Arno confirms the cart stayed under his hand across the checked crossing, and Sacha checks the walking route remains clear. The cart and its load remain at the far mark for the family activity; no delivery to a person or building is claimed."
 "Suri checked both parcels in the cart at the far place." :after #("choose-cart") :group "ending" :pattern "finish the cart crossing with ?thing")
 (Beat "choose-carry" "choose-carry" arno.id
 "The children choose to carry. Arno takes the first parcel and Suri takes the second; with Sacha watching the clear crossing they walk to the far mark and set both on the far table. The now-empty cart remains at the near place. Sacha writes TWO PARCELS ON FAR TABLE on a note. Suri is ready to check both actual parcels."
 "The two parcels reach the far table by hand while the cart stays near." :after #("discuss-plan") :group "choice" :pattern "choose the hand crossing with ?thing" :reveal #(#(first far-table) #(second far-table) #(cart near) #(arno.id far) #(suri.id far) #(sacha.id far) #(carry-note far-table)))
 (Beat "finish-carry" "finish-carry" suri.id
 "Suri points to the two closed parcels on the far table and confirms she carried the second while Arno carried the first. Sacha checks the walking route remains clear and that the empty cart is still at the near mark. The parcels remain at the far table for the family activity; no delivery to a person or building is claimed."
 "Suri checked both carried parcels on the far table." :after #("choose-carry") :group "ending" :pattern "finish the hand crossing with ?thing")
 (Beat "ask-joins" "ask-joins" sacha.id
 "Sacha names the roads that join Primrose Road: Low Meadow, Rose Bend and Basin Edge. The family is using a checked crossing on Primrose Road itself, not claiming to travel to any of those joins. Arno says the street names can help them describe where they are, but they do not prove every crossing has the same shape or is clear at the same time."
 "Primrose Road joins three named roads; this test concerns one local crossing." :after #("ask-sacha") :pattern "ask ?thing about the road joins")
 (Beat "ask-slope" "ask-slope" sacha.id
 "Sacha points to the paved walk and the street's low slope. Arno asks if the slope fact alone can tell them whether the cart will roll safely with a load. Sacha says no: they need the actual crossing, cart and parcels, and they must watch the route. The flat crossing is a useful local fact, not a promise that a cart will always stay where it is put."
 "The street facts guide a local test but do not replace it." :after #("check-crossing") :pattern "ask ?thing about the slope")
 (Beat "ask-empty" "ask-empty" arno.id
 "Arno recalls the empty-cart test: he rolled it from near to far and back while Sacha watched and Suri saw the wheels clear the flat crossing. The parcels were on the near table during that trial. He says the result did not establish what would happen with a load. Suri then checked the actual parcels in the cart before the family decided."
 "The first trial used an empty cart and no parcel movement." :after #("test-empty") :pattern "ask ?thing about the empty test")
 (Beat "ask-load" "ask-load" suri.id
 "Suri describes the load test: both small parcels fit within the cart and stayed in place during the short movement at the near table. She says that test did not yet take the loaded cart across the road. Arno agrees to keep a hand on it if the family chooses that plan. Sacha will watch the crossing for either plan."
 "The local load check did not itself cross the road." :after #("test-load") :pattern "ask ?thing about the load test")
 (Beat "ask-carry" "ask-carry" arno.id
 "Arno recalls lifting the first parcel while Suri lifted the second. Both were light enough for the short hand-carry test, and they returned the actual parcels to the cart while comparing the plans. The far table is a place to set them down if they choose carrying. Sacha says the cart can remain at the near mark without blocking the walking route."
 "Each child tested lifting one actual parcel." :after #("try-carry") :pattern "ask ?thing about carrying")
 (Beat "ask-stop" "ask-stop" suri.id
 "Suri repeats that STOP means the family waits when a person or car needs the crossing. Arno will not start a new push merely because he holds the cart, and the children will not leave a parcel in the walking route. Sacha can check again before they continue. The stop rule belongs to either plan, not just the cart test."
 "The family will stop and keep the crossing clear under either plan." :after #("discuss-plan") :pattern "ask ?thing about stopping")
 ) :rooms [road.id] :cast {sacha.id road.id arno.id road.id suri.id road.id} :props {near None far None near-table None far-table None cart None first None second None empty-note None fit-note None cart-note None carry-note None}
 :local {near (Entity "feature" "near crossing place" #("near place") "The checked waiting place on the near side of Primrose Road.") far (Entity "feature" "far crossing place" #("far place") "The checked waiting place on the far side of Primrose Road.") near-table (Entity "feature" "near parcel table" #("near table") "A table where both parcels wait during the empty-cart test.") far-table (Entity "feature" "far parcel table" #("far table") "A clear table for parcels carried across by hand.") cart (Entity "feature" "small parcel cart" #("cart") "A small cart checked empty before the actual parcels are loaded.") first (Entity "item" "first light parcel" #("first parcel") "One closed light parcel for the family activity.") second (Entity "item" "second light parcel" #("second parcel") "The other closed light parcel for the family activity.") empty-note (Entity "item" "empty cart test note" #("empty note") "The empty cart crossed the flat place and returned.") fit-note (Entity "item" "cart load test note" #("fit note") "Both actual parcels fit the cart during a short local movement.") cart-note (Entity "item" "cart crossing note" #("cart note") "CART AT FAR PLACE with both parcels inside.") carry-note (Entity "item" "hand crossing note" #("carry note") "TWO PARCELS ON FAR TABLE; the cart stays near.")}
 :fixtures [near far near-table far-table cart first second empty-note fit-note cart-note carry-note] :open-holders {near "on" far "on" near-table "on" far-table "on" cart "in"} :aliases {sacha.id #("sacha") arno.id #("arno") suri.id #("suri")} :answers {"tests" test-answer "plan" plan-answer "route" route-answer "where is the cart" (fn [w] (at-item w cart)) "where is the first parcel" (fn [w] (at-item w first)) "where is the second parcel" (fn [w] (at-item w second))} :village v))
(setv entry-room road.id anchor-facts #("primrose-road" "low-meadow" "rose-bend" "basin-edge" "sacha-noel" "arno-noel" "suri-noel"))
(setv walkthroughs {"finish-cart" #("ask sacha about the crossing" "ask arno about the cart" "ask suri about her turn" "check the flat crossing with sacha" "agree the crossing stop with suri" "test the empty cart with arno" "test the cart load with suri" "test carrying the parcels with arno" "compare the crossing plans with suri" "discuss the crossing plan with sacha" "choose the cart crossing with arno" "finish the cart crossing with suri") "finish-carry" #("ask sacha about the crossing" "ask arno about the cart" "ask suri about her turn" "check the flat crossing with sacha" "agree the crossing stop with suri" "test the empty cart with arno" "test the cart load with suri" "test carrying the parcels with arno" "compare the crossing plans with suri" "discuss the crossing plan with sacha" "choose the hand crossing with arno" "finish the hand crossing with suri")})
(setv optional-walkthroughs {"finish-carry" #("ask sacha about the crossing" "ask sacha about the road joins" "ask arno about the cart" "ask suri about her turn" "check the flat crossing with sacha" "ask sacha about the slope" "agree the crossing stop with suri" "test the empty cart with arno" "ask arno about the empty test" "test the cart load with suri" "ask suri about the load test" "test carrying the parcels with arno" "ask arno about carrying" "compare the crossing plans with suri" "discuss the crossing plan with sacha" "ask suri about stopping" "choose the hand crossing with arno" "finish the hand crossing with suri")})
(when (and (= __name__ "__main__") (in "--play" sys.argv)) (play-connected story-type))
