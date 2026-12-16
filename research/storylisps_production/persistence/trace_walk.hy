"Verify free-order payoffs against the actual earlier chapters and published Hy rules."
(import sys gzip json)
(import collections [Counter])
(import storylisps.village.continuity :as c)
(import storylisps.village.memory-rules :as memory)
(import storylisps.village.consequences :as effects)
(import storylisps.village.relay :as relay)

(defn replies [row command]
  (lfor turn (get row "turns") :if (= command (get turn "command")) (get turn "reply")))

(defn verify [path]
  (setv events (Counter) prior {} reached #{} answers 0 examples {}
        links (relay.published) rules (effects.published) memories (memory.published))
  (with [stream (gzip.open path "rt")]
    (for [line stream]
      (setv row (json.loads line) n (get row "sample") target (get row "world")
            actions (get row "changes") proof (get row "opportunity")
            text (get row "story") kind None)
      (cond
        (= (get row "connection") "relay")
          (do
            (setv gift (get links.incoming target) source (get prior (- n 1)) kind "gift")
            (assert (= (get source "world") gift.source (get row "from")))
            (assert (and (in gift.offer (get source "story")) (in gift.use text)))
            ;; The sampler may also ask during the puzzle, before delivery.
            (setv asked (replies row gift.question))
            (assert (and (>= (len asked) 2) (= (get asked -1) gift.after)
                         (all (gfor reply (cut asked 0 -1) (= reply gift.before)))))
            (+= answers (len asked))
            (setv example [(- n 1) n gift.offer gift.use gift.question gift.after]))
        (in "return" actions)
          (do
            (assert (= target c.pebbles))
            (assert (= (get row "wheel_holder") c.oona))
            (setv kind "wheel" example [n (replies row c.receipt)]))
        (and proof (or (in "recall" actions) (in (+ (get proof "kind") "-settled") actions)))
          (do
            (setv origin (get proof "origin") source (get prior origin) kind (get proof "kind")
                  key (get proof "key") goal (get proof "goal"))
            (assert (= (get source "world") (get proof "source")))
            (assert (= key (get source "resolution")))
            (assert (= goal (get row "resolution")))
            (if (= kind "recall")
              (do
                (when (!= target c.telling)
                  (setv [old actor branches] (get memories target)
                        [branch choice words] (get branches key))
                  (assert (= old (get source "world")))
                  (assert (= goal branch))
                  (assert (and (in choice (get row "story_events")) (in words text)))
                  (setv example [origin n (get (replies source "What solved the problem?") -1) words])))
              (do
                (setv rule (get rules target) case (get rule.cases key)
                      opened (get proof "opened") meeting (get prior opened)
                      question (get effects.questions kind) result (effects.result-answer rule case))
                (assert (= rule.source (get source "world")))
                (assert (= (or rule.via rule.source) (get meeting "world")))
                (assert (if rule.via (< origin opened n) (= origin opened)))
                (assert (in case.action (replies meeting (get effects.commands kind))))
                (assert (= goal case.goal))
                (assert (and (in case.choice (get row "story_events")) (in case.payoff text)))
                (assert (= [result] (replies row question)))
                (+= answers 1)
                (setv example [origin opened n (get (replies source "What solved the problem?") -1)
                               case.action case.payoff question result])))))
      (when kind
        (+= (get events kind) 1)
        (.add reached target)
        (when (!= target c.telling) (.setdefault examples kind example)))
      (setv (get prior n) (dict :world target :story text :resolution (get row "resolution")
                              :turns (lfor t (get row "turns") :if (or
                                (= (get t "command") "What solved the problem?")
                                (in (get t "command") (.values effects.commands))) t)))))
  {"chapters" (len prior) "events" (dict events) "distinct_targets" (len reached)
   "answers" answers "first_examples" examples})

(print (json.dumps (verify (get sys.argv 1)) :ensure-ascii False :indent 2))
