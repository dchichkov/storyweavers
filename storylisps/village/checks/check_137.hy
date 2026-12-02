"The Gallery in Two Orders, a Maplefold exhibit about seeing a shadow before or after the fold."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [at-item connected-story])
(import storylisps.village.checks.replay [run-story-check])

(setv village (Village)
      mat (village.fact "maple-first-aid-room-waiting-step-grip-mat")
      aid-slate (village.fact "maple-first-aid-room-kit-booking-slate")
      gallery (village.fact "little-acorn-gallery")
      rail (village.fact "little-acorn-gallery-height-rail")
      clip (village.fact "little-acorn-gallery-height-rail-spring-clip")
      crate (village.fact "little-acorn-gallery-card-crate")
      tag (village.fact "little-acorn-gallery-card-crate-stock-tag")
      shelf (village.fact "little-acorn-gallery-stacking-shelf")
      slip (village.fact "little-acorn-gallery-stacking-shelf-stock-slip")
      booking (village.fact "little-acorn-gallery-kit-booking-slate")
      aid (village.one aid-slate.id "kept-at")
      step (village.one mat.id "kept-at")
      sami (village.one aid.id "stewards")
      erin (village.one gallery.id "stewards")
      tao (village.one sami.id "child")
      ray (village.fact "ray-soto")
      maple (village.one aid.id "street")
      red (village.one gallery.id "street")
      flat "gallery-flat-paper-card"
      fold "gallery-folded-paper-card"
      shadow "gallery-shadow-picture"
      ticket "gallery-exhibit-slot"
      first-slot "gallery-start-pocket"
      second-slot "gallery-middle-pocket"
      last-slot "gallery-end-pocket"
      copy "tao-practice-fold"
      guess "tao-shadow-guess")

(assert (= "tao-park" tao.id))
(assert (= maple.id (.one (village.one ray.id "home") "street")))
(assert (= "teacher" (get erin.fields "role")))
(assert (in red.id (maple.targets "joins")))
(assert (= aid.id (step.one "building")))
(assert (and (aid.allowed? "manage" sami.id) (gallery.allowed? "manage" erin.id)))
(for [room [rail crate shelf]]
  (assert (= gallery.id (room.one "building")))
  (assert (= "public" (get room.fields "access"))))
