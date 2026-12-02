"The Wind on the Reading Step, a Primrose errand with two different weather observations."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [at-item connected-story])
(import storylisps.village.checks.replay [run-story-check])

(setv village (Village)
      notice (village.fact "rose-bend-milk-kiosk-milk-board-notice-card")
      dish (village.fact "rose-bend-milk-kiosk-kit-change-dish")
      hut (village.fact "meadow-weather-hut")
      scale (village.fact "meadow-weather-hut-rain-scale")
      weight (village.fact "meadow-weather-hut-rain-scale-check-weight")
      dial (village.fact "meadow-weather-hut-wind-dial")
      marker (village.fact "meadow-weather-hut-wind-dial-location-marker")
      step (village.fact "meadow-weather-hut-reading-step")
      mat (village.fact "meadow-weather-hut-reading-step-grip-mat")
      gauge (village.fact "meadow-weather-hut-kit-gauge")
      kiosk (village.one dish.id "kept-at")
      board (village.one notice.id "kept-at")
      tari (village.one kiosk.id "stewards")
      will (village.one hut.id "stewards")
      arno (village.fact "arno-noel")
      rose (village.one kiosk.id "street")
      primrose (village.one hut.id "street")
      packet "kiosk-order-slips"
      report "arno-timed-weather-note"
      sill "reading-step-report-clip"
      rain-edge "rose-dark-paving-edge"
      inner-counter "kiosk-inner-dry-counter")

