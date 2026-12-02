"The Square in the Book. Ott's square works only as long as it stays on the page."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [at-item connected-story])
(import storylisps.village.checks.replay [run-story-check])

(setv village (Village)
      eva-bottle (village.fact "eva-piper-water-bottle")
      satchel (village.fact "eva-piper-satchel")
      puzzle (village.fact "ott-piper-puzzle-book")
      bottle (village.fact "ott-piper-water-bottle")
      bag (village.fact "ott-piper-cloth-bag")
      notebook (village.fact "ott-piper-notebook")
      dove (village.fact "gorsewell-dove")
      scoop (village.fact "gorsewell-dove-seed-scoop")
      mat (village.fact "gorsewell-29-gorse-way-doormat")
      square (village.fact "jemal-kade-square")
      eva (village.one satchel.id "owner")
      ott (village.one puzzle.id "owner")
      jemal (village.one square.id "owner")
      origin (village.one eva.id "home")
      home (village.one jemal.id "home")
      whitepath (village.one origin.id "street")
      gorse (village.one home.id "street")
      shelf "kade-feeding-shelf"
      perch "dove-quiet-perch"
      hook "kade-square-hook"
      table "kade-low-work-table"
      frame "four-loose-slats"
      brace "swing-diagonal"
      back "cardboard-back"
      rubbing "eva-fabric-rubbing"
      shapes "loose-puzzle-pieces")