(assert (= "public" (get step.fields "access")))
(assert (= "outside" (get step.fields "setting")))
(for [[thing owner room slot keeper] [[mat aid step "shelf" sami] [aid-slate aid aid "hook" sami]
                                     [clip gallery rail "shelf" erin] [tag gallery crate "shelf" erin]
                                     [slip gallery shelf "shelf" erin] [booking gallery gallery "hook" erin]]]
  (assert (= owner.id (thing.one "owner")))
  (assert (= (village.initial-placement thing.id) #(room.id slot)))
  (assert (thing.allowed? "shift" keeper.id)))
(assert (= 5 (get slip.fields "count")))

(defn order-answer [world]
  (cond
    (= (.get world.positions flat) first-slot)
      "Start with the flat square, see the fold, then its shadow. There is a square for Tao to fold."
    (= (.get world.positions shadow) first-slot)
      "Start with the shadow, see the fold, then find the flat square. Tao gets to record a guess before seeing the paper."
    True "The three cards haven't been put into reading order yet."))

(setv GalleryInTwoOrders
  (connected-story
    "The Gallery in Two Orders" step.id
    "You are Ray Soto. You made a picture of the shadow a folded square throws on the wall. Tao thought it was a picture of hills. Erin can give the work one row of places at Little Acorn Gallery. A plain square of paper is where you started. You're wondering what a person would see if that was where they started too."
    "Book the row and set the three examples in an order. Watch what Tao does when he reads them."
    {"show-from-paper" #("the-fold-comes-first" "Tao holds up the square he's folded and checks it against yours. He notices your fold is a little farther from the edge.")
     "show-from-shadow" #("the-hills-come-first" "Tao presses the word HILLS under the picture with a fingertip. Then he follows the row back to where there was only paper.")}
    #((Beat "booked-collection-gap" "ask-time-window" sami.id
         "Sami puts the grip mat along the side of the Waiting Step so people have a dry place to stop. He checks the first-aid room booking slate inside. “Tao can head over once he's given me the parcels he's carrying. I can tell you when to expect him. Erin can give you your gallery time.”"
         "Sami kept the step clear and confirmed when Tao could leave for the gallery."
         :reveal #(#(tao.id gallery.id)) :pattern "ask ?thing when tao can come")
      (Beat "booked-gallery-row" "reserve-row" erin.id
         "At 50 Red Sill, Erin writes a short slot on the gallery booking slate. “One row while the next group waits for its turn. Keep the first card clear before you invite anybody to look down the rest.” She gives you a small booking copy for the rack."
         "Erin reserved one gallery row and marked its time."
         :after #("booked-collection-gap") :reveal #(#(ticket "pack")) :pattern "ask ?thing for one exhibit row")
      (Beat "chose-flat-stock" "find-card-stock" tag.id
         "Erin checks the Card Crate tag for a flat sheet. You show her the torn square you made yesterday. She gives you one that can take a fold without splitting and asks you to put the thin one back with your work."
         "Erin checked the proper card stock and supplied a spare square for a viewer to fold."
         :after #("booked-gallery-row") :reveal #(#(copy crate.id))
         :pattern "check the card stock at ?thing")
      (Beat "set-backs" "choose-three-backs" slip.id
         "Erin counts five stiff backs against the Stacking Shelf slip. Three are enough for your square, your sample fold and your shadow picture. She puts the other two back. You can pick up each of the three cards without carrying the whole row to the rail."
         "Three separate boards support the paper, fold and shadow picture. The two other backs stayed on the Stacking Shelf."
         :after #("chose-flat-stock") :reveal #(#(flat "pack") #(fold "pack") #(shadow "pack"))
         :pattern "count the backing cards by ?thing")
      (Beat "tried-the-row" "ask-rail-order" erin.id
         "Erin opens the spring clip on the Height Rail and tests the booking copy above the leading pocket. “Tao will stop here first. Put the square here and he'll try your fold. Put the shadow here and he may tell you what he sees before he knows it's paper.” She leaves the clip holding the booking copy."
         "The rail has one clearly marked start. The first object will decide what the visitor gets to try."
         :after #("set-backs") :carry #(ticket)
         :reveal #(#(ticket clip.id)) :pattern "ask ?thing how to mark the start")
      (Beat "laid-paper-first" "choose-material-order" first-slot
         "You put the flat square first, the folded card next, and the shadow at the end. Tao starts with the blank surface and asks whether he's meant to do something to it. You offer him the spare square Erin found instead of making him wait to get to the picture."
         "Tao was invited to try the fold before seeing its shadow. The reading goes square, fold, shadow."
         :after #("tried-the-row") :group "reading-order" :carry #(flat fold shadow)
         :reveal #(#(flat first-slot) #(fold second-slot) #(shadow last-slot) #(copy tao.id))
         :pattern "begin with the flat paper at ?thing")
      (Beat "show-from-paper" "show-paper-sequence" last-slot
         "Tao raises a ridge on his own square. You walk down the row with him and he sees the shadow last. “The high bit here is where I made my fold,” he says. He props his folded test beside the middle card so the next person can set one next to it."
         "Tao made his own fold before seeing the shadow and left it beside the middle example."
         :after #("laid-paper-first")
         :reveal #(#(copy second-slot)) :pattern "show the shadow last at ?thing")
      (Beat "laid-shadow-first" "choose-result-order" first-slot
         "You put the shadow in the first pocket. The folded card goes next and the flat one last. Tao says 'hills' again, then asks whether you meant him to tell you what the picture looked like. You hand him a little blank for his first guess before he sees the rest."
         "The reading goes shadow, fold, square. Tao recorded an unprompted guess about the image."
         :after #("tried-the-row") :group "reading-order" :carry #(flat fold shadow)
         :reveal #(#(shadow first-slot) #(fold second-slot) #(flat last-slot) #(guess tao.id))
         :pattern "begin with the shadow at ?thing")
      (Beat "show-from-shadow" "show-shadow-sequence" last-slot
         "Tao reaches the flat square and goes back to the folded card. “So I was seeing the dark edge, and I put hills behind it.” He leaves his guess under the first picture. Erin leaves the spare blank in the crate so the next viewer can make their own guess."
         "Tao's first reading is under the shadow. The spare square stayed unused in the crate."
         :after #("laid-shadow-first")
         :reveal #(#(guess first-slot)) :pattern "show the starting paper last at ?thing"))
    :rooms [step.id aid.id maple.id red.id gallery.id rail.id crate.id shelf.id]
    :cast {sami.id step.id erin.id gallery.id tao.id step.id}
    :props {mat.id None aid-slate.id None clip.id None tag.id None slip.id None booking.id None
            flat None fold None shadow None ticket None first-slot rail.id second-slot rail.id last-slot rail.id copy None guess None}
    :local {flat (Entity "item" "the flat paper card" #("flat card") "A square of plain paper backed for the display.")
            fold (Entity "item" "the folded paper card" #("folded card") "The square has one ridge raised off the backing.")
            shadow (Entity "item" "the shadow picture" #("picture") "Two dark slopes join under a line.")
            ticket (Entity "item" "the exhibit booking copy" #("booking copy") "It marks the start and the time of the row.")
            first-slot (Entity "feature" "the first rail pocket" #("first pocket") "The first thing a viewer can see here.")
            second-slot (Entity "feature" "the middle rail pocket" #("middle pocket") "The shared folding example goes here.")
            last-slot (Entity "feature" "the last rail pocket" #("last pocket") "The end of the reading row.")
            copy (Entity "item" "Tao's spare paper" #("spare") "A fresh square that can be folded.")
            guess (Entity "item" "Tao's first guess" #("guess") "HILLS, written before he saw the folded card.")}
    :aliases {sami.id #("sami") erin.id #("erin") tao.id #("tao")}
    :fixtures [mat.id aid-slate.id clip.id tag.id slip.id booking.id flat fold shadow copy guess]
    :open-holders {first-slot "in" second-slot "in" last-slot "in" clip.id "on"}
    :answers {"what comes first in the exhibit" order-answer
              "where is the flat card" (fn [world] (at-item world flat))
              "where is the shadow picture" (fn [world] (at-item world shadow))
              "where is tao's guess" (fn [world] (at-item world guess))
              "where is the spare square" (fn [world] (at-item world copy))
              "where is the gallery slate" (fn [world] (at-item world booking.id))}
    :village village))

(when (= __name__ "__main__")
  (run-story-check GalleryInTwoOrders
    {"show-from-paper" [["What comes first in the exhibit?" "Start with the flat square"]
                        ["Where is the flat card?" "in the first rail pocket"]
                        ["Where is the shadow picture?" "in the last rail pocket"]
                        ["Where is Tao's guess?" "haven't found"]
                        ["Where is the spare square?" "in the middle rail pocket"]
                        ["Where is the gallery slate?" "at Little Acorn Gallery"]]
     "show-from-shadow" [["What comes first in the exhibit?" "Start with the shadow"]
                         ["Where is the flat card?" "in the last rail pocket"]
                         ["Where is the shadow picture?" "in the first rail pocket"]
                         ["Where is Tao's guess?" "in the first rail pocket"]
                         ["Where is the spare square?" "at Card Crate"]
                         ["Where is the gallery slate?" "at Little Acorn Gallery"]]}))
