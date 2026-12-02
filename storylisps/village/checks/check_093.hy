"The Two Sides of the Cloth. Ott chooses what to do with a piece of old weaving."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [at-item connected-story])
(import storylisps.village.checks.replay [run-story-check])

(setv village (Village)
      bell-marker (village.fact "whitepath-parcel-shed-pickup-bell-location-marker")
      inventory (village.fact "whitepath-parcel-shed-kit-inventory-board")
      laundry (village.fact "gorsewell-laundry")
      peg-place (village.fact "gorsewell-laundry-peg-basket")
      peg-marker (village.fact "gorsewell-laundry-peg-basket-location-marker")
      sink (village.fact "gorsewell-laundry-wash-sink")
      sink-marker (village.fact "gorsewell-laundry-wash-sink-location-marker")
      rail (village.fact "gorsewell-laundry-drying-rail")
      clip (village.fact "gorsewell-laundry-drying-rail-spring-clip")
      basket (village.fact "gorsewell-laundry-kit-peg-basket")
      shed (village.one inventory.id "kept-at")
      bell (village.one bell-marker.id "kept-at")
      eva (village.one laundry.id "stewards")
      osman (village.one shed.id "stewards")
      ott (village.one eva.id "child")
      whitepath (village.one shed.id "street")
      gorse (village.one laundry.id "street")
      bell-post "shed-bell-marker-post"
      board-ledge "shed-inventory-ledge"
      peg-counter "laundry-peg-counter"
      sink-ledge "laundry-clean-sink-ledge"
      rail-end "laundry-low-rail-end"
      mending "laundry-dry-work-table"
      cloth "old-two-sided-cloth"
      pocket "ott-felt-coin-pocket"
      blank "eva-spare-blue-strip"
      example-note "reverse-weave-note")

(assert (= (get laundry.fields "access") "public"))
(assert (= (get shed.fields "access") "staff"))
(assert (= (get eva.fields "role") "weaver"))
(assert (= (ott.one "parent") eva.id))
(assert (= (get ott.fields "age") 5))
(assert (in osman.id (eva.targets "neighbor")))
(assert (in gorse.id (whitepath.targets "joins")))
(assert (= (bell.one "building") shed.id))
(for [place [peg-place sink rail]]
  (assert (= (get place.fields "access") "public"))
  (assert (= (place.one "building") laundry.id)))