(assert (in will.id (tari.targets "housemate")))
(assert (= primrose.id (.one (village.one arno.id "home") "street")))
(assert (in primrose.id (rose.targets "joins")))
(assert (and (hut.allowed? "manage" will.id) (kiosk.allowed? "manage" tari.id)))
(assert (= kiosk.id (board.one "building")))
(for [room [scale dial step]] (assert (= hut.id (room.one "building"))))
(for [room [hut scale dial]] (assert (= "staff" (get room.fields "access"))))
(assert (= "public" (get step.fields "access")))
(assert (= "outside" (get step.fields "setting")))
(assert (in step.id (village.adjacent primrose.id)))
(for [[item owner room slot keeper] [[notice kiosk board "shelf" tari] [dish kiosk kiosk "hook" tari]
                                    [weight hut scale "shelf" will] [marker hut dial "shelf" will]
                                    [mat hut step "shelf" will] [gauge hut hut "hook" will]]]
  (assert (= owner.id (item.one "owner")))
  (assert (= (village.initial-placement item.id) #(room.id slot)))
  (assert (item.allowed? "shift" keeper.id)))
(assert (= 4 (get dish.fields "count")))

(defn reading-answer [world]
  (cond
    (= (.get world.positions report) sill)
      "Two readings had different wind directions. Will posted both with their times, and Tari kept the order slips with him."
    (= (.get world.positions report) notice.id)
      "The gauge showed no further rain during the check. The pavement at the kiosk was still wet. The slips are on the dry inside counter."
    True "Will and Arno have one reading and need a second look."))

(setv WindOnReadingStep
  (connected-story
    "The Wind on the Reading Step" board.id
    "You are Arno Noel. Tari wants to set out paper orders at the milk kiosk, but the wind has already picked one up by a corner. He asks what he can sensibly tell people while they wait for the next order. At the weather hut, Will has just made his first reading since the shower. Tari sends you round to see what changes before he moves the slips."
    "Check what Will actually measured. Decide what to tell people about the changing wind or the paving that is still wet."
    {"post-two-wind-readings" #("wind-from-two-directions" "Someone reads the two times on your card before looking up at the wind arrow. They call Will over to tell him it has moved again.")
     "post-wet-paving-note" #("dry-ink-wet-paving" "Tari can reach the next order without stepping out. There is still a dark edge at the door after the last drop has stopped falling.")}
    #((Beat "saw-the-wet-order" "ask-kiosk-needs" tari.id
         "Tari turns the notice card on the Milk Board so you can read it past his elbow. He counts four pieces of change in the dish and puts the dish back before he lets you look at the orders. One paper corner is wet. “Tell me what you saw and when. I'll keep the orders on my side until you come round.”"
         "Tari checked the change and kept the order slips with him. He asked for a timed observation."
         :reveal #(#(packet tari.id)) :pattern "ask ?thing what the orders need")
      (Beat "read-the-step" "check-waiting-place" step.id
         "Will puts the grip mat flat at the side of the Reading Step. You can see through to the inside without standing where the door swings. A scrap of paper at the report clip lifts once and settles, then lifts from the other edge."
         "Will set the mat at the public Reading Step. Arno can observe without entering or blocking the door."
         :after #("saw-the-wet-order") :pattern "check where to watch at ?thing")
      (Beat "saw-baseline" "check-rain-reading" will.id
         "Inside, Will sets the Rain Scale check weight on its pan for a moment. It reaches the same mark he expected and he puts the weight back. Then he takes his gauge off its hook and writes the rain level beside 3:10. “That's what was in it after the shower. We'll see whether any more has fallen when we check again.”"
         "Will checked the scale with its weight and made a timed starting reading of the gauge."
         :after #("read-the-step") :reveal #(#(gauge.id scale.id)) :pattern "ask ?thing how he checked the rain")
      (Beat "read-moving-dial" "check-wind-direction" will.id
         "Will turns the marker at the Wind Dial toward you so you can see which way is which through the glass. At 3:10 the arrow pointed along the road. You look up and it has already swung toward the side wall. He asks you which direction you'd write if you only wrote one."
         "The first reading pointed along the road. A later glance already showed a different direction."
         :after #("saw-baseline") :pattern "ask ?thing which way the wind points")
      (Beat "agreed-honest-check" "pick-observation" will.id
         "You say you'd want the time beside whichever way it was pointing. Will gives you a card. “You can put two readings on here and leave them at the step. Or bring Tari the change in the gauge and the state of his pavement. The gauge can't tell you what the ground looks like.”"
         "Arno can post two timed directions or combine the rain reading with a look at the kiosk paving."
         :after #("read-moving-dial") :reveal #(#(report "pack")) :pattern "ask ?thing what to write down")

      (Beat "timed-the-wind" "record-second-direction" will.id
         "You wait while the door opens and closes twice. At 3:13 Will tells you to look again. The arrow points toward the side wall. You write both directions with both times and leave space under them. Will returns the gauge to its hook when he has finished with it."
         "Arno has two directions with separate times. Will put the gauge back in the hut."
         :after #("agreed-honest-check") :group "observation-method" :carry #(report)
         :reveal #(#(gauge.id hut.id)) :pattern "record two wind directions with ?thing")
      (Beat "post-two-wind-readings" "clip-timed-directions" sill
         "You put the two readings in the clip where they can be read from the mat. You tell Will why Tari is giving the slips out by hand at the kiosk. Will asks if he should cross out the older direction. You leave both visible and point to the times so a reader can see the order."
         "The two timed directions stayed at the step. Tari kept the order slips in his own hands."
         :after #("timed-the-wind") :carry #(report)
         :reveal #(#(report sill)) :pattern "post the two times at ?thing")
      (Beat "timed-the-rain" "record-second-rain" will.id
         "At 3:13, Will shows you the gauge again. There is no change since his first look. He puts it back on its hook. You write 'no more rain in this interval' and leave a line for the paving. Will says to save that line until you get back to Rose Bend."
         "There was no change in the gauge during the interval. The rain note still needs a pavement check."
         :after #("agreed-honest-check") :group "observation-method" :carry #(report)
         :reveal #(#(gauge.id hut.id)) :pattern "record the later rain reading with ?thing")
      (Beat "checked-wet-paving" "look-at-kiosk-paving" rain-edge
         "Back at the kiosk you can see a dark band of paving under the edge of the door even though nothing is falling. You stand aside and mark 'still wet here' under the time on the card. Tari asks you to bring it in where he can read it."
         "The paving remained wet after the gauge stopped changing. Arno added the local observation."
         :after #("timed-the-rain") :carry #(report) :pattern "check for wet paving by ?thing")
      (Beat "post-wet-paving-note" "post-kiosk-reading" tari.id
         "Tari copies the two observations beside his notice on the Milk Board. He makes room on the inside counter and puts the paper orders there, away from the wet edge. You leave him the card to show the next person who asks when it was checked."
         "The note connects the no-new-rain reading with wet paving. Tari moved the slips to the inside counter."
         :after #("checked-wet-paving") :carry #(report)
         :reveal #(#(report notice.id) #(packet inner-counter)) :pattern "give the pavement note to ?thing"))
    :rooms [kiosk.id board.id rose.id primrose.id hut.id scale.id dial.id step.id]
    :cast {tari.id board.id will.id step.id}
    :props {notice.id None dish.id None weight.id None marker.id None mat.id None gauge.id None
            packet None report None sill step.id rain-edge rose.id inner-counter kiosk.id}
    :local {packet (Entity "item" "the paper order slips" #("orders") "The next orders Tari has to keep dry.")
            report (Entity "item" "the timed observation card" #("card") "Two timed readings or one interval plus the paving.")
            sill (Entity "feature" "the reading step clip" #("clip") "The waiting place can see the card from here.")
            rain-edge (Entity "feature" "the dark paving edge" #("paving") "The band beside the kiosk door stays dark after a shower.")
            inner-counter (Entity "feature" "the dry inside counter" #("counter") "A flat place for Tari's dry orders.")}
    :aliases {will.id #("will") tari.id #("tari")}
    :fixtures [notice.id dish.id weight.id marker.id mat.id gauge.id packet]
    :closed [hut.id scale.id dial.id]
    :open-holders {sill "in" notice.id "on" inner-counter "on"}
    :answers {"what could people tell from the reading" reading-answer
              "where is the observation card" (fn [world] (at-item world report))
              "where are the order slips" (fn [world] (at-item world packet True))
              "where is the gauge" (fn [world] (at-item world gauge.id))
              "where is the check weight" (fn [world] (at-item world weight.id))
              "where is the change dish" (fn [world] (at-item world dish.id))}
    :village village))

(when (= __name__ "__main__")
  (run-story-check WindOnReadingStep
    {"post-two-wind-readings" [["What could people tell from the reading?" "different wind directions"]
                               ["Where is the observation card?" "in the reading step clip"]
                               ["Where are the order slips?" "Tari Day has"]
                               ["Where is the gauge?" "at Meadow Weather Hut"]
                               ["Where is the check weight?" "at Rain Scale"]
                               ["Where is the change dish?" "at Rose Bend Milk Kiosk"]]
     "post-wet-paving-note" [["What could people tell from the reading?" "pavement at the kiosk was still wet"]
                            ["Where is the observation card?" "on Milk Board notice card"]
                            ["Where are the order slips?" "on the dry inside counter"]
                            ["Where is the gauge?" "at Meadow Weather Hut"]
                            ["Where is the check weight?" "at Rain Scale"]
                            ["Where is the change dish?" "at Rose Bend Milk Kiosk"]]}))
