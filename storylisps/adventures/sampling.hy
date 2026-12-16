"Choose actions from live simulator state and count different story outcomes."

(import hashlib json random)
(import collections [Counter])
(import .runtime [AdventureSession])

(setv novel-commands
  {"Jump in the puddle." "Cannonball into the puddle."
   "Balance on the stepping stones." "Tiptoe across the stepping stones."
   "Fold the scrap paper." "Crease the scrap paper into a boat."
   "Search the reeds." "Hunt through the reeds."
   "Watch the robin." "Wait quietly for the robin."
   "Repair the pinwheel." "Patch up the pinwheel."
   "Clear the drain." "Scoop the leaves out of the drain."
   "Turn on the lantern." "Click on the lantern."
   "Turn on the flashlight." "Click on the flashlight."
   "Open the chest." "Lift the lid of the shoebox chest."
   "Raise the signal flag." "Hoist the signal flag."
   "Draw the channel on the blank chart." "Sketch the route on the blank chart."
   "Unbar the harbor gate." "Remove the bricks from the harbor gate."
   "Build a raft from the spare cardboard." "Make a raft out of the spare cardboard."
   "Uncork the message bottle." "Pop the cork from the message bottle."
   "Free the trapped turtle." "Set the trapped turtle loose."})

(defn story-key [world]
  (when world.ending
    #(world.ending (tuple (sorted world.story)))))

(defn roaming-command [world rng visits action-weight finish]
  (setv weights (dfor action (world.activities) action action-weight))
  (for [[room path] (.items (world.travel-options))]
    (setv (get weights path) (/ 1.6 (+ 1 (* 0.65 (get visits room))))))
  ;; Let the main problem develop during exploration, then bring it to a close.
  (when (and finish (not (.startswith finish "Show ")))
    (setv (get weights finish) (+ 1.1 (.get weights finish 0))))
  (if weights (get (rng.choices (list weights) :weights (list (.values weights))) 0) finish))

(defn episode-detour [world rng visits finish [planned-imports None]]
  (setv weights (dfor beat world.beats
    :if (and (not beat.group) (not (in beat.id world.episode.outcomes)) (not (world.beat-blocker beat)))
    ;; Using an imported item can commit us to a multi-step test or return.
    ;; A linked sampler schedules those steps together. An incidental question
    ;; or local action must not start a second, unplanned arrival route.
    :if (or (is planned-imports None) (in beat.id planned-imports)
            (not (any (gfor item beat.carry (in item world.imports)))))
    :setv command (world.toward-beat beat.id)
    :if command command (if (world.accessible? beat.item) 1.5
                        (/ 1 (+ 1 (get visits (world.target-room beat.item)))))))
  (when finish (setv (get weights finish) 1.5))
  (when weights (get (rng.choices (list weights) :weights (list (.values weights))) 0)))

(defn episode-step [world rng planned-command]
  ;; A story may declare several actions that all advance the same step.
  (for [alternatives (getattr world "sample_alternatives" #())]
    (setv commands (lfor beat world.beats
      :if (and (in beat.id alternatives) (world.accessible? beat.item) (not (world.beat-blocker beat)))
      (world.beat-command beat)))
    (when (and (> (len commands) 1) (in planned-command commands))
      (return (rng.choice commands))))
  planned-command)

(defn sample-one [world-type rng propose premise [max-actions None] [explore-episodes False]]
  (setv session (AdventureSession (world-type) :propose propose)
        world session.world)
  (world.start-episode premise)
  (setv goal (when world.episode (rng.choice (list world.episode.outcomes)))
        opening (session.look)
        turns [] questions [] novel-turns []
        asked #{}
        visits (Counter {session.world.location 1})
        explore-for (if goal (rng.randint 2 5) (rng.randint 5 55))
        action-weight (rng.uniform 0.5 4.0)
        question-at #{0 (rng.randint 2 7) (// explore-for 2)})

  (defn turn [command]
    (setv reply (session.turn command))
    (.append turns {"command" command "reply" reply})
    reply)

  (defn ask [[preferred None]]
    (setv available (lfor question (session.world.questions) :if (not (in question asked)) question))
    (when available
      (setv question (if (in preferred available) preferred (rng.choice available)))
      (.add asked question)
      (.append questions {"question" question "answer" (turn question) "turn" (len turns)})))

  (setv action-limit (if (is max-actions None) (+ explore-for 24) max-actions))
  (for [step (range action-limit)]
    (setv world session.world)
    (when world.ending (break))
    (when (in step question-at) (ask (when (and goal (= step 0)) "What am I trying to do?")))
    (setv exploring (if (and goal explore-episodes)
                      (and (< step (- action-limit 20)) (< (rng.random) 0.4))
                      (< step explore-for))
          finish (if goal
            (episode-step world rng
              (or (world.toward-beat goal)
                  (next (gfor action (.values (world.episode-plans)) :if action action) None)))
            (world.finish-command))
          command (cond
            (and exploring goal explore-episodes) (episode-detour world rng visits finish)
            (and exploring (not goal)) (roaming-command world rng visits action-weight finish)
            True finish))
    (when (not command) (break))

    (setv novel (when (and propose (not novel-turns)) (.get novel-commands command)))
    (when novel
      (setv reply (turn novel)
            used (> (len session.world.history) (len world.history)))
      (.append novel-turns {"command" novel "used" used "learned" (.startswith reply "Learned ")}))
    (when (or (not novel) (not used))
      (turn command))
    (when (!= session.world.location world.location)
      (+= (get visits session.world.location) 1))
    ;; A failed closing action would be selected again from the same state.
    (when (and (not exploring) (is world session.world)) (break)))

  (ask (when goal "What solved the problem?"))
  (setv key (story-key session.world))
  {"opening" opening "turns" turns "ending" session.world.ending
   "premise" premise
   "plot_resolution" (when key (or session.world.resolution session.world.classic-resolution))
   "plot_title" (if goal session.world.episode.title session.world.title)
   "route" (when key (cut (.hexdigest (hashlib.sha256 (.encode (json.dumps key)))) 0 16))
   "story_events" (sorted session.world.story)
   "questions" questions "luna_turns" novel-turns
   "learned_rules" (lfor rule session.rules rule.source)})

(defn playthroughs [worlds count seed [proposer-for None] [premise None] [max-actions None] [explore-episodes False]]
  (for [[world-name world-type] (.items worlds)]
    ;; Each world gets the same sequence whether or not the other is selected.
    (setv rng (random.Random (+ (str seed) "/" world-name))
          schedule (random.Random (+ (str seed) "/" world-name "/premises"))
          choices (if premise [premise] ["classic" #* world-type.episodes])
          deck []
          propose (when proposer-for (proposer-for world-type)))
    (for [index (range 1 (+ count 1))]
      (when (not deck)
        (setv deck (list choices))
        (.shuffle schedule deck))
      (yield (| {"world" world-name "sample" index "seed" seed}
                (sample-one world-type (random.Random (.getrandbits rng 64)) propose (.pop deck)
                            :max-actions max-actions :explore-episodes explore-episodes))))))

(defn print-sample [sample json-lines]
  (if json-lines
    (print (json.dumps sample :ensure-ascii False))
    (do
      (print (+ "\n" (.capitalize (get sample "world")) " " (str (get sample "sample"))
                " · " (get sample "plot_title")))
      (print (get sample "opening"))
      (for [turn (get sample "turns")]
        (print (+ "> " (get turn "command")))
        (print (get turn "reply")))
      (when (not (get sample "ending"))
        (print "This sample did not reach an ending.")))))

(defn emit-samples [worlds count seed json-lines [proposer-for None] [summary False]
                    [unique False] [unique-plot False] [premise None] [max-actions None] [explore-episodes False]]
  (setv counts (dfor name worlds name (Counter))
        seen (dfor name worlds name (set))
        covered (dfor name worlds name (set))
        endings (dfor name worlds name (Counter))
        plots (dfor name worlds name {}))
  (for [sample (playthroughs worlds count seed :proposer-for proposer-for :premise premise
                              :max-actions max-actions :explore-episodes explore-episodes)]
    (setv name (get sample "world") route (get sample "route") stats (get counts name)
          first-time (and route (not (in route (get seen name))))
          resolutions (.setdefault (get plots name) (get sample "premise") (Counter))
          resolution (get sample "plot_resolution")
          new-plot (and resolution (not (in resolution resolutions))))
    (+= (get stats "attempted") 1)
    (+= (get stats "completed") (int (bool route)))
    (+= (get stats "distinct") (int (bool first-time)))
    (+= (get stats "distinct_plots") (int (bool new-plot)))
    (+= (get stats "questions") (len (get sample "questions")))
    (+= (get stats "luna_attempts") (len (get sample "luna_turns")))
    (+= (get stats "luna_learned") (sum (gfor turn (get sample "luna_turns") (get turn "learned"))))
    (when route
      (.add (get seen name) route)
      (.update (get covered name) (get sample "story_events"))
      (+= (get resolutions resolution) 1)
      (+= (get (get endings name) (get sample "ending")) 1))
    (when (and (not summary) (or (not unique) first-time) (or (not unique-plot) new-plot))
      (print-sample sample json-lines)))
  (when summary
    (print (json.dumps
      {"seed" seed "worlds" (dfor name worlds name
        (| (dict (get counts name)) {"endings" (dict (get endings name))
                                      "plots" (get plots name)
                                      "story_events_covered" (len (get covered name))}))}
      :indent 2))))
