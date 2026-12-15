"Two errands and one trip from Northmere Lane."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      scoop (v.fact "northmere-greenhouse-potting-tray-sorting-scoop")
      greenhouse (v.fact "northmere-greenhouse")
      potting (v.fact "northmere-greenhouse-potting-tray")
      lane (v.fact "northmere-lane")
      turn (v.fact "mirror-turn")
      pavel (v.fact "pavel-cruz")
      celia (v.fact "celia-cruz")
      table "deadline-outside-table"
      dish "deadline-seed-dish"
      seeds "deadline-first-stop-seeds"
      pouch "deadline-seed-pouch"
      paper "deadline-route-sheet")

(assert (and (= (scoop.one "owner") greenhouse.id)
             (= (scoop.one "kept-at") potting.id)))
(assert (and (= (scoop.attribute "base") "wood")
             (= (get scoop.fields "use") "sort")
             (scoop.allowed? "shift" pavel.id)))
(assert (and (= (get greenhouse.fields "access") "staff")
             (= (get potting.fields "access") "staff")))
(assert (and (= (lane.attribute "access") "open")
             (in turn.id (lane.targets "joins"))))
(assert (and (= (get pavel.fields "pronouns") "he")
             (= (get celia.fields "pronouns") "she")))

(setv entry-room lane.id
      anchor-facts #("northmere-greenhouse-potting-tray-sorting-scoop"
                     "northmere-greenhouse" "northmere-greenhouse-potting-tray"
                     "northmere-lane" "mirror-turn" "pavel-cruz" "celia-cruz"))

(defn paper-place [w] (at-item w paper))
(defn seed-place [w] (at-item w seeds True))
(defn pouch-place [w] (at-item w pouch))
(defn scoop-place [w] (at-item w scoop.id))
(defn celia-place [w] (at-item w celia.id))

(defn paper-history [w]
  (+ (cond
       (in "rescue-paper" w.story)
       "Pavel thought the sheet would stay flat, but the breeze carried it onto the paving. You and Pavel got it back onto the table. "
       (in "paper-test" w.story)
       "Pavel thought the sheet would stay flat, but the breeze carried it onto the paving. "
       (in "steady-paper" w.story)
       "You and Pavel got the sheet off the paving. "
       True
       "The sheet has slipped onto the paving. ")
     (paper-place w)))

(defn sorting-state [w]
  (cond
    (in "sort-seeds" w.story)
    (+ "Pavel sorted the first stop seeds with the scoop. " (seed-place w))
    (in "choose-seeds" w.story)
    (+ "The seeds have been chosen, but Pavel has not sorted them yet. " (seed-place w))
    True
    (+ "The seeds have not been sorted. " (seed-place w))))

(defn time-state [w]
  (cond
    (in "seed-end" w.story)
    "Celia has the sorted seeds for her first stop. The route sheet was left for later."
    (in "paper-end" w.story)
    "Celia has her route sheet for the first stop. The seeds were left unsorted for later."
    (in "deliver-seeds" w.story)
    "Celia has the pouch. The route sheet must wait."
    (in "deliver-paper" w.story)
    "Celia has the route sheet. The seeds must wait."
    (in "choose-seeds" w.story)
    "The seeds were chosen for Celia's first stop. The route sheet must wait."
    (in "choose-paper" w.story)
    "The route sheet was chosen for Celia's first stop. The seeds must wait."
    (in "weigh-time" w.story)
    "There is time to prepare one errand for Celia's first stop. The choice is still open."
    (in "set-time" w.story)
    "Celia is waiting at the turn. There is time to prepare one errand for her first stop."
    True
    "Celia is still on the lane. The two errands need a time to meet her."))

