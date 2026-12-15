"What the Notes Leave Open"
(import sys)
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story play-connected])

(setv village (Village)
      enid (village.fact "enid-pike") home (village.one enid.id "home") eva (village.fact "eva-piper")
      kit (village.fact "kit-hart") lou (village.fact "lou-hart") steps (village.one home.id "street")
      gorse (village.fact "gorse-way") hat (village.fact "enid-pike-rain-hat")
      notes "enid-two-notes" memory "eva-memory-card")
(assert (= 73 (get enid.fields "age")))
(assert (= home.id (hat.one "kept-at")))
(assert (= enid.id (hat.one "owner")))
(assert (= (get (village.initial-placement hat.id) 0) home.id))
(assert (hat.allowed? "shift" enid.id))
(assert (= lou.id (kit.one "parent")))
(assert (in gorse.id (steps.targets "joins")))
(defn account-answer [w]
  (cond (in "finish-notes" w.story) "The reader gets the two-note order, with the place of the bread marked as not given." (in "finish-memory" w.story) "The reader gets the two-note order and Eva’s separate memory of moving the table." (in "choose-notes" w.story) "Enid chose to present the two notes without adding Eva’s memory." (in "choose-memory" w.story) "Enid chose to add Eva’s memory on a separate card." True "Enid has not chosen how to present the notes."))
(defn order-answer [w]
  (cond (in "test-order" w.story) "The notes support bread before rain and rain before the table; they do not say where the bread was." True "The order has not yet been checked."))
(defn memory-answer [w]
  (cond (in "ask-memory" w.story) "Eva remembers moving the table after rain but does not remember the bread." True "Eva has not described the detail of her memory."))
(defn blank-answer [w]
  (cond (in "ask-blank" w.story) "The blank means the place of the bread is not given in these notes." True "The group has not discussed why to mark the blank."))

