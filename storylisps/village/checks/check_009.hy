"Soot's Supper, a Storylisps adventure about being trusted with two small jobs."

(import random sys)
(import storylisps.__main__ [play])
(import storylisps.adventures.runtime [Adventure AdventureSession Entity Episode])
(import storylisps.adventures.sampling [sample-one])
(import storylisps.rules [RuleError])
(import storylisps.village.catalog [Village])

(setv village (Village)
      context "autumn-dusk"
      soot (village.fact "alderbank-soot")
      bowl (village.one soot.id "equipment")
      home (village.one soot.id "home")
      nora (village.one soot.id "owner")
      kit (village.fact "kit-vale")
      mat (village.fact "four-wren-lane-doormat")
      ruler (village.fact "nora-vale-pocket-ruler")
      nora-gloves (village.fact "nora-vale-gloves")
      keys (village.fact "nora-vale-key-ring")
      hat (village.fact "nora-vale-rain-hat")
      beads (village.fact "kit-vale-tally-beads")
      notebook (village.fact "kit-vale-notebook")
      gloves (village.fact "kit-vale-gloves")
      lane (village.one home.id "street")
      hall (village.fact "alderbank-hall")
      ida (village.fact "ida-vale")
      rooms [home lane hall]
      room-ids (set (gfor room rooms room.id))
      objects [bowl mat ruler nora-gloves keys hat beads notebook gloves]
      local-items (dfor record objects record.id record)
      hay "fresh-hay"
      bin-id "hay-bin"
      lanterns "paper-lanterns"
      lantern-designs #("a fern" "a fish" "a moth" "a boat")
      food (soot.attribute "food" context)
      bead-count (get beads.fields "count")
      opening (+ "You are Kit, in the boot room at " (get home.fields "address")
                 ". Rain ticks against the back door. The wind lifts the corner of the "
                 (mat.attribute "hue" context) " mat, and Soot answers the sound with a squeak. On the bench, "
                 "your tally beads are laid out beside your notebook. Ida said you could count the "
                 "lanterns at the hall tonight. She has never asked you to do it without looking over your shoulder before."))

(assert (= (bowl.one "used-with") soot.id))
(assert (= (kit.one "home") home.id))
(assert (in nora.id (kit.targets "parent")))
(assert (in ida.id (kit.targets "grandparent")))
(assert (= (mat.one "owner") home.id))
(assert (not (get mat.fields "portable")))
(assert (all (gfor record objects (= (get (village.initial-placement record.id) 0) home.id))))
(assert (all (gfor record [ruler keys hat nora-gloves] (= (record.one "owner") nora.id))))
(assert (all (gfor record [beads notebook gloves] (= (record.one "owner") kit.id))))

