"The Cycle Claim, an Alderbank story about a repair and a choice."

(import sys)
(import storylisps.__main__ [play])
(import storylisps.adventures.runtime [Adventure AdventureSession Entity Episode])
(import storylisps.adventures.sampling [playthroughs])
(import storylisps.rules [RuleError])
(import storylisps.village.catalog [Village])

(setv village (Village)
      context "autumn-afternoon"
      brook (village.fact "brook-turn")
      shed (village.fact "brook-cycle-shed")
      air (village.fact "brook-cycle-shed-air-stand")
      counter (village.fact "brook-cycle-shed-parts-counter")
      rack (village.fact "brook-cycle-shed-wheel-rack")
      bay (village.fact "brook-cycle-shed-bench-bay")
      marker (village.fact "brook-cycle-shed-air-stand-location-marker")
      token (village.fact "brook-cycle-shed-parts-counter-claim-token")
      peg (village.fact "brook-cycle-shed-wheel-rack-rack-peg")
      paddle (village.fact "mill-bakehouse-kit-order-paddle")
      bakehouse (village.one paddle.id "kept-at")
      miller (village.one bakehouse.id "street")
      jules (village.one shed.id "stewards")
      jules-first (get (.split jules.name) 0)
      salim (village.fact "salim-dari")
      kit (village.fact "kit-vale")
      nora (village.one kit.id "parent")
      parent-name (get (.split nora.name) 0)
      rooms [miller bakehouse brook shed air counter rack bay]
      room-ids (set (gfor room rooms room.id))
      features [paddle marker token peg]
      staff-rooms (set (gfor room [air counter rack bay]
                         :if (= (get room.fields "access") "staff") room.id))
      placements (dfor item features item.id (village.initial-placement item.id))
      slip "wheel-claim-slip"
      wheel "kit-repaired-wheel"
      ask-paddle "Ask Salim about the paddle."
      ask-wait (+ "Ask " jules-first " where to wait.")
      ask-claim (+ "Ask " jules-first " about the claim.")
      take-wheel "Take the repaired wheel."
      keep-wheel (+ "Ask " jules-first " to keep the wheel."))

(for [room [air counter rack bay]]
  (assert (= (village.one room.id "building") shed))
  (assert (= (village.one room.id "street") brook)))
(assert (= (village.one marker.id "kept-at") air))
(assert (= (village.one token.id "kept-at") counter))
(assert (= (village.one peg.id "kept-at") rack))
(assert (= (get token.fields "use") "claim"))
(assert (= (get paddle.fields "use") "serve"))
(assert (paddle.allowed? "shift" salim.id))
(assert (= (get jules.fields "role") "mechanic"))

