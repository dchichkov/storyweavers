"The Dough Card Puzzle, a household riddle Ewan makes from a baker's tool."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [at-item connected-story])
(import storylisps.village.checks.replay [run-story-check])

(setv village (Village)
      ewan (village.fact "ewan-knox")
      beth (village.fact "beth-knox")
      miles (village.fact "miles-knox")
      home (village.one ewan.id "home")
      hill (village.one home.id "street")
      print-room (village.fact "cress-print-room")
      fern (village.one print-room.id "street")
      ruler (village.fact "beth-knox-pocket-ruler")
      beth-pencil (village.fact "beth-knox-pencil")
      notebook (village.fact "beth-knox-notebook")
      tin (village.fact "beth-knox-pocket-tin")
      scraper (village.fact "miles-knox-dough-card")
      keys (village.fact "miles-knox-key-ring")
      miles-pencil (village.fact "miles-knox-pencil")
      gloves (village.fact "miles-knox-gloves")
      puzzles (village.fact "ewan-knox-puzzle-book")
      satchel (village.fact "ewan-knox-satchel")
      table "knox-kitchen-table"
      bowl "knox-mixing-bowl"
      rail "knox-bowl-side-rail"
      ledge "cress-print-public-ledge"
      outline "scraper-outline-sheet")

