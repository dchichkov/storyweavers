"Geometry and goal procedures from the thesis-era SHRDLU world."

(import copy itertools)
(import .rules [RuleError])

;; MacLisp printed the archive's coordinates and dimensions in base eight.
;; B1 and B2 have distinct initial AT assertions and ATABLE geometry.
(setv table-limit 0o1200
      lift-height 0o1000
      toy-data [
        ["b1" "block" "red"   #(0o100 0o100 0o100) #(0o110 0o100 0)       "table"]
        ["b2" "pyramid" "green" #(0o100 0o100 0o100) #(0o110 0o100 0o100) "b1"]
        ["b3" "block" "green" #(0o200 0o200 0o200) #(0o400 0 0)           "table"]
        ["b4" "pyramid" "blue" #(0o200 0o200 0o200) #(0o640 0o640 1)      "box"]
        ["b5" "pyramid" "red" #(0o100 0o100 0o300) #(0o500 0o100 0o200)   "b3"]
        ["b6" "block" "red"   #(0o200 0o300 0o300) #(0 0o300 0)           "table"]
        ["b7" "block" "green" #(0o200 0o200 0o200) #(0 0o240 0o300)       "b6"]
        ["b10" "block" "blue" #(0o200 0o100 0o400) #(0o300 0o640 0)       "table"]]
      toys (tuple (lfor row toy-data (get row 0)))
      kinds (| (dfor [item kind #* rest] toy-data item kind) {"table" "table" "box" "box" "hand" "hand"})
      colors (| (dfor [item kind color #* rest] toy-data item color)
                {"table" "black" "box" "white" "hand" "white"})
      sizes (| (dfor [item kind color size #* rest] toy-data item size)
               {"table" #(table-limit table-limit table-limit)
                "box" #(0o400 0o400 0o300) "hand" #(0 0 0)})
      walls [
        [#(0o570 0o570 0) #(0o10 0o400 0o300)]
        [#(0o570 0o570 0) #(0o400 0o10 0o300)]
        [#(0o570 0o1200 0) #(0o400 0o10 0o300)]
        [#(0o1200 0o570 0) #(0o10 0o400 0o300)]]
      box-floor #(0o600 0o600 0)
      floor-size #(0o400 0o400 1)
      initial-positions (| (dfor [item kind color size position parent] toy-data item position)
                           {"box" box-floor "table" #(0 0 0)})
      initial-support (| (dfor [item kind color size position parent] toy-data item parent)
                         {"box" "table"}))

(defn cube? [item]
  (and (= (.get kinds item) "block") (= (len (set (get sizes item))) 1)))

(defn measurement [item metric]
  (setv [x y z] (get sizes item))
  (get {"height" z "width" x "depth" y "size" (+ x y z)} metric))

(defn overlap? [left left-size right right-size]
  (all (gfor [a u b v] (zip left left-size right right-size)
         (and (< a (+ b v)) (< b (+ a u))))))

(defn description [item]
  (if (in item toys)
    (+ (cond (= item "b1") "small " (= item "b2") "small "
             (in item #("b3" "b6" "b7")) "large " True "")
       (get colors item) " " (if (cube? item) "cube" (get kinds item)))
    item))

(defclass World []
  (defn __init__ [self]
    (setv self.positions (.copy initial-positions)
          self.asserted-at (| (dfor [key point] (.items initial-positions) :if (!= key "table") key point)
                              {"b1" #(0o100 0o100 0) "b2" #(0o100 0o100 0o100)})
          self.support (.copy initial-support)
          self.hand-at #(0o40 0 0)
          self.holding None
          self.marks (dict.fromkeys toys (frozenset))
          self.events []))

  (defn fork [self]
    (setv trial (copy.copy self))
    (setv trial.positions (.copy self.positions)
          trial.asserted-at (.copy self.asserted-at)
          trial.support (.copy self.support)
          trial.marks (.copy self.marks)
          trial.events (.copy self.events))
    trial)

  (defn children [self surface]
    (lfor [item parent] (.items self.support) :if (= surface parent) item))

  (defn above-support? [self item surface]
    (setv parent (.get self.support item))
    (while parent
      (when (= parent surface) (return True))
      (setv parent (.get self.support parent)))
    False)

  (defn at? [self item place]
    (if (= place "box") (self.above-support? item place) (= (.get self.support item) place)))

  (defn spatial? [self relation item reference]
    (when (or (= item reference) (not (and (in item self.positions) (in reference self.positions))))
      (return False))
    (setv axis (get {"right" 0 "left" 0 "behind" 1 "front" 1 "above" 2 "below" 2} relation))
    (when (in relation #("left" "front" "below"))
      (setv [item reference] [reference item]))
    (>= (get (get self.positions item) axis)
        (+ (get (get self.positions reference) axis) (get (get sizes reference) axis))))

  (defn record [self operation [item None] [target None] [reason None]]
    (.append self.events #(operation item target reason)))

  (defn objects [self]
    (+ toys #("box" "table" "hand")))

  (defn facts [self]
    "The original Planner assertions in a Hy-friendly representation."
    (| (set (gfor item (self.objects) #("is" item (get kinds item))))
       #{#("is" "shrdlu" "robot") #("is" "friend" "person")
          #("call" "shrdlu" "shrdlu") #("call" "friend" "you")}
       (set (gfor color (set (.values colors)) #("is" color "color")))
       (set (gfor shape #("rectangular" "pointed" "round") #("is" shape "shape")))
       (set (gfor [item point] (.items self.asserted-at) #("at" item point)))
       (set (gfor [item parent] (.items self.support) #("support" parent item)))
       (set (gfor item toys :if (not (self.children item)) #("cleartop" item)))
       (set (gfor item toys #("manip" item)))
       (set (gfor item toys :if (self.at? item "box") #("contain" "box" item)))
       (set (gfor item toys #("shape" item (if (= (get kinds item) "block") "rectangular" "pointed"))))
       (set (gfor item (+ toys #("table" "box")) #("color" item (get colors item))))))

  (defn obstacles [self item]
    (+ walls [[box-floor floor-size]]
       (lfor toy toys :if (!= toy item) [(get self.positions toy) (get sizes toy)])))

  (defn room? [self item point obstacles]
    (setv size (get sizes item)
          [x y z] point
          [width depth height] size)
    (and (all (gfor [start span] (zip point size) (<= 0 start (+ start span) table-limit)))
         (< 0o37 (+ x (// width 2)) 0o1141)
         (< -1 (+ y (// depth 2)) 0o1141)
         (<= (+ z height) lift-height)
         (not (any (gfor [other other-size] obstacles
                     (overlap? point #(width depth (- lift-height z)) other other-size))))))

  (defn find-space [self item surface [centered True]]
    "Try the center first, then free rectangles bounded by obstacle edges."
    (setv [width depth height] (get sizes item)
          obstacles (self.obstacles item))
    (cond
      (= surface "table")
        (setv [left front right back level] [0 0 (- table-limit width) (- table-limit depth) 0])
      (= surface "box")
        (setv [x y z] box-floor
              [w d h] floor-size
              [left front right back level] [x y (+ x w (- width)) (+ y d (- depth)) h])
      True
        (do
          (when (!= (.get kinds surface) "block") (return None))
          (setv [x y z] (get self.positions surface)
                [w d h] (get sizes surface)
                [left front right back level]
                  [(max 0 (- x (// width 2))) (max 0 (- y (// depth 2)))
                   (min (- table-limit width) (- (+ x w) (// width 2) 1))
                   (min (- table-limit depth) (- (+ y d) (// depth 2) 1)) (+ z h)]
                center #((+ x (// (- w width) 2)) (+ y (// (- d depth) 2)) level))
          (when (and centered (self.room? item center obstacles)) (return center))))
    (when (or (> left right) (> front back)) (return None))
    (setv xs #{left right} ys #{front back})
    (for [[[ox oy oz] [ow od oh]] obstacles :if (> (+ oz oh) level)]
      (.update xs #((+ ox ow) (- ox width)))
      (.update ys #((+ oy od) (- oy depth))))
    (next (gfor [x y] (itertools.product (sorted xs) (sorted ys))
            :if (and (<= left x right) (<= front y back)
                     (self.room? item #(x y level) obstacles))
            #(x y level)) None))

  (defn pose [self item point [parent None]]
    (setv (get self.positions item) point (get self.asserted-at item) point)
    (if parent (setv (get self.support item) parent) (.pop self.support item None)))

  (defn clear-top [self surface [reason None]]
    (for [item (self.children surface)]
      (when (not (in item toys))
        (raise (RuleError "The box is fixed on the table.")))
      (self.put item "table" "on" #("clear" surface)))
    (self.record "clear" surface None reason))

  (defn release [self [reason None]]
    (when self.holding
      (when (not (in self.holding self.support))
        (raise (RuleError "The hand needs to lower the object onto a support first.")))
      (self.record "release" self.holding None reason)
      (setv self.holding None)))

  (defn stow-hand [self [reason None]]
    (when self.holding
      (if (in self.holding self.support)
        (self.release reason)
        (self.put self.holding "table" "on" reason))))

  (defn grasp [self item [reason None]]
    (when (not (in item toys))
      (raise (RuleError "Choose a movable block or pyramid.")))
    (when (= self.holding item) (return))
    (when (self.children item) (self.clear-top item #("grasp" item)))
    (self.stow-hand #("grasp" item))
    (setv [x y z] (get self.positions item) [w d h] (get sizes item)
          self.hand-at #((+ x (// w 2)) (+ y (// d 2)) (+ z h))
          self.holding item)
    (self.record "grasp" item None reason))

  (defn take [self item [reason None]]
    (self.grasp item #("pick up" item))
    (setv [x y z] (get self.positions item) [w d h] (get sizes item))
    (self.pose item #(x y (- lift-height h)))
    (setv self.hand-at #((+ x (// w 2)) (+ y (// d 2)) lift-height))
    (self.record "pick up" item None reason))

  (defn place [self item surface point reason]
    (self.grasp item reason)
    (setv [x y z] point [w d h] (get sizes item)
          self.hand-at #((+ x (// w 2)) (+ y (// d 2)) (+ z h)))
    (self.pose item point surface)
    (self.record "place" item surface reason)
    (self.release reason))

  (defn put [self item surface [mode "on"] [reason None]]
    (when (not (in item toys)) (raise (RuleError "Choose a movable block or pyramid.")))
    (when (or (= item surface) (= surface "hand"))
      (raise (RuleError "Choose a different support.")))
    (when (and (= mode "in") (!= surface "box"))
      (raise (RuleError "The box is the container.")))
    (when (= (.get kinds surface) "pyramid")
      (raise (RuleError "A pyramid has a pointed top.")))
    (setv goal #("put" item surface))
    (when (self.children item) (self.clear-top item goal))
    (when (and self.holding (!= self.holding item))
      (self.stow-hand goal))
    (setv point (self.find-space item surface))
    (when (and (not point) (in surface toys) (self.children surface))
      (self.clear-top surface goal)
      (setv point (self.find-space item surface)))
    (when (and (not point) (= mode "in") (= surface "box"))
      (self.pack (| #{item} (set (gfor toy toys :if (self.at? toy surface) toy))) surface goal)
      (self.record "put" item surface reason)
      (return))
    (when (not point) (raise (RuleError "There is no free space on that support.")))
    (self.place item surface point goal)
    (self.record "put" item surface reason))

  (defn pack [self items surface reason]
    "Try the original packing order, then other orders if space is tight."
    (setv items (packing-order items)
          cleared (self.fork))
    (when (!= surface "table") (cleared.clear-top surface reason))
    (defn search [world remaining placed]
      (when (not remaining) (return world))
      (for [item remaining]
        (setv trial (world.fork))
        (try
          (trial.grasp item reason)
          (setv surfaces (+ [surface] (lfor base placed
                         :if (and (= (get kinds base) "block")
                                  (<= (+ (measurement item "height") (measurement base "height")
                                          (get (get trial.positions base) 2)) 0o501)
                                  (all (gfor [a b] (zip (cut (get sizes item) 0 2)
                                                       (cut (get sizes base) 0 2)) (<= a b)))) base))
                landing (next (gfor support surfaces
                              :if (setx point (trial.find-space item support))
                              #(support point)) None))
          (when (not landing) (continue))
          (trial.place item (get landing 0) (get landing 1) reason)
          (except [RuleError] (continue)))
        (setv result (search trial (lfor other remaining :if (!= other item) other) (+ placed [item])))
        (when result (return result)))
      None)
    (setv result (search cleared items []))
    (when (not result) (raise (RuleError "There is no room for all the objects.")))
    (.update self.__dict__ result.__dict__))

  (defn put-many [self items surface mode]
    (when (or (not items) (!= (len items) (len (set items))) (in surface items)
              (not (all (gfor item items (in item toys)))))
      (raise (RuleError "Choose distinct movable objects and a separate support.")))
    (when (and (= mode "in") (!= surface "box"))
      (raise (RuleError "The box is the container.")))
    (if (= (len items) 1)
      (self.put (get items 0) surface mode)
      (do
        (setv trial (self.fork))
        (try
          (for [item (packing-order items)] (trial.put item surface mode))
          (when (all (gfor item items (trial.above-support? item surface)))
            (.update self.__dict__ trial.__dict__)
            (return))
          (except [RuleError] None))
        (setv contents (if (= mode "in") (set (gfor toy toys :if (self.at? toy surface) toy)) #{}))
        (self.pack (| (set items) contents) surface #("pack" (tuple items) surface)))))

  (defn stack [self items]
    (when (or (!= (len items) (len (set items)))
              (not (all (gfor item items (in item toys)))))
      (raise (RuleError "Choose distinct blocks or pyramids for the stack.")))
    (when (< (len items) 2)
      (setv available (sorted (lfor item toys :if (and (not (in item items))
                                                       (= (get kinds item) "block")) item)
                              :key (fn [item] (bool (self.children item))))
            items (+ (list items) (cut available 0 (- 3 (len items))))))
    (when (> (len (lfor item items :if (= (get kinds item) "pyramid") item)) 1)
      (raise (RuleError "A stack can have one pyramid at its top.")))
    (when (> (sum (gfor item items (measurement item "height"))) table-limit)
      (raise (RuleError "The stack is too tall.")))
    (setv ordered (packing-order items)
          support "table"
          reason #("stack" (tuple ordered)))
    (for [item ordered]
      (self.put item support "on" reason)
      (setv support item))
    (self.record "stack" (tuple ordered)))

  (defn stacks [self]
    (lfor base toys :if (and (in (.get self.support base) #("table" "box"))
                             (self.children base))
      (+ [base] (lfor item toys :if (self.above-support? item base) item)))))

(defn packing-order [items]
  (setv ordered (if (isinstance items set) (lfor item toys :if (in item items) item) items))
  (sorted (reversed ordered) :key (fn [item] #((= (get kinds item) "block")
                    (get (get sizes item) 0) (get (get sizes item) 1))) :reverse True))
