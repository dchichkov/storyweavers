"World travel, persistent local scenes, and memories shared across a journey."

(import collections [deque namedtuple])
(import .runtime [AdventureSession noun])
(import ..blocks [normalize])
(import ..rules [RuleError])

(setv TravelItem (namedtuple "TravelItem" ["key" "entity" "worn"])
      ItemView (namedtuple "ItemView" ["id" "entity"])
      Crossing (namedtuple "Crossing" ["destination" "world" "cargo"])
      Passage (namedtuple "Passage" ["source" "from_room" "destination" "to_room" "cargo"])
      Memory (namedtuple "Memory" ["world" "event" "gained"]))

(defn object-key [name world item]
  (setv imported (.get world.imports item))
  (if imported imported.key #(name item)))

(defn travel-item [name world item]
  (or (.get world.imports item)
      (TravelItem #(name item) (. (get world.entities item) (_replace :detail (world.description item)))
        (bool (world.worn? item)))))

(defn receive [name world item marks]
  (setv [origin id] item.key
        local id)
  (when (!= name origin)
    (setv view (.get world.import-views item.key)
          local (or (when view view.id)
                    (next (gfor [existing arrival] (.items world.imports) :if (= arrival.key item.key) existing) None)))
    (when (not local)
      (setv base (+ origin "-" id) local base number 2
            reserved (set (gfor view (.values world.import-views) view.id)))
      (while (or (in local world.entities) (in local reserved))
        (setv local (+ base "-" (str number)))
        (+= number 1)))
    (setv (get world.imports local) item
          (get world.entities local) (if view view.entity item.entity)))
  (setv (get world.positions local) "pack"
        (get world.marks local) marks)
  local)

(defclass LinkedSession []
  (defn __init__ [self worlds start [premises None] [proposer-for None] [log-for None]]
    (when (not (in start worlds)) (raise (ValueError (+ "Unknown starting world " start "."))))
    (setv self.active start self.visited [start] self.memory [] self.passages [] self.sessions {})
    (for [[name world] (.items worlds)]
      (for [[id gate] (.items world.gateways)]
        (when (or (in id world.entities) (not (in gate.room world.exits))
                  (= name gate.world) (not (in gate.world worlds))
                  (not (in gate.arrival (. (get worlds gate.world) exits))))
          (raise (ValueError (+ "Invalid world exit " name "/" id "."))))))
    (for [[name world] (.items worlds)]
      (world.enable-links)
      (world.start-episode (.get (or premises {}) name "classic"))
      (setv (get self.sessions name) (AdventureSession world
        :network self
        :propose (when proposer-for (proposer-for (type world)))
        :rule-log (when log-for (log-for name))))))

  (defn session [self [name None]] (get self.sessions (or name self.active)))
  (defn world [self [name None]] (. (self.session name) world))
  (defn look [self] ((. (self.session) look)))
  (defn turn [self line] ((. (self.session) turn) line))

  (defn prepare-crossing [self source]
    (setv gate source.departure
          destination ((. (self.world gate.world) fork))
          cargo [])
    (setv destination.location gate.arrival)
    (when (not destination.history) (setv destination.visited #{}))
    (.add destination.visited gate.arrival)
    (for [id (source.cargo)]
      (setv item (travel-item self.active source id))
      (receive gate.world destination item (.get source.marks id (frozenset)))
      (setv (get source.positions id) "away")
      (.append cargo item.key))
    (destination.before-travel gate.arrival)
    (Crossing gate.world destination (tuple cargo)))

  (defn accept-trial [self previous trial]
    (for [event (cut trial.history (len previous.history) None)]
      (.append self.memory (Memory self.active event
        (tuple (gfor item event.gained (object-key self.active trial item))))))
    (when trial.crossing
      (setv crossing trial.crossing
            target (self.session crossing.destination)
            focus (. (self.session) focus)
            carried (when focus (object-key self.active trial focus)))
      (.append self.passages (Passage self.active trial.location crossing.destination crossing.world.location crossing.cargo))
      (setv target.world crossing.world
            target.focus (when (in carried crossing.cargo)
                           (next (gfor id (crossing.world.cargo)
                             :if (= carried (object-key crossing.destination crossing.world id)) id) None))
            target.pending None
            target.missing None
            self.active crossing.destination
            trial.crossing None
            trial.departure None)
      (when (not (in self.active self.visited))
        (.append self.visited self.active))))

  (defn toward-world [self destination]
    (setv queue (deque)
          visited #{self.active})
    (for [[id gate] (.items (. (self.world) gateways))]
      (setv command ((. (self.world) toward-gateway) id))
      (when command (.append queue #(gate.world command))))
    (while queue
      (setv [name command] (.popleft queue))
      (when (= name destination) (return command))
      (when (not (in name visited))
        (.add visited name)
        (for [gate (.values (. (self.world name) gateways))]
          (.append queue #(gate.world command))))))

  (defn where-happened [self name room]
    (setv world (self.world name))
    (+ (world.name room) " in " world.place-name))

  (defn key-for [self phrase]
    (setv known (| (set (gfor memory self.memory key memory.gained key))
                   (set (gfor passage self.passages key passage.cargo key)))
          matches (lfor name (if (in phrase #("it" "them" "that")) [self.active] self.visited)
                        :setv world (self.world name)
                        item ((. (self.session name) select-items) phrase)
                        :setv key (object-key name world item)
                        :if (in key known) #(key (= (noun phrase) (noun (normalize (world.name item))))))
          exact (lfor [key exact-name] matches :if exact-name key)
          candidates (list (dict.fromkeys (or exact (lfor [key _] matches key)))))
    (when (= (len candidates) 1) (get candidates 0)))

  (defn provenance [self phrase]
    (setv key (self.key-for phrase))
    (setv gains (lfor memory self.memory :if (in key memory.gained) memory))
    (if gains
      (do
        (setv first-memory (get gains 0)
              last-memory (get gains -1)
              origin (self.where-happened first-memory.world first-memory.event.room))
        (+ (if (= first-memory.event.verb "fold") "You folded it at " "You first got it at ") origin "."
           (if (and (!= first-memory last-memory) (= last-memory.event.verb "take"))
             (+ " You picked it up again at " (self.where-happened last-memory.world last-memory.event.room) ".") "")))
      (if key "You already had it when this journey began." "You haven't picked that up during this journey.")))

  (defn whereabouts [self phrase]
    (setv key (self.key-for phrase))
    (when key
      (for [name self.visited]
        (setv world (self.world name))
        (for [[item place] (.items world.positions) :if (= (object-key name world item) key)]
          (cond
            (= place "pack") (return (+ "You have " (world.name item) " with you."))
            (in place world.offstage) (return (get world.offstage place))
            (in place world.visited) (return (+ (.capitalize (world.name item)) " is at " (self.where-happened name place) ".")))))))

  (defn named-world [self phrase]
    (setv wanted (noun phrase))
    (next (gfor name self.sessions :if (in wanted (+ #(name) (. (self.world name) world-aliases))) name) None))

  (defn answer [self session command]
    (cond
      (in command #("which worlds have i visited" "where have i been"))
        (+ "You've visited " (.join ", " (lfor name self.visited (. (self.world name) place-name))) ".")
      (in command #("where was i before this" "where did i come from"))
        (do
          (setv memory (next (gfor memory (reversed self.memory) :if (= memory.event.verb "go") memory) None))
          (if memory (+ "You came from " (self.where-happened memory.world memory.event.room) ".")
            "You haven't gone anywhere yet."))
      (.startswith command "where did i get ") (self.provenance (cut command 16 None))
      (.startswith command "where is ") (self.whereabouts (cut command 9 None))
      (.startswith command "what solved the problem in ")
        (do
          (setv name (self.named-world (cut command (len "what solved the problem in ") None)))
          (when name
            (if (in name self.visited) ((. (self.world name) problem-answer))
              (+ "You haven't visited " (. (self.world name) place-name) " yet."))))
      (.startswith command "how do i get to ")
        (do
          (setv name (self.named-world (cut command 16 None)))
          (when name
            (if (= name self.active) "You're already there." (self.toward-world name))))
      (.startswith command "what happened in ")
        (do
          (setv name (self.named-world (cut command 17 None)))
          (when name
            (setv event (next (gfor memory (reversed self.memory) :if (and (= name memory.world)
                                (not (in memory.event.verb #("go" "look-at")))) memory.event) None))
            (if event event.reply (+ "You haven't done anything in " (. (self.world name) place-name) " yet.")))))))
