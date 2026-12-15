"Ask each placement question once the decision has taken effect, before closing."
(import storylisps.village.edition [entries village-journey])
(import storylisps.village.edition-audit [navigate checked-turn])
(import storylisps.village.worlds.index [StoryEntry])
(import storylisps.village.worlds.alderbank-bed-marker-board :as story)

(setv slug "alderbank-bed-marker-board"
      (get entries slug) (StoryEntry story.story-type.title story.entry-room "bed-three-marker")
      questions #(#("ask salim where the marker is" "look at bed marker")
                  #("ask ada where the board is" "look at drawing board")
                  #("ask mei about the dry ledge" "look at dry ledge")))
(for [[ending route] (.items story.walkthroughs)]
  (setv journey (village-journey "street"))
  (navigate journey slug (set))
  (for [command (cut route None -1)] (checked-turn journey command))
  (setv world (journey.world))
  (print ending (lfor object [story.marker.id story.board story.ledge]
                  #(object (get world.positions object))))
  (for [[question inspection] questions]
    (setv answer (checked-turn journey question))
    (assert (= answer (journey.turn inspection)))
    (print question "→" answer))
  (checked-turn journey (get route -1))
  (assert (= (. (journey.world) ending) ending)))
