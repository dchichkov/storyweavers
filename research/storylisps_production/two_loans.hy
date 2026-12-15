"Carry a box and a sleeve at once, use them in either order and revisit all four stories."
(import json itertools)
(import storylisps.adventures.network [object-key])
(import storylisps.village.edition [entries load-story village-journey road-world])
(import storylisps.village.edition-audit [navigate walkthrough-turn])
(import storylisps.village.worlds.links [routes arrival-routes])

(setv box (get routes "adas-box-to-the-dry-rack")
      sleeve (get routes "a-sleeve-for-a-smaller-bird")
      results [])
(defn packed [game]
  (setv w (game.world))
  (set (gfor item (w.cargo) (object-key game.active w item))))
(defn key [route] #(route.source route.item))
(defn visit [game slug moves]
  (navigate game slug (set))
  (for [move moves] (walkthrough-turn game move))
  (assert (. (game.world) ending))
  (game.turn "What solved the problem?"))

(for [[dry paper order back] (itertools.product (arrival-routes box) (arrival-routes sleeve) [False True] [False True])]
  (setv game (village-journey "street") answers {} stages [] checks 0
        outgoing (if order [dry paper] [paper dry])
        incoming (if back [paper dry] [dry paper]))
  (for [r outgoing]
    (setv (get answers r.source)
          (visit game r.source (get (. (load-story r.source) optional-walkthroughs) r.source-goal))))
  (navigate game road-world (set))
  (assert (<= #{(key box) (key sleeve)} (packed game)))
  (setv hint (game.turn "Where can I use what I'm carrying?"))
  (for [r outgoing] (assert (in (. (get entries r.target) title) hint)))
  (for [r incoming]
    (assert (in (key r) (packed game)))
    (setv (get answers r.target) (visit game r.target r.moves))
    (assert (= (. (game.world) ending) r.ending))
    (for [[item place] (.items r.positions)]
      (assert (= (get (. (game.world) positions) item) place)))
    (.append stages [r.target r.ending (game.turn r.question)]))
  (for [slug (reversed (list answers))]
    (navigate game slug (set))
    (for [[title expected] (.items answers)]
      (setv question (+ "What solved the problem in " (. (get entries title) title) "?"))
      (assert (= expected (game.turn question)) #(question expected (game.turn question)))
      (+= checks 1)))
  (when (= dry.ending box.ending)
    (navigate game dry.target (set))
    (for [move ["go to alder boat store" "go to dry rack" "clear the bar and return the box with ida"]]
      (walkthrough-turn game move)))
  (navigate game box.source (set))
  (assert (and (in (key box) (packed game)) (not-in (key sleeve) (packed game))))
  (walkthrough-turn game "return the practice box to ada")
  (assert (= (get (. (game.world) positions) box.item) "scales-places-rest"))
  (navigate game sleeve.target (set))
  (assert (= (get (. (game.world) positions) "wing-arno-sleeve") "wing-tray"))
  (.append results {"collection" (lfor r outgoing r.source) "hint" hint "uses" stages "memory_checks" checks
                    "crossings" (len game.passages) "returned" box.item}))
(print (json.dumps results :indent 2 :ensure-ascii False))
