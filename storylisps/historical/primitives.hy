"MacLisp primitives supplied by the Hy compatibility runtime."

(import datetime itertools math operator time)
(import functools [reduce])
(import .maclisp [Cell Symbol Primitive LispError Go Return Throw absent cells items
                  eq equal number integer-quotient mask sign signed-word])
(import .reader [Input end-of-input])

(setv slash-characters " \t\r\n()'/\"")

(defn format-object [machine value [escaped True]]
  (cond
    (isinstance value Symbol)
      (do
        (setv name value.name numeric (is-not (machine.reader.number name) None))
        (if (and escaped (or numeric (any (gfor character name (or (in character slash-characters) (< (ord character) 32))))))
          (.join "" (gfor [index character] (enumerate name)
                      (+ (if (or (in character slash-characters) (< (ord character) 32)
                                 (and numeric (= index 0))) "/" "") character)))
          name))
    (isinstance value Cell)
      (do
        (setv pieces [] current value)
        (while (isinstance current Cell)
          (.append pieces (format-object machine current.first escaped))
          (setv current current.rest))
        (+ "(" (.join " " pieces) (if (is current machine.nil) "" (+ " . " (format-object machine current escaped))) ")"))
    (is (type value) int)
      (do
        (setv base (machine.get-value "BASE" 8) digits []
              absolute (abs value))
        (while (or absolute (not digits))
          (.append digits (str (% absolute base)))
          (//= absolute base))
        (+ (if (< value 0) "-" "") (.join "" (reversed digits))
           (if (and (= base 10) (is (machine.get-value "*NOPOINT") machine.nil)) "." "")))
    (is (type value) float)
      (do
        (setv text (format value "g"))
        (if (or (in "." text) (in "e" text)) text (+ text ".0")))
    (isinstance value Primitive) (+ "#" value.name)
    True "#<OBJECT>"))

(defn update-column [machine start text]
  (setv parts (.split text "\n")
        column (+ (if (= (len parts) 1) start 0) (len (.replace (get parts -1) "\r" ""))))
  (when text (machine.set-value (machine.intern "CHRCT") (- (machine.get-value "LINEL" 72) column)))
  column)

(defn write-text [machine text]
  (.append machine.output text)
  (setv machine.column (update-column machine machine.column text))
  machine.nil)

(defn capture [machine value escaped]
  (setv text (format-object machine value escaped))
  (update-column machine machine.column text)
  text)

(defn reverse-list [machine value destructive]
  (setv result machine.nil)
  (while (isinstance value Cell)
    (setv tail value.rest)
    (if destructive (setv value.rest result result value)
      (setv result (Cell value.first result)))
    (setv value tail))
  result)

(defn append-lists [machine args]
  (setv lists (list (items args)))
  (if lists (machine.lisp-list (itertools.chain.from-iterable (map items (cut lists 0 -1))) (get lists -1))
    machine.nil))

(defn concatenate [machine args]
  (setv head machine.nil tail None)
  (for [part (cells args)]
    (setv value part.first)
    (if (isinstance value Cell)
      (do
        (if tail (setv tail.rest value) (setv head value))
        (setv tail value)
        (while (isinstance tail.rest Cell) (setv tail tail.rest)))
      (when (and tail (not (isinstance part.rest Cell))) (setv tail.rest value))))
  head)

(defn lookup [machine target sequence compare association]
  (for [cell (cells sequence)]
    (if association
      (when (and (isinstance cell.first Cell) (compare target cell.first.first)) (return cell.first))
      (when (compare target cell.first) (return cell))))
  machine.nil)

(defn delete-item [target sequence compare]
  (setv head sequence previous None)
  (for [cell (cells sequence)]
    (if (compare target cell.first)
      (if previous (setv previous.rest cell.rest) (setv head cell.rest))
      (setv previous cell)))
  head)

(defn subst [replacement original tree]
  (cond (eq tree original) replacement
        (isinstance tree Cell) (Cell (subst replacement original tree.first) (subst replacement original tree.rest))
        True tree))

(defn sublis [machine substitutions tree]
  (if (isinstance tree Cell)
    (do
      (setv first (sublis machine substitutions tree.first) rest (sublis machine substitutions tree.rest))
      (if (and (is first tree.first) (is rest tree.rest)) tree (Cell first rest)))
    (do (setv entry (lookup machine tree substitutions eq True))
        (if (is entry machine.nil) tree entry.rest))))

(defn replace-cell [value replacement field]
  (when (not (isinstance value Cell)) (raise (LispError "EXPECTED CONS CELL" value)))
  (setattr value field replacement)
  value)

(defn map-lists [machine args mode]
  (setv function (machine.car args) cursors (list (items (machine.cdr args))))
  (when (not cursors) (return machine.nil))
  (setv first (get cursors 0) result [])
  (while (all (gfor cursor cursors (isinstance cursor Cell)))
    (setv arguments (if (in mode #("map" "maplist" "mapcon")) cursors (lfor cursor cursors cursor.first))
          value (machine.apply function (machine.lisp-list arguments)))
    (when (in mode #("mapcar" "maplist")) (.append result value))
    (when (and (in mode #("mapcan" "mapcon")) (isinstance value Cell)) (.append result value))
    (setv cursors (lfor cursor cursors cursor.rest)))
  (cond
    (in mode #("map" "mapc")) first
    (in mode #("mapcan" "mapcon")) (concatenate machine (machine.lisp-list result))
    True (machine.lisp-list result)))

(defn arithmetic [name args]
  (setv values (list (map number (items args))) float? (any (gfor value values (isinstance value float))))
  (cond
    (= name "plus") (sum values)
    (= name "times") (math.prod values)
    (not values) 0
    (= name "difference") (reduce operator.sub (cut values 1 None) (get values 0))
    True (reduce (if float? operator.truediv integer-quotient) (cut values 1 None) (get values 0))))

(defn compare-numbers [machine operation args]
  (setv actual (list (map number (items args))))
  (machine.bool-value (all (gfor [left right] (itertools.pairwise actual) (operation left right)))))

(defn random-word [machine args]
  (when (isinstance args Cell)
    (when (isinstance args.rest Cell) (raise (LispError "RANDOM WRONG ARGUMENT COUNT" args)))
    (setv machine.random-state #(0o267762113337 0o155256071112))
    (return machine.nil))
  (setv [first second] machine.random-state
        next (& (^ first (| (<< (& first (- sign 1)) 1) (>> second 35))) mask)
        machine.random-state #(next first))
  (signed-word next))

(defn boole [args]
  (setv values (list (map (fn [value] (int (number value))) (items args))))
  (when (or (< (len values) 3) (not (<= 0 (get values 0) 15)))
    (raise (LispError "INVALID BOOLE ARGUMENTS" args)))
  (setv [code result #* rest] values)
  (for [other rest]
    (setv result (| (if (& code 8) (& (operator.invert result) (operator.invert other)) 0)
                    (if (& code 4) (& (operator.invert result) other) 0)
                    (if (& code 2) (& result (operator.invert other)) 0)
                    (if (& code 1) (& result other) 0))))
  (signed-word result))

(defn logical-shift [value count]
  (when (not (and (isinstance value int) (isinstance count int) (<= -36 count 36)))
    (raise (LispError "INVALID LSH ARGUMENTS")))
  (signed-word (if (>= count 0) (<< (& value mask) count) (>> (& value mask) (- count)))))

(defn characters-to-text [sequence]
  (.join "" (gfor value (items sequence)
    (cond
      (isinstance value Symbol) value.name
      (and (isinstance value int) (<= 0 value 9)) (str value)
      (and (isinstance value int) (<= 0 value 127)) (chr value)
      (isinstance value int) (format (& value 0xffffffffffffffff) "o")
      True ""))))

(defn read-list [machine sequence]
  (setv previous machine.stream machine.stream (Input (characters-to-text sequence) :name "READLIST"))
  (try
    (setv value (machine.reader.read))
    (if (is value end-of-input) machine.nil value)
    (finally (setv machine.stream previous))))

(defn gensym [machine args]
  (setv supplied (machine.car args))
  (when (isinstance (machine.cdr args) Cell) (raise (LispError "GENSYM WRONG ARGUMENT COUNT" args)))
  (cond
    (is supplied machine.nil) (+= machine.gensym-number 1)
    (isinstance supplied int) (setv machine.gensym-number supplied)
    (and (isinstance supplied Symbol) supplied.name)
      (do (setv machine.gensym-prefix (get supplied.name 0)) (+= machine.gensym-number 1))
    True (raise (LispError "INVALID GENSYM ARGUMENT" supplied)))
  (Symbol (+ machine.gensym-prefix (format machine.gensym-number "04d")) machine.nil))

(defn conditional [machine args]
  (for [clause (items args) :if (isinstance clause Cell)]
    (setv value (machine.eval-form clause.first))
    (when (is-not value machine.nil)
      (return (if (isinstance clause.rest Cell) (machine.eval-forms clause.rest) value))))
  machine.nil)

(defn short-circuit [machine args conjunction]
  (setv value (machine.bool-value conjunction))
  (for [expr (items args)]
    (setv value (machine.eval-form expr))
    (when (!= conjunction (machine.truth value)) (break)))
  value)

(defn assign [machine args]
  (setv result machine.nil)
  (while (and (isinstance args Cell) (isinstance args.rest Cell))
    (setv value (machine.eval-form args.rest.first))
    (when (or (is args.first machine.nil) (not (isinstance args.first Symbol)))
      (raise (LispError "SETQ EXPECTED A VARIABLE" args.first)))
    (setv result (machine.set-value args.first value) args args.rest.rest))
  result)

(defn program [machine args]
  (setv boundary (len machine.bindings) body (list (items (machine.cdr args)))
        labels (dfor [index form] (enumerate body) :if (not (isinstance form Cell)) form (+ index 1)))
  (try
    (for [variable (items (machine.car args))]
      (if (isinstance variable Cell)
        (machine.bind variable.first (machine.eval-form (machine.car variable.rest)))
        (machine.bind variable machine.nil)))
    (setv pos 0)
    (while (< pos (len body))
      (setv form (get body pos))
      (+= pos 1)
      (when (isinstance form Cell)
        (try
          (machine.eval-form form)
          (except [signal Go]
            (setv target (get signal.args 0))
            (when (not (in target labels)) (raise))
            (setv pos (get labels target)))
          (except [signal Return] (return (get signal.args 0))))))
    machine.nil
    (finally (machine.restore-bindings boundary))))

(defn loop-form [machine args]
  (setv variables (machine.car args)
        old-style (and (not (isinstance variables Cell)) (is-not variables machine.nil))
        boundary (len machine.bindings))
  (if old-style
    (setv specs [(cut (list (items args)) 0 3)]
          test (machine.cxr args "ADDD") body (machine.cxr args "DDDD") result machine.nil)
    (setv specs (lfor spec (items variables) (list (items spec)))
          end (machine.cxr args "AD") test (machine.car end) result (machine.cdr end) body (machine.cxr args "DD")))
  (try
    (for [spec specs]
      (machine.bind (get spec 0) (if (> (len spec) 1) (machine.eval-form (get spec 1)) machine.nil)))
    (while (is (machine.eval-form test) machine.nil)
      (program machine (Cell machine.nil body))
      (setv next (lfor spec specs
                   (if (> (len spec) 2) (machine.eval-form (get spec 2)) (machine.value (get spec 0)))))
      (for [[spec value] (zip specs next)] (machine.set-value (get spec 0) value)))
    (machine.eval-forms result)
    (finally (machine.restore-bindings boundary))))

(defn trap [machine args]
  (setv report (or (not (isinstance (machine.cdr args) Cell))
                   (machine.truth (machine.eval-form (machine.cxr args "AD")))))
  (try
    (Cell (machine.eval-form (machine.car args)) machine.nil)
    (except [error LispError]
      (when (and report (not error.quiet))
        (write-text machine (+ "\n;" (str error) " - " (format-object machine (or error.value machine.nil)) "\n")))
      (if (and error.quiet (is-not error.value None)) error.value machine.nil))))

(defn define [machine args]
  (setv name (machine.car args) rest (machine.cdr args)
        kind (machine.intern "EXPR") qualifier #((machine.intern "EXPR") (machine.intern "FEXPR") (machine.intern "MACRO")))
  (when (and (in name qualifier) (isinstance (machine.car rest) Symbol))
    (setv kind name name (machine.car rest) rest (machine.cdr rest)))
  (when (in (machine.car rest) qualifier)
    (setv kind (machine.car rest) rest (machine.cdr rest)))
  (machine.put-property name (Cell (machine.intern "LAMBDA") rest) kind)
  name)

(defn lexpr-cell [machine index]
  (when (not machine.lexprs) (raise (LispError "ARGUMENT ACCESS OUTSIDE LEXPR")))
  (setv arguments (get machine.lexprs -1))
  (when (not (and (isinstance index int) (<= 1 index (len arguments))))
    (raise (LispError "LEXPR INDEX OUT OF RANGE" index)))
  (get arguments (- index 1)))

(defn get-argument [machine args]
  (setv index (machine.car args))
  (when (not machine.lexprs) (raise (LispError "ARG OUTSIDE LEXPR")))
  (if (is index machine.nil) (len (get machine.lexprs -1)) (. (lexpr-cell machine index) first)))

(defn listify [machine count]
  (when (not machine.lexprs) (raise (LispError "LISTIFY OUTSIDE LEXPR")))
  (setv arguments (get machine.lexprs -1))
  (when (not (and (isinstance count int) (<= (abs count) (len arguments))))
    (raise (LispError "LISTIFY COUNT OUT OF RANGE" count)))
  (machine.lisp-list (gfor cell (if (< count 0) (cut arguments count None) (cut arguments 0 count)) cell.first)))

(defn lisp-status [machine args change]
  (setv what (machine.car args) code (machine.cxr args "AD"))
  (when (not (isinstance what Symbol)) (return machine.nil))
  (cond
    (.startswith what.name "MACRO")
      (do
        (setv character (if (isinstance code Symbol) (cut code.name 0 1) (chr (int (number code)))))
        (when (not change) (return (get (.get machine.macros character #(machine.nil False)) 0)))
        (setv function (machine.eval-form (machine.cxr args "ADD")))
        (if (is function machine.nil) (.pop machine.macros character None)
          (setv (get machine.macros character) #(function (machine.truth (machine.cxr args "ADDD")))))
        function)
    change machine.nil
    (.startswith what.name "UREAD")
      (if machine.stream.name (machine.lisp-list [(machine.intern machine.stream.name) 0]) machine.nil)
    (.startswith what.name #("CHARPOS" "LINEL")) machine.column
    (.startswith what.name "DATE")
      (do (setv date (datetime.date.today))
          (machine.lisp-list #((% date.year 100) date.month date.day)))
    True machine.nil))

(defn input-character [machine args mode]
  (setv character (machine.stream.take))
  (when (is character None)
    (when (isinstance args Cell) (return args.first))
    (raise (LispError "END OF FILE")))
  (when (= mode "TYI") (return (ord character)))
  (when (and (= character "\r") (= (machine.stream.peek) "\n")) (machine.stream.take))
  (if (in character "0123456789") (int character) (machine.intern character)))

(defn install [m]
  (setv reg m.register nil m.nil yes m.true fixed (fn [names function arity] (reg names function arity))
        special (fn [names function] (reg names function :kind "FSUBR")))
  (for [depth (range 1 5) steps (itertools.product "AD" :repeat depth)]
    (setv text (.join "" steps))
    (fixed (+ "C" text "R") (fn [value [directions text]] (m.cxr value directions)) 1))
  (fixed "CONS" Cell 2)
  (fixed "NCONS" (fn [x] (Cell x nil)) 1)
  (fixed "XCONS" (fn [d a] (Cell a d)) 2)
  (reg "LIST" (fn [args] args))
  (reg "APPEND" (fn [args] (append-lists m args)))
  (reg "NCONC" (fn [args] (concatenate m args)))
  (fixed "REVERSE" (fn [x] (reverse-list m x False)) 1)
  (fixed "NREVERSE" (fn [x] (reverse-list m x True)) 1)
  (fixed "LENGTH" (fn [x] (sum (gfor _ (cells x) 1))) 1)
  (fixed "LAST" (fn [x] (reduce (fn [_ cell] cell) (cells x) x)) 1)
  (for [[name comparison association] [#("MEMQ" eq False) #("MEMBER" equal False)
                                       #("ASSQ" eq True) #("ASSOC" equal True)]]
    (fixed name (fn [x l [comparison comparison] [association association]] (lookup m x l comparison association)) 2))
  (for [[name comparison] [#("SASSQ" eq) #("SASSOC" equal)]]
    (fixed name (fn [x l f [comparison comparison]]
                  (setv result (lookup m x l comparison True))
                  (if (is result nil) (m.apply f nil) result)) 3))
  (fixed "DELQ" (fn [x l] (delete-item x l eq)) 2)
  (fixed "DELETE" (fn [x l] (delete-item x l equal)) 2)
  (fixed "SUBST" subst 3)
  (fixed "SUBLIS" (fn [l x] (sublis m l x)) 2)
  (fixed "RPLACA" (fn [x v] (replace-cell x v "first")) 2)
  (fixed "RPLACD" (fn [x v] (replace-cell x v "rest")) 2)
  (fixed "ATOM" (fn [x] (m.bool-value (not (isinstance x Cell)))) 1)
  (fixed "NULL NOT" (fn [x] (m.bool-value (is x nil))) 1)
  (fixed "EQ" (fn [a b] (m.bool-value (eq a b))) 2)
  (fixed "EQUAL" (fn [a b] (m.bool-value (equal a b))) 2)
  (fixed "NUMBERP" (fn [x] (m.bool-value (isinstance x #(int float)))) 1)
  (fixed "FIXP" (fn [x] (m.bool-value (isinstance x int))) 1)
  (fixed "FLOATP" (fn [x] (m.bool-value (isinstance x float))) 1)
  (fixed "BOUNDP" (fn [x] (m.bool-value (and (isinstance x Symbol) (is-not (m.value x) absent)))) 1)
  (for [[names mode] [#("PLUS +" "plus") #("TIMES *" "times") #("DIFFERENCE -" "difference") #("QUOTIENT //" "quotient")]]
    (reg names (fn [args [mode mode]] (arithmetic mode args))))
  (fixed "REMAINDER \\" (fn [x y] (setv x (int (number x)) y (int (number y))) (- x (* (integer-quotient x y) y))) 2)
  (for [[names function] [#("ADD1 1+" (fn [x] (+ x 1))) #("SUB1 1-" (fn [x] (- x 1)))
                            #("MINUS" operator.neg) #("ABS" abs) #("FIX" math.floor) #("FLOAT" float)]]
    (fixed names (fn [x [function function]] (function (number x))) 1))
  (for [[name function] [#("*DIF" operator.sub) #("*PLUS" operator.add) #("*TIMES" operator.mul)
                          #("*QUO" integer-quotient)]]
    (fixed name (fn [x y [function function]] (function (int (number x)) (int (number y)))) 2))
  (for [[name function] [#("GREATERP >" operator.gt) #("LESSP <" operator.lt)]]
    (reg name (fn [args [function function]] (compare-numbers m function args))))
  (fixed "*GREAT" (fn [x y] (m.bool-value (> (number x) (number y)))) 2)
  (fixed "*LESS" (fn [x y] (m.bool-value (< (number x) (number y)))) 2)
  (for [[name function] [#("ZEROP" operator.eq) #("MINUSP" operator.lt) #("PLUSP" operator.gt)]]
    (fixed name (fn [x [function function]]
                  (m.bool-value (and (isinstance x #(int float)) (function x 0)))) 1))
  (reg "MAX" (fn [args] (max (map number (items args)) :default nil)))
  (reg "MIN" (fn [args] (min (map number (items args)) :default nil)))
  (reg "RANDOM" (fn [args] (random-word m args)))
  (reg "BOOLE" boole)
  (fixed "LSH" logical-shift 2)
  (fixed "GET" m.get-property 2)
  (fixed "GETL" m.getl 2)
  (fixed "PUTPROP" m.put-property 3)
  (fixed "REMPROP" m.remove-property 2)
  (fixed "PLIST" (fn [x] (if (isinstance x Symbol) x.properties nil)) 1)
  (fixed "SETPLIST" (fn [x p] (when (isinstance x Symbol) (m.set-plist x p)) p) 2)
  (fixed "SET" (fn [x v]
                 (when (in x #(nil yes)) (raise (LispError "SET EXPECTED A VARIABLE" x)))
                 (m.set-value x v)) 2)
  (reg "GENSYM" (fn [args] (gensym m args)))
  (fixed "MAKNAM" (fn [list] (Symbol (characters-to-text list) nil)) 1)
  (fixed "READLIST" (fn [list] (read-list m list)) 1)
  (fixed "EXPLODE" (fn [x] (m.lisp-list (map m.intern (capture m x True)))) 1)
  (fixed "EXPLODEC" (fn [x] (m.lisp-list (map m.intern (capture m x False)))) 1)
  (fixed "FLATSIZE" (fn [x] (len (capture m x True))) 1)
  (fixed "INTERN" (fn [x] (if (isinstance x Symbol) (m.intern x.name) x)) 1)
  (fixed "SAMEPNAMEP" (fn [x y] (m.bool-value (and (isinstance x Symbol) (isinstance y Symbol) (= x.name y.name)))) 2)
  (fixed "ASCII" (fn [x] (m.intern (chr (& (int (number x)) 255)))) 1)
  (special "QUOTE Q FUNCTION *FUNCTION" m.car)
  (special "COND" (fn [args] (conditional m args)))
  (special "AND" (fn [args] (short-circuit m args True)))
  (special "OR" (fn [args] (short-circuit m args False)))
  (reg "PROGN" (fn [args] (reduce (fn [_ value] value) (items args) nil)))
  (reg "PROG2" (fn [args] (m.cxr args "AD")))
  (special "SETQ" (fn [args] (assign m args)))
  (special "PROG" (fn [args] (program m args)))
  (special "GO" (fn [args] (setv label (m.car args))
                          (raise (Go (if (isinstance label Cell) (m.eval-form label) label)))))
  (special "RETURN" (fn [args] (raise (Return (m.eval-form (m.car args))))))
  (special "ERRSET" (fn [args] (trap m args)))
  (reg "ERR" (fn [args] (raise (LispError "ERR" (m.car args) :quiet True))))
  (reg "ERROR" (fn [args] (raise (LispError (capture m (m.car args) False) (m.cxr args "AD")))))
  (reg "EVAL" m.eval-form 1 :maximum 2)
  (reg "APPLY" m.apply 2 :maximum 3)
  (special "COMMENT" (fn [args] (m.intern "COMMENT")))
  (special "DECLARE" (fn [args] nil))
  (special "DEFUN" (fn [args] (define m args)))
  (special "DEFPROP" (fn [args]
                       (m.put-property (m.car args) (m.cxr args "AD") (m.cxr args "ADD"))
                       (m.car args)))
  (special "DEFLIST" (fn [args]
                       (setv key (m.car args))
                       (for [entry (items (m.cdr args))] (m.put-property (m.car entry) (m.cxr entry "AD") key))
                       key))
  (for [name #("MAP" "MAPC" "MAPCAR" "MAPLIST" "MAPCAN" "MAPCON")]
    (reg name (fn [args [mode (.lower name)]] (map-lists m args mode))))
  (reg "ARG" (fn [args] (get-argument m args)))
  (fixed "SETARG" (fn [index value] (setv (. (lexpr-cell m index) first) value) value) 2)
  (fixed "LISTIFY" (fn [n] (listify m n)) 1)
  (special "DO" (fn [args] (loop-form m args)))
  (special "CATCH" (fn [args] (try (m.eval-form (m.car args)) (except [signal Throw] (get signal.args 0)))))
  (reg "THROW" (fn [value] (raise (Throw value))) 1 :maximum 2)
  (reg "PRINT" (fn [x] (write-text m (+ "\n" (format-object m x True) " ")) x) 1 :maximum 2)
  (reg "PRIN1" (fn [x] (write-text m (format-object m x True)) x) 1 :maximum 2)
  (reg "PRINC" (fn [x] (write-text m (format-object m x False)) x) 1 :maximum 2)
  (reg "TERPRI" (fn [] (write-text m "\n")) 0 :maximum 1)
  (reg "TYO" (fn [n]
                (setv c (int (number n)))
                (when (!= c 13) (write-text m (if (in c #(14 12)) "\n" (chr (& c 255)))))
                n) 1 :maximum 2)
  (reg "READ" (fn [args] (setv result (m.reader.read))
                 (when (is result end-of-input)
                   (if (isinstance args Cell) (return args.first) (raise (LispError "END OF FILE"))))
                 result))
  (reg "READCH" (fn [args] (input-character m args "READCH")))
  (reg "TYI" (fn [args] (input-character m args "TYI")))
  (reg "TYIPEEK" (fn [] (setv ch (m.stream.peek)) (if (is ch None) -1 (ord ch))) 0 :maximum 1)
  (special "IOC" (fn [args] nil))
  (special "STATUS" (fn [args] (lisp-status m args False)))
  (special "SSTATUS" (fn [args] (lisp-status m args True)))
  (fixed "TIME" (fn [] (int (time.time))) 0)
  (fixed "RUNTIME" (fn [] (int (* 1000000 (time.process-time)))) 0)
  (reg (+ "UREAD UWRITE UFILE CRUNIT GC GCTWA ALLOC *RSET NOUUO VALRET SLEEP CURSORPOS "
          "REMOB MAKOBLIST BREAK PAGEBPORG SYMBOLS") (fn [args] nil))
  (reg (+ "MOVETO GRASP UNGRASP DMOVR DMOVE DMOVR3 DMOVE3 DISARR DISP DLISTA DBRIGHT DCHK DDIST "
          "DGLIDE DMSK HMOVE NUMC2 NUMC3 COORD TIMER BLINK DISME DISYOU DISAD DISINI UKILL NEXTPLOT "
          "PLOT PLOTLIST PLOTTEXT READPIC WRITEPIC PICARRAY LPEN VIDI VIDLIN VIDLOG FIXX ADDBYT GETARR")
       (fn [args] yes)))
