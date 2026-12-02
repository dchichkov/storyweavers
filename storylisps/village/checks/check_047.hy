"The First Tile. A class comes to the kiln before the kiln is ready."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [at-item connected-story])
(import storylisps.village.checks.replay [run-story-check])

(setv village (Village)
      period "spring-morning"
      rope-marker (village.fact "dove-parish-hall-bell-rope-location-marker")
      rack (village.fact "dove-parish-hall-long-coat-rack")
      rack-peg (village.fact "dove-parish-hall-long-coat-rack-rack-peg")
      slate (village.fact "dove-parish-hall-kit-booking-slate")
      kiln (village.fact "pear-tree-kiln")
      sink (village.fact "pear-tree-kiln-glaze-sink")
      sink-marker (village.fact "pear-tree-kiln-glaze-sink-location-marker")
      shelf (village.fact "pear-tree-kiln-tile-shelf")
      stock (village.fact "pear-tree-kiln-tile-shelf-stock-slip")
      cooling (village.fact "pear-tree-kiln-cooling-table")
      hall (village.one slate.id "kept-at")
      rope (village.one rope-marker.id "kept-at")
      dove (village.one hall.id "street")
      spinney (village.one kiln.id "street")
      nell (village.one hall.id "stewards")
      hamid (village.one kiln.id "stewards")
      tari (village.one kiln.id "workers")
      count (get stock.fields "count")
      order "class-order-slip"
      tiles "four-tile-sample-tray"
      rubbing "clay-pattern-rubbing"
      low-board "rack-rubbing-board"
      class-table "hall-class-table")

(assert (in spinney.id (dove.targets "joins")))
(assert (and (hall.allowed? "manage" nell.id) (kiln.allowed? "manage" hamid.id)))
(assert (in kiln.id (tari.targets "works-at")))
(assert (= count 4))
(for [room [sink shelf cooling]]
  (assert (= (room.one "building") kiln.id))
  (assert (= (get room.fields "access") "staff")))
