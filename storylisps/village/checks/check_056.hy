"A Corner for Rill. A quiet tank and a very narrow doorstep."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [at-item connected-story])
(import storylisps.village.checks.replay [run-story-check])

(setv village (Village)
      period "spring-afternoon"
      notebook (village.fact "cora-yu-notebook")
      bag (village.fact "cora-yu-cloth-bag")
      satchel (village.fact "cora-yu-satchel")
      fish (village.fact "dovecote-rill")
      spoon (village.fact "dovecote-rill-food-spoon")
      mat (village.fact "dovecote-27-stone-arch-doormat")
      ruler (village.fact "billy-dean-pocket-ruler")
      keys (village.fact "billy-dean-key-ring")
      pencil (village.fact "billy-dean-pencil")
      hat (village.fact "billy-dean-rain-hat")
      cora (village.one notebook.id "owner")
      billy (village.one ruler.id "owner")
      tim (village.one billy.id "child")
      home (village.one billy.id "home")
      origin (village.one cora.id "home")
      arch (village.one home.id "street")
      row (village.one origin.id "street")
      tank "rill-tank"
      shelf "rill-feeding-shelf"
      hook "billy-front-hook"
      step "billy-front-step"
      test-piece "cardboard-shelf-outline"
      note "shelf-fit-note"
      trestle "anna-folding-table")

