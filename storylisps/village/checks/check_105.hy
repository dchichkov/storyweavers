"The Tick in the Case, two uncertain clocks and one test interval on Clock Lane."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [at-item connected-story])
(import storylisps.village.checks.replay [run-story-check])

(setv village (Village)
      room (village.fact "hazelcross-clock-room")
      case (village.fact "hazelcross-clock-room-pendulum-case")
      case-marker (village.fact "hazelcross-clock-room-pendulum-case-location-marker")
      stool (village.fact "hazelcross-clock-room-timing-stool")
      stool-marker (village.fact "hazelcross-clock-room-timing-stool-location-marker")
      shelf (village.fact "hazelcross-clock-room-key-shelf")
      slip (village.fact "hazelcross-clock-room-key-shelf-stock-slip")
      porch (village.fact "hazelcross-clock-room-queue-porch")
      porch-marker (village.fact "hazelcross-clock-room-queue-porch-location-marker")
      key (village.fact "hazelcross-clock-room-kit-bench-key")
      huw (village.one room.id "stewards")
      lane (village.one room.id "street")
      pio (village.fact "pio-kish")
      rosa (village.fact "rosa-dale")
      santi (village.fact "santi-vega")
      slow "kish-running-clock"
      still "dale-stopped-clock"
      reference "huw-reference-watch"
      time-card "clock-rate-card"
      stopped-tag "clock-still-tag"
      test-tray "porch-test-tray")

