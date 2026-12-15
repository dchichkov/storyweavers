"Nell helps two groups settle the order of their hall turns."
(import sys)
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item play-connected])
(setv village (Village) hall (village.fact "dove-parish-hall") slate (village.fact "dove-parish-hall-kit-booking-slate") street (village.one hall.id "street") nell (village.fact "nell-reed") em (village.fact "em-daw") billy (village.fact "billy-dean") notice "hall-turn-note" slip "hall-exchange-slip")
(assert (= (get hall.fields "access") "public"))
(assert (in nell.id (hall.targets "stewards")))
(assert (= (slate.one "owner") hall.id))
(assert (= (slate.one "kept-at") hall.id))
(assert (slate.allowed? "shift" nell.id))
(assert (not (slate.allowed? "take" em.id)))
(setv entry-room street.id anchor-facts #("dove-parish-hall" "dove-parish-hall-kit-booking-slate" "dove-street" "nell-reed" "em-daw" "billy-dean"))
(defn result [w] (cond (in "swap-end" w.story) "The groups exchanged turns with both people's agreement: Billy at two and Em at three. Each must tell the other people." (in "keep-end" w.story) "The original booked turns remain: Em at two and Billy at three. Em will begin without the late reader, and Billy must finish before leaving." True "The hall turn order is not yet settled."))
(defn booking-state [w] (cond (in "swap-choice" w.story) "The hall slate now says Billy at two and Em at three, with the change agreed by both." (in "keep-choice" w.story) "The hall slate still says Em at two and Billy at three." True "The original slate says Em at two and Billy at three."))
(defn handoff [w] (if (in "make-slip" w.story) "Nell wrote that the agreed hall reading is at three and gave you a separate note. It records this booking only." "Nell has not made a separate note for the changed reading time."))
(setv story-type
 (connected-story "Two Turns on the Slate" street.id
  "Outside the public Dove Parish Hall, Nell has two booked turns to check. Em booked two for a reading; Billy booked three for a small board display. Em's reader may not arrive until three, and Billy now needs to leave soon after three. The hall has room for one group at a time. They can keep the original order, or exchange turns if both agree and can tell their groups. Nell keeps the hall's booking slate."
  "Read both booked turns, hear the costs, and settle the hall order together."
  {"keep-end" #("original-order" "The groups kept their original hall turns.") "swap-end" #("exchanged-order" "The groups exchanged their hall turns.")}
  #((Beat "invited" "ask-bookings" nell.id
      "Nell manages the public hall and invites everyone inside to see its booking slate. ‘Em has two for the reading, Billy has three for the board display. I won't change either turn without asking the person who booked it.’ Em says a reader may be late. Billy says he has to leave soon after three."
      "Nell invited the group to check the booked turns." :reveal #(#(nell.id hall.id) #(em.id hall.id) #(billy.id hall.id)) :pattern "ask ?thing about the turns")
    (Beat "read-slate" "read-slate" em.id
      "Inside the hall, Em reads the slate: reading at two, board display at three. Billy points to the line with his name. Nell keeps the slate at the hall; she may shift it while they read, but no visitor may take it. The two booked turns do not overlap. The problem is that the people using them have new time needs."
      "The original booked turns are Em at two and Billy at three." :after #("invited") :pattern "read the slate with ?thing")
    (Beat "hear-needs" "ask-needs" billy.id
      "Billy says his board display could start at two, but one helper expects three and will miss the beginning unless told. Em says the reading could start at three, when the late reader can join, but Em must tell the people who expect two. ‘I won't move your turn for you,’ Nell says. She asks both to agree before changing the slate."
      "A swap would help the late reader and Billy's departure but requires notes." :after #("read-slate") :pattern "ask ?thing about the time")
    (Beat "detail-hall" "detail-hall" nell.id
      "Nell says Dove Parish Hall is a public place, but the two groups booked separate turns for this room. Being public does not let a visitor take over a booked turn. She can manage the slate, and both people who made these booked turns must agree before she changes either line."
      "The group discussed hall." :after #("hear-needs") :pattern "ask ?thing about the hall")
    (Beat "detail-slate" "detail-slate" nell.id
      "The booking slate belongs to the hall and stays on its hook. Nell may shift it so the group can read and may write an agreed change. Em and Billy can point to their lines, but cannot take the slate away. A separate note can carry a confirmed time to someone outside the hall."
      "The group discussed slate." :after #("hear-needs") :pattern "ask ?thing about the slate")
    (Beat "detail-reading" "detail-reading" em.id
      "Em planned to read with a small group at two. One reader may only arrive at three. If the time stays at two, that reader can join when they come but may miss the beginning. If it moves to three, Em must tell everyone who expects the earlier start."
      "The group discussed reading." :after #("hear-needs") :pattern "ask ?thing about the reading")
    (Beat "detail-boards" "detail-boards" billy.id
      "Billy booked three to show a small board to his group. He now needs to leave soon after three. He can keep that turn and make the display short, or use two if Em agrees. One helper expects three and needs to hear about any earlier start."
      "The group discussed boards." :after #("hear-needs") :pattern "ask ?thing about the board display")
    (Beat "detail-reader" "detail-reader" em.id
      "Em does not want the reader to feel the group began without a thought for them. The reading can begin at two and welcome them later, but they may miss the first part. Moving the whole turn to three gives them a better chance to join from the start, provided the group is told."
      "The group discussed reader." :after #("hear-needs") :pattern "ask ?thing about the late reader")
    (Beat "detail-helper" "detail-helper" billy.id
      "Billy says the helper expects the display at three and is bringing a small board. An earlier start is possible, but Billy must tell the helper rather than assume they will see the slate. If the helper cannot arrive at two, Billy can begin with his own board and explain the change."
      "The group discussed helper." :after #("hear-needs") :pattern "ask ?thing about the helper")
    (Beat "detail-original" "detail-original" nell.id
      "Nell points to Em at two and Billy at three. The original lines are already known to their groups. Keeping them means no new time needs to be sent, but it leaves the late reader and Billy’s short display as real costs. She asks both people if they can accept those costs."
      "The group discussed original." :after #("hear-needs") :pattern "ask ?thing about the original order")
    (Beat "detail-exchange" "detail-exchange" nell.id
      "Nell says swapping is possible only if Em offers the two turn and Billy agrees to give up three. She will write the new order only after both say yes. The swap does not end either booking; it changes who uses which turn. Each person must tell the people who heard the old time."
      "The group discussed exchange." :after #("hear-needs") :pattern "ask ?thing about an exchange")
    (Beat "detail-overlap" "detail-overlap" em.id
      "Em asks whether both groups could use the room at two. Billy says the reading needs to be heard and his boards need the same open wall. They try describing the space and agree it would not serve either group well. They will choose separate turns instead of assuming the groups can share."
      "The group discussed overlap." :after #("hear-needs") :pattern "ask ?thing about using the room together")
    (Beat "detail-time" "detail-time" billy.id
      "Billy says he must leave soon after three. A display that begins then must be short, with time left to put the boards away. At two he can show them without rushing, but his helper may miss the start if the message does not reach them. He can accept either plan with its cost."
      "The group discussed time." :after #("hear-needs") :pattern "ask ?thing what leaving early means")
    (Beat "detail-message" "detail-message" em.id
      "Em names the people who expect the reading at two. If the turn changes, Em will tell them it is at three. Billy will tell his own helper about two. Nell says the hall slate is the source of the agreed booking, but writing on it does not send a message to someone elsewhere."
      "The group discussed message." :after #("hear-needs") :pattern "ask ?thing who needs the new time")
    (Beat "detail-copy" "detail-copy" nell.id
      "Nell can write a separate note after an agreed change and check it against the slate. The hall slate will stay on its hook. The note can state the reading time for a person who needs it, but should not pretend that the whole reading group has already been told."
      "The group discussed copy." :after #("hear-needs") :pattern "ask ?thing about a separate note")
    (Beat "detail-ask" "detail-ask" billy.id
      "Billy says he will not assume Em can move just because three suits him. Em asks whether he can tell the helper about two. He says he can try and can start with his own board if the helper is late. Em says moving to three would suit the late reader, but the group must be told too."
      "The group discussed ask." :after #("hear-needs") :pattern "ask ?thing about agreeing")
    (Beat "detail-record" "detail-record" nell.id
      "Nell asks for the names and the start times, not a claim that all the people have received the new time. Billy says a separate message can carry the change. Em agrees to read the changed line before leaving, so a writing mistake does not become another wrong time."
      "The group discussed record." :after #("hear-needs") :pattern "ask ?thing what belongs on the slate")
    (Beat "detail-miss" "detail-miss" em.id
      "If the group keeps two, Em can welcome the reader when they arrive, but cannot promise to repeat everything at the beginning. Starting at three may let the reader hear from the start. Em says the other readers matter too: they should not wait at two without being told of a change."
      "The group discussed miss." :after #("hear-needs") :pattern "ask ?thing what the reader might miss")
    (Beat "detail-choice" "detail-choice" billy.id
      "Billy would like the earlier turn, though he must tell the helper. He can also keep three if Em prefers, by making the display short. Em says the later reading helps the late reader but needs a message. Nell waits for an actual shared choice, not just two things they want."
      "The group discussed choice." :after #("hear-needs") :pattern "ask ?thing which order he can accept")
    (Beat "keep-choice" "choose-keep" em.id
      "Em chooses to keep the two o'clock reading. The late reader may miss its beginning, but the people already told two need no new time. Billy agrees to keep three and make his display short enough to leave when needed. Nell leaves the original marks on the slate. Neither group has to send a change of time."
      "Em and Billy agreed to keep the original order." :after #("hear-needs") :group "order" :reveal #(#(notice hall.id)) :pattern "keep the booked order with ?thing")
    (Beat "keep-check" "check-keep" billy.id
      "Billy reads both lines back: Em at two, Billy at three. He tells Nell he will leave time to put the boards away before he goes. Em plans to begin the reading at two and welcome the late reader when they arrive. Neither promises the late reader will hear the beginning."
      "The original order stays and each group accepts its time cost." :after #("keep-choice") :pattern "check the original order with ?thing")
    (Beat "keep-end" "finish-keep" nell.id
      "Nell leaves the booking slate on its hook with the original two lines. Em has a note saying the reading starts at two; Billy has planned a shorter display at three. The late reader may miss the start, and Billy has less time for his boards, but the groups can follow the times already given to them."
      "The original booked turns remain in force." :after #("keep-check") :reveal #(#(notice em.id)) :pattern "finish the original order with ?thing")
    (Beat "swap-choice" "choose-swap" em.id
      "Em offers Billy the two o'clock turn and asks for three. Billy agrees, provided he tells his helper about the earlier start. Em agrees to tell the reading group about the later time. Nell asks each one again before wiping and writing again on the slate: Billy at two, Em at three. The change is real, but the two notes remain to be delivered."
      "Both people agreed to exchange the hall turns." :after #("hear-needs") :group "order" :reveal #(#(notice hall.id)) :pattern "exchange the turns with ?thing")
    (Beat "swap-check" "check-swap" billy.id
      "Billy reads his new line: board display at two. Em reads the other: reading at three. Nell points out that the booked turns still use separate turns. Billy will tell his helper about the earlier start; Em will tell the reading group about the later one. A changed slate alone will not reach people who were told the old time."
      "The exchanged times are checked and both groups need a message." :after #("swap-choice") :pattern "check the exchanged order with ?thing")
    (Beat "make-slip" "make-slip" nell.id
      "Nell writes a separate note: ‘Dove Parish Hall reading: three. Em and Billy agreed to exchange the two and three turns.’ Em reads it against the changed slate and confirms the time. Nell gives you the note to carry to someone who needs to know; the hall's original slate stays on its hook. The note records this one agreed booking, not every event at the hall."
      "Nell gave you a note confirming the agreed reading time of three." :after #("swap-check") :reveal #(#(slip "pack")) :pattern "ask ?thing for the reading time note")
    (Beat "swap-end" "finish-swap" nell.id
      "Nell leaves the changed slate at the hall. Em carries the reading time note for the group, and Billy will tell his helper to come at two. The late reader can join at three if told, and Billy can finish before he leaves. The people who heard the old times still need the notes; the change has not reached them by itself."
      "The exchanged booked turns are recorded; both notes remain to be sent." :after #("swap-check") :reveal #(#(notice em.id)) :pattern "finish the exchanged order with ?thing"))
  :rooms [street.id hall.id] :cast {nell.id street.id em.id street.id billy.id street.id}
  :props {slate.id hall.id notice None slip None}
  :local {notice (Entity "item" "the group time note" #("time note") "A note for the reading group about its agreed time.") slip (Entity "item" "Nell's reading time note" #("reading time note" "hall note") "Nell's separate note confirms that Em's reading is at three after an agreed exchange.")}
  :fixtures [slate.id notice] :aliases {nell.id #("nell") em.id #("em") billy.id #("billy")}
  :answers {"what happened to the booked turns" result "what does the booking slate say" booking-state "what does nell's reading time note say" handoff "where is the booking slate" (fn [w] (at-item w slate.id)) "where is the group time note" (fn [w] (at-item w notice))} :village village))
(defclass HallBooking [story-type]
 (defn description [self item]
  (if (= item slate.id)
   (cond (in "swap-choice" self.story) "The hall booking slate says Billy's board display at two and Em's reading at three." True "The hall booking slate says Em's reading at two and Billy's board display at three.")
   (.description (super) item))))
(setv story-type HallBooking)
(setv walkthroughs {"keep-end" #("ask nell about the turns" "go to dove parish hall" "read the slate with em" "ask billy about the time" "keep the booked order with em" "check the original order with billy" "finish the original order with nell") "swap-end" #("ask nell about the turns" "go to dove parish hall" "read the slate with em" "ask billy about the time" "exchange the turns with em" "check the exchanged order with billy" "finish the exchanged order with nell")})
(setv optional-walkthroughs {"swap-end" #("ask nell about the turns" "go to dove parish hall" "read the slate with em" "ask billy about the time" "ask nell about the hall" "ask nell about the slate" "ask em about the reading" "ask billy about the board display" "ask em about the late reader" "ask billy about the helper" "ask nell about the original order" "ask nell about an exchange" "ask em about using the room together" "ask billy what leaving early means" "ask em who needs the new time" "ask nell about a separate note" "ask billy about agreeing" "ask nell what belongs on the slate" "ask em what the reader might miss" "ask billy which order he can accept" "exchange the turns with em" "check the exchanged order with billy" "ask nell for the reading time note" "finish the exchanged order with nell")})
(when (and (= __name__ "__main__") (in "--play" sys.argv)) (play-connected story-type))
