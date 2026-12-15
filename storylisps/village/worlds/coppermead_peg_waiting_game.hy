"Ren helps two players agree how to share a public game place."
(import sys)
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item play-connected])
(setv v (Village) marker (v.fact "bell-play-shed-corner-peg-location-marker") peg (v.one marker.id "kept-at") shed (v.one peg.id "building") road (v.one shed.id "street") ren (v.one shed.id "stewards") jay (v.fact "jay-north") lew (v.fact "lew-cope") mika (v.fact "mika-north") table "peg-game-table" peg-holder "peg-marker-holder" square "peg-game-square" left "peg-left-place" right "peg-right-place" jay-piece "peg-jay-piece" lew-piece "peg-lew-piece" wait-card "peg-wait-card" turn-card "peg-turn-card" record "peg-game-record")
(assert (= (get shed.fields "access") "staff"))
(assert (= (get peg.fields "access") "staff"))
(assert (shed.allowed? "manage" ren.id))
(assert (marker.allowed? "shift" ren.id))
(assert (= (marker.one "owner") shed.id))
(assert (= (jay.one "parent") mika.id))
(assert (in mika.id (ren.targets "neighbor")))
(setv entry-room road.id anchor-facts #("bell-play-shed-corner-peg-location-marker" "bell-play-shed-corner-peg" "bell-play-shed" "copper-way" "ren-tan" "jay-north" "lew-cope" "mika-north"))
(defn marker-place [w] (at-item w marker.id))
(defn test-state [w] (cond (in "test-clear" w.story) "Jay and Lew checked that both pieces fit on the small square; they then cleared the square for a turn." (in "test-lew" w.story) "Jay's and Lew's pieces are both on the square for the fit check; the square has not been cleared yet." (in "test-jay" w.story) "Jay's piece is on the square; Lew's piece has not yet been placed for the check." True "The two pieces have not yet been tried on the square."))
(defn agreement [w] (cond (in "change-card" w.story) "Jay and Lew agreed to take separate turns; the visitor changed the turn card after Jay's turn." (in "choose-turns" w.story) "Jay and Lew agreed to take separate turns; the visitor will change the turn card after Jay's turn." (in "together-play" w.story) "Jay and Lew agreed to share the square; the visitor checked their pieces on the chosen sides." (in "choose-together" w.story) "Jay and Lew agreed to share the square for one turn; the visitor will check their pieces on the chosen sides." (in "discuss" w.story) "Jay and Lew have heard the separate-turn and shared-turn plans, but have not yet agreed." True "Jay and Lew have not yet discussed the two plans."))
(defn game-result [w] (cond (in "lew-turn" w.story) "Jay played, then the visitor changed the turn card and Lew played on the cleared square." (in "jay-turn" w.story) "Jay played and cleared the square; Lew has not yet played a turn." (in "jay-place" w.story) "Jay placed a piece on the square; it has not yet been cleared." (in "together-play" w.story) "Jay and Lew each placed a piece on their agreed side during the shared turn." True "The chosen turn has not yet been played."))
(setv story-type (connected-story "One Square for Two Players" road.id
 "Jay and Lew both want to use a small game square outside the staff Bell Play Shed. Ren brings the shed's Corner Peg marker out as an example of a place mark and will return it to its staff place. The visitor helps the players check the available space, agree how to share it and carry out one turn."
 "Help Jay and Lew choose a fair way to use the square, then do the visitor's part in the chosen turn."
 {"turns-end" #("separate-turns-played" "Jay and Lew play in separate turns, with the visitor changing the turn card.") "together-end" #("shared-turn-played" "Jay and Lew use opposite sides of the square in one shared turn.")}
 #((Beat "ask-ren" "ask-ren" ren.id
 "On Copper Way, Ren stands outside the Bell Play Shed. 'The shed and Corner Peg are staff places,' he says. 'Please wait outside. I can bring the location marker out to show you what a place mark does, then return it myself.' Jay and Lew have asked to use a small game square outside. Ren will not open the staff shed for this game."
 "Ren will show the place marker outside and keep the shed private." :pattern "ask ?thing about the game place")
 (Beat "ask-jay" "ask-jay" jay.id
 "Jay holds a small game piece. 'I want to start when I know where I can put it,' they say. 'I do not want Lew's piece moved to make room without asking.' Jay is willing to take a turn alone or share the square if both agree where the pieces go."
 "Jay wants a clear place for a piece and a say in the rule." :after #("ask-ren") :pattern "ask ?thing what they need")
 (Beat "ask-lew" "ask-lew" lew.id
 "Lew holds a different piece. 'I want to play too, and I do not want to stand in the path waiting for a turn,' he says. He can wait beside the table, or put his piece on a side of the square while Jay uses the other. Neither player has agreed to either plan yet."
 "Lew wants a turn and a waiting place clear of the path." :after #("ask-jay") :pattern "ask ?thing what he needs")
 (Beat "ask-mika" "ask-mika" mika.id
 "Mika offers a small table on the public street and asks the group to keep the walking path clear. 'A place mark can tell us where something belongs,' they say. 'It cannot tell us that a player has agreed to wait or share.' Ren goes to fetch the shed marker himself."
 "Mika offered the table and distinguished a place mark from agreement." :after #("ask-lew") :reveal #(#(table road.id)) :pattern "ask ?thing about the table")
 (Beat "show-marker" "show-marker" ren.id
 "Ren returns from the staff shed carrying its Corner Peg location marker. He sets the cream wooden tag on a separate holder beside the public table. 'This marks the Corner Peg inside,' he says. 'It does not mark our game square, and you do not need to enter the shed.' He will take the tag back to its own place after the example."
 "Ren showed the shed's Corner Peg marker outside." :after #("ask-mika") :reveal #(#(peg-holder table) #(marker.id peg-holder)) :pattern "show the place marker with ?thing")
 (Beat "check-marker" "check-marker" jay.id
 "Jay points to the tag and repeats what Ren said: it identifies Corner Peg in the shed, not the square outside. Lew asks whether the tag means that Jay has the first turn. Ren says no; the players will decide that themselves. The tag stays on the separate holder for now."
 "Jay and Lew checked what the place marker does and does not say." :after #("show-marker") :pattern "check the place marker with ?thing")
 (Beat "return-marker" "return-marker" ren.id
 "Ren takes the location marker back into the staff shed and returns it to Corner Peg. He comes straight back outside. The visitor stays on Copper Way. 'That tag is back at its own place,' Ren says. 'For your game we can use separate cards that do not claim to be the shed marker.'"
 "Ren returned the marker to Corner Peg and came outside." :after #("check-marker") :reveal #(#(marker.id peg.id)) :pattern "return the place marker with ?thing")
 (Beat "set-out" "set-out" mika.id
 "Mika places the small game square on the table with one visible side for each player. Jay and Lew put their own pieces beside it. Mika adds a separate turn card and a waiting card. These cards belong to this visit and are not the shed's location marker. No turn has been played."
 "Mika set out the square, two pieces and separate game cards." :after #("return-marker") :reveal #(#(square table) #(left square) #(right square) #(jay-piece table) #(lew-piece table) #(turn-card table) #(wait-card table)) :pattern "set out the game with ?thing")
 (Beat "test-jay" "test-jay" jay.id
 "Jay places their piece on the left side of the square for a fit check. Lew's piece remains beside the square. The visitor can look at Jay's placement before the second piece is tried; this check is not a game turn."
 "Jay put their piece on the square for the fit check." :after #("set-out") :reveal #(#(jay-piece left)) :pattern "place jays piece for the check with ?thing")
 (Beat "test-lew" "test-lew" lew.id
 "Lew places his piece on the right side of the square. Both pieces now rest in view on the small square, without one covering the other. Jay says this shows that two pieces fit in those places; it does not mean the players have chosen a shared turn."
 "Both pieces are on the square for the fit check." :after #("test-jay") :reveal #(#(lew-piece right)) :pattern "place lews piece for the check with ?thing")
 (Beat "test-clear" "test-clear" mika.id
 "Mika asks each player to check their own piece. Jay and Lew agree both fit on the two sides, then each takes their piece back beside the square. The check is over and the square is clear. The players still need to choose a rule."
 "Both players checked the fit and cleared the square." :after #("test-lew") :reveal #(#(jay-piece table) #(lew-piece table)) :pattern "clear the checked square with ?thing")
 (Beat "discuss" "discuss" ren.id
 "Ren asks what the players want to do. They could take separate turns: Jay plays first, then the visitor moves the turn card and Lew plays. Or they could share one turn on the two checked sides: the visitor helps keep each piece on the side its owner chose. Jay says either is fair if Lew agrees; Lew says he can wait beside the table or share."
 "The players considered separate turns and one shared turn." :after #("test-clear") :pattern "discuss the game plans with ?thing")
 (Beat "choose-turns" "choose-turns" jay.id
 "Jay offers to play first and then clear the square for Lew. Lew agrees to wait beside the table for that first turn. The visitor agrees to move the turn card when Jay's piece has been cleared, so the card will show whose turn is next. The first move has not yet happened."
 "Jay and Lew agreed to separate turns." :after #("discuss") :group "choice" :reveal #(#(turn-card left) #(wait-card right)) :pattern "agree separate turns with ?thing")
 (Beat "jay-place" "jay-place" jay.id
 "Jay puts their piece on the square for the first turn. Lew waits at the agreed place and watches. The piece stays on the square so both players can see it before Jay clears it."
 "Jay placed the piece for the first turn." :after #("choose-turns") :reveal #(#(jay-piece left)) :pattern "play jays turn with ?thing")
 (Beat "jay-turn" "jay-turn" jay.id
 "Jay takes their piece back beside the table after the first turn. Lew waits at the agreed place and watches. The visitor has not yet changed the turn card, so it still shows Jay's turn."
 "Jay cleared the square after the first turn." :after #("jay-place") :reveal #(#(jay-piece table)) :pattern "clear jays turn with ?thing")
 (Beat "change-card" "change-card" mika.id
 "At Mika's request, you move the separate turn card from Jay's side to Lew's side after Jay has cleared the square. Lew can see that the next turn is his. The shed's Corner Peg marker remains in its own staff place and is not used as a turn card."
 "The visitor changed the turn card after Jay's turn." :after #("jay-turn") :reveal #(#(turn-card right)) :pattern "change the turn card with ?thing")
 (Beat "lew-turn" "lew-turn" lew.id
 "Lew puts his piece on the clear square for his turn. Jay watches from beside the table. The turn card remains on Lew's side, showing the turn the visitor changed it for. Lew says he knew he could start without reaching across Jay's piece."
 "Lew played after the visitor changed the card." :after #("change-card") :reveal #(#(lew-piece right)) :pattern "play lews turn with ?thing")
 (Beat "turns-end" "turns-end" ren.id
 "Ren checks that Jay and Lew each had the separate turn they agreed to. Jay's piece is beside the square; Lew's remains on it after his turn. The turn card is on Lew's side. The public path is clear, and Ren's location marker remains at Corner Peg inside the staff shed."
 "Both separate turns were played and the turn card shows Lew's turn." :after #("lew-turn") :reveal #(#(record table)) :pattern "finish the separate turns with ?thing")
 (Beat "choose-together" "choose-together" jay.id
 "Jay offers the left side to their own piece and the right side to Lew's. Lew agrees to use the right side for a shared turn. The visitor agrees to help keep each piece on the chosen side rather than changing the turn card. Neither piece has moved yet."
 "Jay and Lew agreed to one shared turn on opposite sides." :after #("discuss") :group "choice" :pattern "agree a shared turn with ?thing")
 (Beat "together-jay" "together-jay" jay.id
 "Jay places their piece on the agreed left side. The visitor checks that it stays there while Lew prepares to play. Lew's piece is still beside the square; the shared turn has begun but is not yet complete."
 "Jay placed their piece for the shared turn." :after #("choose-together") :reveal #(#(jay-piece left)) :pattern "place jays shared piece with ?thing")
 (Beat "together-play" "together-play" lew.id
 "Lew places his piece on the agreed right side. You check both sides with the players: Jay's piece is left and Lew's is right, as they chose. Both pieces remain on the square together. The turn card was not changed because this was one shared turn."
 "Both pieces are on their agreed sides for the shared turn." :after #("together-jay") :reveal #(#(lew-piece right)) :pattern "place lews shared piece with ?thing")
 (Beat "together-end" "together-end" ren.id
 "Ren checks the shared turn with both players. Jay and Lew each have a piece on the side they chose; neither had to wait for a separate turn. The visitor helped keep the two places clear. The separate turn card is still beside the square, and the shed marker remains at Corner Peg."
 "Jay and Lew completed one shared turn on their chosen sides." :after #("together-play") :reveal #(#(record table)) :pattern "finish the shared turn with ?thing")
 (Beat "detail-marker" "detail-marker" ren.id "Ren says the cream wooden marker belongs to the shed and identifies Corner Peg. He may shift it, and the visitor may not take it. It is a place mark, not an instruction that gives anyone a game turn." "Ren explained the shed's marker." :after #("show-marker") :pattern "ask ?thing about the marker")
 (Beat "detail-jay" "detail-jay" jay.id "Jay says their piece is theirs to place. They want to know the agreed rule before moving it and do not want the other player's piece moved without asking." "Jay explained their piece." :after #("set-out") :pattern "ask ?thing about their piece")
 (Beat "detail-lew" "detail-lew" lew.id "Lew says he wants a chance to play without blocking the public path. He is happy to wait beside the table if he agrees, or to use one side of the square in a shared turn." "Lew explained his place to wait." :after #("set-out") :pattern "ask ?thing about waiting")
 (Beat "detail-check" "detail-check" mika.id "Mika says the two pieces fit in the two tested places. That check did not choose the game rule. The players can still decide to take separate turns instead of using both sides together." "Mika explained the fit check." :after #("test-clear") :pattern "ask ?thing what the check showed")
 (Beat "detail-rule" "detail-rule" ren.id "Ren says a turn card can show who is next after the players agree on a turn order. It is separate from the shed marker and does not itself make a player agree. In a shared turn the visitor helps keep the chosen sides clear instead." "Ren explained the visitor's part in each plan." :after #("discuss") :pattern "ask ?thing what the visitor does")
 (Beat "detail-choice" "detail-choice" lew.id "Lew says the separate-turn plan gives each player the square alone; the shared plan lets both play in one turn. He wants both players to say yes before either plan begins." "Lew compared the two plans." :after #("discuss") :pattern "ask ?thing about the two plans")
 ) :rooms [road.id peg.id] :cast {ren.id road.id jay.id road.id lew.id road.id mika.id road.id} :props {marker.id peg.id table None peg-holder None square None left None right None jay-piece None lew-piece None wait-card None turn-card None record None}
 :local {table (Entity "feature" "the public game table" #("table") "Mika's table stands clear of the public path.") peg-holder (Entity "feature" "the marker holder" #("marker holder" "holder") "A separate holder for the shed marker during Ren's example.") square (Entity "feature" "the game square" #("square") "A small square with a left and a right place.") left (Entity "feature" "the left place" #("left place" "left side") "Jay's checked place on the square.") right (Entity "feature" "the right place" #("right place" "right side") "Lew's checked place on the square.") jay-piece (Entity "feature" "Jay's game piece" #("jays piece") "Jay's piece for the game.") lew-piece (Entity "feature" "Lew's game piece" #("lews piece") "Lew's piece for the game.") wait-card (Entity "feature" "the waiting card" #("waiting card") "The separate card for the waiting place.") turn-card (Entity "feature" "the turn card" #("turn card") "A separate game card that can show whose turn is next.") record (Entity "feature" "the game record" #("game record") "A record of the chosen turn.")}
 :closed [peg.id] :fixtures [marker.id table peg-holder square left right jay-piece lew-piece wait-card turn-card record] :open-holders {table "on" peg-holder "on" square "on" left "on" right "on"} :aliases {ren.id #("ren") jay.id #("jay") lew.id #("lew") mika.id #("mika") marker.id #("location marker" "place marker" "marker")}
 :answers {"where is the place marker" marker-place "what did the fit check show" test-state "what did the players agree" agreement "what happened in the game" game-result "where is jays piece" (fn [w] (at-item w jay-piece)) "where is lews piece" (fn [w] (at-item w lew-piece)) "where is the turn card" (fn [w] (at-item w turn-card))} :village v))
(defclass PegWaitingGame [story-type]
 (defn play-beat [self beat]
  (cond
   (= beat.id "detail-marker") (.play-beat (super) (beat._replace :reply (+ "Ren says the shed marker identifies Corner Peg; it is not a game turn card. " (marker-place self))))
   (= beat.id "detail-jay") (.play-beat (super) (beat._replace :reply (+ "Jay says the piece is theirs to place. " (game-result self))))
   (= beat.id "detail-lew") (.play-beat (super) (beat._replace :reply (+ "Lew wants a chance to play without blocking the public path. " (agreement self) " " (game-result self))))
   (= beat.id "detail-check") (.play-beat (super) (beat._replace :reply (+ "Mika says the two pieces fit in the two tested places. The check did not choose the game rule. " (agreement self))))
   (= beat.id "detail-choice") (.play-beat (super) (beat._replace :reply (+ (agreement self) " " (game-result self))))
   True (.play-beat (super) beat)))
 (defn description [self item] (cond (= item marker.id) (+ "The cream wooden marker identifies Corner Peg. " (marker-place self)) (= item turn-card) (+ "The separate turn card belongs to the game. " (at-item self turn-card)) True (.description (super) item))))
(setv story-type PegWaitingGame)
(setv walkthroughs {"turns-end" #("ask ren about the game place" "ask jay what they need" "ask lew what he needs" "ask mika about the table" "show the place marker with ren" "check the place marker with jay" "return the place marker with ren" "set out the game with mika" "place jays piece for the check with jay" "place lews piece for the check with lew" "clear the checked square with mika" "discuss the game plans with ren" "agree separate turns with jay" "play jays turn with jay" "clear jays turn with jay" "change the turn card with mika" "play lews turn with lew" "finish the separate turns with ren") "together-end" #("ask ren about the game place" "ask jay what they need" "ask lew what he needs" "ask mika about the table" "show the place marker with ren" "check the place marker with jay" "return the place marker with ren" "set out the game with mika" "place jays piece for the check with jay" "place lews piece for the check with lew" "clear the checked square with mika" "discuss the game plans with ren" "agree a shared turn with jay" "place jays shared piece with jay" "place lews shared piece with lew" "finish the shared turn with ren")})
(when (and (= __name__ "__main__") (in "--play" sys.argv)) (play-connected story-type))
