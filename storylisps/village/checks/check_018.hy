"The Map and the Wind, a Birchfield village adventure."

(import random sys)
(import collections [Counter])
(import storylisps.adventures.runtime [AdventureSession Beat Entity])
(import storylisps.adventures.sampling [sample-one])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story instance play-connected])

(setv village (Village)
      season "autumn-afternoon"
      library (village.fact "birchfield-reading-room")
      desk (village.fact "birchfield-reading-room-returns-desk")
      marker (village.fact "birchfield-reading-room-returns-desk-location-marker")
      drawer (village.fact "birchfield-reading-room-map-drawer")
      tab (village.fact "birchfield-reading-room-map-drawer-index-tab")
      table (village.fact "birchfield-reading-room-quiet-table")
      tile (village.fact "birchfield-reading-room-quiet-table-place-marker")
      stamp (village.fact "birchfield-reading-room-kit-return-stamp")
      pavilion (village.fact "kite-field-pavilion")
      post (village.fact "kite-field-pavilion-wind-post")
      post-marker (village.fact "kite-field-pavilion-wind-post-location-marker")
      bench (village.fact "kite-field-pavilion-string-bench")
      birch (village.one library.id "street")
      rise (village.one pavilion.id "street")
      iona (village.one library.id "stewards")
      danny (village.one pavilion.id "stewards")
      oona (village.fact "oona-bell")
      slip "route-slip"
      sleeve "door-sleeve")

(assert (in rise.id (birch.targets "joins")))
(assert (in oona.id (iona.targets "child")))
(assert (in oona.id (danny.targets "child")))
(for [[item place] [[marker desk] [tab drawer] [tile table] [stamp library] [post-marker post]]]
  (assert (= (get (village.initial-placement item.id) 0) place.id)))
(assert (stamp.allowed? "shift" iona.id))
(assert (post-marker.allowed? "shift" danny.id))
(assert (= (.get post.fields "setting") "inside"))

(defn slip-location [world]
  (setv position (.get world.positions slip))
  (cond
    (= position "pack") "You're carrying the route slip."
    (= position sleeve) "The route slip is in the clear sleeve beside the Wind Post."
    (= position oona.id) "Oona has the route slip at the Quiet Table."
    (is position None) "Iona still has the blank slips at the returns desk."
    True (+ "The route slip is at " (world.name position) ".")))

(defn directions-plan [world]
  (cond
    (= world.resolution "posted-copy")
      (+ "Visitors can follow the slip themselves once they reach "
         (get pavilion.fields "address") ". Iona gives them the address at the library. "
         "The slip shows them where to wait inside.")
    (= world.resolution "planned-walk")
      "Oona will meet the group at the Quiet Table and walk over with them."
    (in "checked-post" world.story)
      "You've checked the route. The slip could go in the pavilion sleeve or back to Oona."
    True "Nobody has checked that the directions make sense at the pavilion yet."))

(defn last-landmark [world]
  (if (in "checked-post" world.story)
    (+ "The Wind Post is under cover inside " pavilion.name ". Look for the "
       (post-marker.attribute "base" season) " marker.")
    "The slip gives the address, and you still need to confirm the last landmark."))

