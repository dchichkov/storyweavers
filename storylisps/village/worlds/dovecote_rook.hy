"One Toy at the Bench"
(import sys)
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story play-connected])

(setv village (Village)
      rook (village.fact "dovecote-rook") lead (village.fact "dovecote-rook-lead")
      em (village.one rook.id "owner") home (village.one rook.id "home") ivo (village.fact "ivo-daw")
      spinney (village.one home.id "street") row (village.fact "pear-tree-row"))
(assert (= "dog" (get rook.fields "species")))
(assert (= em.id (lead.one "owner")))
(assert (= rook.id (lead.one "used-with")))
(assert (= (village.initial-placement lead.id) #(home.id "hook")))
(assert (lead.allowed? "shift" em.id))
(assert (not (lead.allowed? "take" ivo.id)))
(assert (= em.id (ivo.one "parent")))
(assert (in row.id (spinney.targets "joins")))
(defn game-answer [w]
  (cond (in "finish-seen" w.story) "Rook approached the visible toy after a pause for a passer." (in "finish-hidden" w.story) "Rook found the toy behind the bench after a short search." (in "choose-seen" w.story) "Ivo placed the toy where Rook can see it." (in "choose-hidden" w.story) "Ivo placed the toy behind the near end of the bench." True "The finding game has not been chosen."))
(defn lead-answer [w]
  (cond (in "ask-em" w.story) "Em holds Rook’s familiar lead and gives the wait cue." True "Em has the lead."))
(defn path-answer [w]
  (cond (in "ask-passer" w.story) "Anyone can call path; the group pauses and leaves the toy in place." True "The group has not practiced the path signal."))
(defn end-answer [w]
  (cond (in "ask-end" w.story) "Ivo will ask for the toy back; Em will gather the lead after one turn." True "The end of the game has not been agreed."))

(setv story-type
 (connected-story "One Toy at the Bench" spinney.id
 "On Church Spinney, Em has Rook on his familiar lead and Ivo has a soft toy. They want to play one finding game beside a bench without blocking the public path. Ivo must decide whether Rook will see the toy from the start or search for it behind the near end."
 "Check the space and help the family choose and finish one finding game."
 {"finish-seen" #("finish-seen" "Rook approaches a visible toy, with a pause for a passer.") "finish-hidden" #("finish-hidden" "Rook finds the toy in a short search while Ivo waits.")}
 #(
  (Beat "ask-em" "ask-em" em.id
   "Em has brought Rook to Church Spinney on his familiar lead. Ivo has a small soft toy and wants to play a finding game. ‘Rook knows wait,’ Em says. ‘I'll hold his lead and give the cue. You two can decide what he is looking for and where the game ends, but don't make him stay while you walk out of sight.’ You ask if the game can happen on the public path. Em points to a wide place beside it where passers can still get through."
   "Em will hold Rook’s lead and give the familiar wait cue during the game." :pattern "ask ?thing about the game")
  (Beat "ask-ivo" "ask-ivo" ivo.id
   "Ivo shows you the toy. ‘I could put it where Rook can see it, or set it behind the low bench so he follows the smell around the side,’ he says. ‘If I keep moving it while he looks, he won't know what he is finding.’ Em agrees that the toy will stay in one place during a turn. Rook watches Ivo's hand. You can choose the visible game or the short search after checking the space."
   "Ivo offers a visible toy or a short search behind the bench, with the toy staying still." :pattern "ask ?thing about hiding the toy" :after #("ask-em"))
  (Beat "check-space" "check-space" em.id
   "Em walks the short line from the starting place to the bench with Rook beside them. The lead belongs to Em, who keeps it in hand. A person can pass on the other side of the path; the game stays at the edge. Ivo puts the toy on the bench for a moment, then takes it back. ‘He can see it there,’ he says. Behind the near end is a second place within the lead's reach. Em confirms that either game can be stopped if a passer needs the space."
   "Em checked two reachable toy places and kept the public path open." :pattern "check the game space with ?thing" :after #("ask-ivo"))
  (Beat "ask-cue" "ask-cue" em.id
   "You ask how the group will know when Rook has been released. Em says they will use the same word they use at home and make sure Ivo is back beside them first. Ivo practices returning from the bench and stopping at the starting place. ‘I used to call as I walked back,’ he says. ‘Then Rook had two voices to listen to.’ He tries again in silence. Em gives the release only after Ivo is standing beside them. The practice makes the order visible to everyone."
   "Ivo practiced returning before Em gave the release cue." :pattern "ask ?thing about releasing rook" :after #("check-space"))
  (Beat "ask-bench" "ask-bench" ivo.id
   "Ivo shows you the near end of the bench and the place where the toy would sit behind it. He can place it without going behind the far end or leaving Rook's sight for long. You walk the distance with him and count the steps back. ‘If I forget where I put it, I should tell Em instead of moving it again,’ he says. You agree that the game should have one known location, even when Rook needs time to find it."
   "Ivo checked a single hiding place at the near end of the bench." :pattern "ask ?thing to show the hiding place" :after #("check-space"))
  (Beat "ask-repeat" "ask-repeat" em.id
   "You ask whether the family will make the next search harder if Rook finds the toy quickly. Em says they might repeat the same place, choose the visible game, or stop. ‘Finding it once is not a promise to find a harder one next time.’ Ivo says he likes seeing Rook come back to the toy, even if he knows where it is. They agree that the next choice should depend on how the game goes, not on a rule that every turn must be harder."
   "Em and Ivo may repeat the same game or stop rather than making every turn harder." :pattern "ask ?thing about another turn" :after #("check-space"))
  (Beat "ask-toy" "ask-toy" ivo.id
   "Ivo lets you look at the soft toy while he holds it. It is small enough to set beside the bench and large enough for Rook to pick up. You ask whether Ivo will throw it to make the game exciting. ‘Not across the path,’ he says. ‘I want to see him find a thing that stays where I put it.’ He puts it beside his knee until the players have chosen a game. The toy has one job today, and its place will not change during the turn."
   "Ivo kept the toy still for the planned finding game instead of throwing it across the path." :pattern "ask ?thing about the toy" :after #("ask-ivo"))
  (Beat "ask-ready" "ask-ready" em.id
   "You ask what happens if Rook does not seem ready when Ivo comes back. Em says they can wait, shorten the game, or put the toy away. They demonstrate by leaving the lead loose and asking Ivo to pick up the toy without beginning a turn. Rook watches them both. ‘The choice we make now is an offer,’ Em says. ‘We still pay attention when the turn is about to begin.’ Ivo agrees that the toy can go home unused if that is what the moment needs."
   "Em can pause or end the game even after the group has chosen a toy position." :pattern "ask ?thing about being ready" :after #("check-space"))
  (Beat "choose-seen" "choose-seen" ivo.id
   "You ask Ivo to begin with the toy in sight. Em gives Rook the familiar wait cue while Ivo puts the toy on the near end of the bench. Rook can see it from beside Em. Ivo returns to the starting place before Em releases him. This choice makes the first task a visible approach; the toy will not be hidden in this turn. The players can watch whether Rook waits for the release without changing two things at once."
   "Ivo placed the visible toy and returned before Em released Rook." :pattern "choose the visible toy with ?thing" :after #("check-space") :group "game")
  (Beat "choose-hidden" "choose-hidden" ivo.id
   "You ask Ivo to put the toy just behind the near end of the bench. Em gives Rook the wait cue and keeps the lead loose while Ivo places it, then Ivo comes straight back into view. The hiding place is within the checked space and the toy remains still. This choice makes the first task a short search around the bench, rather than a visible approach from the start. Em waits until Ivo is back before releasing Rook."
   "Ivo placed the toy behind the bench and returned before Em released Rook." :pattern "choose the hidden toy with ?thing" :after #("check-space") :group "game")
  (Beat "try-seen" "try-seen" em.id
   "Em releases Rook. He goes toward the toy he can see, then stops when a passer comes along the path. Em calls him back beside them and waits for the passer to clear. Ivo leaves the toy where it is. When the space is free, Em offers the same turn again, and Rook reaches the bench. Ivo gives him the toy there. The interruption did not become a reason to move the target or hurry him across the path."
   "Rook approached the visible toy after the group paused for a passer." :pattern "try the visible turn with ?thing" :after #("choose-seen"))
  (Beat "try-hidden" "try-hidden" em.id
   "Em releases Rook, who goes to the near end of the bench and sniffs along its side. He passes the toy once, turns, and finds it on the way back. Ivo stays where he is instead of calling from behind the bench. Em follows at Rook's pace without letting the lead pull around the leg of the bench. Ivo offers the toy when Rook reaches it. The search took longer than a direct approach, and the players gave him that time."
   "Rook found the stationary toy after a short search around the bench." :pattern "try the search with ?thing" :after #("choose-hidden"))
  (Beat "finish-seen" "finish-seen" ivo.id
   "Ivo puts the toy away and tells Em what he saw: Rook waited, paused for the passer, then went to the visible toy. Em says the family can use that start again when people are moving along the path. Ivo asks before taking the toy back, and Rook lets it go for the end of the game. Em gathers the lead. The visible turn gave the group a clear way to practice stopping and starting around another person's passage."
   "The visible game ended with a pause for a passer and a clear starting point for next time." :pattern "finish the visible game with ?thing" :after #("try-seen") :group "ending")
  (Beat "finish-hidden" "finish-hidden" ivo.id
   "Ivo puts the toy away and tells Em that Rook passed it once and found it on the way back. ‘I wanted to point, but he was still looking,’ Ivo says. Em thanks him for waiting. They agree that another search can use the same near end of the bench, with the toy left in one place and Em holding the lead. Ivo takes the toy only after the game is over. The family has a small search they can repeat without making the hiding place harder each time."
   "The search ended with Ivo waiting while Rook found the toy and the family saving the same hiding place." :pattern "finish the search game with ?thing" :after #("try-hidden") :group "ending")
  (Beat "ask-lead" "ask-lead" em.id
   "You ask whether you may hold the lead for the game. Em says they will keep it: it belongs to them, and Rook knows their voice and handling. ‘You can watch the path and tell us if someone needs through,’ they say. You step to the side and agree. Em checks the familiar lead without offering it as a prop. The game is a shared activity, but responsibility for Rook stays with the person who brought him."
   "Em kept the lead and accepted help watching the public path." :pattern "ask ?thing about the lead" :after #("ask-em"))
  (Beat "ask-wait" "ask-wait" em.id
   "Em explains the wait cue before the toy is placed. ‘I say it once, let Ivo put the toy down, and release Rook when Ivo is back. It doesn't mean I can leave him waiting for as long as I like.’ Ivo practices walking only as far as the bench and back. Rook can still see the people he knows. You repeat the order: cue, place, return, release. Em says the order gives everyone a clear part in the turn."
   "Em explained the order of the familiar wait cue and release." :pattern "ask ?thing about the wait cue" :after #("ask-ivo"))
  (Beat "ask-move" "ask-move" ivo.id
   "You ask what happens if Rook looks in the wrong place. Ivo starts to point, then stops. ‘I should leave the toy and let him look,’ he says. Em adds that they can end the game or help if Rook needs it, but changing the hiding place midway would make the search confusing. Ivo practices keeping his hands beside him while you walk to the wrong end of the bench and back. He waits until you find the toy before speaking."
   "Ivo practiced leaving the toy still while a search was in progress." :pattern "ask ?thing what happens if rook looks elsewhere" :after #("ask-ivo"))
  (Beat "ask-passer" "ask-passer" em.id
   "You ask who will notice someone approaching. Em says any person in the group can call ‘path’ and the game will pause. Ivo tries the word while you walk past. Em brings Rook beside them and waits; Ivo does not move the toy. When you have gone by, Em asks whether everyone is ready before releasing Rook again. They practice the whole pause without treating the passer as an interruption to be rushed away."
   "The group practiced pausing on the word path and leaving the toy in place." :pattern "ask ?thing about passers" :after #("check-space"))
  (Beat "ask-scent" "ask-scent" ivo.id
   "Ivo asks why Rook might pass the toy and come back. Em says a smell does not draw a line on the pavement for people to see. ‘We can watch where he looks, but we don't need to decide exactly what he smells.’ You put the toy behind the bench and stand where Rook will begin. From there you cannot see it, though you know where it is. Ivo retrieves the toy before the choice so neither game has begun accidentally."
   "Em cautioned that the group can observe the search without claiming to know exactly what Rook smells." :pattern "ask ?thing about finding the toy" :after #("check-space"))
  (Beat "ask-end" "ask-end" em.id
   "You ask how they will end the game. Em says Ivo should ask for the toy back and wait for Rook to let it go, rather than pulling it from his mouth. Ivo practices the request before the toy is offered. Em will gather the lead and check the path for the walk home. They agree that one good turn is enough; repeating it is a separate choice, not something Rook owes them after finding the toy."
   "Em and Ivo agreed on a calm return of the toy and an end after one turn." :pattern "ask ?thing how the game ends" :after #("check-space")))
 :rooms [spinney.id row.id]
 :cast {em.id spinney.id ivo.id spinney.id rook.id spinney.id}
 :props {lead.id em.id}
 :local {}
 :fixtures [lead.id]
 :aliases {em.id #("em") ivo.id #("ivo") rook.id #("rook")}
 :answers {"game" game-answer "lead" lead-answer "path" path-answer "end" end-answer}
 :village village))
(setv entry-room spinney.id anchor-facts #("dovecote-rook" "dovecote-rook-lead" "dovecote-23-church-spinney" "em-daw" "ivo-daw" "church-spinney" "pear-tree-row")
 walkthroughs {"finish-seen" #("ask em about the game" "ask ivo about hiding the toy" "check the game space with em" "choose the visible toy with ivo" "try the visible turn with em" "finish the visible game with ivo") "finish-hidden" #("ask em about the game" "ask ivo about hiding the toy" "check the game space with em" "choose the hidden toy with ivo" "try the search with em" "finish the search game with ivo")})
(setv optional-walkthroughs {"finish-hidden" #("ask em about the game" "ask em about the lead" "ask ivo about hiding the toy" "ask em about the wait cue" "ask ivo about the toy" "ask ivo what happens if rook looks elsewhere" "check the game space with em" "ask em about passers" "ask ivo about finding the toy" "ask em how the game ends" "ask em about releasing rook" "ask ivo to show the hiding place" "ask em about another turn" "ask em about being ready" "choose the hidden toy with ivo" "try the search with em" "finish the search game with ivo")})
(when (and (= __name__ "__main__") (in "--play" sys.argv)) (play-connected story-type))
