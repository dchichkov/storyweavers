"Walk the village roads and enter the authored stories from their public places."

(import argparse importlib json os random)
(import collections [Counter deque])
(import functools [cache partial])
(import pathlib [Path])
(import storylisps.__main__ [directory play report-luna])
(import storylisps.adventures.linked-story [defaults world-types])
(import storylisps.adventures.network [DeferredWorld LinkedSession object-key])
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

(defn [cache] linked-story-type [slug gates]
  (setv module (load-story slug))
  (type module.story-type.__name__ #(module.story-type)
    {"gateways" (dict gates) "place_name" module.story-type.title "instructions" rule-instructions}))

(defn make-story [slug gates]
  ((linked-story-type slug (tuple (.items gates)))))

(defn portable-options [name world]
  (setv held (dfor item (world.cargo) (object-key name world item) item))
  (lfor [key target] item-destinations :setv item (.get held key) :if item #(target item)))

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

(defn village-journey [[start road-world] [proposer-for None] [log-for None] [premise None]]
  (setv roads (VillageRoads)
        delayed (dfor [slug entry] (.items entries)
          :setv gates {"back-to-roads" (Gateway entry.room road-world entry.room "the village roads" #("village roads"))}
          slug (DeferredWorld (partial make-story slug gates) entry.room entry.title gates)))
  (LinkedSession (| (dfor [name world] (.items world-types) name (world))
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
    (for [_ (range 100)]
      (when (= game.active slug) (break))
      (setv command (game.toward-world slug))
      (when (not command) (raise (ValueError (+ "No road to " slug))))
      (turn command True))
    (when (!= game.active slug) (raise (ValueError (+ "Tour could not reach " slug))))
    (when previous (turn (+ "What solved the problem in " (. (get entries previous) title) "?")))
    (turn "What am I trying to do?")
    (setv world (game.world) later (if (< stop (- stops 1)) remaining #())
          [goal optional] (tour-goal slug world later rng (when (in stop fixed-stops) handoff)) visits (Counter))
    (for [step (range 60)]
      (setv world (game.world))
      (when world.ending (break))
      (+= (get visits world.location) 1)
      (setv next-beat (next (gfor id optional :if (not (in id world.story)) id) goal)
            finish (episode-step world rng (world.toward-beat next-beat))
            command (if (and (< step 40) (< (rng.random) 0.4)) (episode-detour world rng visits finish) finish))
      (when (not command) (raise (ValueError (+ "No next action in " slug))))
      (turn command True)
      (when (and (= step 2) (. (game.world) answers))
        (turn (+ (.capitalize (rng.choice (list (. (game.world) answers)))) "?"))))
    (setv world (game.world))
    (when (not world.ending) (raise (ValueError (+ "Tour did not reach an ending in " slug))))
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
  (.add-argument parser "--sample" :type int)
  (.add-argument parser "--linked" :action "store_true" :help "Sample journeys across several stories.")
  (.add-argument parser "--stops" :type int :default 2 :help "How many stories to visit in each sampled journey.")
  (.add-argument parser "--seed" :type int :default 27)
  (.add-argument parser "--summary" :action "store_true")
  (.add-argument parser "--jsonl" :action "store_true")
  (setv args (.parse-args parser) selected (or args.world (list entries)))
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
  (when (and args.linked (is args.sample None)) (.error parser "--linked requires --sample"))
  (cond
    args.list
      (for [slug selected] (print slug "\t" (. (get entries slug) title) :sep ""))
    (is-not args.sample None)
      (do
        (when (< args.sample 1) (.error parser "--sample requires a positive count"))
        (if args.linked
          (do
            (when (not (<= 1 args.stops (len (set selected))))
              (.error parser "--stops must fit the number of selected stories"))
            (emit-tours (list (dict.fromkeys selected)) args.stops args.sample args.seed args.jsonl args.summary))
          (emit-samples (dfor slug selected slug (. (load-story slug) story-type)) args.sample args.seed args.jsonl
            :summary args.summary :premise "story" :max-actions 60 :explore-episodes True)))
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
