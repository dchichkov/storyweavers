"Character and object readers for the period MacLisp syntax."

(import re)

(setv end-of-input (object)
      whitespace " \t\n\r\f\0\v"
      delimiters (+ whitespace "()'")
      numeric-token (re.compile r"[+-]?(?:[0-9]+(?:\.[0-9]*)?|\.[0-9]+)"))

(defclass Input []
  (defn __init__ [self text [name None] [refill None]]
    (setv self.name name self.refill refill self.line 1)
    (self.replace-text text))

  (defn replace-text [self text]
    (setv self.text (.replace (.replace text "\r\n" "\n") "\n" "\r\n")
          self.index 0))

  (defn peek [self]
    (while (>= self.index (len self.text))
      (when (is self.refill None) (return None))
      (setv next-text (self.refill))
      (when (is next-text None) (return None))
      (self.replace-text next-text))
    (setv character (get self.text self.index))
    (when (!= character "\x03") character))

  (defn take [self]
    (setv character (self.peek))
    (when (is-not character None)
      (+= self.index 1)
      (when (= character "\r") (+= self.line 1)))
    character))

(defclass Reader []
  (defn __init__ [self machine pair error]
    (setv self.machine machine self.pair pair self.error error
          self.dot ((type (machine.intern ".")) "." machine.nil)))

  (defn next-nonwhite [self]
    (setv character (self.machine.stream.take))
    (while (and (is-not character None) (in character whitespace))
      (setv character (self.machine.stream.take)))
    character)

  (defn number [self token]
    (when (.fullmatch numeric-token token)
      (try
        (cond
          (.endswith token ".") (int (cut token 0 -1) 10)
          (in "." token) (float token)
          True (int token (self.machine.get-value "IBASE" 8)))
        (except [ValueError] None))))

  (defn token [self character]
    (setv parts [] escaped False stream self.machine.stream)
    (while (is-not character None)
      (if (= character "/")
        (do
          (setv character (stream.take) escaped True)
          (when (is character None) (break))
          (.append parts character))
        (.append parts (.upper character)))
      (setv character (stream.peek))
      (when (or (is character None) (in character delimiters)
                (in character self.machine.macros))
        (break))
      (stream.take))
    (setv name (.join "" parts))
    (when (not escaped)
      (when (= name ".") (return self.dot))
      (setv value (self.number name))
      (when (is-not value None) (return value)))
    (self.machine.intern name))

  (defn read [self]
    (while True
      (setv character (self.next-nonwhite))
      (when (is character None) (return end-of-input))
      (when (= character ")") (continue))
      (setv [value splice] (self.form character))
      (when splice
        (when (is value self.machine.nil) (continue))
        (return (self.machine.car value)))
      (return value)))

  (defn form [self character]
    (cond
      (= character "(") #((self.read-list) False)
      (in character self.machine.macros)
        (do
          (setv [macro splice] (get self.machine.macros character))
          #((self.machine.apply macro self.machine.nil) splice))
      (= character "'")
        (do
          (setv form (self.read))
          #((if (is form end-of-input) form
              (self.machine.lisp-list [(self.machine.intern "QUOTE") form])) False))
      True #((self.token character) False)))

  (defn read-list [self]
    (setv values [])
    (while True
      (setv character (self.next-nonwhite))
      (cond
        (is character None) (raise (self.error "UNBALANCED PARENTHESES"))
        (= character ")") (return (self.machine.lisp-list values)))
      (setv [value splice] (self.form character))
      (cond
        splice
          (while (isinstance value self.pair)
            (.append values value.first)
            (setv value value.rest))
        (and (is value self.dot) values)
          (do
            (setv tail (self.read))
            (when (!= (self.next-nonwhite) ")") (raise (self.error "BAD DOTTED PAIR")))
            (return (self.machine.lisp-list values tail)))
        True (.append values value)))))
