"A Door While We Wait"
(import sys)
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story play-connected])

(setv village (Village)
      ari (village.fact "ari-kim") noel (village.one ari.id "parent") home (village.one ari.id "home")
      shelter (village.fact "lime-fold-shelter") anwar (village.one shelter.id "stewards")
      glass (village.fact "lime-fold-shelter-timetable-glass") wipe (village.fact "lime-fold-shelter-timetable-glass-wipe")
      bank (village.one shelter.id "street") fold (village.fact "lime-fold"))
(assert (= 3 (get ari.fields "age")))
(assert (= home.id (noel.one "home")))
(assert (= bank.id (home.one "street")))
(assert (= "public" (get shelter.fields "access") (get glass.fields "access")))
(assert (= shelter.id (glass.one "building") (wipe.one "owner")))
(assert (= (get (village.initial-placement wipe.id) 0) glass.id))
(assert (shelter.allowed? "manage" anwar.id))
(assert (wipe.allowed? "shift" anwar.id))
(assert (in fold.id (bank.targets "joins")))
(defn game-answer [w]
  (cond (in "finish-walk" w.story) "Ari noticed a gate and the shelter entrance on a short walk with Noel." (in "finish-page" w.story) "Ari opened and closed a separate paper door over the drawing." (in "choose-walk" w.story) "Ari chose a short walk with Noel; the drawing waits at the shelter." (in "choose-page" w.story) "Ari chose the paper door game at the shelter." True "Ari has not chosen a game."))
(defn page-answer [w]
  (cond (in "finish-walk" w.story) "Noel has Ari’s unaltered drawing after the walk." (in "finish-page" w.story) "Noel kept the reusable paper fold with Ari’s unaltered drawing." (in "ask-fold" w.story) "Noel prepared a separate fold without creasing Ari’s drawing." True "Ari’s drawing remains whole."))
(defn shelter-answer [w]
  (cond (in "ask-space" w.story) "The entrance and timetable are clear; Anwar will check again if more people arrive." (in "ask-anwar" w.story) "Anwar asked the group to leave the entrance and timetable clear." True "The shelter space has not been checked."))
(defn stop-answer [w]
  (cond (in "ask-stop" w.story) "Ari can say done and pass the drawing to Noel when ready." True "Ari has not practiced a finishing signal."))

