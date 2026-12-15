"The Practice Picture Corner"
(import sys)
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.rules [RuleError])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story play-connected])
(setv v (Village) table (v.fact "kingfisher-museum-store-sorting-table") store (v.one table.id "building") road (v.one store.id "street") niall (v.one store.id "stewards") sue (v.fact "sue-hale") zora (v.fact "zora-fay") marker (v.fact "kingfisher-museum-store-sorting-table-place-marker") mat "sort-corner-mat" picture "sort-corner-picture" opening "sort-corner-opening" first "sort-corner-first-turn" half "sort-corner-half-turn" tray "sort-corner-tray" piece "sort-corner-square" label "sort-corner-label")
(assert (= "staff" (get table.fields "access")))
(assert (= "staff" (get store.fields "access")))
(assert (store.allowed? "manage" niall.id))
(assert (marker.allowed? "shift" niall.id))
(assert (= table.id (get (v.initial-placement marker.id) 0)))
(assert (in sue.id (niall.targets "neighbor")))
(assert (in zora.id (niall.targets "neighbor")))
(defn fit-answer [w] (cond (in "check-second" w.story) "Both turns fit the square opening. In the first the blue lines did not meet; after the half-turn they did." (in "check-first" w.story) "The first turn fitted the square edges, but the blue lines did not meet. The half-turn has not yet been checked." (in "place-first" w.story) "The piece is in its first-turn position; the group has not yet checked the line." True "Neither turn has been checked in the practice opening."))
(defn position-answer [w] (cond (in "reset" w.story) "The square piece is in the tray and the picture opening is empty." (in "turn-piece" w.story) "The square piece is loose in the half-turn position in the opening." (in "place-first" w.story) "The square piece is loose in the first-turn position in the opening." (in "prepare" w.story) "The square piece is in the tray and the opening is empty." True "The picture and practice piece have not yet been set out."))
(defn scope-answer [w] "The blue line is a clue in this separate paper exercise. It does not establish the identity, history or maker of a museum object.")
(setv story-type (connected-story "The Practice Picture Corner" road.id
 "At the staff museum Sorting Table, Niall can supervise a paper exercise. A square piece fits an opening in two turns, but a short blue line offers another clue. Sue and Zora can inspect the same loose piece in each position, then either show the line-matching turn or reset the exercise."
 "Test both turns of the actual square and choose how to leave the practice picture."
 {"finish-show" #("finish-show" "The square remains loose in its checked line-matching turn.") "finish-reset" #("finish-reset" "The square returns to the tray and the opening is empty.")}
 #(
 (Beat "ask-niall" "ask-niall" niall.id
  "Niall meets you on public Leat Road. He has a separate paper practice picture with an empty square and one square piece. The staff museum store has a Sorting Table where he can invite the group for one supervised comparison. The paper exercise is not a museum object or a claim about one."
  "Niall meets you on public Leat Road." :pattern "ask ?thing about the sorting table")
 (Beat "ask-sue" "ask-sue" sue.id
  "Sue says the square piece has a short blue line on one side of its face. A matching blue line reaches the edge of the empty square in the practice picture. The piece can fit the square opening in more than one turn. She wonders whether its line can distinguish the turns without anyone forcing a fit."
  "Sue says the square piece has a short blue line on one side of its face." :pattern "ask ?thing about the piece" :after #("ask-niall"))
 (Beat "ask-zora" "ask-zora" zora.id
  "Zora thinks a square that fits at its edges does not necessarily have the intended face turned the right way. She wants to try the same loose piece in two turns and compare the blue line each time. Niall says the line is a clue in this made-up exercise, not evidence of the history of an actual museum object."
  "Zora thinks a square that fits at its edges does not necessarily have the intended face turned the right way." :pattern "ask ?thing about the turns" :after #("ask-sue"))
 (Beat "invite" "invite" niall.id
  "Niall invites you, Sue and Zora into the staff museum store and its Sorting Table for one supervised visit. He will handle the store's place marker. The practice picture and piece are separate from the museum collection. Leaving the table ends the invitation to the staff space."
  "Niall invites you, Sue and Zora into the staff museum store and its Sorting Table for one supervised visit." :pattern "ask ?thing to invite us to the table" :after #("ask-zora") :reveal #(#(niall.id table.id) #(sue.id table.id) #(zora.id table.id)))
 (Beat "prepare" "prepare" niall.id
  "At the Sorting Table Niall places the separate practice picture on a work mat. Its square opening is empty. Sue puts the single loose square piece in a tray, blue line facing up. A first-turn place and a half-turn place both occupy the same paper opening for this exercise. Niall leaves the store's marker at the table."
  "At the Sorting Table Niall places the separate practice picture on a work mat." :pattern "prepare the turning test with ?thing" :after #("invite") :reveal #(#(mat table.id) #(picture mat) #(opening picture) #(first opening) #(half opening) #(tray table.id) #(piece tray) #(label table.id) #(marker.id table.id)))
 (Beat "check-opening" "check-opening" zora.id
  "Zora checks the empty square opening and points to the blue line ending at one edge of the picture. Sue checks the square piece and its short blue line. The edges alone will allow either half-turn; the visible line gives them something else to compare. Neither turn has yet been tried."
  "Zora checks the empty square opening and points to the blue line ending at one edge of the picture." :pattern "check the empty opening with ?thing" :after #("prepare"))
 (Beat "check-piece" "check-piece" sue.id
  "Sue identifies all four edges of the single square piece and the short line on its face. She can lift it from the tray and place it in the opening with the line toward the far side. She will leave it loose so the group can turn the very same piece after the first check."
  "Sue identifies all four edges of the single square piece and the short line on its face." :pattern "check the square piece with ?thing" :after #("check-opening"))
 (Beat "place-first" "place-first" sue.id
  "Sue moves the actual square from the tray into the first-turn position in the opening. The four outer edges fit, but its blue line is on the far side and does not meet the picture line. Zora can inspect the actual piece before anyone changes it. A matching outline alone has not shown the line's direction."
  "Sue moves the actual square from the tray into the first-turn position in the opening." :pattern "place the piece for the first turn with ?thing" :after #("check-piece") :reveal #(#(piece first)))
 (Beat "check-first" "check-first" zora.id
  "Zora follows the blue line on the picture to the empty-square edge. In this first turn the line on the piece is on the opposite side, so the two marks do not meet. The square edges still fit. Sue says the group has checked one turn, not yet proved what a second turn will show."
  "Zora follows the blue line on the picture to the empty-square edge." :pattern "check the first turned line with ?thing" :after #("place-first"))
 (Beat "turn-piece" "turn-piece" sue.id
  "Sue lifts and turns the same loose square halfway within the opening. The piece moves from the first-turn position to the half-turn position; nothing is added, cut or stuck down. Its outer edges still fit the same square. Zora can now check whether the two blue marks meet in this actual position."
  "Sue lifts and turns the same loose square halfway within the opening." :pattern "turn the same piece halfway with ?thing" :after #("check-first") :reveal #(#(piece half)))
 (Beat "check-second" "check-second" zora.id
  "Zora follows the picture line to the square and sees it meet the short line on the half-turned piece. The edges fit as they did in the first turn, but the mark now connects. The test identifies the line-matching turn for this practice picture; it does not identify a real object or its maker."
  "Zora follows the picture line to the square and sees it meet the short line on the half-turned piece." :pattern "check the half turned line with ?thing" :after #("turn-piece"))
 (Beat "compare" "compare" niall.id
  "Niall considers the two checks. In both turns the same square edges fitted the opening. In the first the blue lines did not meet; after a half-turn they did. Sue says the line, not the outline alone, distinguishes the tested turns. The piece remains loose in the half-turn position."
  "Niall considers the two checks." :pattern "compare the two turns with ?thing" :after #("check-second"))
 (Beat "check-scope" "check-scope" sue.id
  "Sue asks whether the line also proves where an object came from. Niall says no: this line was made on this separate paper exercise. It supports choosing a turn that makes the line on this picture continuous. The group cannot turn the result into a name, date, or claim about a museum object."
  "Sue asks whether the line also proves where an object came from." :pattern "check what the mark means with ?thing" :after #("compare"))
 (Beat "discuss" "discuss" zora.id
  "Zora suggests leaving the line-matching turn loose in the opening with a label for a viewer. Sue suggests returning the piece to the tray so the next learner can try the two positions. Both choices preserve the group's checked result; neither requires sticking the practice piece down or assigning it to a museum object."
  "Zora suggests leaving the line-matching turn loose in the opening with a label for a viewer." :pattern "discuss the practice piece with ?thing" :after #("check-scope"))
 (Beat "choose-show" "choose-show" niall.id
  "Niall chooses to leave the square loose in the line-matching half-turn. He will put a practice label beside the picture and check the actual position. The marker belongs to the store and stays at the Sorting Table; the practice piece has not become part of a real collection."
  "Niall chooses to leave the square loose in the line-matching half-turn." :pattern "choose to show the matched turn with ?thing" :after #("discuss") :group "choice")
 (Beat "show-match" "show-match" sue.id
  "Sue checks the piece in its half-turn position. The outer square edges fit and the blue marks meet. She places the practice label beside the picture. The piece is still loose and can be lifted later; the label says what the group checked in this exercise."
  "Sue checks the piece in its half-turn position." :pattern "check the shown turn with ?thing" :after #("choose-show"))
 (Beat "finish-show" "finish-show" niall.id
  "Niall checks the loose square in the half-turn position and the practice label beside the picture. The blue line connects across the tested join. The store marker remains at the Sorting Table. They have shown the supported turn for a paper exercise, not identified a museum object."
  "Niall checks the loose square in the half-turn position and the practice label beside the picture." :pattern "finish the shown corner with ?thing" :after #("show-match") :group "ending")
 (Beat "choose-reset" "choose-reset" niall.id
  "Niall chooses to put the square back in the tray so the next learner can try both turns. Zora agrees that returning the piece does not undo what they observed. The piece remains in its half-turn position until Sue actually lifts it out."
  "Niall chooses to put the square back in the tray so the next learner can try both turns." :pattern "choose to reset the turning test with ?thing" :after #("discuss") :group "choice")
 (Beat "reset" "reset" sue.id
  "Sue lifts the same loose square from the half-turn position and puts it in the practice tray. The picture opening is empty again. Zora leaves a note inviting the next learner to compare the two turns, without claiming that the square is a museum object."
  "Sue lifts the same loose square from the half-turn position and puts it in the practice tray." :pattern "return the square piece to the tray with ?thing" :after #("choose-reset") :reveal #(#(piece tray)))
 (Beat "finish-reset" "finish-reset" niall.id
  "Niall checks the empty practice opening and the square piece in its tray. The note offers the exercise without showing a chosen turn. The store's place marker remains at the Sorting Table, and no name or history has been assigned to a museum object."
  "Niall checks the empty practice opening and the square piece in its tray." :pattern "finish the reset corner with ?thing" :after #("reset") :group "ending")
 (Beat "ask-marker" "ask-marker" niall.id
  "Niall says the place marker belongs to the museum store and is kept at the Sorting Table. He may shift it, but has not offered it to the visitor. It marks the table; it does not identify the paper piece or choose its turn."
  "Niall says the place marker belongs to the museum store and is kept at the Sorting Table." :pattern "ask ?thing about the table marker" :after #("prepare"))
 (Beat "ask-first" "ask-first" zora.id
  "Zora says the square edges fit in the first turn, but the blue line on the piece was on the opposite side from the picture line. That is one checked turn. The group can compare it with a half-turn of the same piece."
  "Zora says the square edges fit in the first turn, but the blue line on the piece was on the opposite side from the picture line." :pattern "ask ?thing about the first turn" :after #("check-first"))
 (Beat "ask-note" "ask-note" zora.id
  "Zora says leaving the half-turn in place shows the line-matching result at once; returning the square to the tray lets the next learner try both positions. Neither choice changes what the group already checked or identifies a museum object."
  "Zora says leaving the half-turn in place shows the line-matching result at once; returning the square to the tray lets the next learner try both positions." :pattern "ask ?thing about the next learner" :after #("discuss"))
 ) :rooms [road.id store.id table.id] :cast {niall.id road.id sue.id road.id zora.id road.id}
 :props {marker.id table.id mat None picture None opening None first None half None tray None piece None label None}
 :local {mat (Entity "feature" "the practice mat" #("practice mat" "mat") "The mat for the paper picture.") picture (Entity "feature" "the practice picture" #("practice picture" "picture") "A separate paper picture with a square opening and a blue line.") opening (Entity "feature" "the square opening" #("square opening" "opening") "The empty square in the practice picture.") first (Entity "feature" "the first turn position" #("first turn") "The first way to place the square within the opening.") half (Entity "feature" "the half turn position" #("half turn") "The same opening after turning the square halfway.") tray (Entity "feature" "the piece tray" #("piece tray" "tray") "The tray for the separate square piece.") piece (Entity "feature" "the square practice piece" #("square piece" "piece") "A single square paper piece with a short blue line.") label (Entity "feature" "the practice label" #("practice label" "label") "A label for the selected practice setup.")}
 :fixtures [marker.id mat picture opening first half tray piece label] :open-holders {mat "on" picture "on" opening "in" first "on" half "on" tray "in"} :aliases {niall.id #("niall") sue.id #("sue") zora.id #("zora") marker.id #("table marker" "place marker")}
 :answers {"what did the two turns show" fit-answer "where is the square piece" position-answer "what does the blue mark establish" scope-answer} :village v))
(defclass CornerTest [story-type]
 (defn before-travel [self room]
  (when (in room #(store.id table.id))
   (when (not (in "invite" self.story)) (raise (RuleError "Niall must invite you for the supervised table visit first.")))
   (when (and (= room store.id) (= self.location road.id) (in table.id self.visited)) (raise (RuleError "That supervised store visit has ended; the staff store is closed to this visitor.")))
   (when (and (= room table.id) (in table.id self.visited)) (raise (RuleError "That supervised table visit has ended; the staff table is closed to this visitor."))))
  (.before-travel (super) room))
 (defn beat-blocker [self beat]
  (or (when (and (= beat.id "check-second") (not (in "turn-piece" self.story))) "First turn the same loose piece halfway with Sue.") (.beat-blocker (super) beat)))
 (defn play-beat [self beat]
  (cond (and (= beat.id "ask-first") (in "turn-piece" self.story) (not (in "check-second" self.story))) (.play-beat (super) (beat._replace :reply "Zora says the first turn fitted the square but the lines did not meet. Sue has turned the piece; the second line check has not happened yet."))
        (and (= beat.id "ask-first") (in "check-second" self.story)) (.play-beat (super) (beat._replace :reply "Zora says the first turn fitted the square but the lines did not meet. After the half-turn the two lines met."))
        (and (= beat.id "ask-note") (in "show-match" self.story)) (.play-beat (super) (beat._replace :reply "Zora says the loose square is shown in the line-matching half-turn."))
        (and (= beat.id "ask-note") (in "reset" self.story)) (.play-beat (super) (beat._replace :reply "Zora says the square is back in the tray so the next learner can try both turns."))
        True (.play-beat (super) beat)))
 (defn description [self item]
  (cond (= item opening) (cond (= (.get self.positions piece) first) "The opening holds the square in the first turn; the blue lines do not meet." (= (.get self.positions piece) half) "The opening holds the loose square in the half-turn; the blue lines meet." True "The square opening in the picture is empty.")
        (= item first) (if (= (.get self.positions piece) first) "The first-turn position holds the square; its line is opposite the picture line." "The first-turn position does not hold the piece.")
        (= item half) (if (= (.get self.positions piece) half) "The half-turn position holds the square; its line meets the picture line." "The half-turn position does not hold the piece.")
        (= item piece) (cond (= (.get self.positions piece) first) "The square is loose in the first turn, with its line opposite the picture line." (= (.get self.positions piece) half) "The square is loose in the half-turn, with its line meeting the picture line." True "The square practice piece is in the tray.")
        (= item tray) (if (= (.get self.positions piece) tray) "The tray holds the separate square practice piece." "The piece tray is empty.")
        (= item label) (cond (in "show-match" self.story) "The label describes the checked line-matching turn for this practice picture." (in "reset" self.story) "The note invites the next learner to try both turns." True "The label is ready for the chosen practice setup.")
        True (.description (super) item))))
(setv story-type CornerTest entry-room road.id anchor-facts #("kingfisher-museum-store-sorting-table" "kingfisher-museum-store-sorting-table-place-marker" "kingfisher-museum-store" "leat-road" "niall-price" "sue-hale" "zora-fay")
 walkthroughs {"finish-show" #("ask niall about the sorting table" "ask sue about the piece" "ask zora about the turns" "ask niall to invite us to the table" "go to kingfisher museum store" "go to sorting table" "prepare the turning test with niall" "check the empty opening with zora" "check the square piece with sue" "place the piece for the first turn with sue" "check the first turned line with zora" "turn the same piece halfway with sue" "check the half turned line with zora" "compare the two turns with niall" "check what the mark means with sue" "discuss the practice piece with zora" "choose to show the matched turn with niall" "check the shown turn with sue" "finish the shown corner with niall")
 "finish-reset" #("ask niall about the sorting table" "ask sue about the piece" "ask zora about the turns" "ask niall to invite us to the table" "go to kingfisher museum store" "go to sorting table" "prepare the turning test with niall" "check the empty opening with zora" "check the square piece with sue" "place the piece for the first turn with sue" "check the first turned line with zora" "turn the same piece halfway with sue" "check the half turned line with zora" "compare the two turns with niall" "check what the mark means with sue" "discuss the practice piece with zora" "choose to reset the turning test with niall" "return the square piece to the tray with sue" "finish the reset corner with niall")})
(setv optional-walkthroughs {"finish-show" #("ask niall about the sorting table" "ask sue about the piece" "ask zora about the turns" "ask niall to invite us to the table" "go to kingfisher museum store" "go to sorting table" "prepare the turning test with niall" "ask niall about the table marker" "check the empty opening with zora" "check the square piece with sue" "place the piece for the first turn with sue" "check the first turned line with zora" "ask zora about the first turn" "turn the same piece halfway with sue" "check the half turned line with zora" "compare the two turns with niall" "check what the mark means with sue" "discuss the practice piece with zora" "ask zora about the next learner" "choose to show the matched turn with niall" "check the shown turn with sue" "finish the shown corner with niall")})
(when (and (= __name__ "__main__") (in "--play" sys.argv)) (play-connected story-type))
