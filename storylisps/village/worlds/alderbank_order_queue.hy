"A missing customer changes the bakehouse queue."
(import sys)
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item play-connected])
(setv village (Village) shelf (village.fact "mill-bakehouse-order-shelf") slip (village.fact "mill-bakehouse-order-shelf-stock-slip") shop (village.fact "mill-bakehouse") street (village.one shop.id "street") salim (village.fact "salim-dari") mara (village.fact "mara-venn") mina (village.fact "mina-dari") rafi (village.fact "rafi-penn") ida (village.fact "ida-vale") first "bake-first-order" second "bake-waiting-order" third "bake-next-order" note "bake-queue-note" countcard "bake-count-card" cue "bake-queue-cue")
(assert (= (get shop.fields "access") "public"))
(assert (in salim.id (shop.targets "stewards")))
(assert (in mara.id (shop.targets "workers")))
(assert (= (shelf.one "building") shop.id))
(assert (= (slip.one "kept-at") shelf.id))
(assert (= (get slip.fields "count") 12))
(assert (slip.allowed? "shift" salim.id))
(assert (in mina.id (salim.targets "child")))
(setv entry-room street.id anchor-facts #("mill-bakehouse-order-shelf" "mill-bakehouse-order-shelf-stock-slip" "mill-bakehouse" "miller-row" "salim-dari" "mara-venn" "mina-dari" "rafi-penn" "ida-vale"))
(defn result [w] (cond (in "next-end" w.story) "Mina received four rolls and Rafi received five. Ida's three remain reserved at the shelf until she returns." (in "wait-end" w.story) "Mina received four rolls; the queue waited and Ida then received three. Rafi's five remain reserved for him." True "The order queue has not yet reached a final plan."))
(defn count-answer [w] (cond (in "next-served" w.story) "Three rolls remain on the shelf for Ida; four went to Mina and five to Rafi." (in "ida-served" w.story) "Five rolls remain on the shelf for Rafi; four went to Mina and three to Ida." (in "first-served" w.story) "Eight rolls remain on the shelf after Mina's four were handed over: Ida's three and Rafi's five." True "The stock slip begins with twelve rolls for three labeled orders: four, three, and five."))
(setv story-type
 (connected-story "The Gap in the Queue" street.id
  "At Mill Bakehouse, Salim has twelve rolls on the Order Shelf: four for Mina, three for Ida, and five for Rafi. Mara will hand over the labeled orders. Ida stepped outside and has not yet returned when her turn arrives. The group can keep her place and wait, or reserve her order and serve Rafi next. Either choice keeps Ida's rolls for her, but changes who waits."
  "Serve Mina, handle the gap in the queue, and keep each labeled order accounted for."
  {"next-end" #("serve-next" "Rafi was served while Ida's order stayed reserved.") "wait-end" #("hold-place" "The queue waited and Ida received her order.")}
  #((Beat "invited" "ask-orders" salim.id
      "Salim welcomes the group into the public bakehouse. ‘The Order Shelf has twelve rolls for three named orders: Mina's four, Ida's three, Rafi's five. We will give each order to its person, not treat a customer who is away as giving up their food.’ Mara says Mina is ready first."
      "Salim named all three orders and invited the group to the shelf." :reveal #(#(salim.id shelf.id) #(mara.id shelf.id) #(mina.id shelf.id) #(rafi.id shelf.id)) :pattern "ask ?thing about the orders")
    (Beat "first-served" "serve-first" mara.id
      "Mara reads Mina's name and hands her the bag of four rolls. Mina checks the label and takes it. Salim changes the shelf record: eight remain, three for Ida and five for Rafi. Ida is next, but she has stepped outside and has not returned. Rafi is waiting."
      "Mina received four rolls; Ida's three and Rafi's five remain." :after #("invited") :reveal #(#(first mina.id) #(second shelf.id) #(third shelf.id)) :pattern "serve the first order with ?thing")
    (Beat "heard-gap" "ask-gap" rafi.id
      "Rafi points to Ida's label. ‘May I go next, or do we wait?’ Mara says Ida's three are reserved either way. Salim offers two plans: keep Ida's place until she returns, or serve Rafi's labeled five while Ida's bag stays on the shelf. Rafi says he can wait if the group chooses that."
      "The group can wait for Ida or serve Rafi without using Ida's rolls." :after #("first-served") :pattern "ask ?thing about the gap")
    (Beat "detail-orders" "detail-orders" salim.id
      "Salim points to the three labeled bags: four for Mina, three for Ida, five for Rafi. Together they began with twelve. After Mina’s handoff, the eight still at the shelf are already assigned. A queue decision changes the order of service, not who owns each bag."
      "The group discussed orders." :after #("heard-gap") :pattern "ask ?thing about the original twelve")
    (Beat "detail-mina" "detail-mina" mina.id
      "Mina holds the bag Mara gave her and checks her name. Her four have left the shelf, so Salim should not count them among the eight waiting. Mina says Rafi and Ida each have their own labeled bags; neither should be asked to share her order to fill the gap."
      "The group discussed mina." :after #("heard-gap") :pattern "ask ?thing about the first handoff")
    (Beat "detail-ida" "detail-ida" mara.id
      "Mara says Ida stepped outside and has not yet returned. Her three rolls remain labeled for her. If Rafi goes next, Mara can keep Ida’s bag in the reserved place; if everyone waits, the same bag stays ready. Neither plan gives it away because its owner is temporarily away."
      "The group discussed ida." :after #("heard-gap") :pattern "ask ?thing about ida order")
    (Beat "detail-rafi" "detail-rafi" rafi.id
      "Rafi says he would like to take his five rolls now, but can wait if they decide to hold Ida’s place. He asks Salim not to give him Ida’s three by mistake. Salim says he will read the name before any handoff, whatever order they choose."
      "The group discussed rafi." :after #("heard-gap") :pattern "ask ?thing about waiting")
    (Beat "detail-label" "detail-label" mara.id
      "Mara points to each name and count. The labels distinguish the bags without opening them. She asks Rafi to point to his own before she hands it over. Ida’s bag stays reserved under her name whether it is next in line or placed in the waiting spot."
      "The group discussed label." :after #("heard-gap") :pattern "ask ?thing about the labels")
    (Beat "detail-slip" "detail-slip" salim.id
      "Salim may shift the bakehouse stock slip at the Order Shelf. It began with twelve rolls, and he changes the shelf record after each actual handoff. Eight remain after Mina receives four. He will not write that a waiting person has received a bag before Mara gives it to them."
      "The group discussed slip." :after #("heard-gap") :pattern "ask ?thing about the stock slip")
    (Beat "detail-reserve" "detail-reserve" mara.id
      "Mara shows a marked place on the Order Shelf for a bag whose owner is away. Putting Ida’s bag there does not move it out of the shelf count or change its owner. Rafi can still wait for Ida or go next after that placement; the group has not decided yet."
      "The group discussed reserve." :after #("heard-gap") :pattern "ask ?thing about the reserved place")
    (Beat "detail-fair" "detail-fair" salim.id
      "Salim says holding the place lets Ida keep her turn but asks Rafi to wait. Serving him next lets him leave sooner while Ida’s food stays reserved, but changes the order in the line. He asks Rafi what he can accept and will not describe either choice as if nobody waited."
      "The group discussed fair." :after #("heard-gap") :pattern "ask ?thing about fairness")
    (Beat "detail-return" "detail-return" mara.id
      "Mara expects Ida to return, but does not promise the exact moment. If the group waits, she will call Ida when she is here and hand over her labeled bag. If Rafi is served first, Ida will still need to return and collect her own three."
      "The group discussed return." :after #("heard-gap") :pattern "ask ?thing about ida returning")
    (Beat "detail-count" "detail-count" rafi.id
      "Rafi counts Ida’s three and his five: eight waiting rolls. Mina’s four have already been handed over, making twelve in all. Salim asks him not to combine the bags physically; the separate labels keep each order clear. Rafi can use a separate count card if he wants."
      "The group discussed count." :after #("heard-gap") :pattern "ask ?thing how many are waiting")
    (Beat "detail-choice" "detail-choice" rafi.id
      "Rafi says holding Ida’s place means he waits longer. Going next means Ida’s bag stays on the shelf while her turn in the line is passed. He is willing to choose either after checking that her rolls remain hers. Mara asks him to name the plan aloud before she serves anyone else."
      "The group discussed choice." :after #("heard-gap") :pattern "ask ?thing what each plan costs")
    (Beat "detail-handoff" "detail-handoff" salim.id
      "Salim says Mara will read the chosen bag’s label and hand it to that person. Only after the handoff will he change the count. A waiting bag can be ready and reserved without being counted as received. Mina agrees that the shelf record should describe what actually happened."
      "The group discussed handoff." :after #("heard-gap") :pattern "ask ?thing about the next handoff")
    (Beat "reserve-early" "reserve-early" mara.id
      "Mara places Ida's labeled bag in the reserved spot before the group chooses a queue plan. Rafi reads Ida's name on it and agrees not to take it. The bag is still on the Order Shelf and still holds Ida's three rolls. Whether they wait or serve Rafi, it remains reserved for her."
      "Ida's bag was put in the marked reserved spot." :after #("heard-gap") :reveal #(#(second note)) :pattern "reserve ida order with ?thing")
    (Beat "count-early" "count-early" salim.id
      "Salim sets a separate count card beside the two remaining labeled bags. Rafi counts three for Ida and five for himself: eight still on the shelf. Salim adds Mina's handed-over four and gets the original twelve. The card stays where the group can inspect it; it does not claim either remaining bag has been given out."
      "The separate count card records eight rolls still on the shelf." :after #("heard-gap") :reveal #(#(countcard shelf.id)) :pattern "count the waiting orders with ?thing")
    (Beat "practice-wait" "practice-wait" rafi.id
      "Mara gives Rafi a small queue cue showing Ida's name before his. He puts it on the ledge, leaving room for a person to pass. He asks whether the cue means Ida's order may be taken by someone else. Salim says no; the cue shows the order of turns, while the labeled bag remains hers."
      "Rafi set a queue cue showing Ida's place before his." :after #("heard-gap") :reveal #(#(cue shelf.id)) :pattern "practice holding the place with ?thing")
    (Beat "next-choice" "choose-next" rafi.id
      "Rafi chooses to be served while Ida's order is held. Salim agrees because the bags are already separate and labeled. Mara moves Ida's bag to a marked waiting place on the same shelf; it remains hers. Rafi gets the next action, while Ida will need to return for her order."
      "Ida's order was reserved while Rafi went next." :after #("heard-gap") :group "queue" :reveal #(#(second note)) :pattern "choose to serve next with ?thing")
    (Beat "next-served" "serve-next" mara.id
      "Mara reads Rafi's label and hands him the bag of five. He checks his name. Salim marks the shelf record: Ida's three remain reserved; the other nine have been handed to their people. The waiting place and note are left for Ida, not treated as a completed handoff."
      "Rafi received five and Ida's three remain reserved." :after #("next-choice") :reveal #(#(third rafi.id)) :pattern "serve the next order with ?thing")
    (Beat "next-end" "finish-next" salim.id
      "Salim keeps Ida's labeled three at the shelf and will hand them to her when she returns. Rafi can leave with his five now; Mina already has four. Ida's place in the physical line was passed, but her order was not given away. The shelf record shows three still waiting."
      "Rafi was served; Ida's order remains for her." :after #("next-served") :pattern "finish serving next with ?thing")
    (Beat "wait-choice" "choose-wait" rafi.id
      "Rafi agrees to hold Ida's place. Mara leaves both labeled bags on the shelf and asks Rafi to wait. After a short while Ida returns from outside. She thanks him for waiting; Salim checks that her three are still reserved before giving Mara the next turn."
      "Rafi waited until Ida returned." :after #("heard-gap") :group "queue" :reveal #(#(ida.id shelf.id)) :pattern "choose to hold the place with ?thing")
    (Beat "ida-served" "serve-ida" mara.id
      "Mara reads Ida's label and hands her the bag of three. Ida checks her name. Salim changes the shelf record: five remain for Rafi. Rafi has waited longer but knows his own bag is still labeled and held; the queue has not given him Ida's rolls."
      "Ida received three and Rafi's five remain reserved." :after #("wait-choice") :reveal #(#(second ida.id)) :pattern "serve ida order with ?thing")
    (Beat "wait-end" "finish-wait" salim.id
      "Salim leaves Rafi's labeled five at the shelf for the next handoff. Ida takes her three, and Mina already has four. Rafi waited while Ida's place was held; his own order remains ready rather than being described as already received. The shelf record shows five still waiting."
      "Ida was served after the wait; Rafi's order remains ready." :after #("ida-served") :pattern "finish holding the place with ?thing"))
  :rooms [street.id shop.id shelf.id] :cast {salim.id street.id mara.id street.id mina.id street.id rafi.id street.id ida.id street.id}
  :props {slip.id shelf.id first shelf.id second shelf.id third shelf.id note shelf.id countcard None cue None}
  :local {countcard (Entity "item" "the waiting count card" #("count card") "A separate card records the eight rolls counted at the gap before the next handoff.") cue (Entity "item" "the queue cue" #("queue cue") "A separate cue showing Ida before Rafi in the queue.") first (Entity "item" "Mina's order of four rolls" #("first order" "mina order") "A labeled bag of four rolls for Mina.") second (Entity "item" "Ida's order of three rolls" #("ida order" "waiting order") "A labeled bag of three rolls reserved for Ida.") third (Entity "item" "Rafi's order of five rolls" #("rafi order" "next order") "A labeled bag of five rolls for Rafi.") note (Entity "feature" "the reserved-order place" #("reserved place") "A marked place at the Order Shelf for Ida's waiting bag.")}
  :fixtures [slip.id first second third note countcard cue] :open-holders {note "on"} :aliases {salim.id #("salim") mara.id #("mara") mina.id #("mina") rafi.id #("rafi") ida.id #("ida")}
  :answers {"what happened to the queue" result "how many rolls remain on the shelf" count-answer "where is ida's order" (fn [w] (at-item w second)) "where is rafi's order" (fn [w] (at-item w third))} :village village))
(defclass OrderQueue [story-type]
 (defn description [self item]
  (if (= item countcard)
   (cond (in "next-served" self.story) "The card records the earlier count of eight at the gap; three now remain for Ida." (in "ida-served" self.story) "The card records the earlier count of eight at the gap; five now remain for Rafi." True "The card records eight rolls at the gap: three for Ida and five for Rafi.")
  (if (= item slip.id)
   (cond (in "next-served" self.story) "The shelf record shows three rolls reserved for Ida after Mina and Rafi received their labeled bags." (in "ida-served" self.story) "The shelf record shows five rolls reserved for Rafi after Mina and Ida received their labeled bags." (in "first-served" self.story) "The shelf record shows eight rolls: Ida's three and Rafi's five." True "The shelf record begins with twelve rolls for Mina, Ida, and Rafi.")
   (.description (super) item)))))
(setv story-type OrderQueue)
(setv walkthroughs {"next-end" #("ask salim about the orders" "go to mill bakehouse" "go to order shelf" "serve the first order with mara" "ask rafi about the gap" "choose to serve next with rafi" "serve the next order with mara" "finish serving next with salim") "wait-end" #("ask salim about the orders" "go to mill bakehouse" "go to order shelf" "serve the first order with mara" "ask rafi about the gap" "choose to hold the place with rafi" "serve ida order with mara" "finish holding the place with salim")})
(setv optional-walkthroughs {"next-end" #("ask salim about the orders" "go to mill bakehouse" "go to order shelf" "serve the first order with mara" "ask rafi about the gap" "ask salim about the original twelve" "ask mina about the first handoff" "ask mara about ida order" "ask rafi about waiting" "ask mara about the labels" "ask salim about the stock slip" "ask mara about the reserved place" "ask salim about fairness" "ask mara about ida returning" "ask rafi how many are waiting" "ask rafi what each plan costs" "ask salim about the next handoff" "reserve ida order with mara" "count the waiting orders with salim" "practice holding the place with rafi" "choose to serve next with rafi" "serve the next order with mara" "finish serving next with salim")})
(when (and (= __name__ "__main__") (in "--play" sys.argv)) (play-connected story-type))
