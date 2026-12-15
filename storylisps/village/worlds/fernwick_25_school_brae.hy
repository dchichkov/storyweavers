"Tom makes a course with a boat, a low arch, and a very long reach."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      home (v.fact "fernwick-25-school-brae")
      street (v.fact "school-brae")
      tom (v.fact "tom-gill")
      mara (v.fact "mara-gill")
      sam (v.fact "sam-flint"))

(assert (and (= (get home.fields "access") "family")
             (= (home.one "street") street.id)))
(assert (and (= (street.attribute "access") "open")
             (in "bracken-hill" (street.targets "joins"))))
(assert (and (= (get tom.fields "pronouns") "he")
             (in mara.id (tom.targets "parent"))))
(assert (and (= (get mara.fields "pronouns") "she")
             (in tom.id (mara.targets "child"))))
(assert (and (= (get sam.fields "pronouns") "they")
             (in mara.id (sam.targets "neighbor"))))

(setv entry-room street.id
      anchor-facts #("fernwick-25-school-brae" "school-brae" "tom-gill"
                     "mara-gill" "sam-flint")
      strip "tom-course-strip"
      arch "tom-course-arch"
      middle "tom-course-middle"
      far "tom-course-far"
      home-square "tom-course-home"
      boat "tom-course-boat"
      tray "tom-course-tray"
      lip "tom-course-lip"
      star "tom-course-star")

(defn boat-place [w]
  (setv place (at-item w boat))
  (if (= (.get w.positions boat) tray)
    (+ place " " (at-item w tray))
    place))

(defn tray-place [w]
  (at-item w tray))

(defn choice-state [w]
  (cond
    (in "choose-slope" w.story)
      "Tom chose a short return slope. The choice itself didn't move the boat."
    (in "choose-tray" w.story)
      "Tom chose the pull tray. The choice itself didn't move the boat."
    True "Tom hasn't chosen a way to bring the boat back."))

(defn reach-state [w]
  (cond
    (in "try-tray" w.story)
      "Tom has played with the boat in the tray and drawn it back by the tab."
    (in "try-slope" w.story)
      "Tom has given the boat a flick and reached it again on the short square."
    (in "pull-tray" w.story)
      "Tom has drawn the tray back within reach, with the boat on it."
    (in "return-boat" w.story)
      "The boat has come back to the home square, within Tom's reach."
    (in "reach" w.story)
      "Tom tried to reach the boat at the far square, but his fingers didn't get there."
    (in "flick" w.story)
      "Tom could touch the boat through the arch, but his first flick didn't send it through."
    True "Tom hasn't tried his first flick yet."))

(defn mara-state [w]
  (if (in "tip" w.story)
    "Mara lifted the near end, expecting the boat to come back. It slid away instead."
    "Mara hasn't tried lifting the strip."))

(defn star-state [w]
  (if (in "draw-star" w.story)
    "The chalk star is on the home square."
    "There isn't a chalk star on the course yet."))

