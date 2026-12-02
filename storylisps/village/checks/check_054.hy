"The Two Packed Bags, a Dovecote puzzle to fit around supper."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [at-item connected-story])
(import storylisps.village.checks.replay [run-story-check])

(setv village (Village)
      notebook (village.fact "em-daw-notebook")
      tin (village.fact "em-daw-pocket-tin")
      puzzle (village.fact "ivo-daw-puzzle-book")
      i-hat (village.fact "ivo-daw-rain-hat")
      i-bottle (village.fact "ivo-daw-water-bottle")
      i-bag (village.fact "ivo-daw-satchel")
      beads (village.fact "alda-daw-tally-beads")
      a-bag (village.fact "alda-daw-satchel")
      a-hat (village.fact "alda-daw-rain-hat")
      a-bottle (village.fact "alda-daw-water-bottle")
      em (village.one notebook.id "owner")
      ivo (village.one puzzle.id "owner")
      alda (village.one beads.id "owner")
      house (village.one em.id "home")
      spinney (village.one house.id "street")
      row (village.fact "pear-tree-row")
      desk "daw-writing-desk" hook "daw-hall-hook" shelf "daw-hall-shelf"
      bench "daw-hall-bench" page "ivo-clue-sheet" agreement "family-time-slip")

(assert (= (get ivo.fields "age") 9))
(assert (= (get alda.fields "age") 1))
(assert (<= #{ivo.id alda.id} (set (em.targets "child"))))
(assert (= (ivo.one "sibling") alda.id))
(assert (= (get beads.fields "count") 3))
(for [[item owner slot use]
      [[notebook em "desk" "record"] [tin em "shelf" "keep"]
       [puzzle ivo "desk" "solve"] [i-hat ivo "hook" "wear"] [i-bottle ivo "shelf" "drink"] [i-bag ivo "hook" "carry"]
       [beads alda "hook" "count"] [a-bag alda "hook" "carry"] [a-hat alda "hook" "wear"] [a-bottle alda "shelf" "drink"]]]
  (assert (= owner.id (item.one "owner")))
  (assert (= (village.initial-placement item.id) #(house.id slot)))
  (assert (= use (get item.fields "use")))
  (assert (item.allowed? "shift" owner.id)))

(defn time-answer [world]
  (cond
    (= (.get world.positions agreement) desk) "Ivo gets ten minutes at the desk now. He can ask Em to try the clues after supper."
    (= (.get world.positions agreement) notebook.id) "The first ten minutes of the walk are for Ivo to try his clues with Em. Then they come straight home for supper."
    True "The family hasn't settled when Ivo gets his puzzle time."))

(defn clues-answer [world]
  (cond
    (= (.get world.positions page) desk) "Ivo has drafted three clues from memory. He circled the one about the curb so Em can check it after supper."
    (= (.get world.positions page) puzzle.id) "Em tried the clues in the street. Ivo changed the first clue from 'past the bend' to 'where the curb goes flat'."
    True "Ivo hasn't written the clues yet."))

(setv TwoPackedBags
  (connected-story "The Two Packed Bags" house.id
    "At 23 Church Spinney, Alda makes the noise she saves for the front door. Em knows it means she wants a turn outside before supper. You have to bring three hiding-place clues to school tomorrow. You told Sal yours would get her from Church Spinney to the pear tree without using its name. Last time you tried writing while Alda was up, she put a wet hand on the page and you had to start again."
    "As Ivo, agree on a stretch of puzzle time with Em and write three clues Sal can try."
    {"write-at-home" #("ten-quiet-minutes-at-home"
                        "Alda squeals when she passes the bottom stair again. This time the noise passes right through your thought. By the time Em calls you, you've drawn a blank line under each clue for Sal's guesses.")
     "test-the-clues" #("the-pear-tree-test"
                        "You fold the sheet into the puzzle book and zip it back inside your satchel before another drop can find it. Alda leans out over the buggy strap to see what is taking so long. “Your turn,” you say, and Em steers you all back towards the house.")}
    #((Beat "asked-for-time" "show-puzzle" em.id
        "You open your puzzle book to a page where you worked out what makes a fair clue. “I need time to write mine, and I need someone to tell me if they're any good.” Em stops halfway through filling out the supper list in their notebook. “Which part do you need me there for?” They tear off a blank strip so you can make a plan that won't get lost under the shopping."
        "Ivo asked Em to protect time for his puzzle and explained that it needs a reader."
        :pattern "show the puzzle plan to ?thing"
        :reveal #(#(agreement bench)))
      (Beat "set-out-bags" "set-out-bags" bench
        (+ "You stand your satchel open and fill your bottle. Em fills Alda's bottle and tucks it in her satchel, then puts both rain hats where they can see them. "
           "They slide three beads along Alda's tally string while showing you how they count out the little laps Alda likes in the hall. "
           "Then they shut the beads inside their pocket tin and put it back up high. “We could do her rounds in here while you start. Or we could all go out. Then your puzzle gets first turn on the walk.”")
        "The family prepared both bags and Em offered Ivo two ways to get protected puzzle time."
        :after #("asked-for-time") :pattern "set both bags on ?thing"
        :reveal #(#(i-bag.id bench) #(i-bottle.id bench) #(i-hat.id bench)
                   #(a-bag.id bench) #(a-hat.id bench) #(a-bottle.id a-bag.id) #(beads.id tin.id)))
      (Beat "write-at-home" "keep-desk-time" desk
        "“Ten minutes here,” you say. “And you can try the clues after supper. It takes me a while to get the first sentence right.” Em writes that down and puts the strip in front of you. They pack Alda's hat in her bag for later and start a winding game with her around the hall. You put your own hat back and bring your bottle to the desk. For the first clue you write about the bit where the curb goes flat, then circle it. You remember the wheels going quiet there, but you can't quite picture which side of the street it was."
        "Ivo kept ten minutes at his desk to draft and booked a separate trial with Em after supper."
        :after #("set-out-bags") :group "puzzle-time" :pattern "claim ten minutes at ?thing"
        :reveal #(#(agreement desk) #(page desk) #(i-hat.id hook) #(i-bottle.id desk) #(a-hat.id a-bag.id)))
      (Beat "pack-for-test" "bring-the-clues" i-bag.id
        "“Can I use the first ten minutes of the walk? You'll have to pretend to be Sal.” Em writes your turn on the strip and tucks it behind the notebook cover. You jot down three rough clues, starting with PAST THE BEND. Then you slide the sheet into the puzzle book and pack it beside your bottle. Your hat keeps catching on your ears. Em fixes Alda's hat and clips her satchel to the buggy. “For ten minutes I'll go where your clues send us,” they say. “Then straight home to supper.”"
        "Em gave the first ten minutes of the walk to Ivo's puzzle and agreed to be its first reader."
        :after #("set-out-bags") :group "puzzle-time" :pattern "pack the clue sheet in ?thing"
        :reveal #(#(agreement notebook.id) #(notebook.id em.id) #(page puzzle.id)
                   #(puzzle.id i-bag.id) #(i-bottle.id i-bag.id) #(i-hat.id "pack") #(i-bag.id "pack")
                   #(a-hat.id alda.id) #(a-bag.id em.id)))
      (Beat "test-the-clues" "read-clues" row.id
        "Em stops the buggy where Church Spinney bends. “Past the bend tells me both ways,” they say. “What would Sal be able to see?” You have to wait for a car to pass before you can see it yourself. One stretch of curb runs flat to the pavement. You spread the sheet on the cover of your puzzle book and change the first clue. Em reads it again and this time pushes the buggy right onto Pear Tree Row. From there the other two clues take you as far as the tree. “Leave Sal the last turn to work out,” they say. “That one she can see from here.”"
        "Ivo tested his directions with Em and revised the first clue using the flat curb."
        :after #("pack-for-test") :pattern "try the clues by ?thing"
        :reveal #(#(em.id row.id) #(alda.id row.id))))
    :rooms [house.id spinney.id row.id]
    :cast {em.id house.id alda.id house.id}
    :props {notebook.id desk tin.id shelf puzzle.id desk i-hat.id hook i-bottle.id shelf i-bag.id hook
            beads.id hook a-bag.id hook a-hat.id hook a-bottle.id shelf
            desk house.id hook house.id shelf house.id bench house.id page None agreement None}
    :local {desk (Entity "feature" "the writing desk" #("desk") "The desk is just round a corner from the hall, out of Alda's reach.")
            hook (Entity "feature" "the hall hook" #("hook") "Hats, satchels and a string of beads hang here.")
            shelf (Entity "feature" "the high shelf" #("shelf") "Em can reach both bottles and their pocket tin from the hall.")
            bench (Entity "feature" "the hall bench" #("bench") "The bench is wide enough to lay out both bags.")
            page (Entity "item" "the clue sheet" #("sheet") "Three lines for clues and room for guesses.")
            agreement (Entity "item" "the time slip" #("slip") "A strip of notebook paper for writing down whose turn it is.")}
    :fixtures [notebook.id tin.id puzzle.id i-hat.id i-bottle.id i-bag.id beads.id a-bag.id a-hat.id a-bottle.id page agreement]
    :open-holders {desk "on" hook "on" shelf "on" bench "on" i-bag.id "in" a-bag.id "in" notebook.id "in" puzzle.id "in"}
    :aliases {em.id #("Em") alda.id #("Alda")}
    :details {house.id "The buggy is by the door. Alda cranes her neck to see over its handles."
              spinney.id "Where Church Spinney runs uphill, the drops still hang from the hedges."
              row.id "From Pear Tree Row you can see where the curb flattens at the bend."}
    :answers {"when is ivo's puzzle time" time-answer
              "what happened to the clues" clues-answer
              "where is the puzzle book" (fn [world] (at-item world puzzle.id))
              "where is ivo's bottle" (fn [world] (at-item world i-bottle.id))
              "where is alda's hat" (fn [world] (at-item world a-hat.id))
              "where is alda's bottle" (fn [world] (at-item world a-bottle.id))
              "where are alda's beads" (fn [world]
                                        (if (= (.get world.positions beads.id) tin.id)
                                          "Em put them inside their pocket tin on the high shelf."
                                          (at-item world beads.id :plural True)))}
    :village village))

(when (= __name__ "__main__")
  (run-story-check TwoPackedBags
    {"write-at-home" [["When is Ivo's puzzle time?" "ten minutes at the desk now"]
                      ["What happened to the clues?" "three clues from memory"]
                      ["Where is the puzzle book?" "on the writing desk"]
                      ["Where is Ivo's bottle?" "on the writing desk"]
                      ["Where is Alda's hat?" "in Alda's satchel"]
                      ["Where is Alda's bottle?" "in Alda's satchel"]
                      ["Where are Alda's beads?" "inside their pocket tin on the high shelf"]]
     "test-the-clues" [["When is Ivo's puzzle time?" "first ten minutes of the walk"]
                       ["What happened to the clues?" "changed the first clue"]
                       ["Where is the puzzle book?" "in Ivo's satchel"]
                       ["Where is Ivo's bottle?" "in Ivo's satchel"]
                       ["Where is Alda's hat?" "Alda Daw has"]
                       ["Where is Alda's bottle?" "in Alda's satchel"]
                       ["Where are Alda's beads?" "inside their pocket tin on the high shelf"]]}))