(defn label [record kind detail [aliases #()]]
  (Entity kind record.name aliases detail))

(defn material [record]
  (record.attribute "base" context))

(defn color [record]
  (record.attribute "hue" context))

(defclass SootsSupper [Adventure]
  (setv title "Soot's Supper"
        classic-goal "See that Soot gets supper and make sure somebody does the lantern tally at the hall."
        classic-finish "Soot got supper, and the lantern tally had someone to do it."
        help "As Kit, ask Nora about supper. Check Soot's bowl before looking for the key ring. Once Soot has been fed, either take the tally to the hall or ask Nora to do it."
        entities
        {home.id (label home "room"
                    (+ "You are in the boot room at " (get home.fields "address")
                       ". Wet shoes make a little fan around the bench. You can hear the rain at the back door.")
                    #("home" "boot room"))
         lane.id (label lane "room"
                    (+ "On " lane.name " the light is " (lane.attribute "light" context)
                       ". You can tell which houses have lit their lamps because their puddles turn gold. "
                       "At the hall, someone is holding the door for a neighbor."))
         hall.id (label hall "room"
                    "Alderbank Hall smells of wet wool and old floor polish. Paper lanterns wait on the trestle table, with the candles still in their box. Ida has kept a space for your notebook."
                    #("hall"))
         nora.id (label nora "person"
                     (+ "Nora has her " (nora.attribute "coat" context)
                        " coat over one arm. With the other she tries the pockets of the coat she is already wearing.")
                     #("nora" "mum"))
         ida.id (label ida "person"
                    (+ "There is a pin on the lapel of Ida's " (ida.attribute "coat" context)
                       " coat. Her hands are busy keeping one corner of the tablecloth from slipping.")
                    #("ida"))
         soot.id (label soot "feature"
                     (+ "Soot is a guinea pig with a " (soot.attribute "coat" context)
                        " coat. At a sound near the bowl, two whiskers move first, then the entire nose.")
                     #("guinea pig"))
         bowl.id (label bowl "item"
                     (+ "The " (color bowl) " " (material bowl) " bowl sits in Soot's pen.") #("bowl" "hay bowl"))
         mat.id (label mat "feature"
                    (+ "The " (material mat) " mat is held flat by the bench. The rain has drawn a dark line along its edge.")
                    #("mat" "doormat"))
         ruler.id (label ruler "item"
                      (+ "The " (material ruler) " ruler is the short one Nora takes to the shops. It is thin enough to slide under the bench.")
                      #("ruler" "pocket ruler"))
         nora-gloves.id (label nora-gloves "item"
                           (+ "Nora's " (color nora-gloves) " " (material nora-gloves)
                              " gloves rest with her outdoor things. She always folds them palm to palm.")
                           #("noras gloves" "nora gloves"))
         keys.id (label keys "item"
                     (+ "The " (material keys) " ring rattles as soon as it touches the floor. The little key is the one Nora uses for the hay bin.")
                     #("keys" "key ring"))
         hat.id (label hat "item"
                    (+ "Nora's " (color hat) " rain hat is turned upside down on the bench, ready to grab by its brim.")
                    #("hat" "rain hat"))
         beads.id (label beads "item"
                      (+ "There are " (str bead-count) " " (material beads)
                         " beads on the cord. They each make the same click when you slide them past the knot.")
                      #("beads" "tally beads"))
         notebook.id (label notebook "item"
                         (+ "The " (color notebook) " notebook lies open at a clean page. You meant to write the tally big enough for Ida to read across the table.")
                         #("notebook"))
         gloves.id (label gloves "item"
                       (+ "These are your " (color gloves) " gloves. One cuff is folded back from the last time you tried to pull it on in a hurry.")
                       #("kit gloves" "my gloves" "gloves"))
         hay (Entity "feature" "the fresh hay" #("hay") "Dry stems from the top of the bin.")
         bin-id (Entity "feature" "the hay bin" #("bin") "A covered bin with a small lock keeps rain out of the fresh hay.")
         lanterns (Entity "feature" "the paper lanterns" #("lanterns")
                    (+ "Ida has turned the lanterns so you can see the pictures on their sides. There is "
                       (.join ", " (cut lantern-designs 0 -1)) " and " (get lantern-designs -1) "."))}
        exits (dfor room rooms room.id
                (tuple (gfor near (village.adjacent room.id) :if (in near room-ids) near)))
        episodes {"story" (Episode title home.id opening classic-goal
                             {"stayed-with-soot" #("stayed-with-soot" "Kit stays with Soot.")
                              "counted-at-hall" #("counted-at-hall" "Kit counts the lanterns with Ida.")})}
        actions {"ask-supper" 1 "check-supper" 1 "search-mat" 1 "ask-ruler" 1 "retrieve-keys" 1
                 "open-bin" 1 "feed-soot" 1 "delegate-feed" 1 "wear-gloves" 1
                 "leave-tally" 1 "count-lanterns" 1}
        predicates {}
        seed-rules #("(rule (ask ?person about supper) (ask-supper ?person))"
                     "(rule (check ?thing) (check-supper ?thing))"
                     "(rule (look under ?thing) (search-mat ?thing))"
                     "(rule (ask ?person for the ruler) (ask-ruler ?person))"
                     "(rule (fish the keys out with ?thing) (retrieve-keys ?thing))"
                     "(rule (ask ?person to open the hay bin) (open-bin ?person))"
                     "(rule (feed ?pet) (feed-soot ?pet))"
                     "(rule (ask ?person to feed soot) (delegate-feed ?person))"
                     "(rule (wear ?thing) (wear-gloves ?thing))"
                     "(rule (leave the tally to ?person) (leave-tally ?person))"
                     "(rule (count lanterns with ?person) (count-lanterns ?person))"))

  (defn __init__ [self]
    (.__init__ (super) home.id
      (| (dfor record objects record.id (get (village.initial-placement record.id) 0))
         {nora.id home.id soot.id home.id ida.id hall.id
          keys.id "bench-gap" bin-id home.id hay bin-id lanterns hall.id}))
    (setv self.feeder None self.recorded-count None))

  (defn scene-detail [self]
    (if (and (= self.location home.id) (not self.history)) opening (.scene-detail (super))))

  (defn bin-open? [self]
    (in "open" (.get self.marks bin-id #{})))

  (defn here? [self id]
    (if (= id hay)
      (or (and (self.bin-open?) (= (get self.positions hay) bin-id) (self.here? bin-id))
          (and (= (get self.positions hay) bowl.id) (self.here? bowl.id)))
      (.here? (super) id)))

  (defn worn? [self id]
    (in "worn" (.get self.marks id #{})))

  (defn description [self id]
    (cond
      (= id bowl.id)
      (+ (.description (super) id)
         (if self.feeder " Soot is working a mouthful of fresh hay down to one short stem."
             " There are a few dusty wisps in the bottom."))
      (= id notebook.id)
      (if (is self.recorded-count None)
        (.description (super) id)
        (+ "You wrote " (str self.recorded-count) " in large figures. Ida put a little tick next to it."))
      (and (= id nora.id) (= (get self.positions keys.id) nora.id))
        "Nora keeps one hand in the pocket with the keys. She looks up as soon as you speak."
      True (.description (super) id)))

  (defn before-travel [self destination]
    (when (and (= self.location home.id) (= destination lane.id))
      (when (not self.feeder)
        (raise (RuleError "\"One thing at a time,\" Nora says. \"Let's see about Soot's supper, then you'll know what to tell Ida.\"")))
      (when (not (self.worn? gloves.id))
        (raise (RuleError "\"Gloves first,\" Nora calls. \"You'll want your fingers for that count.\"")))))

  (defn take [self id]
    (self.require-access id)
    (setv record (.get local-items id))
    (when (and record (not (record.allowed? "take" kit.id)))
      (raise (RuleError
        (if (get record.fields "portable") "Leave that for its owner. You can ask Nora if you need a hand."
          "The doormat stays in place under the bench."))))
    (.take (super) id))

  (defn expect [self actual wanted message]
    (when (!= actual wanted) (raise (RuleError message))))

  (defn done [self ending reason]
    (setv self.ending ending self.resolution ending)
    (self.note ending reason))

  (defn feed-from-bin [self feeder]
    (when self.feeder (raise (RuleError "Soot has already had fresh hay. Look in the bowl.")))
    (when (not (and (self.bin-open?) (= (.get self.positions hay) bin-id)))
      (raise (RuleError "Ask Nora to open the bin first. The clean hay is still inside.")))
    (setv (get self.positions hay) bowl.id self.feeder feeder)
    (if (= feeder kit.id)
      (do
        (self.tell "You put a fresh handful of hay in the bowl. Soot reaches forward, takes one strand, and backs away as if it might come after him.")
        (self.tell "\"See?\" you tell Nora. \"I know a happy noise from a hungry one now.\"")
        (self.tell "\"You knew where to look,\" Nora says. \"That's the part I trust.\""))
      (do
        (self.tell "You ask, \"Would you feed Soot while I get ready? I promised Ida I'd do the count myself.\"")
        (self.tell "\"I thought you wanted to do both jobs by yourself,\" Nora says. She watches you shake your head. \"Then we'll do one each.\"")
        (self.tell "She reaches into the bin and puts fresh hay in Soot's bowl. The scratch of his feet turns into the patient snipping sound of supper."))))

  (defn scene-action [self verb item target]
    (self.require-access item)
    (cond
      (= verb "ask-supper")
      (do
        (self.expect item nora.id "Ask Nora about supper.")
        (self.tell "You ask, \"Did Soot have supper? He keeps making his little door noise.\"")
        (self.tell "\"I heard the rain on the latch and thought it was him,\" Nora says. \"I haven't filled the bowl since lunch. Can you see what's left?\"")
        (self.note "asked" "Nora asked you to check what was left in the bowl."))
      (= verb "check-supper")
      (do
        (self.expect item bowl.id "Check Soot's bowl to see what is left.")
        (self.tell (self.description bowl.id))
        (when (not self.feeder)
          (self.tell (+ "\"Only the dusty stuff,\" you say. Nora pats her coat. \"Then he needs clean " food
                        ". I locked the bin before the rain. I thought the ring was in this pocket.\""))
          (self.note "checked" "You found the bowl nearly empty and learned where the fresh hay is.")))
      (= verb "search-mat")
      (do
        (self.expect item mat.id "The loose corner of the doormat is where you heard something strike the floor.")
        (when (not (in "checked" self.story))
          (raise (RuleError "Start by checking what's left in Soot's bowl.")))
        (when (!= (.get self.positions keys.id) "bench-gap")
          (raise (RuleError "There's nothing else caught by the mat.")))
        (self.tell "You lift the loose edge of the mat. In the gap beneath the bench, a ring catches the light. Your fingers stop a little way short.")
        (self.tell "\"I can see the keys,\" you tell Nora. \"I just can't get my hand that far.\"")
        (self.note "found-gap" "You spotted the trapped key ring under the edge of the bench."))
      (= verb "ask-ruler")
      (do
        (self.expect item nora.id "Ask Nora. The ruler belongs to her.")
        (when (not (and (in "found-gap" self.story) (ruler.allowed? "lend" item)))
          (raise (RuleError "Look under the mat before you ask for the ruler.")))
        (when (or (self.carried? ruler.id) (not (self.here? ruler.id)))
          (raise (RuleError "The ruler has already been lent to you.")))
        (setv (get self.positions ruler.id) "pack")
        (self.tell "You say, \"Can I try with your short ruler?\" Nora starts to reach down herself. Then she stops and turns it round so you can take the smooth end.")
        (self.tell "\"Draw it towards you gently,\" she says. \"If it slides the wrong way, we can lift the bench together.\""))
      (= verb "retrieve-keys")
      (do
        (self.expect item ruler.id "Use the ruler Nora lent you.")
        (when (not (and (self.carried? ruler.id) (self.here? mat.id) (in "found-gap" self.story)
                        (= (.get self.positions keys.id) "bench-gap")))
          (raise (RuleError "Find where the ring is caught and bring the ruler to the mat first.")))
        (setv (get self.positions keys.id) home.id (get self.positions ruler.id) home.id)
        (self.tell "You slide the ruler along the floor until its corner catches the ring. The keys scrape once. Then they come over the edge with a sound as loud as several teaspoons.")
        (self.tell "\"There,\" you say, setting the ruler back beside Nora's gloves. Nora grins. \"I heard that one properly.\"")
        (self.note "freed-ring" "You used Nora's ruler to draw the key ring out where she could reach it."))
      (= verb "open-bin")
      (do
        (self.expect item nora.id "Nora has permission to use the key ring.")
        (when (self.bin-open?) (raise (RuleError "The bin is already open.")))
        (when (not (and (self.here? keys.id) (keys.allowed? "take" item)
                        (= (get keys.fields "use") "unlock")))
          (raise (RuleError "Find Nora's key ring first.")))
        (setv (get self.positions keys.id) nora.id
              (get self.marks bin-id) #{"open"})
        (self.tell "Nora takes her key ring and turns the small key in the lock. The lid comes up with a smell of summer grass.")
        (self.tell "\"You can feed him now,\" she says. \"Or tell me plainly if you need me to do this bit.\""))
      (= verb "feed-soot")
      (do
        (self.expect item soot.id "The fresh hay is for Soot.")
        (self.feed-from-bin kit.id))
      (= verb "delegate-feed")
      (do
        (self.expect item nora.id "Ask Nora. She looks after Soot and his bowl.")
        (when (not (bowl.allowed? "shift" item))
          (raise (RuleError "Only someone who looks after Soot can do that.")))
        (self.feed-from-bin item))
      (= verb "wear-gloves")
      (do
        (self.expect item gloves.id "Wear your own gloves.")
        (when (not (and (= (get gloves.fields "use") "warm") (gloves.allowed? "take" kit.id)))
          (raise (RuleError "Those gloves aren't yours to wear.")))
        (when (self.worn? item) (raise (RuleError "You've already put on your gloves.")))
        (setv (get self.positions item) "pack" (get self.marks item) #{"worn"})
        (self.tell "You work your fingers into your gloves and tug the turned-back cuff straight."))
      (= verb "leave-tally")
      (do
        (self.expect item nora.id "Ask Nora if she can do the count.")
        (when (not (and self.feeder (self.accessible? beads.id) (beads.allowed? "lend" kit.id)
                        (self.accessible? hat.id) (self.accessible? nora-gloves.id)))
          (raise (RuleError "See that Soot has supper and bring the beads to Nora by the bench.")))
        (setv (get self.positions beads.id) nora.id (get self.positions hat.id) nora.id
              (get self.positions nora-gloves.id) nora.id (get self.positions nora.id) hall.id)
        (self.tell "You hold out the beads. \"Could you count tonight? The rain's loud enough that I want to sit with him till he settles.\"")
        (self.tell "\"I can,\" Nora says. \"I'll tell Ida why you chose to stay. You can ask her for the next turn yourself.\"")
        (self.tell (+ "She puts on her " (color hat) " hat and pulls on her gloves. A minute later, you see her pause "
                      "in the light at the hall door with your beads in her hand. Behind you, Soot turns another stem around."))
        (self.done "stayed-with-soot" "You stayed with Soot and entrusted the lantern tally to Nora."))
      (= verb "count-lanterns")
      (do
        (self.expect item ida.id "Ida is waiting for you at the hall.")
        (when (not (and self.feeder (self.carried? beads.id) (self.carried? notebook.id)))
          (raise (RuleError "Make sure Soot has been fed, and bring your beads and notebook.")))
        (self.require-access lanterns)
        (when (< bead-count (len lantern-designs))
          (raise (RuleError "There are more lanterns on the table than beads on the cord.")))
        (setv self.recorded-count (len lantern-designs))
        (self.tell "\"I nearly stayed at home,\" you tell Ida. \"Then I asked for a hand. Soot's eating, and I've got the beads.\"")
        (self.tell "\"Good,\" she says. She takes her hand away from the tablecloth. \"Count them slowly. I can wait without helping.\"")
        (self.tell (+ "You move one bead for each lantern and write " (str self.recorded-count)
                      " across the page. Ida waits until you look up. \"That's what I got too,\" she says, and makes a little tick by your number."))
        (self.done "counted-at-hall" "You arranged Soot's supper and recorded the lantern count yourself."))
      True (.scene-action (super) verb item target)))

  (defn finish-command [self] None)

  (defn toward-beat [self goal]
    (cond
      (not (in "asked" self.story)) "Ask Nora about supper."
      (not (in "checked" self.story)) "Check the bowl."
      (not (in "found-gap" self.story)) "Look under the doormat."
      (not (in "freed-ring" self.story))
        (if (self.carried? ruler.id) "Fish the keys out with the ruler." "Ask Nora for the ruler.")
      (not (self.bin-open?)) "Ask Nora to open the hay bin."
      (not self.feeder)
        (if (= goal "stayed-with-soot") "Feed Soot." "Ask Nora to feed Soot.")
      (= goal "stayed-with-soot") "Leave the tally to Nora."
      (not (self.worn? gloves.id)) "Wear my gloves."
      (not (self.carried? beads.id))
        (or (self.go-toward (get self.positions beads.id)) "Take the tally beads.")
      (not (self.carried? notebook.id))
        (or (self.go-toward (get self.positions notebook.id)) "Take the notebook.")
      True (or (self.go-toward hall.id) "Count lanterns with Ida.")))

  (defn questions [self]
    (+ (.questions (super))
       ["Who fed Soot?" "What is in the bowl?" "Who has the beads?" "Where are the keys?"]
       (if self.ending ["Who is doing the tally?" "How many lanterns did I count?"] [])))

  (defn activities [self]
    (cond
      (self.here? ida.id) ["Count lanterns with Ida."]
      (not (self.here? nora.id)) []
      (not (in "asked" self.story)) ["Ask Nora about supper."]
      (not (in "checked" self.story)) ["Check the bowl."]
      (not (in "found-gap" self.story)) ["Look under the doormat."]
      (and (not (self.carried? ruler.id)) (not (in "freed-ring" self.story))) ["Ask Nora for the ruler."]
      (not (in "freed-ring" self.story)) ["Fish the keys out with the ruler."]
      (not (self.bin-open?)) ["Ask Nora to open the hay bin."]
      (not self.feeder) ["Feed Soot." "Ask Nora to feed Soot."]
      True (+ ["Leave the tally to Nora."]
              (if (self.worn? gloves.id) [] ["Wear my gloves."])
              (if (self.carried? beads.id) [] ["Take the tally beads."])
              (if (self.carried? notebook.id) [] ["Take the notebook."]))))

  (defn query [self command]
    (cond
      (= command "who fed soot")
      (if self.feeder (+ (if (= self.feeder kit.id) "You" nora.name) " put fresh hay in Soot's bowl.")
          "Nobody has put fresh hay in the bowl yet.")
      (in command #("what is in the bowl" "where is soots hay"))
      (if (= (get self.positions hay) bowl.id) "The fresh hay is in Soot's bowl." "The bowl only has a few dusty wisps.")
      (= command "who has the beads")
      (cond
        (self.carried? beads.id) "You're carrying the tally beads."
        (= (get self.positions beads.id) nora.id) (+ nora.name " has the tally beads.")
        True (+ "The tally beads are at " (self.name (get self.positions beads.id)) "."))
      (= command "where are the keys")
      (cond
        (= (get self.positions keys.id) nora.id) (+ nora.name " has the key ring.")
        (= (get self.positions keys.id) home.id) "The key ring is on the floor beside the mat."
        (in "found-gap" self.story) "The keys are caught under the bench."
        True "You haven't found the key ring yet.")
      (= command "who is doing the tally")
      (cond
        (= self.ending "stayed-with-soot") (+ nora.name " took the beads to the hall.")
        (= self.ending "counted-at-hall") "You counted the lanterns with Ida at the hall."
        True "No one has taken on the tally yet.")
      (= command "how many lanterns did i count")
      (if (is self.recorded-count None)
        "You haven't written a lantern count in your notebook."
        (+ "You wrote down " (str self.recorded-count) " lanterns.")))))

(defn verify-route [branch]
  (print (+ "Route: " branch "\n"))
  (setv session (AdventureSession (SootsSupper)))
  (defn turn [command expected]
    (setv reply (session.turn command))
    (assert (in expected reply) #(command expected reply))
    (print (+ "> " command "\n" reply "\n")))
  (turn "Look." "Ida said you could count the lanterns")
  (turn "Go to Wren Lane." "One thing at a time")
  (turn "Who fed Soot?" "Nobody")
  (turn "Examine the doormat." (material mat))
  (turn "Take the doormat." "stays in place")
  (turn "Examine Nora gloves." (color nora-gloves))
  (turn "Examine the rain hat." (color hat))
  (turn "Where are the keys?" "haven't found")
  (turn "Ask Nora about supper." "Can you see what's left")
  (turn "Check the bowl." "dusty wisps")
  (turn "Ask Nora to open the hay bin." "Find Nora's key ring first")
  (assert (= (get session.world.positions keys.id) "bench-gap"))
  (turn "Look under the doormat." "a ring catches the light")
  (turn "Where are the keys?" "caught under the bench")
  (turn "Ask Nora for the ruler." "Draw it towards you gently")
  (assert (session.world.carried? ruler.id))
  (turn "Fish the keys out with the ruler." "several teaspoons")
  (turn "Where are the keys?" "on the floor")
  (turn "Take the keys." "Leave that for its owner")
  (turn "Ask Nora to open the hay bin." "smell of summer grass")
  (turn "Where are the keys?" (+ nora.name " has"))
  (assert (session.world.bin-open?))
  (turn "What is in the bowl?" "dusty wisps")
  (if (= branch "stay")
    (do
      (turn "Feed Soot." "the part I trust")
      (turn "Who fed Soot?" "You put fresh hay")
      (turn "Leave the tally to Nora." "You can ask her for the next turn")
      (assert (= session.world.location home.id))
      (assert (= (get session.world.positions nora.id) hall.id))
      (assert (= (get session.world.positions hat.id) (get session.world.positions nora-gloves.id) nora.id))
      (turn "Who has the beads?" nora.name)
      (turn "Who is doing the tally?" "took the beads to the hall")
      (turn "How many lanterns did I count?" "haven't written")
      (turn "What solved the problem?" "entrusted the lantern tally to Nora"))
    (do
      (turn "Ask Nora to feed Soot." "Then we'll do one each")
      (turn "Who fed Soot?" (+ nora.name " put fresh hay"))
      (turn "Go to Wren Lane." "Gloves first")
      (turn "Wear my gloves." "turned-back cuff")
      (turn "Take the tally beads." "You pick up")
      (turn "Take the notebook." "You pick up")
      (turn "Go to Wren Lane." lane.name)
      (turn "Go to Alderbank Hall." "smells of wet wool")
      (turn "Examine the lanterns." "a moth")
      (turn "Who has the beads?" "You're carrying")
      (turn "How many lanterns did I count?" "haven't written")
      (turn "Count lanterns with Ida." "That's what I got too")
      (assert (= session.world.location hall.id))
      (assert (= (get session.world.positions nora.id) home.id))
      (assert (session.world.worn? gloves.id))
      (assert (= session.world.recorded-count (len lantern-designs)))
      (turn "Examine the notebook." (str (len lantern-designs)))
      (turn "How many lanterns did I count?" (+ (str (len lantern-designs)) " lanterns"))
      (turn "What solved the problem?" "recorded the lantern count yourself")))
  (assert (= (get session.world.positions hay) bowl.id))
  (turn "What is in the bowl?" "fresh hay")
  (assert (= session.world.ending (if (= branch "stay") "stayed-with-soot" "counted-at-hall"))))

(defn verify []
  (verify-route "stay")
  (verify-route "hall")
  (setv results (lfor seed (range 20) (sample-one SootsSupper (random.Random seed) None "story")))
  (assert (= (set (gfor sample results (get sample "ending"))) #{"stayed-with-soot" "counted-at-hall"}))
  (assert (all (gfor sample results (and (get sample "route")
                                          (any (gfor item (get sample "questions")
                                                 (and (= (get item "question") "What solved the problem?")
                                                      (get item "answer"))))))))
  (print "Checkpoint 009 passed both endings."))

(when (= __name__ "__main__")
  (if (= (cut sys.argv 1 None) ["--play"])
    (play (AdventureSession (SootsSupper)) False)
    (verify)))
