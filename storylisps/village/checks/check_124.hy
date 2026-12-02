"The Boat with a Load. Fia works out what a fair boat test should keep the same."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [at-item connected-story])
(import storylisps.village.checks.replay [run-story-check])

(setv village (Village)
      mat (village.fact "kingfisher-21-kingfisher-way-doormat")
      ruler (village.fact "beni-saab-pocket-ruler")
      beni-keys (village.fact "beni-saab-key-ring")
      beni-bag (village.fact "beni-saab-satchel")
      beni-hat (village.fact "beni-saab-rain-hat")
      cup (village.fact "salma-saab-measuring-cup")
      bottle (village.fact "salma-saab-water-bottle")
      salma-bag (village.fact "salma-saab-satchel")
      salma-keys (village.fact "salma-saab-key-ring")
      boat (village.fact "fia-saab-toy-boat")
      beni (village.one ruler.id "owner")
      salma (village.one cup.id "owner")
      fia (village.one boat.id "owner")
      home (village.one fia.id "home")
      period "spring-afternoon"
      hook "saab-back-door-hook"
      shelf "saab-dry-shelf"
      board "saab-cargo-board"
      basin "saab-test-basin"
      landing "saab-basin-landing"
      fill-line "basin-fill-line"
      bow "toy-boat-bow"
      stern "toy-boat-stern"
      front-load "small-red-cargo-block"
      rear-load "small-blue-cargo-block"
      message "the-basin-delivery-note"
      trim-result "trim-test-record"
      delivery-result "delivery-test-record")

