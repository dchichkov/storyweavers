"The Walk in the Rain, an Alderbank story about taking the lead."

(import sys)
(import storylisps.__main__ [play])
(import storylisps.adventures.runtime [Adventure AdventureSession Entity Episode])
(import storylisps.adventures.sampling [playthroughs])
(import storylisps.rules [RuleError])
(import storylisps.village.catalog [Village])

(setv village (Village)
      context "spring-afternoon"
      kit-hat (village.fact "kit-vale-rain-hat")
      ruler (village.fact "ida-vale-pocket-ruler")
      bag (village.fact "ida-vale-cloth-bag")
      tin (village.fact "ida-vale-pocket-tin")
      bottle (village.fact "ida-vale-water-bottle")
      puzzles (village.fact "mei-vale-puzzle-book")
      notebook (village.fact "mei-vale-notebook")
      mei-hat (village.fact "mei-vale-rain-hat")
      patch (village.fact "alderbank-patch")
      lead (village.fact "alderbank-patch-lead")
      kit (village.one kit-hat.id "owner")
      ida (village.one ruler.id "owner")
      mei (village.one notebook.id "owner")
      salim (village.one patch.id "owner")
      vale (village.one mei.id "home")
      dari (village.one patch.id "home")
      wren (village.one vale.id "street")
      close (village.one dari.id "street")
      bridge (village.fact "brook-footbridge")
      brook (village.one bridge.id "street")
      notice (village.fact "alderbank-notice-board")
      hall (village.one notice.id "building")
      rooms [vale wren close dari brook bridge notice hall]
      room-ids (set (gfor room rooms room.id))
      home-gear #(#(kit-hat #("kit hat")) #(ruler #("ruler" "pocket ruler")) #(bag #("cloth bag" "bag"))
                  #(tin #("pocket tin" "tin")) #(bottle #("water bottle" "bottle"))
                  #(puzzles #("puzzle book")) #(notebook #("notebook")) #(mei-hat #("hat" "mei hat")))
      route-card "route-card")

(assert (= (kit.one "sibling") mei.id))
(assert (in ida.id (kit.targets "grandparent")))
(assert (= (lead.one "used-with") patch.id))
(assert (in lead.id (patch.targets "equipment")))
(assert (= (get patch.fields "species") "dog"))
(assert (ruler.allowed? "lend" ida.id))
(assert (lead.allowed? "take" salim.id))
(assert (kit-hat.allowed? "take" kit.id))
(assert (mei-hat.allowed? "take" mei.id))
(for [[item aliases] home-gear]
  (assert (= (get (village.initial-placement item.id) 0) vale.id)))