(setv story-type
 (connected-story "What the Notes Leave Open" steps.id
 "On Well Steps, Enid has two short notes about bread, rain and a table. Kit wants to put the events in order. Eva remembers moving the table but does not remember where the bread was. The group needs to keep the known order and the missing detail apart."
 "Check the order and choose how to present the notes and Eva’s memory."
 {"finish-notes" #("finish-notes" "The two-note order remains with the missing detail marked.") "finish-memory" #("finish-memory" "Eva’s separate memory accompanies the two-note order.")}
 #(
  (Beat "ask-enid" "ask-enid" enid.id
   "Enid has two short notes about a morning on Well Steps. One says the bread came before the rain; the other says the rain began before the table went out. ‘I want to tell Kit what happened, but the notes don't say whether the bread reached the table,’ she says. ‘I could put the two notes side by side, or ask Eva what she remembers about the table.’ Kit wants to know the order without filling the gap for her."
   "Enid has two notes that do not say whether bread reached the table." :pattern "ask ?thing about the notes")
  (Beat "ask-kit" "ask-kit" kit.id
   "Kit puts three scraps on the path table: BREAD, RAIN, TABLE. ‘The first note puts bread before rain. The second puts rain before the table. Is that enough to say the bread was on the table?’ he asks. Enid says no: the notes order the events but do not connect the bread to that table. Kit leaves a space between the first and last scraps instead of drawing a line he cannot support."
   "Kit distinguished the order of three events from a claim about where the bread went." :pattern "ask ?thing about the three scraps" :after #("ask-enid"))
  (Beat "ask-eva" "ask-eva" eva.id
   "Eva comes to the public path from Gorse Way. ‘I remember moving a table after the rain,’ she says. ‘I don't remember carrying any bread.’ Enid asks whether Eva means there was no bread. ‘No. I mean I can't tell you,’ Eva replies. Kit repeats the difference. Eva is willing to explain the movement again, or let the two notes stand without adding her memory. The group has not chosen how to present the story."
   "Eva remembers moving a table after rain but cannot say where the bread was." :pattern "ask ?thing about the table" :after #("ask-kit"))
  (Beat "test-order" "test-order" enid.id
   "Enid places the bread scrap first, rain second and table third. Kit reads the two notes aloud, checking each pair against the order. Both fit: bread before rain, rain before table. Eva points to a blank beside TABLE. ‘My memory adds that I moved it, not that I saw bread on it.’ Enid leaves the blank empty. They have an order for three named events and still have an open question about the bread."
   "The notes support bread before rain before table, with the place of the bread still unknown." :pattern "test the order with ?thing" :after #("ask-eva"))
  (Beat "ask-pair" "ask-pair" kit.id
   "Kit takes away the TABLE scrap and reads the first note alone. He can put BREAD before RAIN, but he cannot place TABLE from that note. He returns the table scrap and reads the second note. It puts TABLE after RAIN but does not say where BREAD was. Enid asks him to use both before giving the full order. Kit lays the scraps down again and checks each part rather than treating either note as the whole story."
   "Kit checked what each note says before putting them in order." :pattern "ask ?thing to read each note" :after #("test-order"))
  (Beat "ask-permission" "ask-permission" eva.id
   "Eva asks Enid to read her proposed words back before putting them beside the notes. Enid says that Eva moved the table after rain and does not remember the bread. Eva agrees to those words but asks that nobody change the last part to ‘there was no bread.’ Kit repeats the two sentences and leaves a gap between the cards. The group has permission for the memory if it chooses that version, with the limit visible."
   "Eva agreed to share her words only with the missing bread detail left open." :pattern "ask ?thing to check her words" :after #("test-order"))
  (Beat "choose-notes" "choose-notes" enid.id
   "Enid chooses to leave the two notes side by side. Kit will show the three-event order and leave the place of the bread blank. Eva agrees not to add her memory to the card today. This early choice gives the next reader the written evidence without a new account, but it leaves out Eva's detail about moving the table."
   "Enid chose a two-note account with the place of the bread left blank." :pattern "choose the two notes with ?thing" :after #("test-order") :group "account")
  (Beat "choose-memory" "choose-memory" enid.id
   "Enid chooses to include Eva's memory separately. Eva will say that she moved the table after rain and did not see where the bread went. Kit will keep that sentence beside, not inside, the two notes. This early choice adds a person's account but does not turn her missing memory into proof that no bread was there."
   "Enid chose to add Eva’s separate memory while keeping the place of the bread unknown." :pattern "choose eva memory with ?thing" :after #("test-order") :group "account")
  (Beat "make-notes" "make-notes" kit.id
   "Kit places the two notes beneath BREAD, RAIN and TABLE. Enid reads them against the scraps and points to the blank for the place of the bread. Kit writes NOT IN THESE NOTES beside it. Eva checks that her own memory has not slipped into the written account. A next reader can follow the order from the notes and see the question that remains, without needing to hear Eva's separate account today."
   "Kit prepared the two-note order with a blank for the place of the bread." :pattern "make the notes account with ?thing" :after #("choose-notes"))
  (Beat "make-memory" "make-memory" kit.id
   "Kit places the two notes beneath BREAD, RAIN and TABLE, then gives Eva a separate card. She says, ‘I moved the table after the rain. I don't remember the bread.’ Kit writes those words on her card and puts it alongside the notes. Enid asks whether Eva saw no bread. Eva repeats that she cannot say. Kit leaves the place of the bread blank rather than changing the separate memory into a claim that no bread was there."
   "Kit added Eva’s table memory on a separate card while leaving the place of the bread unknown." :pattern "make the memory account with ?thing" :after #("choose-memory") :reveal #(#(memory steps.id)))
  (Beat "finish-notes" "finish-notes" enid.id
   "Enid keeps the two-note account for the next reader. The order is bread, rain, table; the place of the bread is marked as not given. Eva keeps her memory for another conversation rather than having it silently added to the notes. Kit says he can explain why the blank matters. The result is short and easy to check, but it does not include Eva's detail about moving the table."
   "The next reader gets the two-note order and an explicit blank for the place of the bread." :pattern "finish the notes account with ?thing" :after #("make-notes") :group "ending")
  (Beat "finish-memory" "finish-memory" enid.id
   "Enid keeps the notes and Eva's separate card for the next reader. The order remains bread, rain, table; Eva's words add who moved the table without saying where the bread was. Kit points to the blank and says it is still open. The result gives a reader an extra person's account, but it also asks them to keep the two notes and the memory distinct."
   "The next reader gets the two-note order and Eva’s separate table memory." :pattern "finish the memory account with ?thing" :after #("make-memory") :group "ending")
  (Beat "ask-bread" "ask-bread" kit.id
   "You ask whether BREAD on Kit's scrap means it was baked, carried, or served. Kit reads the first note again. ‘It says it came before the rain, but it doesn't say which of those things happened,’ he says. Enid agrees to keep the same word rather than supply more than the note says from habit. A short label can help arrange the notes, as long as the group can return to the words it stands for."
   "Kit kept the bread label as broad as the first note allows." :pattern "ask ?thing what bread means" :after #("ask-kit"))
  (Beat "ask-rain" "ask-rain" eva.id
   "Eva asks whether the two notes mean the rain came only once. Enid says the notes name a rain but do not tell them how many showers happened that day. Eva points to the table movement she remembers and says she can place it after the rain in her own account, not prove that no other rain occurred. Kit keeps the scrap RAIN as the shared point of the two notes, with that limit understood."
   "Eva and Enid did not infer the number of showers from the two notes." :pattern "ask ?thing about the rain" :after #("ask-eva"))
  (Beat "ask-table" "ask-table" enid.id
   "Enid asks you to read the second note without adding the word bread. It says the rain began before the table went out. You repeat it and notice that the table could have been carried empty or with something on it. Enid says she has no wish to remove the possibility of bread; she simply cannot put it on the table from these words. Kit leaves both possibilities open beside the table scrap."
   "The second note places the table after rain but says nothing about its contents." :pattern "ask ?thing what the table note says" :after #("test-order"))
  (Beat "ask-memory" "ask-memory" eva.id
   "You ask what Eva can say without guessing. She remembers lifting one end of the table and waiting until the ground near the door was clear. She does not remember the bread or who else was there. Enid asks whether she can share that as Eva's memory. Eva says yes, if it is kept separate from the notes and does not supply the missing bread detail. The group has permission for that account if it chooses to use it."
   "Eva allowed her table memory to be shared separately, without a guess about bread." :pattern "ask ?thing what she remembers" :after #("ask-eva"))
  (Beat "ask-order" "ask-order" kit.id
   "Kit tries putting TABLE between BREAD and RAIN. Enid reads the second note: rain began before the table went out. Kit moves TABLE after RAIN, then checks the first note again. BREAD remains before RAIN. ‘I had to use both notes,’ he says. Eva asks whether that proves the bread was served. Kit points to the blank. It proves the order they named, not an event not in either note."
   "Kit corrected the event order by checking both notes." :pattern "ask ?thing to try another order" :after #("test-order"))
  (Beat "ask-blank" "ask-blank" enid.id
   "You ask why Enid wants an explicit blank rather than simply leaving out the place of the bread. ‘Someone reading quickly may think we forgot to write what we knew,’ she says. ‘A blank marked not in the notes tells them we looked and did not find it.’ Kit tries writing UNKNOWN, then adds IN THESE NOTES. Enid says that lets another person bring a separate memory without changing what the notes say."
   "Enid wants the missing detail marked as not in the notes, rather than left out." :pattern "ask ?thing about the blank" :after #("test-order"))
  (Beat "ask-later" "ask-later" eva.id
   "Eva asks what should happen if someone later remembers carrying the bread to the table. Enid says that person can give a separate account, with their own name and words. It might help answer the question, but it would not change what the two old notes say. Kit makes room for another card without writing a name or a result on it. Eva says that space is for someone to speak, not proof that someone will."
   "Enid will keep any later account separate from the existing notes." :pattern "ask ?thing about another memory" :after #("test-order"))
  (Beat "ask-reader" "ask-reader" kit.id
   "Kit practices giving you the three scraps without telling you the order. You read both notes, put BREAD before RAIN and TABLE after it, then ask where the bread went. Kit points to the blank rather than making up an answer. Enid says the next reader can check the same two links and ask the same open question. The paper pieces are their own, and nothing is posted on a public fixture."
   "Kit practiced letting a reader check the order and see the open question." :pattern "ask ?thing to practice with a reader" :after #("test-order")))
 :rooms [steps.id gorse.id]
 :cast {enid.id steps.id kit.id steps.id eva.id steps.id}
 :props {notes steps.id memory None}
 :local {notes (Entity "feature" "the two notes" #("notes") "The two notes give an order and leave the bread place open.") memory (Entity "feature" "Eva memory card" #("memory card") "Eva account of moving the table after rain.")}
 :fixtures [notes memory]
 :aliases {enid.id #("enid") kit.id #("kit") eva.id #("eva")}
 :answers {"account" account-answer "order" order-answer "memory" memory-answer "blank" blank-answer}
 :village village))
(setv entry-room steps.id anchor-facts #("enid-pike" "enid-pike-rain-hat" "gorsewell-31-well-steps" "eva-piper" "kit-hart" "lou-hart" "well-steps" "gorse-way")
 walkthroughs {"finish-notes" #("ask enid about the notes" "ask kit about the three scraps" "ask eva about the table" "test the order with enid" "choose the two notes with enid" "make the notes account with kit" "finish the notes account with enid") "finish-memory" #("ask enid about the notes" "ask kit about the three scraps" "ask eva about the table" "test the order with enid" "choose eva memory with enid" "make the memory account with kit" "finish the memory account with enid")})
(setv optional-walkthroughs {"finish-memory" #("ask enid about the notes" "ask kit about the three scraps" "ask kit what bread means" "ask eva about the table" "ask eva about the rain" "ask eva what she remembers" "test the order with enid" "ask enid what the table note says" "ask kit to try another order" "ask enid about the blank" "ask eva about another memory" "ask kit to practice with a reader" "ask kit to read each note" "ask eva to check her words" "choose eva memory with enid" "make the memory account with kit" "finish the memory account with enid")})
(when (and (= __name__ "__main__") (in "--play" sys.argv)) (play-connected story-type))
