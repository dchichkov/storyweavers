"Committed history, withheld reports and reversible changes. All exercises are offline."
(import unittest)
(import pathlib [Path])
(import tempfile [TemporaryDirectory])
(import storylisps.village.continuity :as c)
(import storylisps.village.consequences :as e)
(import storylisps.village.relay :as relay)
(import .edition [chapters village-journey load-story])
(import .relay-check [finish back])

(setv pilots (lfor t ["alderbank-23-brook-turn-doormat" "alderbank-23-brook-turn" "alderbank-beads"]
               (get (e.published) t)))

(defn route [r] (lfor s [r.source r.via r.target] :if s s))

(defn visit [r state s n]
  (setv g (village-journey s :state state :selected (route r) :links (relay.book []))
        g.chapter n)
  g)

(defn origin [r state key]
  (setv g (visit r state r.source 1))
  (finish g r.source key)
  (c.remember state r.source (g.world) 1)
  (when r.place (back g))
  g)

(defn meeting [r state]
  (setv via (visit r state r.via 2))
  (finish via r.via (next (iter (. (get (. (load-story r.via) story-type episodes) "story") outcomes))))
  via)

(defclass Consequences [unittest.TestCase]
  (defn test_all_paths_with_and_without_act [self]
    (for [r pilots [key case] (.items r.cases)]
      (setv state (c.empty-state) g (origin r state key)
            site (if r.via (meeting r state) g)
            before (visit r state r.target 3) cmd (get e.commands r.kind)
            question (get e.questions r.kind))
      (.assertIsNone self (e.prepare before))
      (.assertIn self "Nothing" (before.turn question))
      (.assertEqual self (site.turn cmd) case.action)
      (.assertEqual self (site.turn (e.question-for r)) case.pending)
      (.assertIn self "not open" (site.turn cmd))
      (setv target (visit r state r.target 4))
      (.assertEqual self (target.turn question) case.pending)
      (.assertEqual self (e.prepare target) case.goal)
      (.assertEqual self (target.turn question) case.pending)
      (finish target r.target case.goal)
      (.assertIn self case.payoff (.join " " (lfor event (. (target.world) history) event.reply)))
      (.assertEqual self (target.turn question) case.result)
      (.assertIsNone self (e.prepare (visit r state r.target 5)))
      (.assertIn self "nothing" (site.turn (get e.withdrawals r.kind)))))
  (defn test_withdrawals [self]
    (for [r pilots]
      (setv state (c.empty-state) g (origin r state (next (iter r.cases)))
            site (if r.via (meeting r state) g))
      (site.turn (get e.commands r.kind))
      (site.turn (get e.withdrawals r.kind))
      (.assertIsNone self (e.prepare (visit r state r.target 4)))
      (.assertIn self "not open" (site.turn (get e.commands r.kind)))))
  (defn test_decline_and_defer [self]
    (setv r (get pilots 0) state (c.empty-state) g (origin r state "visit-end"))
    (.assertIn self "open" (g.turn "Defer the promise."))
    (.assertFalse self (get state "consequences"))
    (.assertIn self "against" (g.turn "Decline the promise."))
    (.assertIsNone self (e.prepare (visit r state r.target 2))))
  (defn test_no_telepathy [self]
    (setv r (get pilots 1) state (c.empty-state) g (meeting r state))
    (.assertIn self "not open" (g.turn "Pass on the news."))
    (origin r state "river-end")
    (setv (get state "visits" r.source "present") [])
    (.assertIn self "not open" (g.turn "Pass on the news."))
    (.assertFalse self (get state "consequences")))
  (defn test_resumption [self]
    (for [r pilots]
      (with [d (TemporaryDirectory)]
        (setv p (/ (Path d) "test.json") walk (fn [n path]
                (list (c.walk chapters (route r) 27 n r.source path (relay.book []))))
              expected (walk 12 None) actual (+ (walk 1 p) (walk 11 p)))
        (.assertEqual self actual expected)
        (.assertTrue self (any (gfor row actual (in (+ r.kind "-settled") (get row "changes"))))))))
  (defn test_closed_forms [self]
    (for [text ["(print 1)" "(place \"a\" \"b\" \"c\" (after) (after))"
                "(report \"x\" \"y\" \"z\" (print 1) (after))"]]
      (with [_ (self.assertRaises ValueError)] (e.read-rule text)))))
