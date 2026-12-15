"One View at Stone Arch"
(import sys)
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story play-connected])

(setv village (Village)
      arch (village.fact "stone-arch") dove (village.fact "dove-street") east (village.fact "east-avenue")
      row (village.fact "pear-tree-row") tim (village.fact "tim-dean") home (village.one tim.id "home")
      billy (village.fact "billy-dean") hamid (village.fact "hamid-reed") jo (village.fact "jo-reed") drawing "tim-stone-arch-drawing")
(assert (= "paved" (get arch.fields "surface")))
(assert (= "rise" (arch.attribute "slope" "baseline")))
(assert (= "bend" (arch.attribute "curve" "baseline")))
(assert (in dove.id (arch.targets "joins")))
(assert (in east.id (arch.targets "joins")))
(assert (in row.id (arch.targets "joins")))
(assert (!= arch.district east.district))
(assert (= arch.id (home.one "street")))
(assert (= billy.id (tim.one "parent")))
(assert (in hamid.id (jo.targets "parent")))
(defn drawing-answer [w]
  (cond (in "finish-dove" w.story) "Jo has Tim’s labeled view toward Dove Street; the East view has not been drawn." (in "finish-east" w.story) "Jo has Tim’s labeled view toward East Avenue; the Dove view has not been drawn." (in "choose-dove" w.story) "Tim chose to draw the Dove Street view." (in "choose-east" w.story) "Tim chose to draw the East Avenue view." True "Tim has not chosen a view."))
(defn street-answer [w]
  (cond (in "check-arch" w.story) "Stone Arch is paved, rises and joins Dove Street, Pear Tree Row and East Avenue." True "The street has not been checked."))
(defn label-answer [w]
  (cond (in "ask-label" w.story) "Jo needs the direction label to know where to stand when reading the drawing." True "The group has not tested a direction label."))
(defn space-answer [w]
  (cond (in "ask-path" w.story) "Another person can pass the drawing place on the paved walk." True "The drawing place has not been checked for passers."))

