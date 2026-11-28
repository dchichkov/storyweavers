"Keep accepted rules and their provenance across play sessions."

(import sqlite3)
(import contextlib [closing])
(import datetime [datetime timezone])
(import .rules [RuleError read-rule])

(setv schema "CREATE TABLE IF NOT EXISTS learned_rule (
  id INTEGER PRIMARY KEY,
  accepted_at TEXT NOT NULL,
  command TEXT NOT NULL,
  origin TEXT NOT NULL,
  rule TEXT NOT NULL UNIQUE
)")

(setv story-schema "CREATE TABLE IF NOT EXISTS learned_story_rule (
  id INTEGER PRIMARY KEY,
  world TEXT NOT NULL,
  accepted_at TEXT NOT NULL,
  command TEXT NOT NULL,
  origin TEXT NOT NULL,
  rule TEXT NOT NULL,
  UNIQUE(world, rule)
)")

(defclass RuleLog []
  (defn __init__ [self path [world None]]
    (setv self.path path self.world world))

  (defn load [self [compile-rule read-rule]]
    (when (not (.exists self.path)) (return []))
    (try
      (with [db (closing (sqlite3.connect self.path))]
        (with [db]
          (.execute db (if self.world story-schema schema))
          (setv rows (if self.world
                       (.execute db "SELECT rule FROM learned_story_rule WHERE world = ? ORDER BY id" #(self.world))
                       (.execute db "SELECT rule FROM learned_rule ORDER BY id")))
          (lfor [source] rows (compile-rule source))))
      (except [error sqlite3.Error]
        (raise (RuleError (+ "Could not read the learned rule log: " (str error))) :from error))))

  (defn record [self command source origin]
    (try
      (with [db (closing (sqlite3.connect self.path))]
        (with [db]
          (setv entry #((.isoformat (datetime.now timezone.utc)) command origin source))
          (.execute db (if self.world story-schema schema))
          (if self.world
            (.execute db "INSERT OR IGNORE INTO learned_story_rule (world, accepted_at, command, origin, rule)
                         VALUES (?, ?, ?, ?, ?)" (+ #(self.world) entry))
            (.execute db "INSERT OR IGNORE INTO learned_rule (accepted_at, command, origin, rule)
                         VALUES (?, ?, ?, ?)" entry))))
      (except [error sqlite3.Error]
        (raise (RuleError (+ "Could not save the learned rule: " (str error))) :from error)))))
