"Execute every fact module and verify the suburb's reference graph."

(import collections [Counter deque])
(import json)
(import .catalog [Village facts-root])

(setv full-counts {"person" 144 "street" 48 "building" 144 "place" 240 "pet" 96 "object" 1056}
      full-groups {"child" 58 "working" 72 "elder" 14}
      reciprocal
      {#("street" "joins") "joins" #("street" "buildings") "street" #("street" "places") "street"
       #("building" "street") "buildings" #("building" "places") "building" #("building" "residents") "home"
       #("building" "pets") "home" #("building" "workers") "works-at"
       #("place" "street") "places" #("place" "building") "places"
       #("person" "home") "residents" #("person" "parent") "child" #("person" "child") "parent"
       #("person" "grandparent") "grandchild" #("person" "grandchild") "grandparent"
       #("person" "sibling") "sibling" #("person" "housemate") "housemate" #("person" "neighbor") "neighbor"
       #("person" "owns") "owner" #("person" "pets") "owner" #("person" "tends") "tended-by"
       #("person" "works-at") "workers"
       #("pet" "owner") "pets" #("pet" "home") "pets" #("pet" "equipment") "used-with"
       #("object" "tended-by") "tends" #("object" "used-with") "equipment"})

(defn ensure [condition message]
  (when (not condition) (raise (ValueError message))))

(defn audit [[complete False] [root facts-root]]
  (setv village (Village root)
        facts (lfor id village.paths (village.fact id))
        counts (Counter (gfor fact facts fact.kind))
        groups (Counter)
        districts (Counter (gfor fact facts fact.district))
        district-kinds (Counter (gfor fact facts #(fact.district fact.kind)))
        addresses {}
        attribute-count 0
        sizes (lfor path (.values village.paths) (. (.stat path) st-size)))
  (ensure (and sizes (all (gfor size sizes (<= 2000 size 10000)))) "Every fact should be 2–10 KB")
  (when complete
    (ensure (= (dict counts) full-counts) "Entity counts differ from the completed plan")
    (ensure (and (= (len districts) 12) (all (gfor count (.values districts) (= count 144))))
      "Require 12 districts of 144 facts")
    (for [district districts [kind total] (.items full-counts)]
      (ensure (= (get district-kinds #(district kind)) (// total 12))
        (+ district " has the wrong number of " kind " records"))))
  (for [fact facts]
    (ensure (in fact.kind full-counts) (+ "Unknown kind " fact.kind))
    (setv attribute-count (+ attribute-count (sum (map len (.values fact.profiles)))))
    (for [[relation ids] (.items fact.links) id ids]
      (ensure (in id village.paths) (+ fact.id " has a missing " relation " target " id))
      (ensure (!= id fact.id) (+ fact.id " has a self-link " relation))
      (setv inverse (.get reciprocal #(fact.kind relation)))
      (when inverse
        (ensure (in fact.id (.targets (village.fact id) inverse))
          (+ fact.id " " relation " " id " lacks its inverse " inverse))))
    (for [[action actors] (.items fact.permissions) actor actors]
      (ensure (and (in actor village.paths) (= (. (village.fact actor) kind) "person"))
        (+ fact.id " has a non-person for " action)))
    (cond
      (= fact.kind "person")
      (do
        (setv home (village.one fact.id "home") age (get fact.fields "age")
              group (get fact.fields "group"))
        (ensure (and (= home.kind "building") (= home.district fact.district) (= (get home.fields "use") "home")
                     (= group (cond (< age 18) "child" (< age 65) "working" True "elder")))
          (+ fact.id " has an incompatible age or home"))
        (+= (get groups group) 1)
        (for [id (fact.targets "parent")]
          (ensure (>= (- (get (. (village.fact id) fields) "age") age) 18)
            (+ fact.id " has a parent younger than expected"))))
      (= fact.kind "building")
      (do
        (setv lane (village.one fact.id "street") number (get fact.fields "number")
              address (+ (str number) " " lane.name))
        (ensure (and (= lane.kind "street") (= address (get fact.fields "address")) (not (in address addresses)))
          (+ "Invalid or duplicate address " address))
        (setv (get addresses address) fact.id))
      (= fact.kind "place")
      (do
        (setv lane (village.one fact.id "street") parents (fact.targets "building"))
        (ensure (= lane.kind "street") (+ fact.id " does not meet a street"))
        (when parents
          (ensure (= (.one (village.one fact.id "building") "street") lane.id)
            (+ fact.id " is not on its building's street"))))
      (= fact.kind "pet")
      (do
        (setv owner (village.one fact.id "owner") species (get fact.fields "species"))
        (ensure (and (= owner.kind "person") (= (owner.one "home") (fact.one "home")))
          (+ fact.id " does not live with its owner"))
        (for [context fact.profiles]
          (setv traits (fact.attributes context))
          (ensure (and (= (get traits "species") species)
                       (or (= species "dog") (= (get traits "lead") (get traits "collar") "none")))
            (+ fact.id " has conflicting species traits at " context))))
      (= fact.kind "object")
      (do
        (setv [id slot] (village.initial-placement fact.id) owner (village.one fact.id "owner"))
        (setv holder (village.fact id))
        (ensure (in holder.kind #("street" "building" "place"))
          (+ fact.id " lacks a physical location"))
        (ensure (in owner.kind #("person" "building" "place" "street"))
          (+ fact.id " has an invalid owner"))
        (when (in slot #("floor" "desk" "hook" "shelf" "feeding-mat" "counter"))
          (setv surface (if (= slot "feeding-mat") "mat" slot)
                height (.get (get holder.slots slot) "height" "low"))
          (ensure (= #((fact.attribute "store") (fact.attribute "reach")) #(surface height))
            (+ fact.id " has conflicting storage attributes"))))))
  (when complete
    (ensure (= (dict groups) full-groups) "Population differs from the target")
    (setv streets (set (gfor fact facts :if (= fact.kind "street") fact.id))
          queue (deque [(next (iter streets))]) visited (set))
    (while queue
      (setv id (.popleft queue))
      (when (not (in id visited))
        (.add visited id)
        (.extend queue (.targets (village.fact id) "joins"))))
    (ensure (= visited streets) "Some streets are disconnected"))
  (ensure (= attribute-count (* (len facts) 1000)) "Each file must hold 1,000 attributes")
  {"files" (len facts) "kinds" (dict counts) "demographics" (dict groups)
   "attributes" attribute-count "file-size-bytes" [(min sizes) (max sizes)]
   "addresses" (len addresses) "districts" (dict districts)})

(when (= __name__ "__main__")
  (import argparse)
  (setv parser (argparse.ArgumentParser :description __doc__))
  (.add-argument parser "--complete" :action "store_true")
  (.add-argument parser "--root" :default facts-root)
  (setv args (.parse-args parser))
  (print (json.dumps (audit args.complete args.root) :indent 2)))
