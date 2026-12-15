"Zo changes a carrying plan after Suri explains what she needs."
(import sys)
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story play-connected at-item])
(setv v (Village) zo (v.fact "zo-webb") bag (v.fact "zo-webb-cloth-bag") home (v.fact "primrose-25-violet-row") road (v.one home.id "street") suri (v.fact "suri-noel") sacha (v.fact "sacha-noel") satchel (v.fact "suri-noel-satchel") suri-home (v.one suri.id "home")
 card "zo-bag-picture" flower "zo-bag-flower" table "zo-bag-table" bag-place "zo-bag-open-place" satchel-place "zo-bag-satchel-place" bag-note "zo-bag-open-note" own-note "zo-bag-own-note" test-note "zo-bag-test-note")
(assert (= zo.id (bag.one "owner")))
(assert (= home.id (bag.one "kept-at")))
(assert (bag.allowed? "take" zo.id))
(assert (bag.allowed? "lend" zo.id))
(assert (not (bag.allowed? "take" suri.id)))
(assert (= suri.id (satchel.one "owner")))
(assert (= suri-home.id (satchel.one "kept-at")))
(assert (satchel.allowed? "take" suri.id))
(assert (= sacha.id (suri.one "parent")))
(assert (= "family" (get home.fields "access")))
(assert (= "family" (get suri-home.fields "access")))
(defn need-answer [w] (cond (in "ask-suri" w.story) "Suri wants to show her own drawing again and reach it herself; she has not asked Zo to keep it out of reach." True "Zo has not yet asked Suri what she wants for her drawing."))
(defn test-answer [w] (cond (in "test-satchel" w.story) "Suri reached the actual drawing from Zo's open bag and from her own satchel in the checked positions." (in "test-bag" w.story) "Suri reached the drawing from Zo's open bag; her own satchel has not yet been tested." True "Neither carrying place has yet been tested with Suri's drawing."))
(defn plan-answer [w] (cond (in "finish-bag" w.story) "Suri's drawing waits in Zo's open bag at the checked place; Suri showed it again herself." (in "finish-own" w.story) "Suri's drawing waits in her own satchel at the checked place; she showed it again herself." (in "choose-bag" w.story) "Suri chose Zo's open bag; the final check remains." (in "choose-own" w.story) "Suri chose her own satchel; the final check remains." True "Suri has not yet chosen where her drawing will wait."))
(setv story-type (connected-story "Suri Can Reach It" road.id
 "Zo offers to carry Suri's flower drawing in their cloth bag while the two children visit. Suri says she wants to show it again herself, so Zo asks how she can still reach it. With Sacha nearby, they test Zo's open bag and Suri's own satchel before Suri chooses where her drawing will wait."
 "Hear Suri's preference, test both actual carrying places, and let her take the drawing out from the one she chooses."
 {"finish-bag" #("finish-bag" "Suri retrieves and shows her drawing from Zo's open bag.") "finish-own" #("finish-own" "Suri retrieves and shows her drawing from her own satchel.")}
 #(
 (Beat "ask-zo" "ask-zo" zo.id
 "Zo shows their cloth bag and offers to carry Suri's small flower drawing during the visit. ‘I thought I could put it away until we finish,’ Zo says. Sacha asks whether Suri wants to show it again before then. Zo has not asked yet and agrees to check before putting someone else's drawing into the bag. The bag remains in Zo's hands."
 "Zo offers their own bag but has not yet asked Suri what she wants." :pattern "ask ?thing about the bag" :reveal #(#(bag.id zo.id)))
 (Beat "ask-suri" "ask-suri" suri.id
 "Suri holds her flower drawing and says she wants to show it again herself. She is willing to try Zo's bag if she can reach the drawing without waiting for someone to open it. She can also try her own satchel. Zo changes their plan from putting the drawing away to checking both places with Suri. Sacha offers to stay close while she tries."
 "Suri wants to reach and show her drawing herself; Zo agrees to test that need." :after #("ask-zo") :pattern "ask ?thing about her drawing" :reveal #(#(card suri.id) #(flower card)))
 (Beat "ask-sacha" "ask-sacha" sacha.id
 "Sacha says Suri can decide where her drawing waits after both tests. They will watch the small paper and help only if Suri asks. Zo keeps control of their own bag, and Suri keeps control of her drawing and satchel. Sacha asks them to use a low table clear of the family path so Suri can reach both places without standing in the way."
 "Sacha will watch while the children test both places with permission." :after #("ask-suri") :pattern "ask ?thing about helping")
 (Beat "check-homes" "check-homes" zo.id
 "Zo points to their family home on Violet Row and says the visit can take place outside. Suri brought her own satchel from her family home on Primrose Road. Neither home is open to the visitor. Zo may take or lend their cloth bag, but Suri cannot take it without permission; Suri may take or lend her own satchel. The two children offer their items for a supervised test, not to give away."
 "Each child controls their own bag; both family houses remain closed." :after #("ask-sacha") :pattern "ask ?thing about the bags")
 (Beat "prepare-table" "prepare-table" sacha.id
 "Sacha places a low table at the side of the path, clear of the route. Zo sets their open cloth bag at one marked place, and Suri sets her own satchel at another. Suri's flower drawing stays in her hand. Sacha walks past the table and confirms that a neighbor can still use the path. The bags are separate so Suri can try one and then the other."
 "Two marked bag places are ready on a low table clear of the path." :after #("check-homes") :pattern "prepare the low table with ?thing" :reveal #(#(table road.id) #(bag-place table) #(satchel-place table) #(bag.id bag-place) #(satchel.id satchel-place)))
 (Beat "check-card" "check-card" suri.id
 "Suri shows the actual small drawing: a flower on a card. She says she wants the picture facing up when she takes it out so she can show it without turning the card over. Zo asks before touching it. Suri agrees to put it into each bag herself during the tests. Sacha checks that the card is small enough to fit without folding."
 "Suri wants to take out her actual flower card and show it face up." :after #("prepare-table") :pattern "check the flower card with ?thing")
 (Beat "test-bag" "test-bag" suri.id
 "Zo opens their cloth bag and keeps its mouth open at the low table. Suri puts her actual flower card inside face up, then reaches in and lifts it out herself. She shows the flower to Zo. The card fits without folding. Zo asks whether she had to ask someone else to open the bag; Suri says no, because Zo held it open for this test."
 "Suri independently retrieves the actual card from Zo's open bag." :after #("check-card") :pattern "test the open bag with ?thing" :reveal #(#(test-note table)))
 (Beat "test-satchel" "test-satchel" suri.id
 "Suri opens her own satchel at its marked place, puts the same flower card inside face up, and takes it out again. She shows the flower to Zo. Sacha watches and confirms the card did not fold. Zo says this place works too. Suri holds her drawing while the children compare the two arrangements; neither bag has been chosen for the rest of the visit yet."
 "Suri independently retrieves the same card from her own satchel." :after #("test-bag") :pattern "test the satchel with ?thing")
 (Beat "compare-plans" "compare-plans" zo.id
 "Zo compares what Suri actually did. In Zo's bag, the mouth must remain open at the low table for the same easy reach. In Suri's satchel, she opened it herself at its marked place. Both fit the card without folding. Suri says she wants to choose, and Zo agrees; offering the bag did not give Zo ownership of her picture."
 "Both tested places let Suri take out her drawing herself." :after #("test-satchel") :pattern "compare the bag plans with ?thing")
 (Beat "discuss-choice" "discuss-choice" suri.id
 "Suri points to Zo's open bag and then her own satchel. She says she can use either and wants to choose where the flower waits while they talk. Zo offers to keep their bag open at its checked place if Suri selects it. Sacha agrees to watch the path and asks that the children take the card out again from the actual chosen place before calling the visit ready."
 "Suri can choose either tested place and will take the card out again." :after #("compare-plans") :pattern "discuss the drawing place with ?thing")
 (Beat "choose-bag" "choose-bag" suri.id
 "Suri chooses Zo's open bag. Zo agrees to keep it at the low table with its mouth open for this visit. Suri places her own flower card inside face up. Sacha writes OPEN BAG, SURI CAN REACH on a note beside it. The satchel stays at its own marked place. Suri has not yet repeated the final check."
 "Suri's card waits in Zo's open bag at the checked place." :after #("discuss-choice") :group "choice" :pattern "choose the open bag with ?thing" :reveal #(#(card bag.id) #(bag-note table)))
 (Beat "finish-bag" "finish-bag" suri.id
 "Suri reaches into Zo's open bag, lifts out her own card and shows the flower again. She puts it back face up in the same bag. Zo confirms they will keep the bag open at this place for the visit; Sacha checks the path remains clear. The drawing still belongs to Suri, and Zo's loan of an open place is not a transfer of ownership."
 "Suri showed and returned her card to Zo's open bag herself." :after #("choose-bag") :group "ending" :pattern "finish the open bag plan with ?thing")
 (Beat "choose-own" "choose-own" suri.id
 "Suri chooses her own satchel. She opens it and places her flower card inside face up at its marked place. Zo keeps their cloth bag at the other place without the drawing. Sacha writes SURI'S SATCHEL, SURI CAN REACH on a note beside the table. Suri has not yet repeated the final check."
 "Suri's card waits in her own satchel at the checked place." :after #("discuss-choice") :group "choice" :pattern "choose the satchel with ?thing" :reveal #(#(card satchel.id) #(own-note table)))
 (Beat "finish-own" "finish-own" suri.id
 "Suri opens her own satchel, lifts out her card and shows the flower again. She puts it back face up in the same satchel. Zo sees that their original offer was not needed for this choice and keeps their bag at its separate place. Sacha checks the path remains clear. Both the drawing and the satchel remain Suri's."
 "Suri showed and returned her card to her own satchel herself." :after #("choose-own") :group "ending" :pattern "finish the satchel plan with ?thing")
 (Beat "ask-owner" "ask-owner" zo.id
 "Zo says the cloth bag belongs to them and is kept at their family home. They may take it or offer to lend it, but Suri cannot take it without that agreement. Today Zo offers a place for the drawing, not a gift of the bag. Sacha says Suri's picture remains hers whichever place she chooses. The visitor does not enter either family home."
 "Zo controls their bag and Suri keeps ownership of her drawing." :after #("check-homes") :pattern "ask ?thing about ownership")
 (Beat "ask-satchel" "ask-satchel" suri.id
 "Suri points to her own satchel and opens it at the low table. It belongs to her and was brought from her family home for the visit. She can decide whether to put her drawing inside. Zo does not take the satchel, and Sacha stays nearby while Suri tries the small card. The satchel remains separate from Zo's cloth bag."
 "Suri controls her own satchel and can test it at the table." :after #("prepare-table") :pattern "ask ?thing about the satchel")
 (Beat "ask-picture" "ask-picture" suri.id
 "Suri points to the flower on her actual card. She wants it face up when she takes it out so she can show it again. Zo repeats that they should ask before moving the card and not fold it merely to make it fit. Sacha says the children can compare the two tested places without choosing for Suri."
 "Suri wants her own flower card accessible and unfolded." :after #("check-card") :pattern "ask ?thing about the flower")
 (Beat "ask-bag-test" "ask-bag-test" zo.id
 "Zo recalls the open-bag test: Suri put her card inside, took it out herself and showed the flower. The bag was held open on the low table during that test. Zo says the result does not mean Suri could reach a closed bag placed somewhere else. The open-bag plan uses that same checked arrangement."
 "The open-bag test worked for Suri at the checked table." :after #("test-bag") :pattern "ask ?thing about the bag test")
 (Beat "ask-satchel-test" "ask-satchel-test" sacha.id
 "Sacha recalls that Suri opened her own satchel, put the flower card in and took it out again without folding it. The test used the marked place on this low table. Sacha says the result does not decide for Suri which bag she prefers; both actual tests are information for her choice. Zo agrees to follow her answer."
 "The satchel test worked without folding Suri's card." :after #("test-satchel") :pattern "ask ?thing about the satchel test")
 (Beat "ask-choice" "ask-choice" zo.id
 "Zo says they first expected to put the drawing away in their own bag. After asking Suri, they understand she wants to take it out herself. Zo can offer to hold the bag open or let Suri use her own satchel. Sacha says neither test changes who owns the picture. Suri chooses the place and can show the drawing again from it."
 "Zo's revised offer follows Suri's request for access to her drawing." :after #("discuss-choice") :pattern "ask ?thing about the choice")
 ) :rooms [road.id home.id suri-home.id] :closed [home.id suri-home.id] :cast {zo.id road.id suri.id road.id sacha.id road.id} :props {bag.id home.id satchel.id suri-home.id card None flower None table None bag-place None satchel-place None bag-note None own-note None test-note None}
 :local {card (Entity "feature" "Suri's flower card" #("flower card" "card") "Suri's small drawing of a flower, kept face up for showing.") flower (Entity "item" "Suri's flower drawing" #("flower") "The flower on Suri's card.") table (Entity "feature" "low visit table" #("table") "A low table beside the path for the two bag tests.") bag-place (Entity "feature" "open bag place" #("bag place") "The checked place for Zo's open cloth bag.") satchel-place (Entity "feature" "satchel place" #("satchel place") "The checked place for Suri's own satchel.") bag-note (Entity "item" "open bag plan note" #("bag note") "OPEN BAG, SURI CAN REACH.") own-note (Entity "item" "satchel plan note" #("satchel note") "SURI'S SATCHEL, SURI CAN REACH.") test-note (Entity "item" "bag access test note" #("test note") "Suri retrieved the actual flower card from Zo's open bag.")}
 :fixtures [bag.id satchel.id card flower table bag-place satchel-place bag-note own-note test-note] :open-holders {bag.id "in" satchel.id "in" card "on" table "on" bag-place "on" satchel-place "on"} :aliases {zo.id #("zo") suri.id #("suri") sacha.id #("sacha") bag.id #("zo bag" "cloth bag") satchel.id #("suri satchel")} :answers {"suri's need" need-answer "tests" test-answer "plan" plan-answer "where is the drawing" (fn [w] (at-item w card)) "where is zo's bag" (fn [w] (at-item w bag.id))} :village v))
(setv entry-room road.id anchor-facts #("zo-webb" "zo-webb-cloth-bag" "primrose-25-violet-row" "suri-noel" "suri-noel-satchel" "primrose-21-primrose-road" "sacha-noel" "violet-row"))
(setv walkthroughs {"finish-bag" #("ask zo about the bag" "ask suri about her drawing" "ask sacha about helping" "ask zo about the bags" "prepare the low table with sacha" "check the flower card with suri" "test the open bag with suri" "test the satchel with suri" "compare the bag plans with zo" "discuss the drawing place with suri" "choose the open bag with suri" "finish the open bag plan with suri") "finish-own" #("ask zo about the bag" "ask suri about her drawing" "ask sacha about helping" "ask zo about the bags" "prepare the low table with sacha" "check the flower card with suri" "test the open bag with suri" "test the satchel with suri" "compare the bag plans with zo" "discuss the drawing place with suri" "choose the satchel with suri" "finish the satchel plan with suri")})
(setv optional-walkthroughs {"finish-own" #("ask zo about the bag" "ask suri about her drawing" "ask sacha about helping" "ask zo about the bags" "ask zo about ownership" "prepare the low table with sacha" "ask suri about the satchel" "check the flower card with suri" "ask suri about the flower" "test the open bag with suri" "ask zo about the bag test" "test the satchel with suri" "ask sacha about the satchel test" "compare the bag plans with zo" "discuss the drawing place with suri" "ask zo about the choice" "choose the satchel with suri" "finish the satchel plan with suri")})
(when (and (= __name__ "__main__") (in "--play" sys.argv)) (play-connected story-type))
