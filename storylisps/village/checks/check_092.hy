"The Long Parcel. Dev checks whether a sign rail should travel whole or in two pieces."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [at-item connected-story])
(import storylisps.village.checks.replay [run-story-check])

(setv village (Village)
      brush (village.fact "well-steps-joinery-saw-bench-bench-brush")
      cutting (village.fact "well-steps-joinery-cutting-line")
      cut-marker (village.fact "well-steps-joinery-cutting-line-location-marker")
      key (village.fact "well-steps-joinery-kit-bench-key")
      shed (village.fact "whitepath-parcel-shed")
      low (village.fact "whitepath-parcel-shed-short-rack")
      low-peg (village.fact "whitepath-parcel-shed-short-rack-rack-peg")
      high (village.fact "whitepath-parcel-shed-tall-rack")
      high-peg (village.fact "whitepath-parcel-shed-tall-rack-rack-peg")
      bell (village.fact "whitepath-parcel-shed-pickup-bell")
      shop (village.one key.id "kept-at")
      bench (village.one brush.id "kept-at")
      dev (village.one shop.id "stewards")
      jemal (village.one shop.id "workers")
      osman (village.one shed.id "stewards")
      haw (village.one shop.id "street")
      whitepath (village.one shed.id "street")
      brush-shelf "joinery-brush-shelf"
      bench-fitting "joinery-moving-cradle"
      measure-line "joinery-length-marks"
      low-rail "short-rack-peg-rail"
      high-rail "tall-rack-peg-rail"
      lengthwise "tall-rack-vertical-bay"
      shallow "short-rack-horizontal-cradle"
      tie "whitepath-pickup-slip"
      carrier "joined-sign-rail"
      end-a "marked-section-a"
      end-b "marked-section-b"
      seal "rail-join-instructions"
      a-length 70
      b-length 50
      short-clearance 80
      tall-clearance 140
      full-length (+ a-length b-length))

(assert (= (get shop.fields "access") (get shed.fields "access") "staff"))
(assert (= (jemal.one "works-at") shop.id))
(assert (in whitepath.id (haw.targets "joins")))
(assert (<= (max a-length b-length) short-clearance))
(assert (< short-clearance full-length tall-clearance))
(for [[parent places] [[shop [bench cutting]] [shed [low high bell]]]]
  (for [place places]
    (assert (= (place.one "building") parent.id))))