(defn room [fact description [aliases #()]]
  (Entity "room" fact.name aliases description))

(defn fixture [fact]
  (setv [location slot] (get placements fact.id))
  (Entity "feature" fact.name (if (= fact.id paddle.id) #("paddle") #())
    (+ "The " (.lower fact.name) " is made of " (fact.attribute "base" context)
       ". It stays on the " slot ".")))

(defn indoors [fact]
  (room fact (+ fact.name " is on the staff side of " shed.name ".")))

(defclass CycleClaim [Adventure]
  (setv title "The Cycle Claim"
        classic-goal "Collect the repaired wheel to take home, or leave it in Jules's care for fitting."
        classic-finish "You settled what to do with the wheel."
        opening (+ "You're " (get (.split kit.name) 0) ", on " miller.name ". "
                   parent-name " has sent you to fetch the front wheel from her old bike. "
                   "She drew an oval on a scrap of paper before you left. “So you'll know which one,” she said. "
                   "You put the paper in your pocket without asking what the oval meant. "
                   "Now, through the bakehouse window, you can see something oval on a hook.")
        help (+ "Ask Salim about the paddle at the bakehouse. At the cycle shed, ask " jules-first
                " where to wait and then ask him about the claim. Take the wheel or ask him to keep it for fitting.")
        episodes {"story" (Episode title miller.id opening classic-goal
                            {"collected" #("collected" "") "held-for-fitting" #("held-for-fitting" "")})}
        entities
        (| {miller.id (room miller (+ "A damp leaf sticks to your heel as you turn onto " miller.name
                                     ". A seam of warm light runs across the bakehouse window."))
            bakehouse.id (room bakehouse (+ "You follow the smell of hot bread into " (get bakehouse.fields "address")
                                             ". Flour has worn a white curve along the edge of the counter. "
                                             "Salim has three paper bags open in a row, like birds waiting to be fed.")
                          #("bakehouse" (.lower (get bakehouse.fields "address"))))
            brook.id (room brook (+ "A stack of leaves leans against the " (brook.attribute "sign" context)
                                   " sign at " brook.name ". Something in the shed ticks and ticks, then goes quiet."))
            shed.id (room shed (+ "At " (get shed.fields "address") " you stop where the pavement meets the workshop floor. "
                                  jules-first " lets a wheel slow between his hands. "
                                  "In the narrow light from the doorway you can pick out each spoke as it comes round.")
                      #("cycle shed" (.lower (get shed.fields "address"))))
            jules.id (Entity "person" jules.name #("jules" "mechanic")
                             (+ jules-first " has wiped one clean stripe across his " (jules.attribute "coat" context)
                                 " coat. A smear of grease darkens the place on his thumb where he holds a spoke."))
            salim.id (Entity "person" salim.name #("salim")
                      "Salim twists the tops of his paper bags. He sets the smallest one apart so he will remember who gets it.")
            slip (Entity "item" "the claim slip" #("slip" "paper")
                    "A scrap of paper with one oval drawn in pencil. One end is smudged where your thumb held the crease.")
            wheel (Entity "item" "the repaired wheel" #("wheel" "nora's wheel")
                    "The wheel has a fresh valve and a thumb-sized scuff on the rim. The scuff is shaped like a little egg.")}
           (dfor fact [air counter rack bay] fact.id (indoors fact))
           (dfor fact features fact.id (fixture fact)))
        exits (dfor fact rooms fact.id
                (tuple (gfor id (village.adjacent fact.id) :if (in id room-ids) id)))
        actions {"ask-paddle" 1 "ask-wait" 1 "ask-claim" 1 "keep-wheel" 1}
        predicates {}
        seed-rules #("(rule (ask ?person about the paddle) (ask-paddle ?person))"
                     "(rule (ask ?person where to wait) (ask-wait ?person))"
                     "(rule (ask ?person about the claim) (ask-claim ?person))"
                     "(rule (ask ?person to keep the wheel) (keep-wheel ?person))"))

  ;; The slip and repaired wheel belong to this episode. Village stock stays in place.
  (defn __init__ [self]
    (.__init__ (super) miller.id
      (| {salim.id bakehouse.id jules.id shed.id wheel rack.id slip "pack"}
         (dfor [id [location slot]] (.items placements) id location))))

  (defn scene-detail [self]
    (if (and (= self.location miller.id) (not self.history))
      self.opening
      (.scene-detail (super))))

  (defn before-travel [self destination]
    (when (in destination staff-rooms)
      (raise (RuleError (+ (self.name destination) " is for staff. Ask at the door.")))))

  (defn activities [self]
    (cond
      (= self.location bakehouse.id) (if (in "paddle-checked" self.story) [] [ask-paddle])
      (= self.location shed.id)
        (cond
          (not (in "waiting" self.story)) [ask-wait]
          (not (in "paddle-checked" self.story)) []
          (self.here? wheel) [take-wheel keep-wheel]
          True [ask-claim])
      True []))

  (defn toward-beat [self id]
    (when (and (not self.ending) (in id (. (get self.episodes "story") outcomes)))
      (cond
        (not (in "paddle-checked" self.story))
          (if (= self.location bakehouse.id) ask-paddle (self.go-toward bakehouse.id))
        (!= self.location shed.id) (self.go-toward shed.id)
        (not (in "waiting" self.story)) ask-wait
        (not (self.carried? slip)) (self.retrieve slip)
        (not (self.here? wheel)) ask-claim
        (= id "collected") take-wheel
        True keep-wheel)))

  (defn finish-command [self] (self.toward-beat "collected"))

  (defn take [self item]
    (when (in item placements)
      (self.require-access item)
      (raise (RuleError "That belongs here. Leave it where it is.")))
    (.take (super) item)
    (when (= item wheel)
      (setv self.ending "collected" self.resolution self.ending)
      (self.note self.ending (+ kit.name " took the repaired wheel to bring home to " parent-name "."))
      (self.tell (+ "You slip your fingers through the spokes. " jules-first
                    " shakes his head once. “By the rim. If you hold it there, you can roll it a bit when your arm gets tired.”"))
      (self.tell (+ "You change hands, and the wheel settles against your leg instead of pulling on your wrist. "
                    parent-name " can show you where it goes when you get home. As you get ready to leave, you turn the "
                    "scuff toward you, so you'll see it every time the wheel comes round."))))

  (defn ask-about-paddle [self person]
    (when (!= person salim.id) (raise (RuleError "Ask at the bakehouse about its paddle.")))
    (self.note "paddle-checked" "Salim explained why the bakehouse paddle was on the hook and gave you the cycle shed's address.")
    (self.tell "“Is that oval on the hook for me?” you ask. You remember too late that you haven't shown Salim the paper.")
    (self.tell (+ salim.name " brings the " (paddle.attribute "base" context)
                " paddle around on its hook so the light catches it. “This goes up when the orders are ready. "
                "If I turned it for everyone who brought me a bit of paper, we'd run out of bread by ten.” "
                "He bends to see your scrap. “That's a mark on a wheel. Try " (get shed.fields "address") ".”"))
    (self.tell "You fold the paper along its old crease. For the first time you wonder if the oval is supposed to be small."))

  (defn ask-where-to-wait [self person]
    (when (!= person jules.id) (raise (RuleError (+ "Ask " jules-first " at the door."))))
    (self.note "waiting" (+ jules-first " asked you to wait clear of the workshop floor."))
    (self.tell "“Can I wait by the pump?” You put the toe of one shoe on the workshop floor.")
    (self.tell (+ "“Better here,” " jules-first " says, pointing to a clean strip of pavement beside the door. "
                  "“When a tire goes down at " air.name ", people back away from it without looking. "
                  "And I need a clear run through to " bay.name ".” You draw your toe back. "
                  "He sets the other wheel down flat, and the ringing from the spokes stops.")))

  (defn check-claim [self person]
    (when (not (and (shed.allowed? "manage" person) (token.allowed? "take" person)))
      (raise (RuleError (+ "Ask " jules-first " to check the claim."))))
    (when (not (in "paddle-checked" self.story))
      (raise (RuleError (+ jules-first " asks, “Is that slip for the bakehouse or are you picking up a wheel?”"))))
    (when (not (in "waiting" self.story))
      (raise (RuleError (+ jules-first " asks you to check where to wait first."))))
    (when (not (self.carried? slip))
      (raise (RuleError "Bring the claim slip so you can check the drawing together.")))
    (when (!= (get self.positions wheel) rack.id)
      (raise (RuleError (+ jules-first " says, “I've already brought it out for you.”"))))
    (self.tell (+ "“It's " parent-name "’s,” you say. A breath of wind almost takes the scrap as you unfold it. "
                  "You put your thumb on the corner. “I think the drawing is smaller than a wheel.”"))
    (self.tell (+ "“Much smaller.” " jules-first " checks the " (token.attribute "base" context)
                  " claim token at the " counter.name ", then lifts a wheel off the peg at the " rack.name ". "
                  "He turns the rim a fraction and points to a dull mark beside the valve. "
                  "“There it is. She put that scuff on it getting too close to a curb.”"))
    (setv (get self.positions wheel) shed.id)
    (self.note "wheel-ready" (+ jules-first " verified the claim and brought the repaired wheel to the door."))
    (self.tell (+ "He rests the wheel by the door. “You can take it to her. Or leave it with me and bring the bike tomorrow. "
                  "It's easier to line up the brake with both wheels on the ground.” You look at the valve. "
                  "At home you'd have the whole evening to ask " parent-name " how it fits. "
                  "Tomorrow you could see how a mechanic does it.")))

  (defn leave-for-fitting [self person]
    (when (not (and (= person jules.id) (shed.allowed? "manage" person)))
      (raise (RuleError (+ "Leave the wheel with " jules-first " if you want it fitted."))))
    (when (!= (get self.positions wheel) shed.id)
      (raise (RuleError "Ask about the claim and wait for the wheel first.")))
    (setv (get self.positions wheel) person self.ending "held-for-fitting" self.resolution self.ending)
    (self.note self.ending (+ jules.name " took custody of the wheel for fitting tomorrow."))
    (self.tell (+ "“Could you keep it here until we bring the bike?” you ask. “I'd like to see how you do the brake.” "
                  jules-first " takes the wheel in both hands. “Then you can turn the pedals while I watch the rim. "
                  "I always need someone at the other end of a job like that.”"))
    (self.tell (+ "You start to tuck the slip away. “I'll bring " parent-name " the empty paper,” you say, "
                  "and you find you can already explain what the oval was for. Now that you know what it shows, "
                  "you think you could draw the whole wheel around it on your way home.")))

  (defn scene-action [self verb person target]
    (self.require-access person)
    (cond
      (= verb "ask-paddle") (self.ask-about-paddle person)
      (= verb "ask-wait") (self.ask-where-to-wait person)
      (= verb "ask-claim") (self.check-claim person)
      (= verb "keep-wheel") (self.leave-for-fitting person)
      True (.scene-action (super) verb person target)))

  (defn questions [self]
    (+ (.questions (super)) ["Where is the wheel?" "Who has the wheel?"]))

  (defn query [self command]
    (when (in command #("where is the wheel" "where is the repaired wheel"
                        "where is nora's wheel" "who has the wheel"))
      (setv position (get self.positions wheel))
      (cond
        (self.carried? wheel) "You're carrying the repaired wheel."
        (= position jules.id) (+ jules.name " has the repaired wheel for fitting tomorrow.")
        (= position shed.id) "The repaired wheel is by the cycle shed door."
        (and (= position rack.id) (in "waiting" self.story)) (+ "The wheel is still on the " rack.name ".")
        True "Ask at the cycle shed first."))))

(defn story-session []
  (setv session (AdventureSession (CycleClaim)))
  (session.world.start-episode "story")
  session)

(defn verify []
  (for [[command ending location answer] [[take-wheel "collected" "pack" "carrying the repaired wheel"]
                                           [keep-wheel "held-for-fitting" jules.id "has the repaired wheel for fitting"]]]
    (setv session (story-session))
    (defn turn [command expected]
      (setv reply (session.turn command))
      (assert (in expected reply) #(command expected reply)))
    (turn "Where is the wheel?" "Ask at the cycle shed")
    (turn "What am I carrying?" "claim slip")
    (turn (+ "Go to " (get bakehouse.fields "address") ".") (get bakehouse.fields "address"))
    (turn "Examine the paddle." (paddle.attribute "base" context))
    (turn "Take the paddle." "belongs here")
    (turn ask-paddle "a mark on a wheel")
    (turn "Go to Miller Row." "Miller Row")
    (turn "Go to Brook Turn." (brook.attribute "sign" context))
    (turn (+ "Go to " (get shed.fields "address") ".") (get shed.fields "address"))
    (turn "Look" jules.name)
    (for [room [air counter rack bay]]
      (turn (+ "Go to " room.name ".") "is for staff"))
    (turn ask-claim "where to wait first")
    (turn ask-wait "Better here")
    (turn "Where is the wheel?" rack.name)
    (turn "Take the wheel." "out of reach")
    (turn "Drop the claim slip." "set down")
    (turn ask-claim "Bring the claim slip")
    (turn "Take the claim slip." "pick up")
    (assert (= (get session.world.positions wheel) rack.id))
    (turn ask-claim "rests the wheel by the door")
    (assert (= (get session.world.positions wheel) shed.id))
    (turn "Where is Nora's wheel?" "by the cycle shed door")
    (turn command (if (= ending "collected") "By the rim" "turn the pedals"))
    (turn "Who has the wheel?" answer)
    (assert (= session.world.ending ending))
    (assert (= (get session.world.positions wheel) location))
    (for [[id [place slot]] (.items placements)]
      (assert (= (get session.world.positions id) place))))
  (setv sampled (list (playthroughs {"the-cycle-claim" CycleClaim} 24 20261202 :premise "story")))
  (assert (all (gfor row sampled (get row "ending"))))
  (assert (= (set (gfor row sampled (get row "ending"))) #{"collected" "held-for-fitting"}))
  (print "Checkpoint 004 passed both custody paths and 24 state-driven samples."))

(when (= __name__ "__main__")
  (if (in "--play" sys.argv) (play (story-session) False) (verify)))
