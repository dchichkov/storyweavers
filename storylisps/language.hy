"English commands over the Hy Planner port and its discourse state."

(import itertools operator re)
(import .rules [RuleError])
(import .world [colors cube? description kinds measurement toys])

(setv articles #{"a" "an" "the" "one" "ones" "of" "any" "there" "some"}
      generic #{"object" "thing" "objects" "things" "anything" "everything"}
      plurals {"blocks" "block" "cubes" "cube" "pyramids" "pyramid"
               "boxes" "box" "tables" "table" "stacks" "stack"
               "objects" "object" "things" "thing"}
      counts {"one" 1 "two" 2 "three" 3 "four" 4 "five" 5 "both" 2 "all" None}
      magnitudes {"tallest" #("height" max) "shortest" #("height" min)
                  "biggest" #("size" max) "largest" #("size" max)
                  "smallest" #("size" min) "littlest" #("size" min)
                  "widest" #("width" max) "narrowest" #("width" min)}
      comparisons {"taller" #("height" operator.gt) "shorter" #("height" operator.lt)
                   "bigger" #("size" operator.gt) "smaller" #("size" operator.lt)
                   "wider" #("width" operator.gt) "narrower" #("width" operator.lt)}
      relations {"in" "in" "inside" "in" "on" "on" "on top of" "on"
                 "directly on" "direct" "supported by" "direct" "supporting" "supporting"
                 "behind" "behind" "in front of" "front" "above" "above" "below" "below"
                 "to the left of" "left" "to the right of" "right"})

(defclass Ambiguous [RuleError]
  (defn __init__ [self phrase options [prompt None]]
    (setv self.phrase phrase self.options options self.prompt prompt)
    (.__init__ (super) phrase)))

(defn captures [pattern text]
  (setv found (re.fullmatch pattern text))
  (when found (.groups found)))

(defn noun [phrase]
  (setv words (.split phrase))
  (.join " " (lfor word words :if (not (in word articles)) (.get plurals word word))))

(defn has-feature? [item feature]
  (cond
    (in feature generic) True
    (= feature item) True
    (= feature "cube") (cube? item)
    (= feature "rectangular") (= (get kinds item) "block")
    (= feature "pointed") (= (get kinds item) "pyramid")
    (in feature #("big" "large")) (>= (measurement item "size") 0o600)
    (in feature #("small" "little")) (< (measurement item "size") 0o600)
    True (in feature #((get kinds item) (get colors item)))))

(defn relationship? [world relation item reference]
  (cond
    (= relation "in") (and (= reference "box") (world.at? item reference))
    (= relation "on") (world.above-support? item reference)
    (= relation "direct") (= (.get world.support item) reference)
    (= relation "supporting") (= (.get world.support reference) item)
    True (world.spatial? relation item reference)))

(defn extremes-of [items adjectives]
  (when (and adjectives items)
    (setv [metric choose] (get adjectives 0)
          best (choose (gfor item items (measurement item metric)))
          items (lfor item items :if (= (measurement item metric) best) item)))
  items)

(defn select [session phrase [world None] [overrides None]]
  (setv world (or world session.world)
        overrides (or overrides {})
        text (.strip phrase)
        key (noun text))
  (cond
    (in text overrides) [(get overrides text)]
    (in key session.names) [(get session.names key)]
    (in key #("it" "that" "this")) (if session.focus [session.focus] [])
    (in key #("them" "those" "these")) (list session.mentioned)
    (in key #("held" "you are holding" "i am holding" "you are grasping" "which you are holding"))
      (if world.holding [world.holding] [])
    (in key #("i told you to pick up" "which i told you to pick up"))
      (do
        (setv first (next (gfor [op items events before] session.history :if (= op "take") (get items 0)) None))
        (if first [first] []))
    (in key #("what supports it" "thing that supports it" "thing which supports it"))
      (do (setv parent (.get world.support (.get overrides "it" session.focus)))
          (if parent [parent] []))
    True
      (do
        (setv support (captures "(.+?)(?:'s support| support)" text))
        (when support
          (return (lfor item (select session (get support 0) world overrides)
                        :if (in item world.support) (get world.support item))))
        (setv relative (captures "(.+? thing) (.+) supports" text))
        (when relative
          (setv [subject support] relative
                children (lfor parent (select session support world overrides)
                                item (world.children parent) item)
                adjectives (lfor word (.split subject) :if (in word magnitudes) (get magnitudes word)))
          (return (extremes-of children adjectives)))
        (setv narrower (captures "(.+?) but (?:is |are )?not as wide as (.+)" text))
        (when narrower
          (setv [subject reference] narrower)
          (return (lfor item (select session subject world overrides)
                        :if (any (gfor other (select session reference world (| overrides {"it" item}))
                                  (< (measurement item "width") (measurement other "width")))) item)))
        (setv no-rel (captures "(.+?) (?:which |that )?(?:is |are )?not (in|on) (.+)" text))
        (when no-rel
          (setv [subject relation object] no-rel
                targets (select session object world overrides))
          (return (lfor item (select session subject world overrides)
                        :if (not (any (gfor target targets
                                       (relationship? world relation item target)))) item)))
        (setv negative (captures "(.+?) (?:which |that )?(?:is |are )?not ([a-z]+)" text))
        (when negative
          (setv [subject feature] negative)
          (return (lfor item (select session subject world overrides) :if (not (has-feature? item feature)) item)))
        (setv comparative (captures "(.+?) (?:which |that )?(?:is |are )?(taller|shorter|bigger|smaller|wider|narrower) than (.+)" text))
        (when comparative
          (setv [subject comparative object] comparative
                [metric compare] (get comparisons comparative)
                targets (select session (.removeprefix object "every ") world overrides))
          (return (lfor item (select session subject world overrides)
                        :if (and targets
                                 (all (gfor target targets
                                        (compare (measurement item metric) (measurement target metric))))) item)))
        (setv relate (captures (+ "(.+?) (?:which |that )?(?:is |are )?("
                            (.join "|" (lfor word (sorted relations :key len :reverse True) (re.escape word)))
                            "|supports|sitting on) (.+)") text))
        (when relate
          (setv [subject relation object] relate
                relation (if (= relation "sitting on") "direct" (.get relations relation "supporting"))
                targets (select session object world overrides))
          (return (lfor item (select session subject world overrides)
                        :if (any (gfor target targets (relationship? world relation item target))) item)))
        (setv words (.split key)
              extremes (lfor word words :if (in word magnitudes) (get magnitudes word))
              filters (lfor word words :if (not (in word magnitudes)) word)
              result (lfor item (world.objects)
                        :if (and (or filters (in item toys))
                                 (all (gfor word filters (has-feature? item word)))) item))
        (extremes-of result extremes))))

(defn resolve [session phrase overrides]
  (setv options (select session phrase None overrides))
  (when (not options) (raise (RuleError (+ "I can't find '" phrase "'."))))
  (when (= (len options) 1) (return (get options 0)))
  (when (re.match "^(a |an |some |any )" phrase)
    (return (next (gfor item options :if (not (session.world.children item)) item) (get options 0))))
  (setv salient (lfor item session.mentioned :if (in item options) item))
  (when (= (len salient) 1) (return (get salient 0)))
  (raise (Ambiguous phrase options)))

(defn group-options [session phrase overrides]
  (setv text (re.sub r"^either " "" (.strip phrase)))
  (when (in " or " text)
    (return (lfor part (.split text " or ") option (group-options session part overrides) option)))
  (setv counted (captures "(one|two|three|four|five|both|all) (?:of the )?(.+)" text))
  (when counted
    (setv [amount term] counted available (select session term None overrides)
          number (get counts amount))
    (return (if (is number None) [available] (list (itertools.combinations available number)))))
  (when (re.match "^(a |an |some |any )" text)
    (return (lfor item (sorted (select session text None overrides)
                               :key (fn [item] (bool (session.world.children item)))) [item])))
  [[(resolve session text overrides)]])

(defn groups [session phrase overrides]
  (setv parts (re.split ",? and |, " phrase)
        choices (lfor part parts (group-options session part overrides)))
  (lfor combination (itertools.product #* choices)
        (lfor group combination item group item)))

(defn answer-items [session items [yes-no False]]
  (when (not items) (return (if yes-no "No." "None.")))
  (.mention session items)
  (setv text (.join ", " (lfor item items (+ "the " (session.label item)))))
  (+ (if yes-no (+ "Yes, " text) (+ (.upper (get text 0)) (cut text 1 None))) "."))

(defn action [session operation spec overrides]
  (setv arguments (lfor phrase spec (resolve session phrase overrides))
        [item #* rest] arguments
        trial (session.world.fork))
  (cond
    (= operation "take") (trial.take item)
    (= operation "grasp") (trial.grasp item)
    (= operation "clear") (trial.clear-top item)
    (= operation "stow") (trial.put item "table")
    True (trial.put item (get rest 0) operation))
  (session.commit trial operation arguments)
  "OK.")

(defn build [session choices]
  (for [items choices]
    (setv trial (session.world.fork))
    (try
      (trial.stack items)
      (except [RuleError] (continue)))
    (session.commit trial "stack" items)
    (return "OK."))
  "I can't build that stack.")

(defn put [session item surface mode overrides]
  (when (not (or (re.match "^(two|three|four|five|both|all) " item) (in " and " item)))
    (return (action session mode [item surface] overrides)))
  (setv support (resolve session surface overrides))
  (for [items (groups session item overrides)]
    (setv trial (session.world.fork))
    (try
      (trial.put-many items support mode)
      (except [RuleError] (continue)))
    (session.commit trial mode items)
    (return "OK."))
  "I can't fit those objects there.")

(defn blueprint-options [session name overrides]
  (groups session (get session.blueprints name) overrides))

(defn matching-stacks [session name overrides]
  (setv combinations (blueprint-options session name overrides))
  (lfor stack (session.world.stacks)
    :if (any (gfor items combinations (.issubset (set items) (set stack)))) stack))

(defn like? [session item overrides]
  ;; NICE is a positive LIKE fact about FRIEND in the original dictionary.
  (setv answer (in "nice" (.get session.world.marks item #{})))
  (for [[likes phrase] session.preferences]
    (when (in item (select session phrase None overrides)) (setv answer likes)))
  answer)

(defn native [session command overrides]
  "Return None when the baseline has no command or query for this input."
  (setv world session.world command (re.sub "^will you (?:please )?|^please " "" command))
  (cond
    (= command "thank you") (return "You're welcome!")
    (in command #("build a stack" "make a stack" "stack up")) (return (build session [[]]))
    (= command "what are you holding")
      (return (if world.holding (answer-items session [world.holding]) "Nothing."))
    (in command #("release" "let go" "let go of it"))
      (do (setv trial (world.fork)) (trial.release) (session.commit trial "release" []) (return "OK."))
    (= command "why") (return (session.explain))
    (in command #("how did you do it" "how did you do that")) (return (session.explain :how True)))
  (setv form (captures "(?:find|choose) (.+?) and (?:put|place) it (on top of|onto|on|inside|into|in) (.+)" command))
  (when form
    (setv [item prep surface] form)
    (return (put session item surface (if (in prep #("in" "into" "inside")) "in" "on") overrides)))
  (setv form (captures "(?:put|place|move) (.+?) (on top of|onto|on|inside|into|in) (.+)" command))
  (when form
    (setv [item prep surface] form)
    (return (put session item surface (if (in prep #("in" "into" "inside")) "in" "on") overrides)))
  (setv form (captures "(pick up|take|grasp|clear(?: off)?|set down) (.+)" command))
  (when form
    (setv [verb item] form)
    (return (action session (get {"pick up" "take" "take" "take" "grasp" "grasp"
                                  "clear" "clear" "clear off" "clear" "set down" "stow"} verb)
                    [item] overrides)))
  (setv form (captures "set (.+) down" command))
  (when form (return (action session "stow" form overrides)))
  (setv form (captures "(.+?) is (nice)" command))
  (when form
    (setv [subject adjective] form item (resolve session subject overrides)
          trial (world.fork))
    (when (not (in item toys)) (raise (RuleError "Choose a block or pyramid.")))
    (setv (get trial.marks item) (| (get trial.marks item) #{adjective}))
    (session.commit trial "property" [item])
    (return "I understand."))
  (when (re.match "^i (?:like|don't like|do not like) " command)
    (for [clause (.split command ", but ")]
      (setv preference (captures "i (like|don't like|do not like) (.+)" clause))
      (when preference
        (setv [verb subject] preference)
        (.append session.preferences #( (= verb "like") subject))))
    (return "I understand."))
  (setv form (captures "do i like (.+)" command))
  (when form
    (return (answer-items session (lfor item (select session (get form 0) None overrides)
                                    :if (like? session item overrides) item) True)))
  (setv form (captures "(?:stack up|stack) (.+)" command))
  (when form (return (build session (groups session (get form 0) overrides))))
  (setv form (captures "call (.+?) \"([a-z][a-z0-9-]*)\"" command))
  (when form
    (setv [item name] form item (resolve session item overrides))
    (when (or (in name session.names) (select session name))
      (raise (RuleError "That name is already in use.")))
    (setv (get session.names name) item)
    (return "OK."))
  (setv form (captures "an? \"([a-z][a-z0-9-]*)\" is a stack (?:which |that )?contains (.+)" command))
  (when form
    (setv [name parts] form
          (get session.blueprints name) parts
          session.blueprint name)
    (return "I understand."))
  (setv form (captures "build (.+)" command))
  (when form
    (setv phrase (get form 0)
          name (if (= phrase "one") session.blueprint (noun phrase)))
    (when (in name session.blueprints)
      (return (build session (blueprint-options session name overrides)))))
  (setv form (captures "(?:what does (.+) contain|what is (?:in|inside) (.+))" command))
  (when form
    (setv item (resolve session (or #* form) overrides))
    (return (answer-items session (lfor toy toys :if (relationship? world "in" toy item) toy))))
  (setv form (captures "what (?:is|are) (.+?) supported by" command))
  (when form
    (setv item (resolve session (get form 0) overrides) support (.get world.support item))
    (return (answer-items session (if support [support] []))))
  (setv form (captures "what does (.+) support" command))
  (when form (return (answer-items session (world.children (resolve session (get form 0) overrides)))))
  (setv form (captures "what did (.+?) support before you (moved it|picked it up|cleared it|started to clean it off)" command))
  (when form
    (setv [phrase prior] form item (resolve session phrase overrides)
          earlier (session.before-action item (get {"moved it" "place" "picked it up" "pick up"
                        "cleared it" "clear" "started to clean it off" "clear"} prior)))
    (when (is earlier None) (return "I don't have a record of that action."))
    (return (answer-items session (earlier.children item))))
  (setv form (captures "does (.+) support (.+)" command))
  (when form
    (setv [subject object] form support (resolve session subject overrides)
          found (lfor item (select session object None overrides) :if (= (.get world.support item) support) item))
    (setv reply (answer-items session found True))
    (session.mention [support])
    (return reply))
  (setv form (captures "is (.+) supported" command))
  (when form
    (setv item (resolve session (get form 0) overrides) support (.get world.support item))
    (return (if support (+ "Yes, by the " (session.label support) ".") "No.")))
  (setv form (captures "what colo[u]?r is (.+)" command))
  (when form (return (+ (.capitalize (get colors (resolve session (get form 0) overrides))) ".")))
  (setv form (captures "where is (.+)" command))
  (when form (return (session.where (resolve session (get form 0) overrides))))
  (setv form (captures "how many (?:objects|things) did you touch while (?:you were )?doing it" command))
  (when (is-not form None) (return (str (session.touched-count))))
  (setv form (captures "(?:there were|were there) ([a-z]+) (.+) then" command))
  (when form
    (setv [count phrase] form
          earlier (get (or session.discussed-plan (and session.history (get session.history -1))
                           #(None None None world)) 3)
          items (select session phrase earlier overrides))
    (when (in count counts)
      (setv reply (if (= (get counts count) (len items)) "Yes." (+ "No, " (str (len items)) ". ")))
      (return (+ reply (if items (answer-items session items) "")))))
  (setv form (captures "how many (.+?) (?:are )?on top of (.+)" command))
  (when form
    (setv [subject support] form
          on-top (select session (+ subject " on " support) None overrides)
          directly-on (select session (+ subject " directly on " support) None overrides))
    (when (and (!= on-top directly-on) (not (in command overrides)))
      (raise (Ambiguous command #("1" "2")
              "Do you mean 1, directly on the surface, or 2, anywhere above it?")))
    (setv found (if (= (.get overrides command) "1") directly-on on-top))
    (session.mention found)
    (return (str (len found))))
  (when (.startswith command "how many ")
    (setv found (select session (.removeprefix command "how many ") None overrides))
    (session.mention found)
    (return (str (len found))))
  (setv form (captures "is at least (one|two|three|four|five) (.+)" command))
  (when form
    (setv [count phrase] form found (select session phrase None overrides))
    (return (if (>= (len found) (get counts count)) (answer-items session found True) "No.")))
  (setv form (captures "are there (?:any )?(.+)|is there (.+)|which (.+)" command))
  (when form
    (setv phrase (.removesuffix (or #* form) " now") key (noun phrase)
          name (if (.endswith key "s") (cut key 0 -1) key))
    (when (in name session.blueprints)
      (setv session.blueprint name)
      (return (if (matching-stacks session name overrides) "Yes." "No.")))
    (return (answer-items session (select session phrase None overrides) (not (get form 2)))))
  (setv form (captures "can (.+?) pick up (.+)" command))
  (when form
    (setv [actor object] form)
    (when (in actor #("you" "shrdlu" "the hand"))
      (for [item (select session object None overrides)]
        (try
          ((. (world.fork) take) item)
          (return "Yes.")
          (except [RuleError] (continue)))))
    (return "No."))
  (setv form (captures "can (.+?) (support|be supported by) (.+)" command))
  (when form
    (setv [left relation right] form
          moving (select session (if (= relation "support") right left) None overrides)
          supports (select session (if (= relation "support") left right) None overrides))
    (for [item moving surface supports]
      (try
        ((. (world.fork) put) item surface)
        (return "Yes.")
        (except [RuleError] (continue))))
    (return "I don't know."))
  (setv form (captures "have you (picked up|touched|grasped) (.+?)(?: since we began)?" command))
  (when form
    (setv [verb phrase] form
          verb (if (= verb "picked up") "pick up" "grasp")
          objects (select session phrase None overrides))
    (return (if (any (gfor [op item dest reason] world.events
                    (and (= op verb) (in item objects)))) "Yes." "No.")))
  (setv form (captures "had you (?:touched|grasped) (.+?) before you (?:put|placed) (.+?) (?:on|onto|into|in) (.+)" command))
  (when form
    (setv [query object support] form
          objects (select session object None overrides)
          supports (select session support None overrides)
          boundary (next (gfor index (reversed (range (len world.events)))
                           :if (do (setv [verb item dest reason] (get world.events index))
                                   (and (= verb "place") (in item objects) (in dest supports))) index) None)
          candidates (select session query None overrides))
    (when (is boundary None) (return "I don't have a record of that placement."))
    (setv session.time-limit
      (next (gfor [operation items events before] (reversed session.history)
              :if (<= (len before.events) boundary) (len before.events)) boundary))
    (return (answer-items session (list (dict.fromkeys
                    (gfor [verb item dest reason] (cut world.events 0 session.time-limit)
                      :if (and (= verb "grasp") (in item candidates)) item))) True)))
  (setv form (captures "when did you (?:pick (.+?) up|pick up (.+)|grasp (.+))" command))
  (when form (return (session.when-touched (resolve session (or #* form) overrides))))
  (setv form (captures "why did you (.+)" command))
  (when form (return (session.explain :question (get form 0))))
  None)
