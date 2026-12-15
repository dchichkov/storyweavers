"Ray tests how a paper fold makes a wider base."
(import sys)
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item play-connected])
(setv village (Village) ray (village.fact "ray-soto") tom (village.fact "tom-soto") mina (village.fact "mina-soto")
      notebook (village.fact "ray-soto-notebook") drive (village.fact "maple-drive")
      table "ray-fold-table" paper "ray-fold-paper" base "ray-fold-base" card "ray-fold-card")
(assert (in tom.id (ray.targets "parent")))
(assert (in mina.id (ray.targets "parent")))
(assert (= (notebook.one "owner") ray.id))
(assert (notebook.allowed? "shift" ray.id))
(assert (= (get ray.fields "age") 9))
(setv entry-room drive.id anchor-facts #("ray-soto" "ray-soto-notebook" "tom-soto" "mina-soto" "maple-drive"))
(defn outcome [w]
 (cond (in "fold-finished" w.story) "Ray folded a paper foot so the card stands, leaving a crease in the paper."
       (in "lean-finished" w.story) "Ray left the paper flat and leaned the card against a support. The card needs that support to stand."
       True "Ray has not yet arranged the card to stand."))
(defn test-answer [w] (if (in "compared" w.story) "The flat card fell without support; a wider folded foot could hold a sample upright." "The two ways to stand the card have not yet been compared."))
(setv story-type
 (connected-story "The Foot of the Card" drive.id
  "Ray wants a small card to stand on a table outside his home on Maple Drive. A flat card falls over. His father Tom suggests a folded paper foot; Mina offers a little block to lean against. Ray wants to know which choice leaves the card useful when the table is cleared."
  "Try both supports and choose whether to crease the paper or keep it flat with a separate block."
  {"fold-finished" #("folded-foot" "The card stands on its own folded foot.") "lean-finished" #("leaning-card" "The flat card stands with a separate support.")}
  #((Beat "heard" "ask-card" ray.id
      "Ray tries to stand the flat card on its bottom edge. It falls. ‘I want people to see the picture without holding it,’ he says. Mina offers a small block from the table. Tom suggests folding the lower edge into a foot. Ray asks whether a fold would leave a line. ‘Yes,’ Tom says. ‘A block leaves the paper flat but needs its own place.’"
      "Ray wants a card to stand and knows a fold will leave a crease." :pattern "ask ?thing about the card")
    (Beat "ask-tom" "ask-fold" tom.id
      "Tom shows Ray a spare paper strip and folds a short section back. The bent part makes a wider base than the thin bottom edge. Ray asks whether the fold should go to the front or back. Tom suggests trying it behind the card first so the picture faces forward. They will test on spare paper before changing the actual card."
      "Tom offered a spare-paper test before creasing Ray's card." :after #("heard") :pattern "ask ?thing about a folded foot")
    (Beat "test-flat" "test-flat" paper
      "Ray stands a flat spare strip on its edge. It falls when he lets go. Mina puts the block behind it and it leans against the block. ‘That works while the block is here,’ Ray says. He lifts the block and the paper falls again. He keeps the block on the table for a fair comparison."
      "The flat strip needs the separate block to stay upright." :after #("ask-tom") :pattern "test the flat ?thing")
    (Beat "compared" "test-foot" paper
      "Ray folds the spare strip's bottom edge back and sets it down. The strip stands on its wider foot. Tom taps the table gently; it rocks but stays up. Mina asks if the fold can be removed without a mark. Ray opens it and sees the crease. ‘The foot travels with the paper, but the line stays,’ he says."
      "A folded foot supports the sample but leaves a crease." :after #("test-flat") :pattern "test the foot on ?thing")
    (Beat "ask-picture-detail" "ask-picture-detail" ray.id
      "Ray drew a tree on his card and wrote a few words on the back. He does not want the foot to hide either part. Mina offers to check the back while Ray looks at the front. Ray likes the idea of asking someone at each side of the table rather than guessing what the other side looks like."
      "Ray wants both picture and words visible." :after #("compared") :pattern "ask ?thing about the picture")
    (Beat "ask-crease-detail" "ask-crease-detail" tom.id
      "Tom opens the folded sample. The paper can be flattened again, but a line remains where it bent. Ray runs a finger along it. “So flat again is not quite the same as never folded.” Tom agrees. He will let Ray decide whether that change matters to this particular card."
      "A fold can be opened but leaves a visible crease." :after #("compared") :pattern "ask ?thing about the crease")
    (Beat "ask-block-detail" "ask-block-detail" mina.id
      "Mina says the block can be used for another task after the card comes down. It is heavy enough for the small card, but will take its own place on the table. Ray asks if the block belongs to the card forever. Mina says no; he may use it for this display and return it when the table is cleared."
      "The block is a temporary separate support." :after #("compared") :pattern "ask ?thing about the block")
    (Beat "ask-move-detail" "ask-move-detail" ray.id
      "Ray imagines taking the card to a neighbor. A folded foot would travel with it, though he might need to open the fold again on arrival. The block would need a separate hand or bag. He says that does not automatically make the fold better: he may want a completely flat card for a different use."
      "Ray compared carrying a folded foot with carrying a separate block." :after #("compared") :pattern "ask ?thing about carrying the card")
    (Beat "ask-edge-detail" "ask-edge-detail" tom.id
      "Tom asks Ray to find the blank part at the bottom before making any fold. The picture ends above it, but the words on the back come closer. Ray makes a light test mark on spare paper, not on the card. He will check both sides of the real card before changing it."
      "Ray will check both sides before folding the lower edge." :after #("compared") :pattern "ask ?thing about the lower edge")
    (Beat "ask-table-detail" "ask-table-detail" mina.id
      "Mina moves a cup away from the edge and clears room for the two tests. The group can walk past without touching the paper. Ray checks the view from a visitor’s side; Tom stays by the table so the sample does not blow away. The block and folded strip both remain available until Ray chooses."
      "The table is clear for a fair comparison and a visitor’s view." :after #("compared") :pattern "ask ?thing about the table")
    (Beat "ask-test-detail" "ask-test-detail" ray.id
      "Ray says he can make a crease in spare paper without changing the picture card. Tom adds that a small sample does not prove every size of card will balance the same way. The sample does show what kind of change a fold makes. Ray will check his actual card after choosing."
      "A spare test shows the fold without committing the actual card." :after #("compared") :pattern "ask ?thing why they test a spare")
    (Beat "ask-balance-detail" "ask-balance-detail" tom.id
      "Tom taps the table gently while the sample stands. A hard shake could knock over either arrangement and would not tell Ray much about an ordinary display. Ray notices the folded strip rocks a little. They describe that as “stood after a light tap,” not “can never fall.”"
      "The sample stood after a light tap, not every possible movement." :after #("compared") :pattern "ask ?thing about the gentle tap")
    (Beat "ask-words-detail" "ask-words-detail" mina.id
      "Mina reads the words on the back and points to the lowest line. Ray holds a finger below it to show where a possible foot would begin. “If the foot covers those words, I could make it shorter,” he says. Tom agrees they should check the actual fold before pressing it firmly."
      "The back words set a limit on where a foot can begin." :after #("compared") :pattern "ask ?thing about the back")
    (Beat "ask-owner-detail" "ask-owner-detail" ray.id
      "Ray says the drawing idea came from his own notebook, which he keeps at home. He brought a separate card for this display rather than tearing a page out. Mina asks whether she may read the notebook later. Ray says she can ask him then; today he wants to show the card."
      "Ray kept his notebook and chose a separate card for the display." :after #("compared") :pattern "ask ?thing about the notebook")
    (Beat "ask-stop-detail" "ask-stop-detail" tom.id
      "Tom says Ray can stop before folding or move the block before finishing. Once a fold is pressed, its crease is a real change; once the block is taken away, a flat card may fall. Ray asks the others to wait for his choice. They do, without treating either method as the only correct one."
      "Ray controls whether to make the lasting fold." :after #("compared") :pattern "ask ?thing about changing the plan")
    (Beat "ask-next-detail" "ask-next-detail" ray.id
      "Ray thinks someone making a paper sign or a bag might want to see how a wider fold stands. Mina says a drawing should show the flat start and the folded result, not merely an arrow with no explanation. Ray offers to make a separate guide if asked, keeping his own card for the display."
      "Ray can draw a separate guide for someone else without giving away his card." :after #("compared") :pattern "ask ?thing who else might use the idea")
    (Beat "hear-mina" "ask-choice" mina.id
      "Mina says a block can be moved and reused, but someone must remember it when the card moves. Tom says a folded foot travels with the card, but changes its paper. Ray looks at his picture. ‘I want to decide before I touch the bottom edge.’ Both adults agree to follow his choice."
      "Ray must choose a lasting fold or a separate support." :after #("compared") :pattern "ask ?thing about the two ways")
    (Beat "fold-choice" "choose-fold" ray.id
      "Ray chooses the folded foot. He places the card face up and marks the intended fold on the blank lower edge, away from his picture. Mina asks him to check that the foot will not cover the words on the back. He turns it over and finds the words stay clear. Tom waits for Ray to make the crease himself."
      "Ray chose a fold and checked that it would not cover the words." :after #("hear-mina") :group "method" :pattern "choose the fold with ?thing")
    (Beat "fold-test" "check-fold" ray.id
      "Ray folds along the mark and presses the crease. The card stands, but the foot is slightly uneven. He opens it, matches the ends, and presses it again. Mina checks the view from the other side of the table. The picture can be seen, and the card stands without the block. The crease is now a real change to Ray's paper."
      "Ray adjusted the foot and checked the picture from a visitor's side." :after #("fold-choice") :pattern "check the folded foot with ?thing")
    (Beat "fold-finished" "finish-fold" ray.id
      "Ray sets the card on its own foot. Tom lifts the block away; the card stays upright. Ray traces the visible crease on the back. ‘I can carry the foot with the card, but I cannot make the paper as flat as before.’ Mina agrees to leave room for it on the table. Ray keeps the block for someone else."
      "The card stands on its folded foot and the block is free." :after #("fold-test") :reveal #(#(card base)) :pattern "finish the fold with ?thing")
    (Beat "lean-choice" "choose-block" ray.id
      "Ray chooses to keep his card flat and use Mina's block. He places the block behind the card and checks that its edge does not cover the picture. The block takes extra table space and will have to travel separately if he moves the card. Mina agrees he can use it until the table is cleared."
      "Ray chose a separate block and kept the card flat." :after #("hear-mina") :group "method" :pattern "choose the block with ?thing")
    (Beat "lean-test" "check-block" mina.id
      "Mina moves the block a little farther back while Ray watches. The card slips, so they bring it close again. Tom asks Ray to lift the card and replace it once. He can set it against the block without bending it. They put the pair away from the table edge so neither will fall when someone passes."
      "Ray tested replacing the flat card against the separate block." :after #("lean-choice") :pattern "check the block with ?thing")
    (Beat "lean-finished" "finish-block" ray.id
      "Ray leaves the card leaning against the block. Its paper is still flat, but he must carry or find a support when he moves it. Mina makes room for both pieces on the table. Tom asks which choice he would make for a card that travels. Ray says he might fold that one, now that he knows what the crease costs."
      "The flat card stands against a block and needs a separate support." :after #("lean-test") :reveal #(#(card table)) :pattern "finish the block plan with ?thing"))
  :rooms [drive.id] :cast {ray.id drive.id tom.id drive.id mina.id drive.id}
  :props {table drive.id paper table base table card table}
  :local {table (Entity "feature" "the folding table" #("table") "A flat table outside Ray's home.") paper (Entity "item" "the spare paper" #("paper" "strip") "A strip for testing a fold.") base (Entity "feature" "the folded foot" #("foot") "A wide paper foot at the bottom of the card.") card (Entity "item" "Ray's picture card" #("card") "A card Ray wants to stand upright.")}
  :fixtures [table paper base card] :open-holders {table "on" base "on"} :aliases {ray.id #("ray") tom.id #("tom") mina.id #("mina")}
  :answers {"how does the card stand" outcome "what did the tests show" test-answer "where is the picture card" (fn [w] (at-item w card)) "where is the spare paper" (fn [w] (at-item w paper))} :village village))
(defclass RayFold [story-type]
 (setv entities (| story-type.entities {"ray-fold-guide" (Entity "item" "Ray's fold guide" #("fold guide" "guide") "Ray drew a flat strip and a folded foot, with an arrow between them.")})
       beats (+ story-type.beats #((Beat "make-guide" "make-guide" ray.id
         "Ray draws the flat strip, then the same strip with its lower edge folded back. He adds an arrow between them and gives you the separate guide. ‘You can show someone the idea without giving them my card,’ he says. Tom checks that the drawing shows the foot behind the picture. Ray keeps his own paper and offers the guide for another project."
         "Ray gave you a portable guide showing a folded foot." :after #("compared") :reveal #(#("ray-fold-guide" "pack")) :pattern "ask ?thing for a fold guide")))
       answers (| story-type.answers {"what is on ray's fold guide" (fn [w] (if (in "make-guide" w.story) "Ray drew a flat strip and a folded foot with an arrow between them." "Ray has not made a guide."))})))
(setv story-type RayFold)
(setv walkthroughs {"fold-finished" #("ask ray about the card" "ask tom about a folded foot" "test the flat paper" "test the foot on paper" "ask mina about the two ways" "choose the fold with ray" "check the folded foot with ray" "finish the fold with ray")
 "lean-finished" #("ask ray about the card" "ask tom about a folded foot" "test the flat paper" "test the foot on paper" "ask mina about the two ways" "choose the block with ray" "check the block with mina" "finish the block plan with ray")})
(setv optional-walkthroughs {"fold-finished" #("ask ray about the card" "ask tom about a folded foot" "test the flat paper" "test the foot on paper" "ask ray about the picture" "ask tom about the crease" "ask mina about the block" "ask ray about carrying the card" "ask tom about the lower edge" "ask mina about the table" "ask ray why they test a spare" "ask tom about the gentle tap" "ask mina about the back" "ask ray about the notebook" "ask tom about changing the plan" "ask ray who else might use the idea" "ask ray for a fold guide" "ask mina about the two ways" "choose the fold with ray" "check the folded foot with ray" "finish the fold with ray")})
(when (and (= __name__ "__main__") (in "--play" sys.argv)) (play-connected story-type))