(setv beats
  #((Beat "took-blank" "collect-slip" iona.id
      (+ "“Are these for the kite people?” you ask.\n"
         "Iona looks at the blank slips tucked against the wooden desk marker. “They’re for the people who turn up "
         "with a string wound round their wrist and then ask me which field. I used to say, ‘Look for the Wind Post.’ "
         "Twice this week somebody has gone out looking for a post in the wind.”\n"
         "She gives you a slip with the returns stamp on its back. “The old map’s indexed in the drawer. Can you "
         "and Oona make me directions that start where people actually are?”")
      "Iona gave you a stamped slip and pointed you to the indexed map."
      :pattern "ask ?thing for a route slip" :reveal #(#(slip "pack")))
    (Beat "read-map" "read-index" tab.id
      (+ "The little " (tab.attribute "base" season)
         " tab leads to a map that unfolds twice. The first fold brings up "
         birch.name ". The second takes you across to " rise.name ". Beside the pavilion someone "
         "has drawn two short strokes for a doorway. From far away they could pass for a single arrow. "
         "You have to get quite close to see what the mapmaker meant.")
      "The index tab led you to the library map and its small doorway symbol."
      :pattern "check ?thing" :after #("took-blank") :carry #(slip))
    (Beat "lettered-slip" "letter-slip" oona.id
      (+ "Oona uses the square tile to hold the corner flat. She writes “"
         (.upper (get pavilion.fields "address")) "” so big that the last letter goes past the ruled line.\n"
         "“My gran can read it from there,” she says, leaning back until her feet leave the floor. "
         "“She’ll still ask how many doors there are. What if somebody wanted to come with us instead? "
         "I could wait by this table until everybody was here.”\n"
         "You draw the two little lines from the map with a question mark beside them. Oona slides the slip back to you. "
         "“Go see how wrong we are,” she says.")
      "Oona put the pavilion's real address in large letters and offered to guide a group."
      :pattern "ask ?thing to letter the slip" :after #("read-map") :carry #(slip))
    (Beat "heard-danny" "ask-turn" danny.id
      (+ "Danny has pinned a knot of green string with his elbow to keep it from undoing itself. "
         "You show him the two lines you've copied onto the slip.\n"
         "“The door's right. You want the one at " (get pavilion.fields "address")
         ". Straight inside from it is the marker. Plenty of room to stand there while people put their kites together. "
         "If Iona sends visitors over at their own times, we can leave the sign in the clear sleeve there. "
         "Or she can bring the group round herself. She knows which door now, if you tell her.”")
      "Danny confirmed the door on Kite Rise and offered a sheltered spot for the directions."
      :pattern "ask ?thing which door to use" :after #("lettered-slip") :carry #(slip))
    (Beat "checked-post" "check-post" post-marker.id
      (+ "Inside the pavilion you can put your finger on the "
         (post-marker.attribute "base" season)
         " marker without getting your hand wet. You turn the slip so the address reads towards the doorway. "
         "Through the glass, a snapped tail of blue ribbon flips straight up. The paper in your hand stays still. "
         "You cross out the question mark and add one word in the gap. INSIDE.")
      "The position of the public marker confirmed that the last part of the route was indoors."
      :pattern "verify ?thing" :after #("heard-danny") :carry #(slip))
    (Beat "posted-copy" "post-slip" sleeve
      (+ "A bit of string sticks to the sleeve where a kite child has tied too many knots. "
         "You pull the bottom edge flat and slip the directions in behind it. "
         "From the door the big lettering is easy to make out. The smaller line beneath it looks less like an instruction than an invitation.")
      "The route slip went into the sheltered sleeve at the pavilion, where visitors can follow it themselves."
      :pattern "put the slip in ?thing" :after #("checked-post") :carry #(slip)
      :reveal #(#(slip sleeve)) :group "directions")
    (Beat "planned-walk" "give-slip" oona.id
      (+ "Oona reads INSIDE and laughs. “That was the whole problem. All those lines, and we just needed to say inside.”\n"
         "You give her the slip. She folds it on the ruled line without hiding the address. "
         "“I'll wait right here. If my gran arrives first I'll ask her to read where we're going. "
         "She used to do that with me on the bus.”")
      "Oona took the route slip and agreed to guide the group from the library."
      :pattern "give the slip to ?thing" :after #("checked-post") :carry #(slip)
      :reveal #(#(slip oona.id)) :group "directions")))

(setv TheMapAndTheWind
  (connected-story "The Map and the Wind" desk.id
    (+ "A dry leaf chases you up Birch Walk and comes to rest at your heel in the Reading Room. "
       "You've come to find out where the kites will go up. It sounds easy until you hear Iona Bell at the returns desk, "
       "telling someone for the second time that the Wind Post is a meeting place. "
       "At the Quiet Table Oona has cleared herself a little square of space. She has a pencil and an idea.")
    "Check the route from the Reading Room to the kite pavilion. Leave directions for independent walkers or help Oona lead a group in person."
    {"posted-copy" #("directions-posted" "A visitor pauses in the doorway to read. “Iona sent me over,” she says, easing a kite in sideways. She follows the arrow with her finger. “Oh, we're here already.”")
     "planned-walk" #("walking-group-planned" "Iona sees Oona unfold the slip for the next visitor. She leaves the Returns Desk marker where it is. There will be somebody here to explain the way.")}
    beats
    :rooms [desk.id library.id drawer.id table.id birch.id rise.id pavilion.id post.id bench.id]
    :cast {iona.id desk.id danny.id bench.id oona.id table.id}
    :props {marker.id None tab.id None tile.id None stamp.id None post-marker.id None
            slip None sleeve post.id}
    :local {slip (Entity "item" "the route slip" #("slip" "route slip")
                   "A stiff rectangle of paper, with a small red return stamp on the back. One of its corners is slightly skew.")
            sleeve (Entity "feature" "the clear sleeve" #("sleeve" "clear sleeve")
                    "A clear pocket beside the Wind Post marker. You can read through it as long as you slide the paper in face out.")}
    :fixtures [marker.id tab.id tile.id stamp.id post-marker.id]
    :aliases {iona.id #("iona") danny.id #("danny") oona.id #("oona") marker.id #("desk marker")
              stamp.id #("return stamp") tab.id #("index tab") tile.id #("clay tile") post-marker.id #("wind marker")}
    :details
    {desk.id (+ "Iona keeps the slips in a pile tucked against the " (marker.attribute "base" season)
               " desk marker. From here you can hear the heavy front door let out a low sigh each time somebody enters.")
     library.id (+ "At " (get library.fields "address") ", the light falls cleanly across the tiled floor. "
                  "The return stamp hangs on its hook just inside the doorway. There's a purple mark in the place "
                  "where everybody pushes the door with an elbow.")
     drawer.id "The map sheets ride over one another in a shallow drawer. The stiff index tab stands up clear of all the folds."
     table.id "Oona has used the clay place marker to hold down the corner of some scrap paper. Her pencil makes a small, sharp noise in the quiet."
     birch.id (+ "Wind runs along " birch.name ". It takes the fallen leaves in little groups and drops them at the junction.")
     rise.id (+ "A string of yellow leaves moves up " rise.name " past the door at " (get pavilion.fields "address") ".")
     pavilion.id "The pavilion door is wide enough to get a winged kite through sideways. Inside, the gust drops away."
     post.id "The Wind Post is under the roof. A wooden location marker is beside the clear sleeve. Both can be seen from the pavilion door."
     bench.id "Loose string and a bent spool have gathered on the String Bench. Danny squints at a knot small enough to hide under his thumbnail."
     marker.id "The wooden marker keeps one end of the paper pile from splaying out across the desk."
     tab.id "The index tab divides map sheets by starting street. Its edge is more worn than the paper it guards."
     tile.id "The clay place marker makes a square weight. A strip of yellow paper pokes out from underneath it."
     stamp.id "The return stamp sits in its loop on the hook. Its handle is smooth from use."
     post-marker.id "The flat wooden marker names the indoor meeting spot. The little clear sleeve beside it is empty."
     iona.id "Iona holds the stack level with one hand and knocks the crooked slips flush with the other."
     danny.id "Danny has looped one end of a green string round the end of the bench."
     oona.id "Oona presses on her pencil hard enough to leave a trace on the next sheet."}
    :answers {"where is the route slip" slip-location
              "how will visitors find the pavilion" directions-plan
              "where is the last landmark" last-landmark}
    :village village))

(defn verify-route [target]
  (defn turn [command expected]
    (setv reply (session.turn command))
    (assert (in expected reply) #(command expected reply))
    (print (+ "> " command "\n" reply "\n")))
  (setv session (AdventureSession (instance TheMapAndTheWind)))
  (print session.world.title)
  (print (+ (session.look) "\n"))
  (turn "Where is the route slip?" "blank slips")
  (turn "Take the desk marker." "belongs where it is")
  (turn "Ask Iona for a route slip." "She gives you a slip")
  (assert (= (get session.world.positions slip) "pack"))
  (turn "Go to 40 Birch Walk." "return stamp hangs")
  (turn "Examine the return stamp." "smooth from use")
  (turn "Go to Map Drawer." "stiff index tab")
  (turn "Check the index tab." "two short strokes")
  (turn "Go to Birchfield Reading Room." "tiled floor")
  (turn "Go to Quiet Table." "clay place marker")
  (turn "Ask Oona to letter the slip." "42 KITE RISE")
  (turn "Give the slip to Oona." "something to discover")
  (turn "Go to Birchfield Reading Room." "tiled floor")
  (turn "Go to Birch Walk." "junction")
  (turn "Go to Kite Rise." "42 Kite Rise")
  (turn "Go to 42 Kite Rise." "winged kite")
  (turn "Go to String Bench." "bent spool")
  (turn "Ask Danny which door to use." "Straight inside")
  (turn "Where is the last landmark?" "still need to confirm")
  (turn "Go to Kite Field Pavilion." "gust drops away")
  (turn "Go to Wind Post." "under the roof")
  (turn "Verify the wind marker." "INSIDE")
  (turn "Where is the last landmark?" "under cover inside Kite Field Pavilion")
  (turn "How will visitors find the pavilion?" "back to Oona")
  (if (= target "directions-posted")
    (do
      (turn "Put the slip in the clear sleeve." "we're here already")
      (turn "Where is the route slip?" "in the clear sleeve")
      (turn "How will visitors find the pavilion?" "follow the slip themselves")
      (assert (= (get session.world.positions slip) sleeve)))
    (do
      (turn "Go to Kite Field Pavilion." "winged kite")
      (turn "Go to Kite Rise." "42 Kite Rise")
      (turn "Go to Birch Walk." "junction")
      (turn "Go to Birchfield Reading Room." "tiled floor")
      (turn "Go to Quiet Table." "Oona")
      (turn "Give the slip to Oona." "somebody here to explain")
      (turn "Where is the route slip?" "Oona has")
      (turn "How will visitors find the pavilion?" "walk over with them")
      (assert (= (get session.world.positions slip) oona.id))))
  (assert (= session.world.ending target)))

(defn verify-sampler []
  (setv rng (random.Random 18072)
        endings (Counter (gfor attempt (range 36) (get (sample-one TheMapAndTheWind rng None "story") "ending"))))
  (assert (= (set endings) #{"directions-posted" "walking-group-planned"}) endings)
  (print (dict endings)))

(when (= __name__ "__main__")
  (cond
    (= (cut sys.argv 1 None) ["--play"]) (play-connected TheMapAndTheWind)
    (= (cut sys.argv 1 None) ["--check-sampler"]) (verify-sampler)
    True (do (verify-route "directions-posted") (verify-route "walking-group-planned") (verify-sampler))))