(setv story-type
 (connected-story
  "Pavel's Seeds at the Turn"
  lane.id
  "A sheet of paper slides across Northmere Lane and catches against Pavel's boot. Celia reaches for it, but a breeze lifts one corner. Beside the greenhouse, a dish of mixed seeds waits on a small outside table. Celia is about to drive to her first stop. Pavel wants the sorted seeds sent with her; Celia wants the sheet with her route on it."
  "Help Pavel and Celia decide which errand can be ready for the first stop, then bring it to Celia at Mirror Turn."
  {"seed-end" #("seeds-for-first-stop" "Celia leaves with the sorted seeds. The route sheet remains on the outside table for later.")
   "paper-end" #("route-for-first-stop" "Celia leaves with the route sheet. The mixed seeds remain in the dish for later.")}
  #(
    (Beat "steady-paper" "steady-paper" pavel.id
      "You catch the sheet against Pavel's boot before the breeze can lift it again. Pavel bends and helps you set it on the outside table, under his hand. The paper smells a little of pencil and rain. Celia points to a line of turns on it. ‘That's the way I meant to go,’ she says, watching the loose corner."
      "The route sheet is on the outside table."
      :reveal #(#(paper table))
      :pattern "steady the paper with ?thing")

    (Beat "set-time" "set-time" celia.id
      "Celia checks the time and looks toward Mirror Turn. ‘I'll bring the van round there and wait for you. I have to leave for the first stop when the clock sounds.’ She looks from the dish to the sheet. ‘There isn't time to prepare both before then.’ She walks toward the turn, leaving Pavel's hand on the paper."
      "Celia went to wait at Mirror Turn."
      :after #("steady-paper")
      :reveal #(#(celia.id turn.id))
      :pattern "settle the time with ?thing")

    (Beat "fetch-scoop" "fetch-scoop" pavel.id
      "Pavel looks into the dish. Two sizes of seed have mixed together. ‘I need the small scoop from the potting tray,’ he says. He goes inside the greenhouse and returns with the gray wooden scoop from its shelf, holding it by the firm grip. Its rounded edge fits neatly into the dish. He keeps it in his hand while he considers the work."
      "Pavel brought the sorting scoop outside."
      :after #("set-time")
      :reveal #(#(scoop.id pavel.id))
      :pattern "ask ?thing for the sorting scoop")

    (Beat "paper-test" "paper-test" pavel.id
      "Pavel lifts his hand from the sheet. ‘It's flat now. I think it'll stay.’ For a moment it does. Then the breeze gets under an edge, and the sheet slides off the table onto the paving. Pavel makes a small sound and catches the dish before it follows. ‘I was wrong about the paper,’ he says. ‘Could you help me again?’"
      "Pavel's test left the route sheet on the paving."
      :after #("fetch-scoop")
      :reveal #(#(paper lane.id))
      :pattern "test the breeze with ?thing")

    (Beat "rescue-paper" "rescue-paper" pavel.id
      "You reach the sheet before it reaches the curb. Pavel holds the dish and scoop clear while you lift the paper by a clean corner. Together you set it back on the table, and he rests his free hand on it. The pencil lines are still readable. ‘Next time,’ he says, ‘I won't ask the breeze what it plans to do.’"
      "The route sheet is back on the outside table."
      :after #("paper-test")
      :reveal #(#(paper table))
      :pattern "rescue the sheet with ?thing")

    (Beat "weigh-time" "weigh-time" pavel.id
      "Pavel shows you the two sizes of seed. He can sort them into the pouch for Celia's first stop, but it will take the time needed to fold her route sheet so it will travel without blowing open. Celia can ask for directions if the sheet waits. The seeds can wait in their dish. Pavel lets you decide which errand to prepare."
      "Pavel offered the visitor the choice between the two errands."
      :after #("rescue-paper")
      :pattern "weigh the two errands with ?thing")

    (Beat "choose-seeds" "choose-seeds" pavel.id
      "You choose the seeds. Pavel nods and tips the dish so you can see the smaller ones among the larger. ‘Celia can still make her stop without them,’ he says, ‘but I wanted her to have these today.’ He keeps his hand on the route sheet for a moment longer. Nothing has been moved or sorted by the choice."
      "The visitor chose to prepare the seeds first."
      :after #("weigh-time") :group "first-errand"
      :pattern "choose the seeds with ?thing")

    (Beat "sort-seeds" "sort-seeds" pavel.id
      "Pavel takes the little wooden scoop in his right hand. You turn the dish as he separates the two sizes, working along the rounded edge. He tips the seeds for the first stop into the waiting pouch and leaves the others in the dish. The scoop makes a soft sound against the dish. ‘That would have taken me longer alone,’ he says."
      "Pavel sorted the seeds for the first stop into the pouch."
      :after #("choose-seeds")
      :reveal #(#(seeds pouch))
      :pattern "sort seeds with ?thing")

    (Beat "close-pouch" "close-pouch" pavel.id
      "Pavel brings the sides of the pouch together and ties its cord. You hold the knot while he pulls the ends even. He gives the pouch a gentle turn; nothing falls out. ‘That's the one for Celia,’ he says. The route sheet is still on the table, with Pavel's hand ready to keep it from lifting again."
      "Pavel closed the pouch of sorted seeds."
      :after #("sort-seeds")
      :pattern "tie the seed pouch with ?thing")

    (Beat "collect-pouch" "collect-pouch" pavel.id
      "You take the tied pouch from the table for the short walk to Mirror Turn. Pavel keeps the scoop and stays beside the route sheet. The seeds make a faint, dry sound as you settle the pouch in your pack. ‘Tell Celia I can bring her sheet later,’ he says. He presses its corner down as another little breeze passes."
      "The visitor carries the pouch of sorted seeds."
      :after #("close-pouch")
      :reveal #(#(pouch "pack"))
      :pattern "collect the seed pouch with ?thing")

    (Beat "deliver-seeds" "deliver-seeds" celia.id
      "Celia is waiting at the turn. You hand her the tied pouch, and she feels the seeds shift inside. ‘Pavel got them apart, then.’ She holds the pouch rather than opening it in the breeze. You tell her the route sheet is still with Pavel. She nods; she knows where to ask for directions at the first stop."
      "Celia received the pouch of sorted seeds."
      :after #("collect-pouch") :carry #(pouch)
      :reveal #(#(pouch celia.id))
      :pattern "deliver the seeds to ?thing")

    (Beat "seed-end" "seed-end" celia.id
      "The clock sounds as Celia gets ready to leave. She holds the pouch up to the light, then puts it beside her for the trip. The route sheet can stay with Pavel until later; she will ask for the turn she needs. ‘The seeds have a better seat than I do,’ she says quietly, and gives you a quick smile."
      "Celia set off with the seeds and without the route sheet."
      :after #("deliver-seeds")
      :pattern "send the seeds with ?thing")

    (Beat "choose-paper" "choose-paper" pavel.id
      "You choose Celia's route sheet. Pavel looks at the mixed seeds, then at the pencil lines. ‘All right. The seeds can stay here until I have time to sort them.’ He keeps his hand on the sheet while you consider the fold. The seeds are still in the dish, and the paper is still on the table; the choice itself has moved neither."
      "The visitor chose to prepare the route sheet first."
      :after #("weigh-time") :group "first-errand"
      :pattern "choose the route with ?thing")

    (Beat "fold-paper" "fold-paper" pavel.id
      "You hold one edge of the route sheet while Pavel folds the other over it. The pencil lines stay inside, away from the breeze. He makes a firm crease with the side of his hand and tucks the loose corner in. ‘That should travel better than a flat sheet,’ he says. The folded paper rests on the table beside the dish."
      "The route sheet was folded for the trip."
      :after #("choose-paper")
      :pattern "fold the route with ?thing")

    (Beat "collect-paper" "collect-paper" pavel.id
      "You lift the folded sheet from the table and put it in your pack. Pavel keeps hold of the scoop and draws the dish farther from the edge. The mixed seeds are still there; he has not started sorting them. ‘Celia likes to see the whole route before she starts to drive,’ he says. ‘I'm glad she'll have it for this stop.’"
      "The visitor carries the folded route sheet."
      :after #("fold-paper")
      :reveal #(#(paper "pack"))
      :pattern "collect the route sheet with ?thing")

    (Beat "deliver-paper" "deliver-paper" celia.id
      "Celia waits at Mirror Turn with a hand on the van door. You give her the folded sheet. She opens it just enough to see the first pencil line, then closes it against her palm. ‘Good. I wanted to see that turn before I started.’ You tell her the seeds are still mixed in Pavel's dish. She says he can send them later."
      "Celia received the folded route sheet."
      :after #("collect-paper") :carry #(paper)
      :reveal #(#(paper celia.id))
      :pattern "deliver the route to ?thing")

    (Beat "paper-end" "paper-end" celia.id
      "The clock sounds as Celia gets ready to leave. She puts the folded sheet beside her for the trip, where she can stop and read it. Pavel's mixed seeds will wait in their dish until he has time for them. Celia taps the fold and says quietly, ‘The paper knows where it's going, anyway.’ Her smile comes just before she closes the door."
      "Celia set off with the route sheet and without the seeds."
      :after #("deliver-paper")
      :pattern "send the route with ?thing")

    (Beat "scoop-detail" "scoop-detail" pavel.id
      "Pavel turns the scoop so you can see its oval shape. The gray finish is plain, and the round edge looks smooth where his thumb rests. ‘It's light enough for the little seeds,’ he says. ‘I brought it from the shelf at the potting tray. I'll wipe it before it goes back.’ He keeps the scoop in his own hand."
      "Pavel showed the visitor the sorting scoop."
      :after #("fetch-scoop")
      :pattern "ask ?thing about the scoop")

    (Beat "time-detail" "time-detail" celia.id
      "Celia taps the van door and listens for the clock. ‘I wanted both things for the first stop,’ she says, ‘but I can't wait on the turn all afternoon.’ The route sheet would save her asking the way, while the seeds are for Pavel's errand. She looks back along the lane. ‘I can come back for whatever has to wait.’"
      "Celia explained why the first stop matters to her."
      :after #("set-time")
      :pattern "ask ?thing about the first stop")

    (Beat "breeze-detail" "breeze-detail" pavel.id
      "Pavel looks at the paving where the sheet landed. ‘I thought a flat sheet would stay flat,’ he says. ‘I didn't see the air getting under that corner.’ He makes a small fold in the air with his fingers and smiles at his own guess. ‘You were quicker than I was when it slid away. I won't forget that corner.’"
      "Pavel remembered his mistaken guess about the breeze."
      :after #("rescue-paper")
      :pattern "ask ?thing about the breeze")

    (Beat "seed-detail" "seed-detail" pavel.id
      "Pavel holds his thumb and finger a little way apart. ‘The larger seeds are easy to see when the dish is turned toward the light. The small ones hide between them.’ He explains how the scoop's edge can separate the two sizes without tipping the whole dish. ‘It's slow work if I try to hurry,’ he adds, with a quick smile."
      "Pavel explained how he can separate the seeds."
      :after #("fetch-scoop")
      :pattern "ask ?thing about the seeds")
   )
  :rooms [lane.id turn.id greenhouse.id potting.id]
  :closed [greenhouse.id potting.id]
  :cast {pavel.id lane.id celia.id lane.id}
  :props {scoop.id potting.id
          table lane.id dish table seeds dish pouch table paper lane.id}
  :local {table (Entity "feature" "outside table" #("table")
                  "A small table beside the greenhouse, with room for a dish and a sheet of paper.")
          dish (Entity "feature" "seed dish" #("dish")
                 "A shallow dish with a broad edge.")
          seeds (Entity "feature" "first stop seeds" #("seeds")
                  "Small seeds for Pavel's errand.")
          pouch (Entity "item" "seed pouch" #("pouch")
                  "A small cloth pouch with a cord.")
          paper (Entity "item" "route sheet" #("sheet" "paper")
                  "A sheet with Celia's route in pencil.")}
  :fixtures [scoop.id table dish seeds pouch paper]
  :open-holders {table "on" dish "in" pouch "in"}
  :aliases {pavel.id #("pavel") celia.id #("celia")
            scoop.id #("scoop" "sorting scoop")}
  :answers {"where is the route sheet" paper-place
            "where are the seeds" seed-place
            "where is the seed pouch" pouch-place
            "where is the scoop" scoop-place
            "where is celia" celia-place
            "what happened to the paper" paper-history
            "are the seeds sorted" sorting-state
            "what can wait" time-state}
  :village v))

(setv common
 #("steady the paper with pavel"
   "where is the route sheet"
   "where is celia"
   "settle the time with celia"
   "where is celia"
   "where is the scoop"
   "ask pavel for the sorting scoop"
   "where is the scoop"
   "where is the route sheet"
   "test the breeze with pavel"
   "where is the route sheet"
   "what happened to the paper"
   "rescue the sheet with pavel"
   "where is the route sheet"
   "weigh the two errands with pavel"
   "what can wait"))

