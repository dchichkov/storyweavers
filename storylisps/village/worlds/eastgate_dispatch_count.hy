"Reem and Faris count the shelf at two different moments."
(import sys)
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.rules [RuleError])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item play-connected])
(setv v (Village) shelf (v.fact "eastgate-parcel-room-dispatch-shelf") slip (v.fact "eastgate-parcel-room-dispatch-shelf-stock-slip") room (v.one shelf.id "building") road (v.one room.id "street") reem (v.fact "reem-moss") faris (v.fact "faris-moss") enzo (v.fact "enzo-lane") table "dispatch-count-table" pickup "dispatch-pickup-place" card "dispatch-current-card" first "dispatch-parcel-one" second "dispatch-parcel-two" third "dispatch-parcel-three" fourth "dispatch-parcel-four" fifth "dispatch-parcel-five" sixth "dispatch-parcel-six" strip "dispatch-first-count-strip" note "dispatch-count-note")
(assert (= (get shelf.fields "access") "public"))
(assert (= (get room.fields "access") "public"))
(assert (= (slip.one "owner") room.id))
(assert (= (slip.one "kept-at") shelf.id))
(assert (= (get slip.fields "count") 6))
(assert (slip.allowed? "shift" reem.id))
(assert (room.allowed? "manage" reem.id))
(assert (in faris.id (reem.targets "child")))
(setv entry-room road.id anchor-facts #("eastgate-parcel-room-dispatch-shelf" "eastgate-parcel-room-dispatch-shelf-stock-slip" "eastgate-parcel-room" "east-avenue" "reem-moss" "faris-moss" "enzo-lane"))
(setv parcels #(first second third fourth fifth sixth)
      count-words #("zero" "one" "two" "three" "four" "five" "six")
      pocket "enzo-folded-pocket" trial-strip "dispatch-pocket-trial")
(defn count-answer [w]
 (when (not (in "counted" w.story))
  (return "Reem and Enzo have not yet counted the parcels for this scene."))
 (setv count (sum (gfor parcel parcels (= (.get w.positions parcel) shelf.id))))
 (+ "The Dispatch Shelf holds " (get count-words count) (if (= count 1) " parcel." " parcels.")))
(defn card-answer [w] (cond (in "five-card" w.story) "Faris wrote a current card for five parcels on the shelf, after one moved to pickup." (in "six-card" w.story) "Faris wrote a current card for six parcels after the one at pickup returned." True "Faris has not yet written a current count card."))
(setv story-type (connected-story "Six, Then Five" road.id
 "At the public Eastgate Parcel Room, Reem's Dispatch Shelf stock slip says six. She and Enzo count six separate parcels, then Reem moves one to the pickup place. Faris arrives afterward and counts five still on the shelf. They can record the present five while the parcel waits at pickup, or return that parcel to the shelf and count six again. The two earlier counts describe different moments."
 "Count before and after the actual movement, then choose and check a current shelf count."
 {"five-end" #("five-on-shelf" "Five remain on the shelf and one waits at pickup.") "six-end" #("six-on-shelf" "The pickup parcel returns and six are on the shelf.")}
 #((Beat "heard" "ask-shelf" reem.id
 "On East Avenue, Reem says the public Dispatch Shelf has a stock slip showing six. Enzo asks whether that is also the count right now. 'Let's count the actual parcels before we move any,' Reem says. Faris plans to join them in the room after a short errand."
 "Reem offered to count the actual shelf." :reveal #(#(reem.id room.id) #(enzo.id room.id) #(shelf.id room.id) #(table room.id) #(pickup room.id) #(first shelf.id) #(second shelf.id) #(third shelf.id) #(fourth shelf.id) #(fifth shelf.id) #(sixth shelf.id)) :pattern "ask ?thing about the dispatch shelf")
 (Beat "counted" "count-six" reem.id
 "Inside the Parcel Room, Reem and Enzo count each of the six separate parcels on the Dispatch Shelf once. The room's stock slip shows six as well. Enzo writes a separate first-count strip: 'Six on the shelf before a parcel moved.' Reem leaves the stock slip at its own shelf."
 "Reem and Enzo counted six before any movement." :after #("heard") :reveal #(#(strip table)) :pattern "count the shelf with ?thing")
 (Beat "moved" "move-one" reem.id
 "Reem moves the sixth parcel from the shelf to the nearby pickup place, where it waits; nobody has taken it away. Five parcels remain on the shelf. Enzo points out that the earlier strip and the room's six-count slip describe the earlier arrangement, not the new shelf count."
 "One parcel moved to pickup and five remain." :after #("counted") :reveal #(#(sixth pickup) #(faris.id room.id)) :pattern "move one parcel with ?thing")
 (Beat "faris-count" "count-five" faris.id
 "Faris arrives and counts the five parcels still on the Dispatch Shelf. 'I got five, not six,' he says. Enzo shows him the sixth parcel at pickup and explains when Reem moved it. Faris counts the five and the one separately; both earlier answers fit their own moments."
 "Faris counted five after the sixth parcel moved." :after #("moved") :pattern "count the shelf now with ?thing")
 (Beat "ask-plans" "ask-plans" enzo.id
 "Enzo says Faris can write five as the current shelf count while the sixth parcel remains at pickup. Or Reem can return that parcel to the shelf and Faris can count all six again before writing. Reem says the pickup parcel has not left the room, so she may move it back for this check."
 "Enzo compared a current-five card and a returned-six card." :after #("faris-count") :pattern "ask ?thing about the count plans")
 (Beat "test-pocket" "test-pocket" enzo.id
 "Enzo folds a spare piece of stiff paper into a small pocket. He writes SIX BEFORE THE MOVE on a separate test strip, then slides it in with the words showing. Faris reads them back. The room's stock slip remains at the shelf, and Faris leaves room on the table for his own count card."
 "Enzo tested the folded pocket with a separate strip." :after #("ask-plans") :reveal #(#(pocket table) #(trial-strip pocket)) :pattern "test the folded pocket with ?thing")
 (Beat "give-pocket" "give-pocket" enzo.id
 "Enzo lifts the test strip out and leaves it on the count table. ‘You can keep this empty pocket,’ he says. ‘I know a paper strip fits. If you try something else in it, check that first.’ You put the pocket in your pack."
 "Enzo gave the visitor his empty folded pocket." :after #("test-pocket") :reveal #(#(trial-strip table) #(pocket "pack")) :pattern "ask ?thing for the spare pocket")
 (Beat "five-choice" "choose-five" faris.id
 "Faris chooses to record the five now on the shelf. Reem leaves the sixth parcel at pickup. Faris points to the five separate parcels and checks that the first-count strip still says it was made before the move. The room's stock slip remains at the shelf as an earlier record."
 "Faris chose the current five without moving the pickup parcel." :after #("ask-plans") :group "plan" :pattern "record the current five with ?thing")
 (Beat "five-card" "write-five" faris.id
 "Faris writes: 'Five on the shelf now; one parcel waits at pickup.' Reem reads the card and checks both places. Enzo puts the new card on the table beside the earlier six-count strip. They are not competing claims about one instant: the parcel moved between them."
 "Faris wrote the current five and pickup place." :after #("five-choice") :reveal #(#(card table)) :pattern "write the five card with ?thing")
 (Beat "five-end" "finish-five" enzo.id
 "Enzo reads both records: six before the move, five on the shelf after it, and one at pickup. The current card stays on the table. Reem leaves all five parcels on the shelf and the sixth at pickup; she does not say the parcel has been delivered. Faris says he can now explain both counts."
 "Five remain on the shelf and one waits at pickup." :after #("five-card") :reveal #(#(note table)) :pattern "finish the five count with ?thing")
 (Beat "six-choice" "choose-six" faris.id
 "Faris asks Reem to return the waiting parcel so they can count all six together again. Reem agrees; no one else has collected it. The new current card has not been written yet. The first strip still records six before the earlier move, not the result of a check that has not happened."
 "Faris chose to count again after the parcel returns." :after #("ask-plans") :group "plan" :pattern "choose the return count with ?thing")
 (Beat "return-parcel" "return-parcel" reem.id
 "Reem takes the waiting parcel from the pickup place and puts it back on the Dispatch Shelf. Faris counts each parcel: six on the shelf again. Enzo checks the pickup place is empty. This is a new six-count after a return, distinct from the earlier six before the move."
 "Reem returned the parcel and Faris counted six again." :after #("six-choice") :reveal #(#(sixth shelf.id)) :pattern "return the pickup parcel with ?thing")
 (Beat "six-card" "write-six" faris.id
 "Faris writes: 'Six on the shelf now, after the pickup parcel returned.' Reem reads the card against the shelf and Enzo checks the pickup place. They put the current card beside the earlier count strip, with the times in the words so a reader can distinguish the two sixes."
 "Faris wrote the new six-count after the return." :after #("return-parcel") :reveal #(#(card table)) :pattern "write the six card with ?thing")
 (Beat "six-end" "finish-six" enzo.id
 "Enzo reads the record of six, then five after the move, then six after the return. The current card stays beside the first strip. All six parcels are on the shelf and the pickup place is empty. Reem says Faris's five was right for the moment when he counted."
 "Six are on the shelf after the return." :after #("six-card") :reveal #(#(note table)) :pattern "finish the six count with ?thing")
 (Beat "detail-shelf" "detail-shelf" reem.id "Reem tends the public Parcel Room and its Dispatch Shelf. The six parcels were on that shelf during the first count. The room's own stock slip is kept at the shelf and shows six. Reem may shift it but leaves it there; the new paper card is a separate record of a later check." "Reem described the shelf." :after #("ask-plans") :pattern "ask ?thing about the shelf")
 (Beat "detail-slip" "detail-slip" reem.id "The Dispatch Shelf stock slip belongs to the Parcel Room, is kept at the shelf and records six items. Reem may shift or lend it, but has not offered it to the visitor. It is not the new current card. The group needs to count again after an actual move rather than change a fact by reading the old slip." "Reem explained the stock slip." :after #("ask-plans") :pattern "ask ?thing about the stock slip")
 (Beat "detail-first" "detail-first" enzo.id "Enzo remembers counting six separate parcels with Reem before any moved. He wrote that moment on the first-count strip. The strip remains useful after a move because it says when it was made, but it cannot alone tell Faris how many are on the shelf later." "Enzo described the first count." :after #("ask-plans") :pattern "ask ?thing about the first count")
 (Beat "detail-faris" "detail-faris" faris.id "Faris says he arrived after Reem moved one parcel. He counted five on the shelf and first thought someone had made a mistake. Enzo showed him the sixth parcel at pickup. Faris says his five describes the shelf at his count, while the first six describes the shelf before the move." "Faris described his count." :after #("ask-plans") :pattern "ask ?thing about his count")
 (Beat "detail-move" "detail-move" reem.id "Reem says she moved one particular parcel from the shelf to the nearby pickup place. It has not been delivered or collected in this scene. She can leave it waiting there or return that same parcel to the shelf. The other five remained on the shelf after her move." "Reem described the parcel movement." :after #("ask-plans") :pattern "ask ?thing about the moved parcel")
 (Beat "detail-pickup" "detail-pickup" enzo.id "Enzo points to the pickup place in the same public room. The sixth parcel can wait there, separate from the five on the shelf. If Reem returns it, the group can check the pickup place again and count the shelf. The place is not a person and the parcel has not been handed away." "Enzo described the pickup place." :after #("ask-plans") :pattern "ask ?thing about the pickup place")
 (Beat "detail-five" "detail-five" faris.id "Faris says a five card would name the five parcels on the shelf after the move and also say one waits at pickup. The first strip would still name the earlier six. The two cards would differ because they describe different moments and places, not because a parcel disappeared." "Faris described the five card." :after #("ask-plans") :pattern "ask ?thing about the five card")
 (Beat "detail-six" "detail-six" faris.id "Faris says a new six card needs Reem to return the waiting parcel and the group to count again first. The new card can say six after the return. It should not use the old six again as proof that the shelf never changed; the five-count happened in between." "Faris described the new six card." :after #("ask-plans") :pattern "ask ?thing about the six card")
 (Beat "detail-table" "detail-table" enzo.id "Enzo shows the table for the first strip, current card and later note. The records are separate from the room's own stock slip at the shelf. A reader can compare the words and the order of movement. Putting two papers together does not move any parcel." "Enzo described the record table." :after #("ask-plans") :pattern "ask ?thing about the table")
 (Beat "detail-time" "detail-time" reem.id "Reem asks Faris to name when each count happened. He says six before she moved the parcel, and five after it reached pickup. If she returns it, that will be another event to check. Reem says naming the order is more useful than choosing one count and calling the other wrong." "Reem discussed the order of counts." :after #("ask-plans") :pattern "ask ?thing about the order")
 (Beat "detail-note" "detail-note" enzo.id "Enzo can write a note after the chosen check. It can say whether the sixth parcel still waits at pickup or has returned to the shelf. It should not say a delivery occurred or claim the current count before the group counts. The first strip stays as a record of the earlier moment." "Enzo described the note." :after #("ask-plans") :pattern "ask ?thing about the note")
 (Beat "detail-choice" "detail-choice" reem.id "Reem compares the plans. Recording five leaves the actual sixth parcel at pickup and describes the shelf now. Returning it and counting again puts all six on the shelf before Faris writes a new six card. Both preserve the earlier six and later five as honest observations." "Reem compared the count plans." :after #("ask-plans") :pattern "ask ?thing what the count plans change")
 ) :rooms [road.id room.id] :cast {reem.id road.id faris.id road.id enzo.id road.id}
 :props {shelf.id room.id slip.id shelf.id table None pickup None card None first None second None third None fourth None fifth None sixth None strip None note None pocket None trial-strip None}
 :local {shelf.id (Entity "feature" "the Dispatch Shelf" #("dispatch shelf" "shelf") "The public shelf for the six parcels in this count.") table (Entity "feature" "the count record table" #("count table" "table") "A table for the first strip and current card.") pickup (Entity "feature" "the pickup place" #("pickup place") "A place in the room for the parcel Reem moved.") card (Entity "item" "the current count card" #("count card" "card") "Faris's current count card.") first (Entity "feature" "the first counted parcel" #("first parcel") "One of the six separately counted parcels.") second (Entity "feature" "the second counted parcel" #("second parcel") "One of the six separately counted parcels.") third (Entity "feature" "the third counted parcel" #("third parcel") "One of the six separately counted parcels.") fourth (Entity "feature" "the fourth counted parcel" #("fourth parcel") "One of the six separately counted parcels.") fifth (Entity "feature" "the fifth counted parcel" #("fifth parcel") "One of the six separately counted parcels.") sixth (Entity "feature" "the pickup parcel" #("pickup parcel" "sixth parcel") "The particular parcel Reem moves to the pickup place.") strip (Entity "item" "the first count strip" #("first strip" "count strip") "Six on the shelf before a parcel moved.") note (Entity "item" "the count order note" #("count note" "note") "A note of the observed count order.")
         pocket (Entity "item" "Enzo's folded pocket" #("folded pocket" "spare pocket") "A small open pocket folded from stiff paper.")
         trial-strip (Entity "item" "the pocket test strip" #("test strip") "SIX BEFORE THE MOVE.")}
 :fixtures [shelf.id slip.id table pickup card first second third fourth fifth sixth strip trial-strip note] :open-holders {shelf.id "on" table "on" pickup "on" pocket "in"} :aliases {reem.id #("reem") faris.id #("faris") enzo.id #("enzo")}
 :answers {"how many parcels are on the shelf" count-answer "what is on the current count card" card-answer "where is the pickup parcel" (fn [w] (at-item w sixth)) "where is the stock slip" (fn [w] (at-item w slip.id)) "where is the current count card" (fn [w] (at-item w card)) "where is the spare pocket" (fn [w] (at-item w pocket))} :village v))
(defclass DispatchCount [story-type]
 (defn take [self item]
  (when (and (= item pocket) (not (in "give-pocket" self.story)))
   (raise (RuleError "Ask Enzo for his spare pocket.")))
  (.take (super) item))
 (defn description [self item] (cond (and (= item card) (in "five-card" self.story)) "Five on the shelf now; one parcel waits at pickup." (and (= item card) (in "six-card" self.story)) "Six on the shelf now, after the pickup parcel returned." (and (= item note) (in "five-end" self.story)) "Six before the move; five on the shelf and one at pickup after it." (and (= item note) (in "six-end" self.story)) "Six before the move; five after it; six again after the return." True (.description (super) item))))
(setv story-type DispatchCount)
(setv walkthroughs {"five-end" #("ask reem about the dispatch shelf" "go to eastgate parcel room" "count the shelf with reem" "move one parcel with reem" "count the shelf now with faris" "ask enzo about the count plans" "record the current five with faris" "write the five card with faris" "finish the five count with enzo") "six-end" #("ask reem about the dispatch shelf" "go to eastgate parcel room" "count the shelf with reem" "move one parcel with reem" "count the shelf now with faris" "ask enzo about the count plans" "choose the return count with faris" "return the pickup parcel with reem" "write the six card with faris" "finish the six count with enzo")})
(setv optional-walkthroughs
 {"five-end" #("ask reem about the dispatch shelf" "go to eastgate parcel room" "count the shelf with reem"
   "move one parcel with reem" "count the shelf now with faris" "ask enzo about the count plans"
   "test the folded pocket with enzo" "ask enzo for the spare pocket"
   "record the current five with faris" "write the five card with faris" "finish the five count with enzo")
  "six-end" #("ask reem about the dispatch shelf" "go to eastgate parcel room" "count the shelf with reem" "move one parcel with reem" "count the shelf now with faris" "ask enzo about the count plans" "ask reem about the shelf" "ask reem about the stock slip" "ask enzo about the first count" "ask faris about his count" "ask reem about the moved parcel" "ask enzo about the pickup place" "ask faris about the five card" "ask faris about the six card" "ask enzo about the table" "ask reem about the order" "ask enzo about the note" "ask reem what the count plans change" "choose the return count with faris" "return the pickup parcel with reem" "write the six card with faris" "finish the six count with enzo")})
(when (and (= __name__ "__main__") (in "--play" sys.argv)) (play-connected story-type))
