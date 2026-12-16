"Small, composable village handoffs. A relay adds two actual Adventure beats."
(import hy re)
(import collections [namedtuple])
(import functools [cache])
(import pathlib [Path])
(import hy.models [Expression Keyword String])
(import storylisps.adventures.runtime [Beat Entity Adventure normalize-adventure])
(import storylisps.adventures.network [ItemView])
(import .worlds.index [entries])

(setv directory (/ (. (Path __file__) parent) "relays")
      Relay (namedtuple "Relay" "source target via item detail offer use result question before after leave")
      Book (namedtuple "Book" "outgoing incoming destinations")
      offer-id "accept-relay" use-id "deliver-relay")

(defn relay [source target * via item detail offer use result question before after leave]
  (when (or (= source target) (not-in source entries) (not-in target entries))
    (raise (ValueError "A relay must join two different published stories.")))
  (when (or (= before after) (not (.endswith question "?"))
            (not (re.fullmatch "[a-z][a-z0-9-]*" leave)))
    (raise (ValueError "Check the receiver ID and the before/after question.")))
  (Relay source target via item detail offer use result question before after leave))

(defn read-relay [text]
  "Dispatch a single literal Hy call. Never execute a model's arbitrary code."
  (when (> (len text) 12000) (raise (ValueError "Oversized relay form.")))
  (setv forms (list (hy.read-many text)))
  (when (!= (len forms) 1) (raise (ValueError "Expected one relay.")))
  (setv form (get forms 0))
  (when (not (and (isinstance form Expression) (= (len form) 23) (= (get form 0) 'relay)
                  (all (gfor x (+ (cut form 1 3) (cut form 4 None 2))
                    (and (isinstance x String) (.strip x) (.isprintable x))))
                  (all (gfor k (cut form 3 None 2) (isinstance k Keyword)))))
    (raise (ValueError "Expected (relay SOURCE TARGET :via ... :leave ...) with literal strings.")))
  (setv fields (dfor [k v] (zip (cut form 3 None 2) (cut form 4 None 2)) k.name (str v)))
  (when (!= (set fields) (set (cut Relay._fields 2 None)))
    (raise (ValueError "Missing, repeated or unexpected relay keyword.")))
  (relay (str (get form 1)) (str (get form 2)) #** fields))

(defn parcel [r] (+ "relay-" r.source))

(defn book [links]
  (setv outgoing {} incoming {} destinations [])
  (for [r links]
    (when (or (in r.source outgoing) (in r.target incoming))
      (raise (ValueError "Two relays claim the same source or recipient story.")))
    (setv (get outgoing r.source) r (get incoming r.target) r)
    (.append destinations #(#(r.source (parcel r)) r.target)))
  (Book outgoing incoming destinations))

(defn [cache] published []
  (setv links [])
  (for [path (sorted (.glob directory "*.hy"))]
    (setv r (read-relay (.read-text path)))
    (when (!= path.stem (.replace r.source "-" "_"))
      (raise (ValueError (+ "Relay filename mismatch " path.name))))
    (.append links r))
  (book links))

(defclass RelayActions []
  (defn beat-blocker [self beat]
    (cond
      (and (= beat.id offer-id) (not self.ending)) "Finish the story before collecting a gift."
      (and (= beat.id use-id) (!= self.resolution self.incoming.via))
        "This gift needs a different moment in the story."
      True (.beat-blocker (super) beat)))

  (defn play-beat [self beat]
    ;; Keep the underlying solution available to ordinary story questions.
    (if (in beat.id #(offer-id use-id))
      (do
        (Adventure.play-beat self beat)
        (when (= beat.id use-id)
          (setv self.ending (parcel self.incoming))
          (self.tell self.incoming.result)))
      (.play-beat (super) beat)))

  (defn problem-answer [self]
    (+ (.problem-answer (super))
       (if (in use-id self.story) (+ " " self.incoming.result) ""))))

(defn attach [cls incoming outgoing]
  (when (not (or incoming outgoing)) (return cls))
  (setv beats [] extra {} answers {} imports {})
  (when outgoing
    (setv id (parcel outgoing)
          (get extra id) (Entity "item" outgoing.item #() outgoing.detail))
    (.append beats (Beat offer-id offer-id cls.start outgoing.offer
      (+ "You accepted " outgoing.item ".") :group offer-id :reveal #(#(id "pack"))
      :pattern "collect a gift at ?thing")))
  (when incoming
    (setv r incoming id (parcel r) key (normalize-adventure r.question))
    (when (or (not-in r.via (. (get cls.episodes "story") outcomes))
              (and (!= r.leave "entrance")
                   (or (not-in r.leave cls.entities) (!= (. (get cls.entities r.leave) kind) "person")))
              (in key cls.answers))
      (raise (ValueError (+ "Unknown ending, invalid person or duplicate question in " r.target))))
    (setv (get imports #(r.source id)) (ItemView id (Entity "item" r.item #() r.detail))
          (get answers key) (fn [w] (if (in use-id w.story) r.after r.before)))
    (setv place? (= r.leave "entrance") holder (if place? cls.start r.leave))
    (.append beats (Beat use-id use-id holder r.use r.result :after #(r.via) :carry #(id)
      :reveal #(#(id holder)) :group use-id
      :pattern (if place? "use the gift at ?thing" "share the gift with ?thing"))))
  (when (any (gfor b cls.beats (in b.id #(offer-id use-id))))
    (raise (ValueError "Reserved relay beat ID")))
  (type cls.__name__ #(RelayActions cls)
    {"incoming" incoming "outgoing" outgoing "entities" (| cls.entities extra)
     "import_views" (| cls.import-views imports) "answers" (| cls.answers answers)
     "beats" (+ cls.beats (tuple beats))
     "linked_epilogues" (| cls.linked-epilogues (set (gfor b beats b.id)))}))
