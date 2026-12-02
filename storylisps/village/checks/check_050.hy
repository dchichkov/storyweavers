"The Frame Offcuts, a Dovecote episode about making one useful thing out of the last pieces."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [at-item connected-story])
(import storylisps.village.checks.replay [run-story-check])

(setv village (Village)
      shop (village.fact "pear-row-frame-shop")
      bin (village.fact "pear-row-frame-shop-offcut-bin")
      bin-marker (village.fact "pear-row-frame-shop-offcut-bin-location-marker")
      rail (village.fact "pear-row-frame-shop-hanging-rail")
      clip (village.fact "pear-row-frame-shop-hanging-rail-spring-clip")
      bench (village.fact "pear-row-frame-shop-miter-bench")
      brush (village.fact "pear-row-frame-shop-miter-bench-bench-brush")
      key (village.fact "pear-row-frame-shop-kit-bench-key")
      seed-house (village.fact "spinney-seed-house")
      sieve (village.fact "spinney-seed-house-sieve-table")
      billy (village.one shop.id "stewards")
      tari (village.one seed-house.id "stewards")
      tim (village.fact "tim-dean")
      dove (village.one shop.id "street")
      spinney (village.one seed-house.id "street")
      strip "frame-offcut-strip"
      wedge "frame-offcut-wedge"
      outside-jamb "seed-house-jamb"
      work-board "frame-shop-work-board"
      printed-guide "seed-house-guide")

(assert (in billy.id (tim.targets "parent")))
(assert (in spinney.id (dove.targets "joins")))
(for [room [bin rail bench]] (assert (= shop.id (room.one "building"))))
(assert (= seed-house.id (sieve.one "building")))
(for [room [shop bin rail bench seed-house sieve]]
  (assert (= "staff" (get room.fields "access"))))
