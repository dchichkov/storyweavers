"Connect village facts to Storylisps beats, movement, and questions."

(import storylisps.__main__ [play])
(import graphlib [TopologicalSorter])
(import storylisps.adventures.runtime [Adventure AdventureSession Entity Episode beat-pattern])
(import storylisps.rules [RuleError])
(import .catalog [Village])

(setv room-kinds #{"street" "building" "place"})

(defn room-entry [fact detail]
  (if detail detail
    (+ "You are " (if (= fact.kind "street") "on " "at ") fact.name ".")))

(defn scene-entity [record description aliases]
  (setv kind
    (cond
      (in record.kind room-kinds) "room"
      (= record.kind "person") "person"
      (and (= record.kind "object") (.get record.fields "portable")) "item"
      True "feature")
    address (.get record.fields "address")
    alias-list (+ (tuple aliases) (if (and address (!= address record.name)) #(address) #())))
  (Entity kind record.name alias-list
    (if (in record.kind room-kinds) (room-entry record description) (or description record.name))))

(defclass ConnectedStory [Adventure]
  (setv actions {} predicates {} seed-rules #() holder-covers {})

  (defn __init__ [self]
    (.__init__ (super) self.start self.starting-positions))

  (defn before-travel [self room]
    (when (in room self.closed-rooms)
      (raise (RuleError (+ (self.name room) " is closed to visitors.")))))

  (defn take [self item]
    (when (in item self.fixtures)
      (raise (RuleError (+ (self.name item) " belongs where it is."))))
    (.take (super) item))

  (defn open-position [self item]
    (setv child item position (.get self.positions item) visited #{item})
    (while (in position self.open-holders)
      (when (in position visited) (return None))
      (setv cover (.get self.holder-covers position))
      ;; A cover resting on a holder is visible from outside it.
      (when (and cover (!= child cover) (= (.get self.positions cover) position))
        (return None))
      (.add visited position)
      (setv child position position (.get self.positions position)))
    position)

  (defn here? [self item]
    (or (= item self.location) (= (self.open-position item) self.location)))

  (defn accessible? [self item]
    (or (.accessible? (super) item) (= (self.open-position item) "pack")))

  (defn target-room [self item]
    (if (= (self.kind item) "room") item (self.open-position item)))

  (defn retrieve [self item]
    (if (self.accessible? item) (self.command "take" item)
      (self.go-toward (self.target-room item))))

  (defn activities [self]
    (setv restricted (set (gfor id self.fixtures (self.command "take" id))))
    (lfor command (.activities (super)) :if (not (in command restricted)) command))

  (defn toward-beat [self id]
    (setv beat (next (gfor candidate self.beats :if (= candidate.id id) candidate))
          prerequisite (next (gfor earlier beat.after :if (not (in earlier self.story)) earlier) None))
    ;; A visible tool can still need to be lent before the player may take it.
    (if prerequisite (self.toward-beat prerequisite) (.toward-beat (super) id)))

  (defn finish-command [self]
    (self.toward-beat (next (iter (. (get self.episodes "story") outcomes)))))

  (defn questions [self] (+ (.questions (super)) (lfor question self.answers (+ (.capitalize question) "?"))))

  (defn query [self command]
    (setv answer (.get self.answers command))
    (when answer (answer self))))

(defn connected-story [title start opening goal endings beats
                      rooms [cast None] [props None] [local None]
                      [details None] [aliases None] [fixtures #()]
                      [closed #()] [answers None] [village None] [open-holders None]
                      [holder-covers None]]
  "Make a small Adventure with canonical rooms and scene-local cast and props."
  (setv village (or village (Village))
        places (tuple (dict.fromkeys rooms))
        positions (| (or cast {}) (or props {}))
        local (or local {})
        details (or details {})
        aliases (or aliases {})
        entities (dfor id (dict.fromkeys (+ places (tuple positions)))
                     :if (not (in id local))
                     id (scene-entity (village.fact id) (.get details id) (.get aliases id #())))
        entities (| entities local)
        positions (dfor [id location] (.items positions)
                     id (if (and (is location None) (not (in id local)))
                          (get (village.initial-placement id) 0)
                          location))
        exits (dfor room places
                room (tuple (gfor id (village.adjacent room) :if (in id places) id)))
        closed-rooms (set closed)
        fixtures (set fixtures)
        open-holders (dict (or open-holders {}))
        holder-covers (dict (or holder-covers {}))
        beat-ids (set (gfor beat beats beat.id))
        verbs-by-pattern {})
  (when (or (not (in start exits)) (in start closed-rooms) (not (<= closed-rooms (set places))))
    (raise (ValueError (+ title " has an invalid starting room or closed room"))))
  (when (not (<= fixtures (set entities)))
    (raise (ValueError (+ title " has a fixture outside the scene"))))
  (for [[id preposition] (.items open-holders)]
    (when (or (not (in id positions))
              (not (in (. (get entities id) kind) #("item" "feature")))
              (not (in preposition #("in" "on"))))
      (raise (ValueError (+ title " has an invalid open holder " id)))))
  (for [[holder cover] (.items holder-covers)]
    (when (or (not (in holder open-holders)) (= cover holder)
              (not (in cover positions)) (not (in (. (get entities cover) kind) #("item" "feature"))))
      (raise (ValueError (+ title " has an invalid cover for " holder)))))
  (when (!= (len beats) (len beat-ids))
    (raise (ValueError (+ title " repeats a beat ID"))))
  (when (or (not endings) (not (<= (set endings) beat-ids)))
    (raise (ValueError (+ title " has an ending without a beat"))))
  (for [[id position] (.items positions)]
    (when (not (or (is position None) (= position "pack") (in position entities)))
      (raise (ValueError (+ title " has an unknown position for " id)))))
  (for [beat beats]
    (setv pattern (beat-pattern beat))
    (when (!= (.setdefault verbs-by-pattern pattern beat.verb) beat.verb)
      (raise (ValueError (+ title " assigns conflicting verbs to " pattern))))
    (when (or (not (in beat.item entities))
              (not (<= (set beat.after) beat-ids))
              (not (<= (set beat.carry) (set entities))))
      (raise (ValueError (+ title " has invalid prerequisites or entities at " beat.id))))
    (for [[item position] beat.reveal]
      (when (or (not (in item entities))
                (not (or (is position None) (in position entities) (in position #("here" "pack")))))
        (raise (ValueError (+ title " has an invalid move at " beat.id))))))
  (.prepare (TopologicalSorter (dfor beat beats beat.id beat.after)))
  (type (+ "Connected " title) #(ConnectedStory)
    {"title" title "start" start "classic_goal" goal "classic_finish" "The story is complete."
     "help" "Ask WHAT CAN I DO? to see actions nearby. You can also examine people and things."
     "entities" entities "exits" exits "starting_positions" positions "closed_rooms" closed-rooms
     "fixtures" fixtures "open_holders" open-holders "holder_covers" holder-covers
     "beats" (tuple beats) "answers" (or answers {})
     "backstory_ids" (frozenset village.loaded)
     "episodes" {"story" (Episode title start opening goal endings)}}))

(defn at-item [world id [plural False]]
  "Describe the item's current whereabouts without advancing the story."
  (setv place (.get world.positions id)
        name (world.name id)
        subject (+ (.upper (cut name 0 1)) (cut name 1 None))
        verb (if plural " are " " is ")
        preposition (.get (getattr world "open_holders" {}) place))
  (cond
    (= place "pack") (+ "You're carrying " name ".")
    (is place None) (+ "You haven't found " name " yet.")
    (in place world.offstage) (get world.offstage place)
    (= place "away") (+ subject verb "no longer here.")
    (= (world.kind place) "person") (+ (world.name place) " has " name ".")
    (= (world.kind place) "room") (+ subject verb "at " (world.name place) ".")
    preposition (+ subject verb preposition " " (world.name place) ".")
    True (+ subject verb "with " (world.name place) ".")))

(defn instance [world-type]
  (setv world (world-type))
  (world.start-episode "story")
  world)

(defn play-connected [world-type]
  (play (AdventureSession (instance world-type)) False))
