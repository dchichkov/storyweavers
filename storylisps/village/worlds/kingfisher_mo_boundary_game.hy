"Mo's Little House"
(import sys)
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.adventures.network [ItemView])
(import storylisps.rules [RuleError])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story play-connected at-item])
(setv v (Village) mo (v.fact "mo-aster") liv (v.fact "liv-aster") vik (v.fact "vik-crow") home (v.one mo.id "home") road (v.one home.id "street") board "mo-house-board" tray "mo-house-tray" chalk "mo-house-chalk-boundary" cord-zone "mo-house-cord-boundary" first "mo-house-first-place" second "mo-house-second-place" red "mo-house-red" blue "mo-house-blue" card "mo-house-card")
(assert (= "family" (get home.fields "access"))) (assert (= liv.id (mo.one "parent"))) (assert (in vik.id (liv.targets "neighbor")))
(defn arrangement [w] (cond
 (in "return-cord" w.story) "The cord is back with the visitor. Red remains at the first place inside the fixed chalk line; blue remains at the second place outside it. The card records that both were inside the cord during the game."
 (in "place-blue-cord" w.story) "Both red and blue counters are on their places inside the fitted cord boundary."
 (in "place-red-cord" w.story) "Red is on the first place inside the cord boundary; blue is still in the tray."
 (in "choose-cord" w.story) "Both marked places are inside the fitted cord boundary; both counters are still in the tray."
 (and (in "test-cord" w.story) (not (in "clear-cord" w.story))) "The spare cord fits around both marked places for the test; both counters remain in the tray."
 (in "play-blue" w.story) "Blue is inside the chalk house; red has returned to the tray after its turn."
 (in "play-one" w.story) "Red is inside the chalk house; blue remains in the tray."
 (in "play-red" w.story) "Red is inside the chalk house; blue is still in the tray awaiting its turn."
 (in "clear-trial" w.story) "Both counters are in the tray; the fixed chalk house includes only the first place."
 (in "try-red" w.story) "Red is inside the chalk house for the trial; blue remains in the tray."
 (in "draw-chalk" w.story) "Both counters are in the tray; the chalk house includes only the first place."
 True "The chalk house and game have not yet been set up."))
