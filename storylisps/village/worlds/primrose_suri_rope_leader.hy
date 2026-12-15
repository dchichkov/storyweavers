"Suri chooses when and how the leader of a rope game changes."
(import sys)
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [at-item connected-story play-connected])
(setv v (Village) rope (v.fact "suri-noel-jump-rope") suri (v.one rope.id "owner")
 arno (v.fact "arno-noel") sacha (v.fact "sacha-noel") home (v.one suri.id "home") road (v.one home.id "street")
 meadow (v.fact "low-meadow") hall (v.fact "meadow-board-room") farah (v.one hall.id "stewards")
 table (v.fact "meadow-board-room-vote-table") table-marker (v.fact "meadow-board-room-vote-table-place-marker")
 rail (v.fact "meadow-board-room-queue-rail") clip (v.fact "meadow-board-room-queue-rail-spring-clip")
 bay (v.fact "meadow-board-room-stacking-bay") bay-marker (v.fact "meadow-board-room-stacking-bay-location-marker")
 slate (v.fact "meadow-board-room-kit-booking-slate")
 board "suri-lead-board" token "suri-lead-token" card "suri-lead-card" mat "suri-lead-mat" seat "suri-lead-seat")
(assert (= (rope.one "owner") suri.id)) (assert (rope.allowed? "lend" suri.id))
(assert (not (rope.allowed? "take" arno.id))) (assert (= (v.initial-placement rope.id) #(home.id "hook")))
(assert (= (suri.one "sibling") arno.id)) (assert (= (suri.one "parent") sacha.id))
(assert (in meadow.id (road.targets "joins"))) (assert (= (hall.one "street") meadow.id))
(assert (= (get hall.fields "access") "public")) (assert (hall.allowed? "manage" farah.id))
(for [item [table-marker clip bay-marker slate]] (assert (= (item.one "owner") hall.id))
 (assert (item.allowed? "shift" farah.id)) (assert (not (item.allowed? "take" suri.id))))

(defn lead-answer [w]
 (cond (in "suri-first" w.story) "Suri leads the first round, then hands the lead to Arno after he answers that he is ready."
       (in "arno-first" w.story) "Suri asks Arno to lead the first round, then he hands the lead back when she is ready."
       (in "watch-first" w.story) "Suri starts and stops a watched round before deciding whether to hold the rope herself."
       True "Suri and Arno have not chosen who leads the final round."))
(defn first-answer [w]
 (cond (in "choose-suri" w.story) "Suri chose to try leading the first practice herself."
       (in "choose-arno" w.story) "Suri chose to ask Arno to lead the first practice." 
       True "Suri has not chosen who leads the first practice."))
(defn ownership-answer [w]
 (if (in "ask-rope" w.story) "The rope belongs to Suri. Arno may use it for a turn only when she agrees and returns it afterward." "Suri and Arno have not yet discussed the rope's use."))
(setv story-type
 (connected-story "Suri Gives the Next Turn" road.id
  (+ "Suri brings her jump rope from " (get home.fields "address") " to play a game with Arno. He starts naming the moves before she has finished laying it down. ‘I wanted to tell you the first one,’ Suri says. Arno stops and asks if she wants to lead. She does, but she also wants him to have a turn. Sacha suggests a game with the rope lying still, so the children can decide who speaks next without swinging it in a shared room.")
  "Help Suri and Arno agree when the leader changes, while Suri keeps control of her rope."
  {"suri-first" #("suri-leads-then-hands-over" "Suri names the first move. Arno follows, then asks if he may lead. She passes the turn only after he says he is ready. Her rope stays still on the board and remains hers.")
   "arno-first" #("arno-leads-then-returns" "Suri asks Arno to begin. He names a move, waits for her to finish, and asks if she wants the lead back. Suri says yes and chooses the next move herself.")
   "watch-first" #("suri-starts-from-the-side" "Suri watches one round from the side and says when the players should begin. Arno waits for her word. She can join the next round without losing the lead she gave away for this one.")}
  #((Beat "ask-suri" "ask-about-the-game" suri.id
     "‘I put it down,’ Suri says, pointing to the rope. ‘Then Arno said all the steps.’ Arno says he thought he was helping her start. Suri wants to name the first move herself, but also wants him to have a turn later. Sacha asks how Arno will know when her turn has finished. Suri thinks and says, ‘I can tell him.’ Arno agrees to wait for her words instead of guessing."
     "Suri wants a chance to lead and a clear way to give Arno a later turn." :pattern "ask ?thing about the game")
    (Beat "ask-rope" "ask-about-the-rope" suri.id
     (+ "The " (rope.attribute "hue" "spring-morning") " jump rope belongs to Suri and came from its hook at the family home. Arno asks before touching it. Suri says he may help lay it on a separate board for this game and should give it back when she asks. Sacha repeats that permission for one game is not a change of owner. Arno leaves the rope with Suri while they choose where to play.")
     "Suri permits Arno to help with her rope for this game and retains the right to ask for it back." :after #("ask-suri") :pattern "ask ?thing about the rope")
    (Beat "ask-sacha" "ask-about-the-space" sacha.id
     (+ "Sacha points toward the public Meadow Board Room at " (get hall.fields "address") ". The family can ask Farah for a short turn there. ‘The rope can lie still on a board; nobody needs to swing it near the doorway,’ Sacha says. Arno asks if he may carry it. Suri agrees to hand him one end for the walk and asks him to return it to her at the hall. He repeats her terms before taking it.")
     "Suri agrees to let Arno help carry one end and expects it back at the hall." :after #("ask-rope") :pattern "ask ?thing about the space")
    (Beat "ask-farah" "ask-about-the-hall" farah.id
     "Farah manages the public hall and checks its booking slate on the hook. She offers a short space before the next group. The slate belongs to the hall and stays where visitors can read it. ‘Keep the entrance and the route past Queue Rail clear,’ she says. Suri asks if a still rope on a separate board is all right. Farah says yes for this short game, provided the family clears it afterward."
     "Farah permits a short still-rope game while the entrance and next booking remain clear." :after #("ask-sacha") :reveal #(#(suri.id meadow.id) #(arno.id meadow.id) #(sacha.id meadow.id) #(rope.id meadow.id)) :pattern "ask ?thing about the hall")
    (Beat "check-rail" "check-the-entrance" clip.id
     (+ "The " (clip.attribute "hue" "spring-morning") " Queue Rail spring clip belongs to the hall and stays on its shelf. Arno carries the separate board through the entrance while Suri holds her rope. A person can pass when the board stands at the side. When Arno puts it across the route, Suri asks him to move it. He does, then waits for her to say where she wants to lay the rope.")
     "The game board stays at the side, leaving the hall entrance and spring clip available." :after #("ask-farah") :reveal #(#(board rail.id) #(rope.id suri.id)) :pattern "check the entrance by ?thing")
    (Beat "check-table" "check-the-table" table-marker.id
     "The vote table's place marker belongs to the hall and stays on its shelf. Farah points to a side surface for the separate board. Suri lays her rope in a short line on it; no one swings it. Arno can point to either end without reaching over her. Sacha asks whether a visitor can still use the table. Farah leaves an open section and says she will check again before the next booking."
     "A side surface lets both children point to the still rope without taking the whole table." :after #("check-rail") :reveal #(#(board table.id) #(rope.id table.id) #(suri.id table.id) #(arno.id table.id) #(sacha.id table.id)) :pattern "check the table by ?thing")
    (Beat "ask-arno" "ask-about-leading" arno.id
     "Arno says leading can mean naming one move, not deciding everything for both players. Suri touches one end of the rope. ‘Can I say stop too?’ she asks. ‘Yes,’ Arno says. ‘If you say stop, I put my hand down and wait.’ Sacha asks him to repeat that without moving the rope. He says it again and waits for Suri's nod. They are ready to choose who leads the first practice."
     "Arno agrees that Suri can stop the game and that a leader names one move at a time." :after #("check-table") :pattern "ask ?thing about leading")
    (Beat "choose-suri" "choose-suri-first" suri.id
     "Suri chooses to lead the first practice. She points to one end of the still rope and says, ‘Here, then there.’ Arno waits until she finishes before following with a finger. He asks if that was the whole move. Suri nods. They set aside the Arno-first practice for this round and will test how she gives him the next turn afterward."
     "Suri chooses to lead the first practice herself." :after #("ask-arno") :group "first-leader" :pattern "choose suri first with ?thing")
    (Beat "choose-arno" "choose-arno-first" suri.id
     "Suri asks Arno to lead the first practice. ‘One move,’ she says. He points from the near end of the still rope to the middle, then stops. Suri follows with a finger and tells him she is done. Arno waits for her to decide whether he gets another move. They set aside the Suri-first practice for this round and will test how he returns the lead afterward."
     "Suri chooses Arno to lead the first practice, with one move at a time." :after #("ask-arno") :group "first-leader" :pattern "choose arno first with ?thing")
    (Beat "suri-practice" "practice-suris-lead" suri.id
     "Suri points to the rope's near end, then to the far end. Arno follows without moving the rope. She says, ‘Your turn,’ and waits. Arno asks, ‘May I lead?’ Suri says yes and he names one move. When she says stop, he puts his hand down. Suri then asks for the rope back and he returns it. She lets him help lay it down again for the next test."
     "Suri leads a move, offers the lead, and can stop and ask for her rope back." :after #("choose-suri") :pattern "practice suris lead with ?thing")
    (Beat "arno-practice" "practice-arnos-lead" arno.id
     "Arno names a move from the rope's middle to its near end. Suri follows, then says she is done. He asks whether she wants to lead now instead of naming another move. She says yes and points to the far end. Arno follows, then returns the rope when she asks for it. Suri lets him help put it back on the board; the handoff of a turn did not give him ownership of her rope."
     "Arno gives the lead back when Suri asks and returns her rope on request." :after #("choose-arno") :pattern "practice arnos lead with ?thing")
    (Beat "compare-leads" "compare-the-turns" sacha.id
     "Sacha asks what changes when the leader changes. Arno says the new leader names the next move; Suri says the other person waits and may say stop. They agree that giving someone the lead for one round does not give away the rope. Sacha asks them to practice a fresh question and answer each time, rather than assume that a yes for the first round lasts all afternoon."
     "A leader names one move; a fresh agreement is needed when the turn changes." :after #("ask-arno") :pattern "compare the turns with ?thing")
    (Beat "check-bay" "check-waiting-chair" bay-marker.id
     "The Stacking Bay marker belongs to the hall and remains on its shelf. Farah offers a chair at the side for a player who wants to watch. Suri sits and can still see both ends of the rope on the board. Arno approaches as a visitor and can pass between the chair and doorway. Sacha says a watched turn can have a beginning and end too; the person sitting may say when to start."
     "A side chair lets Suri watch and direct a turn without blocking the entrance." :after #("compare-leads") :reveal #(#(seat bay.id)) :pattern "check the waiting chair by ?thing")
    (Beat "practice-token" "practice-the-turn-token" suri.id
     "Suri makes a separate paper token for the person who is naming the next move. She offers it to Arno. He asks, ‘My turn?’ and waits for her yes before taking it. After one move he returns it to her open hand. The token is not the rope and does not decide the game on its own; it helps both remember who was asked. Suri puts the token beside the board while they choose a round."
     "A separate token helps name the leader without transferring ownership of Suri's rope." :after #("compare-leads") :reveal #(#(token table.id)) :pattern "practice the turn token with ?thing")
    (Beat "practice-stop" "practice-a-stop" arno.id
     "Arno begins a pointing move while Suri watches. She says ‘stop’ halfway through. He puts his hand down without finishing the move. Sacha asks what happens next. Suri says she can ask him to begin again, ask for her turn, or finish the game. Arno agrees that a stop is not a wrong answer. They keep the rope still and leave the table's marker visible."
     "Arno stops mid-move when Suri asks and waits for her next choice." :after #("compare-leads") :pattern "practice a stop with ?thing")
    (Beat "practice-watch" "practice-a-watched-turn" suri.id
     "From the side chair, Suri tells Arno when to begin. He points to one end, then waits while she looks. She says ‘stop,’ and he puts his hand down. When she wants another move, she says ‘again.’ Sacha asks whether the watched turn means she gave away the rope. Suri shakes her head and asks Arno to return it; he does. She keeps it beside the chair until she wants it back on the board."
     "Suri controls the start and stop of a watched round and can ask for her rope back." :after #("compare-leads" "check-bay") :pattern "practice a watched turn with ?thing")
    (Beat "discuss-leader" "discuss-the-leader" suri.id
     "Suri considers the choices. She can lead the first round and then offer Arno a turn, ask him to lead one round and return it, or start from the side while she watches. Arno says he will follow whichever she chooses and ask before another turn. Sacha reminds them that Farah's next group needs the room afterward. Suri wants to finish the game with enough time to pick up her own rope."
     "Suri chooses the first leader or a watched round, with time to clear the hall." :after #("compare-leads") :pattern "discuss the leader with ?thing")
    (Beat "suri-first" "begin-with-suri" suri.id
     "Suri puts the still rope on the board and names the first move. Arno follows, then asks if he may lead. She offers the separate token and waits for his ‘ready’ before he names a move. Suri says stop when she wants the round to end; Arno puts his hand down. He returns the rope to her after she asks, and Sacha helps clear the board before the next hall booking."
     "Suri leads first and deliberately hands the lead to Arno for one round." :after #("discuss-leader" "practice-token" "practice-stop") :group "game-result" :reveal #(#(rope.id suri.id) #(token table.id) #(suri.id table.id) #(arno.id table.id)) :pattern "begin with suri and ?thing")
    (Beat "arno-first" "begin-with-arno" suri.id
     "Suri asks Arno to lead one round. He names a move and waits for her to finish before asking whether she wants the lead back. She says yes, takes the separate token, and names the next move herself. The rope remains still on the board and returns to Suri when she asks. Farah checks that the table and passage are clear for the next group."
     "Suri asks Arno to lead first and he returns the lead when she is ready." :after #("discuss-leader" "practice-token") :group "game-result" :reveal #(#(rope.id suri.id) #(token suri.id) #(suri.id table.id) #(arno.id table.id)) :pattern "begin with arno and ?thing")
    (Beat "watch-first" "begin-from-the-chair" suri.id
     "Suri sits at the side and tells Arno when to begin a watched round. He names one pointing move, waits for her to look, and stops when she asks. Suri decides that is enough for now and asks for her rope. Arno returns it to her, and Sacha clears the separate board. The chair and route remain available for the next hall visitors."
     "Suri starts and stops a watched round, then receives her rope back." :after #("discuss-leader" "practice-watch") :group "game-result" :reveal #(#(rope.id suri.id) #(suri.id bay.id) #(arno.id table.id)) :pattern "begin from the chair with ?thing"))
  :rooms [road.id home.id meadow.id hall.id rail.id table.id bay.id] :closed [home.id]
  :cast {suri.id road.id arno.id road.id sacha.id road.id farah.id meadow.id}
  :props {rope.id road.id table-marker.id None clip.id None bay-marker.id None slate.id None board None token None card None mat None seat None}
  :local {board (Entity "feature" "the still rope board" #("board") "The rope lies still on the board during the pointing game.") token (Entity "item" "the leader token" #("token") "A separate token can show who was asked to name a move.") card (Entity "item" "the turn card" #("card") "A separate card can show when the next turn begins.") mat (Entity "feature" "the clear passage" #("passage") "The hall entrance stays open to visitors.") seat (Entity "feature" "the side chair" #("chair") "A chair lets Suri watch while keeping the entrance clear.")}
  :fixtures [rope.id table-marker.id clip.id bay-marker.id slate.id token card] :open-holders {board "on"}
  :aliases {suri.id #("suri") arno.id #("arno") sacha.id #("sacha") farah.id #("farah") rope.id #("jump rope") table-marker.id #("table marker") clip.id #("spring clip") bay-marker.id #("bay marker") slate.id #("booking slate")}
  :answers {"who leads the rope game" lead-answer "who led the first practice" first-answer "who controls the rope" ownership-answer "where is suri's jump rope" (fn [w] (at-item w rope.id)) "where is the booking slate" (fn [w] (at-item w slate.id))}
  :village v))
(defclass SuriLead [story-type]
 (defn beat-blocker [self beat]
  (or (.beat-blocker (super) beat)
   (when (and (= beat.id "compare-leads") (not (or (in "suri-practice" self.story) (in "arno-practice" self.story)))) "Choose and practice the first leader before comparing turns.")))
 (defn toward-beat [self id]
  (if (and (= id "compare-leads") (not (or (in "suri-practice" self.story) (in "arno-practice" self.story))))
   (self.toward-beat (if (in "choose-arno" self.story) "arno-practice" "suri-practice")) (.toward-beat (super) id))))
(setv story-type SuriLead entry-room road.id anchor-facts #("suri-noel-jump-rope" "suri-noel" "arno-noel" "sacha-noel" "meadow-board-room" "farah-bakr" "meadow-board-room-vote-table-place-marker" "meadow-board-room-queue-rail-spring-clip" "meadow-board-room-stacking-bay-location-marker" "meadow-board-room-kit-booking-slate"))
(setv walkthroughs {"suri-first" #("Ask Suri Noel about the game." "Ask Suri Noel about the rope." "Ask Sacha Noel about the space." "Go to Low Meadow." "Ask Farah Bakr about the hall." "Go to Meadow Board Room." "Go to Queue Rail." "Check the entrance by Queue Rail spring clip." "Go to Meadow Board Room." "Go to Vote Table." "Check the table by Vote Table place marker." "Ask Arno Noel about leading." "Choose suri first with Suri Noel." "Practice suris lead with Suri Noel." "Compare the turns with Sacha Noel." "Discuss the leader with Suri Noel." "Practice the turn token with Suri Noel." "Practice a stop with Arno Noel." "Begin with suri and Suri Noel.")
 "arno-first" #("Ask Suri Noel about the game." "Ask Suri Noel about the rope." "Ask Sacha Noel about the space." "Go to Low Meadow." "Ask Farah Bakr about the hall." "Go to Meadow Board Room." "Go to Queue Rail." "Check the entrance by Queue Rail spring clip." "Go to Meadow Board Room." "Go to Vote Table." "Check the table by Vote Table place marker." "Ask Arno Noel about leading." "Choose suri first with Suri Noel." "Practice suris lead with Suri Noel." "Compare the turns with Sacha Noel." "Discuss the leader with Suri Noel." "Practice the turn token with Suri Noel." "Begin with arno and Suri Noel.")
 "watch-first" #("Ask Suri Noel about the game." "Ask Suri Noel about the rope." "Ask Sacha Noel about the space." "Go to Low Meadow." "Ask Farah Bakr about the hall." "Go to Meadow Board Room." "Go to Queue Rail." "Check the entrance by Queue Rail spring clip." "Go to Meadow Board Room." "Go to Vote Table." "Check the table by Vote Table place marker." "Ask Arno Noel about leading." "Choose suri first with Suri Noel." "Practice suris lead with Suri Noel." "Compare the turns with Sacha Noel." "Discuss the leader with Suri Noel." "Go to Meadow Board Room." "Go to Stacking Bay." "Check the waiting chair by Stacking Bay location marker." "Go to Meadow Board Room." "Go to Vote Table." "Practice a watched turn with Suri Noel." "Begin from the chair with Suri Noel.")})
(when (and (= __name__ "__main__") (in "--play" sys.argv)) (play-connected story-type))
