"Compile ending and decision menus by walking the authored branches."
(import json sys)
(import storylisps.village.continuity :as c)
(import storylisps.village.memory-rules [read-memory])
(import .edition [load-story village-journey])
(import .edition-audit [check walkthrough-turn])
(import .relay-check [people finish])

(defn path [game slug goal actor]
  (setv options {} w (game.world))
  (for [command (get (. (load-story slug) walkthroughs) goal)]
    (setv before (game.world))
    (walkthrough-turn game command)
    (setv w (game.world))
    (for [beat w.beats :if (and beat.group (in beat.id w.story) (not-in beat.id before.story)
                               (or (is actor None) (before.here? actor)))]
      (setv (get options beat.id) {"before" (when before.history (. (get before.history -1) reply))
                                  "decision" beat.reply "people" (people before)})))
  (check (= w.resolution goal) (+ "Wrong conclusion " slug))
  options)

(defn run [job]
  (try
    (setv source (get job "source") target (get job "target") actor (get job "actor")
          goals (list (. (get (. (load-story source) story-type episodes) "story") outcomes))
          ends (list (. (get (. (load-story target) story-type episodes) "story") outcomes))
          menu {} earlier {} samples [] branches None)
    (when (in "text" job)
      (setv [s t a branches] (read-memory (get job "text")))
      (check (= [source target actor] [s t a]) "Wrong assigned witness or worlds")
      (check (= (set goals) (set branches)) (+ "Use exactly these source keys " (str goals))))
    (for [end ends]
      (setv game (village-journey target)
            (get menu end) (path game target end actor)))
    (for [goal goals]
      (setv game (village-journey source))
      (finish game source goal)
      (setv w (game.world))
      (check (in actor (c.people w)) (+ "Missing witness at " goal))
      (setv (get earlier goal) (w.problem-answer))
      (when branches
        (setv [end choice words] (get branches goal))
        (check (in choice (.get menu end {})) (+ "Use a witnessed choice from " (str (dfor [key opts] (.items menu) key (list opts)))))
        (check (not (any (gfor [k options] (.items menu) (and (!= k end) (in choice options)))))
               "The insertion is shared by another target ending. Choose a distinguishing decision.")
        (setv state (c.empty-state))
        (c.remember state source w 1)
        (setv next-game (village-journey target :state state :selected [source target]))
        (check (= (c.follow next-game source actor branches) end) "Memory did not choose the ending")
        (setv decisions (path next-game target end actor))
        (check (= (get decisions choice "decision") (+ words " " (get menu end choice "decision"))) "Wrong insertion")
        (.append samples {"source_goal" goal "target_goal" end "choice" choice
                          "prior" (w.problem-answer) "before" (get menu end choice "before")
                          "words" words "after" (get menu end choice "decision")})))
    (if branches {"replays" samples}
      {"source_keys" earlier "choices_by_target_key" menu})
    (except [err Exception] {"error" (+ (. (type err) __name__) " " (str err))})))

(when (= __name__ "__main__")
  (for [line sys.stdin] (print (json.dumps (run (json.loads line))) :flush True)))
