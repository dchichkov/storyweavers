"The Fold at the Door. Ruth can carry the race, or fold away its finish lines."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [at-item connected-story])
(import storylisps.village.checks.replay [run-story-check])

(setv village (Village)
      brush (village.fact "hazelcross-brass-brush")
      peg (village.fact "hazelcross-peg")
      lead (village.fact "hazelcross-peg-lead")
      mat (village.fact "hazelcross-23-clock-lane-doormat")
      folder (village.fact "huw-lang-bone-folder")
      bag (village.fact "huw-lang-cloth-bag")
      tin (village.fact "huw-lang-pocket-tin")
      keys (village.fact "huw-lang-key-ring")
      chalk (village.fact "ruth-lang-chalk-box")
      hat (village.fact "ruth-lang-rain-hat")
      brass (village.one brush.id "used-with")
      huw (village.one folder.id "owner")
      ruth (village.one chalk.id "owner")
      home (village.one mat.id "kept-at")
      lane (village.one home.id "street")
      hooks "lang-door-hooks"
      shelf "lang-tin-shelf"
      cat-bed "brass-resting-box"
      dog-bed "peg-resting-rug"
      table "lang-game-table"
      ledge "lang-covered-outside-ledge"
      board "ruth-folding-game"
      finish "ruth-finish-panels"
      tucked "ruth-tucked-under-fold"
      liner "ruth-blank-leaf"
      counters "huw-two-flat-counters"
      meeting "ruth-paired-track")