(defn game-answer [w] (cond (in "record-cord" w.story) "Mo played with both counters inside the fitted cord boundary at once; the card records that game." (in "play-blue" w.story) "Mo played red then blue; blue is inside now." (in "play-one" w.story) "Mo played the red visitor while blue waited." (in "play-red" w.story) "Red has visited; the blue turn has not yet happened." True "Mo has not yet finished a chosen story game."))
(defn boundary-answer [w] (cond (in "return-cord" w.story) "The visitor's cord is back in the pack. The fixed chalk line remains and includes only the first place." (in "choose-cord" w.story) "The fitted cord currently goes around both marked places for this game." (and (in "test-cord" w.story) (not (in "clear-cord" w.story))) "The spare cord currently goes around both marked places for the fit test." (in "draw-chalk" w.story) "The fixed chalk line goes around only the first marked place." True "No boundary has yet been set out."))
(setv base (connected-story "Mo's Little House" road.id
 "Mo has two story counters and a little house drawn on a board. The fixed chalk line includes one place. Mo can invite one visitor or let the two take turns, then leave a card describing the actual game."
 "Play Mo's chosen visitor story and record where the counters really finish."
 {"finish-one" #("finish-one" "Red is inside the chalk house while blue waits.") "finish-turn" #("finish-turn" "Red visits, then blue is inside while red waits.")}
 #(
 (Beat "ask-mo" "ask-mo" mo.id
  "Mo has two story counters, red and blue, and wants them to visit a little house on a board. Liv says Mo can decide what the visitors do. Vik offers chalk for a fixed house line and asks how many marked places will be inside it. Mo wants to play with the actual counters, not only talk about a plan."
  "Mo has two story counters, red and blue, and wants them to visit a little house on a board." :pattern "ask ?thing about the little house")
 (Beat "ask-liv" "ask-liv" liv.id
  "Liv says Mo can tell a short story with either counter. If the chalk house includes only one place, Mo could invite one visitor in while the other waits, or let the visitors take turns. Liv will let Mo choose and will not move a counter for them without asking."
  "Liv says Mo can tell a short story with either counter." :pattern "ask ?thing about the game" :after #("ask-mo"))
 (Beat "ask-vik" "ask-vik" vik.id
  "Vik offers a small board with two separate marked places for Mo's counters. The places are close together, and the board can sit at a clear public place on Leat Road. Vik can draw a fixed chalk house around the first place. Mo's family home stays private; nobody needs to go inside."
  "Vik offers a small board with two separate marked places for Mo's counters." :pattern "ask ?thing about the board" :after #("ask-liv"))
 (Beat "prepare" "prepare" liv.id
  "Liv sets the small board and a waiting tray at the clear public place. Mo puts the red and blue counters in the tray. Two marked places are on the board, and a blank game card is nearby. Neither place is inside a boundary yet. Vik keeps the chalk until Mo agrees to the proposed line."
  "Liv sets the small board and a waiting tray at the clear public place." :pattern "set out the house game with ?thing" :after #("ask-vik") :reveal #(#(board road.id) #(tray road.id) #(first board) #(second board) #(red tray) #(blue tray) #(card road.id)))
 (Beat "ask-places" "ask-places" mo.id
  "Mo points to the first place and the second place. One counter can stand on each. Liv says they can leave the places where they are while changing the rules about which one is inside the house. Mo keeps both counters in the tray until the group is ready to try."
  "Mo points to the first place and the second place." :pattern "ask ?thing about the two places" :after #("prepare"))
 (Beat "draw-chalk" "draw-chalk" vik.id
  "With Mo's agreement Vik draws a fixed chalk house line around the first marked place. The second marked place stays outside the line. The two actual counters remain in the tray. Mo says the first place is inside and the second is outside; the line does not move when a counter moves."
  "With Mo's agreement Vik draws a fixed chalk house line around the first marked place." :pattern "draw the chalk house with ?thing" :after #("ask-places") :reveal #(#(chalk board) #(first chalk)))
 (Beat "try-red" "try-red" mo.id
  "Mo puts the actual red counter on the first place inside the chalk house. The blue counter remains in the waiting tray. Liv asks whether the second marked place is also inside. Mo points to it outside the chalk line. This is a trial, not yet the final game."
  "Mo puts the actual red counter on the first place inside the chalk house." :pattern "try the red visitor with ?thing" :after #("draw-chalk") :reveal #(#(red first)))
 (Beat "clear-trial" "clear-trial" mo.id
  "Mo returns the red counter to the tray beside the blue one. The first marked place remains inside the fixed chalk line and the second remains outside. Vik says the trial is finished; no final visitor has been chosen. The game card is still blank."
  "Mo returns the red counter to the tray beside the blue one." :pattern "clear the chalk trial with ?thing" :after #("try-red") :reveal #(#(red tray)))
 (Beat "compare" "compare" liv.id
  "Liv points to the one actual place inside the chalk house and the second place outside. The red trial showed one counter can stand inside. It did not put both places inside the fixed line. Mo says the visitors can wait or take turns if they use this house."
  "Liv points to the one actual place inside the chalk house and the second place outside." :pattern "compare the chalk places with ?thing" :after #("clear-trial"))
 (Beat "discuss" "discuss" mo.id
  "Mo can invite the red visitor in and leave the blue one waiting, or let red visit first and then exchange places so blue is inside. Liv agrees to either story. Vik says the card should describe the actual last arrangement and whether one or two visits happened. Neither counter has been placed for the final game yet."
  "Mo can invite the red visitor in and leave the blue one waiting, or let red visit first and then exchange places so blue is inside." :pattern "discuss the house game with ?thing" :after #("compare"))
 (Beat "hear-vik" "hear-vik" vik.id
  "Vik says he can write RED INSIDE; BLUE WAITING after a one-visitor game, or RED THEN BLUE; BLUE INSIDE after a turn game. The card stays blank until Mo actually moves the counters. The fixed chalk house has only the first marked place inside."
  "Vik says he can write RED INSIDE; BLUE WAITING after a one-visitor game, or RED THEN BLUE; BLUE INSIDE after a turn game." :pattern "ask ?thing about the game card" :after #("discuss"))
 (Beat "hear-mo" "hear-mo" mo.id
  "Mo points to the red counter and says, ‘First.’ They point to the blue counter and say, ‘Wait, or turn.’ Liv repeats both choices without making one for them. The visitors are still in the tray, and the final game card is blank."
  "Mo points to the red counter and says, ‘First." :pattern "ask ?thing about the two visitors" :after #("hear-vik"))
 (Beat "choose-one" "choose-one" mo.id
  "Mo chooses a story with only the red visitor inside the chalk house while blue waits. Liv agrees. Both actual counters are still in the tray; choosing the story has not moved either one. Vik will write only after Mo plays it."
  "Mo chooses a story with only the red visitor inside the chalk house while blue waits." :pattern "choose one visitor with ?thing" :after #("hear-mo") :group "choice")
 (Beat "play-one" "play-one" mo.id
  "Mo puts the actual red counter on the first place inside the chalk house. The blue counter remains in the waiting tray. Mo says, ‘Red in. Blue waits.’ Vik writes RED INSIDE; BLUE WAITING on the separate game card. Liv points to the actual red counter inside and blue counter waiting."
  "Mo puts the actual red counter on the first place inside the chalk house." :pattern "play the one visitor story with ?thing" :after #("choose-one") :reveal #(#(red first)))
 (Beat "finish-one" "finish-one" liv.id
  "Liv checks the red counter on the first place inside the chalk line and the blue counter in the tray. Vik's card describes that one-visitor story. Mo has not played a second visit. The second marked place remains outside the fixed house line."
  "Liv checks the red counter on the first place inside the chalk line and the blue counter in the tray." :pattern "finish the one visitor story with ?thing" :after #("play-one") :group "ending")
 (Beat "choose-turn" "choose-turn" mo.id
  "Mo chooses a story where the red visitor goes first and blue takes a turn afterward. Liv agrees to wait for each actual move. Both counters are still in the tray; no visit is recorded merely by choosing the rule. The fixed chalk house still includes only the first place."
  "Mo chooses a story where the red visitor goes first and blue takes a turn afterward." :pattern "choose the visitor turns with ?thing" :after #("hear-mo") :group "choice")
 (Beat "play-red" "play-red" mo.id
  "Mo places the actual red counter on the first place inside the chalk house. Blue stays in the waiting tray. Mo says, ‘Red in.’ Liv repeats that the blue turn has not happened yet. The final card remains blank while Mo decides when to exchange the counters."
  "Mo places the actual red counter on the first place inside the chalk house." :pattern "play the red visitor turn with ?thing" :after #("choose-turn") :reveal #(#(red first)))
 (Beat "play-blue" "play-blue" mo.id
  "Mo returns the red counter to the tray and puts the actual blue counter on the first place inside the chalk house. Mo says, ‘Blue turn.’ Vik writes RED THEN BLUE; BLUE INSIDE on the separate game card. The second marked place remains outside the fixed chalk line."
  "Mo returns the red counter to the tray and puts the actual blue counter on the first place inside the chalk house." :pattern "play the blue visitor turn with ?thing" :after #("play-red") :reveal #(#(red tray) #(blue first)))
 (Beat "finish-turn" "finish-turn" liv.id
  "Liv checks the blue counter on the first place inside the chalk line and red in the tray. The game card says red visited first and blue is inside now. Mo actually exchanged the counters, so the note does not call both visitors inside at once."
  "Liv checks the blue counter on the first place inside the chalk line and red in the tray." :pattern "finish the visitor turns with ?thing" :after #("play-blue") :group "ending")
 (Beat "ask-chalk" "ask-chalk" vik.id
  "Vik says the chalk line is fixed on this board for the game and includes the first marked place, not the second. It is not a real house or a safety boundary. The group can choose one visitor or take turns without moving the line."
  "Vik says the chalk line is fixed on this board for the game and includes the first marked place, not the second." :pattern "ask ?thing about the chalk house" :after #("draw-chalk"))
 (Beat "ask-trial" "ask-trial" liv.id
  "Liv says Mo tried the red counter on the first place inside the chalk house, then returned it to the tray. The second place was outside. The trial did not choose the final game or record a second visitor."
  "Liv says Mo tried the red counter on the first place inside the chalk house, then returned it to the tray." :pattern "ask ?thing about the first trial" :after #("clear-trial"))
 ) :rooms [road.id home.id] :closed [home.id] :cast {mo.id road.id liv.id road.id vik.id road.id} :props {board None tray None chalk None cord-zone None first None second None red None blue None card None}
 :local {board (Entity "feature" "Mo's little house board" #("house board" "board") "A small board with two marked places for the game.") tray (Entity "feature" "the visitor waiting tray" #("waiting tray" "tray") "A separate tray for counters that are waiting.") chalk (Entity "feature" "the fixed chalk house" #("chalk house" "chalk line") "A fixed chalk boundary around the first marked place.") cord-zone (Entity "feature" "the fitted cord boundary" #("cord boundary") "The actual area surrounded by the borrowed cord for this game.") first (Entity "feature" "the first marked place" #("first place") "The first small marked place on the board.") second (Entity "feature" "the second marked place" #("second place") "The second small marked place on the board.") red (Entity "feature" "Mo's red visitor" #("red visitor" "red counter") "Mo's red story counter.") blue (Entity "feature" "Mo's blue visitor" #("blue visitor" "blue counter") "Mo's blue story counter.") card (Entity "feature" "the house game card" #("game card") "A separate card for the game actually played.")}
 :fixtures [board tray chalk cord-zone first second red blue card] :open-holders {board "on" tray "on" chalk "in" cord-zone "in" first "on" second "on"} :aliases {mo.id #("mo") liv.id #("liv") vik.id #("vik")} :answers {"where are the visitors" arrangement "what game was played" game-answer "which places are inside" boundary-answer "where is the blue visitor" (fn [w] (at-item w blue))} :village v))
(defclass MoBoundary [base]
 (setv fixtures (| base.fixtures #{"zora-cord-here"})
       import-views {#("kingfisher-practice-box" "zora-spare-practice-cord") (ItemView "zora-cord-here" (Entity "item" "Zora's spare practice cord" #("spare practice cord" "spare cord") "A separate 50 cm cotton cord Zora gave for a tabletop activity after using an identical cord on her personal practice box; it is not shed equipment."))}
       linked-outcomes {"story" {"finish-cord" #("finish-cord" "Mo played with both counters inside the tested cord boundary and returned the cord to the visitor.")}}
       beats (+ base.beats #(
 (Beat "test-cord" "test-cord" liv.id
  "You offer Zora's separate 50 cm practice cord. Liv lays it in a loose loop on Mo's actual board and checks that it can go around both marked places without moving them. Mo points to both places inside the loop. Both counters remain in the tray. This fit is for this board and cord, not a claim about any line or safety equipment."
  "Liv tested the spare cord around both actual marked places." :pattern "test the spare cord boundary with ?thing" :after #("hear-mo") :carry #("zora-cord-here") :reveal #(#("zora-cord-here" board) #(cord-zone board) #(first cord-zone) #(second cord-zone)))
 (Beat "clear-cord" "clear-cord" liv.id
  "Liv lifts the tested cord from the board and returns it to you. The first marked place is again inside the fixed chalk line, and the second is outside it; neither place moved on the table. Both counters remain in the tray. Mo can now choose the local chalk game or ask to use the tested cord."
  "The spare cord is back in the pack and the local chalk arrangement is restored." :pattern "clear the spare cord test with ?thing" :after #("test-cord") :reveal #(#("zora-cord-here" "pack") #(cord-zone None) #(first chalk) #(second board)))
 (Beat "choose-cord" "choose-cord" mo.id
  "Mo asks to use the tested spare cord as a movable house boundary for one game. You agree to lend it for the game and receive it back afterward. Liv lays the actual cord around both marked places without moving them. Both counters are still in the tray; the game has not yet been played."
  "Mo chooses the tested cord around both places for one game." :pattern "choose the spare cord house with ?thing" :after #("clear-cord") :carry #("zora-cord-here") :group "choice" :reveal #(#("zora-cord-here" board) #(cord-zone board) #(first cord-zone) #(second cord-zone)))
 (Beat "place-red-cord" "place-red-cord" mo.id
  "Mo puts the actual red counter on the first marked place inside the cord boundary. Blue remains in the waiting tray. Liv points to the second marked place, which is also inside the fitted cord. The red visitor has entered; the blue visitor has not yet moved."
  "Red enters the first place inside the cord boundary." :pattern "place red inside the cord with ?thing" :after #("choose-cord") :reveal #(#(red first)))
 (Beat "place-blue-cord" "place-blue-cord" mo.id
  "Mo puts the actual blue counter on the second marked place, also inside the cord boundary. Red remains on the first place. Both visitors are now inside at the same time, a possibility the fixed chalk line did not give these two places. Liv points to each counter and Mo says, ‘Both in.’"
  "Both actual visitors are inside the fitted cord boundary together." :pattern "place blue inside the cord with ?thing" :after #("place-red-cord") :reveal #(#(blue second)))
 (Beat "record-cord" "record-cord" vik.id
  "Vik checks red and blue on their two actual marked places inside the cord. He writes BOTH INSIDE THE CORD on the game card. Mo confirms that this describes the game while the cord goes around both places. Liv says the cord belongs to the visitor and should now go back as agreed."
  "The card records both actual visitors inside the cord during the game." :pattern "record the cord game with ?thing" :after #("place-blue-cord"))
 (Beat "return-cord" "return-cord" liv.id
  "Liv lifts the visitor's cord and returns it to the pack. The counters remain on their marked places. Without the cord, only the first place is inside the fixed chalk line; the second is outside it. The card records that both were inside the cord during the game, not that the returned cord still goes around them."
  "The spare cord is returned; the card records the earlier two-visitor game." :pattern "return the spare cord with ?thing" :after #("record-cord") :reveal #(#("zora-cord-here" "pack") #(cord-zone None) #(first chalk) #(second board)))
 (Beat "finish-cord" "finish-cord" mo.id
  "Mo points to the two counters and the card. Both visitors were inside the tested cord boundary during the game; the cord has been returned to you. The fixed chalk line now includes only the first place again. Liv and Vik agree the card describes what happened rather than claiming the cord is still on the board."
  "Mo finished the cord game and the spare cord is back with the visitor." :pattern "finish the cord house game with ?thing" :after #("return-cord") :group "ending"))))
 (defn beat-blocker [self beat]
  (or (.beat-blocker (super) beat)
      (when (and (in beat.id #("choose-one" "choose-turn")) (in "test-cord" self.story) (not (in "clear-cord" self.story))) "Liv must return the tested cord before Mo chooses a chalk game.")
      (when (and (in beat.id #("test-cord" "clear-cord" "choose-cord")) (or (in "choose-one" self.story) (in "choose-turn" self.story) (and (in "choose-cord" self.story) (!= beat.id "choose-cord")))) "Mo has already chosen the game; the cord test belongs before that choice.")))
 (defn play-beat [self beat] (cond
  (and (= beat.id "ask-chalk") (or (in "choose-one" self.story) (in "choose-turn" self.story) (in "choose-cord" self.story))) (.play-beat (super) (beat._replace :reply (boundary-answer self)))
  (and (= beat.id "ask-trial") (or (in "choose-one" self.story) (in "choose-turn" self.story) (in "choose-cord" self.story))) (.play-beat (super) (beat._replace :reply (+ "Liv says the earlier trial placed red inside the chalk house and returned it to the tray. " (arrangement self))))
  True (.play-beat (super) beat)))
 (defn description [self item] (cond (= item card) (cond (in "record-cord" self.story) "The game card records BOTH INSIDE THE CORD during the game." (in "play-blue" self.story) "The game card says RED THEN BLUE; BLUE INSIDE." (in "play-one" self.story) "The game card says RED INSIDE; BLUE WAITING." True "The game card is blank.") True (.description (super) item))))
(setv story-type MoBoundary entry-room road.id anchor-facts #("mo-aster" "liv-aster" "vik-crow" "kingfisher-23-leat-road" "leat-road")
 walkthroughs {"finish-one" #("ask mo about the little house" "ask liv about the game" "ask vik about the board" "set out the house game with liv" "ask mo about the two places" "draw the chalk house with vik" "try the red visitor with mo" "clear the chalk trial with mo" "compare the chalk places with liv" "discuss the house game with mo" "ask vik about the game card" "ask mo about the two visitors" "choose one visitor with mo" "play the one visitor story with mo" "finish the one visitor story with liv") "finish-turn" #("ask mo about the little house" "ask liv about the game" "ask vik about the board" "set out the house game with liv" "ask mo about the two places" "draw the chalk house with vik" "try the red visitor with mo" "clear the chalk trial with mo" "compare the chalk places with liv" "discuss the house game with mo" "ask vik about the game card" "ask mo about the two visitors" "choose the visitor turns with mo" "play the red visitor turn with mo" "play the blue visitor turn with mo" "finish the visitor turns with liv")})
(setv optional-walkthroughs {"finish-turn" #("ask mo about the little house" "ask liv about the game" "ask vik about the board" "set out the house game with liv" "ask mo about the two places" "draw the chalk house with vik" "ask vik about the chalk house" "try the red visitor with mo" "clear the chalk trial with mo" "ask liv about the first trial" "compare the chalk places with liv" "discuss the house game with mo" "ask vik about the game card" "ask mo about the two visitors" "choose the visitor turns with mo" "play the red visitor turn with mo" "play the blue visitor turn with mo" "finish the visitor turns with liv")})
(when (and (= __name__ "__main__") (in "--play" sys.argv)) (play-connected story-type))
