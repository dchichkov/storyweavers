"The Spare Cardboard. An Alderbank adventure about building a place a cat will use."

(import sys)
(import random [Random])
(import storylisps.__main__ [play])
(import storylisps.adventures.runtime [Adventure AdventureSession Entity Episode])
(import storylisps.adventures.sampling [sample-one])
(import storylisps.rules [RuleError])
(import storylisps.village.catalog [Village])

(setv village (Village)
      context "autumn-afternoon"
      mina (village.fact "mina-dari")
      salim (village.one mina.id "parent")
      home (village.one mina.id "home")
      close (village.one home.id "street")
      pebble (village.fact "alderbank-pebble")
      mara (village.one pebble.id "owner")
      neighbor (village.one pebble.id "home")
      row (village.one neighbor.id "street")
      [mat square bottle tin rope notebook gloves satchel brush]
        (lfor id #("six-alder-close-doormat" "salim-dari-square" "salim-dari-water-bottle"
                    "salim-dari-pocket-tin" "mina-dari-jump-rope" "mina-dari-notebook"
                    "mina-dari-gloves" "mina-dari-satchel" "alderbank-pebble-brush")
          (village.fact id))
      possessions [mat square bottle tin rope notebook gloves satchel brush]
      by-id (dfor item possessions item.id item)
      front-room "mara-front-room"
      cardboard "spare-cardboard"
      window-spot "window-mat"
      bench-spot "bench-gap"
      sites [home close row neighbor]
      approaches (dfor site sites site.id
        (tuple (gfor id (village.adjacent site.id)
                  :if (any (gfor other sites (= other.id id))) id)))
      choices
        {window-spot {"tool" rope.id "shape" "a low den" "rest" "inside the den by the window"
                      "size" "the distance between the flowerpot and the window frame"
                      "ending" "window-den"}
         bench-spot {"tool" square.id "shape" "a folding screen" "rest" "behind the screen under the bench"
                      "size" "the corner made by the bench leg and the wall"
                      "ending" "bench-screen"}}
      opening
        (+ "You are Mina Dari. Your notebook lies open on the doorstep at a half-drawn house for a cat. "
           "The front door takes up most of the page. Your father peers over your shoulder while he "
           "brushes a leaf off the " (mat.attribute "hue" context) " doormat. You can just see Mara up by the bend. "
           "She's standing under her eaves with a tea towel full of fur. She catches your eye and waves it. "
           "Salim looks at your drawing again. “There’s a piece of cardboard left from the parcel. "
           "Want to see whether a real cat would live in the house you drew?”"))

