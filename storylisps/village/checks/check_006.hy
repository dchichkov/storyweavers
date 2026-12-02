"The Weigh House Delivery, a public handoff at two Alderbank addresses."

(import sys)
(import storylisps.__main__ [play])
(import storylisps.adventures.runtime [Adventure AdventureSession Entity Episode])
(import storylisps.rules [RuleError])
(import storylisps.village.catalog [Village])

(setv village (Village)
      context "spring-morning"
      house (village.fact "wren-weigh-house")
      close (village.one house.id "street")
      [scale step hatch court] (village.linked house.id "places")
      scale-tag (get (village.linked scale.id "objects") 0)
      mat (get (village.linked step.id "objects") 0)
      hatch-tag (get (village.linked hatch.id "objects") 0)
      porch-tag (village.fact "alder-boat-store-boat-porch-location-marker")
      porch (village.one porch-tag.id "kept-at")
      boat (village.one porch.id "building")
      board (village.fact "alder-boat-store-kit-inventory-board")
      wren (village.one boat.id "street")
      kit (village.fact "kit-vale")
      nora (village.one kit.id "parent")
      sack "delivery-sack"
      rooms [wren boat porch close house step scale hatch court]
      room-facts (dfor room rooms room.id room)
      fixtures [porch-tag board scale-tag mat hatch-tag]
      public-slots (set (gfor [name facets] (.items step.slots)
        :if (= (.get facets "access") "public") name)))

