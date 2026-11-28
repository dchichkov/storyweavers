"Compare the Hy-hosted original dialogue against the archived emulator's answers."

(import argparse pathlib re)
(import .runtime [archive-path])
(import .session [HistoricalSession])

(defn normalize-answer [value]
  (.strip (re.sub "[^A-Z0-9]+" " " (.upper value))))

(defn no-extension [command #* args]
  (raise (AssertionError (+ "The reference dialogue reached the extension hook: " command))))

(defn replay [archive]
  (setv root (archive-path archive)
        table (.read-text (/ root "testes/tabela_rodada16.tsv") :encoding "utf-8")
        cases (lfor line (.splitlines table) :if (and (.strip line) (not (.startswith line "#")))
                (.split line "\t"))
        differences [] thesis-identical 0 thesis-extra [] thesis-different [])
  (with [session (HistoricalSession root :propose no-extension)]
    (for [[position turn command thesis emulator status] cases]
      (setv number (int turn) reply (session.turn command))
      (when (not session.ready)
        (setv continuation (cond
                            (in "TWO SPACES" reply) "  "
                            (in "DO YOU MEAN" reply) "2"
                            True None))
        (when (is continuation None)
          (raise (AssertionError (+ "Unexpected continuation at turn " turn ": " reply))))
        (setv reply (+ reply " " (session.turn continuation)))
        (when (not session.ready)
          (raise (AssertionError (+ "The monitor is still waiting at turn " turn)))))
      (setv actual (normalize-answer reply) printed (normalize-answer thesis))
      (when (!= actual (normalize-answer emulator)) (.append differences number))
      (cond
        (= actual printed) (+= thesis-identical 1)
        (in printed actual) (.append thesis-extra number)
        True (.append thesis-different number))))
  {"turns" (len cases) "emulator-differences" differences "thesis-identical" thesis-identical
   "thesis-extra" thesis-extra "thesis-different" thesis-different})

(defn main []
  (setv parser (argparse.ArgumentParser :description "Replay the original dialogue with Luna disabled."))
  (.add-argument parser "archive" :nargs "?" :type pathlib.Path
    :default (/ (. (pathlib.Path __file__) parent parent) ".shrdlu-reference"))
  (setv opts (.parse-args parser)
        report (replay opts.archive)
        turns (get report "turns") differences (get report "emulator-differences"))
  (print (- turns (len differences)) "of" turns "answers match the archived emulator (case and punctuation normalized).")
  (print (get report "thesis-identical") "match the printed thesis.")
  (print "Extra text at" (get report "thesis-extra") "and different answers at" (get report "thesis-different"))
  (when differences
    (print "Emulator differences at" differences)
    (.exit parser 1)))

(when (= __name__ "__main__") (main))
