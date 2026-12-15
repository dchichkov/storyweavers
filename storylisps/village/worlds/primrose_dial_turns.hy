"A changing wind dial and a card that stays put."
(import sys)
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story play-connected at-item])
(setv v (Village) hut (v.fact "meadow-weather-hut") road (v.one hut.id "street") dial (v.fact "meadow-weather-hut-wind-dial") marker (v.fact "meadow-weather-hut-wind-dial-location-marker") step (v.fact "meadow-weather-hut-reading-step") will (v.fact "will-day") tari (v.fact "tari-day") mat (v.fact "meadow-weather-hut-reading-step-grip-mat")
 card "dial-turns-card" board "dial-turns-board" holder "dial-turns-paper-holder" spare "will-spare-paper-holder" arrow "dial-turns-arrow" note "dial-turns-note" range-note "dial-turns-range-note" wait-note "dial-turns-wait-note")
(assert (= "staff" (get dial.fields "access")))
(assert (= "staff" (get hut.fields "access")))
(assert (= "public" (get step.fields "access")))
(assert (hut.allowed? "manage" will.id))
(assert (= hut.id (marker.one "owner")))
(assert (marker.allowed? "shift" will.id))
(assert (not (marker.allowed? "take" tari.id)))
(assert (in tari.id (will.targets "housemate")))
(defn reading-answer [w] (cond (in "record-turns" w.story) "During this short watch the dial went left, then middle, then left again; the card records all three positions in order." (in "watch-dial" w.story) "Will called left, middle, left during the short watch. They have not yet written those observations on the card." True "The short watch has not yet happened."))
(defn decision-answer [w] (cond (in "finish-range" w.story) "The public card gives the three observed positions and says the reading changed during the watch." (in "finish-wait" w.story) "Will keeps the observations and will make a fresh watch before posting a direction." (in "choose-range" w.story) "The group chose to post the changing reading, but Tari has not yet checked the card." (in "choose-wait" w.story) "The group chose to wait for a fresh watch; Will has not yet put away the notes." True "The group has not yet chosen what to post."))
(defn holder-answer [w] (cond (in "test-holder" w.story) "The folded holder kept the practice card on the board during the hand-fan test here; it does not prove a fit elsewhere." True "Will has not yet tested the folded holder with the practice card."))
(setv story-type (connected-story "Three Turns of the Dial" road.id
 "At the Meadow Weather Hut, Will is preparing a small public wind reading. Tari asks for a single direction for a card at the public reading step. Will says the staff dial is moving as he watches, so they must decide whether a single direction would give a true account. He can check the dial inside while Tari stays at the public step."
 "Help Will watch the changing dial, record what he actually sees, and choose a useful report."
 {"finish-range" #("finish-range" "The card gives the three positions in order and says the reading changed during that short watch.") "finish-wait" #("finish-wait" "The notes are kept and a fresh watch is agreed before a direction is posted.")}
 #(
 (Beat "ask-will" "ask-will" will.id
 "Will points through the window of the staff hut toward the wind dial. ‘I can see the pointer moving around the middle mark. Tari wants one direction for a public card, but a single mark now might hide the movement.’ He will go in to read the dial; the visitor and Tari can wait on the public side. Tari says he would rather have an honest short report than a neat direction that was already old."
 "Will will read the staff dial while Tari and the visitor stay outside." :pattern "ask ?thing about the dial")
 (Beat "check-access" "check-access" will.id
 (+ "Will manages " hut.name " at " (get hut.fields "address") ". The hut and Wind Dial are staff places. The Wind Dial location marker belongs to the hut and remains on its shelf; Will may shift it for his work, but Tari may not take it. Will opens the staff door for himself and asks everyone else to remain at the public Reading Step. He closes the door behind him before calling the readings.")
 "Will alone enters the staff hut; the location marker remains on its shelf." :after #("ask-will") :pattern "ask ?thing about the hut")
 (Beat "check-step" "check-step" tari.id
 "At the public Reading Step Tari checks where he can stand and hear Will without leaning into the doorway. The hut grip mat remains on its own shelf. Will calls a test word from the doorway; Tari repeats it. ‘If I cannot hear a position, I will ask again instead of filling in a word,’ Tari says. The visitor can follow the call from the same public side."
 "Tari can hear Will from the public step without entering the staff space." :after #("check-access") :pattern "check the reading place with ?thing")
 (Beat "agree-watch" "agree-watch" tari.id
 "Tari asks how long the report will cover. Will suggests a short watch with a clear start and stop, not a claim about the rest of the day. Tari will call START and STOP, and Will will say each position he sees in that interval. They agree that the fixed left, middle and right marks belong to the dial, not to the direction a person happens to face."
 "The group agrees on a short watch and the fixed marks on the dial." :after #("check-step") :pattern "agree the watch with ?thing")
 (Beat "watch-dial" "watch-dial" will.id
 "Tari calls START. Will reads from the marked side of the dial inside the hut: ‘Left. Now middle. Left again.’ Tari repeats each call. At STOP, Will returns outside. Tari starts to write LEFT as if that was the whole reading, then looks at Will. ‘It was left twice, but it did not stay there,’ he says. Will agrees; the middle reading belongs in the account."
 "Will called left, middle, left during the agreed watch." :after #("agree-watch") :pattern "watch the dial with ?thing" :reveal #(#(arrow step.id)))
 (Beat "record-turns" "record-turns" tari.id
 "Tari writes LEFT, MIDDLE, LEFT on the practice card in the order Will called them. Will reads the line back and adds DURING THIS SHORT WATCH. They do not claim to know what the dial will do after the stop. Tari points to the repeated LEFT: ‘That does not mean it stayed left.’ Will nods. The three words preserve the change that one final direction would hide."
 "The card records the three positions in order and limits them to this watch." :after #("watch-dial") :pattern "record the turns with ?thing" :reveal #(#(card step.id)))
 (Beat "discuss-report" "discuss-report" will.id
 "Will offers two honest plans. They can post the three positions with the time and say the dial changed during the watch. Or, if Tari needs a single direction, they can leave the public place blank and make a fresh watch later. Tari asks whether a later steady reading would remove this one. ‘No,’ Will says. ‘It would be a different interval, and we would label it that way.’"
 "The group can publish the changing sequence or wait for a fresh watch." :after #("record-turns") :pattern "discuss the report with ?thing")
 (Beat "choose-range" "choose-range" tari.id
 "Tari chooses to show the changing reading. Will writes the three positions and the short watch on a separate public card, then places it on the board. Tari says a reader should see the middle position as well as the two left calls. They leave the staff marker inside and keep the public board clear of the grip mat and the doorway."
 "The sequence card is on the public board, ready for Tari's reading check." :after #("discuss-report") :group "choice" :pattern "choose the changing report with ?thing" :reveal #(#(card board) #(range-note board)))
 (Beat "finish-range" "finish-range" tari.id
 "Tari reads the actual card aloud from the public step: left, middle, left, during the short watch. Asked for the direction now, he points out that the watch has ended. Will agrees to replace the card when he makes a new observation, rather than letting this one stand for the whole day. The report stays on the board with its limit visible."
 "Tari has checked the changing report on the board." :after #("choose-range") :group "ending" :pattern "check the posted report with ?thing")
 (Beat "choose-wait" "choose-wait" will.id
 "Will and Tari agree to wait because Tari's immediate question needs one current direction. They leave the public report space blank and arrange a new short watch later, when Will can read and Tari can listen. Will keeps the actual sequence card with his notes instead of throwing away evidence simply because it did not answer the original question."
 "The public report stays blank; the observed sequence is kept for a later watch." :after #("discuss-report") :group "choice" :pattern "choose a later watch with ?thing" :reveal #(#(card will.id) #(wait-note will.id)))
 (Beat "finish-wait" "finish-wait" tari.id
 "Tari reads the agreed plan back: no direction is posted yet; Will will make another short watch and Tari will listen. Will puts the sequence card and the plan with his notes inside the hut. He closes the staff door and returns to the public side. The earlier movement remains a record of this watch, not a prediction of the next one."
 "Will keeps the observations and plan in the staff hut." :after #("choose-wait") :group "ending" :pattern "finish the later plan with ?thing" :reveal #(#(card hut.id) #(wait-note hut.id)))
 (Beat "ask-marks" "ask-marks" will.id
 "Will draws the three fixed dial marks on a scrap for Tari. The words left and right refer to this marked view, not to the side nearest whoever happens to be speaking. Tari turns the scrap around and notices that his own left has changed while the drawing has not. Will turns it back and adds a small mark for the reading side. They will use the same view throughout the watch."
 "The marks are fixed to the dial and read from one agreed side." :after #("check-step") :pattern "ask ?thing about the marks")
 (Beat "ask-middle" "ask-middle" tari.id
 "Tari puts his finger on the middle word of the sequence. ‘If we only publish the last call, the card will say left. That is true at the stop, but it misses this middle call.’ Will agrees that each word has a time in the short watch, even though they did not measure the duration of each position. They can report order without claiming how long the pointer spent at each mark."
 "The sequence preserves order but does not measure time spent at each position." :after #("record-turns") :pattern "ask ?thing about the middle")
 (Beat "ask-mat" "ask-mat" will.id
 "Will points to the grip mat kept at the public Reading Step. It belongs to the hut and has its own job at the step. Tari suggests putting the paper under it, then sees that doing so would move the mat away from the place where a visitor might need to stand. Will leaves the mat where it belongs and offers a separate small paper holder for their card test."
 "The hut mat stays at the step; Will offers a separate paper holder." :after #("check-step") :pattern "ask ?thing about the mat" :reveal #(#(holder will.id)))
 (Beat "prepare-holder" "prepare-holder" will.id
 "Will folds a small strip of stiff paper into a shallow holder with two turned edges. He puts a separate practice card between the edges on the small public board, not on the staff dial. Tari checks that the words still show and that the card can be pulled out without tearing. Will says the holder is an example for this card; another board or card must be tried before anyone uses it."
 "The practice card fits the folded holder on this board and remains readable." :after #("ask-mat" "record-turns") :pattern "prepare the paper holder with ?thing" :reveal #(#(holder board) #(card holder)))
 (Beat "test-holder" "test-holder" tari.id
 "Tari makes a small breeze with a sheet of paper while Will watches the actual card. The card lifts at its free edge but stays between the folded sides of the holder. Tari stops, removes the card and puts it back without tearing it. ‘That worked for this card and this little breeze,’ Will says. ‘It is not a promise for a different card or more wind.’"
 "The folded holder retained this card during a small hand-fan test." :after #("prepare-holder") :pattern "test the holder with ?thing")
 (Beat "offer-spare" "offer-spare" will.id
 "Will makes a separate spare folded paper holder of the same small shape and offers it to you. ‘You may keep this one,’ he says. ‘At another place, try the actual card and the actual board first. This test only tells you what happened here.’ The tested holder stays at the weather board. The spare is yours to carry and does not contain the weather reading."
 "Will gives you a separate spare holder; the tested holder stays at the board." :after #("test-holder") :pattern "ask ?thing for the spare holder" :reveal #(#(spare "pack")))
 (Beat "ask-marker" "ask-marker" will.id
 "Tari asks if the location marker could be used to hold the report. Will says the marker identifies the Wind Dial and is kept on the staff shelf. It belongs to the hut, and permission to shift it for hut work is not permission to give it away. A separate folded holder can be tested without disturbing that marker. The dial itself stays inside the staff hut throughout the visit."
 "The staff location marker stays on its shelf and is not a paper weight for the public card." :after #("check-access") :pattern "ask ?thing about the marker")
 (Beat "ask-later" "ask-later" tari.id
 "Tari asks what a later watch can show. Will says it can show the positions during that later interval if someone watches and records them. It cannot make today's middle call disappear, and it cannot tell them what the pointer will do after the new stop. Tari writes LATER on a blank note so no one mistakes the plan for an observation that has already happened."
 "A later watch would be a new short observation, not a replacement for this one." :after #("discuss-report") :pattern "ask ?thing about later" :reveal #(#(note tari.id)))
 )
 :rooms [road.id step.id hut.id dial.id] :closed [hut.id dial.id] :cast {will.id road.id tari.id step.id} :props {marker.id dial.id mat.id step.id card None board step.id holder None spare None arrow None note None range-note None wait-note None}
 :local {card (Entity "item" "wind sequence card" #("card" "sequence card") "A card for the observed sequence of dial positions.") board (Entity "feature" "public weather board" #("board") "A small public board clear of the staff door.") holder (Entity "feature" "folded paper holder" #("holder") "A folded strip with two turned edges for a small practice card.") spare (Entity "item" "Will's spare paper holder" #("spare holder") "A separate folded paper holder, offered after a practice test; check any new card and board before use.") arrow (Entity "item" "dial marks drawing" #("drawing") "A drawing of the fixed left, middle and right marks.") note (Entity "item" "later watch note" #("later note") "A reminder that a future watch is not yet an observation.") range-note (Entity "item" "changing report note" #("report note") "LEFT, MIDDLE, LEFT during this short watch.") wait-note (Entity "item" "later plan note" #("plan note") "No direction is posted; Will and Tari plan a fresh watch.")}
 :fixtures [card board holder arrow note range-note wait-note marker.id mat.id] :open-holders {board "on" holder "in"} :aliases {will.id #("will") tari.id #("tari") mat.id #("mat") marker.id #("marker")}
 :answers {"reading" reading-answer "decision" decision-answer "holder test" holder-answer "where is the card" (fn [w] (at-item w card)) "where is the spare holder" (fn [w] (at-item w spare)) "where is the marker" (fn [w] (at-item w marker.id))} :village v))
(setv entry-room road.id anchor-facts #("meadow-weather-hut" "meadow-weather-hut-wind-dial" "meadow-weather-hut-wind-dial-location-marker" "meadow-weather-hut-reading-step" "meadow-weather-hut-reading-step-grip-mat" "will-day" "tari-day"))
(setv walkthroughs {"finish-range" #("ask will about the dial" "ask will about the hut" "go to reading step" "check the reading place with tari" "agree the watch with tari" "go to primrose road" "watch the dial with will" "go to reading step" "record the turns with tari" "go to primrose road" "discuss the report with will" "go to reading step" "choose the changing report with tari" "check the posted report with tari") "finish-wait" #("ask will about the dial" "ask will about the hut" "go to reading step" "check the reading place with tari" "agree the watch with tari" "go to primrose road" "watch the dial with will" "go to reading step" "record the turns with tari" "go to primrose road" "discuss the report with will" "choose a later watch with will" "go to reading step" "finish the later plan with tari")})
(setv optional-walkthroughs {"finish-range" #("ask will about the dial" "ask will about the hut" "ask will about the marker" "go to reading step" "check the reading place with tari" "agree the watch with tari" "go to primrose road" "ask will about the marks" "ask will about the mat" "watch the dial with will" "go to reading step" "record the turns with tari" "ask tari about the middle" "go to primrose road" "prepare the paper holder with will" "go to reading step" "test the holder with tari" "go to primrose road" "ask will for the spare holder" "discuss the report with will" "go to reading step" "choose the changing report with tari" "check the posted report with tari")})
(when (and (= __name__ "__main__") (in "--play" sys.argv)) (play-connected story-type))
