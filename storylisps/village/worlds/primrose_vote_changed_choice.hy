"Sacha reconsiders a vote after Dian shows what the work needs."
(import sys)
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item play-connected])
(setv v (Village) marker (v.fact "meadow-board-room-vote-table-place-marker") place (v.one marker.id "kept-at") room (v.one place.id "building") road (v.one room.id "street") farah (v.one room.id "stewards") dian (v.fact "dian-webb") sacha (v.fact "sacha-noel") shelf "changed-vote-marker-shelf" table "changed-vote-table" sample "changed-vote-paper" wide "changed-vote-wide-place" small "changed-vote-small-place" wait "changed-vote-wait-place" dian-vote "changed-vote-dian-counter" sacha-vote "changed-vote-sacha-counter" paper "changed-vote-plan" board "changed-vote-sample-board")
(assert (= (get room.fields "access") "public"))
(assert (= (get place.fields "access") "public"))
(assert (room.allowed? "manage" farah.id))
(assert (marker.allowed? "shift" farah.id))
(assert (= (marker.one "owner") room.id))
(assert (in dian.id (farah.targets "neighbor")))
(assert (in sacha.id (farah.targets "neighbor")))
(setv entry-room road.id anchor-facts #("meadow-board-room-vote-table-place-marker" "meadow-board-room-vote-table" "meadow-board-room" "low-meadow" "farah-bakr" "dian-webb" "sacha-noel"))
(defn marker-place [w] (at-item w marker.id))
(defn evidence [w] (cond (in "sample-check" w.story) "Dian and Sacha saw that the sample sheet reaches beyond the small board; the wide place holds it in view." (in "sample-small" w.story) "The sheet is on the small board, with its edges beyond the board; the group has not yet discussed the comparison." (in "sample-wide" w.story) "The sheet is on the wide place; the small-board check has not happened yet." True "The sample sheet has not yet been compared at both places."))
(defn vote-state [w] (cond (in "vote-wide" w.story) "Dian and Sacha each placed their own counter at the wide place. Sacha changed their earlier small-place vote." (in "vote-wait" w.story) "Dian's counter remains at the wide place; Sacha took back their own counter and has not cast a new vote." (in "initial-votes" w.story) "Dian's counter is at the wide place and Sacha's is at the small place; both votes are still open to change." True "Dian and Sacha have not yet placed their votes."))
(defn outcome [w] (cond (in "use-wide" w.story) "Both chose the wide place; Dian put the sheet there to begin the shared work." (in "record-wait" w.story) "The group recorded that Sacha took back their vote and agreed to wait before choosing a place." True "The group has not yet completed a decision."))
(setv story-type (connected-story "A Vote Still Open" road.id
 "Dian and Sacha are choosing where to spread a sheet for a small shared task at Meadow Board Room. They agree that each may change or withdraw their own vote until the count is closed. Farah shows the Vote Table place marker and helps them compare the actual sheet at two places before either commits to a final vote."
 "Check what each person chose, compare the sheet, and let Sacha decide whether to change or withdraw their own vote."
 {"wide-end" #("both-choose-wide" "Both choose the wide place and begin their shared work.") "wait-end" #("vote-kept-back-wait" "Sacha withdraws their vote and the group waits before choosing.")}
 #((Beat "ask-farah" "ask-farah" farah.id
 "On Low Meadow, Farah says Dian and Sacha have a sheet to use for a small piece of shared work. 'They want one place for it today,' she says. 'At the Vote Table each can place a counter and can change or take back only their own counter until we close the count.' Farah manages the public Board Room and its place marker; you will help check what is visible, not cast either person's vote."
 "Farah explained that each person controls their own counter." :pattern "ask ?thing about the vote")
 (Beat "ask-dian" "ask-dian" dian.id
 "Dian says she prefers the wide place because she wants to see the whole sheet while they work. 'I will put my counter there,' she says. 'I can listen if Sacha finds a reason to use the small place.' Her preference is not yet a counter on the table."
 "Dian prefers a place where the whole sheet can be seen." :after #("ask-farah") :pattern "ask ?thing what she prefers")
 (Beat "ask-sacha" "ask-sacha" sacha.id
 "Sacha says they first prefer the small place because it leaves more table clear for other things. 'I want to see the sheet there before we close the count,' they add. Dian agrees to compare the actual sheet. Sacha has not yet placed a counter."
 "Sacha prefers to keep more table space clear." :after #("ask-dian") :pattern "ask ?thing what they prefer")
 (Beat "visit" "visit" farah.id
 "Farah takes Dian, Sacha and the visitor into the public Board Room and points to the Vote Table. 'The place marker belongs to this room,' she says. 'I can show it, but it is not a vote and nobody needs to take it.' The group will make its own small decision, not a rule for every visitor to the room."
 "Farah brought the group to the public Vote Table." :after #("ask-sacha") :reveal #(#(farah.id room.id) #(dian.id room.id) #(sacha.id room.id)) :pattern "visit the vote table with ?thing")
 (Beat "show-marker" "show-marker" farah.id
 "Farah moves the room's small red place marker from the Vote Table to a separate display spot beside the Vote Table. 'This identifies the Vote Table,' she says. 'It does not tell us which place wins, and it is not a counter.' Dian and Sacha can inspect it while it is there; Farah keeps responsibility for the marker."
 "Farah showed the Vote Table marker in a separate place." :after #("visit") :reveal #(#(table room.id) #(shelf place.id) #(marker.id table)) :pattern "show the table marker with ?thing")
 (Beat "check-marker" "check-marker" sacha.id
 "Sacha points to the place marker. 'That tells us where we are voting,' they say, 'not what anyone chose.' Farah agrees. She sets two separate choice places and two counters on the table, one counter for Dian and one for Sacha. Neither counter is a vote until its owner places it."
 "Sacha distinguished the table marker from the vote counters." :after #("show-marker") :reveal #(#(wide table) #(small table) #(wait table) #(dian-vote table) #(sacha-vote table)) :pattern "check the table marker with ?thing")
 (Beat "return-marker" "return-marker" farah.id
 "Farah returns the place marker to its shelf at the Vote Table. It still identifies the table and stays separate from the counters. She asks the two people to place their own counters so that everyone can see the starting choices."
 "Farah returned the place marker to its shelf." :after #("check-marker") :reveal #(#(marker.id shelf)) :pattern "return the table marker with ?thing")
 (Beat "initial-votes" "initial-votes" dian.id
 "Dian places her own counter at the wide place. Sacha places their own counter at the small place. Farah points to one at each and asks whether both understand that the vote is still open. They agree: either owner may change or withdraw their own counter before the count closes."
 "Dian and Sacha placed different initial votes, with the count open." :after #("return-marker") :reveal #(#(dian-vote wide) #(sacha-vote small)) :pattern "place the first votes with ?thing")
 (Beat "sample-wide" "sample-wide" dian.id
 "Dian lays a separate sample sheet at the wide place. The entire sheet fits in view. The two vote counters remain at their separate choices; the sample is not a vote. Sacha can inspect the sheet before comparing it with the smaller board."
 "Dian placed the sample sheet at the wide place." :after #("initial-votes") :reveal #(#(sample wide)) :pattern "place the sheet at the wide place with ?thing")
 (Beat "sample-small" "sample-small" sacha.id
 "Sacha moves the sample sheet onto the separate small board. Its edges extend beyond the board. The sheet stays there so the group can look before Sacha says what this means for their vote. The two counters have not moved."
 "Sacha placed the sample on the small board for comparison." :after #("sample-wide") :reveal #(#(board small) #(sample board)) :pattern "place the sheet on the small board with ?thing")
 (Beat "sample-check" "sample-check" sacha.id
 "Sacha points to the parts of the sheet beyond the small board. Dian agrees that the group can see more of the sheet at the wide place. 'I wanted the small place to leave room,' Sacha says, 'but I did not see these edges before.' Farah says the comparison is evidence, not a vote change on its own. Only Sacha can move Sacha's counter."
 "Sacha and Dian checked the edges of the sheet at the small board." :after #("sample-small") :pattern "check the sheet edges with ?thing")
 (Beat "discuss" "discuss" farah.id
 "Farah repeats the local rule: Dian's counter stays under Dian's control, and Sacha may keep, move or withdraw Sacha's. The group agreed to begin the shared work only if both actively choose the same place. If Sacha withdraws, the count stays open and the group waits. Sacha says they need to decide what the comparison means to them."
 "Farah confirmed the rule before Sacha's final choice." :after #("sample-check") :pattern "confirm the open count with ?thing")
 (Beat "vote-wide" "vote-wide" sacha.id
 "Sacha moves their own counter from the small place to the wide place, beside Dian's. 'Seeing the full sheet matters more to me now,' they say. Dian leaves her own counter where she placed it. Farah does not move either counter for them."
 "Sacha changed their own vote to the wide place." :after #("discuss") :group "choice" :reveal #(#(sacha-vote wide)) :pattern "change sachas vote with ?thing")
 (Beat "count-wide" "count-wide" dian.id
 "Dian points to her counter and Sacha points to theirs. Both are at the wide place. Each confirms the counter is their own current choice; Farah notes two active choices for the same place. The marker remains on its shelf and the sample is still on the small board until moved."
 "Dian and Sacha confirmed two active votes for the wide place." :after #("vote-wide") :pattern "check the wide count with ?thing")
 (Beat "use-wide" "use-wide" dian.id
 "Dian moves the sheet from the small board to the wide place. Sacha checks that the full sheet is visible, then puts a pencil beside it. They begin their shared work where both chose. Farah keeps a separate record of their two active votes; the place marker has not been counted."
 "Dian set the sheet at the wide place both chose." :after #("count-wide") :reveal #(#(sample wide) #(paper table)) :pattern "begin at the wide place with ?thing")
 (Beat "wide-end" "wide-end" farah.id
 "Farah checks the final record with both people. Dian and Sacha chose the wide place, and the sheet is there for their work. Sacha changed only their own counter after seeing the comparison. Farah leaves the room's place marker on its shelf for the next visitors."
 "The wide-place decision and first setup are complete." :after #("use-wide") :pattern "finish the wide decision with ?thing")
 (Beat "vote-wait" "vote-wait" sacha.id
 "Sacha takes their own counter away from the small place and puts it at the separate waiting place. 'I need more time to decide,' they say. Dian leaves her counter at the wide place. A counter taken back is not a vote for either choice, and nobody moves it for Sacha."
 "Sacha took back their own vote and placed the counter at waiting." :after #("discuss") :group "choice" :reveal #(#(sacha-vote wait)) :pattern "withdraw sachas vote with ?thing")
 (Beat "check-wait" "check-wait" dian.id
 "Dian points to her own counter at the wide place and Sacha points to their counter at the waiting place at waiting. Farah counts one active vote and no second active choice. The group had agreed to begin only when both actively chose the same place, so the comparison has not settled their plan."
 "The group checked one active vote and one counter kept back." :after #("vote-wait") :pattern "check the waiting count with ?thing")
 (Beat "record-wait" "record-wait" farah.id
 "Farah writes that Dian chose the wide place, Sacha took back their vote, and the group is waiting. She puts the record on the table where both can see it. Sacha leaves the sample on the small board for another look; neither place has been chosen for the work."
 "Farah recorded the vote Sacha took back and the group's wait." :after #("check-wait") :reveal #(#(paper table)) :pattern "record the waiting decision with ?thing")
 (Beat "wait-end" "wait-end" dian.id
 "Dian agrees to wait rather than treat the counter Sacha took back as a vote for her choice. Sacha thanks her for leaving the count open. The sample remains on the small board for another look, and the room's place marker stays on its shelf."
 "The group waits with the vote still open." :after #("record-wait") :pattern "finish with the vote open with ?thing")
 (Beat "detail-marker" "detail-marker" farah.id "Farah says the room's small marker identifies the Vote Table. She manages it; neither person needs to take it. The marker is not one of the two counters and is never included in the count." "Farah explained the place marker." :after #("show-marker") :pattern "ask ?thing about the place marker")
 (Beat "detail-dian" "detail-dian" dian.id "Dian says her counter records her own choice, not Sacha's. She values seeing the whole sheet and will listen to Sacha before the count is closed." "Dian explained her preference." :after #("initial-votes") :pattern "ask ?thing about her counter")
 (Beat "detail-sacha" "detail-sacha" sacha.id "Sacha says they first wanted the small place to leave more table space clear. The sample lets them see what that gives up. They alone decide whether to keep, move or withdraw their own counter." "Sacha explained their initial preference." :after #("sample-check") :pattern "ask ?thing about their counter")
 (Beat "detail-sheet" "detail-sheet" sacha.id "Sacha says the small board does not hold the whole sample sheet in view. The group saw that at the table; the sample itself is not a vote. A person still has to decide what the comparison means to them." "Sacha explained the observed comparison." :after #("sample-check") :pattern "ask ?thing about the sheet edges")
 (Beat "detail-rule" "detail-rule" farah.id "Farah says each person may move only their own counter while the count is open. The group agreed that both must actively choose the same place before beginning; a counter kept back does not count for either." "Farah explained the open-count rule." :after #("discuss") :pattern "ask ?thing about the counting rule")
 (Beat "detail-wait" "detail-wait" dian.id "Dian says waiting is a real option if Sacha is not ready to choose. She will not treat silence or a counter kept back as agreement with her own vote." "Dian explained the waiting option." :after #("discuss") :pattern "ask ?thing about waiting")
 ) :rooms [road.id room.id place.id] :cast {farah.id road.id dian.id road.id sacha.id road.id} :props {marker.id place.id shelf None table None sample None wide None small None wait None dian-vote None sacha-vote None paper None board None}
 :local {shelf (Entity "feature" "the Vote Table marker shelf" #("marker shelf" "shelf") "Farah's shelf for the room's place marker.") table (Entity "feature" "the public vote work table" #("work table" "table") "The public table beside the Vote Table place.") wide (Entity "feature" "the wide place" #("wide place") "The wide choice for the shared sheet.") small (Entity "feature" "the small place" #("small place") "The small choice for the shared sheet.") wait (Entity "feature" "the waiting place" #("waiting place") "A separate place for a counter kept back.") dian-vote (Entity "feature" "Dian's vote counter" #("dians counter") "Only Dian may move her counter.") sacha-vote (Entity "feature" "Sacha's vote counter" #("sachas counter") "Only Sacha may move their counter.") sample (Entity "feature" "the sample sheet" #("sample sheet" "sheet") "The sheet used to compare the two places.") board (Entity "feature" "the small board" #("small board" "board") "The small board for comparing the sheet.") paper (Entity "feature" "the vote record" #("vote record" "record") "Farah's record of the actual count.")}
 :fixtures [marker.id shelf table wide small wait dian-vote sacha-vote sample board paper] :open-holders {table "on" shelf "on" wide "on" small "on" wait "on" board "on"} :aliases {farah.id #("farah") dian.id #("dian") sacha.id #("sacha") marker.id #("place marker" "table marker" "marker")}
 :answers {"where is the table marker" marker-place "what did the sheet show" evidence "what are the current votes" vote-state "what did the group decide" outcome "where is dians counter" (fn [w] (at-item w dian-vote)) "where is sachas counter" (fn [w] (at-item w sacha-vote)) "where is the sample sheet" (fn [w] (at-item w sample))} :village v))
(defclass VoteChangedChoice [story-type]
 (defn play-beat [self beat]
  (cond
   (= beat.id "detail-marker") (.play-beat (super) (beat._replace :reply (+ "Farah says the marker identifies the Vote Table; it is not a vote. " (marker-place self))))
   (= beat.id "detail-dian") (.play-beat (super) (beat._replace :reply (+ "Dian says she controls only her own counter. " (vote-state self))))
   (= beat.id "detail-sacha") (.play-beat (super) (beat._replace :reply (+ "Sacha first wanted the small place to leave more room. " (vote-state self))))
   (= beat.id "detail-sheet") (.play-beat (super) (beat._replace :reply (+ "Sacha recalls that the sheet reached beyond the small board. " (vote-state self))))
   (= beat.id "detail-wait") (.play-beat (super) (beat._replace :reply (+ "Dian says a counter kept back is not agreement. " (vote-state self) " " (outcome self))))
   True (.play-beat (super) beat)))
 (defn description [self item] (cond (= item marker.id) (+ "The room's small red Vote Table marker is not a counter. " (marker-place self)) (= item sample) (+ "The separate sample sheet. " (evidence self)) (= item paper) (outcome self) True (.description (super) item))))
(setv story-type VoteChangedChoice)
(setv walkthroughs {"wide-end" #("ask farah about the vote" "ask dian what she prefers" "ask sacha what they prefer" "visit the vote table with farah" "go to meadow board room" "show the table marker with farah" "check the table marker with sacha" "return the table marker with farah" "place the first votes with dian" "place the sheet at the wide place with dian" "place the sheet on the small board with sacha" "check the sheet edges with sacha" "confirm the open count with farah" "change sachas vote with sacha" "check the wide count with dian" "begin at the wide place with dian" "finish the wide decision with farah") "wait-end" #("ask farah about the vote" "ask dian what she prefers" "ask sacha what they prefer" "visit the vote table with farah" "go to meadow board room" "show the table marker with farah" "check the table marker with sacha" "return the table marker with farah" "place the first votes with dian" "place the sheet at the wide place with dian" "place the sheet on the small board with sacha" "check the sheet edges with sacha" "confirm the open count with farah" "withdraw sachas vote with sacha" "check the waiting count with dian" "record the waiting decision with farah" "finish with the vote open with dian")})
(when (and (= __name__ "__main__") (in "--play" sys.argv)) (play-connected story-type))