(for [[object room slot] [[rope-marker rope "shelf"] [rack-peg rack "shelf"]
                          [slate hall "hook"] [sink-marker sink "shelf"] [stock shelf "shelf"]]]
  (assert (= (village.initial-placement object.id) #(room.id slot))))
(assert (and (stock.allowed? "take" hamid.id) (not (stock.allowed? "take" tari.id))))
(assert (not (rack-peg.allowed? "take" tari.id)))

(defn lesson-answer [world]
  (cond
    (= (.get world.positions tiles) class-table)
      (+ "The class can handle the " (str count) " cold samples at the hall table with Tari.")
    (and (= (.get world.positions rubbing) low-board)
         (= (.get world.positions tiles) shelf.id)
         (= (.get world.positions tari.id) spinney.id))
      (+ "The class can trace the paper rubbing. Tari is at the kiln with the " (str count) " cold samples.")
    True "The class has not decided what to try."))

(defn privacy-answer [world]
  (if (and (= (.get world.positions sink-marker.id) sink.id)
           (= (.get world.positions stock.id) shelf.id))
    "The cooling work is still in the staff workshop. The sink marker and stock slip stayed there."
    "A workshop fixture has moved."))

(setv FirstTile
  (connected-story
    "The First Tile" hall.id
    (+ "You're Jo Reed. The class is early at " (get hall.fields "address")
       ". Someone has asked whether they can press a thumb into the first tile. Nell looks at the slate. "
       "“We can start here. Tari won't want a row of thumbs by the cooling table.” "
       "You know the difference between waiting to see something and being allowed to do something while you wait. You go to ask what the first person can actually try.")
    "Arrange a first activity in the hall while the kiln's private work cools."
    {"set-the-cold-samples" #("cold-tiles-on-the-table"
                             "A child turns one cold tile over and sees the mark on its back. Tari asks which way they think it was held.")
     "set-the-rubbing" #("patterns-on-paper"
                         "The first child copies half the line, notices it joins at the fold, and slides the page to the next pair of hands.")}
    #((Beat "read-class-booking" "read-class-booking" slate.id
        "Nell leaves the slate on its hook while she points to the empty line before tea. “That's ours.” She copies just that line onto a loose slip. “Take the order slip to Hamid. It's the time and the place, so he won't have to remember which class we mean.”"
        "Nell confirmed the booking and sent a copy to the kiln."
        :reveal #(#(order "pack")) :pattern "check the class booking on ?thing")
      (Beat "learned-start-mark" "read-start-mark" rope-marker.id
        (+ "The " (rope-marker.attribute "hue" period)
           " marker shows which rope is the hall bell. You leave the rope alone. At Nell's request you press an inked thumb onto the order slip. It will remind her that this class starts when the first work is set out, without a second call.")
        "The hall bell remains still while the group gets its first work."
        :after #("read-class-booking") :carry #(order)
        :pattern "read the start mark beside ?thing")
      (Beat "left-coat-space" "check-coat-space" rack-peg.id
        "At the Long Coat Rack you check the spare peg against the line of hanging coats. A wet sleeve would hang over the work if the paper went on the high shelf. You unfold the low writing board beneath it, clear of the floor, and tell Nell where the first person can stand."
        "A lower writing board is available beside the rack."
        :after #("learned-start-mark") :carry #(order)
        :pattern "check the class space by ?thing")
      (Beat "heard-kiln-count" "ask-kiln-boundary" hamid.id
        (+ "Outside " (get kiln.fields "address")
           ", Hamid looks at the copied booking. He keeps the staff door against his shoe. “See the "
           (sink-marker.attribute "hue" period) " marker by the Glaze Sink? From there to the Cooling Table is our work path. "
           "The stock slip on the Tile Shelf says " (str count)
           " cold samples. Ask Tari about those or the paper rubbing. The work on the Cooling Table stays here either way.”")
        "The kiln steward separated four cold samples from work still on the Cooling Table."
        :after #("left-coat-space") :carry #(order)
        :pattern "ask ?thing about the class at the kiln")
      (Beat "arranged-cold-tiles" "request-cold-samples" tari.id
        "“The four cold ones could go inside the hall,” Tari says. “Pick the one that feels most like bark. Explain why before you swap it.” She puts the samples on a light tray. “I'll walk over with you. I can have it back before the kiln work is ready.”"
        "Tari agreed to show the cold samples in the hall and left the cooling pieces alone."
        :after #("heard-kiln-count") :group "first-class-task"
        :reveal #(#(tiles "pack") #(tari.id hall.id)) :pattern "ask ?thing for the cold samples")
      (Beat "set-the-cold-samples" "set-sample-tray" class-table
        "You set the tray on the hall table beside Nell's waiting pencil. Tari leaves space between every tile. She puts her hands behind her back and asks the first visitor to pick which one to pass along."
        "The hall table holds four cold samples and Tari has come to the hall to guide the class."
        :after #("arranged-cold-tiles") :carry #(tiles)
        :reveal #(#(tiles class-table)) :pattern "set the sample tray on ?thing")
      (Beat "arranged-a-rubbing" "request-paper-pattern" tari.id
        "Tari holds up a folded paper rubbing. “It's the edge everyone misses. Put a finger where the line turns, fold it back, and try to draw the bit you can't see.” She gives you the paper. “They can start with that, and I'll keep the tiles here and finish the work.”"
        "Tari loaned a paper rubbing while keeping the cold samples and remaining at the kiln."
        :after #("heard-kiln-count") :group "first-class-task"
        :reveal #(#(rubbing "pack")) :pattern "ask ?thing for the paper rubbing")
      (Beat "set-the-rubbing" "clip-class-rubbing" low-board
        "You clip the rubbing low enough that someone can follow the edge without lifting it. At the fold you put a short pencil sideways as a starting place. Nell leaves her slate on its hook and goes to find a longer pencil for the next child."
        "The paper rubbing is available at the low writing board while Tari stays at the kiln."
        :after #("arranged-a-rubbing") :carry #(rubbing)
        :reveal #(#(rubbing low-board)) :pattern "clip the rubbing at ?thing"))
    :rooms [hall.id dove.id spinney.id rack.id rope.id kiln.id sink.id shelf.id cooling.id]
    :closed [kiln.id sink.id shelf.id cooling.id]
    :cast {nell.id hall.id hamid.id spinney.id tari.id spinney.id}
    :props {rope-marker.id None rack-peg.id None slate.id None sink-marker.id None stock.id None
            low-board rack.id class-table hall.id order None tiles shelf.id rubbing kiln.id}
    :local {low-board (Entity "feature" "the low writing board" #("board") "The clip is low enough for a short visitor.")
            class-table (Entity "feature" "the hall class table" #("class table") "A clean space beside the booking slate.")
            order (Entity "item" "the class order slip" #("order slip") "Dove Parish Hall, before tea.")
            tiles (Entity "item" "the tray of cold sample tiles" #("tray") "Four old samples with edges you can compare.")
            rubbing (Entity "item" "the paper rubbing" #("rubbing") "A line turns right where the folded paper opens.")}
    :open-holders {low-board "on" class-table "on"}
    :fixtures [rope-marker.id rack-peg.id slate.id sink-marker.id stock.id]
    :aliases {rope-marker.id #("bell marker") rack-peg.id #("rack peg") slate.id #("booking slate")
              nell.id #("nell") tari.id #("tari") hamid.id #("hamid")}
    :details {hall.id "A clear table stands in the middle of the hall. The booking slate hangs on its hook."
              rack.id "The coats are at one end. A low writing board folds out under the spare peg."
              rope.id "The marker on its shelf names the hall bell."
              spinney.id "Tari and Hamid are outside the kiln. You can speak to them without crossing the staff doorway."
              stock.id "The slip counts four old samples. It stays on its keeper shelf."
              cooling.id "The cooling table is inside the staff work area."}
    :answers {"what can the class try" lesson-answer
              "did you move anything in the workshop" privacy-answer
              "where is the rubbing" (fn [world] (at-item world rubbing))
              "where is the sample tray" (fn [world] (at-item world tiles))}
    :village village))

(setv questions
  {"set-the-cold-samples" [["What can the class try?" "4 cold samples at the hall table with Tari"]
                           ["Where is the sample tray?" "on the hall class table"]
                           ["Did you move anything in the workshop?" "still in the staff workshop"]]
   "set-the-rubbing" [["What can the class try?" "Tari is at the kiln with the 4 cold samples"]
                      ["Where is the rubbing?" "on the low writing board"]
                      ["Where is the sample tray?" "at Tile Shelf"]
                      ["Did you move anything in the workshop?" "still in the staff workshop"]]})

(when (= __name__ "__main__") (run-story-check FirstTile questions))
