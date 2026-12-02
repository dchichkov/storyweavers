"The Bakehouse Order, an everyday conversation backed by ten Alderbank facts."

(import sys)
(import storylisps.__main__ [play])
(import storylisps.adventures.runtime [Adventure AdventureSession Beat Entity Episode])
(import storylisps.rules [RuleError])
(import storylisps.village.catalog [Village])

(setv village (Village)
      context "spring-morning"
      shop (village.fact "mill-bakehouse")
      [street] (village.linked shop.id "street")
      [salim] (village.linked shop.id "stewards")
      ida (village.fact "ida-vale")
      [order-shelf flour-door oven-yard delivery-step] (village.linked shop.id "places")
      [slip marker tile mat] (lfor site [order-shelf flour-door oven-yard delivery-step]
                               (get (village.linked site.id "objects") 0))
      item-pairs #(#(slip order-shelf) #(marker flour-door) #(tile oven-yard) #(mat delivery-step))
      public-slot (next (gfor [id slot] (.items order-shelf.slots)
                          :if (and (= (get slot "access") "public") (= (get slot "height") "mid")) id))
      initial-count (get slip.fields "count")
      commodity (get slip.fields "commodity")
      bag "hall-roll-bag"
      hall-count 3
      requested 4)

(assert (in shop.id (get street.links "buildings")))
(assert (in salim.id (get shop.permissions "manage")))
(for [[item site] item-pairs]
  (assert (= [shop.id] (get site.links "building")))
  (assert (= [site.id] (get item.links "kept-at")))
  (assert (= [shop.id] (get item.links "owner")))
  (assert (in (get item.fields "slot") site.slots)))

