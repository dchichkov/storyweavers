"Long-lived facts for the village sampler. Local puzzles can be played again."
(import copy hashlib json os tempfile)
(import functools [cache])
(import .catalog [Village])
(import .connected [at-item])
(import storylisps.adventures.network [LinkedSession TravelItem object-key receive])
(import storylisps.adventures.runtime [Entity Event normalize-adventure noun])
(import .worlds.index [entries])
(import storylisps.village.relay :as relay)
(import storylisps.village.memory-rules :as memories)
(import storylisps.village.consequences :as effects)

(setv boat "kingfisher-tara-crow-toy-boat"
      telling "kingfisher-tara-story-turn"
      shop "birchfield-iona-bell-cloth-bag"
      bottle "birchfield-oona-bell-water-bottle"
      pebbles "birchfield-oona-bell-cloth-bag"
      oona "oona-bell"
      borrow "May I borrow the wind wheel?"
      repay "Return the wind wheel to Oona."
      debt "What do I owe?"
      receipt "Who has the blue wind wheel?"
      last-time "What happened last time here?")

(defn empty-state []
  {"visits" {} "consequences" {} "people" {} "objects" {} "gifts" {} "loan" None "sales" 0})

(defn archive [state slug]
  (.get (get state "visits") slug))

(defn least-played [state slug options rng]
  "Never choose a linked-only outcome without its prerequisites."
  (setv counts (.get (or (archive state slug) {}) "counts" {})
        low (min (gfor key options (.get counts key 0))))
  (rng.choice (lfor key options :if (= low (.get counts key 0)) key)))

(defn [cache] catalog [] (Village))

(defn people [w]
  (setv village (catalog))
  (lfor item w.positions :if (and (= (w.kind item) "person") (in item village.paths)
                                  (= (. (village.fact item) kind) "person") (w.here? item)) item))

(defn witnessed-items [w]
  "Only explicit, present objects with their named owner. Never infer custody from a similar name."
  (setv village (catalog) here (set (people w)))
  (lfor [id place] (.items w.positions)
        :if (and (in id village.paths) (= (w.kind id) "item") (not-in id w.imports)
                 (or (in place here) (w.here? id) (w.carried? id)))
        :setv obj (village.fact id)
        :if (and (= obj.kind "object") (.get obj.fields "portable") (& here (set (obj.targets "owner"))))
        id))

(defn object-question [w item] (+ "Where did I last see " (w.name item) "?"))
(defn seen-before [w state slug]
  (next (gfor item (witnessed-items w) :setv old (.get (get state "objects") item)
          :if (and old (!= slug (get old "world"))) item) None))

(defn meeting [w state]
  (next (gfor person (people w) :if (in person (get state "people")) person) None))

(defn remember [state slug w index]
  (setv visits (get state "visits") counts (.get (.get visits slug {}) "counts" {})
        fact {"chapter" index "world" slug "answer" (w.problem-answer) "ending" w.ending
              "resolution" w.resolution "present" (people w)})
  (setv (get counts w.resolution) (+ 1 (.get counts w.resolution 0))
        (get visits slug) (| fact {"counts" counts}))
  (for [person (get fact "present")]
    (setv (get state "people" person) fact))
  (for [item (witnessed-items w)]
    (setv (get state "objects" item) {"chapter" index "world" slug "place" (get w.positions item)
                                     "answer" (at-item w item)})))

(defn recall [fact]
  (if fact (+ "Visit " (str (get fact "chapter")) " · " (. (get entries (get fact "world")) title) ". " (get fact "answer"))
    "You have no earlier visit to remember."))

(defn ask-about [w person] (+ "What do I remember about " (w.name person) "?"))

(defn fresh-links [state links]
  (relay.book (gfor [source link] (.items links.outgoing) :if (not-in source (get state "gifts")) link)))

(defn wheel [state]
  (setv gift (.get (get state "gifts") boat))
  (when (and gift (= (get gift "item") "the blue wind wheel")) gift))

