"Tom's pocket tin opens at the wrong moment on Maple Drive."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      tin (v.fact "tom-soto-pocket-tin")
      tom (v.fact "tom-soto")
      ray (v.fact "ray-soto")
      moss (v.fact "moss-dan")
      shop (v.fact "maplefold-menswear")
      road (v.fact "maple-drive")
      tom-pronoun (get tom.fields "pronouns")
      ray-pronoun (get ray.fields "pronouns")
      moss-pronoun (get moss.fields "pronouns")
      tray "tin-rattle-waiting-tray"
      lid "tin-rattle-lid"
      seed "tin-rattle-seed-packet"
      button "tin-rattle-button-packet"
      seed-board "tin-rattle-seed-board"
      shop-board "tin-rattle-shop-board")

(assert (and (= (tin.one "owner") tom.id)
             (tin.allowed? "shift" tom.id)))
(assert (and (= (tin.attribute "base") "tin")
             (= (tin.attribute "shape") "oval")))
(assert (and (= tom-pronoun "he") (= ray-pronoun "he")
             (= moss-pronoun "they")))
(assert (and (= (tin.one "kept-at") "maplefold-21-maple-drive")
             (in tom.id (shop.targets "workers"))))
(assert (in "red-sill" (road.targets "joins")))

(setv entry-room road.id
      anchor-facts #("tom-soto-pocket-tin" "tom-soto" "ray-soto"
                     "moss-dan" "maplefold-menswear" "maple-drive" "red-sill"))

(defn tin-place [w] (at-item w tin.id))
(defn seed-place [w] (at-item w seed))
(defn button-place [w] (at-item w button))

(defn lid-state [w]
  (if (in "spill" w.story)
    (+ "The lid came off when Tom tipped the tin. " (at-item w lid))
    "The lid is still on the tin; Tom has not tipped it."))

(defn ray-correction [w]
  (cond
    (in "correct" w.story)
    "Ray read the marks: the yellow packet holds seeds, and the blue packet holds the button."
    (in "spill" w.story)
    "Tom has guessed which packet is which. Ray has not yet answered him."
    True
    "Ray has not yet had the packets to read."))

(defn first-errand [w]
  (cond
    (in "seed-end" w.story)
    "The seed packet reached Moss's board before the bell. The button errand has to wait."
    (in "button-end" w.story)
    "The button packet reached the shop board before the bell. The seed errand has to wait."
    (in "deliver-seed" w.story)
    "The seed packet has reached Moss's board; the bell has not yet been heard."
    (in "deliver-button" w.story)
    "The button packet has reached the shop board; the bell has not yet been heard."
    (in "choose-seed" w.story)
    "You chose the seed errand first; choosing it did not move the packet."
    (in "choose-button" w.story)
    "You chose the button errand first; choosing it did not move the packet."
    True
    "No first errand has been chosen."))

(defn waiting-errand [w]
  (cond
    (in "seed-end" w.story)
    (+ "The button errand missed the bell. " (at-item w button))
    (in "button-end" w.story)
    (+ "The seed errand missed the bell. " (at-item w seed))
    (in "choose-seed" w.story)
    (+ "The button errand is to wait. " (at-item w button))
    (in "choose-button" w.story)
    (+ "The seed errand is to wait. " (at-item w seed))
    True
    "Neither errand has been set aside yet."))

