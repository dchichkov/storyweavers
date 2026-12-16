"Compare paired visits with and without the candidate rules. Never install drafts."
(import json)
(import pathlib [Path])
(import unittest.mock [patch])
(import storylisps.village.edition [chapters])
(import storylisps.village.continuity :as c)
(import storylisps.village.memory-rules :as mr)
(import storylisps.village.relay :as relay)

(defn play [route seed rules]
  (with [(patch.object mr "published" :return-value rules)]
    (list (c.walk chapters route seed 2 (get route 0) :links (relay.book [])))))

(setv root (. (Path __file__) parent) rows [])
(for [f (sorted (.glob (/ root "drafts") "*.hy"))]
  (setv [source target actor branches] (mr.read-memory (.read-text f))
        route [source target] rule #(source actor branches))
  (for [seed (range 20)]
    (setv [before base] (play route seed {})
          [prior end] (play route seed {target rule}))
    (assert (= prior before))
    (setv goal (get prior "resolution") [expected choice words] (get branches goal))
    (assert (= expected (get end "resolution")))
    (assert (= 1 (.count (get end "story") words)))
    (assert (not-in words (get base "story")))
    (.append rows {"source" source "seed" seed "source_goal" goal
                   "normal" (get base "resolution") "memory" (get end "resolution")})))
(print (len rows) "paired walks,"
       (len (set (gfor row rows #((get row "source") (get row "source_goal"))))) "branches,"
       (sum (gfor row rows (!= (get row "normal") (get row "memory")))) "changed endings")
(.write-text (/ root "pairs.jsonl") (.join "" (gfor row rows (+ (json.dumps row) "\n"))))

;; Leave the order to the sampler for two circuits of the same twenty worlds.
(setv rules {} selected [] visits [])
(for [f (sorted (.glob (/ root "drafts") "*.hy"))]
  (setv [source target actor branches] (mr.read-memory (.read-text f))
        (get rules target) #(source actor branches))
  (.extend selected [source target]))
(assert (= (len (set selected)) 20))
(with [(patch.object mr "published" :return-value rules)]
  (for [seed (range 10)]
    (setv seen {})
    (for [row (c.walk chapters selected seed (* 2 (len selected)) None :links (relay.book []))]
      (setv world (get row "world") n (get row "sample"))
      (when (in world rules)
        (setv [source actor branches] (get rules world)
              [last-n last-goal] (.get seen source #(0 None))
              active (in "recall" (get row "changes")))
        (assert (= active (> last-n (get (.get seen world #(0 None)) 0))))
        (when active
          (setv [goal choice words] (get branches last-goal))
          (assert (= goal (get row "resolution")))
          (assert (= 1 (.count (get row "story") words))))
        (.append visits {"seed" seed "circuit" (get row "circuit") "target" world
                         "visit" n "last_source" last-n "active" active}))
      (setv (get seen world) #(n (get row "resolution"))))))
(for [lap [1 2]]
  (setv active (lfor v visits :if (and (= lap (get v "circuit")) (get v "active")) v))
  (print "circuit" lap "recalls" (len active) "from previous circuit"
         (sum (gfor v active (< (get v "last_source") 21 (get v "visit"))))
         "non-adjacent" (sum (gfor v active (> (- (get v "visit") (get v "last_source")) 1)))))
(.write-text (/ root "visits.jsonl") (.join "" (gfor row visits (+ (json.dumps row) "\n"))))
