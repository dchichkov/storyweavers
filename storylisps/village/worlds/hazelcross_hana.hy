"Hana gives Aki a choice about a rope game."
(import sys)
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item play-connected])
(setv village (Village) hana (village.fact "hana-kish") aki (village.fact "aki-kish") pio (village.fact "pio-kish")
      rope (village.fact "hana-kish-jump-rope") home (village.one hana.id "home") street (village.one home.id "street")
      line "hana-game-line" card "hana-game-card" marker "hana-game-marker")
(assert (in pio.id (hana.targets "parent")))
(assert (in aki.id (hana.targets "sibling")))
(assert (= (rope.one "owner") hana.id))
(assert (rope.allowed? "lend" hana.id))
(assert (not (rope.allowed? "take" aki.id)))
(setv entry-room street.id anchor-facts #("hana-kish" "aki-kish" "pio-kish" "hana-kish-jump-rope" "hazelcross-25-long-paddock" "long-paddock"))
(defn outcome [w]
 (cond (in "steps-finished" w.story) "Hana and Aki played a stepping game with the rope still on the ground. They counted four crossings together."
       (in "turns-finished" w.story) "Hana and Aki took turns making a slow rope turn. Aki called stop, and Hana stopped before they changed roles."
       True "The children have not finished their chosen rope game."))
(defn choice [w]
 (cond (in "steps-choice" w.story) "Aki chose a still-rope stepping game; Hana will keep the rope on the ground."
       (in "turns-choice" w.story) "Aki chose slow turns with an agreed stop call; Hana will start turning."
       True "Hana has not yet agreed a game with Aki."))
(setv story-type
 (connected-story "The Stop Aki Calls" street.id
  "Hana has brought her jump rope outside on Long Paddock. Her sibling Aki wants to play but does not like having to jump before knowing when the rope will move. Pio has a few minutes to watch. Hana wants the game to feel lively, and agrees to let Aki choose between a still-rope stepping game and slow turns with a stop call."
  "Let Aki test a signal, choose the game, and see whether Hana keeps the agreement in play."
  {"steps-finished" #("still-rope" "The children crossed a still rope together.") "turns-finished" #("slow-turns" "The children traded slow turns and respected the stop call.")}
  #((Beat "heard" "ask-game" hana.id
      "Hana lays her rope on the ground. ‘I want to play with Aki, but last time I started turning before they were ready.’ Aki says, ‘I liked the idea, not the surprise.’ Pio asks them to agree on a stop that works before the rope moves. Hana says the rope is hers and offers to share it while she remains responsible for putting it away."
      "Hana offered to share her rope and wants Aki to know before it moves." :pattern "ask ?thing about the rope")
    (Beat "heard-aki" "ask-aki" aki.id
      "Aki says a spoken ‘stop’ is easy to remember. Hana practices holding still when Aki says it, without touching the rope. ‘Can I call stop before it starts too?’ Aki asks. ‘Yes,’ Hana says. Pio offers to count the turns only if the children want help, and waits for their answer."
      "Aki can call stop before or during a turn; Hana practiced waiting." :after #("heard") :pattern "ask ?thing about a stop")
    (Beat "ask-own-detail" "ask-own-detail" hana.id
      "Hana says the rope is hers and normally stays at home. She is happy to share it for a game, but wants Aki to ask before taking the ends. Aki asks whether that means Hana can end the game at any time too. “Yes,” Hana says. “Either of us can stop. I will put it away when we are done.”"
      "Hana owns the rope, offers to share it, and will put it away." :after #("heard-aki") :pattern "ask ?thing about owning the rope")
    (Beat "ask-surprise-detail" "ask-surprise-detail" aki.id
      "Aki remembers Hana beginning a turn while they were still stepping into place. “I thought I had to jump because it was already coming,” they say. Hana apologizes and asks what would help today. Aki says knowing the rope will not move until they say ready matters more than an apology. Hana repeats the ready rule aloud."
      "Aki wants a ready word before the rope starts moving." :after #("heard-aki") :pattern "ask ?thing about last time")
    (Beat "ask-signal-detail" "ask-signal-detail" aki.id
      "Aki practices saying “stop” in an ordinary voice. Hana freezes her hands and does not ask Aki to explain. Pio tries standing a little farther away and can still hear the word. Aki asks if a raised hand can mean stop too when talking feels hard. Hana agrees to watch for either signal."
      "A spoken stop or raised hand will stop the game." :after #("heard-aki") :pattern "ask ?thing how to call stop")
    (Beat "ask-ready-detail" "ask-ready-detail" hana.id
      "Hana says she will ask “ready?” and wait for an answer before moving the rope. Silence will not count as yes. Aki tries saying “not yet,” and Hana leaves the rope on the ground. “That gives me time to get my feet where I want them,” Aki says. Pio agrees not to count until the players begin."
      "Hana will wait for an explicit ready before moving the rope." :after #("heard-aki") :pattern "ask ?thing about starting")
    (Beat "ask-space-detail" "ask-space-detail" pio.id
      "Pio walks the clear area while Hana holds the rope still. A neighbor can pass outside the marked space without crossing the game. Aki asks whether the moving version needs more room than the still line. Pio says yes, and offers to check that larger space only if the children choose it. The public path remains open in either plan."
      "The moving game needs a larger clear space; the path remains open." :after #("heard-aki") :pattern "ask ?thing about the path")
    (Beat "ask-count-detail" "ask-count-detail" pio.id
      "Pio offers to count only if both children want it. Aki likes knowing how many crossings remain; Hana says numbers can make her hurry. Pio suggests showing fingers instead of calling each number. Hana can glance at the count, and Aki can ask for a pause. The count ends when either child stops, not when the fingers run out."
      "Pio can show a count without making either child finish." :after #("heard-aki") :pattern "ask ?thing about counting")
    (Beat "ask-turn-detail" "ask-turn-detail" aki.id
      "Aki wants a chance to hold the rope in the moving game, but does not want to take it from Hana. Hana says she can lend it for one turn and receive it back afterward. In the still game Hana will keep the ends down unless they agree to change that. Aki likes knowing the rule before touching the rope."
      "Hana can lend the rope for one turn after Aki asks." :after #("heard-aki") :pattern "ask ?thing about holding the ends")
    (Beat "ask-pace-detail" "ask-pace-detail" hana.id
      "Hana makes a small circle with her hand, without lifting the rope. Aki says that speed looks possible to follow but wants to see one actual turn before deciding whether to stand close. Hana agrees that watching from beside the rope is a full turn for Aki; a jump is not required. Pio will remain clear of the moving ends."
      "Aki may watch a slow turn without jumping." :after #("heard-aki") :pattern "ask ?thing what slow means")
    (Beat "ask-still-detail" "ask-still-detail" aki.id
      "Aki traces a line beside the rope and imagines stepping across it. They can stop between steps and do not have to make a fast jump. Hana says she would miss seeing the rope move, but might enjoy counting different ways to cross it. Aki says the still game can be lively even though the rope stays on the ground."
      "A still-rope game trades moving turns for control over each step." :after #("heard-aki") :pattern "ask ?thing about a still rope")
    (Beat "ask-moving-detail" "ask-moving-detail" hana.id
      "Hana likes the sound of the rope moving through the air. She also knows a moving game needs more space and attention to the stop signal. Aki asks if the game can end after just one turn. “Yes,” Hana says. “I would rather stop than surprise you again.” They leave the final choice to Aki."
      "The moving game offers rope turns but requires more space and attention." :after #("heard-aki") :pattern "ask ?thing about moving turns")
    (Beat "ask-change-detail" "ask-change-detail" aki.id
      "Aki asks if choosing the still game prevents a moving game another day. Hana says no. Today they will finish or stop the chosen round before changing the rules, and can agree on a different game later. Pio says the group need not fit every idea into one short visit. Aki likes the clear end between games."
      "A choice applies to this round and can be reconsidered later." :after #("heard-aki") :pattern "ask ?thing about changing games")
    (Beat "ask-help-detail" "ask-help-detail" pio.id
      "Pio says he can count or check the path, but he will not decide which child should take a turn. Aki asks him not to move the rope. Hana agrees; the rope belongs to her and the children will handle it under the agreed rules. Pio offers to ask before picking up a marker at the end."
      "Pio will support the game without taking the rope or deciding turns." :after #("heard-aki") :pattern "ask ?thing how to help")
    (Beat "ask-wait-detail" "ask-wait-detail" hana.id
      "Hana admits that waiting for ready feels slow when she is excited. Aki suggests keeping both rope ends on the ground until the answer. Hana tries it and finds she can see Aki clearly. Pio waits without counting. The small delay gives both children a way to notice whether the other is ready."
      "Hana will keep the ends down while waiting for Aki’s answer." :after #("heard-aki") :pattern "ask ?thing about waiting")
    (Beat "ask-after-detail" "ask-after-detail" aki.id
      "Aki would like to help put away the game marker but not carry Hana’s rope without asking. Hana says she will coil her rope, and Aki can ask Pio for the marker. Pio agrees to wait for that request. They have not yet started the game, but each knows who will care for the things afterward."
      "Hana will put away her rope; the marker can be handled by agreement." :after #("heard-aki") :pattern "ask ?thing what happens after")
    (Beat "steps-choice" "choose-steps" aki.id
      "Aki chooses the still-rope game. Hana places the rope in a straight line on the ground and keeps both ends down. Pio agrees to count four crossings. Hana will not get the moving rope she first imagined, but Aki can choose the pace and call stop whenever needed."
      "Aki chose crossings over a rope that stays still." :after #("heard-aki") :group "game" :reveal #(#(rope.id street.id) #(line street.id)) :pattern "choose still steps with ?thing")
    (Beat "steps-test" "test-step" aki.id
      "Aki steps over the rope and back. Hana leaves it still. Pio calls one crossing each time both feet land on the other side, then checks if that is how the children want to count. They agree that a stop between steps does not lose a turn. Hana tries the same slow step while Aki calls stop and starts again."
      "The children practiced counting complete crossings and pausing between steps." :after #("steps-choice") :pattern "test a step with ?thing")
    (Beat "steps-count" "agree-count" pio.id
      "Pio holds up four fingers and lowers one after each crossing. Aki can see how many remain without having to count while moving. Hana asks if they can stop before four. ‘Of course,’ Pio says. ‘The count tells us where we are; it does not make anyone finish.’ Aki chooses to begin the full round."
      "Pio will show the remaining crossings and stop if either child asks." :after #("steps-test") :pattern "agree the count with ?thing")
    (Beat "steps-finished" "play-steps" aki.id
      "Aki and Hana each step across twice. Aki pauses after the second crossing and calls stop; Hana keeps the rope still while Pio waits with two fingers raised. Aki says ready, and they complete the remaining crossings. Hana coils her rope afterward. ‘It stayed still, but we both moved,’ she says. Aki asks to try a different path next time."
      "The children completed four crossings, including Aki's chosen pause." :after #("steps-count") :reveal #(#(rope.id hana.id) #(card pio.id)) :pattern "play the still game with ?thing")
    (Beat "turns-choice" "choose-turns" aki.id
      "Aki chooses slow rope turns with a stop call. Hana holds both ends of her rope, and Pio stands clear to watch. Aki knows this version moves the rope, so they agree to begin only after Aki says ready. Hana will start as the turner, then offer Aki a turn holding the rope if they want it."
      "Aki chose slow turns with a ready word and stop call." :after #("heard-aki") :group "game" :reveal #(#(rope.id hana.id) #(marker street.id)) :pattern "choose slow turns with ?thing")
    (Beat "turns-test" "test-turn" hana.id
      "Hana makes one slow turn after Aki says ready. Aki watches from beside the rope and calls stop. Hana stops before making another turn. ‘I wanted to see whether you would really stop,’ Aki says. Hana puts the rope down. ‘You can test that again. I won't make you jump to prove you trust me.’"
      "Hana stopped after Aki's call without requiring a jump." :after #("turns-choice") :pattern "test a slow turn with ?thing")
    (Beat "turns-switch" "offer-turn" aki.id
      "Hana asks whether Aki wants to hold the rope for the next turn. Aki says yes, and Hana explicitly lends her rope for that turn. Pio checks the space while Aki takes the ends. Hana says ready; Aki makes one slow turn and stops when Hana calls. They return the rope to Hana before the full round."
      "Hana lent the rope for one turn and Aki returned it." :after #("turns-test") :pattern "offer a turn to ?thing")
    (Beat "turns-finished" "play-turns" aki.id
      "Hana turns the rope slowly while Aki watches, then Aki calls stop. Hana stops and offers the ends. Aki takes one turn while Hana waits, then gives the rope back. Neither child has to jump. The moving game takes more watching and stopping than the still game, but both have had control of a turn. Pio asks before putting away the marker."
      "Both children had a turn and each stop was respected." :after #("turns-switch") :reveal #(#(rope.id hana.id) #(marker pio.id)) :pattern "play the slow game with ?thing"))
  :rooms [street.id] :cast {hana.id street.id aki.id street.id pio.id street.id}
  :props {rope.id hana.id line None card None marker None}
  :local {line (Entity "feature" "the stepping line" #("line") "The place where the rope lies still.") card (Entity "item" "the crossing count" #("card") "A count of the agreed crossings.") marker (Entity "item" "the waiting marker" #("marker") "A marker set away from the rope's path.")}
  :fixtures [rope.id line card marker] :aliases {hana.id #("hana") aki.id #("aki") pio.id #("pio") rope.id #("rope")}
  :answers {"how did the rope game end" outcome "which game was chosen" choice "where is the rope" (fn [w] (at-item w rope.id)) "where is the marker" (fn [w] (at-item w marker))} :village village))
(setv walkthroughs {"steps-finished" #("ask hana about the rope" "ask aki about a stop" "choose still steps with aki" "test a step with aki" "agree the count with pio" "play the still game with aki")
 "turns-finished" #("ask hana about the rope" "ask aki about a stop" "choose slow turns with aki" "test a slow turn with hana" "offer a turn to aki" "play the slow game with aki")})
(setv optional-walkthroughs {"turns-finished" #("ask hana about the rope" "ask aki about a stop" "ask hana about owning the rope" "ask aki about last time" "ask aki how to call stop" "ask hana about starting" "ask pio about the path" "ask pio about counting" "ask aki about holding the ends" "ask hana what slow means" "ask aki about a still rope" "ask hana about moving turns" "ask aki about changing games" "ask pio how to help" "ask hana about waiting" "ask aki what happens after" "choose slow turns with aki" "test a slow turn with hana" "offer a turn to aki" "play the slow game with aki")})
(when (and (= __name__ "__main__") (in "--play" sys.argv)) (play-connected story-type))
