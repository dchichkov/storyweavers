"The Appointment After Three"
(import sys)
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story play-connected at-item])
(setv v (Village) peg (v.fact "copper-key-box-blank-rack-rack-peg") rack (v.one peg.id "kept-at") shop (v.one peg.id "owner") road (v.one rack.id "street") zaki (v.one shop.id "stewards") safa (v.fact "safa-ames") selma (v.fact "selma-kaur") stand "blank-time-stand" table "blank-time-table" piece "blank-time-practice-piece" appointment "blank-time-appointment" note "blank-time-action-note" paper "blank-time-paper" paperplace "blank-time-paper-place" mark "blank-time-press-mark")
(assert (= "staff" (get shop.fields "access"))) (assert (= "staff" (get rack.fields "access"))) (assert (= shop.id (rack.one "building"))) (assert (shop.allowed? "manage" zaki.id)) (assert (peg.allowed? "take" zaki.id)) (assert (not (peg.allowed? "take" safa.id))) (assert (= #(rack.id "shelf") (v.initial-placement peg.id))) (assert (= zaki.id (safa.one "parent")))
(setv time-copy "blank-time-selma-note"
      time-copy-detail "SELMA MEETS ZAKI AT FOUR ON POND WALK. Zaki and Selma agreed to the time. For Ula at the Notice Room.")
(defn peg-answer [w] (cond (= (.get w.positions peg.id) stand) "The workshop peg is on the outside stand." (= (.get w.positions peg.id) rack.id) (if (or (in "return-four" w.story) (in "return-release" w.story)) "Zaki returned the workshop peg to the staff Blank Rack." "The workshop peg is at the staff Blank Rack.") True "The peg has not been set out."))
(defn time-answer [w] (cond (in "write-four" w.story) "Selma and Zaki agreed a new appointment at four and set the practice piece aside." (in "clear-card" w.story) "The old three appointment is called off; Selma and Zaki set no replacement time." (in "choose-four" w.story) "Selma and Zaki agreed four; the appointment card has not yet been changed." (in "choose-release" w.story) "Selma released the request; the appointment card has not yet been changed." (in "read-three" w.story) "The earlier appointment was at three, but Selma says she cannot make it; no replacement is agreed yet." True "The group has not yet checked the appointment card."))
(defn piece-answer [w] (cond (= (.get w.positions piece) peg.id) (if (= (.get w.positions peg.id) rack.id) "The practice piece hangs on the peg at the staff Blank Rack." "The practice piece hangs on the peg at the outside stand.") (= (.get w.positions piece) safa.id) "Safa holds the practice piece for one supervised press." (= (.get w.positions piece) zaki.id) "Zaki holds the returned practice piece before hanging it again." True "Zaki has not set out the practice piece."))
(defn paper-answer [w] (cond (in "paper-practice" w.story) "Safa folded the paper square; it is at the separate paper place." (in "press" w.story) "Safa made one press mark on the paper square." (in "bring" w.story) "The paper square is flat and unmarked on the table." True "The paper square has not been set out."))
(defn card-answer [w] (cond (in "write-four" w.story) "The appointment card says SELMA; FOUR; PRACTICE PIECE SET ASIDE." (in "clear-card" w.story) "The appointment card says NO APPOINTMENT SET; PRACTICE PIECE RELEASED." (in "bring" w.story) "The appointment card says SELMA; THREE." True "The appointment card has not been set out."))
(setv base (connected-story "The Appointment After Three" road.id
 "Selma cannot make her three appointment at the staff Copper Key Box. Zaki brings a workshop peg and its separate practice piece outside. Selma can agree a new appointment and reserve the piece, or release the request so Safa can try one press before Zaki puts the piece back."
 "Check the changed appointment and carry out the agreed use of the practice piece."
 {"finish-four" #("finish-four" "Selma agrees four; the practice piece is set aside at the rack.") "finish-release" #("finish-release" "Selma releases the request and Safa makes one press.")}
 #(
 (Beat "ask-zaki" "ask-zaki" zaki.id
  "Zaki manages the staff Copper Key Box. Its Blank Rack peg belongs to the workshop; he can shift it, but Safa and the visitor may not take it. Selma asked him to keep a separate wooden practice piece ready for a lesson at three. He can show the peg and that piece outside without letting visitors into the staff rack."
  "Zaki manages the staff Copper Key Box." :pattern "ask ?thing about the rack peg")
 (Beat "ask-selma" "ask-selma" selma.id
  "Selma says she expected to come for the practice at three, but an errand now means she cannot make that time. She has not agreed a replacement time. She does not want a reservation at three to be quietly treated as a promise for another hour. Zaki says they can decide what happens to the practice piece after hearing Safa."
  "Selma says she expected to come for the practice at three, but an errand now means she cannot make that time." :pattern "ask ?thing about the appointment" :after #("ask-zaki"))
 (Beat "ask-safa" "ask-safa" safa.id
  "Safa would like to try the separate wooden practice piece on a soft paper square. It is not a working key, and she will not take the shop peg. She understands the piece was set aside for Selma at three. Zaki says Selma can ask for a new reserved time or release the request entirely."
  "Safa would like to try the separate wooden practice piece on a soft paper square." :pattern "ask ?thing about the practice piece" :after #("ask-selma"))
 (Beat "bring" "bring" zaki.id
  "Zaki brings the actual Blank Rack peg out from its staff shelf to a public stand on Pond Walk. The separate wooden practice piece hangs from the peg by its string. He sets an appointment card, a blank action note and a separate paper square on a table. The visitor and Safa remain outside, and Zaki keeps responsibility for the shop peg."
  "Zaki brings the actual Blank Rack peg out from its staff shelf to a public stand on Pond Walk." :pattern "bring the practice peg outside with ?thing" :after #("ask-safa") :reveal #(#(stand road.id) #(table road.id) #(peg.id stand) #(piece peg.id) #(appointment table) #(note table) #(paper table) #(paperplace table)))
 (Beat "read-three" "read-three" selma.id
  "Selma reads the actual appointment card: SELMA; THREE. She confirms that was their earlier plan and says she cannot now come at that time. Zaki has not crossed it out or promised a different appointment. The practice piece still hangs on the shop peg outside."
  "Selma reads the actual appointment card: SELMA; THREE." :pattern "read the first appointment with ?thing" :after #("bring"))
 (Beat "ask-errand" "ask-errand" selma.id
  "Selma says she needs to complete her errand before the lesson, so she can ask for four instead. She could also release the request and leave the next time undecided. She will not claim the earlier appointment still works. Zaki will change the card only after they actually agree."
  "Selma says she needs to complete her errand before the lesson, so she can ask for four instead." :pattern "ask ?thing about the changed time" :after #("read-three"))
 (Beat "check-piece" "check-piece" safa.id
  "Safa points to the actual wooden practice piece hanging on the workshop peg. It has a flat end for a small paper press. Zaki says the object is a practice piece, not a working key or proof of a key fit. It stays on the peg while Selma decides whether to reserve it again."
  "Safa points to the actual wooden practice piece hanging on the workshop peg." :pattern "check the hanging practice piece with ?thing" :after #("ask-errand"))
 (Beat "discuss" "discuss" zaki.id
  "Zaki asks Selma whether she wants to agree a new lesson at four with the practice piece set aside, or release the request without setting a new time. If she reserves it for four, Safa can use a separate paper-only practice now. If she releases it, Zaki can let Safa make one actual press with the piece before putting it back."
  "Zaki asks Selma whether she wants to agree a new lesson at four with the practice piece set aside, or release the request without setting a new time." :pattern "discuss the changed appointment with ?thing" :after #("check-piece"))
 (Beat "choose-four" "choose-four" selma.id
  "Selma asks for a lesson at four and Zaki agrees to set the practice piece aside for that appointment. The earlier time of three is no longer their plan. The piece remains on the outside peg until Zaki returns it to the rack. The appointment card has not yet been changed."
  "Selma asks for a lesson at four and Zaki agrees to set the practice piece aside for that appointment." :pattern "agree a new time at four with ?thing" :after #("discuss") :group "choice")
 (Beat "write-four" "write-four" zaki.id
  "Zaki changes the actual appointment card to SELMA; FOUR; PRACTICE PIECE SET ASIDE. Selma reads it and agrees. The original shop peg and hanging piece are still on the outside stand; the card describes the new agreement, not a lesson that has already happened."
  "Zaki changes the actual appointment card to SELMA; FOUR; PRACTICE PIECE SET ASIDE." :pattern "write the four appointment with ?thing" :after #("choose-four"))
 (Beat "paper-practice" "paper-practice" safa.id
  "Safa folds the separate paper square in half for a paper-only practice. She does not remove the wooden piece from the peg or claim to have used it. Zaki puts the folded paper at the paper place and leaves the actual piece ready for Selma’s later lesson."
  "Safa folds the separate paper square in half for a paper-only practice." :pattern "make the paper practice with ?thing" :after #("write-four") :reveal #(#(paper paperplace)))
 (Beat "return-four" "return-four" zaki.id
  "Zaki carries the actual workshop peg and the practice piece hanging from it back to the staff Blank Rack. He returns the peg to its usual shelf. The appointment card and folded paper stay on the public table. The lesson at four is agreed but has not happened."
  "Zaki carries the actual workshop peg and the practice piece hanging from it back to the staff Blank Rack." :pattern "return the reserved piece with ?thing" :after #("paper-practice") :reveal #(#(peg.id rack.id)))
 (Beat "give-time-copy" "give-time-copy" selma.id
  "Selma looks at the appointment card again. ‘Ula needs to know I have to be here at four,’ she says. Zaki writes the time and place on a separate note and reads it to Selma. She agrees you can show it to Ula and gives it to you. The original appointment card stays on the table."
  "Selma sent Ula a separate note of her appointment at four." :pattern "ask ?thing for a note for ula" :after #("return-four") :reveal #(#(time-copy "pack")))
 (Beat "finish-four" "finish-four" selma.id
  "Selma and Zaki have agreed four and the practice piece is set aside on the peg at the staff rack. Safa made only her separate paper fold. The appointment card records the new time; Selma has not yet attended the lesson."
  "Selma and Zaki have agreed four and the practice piece is set aside on the peg at the staff rack." :pattern "finish the four appointment with ?thing" :after #("return-four") :group "ending")
 (Beat "choose-release" "choose-release" selma.id
  "Selma releases her request rather than setting a new appointment. Zaki agrees that the three appointment is called off and no replacement time has been set. The practice piece still hangs on the peg until he moves it for Safa. The appointment card has not yet been changed."
  "Selma releases her request rather than setting a new appointment." :pattern "release the appointment request with ?thing" :after #("discuss") :group "choice")
 (Beat "clear-card" "clear-card" zaki.id
  "Zaki changes the actual appointment card to NO APPOINTMENT SET; PRACTICE PIECE RELEASED. Selma reads and agrees. This clears the old three plan without inventing a new one. The practice piece remains on the peg until Zaki hands it to Safa for one supervised press."
  "Zaki changes the actual appointment card to NO APPOINTMENT SET; PRACTICE PIECE RELEASED." :pattern "clear the old appointment with ?thing" :after #("choose-release"))
 (Beat "hand-piece" "hand-piece" zaki.id
  "Zaki lifts the actual wooden practice piece off the shop peg and gives it to Safa for one supervised press. She accepts that short use and will return it immediately afterward. The peg remains on the outside stand; no visitor has taken it."
  "Zaki lifts the actual wooden practice piece off the shop peg and gives it to Safa for one supervised press." :pattern "hand the practice piece to safa with ?thing" :after #("clear-card") :reveal #(#(piece safa.id)))
 (Beat "press" "press" safa.id
  "Safa presses the flat end of the actual practice piece once against the separate soft paper square, leaving a small visible mark. She keeps holding the piece for the moment. The mark shows this one press on paper, not a test of any working key or lock."
  "Safa presses the flat end of the actual practice piece once against the separate soft paper square, leaving a small visible mark." :pattern "press the practice piece with ?thing" :after #("hand-piece") :reveal #(#(mark paper)))
 (Beat "return-piece" "return-piece" safa.id
  "Safa gives the actual practice piece back to Zaki and he accepts it. The supervised use has ended. He holds the piece before putting its string back on the workshop peg; the marked paper stays on the public table."
  "Safa gives the actual practice piece back to Zaki and he accepts it." :pattern "return the practice piece to zaki with ?thing" :after #("press") :reveal #(#(piece zaki.id)))
 (Beat "hang-piece" "hang-piece" zaki.id
  "Zaki hangs the actual returned practice piece on the workshop peg again. The marked paper stays on the public table. No new appointment has been set, and the peg itself has not yet returned to the staff rack."
  "Zaki hangs the actual returned practice piece on the workshop peg again." :pattern "hang the returned piece with ?thing" :after #("return-piece") :reveal #(#(piece peg.id)))
 (Beat "return-release" "return-release" zaki.id
  "Zaki carries the actual workshop peg and hanging practice piece back to the staff Blank Rack, returning the peg to its usual shelf. The marked paper and appointment card stay on the public table. No lesson time has been agreed."
  "Zaki carries the actual workshop peg and hanging practice piece back to the staff Blank Rack, returning the peg to its usual shelf." :pattern "return the released piece with ?thing" :after #("hang-piece") :reveal #(#(peg.id rack.id)))
 (Beat "finish-release" "finish-release" selma.id
  "Selma has released the old three appointment and set no replacement time. Safa made one visible paper mark with the practice piece and returned it to Zaki. The shop peg and piece are back at the staff rack; the paper and card remain outside."
  "Selma has released the old three appointment and set no replacement time." :pattern "finish the released request with ?thing" :after #("return-release") :group "ending")
 (Beat "ask-peg" "ask-peg" zaki.id
  "Zaki says the peg is on the outside stand."
  "Zaki says the peg is on the outside stand.." :pattern "ask ?thing where the workshop peg is" :after #("bring"))
 (Beat "ask-time" "ask-time" selma.id
  "Selma says the earlier appointment was at three, but she cannot make it."
  "Selma says the earlier appointment was at three, but she cannot make it.." :pattern "ask ?thing what time is agreed" :after #("read-three"))
 (Beat "ask-piece" "ask-piece" safa.id
  "Safa says the piece hangs on the peg."
  "Safa says the piece hangs on the peg.." :pattern "ask ?thing where the practice piece is" :after #("bring"))
 ) :rooms [road.id shop.id rack.id] :closed [shop.id rack.id] :cast {zaki.id road.id safa.id road.id selma.id road.id} :props {peg.id rack.id stand None table None piece None appointment None note None paper None paperplace None mark None time-copy None}
 :local {time-copy (Entity "item" "Selma's four o'clock note" #("four o'clock note" "appointment note") time-copy-detail)
         stand (Entity "feature" "the outside peg stand" #("peg stand" "stand") "A stand for the shop peg during this discussion.") table (Entity "feature" "the appointment table" #("appointment table" "table") "A public table for the appointment and paper.") piece (Entity "feature" "the wooden practice piece" #("practice piece" "piece") "A separate wooden practice piece, not a working key.") appointment (Entity "feature" "the appointment card" #("appointment card") "A card for Selma's appointment.") note (Entity "feature" "the practice action note" #("action note") "A separate blank note.") paper (Entity "feature" "the soft paper square" #("paper square" "paper") "A separate paper square for the practice.") paperplace (Entity "feature" "the folded paper place" #("paper place") "A place for the paper-only fold.") mark (Entity "feature" "the paper press mark" #("press mark" "mark") "A mark made by the one practice press.")}
 :fixtures [peg.id stand table piece appointment note paper paperplace mark] :open-holders {stand "on" table "on" peg.id "on" paper "on" paperplace "on"} :aliases {zaki.id #("zaki") safa.id #("safa") selma.id #("selma") peg.id #("rack peg" "workshop peg" "peg")} :answers {"where is the workshop peg" peg-answer "what time is agreed" time-answer "where is the practice piece" piece-answer "what does the appointment card say" card-answer} :village v))
(defclass BlankTime [base]
 (defn beat-blocker [self beat] (or (when (and (= beat.id "hand-piece") (not (in "clear-card" self.story))) "Selma and Zaki have not released the old request and changed the card.") (.beat-blocker (super) beat)))
 (defn play-beat [self beat] (cond (= beat.id "ask-peg") (.play-beat (super) (beat._replace :reply (peg-answer self))) (= beat.id "ask-time") (.play-beat (super) (beat._replace :reply (time-answer self))) (= beat.id "ask-piece") (.play-beat (super) (beat._replace :reply (piece-answer self))) True (.play-beat (super) beat)))
 (defn description [self item] (cond (= item peg.id) (peg-answer self) (= item piece) (piece-answer self) (= item appointment) (card-answer self) (= item paper) (paper-answer self) True (.description (super) item))))
(setv story-type BlankTime entry-room road.id anchor-facts #("copper-key-box-blank-rack-rack-peg" "copper-key-box-blank-rack" "copper-key-box" "pond-walk" "zaki-ames" "safa-ames" "selma-kaur") walkthroughs {"finish-four" #("ask zaki about the rack peg" "ask selma about the appointment" "ask safa about the practice piece" "bring the practice peg outside with zaki" "read the first appointment with selma" "ask selma about the changed time" "check the hanging practice piece with safa" "discuss the changed appointment with zaki" "agree a new time at four with selma" "write the four appointment with zaki" "make the paper practice with safa" "return the reserved piece with zaki" "finish the four appointment with selma") "finish-release" #("ask zaki about the rack peg" "ask selma about the appointment" "ask safa about the practice piece" "bring the practice peg outside with zaki" "read the first appointment with selma" "ask selma about the changed time" "check the hanging practice piece with safa" "discuss the changed appointment with zaki" "release the appointment request with selma" "clear the old appointment with zaki" "hand the practice piece to safa with zaki" "press the practice piece with safa" "return the practice piece to zaki with safa" "hang the returned piece with zaki" "return the released piece with zaki" "finish the released request with selma")})
(setv optional-walkthroughs {"finish-release" #("ask zaki about the rack peg" "ask selma about the appointment" "ask safa about the practice piece" "bring the practice peg outside with zaki" "ask zaki where the workshop peg is" "ask safa where the practice piece is" "read the first appointment with selma" "ask selma what time is agreed" "ask selma about the changed time" "check the hanging practice piece with safa" "discuss the changed appointment with zaki" "release the appointment request with selma" "clear the old appointment with zaki" "hand the practice piece to safa with zaki" "press the practice piece with safa" "return the practice piece to zaki with safa" "hang the returned piece with zaki" "return the released piece with zaki" "finish the released request with selma")})
(setv fourth-walkthrough (get walkthroughs "finish-four")
      (get optional-walkthroughs "finish-four") (+ (cut fourth-walkthrough None -1) #("ask selma for a note for ula" (get fourth-walkthrough -1))))
(when (and (= __name__ "__main__") (in "--play" sys.argv)) (play-connected story-type))