(setv story-type
 (connected-story "One View at Stone Arch" arch.id
 "On Stone Arch, Tim has one clean sheet for a drawing. From the bend he can face Dove Street or turn toward East Avenue, across the district boundary. Hamid and Jo will help him find a clear place and check that his finished page says which way he looked."
 "Compare the two views and draw one honestly."
 {"finish-dove" #("finish-dove" "Jo keeps a labeled view toward Dove Street.") "finish-east" #("finish-east" "Jo keeps a labeled view toward East Avenue.")}
 #(
  (Beat "ask-tim" "ask-tim" tim.id
   "Tim has one clean sheet for a drawing of Stone Arch. ‘I can draw what I see looking toward Dove Street, or turn around and draw the view toward East Avenue,’ he says. ‘I don't have time to finish two drawings before Jo arrives.’ Hamid offers to help him choose a place on the paved walk where they can stand without blocking the turn. Tim wants the drawing to show which way he was facing, not pretend both views are the same picture."
   "Tim can make one drawing facing Dove Street or East Avenue." :pattern "ask ?thing about the drawing")
  (Beat "ask-hamid" "ask-hamid" hamid.id
   "Hamid looks along Stone Arch. ‘The street bends and rises. From one side you see a different part first than you do from the other,’ he says. ‘Let's find a clear place where Tim can look without standing in the turning path.’ He asks Tim not to lean on the staff pantry door. Tim agrees to hold the sheet on a board of his own. They will test the standing place before he chooses a view."
   "Hamid wants a clear standing place outside the turn and away from the staff door." :pattern "ask ?thing about standing here" :after #("ask-tim"))
  (Beat "check-arch" "check-arch" arch.id
   "You walk a few steps along Stone Arch and notice the paved surface and the rise described by the village record. The street joins Dove Street, Pear Tree Row and East Avenue. Hamid points to the bend where the view changes as you turn. ‘A name on a page won't show which way your body was facing,’ he says. Tim marks the starting point on a practice scrap without putting a mark on the street."
   "Stone Arch is paved, rises and joins both Dove Street and East Avenue." :pattern "check the street at ?thing" :after #("ask-hamid"))
  (Beat "test-view" "test-view" jo.id
   "Jo arrives and stands where Tim will draw. First they look toward Dove Street, then turn to face East Avenue. The two views share the same bend, but the near and far parts trade places. ‘If I don't say which way I faced, someone might think I put the near part in the wrong place,’ Tim says. Jo offers to look at the finished drawing from his chosen direction rather than guess where he stood."
   "Jo checked that the near and far parts change when the viewer turns around." :pattern "test the two views with ?thing" :after #("check-arch"))
  (Beat "ask-edge" "ask-edge" tim.id
   "Tim puts a finger at each edge of his blank page. ‘This is where the picture stops, not where the street stops,’ he says. Jo asks if he will draw everything he knows beyond it. Tim says no: he will show what he can see from the chosen place and leave the rest out. Hamid offers to hold the board while Tim marks the edges. They can keep the blank margin without making it look like the end of the road."
   "Tim distinguished the edge of the page from the end of the street." :pattern "ask ?thing about the page edge" :after #("test-view"))
  (Beat "ask-turning" "ask-turning" hamid.id
   "Hamid asks you to turn your head without moving your feet. First you see the path toward Dove Street; then the view toward East Avenue. He asks whether the street itself turned. You say no; the viewer turned. Jo tries the same movement and points to the bend between the views. Tim says he will write where he faced so a reader can make the same turn before looking at the drawing."
   "Hamid showed that turning the viewer changes the view without moving the street." :pattern "ask ?thing about turning around" :after #("test-view"))
  (Beat "choose-dove" "choose-dove" tim.id
   "Tim chooses to face Dove Street. Hamid stands beside him at the clear place and checks that a person can pass without entering the turn. Tim puts DOVE STREET at the top of the sheet and leaves the far edge blank until he has looked. This early choice uses the one clean sheet for the Dove view; he will not add the East Avenue view as if it were visible in the same direction."
   "Tim chose the Dove Street view for the single drawing." :pattern "choose the dove view with ?thing" :after #("test-view") :group "view")
  (Beat "choose-east" "choose-east" tim.id
   "Tim chooses to face East Avenue. Hamid stands beside him at the clear place and checks that a person can pass without entering the turn. Tim puts EAST AVENUE at the top of the sheet and leaves the far edge blank until he has looked. This early choice uses the one clean sheet for the East view; he will not add the Dove Street view as if it were visible in the same direction."
   "Tim chose the East Avenue view for the single drawing." :pattern "choose the east view with ?thing" :after #("test-view") :group "view")
  (Beat "draw-dove" "draw-dove" tim.id
   "Tim draws the near part of the bend first, then a smaller line where the paved walk continues toward Dove Street. Jo stands beside him and can match the drawing to that view. When Tim turns the page around, the label still says which direction he faced. Hamid asks what belongs beyond the edge of the picture. ‘More street, but I didn't draw it,’ Tim says. He leaves the empty margin rather than inventing a corner he cannot see."
   "Tim drew the Dove Street view and left unseen parts outside the page." :pattern "draw the dove view with ?thing" :after #("choose-dove") :reveal #(#(drawing tim.id)))
  (Beat "draw-east" "draw-east" tim.id
   "Tim draws the near part of the bend first, then a smaller line where the paved walk continues toward East Avenue. Jo stands beside him and can match the drawing to that view. The street beyond the junction belongs to Eastgate, so Tim writes the real street name without claiming the drawing shows the whole district. Hamid asks what lies outside the page. ‘More street, but I didn't draw it,’ Tim replies."
   "Tim drew the East Avenue view and left unseen parts outside the page." :pattern "draw the east view with ?thing" :after #("choose-east") :reveal #(#(drawing tim.id)))
  (Beat "finish-dove" "finish-dove" jo.id
   "Jo holds the drawing where Tim stood and reads DOVE STREET. They can match the near bend to the page without turning around. Tim gives Jo the drawing to show another neighbor, explaining that the East view is not on it. The group leaves the path clear. The single sheet preserves one checked view and a clear limit on what it shows."
   "Jo kept Tim’s labeled Dove Street view; the East view has not been drawn." :pattern "finish the dove drawing with ?thing" :after #("draw-dove") :group "ending" :reveal #(#(drawing jo.id)))
  (Beat "finish-east" "finish-east" jo.id
   "Jo holds the drawing where Tim stood and reads EAST AVENUE. They can match the near bend to the page without turning around. Tim gives Jo the drawing to show another neighbor, explaining that the Dove view is not on it. The group leaves the path clear. The single sheet preserves one checked view across the district turn and a clear limit on what it shows."
   "Jo kept Tim’s labeled East Avenue view; the Dove view has not been drawn." :pattern "finish the east drawing with ?thing" :after #("draw-east") :group "ending" :reveal #(#(drawing jo.id)))
  (Beat "ask-sheet" "ask-sheet" tim.id
   "You ask if Tim can draw on both sides of the sheet. He says he could, but wants one side free for Jo to write who saw the drawing and what they noticed. ‘If I use both sides, the second view might be mistaken for a correction to the first,’ he says. Jo agrees to keep the back for a response from someone who reads it. The one-view limit is part of their plan, not a claim that a sheet can never have two sides."
   "Tim reserved the back of the sheet for Jo’s response." :pattern "ask ?thing about the sheet" :after #("ask-tim"))
  (Beat "ask-bend" "ask-bend" hamid.id
   "Hamid points out the bend without standing in the road. You ask whether it is a separate street. He shakes his head. ‘The bend is on Stone Arch. The names at its ends are different streets.’ Tim draws a curved line on a scrap and labels it with the street name. Hamid says that is a practice, not the final view, because a curve alone does not say where the viewer stood."
   "Hamid distinguished the bend on Stone Arch from the streets it joins." :pattern "ask ?thing about the bend" :after #("check-arch"))
  (Beat "ask-label" "ask-label" jo.id
   "Jo reads a practice drawing with no label and guesses that Tim faced Dove Street. Tim had faced the other way. ‘The curve is there in both views,’ Jo says. Tim writes the starting direction above the practice line. Jo tries again and knows where to stand before matching the near part. They agree the label will name the direction of the view, not a place the drawing claims to contain in full."
   "Jo needed a direction label to know where to stand when reading the view." :pattern "ask ?thing about a label" :after #("test-view"))
  (Beat "ask-path" "ask-path" hamid.id
   "Hamid asks you to walk past Tim's board while Tim stays where he plans to draw. You can pass on the paved walk without stepping between him and the road. Tim holds the board close rather than resting it across the path. Hamid says they will move if the group gets larger. The standing place is a temporary working position, not a claim on the public walk."
   "Hamid and Tim checked that another person can pass their drawing place." :pattern "ask ?thing about the walking space" :after #("check-arch"))
  (Beat "ask-far" "ask-far" tim.id
   "Tim draws two short lines on his scrap, one long and one small. ‘The small one is farther from me, not a shorter street,’ he says. Jo asks him to point to the nearer part from the standing place. Tim points, then turns around and sees that the other direction has its own near part. The practice helps him choose what to put near the bottom of the page without giving either view an invented distance."
   "Tim distinguished a small mark for a far view from a claim that a street is shorter." :pattern "ask ?thing about near and far" :after #("test-view"))
  (Beat "ask-district" "ask-district" jo.id
   "Jo points along East Avenue and asks where the district changes. Hamid says Stone Arch in Dovecote joins East Avenue in Eastgate; the paved walk continues across that boundary. Tim writes EAST AVENUE only on the practice arrow for that direction. He does not draw a line across the street or claim that a physical gate marks the change. A change of name is enough to tell the reader which view he chose."
   "Jo identified East Avenue as the adjoining Eastgate street without inventing a gate." :pattern "ask ?thing about east avenue" :after #("test-view"))
  (Beat "ask-rain" "ask-rain" tim.id
   "You ask what happens if the sheet becomes wet before it is finished. Tim says he can put it inside his bag and stop; he does not need to finish a guessed view from memory. Hamid offers to hold the board while Tim puts the paper away. Jo says an unfinished drawing can still say where he stood. They leave a corner of the page free for that note if the weather changes."
   "Tim can stop and protect the sheet instead of filling unseen details from memory." :pattern "ask ?thing about stopping the drawing" :after #("test-view"))
  (Beat "ask-other" "ask-other" jo.id
   "Jo asks when the unchosen view will be drawn. Tim says another day, when he has another sheet and time to stand facing that way. ‘Please don't turn this drawing around and call it the other view,’ he says. Jo agrees and writes a space for a later date on the back of the practice scrap. The choice today preserves one honest view rather than two incomplete views presented as finished."
   "The unchosen view is left for a later sheet and a separate look." :pattern "ask ?thing about the other view" :after #("test-view")))
 :rooms [arch.id dove.id east.id row.id]
 :cast {tim.id arch.id hamid.id arch.id jo.id arch.id}
 :props {drawing None}
 :local {drawing (Entity "feature" "Tim drawing" #("drawing") "One checked view of Stone Arch on Tim paper.")}
 :fixtures [drawing]
 :aliases {tim.id #("tim") hamid.id #("hamid") jo.id #("jo") arch.id #("stone arch")}
 :answers {"drawing" drawing-answer "street" street-answer "label" label-answer "space" space-answer}
 :village village))
(setv entry-room arch.id anchor-facts #("stone-arch" "dove-street" "east-avenue" "pear-tree-row" "tim-dean" "dovecote-27-stone-arch" "billy-dean" "hamid-reed" "jo-reed")
 walkthroughs {"finish-dove" #("ask tim about the drawing" "ask hamid about standing here" "check the street at stone arch" "test the two views with jo" "choose the dove view with tim" "draw the dove view with tim" "finish the dove drawing with jo") "finish-east" #("ask tim about the drawing" "ask hamid about standing here" "check the street at stone arch" "test the two views with jo" "choose the east view with tim" "draw the east view with tim" "finish the east drawing with jo")})
(setv optional-walkthroughs {"finish-east" #("ask tim about the drawing" "ask tim about the sheet" "ask hamid about standing here" "check the street at stone arch" "ask hamid about the bend" "ask hamid about the walking space" "test the two views with jo" "ask jo about a label" "ask tim about near and far" "ask jo about east avenue" "ask tim about stopping the drawing" "ask jo about the other view" "ask tim about the page edge" "ask hamid about turning around" "choose the east view with tim" "draw the east view with tim" "finish the east drawing with jo")})
(when (and (= __name__ "__main__") (in "--play" sys.argv)) (play-connected story-type))
