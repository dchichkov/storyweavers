(import pathlib)
(import .language [Ambiguous native resolve select])
(import .rules [RuleError read-rule])
(import .world [World description toys])

(setv seed-file (.with-name (pathlib.Path __file__) "seed.lisp"))

(defn normalize [line]
  (setv line (.replace line "’" "'"))
  (.join " " (.split (.rstrip (.lower (.strip line)) ".?!"))))

(defn match-proposal [source command [compile-rule read-rule]]
  (setv rule (compile-rule source)
        phrases (rule.match command))
  (when (is phrases None)
    (raise (RuleError "The pattern does not match the missing command.")))
  #(rule phrases))

(defn perform [steps bindings world]
  (setv trial (world.fork) focus None)
  (defn argument [slot]
    (.get bindings slot slot))
  (defn run-step [step]
    (nonlocal focus)
    (setv [op subject #* args] step)
    (when (= op "if")
      (setv [test item value] subject
            thing (argument item)
            matches (if (= test "at")
                      (trial.at? thing (argument value))
                      (in value (.get trial.marks thing #{}))))
      (return (run-step (get args (if matches 0 1)))))
    (setv thing (argument subject)
          value (when args (argument (get args 0)))
          focus thing)
    (cond
      (= op "take") (trial.take thing)
      (= op "grasp") (trial.grasp thing)
      (= op "clear") (trial.clear-top thing)
      (= op "move") (trial.put thing value (if (= value "box") "in" "on"))
      (= op "put-on") (trial.put thing value "on")
      (= op "put-in") (trial.put thing value "in")
      (= op "require-at")
        (when (not (trial.at? thing value))
          (raise (RuleError (+ "The " (description thing) " must be at the " (description value) "."))))
      (in op #("mark" "unmark"))
        (do
          (when (not (in thing trial.marks)) (raise (RuleError "Choose a movable block or pyramid.")))
          (setv current (get trial.marks thing)
                (get trial.marks thing) (if (= op "mark") (| current #{value}) (- current #{value}))))))
  (for [step steps] (run-step step))
  #(trial focus))

(defclass Session []
  (defn __init__ [self [propose None] [rule-log None] [seed True]]
    (setv self.propose propose
          self.rule-log rule-log
          self.rules (+ (if seed (lfor line (.splitlines (.read-text seed-file :encoding "utf-8"))
                                  (read-rule line)) [])
                        (if rule-log (rule-log.load self.compile-rule) []))
          self.world (World)
          self.focus None
          self.mentioned []
          self.pending None
          self.missing None
          self.names {}
          self.blueprints {}
          self.preferences []
          self.blueprint None
          self.history []
          self.discussed-plan None
          self.time-limit None
          self.explanation None
          self.explained-subject None))

  (defn mention [self items]
    (setv self.mentioned (list (dict.fromkeys items)))
    (when self.mentioned (setv self.focus (get self.mentioned 0))))

  (defn label [self item]
    (setv alias (next (gfor [name target] (.items self.names) :if (= target item) name) None))
    (if alias (+ (description item) " named " alias) (description item)))

  (defn where [self item]
    (setv parent (.get self.world.support item))
    (cond
      (= parent "box") "In the box."
      parent (+ "On the " (self.label parent) ".")
      (= self.world.holding item) "In the hand."
      (= item "table") "Under the scene."
      True "Beside the table."))

  (defn look [self]
    (+ "A black table with a white box on it. "
       (.join " " (lfor item toys
                    (do
                      (setv labels (sorted (get self.world.marks item)))
                      (+ "The " (self.label item) " (" (.upper item) ") is "
                         (.lower (.rstrip (self.where item) "."))
                         (if labels (+ ", marked " (.join ", " labels)) "") "."))))))

  (defn commit [self trial operation items]
    (setv start (len self.world.events)
          events (cut trial.events start None))
    (when events
      (.append self.history #(operation (tuple items) events self.world)))
    (setv self.world trial self.explanation None self.explained-subject None
          self.discussed-plan None self.time-limit None)
    (when items (self.mention items)))

  (defn before-action [self item action]
    (next (gfor [op items events before] self.history
            :if (any (gfor [verb subject target reason] events
                       (and (= verb action) (= subject item)))) before)
          None))

  (defn touched-count [self]
    (if self.history
      (len (set (gfor [verb item target reason] (get (or self.discussed-plan (get self.history -1)) 2)
                  :if (in verb #("grasp" "pick up" "place")) item)))
      0))

  (defn when-touched [self item]
    (for [plan (reversed self.history)]
      (setv [operation items events before] plan
            touch (next (gfor [offset event] (reversed (list (enumerate events (len before.events))))
                          :if (and (or (is self.time-limit None) (< offset self.time-limit))
                                   (in (get event 0) #("grasp" "pick up")) (= (get event 1) item))
                          event) None))
      (when touch
        (setv self.discussed-plan plan self.explanation (get touch 3))
        (return (if (= operation "stack")
                  "While I was building the stack."
                  (+ "While I was handling the " (self.label (or (next (iter items) None) item)) ".")))))
    "I don't have a record of that action.")

  (defn explain [self [how False] [question None]]
    (when (not self.history)
      (return "I haven't moved anything yet."))
    (setv [operation items events before] (or self.discussed-plan (get self.history -1)))
    (when how
      (setv placements (lfor [verb item target reason] events :if (= verb "place")
                         (+ "put the " (self.label item) " on the " (self.label target))))
      (return (if placements (+ "I " (.join ", then " placements) ".")
                  "I moved the hand to the object and grasped it.")))
    (when (and question (not (in question #("do that" "do it"))))
      (setv verbs {"pick up" "pick up" "grasp" "grasp" "clear off" "clear" "clear" "clear"
                   "put" "place" "drop" "drop"}
            verb (next (gfor prefix verbs :if (.startswith question (+ prefix " ")) prefix) None)
            phrase (when verb (.removeprefix question (+ verb " ")))
            candidates (cond
                         (and phrase self.explained-subject (.startswith phrase "that "))
                           (lfor item (select self (.removeprefix phrase "that "))
                             :if (= item self.explained-subject) item)
                         phrase (select self phrase)
                         True [])
            event (next (gfor event (reversed events)
                          :if (and (= (get event 0) (.get verbs verb)) (in (get event 1) candidates))
                          event) None))
      (when (is event None)
        (return "I don't have a record of that action."))
      (setv self.explanation (get event 3)))
    (when self.explanation
      (setv [purpose subject #* rest] self.explanation
            reply (cond
                    (in purpose #("stack" "pack")) "To assemble the group you requested."
                    (= purpose "put") (+ "To put the " (self.label subject) " on the " (self.label (get rest 0)) ".")
                    True (+ "To " purpose " the " (self.label subject) "."))
            self.explained-subject (when (isinstance subject str) subject)
            self.explanation (next (gfor [op item target reason] (reversed events)
                                    :if (and (= op purpose) (= item subject)
                                             (or (not rest) (= target (get rest 0))))
                                    reason) None))
      (return reply))
    "Because you asked me to.")

  (defn attempt [self procedure overrides]
    (try
      (setv result (procedure overrides))
      (when (is-not result None) (setv self.pending None))
      result
      (except [error Ambiguous]
        (setv self.pending #(procedure overrides error.phrase error.options))
        (or error.prompt
            (+ "Which do you mean, "
               (.join " or " (lfor item error.options (+ "the " (self.label item) " (" (.upper item) ")"))) "?")))
      (except [error RuleError]
        (setv self.pending None)
        (str error))))

  (defn execute-rule [self steps bindings save]
    (setv result (perform steps bindings self.world))
    (save)
    result)

  (defn compile-rule [self source] (read-rule source))
  (defn resolve-item [self phrase overrides] (resolve self phrase overrides))
  (defn select-items [self phrase] (select self phrase))
  (defn proposal-scene [self] (self.look))
  (defn rule-reply [self trial] "OK.")

  (defn apply-rule [self rule phrases overrides [origin None]]
    (setv bindings (dfor [slot phrase] (.items phrases) slot (self.resolve-item phrase overrides))
          trigger self.missing
          save (fn [] (when (and origin self.rule-log) (self.rule-log.record trigger rule.source origin)))
          [trial focus] (self.execute-rule rule.steps bindings save)
          reply (self.rule-reply trial))
    (self.commit trial "rule" (if focus [focus] []))
    (when origin
      (.append self.rules rule)
      (setv self.missing None)
      (return (+ "Learned " rule.source "\n" reply)))
    reply)

  (defn install [self rule phrases origin]
    (self.attempt (fn [overrides] (self.apply-rule rule phrases overrides :origin origin)) {}))

  (defn teach [self source]
    (when (not self.missing) (return "Try an unknown command first."))
    (try
      (setv [rule phrases] (match-proposal source self.missing self.compile-rule))
      (except [error RuleError] (return (+ "Rule rejected. " (str error)))))
    (self.install rule phrases "manual"))

  (defn learn-missing [self command [shrdlu-rejection None]]
    (setv self.missing command
          hint "I don't know that command. Use /teach to add a rule.")
    (when (not self.propose) (return hint))
    (setv world (self.proposal-scene) rules (lfor rule self.rules rule.source)
          feedback (when shrdlu-rejection {"shrdlu_rejection" shrdlu-rejection}))
    (for [_ (range 2)]
      (try
        (setv source (self.propose command world rules feedback))
        (except [error RuleError] (return (+ hint "\n" (str error)))))
      (when (not source) (return (+ "Luna couldn't write a rule for that command. " hint)))
      (try
        (setv [rule phrases] (match-proposal source command self.compile-rule))
        (except [error RuleError]
          (setv feedback (| (or feedback {}) {"rule" source "error" (str error)}))
          (continue)))
      (return (self.install rule phrases "luna")))
    (+ "Rule rejected. " (get feedback "error") "\n" hint))

  (defn control [self line command]
    (cond
      (= command "/rules") (return (.join "\n" (lfor rule self.rules rule.source)))
      (= command "/teach") (return "Use /teach followed by a (rule (command ...) (action ...)) form.")
      (.startswith command "/teach ") (return (self.teach (get (.split (.strip line) None 1) 1)))
      (.startswith command "/") (return "Session commands are /rules, /teach, and /quit.")))

  (defn resume-pending [self command]
    (when self.pending
      (setv [procedure overrides phrase options] self.pending
            selections (if (in command options) [command]
                         (lfor item (self.select-items command) :if (in item options) item)))
      (when (= (len selections) 1)
        (setv self.pending None (get overrides phrase) (get selections 0))
        (return (self.attempt procedure overrides)))))

  (defn extensions [self command [shrdlu-rejection None]]
    (for [rule self.rules]
      (setv phrases (rule.match command))
      (when (is-not phrases None)
        (setv self.missing None)
        (return (self.attempt (fn [overrides] (self.apply-rule rule phrases overrides)) {}))))
    (when self.pending (return "Please choose one of the objects I listed."))
    (self.learn-missing command :shrdlu-rejection shrdlu-rejection))

  (defn turn [self line]
    (setv command (normalize line))
    (when (= command "look") (return (self.look)))
    (setv answer (self.control line command))
    (when (is-not answer None) (return answer))
    (setv answer (self.resume-pending command))
    (when (is-not answer None) (return answer))
    (setv answer (self.attempt (fn [overrides] (native self command overrides)) {}))
    (when answer
      (setv self.missing None)
      (return answer))
    (self.extensions command)))