(assert (= (dove.one "owner") jemal.id))
(assert (= (dove.one "home") home.id))
(assert (= (get dove.fields "species") "finch"))
(assert (= (scoop.one "used-with") dove.id))
(assert (= (get ott.fields "age") 5))
(assert (= (ott.one "parent") eva.id))
(assert (= (ott.one "home") origin.id))
(assert (= (get jemal.fields "role") "carpenter"))
(assert (= (get eva.fields "role") "weaver"))
(assert (in gorse.id (whitepath.targets "joins")))
(for [[item owner place slot use] [[eva-bottle eva origin "shelf" "drink"]
                                   [satchel eva origin "hook" "carry"] [puzzle ott origin "desk" "solve"]
                                   [bottle ott origin "shelf" "drink"] [bag ott origin "hook" "shop"]
                                   [notebook ott origin "desk" "record"] [scoop jemal home "shelf" "feed"]
                                   [mat home home "floor" "wipe"] [square jemal home "hook" "mark"]]]
  (assert (= (item.one "owner") owner.id))
  (assert (= (village.initial-placement item.id) #(place.id slot)))
  (assert (= (get item.fields "use") use)))

(defn frame-answer [world]
  (cond
    (and (= (.get world.positions brace) frame)
         (!= (.get world.positions back) frame))
      "The clip-in diagonal holds the frame square. Undo it and the frame can fold. It still has an open middle."
    (and (= (.get world.positions back) frame)
         (= (.get world.positions shapes) frame))
      "The stiff back holds all four corners square. Ott has a tray for the loose puzzle pieces."
    (in "lift-the-frame" world.story)
      "Nothing braces the corners yet. The frame can lean to one side when you lift it."
    True "The four sides fit the outline in the book."))

(defn bird-answer [world]
  (if (and (= (.get world.positions dove.id) perch)
           (= (.get world.positions scoop.id) shelf)
           (= (.get world.positions mat.id) home.id))
    "Dove is at its quiet perch. Jemal used its seed scoop and put it back. The doorway is clear."
    "Jemal hasn't finished setting up yet."))

(setv SquareInTheBook
  (connected-story
    "The Square in the Book" origin.id
    "You're Ott Piper. There's a square puzzle in your book with a red line along the outside. You can lay four equal strips along it without leaving any red out. Eva wants a frame to hold over a piece of cloth when she shows you the weave. You tell her you've already worked out how to make it."
    "Find out why the real square slips and give it a way to hold its shape."
    {"make-the-folding-frame" #("a-square-you-can-open" "Eva holds the frame over her cloth. Where the diagonal crosses, you can see a stripe through one half and a little row of dots through the other. You undo the clip, fold the frame, then open it and fit the strip again.")
     "make-the-puzzle-tray" #("a-square-that-keeps-the-pieces" "You lift one corner. The puzzle pieces slide together, but none of them drop through. “That's a different puzzle,” you tell Eva. You put the first piece back the wrong way round so she'll have a turn.")}
    #((Beat "pack-the-puzzle" "pack-for-jemal" bag.id
        "You put the puzzle book and your notebook in your cloth bag. Your water bottle goes upright beside them. Eva takes a drink from hers before packing her satchel with a drawing of the weave and a spare piece of stiff card. “Jemal will have a flat place for us to try it.” She comes over to Gorse Way with you."
        "Ott packed his books and bottle, and Eva brought her bottle and materials in her satchel."
        :reveal #(#(bag.id "pack") #(puzzle.id bag.id) #(notebook.id bag.id) #(bottle.id bag.id)
                   #(satchel.id eva.id) #(eva-bottle.id satchel.id) #(rubbing satchel.id) #(back satchel.id)
                   #(eva.id home.id))
        :pattern "pack ?thing for jemal")
      (Beat "get-the-table-ready" "ask-for-a-flat-place" jemal.id
        "You scrub both shoes over the mat at number 29. Jemal offers the low table when he's finished giving Dove its seed. He takes the scoop to the finch's dish and puts it back on the shelf. Dove settles high up as Jemal slides the table farther away from the cage."
        "Jemal fed his finch with its own scoop and set the work away from it."
        :after #("pack-the-puzzle") :carry #(bag.id)
        :reveal #(#(dove.id perch) #(scoop.id shelf)) :pattern "ask ?thing for a place to lay out the square")
      (Beat "copy-the-book" "set-out-the-four-sides" jemal.id
        "You take a drink and put your bottle back before opening the book. Jemal puts four light strips over the outside line. He pins their corners loosely so they can turn. You fetch his square from the hook when he asks, and he sets its short side against a corner. Both edges touch."
        "Ott laid out the book's square in strips, and Jemal verified a right angle with his square."
        :after #("get-the-table-ready") :carry #(bag.id)
        :reveal #(#(frame table) #(puzzle.id table) #(square.id table)) :pattern "make the outline with ?thing")
      (Beat "lift-the-frame" "pick-up-a-corner" frame
        "When you pick the frame up by one corner, the other side swings in. It still has four sides the same length. Jemal holds his square against the corner again. This time you can see a little wedge of daylight. You draw the two shapes in your notebook. “Can you fix it without making the sides different?”"
        "Ott recorded the difference between an unbraced frame and the flat book outline."
        :after #("copy-the-book") :carry #(bag.id)
        :reveal #(#(notebook.id table)) :pattern "lift one corner of ?thing")
      (Beat "offer-the-two-fixes" "ask-how-to-hold-the-shape" eva.id
        "Eva takes her weave drawing and card out of her satchel. She sets the card across all four corners. Jemal puts a thin strip across the middle, from one corner to the opposite one. “Either fixes the corners,” he says. Eva lifts the card away. “This blocks the cloth. It would make a fine back for your puzzle pieces, though.”"
        "Eva and Jemal showed how a diagonal or a solid back could stop the frame swinging."
        :after #("lift-the-frame")
        :reveal #(#(back table) #(brace table) #(rubbing table)) :pattern "ask ?thing how to keep the corners still")
      (Beat "make-the-folding-frame" "fit-the-diagonal" jemal.id
        "“Leave the middle open.” Jemal helps you clip the extra strip on the two opposite corners. You lift the frame again. It stops shifting. You can see Eva's drawing through it, and Jemal shows you how to undo just one end so the four sides can fold up for the walk home."
        "Ott and Jemal braced the open frame with a removable diagonal and tested it again."
        :after #("offer-the-two-fixes") :group "square-fix"
        :reveal #(#(brace frame) #(square.id hook))
        :pattern "ask ?thing to fit the diagonal")
      (Beat "make-the-puzzle-tray" "fit-the-solid-back" jemal.id
        "“Can I keep the bits that fall out of my book in it?” Jemal helps you fasten the stiff card under all four sides. You lift a corner. This time the lines stay square, and you can tip the loose shapes from the book onto the back without losing one. Eva moves her drawing out from underneath so you can use the tray."
        "Ott and Jemal attached a stiff back, tested it square, and put the loose puzzle pieces in the tray."
        :after #("offer-the-two-fixes") :group "square-fix"
        :reveal #(#(back frame) #(shapes frame) #(square.id hook))
        :pattern "ask ?thing to make a square puzzle tray"))
    :rooms [origin.id whitepath.id gorse.id home.id]
    :cast {eva.id origin.id jemal.id home.id dove.id home.id}
    :props {eva-bottle.id None satchel.id None puzzle.id None bottle.id None bag.id None notebook.id None
            scoop.id shelf mat.id None square.id hook shelf home.id perch home.id hook home.id table home.id
            frame None brace None back None rubbing None shapes None}
    :local {shelf (Entity "feature" "the seed shelf" #("shelf") "The scoop hangs beside the seed jar.")
            perch (Entity "feature" "Dove's high perch" #("perch") "Dove can sit above the quiet side of the room.")
            hook (Entity "feature" "the square hook" #("hook") "Jemal keeps his right-angle tool here.")
            table (Entity "feature" "the low table" #("table") "There is enough room to open a book and work beside it.")
            frame (Entity "feature" "the four-strip frame" #("frame") "Four equal strips meet at joints that can turn.")
            brace (Entity "item" "the clip-in diagonal" #("diagonal") "It reaches from one corner to the opposite one.")
            back (Entity "item" "the stiff card" #("card") "It fits the four sides while they are square.")
            rubbing (Entity "item" "Eva's weave drawing" #("drawing") "A stripe runs past a row of small dots.")
            shapes (Entity "item" "the loose puzzle pieces" #("pieces") "They can fall out of Ott's book.")}
    :open-holders {shelf "on" perch "on" hook "on" table "on" frame "in" bag.id "in" satchel.id "in"}
    :fixtures [eva-bottle.id satchel.id puzzle.id bottle.id bag.id notebook.id scoop.id mat.id square.id
               brace back rubbing shapes]
    :details {home.id "Jemal has cleared a low worktable for you at 29 Gorse Way."}
    :answers {"what holds the frame square" frame-answer
              "is dove settled" bird-answer
              "where is ott's water bottle" (fn [world] (at-item world bottle.id))
              "where is jemal's square" (fn [world] (at-item world square.id))}
    :village village))

(when (= __name__ "__main__")
  (run-story-check SquareInTheBook
    {"make-the-folding-frame" [["What holds the frame square?" "The clip-in diagonal holds the frame square"]
                               ["Is Dove settled?" "Jemal used its seed scoop"]
                               ["Where is Ott's water bottle?" "in Ott's cloth bag"]
                               ["Where is Jemal's square?" "on the square hook"]]
     "make-the-puzzle-tray" [["What holds the frame square?" "The stiff back holds all four corners"]
                             ["Is Dove settled?" "The doorway is clear"]
                             ["Where is Ott's water bottle?" "in Ott's cloth bag"]
                             ["Where is Jemal's square?" "on the square hook"]]}))
