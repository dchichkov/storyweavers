"A Rope That Stops"
(import sys)
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story play-connected])

(setv village (Village)
      rope (village.fact "kit-hart-jump-rope") kit (village.one rope.id "owner") home (village.one rope.id "kept-at")
      lou (village.fact "lou-hart") ott (village.fact "ott-piper") eva (village.fact "eva-piper")
      gorse (village.one home.id "street") white (village.fact "whitepath")
      turn-card "moving-rope-card" ground-card "still-rope-card")
(assert (= "skip" (get rope.fields "use")))
(assert (= (village.initial-placement rope.id) #(home.id "hook")))
(assert (rope.allowed? "shift" kit.id))
(assert (rope.allowed? "lend" kit.id))
(assert (not (rope.allowed? "take" ott.id)))
(assert (= lou.id (kit.one "parent")))
(assert (= eva.id (ott.one "parent")))
(assert (in white.id (gorse.targets "joins")))
(defn game-answer [w]
  (cond (in "finish-turn" w.story) "Ott completed three crossings with a stop after each moving turn; Kit has his rope." (in "finish-ground" w.story) "Ott completed three crossings of the still rope; Kit has his rope." (in "choose-turn" w.story) "Ott chose a slow moving rope with a start and stop for each turn." (in "choose-ground" w.story) "Ott chose a still rope on the ground." True "Ott has not chosen a rope game."))
(defn stop-answer [w]
  (cond (in "test-stop" w.story) "Kit practiced stopping on Ott’s word and waiting for ready." True "The stop signal has not yet been tested."))
(defn rope-answer [w]
  (cond (in "ask-owner" w.story) "Kit kept his own rope and offered to place it himself." True "Kit has his own rope."))
(defn count-answer [w]
  (cond (in "ask-count" w.story) "A crossing counts when both of Ott’s feet reach the other side." True "The group has not agreed what counts as a crossing."))

(setv story-type
 (connected-story "A Rope That Stops" gorse.id
 "On Gorse Way, Kit has brought his jump rope for a game with Ott. Ott wants to choose when the rope starts and stops. Lou can watch the public path while the children test a slow moving rope and a rope laid still on the ground."
 "Test a stop signal and let Ott choose one rope game."
 {"finish-turn" #("finish-turn" "Ott completes three crossings with a stop after each moving turn.") "finish-ground" #("finish-ground" "Ott completes three crossings of a still rope at his own pace.")}
 #(
  (Beat "ask-kit" "ask-kit" kit.id
   "Kit has brought his own jump rope to a clear place on Gorse Way. Ott wants to play too, but says he wants to decide when the rope starts moving. ‘I can turn it slowly, or we can lay it on the ground and step across,’ Kit says. Lou asks them to try a stop signal before choosing. Kit keeps the rope in his own hands while they find room on the public path."
   "Kit offers a slow turning rope or a rope laid on the ground." :pattern "ask ?thing about the rope")
  (Beat "ask-ott" "ask-ott" ott.id
   "Ott puts one foot beside the coiled rope. ‘I want to see the start before I move,’ he says. Kit asks whether Ott can say when he is ready. Ott says ‘ready’ and then ‘stop’ to show both words. Lou asks Kit to wait for the first and stop on the second. Ott tries again while Kit holds the rope still. They have a signal, but have not chosen whether the rope will turn."
   "Ott chose ready and stop as the words for starting and stopping." :pattern "ask ?thing about starting" :after #("ask-kit"))
  (Beat "test-stop" "test-stop" lou.id
   "Lou asks Kit to move one end of the rope a little while Ott watches. Ott says ‘stop,’ and Kit puts that end down. Lou asks whether Kit should make one more movement before stopping. ‘No,’ Kit says, and tries again without adding one. Ott says ‘ready’ when he wants the next movement. The test is small and under Kit's control; it does not count as a round of either game."
   "Kit practiced stopping the rope on Ott’s word and waiting for ready." :pattern "test the stop with ?thing" :after #("ask-ott"))
  (Beat "check-path" "check-path" kit.id
   "Kit lays the rope beside the walking path and checks the space at each end. Lou walks past as a visitor. Ott can stay beside Kit without stepping into Lou's way. Kit gathers the rope back into his own hands after the check. ‘If someone needs this place, we can stop and move aside,’ he says. The path check does not give anyone else permission to take his rope."
   "Kit checked a clear place beside the path and kept his rope." :pattern "check the path with ?thing" :after #("test-stop"))
  (Beat "ask-coil" "ask-coil" kit.id
   "Kit coils the rope loosely while the group talks. You ask why he does not leave it across the path until the game begins. ‘Someone may need to walk through before we are ready,’ he says. Lou tries passing while Kit holds the coil and has a clear way. Kit can unroll it again after Ott chooses. Keeping it in hand now preserves the public space and does not decide whether the rope will move later."
   "Kit kept the rope coiled until the game and place were agreed." :pattern "ask ?thing about the coil" :after #("check-path"))
  (Beat "ask-answer" "ask-answer" ott.id
   "Lou asks Ott to say ready only when he wants the rope to move. Ott looks at Kit and waits a moment before speaking. Kit keeps the rope still during the pause. When Ott says ready, Kit answers ‘I heard’ before moving one end. Ott asks to stop, and Kit stops. They do not count this as a crossing. The extra answer tells Ott that Kit heard him without taking the choice of when to begin away from him."
   "Kit practiced answering Ott before moving the rope." :pattern "ask ?thing about the answer" :after #("check-path"))
  (Beat "ask-end" "ask-end" lou.id
   "You ask what the group will do when Ott has finished. Lou says Kit will gather his own rope and the group can decide whether to play again. Ott asks if he has to explain why he is done. ‘No,’ Lou says. ‘Done is enough.’ Kit practices waiting while Ott says the word, then coils the rope. The final count and the decision to continue are different things."
   "Lou agreed that Ott can end the game without giving a reason." :pattern "ask ?thing about ending the game" :after #("check-path"))
  (Beat "choose-turn" "choose-turn" kit.id
   "Ott chooses to try a slow turning rope. Kit agrees to hold it and move it only after Ott says ready. Lou will watch the public path and call a pause if someone needs through. This early choice gives Ott a moving rope to step over, but each turn requires a start and stop before the next one. The ground-path game will wait for another time."
   "Ott chose a slow moving rope with a clear start and stop for each turn." :pattern "choose the moving rope with ?thing" :after #("check-path") :group "game")
  (Beat "choose-ground" "choose-ground" kit.id
   "Ott chooses to have the rope laid on the ground. Kit places his own rope in a gentle line, leaving both ends within reach. Lou will watch the public path. Ott can decide when to step across without waiting for the rope to turn, and Kit will not pull it while Ott moves. This early choice makes a still path for the round; the slow-turning game will wait for another time."
   "Ott chose a still rope on the ground for stepping across." :pattern "choose the still rope with ?thing" :after #("check-path") :group "game" :reveal #(#(rope.id gorse.id)))
  (Beat "play-turn" "play-turn" ott.id
   "Ott says ready. Kit moves the rope slowly once, and Ott steps over. Ott says stop, and Kit stops before another turn. They repeat the sequence until Ott has made three crossings. Lou asks for a pause while a passer goes by, and Kit holds the rope still. Ott says ready again only after the path is clear. The three moving turns take time, but Ott controls when each begins and ends."
   "Ott completed three crossings of the moving rope, with a stop after each." :pattern "play the moving rope with ?thing" :after #("choose-turn"))
  (Beat "play-ground" "play-ground" ott.id
   "Kit keeps the rope still on the ground while Ott steps across, turns, and steps back. Ott pauses, says ready, and makes a third crossing. A passer comes by, so Lou asks the players to wait and Kit gathers one end out of the way. When the path is clear, Kit lays it back in the same line. The still rope lets Ott choose his own moments without waiting for a swing."
   "Ott completed three crossings of the still rope at his own pace." :pattern "play the still rope with ?thing" :after #("choose-ground"))
  (Beat "finish-turn" "finish-turn" kit.id
   "Kit gathers his rope into a coil and asks Ott which part he wants to remember. ‘I said stop and it stopped,’ Ott says. Lou suggests writing READY, ONE TURN, STOP on their own scrap for the next game. The rope returns to Kit. The moving version offered three turns with a separate start each time; it needed Kit and Ott to hear one another throughout."
   "Kit kept his rope and the group recorded a start and stop for each moving turn." :pattern "finish the moving game with ?thing" :after #("play-turn") :group "ending" :reveal #(#(rope.id kit.id) #(turn-card gorse.id)))
  (Beat "finish-ground" "finish-ground" kit.id
   "Kit gathers his rope into a coil and asks Ott which part he wants to remember. ‘I could step when I wanted,’ Ott says. Lou suggests writing STILL ROPE, THREE CROSSINGS on their own scrap for the next game. The rope returns to Kit. The ground version let Ott set the pace of the three crossings; Kit's job was to keep the rope still and clear it for a passer."
   "Kit kept his rope and the group recorded the still-rope game for another time." :pattern "finish the still game with ?thing" :after #("play-ground") :group "ending" :reveal #(#(rope.id kit.id) #(ground-card gorse.id)))
  (Beat "ask-owner" "ask-owner" kit.id
   "You ask whether you may take the rope to mark the path. Kit says it belongs to him and he will place it where the group agrees. He normally keeps it on a hook at home, and he wants it back after the game. Lou says they can help watch the path without holding it. You agree to point to a possible place rather than picking up the rope. Kit keeps control of his own equipment."
   "Kit kept his rope and offered to place it himself." :pattern "ask ?thing about lending the rope" :after #("ask-kit"))
  (Beat "ask-ready" "ask-ready" ott.id
   "You ask Ott if ready means he must keep going until three. He shakes his head. ‘I can say stop after one,’ he says. Kit repeats that stop ends the movement even if they planned more crossings. Lou says a plan for three is not a demand for three. Ott tries the word once more and Kit puts the rope still. The choice of game will not remove that agreement."
   "Ott can stop before the planned three crossings." :pattern "ask ?thing what ready means" :after #("ask-ott"))
  (Beat "ask-sound" "ask-sound" lou.id
   "Lou stands where Kit will be and asks Ott to say stop without shouting. Kit hears it from beside the rope. A cart passes, and Lou asks Ott to try again after it has gone rather than raising his voice over it. Kit says he can wait if he is not sure he heard. They agree to use the word when they can hear one another and pause for the path when they cannot."
   "Lou checked that Kit can hear Ott’s stop word from the game place." :pattern "ask ?thing about hearing stop" :after #("test-stop"))
  (Beat "ask-turn" "ask-turn" kit.id
   "Kit moves the empty rope once without anyone crossing. You ask what happens at the end of a turn. He stops with both ends in his hands and waits. ‘I won’t start the next one just because I can,’ he says. Ott asks him to say when the rope is still. Kit does, and Ott can look before deciding whether to say ready. The movement is a practice of timing, not a counted crossing."
   "Kit practiced one slow turn and a still pause before another." :pattern "ask ?thing to try one turn" :after #("test-stop"))
  (Beat "ask-ground" "ask-ground" ott.id
   "Ott traces a path over the still rope with his finger in the air. ‘I can step here and then turn around,’ he says. Lou asks Kit whether the rope can stay where it is while Ott turns. Kit says yes and keeps both ends down. They try the movement without a crossing, then Kit coils the rope again. Ott has seen what the ground plan would offer without committing to it."
   "Ott planned where to step and turn while Kit keeps the rope still." :pattern "ask ?thing about the ground path" :after #("check-path"))
  (Beat "ask-passer" "ask-passer" lou.id
   "You approach as if you were walking through the clear place. Lou says ‘pause,’ and Kit holds the rope still. Ott steps to the side beside Lou. Once you pass, Lou asks both players whether they want to resume. Kit says he can lay the rope down again; Ott says he wants to look first. The exercise shows that clearing the public path and restarting are separate actions."
   "Lou practiced pausing and asking both players before the game starts again." :pattern "ask ?thing about a passer" :after #("check-path"))
  (Beat "ask-count" "ask-count" kit.id
   "You ask what counts as one crossing. Kit points to Ott's two feet. ‘When both are on the other side, one is done,’ he says. Ott asks whether a pause with one foot still beside the rope counts. Kit says not yet, and Lou promises to wait rather than count for him. They practice with the rope coiled. The count will describe completed moves, not pressure Ott to take another step."
   "Kit will count a crossing after both of Ott’s feet reach the other side." :pattern "ask ?thing about counting" :after #("check-path"))
  (Beat "ask-next" "ask-next" ott.id
   "You ask Ott what the next player should know. ‘They can say stop too,’ he says. Kit adds that a person can choose the still rope even if the last person chose a moving one. Lou agrees to tell a new player both options before the rope is placed. The group can remember today's three crossings without making today's choice a rule for everyone else."
   "Ott wants the next player to know they can stop and choose either game." :pattern "ask ?thing about the next player" :after #("check-path")))
 :rooms [gorse.id white.id]
 :cast {kit.id gorse.id ott.id gorse.id lou.id gorse.id}
 :props {rope.id kit.id turn-card None ground-card None}
 :local {turn-card (Entity "feature" "the moving rope card" #("moving card") "A reminder to wait for ready and stop after one turn.") ground-card (Entity "feature" "the still rope card" #("still card") "A reminder of three crossings over the still rope.")}
 :fixtures [rope.id turn-card ground-card]
 :aliases {kit.id #("kit") ott.id #("ott") lou.id #("lou")}
 :answers {"game" game-answer "stop" stop-answer "rope" rope-answer "count" count-answer}
 :village village))
(setv entry-room gorse.id anchor-facts #("kit-hart-jump-rope" "kit-hart" "gorsewell-21-gorse-way" "lou-hart" "ott-piper" "eva-piper" "gorse-way" "whitepath")
 walkthroughs {"finish-turn" #("ask kit about the rope" "ask ott about starting" "test the stop with lou" "check the path with kit" "choose the moving rope with kit" "play the moving rope with ott" "finish the moving game with kit") "finish-ground" #("ask kit about the rope" "ask ott about starting" "test the stop with lou" "check the path with kit" "choose the still rope with kit" "play the still rope with ott" "finish the still game with kit")})
(setv optional-walkthroughs {"finish-ground" #("ask kit about the rope" "ask kit about lending the rope" "ask ott about starting" "ask ott what ready means" "test the stop with lou" "ask lou about hearing stop" "ask kit to try one turn" "check the path with kit" "ask ott about the ground path" "ask lou about a passer" "ask kit about counting" "ask ott about the next player" "ask kit about the coil" "ask ott about the answer" "ask lou about ending the game" "choose the still rope with kit" "play the still rope with ott" "finish the still game with kit")})
(when (and (= __name__ "__main__") (in "--play" sys.argv)) (play-connected story-type))
