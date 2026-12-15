"Sid tests two ways of describing a turn on Red Sill."
(import sys)
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item play-connected])
(setv village (Village) red (village.fact "red-sill") drive (village.fact "maple-drive") acorn (village.fact "acorn-row")
      shop (village.fact "acorn-woodshop") gallery (village.fact "little-acorn-gallery")
      sid (village.fact "sid-clay") lise (village.fact "lise-clay") mina (village.fact "mina-soto")
      card "red-turn-card" marker "red-turn-marker" map "red-turn-map")
(assert (in drive.id (red.targets "joins")))
(assert (in acorn.id (red.targets "joins")))
(assert (= (shop.one "street") red.id))
(assert (= (gallery.one "street") red.id))
(assert (= (get shop.fields "access") "staff"))
(assert (= (get gallery.fields "access") "public"))
(assert (in lise.id (sid.targets "housemate")))
(assert (in lise.id (shop.targets "workers")))
(setv entry-room red.id anchor-facts #("red-sill" "maple-drive" "acorn-row" "acorn-woodshop" "little-acorn-gallery" "sid-clay" "lise-clay" "mina-soto"))
(defn outcome [w]
 (cond (in "walk-finished" w.story) "Sid walked the Acorn Row turn with Lise and marked the actual corner on his card. Mina kept the map at Red Sill."
       (in "map-finished" w.story) "Sid tested a paper route with Mina on Red Sill. The Acorn Row turn was not walked in this round."
       True "The group has not yet completed a way to explain the turn."))
(defn facts [w] "Red Sill joins Maple Drive and Acorn Row. The woodshop and gallery are on Red Sill; the woodshop is staff space and the gallery is public.")
(setv story-type
 (connected-story "Which Turn Comes Next" red.id
  "On Red Sill, Sid wants to show a visitor which turn leads to Acorn Row. Lise knows the street from work at the woodshop; Mina has a paper map. The group can walk the turn and check it in place, or use the map here so a visitor can practice without making the walk. They have time for one full test now."
  "Check the real street links, compare a walked turn and a paper route, and make directions a visitor can test."
  {"walk-finished" #("walked-turn" "Sid checked the turn on the street.") "map-finished" #("paper-turn" "Sid left a paper route for practice.")}
  #((Beat "heard" "ask-turn" sid.id
      "Sid points along Red Sill. ‘A visitor asked me which way to Acorn Row. I knew it joined this street, but I nearly pointed toward Maple Drive.’ Lise says she can walk the Acorn Row turn with him. Mina offers a paper map if they want to practice here first. Sid wants the directions to admit which part was actually checked."
      "Sid wants directions to Acorn Row that distinguish a walk from a map test." :pattern "ask ?thing about the turn")
    (Beat "hear-lise" "ask-streets" lise.id
      "Lise points out that Red Sill joins both Maple Drive and Acorn Row. ‘They are different ends of the decision. We should name the street we mean, not just say “the next turn”.’ Sid repeats Acorn Row. Lise says the woodshop where she works is staff space, so the group will use the public street rather than enter it for a shortcut."
      "Lise identified both real street links and kept the staff woodshop separate." :after #("heard") :pattern "ask ?thing about the street links")
    (Beat "hear-mina" "ask-map" mina.id
      "Mina lays a small map on a clear table. The gallery and woodshop both sit along Red Sill, but the map does not show what the corner looks like today. ‘A paper route can test the order of names,’ she says. ‘A walk can check what a person sees at the turn.’ Sid agrees that neither should be claimed as the other."
      "Mina's map can test street order but not today's view at the corner." :after #("hear-lise") :reveal #(#(map red.id) #(card red.id)) :pattern "ask ?thing what the map can show")
    (Beat "test-order" "test-order" map
      "You trace from Red Sill to Acorn Row on the map. Sid first points toward Maple Drive, then reads the name and moves his finger to the other branch. Mina turns the map so the group faces the same way. Sid traces the route again and says each street name aloud. They have checked the order on paper, not walked it yet."
      "Sid corrected the branch on the map and named the streets in order." :after #("hear-mina") :pattern "test the order on ?thing")
    (Beat "ask-join-detail" "ask-join-detail" lise.id
      "Lise names Maple Drive and Acorn Row as the streets joining Red Sill. Sid asks whether both are the same turn. She says they are different links and points to each name on Mina’s map. They agree to say the street name instead of “the turn” whenever the direction could mean either one."
      "Red Sill joins two differently named streets." :after #("test-order") :pattern "ask ?thing about the two joins")
    (Beat "ask-work-detail" "ask-work-detail" lise.id
      "Lise works at Acorn Woodshop on Red Sill. She says it is a useful place to name, but the workshop itself is for staff. Sid asks if a visitor should enter to check the way. Lise says no; the public street and a clear spoken direction are enough for this test. The group leaves the staff door alone."
      "The woodshop is a Red Sill landmark and staff space." :after #("test-order") :pattern "ask ?thing about the woodshop")
    (Beat "ask-gallery-detail" "ask-gallery-detail" mina.id
      "Mina points to Little Acorn Gallery on the map. It is a public building on Red Sill, but its name alone does not say which branch is Acorn Row. Sid suggests saying “from the gallery, check the street name” rather than assuming everyone knows which way he faces. Mina adds that the group can verify a view only by going there."
      "The public gallery is on Red Sill but is not itself a direction." :after #("test-order") :pattern "ask ?thing about the gallery")
    (Beat "ask-map-detail" "ask-map-detail" mina.id
      "Mina turns the map upside down and asks Sid to find the same branch. He first follows the line that points upward on the page, then reads Acorn Row and corrects himself. “Up on paper is not always ahead of me,” he says. Mina turns the map back to match the group’s view before the next practice."
      "A map’s page direction depends on how it is held." :after #("test-order") :pattern "ask ?thing about the map view")
    (Beat "ask-name-detail" "ask-name-detail" sid.id
      "Sid says he remembers a street name better if he says both the street he is on and the one he wants. Lise listens as he says “Red Sill, then Acorn Row.” She asks him not to skip the first name when telling a new visitor, because the same turn instruction may mean something else from another street."
      "Sid will name the starting street and the next street." :after #("test-order") :pattern "ask ?thing about remembering names")
    (Beat "ask-turnback-detail" "ask-turnback-detail" lise.id
      "Lise suggests looking back after reaching a corner. “A place can look different from the other direction. We should not assume the return view from the map.” Sid likes the idea but knows they have not walked the turn yet. If they choose a paper test, the card should leave the return view unconfirmed."
      "A walked return view needs its own observation." :after #("test-order") :pattern "ask ?thing about coming back")
    (Beat "ask-time-detail" "ask-time-detail" mina.id
      "Mina has time to help with one full test before the visitor comes. The walk would let Sid see the corner, while paper practice would keep the map and group together. She does not claim that either method is faster for every visitor. Sid can choose based on what evidence he wants today."
      "There is time for one full test before the visitor arrives." :after #("test-order") :pattern "ask ?thing about the time")
    (Beat "ask-paper-detail" "ask-paper-detail" sid.id
      "Sid likes that a marker on paper can be moved back and tried again after a wrong turn. Lise says a real walk can also be repeated, but takes the group away from Mina’s map. Sid decides the practice card should state “paper” if that is the method chosen, so a future reader knows its limit."
      "A paper route is repeatable but does not check the real corner." :after #("test-order") :pattern "ask ?thing about practicing")
    (Beat "ask-sign-detail" "ask-sign-detail" lise.id
      "Lise says a street sign can confirm a name when the group reaches it. A sign could be hard for some visitors to see, so she would ask what works for them rather than make sight a condition of the directions. Sid writes the names clearly on a card and offers to say them aloud as well."
      "The group can offer written or spoken street names." :after #("test-order") :pattern "ask ?thing about street signs")
    (Beat "ask-owner-detail" "ask-owner-detail" mina.id
      "Mina owns the paper map she brought and offers it for the group’s practice here. She wants it returned when the visitor is finished. Sid asks if a small route card can remain after that. Mina agrees: the separate card can describe the checked order without taking her map away."
      "Mina offered the map for practice and expects it back." :after #("test-order") :pattern "ask ?thing about the map")
    (Beat "ask-error-detail" "ask-error-detail" sid.id
      "Sid admits he first pointed toward Maple Drive because he remembered that name more readily. Mina thanks him for saying so: the mistake shows why testing the instruction matters. Lise asks him to check a street name before correcting a visitor, rather than confidently repeating the first point. Sid agrees and traces the other branch."
      "Sid identified a plausible wrong branch and checked the names." :after #("test-order") :pattern "ask ?thing about the wrong branch")
    (Beat "ask-limit-detail" "ask-limit-detail" lise.id
      "Lise says walking as far as the Acorn Row corner would not establish every later turn. Sid asks if he can write “route checked” after reaching it. “Say which part,” she suggests. He changes his draft to “turn from Red Sill to Acorn Row checked,” leaving any later route for another test."
      "A checked corner is not a checked full journey." :after #("test-order") :pattern "ask ?thing about a full journey")
    (Beat "choice" "ask-choice" sid.id
      "Sid wants to make a useful direction before the visitor comes. Walking the Acorn Row turn will give him a real view, but the paper map must stay with Mina. Testing on paper will keep everyone together and leave a practice card here, but will not establish what the corner looks like now. Lise says either is honest if the card says which was done."
      "Sid can walk the turn or prepare a paper practice, each with a clear limit." :after #("test-order") :pattern "ask ?thing how to test the route")
    (Beat "walk-choice" "choose-walk" lise.id
      "The group chooses the walk. Mina keeps the map on Red Sill while Lise and Sid go to Acorn Row with a small card. Sid promises not to treat the map as proof of today's view. Lise will wait at each corner for Sid to name the next street instead of pointing for him."
      "Lise and Sid will check the real turn while Mina keeps the map." :after #("choice") :group "method" :reveal #(#(lise.id acorn.id) #(sid.id acorn.id) #(card acorn.id)) :pattern "choose the walk with ?thing")
    (Beat "walk-view" "check-corner" sid.id
      "At Acorn Row, Sid looks back toward Red Sill and names the street he came from. Lise asks him to find the turn again from the other side. He pauses, checks the sign, and points correctly. He draws a small corner on the card and writes the two street names. They leave signs and buildings where they are."
      "Sid checked and recorded the actual Acorn Row turn." :after #("walk-choice") :pattern "check the corner with ?thing")
    (Beat "walk-finished" "finish-walk" lise.id
      "Sid and Lise return to Red Sill. Sid shows Mina the card and says he walked to Acorn Row and back. He does not claim to have tested a full journey beyond that corner. Mina compares his sketch with the map and leaves both visible for the visitor. Sid has a real view to describe, while the map stayed behind."
      "Sid walked the turn and returned with a card; the map remained at Red Sill." :after #("walk-view") :reveal #(#(sid.id red.id) #(lise.id red.id) #(card sid.id)) :pattern "finish the turn walk with ?thing")
    (Beat "map-choice" "choose-map" mina.id
      "The group chooses a paper practice. Mina keeps the map on Red Sill and gives Sid a small marker to move along it. Lise agrees to act as a visitor rather than lead the answer. The group saves the actual walk for another time, so the card must say that the corner view has not been checked today."
      "Mina's map stays at Red Sill for a practice; the real turn remains unwalked." :after #("choice") :group "method" :reveal #(#(marker red.id)) :pattern "choose the paper route with ?thing")
    (Beat "map-practice" "practice-route" sid.id
      "Lise starts the marker at Red Sill and asks Sid for the next street. Sid says Acorn Row and waits while she moves it. She deliberately points toward Maple Drive first; Sid checks the name and corrects her without grabbing the marker. Mina writes ‘paper practice’ on the card so no one mistakes it for a walk."
      "Sid guided Lise through the correct branch on the paper map." :after #("map-choice") :pattern "practice the paper route with ?thing")
    (Beat "map-finished" "finish-map" mina.id
      "Mina leaves the map and practice card together for the visitor. Sid says the street order is checked on paper, but the view at the corner is still to be seen. Lise offers to walk it on another day. The group stayed together on Red Sill, gaining a repeatable practice at the cost of a real corner check."
      "The paper route is ready, with the unwalked corner clearly noted." :after #("map-practice") :reveal #(#(map red.id) #(card map) #(marker mina.id)) :pattern "finish the paper route with ?thing"))
  :rooms [red.id acorn.id drive.id] :cast {sid.id red.id lise.id red.id mina.id red.id}
  :props {card None marker None map None}
  :local {card (Entity "item" "the turn card" #("card") "A card for the checked street order.") marker (Entity "item" "the paper route marker" #("marker") "A marker for practice on the map.") map (Entity "feature" "Mina's street map" #("map") "A map showing Red Sill and its joining streets.")}
  :fixtures [card marker map] :open-holders {map "on"} :aliases {sid.id #("sid") lise.id #("lise") mina.id #("mina")}
  :answers {"how was the turn checked" outcome "what streets meet red sill" facts "where is the turn card" (fn [w] (at-item w card)) "where is the street map" (fn [w] (at-item w map))} :village village))
(setv walkthroughs {"walk-finished" #("ask sid about the turn" "ask lise about the street links" "ask mina what the map can show" "test the order on map" "ask sid how to test the route" "choose the walk with lise" "go to acorn row" "check the corner with sid" "finish the turn walk with lise")
 "map-finished" #("ask sid about the turn" "ask lise about the street links" "ask mina what the map can show" "test the order on map" "ask sid how to test the route" "choose the paper route with mina" "practice the paper route with sid" "finish the paper route with mina")})
(setv optional-walkthroughs {"map-finished" #("ask sid about the turn" "ask lise about the street links" "ask mina what the map can show" "test the order on map" "ask lise about the two joins" "ask lise about the woodshop" "ask mina about the gallery" "ask mina about the map view" "ask sid about remembering names" "ask lise about coming back" "ask mina about the time" "ask sid about practicing" "ask lise about street signs" "ask mina about the map" "ask sid about the wrong branch" "ask lise about a full journey" "ask sid how to test the route" "choose the paper route with mina" "practice the paper route with sid" "finish the paper route with mina")})
(when (and (= __name__ "__main__") (in "--play" sys.argv)) (play-connected story-type))