(assert (= lane.id (.one (village.one rosa.id "home") "street")))
(assert (= "inspector" (get pio.fields "role")))
(assert (room.allowed? "manage" huw.id))
(for [place [case stool shelf porch]] (assert (= room.id (place.one "building"))))
(for [place [room case stool shelf]] (assert (= "staff" (get place.fields "access"))))
(assert (= "public" (get porch.fields "access")))
(assert (= "outside" (get porch.fields "setting")))
(assert (in porch.id (village.adjacent lane.id)))
(for [[thing place slot] [[case-marker case "shelf"] [stool-marker stool "shelf"]
                          [slip shelf "shelf"] [porch-marker porch "shelf"] [key room "hook"]]]
  (assert (= room.id (thing.one "owner")))
  (assert (= (village.initial-placement thing.id) #(place.id slot)))
  (assert (thing.allowed? "shift" huw.id)))
(assert (= 9 (get slip.fields "count")))

(defn slow-answer [world]
  (cond
    (= (.get world.positions time-card) pio.id)
      "Pio saw eight minutes pass on his clock while ten passed on the reference watch. Huw kept his running clock for adjustment."
    (= (.get world.positions slow) pio.id)
      "Pio's clock is running. Huw couldn't finish an accurate rate check this visit."
    True "Pio's clock is ticking. Its rate hasn't been measured yet."))

(defn still-answer [world]
  (cond
    (in "confirm-running" world.story)
      "Rosa's clock was stopped. It went home ticking after Huw checked it against his watch."
    (= (.get world.positions stopped-tag) still)
      "Rosa's clock stayed stopped and is marked to wait in the Pendulum Case."
    True "We're still checking Rosa's clock."))

(setv TickInCase
  (connected-story
    "The Tick in the Case" lane.id
    "You are Santi Vega. Two neighbors have brought their clocks to Huw at 42 Clock Lane. Rosa says hers is stuck at a time she remembers from breakfast. Pio says his was wrong when he left the house, even though he can hear it tick. They're both saying their clock doesn't tell time. The sound from the two boxes is different."
    "Find out how the clocks are wrong. Help Huw choose which one to check against his watch before the next visitors arrive."
    {"confirm-running" #("rosa-hears-it-start" "Rosa doesn't put the clock down to see whether it will go quiet. She has heard it keep on through one whole minute.")
     "confirm-slow" #("two-minutes-missing" "Pio counts the two extra marks with the tip of one finger. “That's where my spare time went,” he says.")}
    #((Beat "stood-clear" "find-porch-queue" porch-marker.id
         "Huw turns the Queue Porch marker to leave a clear way beside the shallow tray. Rosa puts her clock down first. Pio holds his on both palms until you show him the free corner. Both can stand here and hear without anyone following Huw through the staff door."
         "Both clocks are on the outside tray and the marked entrance stays clear."
         :reveal #(#(slow test-tray) #(still test-tray)) :pattern "find the clear waiting place by ?thing")
      (Beat "heard-rosa" "ask-stopped-owner" rosa.id
         "Rosa tells you she saw the hands where they are when the kettle clicked off. You wait while she points to the line between numbers. The hand stays put. There is no tick when Huw bends close. “I'd like to know if I can hear it again from the table,” she says."
         "Rosa's clock stayed at the same place with no tick. She wants a dependable kitchen clock."
         :after #("stood-clear") :pattern "ask ?thing what her clock did")
      (Beat "heard-pio" "ask-running-owner" pio.id
         "Pio's clock ticks all the way through his answer. “I set it yesterday, walked to inspect a job, and came back thinking I had more time than I did. I might have read it wrong.” You wait for the tiny minute hand to cross a line. It moves while Rosa's stays put."
         "Pio's clock is moving but may be losing time. Its movement alone can't tell you the rate."
         :after #("heard-rosa") :pattern "ask ?thing what his clock did")
      (Beat "marked-case" "ask-test-spaces" huw.id
         "Huw takes the still clock inside and puts its name by the Pendulum Case marker so it won't be mistaken for a checked one. He comes back with his reference watch, then points through the door to the Timing Stool marker. “It's always level there. If I'm watching a moving clock for rate, I read it twice and compare how far both hands went between those readings.”"
         "Huw tagged the stopped clock at the case. The marked Timing Stool is ready for an interval check."
         :after #("heard-pio") :reveal #(#(still case.id) #(stopped-tag still) #(reference huw.id))
         :pattern "ask ?thing what each test would show")
      (Beat "counted-keys" "ask-ready-tools" huw.id
         "Huw checks the Key Shelf slip, runs a finger past all nine pieces and takes the right winding key from the set. He uses the bench key on the adjustable support, then hangs it back. “There's a little time before the next queue. I can get Rosa's going and watch for it to stop again, or use the longer comparison to see how far Pio's loses. Either way, I'll say which part I actually checked.”"
         "Huw checked the stock and set the support. He has one uninterrupted period for the next test."
         :after #("marked-case") :pattern "ask ?thing what he can check next")

      (Beat "chose-stopped" "choose-stopped-test" huw.id
         "You ask to hear Rosa's clock first. Huw checks it inside and brings it to the outside tray when it ticks. He puts his watch beside it, shows you the next minute mark and asks you and Rosa to wait until the hand actually crosses it. Pio can take his running clock back and compare it at home."
         "Huw got Rosa's clock moving and set the reference beside it. Pio took his clock for a later rate check."
         :after #("counted-keys") :group "which-test"
         :reveal #(#(still test-tray) #(slow pio.id) #(reference test-tray) #(stopped-tag huw.id))
         :pattern "ask ?thing to check the stopped clock first")
      (Beat "confirm-running" "listen-through-minute" test-tray
         "You wait with Rosa until the hand crosses the mark. It ticks through all the quiet that follows. Huw lets her take it once he's heard that part. Pio says he'll see how far his clock goes while the lunch oven warms. You tell him to write down the start as well as the finish."
         "Rosa took her clock running. Pio's clock still needs its own measured interval."
         :after #("chose-stopped") :reveal #(#(still rosa.id) #(reference huw.id))
         :pattern "listen through a minute at ?thing")

      (Beat "chose-rate" "choose-rate-test" huw.id
         "You ask to measure Pio's clock. Huw sets it at the Timing Stool, marks the starting reading and does the same for his watch. You and Pio wait near the porch marker while Rosa identifies her stopped clock by its tag through the doorway. She says Huw can hold it until he has time to watch it start."
         "Pio's clock and the reference are being compared at the stool. Rosa agreed to leave hers in the case."
         :after #("counted-keys") :group "which-test"
         :reveal #(#(slow stool.id) #(reference stool.id)) :pattern "ask ?thing to measure the running clock")
      (Beat "confirm-slow" "compare-end-times" pio.id
         "Ten minutes later, Huw comes back with the end readings. On Pio's clock, only eight minutes have passed. “If its hands had just been set wrong,” Pio says, “it could still move ten minutes while the watch does.” He takes the card with both readings. Huw leaves the clock on the stool for adjustment and Rosa's remains tagged in the case."
         "Pio has the two readings and knows his clock loses time. Huw kept both clocks for the work they need."
         :after #("chose-rate") :reveal #(#(time-card pio.id) #(reference huw.id))
         :pattern "compare the two end readings with ?thing"))
    :rooms [lane.id porch.id room.id case.id stool.id shelf.id]
    :cast {huw.id porch.id rosa.id porch.id pio.id porch.id}
    :props {case-marker.id None stool-marker.id None slip.id None porch-marker.id None key.id None
            slow None still None reference None time-card None stopped-tag None test-tray porch.id}
    :local {slow (Entity "item" "Pio's clock" #("running clock") "The clock ticks between readings.")
            still (Entity "item" "Rosa's clock" #("stopped clock") "Rosa brought it because both hands had stopped moving.")
            reference (Entity "item" "Huw's reference watch" #("watch") "Huw uses this watch to compare the elapsed time.")
            time-card (Entity "item" "the time comparison card" #("card") "Two starts and two end readings.")
            stopped-tag (Entity "item" "the stopped clock tag" #("tag") "Huw uses this to keep a stopped clock distinct from checked clocks.")
            test-tray (Entity "feature" "the outside test tray" #("tray") "Low enough to see a clock face without blocking the door.")}
    :aliases {huw.id #("huw") pio.id #("pio") rosa.id #("rosa") porch-marker.id #("porch marker")}
    :fixtures [case-marker.id stool-marker.id slip.id porch-marker.id key.id slow still reference time-card stopped-tag]
    :closed [room.id case.id stool.id shelf.id]
    :open-holders {test-tray "on" still "on"}
    :answers {"what was wrong with pio's clock" slow-answer
              "what happened to rosa's clock" still-answer
              "where is the stopped clock tag" (fn [world] (at-item world stopped-tag))
              "where is the bench key" (fn [world] (at-item world key.id))
              "where is pio's clock" (fn [world] (at-item world slow))
              "where is rosa's clock" (fn [world] (at-item world still))}
    :village village))

(when (= __name__ "__main__")
  (run-story-check TickInCase
    {"confirm-running" [["What was wrong with Pio's clock?" "couldn't finish an accurate rate check"]
                         ["What happened to Rosa's clock?" "went home ticking"]
                         ["Where is Rosa's clock?" "Rosa Dale has"]
                         ["Where is Pio's clock?" "Pio Kish has"]
                         ["Where is the stopped clock tag?" "Huw Lang has"]
                         ["Where is the bench key?" "at Hazelcross Clock Room"]]
     "confirm-slow" [["What was wrong with Pio's clock?" "eight minutes pass on his clock while ten passed"]
                     ["What happened to Rosa's clock?" "stayed stopped"]
                     ["Where is Rosa's clock?" "at Pendulum Case"]
                     ["Where is Pio's clock?" "at Timing Stool"]
                     ["Where is the stopped clock tag?" "on Rosa's clock"]
                     ["Where is the bench key?" "at Hazelcross Clock Room"]]}))