(assert (= (get peg.fields "species") "dog"))
(assert (= (get brass.fields "species") "cat"))
(assert (= (peg.one "home") (brass.one "home") (huw.one "home") (ruth.one "home") home.id))
(assert (= (peg.one "owner") (brass.one "owner") huw.id))
(assert (= (lead.one "used-with") peg.id))
(assert (= (ruth.one "parent") huw.id))
(assert (= (get ruth.fields "age") 7))
(assert (= (get huw.fields "role") "bookbinder"))
(for [[item owner slot use] [[brush huw "hook" "groom"] [lead huw "hook" "walk"] [mat home "floor" "wipe"]
                            [folder huw "hook" "fold"] [bag huw "hook" "shop"] [tin huw "shelf" "keep"]
                            [keys huw "hook" "unlock"] [chalk ruth "shelf" "draw"] [hat ruth "hook" "wear"]]]
  (assert (= (item.one "owner") owner.id))
  (assert (= (village.initial-placement item.id) #(home.id slot)))
  (assert (= (get item.fields "use") use)))

(defn game-answer [world]
  (cond
    (and (= (.get world.positions board) ledge)
         (= (.get world.positions finish) board)
         (= (.get world.positions counters) board))
      "Ruth carried the folded race in Huw's cloth bag. It's open at the ledge now, and each player races to the other end."
    (and (= (.get world.positions board) table)
         (= (.get world.positions finish) tucked)
         (= (.get world.positions meeting) board))
      "The finish panels are folded under. Each player adds one chalk stroke to join both counters on the same path."
    True "Ruth's race still needs its two ends and she's deciding how to fit it."))

(defn door-answer [world]
  (if (and (!= (.get world.positions board) mat.id)
           (= (.get world.positions mat.id) home.id)
           (= (.get world.positions lead.id) (.get world.positions brush.id) hooks)
           (= (.get world.positions peg.id) dog-bed)
           (= (.get world.positions brass.id) cat-bed))
    "The mat is free. Peg is back from the walk, Brass is in its box, and the lead and brush are on their own hooks."
    "Huw and Ruth are still getting the doorway and the animals sorted out."))

(setv FoldAtTheDoor
  (connected-story
    "The Fold at the Door" home.id
    "You're Ruth Lang. Your chalk game takes four panels to play properly. You spread it over the doormat because that's the only place it lies all the way flat. Peg waits for Huw with one paw just over a finish line. You ask it to move. Huw says, “That was the place for the paw before it was the place for the finish.”"
    "Clear the mat and make a game that can be carried outside or played on a smaller surface."
    {"unfold-the-race" #("a-race-that-packs-flat" "You put the first counter on its chalk lane. Huw puts the other one behind the line, so far behind that you offer to move it up. “Let's see what it does from there,” he says.")
     "play-to-meet" #("meet-in-the-middle" "Huw makes a last little stroke toward the one you drew. You move both counters to the join and take your hands off them at the same time. For a moment you can't tell which end you started from.")}
    #((Beat "move-the-paper" "lift-it-off-the-mat" mat.id
        "You lift the four panels together, trying to keep the corners from turning under. They overhang one side of the table. Huw takes his key ring from its hook and unlocks the door. You wipe the chalk dust off your slipper on the mat to show him there is room for two feet again."
        "Ruth moved the race off the mat and Huw opened the door for the usual walk."
        :reveal #(#(board table) #(keys.id huw.id)) :pattern "lift the game off ?thing")
      (Beat "make-room-for-pets" "ask-to-clear-the-hall" huw.id
        "Huw runs Brass's brush down its back once and leaves the cat to get into its box. He puts the brush back, takes Peg's lead from its own hook and clips it on. While they go for their walk, you put the chalk box on the table beside the paper. When they come back, you make room for Huw's boots on the mat. He unclips Peg at the rug and hangs up the lead and his keys."
        "Huw groomed Brass, walked Peg on its own lead, and put both items back."
        :after #("move-the-paper")
        :reveal #(#(brass.id cat-bed) #(peg.id dog-bed) #(brush.id hooks) #(lead.id hooks)
                   #(chalk.id table) #(keys.id hooks))
        :pattern "ask ?thing to settle the animals")
      (Beat "show-the-four-panels" "ask-for-a-better-fold" huw.id
        "Huw takes his bone folder down and presses the crease between two panels. With the edge straight, the paper lies nearly flat on either side. He brings his cloth bag over and takes two flat counters out of his pocket tin. “We can fold the whole race into this bag, or leave the two ends folded under to fit just here.” You try making a chalk line across the middle join."
        "Huw tested the folds and supplied two toy counters for either game."
        :after #("make-room-for-pets")
        :reveal #(#(folder.id table) #(bag.id table) #(tin.id table) #(counters table) #(liner table))
        :pattern "ask ?thing where the game can fold")
      (Beat "pack-the-whole-race" "fold-the-race-for-outside" huw.id
        "“I want to keep both ends.” Huw helps you fold the whole board along the new creases. He lays a blank leaf between the chalk faces so they won't rub together. He lets you put the folded race and the closed tin with its two counters into his cloth bag. You take your rain hat off the hook and put it on. Huw goes with you to the covered ledge outside."
        "Ruth packed the usable race with protective paper, counters and her hat."
        :after #("show-the-four-panels") :group "game-choice"
        :reveal #(#(board bag.id) #(liner board) #(counters tin.id) #(tin.id bag.id)
                   #(bag.id "pack") #(hat.id "pack") #(huw.id lane.id))
        :pattern "fold the whole race with ?thing")
      (Beat "unfold-the-race" "open-the-outside-race" ledge
        "You take the folded race out of the bag, pull the blank leaf free, and open each of the four panels into its old place. The chalk has stayed on the paper. Huw holds the far edge while you put the counters at the two marked starts. First to the other end is still the rule."
        "Ruth unfolded the race outside with both original finish marks available."
        :after #("pack-the-whole-race") :carry #(bag.id hat.id)
        :reveal #(#(board ledge) #(liner bag.id) #(counters board) #(tin.id ledge))
        :pattern "unfold the race on ?thing")
      (Beat "remove-the-finishes" "fold-the-ends-under" huw.id
        "“What if I hide both finishes?” Huw presses the end creases with the bone folder so they stay tucked under. You put the two counters on the little board that remains. Neither can get to its old end from here. You draw two short chalk strokes from the counters, stopping before the strokes touch."
        "Ruth tucked both finish panels underneath and drew two paths with room to connect."
        :after #("show-the-four-panels") :group "game-choice"
        :reveal #(#(finish tucked) #(tucked board) #(counters board) #(meeting board))
        :pattern "fold the finish marks under with ?thing")
      (Beat "play-to-meet" "join-the-two-paths" huw.id
        "You give Huw a piece of chalk. “One stroke each. Then both counters follow it if the lines meet.” He draws his stroke toward your end and stops just short. You put the chalk down in the right place and pull it toward his mark instead of racing past."
        "Ruth and Huw played a new cooperative game on the smaller board."
        :after #("remove-the-finishes")
        :reveal #(#(chalk.id table) #(folder.id hooks)) :pattern "join the two paths with ?thing"))
    :rooms [home.id lane.id]
    :cast {huw.id home.id peg.id home.id brass.id home.id}
    :props {brush.id hooks lead.id hooks mat.id None folder.id hooks bag.id hooks tin.id shelf keys.id hooks
            chalk.id None hat.id None hooks home.id shelf home.id cat-bed home.id dog-bed home.id
            table home.id ledge lane.id board mat.id finish board tucked None liner None counters tin.id meeting None}
    :local {hooks (Entity "feature" "the hall hooks" #("hooks") "The key, lead, brush and folding tool each have a place.")
            shelf (Entity "feature" "the tin shelf" #("shelf") "Huw can reach the pocket tin from here.")
            cat-bed (Entity "feature" "Brass's box" #("box") "The cat can rest without being stepped over.")
            dog-bed (Entity "feature" "Peg's rug" #("rug") "The lead can come off here.")
            table (Entity "feature" "the hall table" #("table") "It holds the middle two panels comfortably.")
            ledge (Entity "feature" "the covered ledge" #("ledge") "All four panels fit clear of the step.")
            board (Entity "item" "the game board" #("board") "Four panels of folded card hold the chalk lanes.")
            finish (Entity "item" "the two finish panels" #("finishes") "Each has a chalk finish line across it.")
            tucked (Entity "feature" "the tucked fold" #("fold") "The end panels disappear under it.")
            liner (Entity "item" "the clean separating leaf" #("leaf") "It keeps the chalk faces apart in the bag.")
            counters (Entity "item" "Huw's two flat counters" #("counters") "They fit in his little tin between games.")
            meeting (Entity "feature" "the joining chalk trail" #("trail") "The players can add chalk to reach a common point.")}
    :open-holders {hooks "on" shelf "on" cat-bed "in" dog-bed "on" table "on" ledge "on"
                   mat.id "on" board "on" tucked "in" bag.id "in" tin.id "in"}
    :fixtures [brush.id lead.id mat.id folder.id bag.id tin.id keys.id chalk.id hat.id
               board finish liner counters]
    :details {home.id "The door at 23 Clock Lane has room for boots once the game is off the mat."
              lane.id "There's a dry ledge beside the house on Clock Lane."}
    :answers {"which game can we play" game-answer
              "is the doorway clear" door-answer
              "where are the finish panels" (fn [world] (at-item world finish :plural True))
              "where is the pocket tin" (fn [world] (at-item world tin.id))}
    :village village))

(when (= __name__ "__main__")
  (run-story-check FoldAtTheDoor
    {"unfold-the-race" [["Which game can we play?" "each player races to the other end"]
                        ["Is the doorway clear?" "Peg is back from the walk"]
                        ["Where are the finish panels?" "on the game board"]
                        ["Where is the pocket tin?" "on the covered ledge"]]
     "play-to-meet" [["Which game can we play?" "adds one chalk stroke"]
                     ["Is the doorway clear?" "the lead and brush are on their own hooks"]
                     ["Where are the finish panels?" "in the tucked fold"]
                     ["Where is the pocket tin?" "on the hall table"]]}))
