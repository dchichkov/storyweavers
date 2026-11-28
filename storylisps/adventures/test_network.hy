(import pathlib random tempfile unittest)
(import unittest.mock [Mock])
(import .linked-story [linked-story sample-journey])
(import .network [LinkedSession])
(import .pirates [Pirates])
(import .puddles [Puddles])
(import .runtime [Gateway])
(import .street [Street])
(import ..rule-log [RuleLog])
(import ..rules [RuleError])

(defclass ParkWithShortcut [Puddles]
  (setv gateways (| Puddles.gateways {"shortcut"
    (Gateway "bench" "pirates" "deck" "the shortcut" #())}))

  (defn before-departure [self id]
    (when (and (= id "shortcut") (not (self.carried? "towel")))
      (raise (RuleError "Bring the towel through the shortcut.")))))

(defn take-park-boat [game]
  (for [command ["Fold the scrap paper." "Go to the willow hollow." "Launch the paper boat at the still pool."
                 "Take the paper boat." "Go to the shelter." "Go to the bench."]]
    (game.turn command)))

(defn get-home [game]
  (for [command ["Go to the street." "Go to the crossing." "Go to the blue doorstep." "Go home."]]
    (game.turn command)))

(defclass NetworkTests [unittest.TestCase]
  (defn test_worlds_can_declare_a_direct_conditional_link [self]
    (setv game (LinkedSession {"puddles" (ParkWithShortcut) "pirates" (Pirates) "street" (Street)} "puddles"))
    (.assertEqual self (game.toward-world "pirates") "Go to the street.")
    (.assertIn self "Bring the towel" (game.turn "Go to the shortcut."))
    (game.turn "Take the towel.")
    (.assertEqual self (game.toward-world "pirates") "Go to the shortcut.")
    (game.turn "Go to the shortcut.")
    (.assertEqual self game.visited ["puddles" "pirates"])
    (.assertIn self "the towel" (game.turn "Inventory.")))

  (defn test_carry_paper_boat_through_three_worlds_and_back [self]
    (setv game (linked-story))
    (.assertIn self "first go to the bench" (game.turn "Go to the street."))
    (.assertEqual self game.active "puddles")
    (take-park-boat game)
    (get-home game)
    (.assertEqual self game.active "pirates")
    (.assertTrue self ((. (game.world) carried?) "park-skiff"))
    (.assertIn self "folded it at the shelter" (game.turn "Where did I get this paper skiff?"))
    (.assertIn self "picked it up again at the willow hollow" (game.turn "Where did I get the paper boat?"))
    (.assertIn self "wearing the white shoes" (game.turn "Inventory"))
    (.assertEqual self (game.turn "Drop the white shoes.") "Take it off first.")
    (game.turn "Go to the chart room.")
    (game.turn "Go to the pillow harbor.")
    (.assertIn self "between the bricks" (game.turn "Sail the paper skiff past the harbor gate."))
    (.assertFalse self (in "opened-harbor" (. (game.world) story)))
    (.assertEqual self (. (game.world) ending) "park-boat-past-the-gate")
    (game.turn "Take the paper skiff.")
    (for [command ["Go to the chart room." "Go to the ship." "Go to the street."
                   "Go to the crossing." "Go to the park gate." "Go to the park."]]
      (game.turn command))
    (.assertEqual self game.active "puddles")
    (.assertTrue self ((. (game.world) carried?) "boat"))
    (.assertEqual self (get (. (game.world "pirates") positions) "park-skiff") "away")
    (.assertEqual self (get (. (game.world "street") positions) "puddles-boat") "away")
    (.assertEqual self (. (game.world) ending) "little-harbor")
    (.assertIn self "bag holds the paper boat" ((. (game.world) inventory)))
    (.assertEqual self game.visited ["puddles" "street" "pirates"]))

  (defn test_luggage_stays_where_dropped_and_can_be_retrieved [self]
    (setv game (linked-story "puddles" "classic"))
    (game.turn "Take the towel.")
    (game.turn "Go to the street.")
    (game.turn "Drop the towel.")
    (game.turn "Go to the park.")
    (.assertIn self "park gate in the street" (game.turn "Where is the towel?"))
    (.assertIn self "out of reach" (game.turn "Take the towel."))
    (game.turn "Go to the street.")
    (.assertEqual self (game.turn "Take the towel.") "You pick up the towel.")
    (game.turn "Go to the park.")
    (.assertTrue self ((. (game.world) carried?) "towel")))

  (defn test_rejected_crossing_does_not_commit_movement_or_cargo [self]
    (setv game (linked-story "puddles" "classic"))
    (game.turn "Pack the towel then go to the street and examine it.")
    (.assertIn self "last action"
      (game.turn "/teach (rule (pack ?thing then go to ?place and examine it) (take ?thing) (go ?place) (look-at ?thing))"))
    (.assertEqual self game.active "puddles")
    (.assertEqual self game.passages [])
    (.assertEqual self game.memory [])
    (.assertEqual self (get (. (game.world) positions) "towel") "bench")
    (.assertEqual self (. (game.world "street") imports) {})
    (.assertEqual self (game.turn "/rules") ""))

  (defn test_learned_crossing_rule_stays_with_departure_world [self]
    (with [folder (tempfile.TemporaryDirectory)]
      (setv path (/ (pathlib.Path folder) "rules.sqlite3")
            logs (fn [world] (RuleLog path world))
            rule "(rule (head inside to ?place) (go ?place))"
            propose (Mock :return-value rule)
            game (linked-story "street" :log-for logs
                :proposer-for (fn [kind] (when (= kind.title "The Street") propose))))
      (for [command ["Go to the crossing." "Go to the blue doorstep."]] (game.turn command))
      (.assertIn self "Learned" (game.turn "Head inside to the house."))
      (.assertEqual self game.active "pirates")
      (.assertEqual self (game.turn "/rules") "")
      (game.turn "Go to the street.")
      (.assertEqual self (game.turn "/rules") rule)
      (setv offline (linked-story "street" :log-for logs))
      (for [command ["Go to the crossing." "Go to the blue doorstep."]] (offline.turn command))
      (.assertIn self "sofa ship" (offline.turn "Head inside to the house."))
      (.assertEqual self offline.active "pirates")
      (.assert-called-once propose)))

  (defn test_sampler_exercises_each_causal_outcome [self]
    (setv rng (random.Random 27)
          samples (lfor i (range 1 81) (sample-journey i (random.Random (.getrandbits rng 64)) 27 "puddles" None)))
    (.assertEqual self (set (gfor row samples (get row "ending"))) #{"boat-through-gate" "raft-past-reef" "park-boat-past-the-gate"})
    (.assertTrue self (any (gfor row samples (get row "carried_skiff_back"))))
    (.assertTrue self (any (gfor row samples (get row "helped_mrs_reed"))))
    (for [row samples]
      (.assertEqual self (get row "worlds_visited") ["puddles" "street" "pirates"])
      (.assertEqual self (get row "used_paper_skiff") (= (get row "boat_path") "float-and-carry"))
      (for [pair (get row "questions")]
        (.assertEqual self (get pair "answer") (get (get (get row "turns") (- (get pair "turn") 1)) "reply"))
        (.assertNotIn self "I don't know that command" (get pair "answer"))))))

(when (= __name__ "__main__") (unittest.main))
