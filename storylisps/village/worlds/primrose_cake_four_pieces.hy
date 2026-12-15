"Four Pieces or One Cake"
(import sys)
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story play-connected])
(setv v (Village) nook (v.fact "primrose-cake-shop-delivery-nook") shop (v.one nook.id "building") sacha (v.one shop.id "stewards") tari (v.fact "tari-day") farah (v.fact "farah-bakr") street (v.one shop.id "street") marker (v.fact "primrose-cake-shop-delivery-nook-location-marker") cake "cake-share-cake" paper "cake-share-paper" tray "cake-share-tray" first "cake-share-first" second "cake-share-second" third "cake-share-third" fourth "cake-share-fourth" box "cake-share-box" label "cake-share-label" guide "cake-share-guide")
(assert (= "public" (get shop.fields "access") (get nook.fields "access")))
(assert (shop.allowed? "manage" sacha.id))
(assert (in tari.id (shop.targets "workers")))
(assert (= nook.id (get (v.initial-placement marker.id) 0)))
(defn result-answer [w] (cond (in "finish-four" w.story) "Farah received the cake cut into four equal-size pieces, with a note saying it was cut here." (in "finish-whole" w.story) "Farah received the whole uncut cake in its box, to share later." True "Farah has not yet received the cake."))
(defn test-answer [w] (if (in "test-fold" w.story) "A separate rectangle folded in half in each direction gave four equal-size spaces and showed the two middle lines." "The paper guide has not yet been folded and checked."))
(defn choice-answer [w] (cond (in "cut-cake" w.story) "Sacha cut the cake across both middle lines after Farah agreed." (in "box-whole" w.story) "The cake stayed whole; no cut was made at the shop." True "Farah has not yet chosen whether Sacha should cut the cake."))
(setv story-type (connected-story "Four Pieces or One Cake" shop.id
 "Farah is collecting a rectangular cake from Primrose Cake Shop for four people. She can ask Sacha to cut it into four equal-size pieces now, or keep it whole to share at the gathering. Tari offers a paper test so Farah can see the proposed cuts before deciding what happens to the cake."
 "Test the two middle lines on paper, then help Farah choose and receive the cake."
 {"finish-four" #("finish-four" "Farah receives the cake as four equal-size pieces.") "finish-whole" #("finish-whole" "Farah receives the whole uncut cake.")}
 #((Beat "ask-farah" "ask-farah" farah.id
   "Farah says four people are waiting for the cake. ‘If it's cut here, each person can take a piece. If I keep it whole, we can decide together at the gathering,’ she says. She wants to see the proposed cut before anyone cuts it. The cake is hers to collect; she has not yet given permission for a cut."
   "Farah wants to compare four pieces with keeping the cake whole." :pattern "ask ?thing about the cake" :reveal #(#(cake tray) #(tray nook.id) #(paper tari.id) #(box nook.id) #(label nook.id) #(guide nook.id)))
   (Beat "ask-sacha" "ask-sacha" sacha.id
   "Sacha manages the public cake shop and has a rectangular cake ready at the Delivery Nook. The cake has even thickness for this planned cut. Sacha will use a clean tool if Farah asks for four pieces; otherwise the cake stays uncut. Tari offers a separate rectangle of paper to try the cut first."
   "Sacha offered either a clean cut after Farah's choice or an uncut cake." :pattern "ask ?thing about the order" :after #("ask-farah"))
   (Beat "ask-tari" "ask-tari" tari.id
   "Tari says a paper rectangle can stand for the top of this cake. It is only a guide: folding paper will not cut or mark the food. Tari can fold it across the middle one way and then the other, open it, and check whether the four spaces match. Farah says she wants to see the unfolded guide."
   "Tari offered a separate folded paper guide for the top of the cake." :pattern "ask ?thing about the guide" :after #("ask-sacha"))
   (Beat "visit-nook" "visit-nook" sacha.id
   "Sacha, Tari and Farah go to the public Delivery Nook with you. The cake waits on its tray; the empty box and paper guide sit separately. The shop's location marker remains at its own place. Sacha keeps the cake untouched while Tari prepares the paper, leaving room for other visitors to pass."
   "The group reached the public nook and kept cake and paper separate." :pattern "visit the delivery nook with ?thing" :after #("ask-tari") :reveal #(#(sacha.id nook.id) #(tari.id nook.id) #(farah.id nook.id) #(paper nook.id)))
   (Beat "check-shape" "check-shape" farah.id
   "Farah checks that the paper is a rectangle like the top of the cake, with the matching sides in the same direction. The paper is a separate test and never touches the cake. Tari explains that a guide with a different shape would not show these same middle lines. The cake is still whole."
   "Farah checked the guide's rectangular shape without touching the cake." :pattern "check the guide shape with ?thing" :after #("visit-nook"))
   (Beat "fold-first" "fold-first" tari.id
   "Tari matches one pair of opposite edges of the paper, folds it across the middle, and presses the fold. Farah opens it to see one line dividing the rectangle in two. Tari does not cut the paper or cake. Sacha asks them to keep track of which edge they matched."
   "Tari folded the paper across one middle line." :pattern "fold the first middle with ?thing" :after #("check-shape"))
   (Beat "test-fold" "test-fold" tari.id
   "Tari matches the other pair of opposite edges and folds across the second middle. When Farah opens the paper, the two fold lines cross and make four equal-size spaces. She folds them together and checks that their edges match. The paper shows where two straight cuts would go; the cake remains uncut."
   "Tari checked that two middle folds make four equal-size paper spaces." :pattern "fold the second middle with ?thing" :after #("fold-first"))
   (Beat "compare-choices" "compare-choices" farah.id
   "Farah compares the guide with the whole cake. Sacha can cut on the two middle lines, making four equal-size pieces now, or box the cake whole for the group to decide later. A cut cannot be undone. Farah asks Sacha to wait until she names the option she wants."
   "Farah compared an immediate four-piece cut with a whole cake for later." :pattern "compare the cake choices with ?thing" :after #("test-fold"))
   (Beat "choose-four" "choose-four" farah.id
   "Farah chooses four pieces and gives Sacha permission to cut. She wants each person to have a piece ready when she arrives. Tari sets the separate paper guide beside the tray so Sacha can see both middle lines without putting the paper onto the food."
   "Farah authorized Sacha to cut the cake into four equal-size pieces." :pattern "choose four pieces with ?thing" :after #("compare-choices") :group "choice")
   (Beat "mark-middle" "mark-middle" sacha.id
   "Sacha looks at the paper guide and identifies the middle of each side of the rectangular cake. Tari points to both crossing lines on the paper; Farah checks that Sacha is using both, not four cuts from one edge. The tool and the food are handled by Sacha."
   "Sacha identified the two middle lines before making a cut." :pattern "check both middle lines with ?thing" :after #("choose-four"))
   (Beat "cut-cake" "cut-cake" sacha.id
   "Sacha uses a clean tool to cut the cake through the first middle, then across the second. The cuts cross and make four equal-size rectangular pieces. Tari counts them on the tray while Farah watches. The pieces stay together on the same tray; the paper guide remains separate and clean of cake."
   "Sacha cut the cake through the two middle lines into four equal-size pieces." :pattern "cut the cake with ?thing" :after #("mark-middle") :reveal #(#(first cake) #(second cake) #(third cake) #(fourth cake)))
   (Beat "check-four" "check-four" farah.id
   "Farah points to each piece in turn: one, two, three, four. Their top faces have matching rectangular size in this even-thickness cake. She does not claim to have weighed them. Sacha closes the box around the tray and writes ‘cut into four’ on a separate label so the collection state is clear."
   "Farah counted four equal-size pieces without claiming a weight check." :pattern "check the four pieces with ?thing" :after #("cut-cake") :reveal #(#(tray box) #(label box)))
   (Beat "finish-four" "finish-four" farah.id
   "Farah receives the box with the tray and four pieces. She will bring them to the gathering, where each person can take one. Sacha keeps the paper guide at the shop. The cake has been cut; Farah has a record of that choice rather than a whole cake."
   "Farah received the four-piece cake in its box." :pattern "finish the four-piece collection with ?thing" :after #("check-four") :group "ending" :reveal #(#(box farah.id) #(tray box)))
   (Beat "choose-whole" "choose-whole" farah.id
   "Farah chooses to keep the cake whole. She wants the four people at the gathering to decide how to share it themselves. Sacha leaves the cutting tool away and does not mark the cake. Tari folds the separate paper guide to keep at the shop."
   "Farah chose an uncut cake for the group to share later." :pattern "choose the whole cake with ?thing" :after #("compare-choices") :group "choice")
   (Beat "box-whole" "box-whole" sacha.id
   "Sacha places the whole cake and its tray in the box, without cutting it. Farah checks the cake is still one piece. Sacha writes ‘whole, not cut’ on the separate label. The paper guide remains at the shop; folding the guide has not changed the food."
   "Sacha boxed the uncut cake with a whole-cake label." :pattern "box the whole cake with ?thing" :after #("choose-whole") :reveal #(#(cake tray) #(tray box) #(label box)))
   (Beat "agree-later" "agree-later" farah.id
   "Farah says she will let the group decide how to share the cake after she arrives. Sacha repeats that there are no prepared portions in the box. Farah agrees not to tell the group it is already cut. She checks the closed box and keeps the label with it."
   "Farah agreed to describe the cake as whole at the gathering." :pattern "agree the later sharing with ?thing" :after #("box-whole"))
   (Beat "finish-whole" "finish-whole" farah.id
   "Farah takes the box with the whole cake and its label to the gathering. Sacha keeps the folded paper guide at the shop. No pieces have been made, and the group still has its choice about sharing. The actual cake remains together on its tray inside the box."
   "Farah received the whole cake and its label in the box." :pattern "finish the whole-cake collection with ?thing" :after #("agree-later") :group "ending" :reveal #(#(box farah.id)))
   (Beat "ask-marker" "ask-marker" sacha.id
   "Sacha points to the Delivery Nook location marker, which belongs to the shop and stays at its place. It does not label Farah's cake or give a cut instruction. The separate paper guide and collection label are for this order, and both can be handled without moving the marker."
   "Sacha kept the shop's nook marker separate from the order materials." :pattern "ask ?thing about the nook marker" :after #("visit-nook"))
   (Beat "ask-person" "ask-person" farah.id
   "Farah says all four people are expected at the gathering, but they have not yet chosen how to divide the cake there. Asking Sacha to cut now would give each a prepared piece. Keeping it whole leaves the later choice open. She is collecting the cake and can decide whether the shop cuts it."
   "Farah explained who will share the cake and who can authorize the cut." :pattern "ask ?thing about the four people" :after #("ask-farah"))
   (Beat "ask-size" "ask-size" tari.id
   "Tari points to the matching edges on the folded paper. Folding both middle lines gives four matching top shapes. Sacha says this is a check of size for this evenly shaped cake, not a separate weighing of each piece. Farah likes knowing exactly what the paper does and does not show."
   "Tari distinguished matching paper shapes from a weight measurement." :pattern "ask ?thing about matching pieces" :after #("test-fold"))
   (Beat "ask-paper" "ask-paper" tari.id
   "Tari holds up the separate paper. It is clean and shaped for the demonstration, but it is not a wrapper and will not touch the cake. The folds can show both middle lines without making any mark on food. Tari will keep it at the shop after Farah collects her order."
   "Tari kept the paper guide separate from the cake and its box." :pattern "ask ?thing about the paper" :after #("check-shape"))
   (Beat "ask-cut" "ask-cut" sacha.id
   "Sacha says a cut changes the cake and cannot be undone by putting the pieces back together. She will wait for Farah's permission and use the two middle lines if asked for four pieces. The paper test alone is not an instruction to cut."
   "Sacha will cut only after Farah chooses the four-piece option." :pattern "ask ?thing about cutting" :after #("test-fold"))
   (Beat "ask-whole" "ask-whole" farah.id
   "Farah says a whole cake lets the four people see it together and choose how they will share it. It also means she cannot promise four prepared portions when she arrives. She will decide which matters more today before Sacha handles the cake."
   "Farah weighed a later group choice against prepared portions now." :pattern "ask ?thing about keeping it whole" :after #("compare-choices"))
   (Beat "ask-box" "ask-box" sacha.id
   "Sacha says the same box and tray can hold the cake whole or after it is cut. The label will tell Farah which state is inside. The Delivery Nook marker and the folded guide remain at the shop; neither is part of the order."
   "Sacha will label the box to match the actual cake state." :pattern "ask ?thing about the box" :after #("compare-choices"))
   (Beat "ask-choice" "ask-choice" tari.id
   "Tari points to the two lines on the guide and then to the uncut cake. ‘The paper lets us try first,’ they say. ‘Farah can still say no to the cut.’ Sacha agrees; she will either use both middle lines for four pieces or leave the cake whole, according to Farah's choice."
   "Tari kept the paper test separate from Farah's final decision." :pattern "ask ?thing about the choice" :after #("compare-choices")))
 :rooms [shop.id nook.id] :cast {sacha.id shop.id tari.id shop.id farah.id shop.id}
 :props {marker.id None cake None paper None tray None first None second None third None fourth None box None label None guide None}
 :local {cake (Entity "feature" "Farah's rectangular cake" #("cake") "The cake Farah is collecting; the story records whether Sacha cut it.") paper (Entity "feature" "the paper rectangle" #("paper" "paper guide") "A separate rectangle for checking the two middle folds.") tray (Entity "feature" "the cake tray" #("tray") "The separate tray holding Farah's cake.") first (Entity "feature" "the first cake piece" #("first piece") "One of four pieces cut from the cake.") second (Entity "feature" "the second cake piece" #("second piece") "One of four pieces cut from the cake.") third (Entity "feature" "the third cake piece" #("third piece") "One of four pieces cut from the cake.") fourth (Entity "feature" "the fourth cake piece" #("fourth piece") "One of four pieces cut from the cake.") box (Entity "feature" "Farah's cake box" #("box") "The box for the chosen whole or cut cake.") label (Entity "feature" "the cake state label" #("label") "A separate label recording whether the cake was cut.") guide (Entity "feature" "the guide place" #("guide place") "A clean place at the nook for the paper guide.")}
 :fixtures [marker.id cake paper tray first second third fourth box label guide] :open-holders {cake "on" tray "on" box "in" guide "on"} :aliases {sacha.id #("sacha") tari.id #("tari") farah.id #("farah")}
 :answers {"what happened to the cake" result-answer "what did the folded guide show" test-answer "was the cake cut" choice-answer} :village v))
(setv entry-room shop.id anchor-facts #("primrose-cake-shop-delivery-nook" "primrose-cake-shop-delivery-nook-location-marker" "primrose-cake-shop" "primrose-road" "sacha-noel" "tari-day" "farah-bakr")
 walkthroughs {"finish-four" #("ask farah about the cake" "ask sacha about the order" "ask tari about the guide" "visit the delivery nook with sacha" "go to delivery nook" "check the guide shape with farah" "fold the first middle with tari" "fold the second middle with tari" "compare the cake choices with farah" "choose four pieces with farah" "check both middle lines with sacha" "cut the cake with sacha" "check the four pieces with farah" "finish the four-piece collection with farah") "finish-whole" #("ask farah about the cake" "ask sacha about the order" "ask tari about the guide" "visit the delivery nook with sacha" "go to delivery nook" "check the guide shape with farah" "fold the first middle with tari" "fold the second middle with tari" "compare the cake choices with farah" "choose the whole cake with farah" "box the whole cake with sacha" "agree the later sharing with farah" "finish the whole-cake collection with farah")})
(setv optional-walkthroughs {"finish-four" #("ask farah about the cake" "ask farah about the four people" "ask sacha about the order" "ask tari about the guide" "visit the delivery nook with sacha" "go to delivery nook" "ask sacha about the nook marker" "check the guide shape with farah" "ask tari about the paper" "fold the first middle with tari" "fold the second middle with tari" "ask tari about matching pieces" "ask sacha about cutting" "compare the cake choices with farah" "ask farah about keeping it whole" "ask sacha about the box" "ask tari about the choice" "choose four pieces with farah" "check both middle lines with sacha" "cut the cake with sacha" "check the four pieces with farah" "finish the four-piece collection with farah")})
(when (and (= __name__ "__main__") (in "--play" sys.argv)) (play-connected story-type))