(defn caption [record kind detail [aliases #()]]
  (Entity kind record.name aliases detail))

(defn item-description [item]
  (cond
    (= item.id kit-hat.id) (+ "Kit's " (item.attribute "hue" context) " rain hat has an elastic cord, twisted twice around the peg.")
    (= item.id mei-hat.id) (+ "Your " (item.attribute "hue" context) " rain hat. The brim leaves a dry patch just big enough for a page.")
    (= item.id ruler.id) (+ "A " (item.attribute "base" context) " ruler that fits in a coat pocket. Ida uses the straight edge to draw boxes for her mending lists.")
    (= item.id bag.id) (+ "Ida's " (item.attribute "hue" context) " cloth bag has handles long enough to hang over her elbow.")
    (= item.id tin.id) "A little empty pocket tin with a lid that snaps shut. A folded sheet would fit."
    (= item.id bottle.id) (+ "Ida's " (item.attribute "base" context) " water bottle is waiting for her at the door.")
    (= item.id puzzles.id) "The maze on the open page has a fool's short cut. It looks quicker until you see the last line of the wall."
    (= item.id notebook.id) "Your notebook has a loose half-sheet at the back, left over from the last time you made Kit a map."))

(defclass WalkInTheRain [Adventure]
  (setv title "The Walk in the Rain"
        classic-goal "Help Kit make a route he can lead. Test a detour for today or save his plan for a clear day."
        classic-finish "Kit has a route that is his to lead."
        opening (+ "You're Mei, at the doorstep of " vale.name
                   ". All morning Kit has been waiting to show Salim and Patch the little bridge. "
                   "Now water keeps falling from the gutter in one long silver thread. "
                   "Kit has your puzzle book open on his knees. “See the short cut?” he says. "
                   "“I think I could find a real one if everyone would stop telling me the way.”")
        help (+ "At 4 Wren Lane, ask Ida about the walk and ask Kit to get ready. Find Salim at 6 Alder Close. "
                "To check the bridge, wear your hat and take the notebook and Ida's ruler. "
                "You can draw the dry route or write a rain check. WHAT CAN I DO? shows the available steps.")
        entities
        (| {vale.id (caption vale "room"
                        (+ "You are under the eaves at " vale.name
                           ". There is enough room here to spread a piece of paper without getting it wet."))
             wren.id (caption wren "room"
                        (+ "Doors sway on their hinges as people carry wet things in. The paving rises toward the hall. "
                           "You can still see every join between the stones on " wren.name "."))
             close.id (caption close "room"
                         (+ "Rain ticks against the lid of a recycling box. From " close.name
                            " you can hear the tag on Patch's collar before you see the dog."))
             dari.id (caption dari "room"
                        (+ "You stop on the front path of " dari.name
                           ". Salim has pulled the door to. Patch smells the air from just inside the porch."))
             brook.id (caption brook "room"
                         (+ "Water nudges a line of pale leaf stems down the side of " brook.name
                            ". The pavement goes dark where it turns toward the footbridge."))
             bridge.id (caption bridge "room"
                           (+ "At the " bridge.name ", there is a pale step of " (bridge.attribute "ground" context)
                              " decking above the water. The last bit of the approach has disappeared. "
                              "Something small keeps knocking under the rail.") #("bridge" "footbridge"))
             notice.id (caption notice "room"
                           "The public notice rail is tucked under the shelter. There is a clear spot next to the mending table card."
                           #("notice board" "board"))
             hall.id (caption hall "room"
                         (+ "The front of " hall.name
                            " smells of rain on brick. The porch opens onto the notice board."))
             kit.id (caption kit "person"
                       (+ "Kit has the sleeves of a " (kit.attribute "coat" context)
                          " coat pulled down around his hands. He keeps looking at the line where the rain starts.") #("kit"))
             ida.id (caption ida "person"
                       (+ "Ida slips one hand into the pocket of her " (ida.attribute "coat" context)
                          " coat and leans a shoulder against the frame.") #("ida"))
             salim.id (caption salim "person"
                         "Salim has the patient stillness of someone waiting for a dog to decide how interesting a shoe is." #("salim"))
             patch.id (caption patch "feature"
                         (+ "Patch, a " (patch.attribute "size" context) " dog, lifts the nose toward the gutter. "
                            "Every time it splashes, two paws move a little farther back.") #("patch" "dog"))
             lead.id (caption lead "feature"
                        (+ "Patch's " (lead.attribute "hue" context) " lead. Salim keeps it close at the doorstep.") #("lead" "patch lead"))
             route-card (Entity "item" "the route card" #("card" "route map" "rain check")
                          "One sheet torn along the perforation of Mei's notebook.")}
           (dfor [item aliases] home-gear item.id (caption item "item" (item-description item) aliases)))
        episodes {"story" (Episode title vale.id opening classic-goal
                            {"walked-detour" #("walked-detour" "")
                             "saved-for-clear-day" #("saved-for-clear-day" "")})}
        exits (dfor room rooms room.id
                (tuple (gfor neighbor (village.adjacent room.id) :if (in neighbor room-ids) neighbor)))
        actions {"ask-walk" 1 "get-ready" 1 "borrow-ruler" 1 "wear-hat" 1 "measure-water" 1
                 "make-detour" 1 "make-rain-check" 1 "lead-walk" 1 "call-off" 1 "leave-card" 1}
        predicates {}
        seed-rules #("(rule (ask ?person about the walk) (ask-walk ?person))"
                     "(rule (ask ?person to get ready) (get-ready ?person))"
                     "(rule (borrow the ruler from ?person) (borrow-ruler ?person))"
                     "(rule (wear ?hat) (wear-hat ?hat))"
                     "(rule (measure the puddle at ?place) (measure-water ?place))"
                     "(rule (draw the dry route in ?book) (make-detour ?book))"
                     "(rule (write a rain check in ?book) (make-rain-check ?book))"
                     "(rule (lead the walk with ?person) (lead-walk ?person))"
                     "(rule (tell ?person the walk can wait) (call-off ?person))"
                     "(rule (leave the card with ?person) (leave-card ?person))"))

  (defn __init__ [self]
    (.__init__ (super) vale.id
      (| (dfor [item aliases] home-gear item.id (get (village.initial-placement item.id) 0))
         {ida.id vale.id kit.id vale.id puzzles.id kit.id salim.id dari.id patch.id dari.id
          lead.id (get (village.initial-placement lead.id) 0) route-card notebook.id}))
    (setv self.route None self.depth None))

  (defn finish-command [self] None)

  (defn scene-detail [self]
    (if (and (= self.location vale.id) (not self.history))
      self.opening
      (.scene-detail (super))))

  (defn take [self id]
    (when (and (in id (lfor [item aliases] home-gear item.id))
               (not (.allowed? (village.fact id) "take" mei.id))
               (not (and (= id ruler.id) (self.did? "borrow-ruler" ida.id))))
      (self.require-access id)
      (raise (RuleError "Ask its owner before you borrow it.")))
    (.take (super) id))

  (defn here? [self id]
    (setv position (.get self.positions id))
    (cond
      (and (= id lead.id) (= position patch.id)) (= (get self.positions patch.id) self.location)
      (and (in id #(kit-hat.id puzzles.id)) (= position kit.id)) (= (get self.positions kit.id) self.location)
      True (.here? (super) id)))

  (defn worn? [self id]
    (or (and (= id mei-hat.id) (in "wore-hat" self.story) (self.carried? id)) (.worn? (super) id)))

  (defn ask-walk [self person]
    (cond
      (= person ida.id)
      (do
        (self.tell "“Can we see whether the bridge will do?” you ask. Ida listens for a moment to the rain.")
        (self.tell "“See for yourself, Mei. You can borrow my ruler. Stay on the dry end and see where the water comes to. If the approach has gone under, either show Kit a dry way or help him save his walk for another day.”")
        (self.tell "Ida nods at her cloth bag and bottle. “I'm bound for the mending table either way. The hall's uphill. Most things I do can be done sitting down, once I get there.”")
        (self.note "heard-ida" "Ida offered her ruler and suggested that Mei test the bridge from the dry boards."))
      (= person salim.id)
      (do
        (self.tell "“Did you promise Patch a walk?” you ask. Salim looks sideways at the dog.")
        (self.tell "“I promised to see what Kit came up with. Patch only expects me to open the door occasionally.” He rests a hand on the lead. “If Kit picks a dry way, I'll hold this and let him choose the turns. If he waits for clearer weather, tell me that too. I don't want him standing in the rain wondering where I've got to.”")
        (self.note "heard-salim" "Salim agreed to hold Patch's lead while Kit leads the way, or to wait for another day."))
      True (raise (RuleError "Ask Ida for advice or find Salim at 6 Alder Close."))))

  (defn get-ready [self person]
    (when (!= person kit.id) (raise (RuleError "Kit is the one who will lead the walk.")))
    (when (not (kit-hat.allowed? "take" person)) (raise (RuleError "That rain hat belongs to someone else.")))
    (when (!= (get self.positions kit-hat.id) vale.id) (raise (RuleError "Kit already has his hat on.")))
    (setv (get self.positions kit-hat.id) kit.id)
    (self.tell "“What do you want the walk to be like?” you ask. Kit looks past his shoes to the water running down the lane.")
    (self.tell "“One where I'm allowed to think.” He picks at the elastic until it untwists and puts on his hat. “If you know the whole way, put it on a piece of paper and let me be the one to read it.”")
    (self.note "kit-ready" "Kit put on his own rain hat and asked to read the route himself."))

  (defn borrow-ruler [self person]
    (when (not (and (ruler.allowed? "lend" person) (in "heard-ida" self.story)))
      (raise (RuleError "Ask Ida about the walk first.")))
    (when (!= (get self.positions ruler.id) vale.id) (raise (RuleError "You already borrowed the ruler.")))
    (setv (get self.positions ruler.id) "pack")
    (self.tell "Ida checks the ruler against her thumb, as if that were a measurement. “Remember where zero is. And don't push it into the mud or you'll get a very exact answer to the wrong question.”"))

  (defn measure-water [self place]
    (when (!= place bridge.id) (raise (RuleError "Check the puddle from the dry end of the footbridge.")))
    (when (not (and (self.worn? mei-hat.id) (self.carried? ruler.id)))
      (raise (RuleError "Wear your hat and borrow Ida's ruler before measuring.")))
    (setv self.depth 4)
    (self.note "saw-water" "The water is four centimeters deep across the bridge approach.")
    (self.tell "You kneel on the dry board and lower the ruler into the sheet of water across the approach. It comes four centimeters up the marks. At the far edge the water is still climbing. If Patch jumped it, Salim and Kit would have to follow. You remember the higher paving by the hall."))

  (defn write-route [self verb item]
    (when (!= item notebook.id) (raise (RuleError "The loose sheet is in your notebook.")))
    (when (not (self.carried? notebook.id)) (raise (RuleError "Take the notebook first.")))
    (when (not (and (in "heard-ida" self.story) (in "heard-salim" self.story) (in "kit-ready" self.story)))
      (raise (RuleError "Speak with Ida, Kit, and Salim before you write the route.")))
    (when self.route (raise (RuleError "You've already written a route card.")))
    (if (= verb "make-detour")
      (do
        (when (not self.depth) (raise (RuleError "Measure the bridge approach first.")))
        (when (or (!= self.location bridge.id) (not (self.worn? mei-hat.id)))
          (raise (RuleError "Plot the route while you can see the approach, with your hat on to shelter the page.")))
        (setv self.route "high-road")
        (self.tell "The drops make a steady patter on your hat. You rest the notebook under its brim and write three turns for Kit: gate, Wren Lane, hall. In the corner you draw the bridge with one fat stripe over its approach. When you tear off the sheet, the edge comes away in a neat row of little teeth."))
      (do
        (when (!= self.location vale.id) (raise (RuleError "Write the rain check back under the eaves.")))
        (setv self.route "wait")
        (self.tell "You draw the bridge, but leave the last space on the map empty. Under it you write, 'Kit leads next time the way is dry.' You tear out the sheet and fold it into quarters. It's smaller than Ida's pocket tin. Salim asked you to tell him if you decided to wait.")))
    (setv (get self.positions route-card) "pack"))

  (defn lead-walk [self person]
    (when (not (and (= person salim.id) (= self.route "high-road") (self.carried? route-card)))
      (raise (RuleError "Bring Salim the dry route card first.")))
    (when (not (lead.allowed? "take" person)) (raise (RuleError "Only Patch's owner can get the lead ready.")))
    (setv next-stops [close.id wren.id vale.id wren.id notice.id]
          route [self.location #* next-stops])
    (for [[previous next-place] (zip route next-stops)]
      (when (not (in next-place (get self.exits previous)))
        (raise (RuleError "One link in the dry route is closed."))))
    (self.tell "You show Salim the turns. He clips the lead to Patch's collar, then calls for Kit at the Vales' gate on the way up.")
    (self.tell "Kit reads your card with a finger on each line. “We go up,” he decides. “Up's my favorite direction if we're going somewhere.” At the hall, Patch shakes out a double circle of rain, one on either side of the lead. Kit pins the card to the public rail.")
    (setv (get self.positions lead.id) patch.id
          (get self.positions salim.id) notice.id
          (get self.positions kit.id) notice.id
          (get self.positions patch.id) notice.id
          (get self.positions route-card) notice.id
          self.location notice.id
          self.ending "walked-detour"
          self.resolution self.ending)
    (.update self.visited next-stops)
    (self.note self.ending "Kit led the walk up Wren Lane while Salim kept hold of Patch. Kit posted the route at the hall."))

  (defn call-off [self person]
    (when (not (and (= person salim.id) (= self.route "wait") (self.carried? route-card)))
      (raise (RuleError "Bring Salim the rain check before you decide about the walk.")))
    (when (in "told-salim" self.story) (raise (RuleError "Salim already knows.")))
    (self.tell "You show Salim the blank part of the map. “We're leaving this bit for Kit to finish.”")
    (self.tell "“Then I won't spoil it by telling him which turn comes next,” says Salim. “I'll be here with Patch when you're ready.” The dog settles against his shin as if this was always the plan.")
    (self.note "told-salim" "Salim agreed to wait and keep Patch home for now."))

  (defn leave-card [self person]
    (when (not (and (= person ida.id) (= self.route "wait") (self.carried? route-card)))
      (raise (RuleError "Write a rain check in the notebook before you leave the card with Ida.")))
    (when (!= (tin.one "owner") person) (raise (RuleError "Ask the owner of the pocket tin.")))
    (when (not (in "told-salim" self.story)) (raise (RuleError "Let Salim know the walk can wait first.")))
    (self.tell "Ida reads both folds before she opens the tin. “Would you like to tell him, or shall I?”")
    (self.tell "Kit leans his shoulder into yours. “I can read it upside down. It says next time, doesn't it? Leave the bit by the bridge empty for me. I want to draw what it looks like when we get there.”")
    (self.tell "Ida fits the little square into her tin and closes the lid with the edge of her thumb. At the corner, both of you turn to see if the rain has stopped. It hasn't. Kit grins at the gutter as if the weather has only beaten him this once.")
    (setv (get self.positions route-card) tin.id self.ending "saved-for-clear-day" self.resolution self.ending)
    (self.note self.ending "Ida kept Kit's folded route in her tin. Patch stayed home and Kit saved the last part of the map for clearer weather."))

  (defn scene-action [self verb item target]
    (self.require-access item)
    (cond
      (= verb "ask-walk") (self.ask-walk item)
      (= verb "get-ready") (self.get-ready item)
      (= verb "borrow-ruler") (self.borrow-ruler item)
      (= verb "wear-hat")
        (do
          (when (!= item mei-hat.id) (raise (RuleError "Kit's hat is his to wear.")))
          (when (self.worn? item) (raise (RuleError "Your hat is already on.")))
          (setv (get self.positions item) "pack")
          (self.note "wore-hat" "You put on your rain hat.")
          (self.tell "The brim settles over your eyes. You can still see the ground, which is what matters today."))
      (= verb "measure-water") (self.measure-water item)
      (in verb #("make-detour" "make-rain-check")) (self.write-route verb item)
      (= verb "lead-walk") (self.lead-walk item)
      (= verb "call-off") (self.call-off item)
      (= verb "leave-card") (self.leave-card item)
      True (.scene-action (super) verb item target)))

  (defn toward-beat [self goal]
    (cond
      self.ending None
      (not (in "heard-ida" self.story)) (or (self.go-toward vale.id) "Ask Ida about the walk.")
      (not (in "kit-ready" self.story)) (or (self.go-toward vale.id) "Ask Kit to get ready.")
      (not (self.carried? notebook.id)) (self.retrieve notebook.id)
      (not (in "heard-salim" self.story)) (or (self.go-toward dari.id) "Ask Salim about the walk.")
      (= goal "saved-for-clear-day")
        (cond
          (not self.route) (or (self.go-toward vale.id) "Write a rain check in the notebook.")
          (not (in "told-salim" self.story)) (or (self.go-toward dari.id) "Tell Salim the walk can wait.")
          True (or (self.go-toward vale.id) "Leave the card with Ida."))
      (not self.route)
        (cond
          (not (self.carried? ruler.id))
            (or (self.go-toward (.get self.positions ruler.id))
                (if (self.did? "borrow-ruler" ida.id) "Take the ruler." "Borrow the ruler from Ida."))
          (not (self.worn? mei-hat.id)) (or (self.go-toward (.get self.positions mei-hat.id)) "Wear my hat.")
          (not self.depth) (or (self.go-toward bridge.id) "Measure the puddle at the footbridge.")
          True (or (self.go-toward bridge.id) "Draw the dry route in the notebook."))
      True (or (self.go-toward dari.id) "Lead the walk with Salim.")))

  (defn questions [self]
    (+ (.questions (super))
       ["Who is leading the walk?"]
       (if self.depth ["How deep is the puddle?"] [])
       (if self.route ["Where is the route card?"] [])
       (if (in dari.id self.visited) ["Where is Patch?" "Where is the lead?"] [])))

  (defn activities [self]
    (+ (.activities (super))
       (if (self.here? ida.id)
         (+ (if (in "heard-ida" self.story) ["Borrow the ruler from Ida."] ["Ask Ida about the walk."])
            (if (not (in "kit-ready" self.story)) ["Ask Kit to get ready."] [])
            (if (self.here? notebook.id) ["Take the notebook."] [])
            (if (and (self.accessible? mei-hat.id) (not (self.worn? mei-hat.id))) ["Wear my hat."] [])
            (if (and (not self.route) (self.carried? notebook.id) (in "heard-salim" self.story))
              ["Write a rain check in the notebook."] [])
            (if (and (= self.route "wait") (in "told-salim" self.story)) ["Leave the card with Ida."] [])) [])
       (if (self.here? salim.id)
         (cond
           (not (in "heard-salim" self.story)) ["Ask Salim about the walk."]
           (= self.route "high-road") ["Lead the walk with Salim."]
           (and (= self.route "wait") (not (in "told-salim" self.story))) ["Tell Salim the walk can wait."]
           True []) [])
       (if (self.here? bridge.id)
         (if self.depth ["Draw the dry route in the notebook."] ["Measure the puddle at the footbridge."]) [])))

  (defn query [self command]
    (cond
      (= command "how deep is the puddle")
        (if self.depth (+ (str self.depth) " centimeters at the bridge approach.") "You haven't measured the approach.")
      (= command "where is patch")
        (if (in dari.id self.visited)
          (if (= (get self.positions patch.id) notice.id) "Patch is under the hall shelter with Salim."
            (+ "Patch is at home at " dari.name ".")) "Ask Salim at 6 Alder Close first.")
      (= command "where is the lead")
        (if (in dari.id self.visited)
          (if (= (get self.positions lead.id) patch.id) "The lead is clipped to Patch. Salim is holding it."
            (+ "The lead is with Salim at " dari.name ".")) "You haven't seen Patch's lead.")
      (= command "where is the route card")
        (cond
          (self.carried? route-card) "You have the route card."
          (= (get self.positions route-card) notice.id) "Kit clipped the route card to the hall notice board."
          (= (get self.positions route-card) tin.id) "The route card is inside Ida's pocket tin."
          True "The sheet is still in Mei's notebook.")
      (= command "who is leading the walk")
        (cond
          (= self.ending "walked-detour") "Kit led the way. Salim held Patch's lead."
          (= self.ending "saved-for-clear-day") "Kit will lead when the way is dry."
          True "Kit wants to lead. He needs a route he can read."))))

(defn verify-route [outside]
  (setv session (AdventureSession (WalkInTheRain)))
  (defn turn [command expected]
    (setv reply (session.turn command))
    (assert (in expected reply) #(command expected reply))
    (print (+ "> " command "\n" reply "\n")))
  (print (if outside "--- Up Wren Lane ---" "--- A rain check ---"))
  (print (+ (session.look) "\n"))
  (turn "Who is leading the walk?" "Kit wants to lead")
  (turn "Examine the puzzle book." "fool's short cut")
  (turn (+ "Take " kit-hat.name ".") "Ask its owner")
  (turn "Take the pocket tin." "Ask its owner")
  (turn "Ask Ida about the walk." "ruler")
  (turn "Ask Kit to get ready." "allowed to think")
  (assert (= (get session.world.positions kit-hat.id) kit.id))
  (turn (+ "Take " notebook.name ".") notebook.name)
  (turn "Go to Wren Lane." "paving rises")
  (turn "Go to Alder Close." "recycling box")
  (turn "Go to 6 Alder Close." dari.name)
  (turn "Ask Salim about the walk." "let him choose the turns")
  (turn "Where is Patch?" "Patch is at home")
  (turn "Lead the walk with Salim." "Bring Salim the dry route card first")
  (turn "Go to Alder Close." close.name)
  (turn "Go to Wren Lane." wren.name)
  (turn "Go to 4 Wren Lane." vale.name)
  (if outside
    (do
      (turn "Borrow the ruler from Ida." "where zero is")
      (turn (+ "Wear " mei-hat.name ".") "brim settles")
      (turn "Go to Wren Lane." wren.name)
      (turn "Go to Brook Turn." brook.name)
      (turn "Go to the bridge." bridge.name)
      (turn "Draw the dry route in the notebook." "Measure the bridge")
      (turn "Measure the puddle at the footbridge." "four centimeters")
      (turn "How deep is the puddle?" "4 centimeters")
      (turn "Draw the dry route in the notebook." "three turns for Kit")
      (turn "Where is the route card?" "You have")
      (turn "Go to Brook Turn." brook.name)
      (turn "Go to Wren Lane." wren.name)
      (turn "Go to Alder Close." close.name)
      (turn "Go to 6 Alder Close." dari.name)
      (turn "Lead the walk with Salim." "Kit reads your card")
      (assert (= session.world.location (get session.world.positions patch.id) notice.id))
      (assert (= (get session.world.positions lead.id) patch.id))
      (turn "Where is Patch?" "under the hall shelter")
      (turn "Where is the lead?" "clipped to Patch")
      (turn "Who is leading the walk?" "Kit led the way")
      (turn "Where is the route card?" "clipped the route card to the hall notice board"))
    (do
      (turn "Write a rain check in the notebook." "leave the last space")
      (turn "Leave the card with Ida." "Let Salim know")
      (turn "Go to Wren Lane." wren.name)
      (turn "Go to Alder Close." close.name)
      (turn "Go to 6 Alder Close." dari.name)
      (turn "Tell Salim the walk can wait." "I won't spoil it")
      (turn "Go to Alder Close." close.name)
      (turn "Go to Wren Lane." wren.name)
      (turn "Go to 4 Wren Lane." vale.name)
      (turn "Leave the card with Ida." "I can read it upside down")
      (assert (= (get session.world.positions patch.id) (get session.world.positions lead.id) dari.id))
      (assert (= (get session.world.positions route-card) tin.id))
      (turn "Where is Patch?" "at home")
      (turn "Where is the lead?" "with Salim")
      (turn "Who is leading the walk?" "when the way is dry")
      (turn "Where is the route card?" "inside Ida's pocket tin"))))

(defn verify []
  (verify-route True)
  (verify-route False)
  (print "Checkpoint 010 passed both endings."))

(defn verify-sampler []
  (setv sampled (list (playthroughs {"walk-in-the-rain" WalkInTheRain} 20 2316 :premise "story"))
        endings (set (gfor sample sampled (get sample "ending"))))
  (assert (= endings #{"walked-detour" "saved-for-clear-day"}) endings)
  (assert (all (gfor sample sampled
                 (any (gfor turn (get sample "turns")
                           (= (get turn "command") (+ "Take " notebook.name ".")))))))
  (print "20 Storylisps samples completed with both endings."))

(when (= __name__ "__main__")
  (cond
    (= (cut sys.argv 1 None) ["--play"]) (play (AdventureSession (WalkInTheRain)) False)
    (= (cut sys.argv 1 None) ["--check-sampler"]) (verify-sampler)
    True (verify)))