(assert (= #{beth.id miles.id} (set (ewan.targets "parent"))))
(assert (= home.id (beth.one "home") (miles.one "home")))
(assert (= "baker" (get miles.fields "role")))
(assert (print-room.allowed? "manage" miles.id))
(assert (in fern.id (hill.targets "joins")))
(for [[owner thing slot] [[beth ruler "hook"] [beth beth-pencil "desk"] [beth notebook "desk"] [beth tin "shelf"]
                          [miles scraper "hook"] [miles keys "hook"] [miles miles-pencil "desk"] [miles gloves "hook"]
                          [ewan puzzles "desk"] [ewan satchel "hook"]]]
  (assert (= owner.id (thing.one "owner")))
  (assert (= (village.initial-placement thing.id) #(home.id slot)))
  (assert (thing.allowed? "shift" owner.id)))
(assert (= "scrape" (get scraper.fields "use")))

(defn puzzle-answer [world]
  (cond
    (= (.get world.positions outline) ledge)
      "The print-room ledge has a lift-the-flap puzzle about the curved corner. The dough card stayed in the Knox kitchen."
    (= (.get world.positions outline) tin.id)
      "The drawing is in Beth's tin for the next time Ewan helps with the bowl. Miles left the dough card by the bowl."
    True "Ewan is working out why the dough card has two different edges."))

(setv DoughCardPuzzle
  (connected-story
    "The Dough Card Puzzle" home.id
    "You are Ewan Knox at 27 Bracken Hill. In your puzzle book there is a game where you work out which of four shapes passes through a hole. At breakfast you notice your father's dough card on its hook. It has a straight bottom and one worn, curved corner. You reckon the card is a clue to something it fits. When you tell Beth, she puts her toast down."
    "Work out why Miles needs the curved corner. Make a puzzle to share or a drawing for the next time you help in the kitchen."
    {"post-outline" #("the-corner-on-fern-road" "A visitor turns the flap, then makes the curved shape in the air with one hand. You can tell they pictured the bowl before they saw the word.")
     "keep-kitchen-drawing" #("the-corner-in-the-bowl" "Tomorrow's dough can wait. Miles holds the bowl still while you make one more pass and hear the edge turn quiet against the curve.")}
    #((Beat "opened-shapes" "read-shapes" puzzles.id
         "You mark the page with your finger. Each shape in the puzzle fits one way if you hold it flat. The dough card has a corner that would leave extra room in every hole you've drawn. You take the puzzle book to the kitchen so you can measure what you actually saw."
         "Ewan brought his puzzle book to the table and questioned the fit."
         :reveal #(#(puzzles.id table)) :pattern "read the shape problem in ?thing")
      (Beat "measured-card" "measure-corner" beth.id
         "Beth takes down her ruler. Miles says they can use the clean card for a minute. Beth lets the ruler run along the straight edge, sketches the curve in her notebook with her pencil, then tears off a clean sheet and traces the outline. Her tin holds the curling paper flat. “Now you have one question about what it fits,” she says. “Have you asked what it does?”"
         "Beth drew the mismatched edges with her ruler, pencil and notebook. Her tin is holding the draft flat."
         :after #("opened-shapes")
         :reveal #(#(ruler.id table) #(beth-pencil.id table) #(notebook.id table) #(tin.id table)
                   #(scraper.id table) #(outline table))
         :pattern "measure the missing corner with ?thing")
      (Beat "asked-baker" "ask-card-use" miles.id
         "Miles comes in with his gloves and the keys he used to unlock the back door. He hangs both back up. “It hasn't lost a corner,” he says. “The straight side clears the board. Turn that round edge toward the inside of the bowl and it can follow the sweep.” He picks up his pencil and puts an arrow on your outline, then sets it back by his notes."
         "Miles explained which edge clears the board and used his pencil to mark which edge follows the bowl."
         :after #("measured-card")
         :reveal #(#(miles-pencil.id table) #(keys.id home.id) #(gloves.id home.id))
         :pattern "ask ?thing what the edge does")
      (Beat "tested-curve" "try-card" bowl
         "Miles holds the bowl while you try the straight edge against the bottom. It leaves a little crescent at the turn. When you use the corner it follows the wall. Beth runs a finger along the pencil arrow. “You could keep that by the bowl till you're doing it without help. Or draw a flap over the answer and let someone else make the guess.”"
         "Ewan tested both edges at the bowl. The curve follows the side where the straight edge leaves a crescent."
         :after #("asked-baker")
         :reveal #(#(scraper.id miles.id) #(ruler.id home.id) #(beth-pencil.id home.id) #(miles-pencil.id home.id))
         :pattern "try both edges at ?thing")
      (Beat "packed-flap" "prepare-public" beth.id
         "You fold the outline over so the arrow and bowl are on the inside. Beth writes “Which edge would you use?” above the drawing. Miles says you can clip it on his public ledge at Cress Print Room. He keeps his card and goes to open the workshop. You put the folded puzzle and your puzzle book into your satchel."
         "Ewan made a public riddle and packed it. The dough card went back on its kitchen hook."
         :after #("tested-curve") :group "drawing-use"
         :reveal #(#(scraper.id home.id) #(notebook.id home.id) #(tin.id home.id) #(satchel.id "pack")
                   #(outline satchel.id) #(puzzles.id satchel.id) #(miles.id fern.id) #(keys.id miles.id) #(gloves.id miles.id))
         :pattern "ask ?thing to make a puzzle flap")
      (Beat "post-outline" "hang-puzzle" ledge
         "Miles shows you the clip on the outside ledge. You take the drawing from your satchel and make sure both edges are visible before the flap opens. Inside it, the small arrow ends on the curved wall of the bowl. Your puzzle book stays in the bag. It takes a while before somebody stops and makes their guess."
         "Visitors can try the scraper puzzle from the print-room ledge. Ewan kept his book in his satchel."
         :after #("packed-flap") :carry #(satchel.id)
         :reveal #(#(outline ledge)) :pattern "clip the puzzle to ?thing")
      (Beat "kept-bowl-drawing" "prepare-private" beth.id
         "You ask Beth to leave the drawing open with the arrow showing. You fold it only enough to fit it into her tin and shut the lid. “I'll leave that where you can pick it up again,” she says. She slips her notebook back onto her desk while you clear the book away."
         "The outline is in Beth's tin for kitchen practice. Her notebook and Ewan's book are put away."
         :after #("tested-curve") :group "drawing-use"
         :reveal #(#(outline tin.id) #(tin.id rail) #(notebook.id home.id) #(puzzles.id home.id))
         :pattern "ask ?thing to keep the bowl drawing")
      (Beat "keep-kitchen-drawing" "clear-dough-bowl" miles.id
         "Miles keeps the bowl steady while you turn the curved edge against it and bring the last crescent together. This time you can hear the little drag stop at the turn. When you hand the card back, he rinses it and leaves it at the rail by the tin, where you can reach both when the bowl comes out again."
         "Miles moved his dough card beside the practice drawing after Ewan tried the two edges."
         :after #("kept-bowl-drawing") :reveal #(#(scraper.id rail))
         :pattern "clear the bowl with ?thing"))
    :rooms [home.id hill.id fern.id print-room.id]
    :cast {beth.id home.id miles.id home.id}
    :props {ruler.id None beth-pencil.id None notebook.id None tin.id None scraper.id None keys.id None
            miles-pencil.id None gloves.id None puzzles.id None satchel.id None table home.id bowl home.id rail home.id
            ledge fern.id outline None}
    :local {table (Entity "feature" "the kitchen table" #("table") "There is room for the book, bowl and a piece of drawing paper.")
            bowl (Entity "feature" "the mixing bowl" #("bowl") "The bottom edge turns up in a continuous curve.")
            rail (Entity "feature" "the bowl-side rail" #("rail") "A place to keep clean things within reach of the bowl.")
            ledge (Entity "feature" "the Print Room's outside ledge" #("ledge") "Miles clips puzzles and proofs out here for visitors.")
            outline (Entity "item" "the outline of the dough card" #("outline") "One straight edge and one curved corner, drawn with arrows.")}
    :aliases {beth.id #("beth") miles.id #("miles")}
    :fixtures [ruler.id beth-pencil.id notebook.id tin.id scraper.id keys.id miles-pencil.id gloves.id puzzles.id satchel.id]
    :closed [print-room.id]
    :open-holders {table "on" rail "on" ledge "on" tin.id "in" satchel.id "in"}
    :answers {"where is the dough card puzzle" puzzle-answer
              "where is the outline" (fn [world] (at-item world outline))
              "where is the dough card" (fn [world] (at-item world scraper.id))
              "where is the puzzle book" (fn [world] (at-item world puzzles.id))}
    :village village))

(when (= __name__ "__main__")
  (run-story-check DoughCardPuzzle
    {"post-outline" [["Where is the dough card puzzle?" "print-room ledge has a lift-the-flap puzzle"]
                     ["Where is the outline?" "on the Print Room's outside ledge"]
                     ["Where is the dough card?" "at 27 Bracken Hill"]
                     ["Where is the puzzle book?" "in Ewan's satchel"]]
     "keep-kitchen-drawing" [["Where is the dough card puzzle?" "drawing is in Beth's tin"]
                             ["Where is the outline?" "in Beth's pocket tin"]
                             ["Where is the dough card?" "on the bowl-side rail"]
                             ["Where is the puzzle book?" "at 27 Bracken Hill"]]}))
