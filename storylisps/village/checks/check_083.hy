"The Long and Short Way. Lake redraws a race that assumed everyone would go at the same speed."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [at-item connected-story])
(import storylisps.village.checks.replay [run-story-check])

(setv village (Village)
      boat (village.fact "lake-flint-toy-boat")
      gloves (village.fact "lake-flint-gloves")
      hat (village.fact "lake-flint-rain-hat")
      notebook (village.fact "lake-flint-notebook")
      sable (village.fact "fernwick-sable")
      sable-lead (village.fact "fernwick-sable-lead")
      dice (village.fact "fernwick-dice")
      dice-lead (village.fact "fernwick-dice-lead")
      mat (village.fact "fernwick-25-school-brae-doormat")
      ruler (village.fact "mara-gill-pocket-ruler")
      lake (village.one boat.id "owner")
      mara (village.one ruler.id "owner")
      tom (village.one mara.id "child")
      origin (village.one lake.id "home")
      home (village.one mara.id "home")
      cress (village.one origin.id "street")
      brae (village.one home.id "street")
      period "spring-afternoon"
      home-hooks "flint-rain-hooks"
      hooks "gill-lead-hooks"
      sill "gill-door-ledge"
      resting "gill-kitchen-rug"
      table "gill-kitchen-table"
      trough "gill-water-tray"
      rim "gill-tray-dry-rim"
      map-page "lake-short-and-long-page"
      finish "common-finish-marker")

