"One hut peg records a turn only after it has actually happened."
(import sys)
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item play-connected])
(setv v (Village) peg (v.fact "basin-sports-hut-kit-score-peg") hut (v.fact "basin-sports-hut") road (v.one hut.id "street") celia (v.fact "celia-cruz") bea (v.fact "bea-cruz") luka (v.fact "luka-pond"))
(assert (= (peg.one "owner") hut.id))
(assert (= (peg.one "kept-at") hut.id))
(assert (peg.allowed? "shift" celia.id))
(assert (not (peg.allowed? "take" luka.id)))
(assert (hut.allowed? "manage" celia.id))
(assert (= (get hut.fields "access") "public"))
(assert (in bea.id (celia.targets "child")))
(setv entry-room road.id anchor-facts #("basin-sports-hut-kit-score-peg" "basin-sports-hut" "mirror-turn" "celia-cruz" "bea-cruz" "luka-pond"))
(setv hook "peg-turn-hook" board "peg-turn-board" start "peg-turn-start" one "peg-turn-one" two "peg-turn-two" waiting "peg-turn-wait" ball "peg-turn-ball" line "peg-turn-line" note "peg-turn-note")
(defn count-answer [w] (cond (in "return-peg" w.story) "The peg marked Bea's one completed turn before Celia returned it to the hook; Luka did not throw." (in "choose-stop" w.story) "The peg still marks Bea's one completed turn. Luka chose not to throw." (in "mark-two" w.story) "The peg marks two completed turns; Bea and Luka each had one." (in "mark-one" w.story) "The peg marks one completed turn. Luka's turn has yet to be played and marked." (in "first-turn" w.story) "Bea completed one turn; Celia has not moved the peg to mark it yet." (in "set-peg" w.story) "The peg is at the start; no turn has been marked." True "The group has not yet set a turn count."))
(defn plan-answer [w] (cond (in "return-peg" w.story) "Luka chose to stop; Celia returned the peg to its hut hook." (in "mark-two" w.story) "Luka chose another turn and completed it; Celia moved the peg to two." (in "second-turn" w.story) "Luka completed his turn; Celia has yet to move the peg from one to two." (in "choose-play" w.story) "Luka chose another turn; he has yet to play it." (in "choose-stop" w.story) "Luka chose to stop; the peg is still at one until Celia returns it." True "Luka has not yet chosen whether to take another turn."))
(setv story-type (connected-story "A Turn Before the Peg Moves" road.id
 "At the public Basin Sports Hut, Bea and Luka want a short throwing game. Celia offers the hut's score peg to show completed turns, not throws that somebody merely plans to make. After Bea's turn, Luka can choose to take his turn or stop. The peg moves only when Celia carries out the chosen action."
 "Play and mark Bea's turn, hear Luka's choice, then carry out the chosen plan."
 {"finish-play" #("two-turns" "Both players completed a turn and the hut peg marks two.") "finish-stop" #("one-turn" "Luka stopped after Bea's turn, and the peg is back at the hut hook.")}
 #((Beat "ask" "ask-turns" celia.id
 "On Mirror Turn, Bea asks whether she and Luka can make one gentle throw each at the public sports hut. Luka says he wants to decide about his turn after watching Bea. Celia, Bea's mother and the hut's steward, agrees. ‘We can count turns that really happened,’ she says, ‘and stop before any turn a player does not want.’"
 "Celia agreed to a short game with a choice after Bea's turn." :pattern "ask ?thing about the throwing turns")
 (Beat "visit" "visit-hut" celia.id
 "Celia takes the group into the public Basin Sports Hut. Its small wooden score peg is owned by the hut, normally kept at its hook; Celia may shift it for the game, but the visitors may not take it. She sets out a separate short board with a start, one place and two place, and a soft ball near a throwing line. Luka asks Celia to move the peg herself so everyone knows when the count changes."
 "Celia set out a turn board, ball and line at the public hut." :after #("ask") :pattern "visit the sports hut with ?thing" :reveal #(#(celia.id hut.id) #(bea.id hut.id) #(luka.id hut.id) #(hook hut.id) #(peg.id hook) #(board hut.id) #(start board) #(one board) #(two board) #(waiting hut.id) #(ball bea.id) #(line hut.id)))
 (Beat "agree-rule" "agree-rule" luka.id
 "Luka points to the start and asks whether a peg at one means a throw was planned or completed. Bea answers that she only wants it moved after someone has had the turn. Celia agrees: the peg will count completed turns, not successful catches, and it will not move merely because someone says yes. Luka likes being able to check the peg without having his decision made for him."
 "The group agreed the peg counts completed turns, not planned throws or catches." :after #("visit") :pattern "agree the peg rule with ?thing")
 (Beat "set-peg" "set-peg" celia.id
 "Celia moves the hut's actual score peg from its hook to the start place on the practice board. She lets it rest there for everyone to inspect. Bea still holds the ball and has not made her throw. Luka reads the start as no completed turns, not as a score for either player."
 "The actual hut peg is at the start before any turn." :after #("agree-rule") :pattern "set the peg at the start with ?thing" :reveal #(#(peg.id start)))
 (Beat "first-turn" "first-turn" bea.id
 "Bea stands at the line and makes one gentle throw to Luka, who catches the soft ball. She has taken her turn. Celia deliberately leaves the peg at the start for a moment; the group can see the difference between an event and its mark. Luka now holds the ball, but has not agreed to make his own throw."
 "Bea completed one turn; the peg still waits at the start." :after #("set-peg") :pattern "play beas turn with ?thing" :reveal #(#(ball luka.id)))
 (Beat "mark-one" "mark-one" celia.id
 "Celia moves the actual peg from start to one. ‘One turn happened,’ she says. ‘That is not one point for a catch, and it does not mean Luka has already taken a turn.’ Bea and Luka both check the peg's new place. Celia asks Luka what he wants to do next."
 "Celia moved the peg to one completed turn." :after #("first-turn") :pattern "mark the first turn with ?thing" :reveal #(#(peg.id one)))
 (Beat "talk" "talk-next" luka.id
 "Luka holds the ball and looks at the line. He says he liked catching Bea's throw, but would like to decide whether he has a throwing turn too. Bea says either answer is all right with her. Celia offers to keep the peg at one while he thinks; the mark records Bea's completed turn and does not pressure him into another."
 "Luka considered whether to take his own turn." :after #("mark-one") :pattern "ask ?thing about the next turn")
 (Beat "choose-play" "choose-play" luka.id
 "Luka chooses to make one gentle throw to Bea. ‘I want to try now that I've seen the distance,’ he says. Bea moves to receive it. Celia keeps the peg at one: agreeing to a turn is not the same as completing it. Luka still holds the ball until he actually throws."
 "Luka chose to play; the ball and peg have not yet moved." :after #("talk") :group "plan" :pattern "choose another turn with ?thing")
 (Beat "second-turn" "second-turn" luka.id
 "Luka throws the soft ball gently to Bea, who catches it. He has completed his own turn. Celia leaves the peg at one while they inspect the ball with Bea and say what happened; the board has not yet been updated. The outcome of the catch does not change what the peg is counting."
 "Luka completed his turn, but the peg still marks one." :after #("choose-play") :pattern "play lukas turn with ?thing" :reveal #(#(ball bea.id)))
 (Beat "mark-two" "mark-two" celia.id
 "Celia moves the peg from one to two after Luka's completed turn. Bea points to the two places in order and names the two turns: hers, then Luka's. The peg does not say who sent the ball farther or who was better. Luka says he is glad he could wait until after Bea's turn to choose."
 "Celia moved the peg to two completed turns." :after #("second-turn") :pattern "mark the second turn with ?thing" :reveal #(#(peg.id two)))
 (Beat "finish-play" "finish-play" bea.id
 "Bea keeps the soft ball while Celia leaves the hut peg at two for the group to read. Luka says the count matches the two turns that actually happened. They can put the equipment away later; no one has taken the hut peg, and no public score about an individual player has been written."
 "Both turns happened and the peg remains at two." :after #("mark-two") :pattern "finish the two turns with ?thing")
 (Beat "choose-stop" "choose-stop" luka.id
 "Luka decides not to throw today. ‘Catching was enough for me,’ he says. Bea thanks him for telling her, and Celia agrees to stop at one completed turn. The peg is still at one and Luka still holds the ball. Celia will return the peg only after they have read the result together."
 "Luka chose to stop; the peg and ball have not yet moved." :after #("talk") :group "plan" :pattern "choose to stop with ?thing")
 (Beat "return-peg" "return-peg" celia.id
 "Celia points to the peg at one once more. Bea names her own completed turn, and Luka says he did not throw. Then Celia returns the actual hut peg to its hook. Luka sets the ball at the waiting place for the next game. The change of holder does not change what the group just saw, and Celia does not mark a second turn that did not happen."
 "Celia returned the peg to its hook after the single completed turn." :after #("choose-stop") :pattern "return the peg with ?thing" :reveal #(#(peg.id hook) #(ball waiting)))
 (Beat "finish-stop" "finish-stop" bea.id
 "Bea looks at the empty turn board and the peg on its hook. She says she enjoyed her throw even though the game stopped after one turn. Luka thanks her for not treating his choice as a failure. The soft ball waits at its place, and the group has not invented a second turn."
 "The game stops after one turn; the peg is on its hook." :after #("return-peg") :pattern "finish the one turn with ?thing")
 (Beat "detail-rule" "detail-rule" celia.id
 "Celia says a turn is marked after the player has actually made it. The peg counts turns, not catches, points or promises. A peg that has not yet been moved can stay in its old place after an action for a moment, which is why the group checks both the play and the peg. She is responsible for moving this hut peg; a visitor can point out a mistake without taking it."
 "Celia explained the completed-turn rule." :after #("agree-rule") :pattern "ask ?thing about the peg rule")
 (Beat "detail-first" "detail-first" bea.id
 "Bea remembers making the first gentle throw and Luka catching it. Celia waited before moving the peg, then marked one. The catch was part of what happened, but the peg records a turn rather than giving Bea a point. Bea says Luka was allowed to make his own choice after seeing the distance."
 "Bea described her completed turn." :after #("mark-one") :pattern "ask ?thing about the first turn")
 (Beat "detail-choice" "detail-choice" luka.id
 "Luka says he could choose to throw once or stop after catching Bea's ball. In either case, the first mark meant Bea's turn had happened. It did not make his decision for him. He wanted the chance to look at the distance and hear that Bea would accept either answer. Celia agreed that stopping would be a complete plan too."
 "Luka explained why his choice mattered." :after #("talk") :pattern "ask ?thing about choosing a turn")
 (Beat "detail-peg" "detail-peg" celia.id
 "Celia says the small wooden peg belongs to the public sports hut and is normally kept at its hook. She can shift it to the practice board and return it. Public access to the hut lets the group watch and play here; it does not let a visitor take the hut's peg. The board is a separate practice object with places for start, one and two."
 "Celia explained the hut peg and who may move it." :after #("visit") :pattern "ask ?thing about the hut peg")
 (Beat "detail-ball" "detail-ball" bea.id
 "Bea says the ball is soft and they agreed on gentle throws. Her completed throw went to Luka. If he chooses to throw, his own turn needs a separate action; merely holding the ball is not a throw. If he chooses to stop, the ball can wait for the next game. Either result can be described without pretending the ball moved earlier than it did."
 "Bea described the ball and their agreement." :after #("mark-one") :pattern "ask ?thing about the soft ball")
 (Beat "detail-place" "detail-place" celia.id
 "Celia shows the start, one and two places on the practice board. They are places for the same hut peg, not three pegs. Moving it changes the visible count for this little game. She asks the players to say what was counted whenever they read it, since the same number could mean something else in another game."
 "Celia described the three places on the practice board." :after #("set-peg") :pattern "ask ?thing about the turn board")
 (Beat "detail-wait" "detail-wait" luka.id
 "Luka says waiting until after Bea's turn helped him see the distance before deciding. He did not ask to change the first turn or make Bea repeat it. He wanted his own turn to remain his choice. Bea says their game can end with different things done by the two players and still be kind."
 "Luka described waiting before his decision." :after #("talk") :pattern "ask ?thing about waiting")
 (Beat "detail-return" "detail-return" celia.id
 "Celia says returning a peg to its hook puts the hut equipment away; it does not change what the group observed during the game. If the peg stays on the board for a little longer, it remains owned by the hut. Either way, Celia moves it herself and nobody needs to carry it out of the public hut."
 "Celia explained what returning the peg means." :after #("talk") :pattern "ask ?thing about putting the peg away")
 (Beat "detail-throw" "detail-throw" bea.id
 "Bea says their agreement is one gentle throw per person who chooses a turn. A catch can make the play pleasant, but the completed turn is what they mark. She would rather hear Luka say he wants to stop than have him feel a mark on the board has committed him to throw. Celia listens and keeps the two decisions separate."
 "Bea explained the throwing agreement." :after #("talk") :pattern "ask ?thing about the game agreement")
 (Beat "detail-public" "detail-public" celia.id
 "Celia says the sports hut is open to the public, and she manages its equipment. The score peg can be checked at its hook or on this practice board while the group is present. The game does not require using the public Score Board or naming anyone's personal score. What the group has agreed to count here is simply completed turns."
 "Celia described the public hut and this game's limited count." :after #("visit") :pattern "ask ?thing about the sports hut")
 ) :rooms [road.id hut.id] :cast {celia.id road.id bea.id road.id luka.id road.id}
 :props {peg.id hut.id hook None board None start None one None two None waiting None ball None line None note None}
 :local {hook (Entity "feature" "the hut peg hook" #("peg hook" "hook") "The hut's place for its score peg.") board (Entity "feature" "the practice turn board" #("turn board" "board") "A board with a start and two turn places.") start (Entity "feature" "the start place" #("start place") "The board place before any completed turn is marked.") one (Entity "feature" "the one place" #("one place") "The board place for one completed turn.") two (Entity "feature" "the two place" #("two place") "The board place for two completed turns.") waiting (Entity "feature" "the ball waiting place" #("ball waiting place" "waiting place") "A place for the soft ball between games.") ball (Entity "feature" "the soft ball" #("soft ball" "ball") "The ball for the gentle throwing game.") line (Entity "feature" "the throwing line" #("throwing line" "line") "A line for the short throwing game.") note (Entity "feature" "the turn note" #("turn note") "A note about completed turns.")}
 :fixtures [peg.id hook board start one two waiting ball line note] :open-holders {hook "on" board "on" start "on" one "on" two "on" waiting "on"} :aliases {peg.id #("score peg" "hut peg") celia.id #("celia") bea.id #("bea") luka.id #("luka")}
 :answers {"how many turns have been marked" count-answer "what did luka choose" plan-answer "where is the score peg" (fn [w] (at-item w peg.id)) "where is the soft ball" (fn [w] (at-item w ball))} :village v))
(setv common #("ask celia about the throwing turns" "visit the sports hut with celia" "go to basin sports hut" "agree the peg rule with luka" "set the peg at the start with celia" "play beas turn with bea" "mark the first turn with celia" "ask luka about the next turn"))
(setv walkthroughs {"finish-play" (+ common #("choose another turn with luka" "play lukas turn with luka" "mark the second turn with celia" "finish the two turns with bea")) "finish-stop" (+ common #("choose to stop with luka" "return the peg with celia" "finish the one turn with bea"))})
(setv optional-walkthroughs {"finish-play" (+ common #("ask celia about the peg rule" "ask bea about the first turn" "ask luka about choosing a turn" "ask celia about the hut peg" "ask bea about the soft ball" "ask celia about the turn board" "ask luka about waiting" "ask celia about putting the peg away" "ask bea about the game agreement" "ask celia about the sports hut" "choose another turn with luka" "play lukas turn with luka" "mark the second turn with celia" "finish the two turns with bea"))})
(when (and (= __name__ "__main__") (in "--play" sys.argv)) (play-connected story-type))
