"Door to Door, a neighborhood errand backed by ten Alderbank facts."

(import sys)
(import storylisps.__main__ [play])
(import storylisps.adventures.runtime [Adventure AdventureSession Entity Episode])
(import storylisps.rules [RuleError])
(import storylisps.village.catalog [Village])

(setv village (Village)
      context "autumn-dusk"
      mara (village.fact "mara-venn")
      elin (village.fact "elin-venn")
      jules (village.fact "jules-penn")
      rafi (village.fact "rafi-penn")
      ada (village.fact "ada-firth")
      morgan (village.fact "morgan-dill")
      cast [mara elin jules rafi ada morgan]
      homes (dfor person cast person.id (village.one person.id "home"))
      approaches (dfor house (.values homes) house.id house)
      lanes (dfor house (.values approaches)
              :setv lane (village.one house.id "street") lane.id lane)
      places (| lanes approaches)
      note "latch-note"
      gate "garden-gate"
      leaf "caught-leaf"
      venn-home (get homes mara.id)
      recipient-home (get homes morgan.id)
      wrong-home (get homes jules.id))

(for [[parent child] [[mara elin] [jules rafi]]]
  (assert (= (child.one "parent") parent.id))
  (assert (in child.id (parent.targets "child")))
  (assert (= (. (get homes child.id) id) (. (get homes parent.id) id))))
(for [[left right] [[mara jules] [jules ada] [ada morgan]]]
  (assert (in right.id (left.targets "neighbor"))))
(for [person cast]
  (setv home (get homes person.id))
  (assert (in person.id (home.targets "residents")))
  (assert (= (get home.fields "access") "family")))
(assert (= (get morgan.fields "role") "carpenter"))

(defn given [person] (get (.split person.name) 0))

(defn address [house] (get house.fields "address"))

(defn scene-entity [record]
  (if (= record.kind "person")
    (Entity "person" record.name #((.lower (given record)))
      (+ record.name " is wearing a " (record.attribute "scarf" context) " scarf. "
        (cond
          (= record.id mara.id) "There is flour in the creases of her fingers."
          (= record.id elin.id) "She has carried a tray as far as the kitchen window. She watches the gate from the path."
          (= record.id jules.id) "He runs a rag over his thumb where a spot of bicycle grease keeps coming back."
          (= record.id rafi.id) "He is holding his coat together with one hand because he missed a button."
          (= record.id ada.id) "She is taking the dead leaves off a pot of mint, one at a time."
          True "They are folding shavings out of a square of newspaper.")))
    (Entity "room" record.name #()
      (if (= record.kind "building")
        (+ "You stop at the front path of " (address record) ". "
          (cond
            (= record.id venn-home.id) "Warm air comes through the kitchen vent. A wire cooling rack clatters just inside."
            (= record.id wrong-home.id) "A bicycle is propped against the garden wall. Someone has drawn a track around it in chalk."
            (= record.id (. (get homes ada.id) id)) "Glazed pots sit on the wall, close enough to brush your sleeve as you pass."
            True "A square of wood keeps the front door from swinging while Morgan stands on the path."))
        (+ "You are on " record.name ". The light is " (record.attribute "light" context) ". "
          (cond
            (= record.id "miller-row") "The windows are lit lower down the row. At number 21, someone pushes a tray away from a window."
            (= record.id "brook-turn") "The pavement turns before the houses do. For a while you can see two front doors and no numbers."
            (= record.id "wren-lane") "Leaves are gathering in the gutter at the crossing."
            True "The houses are set back just far enough for the last light to reach their windows."))))))

