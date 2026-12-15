"A Parcel for the Reading"
(import sys)
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.adventures.network [ItemView])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story play-connected])
(setv village (Village) room (village.fact "eastgate-parcel-room") reem (village.one room.id "stewards") shelf (village.fact "eastgate-parcel-room-dispatch-shelf") stock (village.fact "eastgate-parcel-room-dispatch-shelf-stock-slip") street (village.one room.id "street") faris (village.fact "faris-moss") parcel "reading-page-parcel" note "reading-parcel-note" time-note "reading-time-check" message "reading-hall-message")
(assert (= "public" (get room.fields "access") (get shelf.fields "access")))
(assert (= room.id (shelf.one "building") (stock.one "owner")))
(assert (= shelf.id (get (village.initial-placement stock.id) 0)))
(assert (stock.allowed? "shift" reem.id))
(assert (room.allowed? "manage" reem.id))
(defn result-answer [w]
 (cond
  (in "finish-carry" w.story)
    (if (= (.get w.positions time-note) faris.id)
      "Faris left with the parcel and the checked time. He aims to reach Dove Parish Hall before Em reads at three. Reem keeps the dispatch note."
      "Faris left with the parcel. He will ask for Em at Dove Parish Hall. Reem keeps the dispatch note.")
  (in "finish-hold" w.story) "Reem holds the parcel at the Parcel Room. Faris has left with a message for Em."
  True "Reem and Faris have not chosen how to get the parcel to Em."))
