"Two Parcels at the Hatch"
(import sys)
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.adventures.network [ItemView])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story play-connected])
(setv village (Village) road (village.fact "east-avenue") room (village.fact "eastgate-parcel-room") queue (village.fact "eastgate-parcel-room-hatch-queue") marker (village.fact "eastgate-parcel-room-hatch-queue-location-marker") reem (village.fact "reem-moss") faris (village.fact "faris-moss") lia (village.fact "lia-kent") dairy (village.fact "milk-row-dairy") shelter (village.fact "gravel-bus-shelter") board "hatch-dispatch-board" public "hatch-lia-parcel" own "hatch-reem-parcel" lia-note "hatch-lia-first-note" own-note "hatch-own-first-note" offer-note "hatch-shelter-offer-note")
(assert (= road.id (room.one "street")))
(assert (= room.id (queue.one "building")))
(assert (= "public" (get room.fields "access") (get queue.fields "access")))
(assert (room.allowed? "manage" reem.id))
(assert (= queue.id (marker.one "kept-at")))
(assert (marker.allowed? "shift" reem.id))
(assert (= reem.id (faris.one "parent")))
(assert (in lia.id (dairy.targets "stewards")))
(assert (= "public" (get shelter.fields "access")))
(defn plan-answer [w] (cond (in "finish-offer" w.story) "Faris took Lia's parcel toward the dairy. Reem kept her own parcel for the agreed shelter meeting after closing; Bina has not received it yet." (in "finish-lia" w.story) "Faris took Lia's parcel toward the dairy. Reem kept her own parcel and will arrange its trip later." (in "finish-own" w.story) "Faris took Reem's parcel toward the shelter. Lia agreed to collect her parcel later; Reem kept it at the hatch." True "The two dispatch promises have not yet been arranged."))
(defn parcel-answer [w] (cond (= (.get w.positions public) faris.id) "Faris has Lia's parcel for the dairy; receipt has not yet been confirmed." (= (.get w.positions public) reem.id) "Reem holds Lia's parcel at the hatch." True "Lia's parcel is at the hatch while the plans are discussed."))
(defn offer-answer [w] (if (in "use-shelter-offer" w.story) "Bina's card records that she agreed to receive Reem's small parcel at the shelter after the Parcel Room closes today. It does not prove delivery or grant a queue place." "No shelter receipt offer has been used."))
(setv story-type (connected-story "Two Parcels at the Hatch" road.id
 "Outside Eastgate Parcel Room, Reem has two promises and Faris can make only one trip before the hatch closes. Lia's parcel needs to go to the dairy; Reem also wants her own small parcel to reach Bina at the shelter. Lia can wait if asked, and the group needs to confirm the plan for Reem's parcel at the hatch."
 "Ask the people affected, then choose which trip Faris makes and record what still waits."
 {"finish-lia" #("finish-lia" "Faris takes Lia's parcel; Reem arranges her own later.") "finish-own" #("finish-own" "Faris takes Reem's parcel; Lia agrees to collect later.")}
 #(
 (Beat "ask-reem" "ask-reem" reem.id
 "Reem explains the two promises at the Parcel Room hatch. Lia's closed parcel names her at the dairy. Reem has her own small parcel she hoped Bina could receive at Gravel Bus Shelter. Faris can make one trip before the hatch closes, not both. ‘I will not count either as delivered until the person receives it,’ Reem says. Lia is here and can say whether she is willing to wait."
 "Reem needs one trip for Lia's parcel and another arrangement for her own." :pattern "ask ?thing about the parcels")
 (Beat "enter-hatch" "enter-hatch" reem.id
 "Reem leads the group to the public hatch queue. The location marker belongs to the Parcel Room and stays at the queue; it does not give a new place to a parcel or a person. She sets the two closed parcels on a separate board where Faris can read their names. Lia stands beside the board while Reem asks what she can agree to. The passage through the queue remains clear."
 "Reem opens the public hatch discussion and keeps the queue marker in place." :pattern "visit the hatch with ?thing" :after #("ask-reem") :reveal #(#(reem.id queue.id) #(faris.id queue.id) #(lia.id queue.id) #(board queue.id) #(public board) #(own board)))
 (Beat "ask-lia" "ask-lia" lia.id
 "Lia says Faris can bring her parcel to the dairy now, or she can collect it from Reem later after her work. She agrees to wait only if Reem keeps it at the hatch and tells her which plan was chosen. ‘Please do not send it somewhere else and call that my agreement,’ she says. Reem repeats the two options, and Lia confirms them."
 "Lia agrees to delivery at the dairy now or collection from Reem later." :pattern "ask ?thing about her parcel" :after #("enter-hatch"))
 (Beat "ask-faris" "ask-faris" faris.id
 "Faris says he can carry one closed parcel on the available trip. If he takes Lia's, he will ask for her at the dairy and bring it back if she is not there or cannot receive it. If he takes Reem's, he will ask for Bina at the shelter and bring it back if they do not meet. ‘Going there is not the same as handing it over,’ he says. Reem agrees to record only the trip they actually choose."
 "Faris can carry one parcel and will return it if the named person cannot receive it." :pattern "ask ?thing about the trip" :after #("ask-lia"))
 (Beat "check-parcels" "check-parcels" reem.id
 "Reem checks the names and places on the closed parcels. One is for Lia at the dairy; the other is Reem's small parcel for Bina to receive at the shelter. Faris repeats the names without opening either parcel. Lia asks where hers waits if Faris takes the other. ‘With me at the hatch,’ Reem says. Reem's own parcel also needs a separate plan if Faris takes Lia's."
 "The parcels have different places to reach and each needs a named waiting plan." :pattern "check the parcels with ?thing" :after #("ask-faris"))
 (Beat "compare-plans" "compare-plans" reem.id
 "Reem compares the immediate trips. Faris can take Lia's parcel and leave Reem to arrange her own later. Or he can take Reem's parcel while Lia collects hers later as she agreed. Neither is a completed handoff yet. Faris asks Reem to name the person and return plan on the note, not just write ‘sent.’ Lia agrees, and the group is ready to choose."
 "Either immediate trip leaves another parcel waiting under an explicit plan." :pattern "compare the trips with ?thing" :after #("check-parcels"))
 (Beat "choose-lia" "choose-lia" reem.id
 "Reem chooses Lia's dairy trip. Faris takes Lia's parcel and repeats that he will ask for her and return it if they do not meet. Reem keeps her own parcel and writes that its trip still needs arranging; she will not assume Bina is at the shelter. Lia agrees to the dairy plan. The note identifies what is carried and what remains."
 "Faris takes Lia's parcel; Reem keeps her own for a later arrangement." :pattern "send lia parcel with ?thing" :after #("compare-plans") :group "choice" :reveal #(#(public faris.id) #(own reem.id) #(lia-note board)))
 (Beat "choose-own" "choose-own" reem.id
 "Reem chooses the shelter trip for her own parcel. Faris takes it and agrees to ask for Bina, returning it if he cannot hand it to her. Lia confirms that she will collect her parcel later from Reem at the hatch. Reem keeps Lia's parcel and writes both the collection plan and Faris's return condition on the note."
 "Faris takes Reem's parcel; Lia agrees to collect hers later from Reem." :pattern "send reem parcel with ?thing" :after #("compare-plans") :group "choice" :reveal #(#(own faris.id) #(public reem.id) #(own-note board)))
 (Beat "finish-lia" "finish-lia" faris.id
 "Faris reads the note and leaves with Lia's closed parcel for the dairy. Lia says she will meet him there; if the meeting fails, he will return the parcel to Reem. Reem holds her own parcel for later; the notes show whether a meeting has been agreed. The hatch note says ‘toward the dairy,’ not ‘delivered,’ and the queue marker remains where it belongs."
 "Faris leaves with Lia's parcel; Reem's parcel still needs a trip." :pattern "finish the dairy trip with ?thing" :after #("choose-lia") :group "ending" :reveal #(#(faris.id road.id)))
 (Beat "finish-own" "finish-own" faris.id
 "Faris reads the note and leaves with Reem's closed parcel for the shelter. He will ask for Bina and return the parcel if they do not meet. Lia repeats that she will collect her parcel later; Reem keeps it at the hatch. The note says which person is expected to receive each parcel and does not claim either handoff has happened."
 "Faris leaves with Reem's parcel; Lia's waits for her agreed collection." :pattern "finish the shelter trip with ?thing" :after #("choose-own") :group "ending" :reveal #(#(faris.id road.id)))
 (Beat "ask-marker" "ask-marker" reem.id
 "You ask whether the queue marker can stand for a parcel's place. Reem says it belongs to the Parcel Room and marks the hatch queue; she can shift it as steward, but it is not a token for a parcel. The two plan notes are separate. Lia agrees that her place and her parcel's destination should be discussed rather than inferred from where the marker happens to sit."
 "The hatch queue marker stays in place and does not settle either parcel plan." :pattern "ask ?thing about the marker" :after #("enter-hatch"))
 (Beat "ask-return" "ask-return" faris.id
 "Faris practices the return condition: ask for the named person, hand over only if they can receive the parcel, and bring it back to Reem if they do not meet. Lia says she can receive hers at the dairy if that trip is chosen. Reem says a destination on paper is not proof that a person is waiting there. Faris repeats both names and keeps the parcels closed."
 "Faris will return a parcel if the named handoff cannot happen." :pattern "ask ?thing about returning a parcel" :after #("ask-faris"))
 (Beat "ask-wait" "ask-wait" lia.id
 "Lia asks where her parcel will be if she agrees to collect later. Reem points to her own place at the hatch and says she will keep it there, not send it with an unnamed person. Lia says that makes her offer to wait workable. She asks to hear the final choice before leaving; Reem agrees. The parcel remains closed while the group compares the trips."
 "Lia's later collection depends on Reem keeping her parcel at the hatch." :pattern "ask ?thing about waiting" :after #("ask-lia"))
 (Beat "ask-own" "ask-own" reem.id
 "Reem explains that the small parcel is her own and Bina is the person she hoped would receive it. A shelter address does not establish that Bina will be there or has agreed to a later meeting. If Faris takes it now, he must ask for her; if it stays, Reem needs another arrangement. Faris says he can carry a written agreement, but only for the place and time it actually names."
 "Reem's own parcel needs a checked receipt plan, not just a shelter address." :pattern "ask ?thing about her own parcel" :after #("check-parcels"))
)
 :rooms [road.id room.id queue.id] :cast {reem.id road.id faris.id road.id lia.id road.id} :props {marker.id queue.id board None public None own None lia-note None own-note None offer-note None}
 :local {board (Entity "feature" "dispatch board" #("board") "A board for the two parcels and the chosen plan.") public (Entity "item" "Lia's parcel" #("lia parcel") "A closed parcel for Lia at the dairy.") own (Entity "item" "Reem's parcel" #("reem parcel") "Reem's closed small parcel for Bina to receive.") lia-note (Entity "item" "dairy trip note" #("note") "Faris carries Lia's parcel toward the dairy; Reem keeps her own parcel for later; check for a separate meeting note.") own-note (Entity "item" "shelter trip note" #("note") "Faris carries Reem's parcel toward Bina; Lia will collect hers later from Reem.") offer-note (Entity "item" "later shelter note" #("note") "Faris takes Lia's parcel; Reem keeps her own for Bina at the shelter after closing, with receipt still to happen.")}
 :fixtures [marker.id board public own lia-note own-note offer-note] :open-holders {board "on"} :aliases {reem.id #("reem") faris.id #("faris") lia.id #("lia") queue.id #("hatch queue")}
 :answers {"plan" plan-answer "parcel" parcel-answer "offer" offer-answer} :village village))
(defclass HatchDispatch [story-type]
 (setv import-views {#("eastgate-shelter-reunion" "bina-shelter-receipt-offer") (ItemView "bina-offer-here" (Entity "item" "Bina's shelter receipt offer" #("receipt offer") "Bina agreed to receive Reem's small parcel at the shelter after the Parcel Room closes today; Reem accepted."))}
       linked-outcomes {"story" {"finish-offer" #("finish-offer" "Faris takes Lia's parcel; Reem keeps her own for Bina's agreed later shelter meeting.")}}
       beats (+ story-type.beats #((Beat "use-shelter-offer" "use-shelter-offer" reem.id
        "You show Reem Bina's card. Reem recognizes the offer they agreed after meeting again at the shelter: Bina will receive her small parcel there after the Parcel Room closes today. Lia asks if that means Bina has it already. ‘No,’ Reem says. ‘I still have to meet her and hand it over.’ Reem can now plan that later handoff while Faris takes Lia's parcel on the available trip. The card gives no place in this queue."
        "Bina's card establishes the agreed later meeting, not delivery or a place in the queue." :pattern "show the receipt offer to ?thing" :after #("compare-plans") :carry #("bina-offer-here"))
       (Beat "choose-offer" "choose-offer" reem.id
        "Reem chooses Faris's dairy trip and the later shelter meeting. Faris takes Lia's parcel and agrees to ask for her and return it if they do not meet. Reem keeps her own parcel until she meets Bina at the shelter after the Parcel Room closes. Lia agrees to the dairy trip. Reem writes both plans and leaves the receipt itself to be confirmed later."
        "Faris takes Lia's parcel; Reem keeps her own for the agreed later shelter meeting." :pattern "use the later meeting with ?thing" :after #("use-shelter-offer") :group "choice" :reveal #(#(public faris.id) #(own reem.id) #(offer-note board)))
       (Beat "finish-offer" "finish-offer" faris.id
        "Faris reads the note and leaves with Lia's parcel for the dairy, with the return condition if they do not meet. Reem holds her own parcel for the agreed shelter meeting after closing. Bina has offered to receive it, but no transfer has happened yet. Lia knows her dairy plan, and Reem has a specific later time and place instead of an unmade arrangement."
        "Faris leaves for Lia; Reem retains her parcel pending Bina's agreed later receipt." :pattern "finish the later meeting plan with ?thing" :after #("choose-offer") :group "ending" :reveal #(#(faris.id road.id)))))))
(setv story-type HatchDispatch entry-room road.id anchor-facts #("east-avenue" "eastgate-parcel-room" "eastgate-parcel-room-hatch-queue" "eastgate-parcel-room-hatch-queue-location-marker" "reem-moss" "faris-moss" "lia-kent" "milk-row-dairy" "gravel-bus-shelter") walkthroughs {"finish-lia" #("ask reem about the parcels" "visit the hatch with reem" "go to eastgate parcel room" "go to hatch queue" "ask lia about her parcel" "ask faris about the trip" "check the parcels with reem" "compare the trips with reem" "send lia parcel with reem" "finish the dairy trip with faris") "finish-own" #("ask reem about the parcels" "visit the hatch with reem" "go to eastgate parcel room" "go to hatch queue" "ask lia about her parcel" "ask faris about the trip" "check the parcels with reem" "compare the trips with reem" "send reem parcel with reem" "finish the shelter trip with faris")})
(setv optional-walkthroughs {"finish-own" #("ask reem about the parcels" "visit the hatch with reem" "go to eastgate parcel room" "go to hatch queue" "ask reem about the marker" "ask lia about her parcel" "ask lia about waiting" "ask faris about the trip" "ask faris about returning a parcel" "check the parcels with reem" "ask reem about her own parcel" "compare the trips with reem" "send reem parcel with reem" "finish the shelter trip with faris")})
(when (and (= __name__ "__main__") (in "--play" sys.argv)) (play-connected story-type))
