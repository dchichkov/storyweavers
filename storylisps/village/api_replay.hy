"Run inside the isolated copy of Storylisps. Never install a generated module here."

(import hy json random traceback)
(import hy.models [Expression Sequence String])
(import pathlib [Path])
(import unittest.mock [patch])
(import .edition [entries load-story sample-tour village-journey])
(import .edition-audit [audit check walkthrough-turn draft-entries])

(defn snapshot [game]
  (setv w (game.world))
  {"positions" (.copy w.positions) "answers" (dfor q w.answers q (game.turn q))
   "look" (game.turn "look")})

(defn check-phases [tree beats]
  "A misspelt beat name makes an otherwise playable answer wait forever."
  (when (and (isinstance tree Expression) (= (len tree) 3))
    (setv [op a b] tree [phase place] (if (= op 'get) #(b a) #(a b)))
    (when (and (in op #('get 'in 'not-in)) (isinstance phase String)
               (isinstance place Expression) (= (len place) 3)
               (= (get place 0) '.) (= (get place 2) 'story))
      (check (in (str phase) beats) (+ "Unknown beat in a story condition: " (str phase)))))
  (when (isinstance tree Sequence)
    (for [child tree] (check-phases child beats))))

(defn replay [slug]
  (setv module (load-story slug) replays {})
  (setv beats (set (gfor beat module.story-type.beats beat.id)))
  (for [tree (hy.read-many (.read-text (Path module.__file__)))]
    (check-phases tree beats))
  (for [[goal moves] (.items module.walkthroughs)]
    (setv game (village-journey slug)
          start (game.world) old (.copy start.positions)
          refusal (game.turn (get moves -1)))
    (check (and (is start (game.world)) (= old start.positions) (not start.ending))
      (+ "Ending command worked at the opening: " (get moves -1)))
    (setv steps [])
    (for [command moves]
      (setv before (game.world) reply (walkthrough-turn game command))
      (.append steps (| {"command" command "reply" reply "observation" (is before (game.world))} (snapshot game))))
    (setv (get replays goal)
      {"opening" start.episode.opening "early_command" (get moves -1) "refusal" refusal
       "steps" steps "solution" (.problem-answer (game.world))}))
  (check (> (len (set (gfor path (.values replays)
          (tuple (sorted (.items (get path "steps" -1 "positions"))))))) 1)
    "Both outcomes left every object in the same place. Give the decision a physical consequence.")
  replays)

(defn inspect-one [assignment]
  (setv slug (get assignment 0))
  (try
    (with [_ (patch.dict entries (draft-entries [assignment]))]
      (setv report (audit 24 27 :slugs [slug] :prior-words (Path "words.txt")))
      {"audit" report "replays" {slug (replay slug)}})
    (except [Exception] {"error" (cut (traceback.format-exc) -3000 None)})))

(defn main []
  (setv assignments (json.loads (.read-text (Path "assignments.json"))))
  (when (.is-file (Path "individual"))
    (print (json.dumps (dfor pair assignments (get pair 0) (inspect-one pair)) :ensure-ascii False))
    (return))
  (setv drafts (draft-entries assignments) slugs (list drafts))
  (with [_ (patch.dict entries drafts)]
    (setv report (audit 24 27 (Path "vocabulary.txt") :slugs slugs :prior-words (Path "words.txt"))
          paths (dfor slug slugs slug (replay slug)))
    (when (> (len slugs) 1)
      (setv rng (random.Random 1214)
            trips (lfor i (range (max 12 (* 4 (len slugs))))
                    (sample-tour slugs (min 3 (len slugs)) rng 1214 i)))
      (setv (get report "tour_count") (len trips)
            (get report "visited") (sorted (set (gfor trip trips [slug _] (get trip "stops") slug))))
      (.write-text (Path "tours.json") (json.dumps trips :ensure-ascii False)))
    (.write-text (Path "replays.json") (json.dumps paths :ensure-ascii False))
    (print (json.dumps report :ensure-ascii False))))

(when (= __name__ "__main__") (main))
