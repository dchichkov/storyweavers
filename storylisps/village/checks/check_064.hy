"The Thread at the Window. Nia tries to teach a repair before the bus comes."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [at-item connected-story])
(import storylisps.village.checks.replay [run-story-check])

(setv village (Village)
      brush (village.fact "gravel-bus-shelter-bench-end-bench-brush")
      queue (village.fact "gravel-bus-shelter-queue-line")
      queue-marker (village.fact "gravel-bus-shelter-queue-line-location-marker")
      route-card (village.fact "gravel-bus-shelter-kit-route-card")
      needle-room (village.fact "eastgate-needle-room")
      drawers (village.fact "eastgate-needle-room-thread-drawers")
      drawer-marker (village.fact "eastgate-needle-room-thread-drawers-location-marker")
      table (village.fact "eastgate-needle-room-pressing-table")
      table-marker (village.fact "eastgate-needle-room-pressing-table-place-marker")
      window (village.fact "eastgate-needle-room-cloth-window")
      bench (village.one brush.id "kept-at")
      shelter (village.one queue.id "building")
      gravel (village.one shelter.id "street")
      avenue (village.one needle-room.id "street")
      bina (village.one shelter.id "stewards")
      meg (village.one needle-room.id "stewards")
      nia (village.fact "nia-gray")
      brush-shelf "brush-shelf"
      queue-post "queue-post"
      queue-counter "queue-counter"
      drawers-shelf "drawer-marker-shelf"
      table-edge "marking-edge"
      sill "cloth-window-sill"
      board "bench-end-lesson-board"
      practice "practice-strap"
      direction "cloth-window-direction")

(assert (= (get needle-room.fields "access") "staff"))
(assert (in bina.id (nia.targets "parent")))
(assert (in meg.id (nia.targets "parent")))
(assert (in avenue.id (gravel.targets "joins")))
(for [place [drawers table window]]
  (assert (= (place.one "building") needle-room.id)))
