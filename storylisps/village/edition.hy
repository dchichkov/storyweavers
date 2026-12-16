"Walk the village roads and enter the authored stories from their public places."

(import argparse importlib json os random sys)
(import storylisps.village.relay :as relay)
(import storylisps.village.continuity :as life)
(import storylisps.village.consequences :as effects)
(import collections [Counter deque])
(import functools [cache partial])
(import pathlib [Path])
(import storylisps.__main__ [directory play report-luna])
(import storylisps.adventures.linked-story [defaults world-types])
(import storylisps.adventures.network [DeferredWorld object-key])
(import storylisps.adventures.runtime [Adventure Gateway authoring-prefix item-names rule-instructions])
(import storylisps.adventures.sampling [emit-samples episode-detour episode-step print-sample story-key])
(import storylisps.adventures.street [LinkedStreet])
(import storylisps.proposer [luna-proposer])
(import storylisps.rule-log [RuleLog])
(import .catalog [Village])
(import .connected [scene-entity])
(import .worlds.index [entries])
(import .worlds.links [arrival-routes item-destinations routes :as portable-routes])

(setv road-world "village-roads"
      crossing "wren-lane")

(defclass VillageStreet [LinkedStreet]
  (setv gateways (| LinkedStreet.gateways
    {"village-roads" (Gateway "crossing" road-world crossing "the village roads" #("village roads"))})))

(defn public-room? [record]
  (or (= record.kind "street")
      (and (in record.kind #("building" "place")) (= (.get record.fields "access") "public"))))

(defn [cache] public-roads []
  (setv village (Village) first (village.fact crossing)
        queue [first] entities {} exits {} seen #{crossing})
  (for [record queue]
    (setv (get entities record.id) (scene-entity record None #())
          neighbors (lfor id (village.adjacent record.id)
            :setv place (village.fact id) :if (public-room? place) place)
          (get exits record.id) (tuple (gfor place neighbors place.id)))
    (for [place neighbors :if (not (in place.id seen))]
      (.add seen place.id)
      (.append queue place)))
  #(entities exits))

(defn story-module [slug]
  (importlib.import-module (+ "storylisps.village.worlds." (.replace slug "-" "_"))))

(defn load-story [slug]
  (setv module (story-module slug)
        entry (get entries slug))
  (when (or (!= module.entry-room entry.room) (!= module.story-type.title entry.title)
            (!= (. (get module.story-type.episodes "story") start) entry.room)
            (not (in entry.focus module.anchor-facts)))
    (raise (ValueError (+ "Story index differs from source for " slug "."))))
  module)

(defn [cache] linked-story-type [slug gates incoming outgoing]
  (setv module (load-story slug))
  (type module.story-type.__name__ #((relay.attach module.story-type incoming outgoing))
    {"gateways" (dict gates) "place_name" module.story-type.title "instructions" rule-instructions}))

(defn make-story [slug gates links]
  ((linked-story-type slug (tuple (.items gates)) (.get links.incoming slug) (.get links.outgoing slug))))

(defn portable-options [name world]
  (setv held (dfor item (world.cargo) (object-key name world item) item))
  (lfor [key target] (+ item-destinations (getattr world "relay_destinations" [])) :setv item (.get held key) :if item #(target item)))

(defclass VillageRoads [Adventure]
  (setv title "Village roads" place-name "the village roads" world-aliases #("village roads")
        classic-goal "Follow the roads to visit a story." instructions rule-instructions
        help "Walk to a nearby road or public place. Ask how to get to a story. You can also ask ‘Where can I use what I'm carrying?’"
        actions {} predicates {} seed-rules #()
        [entities exits] (public-roads))

  (defn __init__ [self]
    (setv self.gateways (| {"to-street" (Gateway crossing "street" "crossing" "the street" #("street"))}
             (dfor [slug entry] (.items entries)
               (+ "story-" slug) (Gateway entry.room slug entry.room entry.title #(slug)))))
    (.__init__ (super) crossing {}))

  (defn enable-links [self]
    (.enable-links (super))
    ;; Rooms and gateways stay fixed. Only imported objects can gain names on the roads.
    (setv self.road-names {})
    (for [[id entry] (.items self.entities) :if (not (in id self.imports))
          phrase (dict.fromkeys (item-names id entry))]
      (.append (.setdefault self.road-names phrase []) id)))

  (defn named-items [self wanted]
    (if self.linked
      (+ (.get self.road-names wanted [])
         (lfor id self.imports :if (in wanted (item-names id (get self.entities id))) id))
      (.named-items (super) wanted)))

  (defn query [self command]
    (when (= command "where can i use what i'm carrying")
      (setv options (portable-options road-world self))
      (if options (.join "\n" (lfor [target item] options
          (+ "Try " (self.name item) " in " (. (get entries target) title) ".")))
        "Ask how to get to a story by name."))))

(defn village-journey [[start road-world] [proposer-for None] [log-for None] [premise None] [links None] [state None] [selected None]]
  (setv links (or links (relay.published)) roads (VillageRoads) roads.relay-destinations links.destinations
        delayed (dfor [slug entry] (.items entries)
          :setv gates {"back-to-roads" (Gateway entry.room road-world entry.room "the village roads" #("village roads"))}
          slug (DeferredWorld (partial make-story slug gates links) entry.room entry.title gates)))
  ((if (is state None) life.VillageSession (partial life.ContinuingSession state selected)) (| (dfor [name world] (.items world-types) name (world))
      {"street" (VillageStreet) road-world roads}) start
    :premises (| defaults (dfor slug entries slug "story") (if premise {start premise} {}))
    :deferred delayed :proposer-for proposer-for :log-for log-for))

(defn [cache] road-distances [start]
  (setv exits (get (public-roads) 1) queue (deque [start]) distance {start 0})
  (while queue
    (setv room (.popleft queue))
    (for [next-room (get exits room) :if (not (in next-room distance))]
      (setv (get distance next-room) (+ 1 (get distance room)))
      (.append queue next-room)))
  distance)

(defn tour-goal [slug world later rng [planned None]]
  (setv endings world.episode.outcomes
        routes (if planned #(planned) (.values portable-routes))
        incoming (lfor route routes :if (= route.target slug)
          :setv view (.get world.import-views #(route.source route.item))
          :if (and view (world.carried? view.id)) route))
  (when incoming
    (setv route (rng.choice incoming))
    (when (and (not planned) route.alternatives)
      (setv route (rng.choice (arrival-routes route))))
    (return #((next (gfor [goal [ending _]] (.items endings) :if (= ending route.ending) goal)) route.effects)))
  (setv outgoing (lfor route routes
      :if (and (= route.source slug) (in route.target later))
      beat world.beats :if (in #(route.item "pack") beat.reveal)
      #(route.source-goal #(beat.id))))
  (if (and outgoing (or planned (< (rng.random) 0.5))) (rng.choice outgoing)
      #((rng.choice (list (. (get world.episodes world.premise) outcomes))) #())))

(defn finish-stop [game slug turn rng goal optional]
  (setv visits (Counter))
  (for [step (range 60)]
    (setv world (game.world))
    (when world.ending (break))
    (+= (get visits world.location) 1)
    (setv next-beat (next (gfor id optional :if (not (in id world.story)) id) goal)
          finish (episode-step world rng (world.toward-beat next-beat))
          command (if (and (< step 40) (< (rng.random) 0.4))
                    (episode-detour world rng visits finish optional) finish))
    (when (not command) (raise (ValueError (+ "No next action in " slug))))
    (turn command True)
    (when (and (= step 2) (. (game.world) answers))
      (turn (+ (.capitalize (rng.choice (list (. (game.world) answers)))) "?"))))
  (setv world (game.world))
  (when (not world.ending) (raise (ValueError (+ "Tour did not reach an ending in " slug)))))

(defn walk-to [game slug turn]
  (for [_ (range 100)]
    (when (= game.active slug) (return))
    (setv command (game.toward-world slug))
    (when (not command) (raise (ValueError (+ "No road to " slug))))
    (turn command True))
  (raise (ValueError (+ "Tour could not reach " slug))))

(defn next-source [remaining links rng room]
  ;; Start with a whole chain when possible. Break ties with a preference for nearby roads.
  (setv outgoing (lfor [s r] (.items links.outgoing)
                      :if (and (in s remaining) (in r.target remaining)) s)
        heads (lfor s outgoing :setv prev (.get links.incoming s)
                     :if (not (and prev (in prev.source remaining))) s)
        older (lfor r (.values portable-routes)
                :if (and (in r.source remaining) (in r.target remaining)) r.source)
        choices (or heads outgoing older (list remaining))
        distance (road-distances room))
  (get (rng.choices choices :weights
    (lfor s choices (/ 1 (+ 1 (get distance (. (get entries s) room)))))) 0))

(defn return-to-entry [game turn]
  (for [_ (range 60)]
    (setv w (game.world))
    (when (= w.location w.start) (return))
    (turn (w.go-toward w.start) True))
  (raise (ValueError "No way back to the public entrance.")))

(defn complete-handoff [game turn beat]
  "The last story action can move a recipient. Walk to them before handing over the item."
  (for [_ (range 60)]
    (setv w (game.world) step (w.toward-beat beat))
    (when (not step) (break))
    (turn step True)
    (when (in beat (. (game.world) story)) (return)))
  (raise (ValueError (+ "Unreachable handoff " beat " in " game.active))))

(defn chapter-prose [world]
  "Keep the narrated actions. Omit navigation, question turns and the repeated status line."
  (setv paragraphs [world.episode.opening])
  (for [event world.history :if (not-in event.verb #("go" "look-at"))]
    (setv lines (.splitlines event.reply))
    (when (and (> (len lines) 1)
               (or (= event.verb relay.use-id)
                   (in (get lines -1) (lfor [_ closing] (.values world.episode.outcomes) closing))))
      (.pop lines))
    (.extend paragraphs lines))
  (.join "\n\n" paragraphs))

(defn chapters [selected seed [limit None] [start None] [links None] [state None] [lap 1]]
  "Yield a chapter at a time. Finished worlds persist until the selected map is exhausted."
  (setv rng (random.Random seed) links (or links (relay.published)) index 0 circuit 0)
  (when (or (not selected) (and start (not-in start selected)))
    (raise (ValueError "Choose a starting story inside the selection.")))
  (while (or (is limit None) (< index limit))
    (+= circuit 1)
    (setv remaining (dict.fromkeys selected) game (village-journey :links links :state state :selected selected)
          previous None incoming None)
    (while (and remaining (or (is limit None) (< index limit)))
      (+= index 1)
      (setv turns [] passages (len game.passages)
            slug (cond incoming incoming.target
                       (and start (= index 1)) start
                       True (next-source remaining links rng (. (game.world road-world) location))))
      (.pop remaining slug)
      (defn turn [command [advance False]]
        (setv source game.active before (game.world) reply (game.turn command))
        (.append turns (| {"world" source "command" command "reply" reply}
          (if (!= source game.active) {"entered" game.active} {})))
        (when (and advance (is before (game.world)) (. (game.session) pending))
          ;; Imported cargo can share a label with the scene prop. Answer the
          ;; parser's clarification only for an unambiguous planned beat.
          (setv options (get (. (game.session) pending) 3)
                matches (set (gfor b before.beats
                  :if (and (in b.item options) (= command (before.beat-command b))) b.item)))
          (when (= 1 (len matches)) (return (turn (next (iter matches)) True))))
        (when (and advance (is before (game.world)))
          (raise (ValueError (+ "Stopped in " source " after " command " " reply))))
        reply)
      (walk-to game slug turn)
      (when state
        (setv game.changes [] game.chapter (+ index (* (- lap 1) (len selected)))))
      (setv opening (game.look) w (game.world)
            onward (and remaining (or (is limit None) (< index limit)))
            gift (.get links.outgoing slug)
            gift (when (and onward gift (in gift.target remaining)) gift)
            legacy (when (and (= lap 1) onward (not gift) (not incoming))
              (next (gfor r (.values portable-routes)
                          :if (and (= r.source slug) (in r.target remaining)) r) None))
            delivery (isinstance incoming relay.Relay))
      (when previous (turn (+ "What solved the problem in " (. (get entries previous) title) "?")))
      (setv prior (when state (life.archive state slug))
            opportunity (when state (life.opportunity game))
            known (when state (life.meeting w state))
            promise (when state (life.cue game)))
      (when prior (turn life.last-time))
      (when known (turn (life.ask-about w known)))
      (when (and state (or promise (= index 1)) (life.outstanding state)) (turn life.debt))
      (turn "What am I trying to do?")
      (when delivery (turn incoming.question))
      (setv [goal optional]
        (cond delivery #(incoming.via #())
              (or incoming legacy) (tour-goal slug w remaining rng (or incoming legacy))
              promise #(promise #())
              (and state (setx consequence (effects.prepare game))) #(consequence #((get w.consequence 1)))
              (and opportunity (= (get opportunity "kind") "recall")
                   (life.prefer-memory prior opportunity) (setx remembered (life.remembered-choice game)))
                ;; A carried alternative can reach the same ending but skip the
                ;; witnessed choice. Plan the insertion as well as its outcome.
                #(remembered #((get w.recollection 1)))
              state #((life.least-played state slug (. (get w.episodes "story") outcomes) rng) #())
              True #((rng.choice (list (. (get w.episodes "story") outcomes))) #())))
      (finish-stop game slug turn rng goal optional)
      (when delivery
        (when (= incoming.leave "entrance")
          (return-to-entry game turn))
        (complete-handoff game turn relay.use-id)
        (setv answer (turn incoming.question))
        (when (!= answer incoming.after)
          (raise (ValueError (+ "Missing consequence in " slug " for " incoming.question
                               " Received " (repr answer) " after " (repr (get turns -2)))))))
      (when (and incoming (not delivery)
                 (not (<= (set incoming.effects) (set (. (game.world) story)))))
        (raise (ValueError (+ "Missing portable effect in " slug))))
      (when state
        (when (in slug (effects.published))
          (turn (get effects.questions (. (get (effects.published) slug) kind))))
        ;; Reports need the actual final meeting. Do not walk away before archiving it.
        (for [r (effects.local game) :if (and (not r.place) (effects.evidence game r))]
          (turn (get effects.commands r.kind) True)))
      (when (and (not legacy) (life.settle game turn) state)
        (.append game.changes "local-return"))
      (setv familiar-item (when state (life.seen-before (game.world) state slug)))
      (when state
        (when familiar-item (turn (life.object-question (game.world) familiar-item)))
        (when promise (turn life.repay True) (turn life.receipt))
        (when (game.can-lend) (turn life.borrow True) (turn life.debt))
        (life.remember state slug (game.world) (+ index (* (- lap 1) (len selected))))
        (when (in "recall" game.changes)
          (setv (get state "visits" slug "advice") (get opportunity "key"))))
      (turn "What solved the problem?")
      (when state
        (for [r (effects.local game) :if r.place]
          (return-to-entry game turn)
          (when (effects.evidence game r)
            (turn (get effects.commands r.kind) True))))
      (when gift
        (return-to-entry game turn)
        (complete-handoff game turn relay.offer-id))
      (setv next-link (or gift (when legacy (rng.choice (arrival-routes legacy))))
            world (game.world))
      (when next-link
        (setv item (if gift (relay.parcel gift) legacy.item))
        (when (not (world.carried? item)) (raise (ValueError (+ "Missing cargo from " slug)))))
      (yield (| (if state
         {"prior" (when prior (get prior "chapter")) "familiar" known
          "shared_item" familiar-item "changes" game.changes "resolution" world.resolution "promise" promise
          "opportunity" opportunity
          "wheel_holder" (when (life.wheel state) (get (life.wheel state) "holder"))} {})
        {"world" slug "plot_title" world.title "sample" index "seed" seed "circuit" circuit
              "opening" opening "story" (chapter-prose world) "turns" turns "ending" world.ending "story_events" (sorted world.story)
              "from" (when incoming incoming.source) "next" (when next-link next-link.target)
              "connection" (cond delivery "relay" incoming "portable" previous "road" True "start")
              "passages" (lfor p (cut game.passages passages None) (p._asdict))}))
      (setv previous slug incoming next-link))))

(defn emit-chapters [selected seed count start json-lines summary prose [persistent False] [path None]]
  (setv stats (Counter) seen (set)
        stream (if persistent (life.walk chapters selected seed count start path)
                  (chapters selected seed count start)))
  (for [row stream]
    (if summary
      (do (.add seen (get row "world")) (+= (get stats (get row "connection")) 1))
      (do
        (if prose
          (print (+ (get row "plot_title") "\n\n" (get row "story") "\n"))
          (print-sample row json-lines))
        (sys.stdout.flush))))
  (when summary
    (print (json.dumps {"chapters" count "distinct_worlds" (len seen)
                         "connections" (dict stats)} :indent 2))))

(defn sample-tour [selected stops rng seed index [planned None] [planned-ending None]]
  (setv game (village-journey) opening (game.look) remaining (list selected)
        handoff (when planned (get portable-routes planned)))
  (when planned-ending
    (setv handoff (next (gfor route (arrival-routes handoff) :if (= route.ending planned-ending) route))))
  (setv first-leg (when handoff (rng.randrange (- stops 1)))
        fixed-stops (if handoff {first-leg handoff.source (+ first-leg 1) handoff.target} {})
        rounds [] turns [] previous None)
  (defn turn [command [advance False]]
    (setv source game.active before (game.world) reply (game.turn command))
    (.append turns (| {"world" source "command" command "reply" reply}
                     (if (!= source game.active) {"entered" game.active} {})))
    (when (and advance (is before (game.world)))
      (raise (ValueError (+ "Tour stopped at " source " after " command " " reply))))
    reply)
  (for [stop (range stops)]
    (setv distance (road-distances (. (game.world road-world) location))
          relevant (set (gfor [target _] (portable-options game.active (game.world)) target))
          free (if fixed-stops (lfor slug remaining :if (not (in slug (.values fixed-stops))) slug) remaining)
          slug (or (.get fixed-stops stop)
            (if previous
              (get (rng.choices free :weights
                (lfor name free (/ (if (in name relevant) 6 1)
                                   (+ 1 (get distance (. (get entries name) room)))))) 0)
              (rng.choice free))))
    (.remove remaining slug)
    (walk-to game slug turn)
    (when previous (turn (+ "What solved the problem in " (. (get entries previous) title) "?")))
    (turn "What am I trying to do?")
    (setv world (game.world) later (if (< stop (- stops 1)) remaining #())
          [goal optional] (tour-goal slug world later rng (when (in stop fixed-stops) handoff)))
    (finish-stop game slug turn rng goal optional)
    (setv world (game.world))
    (turn "What solved the problem?")
    (.append rounds #(slug (story-key world)))
    (setv previous slug))
  (| {"world" "village-roads" "plot_title" "A walk through the village" "sample" index "seed" seed
      "opening" opening "turns" turns "stops" rounds "ending" (. (game.world) ending)
      "worlds_visited" game.visited "passages" (lfor passage game.passages (passage._asdict))}
     (if planned {"planned_handoff" planned} {})
     (if planned-ending {"planned_ending" planned-ending} {})))

(defn emit-tours [selected stops count seed json-lines summary]
  (setv rng (random.Random seed) trips #{} seen (Counter) solutions #{} handoffs (Counter)
        allowed (set selected)
        eligible (when (and (>= stops 2) (< stops (len selected)))
          (lfor [name route] (.items portable-routes)
            :if (and (in route.source allowed) (in route.target allowed)) name))
        pending [] planned (Counter))
  (for [index (range 1 (+ count 1))]
    (setv handoff None planned-ending None)
    ;; Keep ordinary roaming in the sample and give every available link a turn.
    (when (and eligible (= (% index 4) 0))
      (when (not pending)
        (setv pending (list eligible))
        (.shuffle rng pending))
      (setv handoff (.pop pending))
      (setv route (get portable-routes handoff))
      (when route.alternatives
        (setv options (arrival-routes route)
              planned-ending (. (get options (% (get planned handoff) (len options))) ending)))
      (+= (get planned handoff) 1))
    (setv row (sample-tour selected stops rng seed index handoff planned-ending) rounds (get row "stops"))
    (.add trips (tuple rounds))
    (for [[slug [ending events]] rounds]
      (+= (get seen slug) 1)
      (.add solutions #(slug ending))
      (for [[name route] (.items portable-routes)
            :if (and (= slug route.target)
                     (any (gfor arrival (arrival-routes route) (<= (set arrival.effects) (set events)))))]
        (+= (get handoffs name) 1)))
    (when (not summary) (print-sample row json-lines)))
  (when summary
    (print (json.dumps {"tours" count "stops_per_tour" stops "distinct_tours" (len trips)
      "endings_seen" (len solutions) "visits_by_story" (dict seen)
      "planned_handoffs" (dict planned) "portable_handoffs" (dict handoffs)} :indent 2))))

(defn main []
  (setv parser (argparse.ArgumentParser :description __doc__)
        village (Village) facts village.paths)
  (setv mode (.add-mutually-exclusive-group parser))
  (.add-argument mode "--offline" :action "store_true")
  (.add-argument mode "--api-key-file" :type Path)
  (.add-argument parser "--luna-stats" :action "store_true")
  (.add-argument parser "--session-only" :action "store_true")
  (.add-argument parser "--world" :choices (list entries) :metavar "SLUG" :action "append")
  (.add-argument parser "--district" :choices (sorted (set (gfor path (.values facts) path.parent.name)))
    :action "append" :help "List or sample in these districts.")
  (.add-argument parser "--list" :action "store_true")
  (.add-argument parser "--remaining" :action "store_true" :help "List fact records without a published story.")
  (.add-argument parser "--sample" :nargs "?" :const "forever" :metavar "N"
    :help "Keep walking until interrupted, or emit N connected chapters.")
  (setv history (.add-mutually-exclusive-group parser))
  (.add-argument history "--persistent" :action "store_true"
    :help "Remember encounters, gifts and earlier choices across circuits (the default for continuous walks).")
  (.add-argument history "--fresh" :action "store_true"
    :help "Start each circuit with no prior visits. Disable persistent rules.")
  (.add-argument parser "--state" :type Path
    :help "Save or resume a persistent walk at this JSON file.")
  (.add-argument parser "--solo" :action "store_true" :help "Sample N independent plays per selected world.")
  (.add-argument parser "--start" :choices (list entries) :metavar "SLUG" :help "Start the walk here.")
  (.add-argument parser "--linked" :action "store_true" :help "Sample journeys across several stories.")
  (.add-argument parser "--stops" :type int :help "Use independent fixed-length tours of this many stops.")
  (.add-argument parser "--seed" :type int :default 27)
  (.add-argument parser "--summary" :action "store_true")
  (.add-argument parser "--jsonl" :action "store_true")
  (.add-argument parser "--prose" :action "store_true" :help "Read just the chapter titles and story text.")
  (setv args (.parse-args parser) selected (or args.world (list entries)))
  (when (and args.fresh (or args.state (is args.sample None) args.solo args.list args.remaining (is-not args.stops None)))
    (.error parser "--fresh requires continuous sampling without --state"))
  (when (and (is-not args.sample None) (not args.fresh) (not args.solo) (is args.stops None))
    (setv args.persistent True))
  (when args.state (setv args.persistent True))
  (when (and args.persistent (or (is args.sample None) args.solo args.list args.remaining (is-not args.stops None)))
    (.error parser "--persistent and --state require continuous --sample"))
  (when (and args.prose (or (is args.sample None) args.jsonl args.summary args.solo (is-not args.stops None)))
    (.error parser "--prose is for continuous sampling without --jsonl or --summary"))
  (when args.remaining
    (when (or args.world args.list args.linked (is-not args.sample None))
      (.error parser "--remaining lists fact records and cannot select or sample stories"))
    (setv published (set (gfor record (.values entries) record.focus)))
    (for [[id path] (sorted (.items facts))
          :if (and (not (in id published)) (or (not args.district) (in path.parent.name args.district)))]
      (setv fact (village.fact id))
      (print path.parent.name fact.kind id fact.name :sep "\t"))
    (return))
  (when args.district
    (when (and (not args.list) (is args.sample None)) (.error parser "--district requires --list or --sample"))
    (setv selected (lfor slug selected
      :if (in (. (get facts (. (get entries slug) focus)) parent name) args.district) slug))
    (when (not selected) (.error parser "No published stories match that selection")))
  (when (and (or args.linked args.solo args.start (is-not args.stops None)) (is args.sample None))
    (.error parser "Sampling options require --sample"))
  (cond
    args.list
      (for [slug selected] (print slug "\t" (. (get entries slug) title) :sep ""))
    (is-not args.sample None)
      (do
        (setv count None)
        (when (!= args.sample "forever")
          (when (not (and (.isdecimal args.sample) (> (int args.sample) 0)))
            (.error parser "Sample count must be positive"))
          (setv count (int args.sample)))
        (when (and (not count) (or args.summary args.solo (is-not args.stops None)))
          (.error parser "--summary, --solo and --stops require a finite --sample N"))
        (when (and args.solo (or args.linked args.start (is-not args.stops None)))
          (.error parser "--solo cannot be combined with linked options"))
        (when (and args.start (or (is-not args.stops None) (not-in args.start selected)))
          (.error parser "--start must be in the selected continuous walk"))
        (cond
          args.solo
            (emit-samples (dfor slug selected slug (. (load-story slug) story-type)) count args.seed args.jsonl
              :summary args.summary :premise "story" :max-actions 60 :explore-episodes True)
          (is-not args.stops None)
            (do
              (when (not (<= 1 args.stops (len (set selected))))
                (.error parser "--stops must fit the number of selected stories"))
              (emit-tours (list (dict.fromkeys selected)) args.stops count args.seed args.jsonl args.summary))
          True
            (try (emit-chapters selected args.seed count args.start args.jsonl args.summary args.prose args.persistent args.state)
              (except [KeyboardInterrupt] None)
              (except [BrokenPipeError] (setv sys.stdout None)))))
    True
      (do
        (when (and args.world (> (len args.world) 1)) (.error parser "Play starts in one world"))
        (setv key (when (not args.offline)
                    (if args.api-key-file (.strip (.read-text args.api-key-file :encoding "utf-8"))
                      (os.environ.get "OPENAI_API_KEY"))))
        (defn propose [world-type]
          (when key (luna-proposer key (if (is world-type VillageRoads) rule-instructions (authoring-prefix world-type True))
                      (when args.luna-stats report-luna))))
        (defn log-for [name]
          (when (not args.session-only) (RuleLog (/ directory ".learned-rules.sqlite3") name)))
        (play (village-journey (if args.world (get args.world 0) road-world) :proposer-for propose :log-for log-for) False))))

(when (= __name__ "__main__") (main))