(defclass DoorToDoor [Adventure]
  (setv title "Door to Door"
        classic-goal "Help Mara get the latch working for tomorrow's bread swap. You can take her note to Morgan or check the gate with a neighbor's advice."
        classic-finish "Mara can get the trays out in the morning."
        help "Start by asking Mara about the note at 21 Miller Row. Walk along the streets and stop at addresses. Ask neighbors about the note or check the gate from the path."
        entities (| (dfor [id record] (.items places) id (scene-entity record))
                    (dfor person cast person.id (scene-entity person))
                    {note (Entity "item" "the note" #("latch note")
                            "Mara folded it twice. Morgan's first name is on the outside. The corner has a flour thumbprint.")
                     gate (Entity "feature" "the garden gate" #("gate" "latch")
                            "A little side gate lets the Venns bring trays around from the kitchen. The catch is on the path side.")
                     leaf (Entity "feature" "the curled leaf" #("leaf")
                            "A leaf the color of toast has rolled up around its own stem.")})
        exits (dfor id places id (tuple (gfor neighbor (village.adjacent id) :if (in neighbor places) neighbor)))
        episodes {"story" (Episode title (venn-home.one "street") (. (get entities (venn-home.one "street")) detail)
                            classic-goal {"cleared-tonight" #("cleared-tonight" "") "promised-morning" #("promised-morning" "")})}
        actions {"ask-about-note" 1 "deliver-note" 1 "enter-home" 1
                 "check-gate" 1 "ask-for-advice" 1 "clear-gate" 1 "report-gate" 1}
        predicates {}
        seed-rules #("(rule (ask ?person about the note) (ask-about-note ?person))"
                     "(rule (give the note to ?person) (deliver-note ?person))"
                     "(rule (enter ?place) (enter-home ?place))"
                     "(rule (check ?thing) (check-gate ?thing))"
                     "(rule (ask ?person about the latch) (ask-for-advice ?person))"
                     "(rule (clear ?thing) (clear-gate ?thing))"
                     "(rule (tell ?person the gate is fixed) (report-gate ?person))"))

  (defn __init__ [self]
    (.__init__ (super) (venn-home.one "street")
      (| (dfor person cast person.id (. (get homes person.id) id))
         {note mara.id gate venn-home.id leaf gate}))
    (setv self.check-time None self.stuck True))

  (defn finish-command [self] None)

  (defn toward-beat [self goal]
    (cond
      (not (self.carried? note)) (or (self.go-toward venn-home.id) "Ask Mara about the note.")
      (= goal "promised-morning") (or (self.go-toward recipient-home.id) "Give the note to Morgan.")
      (not (in "saw-leaf" self.story)) (or (self.go-toward venn-home.id) "Check the gate.")
      (not (in "heard-jules" self.story)) (or (self.go-toward wrong-home.id) "Ask Jules about the latch.")
      self.stuck (or (self.go-toward venn-home.id) "Clear the latch.")
      True (or (self.go-toward venn-home.id) "Tell Mara the gate is fixed.")))

  (defn activities [self]
    (+ (.activities (super))
       (lfor person cast :if (self.here? person.id)
           (+ "Ask " (given person) " about the note."))
       (cond
         (and (self.here? jules.id) (in "saw-leaf" self.story) (not (in "heard-jules" self.story)))
         ["Ask Jules about the latch."]
         (and (self.here? gate) self.stuck (self.carried? note))
         (cond (in "heard-jules" self.story) ["Clear the latch."]
               (in "saw-leaf" self.story) []
               True ["Check the gate."])
         (and (self.here? mara.id) (not self.stuck)) ["Tell Mara the gate is fixed."]
         (and (self.here? morgan.id) (self.carried? note)) ["Give the note to Morgan."]
         True [])))

  (defn exchange [self question speaker answer]
    (self.tell (+ "You say, \"" question "\""))
    (self.tell (+ (given speaker) " says, \"" answer "\"")))

  (defn ask-about-note [self person]
    (cond
      (= person mara.id)
      (if (= (get self.positions note) mara.id)
        (do
          (self.exchange "Is there anything I can do?" mara
            (+ "Tomorrow's bread swap starts at eight. Elin can't work that latch with both hands on a hot tray. Could you take this to "
               (given morgan) "? Or ask Jules what he thinks. You can check the catch from this side of the gate."))
          (setv (get self.positions note) "pack")
          (self.tell "Mara hands you the folded note."))
        (self.exchange "Is there anything else?" mara "Just make sure it reaches Morgan."))
      (= person elin.id)
      (self.exchange "Is Morgan on Brook Turn?" elin
        (+ "That's where " (given jules) " lives. Mum meant the carpenter. "
           "I tried the tray sideways. Two buns rolled right up against the edge, and I put it back before the others got any ideas."))
      (= person rafi.id)
      (self.exchange "Do you know where Morgan lives?" rafi
        (+ "Ask my dad, " (given (village.one rafi.id "parent")) ". He knows the house numbers. "
           "He showed me how to get a leaf off my bike bell without taking the bell apart."))
      (= person jules.id)
      (self.exchange "Have I got the right door?" jules
        (+ "This is " (address wrong-home) ". Try " (given ada)
           " over at " (address (get homes ada.id)) ". She knows Morgan's place, and she'll be out until she's finished with the mint."))
      (= person ada.id)
      (self.exchange "Can you tell me Morgan's address?" ada
        (+ "It's " (address recipient-home) ". Stand on the path and call. They've got shavings all over the hall and won't want to bring them out on your shoes."))
      (= person morgan.id)
      (self.exchange "Are you the carpenter?" morgan
        "That's me. Is that a note from Mara?")))

  (defn finish [self ending reason]
    (setv self.ending ending self.resolution ending)
    (self.note ending reason)
    (self.tell reason))

  (defn gate-action [self verb item]
    (if (= verb "ask-for-advice")
      (do
        (when (!= item jules.id) (raise (RuleError "Ask Jules about the catch. He works on small mechanisms.")))
        (when (not (in "saw-leaf" self.story))
          (raise (RuleError "Jules says, \"Check what's catching first. What does it sound like?\"")))
        (self.exchange "It sounds like paper tearing, and there's a curl of leaf under the catch." jules
          "Push the gate a hair toward the house to take its weight off the latch. That should let you slide the leaf out. Leave it where it is if the catch still feels tight.")
        (self.note "heard-jules" "Jules explained how to take the weight off the latch."))
      (do
        (when (!= item gate) (raise (RuleError "The work is at the garden gate.")))
        (when (not (self.carried? note)) (raise (RuleError "Ask Mara before you try the gate.")))
        (when (not self.stuck) (raise (RuleError "The catch is already clear.")))
        (if (= verb "check-gate")
          (do
            (self.tell "You take the weight of the gate gently. Something gives a dry little crackle. In the gap below the catch, a stem curves around like the handle of a cup.")
            (self.note "saw-leaf" "You found a rolled leaf caught under the latch."))
          (do
            (when (not (in "heard-jules" self.story))
              (raise (RuleError "The catch is tight. Ask Jules how to free it.")))
            (setv (get self.positions leaf) venn-home.id self.stuck False self.check-time "now")
            (self.tell "You press the gate inward with your shoulder and slide the stem free. The leaf lands by your shoe. The gate swings back with one clear click, and the latch holds.")
            (self.note "cleared" "You freed the trapped leaf and tested that the latch holds."))))))

  (defn scene-action [self verb item target]
    (when (= verb "enter-home")
      (if (and (in item approaches)
               (or (= item self.location) (in item (get self.exits self.location))))
        (raise (RuleError (+ (self.name item) " is a private home. Stay on the front path.")))
        (raise (RuleError "You aren't at that front door."))))
    (when (not (in verb #("ask-about-note" "deliver-note" "check-gate" "ask-for-advice" "clear-gate" "report-gate")))
      (return (.scene-action (super) verb item target)))
    (self.require-access item)
    (when (in verb #("check-gate" "ask-for-advice" "clear-gate"))
      (return (self.gate-action verb item)))
    (when (!= (self.kind item) "person") (raise (RuleError "Choose a person at the address.")))
    (cond
      (= verb "ask-about-note")
      (self.ask-about-note item)
      (= verb "report-gate")
      (do
        (when (or (!= item mara.id) self.stuck (not (self.carried? note)))
          (raise (RuleError "Bring Mara the note after the catch is clear.")))
        (self.exchange "It clicks again. I think we can leave Morgan to their supper." mara
          "Let me hear it. Oh, that's lovely. Elin, try with the empty tray first. Then come in for the buns that went a little wonky.")
        (setv (get self.positions note) mara.id)
        (self.finish "cleared-tonight" "Mara took the note back. The gate is working this evening."))
      True
      (do
        (when (not (self.carried? note)) (raise (RuleError "You haven't got the note with you.")))
        (when (not self.stuck) (raise (RuleError "The gate already works. Take the note back to Mara.")))
        (if (!= item morgan.id)
          (self.exchange "Could I leave this here?" (village.fact item)
            (+ "Better keep it with you. It's addressed to " (given morgan) "."))
          (do
            (self.exchange "Mara asked me to bring you this." morgan
              "I'll be there before eight. I know how those trays tip. Tell Elin I'll wait by the gate, so she's got somebody to hand the first batch to.")
            (setv (get self.positions note) morgan.id self.check-time "before eight")
            (self.finish "promised-morning" (+ morgan.name " accepted the note at "
                                     (address recipient-home) " and agreed to check the latch.")))))))

  (defn questions [self]
    (+ (.questions (super)) ["Who has the note?" "Is the gate stuck?" "When will someone check the gate?"]))

  (defn query [self command]
    (cond
      (in command #("who has the note" "where is the note"))
      (do
        (setv holder (get self.positions note))
        (cond
          (= holder "pack") "You're carrying the note."
          (in holder homes) (+ (self.name holder) " has the note at " (address (get homes holder)) ".")
          True (+ "The note is on the front path at " (self.name holder) ".")))
      (= command "is the gate stuck")
      (if self.stuck "Yes. The garden gate still sticks." "No. The gate closes with a clean click.")
      (= command "where is the leaf")
      (cond
        (= (get self.positions leaf) venn-home.id) "The leaf is on the path beside the garden gate."
        (in "saw-leaf" self.story) "The leaf is still caught beneath the latch."
        True "You haven't spotted a leaf in the gate.")
      (= command "when will someone check the gate")
      (cond
        (= self.check-time "now") "You checked it this evening."
        self.check-time (+ morgan.name " will check it " self.check-time " tomorrow.")
        True "No one has agreed on a time."))))

(defn check-turn [session command expected]
  (setv reply (session.turn command))
  (assert (in expected reply) #(command expected reply))
  (print (+ "> " command "\n" reply "\n")))

(defn verify-morning []
  (setv session (AdventureSession (DoorToDoor)))
  (defn turn [command expected] (check-turn session command expected))
  (print "Morgan offers to come before breakfast.\n")
  (turn "Who has the note?" "Mara Venn has the note")
  (turn "Go to 21 Miller Row." "front path")
  (turn "Enter 21 Miller Row." "private home")
  (turn "Ask Elin about the note." "Mum meant the carpenter")
  (turn "Ask Mara about the note." "hands you the folded note")
  (turn "When will someone check the gate?" "No one has agreed")
  (turn "Where is the note?" "You're carrying")
  (turn "Go to Miller Row." "Miller Row")
  (turn "Go to Brook Turn." "Brook Turn")
  (turn "Go to 23 Brook Turn." "front path")
  (turn "Ask Rafi about the note." "Ask my dad, Jules")
  (turn "Give the note to Jules." "Better keep it")
  (assert (= (get session.world.positions note) "pack"))
  (turn "Ask Jules about the note." "25 Wren Lane")
  (turn "Go to Brook Turn." "Brook Turn")
  (turn "Go to Wren Lane." "Wren Lane")
  (turn "Go to 25 Wren Lane." "front path")
  (turn "Examine Ada." (ada.attribute "scarf" context))
  (turn "Ask Ada about the note." "27 Alder Close")
  (turn "Go to Wren Lane." "Wren Lane")
  (turn "Go to Alder Close." "Alder Close")
  (turn "Go to 27 Alder Close." "front path")
  (turn "Give the note to Morgan." "agreed to check the latch")
  (assert (= (get session.world.positions note) morgan.id))
  (assert (= session.world.ending "promised-morning"))
  (assert session.world.stuck)
  (turn "Who has the note?" "Morgan Dill has the note at 27 Alder Close")
  (turn "Is the gate stuck?" "still sticks")
  (turn "When will someone check the gate?" "before eight tomorrow")
  (turn "What am I carrying?" "carrying nothing"))

(defn verify-evening []
  (setv session (AdventureSession (DoorToDoor)))
  (defn turn [command expected] (check-turn session command expected))
  (print "Jules helps you clear the gate that evening.\n")
  (turn "Go to 21 Miller Row." "kitchen vent")
  (turn "Check the gate." "Ask Mara")
  (turn "Ask Mara about the note." "Tomorrow's bread swap")
  (turn "Check the gate." "dry little crackle")
  (turn "Where is the leaf?" "still caught")
  (turn "Clear the latch." "Ask Jules")
  (turn "Is the gate stuck?" "still sticks")
  (turn "Go to Miller Row." "Miller Row")
  (turn "Go to Brook Turn." "Brook Turn")
  (turn "Go to 23 Brook Turn." "garden wall")
  (turn "Ask Rafi about the note." "off my bike bell")
  (turn "Ask Jules about the latch." "take its weight off")
  (turn "Go to Brook Turn." "Brook Turn")
  (turn "Go to Miller Row." "Miller Row")
  (turn "Go to 21 Miller Row." "kitchen vent")
  (turn "Clear the latch." "the latch holds")
  (turn "Where is the leaf?" "on the path")
  (turn "Is the gate stuck?" "clean click")
  (turn "Tell Mara the gate is fixed." "gate is working this evening")
  (assert (= (get session.world.positions note) mara.id))
  (assert (= (get session.world.positions leaf) venn-home.id))
  (assert (= session.world.ending "cleared-tonight"))
  (turn "Who has the note?" "Mara Venn has the note at 21 Miller Row")
  (turn "When will someone check the gate?" "checked it this evening")
  (turn "What am I carrying?" "carrying nothing"))

(defn verify []
  (verify-morning)
  (verify-evening)
  (print "Checkpoint 007 passed."))

(when (= __name__ "__main__")
  (if (= (cut sys.argv 1 None) ["--play"])
    (play (AdventureSession (DoorToDoor)) False)
    (verify)))