(setv story-type
 (connected-story "A Door While We Wait" bank.id
 "Outside Lime Fold Shelter on Orchard Bank, Noel and Ari are waiting for a bus. Ari has drawn a house and wants to play with the door in the picture. Noel must keep an eye on the road, and the shelter entrance must remain clear for other passengers."
 "Help Ari and Noel choose one door game for the wait."
 {"finish-walk" #("finish-walk" "Ari and Noel take a short door walk and return to the shelter.") "finish-page" #("finish-page" "Ari plays with a separate paper door and Noel keeps it for later.")}
 #(
  (Beat "ask-noel" "ask-noel" noel.id
   "Noel and Ari are waiting outside Lime Fold Shelter. ‘The bus is not here yet,’ Noel says. ‘Ari has a little drawing of a house and wants something to do while we wait. I can help with a game, but I also need to watch the road.’ Ari points at the drawing and says, ‘Door!’ Noel asks whether you can help them find a way to play without covering the timetable or standing in the entrance."
   "Noel needs to watch the road while Ari waits and plays near the shelter." :pattern "ask ?thing about waiting")
  (Beat "ask-ari" "ask-ari" ari.id
   "Ari points to the square on the page. ‘Door opens,’ they say, and fold their hand back. Noel asks if Ari wants to find doors along the street or make a little opening in the picture. ‘Both,’ Ari says. Noel smiles. ‘We can do one first. If we walk to look at doors, I will hold your hand and watch the road. If we stay with the page, you can show me how the picture opens.’ You agree to check the shelter space before choosing."
   "Ari wants a door game, either looking along the street or playing with the drawing." :pattern "ask ?thing about the door" :after #("ask-noel"))
  (Beat "ask-anwar" "ask-anwar" anwar.id
   "Anwar looks after the shelter. He points to the clear strip beside the entrance and the public timetable behind its glass. ‘Please leave the way through clear, and don't cover the times,’ he says. Noel thanks him and moves the page to the side. Ari can see the drawing there without sitting in the doorway. Anwar says Noel can step out to look down Orchard Bank and return without crossing the place where Ari is playing."
   "Anwar asked the group to leave the shelter entrance and timetable clear." :pattern "ask ?thing about the shelter" :after #("ask-ari"))
  (Beat "test-view" "test-view" noel.id
   "Noel stands at the side of the shelter and looks down Orchard Bank. You hold the drawing where Ari can see it, away from the timetable. A person can still pass through the entrance. Noel asks you to say when a bus appears, but keeps watching too: you are helping, not taking over the parent's task. Ari points from the picture to a real door across the street. Noel says they can look from this side rather than crossing to it."
   "The side of the shelter gives Noel a road view and leaves the entrance clear." :pattern "test the view with ?thing" :after #("ask-anwar"))
  (Beat "choose-walk" "choose-walk" noel.id
   "Noel asks Ari whether they want to look for doors first. ‘Door walk,’ Ari says, taking Noel's hand. Noel agrees to walk only to the nearby turn on the same side, then come back to the shelter. You will stay where the timetable can be read and call if the bus appears. The early choice gives Ari a short walk with Noel while the drawing waits safely at the shelter."
   "Ari chose a short door walk with Noel; the drawing waits at the shelter." :pattern "choose the door walk with ?thing" :after #("test-view") :group "game")
  (Beat "choose-page" "choose-page" noel.id
   "Noel asks Ari whether they want to make the picture door open first. ‘Open!’ Ari says. Noel folds a small piece of spare paper, leaving Ari's drawing whole, and puts it over the drawn doorway. You can lift the fold while Noel watches the road. The early choice keeps the group at the shelter and gives Ari a door to open and close; the street walk can wait for another day."
   "Ari chose the paper door game at the shelter; Noel keeps watching the road." :pattern "choose the paper door with ?thing" :after #("test-view") :group "game")
  (Beat "try-walk" "try-walk" ari.id
   "Ari and Noel walk to the nearby turn holding hands. Ari points to a real gate and says, ‘Opens!’ Noel asks if Ari can see another opening from their side. Ari points back at the shelter entrance. They stop there rather than going into anyone's house. You call that the road is still clear, and Noel leads Ari back. The little walk gave Ari two openings to notice, while you kept the drawing ready at the shelter."
   "Ari noticed the gate and shelter entrance on a short walk with Noel." :pattern "try the door walk with ?thing" :after #("choose-walk"))
  (Beat "try-page" "try-page" ari.id
   "You lift the folded paper door. Ari points inside and says, ‘House!’ Noel asks if the door should close. Ari presses the fold down, then lifts it again. The spare fold moves without tearing the drawing. Noel watches the road between turns and tells Ari when a person passes the shelter. Ari points to the shelter entrance too. The game stays at one place, and Ari controls when the little door opens."
   "Ari opened and closed a spare paper fold over the drawing without tearing it." :pattern "try the paper door with ?thing" :after #("choose-page"))
  (Beat "finish-walk" "finish-walk" noel.id
   "Back at the shelter, Ari shows Noel the drawing and points to its door again. Noel says they found a gate and a shelter entrance on the walk. You hand the page back to Noel before the bus arrives. The family has had a short walk, and the page remains whole for another game. Noel keeps hold of Ari's hand while the group waits in the clear place beside the entrance."
   "Ari’s door walk ended at the shelter; Noel has the unaltered drawing." :pattern "finish the door walk with ?thing" :after #("try-walk") :group "ending")
  (Beat "finish-page" "finish-page" noel.id
   "Ari closes the paper door and gives the fold to Noel. Noel keeps it with the drawing so Ari can open it again on a later wait. The drawing remains whole, and the group has stayed by the shelter with the entrance and timetable clear. Ari waves at a person passing. Noel looks down the road once more and thanks you for giving Ari time to decide when the little door was finished."
   "Noel kept the reusable paper door with Ari’s unaltered drawing." :pattern "finish the paper game with ?thing" :after #("try-page") :group "ending")
  (Beat "ask-drawing" "ask-drawing" ari.id
   "You ask Ari what is inside the drawn house. ‘Cat,’ they say, and point to a small round shape. Noel asks whether the cat goes out. Ari shakes their head, then lifts their hand like a door and says, ‘Cat in.’ You leave the page where Ari can reach it rather than taking it to draw the cat more clearly. Noel says the drawing makes sense when Ari has time to tell you what the marks mean."
   "Ari identified a cat inside the drawn house and kept the page within reach." :pattern "ask ?thing about the cat" :after #("ask-ari"))
  (Beat "ask-road" "ask-road" noel.id
   "You ask how Noel will know when the bus is coming while playing. Noel stands where the road is visible and asks you to mention any bus you see. ‘I'll look too. If I need both hands for Ari, you can hold the drawing rather than waving from the road,’ he says. You practice giving the page back handle-free, with the edge toward him. Ari watches Noel rather than being asked to keep track of the traffic."
   "Noel keeps responsibility for watching the road while a helper can hold the page." :pattern "ask ?thing about watching the road" :after #("test-view"))
  (Beat "ask-glass" "ask-glass" anwar.id
   "Anwar points to the timetable glass. ‘It belongs here so everyone can read the times,’ he says. He uses the shelter's wipe himself and returns it after clearing one small mark. You stand where the times are visible without covering the glass with the drawing. Ari points to the moving hand on Noel's watch; Noel says they are waiting, not promising an exact arrival time. The shelter fixture stays where the next passenger expects it."
   "Anwar kept the timetable visible and returned the shelter wipe." :pattern "ask ?thing about the timetable" :after #("ask-anwar"))
  (Beat "ask-stop" "ask-stop" ari.id
   "You ask Ari how to say the game is done. ‘Done,’ Ari says and puts a hand on the page. Noel repeats the word and closes his own hands rather than taking the drawing. Ari moves the page toward Noel, who accepts it. You practice stopping on that signal once. Ari asks for it back and Noel returns it. The same word can end the walk game or the paper game without needing Ari to explain a longer rule."
   "Ari can say done and pass the drawing to Noel when ready." :pattern "ask ?thing how to finish" :after #("ask-ari"))
  (Beat "ask-fold" "ask-fold" noel.id
   "Noel shows you the spare paper without putting a crease through Ari's drawing. He folds one side back, then opens it with one finger. Ari watches and copies the motion in the air. ‘If it tears, we can make a new fold; the drawing doesn't have to be the hinge,’ Noel says. You offer the spare piece back to him. He will let Ari choose whether to use it rather than fixing it onto the picture in advance."
   "Noel prepared a separate fold that can be replaced without altering Ari’s drawing." :pattern "ask ?thing about the fold" :after #("test-view"))
  (Beat "ask-turn" "ask-turn" noel.id
   "You ask how far the door walk would go. Noel points to the near turn, still on the same side of Orchard Bank. He does not plan to take Ari into the street to reach the gate. Ari tries holding his hand and pointing with the other. ‘That works,’ Noel says, and they come back to the shelter side before choosing. The practice shows a safe stopping point without starting the door walk itself."
   "Noel planned a short same-side walk to the near turn and back." :pattern "ask ?thing about the turn" :after #("test-view"))
  (Beat "ask-space" "ask-space" anwar.id
   "Anwar asks you to stand where a passenger might enter the shelter. Ari's page is at the side, and Noel can reach it without moving into the entrance. You take a step through and find that the timetable remains visible. Anwar says the check will need doing again if more people arrive. Ari points at the open gap and says, ‘Door.’ Noel agrees that this is also a door people need to use."
   "The group checked that the entrance and timetable remain usable." :pattern "ask ?thing to check the entrance" :after #("test-view"))
  (Beat "ask-later" "ask-later" noel.id
   "You ask whether choosing one game means they cannot try the other. Noel says the bus may come before a second game, so he will not promise both now. ‘We can save the other idea for another wait. Ari can choose again then.’ Ari puts the page beside the folded paper. Noel leaves both within reach until the first choice is made. A plan for later stays possible without taking time that the family may not have today."
   "Noel will offer the other game at a later wait rather than promising two games now." :pattern "ask ?thing about another wait" :after #("test-view")))
 :rooms [bank.id fold.id shelter.id glass.id]
 :cast {noel.id bank.id ari.id bank.id anwar.id bank.id}
 :props {wipe.id None}
 :local {}
 :fixtures [wipe.id]
 :aliases {noel.id #("noel") ari.id #("ari") anwar.id #("anwar")}
 :answers {"game" game-answer "page" page-answer "shelter" shelter-answer "stop" stop-answer}
 :village village))
(setv entry-room bank.id anchor-facts #("ari-kim" "noel-kim" "birchfield-27-orchard-bank" "lime-fold-shelter" "lime-fold-shelter-timetable-glass" "lime-fold-shelter-timetable-glass-wipe" "anwar-hess" "orchard-bank")
 walkthroughs {"finish-walk" #("ask noel about waiting" "ask ari about the door" "ask anwar about the shelter" "test the view with noel" "choose the door walk with noel" "try the door walk with ari" "finish the door walk with noel") "finish-page" #("ask noel about waiting" "ask ari about the door" "ask anwar about the shelter" "test the view with noel" "choose the paper door with noel" "try the paper door with ari" "finish the paper game with noel")})
(setv optional-walkthroughs {"finish-page" #("ask noel about waiting" "ask ari about the door" "ask ari about the cat" "ask ari how to finish" "ask anwar about the shelter" "ask anwar about the timetable" "test the view with noel" "ask noel about watching the road" "ask noel about the fold" "ask noel about the turn" "ask anwar to check the entrance" "ask noel about another wait" "choose the paper door with noel" "try the paper door with ari" "finish the paper game with noel")})
(when (and (= __name__ "__main__") (in "--play" sys.argv)) (play-connected story-type))
