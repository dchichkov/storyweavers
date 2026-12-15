"Ula helps two groups resolve what they heard about a room time."
(import sys)
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.adventures.network [ItemView])
(import storylisps.rules [RuleError])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item play-connected])
(import storylisps.village.worlds.coppermead_blank_peg_time [time-copy time-copy-detail])
(setv v (Village) slate (v.fact "copper-notice-room-kit-booking-slate") room (v.one slate.id "owner") road (v.one room.id "street") ula (v.fact "ula-dunn") selma (v.fact "selma-kaur") nila (v.fact "nila-kaur") ren (v.fact "ren-tan") table "slate-hear-table" three "slate-hear-three" four "slate-hear-four" reading "slate-hear-reading" readcard "slate-hear-read-card" writing "slate-hear-writing" talk "slate-hear-talk" waiting "slate-hear-waiting" shared "slate-hear-shared" sheet "slate-hear-sheet" mark "slate-hear-practice-mark" note "slate-hear-note")
(setv cloth "ren-writing-cloth" writing-board "slate-writing-board"
      cloth-description "Ren's folded writing cloth from Copper Notice Room. It is soft and lies flat when unfolded.")
(setv borrowed-time "slate-borrowed-four-note" nila-time "slate-nila-leads-card"
      ren-time "slate-ren-three-card" reading-waits "slate-reading-waits-card")