(defn room [record text [aliases #()]]
  (Entity "room" record.name aliases text))

(defclass BakehouseOrder [Adventure]
  (setv title "The Bakehouse Order"
        classic-goal "Set aside four rolls for lunch or help Ida carry the bread for the mending table."
        classic-finish "The order is settled."
        help "Ask Salim what is ready at the order shelf. You can reserve four rolls or ask Ida about the gathering at the delivery step."
        entities
        (| {street.id (room street (+ "Early enough, you can tell which way the wind blows on " street.name
                                      " by where you first smell bread. The " (street.attribute "sign" context)
                                      " street sign is still wet. You can see a short line moving through the bakehouse door."))
            shop.id (room shop (+ "The bakehouse is at " (get shop.fields "address")
                                  ". Warm air escapes past the counter. The wire trays give a little rattle every time someone opens the door.")
                      #("bakehouse" (.lower (get shop.fields "address"))))
            order-shelf.id (room order-shelf
              "The order shelf is behind a low counter. Salim looks up from a pencil mark. At the start of the line a child counts coins with both hands.")
            flour-door.id (room flour-door (+ flour-door.name " leads to the staff side."))
            oven-yard.id (room oven-yard (+ oven-yard.name " is behind the bakehouse."))
            delivery-step.id (room delivery-step (+ (.capitalize (delivery-step.attribute "ground" context))
              " paving leads to the delivery step. Ida has set a box of sewing things at her feet to give one arm a rest."))
            salim.id (Entity "person" salim.name #("salim") "Salim is taking orders while the baker checks the next tray.")
            ida.id (Entity "person" ida.name #("ida")
              (+ "Bits of thread cling to Ida's " (ida.attribute "coat" context) " sleeve where she has hugged the sewing box."))
            bag (Entity "item" "the hall bread bag" #("bread bag" "bag")
              "The warm paper bag has one corner creased and a line in pencil that reads Mending table.")}
           (dfor [item site] item-pairs item.id
             (Entity "feature" item.name (if (= item.id slip.id) #("slip" "stock slip") #())
                     (+ item.name " is made of " (item.attribute "base" context) "."))))
        exits (| {street.id #(shop.id)
                  shop.id (+ #(street.id) (tuple (get shop.links "places")))}
                 (dfor [item site] item-pairs site.id #(shop.id)))
        episodes {"story" (Episode title street.id (. (get entities street.id) detail) classic-goal
                            {"reserved" #("reserved" "") "delivered" #("delivered" "")})}
        beats #((Beat "offered-help" "ask-gathering" ida.id
          (+ "\"I've got the thread, the buttons and the very last pair of scissors,\" Ida says. "
             "\"One more bag and I'll have to leave a hand here to collect it later. Three rolls will do us. "
             "I'd be glad of someone to carry them to the step while I sort my hands out.\"")
          "Ida asked for a hand carrying three rolls for the mending table." :pattern "ask ?thing about the gathering"))
        actions {"check-stock" 1 "reserve-four" 1 "pack-hall" 1 "deliver-hall" 1}
        predicates {}
        seed-rules #("(rule (ask ?keeper what is ready) (check-stock ?keeper))"
                     "(rule (ask ?keeper for four rolls) (reserve-four ?keeper))"
                     "(rule (ask ?keeper to pack the hall order) (pack-hall ?keeper))"
                     "(rule (give the bread bag to ?person) (deliver-hall ?person))"))

  (defn __init__ [self]
    (.__init__ (super) street.id
      (| {salim.id order-shelf.id ida.id delivery-step.id}
         (dfor [item site] item-pairs item.id (get item.fields "slot"))))
    (setv self.in-stock initial-count self.reserved 0 self.packed 0))

  (defn here? [self id]
    (or (.here? (super) id)
        (any (gfor [item site] item-pairs
               (and (= id item.id) (= self.location site.id)
                    (in (.get self.positions id) site.slots))))))

  (defn finish-command [self] None)

  (defn toward-beat [self goal]
    (cond
      (and (= goal "delivered") (not (in "offered-help" self.story)))
        (or (self.go-toward delivery-step.id) "Ask Ida about the gathering.")
      (!= (get self.positions slip.id) public-slot)
        (or (self.go-toward order-shelf.id) "Ask Salim what is ready.")
      (= goal "reserved") (or (self.go-toward order-shelf.id) "Ask Salim for four rolls.")
      (= self.packed 0) (or (self.go-toward order-shelf.id) "Ask Salim to pack the hall order.")
      (not (self.carried? bag)) (self.retrieve bag)
      True (or (self.go-toward delivery-step.id) "Give the bread bag to Ida.")))

  (defn activities [self]
    (+ (.activities (super))
      (cond
        (self.here? bag) ["Take the bread bag."]
        (and (self.here? ida.id) (self.carried? bag)) ["Give the bread bag to Ida."]
        (self.here? salim.id)
          (if (= (get self.positions slip.id) public-slot)
            (+ ["Ask Salim for four rolls."] (if (in "offered-help" self.story) ["Ask Salim to pack the hall order."] []))
            ["Ask Salim what is ready."])
        True [])))

  (defn before-travel [self destination]
    (for [[item site] item-pairs]
      (when (and (= destination site.id) (!= (get site.fields "access") "public"))
        (raise (RuleError (+ site.name " is for staff."))))))

  (defn questions [self]
    (+ (.questions (super))
       (if (in order-shelf.id self.visited) ["How many rolls are left?" "Where is the stock slip?"] [])
       (if (in "offered-help" self.story) ["Who has the hall order?"] [])))

  (defn scene-action [self verb keeper target]
    (when (not (in verb #("check-stock" "reserve-four" "pack-hall" "deliver-hall")))
      (return (.scene-action (super) verb keeper target)))
    (self.require-access keeper)
    (when (= verb "deliver-hall")
      (when (not (and (= keeper ida.id) (self.carried? bag)))
        (raise (RuleError "Bring the packed hall order to Ida at the delivery step.")))
      (setv (get self.positions bag) ida.id self.ending "delivered" self.resolution self.ending)
      (self.tell "You say, \"Put the box here for a second. If I pass you the bag first you can trap it with your elbow.\"")
      (self.tell "Ida tries it. \"That does work. Come by when we're threading needles. I can find your old shirt a button that matches.\"")
      (self.note self.ending "You carried the three rolls to Ida at the delivery step.")
      (return))
    (when (not (and (in keeper (get shop.permissions "manage"))
                    (in keeper (get slip.permissions "shift"))))
      (raise (RuleError "Ask the person taking orders.")))
    (setv speaker (+ (self.name keeper) " says, "))
    (if (= verb "check-stock")
      (do
        (setv (get self.positions slip.id) public-slot)
        (self.tell "You ask, \"What's ready this morning?\"")
        (self.tell (+ speaker "\"Morning. I've got " (str self.in-stock)
                      " " commodity " ready. Here's the count. The next tray won't be ready for a while.\"")))
      (do
        (when (!= (get self.positions slip.id) public-slot)
          (raise (RuleError (+ speaker "\"Let me show you the morning count first.\""))))
        (when self.packed (raise (RuleError "The hall order is already packed. Bring the bag to Ida.")))
        (if (= verb "pack-hall")
          (do
            (when (not (in "offered-help" self.story)) (raise (RuleError "Ask Ida what the hall needs before ordering.")))
            (when (< self.in-stock hall-count) (raise (RuleError "There aren't enough rolls to fill the hall's order.")))
            (-= self.in-stock hall-count)
            (setv self.packed hall-count (get self.positions bag) order-shelf.id)
            (self.tell "You say, \"Ida needs three. The rest of the line can have the others.\"")
            (self.tell (+ speaker "\"Three from the middle of the tray, then. Put a hand under the bag. The bottom's still warm.\"")))
          (do
            (when (< self.in-stock requested)
              (raise (RuleError (+ speaker "\"I've got fewer than four left.\""))))
            (-= self.in-stock requested)
            (+= self.reserved requested)
            (setv self.ending "reserved" self.resolution self.ending)
            (self.note self.ending (+ "You checked the count and set aside " (str self.reserved) " " commodity "."))
            (self.tell "You say, \"Could you put four aside for lunch? One's for my sister. She always gets here when all the nice ones have gone.\"")
            (self.tell (+ speaker "\"Four for lunch. I'll tuck them back here so the paper stays crisp. That leaves "
                          (str self.in-stock) " for the next customer.\"")))))))

  (defn query [self command]
    (when (= command "who has the hall order")
      (return (cond
        (= (.get self.positions bag) ida.id) (+ ida.name " has the hall's " (str self.packed) " rolls.")
        (self.carried? bag) (+ "You're carrying the hall's " (str self.packed) " rolls.")
        self.packed "Salim left the hall's rolls at the order shelf."
        True "The hall order hasn't been packed.")))
    (when (in command #("where is the stock slip" "how many rolls are left" "how many rolls are set aside"))
      (return
        (if (not (in order-shelf.id self.visited)) "Ask at the order shelf."
          (cond
            (= command "where is the stock slip") (+ "The stock slip is on the " (get self.positions slip.id) ".")
            (= command "how many rolls are left") (+ (str self.in-stock) " " commodity " are available.")
            True (+ (str self.reserved) " " commodity " are set aside.")))))))

(defn verify []
  (setv session (AdventureSession (BakehouseOrder)))
  (defn turn [command expected]
    (setv reply (session.turn command))
    (assert (in expected reply) #(command expected reply))
    (print (+ "> " command "\n" reply "\n")))
  (turn "How many rolls are left?" "Ask at the order shelf")
  (turn (+ "Go to " (get shop.fields "address") ".") (get shop.fields "address"))
  (assert (not (in flour-door.name (session.look))))
  (assert (not (in oven-yard.name (session.look))))
  (turn "Go to the flour door." "for staff")
  (turn "Go to the oven yard." "for staff")
  (turn "Go to the delivery step." (.capitalize (delivery-step.attribute "ground" context)))
  (turn (+ "Examine " mat.name ".") (mat.attribute "base" context))
  (turn "Go to the bakehouse." (get shop.fields "address"))
  (turn "Go to the order shelf." "Salim looks up")
  (turn "Where is the stock slip?" (get slip.fields "slot"))
  (turn "Take the stock slip." "You can carry loose items")
  (turn "Ask Salim for four rolls." "morning count first")
  (assert (= session.world.in-stock initial-count))
  (turn "Ask Salim what is ready." (+ (str initial-count) " rolls ready"))
  (assert (= (get session.world.positions slip.id) public-slot))
  (turn "Where is the stock slip?" public-slot)
  (turn "Ask Salim for four rolls." "Four for lunch")
  (assert (= requested session.world.reserved (- initial-count session.world.in-stock)))
  (turn "How many rolls are left?" (+ (str (- initial-count requested)) " rolls"))
  (turn "How many rolls are set aside?" (+ (str requested) " rolls"))
  (turn "What solved the problem?" "checked the count")
  (assert (= session.world.ending "reserved"))
  (setv session (AdventureSession (BakehouseOrder)))
  (print "--- Take the hall order to Ida ---")
  (turn "Go to the bakehouse." "wire trays")
  (turn "Go to the delivery step." "sewing things")
  (turn "Ask Ida about the gathering." "very last pair of scissors")
  (turn "Who has the hall order?" "hasn't been packed")
  (turn "Go to the bakehouse." "wire trays")
  (turn "Go to the order shelf." "Salim looks up")
  (turn "Ask Salim what is ready." "rolls ready")
  (turn "Ask Salim to pack the hall order." "bottom's still warm")
  (turn "Take the bread bag." "pick up")
  (turn "Who has the hall order?" "You're carrying")
  (turn "Go to the bakehouse." "wire trays")
  (turn "Go to the delivery step." "sewing things")
  (turn "Give the bread bag to Ida." "button that matches")
  (turn "Who has the hall order?" (+ ida.name " has the hall's " (str hall-count) " rolls."))
  (turn "How many rolls are set aside?" "0 rolls")
  (turn "How many rolls are left?" (str (- initial-count hall-count)))
  (assert (= session.world.ending "delivered"))
  (assert (= (get session.world.positions bag) ida.id))
  (print "Checkpoint 003 passed both endings."))

(when (= __name__ "__main__")
  (if (= (cut sys.argv 1 None) ["--play"])
    (play (AdventureSession (BakehouseOrder)) False)
    (verify)))
