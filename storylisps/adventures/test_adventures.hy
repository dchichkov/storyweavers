(import pathlib tempfile unittest)
(import unittest.mock [Mock])
(import .pirates [Pirates])
(import .puddles [Puddles])
(import .runtime [AdventureSession])
(import .sampling [playthroughs story-key])
(import ..rule-log [RuleLog])

(defclass AdventureTests [unittest.TestCase]
  (defn test_puddles_protection_uses_the_item_worn [self]
    (for [[gear wet] [#("raincoat" True) #("rain boots" False)]]
      (setv session (AdventureSession (Puddles)))
      (session.turn (+ "Wear the " gear "."))
      (session.turn "Go to the path.")
      (session.turn "Jump in the puddle.")
      (.assertEqual self (session.world.wet? "shoes") wet)
      (session.turn "Go to the bench.")
      (when wet
        (session.turn "Dry the shoes.")
        (.assertFalse self (session.world.wet? "shoes")))
      (session.turn "Show the shoes to Mum.")
      (.assertIsNotNone self session.world.ending)))

  (defn test_learning_rolls_back_after_a_failed_action [self]
    (with [folder (tempfile.TemporaryDirectory)]
      (setv log (RuleLog (/ (pathlib.Path folder) "rules.sqlite3") "pirates")
            propose (Mock :return-value "(rule (grab ?item and rush to ?cave) (take ?item) (go ?cave))")
            session (AdventureSession (Pirates) :propose propose :rule-log log))
      (.assertIn self "too dark" (session.turn "Go to the cave."))
      (.assert-not-called propose)
      (.assertIn self "too dark" (session.turn "Grab the map and rush to the cave."))
      (.assertEqual self session.world.location "deck")
      (.assertFalse self (session.world.carried? "map"))
      (.assertEqual self session.rules [])
      (.assertEqual self (.load log session.compile-rule) [])))

  (defn test_learned_rule_reopens_offline_in_its_world [self]
    (with [folder (tempfile.TemporaryDirectory)]
      (setv path (/ (pathlib.Path folder) "rules.sqlite3")
            log (RuleLog path "puddles")
            rule "(rule (cannonball into ?spot) (jump ?spot))"
            propose (Mock :return-value rule)
            session (AdventureSession (Puddles) :propose propose :rule-log log))
      (session.turn "Go to the path.")
      (.assertTrue self (.startswith (session.turn "Cannonball into the puddle.") "Learned "))
      (.assertEqual self (session.turn "/rules") rule)
      (setv offline (AdventureSession (Puddles) :rule-log log)
            other (AdventureSession (Pirates) :rule-log (RuleLog path "pirates")))
      (.assertEqual self (other.turn "/rules") "")
      (offline.turn "Wear the rain boots.")
      (offline.turn "Go to the path.")
      (.assertIn self "shoes stay dry" (offline.turn "Cannonball into the puddle."))
      (.assertFalse self (offline.world.wet? "shoes"))))

  (defn test_sampling_runs_distinct_repeatable_routes [self]
    (setv worlds {"puddles" Puddles "pirates" Pirates}
          samples (list (playthroughs worlds 60 27 :premise "classic")))
    (.assertEqual self samples (list (playthroughs worlds 60 27 :premise "classic")))
    (.assertGreater self (len (set (gfor sample samples #((get sample "world") (get sample "route"))))) 80)
    (.assertTrue self (all (gfor sample samples (get sample "ending"))))
    (.assertTrue self (all (gfor sample samples (not (get sample "learned_rules")))))
    (for [sample samples pair (get sample "questions")]
      (.assertEqual self (get pair "answer") (get (get (get sample "turns") (- (get pair "turn") 1)) "reply"))
      (.assertNotIn self "I don't know that command" (get pair "answer"))))

  (defn test_live_sampling_uses_fresh_rule_sets [self]
    (setv turtle-rule "(rule (set ?thing loose) (free ?thing))"
          propose (Mock :side-effect (fn [command state rules feedback]
            (when (= command "set the trapped turtle loose") turtle-rule)))
          worlds {"pirates" Pirates}
          samples (list (playthroughs worlds 30 27 :proposer-for (fn [world] propose) :premise "turtle-rescue")))
    (.assertTrue self (all (gfor sample samples (get sample "ending"))))
    (.assertEqual self (lfor row samples (get row "route"))
      (lfor row (playthroughs worlds 30 27 :premise "turtle-rescue") (get row "route")))
    (.assertGreater self (len (lfor sample samples :if (in turtle-rule (get sample "learned_rules")) sample)) 1)
    (.assertTrue self (all (gfor call propose.call_args_list (not (get call.args 2))))))

  (defn test_navigation_respects_the_dark_cave_from_the_tunnel [self]
    (setv world (Pirates) world.location "tunnel")
    (.assertEqual self (world.finish-command) "Go to the rag-rug island.")
    (.assertNotIn self "cave" (world.travel-options)))

  (defn test_question_answers_follow_a_multistep_discovery [self]
    (setv propose (Mock) session (AdventureSession (Puddles) :propose propose))
    (session.turn "Go to the path.")
    (session.turn "Go to the footbridge.")
    (.assertIn self "first" (session.turn "Search the reeds."))
    (.assertIn self "haven't found" (session.turn "Where is the orange mitten?"))
    (session.turn "Ask Ada what happened.")
    (session.turn "Search the reeds.")
    (session.turn "Take the orange mitten.")
    (.assertIn self "carrying" (session.turn "Where is the orange mitten?"))
    (session.turn "Return the mitten to Ada.")
    (.assertIn self "looked in the reeds" (session.turn "How did Ada get her mitten back?"))
    (.assertIn self "Ada" (session.turn "Who is here?"))
    (session.turn "Go to the path.")
    (.assertEqual self (session.turn "Where was I before this?") "You came from the footbridge.")
    (.assert-not-called propose))

  (defn test_story_key_counts_consequences_only [self]
    (setv world (Puddles) world.ending "clean-shoes")
    (world.note "sailed-still-water" "A boat stayed close.")
    (setv before (story-key world))
    (world.travel "shelter")
    (.assertEqual self before (story-key world))
    (world.note "mended-pinwheel" "It spins.")
    (.assertNotEqual self before (story-key world)))

  (defn test_sampled_premises_reach_all_resolutions_without_classic_objectives [self]
    (for [[name world-type] (.items {"puddles" Puddles "pirates" Pirates})]
      (setv samples (list (playthroughs {name world-type} 100 27)))
      (.assertTrue self (all (gfor sample samples (get sample "ending"))))
      (for [[premise episode] (.items world-type.episodes)]
        (setv episodes (lfor sample samples :if (= (get sample "premise") premise) sample))
        (.assertEqual self (len episodes) 20)
        (.assertEqual self (set (gfor sample episodes (get sample "plot_resolution"))) (set episode.outcomes))
        (for [sample episodes]
          (.assertNotIn self "opened-treasure" (get sample "story_events"))
          (.assertIn self "What solved the problem?" (lfor pair (get sample "questions") (get pair "question")))))))

  (defn test_reply_only_finishes_once_it_is_back_in_the_bottle [self]
    (setv world (Pirates))
    (world.start-episode "bottle-letter")
    (setv session (AdventureSession world))
    (.assertIn self "Write a reply" (session.turn "What am I trying to do?"))
    (for [command ["Uncork the message bottle." "Go to the rag-rug island."
                   "Go to the pillow harbor." "Go to the chart room." "Take the short pencil."
                   "Write a reply beside the blank chart."]]
      (session.turn command))
    (.assertTrue self (session.world.carried? "reply"))
    (.assertIsNone self session.world.ending)
    (for [room ["the pillow harbor" "the rag-rug island" "the blanket tunnel"]]
      (session.turn (+ "Go to " room ".")))
    (session.turn "Leave the reply in the message bottle.")
    (.assertEqual self session.world.ending "reply-left")
    (.assertIn self "sender" (session.turn "What solved the problem?"))))

(when (= __name__ "__main__") (unittest.main))
