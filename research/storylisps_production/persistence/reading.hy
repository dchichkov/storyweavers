"Reprint actual passages from the full enabled walk, one example of each family."
(import csv gzip json sys)
(import storylisps.village.memory-rules :as memory)
(import storylisps.village.consequences :as effects)
(import storylisps.village.relay :as relay)

(with [f (open "storylisps/village/connection-plan.tsv")]
  (setv plan (dfor j (csv.DictReader f :delimiter "\t") (get j "target") j)))
(setv selected {} chapters {})
(with [stream (gzip.open (get sys.argv 1) "rt")]
  (for [line stream]
    (setv row (json.loads line) n (get row "sample") target (get row "world")
          job (get plan target) kind (get job "kind") proof (get row "opportunity"))
    (setv (get chapters n) {"title" (get row "plot_title") "story" (get row "story")
                            "answer" (next (gfor t (get row "turns")
                              :if (= (get t "command") "What solved the problem?") (get t "reply")))})
    (when (and (= (get row "connection") "relay") (not-in "gift" selected))
      (setv (get selected "gift") #((- n 1) n target None)))
    (when (and proof (!= (get job "stage") "built-in")
               (or (in "recall" (get row "changes")) (in (+ kind "-settled") (get row "changes"))))
      (setv origin (get proof "origin") prior (.get selected kind))
      (when (or (not prior) (> (- n origin) (- (get prior 1) (get prior 0))))
        (setv (get selected kind) #(origin n target proof))))))

(defn chapter [n words [heading True]]
  (setv row (get chapters n))
  (when heading (print (+ "Chapter " (str n) " · " (get row "title") "\n")))
  (if words
    (print (next (gfor para (.split (get row "story") "\n\n") :if (in words para) para)))
    (print "What solved the problem?" (get row "answer")))
  (print))

(for [[kind title] [["gift" "A gift"] ["owner" "An owner and a familiar object"]
                    ["witness" "A witness"] ["promise" "A promise"]
                    ["place" "A mark left at a shared entrance"] ["report" "News passed on by someone else"]]]
  (setv [origin n target proof] (get selected kind))
  (print title)
  (print (* "─" (len title)))
  (print)
  (if (= kind "gift")
    (do
      (setv gift (get (. (relay.published) incoming) target))
      (chapter origin gift.offer)
      (chapter n gift.use)
      (print gift.question gift.after))
    (do
      (chapter origin None)
      (setv key (get proof "key"))
      (if (= (get proof "kind") "recall")
        (chapter n (get (memory.published) target 2 key 2))
        (do
          (setv rule (get (effects.published) target) case (get rule.cases key))
          (chapter (get proof "opened") case.action (!= origin (get proof "opened")))
          (chapter n case.payoff)
          (print (get effects.questions kind) (effects.result-answer rule case))))))
  (print))
