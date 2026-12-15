"Follow the sampler's direct plan for each ending. No hints or random detours."
(import json)
(import storylisps.adventures.runtime [AdventureSession])
(import storylisps.village.edition [entries load-story])

(setv errors {} total 0 commands 0)
(for [slug entries]
  (setv cls (. (load-story slug) story-type))
  (for [[goal [ending _]] (.items (. (get cls.episodes "story") outcomes))]
    (+= total 1)
    (setv session (AdventureSession (cls)) steps [])
    (session.world.start-episode "story")
    (for [i (range 60)]
      (setv w session.world)
      (when w.ending (break))
      (setv cmd (w.toward-beat goal))
      (when (not cmd) (break))
      (setv answer (session.turn cmd))
      (+= commands 1)
      (.append steps cmd)
      (when (is w session.world)
        (.append steps answer)
        (break)))
    (when (!= session.world.ending ending)
      (setv (get errors (+ slug "/" goal)) steps))))
(print (json.dumps {"stories" (len entries) "goals" total "commands" commands "errors" errors} :indent 2))