(assert (= (get room.fields "access") "public"))
(assert (room.allowed? "manage" ula.id))
(assert (= (slate.one "kept-at") room.id))
(assert (slate.allowed? "shift" ula.id))
(assert (slate.allowed? "lend" ula.id))
(assert (= (nila.one "grandparent") selma.id))
(assert (in ren.id (ula.targets "neighbor")))
(assert (in selma.id (ula.targets "neighbor")))
(setv entry-room road.id anchor-facts #("copper-notice-room-kit-booking-slate" "copper-notice-room" "bell-green" "ula-dunn" "selma-kaur" "nila-kaur" "ren-tan"))
(defn hearing [w] (cond (in "compare" w.story) "Selma heard that three might be free; Ren heard Ula would keep it open while checking. Ula says she did not confirm a booking to either group." (in "heard-ren" w.story) "Ren recalls that Ula would keep three open while checking; the group has not yet compared both accounts." (in "heard-selma" w.story) "Selma recalls hearing that three might be free; Ren has not yet given his account." True "The group has not yet compared what Selma and Ren heard."))
(defn test-answer [w] (cond (in "quiet-test" w.story) "Nila read while Ren wrote without speaking; Selma heard her words in that one short test." (in "overlap-test" w.story) "When Nila read and Ren spoke at the same time, Selma missed one word in that short test." True "The group has not yet tried the two activities together."))
(defn booking [w] (cond (in "share-commit" w.story) "At three the groups share a short reading and silent writing; at four Ren's group may talk. Selma and Ren agreed." (in "separate-commit" w.story) "Selma's group uses three; Ren's group returns at four. Selma and Ren agreed." True "Ula has not yet entered an agreed booking on the slate."))
(defn setup-answer [w] (cond (in "share-commit" w.story) "The reading and writing places are set in the room. Ren's practice sheet remains at the writing place." (in "separate-commit" w.story) "The reading place stays ready. Ren has his practice sheet and will return at four." (in "quiet-test" w.story) "Ren's practice sheet is at the writing place after the quiet test; the groups have not chosen a booking." (in "set-up" w.story) "A reading place and a writing place are ready for the short test." True "Ula has not yet set out the two practice places."))
(setv story-type (connected-story "What Was Said About Three" road.id
 "Selma and Ren each heard Ula discuss three o'clock at the Copper Notice Room. Ula asks what each person heard before recording any plan. Nila and Ren try a short overlap so both groups can decide whether a quiet shared start works, or whether Ren's group should return at four. Ula records only a plan both Selma and Ren accept."
 "Hear both accounts, try a short overlap, and enter an agreed plan on the room's booking slate."
 {"share-end" #("shared-start-recorded" "Both groups agree to a quiet shared start and Ren's later talk.") "separate-end" #("separate-times-recorded" "Selma's group uses three and Ren's group returns at four.")}
 #((Beat "ask" "ask" ula.id "On Bell Green, Ula says Selma's reading group and Ren's picture group both arrived expecting to discuss three o'clock at the public Notice Room. Ula manages the room and its booking slate. She asks Selma and Ren what they heard before putting either name down." "Ula asked both groups what they heard about three." :pattern "ask ?thing about the room time")
 (Beat "heard-selma" "heard-selma" selma.id "Selma says Ula told her three might be free. 'I told Nila we could come and ask,' she says. She thought the group might be able to read then, but did not hear a final booking. Ula asks Ren what he remembers." "Selma recalled hearing that three might be free." :after #("ask") :pattern "ask ?thing what she heard")
 (Beat "heard-ren" "heard-ren" ren.id "Ren says he heard Ula would keep three open while she checked. 'I told my picture group not to make another plan yet,' he says. He thought that gave them a chance to use it, but he did not hear the room confirmed as theirs. He can agree a plan for his group today." "Ren recalled a time kept open while Ula checked." :after #("heard-selma") :pattern "ask ?thing what he heard")
 (Beat "compare" "compare" ula.id "Ula listens to both accounts. 'I should have said more clearly that neither was a booking,' she says. She had offered to check, not promised the same time twice. Selma and Ren agree that both came expecting to ask; the group still needs a plan that works for their activities." "Ula said that neither account was a confirmed booking." :after #("heard-ren") :pattern "compare the two accounts with ?thing")
 (Beat "visit" "visit" ula.id "Ula invites the group into the public Copper Notice Room and brings the room's booking slate from its hook. The slate belongs to the room; Ula may shift or lend it, but has not offered it to a visitor to take. The three and four places are blank until Selma and Ren agree." "Ula brought the booking slate to the public room." :after #("compare") :reveal #(#(ula.id room.id) #(selma.id room.id) #(nila.id room.id) #(ren.id room.id) #(table room.id) #(slate.id table) #(three slate.id) #(four slate.id)) :pattern "visit the notice room with ?thing")
 (Beat "needs" "needs" nila.id "Nila says Selma's group wants to hear a short reading; she will read while Selma listens. Ren says his picture group wants a quiet start to make marks, then a chance to talk about them. He can speak for his group about these arrangements. Both want to know what the other needs before agreeing." "Nila and Ren described the two activities." :after #("visit") :pattern "ask ?thing about the two activities")
 (Beat "set-up" "set-up" ula.id "Ula sets a reading place and a separate writing place in the room for a short trial. Ren puts one practice sheet at the writing place. The three and four places on the slate remain blank; a trial is not a booking." "Ula set two places for a short activity test." :after #("needs") :reveal #(#(reading room.id) #(writing room.id) #(sheet writing)) :pattern "set the trial places with ?thing")
 (Beat "overlap-test" "overlap-test" nila.id "Nila reads one short line while Ren says a greeting at the writing place. Selma says she missed one word of Nila's line. Ren stops speaking and apologizes for the overlap, not for coming. They have checked one brief overlap, not every possible sound in the room." "Selma missed one word during a short overlapping test." :after #("set-up") :pattern "try the speaking overlap with ?thing")
 (Beat "quiet-test" "quiet-test" ren.id "Ren makes a mark on his practice sheet without speaking while Nila reads the same short line again. Selma says she heard the words this time. Ren says his group could begin with a short quiet writing turn, but would still need time to talk afterward." "The group tried quiet writing beside the reading." :after #("overlap-test") :reveal #(#(mark sheet)) :pattern "try quiet writing with ?thing")
 (Beat "plans" "plans" ula.id "Ula offers two plans. The groups can share a short start at three: Selma's group reads while Ren's group writes quietly, and Ren's group uses four for its talk. Or Selma's group can use three alone and Ren's group return at four for its whole activity. Ren and Selma each say both plans are possible for their own group." "Ula offered a shared quiet start or separate times." :after #("quiet-test") :pattern "ask ?thing about the two plans")
 (Beat "choose-share" "choose-share" selma.id "Selma chooses the shared start for her reading group. Ren agrees for his picture group: they will write quietly during the reading and talk at four. Ula says the agreement can now go on the slate; choosing has not yet moved any booking cards." "Selma and Ren agreed to share a quiet start." :after #("plans") :group "choice" :pattern "agree the shared start with ?thing")
 (Beat "share-commit" "share-commit" ula.id "Ula places the SHARED QUIET START card at three and the REN TALKS card at four on the booking slate. Selma checks the reading part; Ren checks his writing and later talk. Both confirm the record. Ren leaves his practice sheet at the writing place for the shared start." "Ula recorded the agreed shared start and later talk." :after #("choose-share") :reveal #(#(shared three) #(talk four)) :pattern "record the shared plan with ?thing")
 (Beat "steady-board" "steady-board" ren.id
  "Ren lays a soft cloth of his own at the writing place and sets a small board on it. He puts his practice sheet on the board and presses its far edge while he makes one more mark. The board stays put. Nila can leave her reading place ready while Ren finishes the mark."
  "Ren kept his writing board steady with a folded cloth."
  :after #("share-commit") :pattern "steady the writing board with ?thing"
  :reveal #(#(cloth writing) #(writing-board cloth) #(sheet writing-board)))
 (Beat "give-writing-cloth" "give-writing-cloth" ren.id
  "Ren lifts his board and sets it aside. His marked sheet remains at the writing place. He gives you his folded cloth to keep. ‘Tariq has been trying taps on a board at Low Meadow,’ he says. ‘It might give them something to try there.’ Ula leaves both booked times on the slate."
  "Ren gave the visitor his own cloth after the writing check."
  :after #("steady-board") :pattern "ask ?thing for the writing cloth"
  :reveal #(#(writing-board writing) #(sheet writing) #(cloth "pack")))
 (Beat "share-end" "share-end" ren.id "Ren points to the writing place and the slate. His group can begin its marks at three without speaking over Nila, then talk at four. Selma's group has the agreed short reading. Ula keeps the slate in the public room, and the separate places remain ready." "The agreed shared start is recorded and the places are ready." :after #("share-commit") :reveal #(#(note table)) :pattern "finish the shared plan with ?thing")
 (Beat "choose-separate" "choose-separate" ren.id "Ren chooses to return at four with his picture group for its whole activity. Selma agrees that her reading group will use three. Ren says he gives up the earlier start but gains one whole time for the group. Ula has not yet entered either booking." "Ren and Selma agreed to separate times." :after #("plans") :group "choice" :pattern "agree separate times with ?thing")
 (Beat "separate-commit" "separate-commit" ula.id "Ula places the SELMA READS card at three and the REN RETURNS card at four on the booking slate. Selma and Ren check the name and time. Ren takes his practice sheet with him for the return; the reading place stays ready." "Ula recorded the agreed separate times." :after #("choose-separate") :reveal #(#(readcard three) #(waiting four) #(sheet ren.id)) :pattern "record the separate times with ?thing")
 (Beat "separate-end" "separate-end" ren.id "Ren keeps his practice sheet and says he will return at four. Selma's group has three without the picture activity beside it. Ula points to both cards on the booking slate so neither earlier conversation is mistaken for the final agreement." "The agreed separate times are recorded." :after #("separate-commit") :reveal #(#(note table)) :pattern "finish the separate plan with ?thing")
 (Beat "detail-slate" "detail-slate" ula.id "The booking slate belongs to the Copper Notice Room and is kept there. Ula manages the room and may shift or lend the slate. She brought it from the hook for this meeting; she has not offered it for a visitor to take away." "Ula explained the room's booking slate." :after #("plans") :pattern "ask ?thing about the booking slate")
 (Beat "detail-selma" "detail-selma" selma.id "Selma says hearing that three might be free was a reason to come and ask, not a finished booking. She wants her group to hear Nila. She can agree to a short quiet shared start or a separate time for her own group." "Selma described what she heard and needs." :after #("plans") :pattern "ask ?thing about her account")
 (Beat "detail-ren" "detail-ren" ren.id "Ren says he heard Ula would keep the time open while checking. He had not heard that his group had the room to itself. He can agree for his group either to write quietly at the shared start or to return at four." "Ren described what he heard and can agree." :after #("plans") :pattern "ask ?thing about his account")
 (Beat "detail-ula" "detail-ula" ula.id "Ula says she should have distinguished checking a possible time from confirming a booking. She says neither neighbor has done wrong. The slate can hold the final agreement once Selma and Ren have accepted it." "Ula took responsibility for the unclear words." :after #("plans") :pattern "ask ?thing about the earlier words")
 (Beat "detail-overlap" "detail-overlap" nila.id "Nila remembers reading while Ren spoke a greeting; Selma missed one word. The group then tried a brief quiet writing turn and Selma heard the line. Those are two short observations, not proof of what everyone can hear at every time." "Nila described the two tests." :after #("plans") :pattern "ask ?thing about the sound tests")
 (Beat "detail-writing" "detail-writing" ren.id "Ren says his group can begin by making marks without speaking for a short turn. They still want time to discuss the pictures later. A shared start includes a separate later talk; it does not ask them to remain silent for their whole activity." "Ren described the quiet start and later talk." :after #("plans") :pattern "ask ?thing about quiet writing")
 (Beat "detail-reading" "detail-reading" selma.id "Selma wants to hear Nila's short reading. The first overlap made her miss a word; the later quiet writing test let her hear the line. She can choose a shared short start with that condition or a separate reading time." "Selma described the reading need." :after #("plans") :pattern "ask ?thing about the reading")
 (Beat "detail-times" "detail-times" ula.id "Ula says three and four are distinct places on the slate for this one plan. A blank place before agreement is not proof that nobody asked about it. When Selma and Ren agree, she can put named cards at both places." "Ula described the slate times." :after #("plans") :pattern "ask ?thing about the slate times")
 (Beat "detail-choice" "detail-choice" ren.id "Ren compares starting quietly at three and talking at four with returning at four for the entire activity. The shared start gives his group earlier work but limits its first turn; the separate plan gives up that start and keeps the later activity together." "Ren compared the two plans." :after #("plans") :pattern "ask ?thing what the choice changes")
 (Beat "detail-help" "detail-help" nila.id "Nila says the test helped Selma and Ren discuss what they actually need instead of trying to settle whose memory wins. Each can decide for their own group. Ula keeps the slate and writes only after those choices are agreed." "Nila described the group's work." :after #("plans") :pattern "ask ?thing about helping")
 ) :rooms [road.id room.id] :cast {ula.id road.id selma.id road.id nila.id road.id ren.id road.id} :props {slate.id room.id table None three None four None reading None readcard None writing None talk None waiting None shared None sheet None mark None note None cloth None writing-board None}
  :local {cloth (Entity "item" "Ren's writing cloth" #("writing cloth" "soft cloth") cloth-description)
         writing-board (Entity "feature" "Ren's writing board" #("writing board") "A board for Ren's practice sheet.")
         table (Entity "feature" "the booking table" #("table") "The table where Ula sets the room's slate.") three (Entity "feature" "the three o'clock slate place" #("three place") "The place for the three o'clock plan.") four (Entity "feature" "the four o'clock slate place" #("four place") "The place for the four o'clock plan.") reading (Entity "feature" "the reading place" #("reading place") "A place for Selma's reading group.") readcard (Entity "feature" "the Selma reading card" #("reading card") "SELMA READS: the reading at three.") writing (Entity "feature" "the quiet writing place" #("writing place") "A place for Ren's short writing test.") talk (Entity "feature" "the later talk card" #("talk card") "REN TALKS: the later discussion at four.") waiting (Entity "feature" "the return card" #("return card") "REN RETURNS: the full picture activity at four.") shared (Entity "feature" "the shared start card" #("shared card") "SHARED QUIET START: reading and quiet writing at three.") sheet (Entity "feature" "Ren's practice sheet" #("practice sheet" "sheet") "A sheet for Ren's practice mark.") mark (Entity "feature" "Ren's practice mark" #("practice mark") "A mark Ren made while Nila read.") note (Entity "feature" "the agreement note" #("agreement note" "note") "A note of the agreed booking.")}
 :fixtures [slate.id table three four reading readcard writing talk waiting shared sheet mark note writing-board] :open-holders {table "on" slate.id "on" three "on" four "on" writing "on" sheet "on" cloth "on" writing-board "on"} :aliases {ula.id #("ula") selma.id #("selma") nila.id #("nila") ren.id #("ren") slate.id #("booking slate" "slate")}
 :answers {"what did the two groups hear" hearing "what did the sound test show" test-answer "what is booked on the slate" booking "what places are ready" setup-answer "where is the booking slate" (fn [w] (at-item w slate.id)) "where is the practice sheet" (fn [w] (at-item w sheet))} :village v))
(defclass SlateTwoHearings [story-type] (defn description [self item] (cond (and (= item slate.id) (in "share-commit" self.story)) "Three: shared reading and quiet writing. Four: Ren's group talks." (and (= item slate.id) (in "separate-commit" self.story)) "Three: Selma reads. Four: Ren's group returns for its activity." (and (= item slate.id) (in "visit" self.story)) "The three and four booking places are blank." (and (= item note) (in "share-end" self.story)) "Three: shared quiet start; four: Ren's group talks." (and (= item note) (in "separate-end" self.story)) "Three: Selma reads; four: Ren's group returns." True (.description (super) item))))
(defclass SlateWritingCloth [SlateTwoHearings]
 (defn take [self item]
  (when (and (= item cloth) (= (.get self.positions item) writing))
   (raise (RuleError "Ren is using his cloth. Ask him after the check.")))
  (.take (super) item)))
(defn appointment-answer [w]
 (cond
  (in "record-nila" w.story) "Selma can go to her four o'clock appointment. Nila leads the short reading at three while Ren's group writes quietly. Ren's group can talk at four."
  (in "record-ren" w.story) "Selma can go to her four o'clock appointment. Ren has three for the full picture activity. The reading waits for another time."
  (in "nila-ready" w.story) "Nila and Ren agreed to the short reading and quiet writing at three. Ula has yet to enter that plan."
  (in "ren-ready" w.story) "Selma, Nila and Ren agreed to wait for the reading and use three for the picture group. Ula has yet to enter that plan."
  (in "read-appointment" w.story) "Selma says she needs to leave in time to meet Zaki at four. Ula has yet to enter any plan for the room."
  True "No one has shown Ula a note about Selma's appointment."))

(defclass SlateWithAppointment [SlateWritingCloth]
 (setv import-views {#("coppermead-blank-peg-time" time-copy)
                     (ItemView borrowed-time (Entity "item" "Selma's four o'clock note"
                       #("four o'clock note" "appointment note") time-copy-detail))}
       entities (| SlateWritingCloth.entities
         {nila-time (Entity "feature" "the Nila reading card" #("nila reading card") "NILA LEADS: a short reading with quiet writing at three.")
          ren-time (Entity "feature" "the Ren picture card" #("ren picture card") "REN'S GROUP: a full picture turn at three.")
          reading-waits (Entity "feature" "the waiting reading card" #("waiting reading card") "READING WAITS: Selma and Nila will find another time for the whole reading.")})
       starting-positions (| SlateWritingCloth.starting-positions {nila-time None ren-time None reading-waits None})
       fixtures (| SlateWritingCloth.fixtures #{nila-time ren-time reading-waits})
       open-holders (| SlateWritingCloth.open-holders {reading "on"})
       answers (| SlateWritingCloth.answers
         {"what did the four o'clock note change" appointment-answer
          "what is booked on the slate" (fn [w] (if (in "read-appointment" w.story) (appointment-answer w) (booking w)))
          "what places are ready" (fn [w]
            (cond
             (in "record-nila" w.story) "Nila is at the reading place. Ren's practice sheet is at the quiet writing place."
             (in "record-ren" w.story) "Ren's practice sheet is on the booking table for the full picture turn. The reading waits."
             True (setup-answer w)))})
       linked-outcomes {"story" {"record-nila" #("nila-leads-at-three" "Nila leads a short reading at three while Ren's group writes quietly.")
                                 "record-ren" #("reading-waits-for-another-time" "Ren's group has three while the reading waits for another time.")}}
       beats (+ SlateWritingCloth.beats #(
        (Beat "read-appointment" "read-appointment" ula.id
         "You set Selma's note beside the slate. Ula reads it back. 'Four on Pond Walk, with Zaki.' Selma says she will have to leave the room before the later turn. 'I could hear a short reading at three,' she says. 'If we need the whole time together, let's wait.' Ula asks Nila what she would be ready to lead."
         "Ula read Selma's note about meeting Zaki at four." :after #("plans") :carry #(borrowed-time) :group "choice"
         :pattern "show the appointment note to ?thing" :reveal #(#(borrowed-time table)))
        (Beat "nila-ready" "nila-ready" nila.id
         "Nila goes to the reading place. 'I can lead the short reading at three. I'll read the first part while Selma is here.' Selma agrees to that part. Ren says his group can write quietly at three and talk at four. Ula asks each to check those words before she puts a card down."
         "Nila agreed to lead the short reading, with a quiet start for Ren." :after #("read-appointment")
         :pattern "ask ?thing to lead at three" :group "appointment-choice" :reveal #(#(nila.id reading)))
        (Beat "record-nila" "record-nila" ula.id
         "Ula puts NILA LEADS at three and REN TALKS at four. Nila checks her own name. Ren points to four and agrees that's when his group can speak. 'I can hear the first part and still get to Pond Walk,' Selma says. She steps out to Bell Green. Ula gives you back the note."
         "Ula recorded Nila's short reading and Ren's later talk." :after #("nila-ready")
         :pattern "record nilas reading with ?thing" :reveal #(#(nila-time three) #(talk four) #(selma.id road.id) #(borrowed-time "pack")))
        (Beat "ren-ready" "ren-ready" selma.id
         "Selma asks Nila whether she wants to wait until they can stay for the whole reading. 'Yes, let's read it all when we have the time,' Nila says. Ren offers to take three for the full picture turn, with time to talk. Selma and Nila agree. Ula keeps the slate clear while she checks the words with Ren."
         "Selma and Nila agreed to wait so they could hear the whole reading together." :after #("read-appointment")
         :pattern "ask ?thing about waiting for a whole reading" :group "appointment-choice")
        (Beat "record-ren" "record-ren" ula.id
         "Ula puts REN'S GROUP at three. Ren brings his practice sheet over to the table. Ula leaves four blank and sets a separate READING WAITS card by the slate. Nila says she will help Selma find a time they can both stay. Selma steps out to Bell Green. Ula gives you back the note."
         "Ula recorded Ren's picture turn and kept a separate reminder for the reading." :after #("ren-ready")
         :pattern "record rens earlier time with ?thing"
         :reveal #(#(ren-time three) #(reading-waits table) #(sheet table) #(selma.id road.id) #(borrowed-time "pack"))))))
 (defn description [self item]
  (if (and (= item slate.id) (in "read-appointment" self.story)) (appointment-answer self)
   (.description (super) item)))
 (defn take [self item]
  (when (and (= item borrowed-time) (= (.get self.positions item) table))
   (raise (RuleError "Ula is checking the note with Selma. She'll give it back after she enters their plan.")))
  (.take (super) item))
 (defn play-beat [self beat]
  (if (and (in "read-appointment" self.story)
           (in beat.id #("detail-selma" "detail-ren" "detail-reading" "detail-choice" "detail-times")))
   (.play-beat (super) (beat._replace :reply (appointment-answer self)))
   (.play-beat (super) beat))))
(setv story-type SlateWithAppointment)
(setv walkthroughs {"share-end" #("ask ula about the room time" "ask selma what she heard" "ask ren what he heard" "compare the two accounts with ula" "visit the notice room with ula" "go to copper notice room" "ask nila about the two activities" "set the trial places with ula" "try the speaking overlap with nila" "try quiet writing with ren" "ask ula about the two plans" "agree the shared start with selma" "record the shared plan with ula" "finish the shared plan with ren") "separate-end" #("ask ula about the room time" "ask selma what she heard" "ask ren what he heard" "compare the two accounts with ula" "visit the notice room with ula" "go to copper notice room" "ask nila about the two activities" "set the trial places with ula" "try the speaking overlap with nila" "try quiet writing with ren" "ask ula about the two plans" "agree separate times with ren" "record the separate times with ula" "finish the separate plan with ren")})
(setv optional-walkthroughs {"share-end" #("ask ula about the room time" "ask selma what she heard" "ask ren what he heard" "compare the two accounts with ula" "visit the notice room with ula" "go to copper notice room" "ask nila about the two activities" "set the trial places with ula" "try the speaking overlap with nila" "try quiet writing with ren" "ask ula about the two plans" "ask ula about the booking slate" "ask selma about her account" "ask ren about his account" "ask ula about the earlier words" "ask nila about the sound tests" "ask ren about quiet writing" "ask selma about the reading" "ask ula about the slate times" "ask ren what the choice changes" "ask nila about helping" "agree the shared start with selma" "record the shared plan with ula" "steady the writing board with ren" "ask ren for the writing cloth" "finish the shared plan with ren")})
(when (and (= __name__ "__main__") (in "--play" sys.argv)) (play-connected story-type))