(assert (and (= (mat.one "owner") home.id) (not (get mat.fields "portable"))))
(assert (= (brush.one "used-with") pebble.id))
(assert (= (village.initial-placement brush.id) #(neighbor.id "hook")))
(assert (= (get square.fields "use") "mark"))
(assert (= (get notebook.fields "use") "record"))
(assert (in close.id (get approaches home.id)))
(assert (in row.id (get approaches close.id)))
(assert (in neighbor.id (get approaches row.id)))

(defn scene-mark [item aliases]
  (Entity (if (get item.fields "portable") "item" "feature") item.name aliases
    (+ item.name " is " (item.attribute "hue" context) ". It's made partly of "
       (item.attribute "base" context) ".")))

(defclass SpareCardboard [Adventure]
  (setv title "The Spare Cardboard"
        classic-goal "Find a quiet resting place for Pebble and build it from the spare cardboard."
        classic-finish "Pebble tried the shelter you built."
        help "Ask Salim about the cardboard, then ask Mara about Pebble. Take your notebook so you can measure a spot and draw a plan. Ask WHAT CAN I DO? for ideas."
        entities
          {home.id (Entity "room" home.name #("mina's house" "dari house") opening)
           close.id (Entity "room" close.name #()
             "The wet leaves have worked themselves into the seams of the pavement. Somebody has drawn a hopscotch grid that runs straight into a puddle. Miller Row is just past the bend.")
           row.id (Entity "room" row.name #()
             (+ "On Miller Row the " (row.attribute "verge" context)
                " verge makes a dry stripe along the footpath. A flour sack hangs over the rail at number 21 to air. Mara folds her tea towel into a smaller and smaller square."))
           neighbor.id (Entity "room" neighbor.name #("mara's doorstep" "mara's house")
             "A little bell rings inside when Mara opens the door a crack. The hallway smells like toast. She's holding the towel low, ready to block the gap if Pebble tries to go past.")
           front-room (Entity "room" "Mara's front room" #("front room")
             "The kettle clicks off in the next room. Under the bench, two brown eyes blink in the shadow. There’s a warm patch of light on the mat under the window and an empty space between the bench leg and the wall.")
           mara.id (Entity "person" mara.name #("mara")
             "Mara has flour in one cuff. She waits until Pebble takes a step before taking a step herself.")
           salim.id (Entity "person" salim.name #("salim" "dad")
             "Your father rests his hand on the parcel flap as though the cardboard might get up and leave on its own.")
           pebble.id (Entity "animal" pebble.name #("pebble" "cat")
             (+ "Pebble is a " (str (get pebble.fields "age")) "-year-old " (get pebble.fields "species")
                " with a " (pebble.attribute "back" context) " back and a " (pebble.attribute "front" context)
                " chest. One ear swivels toward the sound of your coat brushing the wall."))
           cardboard (Entity "item" "the cardboard" #("card" "box")
             "It's the side of a parcel box, a little bowed from being left under a stack of papers. One crease is almost exactly where a fold ought to be.")
           window-spot (Entity "feature" "the window mat" #("window" "mat by the window")
             "The window mat is broad enough for Pebble to turn around on. The sun reaches the back corner, but the front of the mat is as open as a stage.")
           bench-spot (Entity "feature" "the bench gap" #("bench" "under the bench")
             "The gap is dark and shallow, with a sharp turn by the bench leg. You could screen off the end that faces the doorway and leave the other end open.")
           mat.id (scene-mark mat #("doormat"))
           square.id (scene-mark square #("square"))
           bottle.id (scene-mark bottle #("bottle" "water bottle"))
           tin.id (scene-mark tin #("tin" "pocket tin"))
           rope.id (scene-mark rope #("rope" "jump rope"))
           notebook.id (scene-mark notebook #("notebook"))
           gloves.id (scene-mark gloves #("gloves"))
           satchel.id (scene-mark satchel #("satchel"))
           brush.id (scene-mark brush #("brush" "cat brush"))}
        exits (| approaches {neighbor.id (+ (get approaches neighbor.id) #(front-room))
                             front-room #(neighbor.id)})
        episodes {"story" (Episode title home.id opening classic-goal
                           {"window-den" #("window-den" "")
                            "bench-screen" #("bench-screen" "")})}
        actions {"offer-cardboard" 1 "ask-to-lend" 1 "ask-about-pebble" 1
                 "measure-with" 2 "fold-for" 1 "call-over" 1 "return-square" 1}
        predicates {}
        seed-rules #("(rule (ask ?person about the cardboard) (offer-cardboard ?person))"
                     "(rule (ask ?person for the square) (ask-to-lend ?person))"
                     "(rule (ask ?person about pebble) (ask-about-pebble ?person))"
                     "(rule (measure ?spot with ?tool) (measure-with ?spot ?tool))"
                     "(rule (fold the cardboard for ?spot) (fold-for ?spot))"
                     "(rule (call ?pet over) (call-over ?pet))"
                     "(rule (return the square to ?person) (return-square ?person))"))

  (defn __init__ [self]
    (setv items (dfor item possessions item.id (get (village.initial-placement item.id) 0)))
    ;; The brush is just inside its canonical building, on the hook in the front room.
    (setv (get items brush.id) front-room)
    (.__init__ (super) home.id
      (| items {salim.id home.id mara.id neighbor.id pebble.id front-room
                window-spot front-room bench-spot front-room}))
    (setv self.plan None self.shape None self.loaned-square False))

  (defn before-travel [self room]
    (when (and (= room front-room) (not (in "mara-invited-you" self.story)))
      (raise (RuleError "Mara is watching the door. Ask her about Pebble from the step."))))

  (defn scene-detail [self]
    (cond
      (and (= self.location home.id) (in "pebble-settled" self.story))
        "At 6 Alder Close, Salim has his head halfway into the loose drawer. When he hears your shoes on the step, he puts it down and waits for you to tell him what happened."
      (and (= self.location neighbor.id) (in "mara-invited-you" self.story))
        "The bell is quiet on Mara’s step. A corner of the tea towel sticks out from under the door, where she wedged it to keep the door from swinging."
      (and (= self.location front-room) (in "pebble-settled" self.story))
        (+ "You can hear Mara put a spoon down in the next room. Pebble is "
           (get choices (get self.positions pebble.id) "rest") ".")
      True (.scene-detail (super))))

  (defn here? [self item]
    (or (.here? (super) item)
        (and (= self.location front-room)
             (in (.get self.positions item) choices))))

  (defn take [self item]
    (self.require-access item)
    (setv record (.get by-id item))
    (when (and record (not (or (record.allowed? "take" mina.id)
                                (and (= record.id square.id) self.loaned-square))))
      (raise (RuleError (if (get record.fields "portable")
                           (+ "Ask " (. (village.one record.id "owner") name) " before borrowing that.")
                           "The doormat belongs on the step."))))
    (when (and (= item cardboard) self.shape)
      (raise (RuleError "The shelter is set up. Give Pebble some time to decide whether to use it.")))
    (.take (super) item))

  (defn offer-cardboard [self person]
    (when (!= person salim.id) (raise (RuleError "Ask Salim about the parcel cardboard.")))
    (when (in "cardboard-offered" self.story) (raise (RuleError "Salim already set the cardboard out for you.")))
    (setv (get self.positions cardboard) self.location)
    (self.note "cardboard-offered" "Salim set the parcel cardboard out for you.")
    (self.tell "“Do you think Pebble would use my house?” you ask.")
    (self.tell (+ "Salim lifts the cardboard off his " (tin.attribute "hue" context)
                  " pocket tin and props it against the step. “The cat gets a vote. Take your notebook and "
                  "find out where Pebble likes to sit. Then draw something that fits.”"))
    (self.tell "He has a drink from his bottle. “Think small. This is all the cardboard we have.”"))

  (defn lend-square [self person]
    (when (or (!= person salim.id) (not (square.allowed? "lend" person)))
      (raise (RuleError "Only Salim can lend his square.")))
    (when self.loaned-square (raise (RuleError "Salim already lent you the square.")))
    (when (not (in "cardboard-offered" self.story)) (raise (RuleError "First tell Salim about the cardboard.")))
    (setv self.loaned-square True (get self.positions square.id) "pack")
    (self.note "square-borrowed" "Salim lent you the square to mark a corner.")
    (self.tell "Salim holds the square up by its short arm. “See this corner? If it fits both edges, the fold won’t wobble.”")
    (self.tell "You turn the tool once in your hand. “Can I keep it until I’ve tried the fold?”")
    (self.tell "“Yes. Bring it back before supper. I need it to mend the loose drawer.”"))

  (defn ask-about-pebble [self person]
    (when (!= person mara.id) (raise (RuleError "Pebble lives with Mara. Ask her at the door.")))
    (when (in "mara-invited-you" self.story) (raise (RuleError "Mara is waiting in the front room.")))
    (setv (get self.positions mara.id) front-room)
    (self.note "mara-invited-you" "Mara invited you in quietly and showed you two resting places.")
    (self.tell (+ "“I thought I might make Pebble a house,” you say. "
                  (if (self.carried? cardboard)
                    "The cardboard is almost as tall as the doorway looks wide."
                    "You hold your hands apart to show her the size.")))
    (self.tell "Mara looks over one shoulder. “The kettle surprised Pebble. I keep trying to brush out that bit of leaf, but today I think the brush can stay on its hook.”")
    (self.tell "“Can I come in and see?”")
    (self.tell "“Come in sideways so we don’t bump the bell. The window mat gets warm, and under the bench is familiar. Let’s make one of those places feel like it belongs to Pebble.”"))

  (defn measure [self place tool]
    (setv choice (.get choices place))
    (when (or (not choice) (not (self.carried? notebook.id)))
      (raise (RuleError "Bring your notebook so you can draw one of Pebble’s resting places.")))
    (when self.shape (raise (RuleError "The cardboard is already folded.")))
    (when (!= tool (get choice "tool"))
      (raise (RuleError "Try using the rope across the window mat or Salim’s square at the bench corner.")))
    (when (not (self.carried? tool))
      (raise (RuleError (+ "Bring " (self.name tool) " to measure that spot."))))
    (setv self.plan place)
    (self.note (+ "measured-" place) (+ "You drew " (get choice "size") " in your notebook."))
    (if (= place window-spot)
      (do
        (self.tell "You stretch the jump rope across the mat and pinch it where it reaches the flowerpot.")
        (self.tell "“That much space,” you tell Mara. She holds one end still while you draw a low roof in your notebook. You wind the rope back around your palm."))
      (do
        (self.tell "You try the square against the wall and the bench leg. It fits the wall on one side. On the other, there’s room to put your fingers through.")
        (self.tell "“That's the way out,” you say. Mara points to the gap in your drawing. “Keep that clear. Pebble will try the screen if there’s a second way out.”"))))

  (defn fold-cardboard [self place]
    (when (or (not (in place choices)) (!= self.plan place) (not (self.carried? cardboard)) self.shape)
      (raise (RuleError "Measure that spot in your notebook and bring the flat cardboard to it first.")))
    (setv self.shape (get choices place "shape") (get self.positions cardboard) place)
    (self.note "folded-cardboard" (+ "You folded the cardboard into " self.shape "."))
    (if (= place window-spot)
      (self.tell "Mara puts a palm on each side while you press the old crease. A low roof takes shape over the warm part of the mat. You leave the opening wide enough for Pebble to turn around and walk out.")
      (self.tell "You make two folds and ease the standing cardboard behind the bench leg. The end toward the front door disappears into shadow. A thin stripe of carpet stays open at the other end."))
    (self.tell "You take both hands away, slowly, as if balancing a house of cards. Nothing falls. Mara gives you a silent thumbs-up."))

  (defn finish-when-ready [self]
    (when (and (in (.get self.positions pebble.id) choices) (not self.loaned-square))
      (setv choice (get choices (get self.positions pebble.id))
            self.ending (get choice "ending")
            self.resolution self.ending)
      (self.note self.ending (+ "Pebble chose to rest " (get choice "rest") "."))))

  (defn call-pebble [self pet]
    (when (or (!= pet pebble.id) (not self.shape))
      (raise (RuleError "Give Pebble a place to try first. Then call gently.")))
    (when (in (.get self.positions pebble.id) choices) (raise (RuleError "Pebble is already settled.")))
    (setv place (get self.positions cardboard)
          (get self.positions pebble.id) place)
    (self.note "pebble-settled" (+ "Pebble chose to go " (get choices place "rest") "."))
    (self.tell "“Pebble?” You say the name softly, close to the floor.")
    (if (= place window-spot)
      (self.tell "Pebble sniffs the crease, tests the sunny patch with a paw, and settles where the roof casts a line across the mat. You can still see the tip of a gray tail.")
      (self.tell "Pebble slips behind the screen as though the gap had always been there. Two brown eyes become one, then none. From the doorway you could mistake the cardboard for part of the bench."))
    (when self.loaned-square (self.tell "Mara whispers, “That’s a yes. Go on and take the square back to your dad. I’ll keep the bell quiet.”"))
    (self.finish-when-ready))

  (defn return-square [self person]
    (when (or (!= person salim.id) (not self.loaned-square) (not (self.carried? square.id)))
      (raise (RuleError "Bring Salim the square he lent you.")))
    (setv self.loaned-square False (get self.positions square.id) home.id)
    (self.note "square-returned" "You returned Salim's square to 6 Alder Close.")
    (self.tell "“Did the fold fit?” Salim asks when you put the square back into his palm.")
    (self.tell (if (in "pebble-settled" self.story)
                   "“Ask Pebble,” you say. Then you remember the cat is asleep. “Ask me instead. Yes.”"
                   "“The fold is drawn,” you say. “Now I have to see what Pebble makes of it.”"))
    (self.finish-when-ready))

  (defn scene-action [self verb item target]
    (self.require-access item)
    (cond
      (= verb "offer-cardboard") (self.offer-cardboard item)
      (= verb "ask-to-lend") (self.lend-square item)
      (= verb "ask-about-pebble") (self.ask-about-pebble item)
      (= verb "measure-with") (self.measure item target)
      (= verb "fold-for") (self.fold-cardboard item)
      (= verb "call-over") (self.call-pebble item)
      (= verb "return-square") (self.return-square item)
      True (.scene-action (super) verb item target)))

  (defn activities [self]
    (cond
      (= self.location home.id)
      (+ (if (in "cardboard-offered" self.story)
           (lfor item [cardboard notebook.id rope.id] :if (self.here? item) (self.command "take" item))
           ["Ask Salim about the cardboard."])
         (if self.loaned-square
           (if (self.carried? square.id) ["Return the square to Salim."] [])
           (if (and (not self.shape) (in "cardboard-offered" self.story)) ["Ask Salim for the square."] [])))
      (and (= self.location neighbor.id) (not (in "mara-invited-you" self.story))) ["Ask Mara about Pebble."]
      (= self.location front-room)
      (cond
        (in "pebble-settled" self.story) []
        self.shape ["Call Pebble over."]
        True (+ (lfor [spot choice] (.items choices)
                   :if (and (self.carried? notebook.id) (self.carried? (get choice "tool")) (!= self.plan spot))
                   (+ "Measure " (self.name spot) " with the "
                      (if (= spot window-spot) "jump rope" "square") "."))
                (if (and self.plan (self.carried? cardboard))
                  [(+ "Fold the cardboard for " (self.name self.plan) ".")] [])))
      True []))

  (defn toward-beat [self goal]
    (setv spot (if (= goal "window-den") window-spot bench-spot))
    (cond
      (in "pebble-settled" self.story)
        (or (self.go-toward home.id) "Return the square to Salim.")
      (not (in "cardboard-offered" self.story))
        (or (self.go-toward home.id) "Ask Salim about the cardboard.")
      (and (not self.shape) (not (self.carried? cardboard))) (self.retrieve cardboard)
      (not (self.carried? notebook.id)) (self.retrieve notebook.id)
      (and (= spot window-spot) (not (self.carried? rope.id))) (self.retrieve rope.id)
      (and (= spot bench-spot) (not self.loaned-square))
        (or (self.go-toward home.id) "Ask Salim for the square.")
      (not (in "mara-invited-you" self.story))
        (or (self.go-toward neighbor.id) "Ask Mara about Pebble.")
      (!= self.location front-room) (self.go-toward front-room)
      (!= self.plan spot) (if (= spot window-spot)
        "Measure the window mat with the jump rope." "Measure the bench gap with the square.")
      (not self.shape) (+ "Fold the cardboard for " (self.name spot) ".")
      True "Call Pebble over."))

  (defn finish-command [self] None)

  (defn questions [self]
    (+ (.questions (super))
       (if (self.accessible? notebook.id) ["What is in the notebook?"] [])
       (if (in front-room self.visited) ["Where is Pebble?" "What shape is the cardboard?"] [])
       (if (in "square-borrowed" self.story) ["Who has the square?"] [])))

  (defn query [self command]
    (cond
      (= command "what is in the notebook")
        (cond
          (not (self.accessible? notebook.id)) "Get your notebook first."
          self.plan (+ "You drew " (get choices self.plan "size") ".")
          True "There's a drawing of a house with a very big front door.")
      (= command "where is pebble")
        (cond
          (not (in front-room self.visited)) "Ask Mara at the door."
          (in (.get self.positions pebble.id) choices) (+ "Pebble is " (get choices (get self.positions pebble.id) "rest") ".")
          True "Pebble is under the bench. There's no shelter there yet.")
      (= command "what shape is the cardboard")
        (if self.shape (+ "The cardboard is " self.shape ".") "The cardboard is still flat.")
      (= command "who has the square")
        (cond
          (self.carried? square.id) "You have Salim's square."
          (and self.loaned-square (= (.get self.positions square.id) home.id)) "The square is on the doorstep. It is still on loan."
          (= (.get self.positions square.id) home.id) (+ "The square is at " home.name " with Salim.")
          True (+ "The square is at " (self.name (get self.positions square.id)) ".")))))

(defn verify-route [bench]
  (setv session (AdventureSession (SpareCardboard))
        spot (if bench bench-spot window-spot))
  (defn turn [command expected]
    (setv reply (session.turn command))
    (assert (in expected reply) #(command expected reply))
    (print (+ "> " command "\n" reply "\n")))
  (print (if bench "## Give Pebble a screen under the bench" "## Build a den on the window mat"))
  (print (+ (session.look) "\n"))
  (turn "Take the doormat." "belongs on the step")
  (turn "Take the water bottle." salim.name)
  (turn "Ask Salim about the cardboard." "The cat gets a vote")
  (turn "Take the cardboard." "pick up")
  (turn "Take my notebook." "pick up")
  (turn "What is in the notebook?" "very big front door")
  (if bench
    (do (turn "Ask Salim for the square." "the fold won’t wobble")
        (turn "Who has the square?" "You have"))
    (turn "Take my jump rope." "pick up"))
  (turn "Go to Alder Close." "hopscotch")
  (turn "Go to Miller Row." "flour sack")
  (turn (+ "Go to " neighbor.name ".") "little bell")
  (turn "Go to the front room." "Ask her about Pebble")
  (turn "Ask Mara about Pebble." "brush can stay on its hook")
  (turn "Go to the front room." "kettle clicks off")
  (turn "Examine Pebble." (get pebble.fields "species"))
  (turn "Where is Pebble?" "no shelter")
  (turn (+ "Fold the cardboard for " (session.world.name spot) ".") "Measure that spot")
  (turn (if bench "Measure the bench gap with the square." "Measure the window mat with the jump rope.")
        (if bench "second way out" "low roof in your notebook"))
  (turn "What is in the notebook?" (get choices spot "size"))
  (turn (+ "Fold the cardboard for " (session.world.name spot) ".") "Nothing falls")
  (turn "What shape is the cardboard?" (get choices spot "shape"))
  (turn "Call Pebble over." (if bench "Two brown eyes become one" "sunny patch"))
  (turn "Where is Pebble?" (get choices spot "rest"))
  (assert (= (get session.world.positions cardboard) (get session.world.positions pebble.id) spot))
  (when bench
    (assert (not session.world.ending))
    (turn (+ "Go to " neighbor.name ".") "bell is quiet")
    (turn "Go to Miller Row." "flour sack")
    (turn "Go to Alder Close." "hopscotch")
    (turn (+ "Go to " home.name ".") "loose drawer")
    (turn "Return the square to Salim." "Ask Pebble"))
  (turn "Who has the square?" home.name)
  (turn "What solved the problem?" (get choices spot "rest"))
  (assert (= session.world.ending (get choices spot "ending")))
  (assert (= (get session.world.positions square.id) home.id)))

(defn verify []
  (verify-route False)
  (verify-route True)
  (setv samples (lfor seed (range 16) (sample-one SpareCardboard (Random seed) None "story")))
  (assert (= (set (map (fn [sample] (get sample "ending")) samples)) #{"window-den" "bench-screen"}))
  (print "Checkpoint 011 passed. Both routes were also reached by the Adventure sampler."))

(when (= __name__ "__main__")
  (if (in "--play" sys.argv)
    (play (AdventureSession (SpareCardboard)) False)
    (verify)))
