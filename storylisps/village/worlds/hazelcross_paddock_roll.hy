"A ball behaves differently on two parts of Long Paddock."
(import sys)
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story play-connected at-item])
(setv v (Village) road (v.fact "long-paddock") clock (v.fact "clock-lane") cross (v.fact "cross-piece") lodge (v.fact "paddock-lodge") pio (v.fact "pio-kish") aki (v.fact "aki-kish") hana (v.fact "hana-kish")
 ball "paddock-roll-ball" paved "paddock-roll-paved" grass "paddock-roll-grass" start "paddock-roll-start" end "paddock-roll-end" basket "paddock-roll-basket" paved-note "paddock-roll-paved-note" grass-note "paddock-roll-grass-note" test-note "paddock-roll-test-note" guard "paddock-roll-guard")
(assert (= "paved" (get road.fields "surface")))
(assert (= "paved" (road.attribute "walk" "baseline")))
(assert (= "grass" (road.attribute "verge" "baseline")))
(assert (= "low" (road.attribute "slope" "baseline")))
(assert (in clock.id (road.targets "joins")))
(assert (in cross.id (road.targets "joins")))
(assert (= road.id (lodge.one "street")))
(assert (= pio.id (aki.one "parent")))
(assert (in hana.id (aki.targets "sibling")))
(defn test-answer [w] (cond (in "test-grass" w.story) "On the tested paved strip the ball reached the end mark; on this grass patch it stopped before the mark." (in "test-paved" w.story) "The ball reached the end mark on the tested paved strip; the grass has not yet been tested." True "Neither surface has yet been tested with the ball."))
(defn game-answer [w] (cond (in "finish-paved" w.story) "Aki rolled the ball along the tested paved strip and Hana stopped it at the end mark." (in "finish-grass" w.story) "Hana pushed the ball in short turns on the tested grass patch and Aki stopped it at the end mark." (in "choose-paved" w.story) "The paved-strip game is chosen; the final roll remains." (in "choose-grass" w.story) "The grass-patch game is chosen; the final turns remain." True "The children have not yet chosen their game."))
(defn safety-answer [w] (if (in "check-space" w.story) "Pio watches the clear space and the children stop play if anyone needs the route." "Pio has not yet checked the play space and route."))
(setv story-type (connected-story "The Ball at Two Places" road.id
 "Aki and Hana have a small ball on Long Paddock and want to make a short game together. The street has a paved walk, a low slope, and a grass verge. Pio asks them to test their actual ball on a clear paved strip and a nearby grass patch, then choose a game that fits what happened at that place."
 "Check the space, test the ball on both surfaces, and play the chosen short game."
 {"finish-paved" #("finish-paved" "Aki rolls on the tested paved strip and Hana stops the ball at the end.") "finish-grass" #("finish-grass" "Hana pushes the ball in short turns on the tested grass and Aki stops it at the end.")}
 #(
 (Beat "ask-pio" "ask-pio" pio.id
 (+ "Pio manages " lodge.name " on Long Paddock and is Aki’s dad. He points to the paved walk and grass verge beside it. ‘We can test a short clear place while I watch the route,’ he says. ‘If someone needs to pass, stop and pick up the ball.’ The children agree that a game can use the street's surfaces without treating the road as theirs alone.")
 "Pio will watch the route and stop play when another person needs it." :pattern "ask ?thing about the game")
 (Beat "ask-aki" "ask-aki" aki.id
 "Aki holds a small ball and wants to roll it toward Hana. ‘I think it will go the same way on the grass as on the paving,’ they say. Hana is not sure. Pio asks them to make the same gentle start on each surface and say what they actually see. Aki agrees to keep the ball until the clear places and the stop plan have been checked."
 "Aki proposes a comparison but will test before deciding how the ball moves." :after #("ask-pio") :pattern "ask ?thing about the ball" :reveal #(#(ball aki.id)))
 (Beat "ask-hana" "ask-hana" hana.id
 "Hana says she wants a turn making the ball move, not only a job catching it. Aki agrees. Pio suggests they test the paving and grass first, then make a game that gives each sibling a part. Hana can stop a ball at the far mark or push it in short turns if it slows on the grass. The choice will follow the actual test rather than a guess about either surface."
 "Hana wants an active turn and agrees to test before choosing a game." :after #("ask-aki") :pattern "ask ?thing about playing")
 (Beat "check-space" "check-space" pio.id
 "Pio checks a short strip to one side of the paved walk and a grass patch beside it. He sets near and far marks a small distance apart, checks a clear route remains beside the test, and takes the watching place. Aki will stop and pick up the ball if someone needs the route; Hana will not chase it into the lane. The ball remains in Aki's hands until all three agree."
 "Pio checks both places and agrees a stop plan for anyone using the route." :after #("ask-hana") :pattern "check the play space with ?thing" :reveal #(#(paved road.id) #(grass road.id) #(start road.id) #(end road.id) #(guard road.id)))
 (Beat "agree-start" "agree-start" hana.id
 "Hana asks Aki to use the same gentle hand movement at the near mark for both tests. Aki practices the movement without releasing the ball. Pio checks that Hana can reach the far mark without entering the lane and that a basket is ready to hold the ball between tests. They agree to say where the ball stops, not to turn a single try into a claim about every patch of the street."
 "Aki and Hana agree on the same gentle start and a safe place to stop the ball." :after #("check-space") :pattern "agree the test start with ?thing" :reveal #(#(basket road.id)))
 (Beat "test-paved" "test-paved" aki.id
 "Aki sets the actual ball at the near mark on the paved strip and gives it the agreed gentle push. The ball rolls to the far mark, where Hana stops it with her hand. Pio watches the route throughout. Hana puts the ball in the basket and says what she saw: ‘It reached this mark on this strip.’ They do not claim that a different push or a different stretch would do the same."
 "The ball reached the far mark on the tested paved strip." :after #("agree-start") :pattern "test the paved strip with ?thing" :reveal #(#(ball basket) #(test-note road.id)))
 (Beat "test-grass" "test-grass" hana.id
 "Hana sets the same ball at the near mark on the grass patch and gives it the agreed gentle push. It rolls a shorter distance and stops before the far mark. Aki retrieves it and puts it back in the basket. Pio notes that the grass patch and the paved strip are different surfaces; the test shows what this ball did here, not the result on every grass verge."
 "The ball stopped before the far mark on the tested grass patch." :after #("test-paved") :pattern "test the grass patch with ?thing" :reveal #(#(ball basket)))
 (Beat "compare-results" "compare-results" aki.id
 "Aki compares the two observed results. The ball reached the far mark on the paved strip; it stopped early on this grass patch. Hana says her first guess was not needed once they had both results. Pio points out that the street's low slope is a local fact, but these two trials do not tell them exactly why the ball moved differently. They can choose a game using the observed distances."
 "The two actual tests give different distances without proving a cause." :after #("test-grass") :pattern "compare the ball tests with ?thing")
 (Beat "try-game-plans" "try-game-plans" hana.id
 "Hana suggests a paved game: Aki gives one gentle roll and Hana stops the ball at the far mark. For the grass game, Hana can use short pushes in turn while Aki watches for the far mark and stops the ball. Aki likes both because each sibling has a clear action. Pio will watch the route in either plan, and the children will stop if someone needs to pass."
 "Both game plans give Aki and Hana actions and retain Pio's stop rule." :after #("compare-results") :pattern "compare the game plans with ?thing")
 (Beat "discuss-game" "discuss-game" pio.id
 "Pio asks Aki and Hana which tested place they want to use. Aki says the paved strip supports one continuous gentle roll in their test. Hana says the grass game will use several short pushes because the first test stopped early. Neither plan requires a race or a ball entering the lane. Pio checks the route is still clear and lets the children choose."
 "The paved and grass games use the two observed results in different ways." :after #("try-game-plans") :pattern "discuss the game with ?thing")
 (Beat "choose-paved" "choose-paved" aki.id
 "Aki and Hana choose the paved strip. Aki takes the ball from the basket and sets it at the near mark on that strip. Hana takes the stopping place at the far mark, and Pio watches the route. The note says ONE GENTLE ROLL, HANA STOPS. The grass patch remains clear; the final roll has not happened yet."
 "The ball is at the near paved mark and Hana is ready to stop it." :after #("discuss-game") :group "choice" :pattern "choose the paved game with ?thing" :reveal #(#(ball start) #(start paved) #(end paved) #(hana.id end) #(paved-note road.id)))
 (Beat "finish-paved" "finish-paved" hana.id
 "Aki gives the ball one gentle roll along the tested paved strip. It reaches the far mark, and Hana stops it with her hand as agreed. Pio confirms that the route stayed clear. Hana puts the ball in the basket so it cannot continue into the lane. The note records the played roll, and both children know they would need to test again if they moved the marks."
 "Aki rolled, Hana stopped the ball, and the ball is in the basket." :after #("choose-paved") :group "ending" :pattern "finish the paved game with ?thing" :reveal #(#(ball basket)))
 (Beat "choose-grass" "choose-grass" hana.id
 "Aki and Hana choose the tested grass patch. Hana takes the ball from the basket and sets it at the near grass mark. Aki takes the stopping place at the far mark, and Pio watches the route. The note says SHORT PUSHES, AKI STOPS. The paved strip remains clear; the final turns have not happened yet."
 "The ball is at the near grass mark and Aki is ready to stop it." :after #("discuss-game") :group "choice" :pattern "choose the grass game with ?thing" :reveal #(#(ball start) #(start grass) #(end grass) #(aki.id end) #(grass-note road.id)))
 (Beat "finish-grass" "finish-grass" aki.id
 "Hana gives the ball a short push, waits for it to stop, then gives it another. With the second push it reaches the far mark, where Aki stops it. Pio confirms the route stayed clear. Aki puts the ball in the basket so it cannot roll away. The note records the played short turns, and both children know another grass patch would need another test."
 "Hana made short pushes, Aki stopped the ball, and it is in the basket." :after #("choose-grass") :group "ending" :pattern "finish the grass game with ?thing" :reveal #(#(ball basket)))
 (Beat "ask-road" "ask-road" pio.id
 "Pio names the nearby joins: Long Paddock meets Clock Lane and Cross Piece. Paddock Lodge is on this street. The children are not using the joins for their game; the names help them say where they are if they need to stop and move. Pio checks the clear route and reminds them that a joining road does not make this short test a measurement of the whole district."
 "Long Paddock joins Clock Lane and Cross Piece, and the lodge is on this street." :after #("ask-pio") :pattern "ask ?thing about the street")
 (Beat "ask-slope" "ask-slope" pio.id
 "Pio says the street has a low slope, with a paved walk and grass verge. Aki asks whether that fact alone predicts exactly where their ball will stop. Pio says no: the ball, push, surface and particular place all matter. They can test their own ball on short checked places and report those results without assigning a cause they have not measured."
 "The low slope is a street fact, not a complete prediction of the ball's movement." :after #("check-space") :pattern "ask ?thing about the slope")
 (Beat "ask-start" "ask-start" hana.id
 "Hana shows the gentle hand movement without touching the ball. ‘This is how we agreed to start,’ she says. Pio says a similar start helps them compare the two places. Aki says they can report where the ball went on each test without claiming the pushes were perfectly identical."
 "The children use a similar gentle start without claiming an exact measurement." :after #("agree-start") :pattern "ask ?thing about the start")
 (Beat "ask-paved" "ask-paved" aki.id
 "Aki describes the paved test: the ball reached the far mark and Hana stopped it there. That observation belongs to this strip and the push they used. It does not say that a harder push would stop at the same mark. Pio reminds the children that the stopping person is part of the game, and they should put the ball in the basket when the roll is over."
 "The paved test reached the far mark and Hana stopped the ball." :after #("test-paved") :pattern "ask ?thing about the paving")
 (Beat "ask-grass" "ask-grass" hana.id
 "Hana describes the grass test: the ball stopped before the far mark after one gentle push. She suggests a game with several short pushes instead of saying the ball must make the whole distance at once. Aki says another patch could be different. Pio agrees to watch the route during either game and to stop play if the space is needed."
 "The grass test stopped early, so Hana suggests a game of short pushes." :after #("test-grass") :pattern "ask ?thing about the grass")
 (Beat "ask-stop" "ask-stop" pio.id
 "Pio repeats the stop plan: if someone needs the route, he calls STOP, the children stop moving the ball, and the nearer child picks it up. They do not chase it toward the lane. Once the way is clear, they can choose whether to resume. Hana says she can stop it at the far mark in the paved game; Aki can do that job in the grass game."
 "Pio watches the route, and the children stop and pick up the ball when needed." :after #("discuss-game") :pattern "ask ?thing about stopping")
 ) :rooms [road.id] :cast {pio.id road.id aki.id road.id hana.id road.id} :props {ball None paved None grass None start None end None basket None paved-note None grass-note None test-note None guard None}
 :local {ball (Entity "item" "small play ball" #("ball") "The same small ball used for both surface tests and the chosen game.") paved (Entity "feature" "tested paved strip" #("paved strip") "A short checked strip to one side of the paved walk.") grass (Entity "feature" "tested grass patch" #("grass patch") "A short checked patch on the grass verge.") start (Entity "feature" "near ball mark" #("near mark") "The starting mark for the selected surface.") end (Entity "feature" "far ball mark" #("far mark") "The mark where a child stops the ball.") basket (Entity "feature" "ball basket" #("basket") "A place to keep the ball still between and after turns.") paved-note (Entity "item" "paved game note" #("paved note") "ONE GENTLE ROLL, HANA STOPS.") grass-note (Entity "item" "grass game note" #("grass note") "SHORT PUSHES, AKI STOPS.") test-note (Entity "item" "ball test note" #("test note") "The two tests use the same ball and a similar gentle start.") guard (Entity "feature" "Pio's watching place" #("watching place") "Pio watches the shared route and can call STOP.")}
 :fixtures [ball paved grass start end basket paved-note grass-note test-note guard] :open-holders {paved "on" grass "on" start "on" end "on" basket "in"} :aliases {pio.id #("pio") aki.id #("aki") hana.id #("hana")} :answers {"tests" test-answer "game" game-answer "stop plan" safety-answer "where is the ball" (fn [w] (at-item w ball)) "where is the near mark" (fn [w] (at-item w start))} :village v))
(defclass PaddockRoll [story-type]
 (defn description [self item]
  (cond
   (and (= item paved-note) (in "finish-paved" self.story)) "Aki rolled once on the paved strip. Hana stopped the ball at the far mark and put it in the basket."
   (and (= item grass-note) (in "finish-grass" self.story)) "Hana made two short pushes on the grass. Aki stopped the ball at the far mark and put it in the basket."
   True (.description (super) item))))
(setv story-type PaddockRoll)
(setv entry-room road.id anchor-facts #("long-paddock" "clock-lane" "cross-piece" "paddock-lodge" "pio-kish" "aki-kish" "hana-kish"))
(setv walkthroughs {"finish-paved" #("ask pio about the game" "ask aki about the ball" "ask hana about playing" "check the play space with pio" "agree the test start with hana" "test the paved strip with aki" "test the grass patch with hana" "compare the ball tests with aki" "compare the game plans with hana" "discuss the game with pio" "choose the paved game with aki" "finish the paved game with hana") "finish-grass" #("ask pio about the game" "ask aki about the ball" "ask hana about playing" "check the play space with pio" "agree the test start with hana" "test the paved strip with aki" "test the grass patch with hana" "compare the ball tests with aki" "compare the game plans with hana" "discuss the game with pio" "choose the grass game with hana" "finish the grass game with aki")})
(setv optional-walkthroughs {"finish-grass" #("ask pio about the game" "ask pio about the street" "ask aki about the ball" "ask hana about playing" "check the play space with pio" "ask pio about the slope" "agree the test start with hana" "ask hana about the start" "test the paved strip with aki" "ask aki about the paving" "test the grass patch with hana" "ask hana about the grass" "compare the ball tests with aki" "compare the game plans with hana" "discuss the game with pio" "ask pio about stopping" "choose the grass game with hana" "finish the grass game with aki")})
(when (and (= __name__ "__main__") (in "--play" sys.argv)) (play-connected story-type))
