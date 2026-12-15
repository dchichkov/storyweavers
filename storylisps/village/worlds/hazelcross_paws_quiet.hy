"Santi finds a quiet way to play while Paws rests."
(import sys)
(import storylisps.adventures.runtime [Beat Entity RuleError])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item play-connected])
(setv v (Village) rabbit (v.fact "hazelcross-paws") lena (v.fact "lena-vega") santi (v.fact "santi-vega") basket (v.fact "hazelcross-paws-hay-basket") home (v.one rabbit.id "home") road (v.one home.id "street") table "paws-game-table" rest "paws-rest-place" game "paws-game-board" red "paws-red-counter" blue "paws-blue-counter" tin "paws-game-tin" waiting "paws-waiting-card" note "paws-quiet-note" )
(assert (= (get home.fields "access") "family"))
(assert (= (rabbit.one "owner") lena.id))
(assert (= (basket.one "owner") lena.id))
(assert (= (basket.one "kept-at") home.id))
(assert (basket.allowed? "shift" lena.id))
(assert (in santi.id (lena.targets "child")))
(setv entry-room road.id anchor-facts #("hazelcross-paws" "lena-vega" "santi-vega" "hazelcross-paws-hay-basket" "hazelcross-21-hazel-crescent" "hazel-crescent"))
(defn watched [w] (cond (in "watch-rest" w.story) "Paws moved back to its rest place while Lena and Santi stopped their noisy game. They did not follow it." (in "first-turn" w.story) "Santi dropped the counter into the tin; Paws moved away from the table. They have not yet watched where it settled." True "The family has not yet seen what Paws does during the game."))
(defn choice [w] (cond (in "quiet-end" w.story) "Santi and Lena played a quiet turn by placing counters on the board, then put the board on the table." (in "wait-end" w.story) "Santi put the counters away and left a waiting card for a game another time." (in "quiet-choice" w.story) "Santi chose a quiet turn with counters placed on the board." (in "wait-choice" w.story) "Santi chose to put the game away and wait." True "Santi has not yet chosen how to continue."))
(setv story-type (connected-story "A Quiet Turn for Paws" road.id
 "Lena invites you to see Paws at home. Santi wants a game with counters and a tin. When a counter makes a sharp sound, the rabbit moves away. Lena and Santi stop, watch from their places and decide whether to try a quiet turn on a board or put the game away for another time. Neither plan asks the rabbit to perform."
 "Watch Paws and help Santi choose what the family will do next."
 {"quiet-end" #("quiet-turn-played" "Santi and Lena complete a quiet turn on the board.") "wait-end" #("game-put-away" "Santi puts the game away and leaves a waiting card.")}
 #((Beat "invite" "invite" lena.id
 "On Hazel Crescent, Lena says Paws is resting at home and Santi wants to show you a counter game. 'You may come in with us for this visit,' she says. 'Paws can move away whenever it wants. We will watch from our places and leave the hay basket alone.' Santi holds up a small tin. 'It makes a sound,' he says."
 "Lena invited you for one visit." :reveal #(#(lena.id home.id) #(santi.id home.id) #(table home.id) #(rest home.id) #(rabbit.id rest) #(game table) #(tin santi.id) #(red santi.id) #(blue table) #(waiting table)) :pattern "ask ?thing about paws")
 (Beat "hear-game" "hear-game" santi.id
 "Inside, Santi shows you one red counter and a blue one beside a board. Lena says they usually take turns putting a counter in the little tin. Santi wants you to see a turn. Paws is at its rest place, away from the table, and Lena asks everyone to leave a clear way back there."
 "Santi showed the counters and tin." :after #("invite") :reveal #(#(tin table)) :pattern "ask ?thing about the counter game")
 (Beat "first-turn" "first-turn" santi.id
 "Santi drops the red counter into the tin. It makes a sharp tap. Paws gets up and moves away from the table. 'Oh,' says Santi, holding still. Lena says, 'Let's stop and see where Paws goes. We don't need to follow.' The red counter stays in the tin."
 "The counter tapped and Paws moved away." :after #("hear-game") :reveal #(#(red tin) #(rabbit.id home.id)) :pattern "play the first turn with ?thing")
 (Beat "watch-rest" "watch-rest" lena.id
 "Everyone stays by the table. Paws goes back to its rest place and settles there. Santi whispers, 'It went back.' Lena says they saw Paws move after the tap, but cannot know everything it felt. They can choose what they do next without asking it to come closer."
 "Paws returned to its rest place." :after #("first-turn") :reveal #(#(rabbit.id rest)) :pattern "watch paws settle with ?thing")
 (Beat "ask-plans" "ask-plans" lena.id
 "Lena asks Santi whether to try a turn by placing the counters on the board, or put the game away and wait. 'No tin sound?' Santi asks. 'No tin sound in either plan,' Lena says. A quiet turn gives them a game now; waiting leaves the board clear and the counters together in the tin."
 "Lena and Santi discussed a quiet turn or a wait." :after #("watch-rest") :pattern "ask ?thing about the quiet plans")
 (Beat "quiet-choice" "choose-quiet" santi.id
 "Santi chooses the quiet board. Lena lifts the red counter carefully from the tin and puts it on the table beside the blue one. The board is clear. 'One here,' Santi says, pointing to a place. Neither counter has been placed on the board yet."
 "Santi chose a quiet turn." :after #("ask-plans") :group "plan" :reveal #(#(red table)) :pattern "choose the quiet board with ?thing")
 (Beat "place-red" "place-red" santi.id
 "Santi sets the red counter on the board without dropping it. Lena places her hand beside the blue one. Paws remains at its rest place. 'Your turn,' Santi says to Lena. The red counter can be seen on the board before she plays."
 "Santi placed the red counter quietly." :after #("quiet-choice") :reveal #(#(red game)) :pattern "place the red counter with ?thing")
 (Beat "place-blue" "place-blue" lena.id
 "Lena sets the blue counter beside the red one. Santi points at both and smiles. The counters made no tin tap on this turn. Paws stays at its rest place; Lena says they can report what they saw, not promise that every future game will go the same way."
 "Lena placed the blue counter beside Santi's." :after #("place-red") :reveal #(#(blue game)) :pattern "place the blue counter with ?thing")
 (Beat "quiet-end" "finish-quiet" lena.id
 "Lena writes that Paws went to its rest place and Santi and Lena played one quiet turn by placing the counters. The board and two counters remain on the table. Santi points to the red counter. 'That one was mine.' Paws has its own clear rest place."
 "The quiet turn is complete." :after #("place-blue") :reveal #(#(note table)) :pattern "finish the quiet turn with ?thing")
 (Beat "wait-choice" "choose-wait" santi.id
 "Santi decides to put the game away. Lena lets him place the blue counter beside the tin first. The red counter is still inside; the blue counter has not yet been put away. The board is clear, and Paws remains at the rest place."
 "Santi chose to wait before another game." :after #("ask-plans") :group "plan" :pattern "choose to wait with ?thing")
 (Beat "put-away" "put-away" santi.id
 "Santi places the blue counter in the tin beside the red one, and leaves them together. Santi puts the tin on the table away from Paws's rest place. The board stays clear. Lena thanks him for finding a way to stop without dropping anything else."
 "Both counters are together in the tin." :after #("wait-choice") :reveal #(#(blue tin)) :pattern "put the counters away with ?thing")
 (Beat "wait-end" "finish-wait" lena.id
 "Santi leaves a waiting card on the clear board. Lena writes that the counters are away and that they will choose another time for the game, without naming a time they have not agreed. Paws remains at its rest place. The quiet board turn did not happen."
 "The game waits for another time." :after #("put-away") :reveal #(#(waiting game) #(note table)) :pattern "finish the waiting plan with ?thing")
 (Beat "detail-paws" "detail-paws" lena.id "Lena says Paws is her rabbit and lives with the family. It is small and can move about at its own pace. Today it moved away after the tap and returned to rest. Lena does not need Paws to come over to show that a plan has worked." "Lena described Paws." :after #("ask-plans") :pattern "ask ?thing about the rabbit")
 (Beat "detail-basket" "detail-basket" lena.id "Paws's hay basket belongs to Lena and is kept at home. Lena can shift it when needed, but this game does not call for moving it or using its hay. She asks everyone to leave the basket and rest place alone while they decide about the counters." "Lena described the hay basket." :after #("ask-plans") :pattern "ask ?thing about the hay basket")
 (Beat "detail-tap" "detail-tap" santi.id "Santi points to the tin. 'The red one went tap.' Lena agrees that they heard it and saw Paws move away afterward. They cannot tell from that alone exactly what Paws felt. They can still decide to stop making that sound near the rabbit." "Santi described the first tap." :after #("ask-plans") :pattern "ask ?thing about the first tap")
 (Beat "detail-rest" "detail-rest" lena.id "Lena points to the rest place, apart from the game table. Paws went there on its own. No one called it back or put a hand in front of it. The people can stay at the table and keep the way to the rest place clear in either plan." "Lena described the rest place." :after #("ask-plans") :pattern "ask ?thing about the rest place")
 (Beat "detail-board" "detail-board" santi.id "Santi shows the empty board. One person can put a counter down, then the other can put one beside it. 'No dropping,' he says. The board is at the table, away from Paws's rest place, and the people can stop if they need to." "Santi described the board turn." :after #("ask-plans") :pattern "ask ?thing about the board")
 (Beat "detail-tin" "detail-tin" lena.id "Lena shows the little game tin. A counter dropped into it made the first tap. They can take the red counter out carefully for a board turn, or put the blue one in carefully for a wait. The tin is for the game, not for Paws." "Lena described the tin." :after #("ask-plans") :pattern "ask ?thing about the game tin")
 (Beat "detail-counters" "detail-counters" santi.id "Santi says red is his counter and Lena can use blue. They are game pieces, not food or a toy for Paws. The red counter made the first tap in the tin. Each plan puts the pieces in a different place." "Santi described the counters." :after #("ask-plans") :pattern "ask ?thing about the counters")
 (Beat "detail-wait" "detail-wait" santi.id "Santi says waiting means no board turn now. He can put the counters in the tin and leave a card on the board so he remembers the game is waiting. Lena says they can choose another time together, without promising that Paws will behave in any particular way." "Santi described waiting." :after #("ask-plans") :pattern "ask ?thing about waiting")
 (Beat "detail-space" "detail-space" lena.id "Lena says everyone can watch from the table. Paws is free to stay at its rest place or move elsewhere; nobody will carry it over or block its way. The family can change their game without making the rabbit part of a test." "Lena described giving Paws space." :after #("ask-plans") :pattern "ask ?thing about giving paws space")
 (Beat "detail-note" "detail-note" lena.id "Lena will write what the people did and what they saw. The note can say that Paws returned to rest and whether Santi played a quiet turn or put the game away. It cannot say why Paws moved or what it will do on another day." "Lena described the family note." :after #("ask-plans") :pattern "ask ?thing about the note")
 (Beat "detail-visit" "detail-visit" lena.id "Lena says this is the family home. She invited you for this visit, and the invitation ends when you leave. Another visit needs another invitation. Paws and its hay basket remain the family's responsibility, and the game things stay here." "Lena explained the visit." :after #("ask-plans") :pattern "ask ?thing about the visit")
 (Beat "detail-choice" "detail-choice" lena.id "Lena says the plans make different use of this time. The board turn lets Santi and Lena play now by setting the counters down. Waiting puts the counters away and keeps the board clear until Santi leaves his waiting card. In either case they stop the tin tap and give Paws room." "Lena compared the plans." :after #("ask-plans") :pattern "ask ?thing what the plans change")
 ) :rooms [road.id home.id] :cast {lena.id road.id santi.id road.id rabbit.id home.id} :props {basket.id home.id table None rest None game None red None blue None tin None waiting None note None}
 :local {table (Entity "feature" "the family game table" #("game table" "table") "The family table, away from Paws's rest place.") rest (Entity "feature" "Paws's rest place" #("rest place") "A place Paws can reach without anyone following.") game (Entity "feature" "the counter board" #("counter board" "board") "A board for setting the counters down.") red (Entity "feature" "the red counter" #("red counter") "Santi's red game counter.") blue (Entity "feature" "the blue counter" #("blue counter") "Lena's blue game counter.") tin (Entity "feature" "the game tin" #("game tin" "tin") "A small tin for the game counters.") waiting (Entity "feature" "the waiting card" #("waiting card") "Santi's card for a game left until another time.") note (Entity "feature" "the family game note" #("game note" "note") "Lena's note of what happened and the chosen plan.")}
 :fixtures [basket.id table rest game red blue tin waiting note] :open-holders {table "on" rest "on" game "on" tin "in"} :aliases {lena.id #("lena") santi.id #("santi") rabbit.id #("paws" "rabbit")}
 :answers {"what did paws do during the game" watched "what did santi choose for the game" choice "where is paws" (fn [w] (at-item w rabbit.id)) "where is the red counter" (fn [w] (at-item w red)) "where is the blue counter" (fn [w] (at-item w blue)) "where is the waiting card" (fn [w] (at-item w waiting))} :village v))
(defclass PawsQuiet [story-type]
 (defn before-travel [self room]
  (when (and (= room home.id) (not (in "invite" self.story))) (raise (RuleError "This is a family home. Ask Lena before entering.")))
  (when (and (= room home.id) (in home.id self.visited)) (raise (RuleError "That visit ended when you left. Ask Lena for a new invitation another day.")))
  (.before-travel (super) room))
 (defn description [self item] (cond (and (= item note) (in "quiet-end" self.story)) "Paws returned to rest; Santi and Lena placed the counters for a quiet turn." (and (= item note) (in "wait-end" self.story)) "Paws returned to rest; Santi put the counters away and left a waiting card." True (.description (super) item))))
(setv story-type PawsQuiet)
(setv walkthroughs {"quiet-end" #("ask lena about paws" "go to 21 hazel crescent" "ask santi about the counter game" "play the first turn with santi" "watch paws settle with lena" "ask lena about the quiet plans" "choose the quiet board with santi" "place the red counter with santi" "place the blue counter with lena" "finish the quiet turn with lena") "wait-end" #("ask lena about paws" "go to 21 hazel crescent" "ask santi about the counter game" "play the first turn with santi" "watch paws settle with lena" "ask lena about the quiet plans" "choose to wait with santi" "put the counters away with santi" "finish the waiting plan with lena")})
(setv optional-walkthroughs {"wait-end" #("ask lena about paws" "go to 21 hazel crescent" "ask santi about the counter game" "play the first turn with santi" "watch paws settle with lena" "ask lena about the quiet plans" "ask lena about the rabbit" "ask lena about the hay basket" "ask santi about the first tap" "ask lena about the rest place" "ask santi about the board" "ask lena about the game tin" "ask santi about the counters" "ask santi about waiting" "ask lena about giving paws space" "ask lena about the note" "ask lena about the visit" "ask lena what the plans change" "choose to wait with santi" "put the counters away with santi" "finish the waiting plan with lena")})
(when (and (= __name__ "__main__") (in "--play" sys.argv)) (play-connected story-type))
