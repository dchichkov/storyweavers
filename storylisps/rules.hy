(import re hy)
(import hy.errors [HyLanguageError])
(import hy.models [Expression Symbol])

(setv actions {"take" 1 "grasp" 1 "clear" 1 "move" 2 "put-on" 2 "put-in" 2
               "require-at" 2 "mark" 2 "unmark" 2}
      predicates {"at" 2 "marked" 2}
      places #("table" "box")
      atom "[a-z][a-z0-9-]*"
      command-word "[a-z0-9][a-z0-9'-]*"
      phrase (+ command-word "(?: " command-word "){0,7}?"))

(defclass RuleError [ValueError])

(defclass Rule []
  (defn __init__ [self source pattern steps]
    (setv self.source source
          self.steps steps)
    (setv parts [])
    (for [word pattern]
      (.append parts (if (.startswith word "?")
                       (+ "(?P<" (.replace (cut word 1 None) "-" "_") ">" phrase ")")
                       (re.escape word))))
    (setv self.pattern (re.compile (.join " " parts))))

  (defn match [self command]
    (setv match (.fullmatch self.pattern command))
    (when match
      (dfor [name value] (.items (.groupdict match))
        (+ "?" (.replace name "_" "-")) value))))

(defn atoms [form]
  (when (not (and (isinstance form Expression) form
                  (all (gfor word form (isinstance word Symbol)))))
    (raise (RuleError "Expected a nonempty list of symbols.")))
  (lfor word form (str word)))

(defn check-call [form signatures slots used locations]
  (setv [operator #* args] (atoms form))
  (when (!= (.get signatures operator) (len args))
    (raise (RuleError (+ "Unknown operator or wrong number of operands for " operator "."))))
  (when (not (in (get args 0) slots))
    (raise (RuleError "Use a command slot for the subject.")))
  (when (= (len args) 2)
    (setv argument (get args 1))
    (if (in operator #("mark" "unmark" "marked"))
      (when (not (re.fullmatch atom argument))
        (raise (RuleError "Use a literal name for the mark.")))
      (when (not (or (in argument slots) (in argument locations)))
        (raise (RuleError "Use a command slot or a known place.")))))
  (.update used (gfor arg args :if (in arg slots) arg))
  [operator #* args])

(defn check-step [form slots used action-signatures test-signatures locations [depth 0]]
  (if (and (isinstance form Expression) form (= (get form 0) (Symbol "if")))
    (do
      (when (or (!= (len form) 4) (>= depth 4))
        (raise (RuleError "An if needs a test and two actions. Nest at most four levels.")))
      ["if"
       (check-call (get form 1) test-signatures slots used locations)
       (check-step (get form 2) slots used action-signatures test-signatures locations (+ depth 1))
       (check-step (get form 3) slots used action-signatures test-signatures locations (+ depth 1))])
    (check-call form action-signatures slots used locations)))

(defn read-rule [source [action-signatures actions] [test-signatures predicates] [locations places]]
  (when (not (and (<= (len source) 1000) (re.fullmatch r"[a-z0-9?()\s-]+" source)))
    (raise (RuleError "Use a single rule form with plain lowercase symbols.")))
  (try
    (setv forms (list (hy.read-many source)))
    (except [[HyLanguageError RecursionError]]
      (raise (RuleError "Could not read the rule.") :from None)))
  (when (not (and (= (len forms) 1) (isinstance (get forms 0) Expression)))
    (raise (RuleError "Expected one rule form.")))
  (setv form (get forms 0))
  (when (not (and (<= 3 (len form) 10) (= (get form 0) (Symbol "rule"))))
    (raise (RuleError "A rule needs a command pattern and one to eight actions.")))
  (setv pattern (atoms (get form 1))
        slots (lfor word pattern :if (.startswith word "?") word))
  (when (or (.startswith (get pattern 0) "?")
            (not (all (gfor word pattern (re.fullmatch (+ r"\??" atom) word))))
            (> (len slots) 4)
            (!= (len slots) (len (set slots)))
            (any (gfor [left right] (zip pattern (cut pattern 1 None))
                   (and (.startswith left "?") (.startswith right "?")))))
    (raise (RuleError "Start with a literal and separate up to four uniquely named slots.")))
  (setv used (set)
        steps (lfor step (cut form 2 None)
                (check-step step slots used action-signatures test-signatures locations)))
  (when (!= used (set slots))
    (raise (RuleError "Use every command slot in the action list.")))
  (Rule (.join " " (.split source)) pattern steps))
