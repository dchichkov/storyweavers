"Read canonical backstory through Hy for the offline batch planner."

(import json)
(import .catalog [Village])
(import .worlds.index [entries])

(when (= __name__ "__main__")
  (setv village (Village))
  (print (json.dumps
    {"entries" (dfor [slug entry] (.items entries) slug (entry._asdict))
     "facts" (dfor id (sorted village.paths) id (.packet (village.fact id) "baseline"))}
    :ensure-ascii False)))
