"The Tie at the Vote Table"
(import sys)
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story play-connected])
(setv village (Village) table (village.fact "meadow-board-room-vote-table") room (village.one table.id "building") farah (village.one room.id "stewards") marker (village.fact "meadow-board-room-vote-table-place-marker") street (village.one room.id "street") zo (village.fact "zo-webb") blythe (village.fact "blythe-pope") reading "vote-reading-place" drawing "vote-drawing-place" first "vote-first-counter" second "vote-second-counter" third "vote-visitor-counter" plan "vote-session-plan")
(assert (= "public" (get room.fields "access") (get table.fields "access")))
(assert (= table.id (get (village.initial-placement marker.id) 0)))
(assert (room.allowed? "manage" farah.id))
(assert (marker.allowed? "shift" farah.id))
(defn result-answer [w] (cond (in "finish-tie" w.story) "The vote remained one to one; the visitor left the third counter unused and the group agreed to pause before choosing a session." (in "finish-read" w.story) "The group chose the reading session by two votes to one; Farah kept the plan at the Vote Table." (in "finish-draw" w.story) "The group chose the drawing session by two votes to one; Farah kept the plan at the Vote Table." True "The group has not completed its vote."))
(defn count-answer [w] (cond (in "finish-tie" w.story) "One counter remains at each choice and the visitor’s counter remains unused." (in "finish-read" w.story) "Two counters are at reading and one at drawing." (in "finish-draw" w.story) "One counter is at reading and two at drawing." (in "check-tie" w.story) "One counter is at each choice before the visitor votes." True "The existing votes have not been checked."))
(defn marker-answer [w] "Farah manages the Board Room and keeps the Vote Table place marker at the table.")
(setv story-type
 (connected-story "The Tie at the Vote Table" room.id
 "At Meadow Board Room, Zo and Blythe have one short session to plan with Farah. They have each chose a different activity: reading or drawing. They invite you to cast the third vote at the public Vote Table, after checking that the choices and count are clear."
 "Check the two votes, cast a third, and record the group's chosen session."
 {"finish-tie" #("finish-tie" "The one-to-one tie is recorded and the group pauses.") "finish-read" #("finish-read" "The group records reading as its chosen session.") "finish-draw" #("finish-draw" "The group records drawing as its chosen session.")}
 #((Beat "ask-farah" "ask-farah" farah.id
    "Farah points to two choice spaces at the public Vote Table. ‘We have time for one short session today,’ she says. ‘Zo chose drawing, and Blythe chose reading. They each placed a counter. We agreed that you may cast a third after hearing both choices, and the one with two counters will be our plan; if you leave it unused, we will pause with a tie.’ The table's place marker stays where Farah keeps it."
    "Farah invited a third vote between reading and drawing for this group's session." :pattern "ask ?thing about the vote" :reveal #(#(reading room.id) #(drawing room.id) #(first reading) #(second drawing) #(third room.id)))
   (Beat "ask-blythe" "ask-blythe" blythe.id
    "Blythe says she chose reading because she has a short piece she would like to share. She is willing to draw if that wins. ‘The counter records my preference; it doesn't make anyone else vote the same way,’ she says. Farah confirms that the vote is for this small group's session, not a rule for the whole Board Room."
    "Blythe chose reading and accepts the group's agreed vote." :pattern "ask ?thing about reading" :after #("ask-farah"))
   (Beat "ask-zo" "ask-zo" zo.id
    "Zo says they chose drawing because they want to make a picture together. They can join a reading session too. Zo asks if the visitor can feel which choice is which before voting. Farah offers to put a different raised paper shape beside each written word, then let everyone check the positions."
    "Zo chose drawing and asked for a way to distinguish the choices by touch." :pattern "ask ?thing about drawing" :after #("ask-blythe"))
   (Beat "mark-choices" "mark-choices" farah.id
    "Farah puts a round paper shape beside ‘reading’ and a long paper shape beside ‘drawing.’ Zo feels each one and reads the word with Farah. Blythe asks whether the shapes are votes. Farah says no: the shapes identify the choice spaces; only the separate counters are counted. She leaves the table marker in its usual place."
    "Farah added different touch shapes to identify the two choice spaces." :pattern "mark the choices with ?thing" :after #("ask-zo") :reveal #(#(reading table.id) #(drawing table.id) #(third table.id) #(farah.id table.id) #(zo.id table.id) #(blythe.id table.id)))
   (Beat "check-tie" "check-tie" zo.id
    "Zo points to Blythe's counter at reading and their own at drawing. Farah counts one in each place. The raised shapes are not counted. Blythe agrees the count is tied before the visitor's counter is placed. Farah leaves the third counter separate and asks the visitor to choose only after checking both spaces."
    "Zo and Farah checked one existing counter at each choice." :pattern "check the existing votes with ?thing" :after #("mark-choices"))
   (Beat "test-reading" "test-reading" blythe.id
    "Blythe reads one line from her short piece. Zo asks whether choosing reading means nobody may draw at another time. Blythe says no: this vote chooses the next short session only. Farah checks that there is room to sit and listen without blocking the table. The line is a sample, not an extra vote."
    "Blythe offered a sample of reading and limited the decision to this session." :pattern "try the reading with ?thing" :after #("check-tie"))
   (Beat "test-drawing" "test-drawing" zo.id
    "Zo makes one small line on a spare page and invites Blythe to add another. They can make a shared picture within the short session. Blythe says the sample helps her understand the option, though her existing counter remains at reading. Farah keeps the spare page away from the counters so it cannot be mistaken for a vote."
    "Zo and Blythe tried a shared drawing without changing either existing vote." :pattern "try the drawing with ?thing" :after #("test-reading"))
   (Beat "agree-count" "agree-count" farah.id
    "Farah repeats the rule with both people: each existing counter stays with its owner's choice, and the visitor places the third at one space. They will count counters, not touch shapes or sample pages. The choice with two counters becomes today's session; if the visitor leaves the counter unused, the group will record the tie and pause. Zo and Blythe agree."
    "Farah confirmed the three-counter rule with Zo and Blythe." :pattern "agree the counting rule with ?thing" :after #("test-drawing"))
   (Beat "choose-blank" "choose-blank" zo.id
    "You leave the third counter unused. Zo points to the separate counter and confirms it has not been placed at either choice. Blythe keeps her reading vote and Zo keeps their drawing vote. Farah says the group has no choice with two counters and will pause rather than call either choice the winner. She writes ‘one to one, third counter unused’ on the plan."
    "The visitor left the third counter unused; Farah recorded the one-to-one tie." :pattern "leave the third counter unused with ?thing" :after #("agree-count") :group "vote" :reveal #(#(plan table.id)))
   (Beat "finish-tie" "finish-tie" blythe.id
    "Blythe and Zo check that one counter remains at each choice and the third is still separate. Farah keeps the written tie at the Vote Table. They agree to pause the session choice and discuss another way to decide later; neither a reading nor a drawing session is chosen today."
    "The group recorded the tie and paused its session choice." :pattern "finish the tied vote with ?thing" :after #("choose-blank") :group "ending")
   (Beat "choose-read" "choose-read" zo.id
    "You place the third counter at reading, beside Blythe's. Zo feels the round choice shape and counts two counters there; drawing has Zo's one. Farah writes ‘reading today, two to one’ on a separate plan. Zo accepts the result and asks Blythe to choose the first line."
    "The third vote made reading the two-to-one choice." :pattern "vote for reading with ?thing" :after #("agree-count") :group "vote" :reveal #(#(third reading) #(plan table.id)))
   (Beat "finish-read" "finish-read" blythe.id
    "Blythe reads the first line while Zo listens and Farah keeps the written plan at the Vote Table. The counters remain two at reading and one at drawing so the group can check the count. The choice covers this session only; Zo's drawing idea is available for another day."
    "The group began reading and retained the two-to-one plan." :pattern "finish the reading vote with ?thing" :after #("choose-read") :group "ending")
   (Beat "choose-draw" "choose-draw" zo.id
    "You place the third counter at drawing, beside Zo's. Zo feels the long choice shape and counts two counters there; reading has Blythe's one. Farah writes ‘drawing today, two to one’ on a separate plan. Blythe accepts the result and asks Zo where to begin the picture."
    "The third vote made drawing the two-to-one choice." :pattern "vote for drawing with ?thing" :after #("agree-count") :group "vote" :reveal #(#(third drawing) #(plan table.id)))
   (Beat "finish-draw" "finish-draw" blythe.id
    "Zo and Blythe add a line each to the spare page while Farah keeps the written plan at the Vote Table. The counters remain one at reading and two at drawing so the group can check the count. The choice covers this session only; Blythe's reading is available for another day."
    "The group began drawing and retained the two-to-one plan." :pattern "finish the drawing vote with ?thing" :after #("choose-draw") :group "ending")
   (Beat "ask-session" "ask-session" farah.id
    "Farah says the vote concerns the next short session for this small group. Another group using the Board Room can make its own plan. Blythe agrees that her reading preference should not reserve the room for every future meeting. Zo says the drawing idea can wait for another time if reading wins today."
    "Farah limited the vote to this group's next short session." :pattern "ask ?thing about the session" :after #("ask-farah"))
   (Beat "ask-choice" "ask-choice" blythe.id
    "Blythe says she placed one counter at reading because she wants to share a short piece. She can accept the drawing plan if it receives two votes. Zo asks whether Blythe must move her counter to the chosen side afterward. Farah says no: the counters preserve what each person chose as well as the count."
    "Blythe will leave her reading counter where she placed it." :pattern "ask ?thing about her counter" :after #("ask-blythe"))
   (Beat "ask-shapes" "ask-shapes" zo.id
    "Zo feels the round paper shape at reading and the long shape at drawing. Farah asks them to find each again after lifting their hand. Zo identifies both. Blythe points out that the shapes stay beside the words and are not among the three vote counters. Zo agrees to count only the counters."
    "Zo checked the two different touch shapes without counting them as votes." :pattern "ask ?thing about the touch shapes" :after #("mark-choices"))
   (Beat "ask-count" "ask-count" farah.id
    "Farah counts aloud: one counter at reading, one at drawing, and one still available for the visitor. Zo checks the same three objects by touch. Blythe asks whether a choice shape can be counted as a fourth. Farah says no; the shapes identify positions, while the counters record choices. The two existing votes remain tied."
    "Farah and Zo counted two placed counters and one available counter." :pattern "ask ?thing to count the counters" :after #("check-tie"))
   (Beat "ask-read-again" "ask-read-again" blythe.id
    "Blythe offers to read a second short line, but Zo asks to save it for the actual session if reading wins. Blythe agrees. The one line they heard gives the visitor an idea of the choice; it does not use up Blythe's reading or add another counter. Farah keeps the session decision open."
    "Blythe saved the rest of her reading until after the decision." :pattern "ask ?thing about the reading sample" :after #("test-reading"))
   (Beat "ask-draw-again" "ask-draw-again" zo.id
    "Zo shows Blythe the spare page with their two lines. Blythe can tell where her line meets Zo's. They agree that if drawing wins, each can add a line without one person taking over the whole page. Farah leaves this page separate from the vote spaces, so a drawing mark cannot be counted as a counter."
    "Zo and Blythe kept the sample page separate from the vote." :pattern "ask ?thing about the drawing sample" :after #("test-drawing"))
   (Beat "ask-tie" "ask-tie" zo.id
    "Zo asks what would happen if the visitor did not want to vote. Farah says the first two counters would still be one and one, so the group would need a different agreement. They have invited the visitor to decide and will use the third counter only if it is placed. No one counts a blank choice as a vote for either side."
    "Farah distinguished a remaining tie from a placed third vote." :pattern "ask ?thing about leaving the vote blank" :after #("agree-count"))
   (Beat "ask-change" "ask-change" farah.id
    "Farah says the count will remain visible after the choice, and she will write the result on a separate plan. Zo asks whether the group can choose the other activity another day. Farah says yes: today's result sets only this session. If this group later makes a different plan, it should record that new choice separately."
    "Farah will record this session without making a rule for later meetings." :pattern "ask ?thing about a later session" :after #("agree-count"))
   (Beat "ask-choice-again" "ask-choice-again" blythe.id
    "Blythe names both spaces and their touch shapes: round for reading, long for drawing. Zo confirms their own counter is at drawing and Blythe's is at reading. Farah offers the visitor the third counter. The visitor may choose either space; the group has agreed to begin the one that then has two counters."
    "Blythe and Zo confirmed the two choices and offered the third vote." :pattern "ask ?thing to name the choices" :after #("agree-count"))
   (Beat "ask-marker" "ask-marker" farah.id
    "You ask to take the Vote Table place marker as a counter. Farah says it belongs to the Board Room and marks the table's place; it is not a vote. She can shift it as the steward but keeps it at the table. The three separate counters are the only items counted for this decision."
    "Farah kept the table marker separate from the three vote counters." :pattern "ask ?thing about the table marker" :after #("ask-farah")))
 :rooms [room.id table.id street.id] :cast {farah.id room.id zo.id room.id blythe.id room.id}
 :props {marker.id None reading None drawing None first None second None third None plan None}
 :local {reading (Entity "feature" "the reading choice" #("reading") "A choice space marked with a round shape.") drawing (Entity "feature" "the drawing choice" #("drawing") "A choice space marked with a long shape.") first (Entity "feature" "Blythe's counter" #("blythe counter") "Blythe's reading vote.") second (Entity "feature" "Zo's counter" #("zo counter") "Zo's drawing vote.") third (Entity "feature" "the visitor's counter" #("visitor counter") "A third vote for one choice.") plan (Entity "feature" "the session plan" #("plan") "Farah's record of the chosen session and count.")}
 :fixtures [marker.id reading drawing first second third plan] :open-holders {reading "on" drawing "on"} :aliases {farah.id #("farah") zo.id #("zo") blythe.id #("blythe")}
 :answers {"which session won" result-answer "how were the counters placed" count-answer "where is the table marker" marker-answer} :village village))
(setv entry-room room.id anchor-facts #("meadow-board-room-vote-table" "meadow-board-room-vote-table-place-marker" "meadow-board-room" "farah-bakr" "zo-webb" "blythe-pope" "low-meadow")
 walkthroughs {"finish-tie" #("ask farah about the vote" "ask blythe about reading" "ask zo about drawing" "mark the choices with farah" "go to vote table" "check the existing votes with zo" "try the reading with blythe" "try the drawing with zo" "agree the counting rule with farah" "leave the third counter unused with zo" "finish the tied vote with blythe") "finish-read" #("ask farah about the vote" "ask blythe about reading" "ask zo about drawing" "mark the choices with farah" "go to vote table" "check the existing votes with zo" "try the reading with blythe" "try the drawing with zo" "agree the counting rule with farah" "vote for reading with zo" "finish the reading vote with blythe") "finish-draw" #("ask farah about the vote" "ask blythe about reading" "ask zo about drawing" "mark the choices with farah" "go to vote table" "check the existing votes with zo" "try the reading with blythe" "try the drawing with zo" "agree the counting rule with farah" "vote for drawing with zo" "finish the drawing vote with blythe")})
(setv optional-walkthroughs {"finish-read" #("ask farah about the vote" "ask farah about the table marker" "ask farah about the session" "ask blythe about reading" "ask blythe about her counter" "ask zo about drawing" "mark the choices with farah" "go to vote table" "ask zo about the touch shapes" "check the existing votes with zo" "ask farah to count the counters" "try the reading with blythe" "ask blythe about the reading sample" "try the drawing with zo" "ask zo about the drawing sample" "agree the counting rule with farah" "ask zo about leaving the vote blank" "ask farah about a later session" "ask blythe to name the choices" "vote for reading with zo" "finish the reading vote with blythe")})
(when (and (= __name__ "__main__") (in "--play" sys.argv)) (play-connected story-type))
