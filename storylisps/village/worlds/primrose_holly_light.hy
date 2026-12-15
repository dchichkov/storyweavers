"Holly and the Reading Light"
(import sys)
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story play-connected])
(setv village (Village) holly (village.fact "primrose-holly") cup (village.fact "primrose-holly-seed-cup") farah (village.one holly.id "owner") home (village.one holly.id "home") meadow (village.one home.id "street") tariq (village.fact "tariq-bakr") cage "holly-light-cage" desk "holly-reading-place" old "holly-old-lamp-place" near "holly-new-lamp-place" between "holly-screen-place" lamp "holly-reading-lamp" screen "holly-light-screen" card "holly-light-check")
(assert (= "canary" (get holly.fields "species")))
(assert (= farah.id (cup.one "owner")))
(assert (= holly.id (cup.one "used-with")))
(assert (= home.id (get (village.initial-placement cup.id) 0)))
(assert (= farah.id (tariq.one "parent")))
(defn result-answer [w] (cond (in "finish-move" w.story) "Farah moved the reading lamp closer to the page and turned it away from Holly's cage; no screen was put between them." (in "finish-screen" w.story) "Farah left the lamp at its original place and set a separate screen between its light and Holly's cage." True "Farah and Tariq have not chosen how to change the reading light."))
(defn check-answer [w] (if (in "check-model" w.story) "The outside model showed a page that needed light and a separate cage place the group wanted out of direct light." "The group has not checked the two places on the model."))
(defn access-answer [w] "Holly remains in Farah's private home; Farah controls the lamp and screen inside while the visitor stays outside.")
(setv story-type
 (connected-story "Holly and the Reading Light" meadow.id
 "On Low Meadow, Tariq wants to read at home while Holly, Farah's canary, rests in its usual cage. The reading lamp points across both the page and the cage. Farah offers to move the lamp or set a separate screen between its light and the cage; she wants to check that Tariq can still see the page."
 "Use an outside model to compare the two light changes, then ask Farah to make one and check both places."
 {"finish-move" #("finish-move" "Farah moves the reading lamp away from the cage.") "finish-screen" #("finish-screen" "Farah places a separate screen between the light and the cage.")}
 #((Beat "ask-farah" "ask-farah" farah.id
    "Farah meets Tariq on Low Meadow. ‘Holly is my canary and stays inside its usual cage,’ she says. ‘The reading lamp reaches Tariq's page but also shines directly toward the cage. I can move and turn the lamp, or use a separate screen between the lamp and cage. I will make the change inside and check both places.’ She has not invited the visitor into her home."
    "Farah offered to move the reading lamp or add a separate screen." :pattern "ask ?thing about holly" :reveal #(#(card meadow.id)))
   (Beat "ask-tariq" "ask-tariq" tariq.id
    "Tariq says he wants enough light on his page without pointing the lamp at Holly's cage. Farah asks whether he can read by the present lamp. He says yes, and they agree the new arrangement must still let him check the words. Farah will handle the actual lamp and leave Holly and its seed cup inside."
    "Tariq needs readable light on his page while Farah keeps Holly's cage out of direct light." :pattern "ask ?thing about reading" :after #("ask-farah"))
   (Beat "make-model" "make-model" tariq.id
    "Tariq draws a small outside model on a card: one mark for his page, one for the lamp, and one for Holly's cage. Farah places a paper strip to show where the lamp points now. The strip reaches both page and cage marks. They will move the strip and another piece of paper as examples; the actual lamp stays inside until Farah chooses a plan."
    "Tariq showed the page, lamp, and cage on a card outside." :pattern "make the light model with ?thing" :after #("ask-tariq"))
   (Beat "check-model" "check-model" farah.id
    "Farah points to the paper page and cage marks. She asks Tariq which needs enough light for words. He points to the page. She asks which should not have the lamp pointing directly at it. He points to the cage. The card records the two aims; it does not show exactly how bright the room is."
    "Farah and Tariq checked the reading and cage aims on the model." :pattern "check the two places with ?thing" :after #("make-model"))
   (Beat "try-move" "try-move" tariq.id
    "Tariq shifts the paper lamp mark closer to the page and turns the paper light strip toward the words. On the model the strip reaches the page and no longer crosses the cage mark. Farah says she can try that position inside. The model suggests an arrangement; it cannot prove Tariq can read there until she checks the actual light."
    "Tariq showed moving and turning the lamp toward the page and away from the cage." :pattern "try moving the lamp with ?thing" :after #("check-model"))
   (Beat "try-screen" "try-screen" tariq.id
    "Tariq puts the model lamp back at its first mark, then places a separate paper screen between the light strip and the cage. The strip still reaches the page on the model. Farah says the real screen must stand separately, not cover Holly's cage or block its air. She removes the paper screen while they compare the plans."
    "Tariq showed a separate screen while leaving the lamp in place." :pattern "try the screen with ?thing" :after #("try-move"))
   (Beat "compare" "compare" farah.id
    "Farah compares the examples. Moving the lamp changes its position and direction; the screen plan leaves the lamp where it was but places a screen in the light's path. Both need an actual check of Tariq's page and the cage side. Neither model predicts whether Holly will sleep or sing."
    "Farah compared moving the lamp with adding a separate screen." :pattern "compare the light plans with ?thing" :after #("try-screen"))
   (Beat "agree-check" "agree-check" tariq.id
    "Tariq asks Farah to check the actual page and cage after the chosen change. She agrees to read a line from his page, look from the cage side, and report outside. If either aim is missed they will choose again. Tariq will not assume the model has changed the room or that Holly's behavior proves the light is right."
    "Farah agreed to check the actual reading place and cage side after the change." :pattern "agree the real check with ?thing" :after #("compare"))
   (Beat "choose-move" "choose-move" farah.id
    "You choose to move the lamp. Farah goes inside, brings it closer to Tariq's reading place, and turns it toward the page. She leaves the separate screen aside. Holly remains in the cage. Farah checks the page and the cage side before coming back to report."
    "Farah moved the actual lamp closer to the reading place and turned it away from the cage." :pattern "choose moving the lamp with ?thing" :after #("agree-check") :group "plan" :reveal #(#(lamp near)))
   (Beat "finish-move" "finish-move" tariq.id
    "Farah reports that she could read a line at the moved lamp and that it no longer points directly at Holly's cage from the checked position. Tariq keeps the model card with a note naming the moved lamp. The separate screen remains unused. Holly stays in its usual cage; no claim is made about whether it is asleep."
    "The moved lamp lights the page without pointing directly at the cage in Farah's check." :pattern "finish the moved light with ?thing" :after #("choose-move") :group "ending" :reveal #(#(card tariq.id)))
   (Beat "choose-screen" "choose-screen" farah.id
    "You choose the screen. Farah goes inside, leaves the lamp at its original place, and stands a separate screen between the light and Holly's cage. She does not cover the cage or block its air. Farah checks the page and the cage side before returning outside to report."
    "Farah left the lamp in place and set a separate screen in the light's path." :pattern "choose the screen with ?thing" :after #("agree-check") :group "plan" :reveal #(#(screen between)))
   (Beat "finish-screen" "finish-screen" tariq.id
    "Farah reports that she could read a line with the lamp in its original place and the separate screen blocked the direct light toward the cage from the checked position. Tariq keeps the model card with a note naming the screen. Holly stays in its usual cage, with air around it; no claim is made about whether it is asleep."
    "The separate screen blocks the direct light while the page remains readable in Farah's check." :pattern "finish the screened light with ?thing" :after #("choose-screen") :group "ending" :reveal #(#(card tariq.id)))
   (Beat "ask-holly" "ask-holly" farah.id
    "Farah says Holly stays in its usual cage inside the home. She wants to reduce direct light on that place while Tariq reads, but she cannot tell from the outside model whether Holly will sleep. The change concerns where the lamp points. Farah will keep the cage in its usual place and watch Holly according to her own routine."
    "Farah will leave Holly in its usual cage and check where the lamp points." :pattern "ask ?thing about the cage" :after #("ask-farah"))
   (Beat "ask-reading" "ask-reading" tariq.id
    "Tariq points to the page mark on the outside card. He says the lamp must let him read a line, not merely make a bright patch somewhere on the table. Farah agrees to check the actual page after the change. The model can suggest where to try, but it cannot show her exactly what the real words look like."
    "Tariq asked for a check of actual words at the reading place." :pattern "ask ?thing about the page" :after #("make-model"))
   (Beat "ask-model" "ask-model" farah.id
    "Farah points to the strip on the card. It stands for a path of light; it is not the actual lamp or a measure of how bright it is. Tariq can move the paper pieces outside without touching anything in the private home. Farah will use the card to plan, then check the real arrangement herself."
    "Farah explained the limit of the paper light model." :pattern "ask ?thing about the model" :after #("check-model"))
   (Beat "ask-direct" "ask-direct" tariq.id
    "Tariq points where the paper strip crosses the cage mark. Farah says that represents the current direct path from lamp to cage. If the strip is turned away or stopped by a separate screen, the card can show a different plan. It does not show every reflection in the real room, so Farah will look from the cage side afterward."
    "Tariq identified the direct model path and the need for a real check." :pattern "ask ?thing about the direct light" :after #("check-model"))
   (Beat "ask-move" "ask-move" tariq.id
    "Tariq moves the paper lamp mark and checks the two ends of the light strip again. The page mark is reached and the cage mark is not. Farah asks if moving the paper moved the actual lamp. Tariq says no; she must make the change inside. The example gives her a place to try."
    "Tariq checked both model marks after moving the paper lamp." :pattern "ask ?thing about moving the model lamp" :after #("try-move"))
   (Beat "ask-screen" "ask-screen" farah.id
    "Farah holds the small paper screen between the model lamp and cage. She makes sure it does not cover the paper cage mark. For the real plan she will use a separate standing screen, not put anything over Holly's cage. Tariq checks that the paper page remains on the lit side."
    "Farah kept the proposed screen separate from the cage." :pattern "ask ?thing about the separate screen" :after #("try-screen"))
   (Beat "ask-air" "ask-air" farah.id
    "Tariq asks whether the screen goes on top of the cage. Farah says no: it stands between the lamp and cage with space around the cage. Holly stays in its usual place, and its air is not blocked. If a proposed position would cover the cage or crowd the path, Farah will choose another position before the check."
    "Farah will keep the screen off the cage and leave space around it." :pattern "ask ?thing about space around the cage" :after #("try-screen"))
   (Beat "ask-outcome" "ask-outcome" tariq.id
    "Tariq asks whether a model can tell him Holly is comfortable. Farah says the model only shows their intended light path; it cannot report the bird's experience. She will check where the lamp points and continue to care for Holly, without claiming that this one change predicts the bird's behavior."
    "Farah limited the conclusion to the light arrangement they can check." :pattern "ask ?thing what the model proves" :after #("compare"))
   (Beat "ask-test" "ask-test" farah.id
    "Farah describes the actual check in order. First she will make the selected change. Then she will look at Tariq's page and read a line, and look from the cage side for direct lamp light. Finally she will return to the door and report both results. Tariq says the card can name the plan they tested."
    "Farah planned a page check and a cage-side check after the actual change." :pattern "ask ?thing about the real check" :after #("agree-check"))
   (Beat "ask-cup" "ask-cup" farah.id
    "You ask if the seed cup needs to move. Farah says Holly's cup remains with the care things inside and is not part of the light change. She owns and handles it. The task is to change the lamp or add a separate screen, not to move the cage, food, or bird for the visitor."
    "Farah kept Holly's seed cup separate from the light task." :pattern "ask ?thing about the seed cup" :after #("agree-check"))
   (Beat "ask-fail" "ask-fail" tariq.id
    "Tariq asks what happens if Farah cannot read the page after moving the lamp or placing the screen. Farah says she will report that and they can make another plan. They should not record the model as a success before the real check. Tariq agrees to wait for both the page and cage-side results."
    "Tariq will wait for both real checks and choose again if either misses its aim." :pattern "ask ?thing if the light fails" :after #("agree-check"))
   (Beat "ask-choice" "ask-choice" tariq.id
    "Tariq names the options: move and turn the lamp closer to the page, or keep the lamp in place and put a separate screen in its path. Farah can try either and will check the same two places. Tariq asks the visitor to choose the first plan, knowing the paper example is not the final result."
    "Tariq accepted either light plan with the same two real checks." :pattern "ask ?thing which light plan to use" :after #("agree-check"))
   (Beat "ask-home" "ask-home" farah.id
    "You ask to enter the home to check the lamp. Farah says her home is private and she has not invited the visitor in. She can use the outside model to discuss the options, then make and check the change herself. Holly stays inside; her seed cup remains in its usual home place and is not part of this task."
    "Farah retained control of her private home and will report her own check." :pattern "ask ?thing about entering" :after #("ask-farah")))
 :rooms [meadow.id home.id] :cast {farah.id meadow.id tariq.id meadow.id holly.id cage}
 :props {cup.id None cage home.id desk home.id old home.id near home.id between home.id lamp old screen home.id card None}
 :local {cage (Entity "feature" "Holly's cage" #("cage") "Holly remains in its usual place inside Farah's home.") desk (Entity "feature" "Tariq's reading place" #("reading place") "The place where Tariq needs to see the words on a page.") old (Entity "feature" "the original lamp place" #("original place") "The original lamp position inside the home.") near (Entity "feature" "the closer lamp place" #("closer place") "A place closer to the page and away from the cage.") between (Entity "feature" "the screen place" #("screen place") "A separate place between the lamp and cage, without covering the cage.") lamp (Entity "feature" "the reading lamp" #("lamp") "A lamp Farah can move and turn inside the home.") screen (Entity "feature" "the separate light screen" #("screen") "A separate screen Farah can place between light and cage.") card (Entity "feature" "the light model card" #("card") "A small model of Tariq's page, lamp, and Holly's cage.")}
 :fixtures [cup.id cage desk old near between lamp screen card] :closed [home.id] :open-holders {cage "in" old "on" near "on" between "on"} :aliases {farah.id #("farah") tariq.id #("tariq")}
 :answers {"how was the reading light changed" result-answer "what did the model show" check-answer "who controls holly's home" access-answer} :village village))
(setv entry-room meadow.id anchor-facts #("primrose-holly" "primrose-holly-seed-cup" "farah-bakr" "tariq-bakr" "primrose-23-low-meadow" "low-meadow")
 walkthroughs {"finish-move" #("ask farah about holly" "ask tariq about reading" "make the light model with tariq" "check the two places with farah" "try moving the lamp with tariq" "try the screen with tariq" "compare the light plans with farah" "agree the real check with tariq" "choose moving the lamp with farah" "finish the moved light with tariq") "finish-screen" #("ask farah about holly" "ask tariq about reading" "make the light model with tariq" "check the two places with farah" "try moving the lamp with tariq" "try the screen with tariq" "compare the light plans with farah" "agree the real check with tariq" "choose the screen with farah" "finish the screened light with tariq")})
(setv optional-walkthroughs {"finish-move" #("ask farah about holly" "ask farah about entering" "ask farah about the cage" "ask tariq about reading" "make the light model with tariq" "ask tariq about the page" "check the two places with farah" "ask farah about the model" "ask tariq about the direct light" "try moving the lamp with tariq" "ask tariq about moving the model lamp" "try the screen with tariq" "ask farah about the separate screen" "ask farah about space around the cage" "compare the light plans with farah" "ask tariq what the model proves" "agree the real check with tariq" "ask farah about the real check" "ask farah about the seed cup" "ask tariq if the light fails" "ask tariq which light plan to use" "choose moving the lamp with farah" "finish the moved light with tariq")})
(when (and (= __name__ "__main__") (in "--play" sys.argv)) (play-connected story-type))
