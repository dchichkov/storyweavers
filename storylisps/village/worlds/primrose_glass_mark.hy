"The Line That Turns"
(import sys)
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.adventures.network [ItemView])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story play-connected])
(setv v (Village) bell (v.fact "violet-watchmaker-glass-bell") shop (v.one bell.id "building") street (v.one shop.id "street") dian (v.one shop.id "stewards") abel (v.fact "abel-nunn") blythe (v.fact "blythe-pope") wipe (v.fact "violet-watchmaker-glass-bell-wipe") cover "bell-study-cover" sample "bell-study-sample" trace "bell-study-line" front "bell-front-view" side "bell-side-view" board "bell-outside-board" note "bell-study-note")
(assert (= "staff" (get shop.fields "access") (get bell.fields "access")))
(assert (shop.allowed? "manage" dian.id))
(assert (in abel.id (shop.targets "workers")))
(assert (in blythe.id (abel.targets "neighbor")))
(assert (= bell.id (get (v.initial-placement wipe.id) 0)))
(assert (wipe.allowed? "shift" dian.id))
(setv corner-stop "borrowed-billy-corner-stop" corner-slip "bell-corner-check-slip")
(defn result-answer [w] (cond (in "finish-wipe" w.story) "Dian wiped the outside of the separate cover; the line came away onto the shop wipe, which returned to Glass Bell." (in "finish-note" w.story) "Dian left the line on the separate cover and returned it to Glass Bell with a note that it moved with the cover." True "The group has not chosen how to finish the cover check."))
(defn evidence-answer [w] (if (in "turn-cover" w.story) "When Dian turned the cover while the sample underneath stayed still, the line moved with the cover. This did not establish which side of the cover held the line." "The cover has not yet been turned against the still sample."))
(defn access-answer [w] "Violet Watchmaker and Glass Bell are staff places. Dian and Abel bring a separate demonstration outside, and Dian is responsible for returning the shop wipe.")
(setv story-type (connected-story "The Line That Turns" street.id
 "Outside Violet Watchmaker, Blythe sees a line through a clear cover and thinks it is on the sample beneath. Abel thinks it may be on the cover. Dian can bring a separate demonstration outside from the staff Glass Bell so they can turn the cover while keeping the sample still, then decide whether to wipe it or leave the line for another look."
 "Find which object the line moves with, then choose whether to wipe or record the cover."
 {"finish-wipe" #("finish-wipe" "Dian removes the line from the outside of the cover with the shop wipe.") "finish-note" #("finish-note" "Dian leaves the line for a later check and records the turn test.")}
 #((Beat "ask-blythe" "ask-blythe" blythe.id
   "Blythe says she saw a line through a clear cover over a small sample. ‘It looked as if the line was on the piece underneath,’ she says. Abel, her neighbor, says the line might be on the cover instead. Neither wants to describe the sample as marked until they test which object the line moves with."
   "Blythe and Abel disagree about which object carries the visible line." :pattern "ask ?thing about the line")
   (Beat "ask-dian" "ask-dian" dian.id
   "Dian manages the staff watchmaker and its Glass Bell. She can bring a separate cover and a plain practice sample outside for the check. The visitor and Blythe will remain on Violet Row. Dian can also bring the shop's wipe if the group later chooses to try the outside of the cover; she will return it to its place."
   "Dian offered an outside demonstration and a possible limited use of the shop wipe." :pattern "ask ?thing about the cover" :after #("ask-blythe"))
   (Beat "ask-abel" "ask-abel" abel.id
   "Abel works at Violet Watchmaker. He says they must keep the practice sample still while the cover turns; turning both together would not show which object the line follows. He will hold the sample's board, not open the staff workshop to the visitor. The sample is not a customer's watch."
   "Abel proposed turning only the cover while keeping the practice sample still." :pattern "ask ?thing about the test" :after #("ask-dian"))
   (Beat "bring-demo" "bring-demo" dian.id
   "Dian brings the separate clear cover and plain practice sample out from the staff Glass Bell. Abel sets the sample on a board beside the public path, with room for people to pass. A line appears at the front through the cover. Dian also brings the shop wipe but leaves it unused beside her until the group decides."
   "Dian brought a separate cover, sample, board, and shop wipe outside." :pattern "bring the demonstration out with ?thing" :after #("ask-abel") :reveal #(#(cover board) #(sample board) #(front cover) #(side cover) #(trace front) #(board street.id) #(wipe.id dian.id) #(note street.id)))
   (Beat "check-still" "check-still" abel.id
   "Abel points to a small fixed mark on the board beside the sample. He holds the board steady and asks Blythe to watch the sample edge against that mark. If the edge moves, they must reset before drawing a conclusion. The line is still at the front of the cover and the wipe has not been used."
   "Abel set a reference for keeping the sample still during the turn." :pattern "check the still sample with ?thing" :after #("bring-demo"))
   (Beat "predict" "predict" blythe.id
   "Blythe says that if the line belongs to the sample, it should stay with that sample when only the cover turns. Abel says that if it belongs to the cover, it should turn with the cover. Dian agrees these are predictions for this particular setup and asks Blythe to watch before naming a result."
   "Blythe and Abel stated different predictions for the controlled turn." :pattern "predict the line with ?thing" :after #("check-still"))
   (Beat "turn-cover" "turn-cover" dian.id
   "Abel holds the board and sample still against the fixed mark. Dian turns only the clear cover a quarter turn. Blythe sees the line move from the front view to the side view with the cover; the sample edge remains at the board mark. The result shows the line moves with the cover, but does not yet say whether it is on the inside or outside surface."
   "The line moved with the cover while the sample stayed still." :pattern "turn the cover with ?thing" :after #("predict") :reveal #(#(trace side)))
   (Beat "compare" "compare" blythe.id
   "Blythe points to the side view and then to the still sample. She says her first guess that the line was on the sample was not supported: the line followed the cover. Abel agrees. Dian asks them not to call it removable dust yet; the turn alone has not shown whether the line is inside or outside, or whether it will wipe away."
   "Blythe revised her first guess and limited the turn result to the cover." :pattern "compare the turn result with ?thing" :after #("turn-cover"))
   (Beat "compare-plans" "compare-plans" dian.id
   "Dian offers two ways to finish. She may gently try the shop wipe on the outside of the cover while Abel holds it, and then check what actually came away. Or she may leave the line untouched and write that it moved with the cover, so it can be checked later at Glass Bell. The turn result supports either plan, but does not itself prove a successful wipe."
   "Dian compared an outside wipe test with preserving the line for later." :pattern "compare the two plans with ?thing" :after #("compare"))
   (Beat "choose-wipe" "choose-wipe" blythe.id
   "Blythe chooses the outside wipe test. Dian agrees to handle the shop wipe herself and return it afterward. Abel will hold the cover steady; the sample will remain on the board. They will check the wipe and the cover rather than call the line gone before the test."
   "The group chose an outside wipe test without assuming its result." :pattern "choose the wipe test with ?thing" :after #("compare-plans") :group "plan")
   (Beat "wipe-outside" "wipe-outside" dian.id
   "Abel steadies the outside of the cover while Dian draws the shop wipe once across the visible line. A small dark line comes away onto the wipe. Blythe looks at the cover from the same side and no longer sees it there. This actual outside wipe shows that this removable material was on the outside surface."
   "Dian removed the line from the cover onto the shop wipe." :pattern "wipe the outside with ?thing" :after #("choose-wipe") :reveal #(#(trace wipe.id)))
   (Beat "check-wipe" "check-wipe" blythe.id
   "Blythe checks the dark trace on the wipe and looks again at the cover. The sample on the board has not moved and has not been wiped. Abel says the result concerns this one removable line, not every possible mark on glass. Dian writes ‘outside line came off’ on the separate note."
   "Blythe checked the trace on the wipe and the now-clear cover." :pattern "check the wipe result with ?thing" :after #("wipe-outside") :reveal #(#(note blythe.id)))
   (Beat "finish-wipe" "finish-wipe" dian.id
   "Dian carries the cover, sample and shop wipe back to the staff Glass Bell. The removed line remains on the wipe, which she returns to its place; the cover is clear of that line. Blythe keeps the note. Abel remains outside and tells her the sample underneath was never shown to have had the line."
   "Dian returned the clear cover and the wipe carrying the removed trace to Glass Bell." :pattern "finish the wipe check with ?thing" :after #("check-wipe") :group "ending" :reveal #(#(cover bell.id) #(sample bell.id) #(wipe.id bell.id)))
   (Beat "choose-note" "choose-note" blythe.id
   "Blythe chooses to preserve the line for another look. Dian leaves the wipe unused and says she will return the cover with the line still present. Abel suggests writing only what the turn showed, rather than guessing which surface has the mark or promising it will come off."
   "The group chose to preserve the line and record the limited turn result." :pattern "choose to keep the line with ?thing" :after #("compare-plans") :group "plan")
   (Beat "write-note" "write-note" abel.id
   "Abel writes ‘line turned with the cover; inside or outside not checked’ on the separate note. Blythe reads it and agrees that this describes their actual test. Dian puts the note beside the cover without wiping it. The sample remains still on the board."
   "Abel recorded the cover result and left the surface question open." :pattern "write the turn note with ?thing" :after #("choose-note") :reveal #(#(note cover)))
   (Beat "return-cover" "return-cover" dian.id
   "Dian carries the still-marked cover and its note back to the staff Glass Bell. She also returns the unused shop wipe to its original place and takes the sample inside. The line remains on the cover at the side view. Abel and Blythe have not tested whether it can be wiped away."
   "Dian returned the marked cover, its note, and the unused wipe to Glass Bell." :pattern "return the marked cover with ?thing" :after #("write-note") :reveal #(#(cover bell.id) #(sample bell.id) #(wipe.id bell.id)))
   (Beat "finish-note" "finish-note" blythe.id
   "Blythe tells Abel that the line moved with the cover while the sample stayed still. She leaves the note with Dian for the later examination, without calling the line dust or a scratch. The marked cover is inside at Glass Bell and the shop wipe remains unused."
   "Blythe reported the limited observation and left the line for later." :pattern "finish the turn note with ?thing" :after #("return-cover") :group "ending")
   (Beat "ask-shop" "ask-shop" dian.id
   "Dian manages Violet Watchmaker, which is for staff. The Glass Bell is a staff place inside it. She can bring a separate demonstration to Violet Row and return the shop wipe herself; Blythe and the visitor do not need to enter. A practice sample outside is not a customer's watch."
   "Dian explained the staff access and the separate outside demonstration." :pattern "ask ?thing about the shop" :after #("ask-dian"))
   (Beat "ask-wipe" "ask-wipe" dian.id
   "The wipe belongs to Violet Watchmaker and is kept at Glass Bell. Dian may shift it and has brought it out for a possible test, but she has not given it away. If used, it will carry whatever comes off and return with her. Leaving it unused is also possible."
   "Dian retained responsibility for the shop wipe and its return." :pattern "ask ?thing about the wipe" :after #("bring-demo"))
   (Beat "ask-sample" "ask-sample" abel.id
   "Abel shows Blythe the plain sample underneath. It is separate from the cover and not a customer's watch. He points to the board mark that will let them see if the sample itself moves. The point of the test is to compare motion, not to clean or repair the sample."
   "Abel identified the separate sample and its fixed board mark." :pattern "ask ?thing about the sample" :after #("check-still"))
   (Beat "ask-both" "ask-both" blythe.id
   "Blythe asks what would happen if Abel moved the board at the same time as Dian turned the cover. Abel says the line's movement would be harder to compare with the sample. They will keep one object still so the turn has a clear reference; a moving view alone does not say which object carries a line."
   "Blythe understood why the sample must stay still during the cover turn." :pattern "ask ?thing about moving both" :after #("predict"))
   (Beat "ask-surface" "ask-surface" dian.id
   "Dian says a line moving with the cover could be on either surface, or be part of the cover itself. The turn did not distinguish those possibilities. A gentle outside wipe can test whether material comes away from the outside; leaving it alone preserves the uncertainty for another examination."
   "Dian explained what the cover turn does not show about its surface." :pattern "ask ?thing about the surface" :after #("compare"))
   (Beat "ask-mark" "ask-mark" abel.id
   "Abel says the moving line is an observation, not yet a name for a cause. It could be removable material or something that needs a different look. He will not call it a scratch merely because it followed the cover, and he will not call it dust unless a further test supports that description."
   "Abel kept the observed line separate from an untested cause." :pattern "ask ?thing about naming the line" :after #("compare"))
   (Beat "ask-return" "ask-return" dian.id
   "Dian will return the shop wipe to Glass Bell whether or not it is used. If a line comes off onto it, that trace goes back with it and can be checked there. If the line stays on the cover, the note will stay with the cover so a later worker knows what was and was not checked."
   "Dian explained where the wipe, trace, and later note will go." :pattern "ask ?thing about returning the wipe" :after #("compare-plans"))
   (Beat "ask-choice" "ask-choice" blythe.id
   "Blythe says she is curious whether the outside line will come away, but also sees the value of leaving it unchanged for another look. The first plan uses the wipe and may change the evidence. The second retains the line but leaves its surface and cause open. Dian accepts either choice for this separate demonstration."
   "Blythe compared a further wipe test with preserving the untested line." :pattern "ask ?thing about the choice" :after #("compare-plans")))
 :rooms [street.id shop.id bell.id] :cast {dian.id street.id abel.id street.id blythe.id street.id}
 :props {wipe.id None cover None sample None trace None front None side None board None note None corner-slip None}
 :local {corner-slip (Entity "item" "the corner check slip" #("corner slip") "The sample stayed against both edges of the stop while the cover turned.")
         cover (Entity "feature" "the separate clear cover" #("cover") "A separate clear cover for this turn test.") sample (Entity "feature" "the plain practice sample" #("sample") "A plain sample kept still under the cover, not a customer's watch.") trace (Entity "feature" "the visible line" #("line" "trace") "The line being followed through the turn and possible wipe.") front (Entity "feature" "the front view of the cover" #("front view") "The line's starting view before the cover turns.") side (Entity "feature" "the side view of the cover" #("side view") "The line's view after the cover turns.") board (Entity "feature" "the outside sample board" #("board") "A board with a fixed mark for keeping the sample still.") note (Entity "feature" "the turn-test note" #("note") "A separate note of the observed turn and chosen follow-up.")}
 :fixtures [wipe.id cover sample trace front side board note corner-slip] :closed [shop.id bell.id] :open-holders {cover "on" board "on" front "on" side "on" wipe.id "on"} :aliases {dian.id #("dian") abel.id #("abel") blythe.id #("blythe")}
 :answers {"what happened to the line" result-answer "what did the turn show" evidence-answer "who can enter glass bell" access-answer} :village v))
(defclass GlassMark [story-type]
 (setv import-views {#("dovecote-frame-orientation" "billy-corner-stop")
                      (ItemView corner-stop (Entity "item" "Billy's corner stop" #("corner stop" "spare stop")
                        "Two short edges that can hold the practice sample in a fixed place on the board."))}
       fixtures (| story-type.fixtures #{corner-stop})
       open-holders (| story-type.open-holders {corner-stop "in"})
       answers (| story-type.answers {"what held the sample still" (fn [w]
                  (cond (in "check-fixed-corner" w.story) "Billy's corner stop held both edges of the sample while Dian turned the cover. Abel left a separate slip with the result."
                        (= (.get w.positions sample) corner-stop) "Abel set the sample against both edges of Billy's corner stop."
                        (in "turn-cover" w.story) "Abel held the sample board against its fixed mark."
                        True "They have yet to watch the sample through the turn."))})
       beats (+ story-type.beats
               #((Beat "seat-corner-stop" "place-billy-stop" abel.id
                  "You give Abel Billy's corner stop. Abel seats it on the fixed board mark and slides the practice sample up to both short edges. He taps the board lightly and watches the sample stay in place. Dian checks that the clear cover has room to turn without touching either stop or sample. She leaves the wipe where it is."
                  "Abel set the sample against the two fixed edges of Billy's stop."
                  :pattern "set the corner stop with ?thing" :after #("check-still") :carry #(corner-stop)
                  :reveal #(#(corner-stop board) #(sample corner-stop)))
                 (Beat "check-fixed-corner" "check-billy-stop" abel.id
                  "Dian turns the cover back to the front and repeats the turn while Abel and Blythe watch the two edges. The sample stays against both edges of Billy's stop, and the stop stays on the board mark. The line follows the cover to the side again. Abel puts a corner check slip on the board. It tells the next visitor what stayed still and leaves the question of which surface open."
                  "Abel checked both fixed edges during the repeated turn and left a slip on the board."
                  :pattern "check both fixed edges with ?thing" :after #("seat-corner-stop" "turn-cover")
                  :reveal #(#(corner-slip board))))))
 (defn beat-blocker [self beat]
  (or (.beat-blocker (super) beat)
      (when (and (in beat.id #("seat-corner-stop" "check-fixed-corner")) (= (.get self.positions cover) bell.id))
       "Dian took the cover back inside. The corner check needs the cover outside.")))
 (defn play-beat [self beat]
  (when (= (.get self.positions sample) corner-stop)
   (cond
    (= beat.id "turn-cover")
    (setv beat (beat._replace :reply
                  "Abel keeps the board steady. The practice sample rests against the two edges of Billy's stop, while Dian turns only the clear cover a quarter turn. Blythe sees the line move from the front view to the side view. The sample has stayed with the stop. The turn shows which thing the line followed, while the question of which surface carries it stays open."))
    (in beat.id #("finish-wipe" "return-cover"))
    (setv beat (beat._replace
                  :reply (+ beat.reply " She takes Billy's stop in with the sample still resting against its edges.")
                  :reveal (+ (tuple (gfor [item place] beat.reveal :if (!= item sample) #(item place)))
                             #(#(corner-stop bell.id)))))))
  (.play-beat (super) beat)))
(setv story-type GlassMark
      entry-room street.id anchor-facts #("violet-watchmaker-glass-bell" "violet-watchmaker-glass-bell-wipe" "violet-watchmaker" "violet-row" "dian-webb" "abel-nunn" "blythe-pope")
 walkthroughs {"finish-wipe" #("ask blythe about the line" "ask dian about the cover" "ask abel about the test" "bring the demonstration out with dian" "check the still sample with abel" "predict the line with blythe" "turn the cover with dian" "compare the turn result with blythe" "compare the two plans with dian" "choose the wipe test with blythe" "wipe the outside with dian" "check the wipe result with blythe" "finish the wipe check with dian") "finish-note" #("ask blythe about the line" "ask dian about the cover" "ask abel about the test" "bring the demonstration out with dian" "check the still sample with abel" "predict the line with blythe" "turn the cover with dian" "compare the turn result with blythe" "compare the two plans with dian" "choose to keep the line with blythe" "write the turn note with abel" "return the marked cover with dian" "finish the turn note with blythe")})
(setv optional-walkthroughs {"finish-wipe" #("ask blythe about the line" "ask dian about the cover" "ask dian about the shop" "ask abel about the test" "bring the demonstration out with dian" "ask dian about the wipe" "check the still sample with abel" "ask abel about the sample" "predict the line with blythe" "ask blythe about moving both" "turn the cover with dian" "compare the turn result with blythe" "ask dian about the surface" "ask abel about naming the line" "compare the two plans with dian" "ask dian about returning the wipe" "ask blythe about the choice" "choose the wipe test with blythe" "wipe the outside with dian" "check the wipe result with blythe" "finish the wipe check with dian")})
(when (and (= __name__ "__main__") (in "--play" sys.argv)) (play-connected story-type))
