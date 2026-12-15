"A covered card and the hut wedge give two readers a choice of view."
(import sys)
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item play-connected])
(setv v (Village) wedge (v.fact "haw-garden-hut-outside-log-log-wedge") log (v.fact "haw-garden-hut-outside-log") hut (v.one log.id "building") road (v.one hut.id "street") jemal (v.fact "jemal-kade") kiran (v.fact "kiran-patel") meera (v.fact "meera-patel"))
(assert (= (wedge.one "owner") hut.id))
(assert (= (wedge.one "kept-at") log.id))
(assert (wedge.allowed? "shift" jemal.id))
(assert (= (get log.fields "access") "public"))
(setv entry-room road.id anchor-facts #("haw-garden-hut-outside-log-log-wedge" "haw-garden-hut-outside-log" "haw-garden-hut" "well-steps" "jemal-kade" "kiran-patel" "meera-patel"))
(setv board "reading-work-board" raised "reading-raised-position" cover "reading-card-cover" card "reading-practice-card" slot "reading-board-slot" rest "reading-wedge-rest" table "reading-side-table" place "reading-table-place" note "reading-plan-note")
(defn card-answer [w] (cond (in "finish-flat" w.story) "The practice card is at the side table, where Meera reads it with the board flat." (in "finish-raised" w.story) "The practice card is on the raised board, where Meera reads it from her place." (in "move-card" w.story) "The practice card is at the side table; the raised board has been put flat." (in "raise-board" w.story) "The card is on the raised board. Meera has yet to check the new view." (in "uncover" w.story) "The practice card is face up on the flat board; its small mark can be seen close by." True "The practice card remains under its cover; nobody has checked its mark."))
(defn wedge-answer [w] (at-item w wedge.id))
(defn view-answer [w] (cond (in "check-raised" w.story) "Meera could see the card's small mark from her place when the actual board was raised." (in "raise-board" w.story) "The board is raised on the wedge; Meera has not yet checked the view." (in "check-flat" w.story) "Meera could not make out the small mark from her place while the board lay flat." True "Meera has not yet checked the card from her place."))
(defn plan-answer [w] (cond (in "move-card" w.story) "Meera moved to the side table and the card is there; Jemal returned the wedge to the log." (in "choose-flat" w.story) "Meera chose the side table; the card and wedge still need to be moved." (in "choose-raised" w.story) "Meera chose to read from her place with the card on the raised board and the wedge under it." True "Meera has not yet chosen her reading arrangement."))
(setv story-type (connected-story "A Place to See the Mark" road.id
 "At the public Outside Log in Haw Garden Hut, Jemal has a covered practice card for Kiran and Meera. Meera wants to read a small mark without guessing. Jemal offers to try the hut's own wedge under a separate board, or move the card to a side table if she prefers a closer view. The visitors can inspect each stage and let Meera choose after her own check."
 "Show the card, compare the view from Meera's place, and carry out her chosen reading arrangement."
 {"finish-raised" #("raised-reading" "Meera reads the card on the raised board with the hut wedge underneath.") "finish-flat" #("table-reading" "Meera reads the card at the side table and the wedge returns to the log.")}
 #((Beat "ask" "ask-reading" jemal.id
 "On Well Steps, Meera tells Jemal she would like to read the mark on the practice card herself. ‘Please don't tell me what it is first,’ she says. Kiran agrees to wait. Jemal manages the public Haw Garden Hut and says they can use the Outside Log place inside. Its name refers to a place, not an invitation to move a real log."
 "Meera asked to read the card herself at the public hut." :pattern "ask ?thing about reading the card")
 (Beat "visit" "visit-log" jemal.id
 "Jemal takes the group to the public Outside Log inside the hut. He sets a small work board there with a covered practice card, and shows a separate side table. The hut's own wedge remains at its usual place at the log. Jemal may shift it, but he has not offered it for the visitor to take away. Meera chooses a place a little back from the board, where she would like to stay if she can see."
 "The covered card and board are set out at the public log." :after #("ask") :pattern "visit the log with ?thing" :reveal #(#(jemal.id log.id) #(kiran.id log.id) #(meera.id log.id) #(board log.id) #(raised log.id) #(cover board) #(card cover) #(slot board) #(rest board) #(table log.id) #(place table)))
 (Beat "uncover" "uncover-card" jemal.id
 "Jemal lifts the cover and sets the actual practice card face up in the board's slot. Kiran, standing close, sees a small round mark. Meera stays back at her chosen place and asks not to be told yet. The mark is a practice mark, not a message about anyone's work. The wedge remains at the log and the board is still flat."
 "The practice card is face up on the flat board." :after #("visit") :pattern "show the practice card with ?thing" :reveal #(#(card slot)))
 (Beat "check-flat" "check-flat" meera.id
 "Meera looks at the face-up card from her own place. ‘I can see the card, but I can't make out the little mark from here,’ she says. Kiran is near enough to see it, but keeps his promise not to tell her. Jemal asks whether changing the board's angle might give Meera a better view. She agrees to a short check, not to a permanent arrangement."
 "Meera could not make out the small mark from her place with the board flat." :after #("uncover") :pattern "check the flat view with ?thing")
 (Beat "offer" "offer-wedge" jemal.id
 "Jemal points to the hut's small wooden wedge at the log. He can shift it under this separate work board for a short viewing check. ‘I will put it back if we don't use it,’ he says. Meera asks him to keep the card in its slot so the group can compare the same mark from the same place. Kiran agrees to watch the card while Jemal moves the board."
 "Jemal offered to shift the hut wedge for a checked view." :after #("check-flat") :pattern "ask ?thing about raising the board")
 (Beat "raise-board" "raise-board" jemal.id
 "Jemal shifts the actual hut wedge from the log to the board's wedge rest and raises the near edge of the board on it. The card stays in its slot, face toward Meera. Kiran watches it settle and says it has not slipped. Meera has not yet checked whether the new angle helps her; they leave the setup still for her to look."
 "Jemal raised the board on the wedge; Meera has not yet checked the view." :after #("offer") :pattern "raise the board with ?thing" :reveal #(#(wedge.id rest) #(board raised)))
 (Beat "check-raised" "check-raised" meera.id
 "From the same place, Meera looks again. ‘Now I can see the small round mark,’ she says. Kiran says that is what he saw close to the flat board. This is a check of this card at this place, not a promise that every mark can be read from there. Jemal offers a choice: keep the board raised for reading, or set it flat and bring the card to the side table."
 "Meera saw the round mark from her place after the board was raised." :after #("raise-board") :pattern "check the raised view with ?thing")
 (Beat "choose-raised" "choose-raised" meera.id
 "Meera chooses to stay at her place and use the raised board. ‘I can see this one, and I like having room to point without someone standing in front of me,’ she says. Jemal agrees that the hut wedge can remain under this board for this reading. He keeps responsibility for the wedge and will return it when the group finishes later."
 "Meera chose the raised reading position." :after #("check-raised") :group "plan" :pattern "choose the raised board with ?thing")
 (Beat "read-raised" "read-raised" kiran.id
 "Kiran points beside the card without covering it. Meera names the round mark again from her place, and Kiran confirms that he sees the same one from nearby. The card stays in the board slot and the wedge stays at the rest under the board. Nobody claims the wedge or card has left the hut."
 "The two readers checked the same card with the board raised." :after #("choose-raised") :pattern "read at the raised board with ?thing")
 (Beat "finish-raised" "finish-raised" jemal.id
 "Jemal leaves the board raised for this reading, with the card in its slot and the hut wedge at its rest. Meera has the view she chose. Kiran says the first flat view was still a useful observation: it explained why they tried a new angle, even though the mark itself did not change."
 "The card and wedge remain in the raised reading arrangement." :after #("read-raised") :pattern "finish the raised reading with ?thing")
 (Beat "choose-flat" "choose-flat" meera.id
 "Meera chooses the side table instead. ‘The raised view worked, but I want to sit closer for the next part,’ she says. She asks Kiran to bring the card only after Jemal lowers the board. Jemal agrees to return the wedge to its place at the log. Neither person is asked to take the hut's wedge away."
 "Meera chose to read at the side table." :after #("check-raised") :group "plan" :pattern "choose the side table with ?thing")
 (Beat "move-card" "move-card" jemal.id
 "Jemal steadies the board, removes the wedge and returns it to the Outside Log. He sets the board flat. Kiran carries the same practice card from its slot to the marked side-table place, and Meera moves over to the table. The cover remains on the board; it does not hide the card in its new position."
 "The wedge is back at the log and the practice card is at the side table." :after #("choose-flat") :pattern "move the card to the table with ?thing" :reveal #(#(wedge.id log.id) #(board log.id) #(card place) #(meera.id table)))
 (Beat "read-flat" "read-flat" kiran.id
 "Kiran stands beside Meera at the table while she points to the small round mark. She reads it from close by, then says she is glad she could choose after trying the raised view. The actual card remains at the table, and the hut wedge is back at the log. Kiran does not move it again to make the flat board look like the earlier test."
 "Meera reads the card at the side table; the wedge remains at the log." :after #("move-card") :pattern "read at the side table with ?thing")
 (Beat "finish-flat" "finish-flat" jemal.id
 "Jemal leaves the card with Meera at the side table and the work board flat. The hut wedge has returned to the log. Meera says both observations can be true: the angle helped from her earlier place, and she prefers to sit closer for the next part. The group has not changed the mark to get either result."
 "The card stays at the side table and the wedge stays at the log." :after #("read-flat") :pattern "finish the table reading with ?thing")
 (Beat "detail-hut" "detail-hut" jemal.id
 "Jemal manages Haw Garden Hut, and its Outside Log is a public place inside. ‘Outside’ is part of the place's name; the work board here is a separate object, and nobody needs to move a real log. He can shift the hut's wooden wedge for the reading check. Visitors are welcome at this public place, but that does not make the hut equipment theirs to carry away."
 "Jemal explained the public place and hut equipment." :after #("visit") :pattern "ask ?thing about the hut place")
 (Beat "detail-promise" "detail-promise" kiran.id
 "Kiran says Meera wanted to see the mark for herself. He agreed not to name it while she was trying, even though he could see it close by. After Meera named it during the raised check, he could confirm that they saw the same round mark. The agreement made room for her own observation; it did not require him to pretend he could not see."
 "Kiran described the agreement about the mark." :after #("check-raised") :pattern "ask ?thing about waiting to tell")
 (Beat "detail-flat" "detail-flat" meera.id
 "Meera remembers the flat-board check from the place she chose. She could see the card but could not make out its small mark. Kiran stood closer and could see it; neither view changes the other. She asked for a new check because she wanted to read it herself rather than guess or have someone else answer for her."
 "Meera described her first view." :after #("check-flat") :pattern "ask ?thing about the flat view")
 (Beat "detail-raised" "detail-raised" meera.id
 "Meera says the raised board let her see the small round mark from the same place. She looked at this card, with this board on the hut wedge, rather than assuming a new angle would always work. She can choose to keep that arrangement for reading or move to the side table. The result is an observation, not an instruction that she must stay where she first stood."
 "Meera described the raised view." :after #("check-raised") :pattern "ask ?thing about the raised view")
 (Beat "detail-wedge" "detail-wedge" jemal.id
 "Jemal says the small wooden wedge belongs to the hut and normally stays at the Outside Log. He can shift it for this practice and remains responsible for it. It supported the work board during the raised view while the card stayed in a separate slot. The wedge is not a gift, and the visitor does not need to carry it in order to help with the reading."
 "Jemal described the wedge and its job." :after #("offer") :pattern "ask ?thing about the hut wedge")
 (Beat "detail-choice" "detail-choice" meera.id
 "Meera says she can keep the checked raised board and read from her first place, or move close to the side table with the actual card. The first uses the wedge for this reading. The second lets Jemal return it to the log and put the board flat. ‘It helped when we tried it,’ she says, ‘but I can still choose where I want to be next.’"
 "Meera compared the reading arrangements." :after #("check-raised") :pattern "ask ?thing about the reading plans")
 (Beat "detail-card" "detail-card" kiran.id
 "Kiran says the small round mark is on one practice card. It stayed in the board slot while Jemal raised the board, so Meera compared the same mark from the same place. At the side table she can move closer to that same card. A change in the view does not mean a new mark shown up."
 "Kiran described the practice card." :after #("check-raised") :pattern "ask ?thing about the practice card")
 (Beat "detail-board" "detail-board" jemal.id
 "Jemal points out the separate slot for the card and the rest where he can put the hut wedge. The slot keeps the card at the board while he changes its angle. He checked the actual setup with Kiran before Meera looked again. This is a small reading demonstration, and he does not claim that the wedge can hold every other board or object."
 "Jemal described the work board." :after #("offer") :pattern "ask ?thing about the work board")
 (Beat "detail-table" "detail-table" jemal.id
 "Jemal shows the side table at the public log. It gives Meera somewhere to come closer to the card if she prefers that to the raised board. If they choose that route, he can lower the board and return the hut wedge before moving the card. The table is a local choice in the same public place; it does not require carrying the card through a private room."
 "Jemal described the side table." :after #("check-raised") :pattern "ask ?thing about the side table")
 (Beat "detail-mark" "detail-mark" meera.id
 "Meera says it was useful to name the mark herself before hearing Kiran's answer. A round mark on a practice card is a small thing, but the group could check what she could see without guessing how her view compared with Kiran's. She asked for a closer place as an option too. Jemal says a useful test should leave a person free to change their mind."
 "Meera explained why she wanted her own observation." :after #("check-raised") :pattern "ask ?thing about naming the mark")
 ) :rooms [road.id hut.id log.id] :cast {jemal.id road.id kiran.id road.id meera.id road.id}
 :props {wedge.id log.id board None raised None cover None card None slot None rest None table None place None note None}
 :local {raised (Entity "feature" "the raised board position" #("raised position") "The position where the checked board is raised for reading.") board (Entity "feature" "the reading work board" #("work board" "board") "A separate board with a slot for a practice card and a rest for the hut wedge.") cover (Entity "feature" "the card cover" #("card cover" "cover") "A cover for the practice card.") card (Entity "feature" "the practice card" #("practice card" "card") "A practice card with a small round mark.") slot (Entity "feature" "the board card slot" #("card slot" "slot") "A place on the board for the practice card.") rest (Entity "feature" "the board wedge rest" #("wedge rest" "rest") "A place beneath the work board for the hut wedge.") table (Entity "feature" "the side table" #("side table" "table") "A table at the public Outside Log.") place (Entity "feature" "the side table place" #("table place") "The marked place on the side table for the card.") note (Entity "feature" "the reading note" #("reading note") "A note about the reading arrangement.")}
 :fixtures [wedge.id board raised cover card slot rest table place note] :open-holders {raised "on" board "on" slot "in" rest "on" table "on" place "on"} :aliases {wedge.id #("hut wedge" "wedge") jemal.id #("jemal") kiran.id #("kiran") meera.id #("meera")}
 :answers {"what is on the practice card" card-answer "where is the hut wedge" wedge-answer "what could meera see" view-answer "what did meera choose" plan-answer "where is the practice card" (fn [w] (at-item w card))} :village v))
(defclass WedgeReading [story-type]
 (defn here? [self id] (if (and (= id card) (= (.get self.positions card) cover)) False (.here? (super) id))))
(setv story-type WedgeReading)
(setv common #("ask jemal about reading the card" "visit the log with jemal" "go to haw garden hut" "go to outside log" "show the practice card with jemal" "check the flat view with meera" "ask jemal about raising the board" "raise the board with jemal" "check the raised view with meera"))
(setv walkthroughs {"finish-raised" (+ common #("choose the raised board with meera" "read at the raised board with kiran" "finish the raised reading with jemal")) "finish-flat" (+ common #("choose the side table with meera" "move the card to the table with jemal" "read at the side table with kiran" "finish the table reading with jemal"))})
(setv optional-walkthroughs {"finish-raised" (+ common #("ask jemal about the hut place" "ask kiran about waiting to tell" "ask meera about the flat view" "ask meera about the raised view" "ask jemal about the hut wedge" "ask meera about the reading plans" "ask kiran about the practice card" "ask jemal about the work board" "ask jemal about the side table" "ask meera about naming the mark" "choose the raised board with meera" "read at the raised board with kiran" "finish the raised reading with jemal"))})
(when (and (= __name__ "__main__") (in "--play" sys.argv)) (play-connected story-type))
