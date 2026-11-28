"MacLisp compatibility for the archived SHRDLU sources."

(import itertools)
(import contextvars [ContextVar])
(import .reader [Input Reader end-of-input])

;; Behavioral reference: Samuel Russel Pereira's MIT-licensed C interpreter.
;; See LICENSE-restoration and the source notes in storylisps/README.md.

(setv mutations (ContextVar "maclisp_mutations" :default None)
      absent (object))

(defclass Mutable []
  (setv __slots__ #())
  (defn __setattr__ [self field value]
    (setv journal (mutations.get))
    (when (is-not journal None)
      (.append journal #(self field (getattr self field absent))))
    (object.__setattr__ self field value)))

(defclass Cell [Mutable]
  (setv __slots__ #("first" "rest"))
  (defn __init__ [self first rest]
    (object.__setattr__ self "first" first)
    (object.__setattr__ self "rest" rest)))

(defclass Symbol [Mutable]
  (setv __slots__ #("name" "properties" "value_cell"))
  (defn __init__ [self name nil]
    (object.__setattr__ self "name" name)
    (object.__setattr__ self "properties" nil)
    (object.__setattr__ self "value_cell" None))
  (defn __repr__ [self] self.name))

(defclass Primitive []
  (setv __slots__ #("name" "function" "arity" "minimum" "maximum"))
  (defn __init__ [self name function arity minimum maximum]
    (setv self.name name self.function function self.arity arity
          self.minimum minimum self.maximum maximum)))

(defclass LispError [Exception]
  (defn __init__ [self message [value None] [quiet False]]
    (.__init__ (super) message)
    (setv self.value value self.quiet quiet self.frames #())))

(defclass Transfer [Exception])
(defclass Go [Transfer])
(defclass Return [Transfer])
(defclass Throw [Transfer])

(setv mask (- (** 2 36) 1)
      sign (** 2 35))

(defn cells [value]
  (while (isinstance value Cell)
    (yield value)
    (setv value value.rest)))

(defn items [value]
  (for [cell (cells value)] (yield cell.first)))

(defn eq [first second]
  (or (is first second) (and (is (type first) int) (is (type second) int) (= first second))))

(defn equal [first second]
  (while (and (isinstance first Cell) (isinstance second Cell))
    (when (not (equal first.first second.first)) (return False))
    (setv first first.rest second second.rest))
  (or (eq first second) (and (is (type first) float) (is (type second) float) (= first second))))

(defn signed-word [value]
  (setv value (& value mask))
  (if (& value sign) (- value (+ mask 1)) value))

(defn number [value]
  (when (not (isinstance value #(int float)))
    (raise (LispError "NON-NUMERIC ARGUMENT" value)))
  value)

(defn integer-quotient [first second]
  (when (= second 0) (raise (LispError "DIVISION BY ZERO")))
  (* (if (= (< first 0) (< second 0)) 1 -1) (// (abs first) (abs second))))

(defn property-cell [properties key]
  (while (and (isinstance properties Cell) (isinstance properties.rest Cell))
    (when (is properties.first key) (return properties.rest))
    (setv properties properties.rest.rest))
  None)

(defclass Maclisp []
  (defn __init__ [self]
    (setv self.nil (Symbol "NIL" None)
          self.nil.properties self.nil
          self.symbols {"NIL" self.nil}
          self.true (self.intern "T")
          self.value-key (self.intern "VALUE")
          self.function-keys (set (map self.intern #("EXPR" "FEXPR" "MACRO" "SUBR" "LSUBR" "FSUBR")))
          self.labels []
          self.bindings []
          self.lexprs []
          self.stack []
          self.macros {}
          self.stream (Input "")
          self.reader (Reader self Cell LispError)
          self.output []
          self.column 0
          self.gensym-number 0
          self.gensym-prefix "G"
          self.random-state #(0o267762113337 0o155256071112))
    (self.put-property self.nil self.nil self.value-key)
    (self.set-value self.true self.true)
    (for [[name value] (.items {"IBASE" 8 "BASE" 8 "*NOPOINT" self.true "LINEL" 72 "CHRCT" 72})]
      (self.set-value (self.intern name) value))
    (import .primitives [install])
    (install self))

  (defn intern [self name]
    (setv result (.get self.symbols name))
    (when (is result None)
      (setv result (Symbol name self.nil) (get self.symbols name) result))
    result)

  (defn lisp-list [self values [end absent]]
    (setv result (if (is end absent) self.nil end))
    (for [value (reversed (list values))] (setv result (Cell value result)))
    result)

  (defn car [self value] (if (isinstance value Cell) value.first self.nil))
  (defn cdr [self value]
    (cond
      (isinstance value Cell) value.rest
      (and (isinstance value Symbol) (is-not value self.nil)) value.properties
      True self.nil))
  (defn cxr [self value steps]
    (for [step (reversed steps)]
      (setv value (if (= step "A") (self.car value) (self.cdr value))))
    value)
  (defn truth [self value] (is-not value self.nil))
  (defn bool-value [self condition] (if condition self.true self.nil))

  (defn value [self symbol [default absent]]
    (cond (is symbol self.nil) self.nil
          (is-not symbol.value-cell None) symbol.value-cell.first
          True default))
  (defn get-value [self name [default absent]]
    (self.value (self.intern name) default))

  (defn set-value [self symbol value]
    (when (not (isinstance symbol Symbol)) (raise (LispError "EXPECTED SYMBOL" symbol)))
    (if (is symbol.value-cell None) (self.put-property symbol value self.value-key)
      (setv symbol.value-cell.first value))
    value)

  (defn plist [self obj]
    (cond (isinstance obj Symbol) obj.properties
          (isinstance obj Cell) obj.rest
          True self.nil))

  (defn get-property [self obj key]
    (setv cell (property-cell (self.plist obj) key))
    (cond
      (is-not cell None) cell.first
      (and (isinstance obj Symbol) (is key (self.intern "PNAME")))
        (self.pname obj)
      True self.nil))

  (defn getl [self obj keys]
    (setv props (self.plist obj))
    (while (and (isinstance props Cell) (isinstance props.rest Cell))
      (when (in props.first (items keys)) (return props))
      (setv props props.rest.rest))
    self.nil)

  (defn set-plist [self obj props]
    (cond
      (isinstance obj Symbol)
        (setv obj.properties props obj.value-cell (property-cell props self.value-key))
      (isinstance obj Cell)
        (setv obj.rest props))
    props)

  (defn remove-property [self obj key]
    (setv props (self.plist obj) previous None)
    (while (and (isinstance props Cell) (isinstance props.rest Cell))
      (when (is props.first key)
        (if previous (setv previous.rest props.rest.rest)
          (self.set-plist obj props.rest.rest))
        (when (and (isinstance obj Symbol) (is key self.value-key)) (setv obj.value-cell None))
        (return self.true))
      (setv previous props.rest props props.rest.rest))
    self.nil)

  (defn put-property [self obj value key]
    (when (not (isinstance obj #(Symbol Cell)))
      (raise (LispError "PUTPROP WRONG TYPE ARGUMENT" obj)))
    (self.remove-property obj key)
    (setv props (Cell key (Cell value (self.plist obj))))
    (if (isinstance obj Symbol)
      (do (setv obj.properties props)
          (when (is key self.value-key) (setv obj.value-cell props.rest)))
      (setv obj.rest props))
    value)

  (defn pname [self obj]
    (setv name obj.name)
    (self.lisp-list
      (gfor offset (range 0 (max 1 (len name)) 5)
        (signed-word (sum (gfor [index character] (enumerate (cut name offset (+ offset 5)))
                           (<< (& (ord character) 127) (- 29 (* 7 index)))))))))

  (defn bind [self symbol value]
    (.append self.bindings #(symbol (self.value symbol)))
    (self.set-value symbol value))
  (defn restore-bindings [self boundary]
    (while (> (len self.bindings) boundary)
      (setv [symbol old] (.pop self.bindings))
      (if (is old absent)
        (self.remove-property symbol self.value-key)
        (self.set-value symbol old))))

  (defn find-function [self symbol]
    (for [[name definition] (reversed self.labels)]
      (when (is name symbol) (return #("EXPR" definition))))
    (setv properties symbol.properties)
    (while (and (isinstance properties Cell) (isinstance properties.rest Cell))
      (when (in properties.first self.function-keys)
        (return #(properties.first.name properties.rest.first)))
      (setv properties properties.rest.rest))
    #(None None))

  (defn eval-forms [self forms]
    (setv result self.nil)
    (for [form (items forms)] (setv result (self.eval-form form)))
    result)

  (defn eval-arguments [self args]
    (self.lisp-list (map self.eval-form (items args))))

  (defn call-lambda [self definition args]
    (setv params (self.car definition.rest) body (self.cdr definition.rest)
          boundary (len self.bindings)
          lexpr (and (isinstance params Symbol) (is-not params self.nil)))
    (try
      (if lexpr
        (do
          (setv argument-cells (list (cells args)))
          (self.bind params (len argument-cells))
          (.append self.lexprs argument-cells)
          (try
            (self.eval-forms body)
            (except [signal Return] (get signal.args 0))
            (finally (.pop self.lexprs))))
        (do
          (for [[symbol actual] (zip (items params) (itertools.chain (items args) (itertools.repeat self.nil)))]
            (self.bind symbol actual))
          (self.eval-forms body)))
      (finally (self.restore-bindings boundary))))

  (defn invoke [self kind definition args]
    (cond
      (isinstance definition Primitive)
        (if (is definition.arity None)
          (definition.function args)
          (do
            (setv supplied (list (items args)))
            (when (not (<= definition.minimum (len supplied) definition.maximum))
              (raise (LispError (+ definition.name " WRONG ARGUMENT COUNT") args)))
            (setv padded (+ supplied (* [self.nil] definition.arity)))
            (definition.function #* (cut padded 0 definition.arity))))
      (and (= kind "EXPR") (isinstance definition Symbol) (is-not definition self.nil))
        (self.apply definition args)
      (in kind #("FEXPR" "FSUBR"))
        (self.call-lambda definition (Cell args self.nil))
      True (self.call-lambda definition args)))

  (defn apply [self function args]
    (cond
      (isinstance function Symbol)
        (do
          (setv [kind definition] (self.find-function function))
          (when (is kind None)
            (setv value (self.value function))
            (when (isinstance value #(Primitive Cell)) (return (self.apply value args)))
            (raise (LispError (+ function.name " UNDEFINED FUNCTION") function)))
          (if (= kind "MACRO")
            (self.eval-form (self.call-lambda definition (Cell (Cell function args) self.nil)))
            (self.invoke kind definition args)))
      (isinstance function Primitive) (self.invoke None function args)
      (isinstance function Cell)
        (do
          (setv head function.first)
          (cond
            (is head (self.intern "LAMBDA")) (self.call-lambda function args)
            (in head #((self.intern "QUOTE") (self.intern "FUNCTION")))
              (self.apply (self.car function.rest) args)
            (is head (self.intern "LABEL"))
              (do
                (setv name (self.car function.rest) definition (self.cxr function "ADD"))
                (when (not (and (isinstance name Symbol) (isinstance definition Cell)
                                (is definition.first (self.intern "LAMBDA"))))
                  (raise (LispError "LABEL REQUIRES NAME AND LAMBDA" function)))
                (.append self.labels #(name definition))
                (try (self.call-lambda definition args) (finally (.pop self.labels))))
            True (self.apply (self.eval-form function) args)))
      True (raise (LispError "NOT A FUNCTION" function))))

  (defn eval-form [self form]
    (when (isinstance form Symbol)
      (setv value (self.value form))
      (when (is value absent) (raise (LispError (+ form.name " UNBOUND VARIABLE") form)))
      (return value))
    (when (not (isinstance form Cell)) (return form))
    (setv head form.first args form.rest)
    (when (not (isinstance head Symbol))
      (setv function (if (and (isinstance head Cell)
                              (in head.first #((self.intern "LAMBDA") (self.intern "LABEL"))))
                       head (self.eval-form head)))
      (return (self.apply function (self.eval-arguments args))))
    (.append self.stack head.name)
    (try
      (setv [kind definition] (self.find-function head))
      (cond
        (= kind "MACRO")
          (self.eval-form (self.call-lambda definition (Cell form self.nil)))
        (in kind #("FEXPR" "FSUBR")) (self.invoke kind definition args)
        (is-not kind None) (self.invoke kind definition (self.eval-arguments args))
        True
          (do
            (setv value (self.value head))
            (when (or (and (isinstance value Cell) (is value.first (self.intern "LAMBDA")))
                      (and (isinstance value Symbol)
                           (is-not (get (self.find-function value) 0) None)))
              (return (self.apply value (self.eval-arguments args))))
            (raise (LispError (+ head.name " UNDEFINED FUNCTION") form))))
      (except [error LispError]
        (when (not error.frames) (setv error.frames (tuple (cut self.stack -20 None))))
        (raise))
      (finally (.pop self.stack))))

  (defn register [self names function [arity None] [kind "SUBR"] [minimum None] [maximum None]]
    (for [name (.split names)]
      (self.put-property (self.intern name)
        (Primitive name function arity (if (is minimum None) arity minimum)
                                        (if (is maximum None) arity maximum))
        (self.intern (if (and (= kind "SUBR") (is arity None)) "LSUBR" kind)))))

  (defn eval-text [self text [label "EVAL"]]
    (self.load-input (Input text :name label)))

  (defn transaction [self procedure]
    (setv journal [] token (mutations.set journal)
          random self.random-state gensym #(self.gensym-number self.gensym-prefix)
          out-length (len self.output) column self.column)
    (try
      (procedure)
      (except [Exception]
        (for [[obj field old] (reversed journal)]
          (if (is old absent) (object.__delattr__ obj field) (object.__setattr__ obj field old)))
        (setv self.random-state random
              [self.gensym-number self.gensym-prefix] gensym
              self.column column)
        (del (cut self.output out-length None))
        (raise))
      (finally (mutations.reset token))))

  (defn load-input [self stream]
    (setv previous self.stream self.stream stream result self.nil)
    (try
      (while True
        (setv form (self.reader.read))
        (when (is form end-of-input) (return result))
        (when (and (isinstance form Cell) (is form.first (self.intern "LAP"))) (continue))
        (setv result (self.eval-form form)))
      (finally (setv self.stream previous)))))
