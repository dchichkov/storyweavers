"The First Cup, a Dock End queue that can teach its next customer how to order."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [at-item connected-story])
(import storylisps.village.checks.replay [run-story-check])

(setv village (Village)
      barred-marker (village.fact "willow-fuel-shed-barred-door-location-marker")
      fuel-board (village.fact "willow-fuel-shed-kit-inventory-board")
      stall (village.fact "dock-tea-stall")
      counter (village.fact "dock-tea-stall-steam-counter")
      token (village.fact "dock-tea-stall-steam-counter-claim-token")
      queue (village.fact "dock-tea-stall-queue-turn")
      queue-marker (village.fact "dock-tea-stall-queue-turn-location-marker")
      used (village.fact "dock-tea-stall-used-cups-tray")
      scoop (village.fact "dock-tea-stall-used-cups-tray-sorting-scoop")
      dish (village.fact "dock-tea-stall-kit-change-dish")
      barred (village.one barred-marker.id "kept-at")
      fuel-shed (village.one fuel-board.id "kept-at")
      liv (village.one fuel-shed.id "stewards")
      salma (village.one stall.id "workers")
      vik (village.one stall.id "stewards")
      fia (village.fact "fia-saab")
      mo (village.fact "mo-aster")
      willow (village.one fuel-shed.id "street")
      dock (village.one stall.id "street")
      crate "stall-sealed-fuel-crate"
      cup "stall-first-clean-cup"
      side-shelf "queue-low-shelf"
      practice-spot "queue-practice-mark")

(assert (in salma.id (fia.targets "parent")))
(assert (= liv.id (mo.one "parent")))
(assert (= stall.id (salma.one "works-at")))
(assert (in dock.id (willow.targets "joins")))
(assert (and (fuel-shed.allowed? "manage" liv.id) (stall.allowed? "manage" vik.id)))
(for [room [counter queue used]]
  (assert (= stall.id (room.one "building")))
  (assert (= "public" (get room.fields "access"))))
