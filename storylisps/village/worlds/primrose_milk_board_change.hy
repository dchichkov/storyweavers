"A Later Notice for the Board"
(import sys)
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.adventures.network [ItemView])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story play-connected])
(setv v (Village) board (v.fact "rose-bend-milk-kiosk-milk-board") kiosk (v.one board.id "building") street (v.one kiosk.id "street") tari (v.one kiosk.id "stewards") farah (v.fact "farah-bakr") zo (v.fact "zo-webb") card (v.fact "rose-bend-milk-kiosk-milk-board-notice-card") old "milk-old-delivery-note" update "milk-current-delivery-note" sleeve "milk-note-sleeve" file "milk-note-file" plan "milk-board-plan")
(assert (= "public" (get kiosk.fields "access") (get board.fields "access")))
(assert (kiosk.allowed? "manage" tari.id))
(assert (in farah.id (kiosk.targets "workers")))
(assert (= board.id (get (v.initial-placement card.id) 0)))
(assert (card.allowed? "shift" tari.id))
(defn result-answer [w] (cond (and (in "finish-cover" w.story) (in "choose-import" w.story)) "The earlier and current notes are side by side in Reem's clear sleeve at the board, each identified by time." (in "finish-cover" w.story) "The current note covers the earlier expected time; the earlier note remains underneath in the removable sleeve." (in "finish-file" w.story) "The current note is on the Milk Board and Tari keeps the earlier note in a separate file." True "Tari has not chosen how to display the current notice."))
(defn facts-answer [w] (if (in "check-current" w.story) "The earlier note expected a delivery at two. Farah checked that it has not arrived, and no new arrival time is known." "The group has not checked the current delivery state."))
(defn scope-answer [w] "The current note reports that this delivery has not arrived and its new time is unknown. It does not establish that every customer has seen the current note.")
(setv story-type (connected-story "A Later Notice for the Board" kiosk.id
 "At Rose Bend Milk Kiosk, an earlier note at the Milk Board says a delivery is expected at two. Farah has checked that the delivery has not arrived and has no new time to offer. Zo asks how someone reading the board will learn that the old expected time is no longer current. Tari can cover the earlier note temporarily or file it while posting a separate current note."
 "Check what is known, then choose how to show the current notice without inventing a time."
 {"finish-cover" #("finish-cover" "The current notice is visible, and the earlier note stays in the same sleeve.") "finish-file" #("finish-file" "Tari files the earlier note and posts the current notice separately.")}
 #((Beat "ask-tari" "ask-tari" tari.id
   "Tari manages the public Milk Kiosk. They point to a separate delivery note at the Milk Board: ‘Expected at two.’ ‘That was our earlier expected time,’ Tari says. ‘Farah has checked since then. Before we change the message, let's ask exactly what she knows and keep the shop's own notice card at its place.’"
   "Tari identified an earlier expected time and requested a current check." :pattern "ask ?thing about the delivery note" :reveal #(#(old board.id) #(update kiosk.id) #(sleeve kiosk.id) #(file kiosk.id) #(plan kiosk.id)))
   (Beat "ask-farah" "ask-farah" farah.id
   "Farah works at the kiosk. She says two has passed and the expected delivery has not arrived. She has no confirmed new time. Tari asks whether a delay means it will arrive at three. Farah says no: that would be a guess. The board should distinguish the earlier expected time from the state checked now."
   "Farah reported that the delivery has not arrived and no new time is known." :pattern "ask ?thing about the delivery" :after #("ask-tari"))
   (Beat "ask-zo" "ask-zo" zo.id
   "Zo says a person looking at the old note might think two is still the expected time. They want the board to show the current state without erasing the earlier record. Tari says they can keep the old paper under a removable cover or take it down into a separate file. The visitor may help check what a reader actually sees."
   "Zo wants a current message while keeping the earlier record available." :pattern "ask ?thing about reading the board" :after #("ask-farah"))
   (Beat "visit-board" "visit-board" tari.id
   "Tari, Farah and Zo go to the public Milk Board with you. The earlier note is visible there; the separate current note is blank. The kiosk notice card belongs at the board and stays where it is. Tari brings a removable sleeve and a file for the two possible arrangements, leaving the walking way clear."
   "The group reached the public board and prepared separate notice materials." :pattern "visit the milk board with ?thing" :after #("ask-zo") :reveal #(#(tari.id board.id) #(farah.id board.id) #(zo.id board.id) #(update board.id) #(sleeve board.id) #(file board.id) #(plan board.id)))
   (Beat "read-old" "read-old" zo.id
   "Zo reads the earlier note aloud: ‘Expected at two.’ Farah says that was the time written before the current check, not proof that the delivery arrived then. The note does not name a later time. Tari asks Zo to leave it in place until they have prepared a current message that matches the check."
   "Zo read the earlier expected time without treating it as a completed delivery." :pattern "read the earlier note with ?thing" :after #("visit-board"))
   (Beat "check-current" "check-current" farah.id
   "Farah checks the receiving place and returns to the board: the delivery has not arrived. No one has given her a new time. Zo repeats both parts: ‘not here yet’ and ‘new time unknown.’ Tari agrees that the current notice can say those facts, and must not replace the old time with a guess."
   "Farah checked no delivery has arrived and confirmed no new time is known." :pattern "check the current delivery with ?thing" :after #("read-old"))
   (Beat "write-update" "write-update" tari.id
   "Tari writes ‘earlier’ above the old expected time, then writes on the separate current note: ‘Now: delivery not here yet. New time unknown.’ Farah reads it back and agrees it matches her check. Zo asks whether it proves when the delivery will arrive; Tari says no. The earlier note remains unchanged while they decide how to display the current note."
   "Tari wrote a current notice without inventing a later time." :pattern "write the current note with ?thing" :after #("check-current"))
   (Beat "test-sleeve" "test-sleeve" zo.id
   "Zo slides a blank practice sheet into the separate removable sleeve and places another sheet in front. The front sheet can be read while the one underneath is hidden; both can be removed without tearing them. Tari asks Zo to return the practice sheets and leave the actual notes untouched until the display is chosen."
   "Zo tested a removable sleeve on blank sheets before touching the actual notes." :pattern "test the sleeve with ?thing" :after #("write-update"))
   (Beat "compare-plans" "compare-plans" farah.id
   "Farah compares the two plans. The current note can sit in front of the earlier note in the sleeve, keeping the earlier paper at the board but out of the reader's view. Or Tari can file the earlier note and put the current note directly on the board. Both show the checked present state; neither proves every customer has read it."
   "Farah compared a removable cover with filing the earlier note." :pattern "compare the two notice plans with ?thing" :after #("test-sleeve"))
   (Beat "choose-cover" "choose-cover" tari.id
   "Tari chooses the sleeve. They put the earlier note behind the current note and place both in the sleeve at the Milk Board. The earlier expected time is retained underneath, while the current message faces a reader. Tari keeps the kiosk's own notice card in its original place."
   "Tari placed the current note in front of the earlier note in the sleeve." :pattern "cover the earlier note with ?thing" :after #("compare-plans") :group "plan" :reveal #(#(old sleeve) #(update old) #(sleeve board.id)))
   (Beat "check-cover" "check-cover" zo.id
   "Zo stands at the usual reading place and reads the current note: ‘Now: delivery not here yet. New time unknown.’ Tari shows where the earlier note is kept, and Zo reads it too: ‘Earlier: expected at two.’ Zo checks that the current note remains visible from that same reader position. When the two notes are side by side, Zo can read both without moving either one."
   "Zo checked the current view and Tari showed Farah the earlier record." :pattern "check the covered notice with ?thing" :after #("compare-plans"))
   (Beat "finish-cover" "finish-cover" tari.id
   "Tari leaves the chosen sleeve at the Milk Board with the current notice visible. Farah keeps the separate plan note saying where the earlier paper is held. The new time remains unknown; Tari has not claimed that anyone outside this group has already read the change."
   "The current note is visible and the earlier note is retained in the chosen sleeve." :pattern "finish the covered notice with ?thing" :after #("check-cover") :group "ending" :reveal #(#(plan farah.id)))
   (Beat "choose-file" "choose-file" tari.id
   "Tari chooses to file the earlier note. They remove it from the board into the separate file and place the current note directly where a reader can see it. The earlier paper stays in the separate file, away from the public counter. The kiosk's own notice card stays in its original place."
   "Tari filed the earlier note and placed the current note directly at the board." :pattern "file the earlier note with ?thing" :after #("compare-plans") :group "plan" :reveal #(#(old file) #(file tari.id) #(update board.id)))
   (Beat "check-file" "check-file" zo.id
   "Zo reads the current note at the board: ‘Delivery not here yet. New time unknown.’ Farah asks where the old time went. Tari opens the separate file to show the earlier note, then closes it and keeps it in hand. The board shows the current state; the earlier expected time can be checked with Tari."
   "Zo read the current board while Tari retained the earlier note in a file." :pattern "check the filed notice with ?thing" :after #("choose-file"))
   (Beat "finish-file" "finish-file" tari.id
   "Tari leaves the current note at the Milk Board and keeps the file with the earlier note. Farah keeps the separate plan note saying where the earlier record went. No new delivery time is claimed, and no one says the current note has reached every customer."
   "The current note remains at the board and Tari keeps the earlier note filed." :pattern "finish the filed notice with ?thing" :after #("check-file") :group "ending" :reveal #(#(plan farah.id)))
   (Beat "ask-card" "ask-card" tari.id
   "The kiosk notice card belongs to the Milk Kiosk and is kept at the Milk Board. Tari can manage the kiosk and shift the card, but does not need to move it for this current note. The old delivery note and current note are separate papers, with their own limited notes."
   "Tari kept the kiosk's own notice card at the Milk Board." :pattern "ask ?thing about the notice card" :after #("visit-board"))
   (Beat "ask-two" "ask-two" zo.id
   "Zo asks whether the earlier ‘two’ means the delivery arrived at two. Farah says it was the time expected beforehand; it is not a record of arrival. Their later check shows the delivery is not here yet. Zo says the old note can be kept as history without showing it as the current time."
   "Zo distinguished an earlier expected time from a delivery record." :pattern "ask ?thing about the old time" :after #("read-old"))
   (Beat "ask-later" "ask-later" farah.id
   "Farah has not heard a new time from the person bringing the delivery. She will not fill the blank with an estimate merely because the earlier time has passed. When the delivery actually arrives, Tari can change the board again based on that event; this note is for the state checked now."
   "Farah declined to invent a new arrival time." :pattern "ask ?thing about a later time" :after #("check-current"))
   (Beat "ask-reader" "ask-reader" zo.id
   "Zo says the first visible sheet matters to someone who does not know the earlier conversation. The current note needs to be readable without lifting another page. Tari agrees to check the public face after either arrangement, while keeping the earlier paper available in its chosen place."
   "Zo asked for a readable current message without relying on the conversation." :pattern "ask ?thing about a reader" :after #("write-update"))
   (Beat "ask-sleeve" "ask-sleeve" zo.id
   "Zo takes the blank practice sheets out of the sleeve and puts them back. The sleeve is separate from the shop notice card. It can keep one actual note in front of another without joining them together; Tari may remove the notes again when the delivery state changes."
   "Zo checked that the two practice sheets can be removed from the sleeve." :pattern "ask ?thing about the sleeve" :after #("test-sleeve"))
   (Beat "ask-file" "ask-file" tari.id
   "Tari says the file is a separate place they will hold if they choose that route. The old note would no longer be the first thing a visitor reads at the board, but it would remain available to show what had been expected earlier. The file is not a claim that the delivery arrived."
   "Tari described retaining the earlier note away from the board." :pattern "ask ?thing about the file" :after #("compare-plans"))
   (Beat "ask-arrival" "ask-arrival" farah.id
   "Farah says the delivery has not arrived at the time of her check. She does not know whether it arrives soon or much later. She will tell Tari when she sees it; until then the current note must not promise a time or imply that the delivery has been collected."
   "Farah limited her observation to the current check." :pattern "ask ?thing about arrival" :after #("check-current"))
   (Beat "ask-plan" "ask-plan" zo.id
   "Zo asks Farah what the separate plan note is for. Farah says it will record where the earlier paper was left, so someone can find it without guessing. It will not replace the public current note or claim that people who are away have seen the current note."
   "Zo distinguished the separate plan note from the public current note." :pattern "ask ?thing about the plan note" :after #("compare-plans")))
 :rooms [kiosk.id board.id] :cast {tari.id kiosk.id farah.id kiosk.id zo.id kiosk.id}
 :props {card.id None old None update None sleeve None file None plan None}
 :local {old (Entity "feature" "the earlier delivery note" #("earlier note" "old note") "An earlier note saying the delivery was expected at two.") update (Entity "feature" "the current delivery note" #("current note") "A separate note for the delivery state checked now.") sleeve (Entity "feature" "the removable note sleeve" #("sleeve") "A separate sleeve that can hold an earlier note behind a current one.") file (Entity "feature" "Tari's note file" #("file") "A separate place Tari can keep the earlier note.") plan (Entity "feature" "the board plan note" #("plan note") "A note of where the earlier delivery paper was kept.")}
 :fixtures [card.id old update sleeve file plan] :open-holders {sleeve "in" old "on" file "in"} :aliases {tari.id #("tari") farah.id #("farah") zo.id #("zo")}
 :answers {"what does the board show now" result-answer "what is known about the delivery" facts-answer "what does the current notice prove" scope-answer} :village v))
(defclass MilkBoardChange [story-type]
 (setv import-views {#("eastgate-label-box" "reem-spare-clear-sleeve") (ItemView "borrowed-clear-sleeve" (Entity "item" "Reem's spare clear sleeve" #("clear sleeve" "spare sleeve") "A separate clear sleeve Reem gave the visitor after a paper-card test; another card and holder need their own check."))}
       fixtures (| story-type.fixtures #{"borrowed-clear-sleeve"})
       open-holders (| story-type.open-holders {"borrowed-clear-sleeve" "in"})
       beats (+ story-type.beats #((Beat "test-import" "test-import" zo.id
          "You offer Reem's spare clear sleeve for a test. Zo places the two actual narrow notes side by side in it: both fit and both remain readable. Tari tries the sleeve at the actual Milk Board and checks that its holder keeps the sleeve in place without covering either note. The earlier note is clearly marked ‘earlier’ and the current one ‘now’. They take both out again before choosing. The Eastgate test alone did not establish this fit."
          "Zo tested both actual notes and the board holder with Reem's separate sleeve." :pattern "test the clear sleeve with ?thing" :after #("compare-plans") :carry #("borrowed-clear-sleeve"))
         (Beat "choose-import" "choose-import" tari.id
          "You lend Reem's clear sleeve for this temporary posting. Tari places the earlier and current notes side by side inside it, with ‘earlier’ and ‘now’ visible, and puts the sleeve in the tested Milk Board holder. Both notes can be read without lifting a sheet. Tari agrees to return the sleeve to you when the posting ends; no return has happened yet."
          "Tari posted both notes, marked earlier and now, side by side in the visitor's clear sleeve." :pattern "post both notes with ?thing" :after #("test-import") :carry #("borrowed-clear-sleeve") :group "plan" :reveal #(#(old "borrowed-clear-sleeve") #(update "borrowed-clear-sleeve") #("borrowed-clear-sleeve" board.id)))))
       answers (| story-type.answers {"how did reem's sleeve help" (fn [w] (if (in "choose-import" w.story) "After Zo tested both notes and the board holder, Tari used Reem's sleeve to show the earlier and current notes side by side. The visitor lent it for this temporary posting." "Reem's sleeve has not been used for this posting."))}))
 (defn beat-blocker [self beat] (or (.beat-blocker (super) beat) (when (and (= beat.id "check-cover") (not (or (in "choose-cover" self.story) (in "choose-import" self.story)))) "Choose a sleeve arrangement before checking the board.")))
 (defn toward-beat [self id] (if (and (= id "check-cover") (in "compare-plans" self.story) (not (or (in "choose-cover" self.story) (in "choose-import" self.story)))) (self.toward-beat "choose-cover") (.toward-beat (super) id))))
(setv story-type MilkBoardChange)
(setv entry-room kiosk.id anchor-facts #("rose-bend-milk-kiosk-milk-board" "rose-bend-milk-kiosk-milk-board-notice-card" "rose-bend-milk-kiosk" "rose-bend" "tari-day" "farah-bakr" "zo-webb")
 walkthroughs {"finish-cover" #("ask tari about the delivery note" "ask farah about the delivery" "ask zo about reading the board" "visit the milk board with tari" "go to milk board" "read the earlier note with zo" "check the current delivery with farah" "write the current note with tari" "test the sleeve with zo" "compare the two notice plans with farah" "cover the earlier note with tari" "check the covered notice with zo" "finish the covered notice with tari") "finish-file" #("ask tari about the delivery note" "ask farah about the delivery" "ask zo about reading the board" "visit the milk board with tari" "go to milk board" "read the earlier note with zo" "check the current delivery with farah" "write the current note with tari" "test the sleeve with zo" "compare the two notice plans with farah" "file the earlier note with tari" "check the filed notice with zo" "finish the filed notice with tari")})
(setv optional-walkthroughs {"finish-cover" #("ask tari about the delivery note" "ask farah about the delivery" "ask zo about reading the board" "visit the milk board with tari" "go to milk board" "ask tari about the notice card" "read the earlier note with zo" "ask zo about the old time" "check the current delivery with farah" "ask farah about a later time" "ask farah about arrival" "write the current note with tari" "ask zo about a reader" "test the sleeve with zo" "ask zo about the sleeve" "compare the two notice plans with farah" "ask tari about the file" "ask zo about the plan note" "cover the earlier note with tari" "check the covered notice with zo" "finish the covered notice with tari")})
(when (and (= __name__ "__main__") (in "--play" sys.argv)) (play-connected story-type))
