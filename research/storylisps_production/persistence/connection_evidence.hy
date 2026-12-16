"Print the residents at every resolution and at decisions unique to a path."
(import json)
(import collections [Counter])
(import functools [cache])
(import storylisps.village.catalog :as catalog)
(import storylisps.village.continuity :as c)
(import storylisps.village.relay :as relay)
(import storylisps.village.edition [entries load-story village-journey])
(import storylisps.village.edition-audit [walkthrough-turn check])

(setv catalog.read-fact (cache catalog.read-fact)
      links (relay.book []))
(for [[slug entry] (.items entries)]
  (setv story (load-story slug) cast [] choices {} counts (Counter))
  (for [goal (. (get story.story-type.episodes "story") outcomes)]
    (setv game (village-journey slug :links links) options {})
    (for [cmd (get story.walkthroughs goal)]
      (setv before (game.world))
      (walkthrough-turn game cmd)
      (setv w (game.world))
      (for [beat w.beats :if (and beat.group (in beat.id w.story) (not-in beat.id before.story))]
        (setv (get options beat.id) (c.people before))))
    (check (= w.resolution goal) slug)
    (.append cast (set (c.people w)))
    (counts.update (.keys options))
    (setv (get choices goal) options))
  (setv by-actor {})
  (for [[goal options] (.items choices)
        [beat people] (.items options) :if (= 1 (get counts beat))
        actor people]
    (.setdefault (.setdefault by-actor actor {}) goal beat))
  (print (json.dumps {"slug" slug "room" entry.room "cast" (sorted (set.intersection #* cast))
                      "choices" (dfor [a paths] (.items by-actor) :if (>= (len paths) 2) a paths)})
         :flush True))