(assert (= (set (fia.targets "parent")) #{beni.id salma.id}))
(assert (= (get beni.fields "role") "boatwright"))
(assert (= (get salma.fields "role") "cook"))
(for [[item owner slot] [[mat home "floor"] [ruler beni "hook"] [beni-keys beni "hook"]
                         [beni-bag beni "hook"] [beni-hat beni "hook"] [cup salma "hook"]
                         [bottle salma "shelf"] [salma-bag salma "hook"] [salma-keys salma "hook"]
                         [boat fia "shelf"]]]
  (assert (= (item.one "owner") owner.id))
  (assert (= (village.initial-placement item.id) #(home.id slot)))
  (when (in owner [beni salma])
    (assert (item.allowed? "shift" owner.id))
    (assert (not (item.allowed? "take" fia.id)))))

(defn cargo-answer [world]
  (cond
    (and (= (.get world.positions front-load) bow) (= (.get world.positions rear-load) stern)
         (= (.get world.positions message) boat.id) (= (.get world.positions trim-result) board))
      "Two blocks and the note crossed the basin. You shifted one block astern and kept the load."
    (and (= (.get world.positions front-load) (.get world.positions rear-load) board)
         (= (.get world.positions message) beni.id) (= (.get world.positions delivery-result) board))
      "Only the note went across. Beni has it, and the two blocks stayed dry on the board."
    (= (.get world.positions front-load) (.get world.positions rear-load) bow)
      "Two blocks are weighing down the bow. The note is in the middle."
    True "The boat hasn't been loaded yet."))

(defn fair-answer [world]
  (cond
    (= (.get world.positions trim-result) board)
      "You kept the cargo the same and tested where to put it."
    (= (.get world.positions delivery-result) board)
      "You tested whether the boat could bring Beni a dry note."
    True "You haven't chosen what will count as success yet."))

(setv BoatWithALoad
  (connected-story
    "The Boat with a Load" home.id
    "You're Fia Saab. You want to see if your little wooden boat can carry something across the basin. You think it ought to carry two blocks and a note. Beni wants to know whether you can stop the front from dipping. Salma wants to know which bit of the load anyone is actually waiting for."
    "Load the toy boat, choose what counts as a fair test, and try a crossing."
    {"test-the-balanced-load" #("all-the-cargo-stays-aboard" "Beni puts a finger beside the stern, where he thought it was going to sink. The boat stays level enough for you to read both colors. Salma asks you to put that in the result.")
     "test-the-note-delivery" #("the-note-makes-it-dry" "Beni opens the note from the dry corner. The message says give it back. He looks across at you before he folds it and asks whether you are counting the return trip.")}
    #((Beat "prepare-the-dry-side" "open-the-back-door" mat.id
        (+ "You wipe your feet on the " (mat.attribute "base" period) " mat. "
           "Beni pulls his " (beni-hat.attribute "hue" period) " rain hat on and takes his key ring to open the back door. "
           "He takes his satchel out with him for the dry tools and hangs the keys back up.")
        "Beni opened the back door and set out his own dry tools."
        :reveal #(#(beni-hat.id beni.id) #(beni-bag.id board) #(beni-keys.id hook))
        :pattern "get ready for the boat test beside ?thing")
      (Beat "measure-the-water" "mark-the-same-level" salma.id
        (+ "Salma takes her keys out of her " (salma-bag.attribute "hue" period) " satchel and hangs them by the door. "
           "She uncaps her bottle and pours water into the " (cup.attribute "hue" period) " measuring cup. "
           "You put a mark at the level she pours in so you can use the same level both times. She sets the cup down and caps her bottle.")
        "Salma measured the water and Fia marked the same basin level for later tests."
        :after #("prepare-the-dry-side")
        :reveal #(#(cup.id board) #(bottle.id board) #(salma-bag.id board) #(salma-keys.id hook) #(fill-line basin))
        :pattern "ask ?thing for the same depth of water")
      (Beat "put-the-load-on" "load-both-blocks-first" boat.id
        "You put both small blocks on the bow because they fit neatly side by side. The folded note goes in the middle. You float the boat and take both hands away. The front dips as soon as it feels the load. Salma keeps one finger near the edge of the basin, too far out to catch it."
        "Fia put two blocks on the bow and a note in the middle and observed the dip."
        :after #("measure-the-water")
        :reveal #(#(boat.id basin) #(front-load bow) #(rear-load bow) #(message boat.id))
        :pattern "load two blocks onto ?thing")
      (Beat "ask-beni-what-stays" "compare-the-front-and-back" beni.id
        (+ "Beni holds his " (ruler.attribute "base" period) " ruler above the boat without pushing down. "
           "You can see more of the side at the back. “If you want to see whether your placement matters, don't take a block away,” he says. "
           "He puts the ruler down and leaves you to choose which block to move.")
        "Beni compared the two ends and proposed keeping all three pieces for a placement test."
        :after #("put-the-load-on") :reveal #(#(ruler.id board)) :pattern "ask ?thing what a fair comparison keeps")
      (Beat "ask-salma-what-counts" "name-the-purpose" salma.id
        "“If somebody wants the note, that's what I would try to get across,” Salma says. She asks who is waiting at the other side. Beni puts his hand out on the far ledge. The boat can either carry all three things or bring him one thing he can use."
        "Salma proposed judging the trip by delivery of the note, with Beni as receiver."
        :after #("ask-beni-what-stays") :pattern "ask ?thing what the boat ought to carry")
      (Beat "balance-the-same-cargo" "move-one-block-back" stern
        "You put the blue block at the back and leave the red one where it was. The note stays in the middle, so you can see if anything other than the position changed. Beni keeps the ruler clear. This time the ends show nearly the same amount above the water."
        "Fia shifted one block astern and kept the full load on the boat."
        :after #("ask-salma-what-counts") :group "purpose"
        :reveal #(#(rear-load stern)) :pattern "move the blue block to ?thing")
      (Beat "test-the-balanced-load" "bring-all-three-across" landing
        "You give the boat a small start from the middle of the long side. When it reaches the far ledge, both blocks are still aboard and the note is dry. You leave the note in its place while Beni makes a little record on the board of which end each block rode on."
        "Both blocks and the note made the crossing with the changed placement."
        :after #("balance-the-same-cargo")
        :reveal #(#(boat.id landing) #(trim-result board)) :pattern "test the balanced crossing at ?thing")
      (Beat "keep-only-the-note" "set-the-spare-blocks-ashore" board
        "You set both blocks down beside the ruler. Salma asks if you want to put one back to make it look more like a load. You leave the two together. If the only person waiting wants a note, there's no need to give him a block as well."
        "Fia removed both blocks and changed the test to delivery of a single note."
        :after #("ask-salma-what-counts") :group "purpose"
        :reveal #(#(front-load board) #(rear-load board)) :pattern "leave the spare blocks on ?thing")
      (Beat "test-the-note-delivery" "have-beni-open-the-note" landing
        "You give the boat the same small start. Beni lets the boat reach the ledge before taking the paper out. He reads it and shows you the dry fold where his thumb was. Salma puts the result down beside the two unused blocks so nobody mistakes it for a heavier trip."
        "The note reached its intended receiver dry, with both blocks left ashore."
        :after #("keep-only-the-note")
        :reveal #(#(boat.id landing) #(message beni.id) #(delivery-result board))
        :pattern "deliver only the note at ?thing"))
    :rooms [home.id]
    :cast {beni.id home.id salma.id home.id}
    :props {mat.id None ruler.id hook beni-keys.id hook beni-bag.id hook beni-hat.id hook cup.id hook
            bottle.id shelf salma-bag.id hook salma-keys.id hook boat.id shelf hook home.id board home.id
            shelf home.id basin home.id landing basin bow boat.id stern boat.id front-load board rear-load board
            message board fill-line None trim-result None delivery-result None}
    :local {hook (Entity "feature" "the back door hook" #("hook") "Both adults put their keys here.")
            shelf (Entity "feature" "the dry shelf" #("shelf") "The bottle and toy boat have a safe place here.")
            board (Entity "feature" "the cargo board" #("board") "Everything not going on the boat can stay dry here.")
            basin (Entity "feature" "the water basin" #("basin") "A shallow basin where Fia can test small boats.")
            fill-line (Entity "feature" "the marked water level" #("line") "The same level stays in use for both tests.")
            landing (Entity "feature" "the far ledge" #("ledge") "Beni can wait here for the boat to come across.")
            bow (Entity "feature" "the bow" #("front") "There is room for two little blocks on the bow.")
            stern (Entity "feature" "the stern" #("back") "One block can ride at the back.")
            front-load (Entity "item" "the red cargo block" #() "A small wooden block.")
            rear-load (Entity "item" "the blue cargo block" #() "A small wooden block the same size as the red one.")
            message (Entity "item" "the folded note" #("note") "It says give it back.")
            trim-result (Entity "item" "the full-load result" #() "Two blocks and a note. Move one block astern.")
            delivery-result (Entity "item" "the delivery result" #() "Beni received the dry note. The blocks stayed ashore.")}
    :fixtures [mat.id ruler.id beni-keys.id beni-bag.id beni-hat.id cup.id bottle.id salma-bag.id salma-keys.id
               boat.id front-load rear-load message trim-result delivery-result]
    :open-holders {hook "on" shelf "on" board "on" basin "in" landing "on" boat.id "on" bow "on" stern "on"}
    :answers {"what crossed the basin" cargo-answer
              "what counted as a fair test" fair-answer
              "where is the measuring cup" (fn [world] (at-item world cup.id))}
    :village village))

(when (= __name__ "__main__")
  (run-story-check BoatWithALoad
    {"test-the-balanced-load" [["What crossed the basin?" "Two blocks and the note"]
                               ["What counted as a fair test?" "You kept the cargo the same"]
                               ["Where is the measuring cup?" "on the cargo board"]]
     "test-the-note-delivery" [["What crossed the basin?" "Only the note went across"]
                               ["What counted as a fair test?" "bring Beni a dry note"]
                               ["Where is the measuring cup?" "on the cargo board"]]}))
