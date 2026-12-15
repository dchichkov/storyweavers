"Visit every published story in shuffled groups of three. Exercise every handoff and its alternatives."
(import itertools json random sys)
(import pathlib [Path])
(import storylisps.village.edition [entries load-story sample-tour])
(import storylisps.village.worlds.links [routes arrival-routes])

(setv size (int (get sys.argv 1)) seed (+ 814 size) rng (random.Random seed)
      names (cut (list entries) 0 size)
      seen (set) trips (set) endings (set) solved 0 runs 0 planned {}
      sample None)
(assert (and (= (len names) size) (= (% size 3) 0)))
(defn check-trip [group [route None] [goal None]]
  (global runs solved sample)
  (+= runs 1)
  (try (setv trip (sample-tour group 3 rng seed runs route goal))
    (except [e Exception]
      (print (json.dumps [group route goal runs]) :file sys.stderr)
      (raise)))
  (setv stops (get trip "stops") turns (get trip "turns") answers
    (lfor turn turns :if (.startswith (get turn "command") "What solved the problem") (get turn "reply")))
  (assert (= 5 (len answers)))
  (assert (= (cut answers 0 4 2) (cut answers 1 5 2)) stops)
  (+= solved 2)
  (assert (= (set group) (set (gfor [slug _] stops slug))))
  (for [[slug [ending _]] stops]
    (.add seen slug)
    (.add endings #(slug ending)))
  (when route
    (setv r (get routes route)
          arrival (next (gfor arrival (arrival-routes r) :if (= goal arrival.ending) arrival))
          [ending effects] (get (dict stops) r.target))
    (assert (and (= ending goal) (<= (set arrival.effects) (set effects))) stops)
    (.append (.setdefault planned route []) ending))
  (when (= route "a-sleeve-for-a-smaller-bird")
    (setv sample trip))
  (.add trips (json.dumps stops)))

(for [iteration (range 2)]
  (.shuffle rng names)
  (for [group (itertools.batched names 3)]
    (check-trip (list group))))
(for [[key route] (.items routes) arrival (arrival-routes route)]
  (setv extra (rng.choice (lfor n names :if (not-in n #(route.source route.target)) n)))
  (check-trip [route.source route.target extra] key arrival.ending))
(assert (= (len seen) size))
(setv folder (. (Path __file__) parent))
(.write-text (/ folder (+ "example-" (str size) ".json")) (json.dumps sample :ensure-ascii False :indent 2))
(print (json.dumps {"stories" size "seed" seed "trips" runs "visited" (len seen)
  "distinct" (len trips) "endings" (len endings) "matching_memories" solved
  "handoffs" (len planned) "handoff_endings" (sum (map len (.values planned)))
  "arrivals" planned} :ensure-ascii False :indent 2))