(assert (= (fish.one "owner") billy.id))
(assert (= (fish.one "home") home.id))
(assert (= (get fish.fields "species") "fish"))
(assert (= (spoon.one "used-with") fish.id))
(assert (= (get billy.fields "role") "builder"))
(assert (in billy.id (tim.targets "parent")))
(assert (in row.id (arch.targets "joins")))
(for [[item owner building slot] [[notebook cora origin "desk"] [bag cora origin "hook"] [satchel cora origin "hook"]
                                  [spoon billy home "shelf"] [mat home home "floor"]
                                  [ruler billy home "hook"] [keys billy home "hook"]
                                  [pencil billy home "desk"] [hat billy home "hook"]]]
  (assert (= (item.one "owner") owner.id))
  (assert (= (village.initial-placement item.id) #(building.id slot))))
(assert (= (get spoon.fields "use") "feed"))
(assert (= (get ruler.fields "use") "measure"))

(defn work-answer [world]
  (cond
    (= (.get world.positions test-piece) trestle)
      "The shelf outline is on Anna's folding table at 25 Pear Tree Row. Billy can mark the card there."
    (= (.get world.positions note) satchel.id)
      "Cora has the measurements in her satchel. Billy will wait before doing any work at the step."
    True "Billy has not chosen where to prepare the shelf."))

(defn quiet-answer [world]
  (if (and (= (.get world.positions fish.id) tank)
           (= (.get world.positions spoon.id) shelf)
           (= (.get world.positions keys.id) hook)
           (= (.get world.positions mat.id) home.id))
    "Rill stays in the tank. The food spoon is on the shelf, the keys are on their hook, and the mat is clear."
    "Something has shifted from its place at 27 Stone Arch."))

(setv CornerForRill
  (connected-story
    "A Corner for Rill" origin.id
    (+ "You're Cora Yu. Billy wants to fit a shelf beside the aquarium at "
       (get home.fields "address") ". He said to bring your notebook. Tim has already warned you that the last time Billy measured there, "
       "his keys scraped along the glass. You put a fresh sheet between two pages so it won't flutter away.")
    "Help Billy plan the shelf without crowding the step or disturbing Rill."
    {"use-the-folding-table" #("work-away-from-the-tank" "Billy draws the first long line. Here the only thing that jumps is your pencil when he puts the card down.")
     "take-the-figures-home" #("numbers-for-another-day" "Tim waits until Rill comes back into view. Before you go, he shows you which corner of the tank the fish has chosen.")}
    #((Beat "pack-a-note-kit" "prepare-to-measure" satchel.id
        "You put your notebook inside your satchel and hook your cloth bag over one shoulder. There is room in the bag for something that needs to stay flat."
        "Cora brought a notebook for numbers and her cloth bag for flat work."
        :reveal #(#(notebook.id satchel.id) #(satchel.id "pack") #(bag.id "pack"))
        :pattern "pack the notebook in ?thing")
      (Beat "hear-about-rill" "ask-about-the-fish" tim.id
        (+ "Tim points to the tank without knocking on it. Rill turns beside a stone. The "
           (spoon.attribute "base" period) " food spoon is up on its own shelf. “Dad says you can't tell what a fish is thinking,” Tim says. “You can still see where it goes when there's a racket.”")
        "Tim pointed out that the working space and Rill's feeding space need to stay apart."
        :after #("pack-a-note-kit") :carry #(satchel.id) :pattern "ask ?thing about the fish")
      (Beat "measure-the-step" "check-the-clearance" billy.id
        (+ "Billy takes the keys off the board and puts them on their hook. Over the "
           (mat.attribute "base" period) " mat he opens his ruler. A piece this long could swing across the whole step. "
           "He puts on his rain hat, then uses his pencil to help you copy two figures into your notebook. “The numbers can go anywhere. This piece of card needs a dry table.”")
        "Billy measured the available space and offered a pattern or just the figures."
        :after #("hear-about-rill") :carry #(satchel.id)
        :reveal #(#(keys.id hook) #(hat.id billy.id) #(ruler.id hook) #(note notebook.id))
        :pattern "ask ?thing to measure the clear step")
      (Beat "get-the-card" "ask-for-card-outline" billy.id
        "“Anna's table folds out away from the path,” you say. Billy slides the cardboard outline into your cloth bag. “I'll do the marking there. Tim, keep this side clear when I come in later.”"
        "Billy agreed to mark the full outline away from the aquarium."
        :after #("measure-the-step") :carry #(bag.id) :group "shelf-choice"
        :reveal #(#(test-piece bag.id) #(billy.id origin.id))
        :pattern "offer ?thing a table for the outline")
      (Beat "use-the-folding-table" "lay-out-the-card" trestle
        "The card fits on Anna's folding table without an end hanging out. You lay it out beside the numbers so Billy can point to a corner and change his mind before anything is cut."
        "Cora spread the cardboard outline on the table at her home."
        :after #("get-the-card") :carry #(bag.id)
        :reveal #(#(test-piece trestle) #(notebook.id trestle))
        :pattern "set the outline on ?thing")
      (Beat "take-the-figures-home" "keep-the-numbers" tim.id
        "You ask Tim to leave the cardboard where it is. He leans it on the inside wall so nobody has to carry it down the path. You tear out the page with the figures and put it in your satchel. Billy agrees to wait until he can clear a table at home."
        "Cora took the measurements and Billy put off the work."
        :after #("measure-the-step") :group "shelf-choice"
        :reveal #(#(test-piece step) #(note satchel.id))
        :pattern "tell ?thing to leave the outline for later"))
    :rooms [origin.id row.id arch.id home.id]
    :cast {billy.id home.id tim.id home.id fish.id tank}
    :props {notebook.id None bag.id None satchel.id None spoon.id shelf mat.id None
            ruler.id hook keys.id step pencil.id None hat.id hook tank home.id shelf home.id hook home.id step home.id
            note None test-piece step trestle origin.id}
    :local {tank (Entity "feature" "the fish tank" #("tank") "Rill hovers beside the stone on the far side.")
            shelf (Entity "feature" "the feeding shelf" #("shelf") "The spoon is kept where Billy can reach it.")
            hook (Entity "feature" "the key hook" #("hook") "The keys should stay on the hook while Billy works.")
            step (Entity "feature" "the inside edge of the front step" #("step") "A flat board can lean here beside the doorway.")
            note (Entity "item" "the page of measurements" #("figures") "The two figures are written in pencil.")
            test-piece (Entity "item" "the cardboard outline" #("outline") "A true-size trial piece for the shelf.")
            trestle (Entity "feature" "Anna's folding table" #("table") "It stands away from the path.")}
    :open-holders {shelf "on" step "on" satchel.id "in" bag.id "in" notebook.id "in" trestle "on"}
    :fixtures [mat.id spoon.id ruler.id keys.id pencil.id hat.id test-piece]
    :details {home.id "The step at 27 Stone Arch is narrow. Beside the glass, Rill does not move much."
              arch.id "At Stone Arch the pavement turns towards Pear Tree Row."}
    :answers {"where will billy work" work-answer
              "is the tank corner clear" quiet-answer
              "where are the measurements" (fn [world] (at-item world note :plural True))}
    :village village))

(when (= __name__ "__main__")
  (run-story-check CornerForRill
    {"use-the-folding-table" [["Where will Billy work?" "on Anna's folding table"]
                               ["Is the tank corner clear?" "the keys are on their hook"]
                               ["Where are the measurements?" "in Cora's notebook"]]
     "take-the-figures-home" [["Where will Billy work?" "Billy will wait"]
                              ["Is the tank corner clear?" "the mat is clear"]
                              ["Where are the measurements?" "in Cora's satchel"]]}))
