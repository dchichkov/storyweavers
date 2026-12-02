"The Window Loan, a playable Hy backstory check for Alder Close."

(import sys)
(import storylisps.__main__ [play])
(import storylisps.adventures.runtime [Adventure AdventureSession Beat Entity Episode])
(import storylisps.rules [RuleError])
(import storylisps.village.catalog [Village])

(setv village (Village)
      context "spring-afternoon"
      trowel (village.fact "shed-trowel")
      [salim] (village.linked trowel.id "owner")
      [window] (village.linked trowel.id "kept-at")
      [shed] (village.linked window.id "building")
      [lane] (village.linked shed.id "street")
      wren (village.fact "wren-lane")
      [home] (village.linked salim.id "home")
      [mina] (village.linked salim.id "child")
      tin (village.fact "seed-tin")
      [mei] (village.linked tin.id "owner")
      [bed] (village.linked tin.id "kept-at")
      seed-capacity (get tin.fields "count")
      row-count (// seed-capacity 2)
      initial-slot (get trowel.fields "slot")
      public-slot (next (gfor [id facets] (.items window.slots)
                          :if (= (get facets "access") "public") id)))

(assert (in lane.id (get wren.links "joins")))
(assert (in wren.id (get lane.links "joins")))
(assert (in salim.id (get home.links "residents")))
(assert (= (get home.links "street") [lane.id]))
(assert (and (in window.id (get shed.links "places"))
             (in bed.id (get shed.links "places"))))
(assert (in salim.id (get shed.permissions "unlock")))
(assert (in bed.id (get mina.links "visits")))
(assert (in mei.id (get trowel.permissions "return")))
(assert (= (get window.slots initial-slot "access") "keeper"))

(defn caption [fact kind aliases detail]
  (Entity kind fact.name aliases detail))

(defclass WindowLoan [Adventure]
  (setv title "The Window Loan"
        classic-goal "As Mei, leave a radish row for Mina's class, or arrange to sow it together when the ground dries."
        classic-finish "You and Mina have a plan for the radishes."
        help "Ask Mina about the seeds at bed three. You can borrow Salim's trowel to sow a row or leave the seed tin with Mina for the next dry afternoon."
        entities
        {wren.id (caption wren "room" #()
                   (+ "You are Mei Vale, at the bend in " wren.name
                      ". Your garden plan has neat rows, all drawn yesterday on dry paper. Outside, the rain has finally stopped."
                      " Mina said she'd meet you at bed three. You can still see your last footprints in the wet lane."))
         lane.id (caption lane "room" #() (+ lane.name " has a " (lane.attribute "sign" context) " sign."))
         home.id (caption home "room" #("dari house") (+ "You wait outside " (get home.fields "address") "."))
         shed.id (caption shed "room" #("shed") (+ "The outside path runs past the " (shed.attribute "wall" context) " wall of the shed."))
         window.id (caption window "room" #("tool window") (+ "You reach " window.name ". It has " (window.attribute "cover" context) " cover."))
         bed.id (caption bed "room" #("bed three")
                  (+ "At " bed.name ", there is " (bed.attribute "ground" context)
                     " underfoot. Water shines in the deep part of the bed. The raised strip by the wood edge is drier."
                     " Mina crouches by the ledge, keeping her sleeve away from the tin."))
         salim.id (caption salim "person" #("salim") (+ salim.name " is at the tool window."))
         mina.id (caption mina "person" #("mina") (+ mina.name " wears a " (mina.attribute "coat" context) " coat."))
         tin.id (caption tin "feature" #("seed tin") (+ "Your " (tin.attribute "hue" context) " tin contains "
                    (get tin.fields "contents") " seeds."))
         trowel.id (caption trowel "item" #("trowel") (+ "The trowel's scoop is " (trowel.attribute "base" context) "."))}
        exits {wren.id #(lane.id) lane.id #(wren.id home.id shed.id) home.id #(lane.id)
               shed.id #(lane.id window.id bed.id) window.id #(shed.id) bed.id #(shed.id)}
        episodes {"story" (Episode title wren.id (. (get entities wren.id) detail) classic-goal
                            {"saved" #("saved" "") "returned" #("returned" "")})}
        beats #(
          (Beat "heard-mina" "ask-seeds" mina.id
            (+ "\"Do we have to do all the rows today?\" Mina asks before you've quite finished the question."
               " \"I told my class I'd show them how to put the little ones in. If you do half now, leave the near side for me."
               " Or I could take the tin home and we could do both rows after school.\"")
            "Mina offered to sow the radishes with you or leave room for a row with her class."
            :pattern "ask ?thing about the seeds"))
        actions {"authorize-loan" 1 "return-loan" 1 "sow-row" 1 "keep-tin" 1}
        predicates {}
        seed-rules #("(rule (ask ?keeper to lend the trowel) (authorize-loan ?keeper))"
                     "(rule (return the trowel to ?keeper) (return-loan ?keeper))"
                     "(rule (sow a row in ?spot) (sow-row ?spot))"
                     "(rule (leave the seed tin with ?person) (keep-tin ?person))"))

  (defn __init__ [self]
    (.__init__ (super) wren.id {salim.id window.id mina.id bed.id tin.id bed.id trowel.id initial-slot})
    (setv self.seeds seed-capacity self.sown 0))

  (defn here? [self id]
    (if (and (= id trowel.id) (in (get self.positions id) window.slots))
      (= self.location window.id)
      (.here? (super) id)))

  (defn take [self id]
    (when (= id trowel.id)
      (self.require-access id)
      (when (not (get trowel.fields "portable")) (raise (RuleError "This tool cannot be carried.")))
      (when (or (= (get self.positions id) initial-slot) (not (in "loan-approved" self.story)))
        (raise (RuleError "The keeper must offer the tool at the window first."))))
    (.take (super) id))

  (defn scene-action [self verb keeper target]
    (self.require-access keeper)
    (cond
      (= verb "authorize-loan")
      (do
        (when (not (in keeper (get trowel.permissions "lend")))
          (raise (RuleError (+ (self.name keeper) " cannot lend the trowel."))))
        (when (not (in mei.id (get trowel.permissions "borrow")))
          (raise (RuleError "The keeper can't lend this tool to you.")))
        (when (!= (get self.positions trowel.id) initial-slot)
          (raise (RuleError "The tool has already been offered.")))
        (setv (get self.positions trowel.id) public-slot)
        (self.note "loan-approved" (+ (self.name keeper) " offered the trowel at the " public-slot "."))
        (self.tell "You ask, \"Could I borrow the trowel for bed three?\"")
        (self.tell (+ (self.name keeper) " puts the trowel down flat. \"Of course. Try the bit by the wood."
                                       " If you squeeze a lump of soil and water comes out, leave that spot for another day.\""))
        (self.tell (get self.story "loan-approved")))
      (= verb "sow-row")
      (do
        (when (not (and (= keeper bed.id) (in "heard-mina" self.story) (self.carried? trowel.id)
                        (tin.allowed? "open" mei.id) (= (get self.positions tin.id) bed.id)))
          (raise (RuleError "Ask Mina first and bring the borrowed trowel to bed three.")))
        (when self.sown (raise (RuleError "You promised to save the other half for Mina's class.")))
        (-= self.seeds row-count)
        (+= self.sown row-count)
        (self.note "row-sown" "You sowed one row and left room on the near side for Mina's class.")
        (self.tell "You kneel by the wooden edge and make a shallow groove. The soil there crumbles between your fingers.")
        (self.tell (+ "Mina counts " (str self.sown) " seeds into your palm. \"I'll tell them this one's yours,"
                      " and they'll know where to stop. Ours can go from here to where I've got my thumb.\"")))
      (= verb "keep-tin")
      (do
        (when (not (and (= keeper mina.id) (in "heard-mina" self.story) (tin.allowed? "shift" mina.id)))
          (raise (RuleError "Ask Mina about the seeds before making an arrangement.")))
        (when (in "loan-approved" self.story)
          (raise (RuleError "The trowel is already on loan. Finish the row and return it to Salim.")))
        (setv (get self.positions tin.id) mina.id self.ending "saved" self.resolution "saved")
        (self.note "saved" (+ "Mina is keeping all " (str self.seeds) " seeds in the tin until the ground dries."))
        (self.tell "You say, \"Let's come back after school. Can you keep the tin where you'll see it?\"
Mina shuts it with both thumbs. \"I'll put it by my shoes when I get home. If Daddy tries to tidy it up, I'll tell him it's a plan.\"")
        (self.tell (get self.story "saved")))
      (= verb "return-loan")
      (do
        (when (not (and (= keeper salim.id) (in mei.id (get trowel.permissions "return"))))
          (raise (RuleError "The return must be arranged with the owner.")))
        (when (not (self.carried? trowel.id)) (raise (RuleError "You need to bring the tool back first.")))
        (when (not self.sown) (raise (RuleError "Mina is waiting for you to sow the first row.")))
        (setv (get self.positions trowel.id) initial-slot self.ending "returned" self.resolution "returned")
        (self.note "returned" (+ salim.name " set the trowel back on the " initial-slot "."))
        (self.tell "You say, \"Here's your trowel. The bed is ready now.\"")
        (self.tell (+ salim.name " says, \"Thanks. I'll put it back where the next person can find it.\""))
        (self.tell (get self.story "returned")))
      True (.scene-action (super) verb keeper target)))

  (defn finish-command [self] None)

  (defn toward-beat [self goal]
    (cond
      (not (in "heard-mina" self.story)) (or (self.go-toward bed.id) "Ask Mina about the seeds.")
      (= goal "saved") (or (self.go-toward bed.id) "Leave the seed tin with Mina.")
      (not (in "loan-approved" self.story)) (or (self.go-toward window.id) "Ask Salim to lend the trowel.")
      (not (self.carried? trowel.id)) (or (self.go-toward window.id) "Take the trowel.")
      (not self.sown) (or (self.go-toward bed.id) "Sow a row in bed three.")
      True (or (self.go-toward window.id) "Return the trowel to Salim.")))

  (defn questions [self]
    (+ (.questions (super))
       (if (in bed.id self.visited) ["How many seeds are in the tin?" "Who has the seed tin?" "How many seeds did we sow?"] [])
       (if (in window.id self.visited) ["Where is the trowel?"] [])))

  (defn activities [self]
    (+ (.activities (super))
       (cond
         (and (self.here? mina.id) (in "heard-mina" self.story))
           (if (and (self.carried? trowel.id) (not self.sown)) ["Sow a row in bed three."]
             (if (not (in "loan-approved" self.story)) ["Leave the seed tin with Mina."] []))
         (self.here? salim.id)
           (cond
             (not (in "loan-approved" self.story)) ["Ask Salim to lend the trowel."]
             (and (self.here? trowel.id) (= (get self.positions trowel.id) public-slot)) ["Take the trowel."]
             (and self.sown (self.carried? trowel.id)) ["Return the trowel to Salim."]
             True [])
         True [])))

  (defn query [self command]
    (cond
      (= command "where is the trowel")
      (if (not (in window.id self.visited)) "You haven't seen the tool window yet."
        (do
          (setv position (get self.positions trowel.id))
          (cond
            (self.carried? trowel.id) "You're carrying the trowel."
            (in position window.slots) (+ "The trowel is at the " position " at " window.name ".")
            True (+ "The trowel is at " (self.name position) "."))))
      (= command "how many seeds are in the tin")
      (if (in bed.id self.visited)
        (+ "The tin holds " (str self.seeds) " " (get tin.fields "contents") " seeds.")
        "Visit the garden bed to check the tin.")
      (= command "how many seeds did we sow")
      (+ "You sowed " (str self.sown) " seeds.")
      (= command "who has the seed tin")
      (cond
        (not (in bed.id self.visited)) "You haven't seen the seed tin."
        (= (get self.positions tin.id) mina.id) (+ mina.name " has the tin.")
        True "The seed tin is on the dry ledge at bed three."))))

(defn verify []
  (setv session (AdventureSession (WindowLoan)))
  (defn turn [command expected]
    (setv reply (session.turn command))
    (assert (in expected reply) #(command expected reply))
    (print (+ "> " command "\n" reply "\n")))
  (turn "Where is the trowel?" "haven't seen")
  (turn (+ "Go to " lane.name ".") (lane.attribute "sign" context))
  (turn (+ "Go to " (get home.fields "address") ".") (get home.fields "address"))
  (turn (+ "Go to " lane.name ".") lane.name)
  (turn "Go to the shed." (shed.attribute "wall" context))
  (turn "Go to bed three." (bed.attribute "ground" context))
  (turn "Examine Mina." (mina.attribute "coat" context))
  (turn "How many seeds are in the tin?" (+ (str (get tin.fields "count")) " " (get tin.fields "contents")))
  (turn "Ask Mina about the seeds." "Do we have to do all the rows today?")
  (turn "Ask Mina to lend the trowel." "cannot lend")
  (assert (= (get session.world.positions trowel.id) initial-slot))
  (turn "Go to the shed." (shed.attribute "wall" context))
  (turn "Go to the tool window." (window.attribute "cover" context))
  (turn "Where is the trowel?" initial-slot)
  (turn "Take the trowel." "keeper must offer")
  (turn "Ask Salim to lend the trowel." public-slot)
  (assert (= (get session.world.positions trowel.id) public-slot))
  (turn "Where is the trowel?" public-slot)
  (turn "Take the trowel." trowel.name)
  (assert (session.world.carried? trowel.id))
  (turn "Where is the trowel?" "carrying")
  (turn "Go to the shed." "outside path")
  (turn "Go to bed three." bed.name)
  (turn "Drop the trowel." trowel.name)
  (turn "Where is the trowel?" bed.name)
  (turn "Take the trowel." trowel.name)
  (turn "Sow a row in bed three." "make a shallow groove")
  (turn "How many seeds did we sow?" (str row-count))
  (turn "How many seeds are in the tin?" (str (- seed-capacity row-count)))
  (turn "Go to the shed." "outside path")
  (turn "Go to the tool window." window.name)
  (turn "Return the trowel to Salim." initial-slot)
  (assert (= (get session.world.positions trowel.id) initial-slot))
  (turn "Where is the trowel?" initial-slot)
  (turn "What solved the problem?" "set the trowel back")
  (setv session (AdventureSession (WindowLoan)))
  (print "--- Leave the seeds for the next dry afternoon ---")
  (turn (+ "Go to " lane.name ".") lane.name)
  (turn "Go to the shed." "outside path")
  (turn "Go to bed three." bed.name)
  (turn "Ask Mina about the seeds." "put the little ones in")
  (turn "Leave the seed tin with Mina." "I'll put it by my shoes")
  (assert (= (get session.world.positions tin.id) mina.id))
  (assert (= (get session.world.positions trowel.id) initial-slot))
  (turn "Who has the seed tin?" mina.name)
  (turn "How many seeds are in the tin?" (str seed-capacity))
  (turn "How many seeds did we sow?" "0 seeds")
  (turn "What solved the problem?" "until the ground dries")
  (print "Checkpoint 002 passed both endings."))

(when (= __name__ "__main__")
  (if (= (cut sys.argv 1 None) ["--play"])
    (play (AdventureSession (WindowLoan)) False)
    (verify)))