(for [[item owner place slot use keeper] [[brush shelter bench "shelf" "sweep" bina]
                                         [queue-marker shelter queue "shelf" "mark" bina]
                                         [route-card shelter shelter "hook" "guide" bina]
                                         [drawer-marker needle-room drawers "shelf" "mark" meg]
                                         [table-marker needle-room table "shelf" "mark" meg]]]
  (assert (= (item.one "owner") owner.id))
  (assert (= (village.initial-placement item.id) #(place.id slot)))
  (assert (= (get item.fields "use") use))
  (assert (in keeper.id (get item.permissions "shift"))))

(defn lesson-answer [world]
  (cond
    (= (.get world.positions practice) board)
      "Nia has left the practice strap on the small board at Bench End. People can try it while they wait."
    (and (= (.get world.positions practice) sill)
         (= (.get world.positions direction) queue-counter))
      "The practice strap is at the Cloth Window. A direction slip by the route card tells passengers where to go after the bus."
    True "The lesson hasn't been put out yet."))

(defn queue-answer [world]
  (if (and (= (.get world.positions queue-marker.id) queue-post)
           (= (.get world.positions brush.id) brush-shelf)
           (= (.get world.positions route-card.id) queue-counter))
    "The brush is back on the shelf. The marker points along the queue, and the route card can be read from there."
    "Bina hasn't finished setting up the queue yet."))

(setv ThreadAtTheWindow
  (connected-story
    "The Thread at the Window" bench.id
    "You're Nia Gray. The seam on your schoolbag strap split in the bus queue this morning. Meg put in a temporary stitch, and two people asked you how she did it. You said you'd find a way to show them. At the shelter, Bina runs a finger along the wet edge of the seat and holds it up for you to see."
    "Help people learn the strap repair while keeping the bus line usable."
    {"teach-at-the-bench" #("one-minute-mending" "A woman at the back tries the two holes with her eyes on the bus. She hands you the cardboard with the thread still loose so the next person can have a turn.")
     "send-them-to-the-window" #("after-the-bus" "When the bus pulls away, a man who came to see someone off stays behind to read the slip. He tugs the end of his own worn strap all the way to East Avenue.")}
    #((Beat "clear-the-seat" "ask-to-sweep" bina.id
        "“I only need this end,” you say, holding up the width of a schoolbook. Bina takes the shelter's bench brush from the high shelf, sweeps off the grit, and puts the brush straight back. “Sit on the dry bit. The lesson can't take a seat off someone who needs it.”"
        "Bina cleared the seat with the shelter's brush and put it back."
        :reveal #(#(bina.id queue.id)) :pattern "ask ?thing to brush off the seat")
      (Beat "set-the-line" "ask-to-mark-queue" bina.id
        "At Queue Line Bina sets its location marker onto the post where late arrivals can see it. She fetches the route card from its hook and lays it on the little counter facing the line. “You shouldn't have to step out to find out which bus you're waiting for.” You notice there is room for a second small card beside it."
        "Bina made the queue marker and route card readable without leaving the line."
        :after #("clear-the-seat") :reveal #(#(queue-marker.id queue-post) #(route-card.id queue-counter))
        :pattern "ask ?thing to mark the queue")
      (Beat "find-the-thread" "choose-a-thread" meg.id
        "Meg lets you into the Needle Room and takes you to the Thread Drawers. She taps the drawers' little location marker. “Read that corner first. The one below it is heavy thread. Try the blue spool and the white scrap so you can see which way the stitch comes back.”"
        "Meg pointed Nia to the right drawer for visible thread."
        :after #("set-the-line") :reveal #(#(meg.id table.id))
        :pattern "ask ?thing where to find heavy thread")
      (Beat "make-the-practice-strap" "make-a-practice-strap" meg.id
        "At the Pressing Table Meg moves its place marker up to the bare end, clear of the work someone left folded. She makes two holes in a piece of card with the awl and lays the old strap over it to show how far apart they go. “We'll use the stiff end of this thread. Nothing sharp for anyone to drop.” You make a stitch and undo it to check that you could show it again."
        "Meg marked a clear end of the table and made a two-hole practice strap with Nia."
        :after #("find-the-thread") :reveal #(#(table-marker.id table-edge) #(practice table.id)
                                                #(meg.id window.id))
        :pattern "make a practice strap with ?thing")
      (Beat "choose-the-bench" "borrow-the-strap" meg.id
        "At the Cloth Window you tell Meg you can teach a short turn at the shelter. She rolls the practice strap with its cardboard in the middle and hands it to you. “Have them put one stitch in and take it out. If somebody wants their own strap fixed, send them here when the bus has gone.”"
        "Meg handed Nia the practice strap to demonstrate at the shelter."
        :after #("make-the-practice-strap") :group "lesson-place"
        :reveal #(#(practice "pack")) :pattern "ask ?thing for the shelter lesson")
      (Beat "teach-at-the-bench" "show-the-stitch" board
        "You wedge the cardboard on a small board beside the end of the bench. “Through here once, then back through the other hole.” You step out of the way as the line moves. The thread is long enough to take a turn without lifting the board or sitting down."
        "Nia set up the hands-on practice by the shelter bench."
        :after #("choose-the-bench") :carry #(practice) :reveal #(#(practice board))
        :pattern "show the stitch on ?thing")
      (Beat "choose-the-window" "leave-the-strap" meg.id
        "“Leave it here,” you say. “I know one man in the queue wants you to look at his actual strap. He won't ask where everyone can hear.” Meg puts the practice strap on the Cloth Window sill and writes Eastgate Needle Room, 48 East Avenue on a small slip. Underneath you add, AFTER THE BUS."
        "Meg kept the practice strap at the Cloth Window and gave Nia a direction slip."
        :after #("make-the-practice-strap") :group "lesson-place"
        :reveal #(#(practice sill) #(direction "pack"))
        :pattern "ask ?thing to keep the lesson at the window")
      (Beat "send-them-to-the-window" "show-the-address" bina.id
        "Bina lifts one edge of the route card so you can slide your slip under it. It stays within the little counter, out of the way of the bags along the line. You read it once at the back of the queue. You can see the time and the address without leaning out."
        "Nia posted the directions with Bina at the Queue Line."
        :after #("choose-the-window") :carry #(direction) :reveal #(#(direction queue-counter))
        :pattern "give ?thing the directions for the window"))
    :rooms [bench.id shelter.id queue.id gravel.id avenue.id needle-room.id drawers.id table.id window.id]
    :cast {bina.id bench.id meg.id drawers.id}
    :props {brush.id brush-shelf queue-marker.id queue.id route-card.id None drawer-marker.id drawers-shelf
            table-marker.id table.id brush-shelf bench.id queue-post queue.id queue-counter queue.id
            drawers-shelf drawers.id table-edge table.id sill window.id board bench.id practice None direction None}
    :local {brush-shelf (Entity "feature" "the high shelf" #("shelf") "Bina keeps the brush out of the way here.")
            queue-post (Entity "feature" "the queue post" #("post") "People at the back can see it over the bags.")
            queue-counter (Entity "feature" "the queue counter" #("counter") "Small cards sit flat here.")
            drawers-shelf (Entity "feature" "the drawer shelf" #("shelf") "The location marker is set where Meg can point it out.")
            table-edge (Entity "feature" "the bare end of the table" #("end") "A little marker keeps the folded work separate.")
            sill (Entity "feature" "the Cloth Window sill" #("sill") "Meg can speak to one visitor at a time across it.")
            board (Entity "feature" "the small lesson board" #("board") "There is room for a piece of card beside the seat.")
            practice (Entity "item" "the practice strap" #("strap") "Two holes and a loose blue thread.")
            direction (Entity "item" "the direction slip" #("slip") "Eastgate Needle Room, 48 East Avenue. After the bus.")}
    :open-holders {brush-shelf "on" queue-post "on" queue-counter "on" drawers-shelf "on"
                   table-edge "on" sill "on" board "on"}
    :fixtures [brush.id queue-marker.id route-card.id drawer-marker.id table-marker.id practice direction]
    :details {needle-room.id "Meg has agreed to supervise your work inside the Needle Room."
              drawers.id "The drawer of heavy thread is just below the small location marker."
              table.id "Folded work is stacked at one end of the Pressing Table."
              window.id "The Cloth Window has room for one person to ask for a repair."}
    :answers {"where can people learn the stitch" lesson-answer
              "can people read the route from the line" queue-answer
              "where is the pressing table marker" (fn [world] (at-item world table-marker.id))
              "where is the practice strap" (fn [world] (at-item world practice))}
    :village village))

(when (= __name__ "__main__")
  (run-story-check ThreadAtTheWindow
    {"teach-at-the-bench" [["Where can people learn the stitch?" "on the small board at Bench End"]
                           ["Can people read the route from the line?" "the route card can be read from there"]
                           ["Where is the pressing table marker?" "on the bare end of the table"]]
     "send-them-to-the-window" [["Where can people learn the stitch?" "A direction slip by the route card"]
                                ["Can people read the route from the line?" "marker points along the queue"]
                                ["Where is the practice strap?" "on the Cloth Window sill"]]}))
