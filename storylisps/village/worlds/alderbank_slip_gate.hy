"Jules and Rafi decide when a cart should pass the gate."
(import sys)
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item play-connected])
(setv village (Village) gate (village.fact "alder-boat-store-slip-gate") pin (village.fact "alder-boat-store-slip-gate-gate-pin") store (village.fact "alder-boat-store") street (village.one store.id "street") jules (village.fact "jules-penn") rafi (village.fact "rafi-penn") kit (village.fact "kit-vale") inner "gate-inner-place" porch "gate-porch-place" cart "gate-empty-cart" tag "gate-wait-tag" mat "gate-porch-mat")
(assert (= (get gate.fields "access") "public"))
(assert (= (gate.one "building") store.id))
(assert (= (pin.one "kept-at") gate.id))
(assert (pin.allowed? "shift" jules.id))
(assert (not (pin.allowed? "take" rafi.id)))
(assert (in jules.id (store.targets "stewards")))
(assert (in rafi.id (jules.targets "child")))
(setv entry-room street.id anchor-facts #("alder-boat-store-slip-gate" "alder-boat-store-slip-gate-gate-pin" "alder-boat-store" "wren-lane" "jules-penn" "rafi-penn" "kit-vale"))
(defn outcome [w] (cond (in "pass-end" w.story) "Jules opened the gate, Rafi and Jules moved the empty cart to the porch side, and Jules secured the gate again." (in "wait-end" w.story) "The gate remained secured and the empty cart stayed on the inside side for a later move." True "Jules and Rafi have not yet settled the cart move."))
(defn gate-state [w] (cond (and (in "unpin" w.story) (not (in "secure" w.story))) "Jules has removed the pin and opened the gate for the cart." (in "secure" w.story) "Jules closed and secured the gate again after the cart passed." True "The gate is closed and its pin remains in place."))
(setv story-type
 (connected-story "The Cart and the Gate" street.id
  "At the public Slip Gate on Wren Lane, Jules has secured the gate with the boat store's pin. Rafi would like to bring an empty cart from the inside side to the porch side. Kit can help keep the nearby path clear. Jules can open the gate, help Rafi move the cart, and secure it again now, or keep the gate pinned and leave the cart for a later visit."
  "Agree when to move the cart, then leave the gate and its pin in a clear state."
  {"pass-end" #("cart-moved" "The cart passed and the gate was secured again.") "wait-end" #("cart-waits" "The secured gate and cart stayed in place.")}
  #((Beat "heard" "ask-gate" jules.id
      "Jules manages the boat store and points to its Slip Gate. ‘The pin holds this gate closed. I may shift it; Rafi may not take it. His empty cart is on the inside side. If we move it now, I will open the gate for the move and secure it again afterward.’ Kit offers to keep the public path clear."
      "Jules offered to open and secure the gate for the cart if needed." :reveal #(#(jules.id gate.id) #(rafi.id gate.id) #(kit.id gate.id)) :pattern "ask ?thing about the gate")
    (Beat "heard-rafi" "ask-cart" rafi.id
      "At the public gate, Rafi points to his empty cart on the inside side. He wants it on the porch side for a later job. Jules says the cart can stay there safely until another visit, or they can move it now while Kit watches the path. Rafi may help move his cart but will not remove the store's pin."
      "Rafi wants the empty cart on the porch side." :after #("heard") :pattern "ask ?thing about the cart")
    (Beat "heard-kit" "ask-path" kit.id
      "Kit checks a place beside the path where he can stand without blocking anyone. He can tell Jules when the immediate way is clear, or help Rafi write a wait tag if they leave the cart. Jules says a clear moment is not a promise about every later person; they will look again when moving."
      "Kit can watch the path or help mark the waiting cart." :after #("heard-rafi") :pattern "ask ?thing about the path")
    (Beat "detail-gate" "detail-gate" jules.id
      "Jules says the public Slip Gate belongs to the boat store. The gate is closed and its pin is in place. He manages the store and may shift the pin for the cart. Rafi may help move the cart but cannot take the store pin on his own."
      "The group discussed gate." :after #("heard-kit") :pattern "ask ?thing about the slip gate")
    (Beat "detail-pin" "detail-pin" jules.id
      "Jules points to the separate pin holding the gate closed. He can remove it, hold it during a short cart move, and return it after closing the gate. Kit asks whether an open gate with the pin in Jules’s hand is already secure. Jules says no; the return is a separate action."
      "The group discussed pin." :after #("heard-kit") :pattern "ask ?thing about the gate pin")
    (Beat "detail-cart" "detail-cart" rafi.id
      "Rafi says the cart is empty and he wants it on the porch side for a later job. It is now on the inside side. He can leave it there and return later, or move it now with Jules. The group will not claim a waiting cart has already passed."
      "The group discussed cart." :after #("heard-kit") :pattern "ask ?thing about his cart")
    (Beat "detail-path" "detail-path" kit.id
      "Kit chooses a place where he can see the immediate path without blocking it. If the group moves the cart, he will check again just before Jules opens the gate and while the cart passes. A clear moment does not promise that the way will stay clear all day."
      "The group discussed path." :after #("heard-kit") :pattern "ask ?thing how to watch the path")
    (Beat "detail-porch" "detail-porch" rafi.id
      "Rafi points to a marked place on the porch side where the empty cart can stop. Kit can put a separate mat there before the group decides. Preparing the place does not move the cart or remove the gate pin. The mat stays clear of the public path."
      "The group discussed porch." :after #("heard-kit") :pattern "ask ?thing about the porch place")
    (Beat "detail-wait" "detail-wait" rafi.id
      "Rafi can leave the cart on the inside side and return for it later with Jules. The gate stays secured and nobody spends time opening it now, but the cart is not available on the porch for the later job yet. A tag can make the waiting plan clear."
      "The group discussed wait." :after #("heard-kit") :pattern "ask ?thing about leaving the cart")
    (Beat "detail-move" "detail-move" jules.id
      "Jules says the cart can move now if he removes the pin, opens the gate, helps Rafi move it, then closes and secures the gate again. Kit will watch the path. That sequence uses time but puts the cart at the porch place today."
      "The group discussed move." :after #("heard-kit") :pattern "ask ?thing about moving now")
    (Beat "detail-tag" "detail-tag" kit.id
      "Kit offers a separate tag for the cart. It can say the cart is waiting for a decision, then say either that it waits for another visit or that it has passed. The tag is not the store pin and does not change the gate. Rafi can write it before choosing."
      "The group discussed tag." :after #("heard-kit") :pattern "ask ?thing about the wait tag")
    (Beat "detail-owner" "detail-owner" jules.id
      "The pin belongs to the boat store and is kept at the Slip Gate. Jules may shift it as store steward. Rafi has no permission to take it. He can help with his own cart while Jules handles the gate, so the group does not need to invent a loan."
      "The group discussed owner." :after #("heard-kit") :pattern "ask ?thing who may move the pin")
    (Beat "detail-empty" "detail-empty" rafi.id
      "Rafi shows that the cart is empty. They are deciding where to put the cart, not moving a boat or cargo. Jules says to stop it at the marked place and keep it out of the public path. The cart remains a separate object from the gate and pin."
      "The group discussed empty." :after #("heard-kit") :pattern "ask ?thing what is in the cart")
    (Beat "detail-check" "detail-check" kit.id
      "Kit names the cart position, the immediate path, and the gate pin as three separate things. A cart on the porch does not by itself mean the gate is secured. A pin in place does not mean the cart has moved. Jules says each result needs its own action or observation."
      "The group discussed check." :after #("heard-kit") :pattern "ask ?thing what must be checked")
    (Beat "detail-choice" "detail-choice" rafi.id
      "Rafi says moving now gives him the cart on the porch, but Jules must spend time opening the gate and then closing it with the pin. Waiting keeps the gate pinned now, but Rafi must come back for the cart. Kit can help either way. Jules asks Rafi to choose rather than treating the cart as moved already."
      "The group discussed choice." :after #("heard-kit") :pattern "ask ?thing what each plan costs")
    (Beat "prepare-porch" "prepare-porch" kit.id
      "Kit places a separate mat at the marked porch cart place, clear of the public path. Rafi says this gives them a place to stop the cart if they choose to move it. Jules checks that the mat does not touch the closed gate or its pin. The cart remains on the inside side."
      "Kit prepared a clear porch place without opening the gate." :after #("heard-kit") :reveal #(#(mat porch)) :pattern "prepare the porch place with ?thing")
    (Beat "tag-early" "tag-early" rafi.id
      "Rafi writes a separate tag saying his empty cart is waiting for a decision and puts it on the cart. Jules says the tag does not open the gate or move the cart. If they choose to wait, it can be updated to say the move is for later; if they move now, the note can say it passed."
      "Rafi placed a decision tag on the cart." :after #("heard-kit") :reveal #(#(tag cart)) :pattern "mark the waiting cart with ?thing")
    (Beat "pass-choice" "choose-pass" rafi.id
      "Rafi chooses to move the cart now. Jules agrees, with Kit watching the path. They will open the gate only for the empty cart and then secure it again. Rafi will get the cart for his later job, but Jules must spend time on the full opening and closing sequence."
      "Rafi chose to move the cart now and secure the gate afterward." :after #("heard-kit") :group "cart" :pattern "choose to move the cart with ?thing")
    (Beat "unpin" "open-gate" jules.id
      "Jules checks the immediate path with Kit, removes the store's pin himself, and opens the gate. He keeps the pin in his hand for the short move. Rafi waits beside the empty cart until Jules says the way is ready. The gate is now open and must be closed and secured after the cart passes."
      "Jules removed the pin and opened the gate." :after #("pass-choice") :reveal #(#(pin.id jules.id)) :pattern "open the gate with ?thing")
    (Beat "move-cart" "move-cart" rafi.id
      "Rafi and Jules move the empty cart through to the porch side while Kit keeps the immediate path clear. Rafi stops the cart at the marked porch place and changes any decision tag to say it has passed. The gate is still open; Jules still holds the pin. Kit says the cart move is done, but the gate work is not."
      "The empty cart reached the porch side while the gate remained open." :after #("unpin") :reveal #(#(cart porch)) :pattern "move the empty cart with ?thing")
    (Beat "secure" "secure-gate" jules.id
      "Jules closes the gate and returns the pin to its place holding the gate closed. Rafi checks that the cart is on the porch side, and Kit checks that the path is open for others. Jules confirms the pin is in place. The group does not call the move complete until the gate is secured again."
      "Jules closed and secured the gate after the cart passed." :after #("move-cart") :reveal #(#(pin.id gate.id)) :pattern "secure the gate with ?thing")
    (Beat "pass-end" "finish-pass" rafi.id
      "Rafi keeps his empty cart on the porch side for the later job. Jules leaves the gate closed with its pin in place; Kit has helped keep the path clear. The cart moved today, at the cost of the time needed to open and secure the gate."
      "The cart is on the porch side and the gate is secured." :after #("secure") :pattern "finish the cart move with ?thing")
    (Beat "wait-choice" "choose-wait" rafi.id
      "Rafi agrees to leave the cart on the inside side for now. Jules keeps the gate closed and its pin in place. Kit offers a separate tag saying the cart is waiting for Rafi; no one writes that it has already passed through. Rafi will need another visit for the cart."
      "Rafi chose to leave the cart while the gate stayed secured." :after #("heard-kit") :group "cart" :reveal #(#(tag cart)) :pattern "choose to leave the cart with ?thing")
    (Beat "wait-check" "check-wait" kit.id
      "Kit checks the cart remains on the inside side and reads the wait tag to Rafi. Jules points to the pin still in place. Rafi says he has not got the cart to the porch yet, but knows where it is and who will help next time. The public path stays clear."
      "The cart waits inside and the pin remains in place." :after #("wait-choice") :pattern "check the waiting cart with ?thing")
    (Beat "wait-end" "finish-wait" jules.id
      "Jules leaves the gate closed and pinned. Rafi's cart remains at the inside place with its wait tag, so he must return for it. Kit is glad the group left the path clear and the record honest: this plan postponed the move rather than completing it."
      "The cart waits for another visit and the gate stayed secured." :after #("wait-check") :pattern "finish the waiting cart plan with ?thing"))
  :rooms [street.id gate.id] :cast {jules.id street.id rafi.id street.id kit.id street.id}
  :props {pin.id gate.id inner gate.id porch gate.id cart inner tag None mat None}
  :local {mat (Entity "item" "the porch place mat" #("porch mat" "mat") "A separate mat for the empty cart at the porch place.") inner (Entity "feature" "the inside cart place" #("inside place") "A marked cart place on the inside side of the Slip Gate.") porch (Entity "feature" "the porch cart place" #("porch place") "A marked cart place on the porch side of the Slip Gate.") cart (Entity "item" "Rafi's empty cart" #("cart") "A separate empty cart waiting at the inside place.") tag (Entity "item" "the cart wait tag" #("wait tag" "tag") "A separate tag saying Rafi's cart awaits a later move.")}
  :fixtures [pin.id inner porch cart tag mat] :open-holders {inner "on" porch "on" cart "on"} :aliases {jules.id #("jules") rafi.id #("rafi") kit.id #("kit")}
  :answers {"what happened to the cart" outcome "is the gate secured" gate-state "where is the cart" (fn [w] (at-item w cart)) "where is the gate pin" (fn [w] (at-item w pin.id)) "where is the wait tag" (fn [w] (at-item w tag))} :village village))
(defclass SlipGate [story-type]
 (defn description [self item]
  (cond (and (= item tag) (in "move-cart" self.story)) "The tag now records that Rafi's cart passed to the porch side." (and (= item tag) (in "wait-choice" self.story)) "The tag says Rafi's cart waits inside for a later move." (and (= item tag) (in "tag-early" self.story)) "The tag says Rafi's cart is waiting for a decision." (and (= item gate.id) (in "secure" self.story)) "The Slip Gate is closed and the pin has been returned after the cart passed." (and (= item gate.id) (in "unpin" self.story)) "The Slip Gate is open and Jules is holding its pin for the cart move." (= item gate.id) "The Slip Gate is closed with its pin in place." (and (= item cart) (in "move-cart" self.story)) "Rafi's empty cart is on the porch side after passing through the gate." True (.description (super) item))))
(setv story-type SlipGate)
(setv walkthroughs {"pass-end" #("ask jules about the gate" "go to slip gate" "ask rafi about the cart" "ask kit about the path" "choose to move the cart with rafi" "open the gate with jules" "move the empty cart with rafi" "secure the gate with jules" "finish the cart move with rafi") "wait-end" #("ask jules about the gate" "go to slip gate" "ask rafi about the cart" "ask kit about the path" "choose to leave the cart with rafi" "check the waiting cart with kit" "finish the waiting cart plan with jules")})
(setv optional-walkthroughs {"pass-end" #("ask jules about the gate" "go to slip gate" "ask rafi about the cart" "ask kit about the path" "ask jules about the slip gate" "ask jules about the gate pin" "ask rafi about his cart" "ask kit how to watch the path" "ask rafi about the porch place" "ask rafi about leaving the cart" "ask jules about moving now" "ask kit about the wait tag" "ask jules who may move the pin" "ask rafi what is in the cart" "ask kit what must be checked" "ask rafi what each plan costs" "prepare the porch place with kit" "mark the waiting cart with rafi" "choose to move the cart with rafi" "open the gate with jules" "move the empty cart with rafi" "secure the gate with jules" "finish the cart move with rafi")})
(when (and (= __name__ "__main__") (in "--play" sys.argv)) (play-connected story-type))
