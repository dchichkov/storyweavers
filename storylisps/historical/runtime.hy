"Run the archived SHRDLU monitor in a persistent Hy interpreter."

(import pathlib queue sys threading)
(import .maclisp [Maclisp LispError items])
(import .reader [Input])

(defclass EndDialogue [Exception])

(defn archive-path [location]
  (setv root (.resolve (pathlib.Path location))
        nested (/ root "11_interpretador_c"))
  (when (.is-file (/ nested "carga.txt")) (setv root nested))
  (when (not (.is-file (/ root "carga.txt")))
    (raise (ValueError "Expected the restoration checkout or its 11_interpretador_c directory.")))
  root)

(defn load-original [location]
  (setv root (archive-path location) machine (Maclisp))
  ;; Dynamic grammar and Planner recursion in the archive can exceed Python's default.
  (when (< (sys.getrecursionlimit) 16000) (sys.setrecursionlimit 16000))
  (for [line (.splitlines (.read-text (/ root "carga.txt") :encoding "utf-8"))]
    (setv name (.strip line))
    (when (or (not name) (.startswith name "#")) (continue))
    (setv path (.resolve (/ root name)))
    (when (not (.is-relative-to path root))
      (raise (ValueError (+ "Archive entry is outside the archive: " name))))
    (try
      (machine.eval-text (.decode (.read-bytes path) "latin-1") name)
      (except [error LispError]
        (raise (ValueError (+ "Could not load " name ": " (str error))) :from error))))
  (.clear machine.output)
  machine)

(defclass OriginalRuntime []
  (defn __init__ [self archive]
    (setv self.machine (load-original archive)
          self.inbox (queue.Queue)
          self.outbox (queue.Queue)
          self.worker (threading.Thread :target self.monitor :daemon True)
          self.finished False)
    (.start self.worker)
    (self.receive)
    None)

  (defn __enter__ [self] self)

  (defn __exit__ [self error-type error traceback]
    (self.close))

  (defn monitor [self]
    (setv self.machine.stream (Input "" :name "TTY" :refill self.refill))
    (try
      (self.machine.apply (self.machine.intern "SHRDLU") self.machine.nil)
      (.put self.outbox #("error" (RuntimeError "The SHRDLU monitor returned unexpectedly.")))
      (except [EndDialogue] None)
      (except [error LispError]
        (.put self.outbox #("error" (RuntimeError (+ "Original SHRDLU stopped: " (str error))))))
      (except [error Exception] (.put self.outbox #("error" error)))))

  (defn refill [self]
    (setv response (.join "" self.machine.output))
    (.clear self.machine.output)
    (.put self.outbox #("text" response))
    (while True
      (setv [operation payload] (.get self.inbox))
      (cond
        (= operation "close") (raise (EndDialogue))
        (= operation "line") (return payload)
        (= operation "call")
          (try
            (.put self.outbox #("value" (payload self.machine)))
            (except [error Exception] (.put self.outbox #("call-error" error)))))))

  (defn receive [self]
    (try
      (setv [kind payload] (.get self.outbox :timeout 30))
      (except [queue.Empty]
        (raise (RuntimeError "The original monitor did not finish the turn.") :from None)))
    (when (= kind "error") (setv self.finished True))
    (when (in kind #("error" "call-error")) (raise payload))
    payload)

  (defn exchange [self line]
    (when self.finished (raise (RuntimeError "The SHRDLU monitor has stopped.")))
    (.put self.inbox #("line" (+ (.upper line) "\n")))
    (self.receive))

  (defn call [self procedure]
    (when self.finished (raise (RuntimeError "The SHRDLU monitor has stopped.")))
    (.put self.inbox #("call" procedure))
    (self.receive))

  (defn close [self]
    (when (not self.finished)
      (setv self.finished True)
      (.put self.inbox #("close" None))
      (.join self.worker :timeout 2))))