(assert (in close.id (wren.targets "joins")))
(assert (= (board.one "owner") (board.one "kept-at") boat.id))
(assert (= (get board.fields "use") "list"))
(assert (= (get porch-tag.fields "use") "mark"))
(assert (= public-slots #{"counter" "floor"}))
(for [item fixtures]
  (assert (in (get item.fields "slot") (. (village.one item.id "kept-at") slots))))
(for [room [scale step hatch court]]
  (assert (= (room.one "building") house.id)))

(defn caption [record kind text [aliases #()]]
  (Entity kind record.name aliases text))

(defclass WeighHouseDelivery [Adventure]
  (setv title "The Weigh House Delivery"
        classic-goal "Get the flour table's grain to Nora. Help her count it in now or leave it out of the way for a second person to lift."
        classic-finish "Nora received one sack."
        help "Ask Kit where the grain goes. At the Sack Step, ask Nora where to set the sack."
        opening (+ "The grain shifts every time you lift the sack. On " wren.name
                   ", the bag catches on your coat and the weight lands on one foot. Nora said she would mark the delivery "
                   "before the flour table opens. You can hear Kit humming on the boat-store porch. He's good at remembering which doors people mean.")
        entities
        (| {wren.id (caption wren "room" (+ "You have a sack of grain for Nora. There is a "
                                           (wren.attribute "sign" context) " street sign for " wren.name "."))
            boat.id (caption boat "room" (+ "The inside door is for staff at " boat.name "."))
            porch.id (caption porch "room"
                       "Kit stands at the porch, tracing the grain on a wooden marker. He moves his toe to keep your sack from sliding off the board.")
            close.id (caption close "room" (+ "You turn into " close.name ". The weigh house is at "
                                               (get house.fields "address") "."))
            house.id (caption house "room" "The weigh house has an inside door and a public delivery step."
                              #((.lower (get house.fields "address"))))
            step.id (caption step "room" (+ "The " (step.attribute "ground" context)
                                             " delivery step still holds last night's rain around the joints. "
                                             "Nora has turned over one dry corner of the grip mat and put her count sheet on the counter.")
                             #("step"))
            scale.id (caption scale "room" "The room with the scales is beyond the staff door.")
            hatch.id (caption hatch "room" "The grain hatch is on the staff side.")
            court.id (caption court "room" "Mill Court is beyond the staff door.")
            kit.id (caption kit "person" (+ kit.name " wears a " (kit.attribute "coat" context) " coat.") #("kit"))
            nora.id (caption nora "person"
                      (+ nora.name " holds a pencil with flour on the eraser. There's a clean line down the back of her coat where her apron ties.") #("nora"))
            sack (Entity "item" "the sack of grain" #("sack" "grain sack") "Your delivery is one tied sack of grain.")}
           (dfor item fixtures
             item.id (caption item "feature" (+ item.name " is made of " (item.attribute "base" context) ".")
                              (cond (= item.id mat.id) #("grip mat")
                                    (= item.id porch-tag.id) #("wooden marker" "porch marker")
                                    (= item.id board.id) #("inventory board")
                                    True #()))))
        exits {wren.id #(porch.id boat.id close.id) porch.id #(wren.id boat.id)
               boat.id #(wren.id porch.id) close.id #(wren.id house.id step.id)
               house.id #(close.id scale.id step.id hatch.id court.id)
               step.id #(close.id house.id) scale.id #(house.id) hatch.id #(house.id) court.id #(house.id)}
        episodes {"story" (Episode title wren.id opening classic-goal
                            {"counted-now" #("counted-now" "") "held-for-lifting" #("held-for-lifting" "")})}
        actions {"give-directions" 1 "explain-handoff" 1 "deliver-to-counter" 1 "deliver-to-floor" 1}
        predicates {}
        seed-rules #("(rule (ask ?person where the grain goes) (give-directions ?person))"
                     "(rule (ask ?person where to set the sack) (explain-handoff ?person))"
                     "(rule (set ?item on the counter) (deliver-to-counter ?item))"
                     "(rule (set ?item on the floor) (deliver-to-floor ?item))"))

  (defn __init__ [self]
    (.__init__ (super) wren.id (| {kit.id porch.id nora.id step.id sack "pack"}
                    (dfor item fixtures item.id (get (village.initial-placement item.id) 0))))
    (setv self.received-slot None self.counted False))

  (defn before-travel [self destination]
    (setv facts (get room-facts destination))
    (when (= (.get facts.fields "access") "staff")
      (raise (RuleError (+ facts.name " is for staff. Wait outside at the "
                          (if (= destination boat.id) porch.name step.name) ".")))))

  (defn take [self item]
    (when (and (= item sack) self.received-slot)
      (raise (RuleError "Nora has accepted the delivery.")))
    (.take (super) item))

  (defn toward-beat [self goal]
    (cond
      (not (in "confirmed-address" self.story))
        (or (self.go-toward porch.id) "Ask Kit where the grain goes.")
      (not (self.carried? sack)) (self.retrieve sack)
      (not (in "agreed-handoff" self.story))
        (or (self.go-toward step.id) "Ask Nora where to set the sack.")
      True (or (self.go-toward step.id)
        (if (= goal "held-for-lifting") "Set the sack on the floor." "Set the sack on the counter."))))

  (defn finish-command [self] (self.toward-beat "counted-now"))

  (defn activities [self]
    (cond
      (and (self.here? kit.id) (not (in "confirmed-address" self.story))) ["Ask Kit where the grain goes."]
      (and (self.here? nora.id) (not (in "agreed-handoff" self.story))) ["Ask Nora where to set the sack."]
      (and (self.here? nora.id) (self.carried? sack))
        ["Set the sack on the counter." "Set the sack on the floor."]
      True []))

  (defn questions [self]
    (+ (.questions (super)) ["Where is the sack?" "How many sacks has Nora received?"
                             "How many sacks have been counted in?"]))

  (defn hand-over [self item slot]
    (when (!= item sack) (raise (RuleError "The delivery is the sack of grain.")))
    (when (not (and (= self.location step.id) (self.here? nora.id)))
      (raise (RuleError "Set the sack down at Nora's delivery step.")))
    (when (not (in "agreed-handoff" self.story))
      (raise (RuleError "Ask Nora where she wants the sack first.")))
    (when (not (and (in slot public-slots) (self.carried? item)))
      (raise (RuleError "Have the sack in hand and choose a public spot.")))
    (setv (get self.positions item) step.id self.received-slot slot self.counted (= slot "counter")
          self.ending (if self.counted "counted-now" "held-for-lifting") self.resolution self.ending)
    (self.note self.ending (if self.counted
      "Nora received one sack and counted it in at the counter."
      "Nora received one sack and marked it to be lifted and counted later."))
    (if self.counted
      (do
        (self.tell "Nora puts her pencil down and holds the far corner open. Together you lift the sack high enough to walk its base onto the counter.")
        (self.tell "She checks the seam and makes a firm mark on the count sheet. \"One sack in. That's enough for the first table. Thanks for waiting.\""))
      (do
        (self.tell "You set the sack down on the dry edge of the mat. It settles into itself a little. Nora lets go once she is sure it won't tip.")
        (self.tell "\"I'll get another pair of hands before I bring it over. Thanks for waiting.\" She pencils a dot in the margin. \"A dot for here, a tick for counted. I can tell them apart even if I lose my glasses.\""))))

  (defn scene-action [self verb item target]
    (cond
      (= verb "give-directions")
      (do
        (self.require-access item)
        (when (!= item kit.id) (raise (RuleError "Kit saw where the delivery goes.")))
        (self.tell "You ask, \"Does the grain go here?\"")
        (self.tell (+ "Kit shakes his head. \"The " board.name " is for things at this store. Last week I carried a coil "
                      "of rope all the way to the sacks and had to take it back. Yours goes to "
                      (get house.fields "address") ". See Nora at the " step.name ". If she puts down her pencil, she's got both hands free.\""))
        (self.note "confirmed-address" "Kit directed you from the boat porch to the weigh house's delivery step."))
      (= verb "explain-handoff")
      (do
        (self.require-access item)
        (when (!= item nora.id) (raise (RuleError "Ask Nora. She is receiving this sack.")))
        (self.note "agreed-handoff" "Nora offered two public places to set the sack.")
        (self.tell "You ask, \"Where should I set the grain?\"")
        (self.tell "Nora says, \"We can lift it to the counter together and count it now. If you'd rather leave your end down, the floor will do. I'll put it to one side until someone else can lift with me.\"")
        (self.tell "She brushes flour off her hands. \"If it slips, let it settle. I've got more sacks than elbows.\""))
      (= verb "deliver-to-counter") (self.hand-over item "counter")
      (= verb "deliver-to-floor") (self.hand-over item "floor")
      True (.scene-action (super) verb item target)))

  (defn query [self command]
    (cond
      (= command "how many sacks has nora received")
      (if self.received-slot "Nora has received one sack." "Nora has received no sacks yet.")
      (= command "how many sacks have been counted in")
      (if self.counted "Nora counted in one sack."
        (if self.received-slot "The sack is waiting to be lifted and counted." "Nora has counted in no sacks yet."))
      (= command "where is the sack")
      (cond self.received-slot
            (+ "The sack is on the " self.received-slot " at " (self.name (get self.positions sack)) ".")
            (self.carried? sack) "You're carrying the sack."
            True (+ "The sack is at " (self.name (get self.positions sack)) ".")))))

(defn verify []
  (for [slot ["counter" "floor"]]
    (setv session (AdventureSession (WeighHouseDelivery)))
    (session.world.start-episode "story")
    (print (+ "Handoff route: " slot "\n\n" (session.look) "\n"))
    (defn turn [command expected]
      (setv reply (session.turn command))
      (assert (in expected reply) #(command expected reply))
      (print (+ "> " command "\n" reply "\n")))
    (turn "Where is the sack?" "carrying")
    (turn "How many sacks has Nora received?" "no sacks")
    (turn "How many sacks have been counted in?" "counted in no sacks")
    (turn "Go to Alder Boat Store." "for staff")
    (turn "Go to Boat Porch." "Kit stands")
    (turn "Examine the porch marker." (porch-tag.attribute "base" context))
    (turn "Ask Kit where the grain goes." (get house.fields "address"))
    (turn "Go to Wren Lane." (wren.attribute "sign" context))
    (turn "Go to Alder Close." (get house.fields "address"))
    (turn (+ "Go to " (get house.fields "address") ".") "for staff")
    (turn "Go to Sack Step." (step.attribute "ground" context))
    (turn "Examine the grip mat." (mat.attribute "base" context))
    (turn (+ "Set the sack on the " slot ".") "Ask Nora")
    (assert (= (get session.world.positions sack) "pack"))
    (turn "Ask Nora where to set the sack." "the floor will do")
    (turn (+ "Set the sack on the " slot ".") "Thanks for waiting")
    (assert (= (get session.world.positions sack) step.id))
    (assert (= session.world.received-slot slot))
    (turn "Where is the sack?" (+ "on the " slot))
    (turn "How many sacks has Nora received?" "received one sack")
    (turn "How many sacks have been counted in?"
      (if (= slot "counter") "counted in one sack" "waiting to be lifted and counted"))
    (turn "What solved the problem?" "Nora received one sack"))
  (print "Checkpoint 006 passed both handoffs."))

(when (= __name__ "__main__")
  (if (= (cut sys.argv 1 None) ["--play"])
    (do
      (setv world (WeighHouseDelivery))
      (world.start-episode "story")
      (play (AdventureSession world) False))
    (verify)))
