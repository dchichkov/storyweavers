(import pathlib random tempfile unittest)
(import unittest.mock [Mock])
(import .library [Library])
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
    (Gateway "bench" "pirates" "deck" "the shortcut, past the bench" #("shortcut"))}))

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
    (setv game (LinkedSession {"puddles" (ParkWithShortcut) "pirates" (Pirates)
                              "street" (Street) "library" (Library)} "puddles"))
    (.assertEqual self (game.toward-world "pirates") "Go to the street.")
    (.assertIn self "Bring the towel" (game.turn "Go to the shortcut."))
    (game.turn "Take the towel.")
    (.assertEqual self (game.toward-world "pirates") "Go to the shortcut, past the bench.")
    (game.turn (game.toward-world "pirates"))
    (.assertEqual self game.visited ["puddles" "pirates"])
    (.assertIn self "the towel" (game.turn "Inventory.")))

  (defn test_library_sketch_custody_is_queryable_after_departure [self]
    (for [[handoff position expected]
          [["Give the sketch to the librarian." "with-librarian" "The librarian has the sketch."]
           ["Put the sketch in the returns tray." "in-tray" "The sketch is in the returns tray."]]]
      (setv game (linked-story "street"))
      (for [command ["Go to the crossing." "Go to the library." "Take the sketch."
                     "Go to the reading room." "Ask the librarian what happened." handoff]]
        (game.turn command))
      (.assertEqual self (get (. (game.world "library") positions) "sketch") position)
      (.assertEqual self (game.turn "Who has the sketch?") expected)
      (game.turn "Go to the foyer.")
      (game.turn "Go to the street.")
      (.assertEqual self game.active "street")
      (.assertEqual self (game.turn "Where is the sketch?") expected)))

  (defn test_library_boat_uses_the_chart_and_returns_as_the_same_item [self]
    (setv game (linked-story))
    (take-park-boat game)
    (for [command ["Go to the street." "Go to the crossing." "Go to the library."
                   "Take the sketch." "Go to the reading room." "Ask the librarian what happened."
                   "Put the sketch in the returns tray." "Go to the workshop."]]
      (game.turn command))
    (.assertIn self "Fold a boat at the workshop table." (game.turn "What can I do?"))
    (for [command ["Fold a boat at the workshop table." "Take the workshop boat."
                   "Go to the reading room." "Go to the foyer." "Go to the street."
                   "Go to the blue doorstep." "Go home." "Go to the chart room."
                   "Go to the pillow harbor." "Go to the rag-rug island."]]
      (game.turn command))
    (.assertEqual self game.active "pirates")
    (.assertIn self "discover or put right" (game.turn "Sail the workshop boat past the painted shells."))
    (for [_ (range 12)]
      (when (. (game.world) ending) (break))
      (game.turn ((. (game.world) toward-beat) "sailed-workshop-boat")))
    (.assertEqual self (. (game.world) ending) "workshop-boat-past-the-reef")
    (.assertIn self "charted-channel" (. (game.world) story))
    (.assertEqual self (get (. (game.world) positions) "workshop-skiff") "island")
    (.assertIn self "the workshop in the library" (game.turn "Where did I get the workshop boat?"))
    (for [command ["Take the workshop boat." "Go to the pillow harbor." "Go to the chart room."
                   "Go to the ship." "Go to the street." "Go to the crossing."
                   "Go to the library." "Go to the reading room." "Go to the workshop."
                   "Drop the workshop boat."]]
      (game.turn command))
    (.assertEqual self (get (. (game.world "library") positions) "workshop-boat") "workshop")
    (.assertEqual self (get (. (game.world "pirates") positions) "workshop-skiff") "away")
    (.assertEqual self (game.turn "Where is the paper boat?") "You have the paper boat with you.")
    (.assertIn self "at the workshop in the library" (game.turn "Where is the workshop boat?"))
    (.assertIn self "charted a route" (game.turn "What solved the problem in Pirates?")))

  (defn test_street_and_alderbank_deliveries_follow_their_prerequisites [self]
    (setv game (linked-story "street"))
    (.assertIn self "haven't visited Alderbank" (game.turn "What solved the problem in Alderbank?"))
    (game.turn "Go to the crossing.")
    (.assertIn self "discover or put right" (game.turn "Offer to return the book for Mrs Reed."))
    (.assertIn self "discover or put right" (game.turn "Give the return receipt to Mrs Reed."))
    (for [command ["Ask Mrs Reed what happened." "Go to the bus stop." "Search the timetable."
                   "Take the library card." "Go to the crossing." "Give the library card to Mrs Reed."
                   "Offer to return the book for Mrs Reed." "Go to Alderbank." "Go to the hall."
                   "Go to the notice board."]]
      (game.turn command))
    (.assertIn self "protect the notice first" (game.turn "Ask Ida for a mending reminder."))
    (game.turn "Ask Ida how to help.")
    (game.turn "Tell Ida about the rain.")
    (.assertIn self "Ask Ida Vale for a mending reminder." (game.turn "What can I do?"))
    (.assertIn self "Saturday at 14:00" (game.turn "Ask Ida for a mending reminder."))
    (for [command ["Go to the hall." "Go to Wren Lane." "Go to the street." "Go to the library."
                   "Take the sketch." "Go to the reading room." "Ask the librarian what happened."
                   "Give the sketch to the librarian." "Return the borrowed book to the librarian."
                   "Go to the foyer." "Post the mending reminder on the community board."]]
      (game.turn command))
    (.assertIn self "Saturday at 14:00" (game.turn "Examine the community board."))
    (game.turn "Go to the street.")
    (.assertIn self "stamped receipt" (game.turn "Give the return receipt to Mrs Reed."))
    (.assertIn self "The library receipt is tucked behind it" (game.turn "Examine Mrs Reed."))
    (for [command ["Go to the blue doorstep." "Go home."]] (game.turn command))
    (.assertEqual self game.active "pirates")
    (.assertIn self "returns shelf" (game.turn "Where is Mrs Reed's book?"))
    (.assertIn self "stamped return receipt" (game.turn "Where is Mrs Reed's receipt?"))
    (.assertIn self "community board" (game.turn "Where is the mending reminder?"))
    (.assertIn self "covered end" (game.turn "What solved the problem in Alderbank?"))
    (.assertIn self "entrusted the lost sketch" (game.turn "What solved the problem in the library?")))

  (defn test_carry_paper_boat_through_three_worlds_and_back [self]
    (setv game (linked-story))
    (.assertIn self "first go to the bench" (game.turn "Go to the street."))
    (.assertEqual self game.active "puddles")
    (take-park-boat game)
    (get-home game)
    (.assertEqual self game.active "pirates")
    (.assertIn self "The finish line's at the far pillow" (game.look))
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
    (.assertEqual self (set (gfor row samples (get row "ending")))
      #{"boat-through-gate" "raft-past-reef" "park-boat-past-the-gate" "workshop-boat-past-the-reef"})
    (.assertEqual self (set (gfor row samples (get row "library_ending"))) #{"handed-sketch" "shelved-sketch"})
    (.assertEqual self (set (gfor row samples (get row "carried_workshop_boat"))) #{True False})
    (.assertTrue self (any (gfor row samples (get row "carried_skiff_back"))))
    (.assertTrue self (any (gfor row samples (get row "helped_mrs_reed"))))
    (.assertTrue self (any (gfor row samples (get row "returned_workshop_boat"))))
    (.assertEqual self (set (gfor row samples (get row "alderbank_ending"))) #{None "moved-notice" "covered-in-place"})
    (for [row samples]
      (.assertEqual self (get row "worlds_visited")
        (if (get row "alderbank_ending") ["puddles" "street" "alderbank" "library" "pirates"]
          ["puddles" "street" "library" "pirates"]))
      (.assertEqual self (get row "returned_reed_book") (get row "helped_mrs_reed"))
      (.assertEqual self (get row "delivered_reed_receipt") (get row "returned_reed_book"))
      (.assertEqual self (get row "posted_mending_reminder") (bool (get row "alderbank_ending")))
      (when (get row "used_paper_skiff") (.assertEqual self (get row "boat_path") "float-and-carry"))
      (when (= (get row "ending") "workshop-boat-past-the-reef")
        (.assertTrue self (get row "carried_workshop_boat")))
      (setv answers (dfor pair (get row "questions") #((get pair "world") (get pair "question")) (get pair "answer"))
            custody (if (= (get row "library_ending") "handed-sketch")
                      "The librarian has the sketch." "The sketch is in the returns tray."))
      (.assertEqual self (get answers #("library" "Who has the sketch?")) custody)
      (.assertEqual self (get answers #("pirates" "Where is the sketch?")) custody)
      (when (get row "returned_reed_book")
        (.assertIn self "returns shelf" (get answers #("pirates" "Where is Mrs Reed's book?")))
        (.assertIn self "stamped return receipt" (get answers #("pirates" "Where is Mrs Reed's receipt?"))))
      (when (get row "posted_mending_reminder")
        (.assertIn self "community board" (get answers #("pirates" "Where is the mending reminder?"))))
      (when (get row "carried_workshop_boat")
        (.assertIn self "the workshop in the library" (get answers #("pirates" "Where did I get the workshop boat?"))))
      (when (!= (get row "boat_path") "float-and-carry")
        (.assertIn self "in the park" (get answers #("pirates" "Where is the boat from the park?"))))
      (for [pair (get row "questions")]
        (.assertEqual self (get pair "answer") (get (get (get row "turns") (- (get pair "turn") 1)) "reply"))
        (.assertNotIn self "I don't know that command" (get pair "answer"))))))

(when (= __name__ "__main__") (unittest.main))