(assert (= (sable.one "owner") (dice.one "owner") mara.id))
(assert (= (sable.one "home") (dice.one "home") (tom.one "home") home.id))
(assert (= (get sable.fields "species") (get dice.fields "species") "dog"))
(assert (= (sable-lead.one "used-with") sable.id))
(assert (= (dice-lead.one "used-with") dice.id))
(assert (= (sable.attribute "mood" period) "bold"))
(assert (= (dice.attribute "mood" period) "shy"))
(assert (= (get lake.fields "age") 6))
(assert (in brae.id (cress.targets "joins")))
(for [[item owner building slot use] [[boat lake origin "shelf" "float"] [gloves lake origin "hook" "warm"]
                                     [hat lake origin "hook" "wear"] [notebook lake origin "desk" "record"]
                                     [sable-lead mara home "hook" "walk"] [dice-lead mara home "hook" "walk"]
                                     [mat home home "floor" "wipe"] [ruler mara home "hook" "measure"]]]
  (assert (= (item.one "owner") owner.id))
  (assert (= (village.initial-placement item.id) #(building.id slot)))
  (assert (= (get item.fields "use") use)))

(defn game-answer [world]
  (cond
    (and (= (.get world.positions map-page) notebook.id)
         (= (.get world.positions notebook.id) tom.id)
         (= (.get world.positions boat.id) sill))
      "Tom has the walking notes. You can take either path or stop as long as you need. The boat is the prize for noticing something."
    (and (= (.get world.positions boat.id) trough)
         (= (.get world.positions finish) rim))
      "Lake and Tom take turns floating the same boat to the same finish. Each gets to make the start mark for the other."
    True "Lake's page still makes it look as if the shortest line always wins."))

(defn dog-answer [world]
  (if (and (= (.get world.positions sable.id) (.get world.positions dice.id) resting)
           (= (.get world.positions sable-lead.id) (.get world.positions dice-lead.id) hooks))
    "Both dogs are back on their rug. Mara put each lead on its own hook."
    "The dogs haven't both finished their walk."))

(setv LongAndShortWay
  (connected-story
    "The Long and Short Way" origin.id
    "You're Lake Flint. You drew a race in your notebook for Tom and you. One person was meant to bring your toy boat by the short way to School Brae, and the other had to take the long way. The short line looks like a cheat now that you see how little space it takes up. You want to find out whether it really is quicker."
    "Test the two paths and make a game Lake and Tom can enjoy together."
    {"give-tom-the-map" #("a-walk-for-noticing" "The boat waits on the ledge while Tom points to a bit of chalk you walked straight past. You think he has won, then notice the little shell pressed into it. There is room for two things on the page.")
     "make-a-matched-start" #("two-turns-for-one-boat" "The boat turns broadside and Tom breathes out all at once. You nearly call that a push. Then you see his mouth was closed until the boat had already turned. You draw the turn, with one big dot where it happened.")}
    #((Beat "dress-for-the-route" "pack-the-walking-test" notebook.id
        "You put on your rain hat and gloves. The brim nearly touches the notebook when you look down. You tuck the book inside your coat and carry the boat in both hands. It can stay on the sill at Tom's while you look at the paths."
        "Lake put on their rain gear and took their notebook and boat."
        :reveal #(#(hat.id "pack") #(gloves.id "pack") #(notebook.id "pack") #(boat.id "pack") #(map-page notebook.id))
        :pattern "pack ?thing for the race")
      (Beat "show-the-route" "ask-about-the-short-line" tom.id
        (+ "You wipe your shoes on the " (mat.attribute "base" period) " mat at number 25 and put the boat on the ledge. "
           "Tom looks down both lines. “If you get the long one, I'll wait for you.” You thought he'd say he'd be first. "
           "Mara gets down her pocket ruler. She runs it under the two lines. “This tells you how far a pencil went. It won't tell you how long you'll be outside.”")
        "Tom questioned the race, and Mara measured the drawn lines without assuming which walk would be faster."
        :after #("dress-for-the-route") :carry #(notebook.id boat.id)
        :reveal #(#(boat.id sill) #(ruler.id table)) :pattern "show the two lines to ?thing")
      (Beat "walk-the-first-bit" "ask-to-see-the-paths" mara.id
        (+ "Mara takes the separate leads off their hooks and clips the " (sable-lead.attribute "hue" period)
           " one to Sable and the " (dice-lead.attribute "hue" period) " one to Dice. She takes both handles. "
           "At the open bit Sable wants to trot straight on. Dice stops when the wind starts the loose end of the gate ticking. Mara waits, with both leads loose.")
        "Mara took Sable and Dice out on their own leads. The two dogs reacted differently at the short side."
        :after #("show-the-route") :carry #(hat.id gloves.id)
        :reveal #(#(sable.id brae.id) #(dice.id brae.id) #(mara.id brae.id)
                   #(sable-lead.id sable.id) #(dice-lead.id dice.id))
        :pattern "ask ?thing to walk the two starts")
      (Beat "mark-the-wait" "draw-the-pause" mara.id
        "At the corner you mark the place where Dice stopped. When Mara turns along the higher edge, Dice goes on beside her without stopping. “Longer,” you say. Mara points at your mark by the gate. “That's your first waiting place.” You add a little open circle instead of a number. Mara takes both dogs back to their rug and hangs both leads up."
        "Lake marked a long path and a short path with a pause, and Mara settled both dogs inside."
        :after #("walk-the-first-bit") :carry #(notebook.id)
        :reveal #(#(sable.id resting) #(dice.id resting) #(mara.id home.id)
                   #(sable-lead.id hooks) #(dice-lead.id hooks))
        :pattern "mark the wait with ?thing")
      (Beat "give-tom-the-map" "make-a-noticing-game" tom.id
        "“You can stop where the circle is or make a new one,” you tell Tom. He opens your notebook all the way and draws one beside your longer line. “There is a good snail there after rain.” You give him the book for a round and leave the boat up on the ledge. Whoever finds something to add can float it afterward."
        "Tom got the notebook and both could walk and add observations without timing a race."
        :after #("mark-the-wait") :carry #(notebook.id) :group "new-race"
        :reveal #(#(notebook.id tom.id)) :pattern "give ?thing the noticing map")
      (Beat "choose-matched-starts" "ask-for-one-finish" mara.id
        "“I still want to race a boat,” you say. “But we could give it the same water both times.” Mara moves her pocket ruler from the table to the rain tray and measures a single distance to a finish you can set across the rim. Tom folds a marker to fit. You take off your gloves so you can set the boat down without touching the side."
        "Mara helped Lake and Tom mark equal boat runs and a common finish."
        :after #("mark-the-wait") :group "new-race"
        :reveal #(#(ruler.id rim) #(finish rim) #(boat.id "pack") #(gloves.id hooks))
        :pattern "ask ?thing to help mark a boat race")
      (Beat "make-a-matched-start" "give-the-boat-a-turn" trough
        "You take turns choosing a start and setting the boat free without pushing it. Tom wants to know if it goes the same way twice. You open the notebook beside the tray, leaving the two walking lines on their own page. The first time the boat goes straight. On the second run you draw a curve."
        "Lake floated the boat with Tom and compared both runs from the measured start."
        :after #("choose-matched-starts") :carry #(boat.id notebook.id)
        :reveal #(#(boat.id trough) #(notebook.id table))
        :pattern "float the boat to the finish in ?thing"))
    :rooms [origin.id cress.id brae.id home.id]
    :cast {mara.id home.id tom.id home.id sable.id home.id dice.id home.id}
    :props {boat.id None gloves.id home-hooks hat.id home-hooks notebook.id None
            sable-lead.id hooks dice-lead.id hooks mat.id None ruler.id hooks home-hooks origin.id
            hooks home.id sill home.id resting home.id table home.id trough home.id rim home.id map-page None finish None}
    :local {home-hooks (Entity "feature" "the Flint hall hooks" #("hooks") "Lake's hat and gloves are in easy reach.")
            hooks (Entity "feature" "the Gill hall hooks" #("hooks") "Each dog has a place for its own lead.")
            sill (Entity "feature" "the front ledge" #("ledge") "The boat fits without sticking out over the mat.")
            resting (Entity "feature" "the kitchen rug" #("rug") "The dogs can settle here after going out.")
            table (Entity "feature" "the kitchen table" #("table") "Two children can open a notebook side by side.")
            trough (Entity "feature" "the shallow rain tray" #("tray") "It holds enough water for Lake's small boat.")
            rim (Entity "feature" "the dry rim" #("rim") "The ruler can lie here away from the water.")
            map-page (Entity "item" "the page of routes" #("map") "Two lines and room for small marks where they stop.")
            finish (Entity "feature" "the finish marker" #("finish") "Tom folded it so it can stand over the water.")}
    :open-holders {home-hooks "on" hooks "on" sill "on" resting "on" table "on" trough "in" rim "on" notebook.id "in"}
    :fixtures [boat.id gloves.id hat.id notebook.id sable-lead.id dice-lead.id mat.id ruler.id map-page]
    :details {home.id "Mara has asked you to come into 25 School Brae and show Tom your notebook."
              brae.id "On School Brae there's a short side by the gate and a longer way round the higher edge."}
    :answers {"what game can tom and lake play" game-answer
              "are the dogs back" dog-answer
              "where is the pocket ruler" (fn [world] (at-item world ruler.id))
              "where is the boat" (fn [world] (at-item world boat.id))}
    :village village))

(when (= __name__ "__main__")
  (run-story-check LongAndShortWay
    {"give-tom-the-map" [["What game can Tom and Lake play?" "Tom has the walking notes"]
                         ["Are the dogs back?" "each lead on its own hook"]
                         ["Where is the boat?" "on the front ledge"]
                         ["Where is the pocket ruler?" "on the kitchen table"]]
     "make-a-matched-start" [["What game can Tom and Lake play?" "the same boat to the same finish"]
                             ["Are the dogs back?" "Both dogs are back on their rug"]
                             ["Where is the boat?" "in the shallow rain tray"]
                             ["Where is the pocket ruler?" "on the dry rim"]]}))
