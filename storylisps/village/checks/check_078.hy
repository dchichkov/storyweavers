"The Free Wheel, a Fernwick bike lesson made with a single checked bicycle."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [at-item connected-story])
(import storylisps.village.checks.replay [run-story-check])

(setv village (Village)
      shed (village.fact "fernwick-bike-shed")
      pump (village.fact "fernwick-bike-shed-pump-shelf")
      slip (village.fact "fernwick-bike-shed-pump-shelf-stock-slip")
      tray (village.fact "fernwick-bike-shed-chain-tray")
      scoop (village.fact "fernwick-bike-shed-chain-tray-sorting-scoop")
      winter (village.fact "fernwick-bike-shed-winter-rack")
      peg (village.fact "fernwick-bike-shed-winter-rack-rack-peg")
      board (village.fact "fernwick-bike-shed-kit-inventory-board")
      print-room (village.fact "cress-print-room")
      stamp-desk (village.fact "cress-print-room-stamp-desk")
      beth (village.one shed.id "stewards")
      miles (village.one print-room.id "stewards")
      sam (village.one shed.id "workers")
      ewan (village.fact "ewan-knox")
      tom (village.fact "tom-gill")
      hill (village.one shed.id "street")
      fern (village.one print-room.id "street")
      bike "shed-checked-bike"
      sample-wheel "shed-sample-wheel"
      service-stand "shed-public-stand"
      bike-stand "shed-bike-support"
      flat-end "shed-level-bay"
      proof "shed-wheel-print-proof"
      printed "shed-wheel-lesson-print"
      easel "shed-lesson-easel")