(for [[thing room slot] [[bin-marker bin "shelf"] [clip rail "shelf"] [brush bench "shelf"] [key shop "hook"]]]
  (assert (= shop.id (thing.one "owner")))
  (assert (= (village.initial-placement thing.id) #(room.id slot)))
  (assert (thing.allowed? "shift" billy.id)))
(assert (and (shop.allowed? "manage" billy.id) (seed-house.allowed? "manage" tari.id)))

(defn use-answer [world]
  (cond
    (= (.get world.positions strip) outside-jamb)
      "The offcuts hold a guide out by the Seed House door. Visitors can read it before the sorting starts."
    (= (.get world.positions wedge) sieve.id)
      "The offcuts steady the Sieve Table. Tari has the paper guide to show visitors when they arrive."
    True "There are still two useful jobs for the offcuts."))

(setv FrameOffcuts
  (connected-story
    "The Frame Offcuts" dove.id
    (+ "You are Tim Dean. Your father Billy has been saving the last straight strips from the Frame Shop at "
       (get shop.fields "address") ". From the pavement you can see one laid out on a work board, with one short piece tucked crosswise. Tari asked for wood at the Seed House. She sent word about a guide that hard-to-read soil marks had left unclear, and a sieve that shakes the table when it runs. Billy says he has enough wood left for one job.")
    "Find out what fixing one thing will let Tari do. Help Billy make a guide holder or a table brace."
    {"make-holder" #("guide-by-the-door" "Tari backs away far enough to read the guide as if she has never been here. This time she knows which end to wait at.")
     "make-brace" #("a-steady-table" "The shake comes to an ordinary stop when Tari puts her hand flat. Outside is quiet enough for her to hear the next person come up.")}
    #((Beat "saw-offcuts" "inspect-pieces" billy.id
         (+ "Billy turns the Offcut Bin marker toward him and picks what came from the dry end. He brushes the Miter Bench with the " (brush.attribute "base" "autumn-morning") " bench brush before bringing a strip and a wedge to the board outside. “No good planning round a bit you can't actually use,” he says. He keeps the brush and bin marker inside.")
         "Billy brought one straight strip and one short wedge from safe stock."
         :reveal #(#(strip work-board) #(wedge work-board)) :pattern "ask ?thing about the offcuts")
      (Beat "tested-guide" "test-rail" work-board
         "From the doorway Billy tests the paper under the spring clip on the Hanging Rail. The edge stays flat. He puts the clip back. “We can make that effect without lending out good hardware,” he says. “A little slot in a piece of wood would do.”"
         "The workshop rail gave Billy an idea for a separate guide holder."
         :after #("saw-offcuts") :pattern "test a guide at ?thing")
      (Beat "heard-seed-house" "hear-sorter" tari.id
         "Tari shows you the guide on the pavement at Church Spinney. “Someone should be able to read this before asking where to wait. But at the Sieve Table the edge lifts whenever I shake a load through. On a busy day I take a hand off the sieve to hold the table.” She gives you the guide so you can measure its width against the strip."
         "Tari explained the public guide and the shaking table as two different needs."
         :after #("tested-guide") :reveal #(#(printed-guide "pack"))
         :pattern "ask ?thing what needs fixing")
      (Beat "measured" "measure-pieces" billy.id
         "You lay the guide across the long piece. Billy checks the loose jaw of his bench with the bench key, then hangs the key back inside. “You could leave this strip long enough to hold the whole guide. Or I can cut it to fit as a brace and pack the wedge along with it. There's only one strip this straight.”"
         "Billy fitted the same scarce wood to two possible jobs and returned the bench key."
         :after #("heard-seed-house") :carry #(printed-guide) :pattern "measure the guide with ?thing")
      (Beat "holder-ready" "request-holder" billy.id
         "You ask for the full width. Billy works inside and brings out a shallow holder with the small piece fixed at the back. He presses both ends of the guide down. “There. No clip to lose.” You take the holder across in both hands."
         "Billy made a guide holder from both offcuts."
         :after #("measured") :carry #(printed-guide) :group "wood-job"
         :reveal #(#(strip "pack") #(wedge strip)) :pattern "ask ?thing to make the holder")
      (Beat "brace-ready" "request-brace" billy.id
         "You ask for the brace. Billy shortens the strip behind the door and rubs the rough corner down. He gives you the wedge as a separate piece. “Tari can try it herself. She's the one who knows where the table starts to shake.”"
         "Billy made a brace and left the wedge separate for Tari."
         :after #("measured") :group "wood-job"
         :reveal #(#(strip "pack") #(wedge "pack")) :pattern "ask ?thing to make the brace")
      (Beat "make-holder" "post-guide" outside-jamb
         "Tari rests the holder against the public side of her door. You slide the guide into the slot, facing the street. She reads it back to you and puts both her hands in her pockets. “Someone will have a clear place to wait, even while I've got the sieve full.”"
         "The finished holder and guide are at the public door. The Sieve Table still needs support."
         :after #("holder-ready") :carry #(strip printed-guide)
         :reveal #(#(strip outside-jamb) #(printed-guide strip)) :pattern "set the holder by ?thing")
      (Beat "make-brace" "fit-brace" tari.id
         "Tari takes the brace and wedge through the staff door herself. You wait outside until the sieve goes back and forth without a knock. She returns and folds the guide along its old crease. “I'll meet the next group and read it aloud. Come round later if you'd like to hear what seeds we've sorted.”"
         "Tari steadied the Sieve Table and kept the guide for a personal explanation."
         :after #("brace-ready") :carry #(strip wedge printed-guide)
         :reveal #(#(strip sieve.id) #(wedge sieve.id) #(printed-guide tari.id))
         :pattern "give the brace to ?thing"))
    :rooms [dove.id spinney.id shop.id bin.id rail.id bench.id seed-house.id sieve.id]
    :cast {billy.id dove.id tari.id spinney.id}
    :props {bin-marker.id None clip.id None brush.id None key.id None strip None wedge None
            printed-guide None work-board dove.id outside-jamb spinney.id}
    :local {strip (Entity "item" "the long offcut" #("strip" "holder" "brace") "One straight length of saved wood.")
            wedge (Entity "item" "the little wedge" #("wedge") "A short piece with one thick end.")
            printed-guide (Entity "item" "the paper guide" #("guide") "A guide to waiting and talking with the seed sorters.")
            work-board (Entity "feature" "the outside work board" #("board") "Billy can lay safe finished scraps here for a visitor.")
            outside-jamb (Entity "feature" "the public door jamb" #("door jamb") "A guide here would face Church Spinney.")}
    :details {dove.id "Billy is outside the Frame Shop. The shop's stock and tools are in its staff rooms."
              spinney.id "Tari is waiting out front. There is enough pavement to stand clear of the Seed House door."}
    :aliases {billy.id #("billy") tari.id #("tari")}
    :fixtures [bin-marker.id clip.id brush.id key.id]
    :closed [shop.id bin.id rail.id bench.id seed-house.id sieve.id]
    :open-holders {work-board "on" outside-jamb "on"}
    :answers {"what did the wood fix" use-answer
              "where is the guide" (fn [world] (at-item world printed-guide))
              "where is the bench key" (fn [world] (at-item world key.id))
              "where is the short piece" (fn [world] (at-item world wedge))}
    :village village))

(when (= __name__ "__main__")
  (run-story-check FrameOffcuts
    {"make-holder" [["What did the wood fix?" "hold a guide out by the Seed House door"]
                    ["Where is the guide?" "with the long offcut"]
                    ["Where is the bench key?" "at Pear Row Frame Shop"]
                    ["Where is the short piece?" "with the long offcut"]]
     "make-brace" [["What did the wood fix?" "steady the Sieve Table"]
                   ["Where is the guide?" "Tari Okoro has"]
                   ["Where is the bench key?" "at Pear Row Frame Shop"]
                   ["Where is the short piece?" "at Sieve Table"]]}))
