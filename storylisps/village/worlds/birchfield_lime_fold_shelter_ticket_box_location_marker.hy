"A folded sheet and a plain wooden marker make two small shows."
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      marker (v.fact "lime-fold-shelter-ticket-box-location-marker")
      shelter (v.fact "lime-fold-shelter")
      box (v.fact "lime-fold-shelter-ticket-box")
      road (v.fact "orchard-bank")
      anwar (v.fact "anwar-hess")
      naji (v.fact "naji-hess")
      mae (v.fact "mae-cole")
      sheet "lime-show-sheet"
      glimpse "lime-show-glimpse"
      board "lime-show-board"
      shelf "lime-show-shelf"
      counter "lime-show-counter"
      stand "lime-show-stand"
      pointer "lime-show-pointer")

(assert (and (= (marker.one "owner") shelter.id)
             (= (marker.one "kept-at") box.id)
             (= (get marker.fields "slot") "shelf")))
(assert (and (= (marker.attribute "base") "wood")
             (= (marker.attribute "face") "plain")
             (= (marker.attribute "back") "plain")
             (= (marker.attribute "mark") "none")))
(assert (and (marker.allowed? "shift" anwar.id)
             (marker.allowed? "lend" anwar.id)))
(assert (and (= (road.attribute "access") "open")
             (= (box.one "street") road.id)
             (= (shelter.one "street") road.id)))
(assert (and (= (get anwar.fields "pronouns") "he")
             (= (get naji.fields "pronouns") "he")
             (= (get mae.fields "pronouns") "she")
             (in anwar.id (naji.targets "parent"))
             (in anwar.id (shelter.targets "stewards"))))

(setv entry-room road.id
      anchor-facts #("lime-fold-shelter-ticket-box-location-marker"
                     "lime-fold-shelter" "lime-fold-shelter-ticket-box"
                     "orchard-bank" "anwar-hess" "naji-hess" "mae-cole"))

(defn sheet-place [w] (at-item w sheet))
(defn marker-place [w] (at-item w marker.id))
(defn pointer-place [w] (at-item w pointer))

(defn sheet-face [w]
  (cond
    (in "open-sheet" w.story)
      "Naji opened the sheet on the stand. The three blue dots face the audience."
    (in "place-fold" w.story)
      "The folded sheet is on the counter. Its plain outside faces up; the dots are inside."
    (in "fold-sheet" w.story)
      "Naji holds the folded sheet with its plain outside showing. The dots are inside."
    (in "lift-corner" w.story)
      "A lifted corner shows three blue dots in a line, close to the fold."
    True
      "The sheet rests on the board. Its corner is down, so the little line under it is hidden."))

(defn clue-state [w]
  (cond
    (in "fold-sheet" w.story)
      "The brief view under the corner has gone. The fold took that view away; the dots did not fall off."
    (in "lift-corner" w.story)
      "The corner is up. The line of three dots can be inspected now."
    True
      "The corner is down. Naji has not lifted it to show what is underneath."))

(defn show-choice [w]
  (cond
    (in "fold-finish" w.story)
      "The folded show is ready: the sheet is on the counter, plain side up, beside the pointer."
    (in "open-finish" w.story)
      "The open show is ready: the sheet and pointer are on the stand, with the dots showing."
    (in "place-fold" w.story)
      "Naji chose the folded show and placed the sheet on the counter."
    (in "open-sheet" w.story)
      "Naji chose the open show and placed the open sheet on the stand."
    (in "choose-fold" w.story)
      "Naji chose the folded show. He still holds the sheet."
    (in "choose-open" w.story)
      "Naji chose the open show. He still holds the sheet."
    True
      "Naji has not chosen a show yet."))

(defn mae-memory [w]
  (if (in "lift-corner" w.story)
      "Mae saw three blue dots under the lifted corner earlier. That is what she remembers, not a claim that she can see them now."
      "Mae has not yet seen what is under the corner."))

