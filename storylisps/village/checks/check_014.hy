"One Quiet Afternoon, a Storylisps village adventure."

(import random sys)
(import collections [Counter])
(import storylisps.__main__ [play])
(import storylisps.adventures.runtime [Adventure AdventureSession Beat Entity Episode])
(import storylisps.adventures.sampling [sample-one])
(import storylisps.rules [RuleError])
(import storylisps.village.catalog [Village])

(setv village (Village)
      period "spring-afternoon"
      clove (village.fact "alderbank-clove")
      brush (village.fact "alderbank-clove-brush")
      ada-mat (village.fact "alderbank-25-wren-lane-doormat")
      dibber (village.fact "ada-firth-sowing-dibber")
      bag (village.fact "ada-firth-cloth-bag")
      hat (village.fact "ada-firth-rain-hat")
      keys (village.fact "ada-firth-key-ring")
      fern (village.fact "alderbank-fern")
      cup (village.fact "alderbank-fern-seed-cup")
      morgan-mat (village.fact "alderbank-27-alder-close-doormat")
      ada (village.one clove.id "owner")
      morgan (village.one fern.id "owner")
      ada-home (village.one ada.id "home")
      morgan-home (village.one morgan.id "home")
      wren (village.one ada-home.id "street")
      close (village.one morgan-home.id "street")
      rooms [ada-home wren close morgan-home]
      room-ids (set (gfor room rooms room.id))
      supplies [dibber bag hat keys]
      fixtures [ada-mat morgan-mat brush cup]
      gate "ada-side-gate"
      ledge "morgan-porch-ledge"
      board "ada-potting-board"
      tray "pea-tray"
      packet-count 6)

(for [[pet equipment kind use] [[clove brush "cat" "groom"] [fern cup "canary" "feed"]]]
  (assert (= (pet.attribute "species" period) kind))
  (assert (= (equipment.one "owner") (pet.one "owner")))
  (assert (= (.get equipment.fields "use") use))
  (assert (in equipment.id (pet.targets "equipment"))))
(for [[mat home] [[ada-mat ada-home] [morgan-mat morgan-home]]]
  (assert (= (get (village.initial-placement mat.id) 0) home.id))
  (assert (not (.get mat.fields "portable"))))
(for [[supply use] [[dibber "plant"] [bag "shop"] [hat "wear"] [keys "unlock"]]]
  (assert (and (= (supply.one "owner") ada.id) (supply.allowed? "take" ada.id)
               (= (get (village.initial-placement supply.id) 0) ada-home.id)
               (= (.get supply.fields "use") use))))
(assert (in morgan.id (ada.targets "neighbor")))

