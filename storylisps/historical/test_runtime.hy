(import os pathlib sqlite3 tempfile unittest)
(import contextlib [closing])
(import unittest.mock [Mock])
(import ..rule-log [RuleLog])
(import ..rules [RuleError])
(import .maclisp [LispError Maclisp])
(import .primitives [format-object])
(import .replay [replay])
(import .session [HistoricalSession language-rejection])

(setv local (/ (. (pathlib.Path __file__) parent parent) ".shrdlu-reference")
      archive (pathlib.Path (os.environ.get "SHRDLU_ARCHIVE" local))
      have-archive (or (.is-file (/ archive "carga.txt"))
                      (.is-file (/ archive "11_interpretador_c" "carga.txt")))
      trigger "Toggle the small red cube."
      toggle "(rule (toggle ?piece) (if (at ?piece box) (move ?piece table) (put-in ?piece box)))")

(defclass MaclispTests [unittest.TestCase]
  (defn test-reader-and-dynamic-values [self]
    (setv machine (Maclisp))
    (.assertEqual self (machine.eval-text "(+ 10 10.)") 18)
    (.assertEqual self (format-object machine (machine.eval-text "'(A . B)")) "(A . B)")
    (.assertEqual self (machine.eval-text "(SETQ X 1) (DEFUN GET-X NIL X) (PROG ((X 2)) (RETURN (GET-X)))") 2)
    (.assertEqual self (machine.eval-text "X") 1)
    (.assertEqual self (machine.eval-text "(DEFUN SECOND N (SETARG 2 7) (ARG 2)) (SECOND 3 4)") 7))

  (defn test-destructive-cells-and-symbol-values-roll-back [self]
    (setv machine (Maclisp))
    (machine.eval-text "(SETQ X '(A B))")
    (with [(.assertRaises self LispError)]
      (machine.transaction (fn [] (machine.eval-text "(RPLACA X 'C) (SETQ Y 1) (ERROR 'CANCEL)"))))
    (.assertEqual self (format-object machine (machine.eval-text "X")) "(A B)")
    (.assertIs self (machine.eval-text "(BOUNDP 'Y)") machine.nil)))

(defclass RoutingTests [unittest.TestCase]
  (defn test-parse-rejection-after-a-legacy-pronoun-preface [self]
    (.assertEqual self
      (language-rejection "BY \"IT\", I ASSUME YOU MEAN I DON'T UNDERSTAND") "parse")
    (for [reply ["I DON'T UNDERSTAND WHICH PYRAMID YOU MEAN." "I DON'T KNOW." "I CAN'T."]]
      (.assertIsNone self (language-rejection reply)))))

(defclass [ (unittest.skipUnless have-archive "Requires the historical restoration checkout.") ]
  HistoricalTests [unittest.TestCase]
  (defn test-entire-original-dialogue [self]
    (setv report (replay archive))
    (.assertEqual self (get report "turns") 46)
    (.assertEqual self (get report "emulator-differences") [])
    (.assertEqual self (get report "thesis-identical") 36))

  (defn test-learn-and-reload-without-a-second-model-call [self]
    (with [directory (tempfile.TemporaryDirectory)]
      (setv path (/ (pathlib.Path directory) "rules.sqlite3") log (RuleLog path)
            model (Mock :return-value toggle))
      (with [s (HistoricalSession archive :propose model :rule-log log)]
        (.assertTrue self (.startswith (s.turn trigger) "Learned "))
        (.assertIn self "RED CUBE" (s.turn "What does the box contain?"))
        (.assert-called-once model)
        (.assertIn self "DON'T KNOW THE WORD"
          (get (get model.call_args.args 3) "shrdlu_rejection")))
      (with [db (closing (sqlite3.connect path))]
        (.assertEqual self (.fetchall (.execute db "SELECT command, origin, rule FROM learned_rule"))
          [#("toggle the small red cube" "luna" toggle)]))
      (setv other (Mock))
      (with [s (HistoricalSession archive :propose other :rule-log log)]
        (.assertIn self toggle (s.turn "/rules"))
        (.assertEqual self (s.turn trigger) "OK.")
        (.assertIn self "RED CUBE" (s.turn "What does the box contain?"))
        (.assertEqual self (s.turn trigger) "OK.")
        (.assertNotIn self "RED CUBE" (s.turn "What does the box contain?"))
        (.assert-not-called other))))

  (defn test-original-grammar-takes-precedence-over-saved-rules [self]
    (with [directory (tempfile.TemporaryDirectory)]
      (setv log (RuleLog (/ (pathlib.Path directory) "rules.sqlite3")))
      (log.record "pick up the red cube" "(rule (pick up ?piece) (move ?piece box))" "manual")
      (with [s (HistoricalSession archive :rule-log log)]
        (.assertEqual self (s.turn "Pick up the red cube.") "OK.")
        (s.synchronize)
        (.assertEqual self s.world.holding "b1")
        (.assertNotIn self "RED CUBE" (s.turn "What does the box contain?")))))

  (defn test-undefined-action-leaves-the-debugger-and-reaches-the-proposer [self]
    (setv proposal (Mock :return-value "(rule (take ?piece in your hand) (take ?piece))"))
    (with [s (HistoricalSession archive :propose proposal)]
      (.assertTrue self (.startswith (s.turn "Take the red cube in your hand.") "Learned "))
      (.assertTrue self s.ready)
      (.assert-called-once proposal)
      (setv args proposal.call_args.args)
      (.assertEqual self (get args 0) "take the red cube in your hand")
      (.assertIn self "UNDEFINED LISTENING" (get (get args 3) "shrdlu_rejection"))
      (.assertIn self "RED CUBE" (s.turn "What are you holding?"))
      (.assert-called-once proposal)))

  (defn test-ambiguity-and-impossible-move-stay-with-the-original [self]
    (setv proposal (Mock))
    (with [s (HistoricalSession archive :propose proposal)]
      (.assertIn self "WHICH PYRAMID" (s.turn "Grasp the pyramid."))
      (.assertEqual self (s.turn "Put the blue pyramid on the red pyramid.") "I CAN'T.")
      (.assert-not-called proposal)))

  (defn test-failed-action-and-failed-save-each-undo-the-original-world [self]
    (setv log (Mock) log.load.return-value []
          log.record.side-effect (RuleError "Could not save test rule.")
          model (Mock :side-effect ["(rule (bundle ?a and ?b) (move ?a box) (move ?b box))" toggle]))
    (with [s (HistoricalSession archive :propose model :rule-log log)]
      (s.synchronize)
      (setv before (s.world.facts))
      (.assertEqual self (s.turn "Bundle the small red cube and the table.") "Choose a movable block or pyramid.")
      (.assert-not-called log.record)
      (s.synchronize)
      (.assertEqual self (s.world.facts) before)
      (.assertEqual self (s.turn trigger) "Could not save test rule.")
      (s.synchronize)
      (.assertEqual self (s.world.facts) before)
      (.assertEqual self (s.turn "/rules") "")
      (.assertEqual self (s.turn "What does the box contain?") "THE BLUE PYRAMID."))))

(when (= __name__ "__main__") (unittest.main))