(setv story-type
  (connected-story
    "Naji and the Vanishing Dots"
    road.id
    "Three blue dots disappear as Naji turns a sheet of paper on a little board beside Orchard Bank. ‘They were there,’ he says. Mae bends close, but the corner has fallen shut. Anwar has an idea with a plain wooden marker at the Ticket Box. Naji wants to make a little show of the puzzle, if he can work out what happened first."
    "Find out where the dots went, then help Naji make one of two small shows."
    {"open-finish" #("dots-on-show" "The open sheet stands where the little audience can see the dots.")
     "fold-finish" #("dots-in-the-fold" "The folded sheet waits on the counter for the little audience to guess.")}

    #((Beat "lift-corner" "lift-corner" naji.id
       "Naji holds the board steady while you lift the corner. Three blue dots make a short line underneath, the last one close to the fold. ‘There!’ he says, so softly that Mae leans in to hear. The paper smells a little of dry paint. For this moment the little line is open to view, and Naji asks you not to let the corner fall yet."
       "The lifted corner briefly exposed the line of dots."
       :reveal #(#(glimpse board))
       :pattern "lift the corner with ?thing")

      (Beat "fold-sheet" "fold-sheet" naji.id
       "Naji takes the sheet and folds the corner in. The line disappears. He turns the folded paper over twice, then holds up its plain outside. ‘Oh. I thought the dots would show on this side too.’ Mae smiles, not at him but at the surprise. The view under the corner is gone; Naji is holding the folded sheet, and the board is empty."
       "Naji folded the sheet and hid the brief view."
       :after #("lift-corner")
       :reveal #(#(glimpse None) #(sheet naji.id))
       :pattern "fold the sheet with ?thing")

      (Beat "mae-saw" "mae-saw" mae.id
       "‘Three dots, all in a row,’ Mae says. She holds up three fingers, then folds one into her palm. ‘I saw them before the paper closed. I can't see through it now.’ Naji gives a small laugh. He had been ready to say the dots had come off. Mae wants the audience to have a chance to make that same guess."
       "Mae recalled the line she saw before the fold."
       :after #("fold-sheet")
       :pattern "ask ?thing what she saw")

      (Beat "marker-plan" "marker-plan" anwar.id
       "Anwar taps the folded paper, then stops short of taking it. ‘The Ticket Box has a little wooden marker. Both sides are plain. We could turn that first and see what a turn tells us.’ He looks toward the shelter. As its steward he can shift the marker from its high shelf, but he has not done so yet. Naji wants to try it."
       "Anwar proposed using the shelter marker for a comparison."
       :after #("mae-saw")
       :pattern "ask ?thing about the marker")

      (Beat "enter-box" "enter-box" naji.id
       "Naji keeps the folded sheet in his hand and walks with Mae and Anwar into the Ticket Box. ‘A show for three is still a show,’ he says over his shoulder. The public counter inside has room for the paper, and a small stand waits beside it. You can follow them through the shelter; the board and the fallen view stay outside."
       "Naji carried the folded sheet to the Ticket Box."
       :after #("marker-plan")
       :reveal #(#(naji.id box.id) #(mae.id box.id) #(anwar.id box.id))
       :pattern "follow the idea with ?thing")

      (Beat "bring-marker" "bring-marker" anwar.id
       "Anwar reaches up to the keeper's high shelf and brings down the small oval marker. Its tan wood is smooth, with a gray edge, and neither face has a mark. He sets it on the public counter. ‘We'll leave it here while we try the idea,’ he says. Naji puts a finger near the marker without touching it, and waits for Mae."
       "Anwar shifted the marker from the high shelf to the counter."
       :after #("enter-box")
       :reveal #(#(marker.id counter))
       :pattern "bring the marker down with ?thing")

      (Beat "compare-faces" "compare-faces" mae.id
       "Mae turns the marker on the counter, then turns it back. ‘Plain, and plain again. If I hadn't watched, I couldn't tell which way it went.’ Anwar nods; the marker stays on the counter. Naji looks from it to the sheet in his hand. He had expected every turn to reveal a different picture, but this turn has not done that."
       "Mae compared the two plain faces of the marker."
       :after #("bring-marker")
       :pattern "compare the faces with ?thing")

      (Beat "test-turn" "test-turn" naji.id
       "Naji turns his folded sheet over in his hand. The outside still looks plain. ‘That's like the marker,’ he says, then pauses. ‘But only on the outside. The dots are in the fold.’ He brings the edges together again without opening the paper for the room. Mae likes the pause before his answer; Anwar likes that the little test changed his mind."
       "Naji distinguished the folded outside from the marked inside."
       :after #("compare-faces")
       :pattern "test the turn with ?thing")

      (Beat "lend-pointer" "lend-pointer" mae.id
       "Mae lays a short wooden pointer on the counter. ‘You can borrow this for the show. Don't tell the answer with your finger before Naji asks the question.’ She grins at him. He wants someone else to lead the eyes of the audience while he handles the paper. The pointer is yours to pick up for either plan; the marker remains where Anwar placed it."
       "Mae offered the pointer for the visitor to use."
       :after #("test-turn")
       :reveal #(#(pointer counter))
       :pattern "borrow the pointer from ?thing")

      (Beat "choose-open" "choose-open" naji.id
       "‘Let's show the dots first,’ Naji says. He wants the audience to see the line before he talks about folding the sheet. Mae suggests using the stand so the paper faces the room. Naji agrees, but he has not opened or placed it yet; he still holds the folded sheet. The pointer can guide the audience along the line once it is ready."
       "Naji chose to show the open line first."
       :after #("lend-pointer")
       :group "show-choice"
       :pattern "choose the open show with ?thing")

      (Beat "open-sheet" "open-sheet" naji.id
       "At your cue Naji opens the sheet and sets it on the stand. The blue line faces out: three dots, with the last near the crease. He steps aside so even a short viewer could see over the edge. ‘I thought a turn would do it all,’ he says. ‘It was the fold that hid this side.’ The counter is clear of the sheet."
       "Naji placed the open sheet on the stand."
       :after #("choose-open")
       :reveal #(#(sheet stand))
       :pattern "open the sheet on the stand with ?thing")

      (Beat "trace-line" "trace-line" naji.id
       "You use Mae's pointer to follow the three dots, stopping at the one by the crease. Naji folds his hands instead of the paper. ‘Now they can see where the corner will go,’ he says. You lay the pointer along the edge of the stand, clear of the blue marks. Mae tries the part of the little audience, counting under her breath."
       "The visitor followed the dots and left the pointer on the stand."
       :after #("open-sheet")
       :carry #(pointer)
       :reveal #(#(pointer stand))
       :pattern "trace the dots with ?thing")

      (Beat "open-finish" "open-finish" mae.id
       "Mae stands back and says, ‘One, two, three. Now ask me where they'll go when you fold it.’ Naji asks, and she points to the inside rather than the floor. Anwar's quick smile gives away that he had guessed the floor. The sheet stays open on the stand for the little show, with the pointer resting beside it."
       "The open show is ready with the dots in view."
       :after #("trace-line")
       :pattern "finish the open show with ?thing")

      (Beat "choose-fold" "choose-fold" naji.id
       "‘Let's make them guess first,’ Naji says. He wants the plain outside on the counter, with the dots tucked inside until someone asks to see them. Anwar offers the counter beside the wooden marker. Naji agrees, but he has not set the paper down; the folded sheet is still in his hand. Mae says she will try being the first confused viewer."
       "Naji chose to begin with the dots hidden."
       :after #("lend-pointer")
       :group "show-choice"
       :pattern "choose the folded show with ?thing")

      (Beat "place-fold" "place-fold" naji.id
       "At your cue Naji lays the folded sheet on the counter beside the marker, plain side up. He leaves a little space between paper and wood. ‘They look almost too alike now,’ he says. Mae leans in and cannot see a single blue dot. The dots are still inside the paper; the marker has no marked face to reveal, but the sheet does."
       "Naji placed the folded sheet on the counter."
       :after #("choose-fold")
       :reveal #(#(sheet counter))
       :pattern "set the folded sheet with ?thing")

      (Beat "point-turn" "point-turn" mae.id
       "You point first to the marker and then to the folded sheet. Mae turns the marker over on the counter and finds another plain face. She leaves the paper closed. ‘Same outside, different question,’ she says. You lay the pointer between the two things, and Naji asks her where she thinks the dots went. She points to the fold and waits."
       "The visitor set the pointer between the marker and the folded sheet."
       :after #("place-fold")
       :carry #(pointer)
       :reveal #(#(pointer counter))
       :pattern "point out the turn with ?thing")

      (Beat "fold-finish" "fold-finish" anwar.id
       "Anwar takes his turn as the audience. He studies the plain paper, then the plain marker. ‘Under the fold,’ he says, and Naji gives a bow. Mae asks him not to open the sheet just yet; she wants the next viewer to have a guess too. The paper, pointer and marker remain on the counter, with the blue line tucked out of sight."
       "The folded show is ready with its line hidden."
       :after #("point-turn")
       :pattern "finish the folded show with ?thing")

      (Beat "fold-memory" "fold-memory" naji.id
       "‘I thought I could turn the paper and find the dots on the back,’ Naji says. ‘When I couldn't, I thought they had gone.’ He presses his palms together to show how one side can be inside a fold. His voice is low, but he smiles at the memory. ‘Mae saw them before I closed it. That helped me stop guessing they had fallen off.’"
       "Naji described his mistaken guess and the fold."
       :after #("fold-sheet")
       :pattern "ask ?thing about his guess")

      (Beat "audience-idea" "audience-idea" mae.id
       "Mae holds her hands apart as though they were a pair of curtains. ‘I like a show that lets people be wrong for a moment,’ she says. ‘Then they can ask to see again.’ She does not need a crowd: one curious person would do. Naji says he would rather answer a real question than hurry through a speech he has learned."
       "Mae explained what she wants from the little audience."
       :after #("compare-faces")
       :pattern "ask ?thing about the audience")

      (Beat "shelf-memory" "shelf-memory" anwar.id
       "Anwar glances up at the high shelf. ‘That's where I got the marker,’ he says. ‘The shelter keeps it there for the Ticket Box.’ He rubs his thumb against his palm, remembering the smooth wood. He does not offer it as a prize or ask anyone to mark it. The comparison works because the two faces are plain, not because a picture has worn away."
       "Anwar recalled bringing the marker from its shelf."
       :after #("bring-marker")
       :pattern "ask ?thing about the shelf")

      (Beat "crease-memory" "crease-memory" naji.id
       "Naji draws a short line in the air. ‘The last dot was close to the crease when we lifted the corner,’ he says. ‘That's the one I kept thinking about.’ He tells you what he saw earlier rather than claiming to see through a fold. Mae says that a small detail can give an audience something to watch, even in a show with only paper and wood."
       "Naji recalled the dot nearest the crease."
       :after #("fold-sheet")
       :pattern "ask ?thing about the crease"))

    :rooms [road.id shelter.id box.id]
    :cast {anwar.id road.id naji.id road.id mae.id road.id}
    :props {sheet board
            glimpse None
            board road.id
            shelf box.id
            counter box.id
            stand box.id
            pointer None
            marker.id shelf}
    :local {sheet (Entity "feature" "the paper sheet" #("sheet" "paper")
                    "A sheet of paper with a crease near one edge.")
            glimpse (Entity "feature" "the little line" #("line" "dots")
                      "Three blue dots make a short line under the lifted corner. The last dot is close to the fold.")
            board (Entity "feature" "the street board" #("board")
                    "A small board beside the public path.")
            shelf (Entity "feature" "the high shelf" #("shelf")
                    "A high shelf kept for the Ticket Box.")
            counter (Entity "feature" "the public counter" #("counter")
                      "A counter with room for a small show.")
            stand (Entity "feature" "the display stand" #("stand")
                    "A small stand that can face a sheet toward the room.")
            pointer (Entity "item" "the wooden pointer" #("pointer")
                      "A short wooden pointer, light enough to hold in one hand.")}
    :details {marker.id "A small tan oval of wood with a gray edge. Both faces are plain."
              road.id "The paved walk follows Orchard Bank past the shelter."
              box.id "The public Ticket Box has a counter and a high shelf. Soft light falls across the floor."}
    :aliases {anwar.id #("anwar")
              naji.id #("naji")
              mae.id #("mae")
              marker.id #("marker" "ticket box marker")
              shelter.id #("shelter")
              box.id #("ticket box")}
    :fixtures [sheet glimpse board shelf counter stand marker.id]
    :open-holders {board "on" counter "on" stand "on"}
    :answers {"where is the sheet" sheet-place
              "where is the marker" marker-place
              "where is the pointer" pointer-place
              "what can i see on the sheet" sheet-face
              "what happened to the clue" clue-state
              "what show did naji choose" show-choice
              "what did mae see" mae-memory}
    :village v))

