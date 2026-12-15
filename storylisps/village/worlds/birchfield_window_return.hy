"The Tool Back at the Window"
(import sys)
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story play-connected])
(setv v (Village) window (v.fact "birch-tool-loan-loan-window") shop (v.one window.id "building") road (v.one shop.id "street") tess (v.one shop.id "stewards") edna (v.fact "edna-marsh") mae (v.fact "mae-cole") bell (v.fact "birch-tool-loan-loan-window-desk-bell") tool "window-returned-hand-drill" board "window-return-board" sample "window-test-piece" mark "window-test-mark" first "window-first-place" second "window-second-place" ledger "window-public-loan-note" ledge "window-public-ledge")
(assert (= "staff" (get window.fields "access")))
(assert (= "staff" (get shop.fields "access")))
(assert (shop.allowed? "manage" tess.id))
(assert (bell.allowed? "shift" tess.id))
(assert (= window.id (get (v.initial-placement bell.id) 0)))
(assert (in tess.id (edna.targets "neighbor")))
(defn holder-answer [w] (cond (in "finish-loan" w.story) "Tess accepted Edna's return, then lent the same hand drill to Mae until four." (in "finish-hold" w.story) "Tess accepted Edna's return and kept the hand drill on the public ledge under her care; Mae will ask again at four." (in "accept-return" w.story) "Tess has accepted the hand drill back from Edna; Mae has not yet borrowed it." True "Edna still has the hand drill on loan."))
(defn record-answer [w] (cond (in "finish-loan" w.story) "The note records Edna's return and Mae's new loan until four." (in "finish-hold" w.story) "The note records Edna's return and Tess holding the drill; Mae will ask again at four." (in "accept-return" w.story) "The note records Edna's return; it does not yet record a new loan." True "Edna's return has not yet been recorded."))
(defn bell-answer [w] (if (in "ring-bell" w.story) "Tess rang the staff window bell once to mark that she was ready to receive Edna's return; the bell stayed at the window." "The staff window bell has not yet been rung for this return."))
(setv story-type (connected-story "The Tool Back at the Window" road.id
 "On Kite Rise, Edna is returning a separate hand drill to the staff Birch Tool Loan. Mae would like to borrow that same drill for a small board. Tess can ring the Loan Window bell from inside, receive Edna's actual return at the public side, and check the drill. Then she and Mae can agree a new loan until four or leave the drill with Tess and meet again at four."
 "Complete the return before deciding whether a new loan is made."
 {"finish-loan" #("finish-loan" "Tess lends the returned hand drill to Mae until four.") "finish-hold" #("finish-hold" "Tess keeps the returned hand drill and Mae will ask again at four.")}
 #((Beat "ask-tess" "ask-tess" tess.id
  "Tess meets the visitor at the public side of Birch Tool Loan. ‘The Loan Window and its bell are staff places,’ she says. ‘I can ring the bell from inside and meet Edna here. The visitor may stay on Kite Rise; there is no need to enter the workshop.’ She points to a small public ledge where she can check a separate returned tool."
  "Tess explained the staff window and offered a public-side return." :pattern "ask ?thing about the window")
 (Beat "ask-edna" "ask-edna" edna.id
  "Edna holds the separate hand drill she borrowed from the tool loan. She says her job is finished and she wants to hand this exact drill back to Tess. It remains Edna's responsibility until Tess accepts it. Edna has not given it to Mae, even though Mae is waiting nearby."
  "Edna offered to return the hand drill to Tess." :pattern "ask ?thing about the return" :after #("ask-tess") :reveal #(#(tool edna.id)))
 (Beat "ask-mae" "ask-mae" mae.id
  "Mae says she would like to make a small hole in a board using that same hand drill. She is willing to bring it back to Tess at four if a loan is offered. She will not take the drill directly from Edna; Tess needs to receive the return and decide whether the tool is available."
  "Mae requested a possible later loan and offered a return at four." :pattern "ask ?thing about the drill" :after #("ask-edna"))
 (Beat "ring-bell" "ring-bell" tess.id
  "Tess steps just inside the staff Loan Window and rings its desk bell once. Its sound tells Edna she is ready to receive the return at the public side. Tess leaves the bell at the window and comes back to the group. The visitor and Edna and Mae remain outside; ringing the bell has not transferred the drill."
  "Tess rang the window bell and returned to receive the drill outside." :pattern "ring the window bell with ?thing" :after #("ask-mae") :reveal #(#(bell.id window.id) #(ledge road.id) #(board road.id) #(sample board) #(first sample) #(second sample) #(mark first) #(ledger road.id)))
 (Beat "check-identity" "check-identity" edna.id
  "Edna points out the small hand drill she borrowed, and Tess checks it against the short loan entry on her own record. The separate drill has a small turn handle and a point for the sample board. It is not the window bell or the workshop's own bench brush. Mae watches but keeps her hands away until Tess accepts the return."
  "Edna and Tess identified the drill being returned." :pattern "check the returned tool with ?thing" :after #("ring-bell"))
 (Beat "accept-return" "accept-return" tess.id
  "Edna hands the drill to Tess at the public side. Tess accepts it, sets it on the clear ledge, and marks Edna's loan as returned on the separate note. Edna no longer holds the drill. Mae has asked about it, but a request and a return do not yet make a new loan."
  "Tess physically accepted Edna's drill and recorded the return." :pattern "accept the return with ?thing" :after #("check-identity") :reveal #(#(tool ledge)))
 (Beat "check-tool" "check-tool" tess.id
  "Tess looks over the returned drill at the ledge with Edna and Mae. She turns the small handle by hand, then stops. The handle turns in this check; she does not claim that this proves every future job will work. The drill stays in Tess's care while Mae asks about her particular board."
  "Tess checked the returned drill handle while keeping the tool." :pattern "check the drill with ?thing" :after #("accept-return"))
 (Beat "ask-board" "ask-board" mae.id
  "Mae points to a separate practice piece on the outside board. Her intended job needs a small hand-made hole, not a heavy machine. Tess offers to turn the drill once on this sample before deciding whether to lend it. Edna says the sample belongs to the exercise, not to the staff window."
  "Mae described her board and agreed to a separate sample check." :pattern "ask ?thing about the board" :after #("check-tool"))
 (Beat "test-sample" "test-sample" tess.id
  "Tess holds the practice piece steady and turns the drill on it. A small hole appears at the marked place; she lifts the drill away and sets it back on the ledge. Mae can see this one result on the sample. The check does not promise that every board or every use will give the same result."
  "Tess made one visible sample hole and kept the drill at the ledge." :pattern "test the sample with ?thing" :after #("ask-board") :reveal #(#(mark second)))
 (Beat "agree-terms" "agree-terms" mae.id
  "Mae says she can return this drill to Tess at the public window at four if Tess lends it now. Tess repeats the item, person and time. Mae also accepts that Tess might keep it today; in that case she will ask again at four rather than call a request a loan. Edna agrees her own return is already complete."
  "Mae and Tess named the possible loan, return time, and alternative." :pattern "agree the return time with ?thing" :after #("test-sample"))
 (Beat "compare" "compare" edna.id
  "Edna compares the two next steps. Tess can lend the accepted drill to Mae now for a return at four, or retain it while Mae comes back to ask at four. Both plans leave Edna's completed return on the note. A sample hole shows one check; it does not decide the loan for Tess or Mae."
  "Edna compared a new loan with Tess retaining the returned tool." :pattern "compare the next steps with ?thing" :after #("agree-terms"))
 (Beat "choose-loan" "choose-loan" mae.id
  "Mae chooses to borrow the drill now and Tess agrees. Tess repeats that Mae will return this same drill to her at the public window at four. Edna checks the note still shows her own return separately. The drill remains on Tess's ledge until she actually hands it to Mae."
  "Mae and Tess agreed a new loan until four." :pattern "choose the new loan with ?thing" :after #("compare") :group "choice")
 (Beat "hand-mae" "hand-mae" tess.id
  "Tess hands the returned drill to Mae. Mae takes it and repeats the public-window return at four. Tess adds a separate new line to the note naming Mae and this drill, without erasing Edna's completed return. The physical holder has changed; no one claims Mae has already returned it."
  "Tess physically lent the drill to Mae until four." :pattern "hand the drill to mae with ?thing" :after #("choose-loan") :reveal #(#(tool mae.id)))
 (Beat "finish-loan" "finish-loan" mae.id
  "Mae holds the drill she borrowed from Tess. The outside note records Edna's completed return and Mae's separate new loan until four. The sample hole remains visible on the practice piece, and the staff bell remains inside at its own window. Mae thanks Tess and keeps the drill for her board."
  "Mae holds the drill under a new agreed loan until four." :pattern "finish the new loan with ?thing" :after #("hand-mae") :group "ending")
 (Beat "choose-hold" "choose-hold" mae.id
  "Mae chooses to ask again at four rather than borrow the drill now. Tess agrees to keep it on the public ledge under her care until she takes it back inside. Edna's return is complete, but no new loan is made. Mae does not take the drill just because the test worked on the sample."
  "Mae chose to ask again at four while Tess kept the tool." :pattern "choose to ask later with ?thing" :after #("compare") :group "choice")
 (Beat "record-hold" "record-hold" tess.id
  "Tess leaves the drill on the ledge in her own care and adds a separate line: ‘Mae will ask at four; no new loan yet.’ Edna checks that her return remains recorded above it. Mae looks at the sample hole without touching the drill. The public path and staff door remain clear."
  "Tess recorded that she holds the drill and Mae will ask later." :pattern "record the held tool with ?thing" :after #("choose-hold"))
 (Beat "finish-hold" "finish-hold" mae.id
  "Mae leaves the drill with Tess at the public ledge. The note records Edna's completed return and Mae's plan to ask again at four, with no new loan. The sample hole remains visible; the staff bell stays at its window. Tess will be responsible for the drill while it remains in her care."
  "Tess retained the drill and Mae will ask again at four." :pattern "finish the held tool with ?thing" :after #("record-hold") :group "ending")
 (Beat "ask-bell" "ask-bell" tess.id
  "Tess says the desk bell belongs at the staff Loan Window. She is allowed to handle it as steward, and will ring it herself; the visitor is not offered it. Its sound can announce that Tess is ready, but it cannot itself receive a tool or make a loan."
  "Tess kept the staff bell at its window and described its limited signal." :pattern "ask ?thing about the bell" :after #("ring-bell"))
 (Beat "ask-neighbour" "ask-neighbour" edna.id
  "Edna says Tess is her neighbour, but the drill belongs to the tool loan rather than to either neighbour. Returning it means giving it to Tess in her workshop role and having Tess accept it. A request from Mae does not remove that first step."
  "Edna distinguished an offer from a neighbour from the workshop return." :pattern "ask ?thing about tess" :after #("check-identity"))
 (Beat "ask-hole" "ask-hole" mae.id
  "Mae points to the single hole Tess made in the practice piece. She can see where the point went through this sample, but cannot infer the result of a different board from that one mark. She will make her own choice about asking for the drill after the check."
  "Mae described the visible sample result and its limit." :pattern "ask ?thing about the hole" :after #("test-sample"))
 (Beat "ask-record" "ask-record" edna.id
  "Edna points to the outside note. Her return and a possible later loan need separate lines, because they name different holders. If the drill stays with Tess, the note should say so. If Tess hands it to Mae, it should name Mae and the return time. The note cannot move the tool by itself."
  "Edna asked for separate, clear return and loan lines." :pattern "ask ?thing about the record" :after #("accept-return"))
 (Beat "ask-four" "ask-four" tess.id
  "Tess says four is the agreed return time only if Mae actually takes the drill. If Tess keeps it, four is instead the time Mae will come back to ask. The same clock time has different meanings in the two plans, and the note should say which meaning applies."
  "Tess distinguished a return time from a later request time." :pattern "ask ?thing about four" :after #("agree-terms")))
 :rooms [road.id shop.id window.id] :closed [shop.id window.id] :cast {tess.id road.id edna.id road.id mae.id road.id}
 :props {bell.id None tool None board None sample None mark None first None second None ledger None ledge None}
 :local {tool (Entity "feature" "the separate hand drill" #("hand drill" "drill") "The tool Edna is returning to Birch Tool Loan.") board (Entity "feature" "the outside test board" #("test board") "A board supporting one separate practice piece.") sample (Entity "feature" "the practice piece" #("practice piece" "sample") "A separate piece for one drill test.") first (Entity "feature" "the untested mark place" #("first place") "The mark before the sample test.") second (Entity "feature" "the tested hole place" #("hole place") "The small hole after the sample test.") mark (Entity "feature" "the sample mark" #("sample mark" "hole") "The marked place that becomes the sample hole.") ledger (Entity "feature" "the outside loan note" #("loan note" "note") "A note for Edna's return and any later loan.") ledge (Entity "feature" "the public tool ledge" #("tool ledge" "ledge") "A clear place where Tess can check the returned tool.")}
 :fixtures [bell.id tool board sample mark first second ledger ledge] :open-holders {board "on" sample "on" first "on" second "on" ledge "on"} :aliases {tess.id #("tess") edna.id #("edna") mae.id #("mae")}
 :answers {"who holds the drill" holder-answer "what does the loan note say" record-answer "what happened at the bell" bell-answer} :village v))
(defclass WindowReturn [story-type]
 (defn description [self item]
  (if (= item ledger)
   (cond (in "hand-mae" self.story) "The note records Edna returned the hand drill; Tess then lent it to Mae until four."
         (in "record-hold" self.story) "The note records Edna returned the hand drill; Tess holds it and Mae will ask at four. No new loan has been made."
         (in "accept-return" self.story) "The note records Edna returned the hand drill to Tess. No new loan has been made yet."
         True "A note ready to record the actual return and any new loan.")
   (.description (super) item))))
(setv story-type WindowReturn entry-room road.id anchor-facts #("birch-tool-loan-loan-window" "birch-tool-loan-loan-window-desk-bell" "birch-tool-loan" "kite-rise" "tess-lark" "edna-marsh" "mae-cole")
 walkthroughs {"finish-loan" #("ask tess about the window" "ask edna about the return" "ask mae about the drill" "ring the window bell with tess" "check the returned tool with edna" "accept the return with tess" "check the drill with tess" "ask mae about the board" "test the sample with tess" "agree the return time with mae" "compare the next steps with edna" "choose the new loan with mae" "hand the drill to mae with tess" "finish the new loan with mae")
 "finish-hold" #("ask tess about the window" "ask edna about the return" "ask mae about the drill" "ring the window bell with tess" "check the returned tool with edna" "accept the return with tess" "check the drill with tess" "ask mae about the board" "test the sample with tess" "agree the return time with mae" "compare the next steps with edna" "choose to ask later with mae" "record the held tool with tess" "finish the held tool with mae")})
(setv optional-walkthroughs {"finish-hold" #("ask tess about the window" "ask edna about the return" "ask mae about the drill" "ring the window bell with tess" "ask tess about the bell" "check the returned tool with edna" "ask edna about tess" "accept the return with tess" "ask edna about the record" "check the drill with tess" "ask mae about the board" "test the sample with tess" "ask mae about the hole" "agree the return time with mae" "ask tess about four" "compare the next steps with edna" "choose to ask later with mae" "record the held tool with tess" "finish the held tool with mae")})
(when (and (= __name__ "__main__") (in "--play" sys.argv)) (play-connected story-type))
