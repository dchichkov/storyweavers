"Replay each village checkpoint and compare the facts it reads with its assigned batch."

(import argparse contextlib io json runpy sys)
(import unittest.mock [patch])
(import storylisps.adventures.runtime [AdventureSession])
(import .build [Entity expand starting-blocks])
(import .catalog [Village])
(require .dsl [unless])

(defn check-batch [index expected]
  (setv module (+ "storylisps.village.checks.check_" (format index "03d"))
        accessed (set)
        endings (set)
        commands 0
        read-fact Village.fact
        play-turn AdventureSession.turn
        output (io.StringIO))
  (defn remember [self id]
    (setv record (read-fact self id))
    (.add accessed id)
    record)
  (defn record-turn [self command]
    (nonlocal commands)
    (setv reply (play-turn self command))
    (+= commands 1)
    (when self.world.ending (.add endings self.world.ending))
    reply)
  (with [_ (patch.object Village "fact" remember)
         _ (patch.object AdventureSession "turn" record-turn)
         _ (patch.object sys "argv" [module])
         _ (contextlib.redirect-stdout output)]
    (runpy.run-module module :run-name "__main__"))
  (unless endings (raise (ValueError (+ module " did not play through to an ending"))))
  {"batch" index
   "expected" (len expected)
   "loaded" (len (& (set expected) accessed))
   "missing" (lfor id expected :if (not (in id accessed)) id)
   "commands" commands
   "endings" (sorted endings)})

(defn audit [first last]
  (setv plan (expand Entity (starting-blocks))
        present (set (. (Village) paths)))
  (unless (<= 1 first last (// (+ (len plan) 9) 10))
    (raise (ValueError "Batch bounds are outside the village plan")))
  (lfor index (range first (+ last 1))
    :setv expected (lfor record (cut plan (* (- index 1) 10) (* index 10)) record.id)
    (if (<= (set expected) present) (check-batch index expected)
      (raise (ValueError (+ "Batch " (str index) " has unstaged files"))))))

(defn main []
  (setv parser (argparse.ArgumentParser :description __doc__))
  (.add-argument parser "--from-batch" :type int :default 1)
  (.add-argument parser "--through-batch" :type int :required True)
  (setv args (.parse-args parser)
        rows (audit args.from-batch args.through-batch))
  (print (json.dumps rows :indent 2))
  (when (any (gfor row rows (get row "missing")))
    (raise (SystemExit 1))))

(when (= __name__ "__main__") (main))
