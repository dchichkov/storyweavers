"Read closed, literal Hy forms. Never evaluate author input."
(import hy)
(import hy.models [Expression String])
(import functools [cache])
(import pathlib [Path])
(import .worlds.index [entries])

(setv directory (/ (. (Path __file__) parent) "memories"))

(defn strings [values]
  (when (not (all (gfor s values (and (isinstance s String) (.strip s) (.isprintable s)))))
    (raise (ValueError "Expected nonempty single-line strings.")))
  (list (map str values)))

(defn read-memory [text]
  (when (> (len text) 12000) (raise (ValueError "Oversized memory.")))
  (setv [form] (list (hy.read-many text)))
  (when (not (and (isinstance form Expression) (>= (len form) 6) (= (get form 0) 'remember)))
    (raise (ValueError "Expected a remember form with at least two branches.")))
  (setv [source target actor] (strings (cut form 1 4)) branches {})
  (when (or (= source target) (not-in source entries) (not-in target entries))
    (raise (ValueError "Unknown or repeated world.")))
  (for [case (cut form 4 None)]
    (when (not (and (isinstance case Expression) (= (len case) 5) (= (get case 0) 'when-ending)))
      (raise (ValueError "Expected (when-ending source-goal target-goal choice prose).")))
    (setv [goal end choice words] (strings (cut case 1 None)))
    (when (in goal branches) (raise (ValueError "Duplicate source ending.")))
    (setv (get branches goal) #(end choice words)))
  (when (< (len (set (gfor [goal _ _] (.values branches) goal))) 2)
    (raise (ValueError "Use two different target paths.")))
  #(source target actor branches))

(defn [cache] published []
  (setv rules {})
  (for [f (sorted (.glob directory "*.hy"))]
    (setv [source target actor branches] (read-memory (.read-text f)))
    (when (or (in target rules) (!= f.stem (.replace target "-" "_")))
      (raise (ValueError (+ "Duplicate or mismatched memory " target))))
    (setv (get rules target) #(source actor branches)))
  rules)