(setv story-type
  (connected-story
    "The Rattle in Tom's Tin"
    road.id
    "A sharp rattle comes from Tom Soto's pocket tin. Tom stops on Maple Drive with the oval tin in his hand; Ray and Moss turn at the sound. A small tray stands beside them. Tom has brought the tin from home to keep two little packets together, but the seam has begun to come apart."
    "Find out what fell from the tin, then decide which errand can reach its place before the bell."
    {"seed-end" #("seeds-before-bell"
                  "Moss has the seeds at Red Sill. The button errand will need another time.")
     "button-end" #("button-before-bell"
                    "The button is at the shop board. The seed errand will need another time.")}
    #((Beat "warn" "warn-rattle" tom.id
       "You point to the seam. Tom puts his thumb over it, but the tin gives another little clack. ‘I thought that was my keys,’ he says, with a quick smile. ‘It isn't. I brought two packets out in here, and both have somewhere to be.’ Ray leans close. Moss stops beside the tray and listens to the soft rattling."
       "Tom noticed the loose seam and the two errands."
       :pattern "warn ?thing about the rattle")
      (Beat "spill" "tip-tin" tom.id
       "Tom tips the tin over the tray, expecting the lid to stay on. It slips off with a bright clink. A yellow packet and a blue packet fall beside it; Tom sets the tin down too. ‘The big yellow one must be the button,’ he says. Ray looks at the marks on the folds and opens his mouth to answer."
       "Tom tipped the tin; its lid and two packets fell onto the tray."
       :after #("warn")
       :reveal #(#(tin.id tray) #(lid tray) #(seed tray) #(button tray))
       :pattern "watch ?thing tip the tin")
      (Beat "correct" "read-folds" ray.id
       "Ray taps the air above the yellow fold. ‘No, that's seeds. See the little leaves? The blue one says button.’ Tom bends closer and reads it for himself. ‘You're right. I was looking at the sizes, not the marks.’ Moss gives Ray a smile. The packets stay where they are while Tom asks what each one needs."
       "Ray corrected Tom's guess by reading the marks."
       :after #("spill") :pattern "read the folds with ?thing")
      (Beat "hear-moss" "hear-timing" moss.id
       "‘I need the seeds on Red Sill before the noon bell,’ Moss says. ‘I'm setting out the little garden there, and I want to sow them while the ground is ready.’ Tom points toward his shop. A customer is to see the button sample before that same bell. ‘I can't make both trips in the time that's left,’ he says."
       "Moss and Tom described the two errands and their shared deadline."
       :after #("correct") :pattern "hear the timing from ?thing")
      (Beat "send-moss" "send-ahead" moss.id
       "Moss looks along the road to Red Sill. ‘I'll wait by my board there. If the seeds come later, I'll sow them later too.’ They set off, leaving Tom and Ray beside the tray. Tom has to stay to gather his tin and meet his customer. He asks you to decide which single packet you can get into place before the bell."
       "Moss went to the seed board and left the first errand to the visitor."
       :after #("hear-moss") :reveal #(#(moss.id "red-sill"))
       :pattern "send ?thing ahead")
      (Beat "choose-seed" "choose-seeds" ray.id
       "You tell Ray that the seeds should go first. He glances toward the shop, then nods. ‘The button will be late, then. Dad can still show it, just not before the bell.’ The choice does not move either packet. Tom points out the way to Red Sill and asks you to take the yellow packet for Moss."
       "The visitor chose the seed errand; no packet moved."
       :after #("send-moss") :group "first-errand"
       :pattern "choose seeds first with ?thing")
      (Beat "lift-seed" "secure-seeds" seed
       "You secure the yellow packet in your pack. Its fold gives a faint dry rustle, and the little leaf marks face out as you tuck it in. Ray lifts a hand toward Red Sill. ‘Moss said the board, not the ground,’ he calls. Tom stays beside the open tin, with its lid close enough for him to reach."
       "The visitor secured the seed packet for the trip."
       :after #("choose-seed") :reveal #(#(seed "pack"))
       :pattern "secure ?thing for moss")
      (Beat "deliver-seed" "set-seeds" seed-board
       "You set the yellow packet on the board at Red Sill. Moss bends to read the leaf marks, then lifts their head with a broad smile. ‘Those are the ones. I can start when the bell goes.’ The packet rests on the board rather than in your pack. Moss leaves it there while they clear a little space beside the board."
       "The visitor delivered the seed packet to Moss's board."
       :after #("lift-seed") :carry #(seed)
       :reveal #(#(seed seed-board))
       :pattern "set seeds on ?thing")
      (Beat "seed-end" "hear-seed-bell" moss.id
       "The noon bell sounds while Moss stands by the seed board. They touch the yellow fold but leave the packet on the board for the moment. ‘I'll sow these now,’ they say. ‘Tell Tom I'm sorry his button has to wait.’ Along Maple Drive, Ray can keep the other errand in mind for a later visit to the shop."
       "The bell sounded after the seeds reached the board; the button errand is late."
       :after #("deliver-seed") :pattern "hear the bell with ?thing")
      (Beat "choose-button" "choose-button" ray.id
       "You tell Ray that the button should go first. He looks toward Red Sill, then nods. ‘Moss can sow later, but they wanted to start at the bell.’ The choice does not move either packet. Tom points to the board outside the shop, where his customer can see the sample without going inside."
       "The visitor chose the button errand; no packet moved."
       :after #("send-moss") :group "first-errand"
       :pattern "choose button first with ?thing")
      (Beat "lift-button" "secure-button" button
       "You secure the blue packet in your pack. Something small and hard clicks inside as the fold settles. Ray points down Maple Drive toward the shop. ‘The board is outside,’ he says. Tom stays beside the open tin and calls after you, ‘The customer needs the sample, not the whole tin. Thank you for taking it.’"
       "The visitor secured the button packet for the trip."
       :after #("choose-button") :reveal #(#(button "pack"))
       :pattern "secure ?thing for tom")
      (Beat "deliver-button" "set-button" shop-board
       "You set the blue packet on the board outside Maplefold Menswear. The fold lies flat, with the word button showing. Tom comes a few steps nearer to see it and gives you a quick thumbs up. ‘That's where my customer can find it,’ he says. The packet is on the board now, not in your pack."
       "The visitor delivered the button packet to the shop board."
       :after #("lift-button") :carry #(button)
       :reveal #(#(button shop-board))
       :pattern "set button on ?thing")
      (Beat "button-end" "hear-button-bell" tom.id
       "The noon bell sounds. Tom looks toward the shop board, where the blue packet is ready for his customer. His smile becomes a little less bright as he turns toward Red Sill. ‘Moss will have to start later than they wanted,’ he says. Ray offers to tell them when he next goes that way, rather than say the seeds arrived on time."
       "The bell sounded after the button reached the board; the seed errand is late."
       :after #("deliver-button") :pattern "hear the shop bell with ?thing")
      (Beat "ray-saw" "recall-fall" ray.id
       "‘The lid went first,’ Ray says. He holds one hand flat and lets the fingers of the other hand fall onto it. ‘Then the packets came down together. I couldn't tell which was which until I saw the marks.’ He smiles at Tom. ‘You were very sure about that big one.’ Tom makes a face and laughs."
       "Ray recalled the fall and Tom's mistaken guess."
       :after #("spill") :pattern "recall the fall with ?thing")
      (Beat "tin-care" "discuss-tin" tom.id
       "Tom traces an oval in the air with one finger. ‘It's my pocket tin. I keep it on a shelf at home, and I brought it out for these two small things. The round edge is easy to hold, but I should have looked at the seam before I tipped it.’ He says he will deal with the lid himself."
       "Tom explained why he brought his tin and what he missed."
       :after #("spill") :pattern "discuss the tin with ?thing")
      (Beat "tom-time" "weigh-time" tom.id
       "‘My customer asked to see the button before noon,’ Tom says. ‘I can still show it later, if the customer can come back. I just can't promise they'll be free then.’ He looks down the street rather than calling them back. ‘Moss has a reason to want the seeds on time too. I don't want to choose for them.’"
       "Tom explained the cost of a late button sample."
       :after #("hear-moss") :pattern "weigh the time with ?thing")
      (Beat "ray-marks" "discuss-marks" ray.id
       "Ray draws two small leaves in the air. ‘Moss made those marks when they folded the yellow paper. I watched them do it.’ The blue packet has a word instead. ‘Dad can read it too. He just guessed before he looked.’ Ray speaks softly, but he stands a little taller when Tom agrees that the marks helped."
       "Ray explained how he knew the seed marks."
       :after #("correct") :pattern "discuss the marks with ?thing")
      (Beat "ray-route" "trace-route" ray.id
       "Ray points along Maple Drive and then toward the joining road. ‘Red Sill is that way. Moss said they'd wait at the board, so you don't have to find a house.’ He turns his hand toward the shop. ‘The other board is outside here on Maple Drive.’ He lets his arm drop. ‘You still have to pick one first.’"
       "Ray pointed out the two public places."
       :after #("send-moss") :pattern "trace the roads with ?thing")
      (Beat "moss-ground" "discuss-ground" moss.id
       "Moss rubs a little earth between their fingers. ‘I made the ground ready this morning. The seeds can wait until later; I just wanted them in before I go on to the next patch.’ They glance at the board. ‘I won't call them sown until they are in the ground. A packet on a board is only a packet on a board.’"
       "Moss explained why they wanted the seeds before the bell."
       :after #("send-moss") :pattern "discuss the ground with ?thing")
      (Beat "tom-fold" "discuss-fold" tom.id
       "‘A fold can hide a lot,’ Tom says. ‘The button is only a sample. My customer needs to see its colour beside the cloth before deciding, and I don't want to choose a match for them.’ He holds his hands a little way apart. ‘It's a small errand, but a wrong guess can mean another trip.’"
       "Tom explained what the button sample is for."
       :after #("correct") :pattern "discuss the sample with ?thing")
      (Beat "ray-bell" "listen-bell" ray.id
       "Ray cups a hand behind his ear, then shakes his head. ‘Not yet. When it rings, it'll be noon.’ He says the bell is the time both Tom and Moss named, not a sound that can make either packet move. ‘If one is late, please tell us which one. I don't want Dad and Moss each thinking the other has it.’"
       "Ray explained what the bell means for the two errands."
       :after #("send-moss") :pattern "listen for the bell with ?thing"))
    :rooms [road.id "red-sill"]
    :cast {tom.id road.id ray.id road.id moss.id road.id}
    :props {tin.id tom.id
            tray road.id
            lid tin.id
            seed tin.id
            button tin.id
            seed-board "red-sill"
            shop-board road.id}
    :local {tray (Entity "feature" "the waiting tray" #("tray")
                    "A small tray beside the public path.")
            lid (Entity "feature" "the tin lid" #("lid")
                   "An oval lid with a plain face.")
            seed (Entity "item" "the seed packet" #("seeds" "yellow packet")
                    "A yellow paper packet with little leaf marks on its fold.")
            button (Entity "item" "the button packet" #("button" "blue packet")
                      "A blue paper packet with the word button on its fold.")
            seed-board (Entity "feature" "the seed board" #("seed board")
                         "A small board beside the prepared ground on Red Sill.")
            shop-board (Entity "feature" "the shop board" #("shop board")
                         "A small board outside Maplefold Menswear.")}
    :fixtures [tin.id tray lid seed-board shop-board]
    :open-holders {tray "on" seed-board "on" shop-board "on"}
    :aliases {tom.id #("tom") ray.id #("ray") moss.id #("moss")
              tin.id #("tin" "pocket tin")}
    :answers {"where is toms pocket tin" tin-place
              "where is the seed packet" seed-place
              "where is the button packet" button-place
              "what happened to the lid" lid-state
              "what did ray correct" ray-correction
              "which errand is first" first-errand
              "which errand must wait" waiting-errand}
    :village v))

(setv common
  #("warn tom about the rattle"
    "where is toms pocket tin"
    "where is the seed packet"
    "watch tom tip the tin"
    "where is toms pocket tin"
    "where is the seed packet"
    "read the folds with ray"
    "hear the timing from moss"
    "send moss ahead"
    "which errand is first"))

(setv walkthroughs
  {"seed-end"
   (+ common
      #("choose seeds first with ray"
        "which errand is first"
        "where is the seed packet"
        "secure seed packet for moss"
        "where is the seed packet"
        "go to red sill"
        "where is the seed packet"
        "set seeds on seed board"
        "where is the seed packet"
        "hear the bell with moss"))
   "button-end"
   (+ common
      #("choose button first with ray"
        "which errand is first"
        "where is the button packet"
        "secure button packet for tom"
        "where is the button packet"
        "set button on shop board"
        "where is the button packet"
        "hear the shop bell with tom"))})

(setv optional-walkthroughs
  {"seed-end"
   (+ common
      #("recall the fall with ray"
        "discuss the tin with tom"
        "weigh the time with tom"
        "discuss the marks with ray"
        "trace the roads with ray"
        "discuss the sample with tom"
        "listen for the bell with ray"
        "choose seeds first with ray"
        "secure seed packet for moss"
        "go to red sill"
        "discuss the ground with moss"
        "set seeds on seed board"
        "hear the bell with moss"))
   "button-end"
   (+ common
      #("recall the fall with ray"
        "discuss the tin with tom"
        "weigh the time with tom"
        "discuss the marks with ray"
        "trace the roads with ray"
        "discuss the sample with tom"
        "listen for the bell with ray"
        "choose button first with ray"
        "secure button packet for tom"
        "go to red sill"
        "discuss the ground with moss"
        "go to maple drive"
        "set button on shop board"
        "hear the shop bell with tom"))})