(defn schedule-answer [w] (cond (in "used-exchange-slip" w.story) "Nell's exchange slip confirms Em's reading at Dove Parish Hall at three; Faris will aim to arrive before that reading and still check where to hand over the parcel." (in "ask-time" w.story) "The group has not confirmed the reading time, so Faris will ask Em instead of assuming one." True "The reading time has not been checked."))
(defn stock-answer [w] "Reem manages the Parcel Room and keeps its dispatch stock slip at the shelf; the visitor does not take it.")
(setv story-type
 (connected-story "A Parcel for the Reading" room.id
 "At Eastgate Parcel Room, Reem has a small parcel of pages for Em at Dove Parish Hall. Faris can carry it toward the hall or take a message asking Em when to collect it. They need to keep the address and contents together and be honest about what they know of Em's reading time."
 "Check the parcel and agree whether Faris will carry it or take a message."
 {"finish-carry" #("finish-carry" "Faris carries the parcel toward the hall.") "finish-hold" #("finish-hold" "Reem holds the parcel while Faris carries a message.")}
 #((Beat "ask-reem" "ask-reem" reem.id
    "Reem brings a small parcel of pages to the Parcel Room counter. ‘This is for Em at Dove Parish Hall,’ she says. ‘Faris can take it toward the hall, or I can hold it here while Faris asks when Em can collect it. Before we choose, I want the address checked and the dispatch note to say which plan we actually made.’"
    "Reem offered to dispatch the parcel with Faris or hold it pending Em's reply." :pattern "ask ?thing about the parcel" :reveal #(#(parcel room.id) #(note room.id)))
   (Beat "ask-faris" "ask-faris" faris.id
    "Faris reads the name on the parcel. ‘I can carry it, but I don't know where Em will be inside the hall,’ he says. Reem agrees that going to the hall is not the same as finding Em. If he takes the parcel, he should ask for her and bring it back if they cannot agree a handoff. If he takes a message, Reem will keep the parcel at the room."
    "Faris can carry the parcel or a message and will not claim a handoff before meeting Em." :pattern "ask ?thing about the trip" :after #("ask-reem"))
   (Beat "check-address" "check-address" reem.id
    "Reem reads the parcel's address aloud: Em, Dove Parish Hall. Faris matches the name and place with the dispatch note. Reem points out that an address gives a destination, not a reading time or a promise that Em is waiting at the door. She keeps the pages wrapped and leaves a space on the note for whichever plan the group chooses."
    "Reem and Faris matched Em and Dove Parish Hall on the parcel and dispatch note." :pattern "check the address with ?thing" :after #("ask-faris"))
   (Beat "check-shelf" "check-shelf" reem.id
    "Reem checks the Dispatch Shelf stock slip against the parcel she brought out. The slip stays with the Parcel Room; she can shift it as the person managing the service, but it is not a message for Em. She shows Faris the separate dispatch note, where she can record whether this parcel leaves or remains here. Faris agrees not to take the shelf slip."
    "Reem checked the service stock slip and kept it at the Dispatch Shelf." :pattern "check the dispatch shelf with ?thing" :after #("check-address"))
   (Beat "ask-time" "ask-time" faris.id
    "Faris asks what time Em will read. Reem has the hall address but no confirmed time on the parcel label. ‘Don't guess from the address,’ she says. Faris can ask Em when he reaches the hall or carry a message asking her to reply. A checked time from the hall could help him plan, but it would not prove Em is at the door now."
    "The parcel label identifies the hall but does not confirm the reading time." :pattern "ask ?thing about the reading time" :after #("check-shelf"))
   (Beat "compare" "compare" reem.id
    "Reem compares the two uses of the Parcel Room. If Faris carries the parcel, it leaves her care and he must ask for Em at the hall. If he carries a message, she can hold the parcel at the room until Em replies, but Em will not have the pages yet. Faris agrees that neither plan is a completed delivery."
    "Reem compared sending the parcel with holding it pending a reply." :pattern "compare the two plans with ?thing" :after #("ask-time"))
   (Beat "check-wrap" "check-wrap" faris.id
    "Faris checks that the address is attached to the wrapped pages. Reem asks him not to open the parcel to prove what is inside: she prepared it and has already named the contents. He can see that the address and parcel stay together when lifted. Reem leaves the wrapping closed and writes the intended destination on the separate note."
    "Faris checked that the address stayed with the wrapped pages." :pattern "check the wrapping with ?thing" :after #("compare"))
   (Beat "agree-return" "agree-return" reem.id
    "Reem and Faris agree on the return: if he carries the parcel and cannot arrange a handoff, he will bring it back to the Parcel Room. If he carries a message instead, he will bring Em's answer back before Reem releases the parcel. Reem will write only the chosen action on the dispatch note. The service can keep track of one parcel without pretending it has already arrived."
    "Reem and Faris agreed how to return the parcel or bring back Em's answer." :pattern "agree the return with ?thing" :after #("check-wrap"))
   (Beat "choose-carry" "choose-carry" faris.id
    "You choose the carry. Reem writes ‘with Faris for Em at Dove Parish Hall’ on the dispatch note and gives him the wrapped parcel. Faris checks the address one more time. He will ask for Em at the hall and return the parcel if he cannot arrange the handoff. Reem keeps the service note."
    "Reem sent the parcel with Faris and kept the dispatch note." :pattern "choose the carry with ?thing" :after #("agree-return") :group "plan" :reveal #(#(parcel faris.id) #(note reem.id)))
   (Beat "finish-carry" "finish-carry" faris.id
    "Faris sets off with the parcel and the checked hall address. Reem keeps the dispatch note at the Parcel Room, so she can see who has the pages and why. Faris has not yet met Em; he will ask at the hall and bring the parcel back if the handoff cannot be agreed."
    "Faris carries the parcel toward the hall; Reem retains the dispatch note." :pattern "finish the carry with ?thing" :after #("choose-carry") :group "ending" :reveal #(#(faris.id street.id)))
   (Beat "choose-hold" "choose-hold" reem.id
    "You choose to leave the parcel at the Parcel Room. Reem writes ‘held here, waiting for Em's reply’ on the dispatch note. She gives Faris a separate message asking when and where he can pass the pages to Em. Faris reads the question back and takes the message."
    "Reem held the parcel and gave Faris a message asking Em when to collect it." :pattern "choose the hold with ?thing" :after #("agree-return") :group "plan" :reveal #(#(parcel reem.id) #(note reem.id) #(message faris.id)))
   (Beat "finish-hold" "finish-hold" faris.id
    "Faris sets off with the message. Reem keeps the wrapped parcel at the Parcel Room and notes that the reply is still due. Em has not yet received the pages. Faris will ask at the hall and bring her answer back before Reem releases the parcel."
    "Reem holds the parcel while Faris takes the message to the hall." :pattern "finish the hold with ?thing" :after #("choose-hold") :group "ending" :reveal #(#(faris.id street.id)))
   (Beat "ask-address" "ask-address" faris.id
    "Faris reads the hall name again and asks whether the address also says where Em will stand. Reem points out that it names the building only. He can ask at the hall rather than leaving the parcel on a step. If he cannot find a person who can help arrange the handoff, their agreed return plan keeps the parcel accounted for."
    "Faris distinguished the hall address from a specific handoff place." :pattern "ask ?thing about the hall address" :after #("check-address"))
   (Beat "ask-stock" "ask-stock" reem.id
    "Reem explains that the Dispatch Shelf stock slip is a service record, while the parcel note records this particular choice. She checks the shelf entry and puts the stock slip back before discussing a handoff. Faris says he will not write a reading time on the stock slip. The visitor may see the check without taking the room's record."
    "Reem kept the service stock slip separate from this parcel's note." :pattern "ask ?thing about the stock slip" :after #("check-shelf"))
   (Beat "ask-unknown" "ask-unknown" faris.id
    "Faris tries to remember a time he heard. Reem taps the parcel label. ‘This tells you where to go. We keep a checked reading time on its own note.’ Faris will use a note from Nell if he has one. He can ask Em at the hall if he needs to check the time himself."
    "Reem keeps a checked reading time separate from the parcel's address." :pattern "ask ?thing about an uncertain time" :after #("ask-time"))
   (Beat "ask-held" "ask-held" reem.id
    "Reem points to a place at the Parcel Room where she can hold the wrapped pages while waiting for Em's answer. She will keep the address with them. Faris asks if holding the parcel means Em has already received it. Reem says no; the dispatch note will say it is here until the actual handoff takes place."
    "Reem can hold the parcel with its address at the room without claiming delivery." :pattern "ask ?thing about holding the parcel" :after #("compare"))
   (Beat "ask-message" "ask-message" faris.id
    "Faris suggests that the message ask when and where Em would like the pages. Reem agrees to write that question separately from the service note. He will bring the answer back rather than decide for Em at the hall. The message carries no pages; Reem remains responsible for the parcel while it stays here."
    "Faris will ask Em when and where she wants the pages if the parcel is held." :pattern "ask ?thing about the message" :after #("compare"))
   (Beat "ask-wrap" "ask-wrap" reem.id
    "Reem lifts the parcel by its wrapping and checks that the address stays attached. Faris asks whether they should add another name to the outside. Reem says the existing name and hall are the information she can confirm; adding another would need a separate agreement. They keep the pages closed and the destination visible."
    "Reem kept the existing address attached without adding an unconfirmed name." :pattern "ask ?thing about the address on the parcel" :after #("check-wrap"))
   (Beat "ask-not-found" "ask-not-found" faris.id
    "Faris asks what to do if he cannot find Em. Reem repeats that the parcel comes back to the Parcel Room if he is carrying it. If he carries only the question, he can return with the answer that he did not find her. Either report is useful; neither is the same as saying the pages were delivered."
    "Faris can report that he did not find Em and return any parcel he carried." :pattern "ask ?thing about not finding em" :after #("agree-return"))
   (Beat "ask-note" "ask-note" reem.id
    "Reem points to the dispatch note and names its two possible lines: with Faris for Em, or held here while Faris asks. She will enter one after the choice, not both. Faris says the note should stay with the room in either case; a separate message can travel if they choose the hold. Reem agrees."
    "Reem will retain one dispatch note and use a separate message for a question." :pattern "ask ?thing about the dispatch note" :after #("agree-return"))
   (Beat "ask-service" "ask-service" reem.id
    "You ask why the parcel cannot simply be left at the room without a note. Reem says another worker needs to know whether it is waiting for Em or has gone out with Faris. The Parcel Room can hold or send it, but the record should follow the actual action. She will check the stock slip herself and keep that separate from the plan for these pages."
    "Reem explained how the Parcel Room records a hold or a carry." :pattern "ask ?thing about the parcel room" :after #("agree-return"))
   (Beat "ask-choice" "ask-choice" faris.id
    "Faris is willing to carry the wrapped pages or ask Em to arrange collection. Reem is willing to release them to him for the carry or keep them while he asks. They invite you to choose one plan. Both require a later conversation with Em, and both preserve the address."
    "Faris and Reem agreed that either plan requires a later conversation with Em." :pattern "ask ?thing which plan to use" :after #("agree-return"))
   (Beat "ask-access" "ask-access" reem.id
    "You ask to take the Dispatch Shelf stock slip with the parcel. Reem says the Parcel Room is public, but she manages its records and keeps the slip at the shelf. The parcel and a separate dispatch note are enough for this task. She can show the slip while checking the service, but that is not permission to remove it."
    "Reem kept the service stock slip at the shelf and used a separate note." :pattern "ask ?thing about the service record" :after #("check-shelf")))
 :rooms [room.id shelf.id street.id] :cast {reem.id room.id faris.id room.id}
 :props {stock.id None parcel None note None time-note None message None}
 :local {message (Entity "feature" "the message for Em" #("message") "A question asking Em when she can collect the parcel.") parcel (Entity "feature" "the parcel of pages" #("parcel") "Wrapped pages for Em at Dove Parish Hall.") note (Entity "feature" "the dispatch note" #("dispatch note") "A separate record for the chosen parcel plan.") time-note (Entity "feature" "the checked reading time" #("time note") "Em's reading at Dove Parish Hall is at three; the handoff place still needs checking.")}
 :fixtures [stock.id parcel note time-note message] :aliases {reem.id #("reem") faris.id #("faris")}
 :answers {"what happened to the parcel" result-answer "what is known about the reading time" schedule-answer "where is the dispatch stock slip" stock-answer} :village village))
(defclass ParcelReading [story-type]
 (setv import-views {#("dovecote-hall-booking" "hall-exchange-slip") (ItemView "borrowed-hall-exchange-slip" (Entity "item" "Nell's reading time note" #("reading time note" "exchange slip") "Nell's note, checked against the hall slate, says Em's reading at Dove Parish Hall is at three."))}
       beats (+ story-type.beats #((Beat "used-exchange-slip" "use-exchange-slip" faris.id
         "You show Faris Nell's reading time note. He reads that Em's reading at Dove Parish Hall is at three, and Reem writes the checked time on a separate planning note and gives it to Faris. He agrees to aim to reach the hall before the reading if he carries the parcel. They still need to ask where to meet Em, and the slip does not prove that everyone heard about the change. Faris returns Nell's note to you."
         "Faris used Nell's note to plan around Em's three o'clock reading, while leaving the handoff place to be checked." :after #("ask-time") :carry #("borrowed-hall-exchange-slip") :reveal #(#(time-note faris.id)) :pattern "show the reading time note to ?thing")))
       answers (| story-type.answers {"how did nell's note help" (fn [w] (if (in "used-exchange-slip" w.story) "It confirmed Em's reading at Dove Parish Hall at three, so Faris can aim to arrive before it; it did not establish a handoff place." "Faris has not used Nell's reading time note."))})))
(setv story-type ParcelReading entry-room room.id anchor-facts #("eastgate-parcel-room" "eastgate-parcel-room-dispatch-shelf" "eastgate-parcel-room-dispatch-shelf-stock-slip" "reem-moss" "faris-moss" "east-avenue")
 walkthroughs {"finish-carry" #("ask reem about the parcel" "ask faris about the trip" "check the address with reem" "check the dispatch shelf with reem" "ask faris about the reading time" "compare the two plans with reem" "check the wrapping with faris" "agree the return with reem" "choose the carry with faris" "finish the carry with faris") "finish-hold" #("ask reem about the parcel" "ask faris about the trip" "check the address with reem" "check the dispatch shelf with reem" "ask faris about the reading time" "compare the two plans with reem" "check the wrapping with faris" "agree the return with reem" "choose the hold with reem" "finish the hold with faris")})
(setv optional-walkthroughs {"finish-carry" #("ask reem about the parcel" "ask faris about the trip" "check the address with reem" "ask faris about the hall address" "check the dispatch shelf with reem" "ask reem about the service record" "ask reem about the stock slip" "ask faris about the reading time" "ask faris about an uncertain time" "compare the two plans with reem" "ask reem about holding the parcel" "ask faris about the message" "check the wrapping with faris" "ask reem about the address on the parcel" "agree the return with reem" "ask faris about not finding em" "ask reem about the dispatch note" "ask reem about the parcel room" "ask faris which plan to use" "choose the carry with faris" "finish the carry with faris")})
(when (and (= __name__ "__main__") (in "--play" sys.argv)) (play-connected story-type))