(setv walkthroughs
 {"seed-end"
  (+ common
     #("choose the seeds with pavel"
       "what can wait"
       "where are the seeds"
       "sort seeds with pavel"
       "where are the seeds"
       "tie the seed pouch with pavel"
       "where is the seed pouch"
       "collect the seed pouch with pavel"
       "where is the seed pouch"
       "go to mirror turn"
       "where is the seed pouch"
       "deliver the seeds to celia"
       "where is the seed pouch"
       "what can wait"
       "where is the route sheet"
       "send the seeds with celia"))
  "paper-end"
  (+ common
     #("choose the route with pavel"
       "what can wait"
       "fold the route with pavel"
       "where is the route sheet"
       "collect the route sheet with pavel"
       "where is the route sheet"
       "go to mirror turn"
       "where is the route sheet"
       "deliver the route to celia"
       "where is the route sheet"
       "what can wait"
       "where are the seeds"
       "send the route with celia"))})

(setv optional-walkthroughs
 {"seed-end"
  (+ common
     #("ask pavel about the scoop"
       "ask pavel about the breeze"
       "ask pavel about the seeds"
       "choose the seeds with pavel"
       "where are the seeds"
       "sort seeds with pavel"
       "where are the seeds"
       "tie the seed pouch with pavel"
       "collect the seed pouch with pavel"
       "go to mirror turn"
       "ask celia about the first stop"
       "deliver the seeds to celia"
       "where is the seed pouch"
       "send the seeds with celia"))
  "paper-end"
  (+ common
     #("ask pavel about the scoop"
       "ask pavel about the breeze"
       "choose the route with pavel"
       "fold the route with pavel"
       "ask pavel about the seeds"
       "collect the route sheet with pavel"
       "go to mirror turn"
       "ask celia about the first stop"
       "deliver the route to celia"
       "where is the route sheet"
       "send the route with celia"))})