(setv common
  #("lift the corner with naji"
    "what happened to the clue"
    "where is the sheet"
    "fold the sheet with naji"
    "what happened to the clue"
    "where is the sheet"
    "ask mae what she saw"
    "ask anwar about the marker"
    "follow the idea with naji"
    "go to shelter"
    "go to ticket box"
    "where is the marker"
    "bring the marker down with anwar"
    "where is the marker"
    "compare the faces with mae"
    "test the turn with naji"
    "where is the pointer"
    "borrow the pointer from mae"
    "where is the pointer"
    "take pointer"
    "where is the pointer"))

(setv walkthroughs
  {"open-finish"
   (+ common #("choose the open show with naji"
               "where is the sheet"
               "open the sheet on the stand with naji"
               "where is the sheet"
               "where is the pointer"
               "trace the dots with naji"
               "where is the pointer"
               "finish the open show with mae"))
   "fold-finish"
   (+ common #("choose the folded show with naji"
               "where is the sheet"
               "set the folded sheet with naji"
               "where is the sheet"
               "where is the pointer"
               "point out the turn with mae"
               "where is the pointer"
               "finish the folded show with anwar"))})

(setv optional-walkthroughs
  {"open-finish"
   (+ common #("ask naji about his guess"
               "ask mae about the audience"
               "ask anwar about the shelf"
               "ask naji about the crease"
               "choose the open show with naji"
               "where is the sheet"
               "open the sheet on the stand with naji"
               "where is the sheet"
               "where is the pointer"
               "trace the dots with naji"
               "where is the pointer"
               "finish the open show with mae"))
   "fold-finish"
   (+ common #("ask naji about his guess"
               "ask mae about the audience"
               "ask anwar about the shelf"
               "ask naji about the crease"
               "choose the folded show with naji"
               "where is the sheet"
               "set the folded sheet with naji"
               "where is the sheet"
               "where is the pointer"
               "point out the turn with mae"
               "where is the pointer"
               "finish the folded show with anwar"))})