(defn gift-by-name [state phrase]
  (setv matches (lfor [source gift] (.items (get state "gifts"))
              :if (= (noun phrase) (noun (normalize-adventure (get gift "item")))) #(source gift)))
  (when (= 1 (len matches)) (get matches 0)))

(defn outstanding [state] (= (.get (or (get state "loan") {}) "status") "out"))

(defn carried-wheel [w gift]
  (next (gfor item (w.cargo)
          :if (= (object-key pebbles w item) #(boat (get gift "id"))) item) None))

(defn portable [gift]
  (TravelItem #(boat (get gift "id")) (Entity "item" (get gift "item") #() (get gift "detail")) False))

(defn wind-sale [w state]
  "After the first sale Lee remembers the missing middle, even if the wheel is out."
  (setv middle (if (outstanding state)
    "Lee reaches for the blue wheel. ‘Oh. You've still got it.’ They turn one finger in a little circle instead. ‘Is that enough wind?’ ‘Nearly,’ says Oona. You blow on the finger until it goes round twice as fast."
    "Lee makes a show of passing you the wind. ‘Too soon!’ Oona calls. Lee pulls the empty hand back. You blow on the blue wheel until the spokes disappear. ‘Now,’ says Oona. ‘That's the bit we used to miss.’")
        result (if (outstanding state) "Lee used a finger in place of the borrowed wheel."
                  "The blue wheel spun before the wind changed hands."))
  (setv w.beats (tuple (gfor b w.beats
    (if (in b.id #("tray-end" "loan-end"))
      (b._replace :reply (+ "You offer a good word: ‘Lovely.’ " middle
          (if (= b.id "loan-end") " Oona lifts the bag by its handle. ‘There. A whole bag of it.’"
            " Lee opens their hand again. You feel the cool air above the tray."))
        :reason (+ b.reason " " result)) b)))))

(defn due [world]
  "End a local loan with the owner or the manager of a village site."
  (setv village (catalog))
  (for [id (world.cargo) :if (and world.ending (not-in id world.imports) (in id village.paths))]
    (setv obj (village.fact id))
    (for [owner (obj.targets "owner") :setv record (village.fact owner)
          person (if (= record.kind "person") [owner] (.get record.permissions "manage" []))
          :if (and (in person world.positions) (= "person" (world.kind person)))]
      (return #(id person (+ "Return " (world.name id) " to " (world.name person) "."))))))

(defclass VillageSession [LinkedSession]
  (defn answer [self session command]
    (setv w session.world)
    (when (and (.startswith command "return ") (setx loan (due w))
               (= command (normalize-adventure (get loan 2))))
      (setv [item lender _] loan)
      (when (not (w.here? lender)) (return (+ (w.name lender) " isn't here.")))
      (setv trial (w.fork) text (+ "Before you leave, you give " (w.name item) " back to " (w.name lender) ".")
            (get trial.positions item) lender)
      (trial.note "return-local-loan" text)
      (+= trial.history #((Event "return-local-loan" item lender w.location text)))
      (session.commit trial None [lender])
      (return text))
    (.answer (super) session command)))

(defn settle [game turn]
  (when (setx loan (due (game.world)))
    (setv [item person command] loan)
    (for [_ (range 60)]
      (setv w (game.world))
      (when (w.here? person)
        (turn command True)
        (return item))
      (setv step (w.go-toward (w.target-room person)))
      (when (not step) (break))
      (turn step True))
    (raise (ValueError (+ "Cannot return " item " in " game.active)))))

(defclass ContinuingSession [VillageSession]
  "Only committed actions change custody. The same key crosses the roads and the circuit boundary."
  (defn __init__ [self state selected #* args #** kwargs]
    (setv self.state state self.selection selected self.changes [] self.chapter 1)
    (.__init__ (super) #* args #** kwargs)
    (when (outstanding state)
      (receive self.active (self.world) (portable (wheel state)) (frozenset)))
    None)

  (defn add-session [self name world]
    (setv gift (wheel self.state))
    ;; An item crossing back into its original story uses its original local ID.
    (when (and gift (= name boat) (not-in (get gift "id") world.entities))
      (setv world.entities (| world.entities {(get gift "id") (. (portable gift) entity)})))
    (when (and gift (= name shop))
      (wind-sale world self.state))
    (.add-session (super) name world))

  (defn accept-trial [self previous trial]
    (setv slug self.active heard False)
    (when (setx memory (getattr previous "recollection" None))
      (setv [actor choice] memory heard (and (not-in choice previous.story) (in choice trial.story)))
      (when (and heard (not (previous.here? actor)))
        (raise (ValueError (+ "Absent witness at " choice)))))
    (.accept-trial (super) previous trial)
    (when (and heard (not (getattr previous "consequence" None)))
      (.append self.changes "recall"))
    (effects.committed self previous trial)
    (when (and (= slug pebbles) (outstanding self.state)
               (carried-wheel trial (wheel self.state))
               (setx step (self.plan))
               (not-in step previous.story) (in step trial.story))
      (trial.note "wheel-cue" "The spinning wheel gave the signal to guess.")
      (.append self.changes "cue"))
    (when (and (in relay.use-id trial.story) (not-in relay.use-id previous.story))
      (setv r trial.incoming
            place (get trial.positions (relay.parcel r))
            (get self.state "gifts" r.source)
              {"id" (relay.parcel r) "item" r.item "detail" r.detail "world" slug "question" (normalize-adventure r.question) "after" r.after
               "holder" place "name" (trial.name place) "result" r.result})
      (.append self.changes "gift"))
    (when (and (= slug shop) (wheel self.state) trial.ending (not previous.ending))
      (+= (get self.state "sales") 1)
      (.append self.changes (if (outstanding self.state) "stand-in" "spin"))))

  (defn plan [self]
    (when (and (= self.active pebbles) (outstanding self.state)
               (carried-wheel (self.world) (wheel self.state)))
      (if (= (get self.state "loan" "sound") "hand-end") "new-end" "old-end")))

  (defn can-lend [self]
    (setv w (self.world) gift (wheel self.state))
    (and (= self.active bottle) (in pebbles self.selection)
         (in w.resolution #("hand-end" "ledge-end")) (w.here? oona)
         gift (= (get gift "holder") oona) (= (get gift "world") shop) (is (get self.state "loan") None)))

  (defn lend [self session]
    (when (not (self.can-lend)) (return "Oona hasn't offered you the wheel."))
    (setv w session.world gift (wheel self.state) trial (w.fork)
          target (get gift "world") old (.get self.sessions target)
          item (receive bottle trial (portable gift) (frozenset))
          text (+ (if (= w.resolution "hand-end")
                   "‘That little knock went right up my arm,’ Oona says. ‘I want to try guessing what's in somebody's hand.’"
                   "‘I knew the ledge by the sound,’ Oona says. ‘I wonder if Edna could tell when two stones knock together.’")
                 " She brings out the blue wheel from the wind shop. ‘Take this. When Edna and I play, give it a puff so she knows when to guess. Then I want it back.’ You promise and put it in your pack."))
    (when old
      (setv prior (next (gfor [id place] (.items old.world.positions)
                    :if (and (= place oona) (= (object-key target old.world id) #(boat (get gift "id")))) id) None))
      (when prior (setv (get old.world.positions prior) "away")))
    (trial.note "wheel-loan" "You promised to return Oona's wheel at the pebble game.")
    (+= trial.history #((Event "wheel-loan" item oona w.location text #(item))))
    (session.commit trial None [item])
    (setv (get gift "holder") "pack" (get gift "name") "You"
          (get self.state "loan") {"status" "out" "sound" w.resolution})
    (.append self.changes "borrow")
    text)

  (defn give-back [self session]
    (setv w session.world plan (self.plan))
    (when (not (and plan (= w.resolution plan) (w.here? oona) (in "wheel-cue" w.story)))
      (return "There is no wheel to return here after that game."))
    (setv gift (wheel self.state) item (carried-wheel w gift) trial (w.fork)
          text "You hold out the little wheel. Oona reaches for it, then stops. ‘One more go?’ Edna asks. ‘One more,’ Oona says, taking it. ‘But this time I blow and you guess.’"
          (get trial.positions item) oona)
    (trial.note "wheel-return" "You gave Oona her blue wheel back.")
    (+= trial.history #((Event "wheel-return" item oona w.location text)))
    (session.commit trial None [oona])
    (setv (get gift "holder") oona (get gift "name") (w.name oona) (get gift "world") pebbles
          (get self.state "loan" "status") "returned")
    (.append self.changes "return")
    text)

  (defn answer [self session command]
    (setv state self.state w session.world)
    (cond
      (setx effect (effects.answer self session command)) effect
      (= command (normalize-adventure last-time)) (recall (archive state self.active))
      (= command (normalize-adventure borrow)) (self.lend session)
      (= command (normalize-adventure repay)) (self.give-back session)
      (= command (normalize-adventure debt))
        (if (outstanding state) "You promised to return the blue wind wheel to Oona at the pebble game."
          "You have no outstanding promise about the wheel.")
      (.startswith command "what do i remember about ")
        (next (gfor person (people w) :if (= command (normalize-adventure (ask-about w person)))
                (recall (.get (get state "people") person))) "You can't see that person here.")
      (.startswith command "where did i last see ")
        (next (gfor item (witnessed-items w) :if (= command (normalize-adventure (object-question w item)))
                    (recall (.get (get state "objects") item))) "You haven't seen that with its owner here.")
      (setx old-answer (next (gfor g (.values (get state "gifts"))
         :if (= command (get g "question")) (get g "after")) None)) old-answer
      (and (.startswith command "who has ") (setx found (gift-by-name state (cut command 8 None))))
        (do
          (setv g (get found 1))
          (if (= (get g "holder") "pack") (+ "You have " (get g "item") " in your pack.")
            (+ (get g "name") " received " (get g "item") ".")))
      (and (.startswith command "where did i get ") (setx found (gift-by-name state (cut command 16 None))))
        (+ "You first got it in " (. (get entries (get found 0)) title) ".")
      (and (.startswith command "what solved the problem in ")
           (setx name (self.named-world (cut command (len "what solved the problem in ") None)))
           (not-in name self.visited) (archive state name))
        (get (archive state name) "answer")
      True (.answer (super) session command))))

(defn cue [game]
  "Require the actual imported object at the guess, and play it before the answer."
  (setv plan (game.plan))
  (when plan
    (setv w (game.world) item (carried-wheel w (wheel game.state))
          step plan
          text (if (= plan "new-end")
                 "Oona touches her palm. ‘Remember the tap I could feel? Let's try your hand.’"
                 "‘I knew the ledge with my eyes shut,’ Oona tells Edna. ‘Let's see what two pebbles sound like.’")
          w.beats (tuple (gfor b w.beats
            (cond
              (= b.id "compare-games") (b._replace :reply (+ b.reply " " text))
              (= b.id step) (b._replace :carry (+ b.carry #(item))
                :reply (if (= plan "new-end")
                  (+ "You blow on the blue wheel. Edna waits for the last spoke to stop. " b.reply)
                  (+ b.reply " ‘Try it now,’ Oona says. Edna shuts her eyes. You blow on the blue wheel. Oona taps one stone against the other. ‘Two!’ Edna says. ‘Or one very little horse.’")))
              True b))))
    plan))

(defn evidence [game source actor branches]
  "A memory must be newer than the last visit to the destination."
  (setv then (archive game.state source) here (archive game.state game.active) w (game.world))
  (when (and then (in actor (get then "present")) (in actor w.entities)
             (> (get then "chapter") (.get (or here {}) "chapter" 0))
             (setx branch (.get branches (get then "resolution"))))
    #((get then "chapter") (get then "resolution") branch)))

(defn follow [game source actor branches]
  "A witness can bring a prior ending into a different choice once, even many stops later."
  (when (setx proof (evidence game source actor branches))
    (setv w (game.world) [goal choice words] (get proof 2))
    (when (or (not-in goal w.episode.outcomes)
              (not (any (gfor b w.beats (and (= b.id choice) b.group)))))
      (raise (ValueError "A remembered choice no longer exists.")))
    (setv w.recollection #(actor choice)
          w.beats (tuple (gfor b w.beats
            (if (= b.id choice) (b._replace :reply (+ words " " b.reply)) b))))
    goal))

(defn memory-rule [game]
  (when (setx rule (.get (memories.published) game.active))
    (return rule))
  (when (= game.active telling)
    #(boat "tara-crow"
      {"old-end" #("move-end" "choose-move"
        "Tara lifts her hand, then lets it fall. ‘When Liv did that, the boat came home. Eli, if I put my hand up, could you bring her as far as the rest place?’ Eli tries stopping his finger there. ‘Even if there's a storm,’ he says.")
       "new-end" #("draw-ending" "choose-draw"
        "‘Liv and I made a whole journey without any water,’ Tara says. ‘How far can we go without moving the boat at all?’ Eli turns the paper sideways. ‘Farther this way.’")})))

(defn remembered-choice [game]
  (when (setx rule (memory-rule game)) (follow game #* rule)))

(defn opportunity [game]
  "Capture eligibility before a competing route can displace it."
  (when (setx match (effects.candidate game))
    (setv [r case] match old (effects.ticket game r))
    (return {"kind" r.kind "source" r.source "origin" (get old "origin")
             "opened" (get old "opened") "key" (get old "key") "goal" case.goal}))
  (when (and (setx rule (memory-rule game)) (setx proof (evidence game #* rule)))
    (setv [chapter key branch] proof)
    {"kind" "recall" "source" (get rule 0) "origin" chapter "key" key "goal" (get branch 0)}))

(defn prefer-memory [prior option]
  "Give a new memory a hearing. Don't repeat the very same advice on consecutive visits."
  (!= (.get (or prior {}) "advice") (get option "key")))

(defn fingerprint [value]
  (.hexdigest (hashlib.sha256 (.encode (json.dumps value :sort-keys True)))))

(defn checkpoint [path data]
  "Only replace an existing checkpoint after writing the entire new one."
  (.mkdir path.parent :parents True :exist-ok True)
  (with [out (tempfile.NamedTemporaryFile "w" :dir path.parent :delete False)]
    (json.dump data out :ensure-ascii False))
  (os.replace out.name path))

(defn walk [generate selected seed limit start [path None] [links None]]
  "Rebuild only the unfinished circuit. Store data, never pickled executable objects."
  (setv selected (list (dict.fromkeys selected)) links (or links (relay.published))
        settings {"version" 2 "stories" selected "seed" seed "start" start
                  "links" (fingerprint links.outgoing) "memories" (fingerprint (memories.published)) "consequences" (fingerprint (effects.published))}
        lap 1 skip 0 emitted 0 state (empty-state) expected None)
  (when (and path (.exists path))
    (setv saved (json.loads (.read-text path)))
    (when (!= (get saved "settings") settings)
      (raise (ValueError "Resume with the same worlds, start, seed and published connections.")))
    (setv lap (get saved "circuit") skip (get saved "completed")
          state (get saved "begin") expected (get saved "current"))
    (when (or (not (<= 0 skip (len selected))) (< lap 1)
              (!= (fingerprint [settings lap skip state expected]) (get saved "checksum")))
      (raise (ValueError "Invalid village checkpoint.")))
    (when (= skip (len selected))
      (setv state expected expected None skip 0)
      (+= lap 1)))
  (while (or (is limit None) (< emitted limit))
    (setv begin (when path (copy.deepcopy state))
          active (fresh-links state links)
          stream (generate selected (+ seed (- lap 1)) (len selected)
                    (when (= lap 1) start) active state lap))
    (for [row stream]
      (setv n (get row "sample"))
      (when (<= n skip)
        (when (and (= n skip) (!= expected state))
          (raise (ValueError "Saved session differs from replay. Check the story sources.")))
        (continue))
      (setv (get row "sample") (+ n (* (- lap 1) (len selected)))
            (get row "circuit") lap (get row "seed") seed)
      (when path
        (checkpoint path {"settings" settings "circuit" lap "completed" n
                          "begin" begin "current" state
                          "checksum" (fingerprint [settings lap n begin state])}))
      (yield row)
      (+= emitted 1)
      (when (and (is-not limit None) (>= emitted limit)) (return)))
    (setv skip 0 expected None)
    (+= lap 1)))