(for [room [fuel-shed barred]] (assert (= "staff" (get room.fields "access"))))
(for [[item owner room slot staff] [[barred-marker fuel-shed barred "shelf" liv] [fuel-board fuel-shed fuel-shed "hook" liv]
                                    [token stall counter "shelf" vik] [queue-marker stall queue "shelf" vik]
                                    [scoop stall used "shelf" vik] [dish stall stall "hook" vik]]]
  (assert (= owner.id (item.one "owner")))
  (assert (= (village.initial-placement item.id) #(room.id slot)))
  (assert (item.allowed? "shift" staff.id)))
(assert (= 4 (get dish.fields "count")))

(defn first-answer [world]
  (cond
    (= (.get world.positions cup) liv.id)
      "Salma served Liv the first tea while Mo called the ready order from the Queue Turn."
    (= (.get world.positions cup) practice-spot)
      "The first clean cup stayed empty for Mo's practice round. Liv's tea is still first in the service queue."
    True "Salma hasn't used the first clean cup yet."))

(setv FirstCup
  (connected-story
    "The First Cup" willow.id
    "You are Fia Saab. At the Dock Tea Stall your mother Salma is waiting for a new kettle to get going. Liv has the stall's supply order at Willow Fuel Shed. Mo wants to know why taking a cup to the turn in the queue is different from taking the little token to the Steam Counter. They asked right as someone else needed to get past."
    "Find out how the first cup can help Mo learn the queue. Let Liv decide whether she'd rather have her tea first."
    {"serve-liv" #("the-first-tea-goes-out" "Mo calls out once, then waits while Liv sets her gloves down. The cup is in Liv's hands before anybody has to tell Mo what came next.")
     "teach-first" #("a-turn-with-an-empty-cup" "Mo taps the rim of the empty cup and tells the next person where to get the token. Liv can see the whole trip from where she waits.")}
    #((Beat "checked-fuel" "ask-supply-order" liv.id
         "Liv gestures through the staff door with the Barred Door marker to ask you to wait on the pavement. She checks the spare fuel against her inventory board and brings out the closed crate herself. “Salma can serve once her kettle comes back. Mo and I will take the crate with us.”"
         "Liv checked the order, closed the fuel shed and took the sealed crate. Fia stayed outside."
         :reveal #(#(crate liv.id) #(liv.id queue.id) #(mo.id queue.id))
         :pattern "ask ?thing what is ready for the stall")
      (Beat "cleared-used-side" "ask-clean-side" vik.id
         "At the Used Cups Tray, Vik uses the sorting scoop to move wet stirrers into a separate bin, then sets it back. From the far end, Salma shows you the one clean cup she's set apart. More are being washed. You keep the clean side clear for her and step away from the used cups."
         "Vik cleared the Used Cups Tray. The one available clean cup is separate at the Steam Counter."
         :after #("checked-fuel") :reveal #(#(cup counter.id)) :pattern "ask ?thing which cups are ready")
      (Beat "set-first-order" "ask-counter-order" salma.id
         "Salma sees Liv's crate has reached the counter and tells you the kettle can come on. She asks Vik to set out the claim token, then points Mo toward the Queue Turn. “You order there. When a cup is ready, show the token here. If somebody needs change, Vik does that before they come round.”"
         "Salma explained ordering, waiting and collecting. Vik set out a claim token for the first order."
         :after #("cleared-used-side") :reveal #(#(crate counter.id) #(token.id side-shelf) #(vik.id queue.id))
         :pattern "ask ?thing how the first order works")
      (Beat "heard-queue-question" "check-change-and-turn" mo.id
         "Mo waits beneath the Queue Turn marker and looks up at its back. “I thought this was where you bring the cup back,” they say. Vik shows them the difference between the claim token and the four pieces of change in his dish. He counts the change into his palm and puts it straight back. Mo steps to the side away from the next buyer."
         "The token belongs to a claim and the change stays in Vik's dish. Mo has a clear place to try the turn."
         :after #("set-first-order") :pattern "ask ?thing where the token should go")
      (Beat "offered-first-turn" "ask-first-preference" liv.id
         "Liv takes her gloves off and says she's first for the tea. “I'm happy to wait if Mo wants to walk it with nothing hot in their hands. Or your mum can bring my tea now and Mo can tell me when to step out of the queue. I can see the end from here either way.”"
         "Liv agreed to keep her place while Mo either calls the ready order or practices with an empty cup."
         :after #("heard-queue-question") :pattern "ask ?thing how she wants to wait")
      (Beat "ready-first-tea" "choose-tea-first" salma.id
         "You ask Salma to make Liv's tea in the clean cup. While she pours, Vik puts the claim token in Liv's hand. Mo stays far enough back to see her take it. Salma says, “When I put the cup down, tell Liv it's ready.”"
         "Salma used the clean cup for Liv's tea. Vik issued the token to Liv and Mo will call her forward."
         :after #("offered-first-turn") :group "first-cup-use"
         :reveal #(#(token.id liv.id) #(vik.id counter.id)) :pattern "ask ?thing to pour the first tea")
      (Beat "serve-liv" "call-the-cup" mo.id
         "Salma puts the cup on the counter and lifts her hand. Mo says 'Liv' and waits for Liv to turn. Liv trades the token back to Vik and takes her own tea from Salma. She points past the corner to the Used Cups Tray so Mo can see exactly where she'll go when she's finished."
         "Liv took the first tea. Mo called her in order and Vik returned the token to the counter."
         :after #("ready-first-tea")
         :reveal #(#(cup liv.id) #(token.id counter.id)) :pattern "call the first order with ?thing")
      (Beat "ready-empty-practice" "choose-empty-first" vik.id
         "You ask Vik for the empty practice. He checks with Liv and sets the empty cup on the low spot for Mo. He loans Mo the token to walk the last turn with, and Salma keeps Liv's order first while you watch. “This cup stays empty till we've done it once,” she says."
         "The clean cup is on the practice mark. Vik lent the token for one dry run."
         :after #("offered-first-turn") :group "first-cup-use"
         :reveal #(#(cup practice-spot) #(token.id mo.id)) :pattern "ask ?thing to show the empty turn")
      (Beat "teach-first" "walk-the-order" mo.id
         "Mo takes the token round the marker, puts it flat on the low shelf, and sets one finger on the empty cup. “This is where I'd say mine,” they tell you. Vik takes back the token and puts it beside Liv's waiting order. Mo walks the way once again before Salma starts to pour."
         "Mo practiced the whole route without a hot cup. Vik put the token back by Liv's first order."
         :after #("ready-empty-practice")
         :reveal #(#(token.id side-shelf)) :pattern "practice the whole turn with ?thing"))
    :rooms [willow.id fuel-shed.id barred.id dock.id stall.id counter.id queue.id used.id]
    :cast {liv.id willow.id mo.id willow.id vik.id used.id salma.id counter.id}
    :props {barred-marker.id None fuel-board.id None token.id None queue-marker.id None scoop.id None dish.id None
            crate None cup None side-shelf queue.id practice-spot queue.id}
    :local {crate (Entity "feature" "the sealed supply crate" #("crate") "Liv checked it out herself. It stays closed outside work.")
            cup (Entity "item" "the first clean cup" #("cup") "A clean cup Salma set out for the first order.")
            side-shelf (Entity "feature" "the low claim shelf" #("shelf") "A spot beside the turn for the first order.")
            practice-spot (Entity "feature" "the dry practice mark" #("mark") "A short route to try with an empty cup.")}
    :aliases {liv.id #("liv") mo.id #("mo") vik.id #("vik") salma.id #("salma")}
    :fixtures [barred-marker.id fuel-board.id token.id queue-marker.id scoop.id dish.id cup]
    :closed [fuel-shed.id barred.id]
    :open-holders {side-shelf "on" practice-spot "on"}
    :answers {"what was the first cup for" first-answer
              "where is the clean cup" (fn [world] (at-item world cup))
              "where is the claim token" (fn [world] (at-item world token.id))
              "where is the change dish" (fn [world] (at-item world dish.id))
              "where is the sorting scoop" (fn [world] (at-item world scoop.id))}
    :village village))

(when (= __name__ "__main__")
  (run-story-check FirstCup
    {"serve-liv" [["What was the first cup for?" "served Liv the first tea"]
                   ["Where is the clean cup?" "Liv Aster has"]
                   ["Where is the claim token?" "at Steam Counter"]
                   ["Where is the change dish?" "at Dock Tea Stall"]
                   ["Where is the sorting scoop?" "at Used Cups Tray"]]
     "teach-first" [["What was the first cup for?" "stayed empty for Mo's practice round"]
                    ["Where is the clean cup?" "on the dry practice mark"]
                    ["Where is the claim token?" "on the low claim shelf"]
                    ["Where is the change dish?" "at Dock Tea Stall"]
                    ["Where is the sorting scoop?" "at Used Cups Tray"]]}))
