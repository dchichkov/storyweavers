"Check physical access at all the recorded ending positions. Pipe in relay_pilot.py cards."
(import itertools json sys)
(import collections [defaultdict])
(import pathlib [Path])
(import storylisps.village.edition [load-story])
(import storylisps.village.continuity :as c)

(setv root (. (Path __file__) parent)
      worlds (json.loads (.read-text (/ root.parent "audit-1728.json")))
      by-person (defaultdict set) by-item (defaultdict set) placements {} cases 0)
(for [[slug line] (zip (get worlds "worlds") sys.stdin :strict True)]
  (setv card (json.loads line) story (load-story slug)
        w ((. story story-type)) casts [] items [])
  (assert (= w.title (get card "title")))
  (for [[goal ending] (.items (get card "endings"))]
    (+= cases 1)
    (setv w.positions (get ending "positions")
          rooms (lfor room w.exits :if (= (w.name room) (get ending "room")) room))
    (assert (= (len rooms) 1))
    (setv w.location (get rooms 0))
    (.append casts (set (c.people w)))
    (.append items (set (c.witnessed-items w)))
    (for [id (get items -1)]
      (.add (.setdefault placements #(slug id) (set)) (get w.positions id))))
  (for [person (set.intersection #* casts)]
    (.add (get by-person person) slug))
  (for [id (set.intersection #* items)]
    (.add (get by-item id) slug)))

(defn pairs [groups]
  (set (gfor slugs (.values groups) pair (itertools.combinations (sorted slugs) 2) pair)))
(defn coverage [groups]
  (setv matches (pairs groups))
  {"pairs" (len matches) "stories" (len (set (gfor pair matches slug pair slug)))
   "recurring_ids" (sum (gfor group (.values groups) (> (len group) 1)))})
(setv out ["object\towner\tfirst\tsecond\tfirst_positions\tsecond_positions"])
(for [id (sorted by-item) [a b] (itertools.combinations (sorted (get by-item id)) 2)]
  (setv obj ((. (c.catalog) fact) id))
  (.append out (.join "\t" [id (.join "," (obj.targets "owner")) a b
      (.join "," (sorted (get placements #(a id)))) (.join "," (sorted (get placements #(b id))))])))
(.write-text (/ root "common-items.tsv") (+ (.join "\n" out) "\n"))
(setv totals {"endings" cases "people" (coverage by-person) "owned_items" (coverage by-item)})
(.write-text (/ root "census.json") (+ (json.dumps totals :indent 2) "\n"))
(print totals)
