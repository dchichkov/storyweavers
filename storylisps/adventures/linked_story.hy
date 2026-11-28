"The park-to-home journey and its sampler."

(import hashlib json random)
(import collections [Counter])
(import .network [LinkedSession])
(import .pirates [Pirates])
(import .puddles [Puddles])
(import .street [Street])
(import .sampling [print-sample])
(import ..rules [RuleError])

(setv defaults {"puddles" "boat-day" "pirates" "harbor-race"}
      world-types {"puddles" Puddles "street" Street "pirates" Pirates}
      aliases {"Fold the scrap paper." #("Crease the scrap paper into a boat." "fold")
               "Go to the house." #("Head inside to the house." "go")
               "Sail the paper skiff past the harbor gate." #("Slip the paper skiff past the harbor gate." "sail-skiff")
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
        return-to-park (rng.choice #(True False))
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

  (travel-to "puddles")
  (ask "What am I trying to do?")
  (setv launch (if (= boat-path "send-downstream") "sailed-downstream" "sailed-still-water"))
  (advance (fn [] ((. (game.world) toward-beat) launch)) (fn [] (. (game.world) ending)))
  (when (= boat-path "float-and-carry") (act "Take the paper boat."))
  (travel-to "street")
  (ask "Where was I before this?")
  (when help-neighbor
    (advance (fn [] ((. (game.world) toward-beat) "returned-card"))
      (fn [] (in "returned-card" (. (game.world) story))))
    (ask "How did Mrs Reed get her card back?"))
  (travel-to "pirates")
  (setv brought ((. (game.world) carried?) "park-skiff")
        past-gate (if brought "sailed-park-skiff" (rng.choice #("built-raft" "launched-skiff"))))
  (if brought (ask "Where did I get the paper skiff?") (ask "Where is the paper boat?"))
  (ask "What am I trying to do?")
  (advance (fn [] ((. (game.world) toward-beat) past-gate)) (fn [] (. (game.world) ending)))
  (ask "What solved the problem?")
  (setv recovered (and return-to-park brought (rng.choice #(True False))))
  (when return-to-park
    (when recovered (act "Take the paper skiff."))
    (travel-to "puddles")
    (ask "Where is the paper boat?"))
  (ask "Which worlds have I visited?")
  (setv ending (. (game.world "pirates") ending)
        signature #(boat-path help-neighbor ending return-to-park (bool recovered)))
  {"world" "linked" "plot_title" "From the park to the sofa ship"
   "sample" index "seed" seed "opening" opening "ending" ending "turns" turns "questions" questions
   "worlds_visited" game.visited "passages" (lfor passage game.passages (passage._asdict))
   "boat_path" boat-path "helped_mrs_reed" help-neighbor "used_paper_skiff" (= past-gate "sailed-park-skiff")
   "returned_to_park" return-to-park "carried_skiff_back" (bool recovered)
   "route" (cut (.hexdigest (hashlib.sha256 (.encode (json.dumps signature)))) 0 16)
   "luna_turns" luna
   "learned_rules" (dfor name game.sessions name (lfor rule (. (game.session name) rules) rule.source))})

(defn emit-linked [count seed json-lines start [proposer-for None] [summary False] [unique False]]
  (setv rng (random.Random seed) seen #{} paths (Counter) endings (Counter) stats (Counter))
  (for [index (range 1 (+ count 1))]
    (setv row (sample-journey index (random.Random (.getrandbits rng 64)) seed start proposer-for)
          key (get row "route"))
    (+= (get paths (get row "boat_path")) 1)
    (+= (get endings (get row "ending")) 1)
    (+= (get stats "questions") (len (get row "questions")))
    (+= (get stats "crossings") (len (get row "passages")))
    (+= (get stats "returned_to_park") (int (get row "returned_to_park")))
    (+= (get stats "helped_mrs_reed") (int (get row "helped_mrs_reed")))
    (+= (get stats "luna_learned") (sum (gfor step (get row "luna_turns") (get step "learned"))))
    (when (and (not summary) (or (not unique) (not (in key seen))))
      (print-sample row json-lines))
    (.add seen key))
  (when summary
    (print (json.dumps (| (dict stats) {"seed" seed "completed" count "distinct_outcomes" (len seen)
      "boat_paths" (dict paths) "endings" (dict endings)}) :indent 2))))
