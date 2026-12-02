"The linked neighborhood journey and its sampler."

(import hashlib json random)
(import collections [Counter])
(import .library [Library])
(import .network [LinkedSession])
(import .pirates [Pirates])
(import .puddles [Puddles])
(import .street [LinkedStreet])
(import .sampling [print-sample])
(import ..rules [RuleError])
(import ..village.linked [Alderbank])

(setv defaults {"puddles" "boat-day" "pirates" "harbor-race" "alderbank" "story"}
      world-types {"puddles" Puddles "street" LinkedStreet "pirates" Pirates "library" Library "alderbank" Alderbank}
      aliases {"Fold the scrap paper." #("Crease the scrap paper into a boat." "fold")
               "Go to the house." #("Head inside to the house." "go")
               "Give the sketch to the librarian." #("Entrust the sketch to the librarian." "hand-sketch")
               "Put the sketch in the returns tray." #("File the sketch in the returns tray." "shelve-sketch")
               "Sail the paper skiff past the harbor gate." #("Slip the paper skiff past the harbor gate." "sail-skiff")
               "Sail the workshop boat past the painted shells." #("Steer the workshop boat past the painted shells." "sail-workshop-boat")
               "Build a raft from the spare cardboard." #("Make a raft out of the spare cardboard." "build-raft")
               "Unbar the harbor gate." #("Remove the bricks from the harbor gate." "unbar")})

(defn linked-story [[start "puddles"] [premise None] [proposer-for None] [log-for None]]
  (LinkedSession (dfor [name world] (.items world-types) name (world)) start
    :premises (| defaults (if premise {start premise} {}))
    :proposer-for proposer-for :log-for log-for))

(defn sample-journey [index rng seed start proposer-for]
  (setv game (linked-story start :proposer-for proposer-for)
        opening (game.look)
        boat-path (rng.choice #("float-and-carry" "float-and-leave" "send-downstream"))
        help-neighbor (rng.choice #(True False))
        visit-alderbank (or (= start "alderbank") (rng.choice #(True False)))
        return-to (rng.choice #(None "puddles" "library"))
        sketch-plan (rng.choice #("handed-sketch" "shelved-sketch"))
        make-workshop-boat (rng.choice #(True False))
        turns [] questions [] luna []
        attempted #{})

  (defn turn [line]
    (setv location game.active
          reply (game.turn line))
    (.append turns (| {"world" location "command" line "reply" reply}
                     (if (!= game.active location) {"entered" game.active} {})))
    reply)

  (defn ask [question]
    (.append questions {"world" game.active "question" question "answer" (turn question) "turn" (len turns)}))

  (defn act [command]
    (setv world game.active
          alternative (when (and proposer-for (not (in world attempted))) (.get aliases command)))
    (when alternative
      (.add attempted world)
      (setv [novel expected] alternative
            before (len game.memory)
            reply (turn novel)
            used (and (> (len game.memory) before)
                     (= (. (get game.memory -1) event verb) expected)
                     (or (!= expected "go") (!= world game.active))))
      (.append luna {"world" world "command" novel "used" used "learned" (.startswith reply "Learned ")})
      (when used (return)))
    (turn command))

  (defn advance [choose done]
    (for [_ (range 40)]
      (when (done) (return))
      (setv command (choose) before (len game.memory))
      (when (not command) (raise (RuleError "The sampler could not find the next move.")))
      (act command)
      (when (= before (len game.memory))
        (raise (RuleError (+ "The sampler could not advance with " command " " (get (get turns -1) "reply"))))))
    (raise (RuleError "The sampler did not reach its destination.")))

  (defn travel-to [name]
    (advance (fn [] (game.toward-world name)) (fn [] (= game.active name))))

  (defn reach-beat [id]
    (advance (fn [] ((. (game.world) toward-beat) id))
      (fn [] (in id (. (game.world) story)))))

  (defn help-ida []
    (travel-to "alderbank")
    (reach-beat (rng.choice #("moved-notice" "covered-in-place")))
    (ask "Is the notice protected?")
    (act "Ask Ida for a mending reminder."))

  (when (= start "alderbank") (help-ida))
  (travel-to "puddles")
  (ask "What am I trying to do?")
  (reach-beat (if (= boat-path "send-downstream") "sailed-downstream" "sailed-still-water"))
  (when (= boat-path "float-and-carry") (act "Take the paper boat."))
  (travel-to "street")
  (ask "Where was I before this?")
  (when help-neighbor
    (reach-beat "borrowed-reed-book")
    (ask "How did Mrs Reed get her card back?"))
  (when (and visit-alderbank (!= start "alderbank")) (help-ida))
  (travel-to "library")
  (reach-beat sketch-plan)
  (ask "Who has the sketch?")
  (when help-neighbor (reach-beat "returned-reed-book"))
  (when visit-alderbank
    (reach-beat "posted-mending-reminder")
    (act "Examine the community board."))
  (when make-workshop-boat
    (reach-beat "folded-boat")
    (act "Take the workshop boat."))
  (when help-neighbor
    (travel-to "street")
    (reach-beat "gave-reed-receipt"))
  (travel-to "pirates")
  (setv library-ending (. (game.world "library") ending)
        alderbank-ending (. (game.world "alderbank") ending)
        brought-workshop-boat ((. (game.world) carried?) "workshop-skiff")
        brought ((. (game.world) carried?) "park-skiff")
        supplied-boats (+ (if brought ["sailed-park-skiff"] [])
                          (if brought-workshop-boat ["sailed-workshop-boat"] []))
        past-gate (rng.choice (or supplied-boats #("built-raft" "launched-skiff"))))
  (ask "Where is the sketch?")
  (when help-neighbor
    (ask "Where is Mrs Reed's book?")
    (ask "Where is Mrs Reed's receipt?"))
  (when visit-alderbank
    (ask "Where is the mending reminder?")
    (ask "What solved the problem in Alderbank?"))
  (when brought-workshop-boat (ask "Where did I get the workshop boat?"))
  (if brought (ask "Where did I get the paper skiff?") (ask "Where is the boat from the park?"))
  (ask "What am I trying to do?")
  (reach-beat past-gate)
  (ask "What solved the problem?")
  (setv sailed-item (.get {"sailed-park-skiff" "park-skiff" "sailed-workshop-boat" "workshop-skiff"} past-gate)
        recovered (and return-to sailed-item (rng.choice #(True False))))
  (when return-to
    (when recovered (act ((. (game.world) command) "take" sailed-item)))
    (travel-to return-to)
    (when (and (= return-to "library") recovered (= sailed-item "workshop-skiff"))
      (advance (fn [] ((. (game.world) go-toward) "workshop"))
        (fn [] (= (. (game.world) location) "workshop")))
      (act "Drop the workshop boat."))
    (ask (if (= return-to "library")
           "What solved the problem in Pirates?"
           "Where is the boat from the park?"))
    (when brought-workshop-boat (ask "Where is the workshop boat?")))
  (ask "Which worlds have I visited?")
  (setv ending (. (game.world "pirates") ending)
        library-story (. (game.world "library") story)
        signature #(boat-path help-neighbor library-ending brought-workshop-boat alderbank-ending
                     ending return-to (bool recovered)))
  {"world" "linked" "plot_title" "From the park to the library and home"
   "sample" index "seed" seed "opening" opening "ending" ending "turns" turns "questions" questions
   "worlds_visited" game.visited "passages" (lfor passage game.passages (passage._asdict))
   "boat_path" boat-path "helped_mrs_reed" help-neighbor "used_paper_skiff" (= ending "park-boat-past-the-gate")
   "library_ending" library-ending "carried_workshop_boat" brought-workshop-boat
   "alderbank_ending" alderbank-ending "posted_mending_reminder" (in "posted-mending-reminder" library-story)
   "returned_reed_book" (in "returned-reed-book" library-story)
   "delivered_reed_receipt" (in "gave-reed-receipt" (. (game.world "street") story))
   "returned_to" return-to "returned_to_park" (= return-to "puddles")
   "carried_skiff_back" (and (= return-to "puddles") ((. (game.world "puddles") carried?) "boat"))
   "returned_workshop_boat" (= (.get (. (game.world "library") positions) "workshop-boat") "workshop")
   "route" (cut (.hexdigest (hashlib.sha256 (.encode (json.dumps signature)))) 0 16)
   "luna_turns" luna
   "learned_rules" (dfor name game.sessions name (lfor rule (. (game.session name) rules) rule.source))})

(defn emit-linked [count seed json-lines start [proposer-for None] [summary False] [unique False]]
  (setv rng (random.Random seed) seen #{} paths (Counter) endings (Counter) library-endings (Counter)
        alderbank-endings (Counter) returns (Counter) stats (Counter))
  (for [index (range 1 (+ count 1))]
    (setv row (sample-journey index (random.Random (.getrandbits rng 64)) seed start proposer-for)
          key (get row "route"))
    (+= (get paths (get row "boat_path")) 1)
    (+= (get endings (get row "ending")) 1)
    (+= (get library-endings (get row "library_ending")) 1)
    (+= (get alderbank-endings (or (get row "alderbank_ending") "unvisited")) 1)
    (+= (get returns (or (get row "returned_to") "none")) 1)
    (+= (get stats "questions") (len (get row "questions")))
    (+= (get stats "crossings") (len (get row "passages")))
    (+= (get stats "returned_to_park") (int (get row "returned_to_park")))
    (+= (get stats "helped_mrs_reed") (int (get row "helped_mrs_reed")))
    (+= (get stats "returned_reed_book") (int (get row "returned_reed_book")))
    (+= (get stats "delivered_reed_receipt") (int (get row "delivered_reed_receipt")))
    (+= (get stats "posted_mending_reminder") (int (get row "posted_mending_reminder")))
    (+= (get stats "carried_workshop_boat") (int (get row "carried_workshop_boat")))
    (+= (get stats "returned_workshop_boat") (int (get row "returned_workshop_boat")))
    (+= (get stats "luna_learned") (sum (gfor step (get row "luna_turns") (get step "learned"))))
    (when (and (not summary) (or (not unique) (not (in key seen))))
      (print-sample row json-lines))
    (.add seen key))
  (when summary
    (print (json.dumps (| (dict stats) {"seed" seed "completed" count "distinct_outcomes" (len seen)
      "boat_paths" (dict paths) "library_endings" (dict library-endings)
      "alderbank_endings" (dict alderbank-endings) "returns" (dict returns) "endings" (dict endings)}) :indent 2))))