(for [[item owner place slot use keeper] [[brush shop bench "shelf" "sweep" dev]
                                         [cut-marker shop cutting "shelf" "mark" dev]
                                         [key shop shop "hook" "adjust" dev]
                                         [low-peg shed low "shelf" "hang" osman]
                                         [high-peg shed high "shelf" "hang" osman]]]
  (assert (= (item.one "owner") owner.id))
  (assert (= (village.initial-placement item.id) #(place.id slot)))
  (assert (= (get item.fields "use") use))
  (assert (in keeper.id (get item.permissions "shift"))))

(defn parcel-answer [world]
  (cond
    (and (= (.get world.positions end-a) (.get world.positions end-b) shallow)
         (= (.get world.positions tie) low-peg.id)
         (= (.get world.positions seal) shallow))
      "Both pieces lie in the Short Rack under one pickup slip. Their matching ends are marked for assembly."
    (and (= (.get world.positions carrier) lengthwise)
         (= (.get world.positions end-a) (.get world.positions end-b) carrier)
         (= (.get world.positions tie) high-peg.id))
      "The rail is still joined, standing in the Tall Rack. Osman will meet two people at the wide door."
    True "Dev and Osman are still checking the fit."))

(defn fit-answer [world]
  (if (in "check-the-short-rack" world.story)
    f"The short cradle is {short-clearance} centimetres. The joined rail is {full-length}. On its own each piece fits."
    "Dev hasn't measured against the short cradle yet."))

(setv LongParcel
  (connected-story
    "The Long Parcel" bench.id
    "You're Dev Patel. Jemal has made a rail for a long painted name board. The customer wants to collect it from the parcel shed. Once it's joined up it looks shorter against the wall than it did on the bench. Jemal lifts one end and you see it go past his shoulder. “If I didn't know how this went together, I'd want you to leave it like this.”"
    "Find a real way to store and collect the sign rail without losing either half or blocking a passage."
    {"leave-two-pieces" #("two-marks-to-match" "Osman pinches the two strings together when he hangs the slip. “That'll be one parcel when they ask me,” he says. “I'll show them how to lay it down before they take the strings off.”")
     "stand-the-whole-rail" #("the-long-door-at-four" "You step round the rail after Osman checks the strap. The small door still swings all the way. On the ticket Osman writes WIDE DOOR in letters large enough to read from the path.")}
    #((Beat "clear-the-bench" "sweep-for-the-rail" brush.id
        "You sweep the sawdust from the bench with its brush and put it back. Then you fetch the bench key and shift the padded cradle so the rail can lie level instead of resting on its joint. Jemal sets the end down and takes his hand away slowly. “Now we can see where it'll split.”"
        "Dev cleaned the bench and adjusted the support before checking the joined rail."
        :reveal #(#(key.id bench-fitting) #(carrier bench-fitting) #(jemal.id cutting.id))
        :pattern "clear the bench with ?thing")
      (Beat "measure-the-join" "mark-the-lengths" jemal.id
        (+ "At the Cutting Line you move its marker to the marks on the bench. One piece is "
           (str a-length) " centimetres and the other is " (str b-length) ". Together they take up "
           (str full-length) ". Jemal makes a pencil mark across the join. “Two halves of one line. I can line those back up after it's wrapped.” "
           "You wrap the joined rail lightly so you can compare it at the shed without scratching it.")
        "Dev checked both section sizes and Jemal marked the matching joint."
        :after #("clear-the-bench")
        :reveal #(#(cut-marker.id measure-line) #(carrier "pack") #(key.id shop.id))
        :pattern "measure the two sections with ?thing")
      (Beat "check-the-short-rack" "compare-the-short-cradle" osman.id
        (+ "Osman lets you in at 46 Whitepath. At the Short Rack he plants its peg above the horizontal cradle so he can hang a slip. You hold the parcel against the two end stops. “"
           (str short-clearance) " clear,” he says. “It'll be in the aisle any other way you put it here. Both pieces would fit flat, though.”")
        "Osman prepared the Short Rack and the parcel's joined length exceeded the cradle's clearance."
        :after #("measure-the-join") :carry #(carrier)
        :reveal #(#(low-peg.id low-rail) #(osman.id high.id))
        :pattern "test the parcel at the short rack with ?thing")
      (Beat "check-the-tall-rack" "compare-the-tall-bay" osman.id
        (+ "At the Tall Rack Osman puts another peg in the rail and holds the strap aside. “"
           (str tall-clearance) " clear upright. The whole thing can stand here with the strap on it. To take it down you've got to use the wide door. You'd want a second pair of hands at the far end.” You hold the parcel up against the bay and see the spare space above it.")
        "Osman prepared a tall strapped bay, and Dev confirmed its clearance for the joined rail."
        :after #("check-the-short-rack") :carry #(carrier)
        :reveal #(#(high-peg.id high-rail) #(osman.id bell.id))
        :pattern "test an upright space with ?thing")
      (Beat "choose-collection" "ask-about-picking-up" osman.id
        "Osman takes a slip from beside the Pickup Bell. “If you split it, one person can walk off with the pieces now. If you leave it joined, I'll bring them round to the wide door when I open it at four.” You look at the pencil line going straight across the join. Even you would want to be shown the first time."
        "Osman offered immediate pickup in two pieces or a later two-person pickup for the intact rail."
        :after #("check-the-tall-rack") :carry #(carrier)
        :reveal #(#(tie "pack")) :pattern "ask ?thing how the rail could be collected")
      (Beat "mark-the-two-pieces" "prepare-a-split-parcel" osman.id
        "“Let's leave it in pieces. The marks have to show before the paper comes off.” Osman clears the packing end and holds one half while you uncouple the joint. You put a copy of Jemal's line on each wrapper and draw two line ends coming together on a card. Osman goes to the Short Rack with you."
        "Dev separated both sections and made the joint marks visible on their wrappers."
        :after #("choose-collection") :group "parcel-plan" :carry #(carrier)
        :reveal #(#(carrier bell.id) #(end-a "pack") #(end-b "pack") #(seal "pack") #(osman.id low.id))
        :pattern "ask ?thing to pack the two sections")
      (Beat "leave-two-pieces" "shelve-the-sections" osman.id
        "Osman lays the two wrapped pieces beside each other so the pencil ends both face the aisle. You tuck the assembly card between them. He puts the slip on the peg over that one place. There's nothing sticking out for anyone to walk into."
        "Dev and Osman stored both separate sections flat, with an assembly card and one pickup slip."
        :after #("mark-the-two-pieces") :carry #(end-a end-b tie)
        :reveal #(#(end-a shallow) #(end-b shallow) #(seal shallow) #(tie low-peg.id))
        :pattern "leave the two wrapped sections with ?thing")
      (Beat "ask-for-a-later-pickup" "book-the-wide-door" osman.id
        "“Keep Jemal's join as it is,” you say. Osman writes four o'clock on the slip and leaves room for the second person's name. You take one end and he takes the other. If you lift it together, the ends don't scrape."
        "Dev booked a two-person pickup and kept the sections joined."
        :after #("choose-collection") :group "parcel-plan" :carry #(carrier)
        :reveal #(#(osman.id high.id)) :pattern "ask ?thing to book the wide door")
      (Beat "stand-the-whole-rail" "store-the-joined-rail" osman.id
        "You stand the parcel on its end inside the tall bay while Osman takes the strap round it. He gets you to let go one hand at a time. It stays standing. The joined mark is still there under the paper. You put the wide-door slip on the Tall Rack peg."
        "Dev and Osman stored the intact parcel upright under a later pickup slip."
        :after #("ask-for-a-later-pickup") :carry #(carrier tie)
        :reveal #(#(carrier lengthwise) #(tie high-peg.id))
        :pattern "stand the joined parcel with ?thing"))
    :rooms [bench.id shop.id cutting.id haw.id whitepath.id shed.id low.id high.id bell.id]
    :cast {jemal.id bench.id osman.id low.id}
    :props {brush.id brush-shelf key.id None cut-marker.id None low-peg.id None high-peg.id None
            brush-shelf bench.id bench-fitting bench.id measure-line cutting.id low-rail low.id high-rail high.id
            shallow low.id lengthwise high.id tie None carrier bench.id end-a carrier end-b carrier seal None}
    :local {brush-shelf (Entity "feature" "the brush shelf" #("shelf") "The brush stays clear of the padded cradle.")
            bench-fitting (Entity "feature" "the padded cradle" #("cradle") "Its key adjusts the position of the padded block.")
            measure-line (Entity "feature" "the length marks" #("marks") "Dev can read off each section here.")
            low-rail (Entity "feature" "the short peg rail" #("rail") "A peg here takes a single pickup slip.")
            high-rail (Entity "feature" "the tall peg rail" #("rail") "It can mark an upright parcel.")
            shallow (Entity "feature" "the horizontal cradle" #("cradle") "Two fixed stops leave room for the shorter pieces.")
            lengthwise (Entity "feature" "the upright bay" #("bay") "Its strap stops a long parcel tipping into the aisle.")
            tie (Entity "item" "the pickup slip" #("slip") "Osman uses this to mark the collection and rack.")
            carrier (Entity "item" "the long sign-rail wrapper" #("wrapper") "Two cut lengths fit together inside it.")
            end-a (Entity "item" "the first sign-rail section" #("first section") "Part of the matching line ends at the joint.")
            end-b (Entity "item" "the second sign-rail section" #("second section") "Its line meets the one on the other section.")
            seal (Entity "item" "the assembly card" #("card") "Two ends of the same pencil line meet in the picture.")}
    :open-holders {brush-shelf "on" bench-fitting "in" measure-line "on" low-rail "on" high-rail "on"
                   shallow "in" lengthwise "in" low-peg.id "on" high-peg.id "on" carrier "in"}
    :fixtures [brush.id key.id cut-marker.id low-peg.id high-peg.id carrier end-a end-b tie seal]
    :details {shed.id "Osman is showing you the racks behind the pickup counter at 46 Whitepath."
              low.id "The Short Rack's end stops keep a parcel from sliding into the aisle."
              high.id "The Tall Rack has an upright bay and a separate wide door."
              bell.id "Ask about collections at the Pickup Bell while Osman finishes checking a parcel."}
    :answers {"how will the rail be collected" parcel-answer
              "can the whole rail fit the short rack" fit-answer
              "where is the bench brush" (fn [world] (at-item world brush.id))
              "where is the pickup slip" (fn [world] (at-item world tie))}
    :village village))

(when (= __name__ "__main__")
  (run-story-check LongParcel
    {"leave-two-pieces" [["How will the rail be collected?" "Both pieces lie in the Short Rack"]
                         ["Can the whole rail fit the Short Rack?" "The joined rail is 120"]
                         ["Where is the bench brush?" "on the brush shelf"]
                         ["Where is the pickup slip?" "on Short Rack rack peg"]]
     "stand-the-whole-rail" [["How will the rail be collected?" "standing in the Tall Rack"]
                             ["Can the whole rail fit the Short Rack?" "On its own each piece fits"]
                             ["Where is the bench brush?" "on the brush shelf"]
                             ["Where is the pickup slip?" "on Tall Rack rack peg"]]}))
