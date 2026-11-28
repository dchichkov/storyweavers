(import io json unittest)
(import unittest.mock [Mock patch])
(import .blocks [Session])
(import .proposer [luna-proposer])
(import .world [World])

(setv toggle "(rule (toggle ?toy between the box and the table) (if (at ?toy box) (move ?toy table) (move ?toy box)))"
      red-toggle "Toggle the big red block between the box and the table."
      cube-toggle "Toggle the small red cube between the box and the table.")

(defclass BlocksTests [unittest.TestCase]
  (defn test-ambiguity-does-not-request-a-rule [self]
    (setv propose (Mock)
          session (Session :propose propose))
    (setv reply (session.turn "Grasp the pyramid."))
    (for [id ["B2" "B4" "B5"]] (.assertIn self id reply))
    (.assertEqual self (session.turn "The blue one.") "OK.")
    (.assertEqual self (session.turn "What are you holding?") "The blue pyramid.")
    (.assertEqual self (session.turn "Pick up the boat.") "I can't find 'the boat'.")
    (.assert-not-called propose))

  (defn test-appendix-f-seed-and-geometry [self]
    (setv world (World))
    (.assertEqual self (len (world.facts)) 73)
    (.assertEqual self world.support
      {"b1" "table" "b2" "b1" "b3" "table" "b4" "box" "b5" "b3"
       "b6" "table" "b7" "b6" "b10" "table" "box" "table"})
    (.assertIn self #("at" "b1" #(0o100 0o100 0)) (world.facts))
    (.assertEqual self (get world.positions "b1") #(0o110 0o100 0)))

  (defn test-original-opening-clears-and-releases-the-hand [self]
    (setv propose (Mock) session (Session :propose propose))
    (.assertEqual self (session.turn "Pick up a big red block.") "OK.")
    (.assertEqual self session.world.holding "b6")
    (.assertEqual self (get session.world.support "b7") "table")
    (.assertNotIn self "b6" session.world.support)
    (.assertEqual self
      (session.turn "Find a block taller than the one you are holding and place it inside the box.")
      "OK.")
    (.assertIsNone self session.world.holding)
    (.assertEqual self (get session.world.support "b6") "table")
    (.assertEqual self (session.turn "What is inside the box?") "The blue pyramid, the blue block.")
    (.assertEqual self (session.turn "What is the pyramid supported by?") "The box.")
    (.assertEqual self (session.turn "How many blocks are not in the box?") "4")
    (.assert-not-called propose))

  (defn test-group-placement-support-and-containment [self]
    (setv session (Session))
    (.assertEqual self (session.turn "Put two pyramids into the box.") "OK.")
    (.assertEqual self (len (lfor item ["b2" "b4" "b5"] :if (session.world.at? item "box") item)) 2)
    (.assertEqual self (session.turn "Put the blue pyramid on the blue block.") "OK.")
    (.assertEqual self (get session.world.support "b4") "b10")
    (.assertFalse self (session.world.at? "b4" "box"))
    (.assertTrue self (session.world.above-support? "b4" "table")))

  (defn test-impossible-native-action-rolls-back-and-does-not-fall-through [self]
    (setv propose (Mock) session (Session :propose propose)
          before (session.world.facts))
    (.assertEqual self (session.turn "Put the large red block on the blue pyramid.")
      "A pyramid has a pointed top.")
    (.assertEqual self (session.world.facts) before)
    (.assertEqual self session.world.events [])
    (.assert-not-called propose))

  (defn test-learned-stack-category-and-history [self]
    (setv session (Session))
    (.assertEqual self (session.turn "Take the small red cube.") "OK.")
    (.assertEqual self (session.turn "Set it down.") "OK.")
    (.assertEqual self
      (session.turn "A \"steeple\" is a stack that contains two green cubes and a pyramid.")
      "I understand.")
    (.assertEqual self (session.turn "Are there any steeples now?") "No.")
    (.assertEqual self (session.turn "Build one.") "OK.")
    (.assertEqual self (session.turn "Are there any steeples now?") "Yes.")
    (.assertEqual self (session.turn "Call the tallest block \"spire\".") "OK.")
    (.assertEqual self (session.turn "What color is spire?") "Blue.")
    (.assertIn self "small green pyramid"
      (session.turn "What did the small red cube support before you picked it up?")))

  (defn test-direct-and-transitive-support-are-distinct [self]
    (setv session (Session))
    (.assertEqual self (session.turn "Stack the small red cube, the large red block, and the green pyramid.") "OK.")
    (.assertIn self "directly on the surface"
      (session.turn "How many objects are on top of the large red block?"))
    (.assertEqual self (session.turn "1") "1")
    (.assertIn self "anywhere above"
      (session.turn "How many objects are on top of the large red block?"))
    (.assertEqual self (session.turn "2") "2"))

  (defn test-proposal-runs-and-reuses-both-branches [self]
    (setv propose (Mock :return-value toggle)
          session (Session :propose propose))
    (.assertTrue self (.startswith (session.turn red-toggle) "Learned "))
    (.assertTrue self (session.world.at? "b6" "box"))
    (.assertEqual self (session.turn cube-toggle) "OK.")
    (.assertTrue self (session.world.at? "b1" "box"))
    (.assertEqual self (session.turn red-toggle) "OK.")
    (.assertTrue self (session.world.at? "b6" "table"))
    (.assertEqual self (session.turn "Pick up the big red block.") "OK.")
    (.assert-called-once propose))

  (defn test-failed-candidate-rolls-back-marks-and-moves [self]
    (setv session (Session)
          before (session.look)
          rules (session.turn "/rules"))
    (session.turn "Pack the big red block and the table.")
    (.assertEqual self
      (session.turn "/teach (rule (pack ?a and ?b) (mark ?a packed) (move ?a box) (move ?b box))")
      "Choose a movable block or pyramid.")
    (.assertEqual self (session.look) before)
    (.assertEqual self (session.turn "/rules") rules)
    (.assertEqual self (session.turn "What are you holding?") "Nothing."))

  (defn test-invalid-rule-can-be-corrected [self]
    (setv session (Session))
    (session.turn red-toggle)
    (for [source ["(rule (toggle ?a) (move ?a box))"
                  "(rule (toggle ?a between the box and the table) (open ?a))"
                  "(rule (toggle ?a between the box and the table) (move ?a box)"
                  "(rule (toggle ?a between the box and the table) (move ?a box)) (extra)"]]
      (with [(self.subTest :source source)]
        (.assertTrue self (.startswith (session.turn (+ "/teach " source)) "Rule rejected."))))
    (.assertTrue self (.startswith (session.turn (+ "/teach " toggle)) "Learned ")))

  (defn test-luna-gets-one-retry-with-the-rejection [self]
    (setv invalid "(rule (toggle ?toy) (move ?toy box))"
          propose (Mock :side-effect [invalid toggle])
          session (Session :propose propose))
    (.assertTrue self (.startswith (session.turn red-toggle) "Learned "))
    (.assertEqual self propose.call_count 2)
    (.assertEqual self (get propose.call_args.args 3)
      {"rule" invalid "error" "The pattern does not match the missing command."}))

  (defn test-new_rule_can_add_and_consult_a_fact [self]
    (setv session (Session :propose (Mock :return-value
                   "(rule (inspect ?a) (if (marked ?a inspected) (unmark ?a inspected) (mark ?a inspected)))"))
          rules (session.turn "/rules"))
    (.assertIn self "Which do you mean" (session.turn "Inspect the pyramid."))
    (.assertEqual self (session.turn "/rules") rules)
    (.assertTrue self (.startswith (session.turn "The blue one.") "Learned "))
    (.assertIn self "blue pyramid (B4) is in the box, marked inspected" (session.look))
    (.assertEqual self (session.turn "Inspect the blue pyramid.") "OK.")
    (.assertNotIn self "marked inspected" (session.look)))

  (defn test-luna-response-wires-through-to-the-world [self]
    (setv response (io.BytesIO (.encode (json.dumps {"output"
                    [{"type" "reasoning"}
                     {"type" "message" "content" [{"type" "output_text" "text" toggle}]}]}))))
    (with [send (patch "storylisps.proposer.urlopen" :return-value response)]
      (setv session (Session :propose (luna-proposer "test-key")))
      (.assertTrue self (.startswith (session.turn red-toggle) "Learned "))
      (setv request (get send.call_args.args 0)
            body (json.loads request.data))
      (.assertEqual self request.full_url "https://api.openai.com/v1/responses")
      (.assertEqual self (get body "model") "gpt-6-luna")
      (setv [prefix packet] (get body "input"))
      (.assertEqual self (get body "service_tier") "flex")
      (.assertEqual self (get body "prompt_cache_options") {"mode" "explicit" "ttl" "30m"})
      (.assertEqual self (get (get (get prefix "content") 0) "prompt_cache_breakpoint") {"mode" "explicit"})
      (.assertEqual self (get (json.loads (get packet "content")) "command") (.lower (.rstrip red-toggle ".")))
      (.assertTrue self (session.world.at? "b6" "box")))))

(when (= __name__ "__main__") (unittest.main))
