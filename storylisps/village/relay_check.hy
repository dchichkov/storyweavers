"Derive prompt evidence and replay restricted relay forms through real player commands."
(import json sys)
(import storylisps.village.relay :as relay)
(import .edition [load-story village-journey entries road-world chapters])
(import .edition-audit [checked-turn walkthrough-turn check navigate])

(defn people [w]
  (dfor [id entity] (.items w.entities)
        :if (and (= entity.kind "person") (w.here? id)) id entity.name))

(defn finish [game slug goal]
  (for [cmd (get (. (load-story slug) walkthroughs) goal)]
    (walkthrough-turn game cmd))
  (check (= (. (game.world) resolution) goal) (+ "Did not finish " slug " via " goal)))

(defn back [game]
  (for [_ (range 60)]
    (setv w (game.world))
    (when (= w.location w.start) (return))
    (checked-turn game (w.go-toward w.start)))
  (raise (ValueError "No path back to the entrance.")))

(defn card [slug]
  (setv module (load-story slug) cls module.story-type episode (get cls.episodes "story")
        endings {} common None)
  (for [[id [label closing]] (.items episode.outcomes)]
    (setv game (village-journey slug :links (relay.book [])))
    (finish game slug id)
    (setv w (game.world)
          (get endings id) {"ending" label "closing" closing "room" (w.name w.location)
                            "people" (people w) "positions" w.positions})
    (back game)
    (setv present (people (game.world))
          common (if (is common None) present (dfor [k v] (.items common) :if (in k present) k v))))
  {"title" cls.title "goal" episode.goal "opening" episode.opening
   "entrance" (. (get cls.entities cls.start) name) "present_at_entrance_after_any_ending" common
   "endings" endings})

(defn verify [r]
  (setv links (relay.book [r]) key #(r.source (relay.parcel r))
        goals (. (get (. (load-story r.source) story-type episodes) "story") outcomes)
        target-goals (. (get (. (load-story r.target) story-type episodes) "story") outcomes)
        proofs [])
  (defn reject [game cmd]
    (setv w (game.world) reply (game.turn cmd))
    (check (and (is w (game.world)) (not (. (game.session) missing))) (+ "Expected a blocked move: " cmd " " reply)))
  (defn command [w id] (w.beat-command (next (gfor beat w.beats :if (= beat.id id) beat))))
  (for [goal goals]
    (setv game (village-journey r.source :links links) pickup (command (game.world) relay.offer-id))
    (reject game pickup)
    (finish game r.source goal)
    (back game)
    (check (= r.offer (checked-turn game pickup)) "Gift did not enter the pack.")
    (reject game pickup)
    (navigate game road-world (set))
    (check (in (. (get entries r.target) title) (game.turn "Where can I use what I'm carrying?"))
           "Missing road hint.")
    (navigate game r.target (set))
    (check (and (in key (. (get game.passages -1) cargo))
                (in (. (get entries r.source) title) (game.turn (+ "Where did I get " r.item "?"))))
           "Gift lost its source.")
    (setv share (command (game.world) relay.use-id))
    (reject game share)
    (finish game r.target r.via)
    (when (= r.leave "entrance") (back game))
    (setv w (game.world) holder (if (= r.leave "entrance") w.start r.leave))
    (check (w.here? holder) (+ "Recipient absent at ending " r.via " in " w.location))
    (check (= r.before (game.turn r.question)) "Wrong answer before use.")
    (checked-turn game share)
    (reject game share)
    (setv w (game.world))
    (check (and (= r.after (game.turn r.question)) (= w.ending (relay.parcel r))
                (= holder (get w.positions (relay.parcel r)))
                (not (w.carried? (relay.parcel r)))) "Missing after-answer, recipient or ending.")
    (navigate game road-world (set))
    (check (in r.result (game.turn (+ "What solved the problem in " w.title "?"))) "Missing memory.")
    (navigate game r.target (set))
    (check (= r.after (game.turn r.question)) "Re-entry forgot the result.")
    (.append proofs [goal r.via w.location r.leave]))
  (setv alone (village-journey r.target :links links))
  (finish alone r.target r.via)
  (when (= r.leave "entrance") (back alone))
  (reject alone (command (alone.world) relay.use-id))
  (check (= (. (alone.world) ending) (get target-goals r.via 0)) "Solo ending changed.")
  (setv pair (list (chapters [r.source r.target] 27 2 r.source links)))
  (check (= (get pair 1 "ending") (relay.parcel r)) "Automatic sampler missed the delivery.")
  {"replays" proofs "ending" (relay.parcel r)})

(defn run [job]
  (try
    (if (isinstance job str) (card job)
      (do
        (setv r (relay.read-relay (get job "text")))
        (check (= [r.source r.target] [(get job "source") (get job "target")]) "Wrong assigned endpoints.")
        (verify r)))
    (except [e Exception] {"error" (+ (. (type e) __name__) " " (str e))})))

(when (= __name__ "__main__")
  (for [line sys.stdin]
    (print (json.dumps (run (json.loads line)) :ensure-ascii False) :flush True)))
