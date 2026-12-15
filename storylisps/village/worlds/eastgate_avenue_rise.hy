"The Rise and the Turn"
(import sys)
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story play-connected])
(setv village (Village) avenue (village.fact "east-avenue") market (village.fact "market-walk") gravel (village.fact "gravel-cross") stone (village.fact "stone-arch") enzo (village.fact "enzo-lane") ciro (village.fact "ciro-lane") reem (village.fact "reem-moss") board "avenue-rise-board" slope "avenue-rise-model" cart "avenue-rise-cart" stop "avenue-rise-stop" card-top "avenue-top-card" card-bottom "avenue-bottom-card" top "avenue-model-top" spare "ciro-lift-up-stop")
(assert (= "paved" (get avenue.fields "surface")))
(assert (= "rise" (avenue.attribute "slope" "baseline")))
(assert (in market.id (avenue.targets "joins")))
(assert (in gravel.id (avenue.targets "joins")))
(assert (in stone.id (avenue.targets "joins")))
(assert (= enzo.id (ciro.one "parent")))
(assert (in reem.id (enzo.targets "neighbor")))
(defn result-answer [w] (cond (in "finish-top" w.story) "Ciro marked the top of the rise as the place to stop and check the cart." (in "finish-bottom" w.story) "Ciro marked the bottom of the rise as the place to stop and check the cart." True "The group has not chosen a stopping place."))
(defn test-answer [w] (cond (in "test-rise" w.story) "On the model rise the cart rolled toward the lower end when released; the stop held it there." True "The model cart has not yet been tested on the rise."))
(defn road-answer [w] "East Avenue is paved and rises; it joins Market Walk, Gravel Cross, and Stone Arch.")
(setv story-type (connected-story "The Rise and the Turn" avenue.id
 "On East Avenue, Ciro is making a small guide for someone moving an empty cart along the rise. Enzo brings a model cart and a short sloping board so they can try a stopping plan without releasing a cart on the street. Reem asks where the guide will tell a person to stop and check before turning."
 "Test the model on a rise and choose a stopping place for the guide."
 {"finish-top" #("finish-top" "The guide marks a check at the top of the rise.") "finish-bottom" #("finish-bottom" "The guide marks a check at the bottom of the rise.")}
 #(
 (Beat "ask-enzo" "ask-enzo" enzo.id
 "Enzo sets a short board at a slope on a table beside East Avenue. ‘The street rises,’ he says. ‘We can use this model to see what an empty cart does when nobody holds it. The table keeps the test off the public path.’ Ciro wants to make a guide for stopping before a turn. Reem asks that the guide name a place as well as the direction, so a reader knows when to check the cart."
 "Enzo offers an off-street model test of a cart on a rise." :pattern "ask ?thing about the rise")
 (Beat "ask-ciro" "ask-ciro" ciro.id
 "Ciro shows the guide board with an arrow up the rise and another down it. ‘I have not marked a stopping place yet,’ he says. ‘A person could check before going down or after reaching the bottom, but those are different moments.’ Enzo says the model can show why a hand or a stop matters on the slope. Reem asks Ciro to include the limit: the model is not a test of a loaded cart."
 "Ciro will mark one stopping place and state that the model uses an empty cart." :pattern "ask ?thing about the guide" :after #("ask-enzo"))
 (Beat "test-rise" "test-rise" ciro.id
 "Enzo puts the small empty cart at the high end of the model board, with a stop at the bottom. Ciro predicts it will move toward the lower end. Enzo releases it; the cart rolls down and rests against the stop. Ciro points to the direction it moved and puts a hand on it before the stop is removed. No cart was released on East Avenue. Reem says the test shows this model rolling, not how every cart will behave."
 "The model cart rolled toward the low end and stopped against the stop." :pattern "test the rise with ?thing" :after #("ask-ciro") :reveal #(#(cart stop)))
 (Beat "ask-reem" "ask-reem" reem.id
 "Reem asks where a reader should stop to check before turning. At the top, the person can hold the cart and check before starting down. At the bottom, they can finish going down, secure the cart, and check before turning there. Ciro says neither place should be described merely as ‘the end,’ because the rise has two ends. Enzo offers to mark the chosen place clearly on the guide."
 "Reem compares a check before going down with a check after reaching the bottom." :pattern "ask ?thing about stopping" :after #("test-rise"))
 (Beat "choose-top" "choose-top" ciro.id
 "Ciro chooses the top as the check place. He puts a card at the high end of the guide: hold the cart and check before going down. Reem asks him to add that the card does not tell a person to let go on the slope. Enzo agrees and keeps a hand on the model while Ciro moves the stop. The bottom remains unmarked on this version of the guide."
 "Ciro marks a held-cart check at the top before going down." :pattern "choose the top with ?thing" :after #("ask-reem") :group "choice" :reveal #(#(card-top board)))
 (Beat "choose-bottom" "choose-bottom" ciro.id
 "Ciro chooses the bottom as the check place. He puts a card at the low end of the guide: reach the bottom, hold the cart, then check before turning. Reem asks him to add that the person should keep control while going down rather than depend on the model stop. Enzo agrees and keeps a hand on the model while Ciro moves the stop. The top remains unmarked on this version of the guide."
 "Ciro marks a held-cart check at the bottom after going down." :pattern "choose the bottom with ?thing" :after #("ask-reem") :group "choice" :reveal #(#(card-bottom board)))
 (Beat "try-top" "try-top" enzo.id
 "Enzo puts the model cart at the high end and holds it while Ciro reads the top card. Ciro checks the cart before Enzo guides it down to the stop. Reem points out that the check happened before the model moved; they did not let it roll unattended this time. The cart rests at the low end after the demonstration, and the card remains at the top of the guide."
 "Ciro checked at the top before Enzo guided the cart down." :pattern "try the top plan with ?thing" :after #("choose-top") :reveal #(#(cart stop)))
 (Beat "try-bottom" "try-bottom" enzo.id
 "Enzo puts the model cart at the high end and guides it down to the stop while holding it. Ciro reads the bottom card and checks the cart there before turning the model. Reem points out that the check came after the movement. The cart rests at the low end after the demonstration, and the card remains at the bottom of the guide."
 "Enzo guided the cart down and Ciro checked it at the bottom before turning." :pattern "try the bottom plan with ?thing" :after #("choose-bottom") :reveal #(#(cart stop)))
 (Beat "finish-top" "finish-top" reem.id
 "Reem reads the top card and points to the high end before tracing the arrow down. Ciro asks her to say when the check happens. ‘Before going down, while the cart is held,’ she replies. Enzo returns the model cart to the table. The card remains at the top of the guide, and Ciro can show a future reader which end he meant without releasing a real cart."
 "The guide marks the top check before going down; the model cart is put away." :pattern "finish the top guide with ?thing" :after #("try-top") :group "ending" :reveal #(#(cart board)))
 (Beat "finish-bottom" "finish-bottom" reem.id
 "Reem reads the bottom card and traces the arrow down before pointing to the low end. Ciro asks her to say when the check happens. ‘After reaching the bottom, while the cart is held,’ she replies. Enzo returns the model cart to the table. The card remains at the bottom of the guide, and Ciro can show a future reader which end he meant without releasing a real cart."
 "The guide marks the bottom check after going down; the model cart is put away." :pattern "finish the bottom guide with ?thing" :after #("try-bottom") :group "ending" :reveal #(#(cart board)))
 (Beat "ask-road" "ask-road" reem.id
 "Reem points along East Avenue. It joins Market Walk, Gravel Cross, and Stone Arch, so a guide that names only ‘the turn’ could leave a reader wondering which turn is meant. Today's model is about a stopping place on the rise; a real trip still needs its own destination and route. Ciro agrees not to draw an arrow that pretends every one of the joining roads is the same turn."
 "The guide addresses the rise; a real trip still needs a named destination." :pattern "ask ?thing about the roads" :after #("ask-enzo"))
 (Beat "ask-model" "ask-model" enzo.id
 "Enzo shows the empty model cart and the stop at the low end of the board. He keeps the table clear of the public path. The stop will catch the model if it rolls; a person should not assume a real street has the same stop. Ciro asks to predict the direction before the test. Enzo agrees and puts the cart at the high end while keeping a hand on it."
 "The model has a stop; the real street should not be assumed to have one." :pattern "ask ?thing about the model" :after #("ask-ciro"))
 (Beat "ask-release" "ask-release" ciro.id
 "Ciro points from the high end to the low end. ‘The cart moved down when Enzo let go,’ he says. Reem asks whether that means a person should let go of a real cart to check it. Ciro says no: the model had a stop and an empty load, and the whole test was on a table. He writes that a person should hold the cart at either chosen check place."
 "The model's movement does not make releasing a real cart part of the plan." :pattern "ask ?thing about letting go" :after #("test-rise"))
 (Beat "ask-prediction" "ask-prediction" ciro.id
 "Ciro points toward the lower end before Enzo releases the model. He predicts the cart will roll down the slope. Reem asks what result would change his mind. ‘If it stayed where it was, or went toward the high end, my prediction would be wrong,’ he says. Enzo keeps a hand on the cart until the group is ready and the stop is in place. They will report the movement they actually see."
 "Ciro predicts movement toward the low end and names observations that would disagree." :pattern "ask ?thing about the prediction" :after #("ask-ciro"))
 (Beat "ask-stop" "ask-stop" enzo.id
 "Enzo shows how the model stop catches the little cart at the low end. It belongs to the test board and is not a part of East Avenue. He asks Ciro to put a hand on the cart before removing it, so the model stays controlled when the stop moves. Ciro practices the sequence without releasing it. Reem says this is different from promising that a real cart has a stop at the bottom."
 "The model stop catches the cart, and Ciro holds it before moving the stop." :pattern "ask ?thing about the stop" :after #("ask-ciro"))
 (Beat "ask-high" "ask-high" reem.id
 "Reem follows the model from its high end down to the low end. A check at the high end gives a person a moment to look at the cart before starting down. She asks whether that also checks what happened during the trip. Ciro says no; the person would need to pay attention during the movement too. The top card can say when the check happens without claiming it covers every later event."
 "A top check comes before movement and does not report what happens afterward." :pattern "ask ?thing about the top" :after #("ask-reem"))
 (Beat "ask-low" "ask-low" ciro.id
 "Ciro traces the movement to the low end. A bottom check happens after the cart has reached it and before the turn. Reem asks what happens on the way down. Ciro says the person keeps control; the check at the bottom does not replace that. Enzo agrees that a single card can describe a useful moment without becoming a complete plan for every cart and route."
 "A bottom check comes after movement and does not replace control during it." :pattern "ask ?thing about the bottom" :after #("ask-reem"))
 (Beat "ask-sign" "ask-sign" enzo.id
 "Enzo asks Ciro how the card can be read from the other side of the table. Ciro turns the guide around; left and right have changed from his view, but the model still has a high end and a low end. He writes those words beside the ends. Reem says the chosen card should also name whether the movement has already happened. Enzo agrees to test that wording by asking her to read it back."
 "High and low remain clear when the guide is turned around." :pattern "ask ?thing about the card words" :after #("ask-reem"))
 (Beat "ask-load" "ask-load" enzo.id
 "Ciro asks how the model would behave with a load. Enzo says they have not tested one and should not guess from the empty model. A real cart may have a different weight, wheels, or load. Reem asks him to leave that limit on the guide. Ciro writes ‘empty model’ beside the test and keeps it separate from the instruction to hold and check a real cart."
 "The test used an empty model and does not establish how a loaded cart behaves." :pattern "ask ?thing about a load" :after #("test-rise"))
 (Beat "offer-stop" "offer-stop" ciro.id
 "Ciro sets a separate small wooden lift-up stop at a mark on the high end of the model board. He puts the cart against it, lifts the stop, then catches the cart at the bottom. He returns the cart to the same mark and repeats: the stop gives it the same start before he lifts it again. ‘You may take this spare for another toy,’ he says. ‘Test it with that toy and surface first.’ Reem points toward Stone Arch and Rose Bend, where Arno might try a rolling game. Ciro hands you the spare; the model's lower stop stays here."
 "Ciro tested a separate lift-up stop for two starts and offers it for a new trial." :pattern "ask ?thing for the lift up stop" :after #("test-rise") :reveal #(#(spare "pack")))
 (Beat "ask-turn" "ask-turn" enzo.id
 "Enzo asks Ciro to point to each end of the model without saying left or right. Ciro names the high end and the low end. Reem says those words remain useful even if a reader faces the other way. They agree to place the chosen card at the matching end of the drawing and say whether the check comes before or after going down. The turn itself will still need a destination in a real plan."
 "The guide will name the high or low end and when the check happens." :pattern "ask ?thing about the turn" :after #("ask-reem")))
 :rooms [avenue.id] :cast {enzo.id avenue.id ciro.id avenue.id reem.id avenue.id} :props {board avenue.id slope board cart board stop slope card-top None card-bottom None top slope spare None}
 :local {spare (Entity "item" "Ciro's lift-up stop" #("lift up stop") "A small wooden stop Ciro tested for starting a model cart at the same place, then offered for another toy trial.") top (Entity "feature" "model top" #("top") "The high end of the model rise.") board (Entity "feature" "guide board" #("board") "Ciro's drawing of the rise and its two ends.") slope (Entity "feature" "model rise" #("model rise") "A short sloping board on a table beside the path.") cart (Entity "item" "model cart" #("cart") "An empty model cart for the slope test.") stop (Entity "feature" "model stop" #("stop") "A stop at the low end of the model rise.") card-top (Entity "item" "top check card" #("card") "Hold the cart and check at the top before going down.") card-bottom (Entity "item" "bottom check card" #("card") "Keep control down the rise; hold the cart and check at the bottom before turning.")}
 :fixtures [board slope cart stop card-top card-bottom] :open-holders {board "on" slope "on" stop "on" top "on"} :aliases {enzo.id #("enzo") ciro.id #("ciro") reem.id #("reem")}
 :answers {"result" result-answer "test" test-answer "road" road-answer} :village village))
(setv entry-room avenue.id anchor-facts #("east-avenue" "market-walk" "gravel-cross" "stone-arch" "enzo-lane" "ciro-lane" "reem-moss") walkthroughs {"finish-top" #("ask enzo about the rise" "ask ciro about the guide" "test the rise with ciro" "ask reem about stopping" "choose the top with ciro" "try the top plan with enzo" "finish the top guide with reem") "finish-bottom" #("ask enzo about the rise" "ask ciro about the guide" "test the rise with ciro" "ask reem about stopping" "choose the bottom with ciro" "try the bottom plan with enzo" "finish the bottom guide with reem")})
(setv optional-walkthroughs {"finish-bottom" #("ask enzo about the rise" "ask reem about the roads" "ask ciro about the guide" "ask enzo about the model" "ask ciro about the prediction" "ask enzo about the stop" "test the rise with ciro" "ask ciro about letting go" "ask enzo about a load" "ask ciro for the lift up stop" "ask reem about stopping" "ask enzo about the turn" "ask reem about the top" "ask ciro about the bottom" "ask enzo about the card words" "choose the bottom with ciro" "try the bottom plan with enzo" "finish the bottom guide with reem")})
(when (and (= __name__ "__main__") (in "--play" sys.argv)) (play-connected story-type))
