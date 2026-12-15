"Replay the two birds without adding any connective prose."
(import json)
(import pathlib [Path])
(import storylisps.village.edition [entries load-story village-journey])
(import storylisps.village.edition-audit [navigate walkthrough-turn])
(import storylisps.village.worlds.links [routes])
(setv route (get routes "a-sleeve-for-a-smaller-bird")
      game (village-journey route.source) folder (. (Path __file__) parent)
      text [] rows [])
(for [[slug commands] [[route.source (get (. (load-story route.source) optional-walkthroughs) route.source-goal)]
                       [route.target route.moves]]]
  (navigate game slug (set))
  (setv w (game.world))
  (.append text (. (get entries slug) title))
  (.append text w.episode.opening)
  (for [command commands]
    (setv w (game.world) reply (walkthrough-turn game command) after (game.world))
    (.append rows {"world" slug "command" command "reply" reply "positions" (.copy after.positions)})
    (when (and (is-not w after) (!= w.story after.story))
      (.append text (get (.splitlines reply) 0))))
  (assert (. (game.world) ending)))
(assert (= route.ending (. (game.world) ending)))
(.write-text (/ folder "birds.txt") (+ (.join "\n\n" text) "\n"))
(.write-text (/ folder "birds.json") (json.dumps rows :ensure-ascii False :indent 2))