(for [[item owner place slot use keeper] [[bell-marker shed bell "shelf" "mark" osman]
                                         [inventory shed shed "hook" "list" osman]
                                         [peg-marker laundry peg-place "shelf" "mark" eva]
                                         [sink-marker laundry sink "shelf" "mark" eva]
                                         [clip laundry rail "shelf" "clip" eva]
                                         [basket laundry laundry "hook" "hang" eva]]]
  (assert (= (item.one "owner") owner.id))
  (assert (= (village.initial-placement item.id) #(place.id slot)))
  (assert (= (get item.fields "use") use))
  (assert (in keeper.id (get item.permissions "shift"))))

(defn cloth-answer [world]
  (cond
    (and (= (.get world.positions cloth) pocket)
         (= (.get world.positions pocket) "pack"))
      "Eva used the old cloth for your pocket flap. The loose ladder threads face in where they won't catch."
    (and (= (.get world.positions cloth) clip.id)
         (= (.get world.positions example-note) rail-end)
         (= (.get world.positions blank) pocket))
      "The old cloth is on the rail with its ladder facing out. The pocket has a plain new flap."
    True "Eva is looking at both sides before she sews anything."))

(defn reverse-answer [world]
  (if (in "read-the-reverse" world.story)
    "The ladder is a row of yellow threads across the back of the weaving. A damp corner helped show where they pass under the blue."
    "Ott hasn't seen both sides held against the light yet."))

(setv TwoSidesOfTheCloth
  (connected-story
    "The Two Sides of the Cloth" shed.id
    "You're Ott Piper. Eva says there is a bit of blue cloth in the parcel shed for the felt pocket she's making you. You want a flap that stays shut when you bend, because all three of your best buttons fell out at once yesterday. Osman has a parcel with a blue mark on one end and a yellow mark on the other."
    "Find out what the marks mean and help Eva choose what to use for your pocket flap."
    {"sew-the-old-cloth" #("the-ladder-inside" "You close the flap and turn up the corner for one look before your buttons go in. “It can have its dinner in there,” you tell Eva. She makes you show her what you mean. You feed the first button in.")
     "save-the-ladder" #("the-side-you-dont-see" "Eva starts to explain the weave to a woman waiting for the sink. The woman looks at the blue side first, then walks around the rail. “I would have sewn right over that,” she says. You put a button in your new pocket and bend to see if it stays.")}
    #((Beat "read-the-board" "ask-about-the-two-colours" osman.id
        "Osman lifts the inventory board off the hook and rests it on the ledge. He runs one finger across the entry. ONE PIECE, BLUE AND YELLOW. “There aren't two parcels,” he says. “Those are the two sides of one piece. Whoever tied it wanted both sides named.” He takes you and Eva round to the Pickup Bell."
        "Osman checked the inventory and distinguished the two faces from two separate pieces."
        :reveal #(#(inventory.id board-ledge) #(osman.id bell.id) #(eva.id bell.id))
        :pattern "ask ?thing why the parcel has two marks")
      (Beat "collect-the-cloth" "ask-which-parcel-is-ours" osman.id
        "Osman puts the Pickup Bell marker on its post and brings the parcel to the collecting end. Eva takes it from him. You get to pull the short string. The blue side is smooth all the way to the fold. You try to pull that side straight, but Eva stops your hand. “Let's see the other side at the laundry before we make that the outside.”"
        "Osman put his marker in place and Eva handed Ott the weaving to carry."
        :after #("read-the-board")
        :reveal #(#(bell-marker.id bell-post) #(cloth "pack") #(eva.id peg-place.id))
        :pattern "ask ?thing for the piece of blue cloth")
      (Beat "put-the-pegs-ready" "make-room-for-the-cloth" eva.id
        "At the laundry, Eva shifts the Peg Basket marker to the end of the counter. She takes the actual basket off its hook and puts it beneath the sign. “The mark is where the pegs go. The basket is what we take to get them there.” She hands you a peg to hold one edge while you undo the last fold."
        "Eva marked out the peg station and used a peg from the basket to steady the cloth."
        :after #("collect-the-cloth") :carry #(cloth)
        :reveal #(#(peg-marker.id peg-counter) #(basket.id peg-counter) #(eva.id sink.id))
        :pattern "ask ?thing to set out the pegs")
      (Beat "dampen-a-corner" "try-a-drop-of-water" eva.id
        "Eva moves the Wash Sink marker to the clean ledge and lays the cloth partway across it. She touches one corner with a damp finger. The dark blue goes darker still. On the other face, a yellow thread is suddenly clear enough to follow with your finger, so long as you don't pull it."
        "Eva marked the clean ledge and tested a small corner without soaking the cloth."
        :after #("put-the-pegs-ready") :carry #(cloth)
        :reveal #(#(sink-marker.id sink-ledge) #(cloth sink-ledge) #(eva.id rail.id))
        :pattern "ask ?thing to wet one corner")
      (Beat "read-the-reverse" "look-through-the-cloth" eva.id
        "Eva brings the cloth to the Drying Rail and fastens it at the low end with the spring clip. You take one step sideways where the light comes through. The yellow thread crosses the blue in four short bars like the rungs of a ladder. Eva shows you where the yarn loops lie flat on the blue side and stand free on the back. “If this is your flap, we could face the loose part in. Or we could keep this one where somebody else can see how the two sides happened.”"
        "Eva clipped the weaving up and Ott found the yellow ladder on the reverse."
        :after #("dampen-a-corner")
        :reveal #(#(clip.id rail-end) #(cloth clip.id))
        :pattern "ask ?thing to show the back at the rail")
      (Beat "sew-the-old-cloth" "make-a-protected-flap" eva.id
        "“I want the ladder where I can see it when I open the pocket.” Eva waits for the corner to dry, takes the cloth down, and folds it over the felt. She tucks the loose threads inward and stitches through the sound selvage. You can still open the edge far enough to show all four rungs to a friend."
        "Eva used the original cloth as a flap, with the looped side protected, and handed Ott the pocket."
        :after #("read-the-reverse") :group "cloth-choice"
        :reveal #(#(cloth pocket) #(pocket "pack")) :pattern "ask ?thing to sew the ladder inside")
      (Beat "save-the-ladder" "make-a-plain-flap" eva.id
        "“Leave it the way it is so they can walk round to see both.” Eva leaves the old cloth hanging and puts a card over the end of the rail. SEE THE FOUR RUNGS ON THE BACK. She gets a plain piece of blue from her work table and stitches that onto the pocket for you. It still closes when you hold it upside down."
        "Eva marked the original on the rail as a weaving example and made a separate plain flap for Ott."
        :after #("read-the-reverse") :group "cloth-choice"
        :reveal #(#(example-note rail-end) #(blank pocket) #(pocket "pack"))
        :pattern "ask ?thing to leave the ladder on the rail"))
    :rooms [shed.id bell.id whitepath.id gorse.id laundry.id peg-place.id sink.id rail.id]
    :cast {osman.id shed.id eva.id shed.id}
    :props {bell-marker.id None inventory.id None peg-marker.id None sink-marker.id None clip.id None basket.id None
            bell-post bell.id board-ledge shed.id peg-counter peg-place.id sink-ledge sink.id
            rail-end rail.id mending rail.id cloth bell.id pocket None blank mending example-note None}
    :local {bell-post (Entity "feature" "the pickup post" #("post") "This side is where Osman hands across a parcel.")
            board-ledge (Entity "feature" "the inventory ledge" #("ledge") "Osman can check a parcel on the board here.")
            peg-counter (Entity "feature" "the peg counter" #("counter") "The basket fits beneath its marker.")
            sink-ledge (Entity "feature" "the clean ledge" #("ledge") "The cloth can be spread beside the bowl.")
            rail-end (Entity "feature" "the low rail end" #("rail") "The light shows the threads on both sides.")
            mending (Entity "feature" "Eva's work table" #("table") "It stands well away from the sink.")
            cloth (Entity "item" "the old cloth" #("cloth") "The two sides have different threads on the surface.")
            pocket (Entity "item" "Ott's felt pocket" #("pocket") "A simple pocket with a flap wide enough to keep the buttons in.")
            blank (Entity "item" "the plain blue strip" #("strip") "An unused strip of even blue.")
            example-note (Entity "item" "the little rail card" #("card") "It asks you to look at the back of the weaving.")}
    :open-holders {bell-post "on" board-ledge "on" peg-counter "on" sink-ledge "on" rail-end "on"
                   mending "on" clip.id "in" pocket "in"}
    :fixtures [bell-marker.id inventory.id peg-marker.id sink-marker.id clip.id basket.id cloth pocket blank example-note]
    :details {shed.id "Eva and Osman are here with you at the Whitepath Parcel Shed."
              laundry.id "Anyone may use the public side of the laundry. Eva is handling the equipment for your cloth."
              rail.id "The low end of the Drying Rail lets you walk around a small piece of cloth."}
    :answers {"what happened to the old cloth" cloth-answer
              "why does the cloth have a ladder" reverse-answer
              "where is the peg basket" (fn [world] (at-item world basket.id))
              "where is the inventory board" (fn [world] (at-item world inventory.id))}
    :village village))

(when (= __name__ "__main__")
  (run-story-check TwoSidesOfTheCloth
    {"sew-the-old-cloth" [["What happened to the old cloth?" "old cloth for your pocket flap"]
                          ["Why does the cloth have a ladder?" "yellow threads across the back"]
                          ["Where is the peg basket?" "on the peg counter"]
                          ["Where is the inventory board?" "on the inventory ledge"]]
     "save-the-ladder" [["What happened to the old cloth?" "The pocket has a plain new flap"]
                        ["Why does the cloth have a ladder?" "where they pass under the blue"]
                        ["Where is the peg basket?" "on the peg counter"]
                        ["Where is the inventory board?" "on the inventory ledge"]]}))
