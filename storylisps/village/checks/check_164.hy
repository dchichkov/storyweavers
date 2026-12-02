"The Quiet Pickup, a Violet Row and Rose Bend handoff with two kinds of clicking."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [at-item connected-story])
(import storylisps.village.checks.replay [run-story-check])

(setv village (Village)
      wipe (village.fact "violet-watchmaker-glass-bell-wipe")
      pickup (village.fact "violet-watchmaker-pickup-case")
      pickup-marker (village.fact "violet-watchmaker-pickup-case-location-marker")
      key (village.fact "violet-watchmaker-kit-bench-key")
      kiosk (village.fact "rose-bend-milk-kiosk")
      crate (village.fact "rose-bend-milk-kiosk-doorstep-crate")
      tag (village.fact "rose-bend-milk-kiosk-doorstep-crate-stock-tag")
      change (village.fact "rose-bend-milk-kiosk-change-slot")
      change-marker (village.fact "rose-bend-milk-kiosk-change-slot-location-marker")
      board (village.fact "rose-bend-milk-kiosk-milk-board")
      shop (village.one key.id "kept-at")
      bell (village.one wipe.id "kept-at")
      dian (village.one shop.id "stewards")
      abel (village.one shop.id "workers")
      tari (village.one kiosk.id "stewards")
      farah (village.one kiosk.id "workers")
      tariq (village.one farah.id "child")
      violet (village.one shop.id "street")
      rose (village.one kiosk.id "street")
      timer "farah-kitchen-timer"
      bottles "farah-two-return-bottles"
      carrier "farah-small-bottle-carrier"
      divider "kiosk-folded-card-divider"
      slot "kiosk-order-slit"
      porch "violet-public-pickup-shelf"
      delivery-rest "kiosk-bottle-rest")

(assert (= "tariq-bakr" tariq.id))
(assert (= shop.id (abel.one "works-at")))
(assert (= kiosk.id (farah.one "works-at")))
(assert (and (shop.allowed? "manage" dian.id) (kiosk.allowed? "manage" tari.id)))
(assert (in violet.id (rose.targets "joins")))
(for [room [shop bell pickup]] (assert (= "staff" (get room.fields "access"))))
(for [room [crate change board]]
  (assert (= kiosk.id (room.one "building")))
  (assert (= "public" (get room.fields "access"))))
