"Two Ways to Find a Loan"
(import sys)
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story play-connected])
(setv village (Village) road (village.fact "leat-road") store (village.fact "kingfisher-museum-store") drawer (village.fact "kingfisher-museum-store-loan-drawer") tab (village.fact "kingfisher-museum-store-loan-drawer-index-tab") niall (village.fact "niall-price") sue (village.fact "sue-hale") zora (village.fact "zora-fay") board "loan-index-practice-board" first "loan-index-first-card" second "loan-index-second-card" people "loan-index-people-place" objects "loan-index-object-place" by-name "loan-index-name-note" by-thing "loan-index-thing-note")
(assert (= road.id (store.one "street")))
(assert (= store.id (drawer.one "building")))
(assert (= "staff" (get store.fields "access") (get drawer.fields "access")))
(assert (store.allowed? "manage" niall.id))
(assert (= drawer.id (tab.one "kept-at")))
(assert (tab.allowed? "shift" niall.id))
(assert (in sue.id (niall.targets "neighbor")))
(assert (in zora.id (niall.targets "neighbor")))
(defn index-answer [w] (cond (in "finish-name" w.story) "Niall filed the practice cards by person and added object names to the guide." (in "finish-thing" w.story) "Niall filed the practice cards by object and added person names to the guide." True "The practice index has not yet been chosen."))
(defn test-answer [w] (cond (in "test-thing" w.story) "Zora found both practice cards by object, and also tried finding them by person." (in "test-name" w.story) "Zora found the practice cards by person name." True "The two practice guides have not both been tried."))
(defn access-answer [w] "The museum store and loan drawer are staff spaces. Niall handles the real index tab; the group tries separate cards outside.")
(setv story-type (connected-story "Two Ways to Find a Loan" road.id
 "Outside the staff Kingfisher Museum Store, Niall is preparing an example of a loan drawer for Zora. Sue asks how someone can find a loan when they remember the person but not the object, or the object but not the person. Niall offers two practice cards and a choice of index."
 "Try finding both cards by person and by object, then choose how to file the practice index."
 {"finish-name" #("finish-name" "The practice cards are filed by person with object names on the guide.") "finish-thing" #("finish-thing" "The practice cards are filed by object with person names on the guide.")}
 #(
 (Beat "ask-niall" "ask-niall" niall.id
 "Niall brings a practice board outside the staff museum store. ‘The loan drawer inside uses an index tab,’ he says. ‘I can show how to find a record without bringing private records out.’ Sue remembers a person on one loan but not the object. Zora remembers an object on another but not the person. Niall offers two made-up cards and asks which way the practice index should be arranged."
 "Niall offers practice cards for finding a loan by person or object." :pattern "ask ?thing about the drawer")
 (Beat "ask-sue" "ask-sue" sue.id
 "Sue says remembering a person's name would lead her directly to a list of people. Zora says she might remember the borrowed thing instead. Niall agrees that either can be a useful starting point, but the guide must say where the cards are actually filed. The practice cards are examples, not claims about any real person's loan. He leaves the real staff drawer and its index tab inside."
 "Sue and Zora remember different parts of a loan; the cards are made-up examples." :pattern "ask ?thing about finding a loan" :after #("ask-niall"))
 (Beat "set-cards" "set-cards" niall.id
 "Niall sets two practice cards on the outside board: Ada borrowed a map, and Kim borrowed a frame. He puts a person place and an object place beside them. Zora checks that both cards name a person and a thing. Sue asks if these are real records. ‘No,’ Niall says, ‘we can move and mark these examples without exposing the staff drawer.’ The two cards start together in the middle."
 "Two example cards name Ada and a map, and Kim and a frame." :pattern "set the cards with ?thing" :after #("ask-sue") :reveal #(#(first board) #(second board)))
 (Beat "test-name" "test-name" zora.id
 "Zora places the practice cards in the person place, with Ada before Kim. Sue asks for Ada's loan without naming the object. Zora finds Ada's card and reads ‘map.’ Niall asks what someone who remembers only the frame would need. Zora says a guide from frame to Kim would lead to the same card. The cards have been tried by name; the group will now try the other order."
 "Sue found Ada's map from the person name; an object guide could lead to Kim." :pattern "test names with ?thing" :after #("set-cards") :reveal #(#(first people) #(second people)))
 (Beat "test-thing" "test-thing" zora.id
 "Zora moves the same cards to the object place, with frame before map. She asks for the frame without naming a person. Sue finds the frame card and reads ‘Kim.’ Niall asks how a person who knows Ada would find the map. Sue suggests a guide from Ada to map. The two tests used the same examples; neither makes one order correct for every drawer."
 "Zora found Kim's frame by object; a person guide could lead to Ada's map." :pattern "test objects with ?thing" :after #("test-name") :reveal #(#(first objects) #(second objects)))
 (Beat "ask-choice" "ask-choice" niall.id
 "Niall compares the two trials. Filing by person makes Sue's remembered name direct and needs an object guide for Zora. Filing by object makes Zora's remembered thing direct and needs a person guide for Sue. Both guides must point to the same cards rather than make a second independent record. Sue asks Niall to keep the selected arrangement and a small guide for another visitor to test."
 "Either filing order needs a guide from the other kind of clue to the same cards." :pattern "ask ?thing about the guides" :after #("test-thing"))
 (Beat "choose-name" "choose-name" niall.id
 "Niall chooses person order for the practice drawer. Zora puts Ada's card before Kim's at the person place. Sue writes a guide saying ‘frame to Kim; map to Ada.’ Niall checks that each guide entry leads to the card already on the board rather than a new loan. The real staff tab remains in the drawer; this outside example has its own guide."
 "The practice cards are filed by person with an object-to-person guide." :pattern "choose person order with ?thing" :after #("ask-choice") :group "choice" :reveal #(#(first people) #(second people) #(by-name board)))
 (Beat "choose-thing" "choose-thing" niall.id
 "Niall chooses object order for the practice drawer. Zora puts the frame card before the map card at the object place. Sue writes a guide saying ‘Ada to map; Kim to frame.’ Niall checks that each guide entry leads to the card already on the board rather than a new loan. The real staff tab remains in the drawer; this outside example has its own guide."
 "The practice cards are filed by object with a person-to-object guide." :pattern "choose object order with ?thing" :after #("ask-choice") :group "choice" :reveal #(#(first objects) #(second objects) #(by-thing board)))
 (Beat "finish-name" "finish-name" sue.id
 "Sue uses the object guide to look up the frame. It points to Kim, and she finds the frame on Kim's existing card. Zora uses the person order to find Ada directly and reads map. Niall leaves the two cards and the guide together for another visitor. The example now works from either remembered clue, while the single card for each loan remains the record."
 "The person index and object guide both led to the existing practice cards." :pattern "finish the person index with ?thing" :after #("choose-name") :group "ending")
 (Beat "finish-thing" "finish-thing" sue.id
 "Sue uses the person guide to look up Ada. It points to map, and she finds Ada on the existing map card. Zora uses the object order to find the frame directly and reads Kim. Niall leaves the two cards and the guide together for another visitor. The example now works from either remembered clue, while the single card for each loan remains the record."
 "The object index and person guide both led to the existing practice cards." :pattern "finish the object index with ?thing" :after #("choose-thing") :group "ending")
 (Beat "ask-access" "ask-access" niall.id
 "You ask to open the actual loan drawer. Niall says the store and drawer are staff spaces. He manages them and can move the index tab, but the tab remains with the drawer. The practice board outside uses invented names and does not reveal private loan records. Sue says that is enough to test the finding problem, and Zora agrees to keep the practice cards separate from the real drawer."
 "Niall keeps the real staff drawer and tab inside while the group tests examples outside." :pattern "ask ?thing about access" :after #("ask-niall"))
 (Beat "ask-example" "ask-example" zora.id
 "Zora reads the two practice cards slowly: Ada and map on one, Kim and frame on the other. Niall says every search must finish at one of these cards. Sue asks whether another guide entry makes another loan. ‘No,’ Zora says. ‘It only tells me where to find the same card.’ Niall leaves both examples on the board for the name test."
 "The guides point to two existing example cards rather than making new loans." :pattern "ask ?thing about the examples" :after #("set-cards"))
 (Beat "ask-name" "ask-name" sue.id
 "Sue traces the person order with a finger. Ada comes before Kim, so she can go directly to Ada's card when that is the name she remembers. Zora asks where to start if she only knows frame. Sue says an object guide can point her to Kim. Niall asks them not to put the guide in place of the card: the guide points; the card holds the example loan."
 "Person order directly answers Sue's name clue; the object guide points to a card." :pattern "ask ?thing about person order" :after #("test-name"))
 (Beat "ask-same" "ask-same" zora.id
 "Zora picks up the Ada and map card and points to both words. Whether she begins with Ada or with map, the search should lead to this same card. Niall asks why they should not write a second full card for the other order. ‘If one changes and the other does not, we could give two answers,’ Sue says. The guide can point across without pretending to be another loan."
 "Both ways to look should lead to the same card, so a guide is not a second full record." :pattern "ask ?thing about the same card" :after #("set-cards"))
 (Beat "ask-frame" "ask-frame" sue.id
 "Sue holds the frame clue in mind while Zora arranges the cards by person. She cannot use that order directly unless she knows the name. The proposed object guide says frame leads to Kim, and Kim's card says frame. Niall asks Sue to follow both steps rather than stop at the guide. She finds the card and reads both words, then returns it to the practice board."
 "An object guide can lead from frame to the existing Kim card." :pattern "ask ?thing about the frame" :after #("test-name"))
 (Beat "ask-ada" "ask-ada" zora.id
 "Zora holds the Ada clue in mind while the cards are arranged by object. She needs the proposed guide to learn that Ada points to map; then she can find the map card. Sue asks if the guide alone shows every detail of a loan. Niall says this practice guide only gives a route to the card. They agree to read the card at the end rather than stop with the guide."
 "A person guide can lead from Ada to the existing map card." :pattern "ask ?thing about ada" :after #("test-thing"))
 (Beat "ask-change" "ask-change" niall.id
 "Niall asks what happens if a practice card changes. Sue says the guide must change too, or the next person may be sent to the wrong place. Zora suggests checking each guide entry against its card before leaving the example out. Niall agrees. This is a practice for keeping a route to a record, not permission to change anything in the staff drawer."
 "Niall will check guide entries against the cards when the example changes." :pattern "ask ?thing about changing the guide" :after #("test-thing"))
 (Beat "ask-direct" "ask-direct" sue.id
 "Sue compares the amount of work for each clue. In person order she goes straight to Ada, while the frame clue needs the object guide first. In object order Zora goes straight to frame, while the Ada clue needs the person guide first. Neither route loses a card if the guide is correct. Niall says the choice is which clue should be direct in this example, not which person remembered better."
 "The chosen order makes one type of clue direct and the other use a guide." :pattern "ask ?thing about a direct search" :after #("test-thing"))
 (Beat "ask-keep" "ask-keep" niall.id
 "You ask where the finished example will stay. Niall points to the outside board. He can leave the two practice cards and their guide together for the next visitor while the real index tab stays in the staff drawer. Sue asks him to mark the example as practice. Niall agrees, so nobody mistakes the names for real people or assumes that the outside board is the store's loan record."
 "Niall will leave the marked practice example outside and the real tab inside." :pattern "ask ?thing about keeping the example" :after #("ask-choice"))
 (Beat "ask-object" "ask-object" zora.id
 "Zora traces frame before map at the object place. She can go directly to frame and read Kim. Sue asks how she would start with Ada's name. Zora points to the proposed person guide, which would direct her to map. Niall says either way works only if the guide is kept with the same cards and changed when the cards change."
 "Object order directly answers Zora's object clue; a person guide points to the same cards." :pattern "ask ?thing about object order" :after #("test-thing")))
 :rooms [road.id] :cast {niall.id road.id sue.id road.id zora.id road.id} :props {board road.id first None second None people board objects board by-name None by-thing None}
 :local {board (Entity "feature" "practice index board" #("board") "An outside board for two made-up loan cards.") first (Entity "item" "Ada map card" #("ada card") "Practice card: Ada borrowed a map.") second (Entity "item" "Kim frame card" #("ben card") "Practice card: Kim borrowed a frame.") people (Entity "feature" "person place" #("person place") "A place for cards in person order.") objects (Entity "feature" "object place" #("object place") "A place for cards in object order.") by-name (Entity "item" "object guide" #("guide") "Frame points to Kim; map points to Ada.") by-thing (Entity "item" "person guide" #("guide") "Ada points to map; Kim points to frame.")}
 :fixtures [board first second people objects by-name by-thing] :open-holders {board "on" people "on" objects "on"} :aliases {niall.id #("niall") sue.id #("sue") zora.id #("zora")}
 :answers {"index" index-answer "test" test-answer "access" access-answer} :village village))
(setv entry-room road.id anchor-facts #("leat-road" "kingfisher-museum-store" "kingfisher-museum-store-loan-drawer" "kingfisher-museum-store-loan-drawer-index-tab" "niall-price" "sue-hale" "zora-fay") walkthroughs {"finish-name" #("ask niall about the drawer" "ask sue about finding a loan" "set the cards with niall" "test names with zora" "test objects with zora" "ask niall about the guides" "choose person order with niall" "finish the person index with sue") "finish-thing" #("ask niall about the drawer" "ask sue about finding a loan" "set the cards with niall" "test names with zora" "test objects with zora" "ask niall about the guides" "ask niall about keeping the example" "choose object order with niall" "finish the object index with sue")})
(setv optional-walkthroughs {"finish-thing" #("ask niall about the drawer" "ask niall about access" "ask sue about finding a loan" "set the cards with niall" "ask zora about the examples" "ask zora about the same card" "test names with zora" "ask sue about person order" "ask sue about the frame" "test objects with zora" "ask zora about object order" "ask zora about ada" "ask niall about changing the guide" "ask sue about a direct search" "ask niall about the guides" "ask niall about keeping the example" "choose object order with niall" "finish the object index with sue")})
(when (and (= __name__ "__main__") (in "--play" sys.argv)) (play-connected story-type))
