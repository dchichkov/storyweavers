"Historical SHRDLU first, with learned procedures on its live Planner database."

(import re)
(import ..blocks [Session normalize])
(import ..rules [RuleError])
(import ..world [World kinds toys])
(import .maclisp [LispError items])
(import .runtime [OriginalRuntime])

(setv goals {"take" #("#PICKUP" "TC-PICKUP")
             "grasp" #("#GRASP" "TC-GRASP")
             "clear" #("#CLEARTOP" "TC-CLEARTOP")
             "put-in" #("#PUTIN" "TC-PUTIN")
             "put-on" #("#PUTON" "TC-PUTON")})

(defn lisp-object [identifier]
  (when (not (in identifier kinds)) (raise (RuleError "Choose an object in the scene.")))
  (+ ":" (.upper identifier)))

(defn object-id [symbol]
  (.lower (.removeprefix symbol.name ":")))

(defn find-pairs [machine predicate]
  (items (machine.eval-text
    (+ "(THVAL '(THFIND ALL $?L (X Y L) (THGOAL (" predicate
       " $?X $?Y)) (THSETQ $_L (LIST $?X $?Y))) NIL)"))))

(defn snapshot [machine marks]
  (setv world (World)
        world.marks marks
        world.support (dfor pair (find-pairs machine "#SUPPORT")
                        (object-id (machine.cxr pair "AD")) (object-id (machine.car pair)))
        world.asserted-at (dfor pair (find-pairs machine "#AT")
                            (object-id (machine.car pair)) (tuple (items (machine.cxr pair "AD"))))
        grasped (machine.car (machine.eval-text "(THVAL '(THFIND ALL $?X (X) (THGOAL (#GRASPING $?X))) NIL)"))
        world.holding (when (is-not grasped machine.nil) (object-id grasped))
        world.hand-at (tuple (items (machine.get-value "HANDAT")))
        names {})
  (for [row (items (machine.get-value "ATABLE"))]
    (setv id (object-id (machine.car row)))
    (when (in id world.positions)
      (setv (get world.positions id) (tuple (items (machine.cxr row "AD"))))))
  (for [row (find-pairs machine "#CALL")]
    (setv id (object-id (machine.car row)))
    (when (in id kinds)
      (setv (get names (.lower (. (machine.cxr row "AD") name))) id)))
  #(world names))

(defn relation? [machine thing target]
  (setv left (lisp-object thing) right (lisp-object target)
        fact (if (= target "box") (+ "#CONTAIN " right " " left)
               (+ "#SUPPORT " right " " left)))
  (machine.truth (machine.eval-text (+ "(THVAL '(THGOAL (" fact ")) NIL)"))))

(defn execute [machine steps bindings marks save]
  (setv marks (.copy marks) focus None)
  (defn value [slot]
    (.get bindings slot slot))
  (defn step [form]
    (nonlocal focus)
    (setv [op subject #* operands] form)
    (when (= op "if")
      (setv [test item arg] subject
            yes (if (= test "at") (relation? machine (value item) (value arg))
                  (in arg (.get marks (value item) #{}))))
      (return (step (get operands (if yes 0 1)))))
    (setv thing (value subject) focus thing
          arg (when operands (value (get operands 0))))
    (cond
      (= op "require-at")
        (when (not (relation? machine thing arg))
          (raise (RuleError "The location required by the rule is false.")))
      (in op #("mark" "unmark"))
        (do
          (when (not (in thing marks)) (raise (RuleError "Choose a movable piece for that mark.")))
          (setv existing (get marks thing)
                (get marks thing) (if (= op "mark") (| existing #{arg}) (- existing #{arg}))))
      True
        (do
          (when (and (!= op "clear") (not (in thing toys)))
            (raise (RuleError "Choose a movable block or pyramid.")))
          (when (= op "move") (setv op (if (= arg "box") "put-in" "put-on")))
          (setv [predicate theorem] (get goals op)
                left (lisp-object thing)
                right (if arg (+ " " (lisp-object arg)) "")
                goal (+ "(" predicate " " left right ")"))
          (machine.eval-text "(SETQ PLAN NIL)")
          (when (not (machine.truth (machine.eval-text
                       (+ "(THVAL '(THGOAL " goal " (THUSE " theorem ") (THTBF THTRUE)) '((EV COMMAND)))"))))
            (raise (RuleError "SHRDLU's planner could not carry out that action."))))))

  (defn apply-all []
    (for [form steps] (step form))
    (setv [trial names] (snapshot machine marks))
    (save)
    #(trial focus names))

  (setv start (len machine.output))
  (try
    (machine.transaction apply-all)
    (except [error LispError]
      (raise (RuleError (+ "The original planner rejected the action: " (str error))) :from error))
    (finally (del (cut machine.output start None)))))

(defn clean-reply [raw]
  (setv text (.replace (.replace raw "READY/" "") "\r" "\n"))
  (.strip (.join " " (lfor line (.splitlines text) :if (.strip line " *\t") (.strip line " *\t")))))

(defn language-rejection [reply]
  (setv text (.join " " (.split reply)))
  (cond
    (and (.startswith text "SORRY, I DON'T KNOW THE WORD ") (in "TWO SPACES" text)) "word"
    (re.fullmatch r"(?:[A-Z][A-Z0-9-]* )?>>> UNDEFINED LISTENING" text) "undefined"
    (re.fullmatch r"(?:BY \"[^\"]+\", I ASSUME YOU MEAN (?:.* )?)?I DON'T UNDERSTAND[.!]?" text) "parse"))

(defclass HistoricalSession [Session]
  (defn __init__ [self archive [propose None] [rule-log None]]
    (.__init__ (super) :propose propose :rule-log rule-log :seed False)
    (setv self.runtime (OriginalRuntime archive)
          self.ready True))

  (defn __enter__ [self] self)
  (defn __exit__ [self error-type error traceback] (self.close))
  (defn close [self] (self.runtime.close))

  (defn historical-reply [self line]
    (setv raw (self.runtime.exchange line) self.ready (in "READY/" raw))
    (clean-reply raw))

  (defn synchronize [self]
    (setv [self.world self.names] (self.runtime.call (fn [machine] (snapshot machine self.world.marks))))
    (when self.world.holding (self.mention [self.world.holding])))

  (defn execute-rule [self steps bindings save]
    (setv [world focus names] (self.runtime.call (fn [machine] (execute machine steps bindings self.world.marks save)))
          self.names names)
    #(world focus))

  (defn turn [self line]
    (setv command (normalize line))
    (when (= command "/look")
      (self.synchronize)
      (return (self.look)))
    (setv control (self.control line command))
    (when (is-not control None) (return control))
    (setv resumed (self.resume-pending command))
    (when (is-not resumed None) (return resumed))
    (setv started-ready self.ready
          reply (self.historical-reply line)
          complete (.endswith (.rstrip line) #("." "?" "!"))
          rejection (language-rejection reply))
    (when (and started-ready complete command rejection)
      (setv diagnostic reply)
      (when (and (= rejection "word") (not self.ready)) (self.historical-reply "  "))
      (when (= rejection "undefined")
        ;; ERT may stop again while SHRDLU tries a different parse of the same input.
        (for [_ (range 4)]
          (when (or self.ready (!= (language-rejection reply) "undefined")) (break))
          (setv reply (self.historical-reply "NIL"))))
      (when (and self.ready (or (!= rejection "undefined") (= (language-rejection reply) "parse")))
        (self.synchronize)
        (return (self.extensions command :shrdlu-rejection diagnostic))))
    (when self.ready (setv self.missing None self.pending None))
    reply))
