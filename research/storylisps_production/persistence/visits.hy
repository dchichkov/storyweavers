"Focused walks. Write the unchanged sampler prose separately from the excerpts."
(import json)
(import collections [Counter])
(import pathlib [Path])
(import storylisps.village.edition [chapters])
(import storylisps.village.continuity :as c)

(setv root (. (Path __file__) parent)
      route [c.boat c.shop c.bottle c.pebbles]
      stats (Counter) choices (Counter) scenes [] episode [])
(defn sample [selected seed size]
  (list (c.walk chapters selected seed size c.boat)))

(for [seed (range 20)]
  (setv rows (sample route seed 12)
        gifts (lfor r rows :if (in "gift" (get r "changes")) r)
        loans (lfor r rows :if (in "borrow" (get r "changes")) r)
        returns (lfor r rows :if (in "return" (get r "changes")) r))
  (assert (= 1 (len gifts) (len loans) (len returns)))
  (setv loan (get loans 0) end (get returns 0))
  (assert (< (get loan "sample") (get end "sample")))
  (assert (= (get end "resolution")
             (if (= (get loan "resolution") "hand-end") "new-end" "old-end")))
  (+= (get stats "walks") 1)
  (+= (get stats "crossed_boundary") (!= (get loan "circuit") (get end "circuit")))
  (+= (get stats "shop_while_out") (any (gfor r rows (in "stand-in" (get r "changes")))))
  (+= (get stats "shop_after_return") (any (gfor r rows (in "spin" (get r "changes")))))
  (for [r (cut rows (get loan "sample") (get end "sample")) p (get r "passages")]
    (assert (= (.count (get p "cargo") #(c.boat (+ "relay-" c.boat))) 1))
    (+= (get stats "checked_passages") 1))
  (for [r (cut rows (get end "sample") None) p (get r "passages")]
    (assert (not-in #(c.boat (+ "relay-" c.boat)) (get p "cargo"))))
  (when (= seed 0)
    (for [r rows]
      (.append episode (+ (get r "plot_title") "\n\n" (get r "story")))
      (when (get r "changes")
        (.append scenes (+ "Chapter " (str (get r "sample")) " · " (get r "plot_title") "\n\n"
          (.join "\n\n" (lfor p (.split (get r "story") "\n\n")
            :if (any (gfor phrase ["blue wheel" "wind wheel" "blue wind wheel" "hold out the little wheel"
                                   "Remember the tap"] (in phrase p))) p)))))))
  (setv [source target] (sample [c.boat c.telling] seed 2)
        variant (get source "resolution")
        pair (+ variant " → " (get target "resolution")))
  (assert (= (get target "shared_item") "tara-crow-toy-boat"))
  (assert (= (get target "resolution") (if (= variant "old-end") "move-end" "draw-ending")))
  (when (not (in pair choices))
    (.append scenes (+ "Tara · seed " (str seed) "\n\n"
      (get (.split (get source "story") "\n\n") -1) "\n\n"
      (next (gfor p (.split (get target "story") "\n\n")
             :if (or (in "Farther this way" p) (in "Even if there's a storm" p)) p))
      "\n\n" (get (.split (get target "story") "\n\n") -1))))
  (+= (get choices pair) 1))
(.write-text (/ root "wheel-walk.txt") (+ (.join "\n\n\n" episode) "\n"))
(.write-text (/ root "scenes.txt") (+ (.join "\n\n\n" scenes) "\n"))
(.write-text (/ root "visits.json") (+ (json.dumps {"wheel" stats "tara" choices} :indent 2 :ensure-ascii False) "\n"))
(print stats choices)
