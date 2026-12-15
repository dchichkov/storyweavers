"Iona shares a small supply of blank paper."
(import sys)
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.adventures.network [ItemView])
(import storylisps.rules [RuleError])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item play-connected])
(import storylisps.village.worlds.birchfield-edna-tin-story [blank blank-detail])
(setv village (Village) iona (village.fact "iona-bell") edna (village.fact "edna-marsh") oona (village.fact "oona-bell")
      room (village.fact "birchfield-reading-room") drawer (village.fact "birchfield-reading-room-map-drawer")
      tab (village.fact "birchfield-reading-room-map-drawer-index-tab") street (village.one room.id "street")
      sheets "iona-blank-sheets" mapsheets "iona-map-sheets" card "iona-paper-card" map "iona-map-copy" picture "iona-picture-paper")
(assert (= (get room.fields "access") "public"))
(assert (= (get drawer.fields "access") "public"))
(assert (room.allowed? "manage" iona.id))
(assert (= (tab.one "owner") room.id))
(assert (tab.allowed? "shift" iona.id))
(assert (in iona.id (oona.targets "parent")))
(assert (in edna.id (iona.targets "neighbor")))
(setv entry-room street.id anchor-facts #("iona-bell" "edna-marsh" "oona-bell" "birchfield-reading-room" "birchfield-reading-room-map-drawer" "birchfield-reading-room-map-drawer-index-tab" "birch-walk"))
(defn outcome [w]
 (cond (in "share-finished" w.story) "Iona gave Oona two sheets and kept two for Edna's map copy. Both projects can begin, with fewer sheets each."
       (in "map-finished" w.story) "Iona gave all four sheets to Edna for the map copy. Oona will draw when more paper is available."
       True "Iona has not yet chosen how to share the paper."))
(defn count-answer [w] (if (in "counted" w.story) "Iona offered four blank sheets. They are separate from the reading room's map drawer and index tab." "The blank sheets have not yet been counted."))
(setv story-type
 (connected-story "Four Sheets at the Drawer" street.id
  "Iona has four blank sheets to offer at Birchfield Reading Room. Edna needs paper to copy a worn map; Oona wants to draw a picture. Iona can split the sheets so both start, or give all four to Edna and ask Oona to wait for more paper. The room is public, and Iona will handle its map drawer and index tab."
  "Count the sheets, hear what each person can do, and let Iona make an honest offer."
  {"share-finished" #("paper-shared" "Both projects start with two sheets each.") "map-finished" #("map-first" "Edna receives four sheets and Oona waits for more.")}
  #((Beat "heard" "ask-paper" iona.id
      "Iona holds four blank sheets. ‘These are separate from the room's maps. I can offer them, but I cannot make more appear today.’ Edna hopes to copy a worn map; Oona has a picture in mind. Iona invites everyone into the public reading room to look at the map drawer before deciding."
      "Iona offered four blank sheets for two possible projects." :pattern "ask ?thing about the paper")
    (Beat "enter" "accept-invite" iona.id
      "Iona leads the group into the public Reading Room and to the Map Drawer. The index tab on the drawer belongs to the room, and Iona will shift it if needed. Oona puts the blank sheets on a separate table. Edna points to the map copy she hopes to make; no one moves the tab to make room."
      "The group reached the public drawer and kept the room's index tab in place." :after #("heard") :reveal #(#(iona.id drawer.id) #(edna.id drawer.id) #(oona.id drawer.id) #(sheets drawer.id) #(map drawer.id) #(card drawer.id)) :pattern "accept the invitation from ?thing")
    (Beat "counted" "count-sheets" sheets
      "Oona counts the sheets one by one: four. Edna counts them again without taking any away. Iona says two sheets would let Edna begin a smaller copy; four would give her room for the whole map at once. Oona says she can start a picture on two, although she wanted more space."
      "The group counted four sheets and heard what two could begin." :after #("enter") :pattern "count ?thing")
    (Beat "hear-edna" "ask-map" edna.id
      "Edna shows a worn corner on the map. ‘I can copy the part people ask for most onto two sheets, then finish later. With four I can copy the whole map today.’ Iona asks if the original must leave the room. Edna says no; she will work beside the public drawer and leave the room's index tab where it is."
      "Edna can begin a partial copy on two sheets or copy the whole map on four." :after #("counted") :pattern "ask ?thing about copying the map")
    (Beat "hear-oona" "ask-picture" oona.id
      "Oona wants to draw the long path and a tree. ‘Two sheets are enough to begin, but I wanted another for the part behind the tree.’ Edna asks if she can wait for all four. Oona says she can, though she will miss drawing today. Iona thanks her for saying what waiting costs."
      "Oona can begin on two sheets or wait for more paper." :after #("hear-edna") :pattern "ask ?thing about her picture")
    (Beat "ask-room-detail" "ask-room-detail" iona.id
      "Iona manages the public reading room. The group can use the Map Drawer without taking the original away. She brought her own blank sheets as an offer; they are separate from the room’s maps. Edna can work beside the drawer while Oona uses a clear place at the table."
      "Iona offered separate paper in the public reading room." :after #("hear-oona") :pattern "ask ?thing about the reading room")
    (Beat "ask-tab-detail" "ask-tab-detail" iona.id
      "Iona points to the index tab on the drawer. It belongs to the reading room and she may shift it, but there is room for both projects without moving it. Oona asks if it names the paper. Iona says it helps people find the drawer, not count their sheets. They leave it where it is."
      "The room’s index tab stays at the drawer." :after #("hear-oona") :pattern "ask ?thing about the index tab")
    (Beat "ask-worn-detail" "ask-worn-detail" edna.id
      "Edna shows the place on the original map that is hard to read. She wants a copy people can use while the original stays safe in the room. Iona asks her to copy only what she can see, not fill a missing mark from memory. Edna agrees to leave an unclear part open for another check."
      "Edna will copy visible marks and leave unclear parts open." :after #("hear-oona") :pattern "ask ?thing about the worn corner")
    (Beat "ask-part-detail" "ask-part-detail" edna.id
      "Edna can copy the part of the map people ask for most on two sheets. That lets the work begin, but the whole map will not fit in the same size today. Oona asks if the rest can be added later. Edna says yes, when more paper is available and the two parts can be lined up."
      "Two sheets start a partial map copy." :after #("hear-oona") :pattern "ask ?thing about two sheets")
    (Beat "ask-four-detail" "ask-four-detail" edna.id
      "Edna can set four sheets in order and copy the full map without making the lines too small. She would like that, but she hears Oona wants paper too. Edna says she can work with two if Iona chooses to share. The final choice is Iona’s because she brought the sheets."
      "Four sheets give Edna room for a full copy today." :after #("hear-oona") :pattern "ask ?thing about four sheets")
    (Beat "ask-tree-detail" "ask-tree-detail" oona.id
      "Oona describes a tree beside a long path. She wants the part behind it on another sheet. Two sheets let her start the tree and path; waiting would keep the idea in her head until more paper comes. Iona asks her to say which part she most wants to begin. Oona points to the tree."
      "Oona can begin the tree and path on two sheets." :after #("hear-oona") :pattern "ask ?thing about the tree")
    (Beat "ask-wait-detail" "ask-wait-detail" oona.id
      "Oona says she can wait if Edna gets all four sheets, but she will miss drawing today. Iona does not promise more paper at a time she cannot know. She promises to tell Oona when another offer arrives. Oona says being told matters because she does not want her idea forgotten."
      "Oona can wait, and Iona will tell her when more paper arrives." :after #("hear-oona") :pattern "ask ?thing about waiting")
    (Beat "ask-space-detail" "ask-space-detail" iona.id
      "Iona clears the public path between the drawer and the table. Edna can see the map without holding the drawer open across the path. Oona can sit at the table with her sheets if the group shares them. The room’s index tab remains visible for the next visitor."
      "Both work places can leave the public path clear." :after #("hear-oona") :pattern "ask ?thing about the room")
    (Beat "ask-count-detail" "ask-count-detail" oona.id
      "Oona lays the four sheets in a row and touches each once. Edna counts from the other end and also gets four. Iona says two pairs can make the split easy to see, but no one should mark a pair as given until she hands it over. Oona keeps the sheets together for now."
      "Oona and Edna counted four sheets before the offer." :after #("hear-oona") :pattern "ask ?thing about counting")
    (Beat "ask-copy-detail" "ask-copy-detail" edna.id
      "Edna says a copy should be labeled so a reader can tell it from the worn original. Iona offers a small note that says which part is copied if Edna begins with two sheets. Oona asks whether a partial copy is a mistake. “No,” Edna says, “if we say what is still missing.”"
      "Edna will label a partial copy and name what remains." :after #("hear-oona") :pattern "ask ?thing about the copy")
    (Beat "ask-choice-detail" "ask-choice-detail" iona.id
      "Iona says sharing lets both begin but leaves each short of the full space wanted. Giving all four to Edna lets the map copy go farther today, while Oona waits. Edna and Oona have each agreed to tell her what they can do with two. Iona asks you to help her choose after hearing both."
      "Iona can share the paper or give the full set to one project." :after #("hear-oona") :pattern "ask ?thing what each plan costs")
    (Beat "ask-new-detail" "ask-new-detail" iona.id
      "Iona expects another offer may come, but cannot say when. She will tell Oona when it does rather than promise a day. Edna says she can keep any unfinished part of the map clear until then. The four sheets on the table are the only ones the group is deciding about now."
      "More paper may come later, but its time is unknown." :after #("hear-oona") :pattern "ask ?thing about more paper")
    (Beat "choice" "ask-choice" iona.id
      "Iona can give two sheets to Oona and two to Edna, so both begin but neither has all the space wanted. Or she can give all four to Edna for the complete map copy, while Oona waits. She asks you to help her choose; no one has taken a sheet yet."
      "Iona can split the paper or give it all to the map copy." :after #("hear-oona") :pattern "ask ?thing how to share the sheets")
    (Beat "share-choice" "choose-share" iona.id
      "Iona chooses to split the sheets. She gives two to Oona and two to Edna. Oona puts her pair beside the picture table; Edna places hers near the map. The room's drawer and index tab stay where they were. Iona marks the two pairs on a card so nobody expects four sheets at each place."
      "Iona gave two sheets to each project." :after #("choice") :group "paper" :reveal #(#(sheets oona.id) #(mapsheets edna.id) #(picture oona.id) #(map edna.id)) :pattern "choose to share with ?thing")
    (Beat "share-test" "start-both" edna.id
      "Edna draws the first part of the map on one sheet and keeps the other beside it. Oona draws her tree and leaves the back part for another day. Each has begun, but neither has all the space each wanted. Iona checks that Edna can still read the original map at the drawer."
      "Both projects began on two sheets, with work left for later." :after #("share-choice") :pattern "start both projects with ?thing")
    (Beat "share-finished" "finish-share" iona.id
      "Iona writes ‘two for Oona, two for Edna’ on the card. Oona shows Edna the tree; Edna shows Oona the first copied turn. They thank Iona for letting both projects start. The rest of each project will need more paper later, and the room's original map stays at the drawer."
      "Both projects started; each still needs more paper for its full plan." :after #("share-test") :reveal #(#(card iona.id) #(picture oona.id) #(map drawer.id)) :pattern "finish sharing the paper with ?thing")
    (Beat "map-choice" "choose-map" iona.id
      "Iona gives all four sheets to Edna for the full map copy. Oona agrees to wait, though she is sorry not to start her picture today. Iona offers to tell her when more paper arrives, without promising a time. Edna places the four sheets beside the original map."
      "Edna received all four sheets; Oona waits for more." :after #("choice") :group "paper" :reveal #(#(sheets edna.id)) :pattern "choose the map first with ?thing")
    (Beat "map-test" "start-map" edna.id
      "Edna sets the four sheets in order and copies the first turn. Oona points out a line that has slipped off the edge; Edna moves the sheet and checks again. Iona keeps the drawer tab in place. The full copy has room to continue today, while Oona's drawing has not begun."
      "Edna started the full copy and Oona helped check its first turn." :after #("map-choice") :pattern "start the map copy with ?thing")
    (Beat "map-finished" "finish-map" iona.id
      "Iona writes ‘four for Edna; Oona is waiting for paper’ on the card. Edna has enough space for the full map, and Oona knows Iona has not forgotten her picture. The original map remains at the drawer. The group will need another paper offer before Oona can begin."
      "Edna has four sheets; Oona waits for another paper offer." :after #("map-test") :reveal #(#(card iona.id) #(map drawer.id)) :pattern "finish the map plan with ?thing"))
  :rooms [street.id room.id drawer.id] :cast {iona.id street.id edna.id street.id oona.id street.id}
  :props {tab.id None sheets None mapsheets None card None map None picture None}
  :local {sheets (Entity "item" "the blank sheets" #("sheets" "paper") "Four sheets Iona offered for the two projects.") mapsheets (Entity "item" "Edna's two sheets" #("map sheets") "Two sheets given to Edna for the map copy.") card (Entity "item" "the paper count card" #("card") "A card for the chosen paper counts.") map (Entity "feature" "the map to copy" #("map") "A map with a worn corner.") picture (Entity "item" "Oona's picture paper" #("picture") "Paper for Oona's tree and path.")}
  :fixtures [tab.id sheets mapsheets card map picture] :aliases {iona.id #("iona") edna.id #("edna") oona.id #("oona")}
  :answers {"how was the paper shared" outcome "how many sheets were offered" count-answer "where are the sheets" (fn [w] (at-item w sheets True)) "where is the paper card" (fn [w] (at-item w card))} :village village))
(defclass PaperShare [story-type]
 (defn description [self item]
  (if (and (= item sheets) (in "share-choice" self.story))
    "Two blank sheets Iona gave to Oona."
    (.description (super) item))))
(setv borrowed-card "iona-borrowed-writing-card"
      card-rest "iona-writing-card-rest" tree-mark "iona-writing-card-tree"
      copied-turn "iona-writing-card-copied-turn")

(defn writing-card-answer [w]
 (cond
  (in "finish-card-tree" w.story) "The writing card is separate from the four sheets. Oona drew her little tree on the card, and Edna has all four sheets for the map."
  (in "finish-card-wait" w.story) "The writing card is separate from the four sheets. Iona keeps it blank for her next visit with Edna. Both projects began with two sheets each."
  (in "accept-card-tree" w.story) "Edna and Iona agreed Oona can use the card for one little tree. Oona has yet to draw it. Edna has the four sheets."
  (in "reserve-writing-card" w.story) "Iona and Edna agreed to save the card blank for the next visit. Iona has yet to give out the sheets."
  (in "show-writing-card" w.story) "The writing card is on the rest at the Map Drawer. It is still blank and the four sheets stay together until the group agrees."
  True "The group has not been shown Edna and Iona's writing card."))

(defclass PaperShareWithCard [PaperShare]
 (setv import-views {#("birchfield-edna-tin-story" blank)
                     (ItemView borrowed-card
                       (Entity "item" "the blank writing card" #("writing card" "blank card") blank-detail))}
       entities (| PaperShare.entities
         {card-rest (Entity "feature" "the writing card rest" #("card rest") "A little rest at the Map Drawer for the separate writing card.")
          tree-mark (Entity "feature" "Oona's tree mark" #("tree mark" "little tree") "Oona's small tree with one branch. She drew it on the writing card.")
          copied-turn (Entity "feature" "Edna's first copied turn" #("copied turn") "The first turn Edna copied from the worn map.")})
       starting-positions (| PaperShare.starting-positions {card-rest None tree-mark None copied-turn None})
       fixtures (| PaperShare.fixtures #{card-rest tree-mark copied-turn})
       open-holders (| PaperShare.open-holders {card-rest "on" borrowed-card "on" sheets "on" mapsheets "on"})
       answers (| PaperShare.answers
         {"what did the writing card change" writing-card-answer
          "how was the paper shared" (fn [w] (if (in "show-writing-card" w.story) (writing-card-answer w) (outcome w)))})
       linked-outcomes {"story"
         {"finish-card-tree" #("tree-on-the-writing-card" "Oona's small tree is on the writing card. Edna can use all four sheets for her map.")
          "finish-card-wait" #("writing-card-kept-blank" "Iona keeps the writing card blank for Edna. Both projects start with two sheets.")}}
       beats (+ PaperShare.beats #(
        (Beat "show-writing-card" "show-writing-card" iona.id
         "You put the writing card on a small rest by the drawer. Iona turns it so Oona can see both blank sides. 'Edna and I brought it for a day when we can sit down and write,' she says. 'We can save it for that or offer it for today's picture.' Edna points to the four full sheets. The small card stays separate from the count."
         "Iona and Edna showed the separate blank writing card at the drawer."
         :after #("choice") :carry #(borrowed-card) :group "paper"
         :pattern "show the writing card to ?thing" :reveal #(#(card-rest drawer.id) #(borrowed-card card-rest)))
        (Beat "accept-card-tree" "accept-card-tree" oona.id
         "Oona sets her finger at the edge of the blank card. 'I could draw just the tree here and leave the path for later,' she says. Edna says she would like that, and Iona agrees to give Oona the card for one little drawing. Iona hands the four full sheets to Edna, who sets them beside her map. The small card is still blank."
         "Oona agreed to draw a little tree on the writing card. Edna received four sheets."
         :after #("show-writing-card") :group "card-plan" :pattern "plan a small tree with ?thing"
         :reveal #(#(sheets edna.id)))
        (Beat "finish-card-tree" "finish-card-tree" oona.id
         "Oona draws a trunk and one branch on the actual writing card. She leaves it on the rest, where Edna can see it without moving the map. Edna puts her first copied turn on the top sheet. Iona marks the count on a separate slip: four sheets for Edna, and one small card for Oona. The worn map stays at the drawer."
         "Oona used the writing card for a little tree while Edna started her map on the full set."
         :after #("accept-card-tree") :pattern "draw the little tree with ?thing"
         :reveal #(#(tree-mark borrowed-card) #(card iona.id) #(copied-turn sheets)))
        (Beat "reserve-writing-card" "reserve-writing-card" edna.id
         "Edna looks at the blank card. 'Let's keep this one for the day we write together,' she says. Iona agrees. Oona points to the full sheets: 'We can each take two today. My tree and some of the path fit on those.' Edna says she can begin with the part of the map near the worn corner. The sheets are still in one pile."
         "Edna and Iona agreed to save the writing card while both projects start on their own sheets."
         :after #("show-writing-card") :group "card-plan" :pattern "save the blank card with ?thing")
        (Beat "finish-card-wait" "finish-card-wait" iona.id
         "Iona lifts the blank card from the rest and keeps it for her next visit with Edna. She hands Oona two sheets and sets two beside Edna's map. Edna copies the turn by the worn corner. Oona puts the first lines of her picture on her own sheet. Iona writes the four-sheet count on the small slip and leaves the original map in the drawer."
         "Iona kept the writing card blank and gave two sheets to each project."
         :after #("reserve-writing-card") :pattern "share the four sheets with ?thing"
         :reveal #(#(borrowed-card iona.id) #(sheets oona.id) #(mapsheets edna.id)
                   #(picture oona.id) #(card iona.id) #(copied-turn mapsheets))))))
 (defn description [self item]
  (cond
   (and (= item borrowed-card) (in "finish-card-tree" self.story)) "The writing card now has Oona's small tree on it."
   (and (= item sheets) (in "finish-card-wait" self.story)) "Two blank sheets Iona gave to Oona."
   True (.description (super) item)))
 (defn take [self item]
  (when (and (= item borrowed-card) (= (.get self.positions item) card-rest))
   (raise (RuleError (if (in "finish-card-tree" self.story)
      "Oona left her little tree there for the others to see."
      "Iona is keeping the card on the rest until the group agrees."))))
  (.take (super) item)))
(setv story-type PaperShareWithCard)
(setv walkthroughs {"share-finished" #("ask iona about the paper" "accept the invitation from iona" "go to birchfield reading room" "go to map drawer" "count sheets" "ask edna about copying the map" "ask oona about her picture" "ask iona how to share the sheets" "choose to share with iona" "start both projects with edna" "finish sharing the paper with iona")
 "map-finished" #("ask iona about the paper" "accept the invitation from iona" "go to birchfield reading room" "go to map drawer" "count sheets" "ask edna about copying the map" "ask oona about her picture" "ask iona how to share the sheets" "choose the map first with iona" "start the map copy with edna" "finish the map plan with iona")})
(setv optional-walkthroughs {"share-finished" #("ask iona about the paper" "accept the invitation from iona" "go to birchfield reading room" "go to map drawer" "count sheets" "ask edna about copying the map" "ask oona about her picture" "ask iona about the reading room" "ask iona about the index tab" "ask edna about the worn corner" "ask edna about two sheets" "ask edna about four sheets" "ask oona about the tree" "ask oona about waiting" "ask iona about the room" "ask oona about counting" "ask edna about the copy" "ask iona what each plan costs" "ask iona about more paper" "ask iona how to share the sheets" "choose to share with iona" "start both projects with edna" "finish sharing the paper with iona")})
(when (and (= __name__ "__main__") (in "--play" sys.argv)) (play-connected story-type))