(assert (in beth.id (ewan.targets "parent")))
(assert (in miles.id (ewan.targets "parent")))
(assert (in fern.id (hill.targets "joins")))
(assert (and (shed.allowed? "manage" beth.id) (print-room.allowed? "manage" miles.id)))
(for [room [pump tray winter]] (assert (= shed.id (room.one "building"))))
(assert (= print-room.id (stamp-desk.one "building")))
(for [room [shed pump tray winter print-room stamp-desk]] (assert (= "staff" (get room.fields "access"))))
(for [[thing room slot] [[slip pump "shelf"] [scoop tray "shelf"] [peg winter "shelf"] [board shed "hook"]]]
  (assert (= shed.id (thing.one "owner")))
  (assert (= (village.initial-placement thing.id) #(room.id slot)))
  (assert (thing.allowed? "shift" beth.id)))
(assert (= 9 (get slip.fields "count")))

(defn lesson-answer [world]
  (cond
    (= (.get world.positions printed) easel)
      "The free-wheel lesson is at the stationary stand. Anyone can compare the sound without a bike of their own."
    (= (.get world.positions printed) sam.id)
      "Sam has the rolling card. Tom compared two surfaces on the checked bicycle while walking it along the level bay."
    True "The workshop has a checked bicycle and an old wheel for comparing sounds."))

(setv FreeWheel
  (connected-story
    "The Free Wheel" hill.id
    "You are Ewan Knox. You promised Tom a chance to hear what makes the noise when a bike rolls. He says the ticking on his sounds like something coming loose. Beth can bring out one checked bicycle today. Sam has also found an old wheel that makes a different sound when it turns. A person at the door asks whether they need to have a bike to join."
    "Find out what the two sounds tell you. Work with Beth and Miles to set up a lesson people can follow."
    {"run-still-lesson" #("listen-at-the-stand" "Tom calls the tick ordinary as the wheel slows. At the edge of the group, a smaller child leans in enough to hear it too.")
     "run-rolling-lesson" #("the-sound-of-the-path" "Tom pushes the bike back to Sam. “When it moves, I only hear that other one,” he says, looking down at the path.")}
    #((Beat "checked-stock" "check-pump-stock" beth.id
         "Beth goes inside to check the Pump Shelf stock slip. All nine listed pieces are there, including the pump she wants for this bicycle. From the doorway she asks Sam to check the tires, then points you toward the complete line for this bike on the inventory board. “That's the one we can bring out when Sam's done.”"
         "Beth checked the Pump Shelf slip against the inventory and authorized the one checked bike for the lesson."
         :reveal #(#(bike winter.id)) :pattern "ask ?thing what can come out")
      (Beat "heard-the-wheel" "compare-sounds" sam.id
         "Beth uses the scoop to separate loose pieces in the Chain Tray. She puts it back and asks Sam to bring out a complete spare wheel. Sam secures it in a stand outside and turns it with a hand well away from the moving parts. The tick keeps even as the wheel slows. On the bike Sam has finished checking on the nearby stand, the tire makes a brief hiss on the floor when Sam lowers it and pushes it a little."
         "The spare wheel ticks steadily while it turns. The checked bike makes another sound where the tire meets the ground."
         :after #("checked-stock")
         :reveal #(#(sample-wheel service-stand) #(bike bike-stand))
         :pattern "compare the two sounds with ?thing")
      (Beat "held-lesson-stock" "mark-winter-rack" beth.id
         "Beth flips the peg at the Winter Rack so no one brings out another bike with the same frame color. She checks the stall number at her inventory board. “If we use the stand, anybody can drop by. If Tom wants to hear the difference on the move, Sam can walk the checked bike with him. Use the level bay beside the shed and keep the spare wheel here.”"
         "Beth kept the other bikes on the Winter Rack and approved a stand lesson or a supervised rolling check."
         :after #("heard-the-wheel") :reveal #(#(proof "pack")) :pattern "ask ?thing what to put in the lesson")
      (Beat "checked-reader" "ask-tom" tom.id
         "You show Tom your pencil proof. The first picture has a wheel clear of the ground, the second has a shoe and a tire near the paving. “If we do it standing here,” he says, “can I tell the next kid when the tick starts? I like that I can hear both. I still want to know what changes when it actually rolls.”"
         "Tom can help teach the stationary lesson or try the rolling observation beside Sam."
         :after #("held-lesson-stock") :carry #(proof) :pattern "check the wheel pictures with ?thing")
      (Beat "made-one-print" "print-proof" miles.id
         "At 48 Fern Road, Miles takes your proof inside Cress Print Room and works at the Stamp Desk. He comes back to the step with one sturdy copy, the two pictures large enough to read with a few people in the way. “Use it on an easel if you're stopping there. Or fold it in half and let Sam carry the pictures to the two bits of path.”"
         "Miles produced one sturdy lesson print at the Stamp Desk and kept the pencil proof."
         :after #("checked-reader") :carry #(proof)
         :reveal #(#(proof stamp-desk.id) #(printed "pack"))
         :pattern "bring the proof to ?thing")
      (Beat "set-still-lesson" "prepare-stand" beth.id
         "Back by the shed, you ask for the stand lesson. Beth records it beside the stall number on the inventory board. Sam rolls the checked bike back through to the Winter Rack, and leaves the spare wheel secure at the stand. Tom moves in beside you, where the next person will have room to see too."
         "Beth reserved the spare wheel for an open lesson. Sam returned the checked bike to the Winter Rack."
         :after #("made-one-print") :group "lesson-kind" :carry #(printed)
         :reveal #(#(bike winter.id)) :pattern "ask ?thing to keep the lesson at the stand")
      (Beat "run-still-lesson" "clip-lesson-print" easel
         "You clip the two pictures beside the spare wheel. Sam gives it one turn and Tom holds up a finger at the first click. They let the wheel slow. Then Tom shows the second picture and points out the sound a tire makes on the floor. People without bikes have stopped long enough to hear him."
         "The two pictures are at the stand and Tom helped the visitors hear the wheel."
         :after #("set-still-lesson") :carry #(printed)
         :reveal #(#(printed easel)) :pattern "clip the lesson to ?thing")
      (Beat "set-rolling-lesson" "prepare-bay" beth.id
         "You ask for the rolling check. Beth records Sam's name beside the checked bike on the inventory board. Sam leaves the spare wheel at the stand. You fold Miles's print and give it to Sam, who wheels the checked bike to the level bay and waits with Tom."
         "Beth signed out the one checked bike to Sam for the rolling check. Sam has the folded print."
         :after #("made-one-print") :group "lesson-kind" :carry #(printed)
         :reveal #(#(printed sam.id) #(bike flat-end)) :pattern "ask ?thing for the rolling check")
      (Beat "run-rolling-lesson" "do-rolling-check" flat-end
         "Sam walks with Tom and the bike from the smooth part of the bay onto the rough paved strip. The hiss turns into a little growl. When they stop, it cuts off at once. Sam unfolds the second picture and asks Tom to show where that sound came from. Tom points straight down. Sam holds the bicycle while he finishes."
         "Tom did the supported rolling comparison. Sam has the checked bike and the portable print."
         :after #("set-rolling-lesson")
         :reveal #(#(bike sam.id) #(tom.id flat-end)) :pattern "listen to the moving bike at ?thing"))
    :rooms [hill.id fern.id shed.id pump.id tray.id winter.id print-room.id stamp-desk.id]
    :cast {beth.id hill.id sam.id hill.id tom.id hill.id miles.id fern.id}
    :props {slip.id None scoop.id None peg.id None board.id None bike None sample-wheel None proof None printed None
            service-stand hill.id bike-stand hill.id flat-end hill.id easel hill.id}
    :local {bike (Entity "feature" "the checked bicycle" #("bike") "The only complete bicycle Beth brought out for the lesson today.")
            sample-wheel (Entity "feature" "the spare wheel" #("wheel") "A wheel Sam can spin on the secured stand.")
            service-stand (Entity "feature" "the stationary stand" #("stand") "A secured stand on the shop's apron.")
            bike-stand (Entity "feature" "the bicycle support" #("support") "A stand beside the spare wheel for a complete bicycle.")
            flat-end (Entity "feature" "the level bay" #("bay") "A patch of level paving beside the shed with two surfaces.")
            proof (Entity "item" "the pencil proof" #("proof") "A first drawing for the two wheel illustrations.")
            printed (Entity "item" "the lesson print" #("print") "Two pictures large enough to see from the back of a small group.")
            easel (Entity "feature" "the lesson easel" #("easel") "Two clips hold a sheet beside the stand.")}
    :aliases {beth.id #("beth") sam.id #("sam") tom.id #("tom") miles.id #("miles")}
    :fixtures [slip.id scoop.id peg.id board.id]
    :closed [shed.id pump.id tray.id winter.id print-room.id stamp-desk.id]
    :open-holders {service-stand "on" bike-stand "on" flat-end "on" easel "on"}
    :answers {"where is the wheel lesson" lesson-answer
              "where is the bicycle" (fn [world] (at-item world bike))
              "where is the spare wheel" (fn [world] (at-item world sample-wheel))
              "where is the lesson print" (fn [world] (at-item world printed))
              "where is the proof" (fn [world] (at-item world proof))
              "where is the scoop" (fn [world] (at-item world scoop.id))}
    :village village))

(when (= __name__ "__main__")
  (run-story-check FreeWheel
    {"run-still-lesson" [["Where is the wheel lesson?" "Anyone can compare"]
                         ["Where is the bicycle?" "at Winter Rack"]
                         ["Where is the spare wheel?" "on the stationary stand"]
                         ["Where is the lesson print?" "on the lesson easel"]
                         ["Where is the proof?" "at Stamp Desk"]
                         ["Where is the scoop?" "at Chain Tray"]]
     "run-rolling-lesson" [["Where is the wheel lesson?" "Tom compared two surfaces"]
                           ["Where is the bicycle?" "Sam Flint has"]
                           ["Where is the spare wheel?" "on the stationary stand"]
                           ["Where is the lesson print?" "Sam Flint has"]
                           ["Where is the proof?" "at Stamp Desk"]
                           ["Where is the scoop?" "at Chain Tray"]]}))
