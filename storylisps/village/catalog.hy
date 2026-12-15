"Load village modules and prepare small backstory packets for Storylisps or Terra."

(import json runpy)
(import functools [lru-cache])
(import pathlib [Path])
(import types [MappingProxyType])
(import .dsl [Fact contexts])
(require .dsl [unless])

(setv facts-root (/ (.resolve (. (Path __file__) parent)) "facts"))

(defn street-entry? [place]
  (or (not (place.targets "building"))
      (and (= (.get place.fields "setting") "outside")
           (= (.get place.fields "access") "public"))))

(defn read-fact [path]
  (setv path (Path path)
        fact (get (runpy.run-path (str path)) "fact"))
  (unless (and (isinstance fact Fact) (= fact.id path.stem) (= fact.district path.parent.name))
    (raise (ValueError (+ "Village entity does not match its path " (str path)))))
  fact)

(defn [(lru-cache :maxsize 4)] fact-paths [directories]
  (setv paths {})
  (for [[directory _] directories path (sorted (.glob directory "*.hy"))]
    (when (in path.stem paths)
      (raise (ValueError (+ "Duplicate village ID " path.stem))))
    (setv (get paths path.stem) path))
  (MappingProxyType paths))

(defclass Village []
  (defn __init__ [self [root facts-root]]
    (setv directories (tuple (gfor directory (sorted (.glob (.resolve (Path root)) "*"))
                              :if (.is-dir directory) #(directory (. (.stat directory) st-mtime-ns))))
          self.paths (fact-paths directories)
          self.loaded {}))

  (defn fact [self id]
    (unless (in id self.loaded)
      (setv (get self.loaded id) (read-fact (get self.paths id))))
    (get self.loaded id))

  (defn attributes [self id [context "baseline"]]
    (.attributes (self.fact id) context))

  (defn linked [self id relation]
    (lfor target (.targets (self.fact id) relation)
      (self.fact target)))

  (defn one [self id relation]
    (self.fact (.one (self.fact id) relation)))

  (defn adjacent [self id]
    (setv fact (self.fact id))
    (cond
      (= fact.kind "street")
        (+ (fact.targets "joins") (fact.targets "buildings")
           (tuple (gfor place (self.linked id "places") :if (street-entry? place) place.id)))
      (= fact.kind "building") (+ (fact.targets "street") (fact.targets "places"))
      (= fact.kind "place") (+ (fact.targets "building")
                               (if (street-entry? fact) (fact.targets "street") #()))
      True #()))

  (defn initial-placement [self id]
    (setv item (self.fact id) place (self.one id "kept-at")
          slot (.get item.fields "slot"))
    (when (and slot (not (in slot place.slots)))
      (raise (ValueError (+ id " uses unknown slot " slot " at " place.id))))
    #(place.id slot))

  (defn packet [self ids [context "baseline"] [hops 0] [limit 20]]
    (when (or (<= limit 0) (< hops 0)) (raise (ValueError "Positive limit and nonnegative hops required")))
    (setv ids (list (dict.fromkeys ids)))
    (when (> (len ids) limit) (raise (ValueError "Requested IDs exceed packet limit")))
    (setv visited (set ids) queue (lfor id ids #(id 0)) output [])
    (for [[id depth] queue]
      (setv fact (self.fact id))
      (.append output (.packet fact context))
      (when (< depth hops)
        (for [targets (.values fact.links) target targets]
          (when (and (not (in target visited)) (< (len visited) limit))
            (.add visited target)
            (.append queue #(target (+ depth 1)))))))
    {"context" context "facts" output}))

(defn main []
  (import argparse)
  (setv parser (argparse.ArgumentParser :description "Extract typed village backstory for Terra or a Storylisps world."))
  (.add-argument parser "ids" :nargs "+" :metavar "ID")
  (.add-argument parser "--context" :choices contexts :default "baseline")
  (.add-argument parser "--hops" :type int :default 0)
  (.add-argument parser "--limit" :type int :default 20)
  (setv args (.parse-args parser))
  (print (json.dumps (.packet (Village) args.ids args.context args.hops args.limit) :indent 2 :ensure-ascii False)))

(when (= __name__ "__main__") (main))
