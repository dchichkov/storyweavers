"Export the formal choices, item placements and endings for the village volume audit."
(import json)
(import storylisps.village.edition [entries load-story])
(for [slug entries]
  (setv cls (. (load-story slug) story-type)
        episode (get cls.episodes "story"))
  (print (json.dumps {"world" slug "goal" episode.goal "outcomes" episode.outcomes
                      "effects" (lfor b cls.beats :if (or b.group b.reveal) b.id)
                      "choices" (lfor b cls.beats :if b.group b.id)}
                     :ensure-ascii False)))
