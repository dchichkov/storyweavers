"A Page Beside Pompom"
(import sys)
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.rules [RuleError])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story play-connected])
(setv v (Village) rabbit (v.fact "gorsewell-pompom") lou (v.one rabbit.id "owner") home (v.one rabbit.id "home") road (v.one home.id "street") kit (v.fact "kit-hart") basket (v.fact "gorsewell-pompom-hay-basket") pen "pompom-light-home" rest "pompom-light-rest" opening "pompom-light-opening" near "pompom-light-near" far "pompom-light-far" parked "pompom-light-screen-park" front "pompom-light-screen-front" raised "pompom-light-shade-up" lowered "pompom-light-shade-down" screen "pompom-light-screen" shade "pompom-light-window-shade" chair "pompom-light-chair" book "pompom-light-book" sun "pompom-light-lower-patch" page-light "pompom-light-page-patch")
(assert (= "rabbit" (get rabbit.fields "species")))
(assert (= lou.id (basket.one "owner")))
(assert (= rabbit.id (basket.one "used-with")))
(assert (= home.id (get (v.initial-placement basket.id) 0)))
(assert (= lou.id (kit.one "parent")))
(defn tests-answer [w] (cond (in "check-blind" w.story) "The screen shaded the resting edge while the near page stayed lit. The lower shade also shaded the edge while the page was lit at the farther place." (in "check-screen" w.story) "The screen shaded the resting edge and the near page stayed lit. The lower-shade arrangement has not yet been checked." True "The group has not yet checked the screen arrangement."))
(defn room-answer [w] (cond (= (.get w.positions sun) screen) "The lower sun patch falls on the screen rather than the resting edge; the window shade is raised." (= (.get w.positions sun) shade) "The lower sun patch falls on the lowered window shade rather than the resting edge; the screen is parked." (in "prepare" w.story) "The lower sun patch reaches the resting edge; the screen is parked and the shade is raised." True "The room setup has not yet been checked."))
(defn reading-answer [w] (cond (= (.get w.positions chair) near) "Kit's chair and book are at the near reading place." (= (.get w.positions chair) far) "Kit's chair and book are at the farther reading place." True "The reading place has not yet been set out."))
(setv story-type (connected-story "A Page Beside Pompom" road.id
 "Pompom is settled in its secure home while a lower patch of sunlight reaches the resting edge. Kit wants to read nearby. Lou can test a small screen at the near chair and a lower window shade with a farther chair, then Kit chooses an actual arrangement. Pompom need not move."
 "Check both room arrangements, keep the secure opening clear, and read at the chosen lit place."
 {"finish-screen" #("finish-screen" "The screen shades the resting edge while Kit reads at the near chair.") "finish-blind" #("finish-blind" "The lower shade stops the patch while Kit reads at the farther chair.")}
 #(
 (Beat "ask-lou" "ask-lou" lou.id
  "Lou says Pompom, their shy rabbit, is resting in its secure home inside the family house. A narrow patch of sun reaches the edge of that resting place. Kit wants to read nearby. Lou wants a shaded resting edge and a lit page without moving Pompom or blocking its way out; the group can check the actual room before deciding."
  "Lou says Pompom, their shy rabbit, is resting in its secure home inside the family house." :pattern "ask ?thing about pompoms room")
 (Beat "ask-kit" "ask-kit" kit.id
  "Kit says the near chair is a comfortable place to read, but does not know whether a screen near Pompom would cast a shadow on the page. There is also a farther chair place near the upper part of the window. Kit would like to try each arrangement instead of guessing from the doorway."
  "Kit says the near chair is a comfortable place to read, but does not know whether a screen near Pompom would cast a shadow on the page." :pattern "ask ?thing about reading" :after #("ask-lou"))
 (Beat "agree" "agree" lou.id
  "Lou offers one supervised family-home visit. Pompom can stay settled in its secure home, and nobody needs to pick it up or use the hay basket. Lou will move the small screen and the lower window shade; Kit can move the chair and their own book. They will check the resting edge and actual page in each setup."
  "Lou offers one supervised family-home visit." :pattern "agree the light checks with ?thing" :after #("ask-kit"))
 (Beat "invite" "invite" lou.id
  "Lou invites the visitor and Kit into the family home for this single supervised visit. They will keep the rabbit's opening clear, look without reaching in, and stop if Pompom chooses to move. Leaving ends this invitation; the private home does not become a public room."
  "Lou invites the visitor and Kit into the family home for this single supervised visit." :pattern "ask ?thing to invite us inside" :after #("agree") :reveal #(#(lou.id home.id) #(kit.id home.id)))
 (Beat "prepare" "prepare" lou.id
  "Inside, Lou identifies Pompom's secure home and its resting edge. A narrow lower patch of sun reaches that edge. The small screen is parked to one side and the lower window shade is raised. Kit places the chair at the near reading place and the book on it. A separate higher patch of window light reaches the farther reading place."
  "Inside, Lou identifies Pompom's secure home and its resting edge." :pattern "prepare the room light check with ?thing" :after #("invite") :reveal #(#(pen home.id) #(rest pen) #(opening pen) #(rabbit.id rest) #(near home.id) #(far home.id) #(parked home.id) #(front home.id) #(raised home.id) #(lowered home.id) #(screen parked) #(shade raised) #(chair near) #(kit.id near) #(book chair) #(sun rest) #(page-light near) #(basket.id home.id)))
 (Beat "check-rabbit" "check-rabbit" lou.id
  "From outside the secure home, Lou sees Pompom resting with room to turn and its opening clear. The lower sun patch reaches the edge of the resting place. Lou does not claim that this tells them exactly what Pompom feels. The group will avoid reaching in or making Pompom move for the light check."
  "From outside the secure home, Lou sees Pompom resting with room to turn and its opening clear." :pattern "check pompoms resting place with ?thing" :after #("prepare"))
 (Beat "check-page" "check-page" kit.id
  "Kit sits at the near place and opens the actual book on the chair. The page is in light before any screen or shade is moved. The group has not yet checked whether the planned screen blocks that page or changes the sun patch at Pompom's resting edge."
  "Kit sits at the near place and opens the actual book on the chair." :pattern "check the near reading page with ?thing" :after #("check-rabbit"))
 (Beat "test-screen" "test-screen" lou.id
  "Lou moves the small screen from its parked place between the lower sun patch and the rabbit's resting edge, without blocking the secure opening. The patch falls on the screen instead of the resting edge. Kit stays at the near chair and checks the open page: that page is still lit. Pompom stays settled and the window shade remains raised."
  "Lou moves the small screen from its parked place between the lower sun patch and the rabbit's resting edge, without blocking the secure opening." :pattern "test the small screen with ?thing" :after #("check-page") :reveal #(#(screen front) #(sun screen)))
 (Beat "check-screen" "check-screen" kit.id
  "Kit confirms that the actual screen is in the lower patch, the resting edge is shaded, and the near page is still in light. Lou points out that this is one arrangement at this moment. The group has not yet tested the alternative with the lower window shade and the farther chair."
  "Kit confirms that the actual screen is in the lower patch, the resting edge is shaded, and the near page is still in light." :pattern "check the screen and page with ?thing" :after #("test-screen"))
 (Beat "reset-screen" "reset-screen" lou.id
  "Lou returns the small screen to its parked place. The lower sun patch reaches the resting edge again while the window shade remains raised. Pompom stays in the secure home. Kit keeps the book and chair at the near place until the second setup is made."
  "Lou returns the small screen to its parked place." :pattern "put the screen aside with ?thing" :after #("check-screen") :reveal #(#(screen parked) #(sun rest)))
 (Beat "test-blind" "test-blind" lou.id
  "Lou lowers the window shade over the lower sun patch, so that patch falls on the shade rather than the resting edge. Kit moves the actual chair and book to the farther reading place, where the higher part of the window still lights the page. The screen remains parked and the secure opening remains clear."
  "Lou lowers the window shade over the lower sun patch, so that patch falls on the shade rather than the resting edge." :pattern "test the lower shade with ?thing" :after #("reset-screen") :reveal #(#(shade lowered) #(sun shade) #(chair far) #(kit.id far) #(page-light far)))
 (Beat "check-blind" "check-blind" kit.id
  "Kit checks the actual page at the farther chair: it is lit by the upper window. Lou checks the resting edge: the lower shade now stops the sun patch there. Pompom remains settled. Kit says this setup works at the farther place, while the tested screen allowed reading at the near place."
  "Kit checks the actual page at the farther chair: it is lit by the upper window." :pattern "check the shade and page with ?thing" :after #("test-blind"))
 (Beat "compare" "compare" lou.id
  "Lou compares the checks without claiming what Pompom prefers. The screen stopped the lower patch while the near page stayed lit. The lower window shade also stopped that patch, but Kit moved to the farther lit place. Both kept the secure opening clear. The second arrangement is still physically in place."
  "Lou compares the checks without claiming what Pompom prefers." :pattern "compare the two light setups with ?thing" :after #("check-blind"))
 (Beat "ask-basket" "ask-basket" lou.id
  "Lou says Pompom's hay basket belongs to them and stays at the family home. They have not offered it to the visitor, and the light check does not require moving or filling it. Pompom can remain in its secure home while the group handles the separate room objects."
  "Lou says Pompom's hay basket belongs to them and stays at the family home." :pattern "ask ?thing about the hay basket" :after #("prepare"))
 (Beat "discuss" "discuss" kit.id
  "Kit likes the near chair but can read at the farther place. Lou says the small screen can return to the tested position if Kit chooses the near chair, or the lower shade and farther chair can remain as they are. The group will check the selected setup again, rather than say a plan has been carried out when it has only been chosen."
  "Kit likes the near chair but can read at the farther place." :pattern "discuss the room choice with ?thing" :after #("compare"))
 (Beat "choose-screen" "choose-screen" kit.id
  "Kit chooses the screen and near chair. Lou agrees to raise the lower shade and set the screen in the tested place. Kit will move the actual chair and book back to the near place. The second setup remains in place until those moves happen."
  "Kit chooses the screen and near chair." :pattern "choose the screen and near chair with ?thing" :after #("discuss") :group "choice")
 (Beat "set-screen" "set-screen" lou.id
  "Lou raises the lower window shade and moves the screen back into the lower sun patch. Kit returns the chair and book to the near place. The patch falls on the screen, not the rabbit's resting edge; the near page remains in light. The secure opening stays clear and Pompom remains settled."
  "Lou raises the lower window shade and moves the screen back into the lower sun patch." :pattern "set the screen arrangement with ?thing" :after #("choose-screen") :reveal #(#(shade raised) #(screen front) #(sun screen) #(chair near) #(kit.id near) #(page-light near)))
 (Beat "finish-screen" "finish-screen" kit.id
  "Kit checks the page at the near chair and reads a short line. Lou sees the screen stopping the lower sun patch and the rabbit's resting edge shaded. The lower window shade is raised, the screen is in its tested place, and Pompom and its hay basket remain at home."
  "Kit checks the page at the near chair and reads a short line." :pattern "finish the near reading setup with ?thing" :after #("set-screen") :group "ending")
 (Beat "choose-blind" "choose-blind" kit.id
  "Kit chooses to remain at the farther chair with the lower window shade down. Lou agrees to leave the small screen parked. The objects are already in those positions from the second test, but the group will make a final check before reading."
  "Kit chooses to remain at the farther chair with the lower window shade down." :pattern "choose the shade and far chair with ?thing" :after #("discuss") :group "choice")
 (Beat "set-blind" "set-blind" lou.id
  "Lou checks the lower shade is down and still stops the lower sun patch. The screen is parked, the secure opening remains clear, and Kit's chair and book are at the farther place under the higher window light. The group has checked the actual retained arrangement without another move."
  "Lou checks the lower shade is down and still stops the lower sun patch." :pattern "check the shade arrangement with ?thing" :after #("choose-blind"))
 (Beat "finish-blind" "finish-blind" kit.id
  "Kit checks the page at the farther chair and reads a short line. Lou sees the lower shade stopping the sun patch before the rabbit's resting edge. The screen remains parked, and Pompom and its hay basket remain at the family home."
  "Kit checks the page at the farther chair and reads a short line." :pattern "finish the far reading setup with ?thing" :after #("set-blind") :group "ending")
 (Beat "ask-light" "ask-light" kit.id
  "Kit says the near page is lit before the screen is moved. The group still has to check whether it stays lit with the screen in the lower sun patch. The farther place has not yet been tested with the lower window shade."
  "Kit says the near page is lit before the screen is moved." :pattern "ask ?thing about the near page" :after #("check-page"))
 (Beat "ask-opening" "ask-opening" lou.id
  "Lou says the secure opening must remain clear, and the group need not reach inside or move Pompom. A room screen can be placed in the lower sun patch without being put against the opening. A shaded edge is an arrangement the people can observe, not a claim about the rabbit's feelings."
  "Lou says the secure opening must remain clear, and the group need not reach inside or move Pompom." :pattern "ask ?thing about the opening" :after #("check-rabbit"))
 (Beat "ask-plan" "ask-plan" kit.id
  "Kit says the screen left the near page lit, while the lower window shade worked with the chair at the farther place. The second setup is still in place. Kit has not yet chosen which arrangement to keep for reading."
  "Kit says the screen left the near page lit, while the lower window shade worked with the chair at the farther place." :pattern "ask ?thing about the two setups" :after #("discuss"))
 ) :rooms [road.id home.id] :cast {lou.id road.id kit.id road.id rabbit.id home.id}
 :props {basket.id home.id pen None rest None opening None near None far None parked None front None raised None lowered None screen None shade None chair None book None sun None page-light None}
 :local {pen (Entity "feature" "Pompom's secure home" #("secure home") "Pompom's place within the family home.") rest (Entity "feature" "the resting edge" #("resting edge") "The edge of Pompom's resting place.") opening (Entity "feature" "the secure opening" #("secure opening") "The opening the group keeps clear.") near (Entity "feature" "the near reading place" #("near place") "The near place for Kit's chair.") far (Entity "feature" "the farther reading place" #("far place") "The reading place lit by the higher window.") parked (Entity "feature" "the screen parked place" #("screen parked place") "The place for the screen when not in use.") front (Entity "feature" "the screen test place" #("screen test place") "The tested place in the lower sun patch.") raised (Entity "feature" "the raised shade place" #("raised shade place") "The upper position of the lower shade.") lowered (Entity "feature" "the lowered shade place" #("lowered shade place") "The lower position of the window shade.") screen (Entity "feature" "the small room screen" #("room screen" "screen") "A separate screen Lou can move.") shade (Entity "feature" "the lower window shade" #("window shade" "shade") "The movable shade for the lower sun patch.") chair (Entity "feature" "Kit's reading chair" #("reading chair" "chair") "Kit's movable reading chair.") book (Entity "feature" "Kit's reading book" #("reading book" "book") "The actual book Kit checks and reads.") sun (Entity "feature" "the lower sun patch" #("lower patch" "sun patch") "The small lower patch of window light.") page-light (Entity "feature" "the reading light" #("reading light") "Light at the selected reading place.")}
 :fixtures [basket.id pen rest opening near far parked front raised lowered screen shade chair book sun page-light] :open-holders {pen "in" rest "on" opening "on" near "on" far "on" parked "on" front "on" raised "on" lowered "on" screen "on" shade "on" chair "on"} :aliases {lou.id #("lou") kit.id #("kit") rabbit.id #("pompom") basket.id #("hay basket")}
 :answers {"what did the light tests show" tests-answer "where is the lower sun patch" room-answer "where is kits reading chair" reading-answer} :village v))
(defclass PompomLight [story-type]
 (defn before-travel [self room]
  (when (= room home.id)
   (when (not (in "invite" self.story)) (raise (RuleError "Lou must invite you for the supervised family visit first.")))
   (when (in home.id self.visited) (raise (RuleError "That supervised family visit has ended; the home is closed to this visitor."))))
  (.before-travel (super) room))
 (defn beat-blocker [self beat]
  (or (when (and (= beat.id "check-blind") (not (in "test-blind" self.story))) "First test the lower shade and farther chair with Lou.") (.beat-blocker (super) beat)))
 (defn play-beat [self beat]
  (cond (and (= beat.id "ask-light") (in "check-blind" self.story)) (.play-beat (super) (beat._replace :reply (tests-answer self)))
        (and (= beat.id "ask-light") (in "check-screen" self.story)) (.play-beat (super) (beat._replace :reply "Kit says the near page stayed lit in the screen test; the lower-shade arrangement has not yet been checked."))
        (and (= beat.id "ask-plan") (in "set-screen" self.story)) (.play-beat (super) (beat._replace :reply "Kit says the screen is in the lower patch and the chair and book are back at the near reading place."))
        (and (= beat.id "ask-plan") (in "set-blind" self.story)) (.play-beat (super) (beat._replace :reply "Kit says the lower shade remains down and the chair and book remain at the farther reading place."))
        (and (= beat.id "ask-plan") (in "choose-screen" self.story)) (.play-beat (super) (beat._replace :reply "Kit chose the screen and near chair; the group has not yet moved them back."))
        (and (= beat.id "ask-plan") (in "choose-blind" self.story)) (.play-beat (super) (beat._replace :reply "Kit chose to keep the lower shade and far chair; the final check remains."))
        True (.play-beat (super) beat)))
 (defn description [self item]
  (cond (= item rest) (if (= (.get self.positions sun) rest) "The lower sun patch reaches Pompom's resting edge." "The lower sun patch does not reach Pompom's resting edge in this setup.")
        (= item screen) (if (= (.get self.positions screen) front) "The small screen is in its tested place and catches the lower sun patch." "The small screen is parked to one side.")
        (= item shade) (if (= (.get self.positions shade) lowered) "The lower window shade is down and catches the lower sun patch." "The lower window shade is raised.")
        (= item chair) (reading-answer self)
        (= item book) (if (= (.get self.positions chair) (.get self.positions page-light)) "Kit's open book is on the chair, and the page is in light." "Kit's book is on the chair; the page light has not been checked here.")
        (= item opening) "The secure opening remains clear; no screen or shade has been placed across it."
        (= item sun) (room-answer self)
        True (.description (super) item))))
(setv story-type PompomLight entry-room road.id anchor-facts #("gorsewell-pompom" "gorsewell-pompom-hay-basket" "gorsewell-21-gorse-way" "gorse-way" "lou-hart" "kit-hart")
 walkthroughs {"finish-screen" #("ask lou about pompoms room" "ask kit about reading" "agree the light checks with lou" "ask lou to invite us inside" "go to 21 gorse way" "prepare the room light check with lou" "check pompoms resting place with lou" "check the near reading page with kit" "test the small screen with lou" "check the screen and page with kit" "put the screen aside with lou" "test the lower shade with lou" "check the shade and page with kit" "compare the two light setups with lou" "discuss the room choice with kit" "choose the screen and near chair with kit" "set the screen arrangement with lou" "finish the near reading setup with kit")
 "finish-blind" #("ask lou about pompoms room" "ask kit about reading" "agree the light checks with lou" "ask lou to invite us inside" "go to 21 gorse way" "prepare the room light check with lou" "check pompoms resting place with lou" "check the near reading page with kit" "test the small screen with lou" "check the screen and page with kit" "put the screen aside with lou" "test the lower shade with lou" "check the shade and page with kit" "compare the two light setups with lou" "discuss the room choice with kit" "choose the shade and far chair with kit" "check the shade arrangement with lou" "finish the far reading setup with kit")})
(setv optional-walkthroughs {"finish-screen" #("ask lou about pompoms room" "ask kit about reading" "agree the light checks with lou" "ask lou to invite us inside" "go to 21 gorse way" "prepare the room light check with lou" "ask lou about the hay basket" "check pompoms resting place with lou" "check the near reading page with kit" "ask kit about the near page" "ask lou about the opening" "test the small screen with lou" "check the screen and page with kit" "put the screen aside with lou" "test the lower shade with lou" "check the shade and page with kit" "compare the two light setups with lou" "discuss the room choice with kit" "ask kit about the two setups" "choose the screen and near chair with kit" "set the screen arrangement with lou" "finish the near reading setup with kit")})
(when (and (= __name__ "__main__") (in "--play" sys.argv)) (play-connected story-type))
