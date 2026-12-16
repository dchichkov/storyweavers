"Compile evidence and replay declarations through the same commands as the sampler."
(import json sys)
(import functools [cache])
(import unittest.mock [patch])
(import storylisps.village.catalog :as catalog)
(import storylisps.village.consequences :as e)
(import storylisps.village.continuity :as c)
(import storylisps.village.relay :as relay)
(import .edition [village-journey load-story])
(import .edition-audit [check])
(import .relay-check [back finish])
(import .memory-check [path])

(defn goals [s] (list (. (get (. (load-story s) story-type episodes) "story") outcomes)))

(defn run [j]
  (try
    (setv [kind source target actor via receiver place]
            (lfor k ["kind" "source" "target" "actor" "via" "receiver" "detail"] (or (get j k) None))
          selected (lfor s [source via target] :if s s)
          text (.get j "text") rule (when text (e.read-rule text))
          links (relay.book []) menu {} earlier {} samples []
          actor-at-choice (or receiver actor)
          source-goals (goals source)
          middle (if via (goals via) [None]))
    (when rule
      (check (= (cut rule 0 7) #(kind source target actor via receiver place)) "Wrong rule header")
      (check (= (set source-goals) (set rule.cases)) "Cover each source ending exactly once"))
    (defn visit [state slug n]
      (setv game (village-journey slug :state state :links links :selected selected)
            game.chapter n)
      game)
    (for [goal (goals target)]
      (setv (get menu goal) (path (visit (c.empty-state) target 1) target goal actor-at-choice)))
    (with [_ (patch.object e "published" :return-value (if rule {target rule} {}))
           _ (patch.object e "sites" :return-value (if rule {(or via source) [rule]} {}))]
      (for [key source-goals middle-goal middle]
        (setv state (c.empty-state) first (visit state source 1))
        (finish first source key)
        (setv w (first.world) (get earlier key) (w.problem-answer))
        (when actor (check (in actor (c.people w)) "Missing initial witness"))
        (c.remember state source w 1)
        (when place (back first))
        (setv site first)
        (when via
          (setv site (visit state via 2))
          (finish site via middle-goal)
          (check (<= #{actor receiver} (set (c.people (site.world)))) "Missing teller or listener"))
        (when rule
          (setv case (get rule.cases key) before (visit state target 3)
                cmd (get e.commands kind) question (get e.questions kind)
                original (.get (.get menu case.goal {}) case.choice))
          (check (and original (= 1 (sum (gfor opts (.values menu) (in case.choice opts)))))
                 "Use a decision unique to the selected path")
          (check (is (e.prepare before) None) "Untriggered consequence")
          (check (= (site.turn cmd) case.action) "Opening action failed")
          (check (= (site.turn (e.question-for rule)) case.pending) "Wrong outgoing answer")
          (check (!= (site.turn cmd) case.action) "Repeated action")
          (setv later (visit state target 4))
          (check (= (later.turn question) case.pending) "Wrong open answer")
          (check (= (e.prepare later) case.goal) "Wrong consequence path")
          (setv decisions (path later target case.goal actor-at-choice))
          (check (= (get decisions case.choice "decision") (+ case.payoff " " (get original "decision")))
                 "Wrong insertion")
          (check (= (later.turn question) (e.result-answer rule case)) "Wrong settled answer")
          (check (is (e.prepare (visit state target 5)) None) "Event paid off twice")
          (.append samples {"source_goal" key "via_goal" middle-goal "target_goal" case.goal
                           "choice" case.choice "prior" (get earlier key) "action" case.action
                           "pending" case.pending "before" (get original "before") "words" case.payoff
                           "after" (get original "decision") "result" case.result}))))
    (if rule {"replays" samples} {"source_keys" earlier "choices_by_target_key" menu})
    (except [err Exception] {"error" (+ (. (type err) __name__) " " (str err))})))

(when (= __name__ "__main__")
  (setv catalog.read-fact (cache catalog.read-fact))
  (for [line sys.stdin] (print (json.dumps (run (json.loads line))) :flush True)))
