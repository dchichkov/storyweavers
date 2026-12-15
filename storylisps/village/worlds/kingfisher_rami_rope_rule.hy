"Rami and Fia change a rope game so a pause still counts."
(import sys)
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [at-item connected-story play-connected])
(setv v (Village) rope (v.fact "rami-saab-jump-rope") rami (v.one rope.id "owner") home (v.one rope.id "kept-at") road (v.one home.id "street") fia (v.fact "fia-saab") beni (v.fact "beni-saab") workshop (v.fact "leat-boat-workshop") jetty (v.fact "leat-boat-workshop-short-jetty") jettymark (v.fact "leat-boat-workshop-short-jetty-location-marker") shelf (v.fact "leat-boat-workshop-rope-shelf") slip (v.fact "leat-boat-workshop-rope-shelf-stock-slip") key (v.fact "leat-boat-workshop-kit-bench-key") mat "rami-rope-game-mat" cue "rami-rope-stop-cue" box "rami-rope-rest-box")
(assert (= (rope.one "owner") rami.id)) (assert (= (v.initial-placement rope.id) #(home.id "hook"))) (assert (rope.allowed? "lend" rami.id)) (assert (not (rope.allowed? "take" fia.id))) (assert (= (rami.one "sibling") fia.id)) (assert (in rami.id (beni.targets "child"))) (assert (= (get workshop.fields "access") "staff")) (assert (workshop.allowed? "manage" beni.id)) (assert (= (get jetty.fields "access") "public"))
(defn first-answer [w] (cond (in "choose-listen" w.story) "Rami listens to Fia's request before trying the rule." (in "choose-test" w.story) "Rami tries the old rule before asking Fia what should change." True "Rami has not chosen how to begin."))
(defn rule-answer [w] (if (in "agree-rule" w.story) "A player may pause or stop, and the turn still counts; the rope must stop before anyone changes places." "Rami and Fia have not agreed on a new rule."))
(defn ending-answer [w]
 (cond
  (in "swing-turns" w.story) "Fia and Rami each take a self-controlled rope turn. Fia returns Rami's rope."
  (in "ground-game" w.story) "They play a stepping game beside the still rope, then Rami puts it in his box."
  (in "voice-game" w.story) "They play with voices and hands, and Rami puts the coiled rope in his box."
  True "They have not chosen how to finish the game."))
(setv story-type (connected-story "The Pause Counts" road.id
 "Rami has brought his own jump rope to a clear public place on Kingfisher Way. His sister Fia likes the pattern but not the rule that a pause ends her turn. Rami thinks stopping means the game has failed. Beni can help them keep the way clear while they try the old rule, listen, and decide whether a pause can be part of the game."
 "Help Rami and Fia make a game in which each can choose and stop a turn."
 {"swing-turns" #("a-turn-that-can-pause" "Fia and Rami take their own rope turns, pausing when they choose. Fia returns the rope to Rami.") "ground-game" #("a-still-rope-game" "They play a stepping game with the rope still on the ground, then Rami puts it in his box.") "voice-game" #("the-rope-can-rest" "Fia and Rami play with voices and hands. Rami leaves the rope coiled in his box.")}
 #((Beat "ask-rami" "ask-about-the-game" rami.id
    "Rami says the jump rope is his and he brought it from the hook at home. His old game counts a turn only if the rope keeps moving until the end of the pattern. ‘A pause means start again,’ he says. Fia says that makes her feel rushed. Rami does not want to give away the rope, but he is willing to hear what a different rule would sound like."
    "Rami owns the rope and at first counts a pause as a failed turn." :pattern "ask ?thing about the game")
   (Beat "ask-fia" "ask-about-the-pause" fia.id
    "Fia says she likes choosing the pattern but sometimes wants a moment before the next movement. She asks whether she can stop without losing the turn she has already taken. Rami says he worries that a stop will make the game too easy. Fia answers, ‘Then let me decide when to start again, and you can choose your own turn.’ She asks him to watch her signal before deciding."
    "Fia wants a pause without losing her turn and asks to control her restart." :after #("ask-rami") :pattern "ask ?thing about the pause")
   (Beat "ask-beni" "ask-about-the-space" beni.id
    (+ "Beni works at and manages the staff-only boat workshop at " (get workshop.fields "address") ". He says the public place on Kingfisher Way is suitable for a small game only if the family leaves the workshop door, the public path, and the way to the Short Jetty clear. The workshop's Rope Shelf is for its own work; Rami's jump rope is a separate personal object. Beni offers a small separate mat away from the door and water.")
    "Beni offers a separate public game space away from the workshop door and jetty route." :after #("ask-fia") :pattern "ask ?thing about the space")
   (Beat "set-space" "set-the-game-space" rami.id
    "Rami brings his rope and sets the separate mat at the side of the public way, away from the road path and the Short Jetty. Beni walks the route to the workshop door and can pass without crossing the mat. Fia asks if she may pick up the rope. Rami says to ask again when she is ready for a turn; he wants them to agree on the rule first. The private family home and staff workshop remain closed to the visitor."
    "Rami sets a separate game mat and keeps his rope while the rule is discussed." :after #("ask-beni") :reveal #(#(rope.id rami.id) #(mat road.id) #(box road.id)) :pattern "set the game space with ?thing")
   (Beat "choose-listen" "listen-before-the-test" rami.id
    "Rami chooses to listen before trying the old rule. Fia says she wants to signal a pause, wait until the rope is still, and choose when to begin again. ‘I don't want you to count while I am asking to stop,’ she says. Rami repeats that she wants control of the start and stop, not a longer turn without an end. Beni asks them to try the old rule once with an imaginary rope before changing it."
    "Rami first hears Fia's request for a pause and a chosen restart." :after #("set-space") :group "first-check" :pattern "listen before the test with ?thing")
   (Beat "choose-test" "test-the-old-rule-first" rami.id
    "Rami chooses to test the old rule first without swinging the rope. Fia counts a pattern with her hands and pauses after the second beat. Rami says his old rule would send her back to the beginning. Fia says she chose the pause, not a mistake. Rami sees that they need to ask what the pause is for before calling the turn finished. He asks her to explain her request next."
    "Rami first tests the old rule and sees it would send Fia back after her chosen pause." :after #("set-space") :group "first-check" :pattern "test the old rule first with ?thing")
   (Beat "test-after-listening" "test-after-listening" fia.id
    "After telling Rami what she needs, Fia counts a pattern with her hands and pauses after the second beat. Rami applies his old rule and sends her back to the beginning. ‘That is the part I don't like,’ Fia says. She had stopped on purpose, and he had already heard why. Rami agrees the old rule does not leave room for her choice and asks to make a new one together."
    "Fia tests the old rule after explaining that she chose her pause." :after #("choose-listen") :pattern "test after listening with ?thing")
   (Beat "listen-after-test" "listen-after-the-test" fia.id
    "After the old-rule test, Fia explains that she wants to signal a pause, wait until the rope is still, and choose when to restart. Rami repeats that she wants control of the start and stop, not a turn without an end. Fia says yes. Beni suggests they practice a stop with the rope still on the mat before deciding whether anyone wants a moving-rope turn."
    "Fia explains the purpose of her pause after the old-rule test." :after #("choose-test") :pattern "listen after the test with ?thing")
   (Beat "agree-rule" "agree-that-a-pause-counts" rami.id
    "Rami proposes a new rule: a player may say pause or stop, and the part already played still counts. The rope must become still before anyone changes places; the player chooses whether to restart. Fia says she likes the rule if it applies to Rami too. He agrees. Beni asks them to say the stop word once before the first turn so nobody has to guess in the middle of a moving rope."
    "Rami and Fia agree that a pause counts and the rope stops before changing places." :after #("set-space") :pattern "agree that a pause counts with ?thing")
   (Beat "check-jetty" "ask-about-the-short-jetty" beni.id
    "Fia points toward the public Short Jetty. Beni says it is a place for people to pass and wait, not their game mat. Its location marker belongs to the boat workshop and remains at the jetty; Beni can shift it for workshop work, but Rami cannot take it as a game marker. Fia and Rami keep the rope on the separate mat away from the path to the water."
    "The public jetty route and workshop marker stay clear of the rope game." :after #("agree-rule") :pattern "ask ?thing about the short jetty")
   (Beat "check-shelf" "ask-about-the-workshop-rope" beni.id
    "Rami asks whether the workshop Rope Shelf contains another jump rope. Beni says the shelf and its stock slip belong to the staff workshop; a workshop rope is not automatically for this game. The visitor and children do not enter the workshop. Rami's own jump rope is already outside and can be used only as he agrees. Fia says one rope is enough for a rule they can share."
    "The staff workshop rope stock stays inside; Rami controls his own jump rope." :after #("agree-rule") :pattern "ask ?thing about the workshop rope")
   (Beat "check-key" "ask-about-the-workshop-key" beni.id
    "Fia asks if she should take the workshop bench key to put the rope away later. Beni says the key belongs to the workshop and remains for staff work. Rami's rope came from the family home, not the workshop, and he will decide when to take it back there. The separate game box can hold it briefly outside without changing who owns it. Fia agrees not to take a key or rope without asking."
    "The workshop key stays for staff work and Rami remains responsible for his rope." :after #("agree-rule") :pattern "ask ?thing about the workshop key")
   (Beat "practice-stop" "practice-the-stop-word" fia.id
    "Fia and Rami practice with the rope lying still on the mat. Fia says ‘pause’; Rami stops his hand and waits. She says ‘ready’ before the next small movement. Then Rami says ‘stop,’ and Fia waits until the rope is still before stepping away. Beni says each person had a turn to control the stop. Fia says this is the first time stopping has counted as part of the pattern."
    "Fia and Rami practice stopping and waiting for a chosen restart." :after #("agree-rule") :reveal #(#(rope.id mat) #(cue road.id)) :pattern "practice the stop word with ?thing")
   (Beat "practice-voice" "practice-the-voice-pattern" fia.id
    "Rami coils the rope on the mat. Fia counts the pattern with her voice and taps her hands. Rami adds a pause where she asks for it; she starts again when ready. Then he chooses a pause in his own pattern and she waits. The rope stays coiled on the mat during the practice. ‘We can still play even if neither of us wants to swing it,’ Fia says. Rami agrees that a pattern can have more than one form."
    "Fia and Rami practice a voice-and-hand version with the rope still." :after #("practice-stop") :reveal #(#(rope.id mat)) :pattern "practice the voice pattern with ?thing")
   (Beat "practice-ground" "practice-the-ground-pattern" rami.id
    "Rami lays his rope in a short line on the separate mat and asks Fia if she wants to step beside it. She chooses a small step, says pause, and waits. Rami leaves the rope still while she decides whether to continue. She takes one more step and stops. Beni confirms that neither the mat nor the rope reaches the path. Rami gathers the rope back to the mat after the test."
    "Fia practices a chosen pause beside Rami's still rope." :after #("practice-stop") :reveal #(#(rope.id mat)) :pattern "practice the ground pattern with ?thing")
   (Beat "ask-turn" "ask-for-a-rope-turn" fia.id
    "Fia asks to use Rami's rope for one self-controlled turn. Rami says yes for this turn and asks her to return it to his hand afterward. He gives it to her; she holds both ends while standing on the clear mat. She may pause, stop, or hand it back without starting. Beni watches the public path but does not take either child's choice away."
    "Rami lends Fia his rope for one self-controlled turn and a direct return." :after #("practice-stop") :reveal #(#(rope.id fia.id)) :pattern "ask for a rope turn with ?thing")
   (Beat "discuss-game" "discuss-the-new-game" rami.id
    "Rami offers three ways to finish: each can take a self-controlled moving-rope turn, they can use his rope still on the ground for a stepping pattern, or they can coil it and play with voices and hands. Fia says she likes being able to change her mind after a test. Beni asks that any rope loan end with a clear return to Rami and that the path stay clear. Rami agrees that the pause rule belongs in all three versions."
    "Rami offers self-controlled turns, a still-rope game, or a voice pattern." :after #("practice-stop" "check-jetty" "check-shelf" "check-key") :pattern "discuss the new game with ?thing")
   (Beat "swing-turns" "take-self-controlled-turns" fia.id
    "Fia asks Rami for the rope for her agreed turn; he offers it and she holds it. She starts when ready, says pause, and waits with the rope still before deciding to continue. She then stops and returns the rope directly to Rami's hand. Rami takes his own short turn and pauses too. Neither turn is sent back to the beginning. Beni sees the mat and path remain clear and thanks them for keeping the stop word part of the game."
    "Fia returns the rope after a turn she controls; Rami then takes his own." :after #("discuss-game" "ask-turn") :group "finish" :reveal #(#(rope.id rami.id)) :pattern "begin self controlled turns with ?thing")
   (Beat "ground-game" "play-with-the-rope-still" rami.id
    "Rami places his rope still on the mat for the stepping pattern. Fia chooses two small steps and pauses; he waits until she says she is ready. Rami takes a different turn and stops when he wants. Neither needs to swing the rope. At the end Rami coils his own rope and puts it in the separate box while they clear the mat. The workshop stock and public jetty route stay untouched."
    "Fia and Rami use the still rope for a stepping game and Rami coils it in the box." :after #("discuss-game" "practice-ground") :group "finish" :reveal #(#(rope.id box)) :pattern "play with the rope still with ?thing")
   (Beat "voice-game" "play-the-voice-pattern" fia.id
    "Rami holds the coiled rope while Fia starts the voice-and-hand pattern. She pauses and he waits; he changes the rhythm and she waits for his signal. At the end Rami puts the rope in the separate box and thanks Fia for showing him a pause can be a choice rather than a failure. They clear the mat and leave the public path and workshop door open."
    "Fia and Rami play with voices and hands while Rami coils his rope." :after #("discuss-game" "practice-voice") :group "finish" :reveal #(#(rope.id box)) :pattern "play the voice pattern with ?thing"))
 :rooms [road.id home.id workshop.id jetty.id shelf.id] :closed [home.id workshop.id shelf.id] :cast {rami.id road.id fia.id road.id beni.id road.id} :props {rope.id road.id jettymark.id None slip.id None key.id None mat None cue None box None}
 :local {mat (Entity "feature" "the separate game mat" #("game mat") "A small mat away from the path and water.") cue (Entity "feature" "the agreed stop cue" #("stop cue") "Fia and Rami use these words to pause and stop.") box (Entity "feature" "Rami's rope rest box" #("rope box") "A separate box for Rami's coiled jump rope.")}
 :fixtures [rope.id jettymark.id slip.id key.id] :open-holders {mat "on" box "in"} :aliases {rami.id #("rami") fia.id #("fia") beni.id #("beni") rope.id #("jump rope")}
 :answers {"how did rami begin the rule check" first-answer "what is the new rope rule" rule-answer "how did the rope game end" ending-answer "where is ramis jump rope" (fn [w] (at-item w rope.id))} :village v))
(defclass RopePause [story-type]
 (defn play-beat [self beat]
  (when (and (in beat.id #("practice-ground" "practice-voice" "ground-game" "voice-game"))
             (= (.get self.positions rope.id) fia.id))
   (setv beat (beat._replace :reply (+ "Fia gives the rope back to Rami. " beat.reply))))
  (.play-beat (super) beat))
 (defn beat-blocker [self beat] (or (.beat-blocker (super) beat) (when (and (= beat.id "agree-rule") (not (or (in "test-after-listening" self.story) (in "listen-after-test" self.story)))) "Hear Fia and test the old rule before agreeing on a new one.")))
 (defn toward-beat [self id] (if (and (= id "agree-rule") (not (or (in "test-after-listening" self.story) (in "listen-after-test" self.story)))) (self.toward-beat (if (in "choose-test" self.story) "listen-after-test" "test-after-listening")) (.toward-beat (super) id))))
(setv story-type RopePause entry-room road.id anchor-facts #("rami-saab-jump-rope" "rami-saab" "fia-saab" "beni-saab" "kingfisher-21-kingfisher-way" "leat-boat-workshop" "leat-boat-workshop-short-jetty-location-marker" "leat-boat-workshop-rope-shelf-stock-slip" "leat-boat-workshop-kit-bench-key"))
(setv walkthroughs {"swing-turns" #("Ask Rami Saab about the game." "Ask Fia Saab about the pause." "Ask Beni Saab about the space." "Set the game space with Rami Saab." "Listen before the test with Rami Saab." "Test after listening with Fia Saab." "Agree that a pause counts with Rami Saab." "Practice the stop word with Fia Saab." "Ask Beni Saab about the short jetty." "Ask Beni Saab about the workshop rope." "Ask Beni Saab about the workshop key." "Discuss the new game with Rami Saab." "Ask for a rope turn with Fia Saab." "Begin self controlled turns with Fia Saab.")
 "ground-game" #("Ask Rami Saab about the game." "Ask Fia Saab about the pause." "Ask Beni Saab about the space." "Set the game space with Rami Saab." "Listen before the test with Rami Saab." "Test after listening with Fia Saab." "Agree that a pause counts with Rami Saab." "Practice the stop word with Fia Saab." "Ask Beni Saab about the short jetty." "Ask Beni Saab about the workshop rope." "Ask Beni Saab about the workshop key." "Discuss the new game with Rami Saab." "Practice the ground pattern with Rami Saab." "Play with the rope still with Rami Saab.")
 "voice-game" #("Ask Rami Saab about the game." "Ask Fia Saab about the pause." "Ask Beni Saab about the space." "Set the game space with Rami Saab." "Listen before the test with Rami Saab." "Test after listening with Fia Saab." "Agree that a pause counts with Rami Saab." "Practice the stop word with Fia Saab." "Ask Beni Saab about the short jetty." "Ask Beni Saab about the workshop rope." "Ask Beni Saab about the workshop key." "Discuss the new game with Rami Saab." "Practice the voice pattern with Fia Saab." "Play the voice pattern with Fia Saab.")})
(when (and (= __name__ "__main__") (in "--play" sys.argv)) (play-connected story-type))
