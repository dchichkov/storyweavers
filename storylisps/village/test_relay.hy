"Regression tests for linked sampling, including a circuit boundary."
(import itertools unittest)
(import storylisps.village.relay :as r)
(import .edition [chapters village-journey])
(import .relay-check [verify])

(setv pilot ["kingfisher-tara-crow-toy-boat" "birchfield-iona-bell-cloth-bag"
             "eastgate-market-box-office-kit-inventory-board"
             "northmere-basin-edge-locker-claim-window-desk-bell"
             "coppermead-snap" "fernwick-sam-flint-pedal-spanner"])

(defclass RelayTests [unittest.TestCase]
  (defn test_detour_before_delivery [self]
    (setv gift (get (. (r.published) incoming) "coppermead-long-bench")
          [_ row] (chapters [gift.source gift.target] 4 2 gift.source (r.book [gift]))
          turns (get row "turns"))
    (.assertIn self r.use-id (get row "story_events"))
    (.assertIn self gift.use (get row "story"))
    (.assertEqual self (lfor t turns :if (= (get t "command") gift.question) (get t "reply"))
                   [gift.before gift.after]))
  (defn test_chain [self]
    (setv rows (list (chapters pilot 27 6 (get pilot 0))))
    (.assertEqual self (lfor row rows (get row "world")) pilot)
    (.assertIsNone self (get rows -1 "next"))
    (for [[prev row] (itertools.pairwise rows)]
      (setv link (get (. (r.published) outgoing) (get prev "world")))
      (.assertEqual self (get row "from") link.source)
      (.assertEqual self (get prev "next") link.target)
      (.assertEqual self (get row "ending") (r.parcel link))
      (.assertIn self link.offer (get prev "story"))
      (.assertIn self link.use (get row "story"))
      (.assertIn self #(link.source (r.parcel link)) (get row "passages" -1 "cargo"))
      (.assertNotIn self "What solved the problem" (get row "story"))
      (.assertTrue self (any (gfor t (get row "turns") (= (get t "reply") link.after))))))
  (defn test_endless [self]
    (setv selected (cut pilot 0 2) stream (chapters selected 71)
          rows (list (itertools.islice stream 5)))
    (.assertEqual self (lfor row rows (get row "circuit")) [1 1 2 2 3])
    (.assertEqual self (lfor row rows (get row "connection")) ["start" "relay" "start" "relay" "start"])
    (.assertEqual self (get (next stream) "sample") 6))
  (defn test_legacy [self]
    (setv names ["dovecote-billy-frame" "dovecote-pantry-boxes"]
          rows (list (chapters names 12 2 (get names 0) (r.book []))))
    (.assertEqual self (get rows 1 "connection") "portable")
    (.assertIn self "used-width-sketch" (get rows 1 "story_events")))
  (defn test_replay [self]
    (for [slug (cut pilot 0 -1)]
      (setv link (get (. (r.published) outgoing) slug))
      (.assertEqual self (len (get (verify link) "replays")) 2)))
  (defn test_entrance_and_invalid_recipient [self]
    (setv link (get (. (r.published) outgoing) (get pilot 0)))
    (.assertTrue self (get (verify (link._replace :leave "entrance")) "replays"))
    (with [(.assertRaises self ValueError)] (verify (link._replace :leave "nonexistent"))))
  (defn test_reader [self]
    (setv text (.read-text (/ r.directory "coppermead_snap.hy")))
    (for [invalid [(+ text text) (.replace text ":after " ":before ")
                   (.replace text "\"lake-flint\"" "(str 1)") "(import os)"]]
      (with [(.assertRaises self ValueError)] (r.read-relay invalid)))
    (setv link (r.read-relay text))
    (with [(.assertRaises self ValueError)] (r.book [link link]))))
