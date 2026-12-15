"Em revises an unclear line in a reading."
(import sys)
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item play-connected])
(setv v (Village) book (v.fact "em-daw-notebook") em (v.fact "em-daw") ivo (v.fact "ivo-daw") cora (v.fact "cora-yu") home (v.one book.id "kept-at") road (v.one home.id "street") table "em-reading-table" line "em-reading-line" old "em-old-line-card" new "em-clear-line" cue "em-spoken-cue" note "em-change-note" boats "em-story-boats" keys "em-story-keys" door "em-door-mark")
(assert (= (book.one "owner") em.id))
(assert (= (book.one "kept-at") home.id))
(assert (book.allowed? "lend" em.id))
(assert (in em.id (ivo.targets "parent")))
(setv entry-room road.id anchor-facts #("em-daw-notebook" "em-daw" "ivo-daw" "cora-yu" home.id road.id))
(defn result [w] (cond (in "change-end" w.story) "Em changed the notebook line to say the boats were by the door, and Ivo heard that meaning in the next reading." (in "reply-end" w.story) "Em kept the old line and added a spoken reply naming the boats; Ivo heard that meaning in the next reading." True "Em has not yet chosen how to make the line clear."))
(defn first-hearing [w] (if (in "heard-reading" w.story) "Ivo heard 'them' in Em's line and thought it meant the keys; Em intended the boats." "Ivo has not yet heard the first reading."))
(setv story-type (connected-story "The Line After Them" road.id
 "Em is preparing a reading from their own notebook. One line says, 'I left them by the door,' after both boats and keys have been mentioned. Ivo hears the line and thinks the keys were left there; Em meant the boats. Em can change the line itself or keep it and add a spoken reply that names the boats."
 "Hear Ivo's first answer, choose a change, and test the next reading."
 {"change-end" #("line-rewritten" "Em changed the line and read it again.") "reply-end" #("reply-added" "Em added a spoken reply and read it again.")}
 #((Beat "heard" "ask-reading" em.id
 "On Church Spinney, Em sets their own notebook open on a small table. Ivo and Cora sit ready to listen. 'The story has two paper boats and a set of keys,' Em says. 'Tell me what you understand after this part; I want to know whether the words work.'"
 "Em offered a reading and invited the listeners to respond." :reveal #(#(table road.id) #(book.id table) #(line book.id) #(boats table) #(keys table) #(door table) #(old table)) :pattern "ask ?thing about the reading")
 (Beat "heard-reading" "hear-reading" em.id
 "Em reads: 'I picked up the boats and the keys. I left them by the door.' Ivo says, 'So the keys stayed by the door?' Em pauses. 'I meant the boats, but I can hear why you asked.' Cora says the line does not name which things 'them' means."
 "Ivo understood the keys; Em intended the boats." :after #("heard") :pattern "hear the first reading from ?thing")
 (Beat "hear-ivo" "ask-ivo" ivo.id
 "Ivo says he wants to follow the story without guessing which things were left. He is not asking Em to change the event. Em says the boats were left by the door and the keys stayed with the person telling the story. Cora offers to listen again after a change."
 "Ivo asked for the same event to be made clear." :after #("heard-reading") :pattern "ask ?thing what he heard")
 (Beat "hear-choice" "ask-choice" cora.id
 "Cora suggests two changes. Em can change the notebook line to 'I left the boats by the door.' Or Em can keep the old line and add a second spoken line: 'The boats, I mean.' Em likes different things about each and asks Ivo to listen after whichever one they choose."
 "Em can change the line or add a spoken reply." :after #("hear-ivo") :pattern "ask ?thing about the two changes")
 (Beat "show-first-answer" "show-first-answer" ivo.id
 "Ivo places the paper key shape beside a small door mark to show what he first heard. The paper boats stay on the table. Em says that arrangement is different from the event they meant. The shapes are a way to show Ivo's first answer; they do not change Em's story."
 "Ivo showed his first answer with the key shape." :after #("hear-choice") :reveal #(#(keys door)) :pattern "show the first answer with ?thing")
 (Beat "change-choice" "choose-change" em.id
 "Em chooses to change their own notebook line. They keep a separate card with the old wording for comparison, then write 'I left the boats by the door' on the page. The new wording names the boats in the line itself; no reply card is used."
 "Em changed the notebook line to name the boats." :after #("hear-choice") :group "change" :reveal #(#(new book.id)) :pattern "change the notebook line with ?thing")
 (Beat "read-change" "read-change" em.id
 "Em reads the changed line aloud: 'I left the boats by the door.' Ivo points to the paper boats and says they were left there. Cora asks about the keys; Ivo says they stayed with the person telling the story, as Em explained. Cora moves the boat shapes to the door mark and the keys back to the table to show that answer. Em leaves the notebook open at the changed line for this check."
 "Ivo heard the changed line and identified the boats." :after #("change-choice") :reveal #(#(keys table) #(boats door)) :pattern "read the changed line with ?thing")
 (Beat "change-end" "finish-change" ivo.id
 "Ivo says he no longer has to guess which things went by the door in this reading. Em writes a note that the line itself was changed and keeps the old wording card separately. The notebook now has the explicit boat line; the spoken-reply cue was not used."
 "The changed line made the intended boats clear to Ivo." :after #("read-change") :reveal #(#(note table)) :pattern "finish the changed reading with ?thing")
 (Beat "reply-choice" "choose-reply" em.id
 "Em chooses to keep the old notebook line and add a second spoken line. Cora writes 'The boats, I mean' on a separate cue card. Em puts it beside the notebook so they can give the reply immediately after 'them.' The original notebook wording remains."
 "Em kept the old line and added a spoken-reply cue." :after #("hear-choice") :group "change" :reveal #(#(cue table)) :pattern "add the spoken reply with ?thing")
 (Beat "read-reply" "read-reply" em.id
 "Em reads the old line, then says, 'The boats, I mean.' Ivo points to the paper boats and says the reply tells him which things were left by the door. Cora asks about the keys; Ivo says they stayed with the person telling the story. Cora moves the boat shapes to the door mark and the keys back to the table to show that answer. The notebook line itself has not changed."
 "Ivo heard the added reply and identified the boats." :after #("reply-choice") :reveal #(#(keys table) #(boats door)) :pattern "read with the spoken reply with ?thing")
 (Beat "reply-end" "finish-reply" ivo.id
 "Ivo says the reply cleared up the meaning in this reading. Em writes a note that the old line stayed and the spoken reply was added. Cora keeps the cue beside the notebook for the next practice; if Em leaves out the reply, the old line is still ambiguous."
 "The added spoken reply made the intended boats clear to Ivo." :after #("read-reply") :reveal #(#(note table)) :pattern "finish the reply reading with ?thing")
 (Beat "detail-book" "detail-book" em.id "Em owns the notebook and can lend it. They brought it outside for this reading, but Ivo and Cora do not need to take it. Em can change their own line or leave it as written. The old wording card is separate from the notebook page." "They discussed book." :after #("hear-choice") :pattern "ask ?thing about the notebook")
 (Beat "detail-hearing" "detail-hearing" ivo.id "Ivo says the line mentioned both boats and keys before saying 'them.' He thought the keys were left by the door. Em says that is a reasonable reading of the words and explains that they intended the boats. Ivo asks to hear the change rather than be told he heard wrong." "They discussed hearing." :after #("hear-choice") :pattern "ask ?thing why he heard keys")
 (Beat "detail-event" "detail-event" em.id "Em says the story event stays the same in either change: the person telling the story leaves the paper boats by the door and keeps the keys. The change is how the listeners learn which things 'them' means. Cora agrees to test that answer in a new reading." "They discussed event." :after #("hear-choice") :pattern "ask ?thing about the event")
 (Beat "detail-change" "detail-change" cora.id "Cora says Em can write 'I left the boats by the door' in the notebook. The line will name the boats without needing an extra reply. Em wants to keep the old words on a separate card so they can compare what changed. The notebook is Em's to change." "They discussed change." :after #("hear-choice") :pattern "ask ?thing about changing the line")
 (Beat "detail-reply" "detail-reply" ivo.id "Ivo says Em could keep the old line and immediately say 'The boats, I mean.' That would add words to the performance while leaving the notebook line as it is. Cora can make a separate cue for the reply. Ivo wants to hear both lines together if Em chooses it." "They discussed reply." :after #("hear-choice") :pattern "ask ?thing about the spoken reply")
 (Beat "detail-keys" "detail-keys" em.id "Em points to a small key shape on the table, separate from the paper boats. In the story the person telling the story keeps the keys. Em does not need to change that event to make clear which things were left at the door. Ivo can point to the boats after the next reading." "They discussed keys." :after #("hear-choice") :pattern "ask ?thing about the keys")
 (Beat "detail-boats" "detail-boats" cora.id "Cora points to the paper boat shapes on the table. Em meant those boats when the story said 'them.' The shapes help Ivo point to his answer; they are not proof that the original line was clear. The group needs to hear the revised words." "They discussed boats." :after #("hear-choice") :pattern "ask ?thing about the boats")
 (Beat "detail-cue" "detail-cue" cora.id "Cora offers a separate small card for the added reply. If Em chooses that plan, the cue can sit beside the notebook for the practice. It will not change the old line. Em still needs to say the reply; a card on the table is not itself a spoken performance." "They discussed cue." :after #("hear-choice") :pattern "ask ?thing about a reply cue")
 (Beat "detail-first" "detail-first" ivo.id "Ivo repeats that he heard 'them' and thought of the keys. He could have guessed the boats, but both had just been mentioned. Em says the point of the practice was to hear what a listener understood. They thank Ivo and ask him to listen after the change." "They discussed first." :after #("hear-choice") :pattern "ask ?thing about the first reading")
 (Beat "detail-check" "detail-check" em.id "Em says the group should read the chosen change aloud and let Ivo say what he heard. A changed card alone does not show that a listener understood it. Cora can ask about the keys as well, so Ivo can distinguish the two things in the story." "They discussed check." :after #("hear-choice") :pattern "ask ?thing about checking again")
 (Beat "detail-later" "detail-later" cora.id "Cora says a later reading may have another listener and could lead to another question. This check tells the group what Ivo understood in this practice. If Em chooses the spoken reply, they must remember to say it; the original ambiguous line remains in the notebook." "They discussed later." :after #("hear-choice") :pattern "ask ?thing about another reading")
 (Beat "detail-choice" "detail-choice" ivo.id "Ivo says changing the line puts the word 'boats' in the notebook itself. Adding a reply keeps the old line and requires Em to say a second sentence in the performance. Both can be checked by hearing Ivo's next answer. Em owns the notebook and chooses the change." "They discussed choice." :after #("hear-choice") :pattern "ask ?thing what each change changes")
 ) :rooms [road.id] :cast {em.id road.id ivo.id road.id cora.id road.id}
 :props {book.id em.id table None line None old None new None cue None note None boats None keys None door None}
 :local {door (Entity "feature" "the small door mark" #("door mark") "A mark where the listeners can place story shapes.") table (Entity "feature" "the reading table" #("table") "A small table on Church Spinney for the reading.") line (Entity "feature" "Em's notebook line" #("notebook line" "line") "The line Em is testing in their notebook.") old (Entity "item" "the old wording card" #("old wording card") "I left them by the door.") new (Entity "item" "the clear boat line" #("clear line") "I left the boats by the door.") cue (Entity "item" "the spoken reply cue" #("reply cue") "The boats, I mean.") note (Entity "item" "the reading change note" #("change note" "note") "A note of Em's chosen change and Ivo's next answer.") boats (Entity "item" "the paper boat shapes" #("boats") "Paper shapes for the boats in the story.") keys (Entity "item" "the key shape" #("keys") "A paper shape for the keys in the story.")}
 :fixtures [book.id table line old new cue note boats keys door] :open-holders {table "on" book.id "in" door "on"} :aliases {em.id #("em") ivo.id #("ivo") cora.id #("cora")}
 :answers {"how did em revise the reading" result "what did ivo hear first" first-hearing "where is the clear line" (fn [w] (at-item w new)) "where is the reply cue" (fn [w] (at-item w cue)) "where is the notebook" (fn [w] (at-item w book.id))} :village v))
(defclass EmRevision [story-type]
 (defn beat-blocker [self beat]
  (or (.beat-blocker (super) beat)
      (when (and (= beat.id "show-first-answer")
                 (or (in "read-change" self.story) (in "read-reply" self.story)))
       "Ivo has already heard the boats in the second reading.")))
 (defn description [self item]
  (cond (and (= item line) (in "change-choice" self.story)) "The notebook line now says: I left the boats by the door."
        (and (= item line) (in "reply-choice" self.story)) "The notebook keeps the old 'them' line. A separate cue gives the spoken reply."
        (and (= item note) (in "change-end" self.story)) "Em wrote that the line was changed and Ivo heard the boats."
        (and (= item note) (in "reply-end" self.story)) "Em wrote that the old line stayed and the spoken reply named the boats."
        True (.description (super) item))))
(setv story-type EmRevision)
(setv walkthroughs {"change-end" #("ask em about the reading" "hear the first reading from em" "ask ivo what he heard" "ask cora about the two changes" "change the notebook line with em" "read the changed line with em" "finish the changed reading with ivo") "reply-end" #("ask em about the reading" "hear the first reading from em" "ask ivo what he heard" "ask cora about the two changes" "add the spoken reply with em" "read with the spoken reply with em" "finish the reply reading with ivo")})
(setv optional-walkthroughs {"reply-end" #("ask em about the reading" "hear the first reading from em" "ask ivo what he heard" "ask cora about the two changes" "ask em about the notebook" "ask ivo why he heard keys" "ask em about the event" "ask cora about changing the line" "ask ivo about the spoken reply" "ask em about the keys" "ask cora about the boats" "ask cora about a reply cue" "ask ivo about the first reading" "ask em about checking again" "ask cora about another reading" "ask ivo what each change changes" "show the first answer with ivo" "add the spoken reply with em" "read with the spoken reply with em" "finish the reply reading with ivo")})
(when (and (= __name__ "__main__") (in "--play" sys.argv)) (play-connected story-type))
