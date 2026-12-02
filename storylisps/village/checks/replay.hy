"Play and check both endings of a village episode through Storylisps."

(import sys)
(import storylisps.adventures.runtime [AdventureSession])
(import storylisps.village.connected [instance play-connected])

(defn replay-route [world-type goal questions [max-actions 60]]
  (setv session (AdventureSession (instance world-type))
        expected-ending (get session.world.episode.outcomes goal 0)
        transcript [[None (session.look)]])
  (defn turn [command]
    (setv reply (session.turn command))
    (.append transcript [command reply])
    reply)
  (for [_ (range max-actions)]
    (when session.world.ending (break))
    (setv before session.world
          command (before.toward-beat goal))
    (when (not command)
      (raise (AssertionError (+ goal " could not find its next action at " before.location))))
    (setv reply (turn command))
    (when (is session.world before)
      (raise (AssertionError (+ goal " could not continue with " command "\n" reply)))))
  (when (!= session.world.ending expected-ending)
    (raise (AssertionError (+ goal " expected " expected-ending " but reached " (str session.world.ending)))))
  (for [[question expected] questions]
    (setv reply (turn question))
    (when (not (in expected reply))
      (raise (AssertionError (+ question "\nExpected " expected "\n" reply)))))
  [session.world transcript])

(defn run-story-check [world-type questions]
  "Interactively play, or replay every ending and verify the authored questions."
  (when (= (cut sys.argv 1 None) ["--play"])
    (play-connected world-type)
    (return))
  (when (!= (set questions) (set (. (get world-type.episodes "story") outcomes)))
    (raise (ValueError "Each ending needs a set of questions")))
  (print (+ "# " world-type.title))
  (for [[goal facts-to-check] (.items questions)]
    (setv [world transcript] (replay-route world-type goal facts-to-check))
    (print (+ "\n## " (.capitalize (.replace world.ending "-" " "))))
    (print "\n```text")
    (for [[command reply] transcript]
      (when command (print (+ "> " command)))
      (print reply))
    (print "```")))