(setv story-type
 (connected-story
  "Tom and the Boat Beyond the Arch"
  street.id
  "A paper boat is stuck halfway through a cardboard arch on School Brae. Tom has drawn a long course on a strip beside the paved walk, and the boat won't take its turn. He wants to play from his starting line without someone moving it for him each time. Mara and their neighbour Sam are close enough to watch. The blue trim of 25 School Brae is behind them."
  "Help Tom find a way to play and get his boat back from the far end."
  {"slope-end" #("short-course" "The boat rests on the short home square, where Tom can reach it.")
   "tray-end" #("pull-course" "The boat rests on the pull tray at the home square.")}
  #(
   (Beat "flick" "flick-boat" tom.id
    "Tom kneels at his line and puts one finger under the arch. ‘It just needs a little push,’ he says. His fingertip reaches the paper boat, but the arch takes up the space his hand needs. He tries to flick; the boat stays on the middle square. Tom draws his hand back and looks at the narrow opening, not at you."
    "Tom's first flick failed because the arch crowded his hand."
    :pattern "watch ?thing flick the boat")

   (Beat "tip" "tip-strip" mara.id
    "‘Perhaps the slope will bring it to you,’ Mara says. She lifts the near end of the strip. The boat slides away from Tom instead, past the arch and onto the far square. ‘Oh. That was the wrong end.’ She lowers the strip flat again. Tom's mouth opens, then he laughs once. ‘Now it's ahead by a lot.’"
    "Mara lifted the wrong end, and the boat slid to the far square."
    :after #("flick") :reveal #(#(boat far))
    :pattern "ask ?thing to raise the near end")

   (Beat "reach" "test-reach" tom.id
    "Tom stretches through the arch again, his sleeve brushing its cardboard roof. His fingers stop well short of the boat. He tries from the side, keeping his knees behind his starting line, but that is no better. ‘I can see it. I can't get it,’ he says. He sits back on his heels, leaving the boat where it is."
    "Tom tested his reach and could not touch the boat."
    :after #("tip") :pattern "watch ?thing try to reach")

   (Beat "steady" "steady-strip" sam.id
    "Sam puts a hand on the near edge of the strip when you ask. The paper stops shifting against the paving. ‘There,’ they say with warmth. ‘Now we can work out what the boat needs instead of sending the whole course after it.’ Tom taps the starting line. He still wants to stay there while he plays; Sam nods and leaves the decision with him."
    "Sam steadied the strip so the group can work on the course."
    :after #("reach") :pattern "steady the strip with ?thing")

   (Beat "compare" "compare-returns" tom.id
    "Tom studies the boat and then the long paper tray beside him. ‘We could make a short slope, with a fold to catch it here. Or we could slide the tray under it and I could pull the tab.’ Mara offers to raise the far end if he wants the slope. Sam holds the strip still while Tom waits for your suggestion."
    "Tom compared a return slope with the long pull tray."
    :after #("steady") :pattern "compare the returns with ?thing")

   (Beat "choose-slope" "choose-slope" tom.id
    "‘Let's make the short slope,’ Tom says when you suggest it. He points to the near edge of the strip, where a fold could stop the boat from sliding past him. Mara can go around to the far end and lift it. Tom keeps his place at the line. The boat is still on the far square; no one has moved it yet."
    "Tom chose the short slope without moving the boat."
    :after #("compare") :group "return-choice"
    :pattern "choose the return slope with ?thing")

   (Beat "fold-lip" "fold-lip" tom.id
    "You pinch the near edge of the strip while Tom holds its corner. Together you fold a low lip across the home square. Tom presses the crease with the side of his hand, then taps it with a finger. ‘A boat stop,’ he says. The paper stays folded when he lets go. The boat remains at the far end of the course."
    "You and Tom folded a stopping lip at the home square."
    :after #("choose-slope") :reveal #(#(lip home-square))
    :pattern "fold the boat stop with ?thing")

   (Beat "return-boat" "return-boat" mara.id
    "Mara walks around the strip and lifts its far end, a little at a time. This time the boat slides toward Tom. It passes beneath the arch and comes to rest against the folded lip on the home square. Tom reaches forward and touches its bow. ‘That end,’ Mara says, with a smile. Sam keeps the near edge from shifting."
    "Mara raised the far end and the boat returned to the home square."
    :after #("fold-lip") :reveal #(#(boat home-square))
    :pattern "ask ?thing to lift the far end")

   (Beat "try-slope" "try-slope" tom.id
    "Tom gives the boat a small flick along the home square. It turns, bumps the fold, and stops. He reaches it easily and turns it back with one finger. ‘It's a short trip,’ he says, ‘but I can do both ends.’ He tries once more, making a soft paper sound against the lip. Nobody has to fetch the boat for him."
    "Tom played a short trip and reached the boat himself."
    :after #("return-boat") :pattern "try the short course with ?thing")

   (Beat "slope-end" "finish-slope" tom.id
    "Tom leaves the boat against the little fold and draws an arrow in the air above it. ‘Next time I'll see how far it turns before it stops.’ Mara lowers the far end flat and comes back beside him. Sam lets go of the strip. Tom has a short course he can reach, and the boat waits on its home square."
    "The boat remains on the home square for Tom's short course."
    :after #("try-slope") :pattern "finish the short course with ?thing")

   (Beat "choose-tray" "choose-tray" tom.id
    "Tom chooses the tray and takes hold of its long paper tab. ‘I want the boat to go all the way,’ he says. The tab lies along the strip, with enough length for him to keep one end at his line. You can slide the tray toward the boat while Sam steadies the strip. For now the boat is still on the far square."
    "Tom chose the pull tray without moving the boat."
    :after #("compare") :group "return-choice"
    :pattern "choose the pull tray with ?thing")

   (Beat "load-tray" "load-tray" sam.id
    "Sam keeps the strip flat while you feed the long tray along it. Its thin front edge slips under the paper boat. You slide it a little farther until the boat rests on the tray, beyond the arch. Tom keeps the end of the tab at his line. ‘I can pull that,’ he says. The tray and boat are still at the far square."
    "You slid the tray under the boat at the far square."
    :after #("choose-tray") :reveal #(#(tray far) #(boat tray))
    :pattern "slide the tray with ?thing")

   (Beat "pull-tray" "pull-tray" tom.id
    "Tom takes the tab in both hands and draws it toward his knees. The tray travels back along the strip, carrying the boat under the arch to the home square. Its edge makes a faint scrape on the paper. He stops before the tray passes his line. ‘It came all the way back,’ he says, and touches the boat without stretching."
    "Tom pulled the tray and boat back to the home square."
    :after #("load-tray") :reveal #(#(tray home-square))
    :pattern "pull the tray with ?thing")

   (Beat "try-tray" "try-tray" tom.id
    "Tom pushes the tray away by its tab, then draws it back again. The boat turns a little on the tray but stays aboard. He tries a slower push, watching the paper pass under the arch, and brings it home once more. ‘I can send it and get it back,’ he says. Sam lifts their hand from the strip to let him try."
    "Tom sent the tray out and drew it back himself."
    :after #("pull-tray") :pattern "try the pull tab with ?thing")

   (Beat "tray-end" "finish-tray" tom.id
    "Tom leaves the boat on the tray at his starting line. He lays the long tab straight and looks down the course. ‘The far end can be the harbor,’ he says. Mara asks what the home end is called. Tom thinks about the question, then says, ‘Home, of course.’ Sam laughs, and Tom gives the tab a small, pleased tap."
    "The boat remains on the tray at the home square."
    :after #("try-tray") :pattern "finish the tray course with ?thing")

   (Beat "tab-talk" "discuss-tab" sam.id
    "Sam points to the long tab on the tray. ‘It doesn't need to look nice. It needs to reach Tom's hands.’ They hold their own hands a short distance apart, then spread them wider. ‘A short tab would leave him with the same problem as the boat.’ Tom nods, though he keeps looking at the strip rather than at Sam."
    "Sam explained why the tray has a long tab."
    :after #("reach") :pattern "ask ?thing about the tab")

   (Beat "mara-memory" "recall-tip" mara.id
    "Mara gives the near end of the strip a careful look. ‘I saw the boat slide away when I lifted that end,’ she says. ‘I thought I was helping it home.’ She makes a little slope with her hands, then turns them the other way. ‘I should have looked which way was down before I lifted.’ Tom gives her a quick smile."
    "Mara recalled seeing the boat slide away after her mistake."
    :after #("tip") :pattern "ask ?thing what she saw")

   (Beat "line-talk" "explain-line" tom.id
    "Tom traces a line in the air above his starting place. ‘I made that the place my knees stay,’ he says. ‘I could walk around the arch, but then the game would be walking around it. I want to send the boat and get it back from here.’ Mara listens without offering to move the boat. Tom seems pleased to have put it into words."
    "Tom explained why he wants to play from his line."
    :after #("flick") :pattern "ask ?thing about his line")

   (Beat "draw-star" "draw-star" sam.id
    "Sam offers you a bit of chalk from beside the course. You draw a small star on the home square, and Tom adds a short line for each point. The chalk makes a dry, soft sound on the paper. ‘A place for the boat to come home to,’ Sam says. The star marks the square; it doesn't move the boat or the tray."
    "You and Tom drew a star on the home square."
    :after #("reach") :reveal #(#(star home-square))
    :pattern "draw a star with ?thing")

   (Beat "arch-talk" "discuss-arch" tom.id
    "Tom lowers his head to look through the arch. ‘I like that I can't see the whole boat when it goes under,’ he says. ‘It's as if it has gone somewhere for a moment.’ He presses one side of the arch gently, and the cardboard bends back into place. He doesn't want it taken away just to make the game easier."
    "Tom explained why he wants to keep the arch."
    :after #("reach") :pattern "ask ?thing about the arch")

   (Beat "strip-talk" "discuss-strip" sam.id
    "Sam rubs a thumb along the edge of the strip. ‘The paper slides on the paving if I give it a push,’ they say. ‘A hand at this end helps when another hand is working on it.’ They speak as if describing a small, interesting machine. Tom tells them it is a harbor, not a machine. ‘A harbor, then,’ Sam agrees."
    "Sam described the shifting strip, and Tom named his harbor."
    :after #("steady") :pattern "ask ?thing about the strip")
  )
  :rooms [street.id home.id]
  :closed [home.id]
  :cast {tom.id street.id mara.id street.id sam.id street.id}
  :props {strip street.id arch street.id middle street.id far street.id
          home-square street.id boat middle tray home-square lip None star None}
  :local {
    strip (Entity "feature" "the course strip" #("strip" "course")
            "A long paper strip with a course drawn on it.")
    arch (Entity "feature" "the cardboard arch" #("arch")
           "A low cardboard arch stands over part of the course.")
    middle (Entity "feature" "the middle square" #("middle square")
             "A square on the course beside the arch.")
    far (Entity "feature" "the far square" #("far square")
          "The square at the far end of the course.")
    home-square (Entity "feature" "the home square" #("home square")
                  "The square beside Tom's starting line.")
    boat (Entity "feature" "the paper boat" #("boat" "paper boat")
           "Tom's small folded paper boat.")
    tray (Entity "feature" "the pull tray" #("tray" "pull tray")
           "A shallow paper tray with a long tab.")
    lip (Entity "feature" "the folded lip" #("lip" "boat stop")
          "A low fold across the near edge of the course.")
    star (Entity "feature" "the chalk star" #("star" "chalk star")
           "A small chalk star with short lines at its points.")}
  :fixtures [strip arch middle far home-square boat tray lip star]
  :open-holders {middle "on" far "on" home-square "on" tray "on"}
  :details {street.id "The paved walk runs past the blue trim of 25 School Brae. Tom's paper course is beside the walk."
            home.id "A stone home with blue trim and a wooden door."}
  :aliases {tom.id #("tom") mara.id #("mara") sam.id #("sam")}
  :answers {"where is the paper boat" boat-place
            "where is the pull tray" tray-place
            "what has tom chosen" choice-state
            "what can tom reach" reach-state
            "what did mara try" mara-state
            "where is the chalk star" star-state}
  :village v))

(setv boat-question "where is the paper boat"
      tray-question "where is the pull tray"
      common #("watch tom flick the boat"
               "where is the paper boat"
               "ask mara to raise the near end"
               "where is the paper boat"
               "watch tom try to reach"
               "steady the strip with sam"
               "compare the returns with tom")
      slope-route #("choose the return slope with tom"
                    "where is the paper boat"
                    "fold the boat stop with tom"
                    "where is the paper boat"
                    "ask mara to lift the far end"
                    "where is the paper boat"
                    "try the short course with tom"
                    "finish the short course with tom")
      tray-route #("choose the pull tray with tom"
                   "where is the paper boat"
                   "where is the pull tray"
                   "slide the tray with sam"
                   "where is the paper boat"
                   "where is the pull tray"
                   "pull the tray with tom"
                   "where is the paper boat"
                   "where is the pull tray"
                   "try the pull tab with tom"
                   "finish the tray course with tom")
      optional #("ask sam about the tab"
                 "ask mara what she saw"
                 "ask tom about his line"
                 "draw a star with sam"
                 "ask tom about the arch"
                 "ask sam about the strip"))

(setv walkthroughs
      {"slope-end" (+ common slope-route)
       "tray-end" (+ common tray-route)}
      optional-walkthroughs
      {"slope-end" (+ common optional slope-route)
       "tray-end" (+ common optional tray-route)})