(assert (and (= shop.id (bell.one "building")) (= shop.id (pickup.one "building"))))
(for [[thing owner room slot keeper] [[wipe shop bell "shelf" dian]
                                     [pickup-marker shop pickup "shelf" dian] [key shop shop "hook" dian]
                                     [tag kiosk crate "shelf" tari] [change-marker kiosk change "shelf" tari]]]
  (assert (= owner.id (thing.one "owner")))
  (assert (= (village.initial-placement thing.id) #(room.id slot)))
  (assert (thing.allowed? "shift" keeper.id)))
(assert (not (key.allowed? "shift" abel.id)))

(defn pickup-answer [world]
  (cond
    (and (= (.get world.positions timer) carrier) (= (.get world.positions divider) carrier))
      "The folded divider keeps the return bottles apart. Farah carried the boxed timer and bottles in one trip."
    (in "finish-two-carriers" world.story)
      "Farah took the bottles while Tariq carried the timer separately. Neither had to sort out the two noises by ear."
    True "Tariq and Farah are still testing which click belongs to which piece."))

(setv QuietPickup
  (connected-story
    "The Quiet Pickup" kiosk.id
    "You are Tariq Bakr. Farah has two empty return bottles to take from the kiosk and a repaired kitchen timer to collect from Abel. Both can fit in the little carrier. Last time something ticked in it, you unpacked the timer to see what had come loose. The bottles had been touching. Farah wants to hear the timer on its own once before you carry everything back."
    "Tell the clicks apart. Set up a quiet shared carrier or have each person carry a separate part of the pickup."
    {"finish-one-carrier" #("the-tick-without-the-clink" "Farah sets the carrier down on the shelf. You can still hear one sound, exactly where Abel said it would be.")
     "finish-two-carriers" #("two-hands-two-pickups" "Farah stops the bottles and you put your palm under the box. Both of you can hear what you brought.")}
    #((Beat "checked-return-pair" "ask-kiosk-return" tari.id
         "Tari checks the stock tag on the Doorstep Crate and sets the two clean empties into Farah's carrier. She asks you to leave it out of the way at the Milk Board until you're ready. Farah says the crate is for returns, whichever way the timer comes back."
         "Tari checked the crate and set out the two bottles for Farah. The carrier is at the Milk Board."
         :reveal #(#(bottles carrier) #(carrier board.id) #(tari.id change.id)) :pattern "ask ?thing about the bottles for return")
      (Beat "heard-slot-click" "compare-simple-clicks" change-marker.id
         "Tari shows you the Change Slot marker while he sets a little order slip on the ledge. The flap makes a single click when it falls. You lift the carrier to see whether the bottles make the same sound. There's a clink, then another when you tilt the handle back. It stops as soon as the carrier sits flat."
         "A single click came from the change flap. The bottles clinked only when the carrier moved."
         :after #("checked-return-pair") :reveal #(#(slot change.id) #(tari.id board.id) #(farah.id board.id))
         :pattern "compare the little clicks by ?thing")
      (Beat "packed-for-abel" "ask-for-separate-test" farah.id
         "Farah turns to the Milk Board so she can leave a note about when she'll return. She takes the carrier by both handles. “We'll test the timer while the bottles are on something still. Then you can tell me which sound goes on when you've stopped moving.”"
         "Farah brought the carrier to Abel for a separate listening check."
         :after #("heard-slot-click") :reveal #(#(carrier farah.id) #(farah.id violet.id))
         :pattern "ask ?thing to try the two noises separately")
      (Beat "read-cased-timer" "check-timer-before-carry" abel.id
         "At Violet Watchmaker, Dian wipes the Glass Bell so you can see the timer, then puts the wipe back. She uses the bench key to set the stand and hangs it up again. Abel lets you hear the timer working while it sits still. You hear a run of small ticks with the same time in between. The bottle carrier is still on the outside shelf."
         "Abel showed the steady tick while the carrier was still. Dian handled and returned her tools."
         :after #("packed-for-abel") :reveal #(#(carrier porch) #(timer bell.id))
         :pattern "ask ?thing to show the steady tick")
      (Beat "read-the-pickup-mark" "ask-which-ready" abel.id
         "Dian checks the Pickup Case marker and moves the boxed timer to its place. Abel asks you to watch his hand as he turns the box so you can see which one he's bringing out. “We'll put a folded divider between the two empties, or you can each take your own thing. Try listening again after you choose.”"
         "The correct timer is boxed and ready. A divider or separate carriers will keep the sounds easier to distinguish."
         :after #("read-cased-timer") :reveal #(#(timer pickup.id))
         :pattern "ask ?thing which parcel is ready")

      (Beat "fit-divider" "choose-divided-carrier" abel.id
         "You ask Abel to keep it all together. He brings out the boxed timer. Farah folds a clean piece of stiff card down between the bottles, then puts the box in the open pocket beside them. You lift one handle an inch and hear only the timer. Farah takes the whole carrier back with you."
         "The carrier has a divider between the bottles and a separate pocket for the boxed timer."
         :after #("read-the-pickup-mark") :group "carry-method"
         :reveal #(#(divider carrier) #(timer carrier) #(carrier farah.id) #(farah.id rose.id))
         :pattern "ask ?thing to test the divided carrier")
      (Beat "finish-one-carrier" "listen-on-return" delivery-rest
         "Farah sets the load on the return shelf by the Milk Board. You hold the carrier still with her and hear the same small even tick. She lifts the handles, and the bottles stay apart. You tell Tari the card can stay in until he empties the carrier."
         "The boxed timer and bottles came back in one carrier. The divider stopped the moving clink."
         :after #("fit-divider") :reveal #(#(carrier delivery-rest))
         :pattern "check the quiet carrier at ?thing")
      (Beat "split-the-load" "choose-separate-loads" abel.id
         "You ask Abel to hand you the box on its own. Farah takes the bottle carrier. You can hear a clink if she turns it, with none of the timer ticking in her load. Abel points out the flat end of the box so you know how to set it down when you get there."
         "Tariq carried the boxed timer separately. Farah took the bottles without any new divider."
         :after #("read-the-pickup-mark") :group "carry-method"
         :reveal #(#(timer "pack") #(carrier farah.id) #(farah.id rose.id))
         :pattern "ask ?thing for two separate loads")
      (Beat "finish-two-carriers" "put-down-own-box" board.id
         "Farah returns the bottles to the shelf. You show Tari which part made the steady sound by setting your box down beside the Milk Board. The two sounds are apart now, so he can hear the timer without waiting for the bottles to be put down. Farah can take her timer home by itself."
         "The bottles stayed in their carrier at the return shelf. The timer is separate at the Milk Board."
         :after #("split-the-load") :carry #(timer)
         :reveal #(#(timer board.id) #(carrier delivery-rest))
         :pattern "set the separate timer down by ?thing"))
    :rooms [kiosk.id crate.id change.id board.id rose.id violet.id shop.id bell.id pickup.id]
    :cast {tari.id crate.id farah.id kiosk.id abel.id violet.id}
    :props {wipe.id None pickup-marker.id None key.id None tag.id None change-marker.id None
            timer None bottles None carrier None divider None slot None porch violet.id delivery-rest board.id}
    :local {timer (Entity "item" "Farah's boxed timer" #("timer") "A repaired timer with a steady sound.")
            bottles (Entity "item" "the two return bottles" #("bottles") "Two empty bottles that can clink if they touch.")
            carrier (Entity "item" "the small carrier" #("carrier") "Two spaces with a separate open pocket.")
            divider (Entity "item" "the folded divider" #("divider") "Stiff card keeps the bottles from touching.")
            slot (Entity "feature" "the change flap" #("flap") "It makes one click when it falls.")
            porch (Entity "feature" "the outside pickup shelf" #("pickup shelf") "Abel can show completed work here without visitors entering.")
            delivery-rest (Entity "feature" "the return shelf" #("return shelf") "A flat place beside the Milk Board.")}
    :aliases {abel.id #("abel") farah.id #("farah") tari.id #("tari")}
    :fixtures [wipe.id pickup-marker.id key.id tag.id change-marker.id bottles carrier divider]
    :closed [shop.id bell.id pickup.id]
    :open-holders {carrier "in" delivery-rest "on" porch "on"}
    :answers {"what made the pickup quieter" pickup-answer
              "where is the timer" (fn [world] (at-item world timer))
              "where are the return bottles" (fn [world] (at-item world bottles True))
              "where is the divider" (fn [world] (at-item world divider))
              "where is the bench key" (fn [world] (at-item world key.id))
              "where is the wipe" (fn [world] (at-item world wipe.id))}
    :village village))

(when (= __name__ "__main__")
  (run-story-check QuietPickup
    {"finish-one-carrier" [["What made the pickup quieter?" "folded divider keeps the return bottles apart"]
                           ["Where is the timer?" "in the small carrier"]
                           ["Where are the return bottles?" "in the small carrier"]
                           ["Where is the divider?" "in the small carrier"]
                           ["Where is the bench key?" "at Violet Watchmaker"]
                           ["Where is the wipe?" "at Glass Bell"]]
     "finish-two-carriers" [["What made the pickup quieter?" "Tariq carried the timer separately"]
                            ["Where is the timer?" "at Milk Board"]
                            ["Where are the return bottles?" "in the small carrier"]
                            ["Where is the divider?" "haven't found"]
                            ["Where is the bench key?" "at Violet Watchmaker"]
                            ["Where is the wipe?" "at Glass Bell"]]}))