(defn kit-entity [object]
  (Entity "item" object.name
    (cond
      (= object.id dibber.id) #("dibber" "sowing dibber")
      (= object.id bag.id) #("bag" "cloth bag")
      (= object.id hat.id) #("hat" "rain hat")
      True #("keys" "key ring"))
    (cond
      (= object.id dibber.id)
        (+ "Your " (object.attribute "hue" period) " dibber is made of "
           (object.attribute "base" period) ". Your first finger joint makes a good depth mark.")
      (= object.id bag.id)
        (+ "The " (object.attribute "hue" period) " cloth is rubbed soft where the handles meet. Folded double, the bag makes a thick square.")
      (= object.id hat.id)
        (+ "You can flick the drops off the brim of the " (object.attribute "hue" period) " rain hat with a shake of your head.")
      True "Your key ring has the key to the side gate. You recognize the shallow notch near its tip.")))

(defclass OneQuietAfternoon [Adventure]
  (setv title "One Quiet Afternoon"
        classic-goal "Sow your six peas and agree with Morgan where the tray can stay while they finish their recording."
        classic-finish "The peas are planted and the afternoon stays quiet."
        opening (+ "You're Ada Firth. The paving outside " ada-home.name " is just beginning to dry, except where "
                   "the roof still lets go of a drop every few seconds. You've put a tray and six peas by the front step. "
                   "You meant to drag the old potting board across to Morgan's porch and work there under cover. "
                   "This morning they said something about needing quiet after lunch. You remember that now, with one hand already on the board.")
        help "Ask Morgan about the quiet at 27 Alder Close. You can sow behind your own side gate or ask to borrow their porch ledge. WHAT CAN I DO? lists the next steps."
        entities
        (| (dfor supply supplies supply.id (kit-entity supply))
           {ada-home.id (Entity "room" ada-home.name #()
               (+ "You stand outside " ada-home.name ". The " (ada-mat.attribute "base" period)
                  " mat holds the pale marks of last night's rain. Through the glass you see Clove in the warm stripe by the window."))
            wren.id (Entity "room" wren.name #()
               (+ "The paving on " wren.name " climbs just enough to draw a thread of water away from the houses."
                  " It carries a small yellow leaf uphill in the wind and down again in the runnel."))
            close.id (Entity "room" close.name #()
               (+ "On " close.name " the puddles get smaller the nearer you come to Morgan's place."
                  " Above the fence, a bird tries the first part of a tune and pauses."))
            morgan-home.id (Entity "room" morgan-home.name #()
               (+ "At " morgan-home.name " there is a sheltered ledge along the porch wall. The "
                  (morgan-mat.attribute "base" period) " mat is squared to the door."
                  " Morgan is holding a slip of paper at arm's length. From behind the glass Fern starts the tune again."))
            morgan.id (Entity "person" morgan.name #("morgan")
                (+ "Morgan has pulled the sleeves of their " (morgan.attribute "coat" period)
                   " coat down past their wrists. A little fold in their slip of paper marks where they lose their place."))
            clove.id (Entity "feature" clove.name #("cat")
                (+ "Clove is a " (clove.attribute "size" period) " " (clove.attribute "species" period)
                   " with a " (clove.attribute "back" period) " back. One pointed ear swivels toward the door."))
            fern.id (Entity "feature" fern.name #("canary")
                (+ "Fern is a " (fern.attribute "species" period)
                   ". The bird hops across the perch and tries the same few notes from the other end."))
            ada-mat.id (Entity "feature" ada-mat.name #()
                (+ "The " (ada-mat.attribute "base" period) " fibers are pale on top and still dark where two heels stood."))
            morgan-mat.id (Entity "feature" morgan-mat.name #()
                "The mat stops neatly before the ledge. There is room to set down a tray without leaving anything in the doorway.")
            brush.id (Entity "feature" brush.name #("brush" "clove brush")
                (+ "The " (brush.attribute "base" period) " brush hangs just inside the glass, where Ada keeps it for Clove."))
            cup.id (Entity "feature" cup.name #("seed cup")
                (+ "Through the glass you can see the " (cup.attribute "hue" period) " seed cup beside Fern's perch."))
            gate (Entity "feature" "the side gate" #("gate")
                   "It's your narrow gate off the front path. The latch moves freely if you take its weight with your other hand.")
            ledge (Entity "feature" "the porch ledge" #("ledge")
                    "A broad sill just at your elbow. The ends are covered by the eaves. The bare stone would rasp under a tray.")
            board (Entity "feature" "the potting board" #("board")
                    "An old board you usually brace across two steps to make a table. A rough end sticks down just enough to scrape.")
            tray (Entity "item" "the seed tray" #("tray" "pea tray")
                   "A shallow tray of soil with six peas in a fold of paper. One corner of the tray tends to click against stone.")})
        exits (dfor room rooms room.id
                (tuple (gfor id (village.adjacent room.id) :if (in id room-ids) id)))
        episodes {"story" (Episode title ada-home.id opening classic-goal
                            {"behind-the-gate" #("behind-the-gate" "")
                             "shared-ledge" #("shared-ledge" "")})}
        beats #((Beat "heard-morgan" "ask-quiet" morgan.id
                  (+ "“Were you hoping to have the porch free?” you ask. Morgan holds up their slip of paper. "
                     "“I've got to read the hall's new opening hours into a recording. I can start again when Fern sings. "
                     "What throws me is the sound the potting board makes when someone drags it across the slabs.” "
                     "They tap the ledge. “Keep that board at home for me? If you needed to work here, you could put a cloth under the little tray and use this instead.”")
                  "Morgan explained the recording and asked you to leave the noisy board at home."
                  :pattern "ask ?thing about the quiet")
                (Beat "borrowed-ledge" "ask-ledge" morgan.id
                  (+ "“Could the tray stay on your porch overnight?” you ask. "
                     "“If it's out of the way of the door, yes.” Morgan moves their paper to the dry end. "
                     "“I can look at the soil before breakfast. I check the fence posts for damp every morning anyway.”")
                  "Morgan agreed to keep the tray on the porch ledge and check it in the morning."
                  :after #("heard-morgan") :pattern "ask ?thing to borrow the ledge"))
        actions {"wear-hat" 1 "unlock-gate" 2 "lock-gate" 1 "pad-ledge" 1 "sow-peas" 1}
        predicates {}
        seed-rules #("(rule (wear ?item) (wear-hat ?item))"
                     "(rule (unlock ?thing with ?item) (unlock-gate ?thing ?item))"
                     "(rule (lock ?thing) (lock-gate ?thing))"
                     "(rule (pad ?thing with the bag) (pad-ledge ?thing))"
                     "(rule (sow the peas at ?thing) (sow-peas ?thing))"))

  (defn __init__ [self]
    (.__init__ (super) ada-home.id
      (| (dfor thing [#* supplies #* fixtures] thing.id (get (village.initial-placement thing.id) 0))
         {morgan.id morgan-home.id clove.id ada-home.id fern.id morgan-home.id
          gate ada-home.id ledge morgan-home.id board ada-home.id tray ada-home.id}))
    (setv self.gate-open False self.planted 0 self.tender None))

  (defn scene-detail [self]
    (if (and (= self.location ada-home.id) (not self.history))
      self.opening
      (.scene-detail (super))))

  (defn here? [self id]
    (setv position (.get self.positions id))
    (if (in position #(gate ledge))
      (= (get self.positions position) self.location)
      (.here? (super) id)))

  (defn take [self id]
    (when (and (> self.planted 0) (in id #(tray bag)) (in (.get self.positions id) #(gate ledge)))
      (raise (RuleError "Leave the planted tray and what supports it in place.")))
    (.take (super) id))

  (defn worn? [self id]
    (or (and (= id hat.id) (self.carried? id) (in "hat-on" self.story)) (.worn? (super) id)))

  (defn finish [self ending tender account]
    (setv self.ending ending self.resolution ending self.tender tender)
    (self.note ending account))

  (defn sow [self place]
    (when (not (in place #(gate ledge))) (raise (RuleError "Choose the side gate or the porch ledge.")))
    (when (not (in "heard-morgan" self.story)) (raise (RuleError "Talk with Morgan about the afternoon first.")))
    (when self.planted (raise (RuleError "You've sown all six peas.")))
    (when (not (and (self.carried? tray) (self.carried? dibber.id)))
      (raise (RuleError "Bring the tray and the dibber.")))
    (when (and (= place gate) (not self.gate-open)) (raise (RuleError "Unlock the side gate first.")))
    (when (and (= place ledge) (!= (.get self.positions bag.id) ledge))
      (raise (RuleError "Put the folded bag under the tray first, as you agreed with Morgan.")))
    (setv self.planted packet-count (get self.positions tray) place)
    (if (= place gate)
      (do
        (self.tell (+ "You work on the flat patch just inside the gate. With the dibber's handle held upright you press six holes, "
                      "lay one pea in each, and draw the soil in with two fingers. Clove purrs at the window. "
                      (if (self.worn? hat.id) "The last drops fall outside the brim of your hat."
                        "One last drop works its way down inside your collar.")))
        (self.tell "The tray can stay under your eaves now. The gate is still open."))
      (do
        (self.tell (+ "The tray settles on the folded cloth without a scrape. You set each pea down its own little hole. "
                      "Morgan stops reading for a moment when Fern reaches the end of the tune. Neither of you has to ask the other to stop."))
        (self.tell "“I can lift a corner and feel underneath before breakfast,” Morgan says, when they've stopped the recording. “Leave the tray right there. Your peas can have my best patch of morning light.”")
        (self.finish "shared-ledge" morgan.id "You sowed six peas on Morgan's padded ledge and Morgan offered to check the tray before breakfast."))))

  (defn scene-action [self verb item target]
    (self.require-access item)
    (cond
      (= verb "wear-hat")
        (do
          (when (!= item hat.id) (raise (RuleError "You have your own rain hat.")))
          (when (self.worn? item) (raise (RuleError "You're already wearing it.")))
          (setv (get self.positions item) "pack")
          (self.note "hat-on" "You put on your rain hat.")
          (self.tell "You pull the brim down. For a moment the only thing you can hear is one fat drop landing on it."))
      (= verb "unlock-gate")
        (do
          (when (not (and (= item gate) (= target keys.id) (self.carried? keys.id)))
            (raise (RuleError "Use your own key ring at the side gate.")))
          (when self.gate-open (raise (RuleError "The gate is already open.")))
          (setv self.gate-open True)
          (self.tell "You turn the key and lift the gate by its handle. The latch meets its plate without a click."))
      (= verb "lock-gate")
        (do
          (when (not (and (= item gate) self.gate-open (self.carried? keys.id)))
            (raise (RuleError "Use the key ring on the open side gate.")))
          (setv self.gate-open False)
          (self.tell "You lock the side gate and slip the keys into your pocket. From around the bend the only sound is a bird starting its next verse.")
          (when (= (.get self.positions tray) gate)
            (self.finish "behind-the-gate" ada.id "You sowed six peas behind your own gate and locked it. You can check your tray tomorrow.")))
      (= verb "pad-ledge")
        (do
          (when (!= item ledge) (raise (RuleError "Morgan offered the porch ledge.")))
          (when (not (in "borrowed-ledge" self.story)) (raise (RuleError "Ask Morgan if you can use the ledge.")))
          (when (not (self.carried? bag.id)) (raise (RuleError "Bring your cloth bag to pad the ledge.")))
          (setv (get self.positions bag.id) ledge)
          (self.tell "You flatten the cloth bag on the ledge. The loose corner just covers the spot where the tray would click. Morgan looks up and gives you a small nod."))
      (= verb "sow-peas") (self.sow item)
      True (.scene-action (super) verb item target)))

  (defn finish-command [self] None)

  (defn toward-beat [self goal]
    (cond
      self.ending None
      (not (in "heard-morgan" self.story)) (or (self.go-toward morgan-home.id) "Ask Morgan about the quiet.")
      (and (= goal "shared-ledge") (not (in "borrowed-ledge" self.story)))
        (or (self.go-toward morgan-home.id) "Ask Morgan to borrow the ledge.")
      self.planted (or (self.go-toward ada-home.id) "Lock the side gate.")
      (not (self.carried? tray)) (self.retrieve tray)
      (not (self.carried? dibber.id)) (self.retrieve dibber.id)
      (and (= goal "shared-ledge") (!= (get self.positions bag.id) ledge))
        (if (self.carried? bag.id)
          (or (self.go-toward morgan-home.id) "Pad the porch ledge with the bag.")
          (self.retrieve bag.id))
      (= goal "shared-ledge") (or (self.go-toward morgan-home.id) "Sow the peas at the porch ledge.")
      (not (self.worn? hat.id)) (or (self.go-toward (.get self.positions hat.id)) "Wear the rain hat.")
      (not (self.carried? keys.id)) (self.retrieve keys.id)
      (not self.gate-open) (or (self.go-toward ada-home.id) "Unlock the side gate with the key ring.")
      True (or (self.go-toward ada-home.id) "Sow the peas at the side gate.")))

  (defn activities [self]
    (+ (.activities (super))
       (if (= self.location ada-home.id)
         (+ (lfor item [tray dibber.id bag.id keys.id]
                  :if (and (self.here? item) (not self.planted)) (self.command "take" item))
            (if (and (self.accessible? hat.id) (not (self.worn? hat.id))) ["Wear the rain hat."] [])
            (cond
              (and self.gate-open self.planted) ["Lock the side gate."]
              (and self.gate-open (self.carried? tray) (self.carried? dibber.id)
                   (in "heard-morgan" self.story)) ["Sow the peas at the side gate."]
              (and (self.carried? keys.id) (not self.gate-open)) ["Unlock the side gate with the key ring."]
              True []))
         [])
       (if (= self.location morgan-home.id)
         (cond
           (and (in "borrowed-ledge" self.story) (self.carried? bag.id)) ["Pad the porch ledge with the bag."]
           (and (self.carried? tray) (self.carried? dibber.id)
                (= (get self.positions bag.id) ledge)) ["Sow the peas at the porch ledge."]
           True []) [])))

  (defn questions [self]
    (+ (.questions (super)) ["Where is the seed tray?" "Is the side gate locked?"]
       (if (in "heard-morgan" self.story) ["Why does Morgan need quiet?"] [])
       (if self.planted ["How many peas did I sow?" "Who will check the peas tomorrow?"] [])))

  (defn query [self command]
    (cond
      (= command "where is the seed tray")
        (describe-placement self tray)
      (= command "where is the cloth bag")
        (describe-placement self bag.id)
      (= command "where are the keys")
        (describe-placement self keys.id)
      (= command "is the side gate locked")
        (if self.gate-open "No. Your side gate is open." "Yes. Your side gate is locked.")
      (= command "is the porch ledge padded")
        (if (= (.get self.positions bag.id) ledge) "Yes. Your cloth bag is folded over the porch ledge." "No. The stone ledge is bare.")
      (= command "how many peas did i sow")
        (if self.planted (+ "You sowed " (str self.planted) " peas.") "You haven't sown any peas yet.")
      (= command "who will check the peas tomorrow")
        (cond (= self.tender ada.id) "You will check the tray in the morning."
              (= self.tender morgan.id) (+ morgan.name " will check the tray before breakfast.")
              True "You haven't agreed who will check the tray tomorrow.")
      (= command "why does morgan need quiet")
        (if (in "heard-morgan" self.story)
          "Morgan is recording the hall's new opening hours. A board scraping across the slabs would interrupt the recording."
          "Ask Morgan about the quiet at 27 Alder Close."))))

(defn describe-placement [world id]
  (setv position (get world.positions id)
        name (world.name id)
        subject (+ (.upper (cut name 0 1)) (cut name 1 None)))
  (cond
    (= position "pack") (+ "You're carrying " name ".")
    (= position gate) (+ subject " is just inside the side gate at " ada-home.name ".")
    (= position ledge) (+ subject " is on the porch ledge at " morgan-home.name ".")
    True (+ subject " is at " (world.name position) ".")))

(defn relay [session command expected]
  (setv reply (session.turn command))
  (assert (in expected reply) #(command expected reply))
  (print (+ "> " command "\n" reply "\n")))

(defn verify [outcome]
  (setv session (AdventureSession (OneQuietAfternoon)))
  (print (if (= outcome "shared-ledge") "## Sow on the shared ledge" "## Sow behind the gate"))
  (print "")
  (print (session.look))
  (print "")
  (relay session "Where is the seed tray?" ada-home.name)
  (relay session "Examine Clove." "cat")
  (relay session "Examine Clove's brush." "wood")
  (relay session "Examine the 25 Wren Lane doormat." "fibers")
  (relay session "Take the 25 Wren Lane doormat." "loose items")
  (relay session "Go to Wren Lane." wren.name)
  (relay session "Go to Alder Close." close.name)
  (relay session "Go to 27 Alder Close." morgan-home.name)
  (relay session "Examine Fern." "canary")
  (relay session "Examine Fern's seed cup." (cup.attribute "hue" period))
  (relay session "Examine the 27 Alder Close doormat." "room")
  (relay session "Ask Morgan to borrow the ledge." "something to discover")
  (relay session "Ask Morgan about the quiet." "new opening hours")
  (relay session "Why does Morgan need quiet?" "board scraping")
  (when (= outcome "shared-ledge")
    (relay session "Ask Morgan to borrow the ledge." "before breakfast")
    (relay session "Pad the porch ledge with the bag." "Bring your cloth bag"))
  (relay session "Go to Alder Close." close.name)
  (relay session "Go to Wren Lane." wren.name)
  (relay session "Go to 25 Wren Lane." ada-home.name)
  (relay session "Take the seed tray." "seed tray")
  (relay session "Take Ada's sowing dibber." "sowing dibber")
  (if (= outcome "shared-ledge")
    (do
      (relay session "Take Ada's cloth bag." "cloth bag")
      (relay session "Go to Wren Lane." wren.name)
      (relay session "Go to Alder Close." close.name)
      (relay session "Go to 27 Alder Close." morgan-home.name)
      (relay session "Sow the peas at the porch ledge." "folded bag")
      (relay session "Pad the porch ledge with the bag." "small nod")
      (relay session "Sow the peas at the porch ledge." "morning light")
      (relay session "Where is the cloth bag?" morgan-home.name)
      (relay session "Where are the keys?" ada-home.name)
      (relay session "Where is the seed tray?" morgan-home.name)
      (relay session "Who will check the peas tomorrow?" "Morgan Dill")
      (relay session "Is the porch ledge padded?" "Yes.")
      (assert (= (get session.world.positions tray) (get session.world.positions bag.id) ledge)))
    (do
      (relay session "Wear Ada's rain hat." "one fat drop")
      (relay session "Unlock the side gate with the key ring." "your own key ring")
      (relay session "Take Ada's key ring." "key ring")
      (relay session "Sow the peas at the side gate." "Unlock the side gate first")
      (relay session "Unlock the side gate with the key ring." "without a click")
      (relay session "Is the side gate locked?" "No.")
      (relay session "Sow the peas at the side gate." "six holes")
      (relay session "Lock the side gate." "into your pocket")
      (relay session "Where are the keys?" "carrying")
      (relay session "Where is the seed tray?" "just inside the side gate")
      (relay session "Who will check the peas tomorrow?" "You will check")
      (relay session "Is the porch ledge padded?" "No.")
      (assert (= (get session.world.positions tray) gate))))
  (relay session "How many peas did I sow?" "6 peas")
  (relay session "Is the side gate locked?" "Yes.")
  (relay session "What solved the problem?" "six peas")
  (assert (= session.world.planted packet-count))
  (assert (= session.world.ending outcome))
  (assert (not session.world.gate-open)))

(defn verify-sampling []
  (setv endings (Counter (gfor seed (range 32)
                          (get (sample-one OneQuietAfternoon (random.Random seed) None "story") "ending"))))
  (assert (= (set endings) #{"behind-the-gate" "shared-ledge"}))
  (assert (= (sum (.values endings)) 32))
  (print (dict endings)))

(when (= __name__ "__main__")
  (cond
    (in "--play" sys.argv) (play (AdventureSession (OneQuietAfternoon)) False)
    (in "--check-sampler" sys.argv) (verify-sampling)
    True (do (verify "behind-the-gate") (verify "shared-ledge"))))
