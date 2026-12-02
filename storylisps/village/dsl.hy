"Executable forms for a suburb's backstory."

(import re)
(import itertools [product])
(import hy.models [Keyword])

(defmacro unless [condition #* body]
  `(when (not ~condition) ~@body))

(setv seasons #("spring" "summer" "autumn" "winter")
      phases #("dawn" "morning" "noon" "afternoon" "dusk" "night")
      contexts (+ #("baseline") (tuple (gfor [season phase] (product seasons phases) (+ season "-" phase))))
      word (re.compile "[a-z]+" )
      key-pattern (re.compile "[a-z][a-z0-9]*(?:-[a-z0-9]+)*"))

(defn key [token]
  (unless (and (isinstance token Keyword) (key-pattern.fullmatch token.name))
    (raise (ValueError (+ "Expected a keyword such as :front-door. Found " (repr token)))))
  token.name)

(defclass Fact []
  (defn __init__ [self kind id]
    (setv self.kind (key kind) self.id (key id) self.name None self.district None
          self.fields {} self.links {} self.axes #() self.profiles {} self.slots {} self.permissions {}))

  (defn _put [self table name value]
    (when (in name table) (raise (ValueError (+ self.id " repeats " name))))
    (setv (get table name) value))

  (defn named [self label]
    (unless (and (isinstance label str) label (is self.name None))
      (raise (ValueError (+ self.id " must have one display name"))))
    (setv self.name label))

  (defn within [self district]
    (when self.district (raise (ValueError (+ self.id " repeats its district"))))
    (setv self.district (key district)))

  (defn value [self field value]
    (self._put self.fields (key field) (if (isinstance value Keyword) (key value) value)))

  (defn link [self relation #* targets]
    (setv ids (list (map key targets)))
    (unless (= (len ids) (len (set ids))) (raise (ValueError (+ self.id " repeats a link"))))
    (self._put self.links (key relation) ids))

  (defn slot [self id #* properties]
    (unless (= (% (len properties) 2) 0) (raise (ValueError "Slots take key-value pairs")))
    (setv tags (iter (map key properties)) values {})
    (for [[facet value] (zip tags tags :strict True)]
      (self._put values facet value))
    (self._put self.slots (key id) values))

  (defn permit [self action #* people]
    (self._put self.permissions (key action) (list (map key people))))

  (defn set-axes [self #* fields]
    (setv names (tuple (map key fields)))
    (unless (and (not self.axes) (= (len names) (len (set names)) 40) (all (map word.fullmatch names)))
      (raise (ValueError (+ self.id " requires 40 distinct single-word attribute names"))))
    (setv self.axes names))

  (defn at [self season phase #* values]
    (setv context (if (= season ':baseline) (key season) (+ (key season) "-" (key phase)))
          values (tuple (map key values)))
    (unless (and (= (len values) (len self.axes) 40) (all (map word.fullmatch values)))
      (raise (ValueError (+ self.id " needs 40 single-word attributes in " context))))
    (self._put self.profiles context values))

  (defn seal [self]
    (unless (and self.name self.district (= (set self.profiles) (set contexts)))
      (raise (ValueError (+ self.id " requires a name, district, and all 25 attribute contexts"))))
    self)

  (defn attribute [self axis [context "baseline"]]
    (get (self.attributes context) axis))

  (defn attributes [self [context "baseline"]]
    (dict (zip self.axes (get self.profiles context) :strict True)))

  (defn targets [self relation]
    (tuple (.get self.links relation [])))

  (defn one [self relation]
    (setv [id] (self.targets relation))
    id)

  (defn allowed? [self action actor]
    (in actor (.get self.permissions action [])))

  (defn packet [self [context "baseline"]]
    {"id" self.id "kind" self.kind "name" self.name "district" self.district
     "fields" self.fields "links" self.links "slots" self.slots "permissions" self.permissions
     "attributes" (self.attributes context)}))

(defmacro defentity [kind id #* clauses]
  "Evaluate village clauses and bind the finished entity as fact."
  (setv entity (hy.gensym "village")
        allowed {"named" "named" "within" "within" "value" "value" "link" "link"
                 "slot" "slot" "permit" "permit" "axes" "set-axes" "at" "at"})
  (defn argument [form]
    (if (isinstance form hy.models.Keyword) `(quote ~form) form))
  (setv statements
    (lfor clause clauses
      (do
        (unless (and (isinstance clause hy.models.Expression) (> (len clause) 0) (in (str (get clause 0)) allowed))
          (raise (ValueError (+ "Unknown village clause " (repr clause)))))
        `((. ~entity ~(hy.models.Symbol (get allowed (str (get clause 0))))) ~@(map argument (cut clause 1 None))))))
  `(setv fact
     (do
       (import storylisps.village.dsl [Fact])
       (setv ~entity (Fact ~(argument kind) ~(argument id)))
       ~@statements
       (.seal ~entity))))
