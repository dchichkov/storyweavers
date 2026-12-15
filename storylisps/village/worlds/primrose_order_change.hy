"Two customers and the orders they actually agree to."
(import sys)
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.adventures.network [ItemView])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story play-connected at-item])
(setv v (Village) shop (v.fact "primrose-cake-shop") road (v.one shop.id "street") spike (v.fact "primrose-cake-shop-order-spike") marker (v.fact "primrose-cake-shop-order-spike-location-marker") sacha (v.fact "sacha-noel") tari (v.fact "tari-day") blythe (v.fact "blythe-pope")
 first "order-change-first-slip" second "order-change-second-slip" first-box "order-change-first-box" second-box "order-change-second-box" table "order-change-counter" separate-note "order-change-separate-note" together-note "order-change-together-note" holder-note "order-change-holder-note" local-holder "order-change-local-holder")
(assert (= "public" (get shop.fields "access")))
(assert (= "public" (get spike.fields "access")))
(assert (shop.allowed? "manage" sacha.id))
(assert (in tari.id (shop.targets "workers")))
(assert (= shop.id (marker.one "owner")))
(assert (marker.allowed? "shift" sacha.id))
(assert (not (marker.allowed? "take" tari.id)))
(defn orders-answer [w] (cond (in "finish-holder" w.story) "Blythe's agreed later pickup stays visible in the tested borrowed holder; the second order is prepared separately." (in "finish-separate" w.story) "Blythe takes her own ready box now; Tari keeps the second order for its agreed later time." (in "finish-together" w.story) "Blythe collected both boxes at the later time she agreed to." (in "choose-separate" w.story) "The orders are being prepared separately; Blythe has not yet taken her box." (in "choose-together" w.story) "The two boxes are being held for a later shared pickup; the final check remains." True "The original order slips have not yet been changed."))
(defn agreement-answer [w] (cond (in "ask-blythe" w.story) "Blythe says she can take her ready box now or return later for both boxes, but she must agree before her pickup is changed." True "Blythe has not yet been asked about a change to her pickup."))
(defn holder-answer [w] (cond (in "test-spare" w.story) "Will's spare holder fit Blythe's actual slip and the shop counter in this test; Sacha checked the writing could be read and the slip removed." True "No borrowed holder has been tested on this order and counter."))
(setv base (connected-story "The Order That Can Wait" road.id
 "Sacha and Tari are checking two real orders at the cake shop. Blythe's small box is ready for her to collect; a second box for a later shared visit will be ready at the agreed later time. Tari wonders if he can make one pickup. Sacha asks him to speak to Blythe first and to keep the two promises clear."
 "Read both orders, ask Blythe what she can do, and complete an agreed plan."
 {"finish-separate" #("finish-separate" "Blythe takes her own box now and the second order stays for its later pickup.") "finish-together" #("finish-together" "Both boxes stay for the later shared pickup Blythe agreed to.")}
 #(
 (Beat "ask-sacha" "ask-sacha" sacha.id
 (+ "Sacha manages the public cake shop at " (get shop.fields "address") ". They point to two separate slips on the order spike. ‘One is Blythe's ready box. The other is a later order for a shared visit. We cannot decide that Blythe will carry both just because her name is nearby.’ Tari agrees to read the actual slips before moving anything. Sacha invites the visitor to help while keeping the counter clear for customers.")
 "Sacha distinguishes Blythe's ready box from the separate later order." :pattern "ask ?thing about the orders")
 (Beat "visit-spike" "visit-spike" sacha.id
 "Sacha brings Tari and Blythe to the public Order Spike. The shop's location marker belongs to the shop and remains on its shelf; Sacha may shift it for work but Tari may not take it. Sacha removes the two order slips from the spike and lays them apart on the counter so each can be read. ‘The marker is not an order and it does not tell us who agreed to a pickup,’ Sacha says."
 "The marker remains on the shop shelf while the two real order slips are laid apart." :after #("ask-sacha") :pattern "visit the order spike with ?thing" :reveal #(#(sacha.id spike.id) #(tari.id spike.id) #(blythe.id spike.id) #(first table) #(second table)))
 (Beat "read-first" "read-first" first
 "The first slip names Blythe, one small box, and pickup now. Sacha points to the matching closed box with her name on it. Blythe confirms it is her order and says she was planning to collect it herself. Tari reads the slip back: the box is ready and the current promise is pickup now. Nothing on this slip asks Blythe to take someone else's box."
 "Blythe's actual slip promises her own ready box for pickup now." :after #("visit-spike") :pattern "read the first order on ?thing" :reveal #(#(first-box table)))
 (Beat "read-second" "read-second" second
 "The second slip names a separate box for the shared visit and a later pickup time. It says Blythe may collect it for the person who placed the order if she agrees. The matching box is with Tari while he finishes the order. Sacha asks him to say what the slip actually promises. ‘One box later,’ Tari says. Blythe still needs to decide who will collect her own box, and they keep the two slips apart."
 "The second order is separate, later, and not yet ready." :after #("read-first") :pattern "read the second order on ?thing"
 :reveal #(#(second-box tari.id)))
 (Beat "ask-blythe" "ask-blythe" blythe.id
 "Blythe listens to both slips. ‘I can take my own box now, as planned,’ she says. ‘Or I can come back later and collect both for the visit, if Sacha can hold mine safely and we write down the changed time.’ She does not agree to wait without being asked. Tari thanks her for giving a choice and asks Sacha to check what the shop can actually hold."
 "Blythe agrees either to her original pickup now or to return later for both, if her box is safely held and the time is written." :after #("read-second") :pattern "ask ?thing about pickup")
 (Beat "check-space" "check-space" sacha.id
 "Sacha clears a dry counter place away from the customer route and sets Blythe's closed box there for a brief check. The later box will fit beside it once ready. Tari walks to the counter as a customer; he can reach it without passing around the boxes. Sacha says they can hold Blythe's box until the agreed later time, but only if the changed slip stays readable with the box."
 "The two boxes can be held clear of the route; the changed pickup needs a readable slip." :after #("ask-blythe") :pattern "check the holding place with ?thing")
 (Beat "check-time" "check-time" tari.id
 "Tari reads the later time from the second slip. Blythe checks her own plans and confirms she can return then if she chooses the combined pickup. Sacha repeats the time to both of them and checks it against the shop's ability to hold the first box. They do not mark the second box ready yet. A time agreed by all three is different from a time guessed from the order stack."
 "Blythe and Sacha can both meet the later time; the second box is still being finished." :after #("check-space") :pattern "check the later time with ?thing")
 (Beat "discuss-choice" "discuss-choice" blythe.id
 "Blythe compares her choices. ‘If I take mine now, the second order remains for its own later pickup,’ she says. ‘If I return later, I will collect both and Sacha will keep my box here until then.’ Tari asks whether the choice changes the contents of either box. Sacha says no: it changes custody and the pickup note, not what was ordered. Blythe is ready to choose."
 "Blythe understands both pickup plans and their different custody." :after #("check-time") :pattern "discuss the pickup with ?thing")
 (Beat "choose-separate" "choose-separate" blythe.id
 "Blythe chooses her original pickup now. Sacha checks her name against the first slip and passes her the closed box. Tari keeps the second slip for its own later pickup, without putting Blythe's name on it. Blythe says she will not be carrying that second box under this plan. The shop keeps a note that the first box has actually left with its customer."
 "Blythe has her own box; the later order remains separate." :after #("discuss-choice") :group "choice" :pattern "choose the separate pickup with ?thing" :reveal #(#(first-box blythe.id) #(first sacha.id) #(second spike.id) #(separate-note table)))
 (Beat "finish-separate" "finish-separate" sacha.id
 "Sacha reads the remaining order from its own slip: one box at the later time. Tari confirms the box is still being finished and must not be marked collected. Blythe holds her own closed box and confirms she has what she came for. The first slip records her completed pickup, while the second stays on the order spike for the later customer."
 "Blythe holds her box and the later order remains open." :after #("choose-separate") :group "ending" :pattern "finish the separate orders with ?thing")
 (Beat "choose-together" "choose-together" blythe.id
 "Blythe chooses to return later for both boxes. With her agreement Sacha changes her first slip to the later time and reads it back to her; Tari adds that Blythe will collect the second box too. Sacha places the first box in the dry holding place and keeps the changed slip beside it under a local paper holder. The second slip remains with the still unfinished order."
 "Blythe's changed slip and box stay at the holding place; the second order remains open." :after #("discuss-choice") :group "choice" :pattern "choose the later pickup with ?thing" :reveal #(#(first-box table) #(first local-holder) #(local-holder table) #(second spike.id) #(together-note table)))
 (Beat "finish-together" "finish-together" tari.id
 "At the agreed time Sacha finishes the second box and sets it beside Blythe's. Tari reads the changed slip and the second slip aloud to Blythe, who confirms she is here for both. Sacha checks each name and passes both closed boxes to her. The two slips remain with the shop as the record of this agreed pickup. Blythe carries both only after the promised time and the actual check."
 "Blythe collects both boxes at the agreed later time; the shop keeps both slips." :after #("choose-together") :group "ending" :pattern "finish the later pickup with ?thing" :reveal #(#(first-box blythe.id) #(second-box blythe.id) #(first sacha.id) #(second sacha.id)))
 (Beat "ask-marker" "ask-marker" sacha.id
 "Tari asks whether the location marker could hold the changed order. Sacha points out that the marker identifies the Order Spike and belongs on its shelf. It is not the customer's slip, and Tari has no permission to take it. A separate holder at the counter can keep a note readable without using the shop marker as a weight or moving it away from its proper place."
 "The Order Spike marker remains on its shop shelf." :after #("visit-spike") :pattern "ask ?thing about the marker")
 (Beat "ask-first" "ask-first" blythe.id
 "Blythe describes her original plan: she came for her own box now and expected to carry only that. She says the later visit matters to her too, but she can decide whether to make another trip. Tari asks if her agreement to discuss a change means she has chosen it. ‘Not yet,’ she says. Sacha keeps the original time on the slip until Blythe gives a clear answer."
 "Blythe's original promise remains pickup of her own box now until she chooses a change." :after #("ask-blythe") :pattern "ask ?thing about the first plan")
 (Beat "ask-second" "ask-second" tari.id
 "Tari checks the second slip again. The later time belongs to the second box, not automatically to Blythe's first box. Sacha asks him to say both times in order, and he does. They agree not to copy a name or promise from one slip to the other without checking with the person who made the order. The second box is still being finished; a later time is not the same as a completed order."
 "The later time on the second slip does not by itself change Blythe's first order." :after #("read-second") :pattern "ask ?thing about the second slip")
 (Beat "ask-counter" "ask-counter" sacha.id
 "Sacha shows the dry holding place beside the counter and walks the customer route again. A note must stay with the correct box and remain legible when someone approaches. Tari suggests putting one slip under both boxes; Sacha asks how they would read the name without lifting them. They agree to keep each order visible and to test any separate holder with the actual paper before relying on it."
 "Sacha needs the correct slip visible beside its box, with a clear route to the counter." :after #("check-space") :pattern "ask ?thing about the counter")
 (Beat "ask-time" "ask-time" blythe.id
 "Blythe repeats the later time and says she has room in her plans for a return then. She also repeats the other choice: taking her box now remains possible. Sacha says a change would need to be written on the first slip so another shop worker sees the same promise. Tari checks that nobody has yet marked either order as collected during the discussion."
 "The later time is possible for Blythe but is not selected until she chooses it." :after #("check-time") :pattern "ask ?thing about the time")
 (Beat "ask-local" "ask-local" sacha.id
 "Sacha shows a folded paper holder the shop can use at the counter. Tari tries sliding a practice slip in and out, then reads its name without lifting the holder. Sacha says the actual changed slip must be checked if Blythe chooses to return later. The holder belongs to the shop and stays at the counter; it is available without any item from another place."
 "The shop has its own holder for the independent later-pickup plan." :after #("check-space") :pattern "ask ?thing about the local holder" :reveal #(#(local-holder table)))
 ) :rooms [road.id shop.id spike.id] :cast {sacha.id road.id tari.id road.id blythe.id road.id} :props {marker.id spike.id table spike.id first None second None first-box None second-box None separate-note None together-note None holder-note None local-holder None}
 :local {table (Entity "feature" "order counter" #("counter") "A dry counter with room beside it for a clear customer route.") first (Entity "item" "Blythe's order slip" #("first slip" "first order") "The slip for Blythe's own box; the pickup time can change only with agreement.") second (Entity "item" "later order slip" #("second slip" "second order") "The separate order for a later shared visit.") first-box (Entity "item" "Blythe's box" #("first box" "blythe box") "Blythe's closed box, ready for pickup.") second-box (Entity "item" "later box" #("second box" "later box") "The separate box for the shared visit.") separate-note (Entity "item" "separate pickup note" #("note") "Blythe took her own box; the second order remains for later.") together-note (Entity "item" "later pickup note" #("note") "Blythe agreed to return for both boxes at the later time.") holder-note (Entity "item" "borrowed holder note" #("note") "Blythe's changed slip was tested in the borrowed holder at the counter.") local-holder (Entity "feature" "shop paper holder" #("local holder") "The shop's own holder for a readable order slip.")}
 :fixtures [marker.id table first second first-box second-box separate-note together-note holder-note local-holder] :open-holders {table "on" local-holder "in"} :aliases {sacha.id #("sacha") tari.id #("tari") blythe.id #("blythe")} :answers {"orders" orders-answer "agreement" agreement-answer "holder test" holder-answer "where is the first box" (fn [w] (at-item w first-box)) "where is the second box" (fn [w] (at-item w second-box)) "where is the first slip" (fn [w] (at-item w first))} :village v))
(defclass OrderChange [base]
 (setv open-holders (| base.open-holders {"will-paper-holder-here" "in"})
 import-views {#("primrose-dial-turns" "will-spare-paper-holder") (ItemView "will-paper-holder-here" (Entity "item" "Will's spare paper holder" #("spare holder") "A separate folded paper holder tested at the weather board; a new paper and counter need their own test."))}
 linked-outcomes {"story" {"finish-holder" #("finish-holder" "Blythe's changed slip stays visible beside her box in the tested borrowed holder.")}}
 beats (+ base.beats #(
 (Beat "test-spare" "test-spare" sacha.id
 "You offer Will's spare paper holder. Sacha tests it with Blythe's actual order slip on the dry counter. The slip fits between the folded edges, its name and pickup time remain visible, and Sacha can remove it without tearing. Tari checks the holder stays on this counter when the customer door opens. This local check establishes a fit here; Will's earlier practice alone could not do that. Sacha returns the holder to you and puts the slip back beside its box while Blythe chooses."
 "Will's spare fits the actual slip and counter, and is returned to the visitor pending a choice." :after #("check-space") :pattern "test the spare holder with ?thing" :carry #("will-paper-holder-here") :reveal #(#("will-paper-holder-here" "pack") #(first table)))
 (Beat "choose-holder" "choose-holder" blythe.id
 "Blythe chooses to return at the agreed later time and collect both boxes. You lend Will's holder for the waiting period. Sacha changes Blythe's actual slip with her agreement, reads the new time back, and puts the slip into the tested holder beside her box. Tari leaves the second order on the spike while its box is finished. Sacha agrees to return the borrowed holder when the pickup is complete; that return has not happened yet."
 "Blythe's changed slip is visible in the borrowed holder beside her box." :after #("discuss-choice" "test-spare") :group "choice" :pattern "choose the borrowed holder with ?thing" :carry #("will-paper-holder-here") :reveal #(#("will-paper-holder-here" table) #(first "will-paper-holder-here") #(first-box table) #(second spike.id) #(holder-note table)))
 (Beat "finish-holder" "finish-holder" tari.id
 "Tari reads Blythe's name and the agreed later time from her actual slip in Will's holder. The first box remains at the dry counter and the second order remains on the spike while its box is being finished. Blythe confirms she will return for both; no one marks either collected. Sacha will return the holder after the pickup, and the visitor can see the note and its present place now."
 "The borrowed holder keeps Blythe's changed slip visible while both orders wait for the later pickup." :after #("choose-holder") :group "ending" :pattern "finish the borrowed holder plan with ?thing"))))
 (defn beat-blocker [self beat]
  (or (.beat-blocker (super) beat)
      (when (and (= beat.id "test-spare") (or (in "choose-separate" self.story) (in "choose-together" self.story) (in "choose-holder" self.story))) "The pickup plan is already chosen; test the spare before deciding.")))
 (defn description [self item]
  (if (= item first)
   (cond (in "finish-together" self.story) "Blythe's slip records that she collected her box at the agreed later time."
         (in "choose-separate" self.story) "Blythe's slip records that she collected her own box."
         (or (in "choose-holder" self.story) (in "choose-together" self.story)) "Blythe's slip now gives the later time she agreed to for her box. Pickup is still pending."
         True (.description (super) item))
   (.description (super) item))))
(setv story-type OrderChange entry-room road.id anchor-facts #("primrose-cake-shop" "primrose-cake-shop-order-spike" "primrose-cake-shop-order-spike-location-marker" "sacha-noel" "tari-day" "blythe-pope"))
(setv walkthroughs {"finish-separate" #("ask sacha about the orders" "visit the order spike with sacha" "go to primrose cake shop" "go to order spike" "read the first order on first slip" "read the second order on second slip" "ask blythe about pickup" "check the holding place with sacha" "check the later time with tari" "discuss the pickup with blythe" "choose the separate pickup with blythe" "finish the separate orders with sacha") "finish-together" #("ask sacha about the orders" "visit the order spike with sacha" "go to primrose cake shop" "go to order spike" "read the first order on first slip" "read the second order on second slip" "ask blythe about pickup" "check the holding place with sacha" "check the later time with tari" "discuss the pickup with blythe" "choose the later pickup with blythe" "finish the later pickup with tari")})
(setv optional-walkthroughs {"finish-together" #("ask sacha about the orders" "visit the order spike with sacha" "go to primrose cake shop" "go to order spike" "ask sacha about the marker" "read the first order on first slip" "read the second order on second slip" "ask tari about the second slip" "ask blythe about pickup" "ask blythe about the first plan" "check the holding place with sacha" "ask sacha about the counter" "ask sacha about the local holder" "check the later time with tari" "ask blythe about the time" "discuss the pickup with blythe" "choose the later pickup with blythe" "finish the later pickup with tari")})
(when (and (= __name__ "__main__") (in "--play" sys.argv)) (play-connected story-type))
