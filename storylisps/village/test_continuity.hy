"Persistence, counterfactuals and save boundaries. All of these run offline."
(import json unittest)
(import pathlib [Path])
(import tempfile [TemporaryDirectory])
(import storylisps.village.continuity :as c)
(import storylisps.village.relay :as relay)
(import .edition [chapters village-journey load-story])
(import .edition-audit [walkthrough-turn checked-turn])

(setv route [c.boat c.shop c.bottle c.pebbles])

(defn read-walk [[seed 0] [count 8] [path None] [worlds route]]
  (list (c.walk chapters worlds seed count c.boat path)))

(defn command-answer [row command]
  (next (gfor t (get row "turns") :if (= (get t "command") command) (get t "reply"))))

(defclass ContinuityTests [unittest.TestCase]
  (defn test_sues_memory_needs_her_own_cloth_choice [self]
    (setv source "kingfisher-sue-hale-rain-hat" cloth "kingfisher-step-turn-cloth"
          target "kingfisher-sue-handle-loop" pair [cloth target] state (c.empty-state)
          (get state "visits" source) {"chapter" 1 "present" ["sue-hale"] "resolution" "fold-end"}
          game (village-journey target :state state :selected pair))
    (.assertEqual self (c.remembered-choice game) "fit-loop")
    (.assertNotIn self "recall" game.changes)
    (setv [first later] (list (chapters pair 1 2 cloth (relay.book []) state 2)))
    (.assertIn self "give-cloth" (get first "story_events"))
    (.assertIn self "choose-own-cloth" (get later "story_events"))
    (.assertIn self "I pressed a paper pocket" (get later "story"))
    (.assertIn self "recall" (get later "changes")))

  (defn test_unplanned_bag_does_not_start_half_a_test [self]
    (setv source "coppermead-corner-call-or-describe" target "coppermead-tray-door-sort-note"
          pair [source target] links (relay.book [])
          [first later] (list (chapters pair 5 2 source links (c.empty-state) 2)))
    (.assertIn self "give-spare" (get first "story_events"))
    (.assertNotIn self "place-import" (get later "story_events"))
    ;; When the handoff is planned, the visitor still performs the entire test.
    (setv [_ planned] (list (chapters pair 5 2 source links (c.empty-state) 1)))
    (.assertEqual self (get planned "connection") "portable")
    (for [event ["place-import" "test-import" "return-import"]]
      (.assertIn self event (get planned "story_events"))))

  (defn test_new_advice_even_if_same_ending [self]
    (setv option {"key" "new-end" "goal" "draw-ending"} prior {"resolution" "draw-ending"})
    (.assertTrue self (c.prefer-memory prior option))
    (.assertTrue self (c.prefer-memory (| prior {"advice" "old-end"}) option))
    (.assertFalse self (c.prefer-memory (| prior {"advice" "new-end"}) option)))
  (defn test_resume_inside_chain_and_across_circuit [self]
    (with [directory (TemporaryDirectory)]
      (setv path (/ (Path directory) "walk.json")
            prefix (read-walk 0 1 path))
      (.assertEqual self (get prefix 0 "next") c.shop)
      (+= prefix (read-walk 0 3 path))
      (setv data (json.loads (.read-text path)))
      (.assertEqual self (get data "current" "loan" "status") "out")
      (+= prefix (read-walk 0 1 path))
      (+= prefix (read-walk 0 7 path))
      (.assertEqual self prefix (read-walk 0 12))
      (.assertEqual self (get (json.loads (.read-text path)) "current" "loan" "status") "returned")))

  (defn test_ward_against_wrong_resume [self]
    (with [directory (TemporaryDirectory)]
      (setv path (/ (Path directory) "walk.json"))
      (read-walk 0 2 path)
      (with [_ (self.assertRaises ValueError)] (read-walk 7 1 path))
      (with [_ (self.assertRaises ValueError)] (read-walk 0 1 path (cut route 0 2)))
      (setv data (json.loads (.read-text path)) (get data "current" "sales") 99)
      (.write-text path (json.dumps data))
      (with [_ (self.assertRaises ValueError)] (read-walk 0 1 path))))

  (defn test_not_just_a_repeated_gift [self]
    (setv rows (read-walk 0 12) gift (get (. (relay.published) outgoing) c.boat)
          key #(c.boat (relay.parcel gift))
          events (lfor r rows x (get r "changes") x))
    (.assertEqual self events ["gift" "borrow" "stand-in" "cue" "return" "spin"])
    (.assertIn self "one finger" (get rows 4 "story"))
    (.assertIn self "spokes disappear" (get (next (gfor r rows :if (in "spin" (get r "changes")) r)) "story"))
    (.assertEqual self (get rows 4 "wheel_holder") "pack")
    (.assertEqual self (get rows 5 "wheel_holder") c.oona)
    (.assertIn self "Oona Bell" (command-answer (get rows 5) c.receipt))
    (for [r (cut rows 4 6) p (get r "passages")] (.assertEqual self (.count (get p "cargo") key) 1))
    (for [r (cut rows 6 None) p (get r "passages")] (.assertNotIn self key (get p "cargo"))))

  (defn test_sound_changes_a_later_game [self]
    (for [[seed goal] [[0 "new-end"] [2 "old-end"]]]
      (setv rows (read-walk seed)
            r (next (gfor row rows :if (in "return" (get row "changes")) row)))
      (.assertEqual self (get r "promise") goal)
      (.assertEqual self (get r "resolution") goal)
      (.assertIn self "wheel-cue" (get r "story_events"))
      (.assertIn self "wheel-return" (get r "story_events"))))

  (defn test_without_the_shop [self]
    (setv rows (read-walk 0 6 None [c.boat c.bottle c.pebbles]))
    (.assertFalse self (any (gfor row rows (get row "changes"))))
    (for [r (cut rows 3 None)]
      (setv prior (get rows (- (get r "prior") 1)))
      (.assertEqual self (get prior "world") (get r "world"))
      (.assertNotEqual self (get prior "resolution") (get r "resolution"))
      (.assertIn self (command-answer prior "What solved the problem?") (command-answer r c.last-time))))

  (defn test_witness_rule [self]
    (for [[seed outcome phrase] [[0 "draw-ending" "Farther this way"] [1 "move-end" "Even if there's a storm"]]]
      (setv rows (read-walk seed 2 None [c.boat c.telling]) row (get rows 1))
      (.assertIn self "recall" (get row "changes"))
      (.assertEqual self (get row "resolution") outcome)
      (.assertIn self phrase (get row "story"))
      (.assertEqual self (get row "shared_item") "tara-crow-toy-boat")
      (.assertIn self (if (= seed 0) "tray" "basin")
        (command-answer row "Where did I last see Tara's toy boat?"))
      (.assertIn self (command-answer (get rows 0) "What solved the problem?")
        (command-answer row "What do I remember about Tara Crow?"))))

  (defn test_no_telepathy [self]
    (setv state (c.empty-state) (get state "visits" c.boat)
             {"present" [] "resolution" "old-end" "chapter" 1}
          game (village-journey c.telling :state state :selected route))
    (.assertIsNone self (c.remembered-choice game))
    (.assertIn self "no earlier" (game.turn "What do I remember about Tara Crow?"))
    (.assertIn self "can't see" (game.turn "What do I remember about Oona Bell?"))
    (.assertIn self "hasn't offered" (game.turn c.borrow))
    (.assertIn self "no wheel" (game.turn c.repay))
    (.assertIsNone self (get state "loan")))

  (defn test_gift_and_answers_survive_a_new_game [self]
    (setv state (c.empty-state) links (relay.published) r (get links.outgoing c.boat))
    (list (chapters [c.boat c.shop] 0 2 c.boat links state))
    (setv game (village-journey c.shop :links (c.fresh-links state links) :state state :selected route))
    (.assertEqual self (game.turn r.question) r.after)
    (.assertIn self "Oona Bell" (game.turn c.receipt))
    (.assertIn self "The Flag That Tried to Sail" (game.turn "Where did I get the blue wind wheel?"))
    (.assertNotIn self c.boat (. (c.fresh-links state links) outgoing)))

  (defn test_same_seed_and_different_past [self]
    (setv rows [])
    (for [seed [0 1]]
      (setv state (c.empty-state))
      (list (chapters [c.boat] seed 1 c.boat (relay.book []) state))
      (.append rows (next (chapters [c.telling] 42 1 c.telling (relay.book []) state 2))))
    (.assertEqual self (get rows 0 "opening") (get rows 1 "opening"))
    (.assertEqual self (lfor row rows (get row "resolution")) ["draw-ending" "move-end"]))

  (defn test_short_loans_do_not_leave_with_the_visitor [self]
    (for [[slug end owner] [["primrose-cake-shop-order-spike-location-marker" "hand-end" "sacha-noel"]
                           ["coppermead-pond-watch-hut-log-bench-bench-brush" "visitor-end" "june-cope"]
                           ["maplefold-mina-soto-measuring-cup" "loan-end" "mina-soto"]]]
      (setv game (village-journey slug))
      (for [cmd (get (. (load-story slug) walkthroughs) end)] (walkthrough-turn game cmd))
      (setv [id who cmd] (c.due (game.world)))
      (.assertEqual self owner who)
      (when (= owner "mina-soto")
        (.assertIn self "isn't here" (game.turn cmd))
        (.assertTrue self ((. (game.world) carried?) id)))
      (.assertEqual self (c.settle game (fn [command advance] (checked-turn game command))) id)
      (.assertEqual self (get (. (game.world) positions) id) owner)
      (.assertIsNone self (c.due (game.world)))
      (.assertIn self "return-local-loan" (. (game.world) story))))

  (defn test_no_gift_from_a_name_alone [self]
    (setv state (c.empty-state)
          game (village-journey c.bottle :state state :selected route))
    (.assertIn self "hasn't offered" (game.turn c.borrow))
    (.assertEqual self ((. (game.world) cargo)) [])
    (.assertEqual self state (c.empty-state))))
