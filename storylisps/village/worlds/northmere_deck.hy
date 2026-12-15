"Room at the Gate"
(import sys)
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story play-connected])

(setv village (Village)
      hut (village.fact "basin-sports-hut") deck (village.fact "basin-sports-hut-gate-deck")
      pin (village.fact "basin-sports-hut-gate-deck-gate-pin") mat (village.fact "basin-sports-hut-short-mat")
      marker (village.fact "basin-sports-hut-short-mat-location-marker") celia (village.one hut.id "stewards")
      bea (village.fact "bea-cruz") bryn (village.fact "bryn-lake") nell (village.fact "nell-lake")
      mirror (village.one hut.id "street") lane (village.fact "northmere-lane"))
(assert (= "public" (get hut.fields "access") (get deck.fields "access") (get mat.fields "access")))
(assert (= "outside" (get deck.fields "setting")))
(assert (= hut.id (deck.one "building") (mat.one "building") (pin.one "owner") (marker.one "owner")))
(assert (= (get (village.initial-placement pin.id) 0) deck.id))
(assert (= (get (village.initial-placement marker.id) 0) mat.id))
(assert (hut.allowed? "manage" celia.id))
(assert (pin.allowed? "shift" celia.id))
(assert (marker.allowed? "shift" celia.id))
(assert (in celia.id (bea.targets "parent")))
(assert (in bryn.id (nell.targets "parent")))
(assert (in lane.id (mirror.targets "joins")))
(defn mat-detail [w]
  (+ "The Short Mat marker is " (marker.attribute "base" "spring-afternoon") "; Celia left it in its usual place."))
(defn game-answer [w]
  (cond (in "outside-game" w.story) "Bea made three outside throws and paused for an arrival." (in "inside-game" w.story) "Bea made four indoor rolls while Nell watched outside." (in "checked-mat" w.story) "The outside lane and indoor roll can now be planned." True "No game has been agreed."))
(defn entrance-answer [w]
  (cond (in "checked-gate" w.story) "Celia tested a two-step clear entrance strip; the pin was returned." True "The entrance has not been tested yet."))
(defn view-answer [w]
  (cond (in "tested-view" w.story) "The first ball lane passed too close to Nell, so the group needed another plan." (in "heard-bryn" w.story) "Nell needs to see the entrance without sitting in the ball path." True "Nell has not yet shown the group her view."))
(defn signal-answer [w]
  (cond (in "ask-stop" w.story) "Bea practiced holding the ball on the word gate." True "The group has not practiced a stop word."))

(setv story-type
 (connected-story "Room at the Gate" deck.id
 "At the Gate Deck outside Basin Sports Hut, Bea has brought a soft ball. Nell wants to watch people arrive, and Bryn has come with her. Celia looks after the public hut and wants everyone to be able to use the gate. Before anyone starts, they need to find a game and a place to watch that leave the entrance clear."
 "Try the entrance, sightline and games, then agree how to use the space."
 {"outside-game" #("outside-game" "Bea gets three throws outside, with pauses for people at the gate.") "inside-game" #("inside-game" "Bea gets four rolls indoors while Nell watches the entrance.")}
 #(
  (Beat "heard-celia" "heard-celia" celia.id
   "Celia stands at the Gate Deck with a finger on the open gate. ‘People need a clear way through here,’ she says. ‘Bea wants to practice a throwing game, and Bryn wants somewhere for Nell to sit and watch the people arriving. We can make room, but nobody starts until we have tried the entrance with the gate open.’ You ask who decides where the games go. ‘I look after the hut, and the people using it should help make the plan,’ Celia says."
   "Celia requires the gate and entrance to remain usable before any game starts." :pattern "ask ?thing about the deck")
  (Beat "heard-bea" "heard-bea" bea.id
   "Bea holds up a soft ball. ‘I need a place to throw it and a place for it to stop. I don't need the whole deck, but I can't aim if people walk through the middle.’ You ask if she can play inside. ‘Yes, if Celia says the short mat is free and I can use a gentle roll there. A throw would reach the far wall.’ She agrees not to start either game until you have checked the space together."
   "Bea can throw outside with a clear lane or roll gently on the indoor mat." :pattern "ask ?thing about the game" :after #("heard-celia"))
  (Beat "heard-bryn" "heard-bryn" bryn.id
   "Bryn points to Nell's place at the edge. ‘She wants to see who comes in. If we sit in the middle, people will have to step around her. If we sit behind the open gate, we can't see the entrance.’ Nell puts two feet together and says, ‘I can sit here if I can see the door.’ Bryn asks for a place where Nell can watch without being in the ball's path. You agree to test the view before choosing."
   "Bryn and Nell need a view of the entrance outside the ball path." :pattern "ask ?thing about watching" :after #("heard-bea"))
  (Beat "checked-gate" "checked-gate" celia.id
   "Celia shows you the hut's gate pin. It belongs to the hut and she is allowed to move it. She secures the gate open, then walks through with you beside her. You count two ordinary steps across the clear strip. ‘That's our way in,’ she says. ‘No ball game or seat goes in those two steps.’ When the test is done she puts the pin back in its usual place. The gate is not being treated as a movable toy."
   "Celia tested a two-step entrance strip and returned the gate pin." :pattern "check the gate with ?thing" :after #("heard-bryn"))
  (Beat "tested-view" "tested-view" nell.id
   "Nell sits at the outside edge while Bryn stands in the two-step entrance strip. ‘I see your feet, not your face,’ Nell says. Bryn moves one step toward the wall, keeping the strip clear. Nell can now see the door and the path. Bea gently rolls the ball along the proposed play lane, and it passes too close to Nell's shoes. Bea stops it herself. ‘We need a different lane or a different game,’ she says. Nobody calls the trial a finished arrangement."
   "The first outside lane ran too close to Nell; the entrance and her view still need protection." :pattern "test the view with ?thing" :after #("checked-gate"))
  (Beat "checked-mat" "checked-mat" mat.id
   "Inside, the Short Mat is free. Celia points to its location marker without moving it. Bea rolls the ball from the near end; it stops on the mat before the far end. She tries a throw and catches it before it reaches the wall. ‘A roll works. A throw doesn't belong here,’ she says. You can offer the indoor roll only after Bea has tried the difference, and the outside lane still needs a safe end if she wants to throw."
   "The indoor mat supports a gentle roll, not Bea’s throw." :pattern "test a roll on ?thing" :after #("tested-view"))
  (Beat "planned-outside" "planned-outside" bea.id
   "Back on the deck, Bea sets the ball down and points to a shorter lane along the wall. Bryn sits with Nell at the opposite edge, clear of both the lane and the two-step entrance. Celia checks the open gate again. Bea rolls the ball once along the proposed line: it stops before reaching the entrance. ‘I can throw gently toward that end, with Bryn watching Nell,’ she says. Bryn agrees only if the game stops whenever anyone needs the entrance."
   "The short outside lane stays clear of Nell and the entrance; the game must stop for arrivals." :pattern "plan the outside lane with ?thing" :after #("checked-mat"))
  (Beat "planned-inside" "planned-inside" bryn.id
   "Bryn comes inside to look at the mat, then returns with you to Nell. ‘We can watch from the deck while Bea rolls inside,’ they say. Nell asks whether she can see Bea too. Bea offers to come out after four rolls and show her the score. Celia confirms that the entrance stays clear and the mat is free. Bea accepts a rolling game rather than the throwing game she first imagined. You now have an indoor plan that gives Nell her view."
   "Bryn and Bea agreed on four indoor rolls while Nell watches the entrance outside." :pattern "plan the indoor game with ?thing" :after #("checked-mat"))
  (Beat "test-ball-stop" "test-ball-stop" bea.id
   "Bea stands at the proposed end of the outside lane and asks you to roll the soft ball toward her. She catches it before it reaches the gate strip. You ask what happens if it gets past her. ‘I don't run into the entrance after it,’ she says. ‘I call a stop and wait until the person there has passed.’ Bryn tries being the person entering, and Bea practices waiting with empty hands. Celia says the test works because everyone knows who can call a stop, not because the ball is certain never to escape."
   "Bea practiced waiting for the entrance to clear if the ball leaves the lane." :pattern "test the ball stop with ?thing" :after #("planned-outside"))
  (Beat "check-four" "check-four" bryn.id
   "Bryn asks Bea to show Nell what four rolls will look like. Bea counts on her fingers: one, two, three, four, then comes outside to tell Nell what happened. Nell holds up four fingers too, but then hides one behind her thumb. ‘I will ask you how many are left,’ she says. Bea agrees. Bryn points out that the promise gives Nell a way to know when Bea will come back without standing in the entrance to watch the mat. The four turns have not happened yet."
   "Bea and Nell practiced counting the four indoor turns and the promised return." :pattern "check the four turns with ?thing" :after #("planned-inside"))
  (Beat "ask-ending" "ask-ending" celia.id
   "You ask Celia what the group should do when the chosen game ends. ‘Leave the gate and markers where the next visitors expect them,’ she says. ‘And tell each other before changing the plan. An empty lane now may not stay empty when someone arrives.’ Bea agrees to pick up her own ball. Bryn says they will ask Nell whether she wants to stay or walk home, rather than assuming that the end of the game ends her visit too."
   "Celia asked the group to return the space to ordinary use after the game." :pattern "ask ?thing about finishing" :after #("checked-mat"))
  (Beat "outside-game" "outside-game" bea.id
   "You choose the outside lane. Celia opens the gate and checks the clear two-step strip once more. Bea makes three gentle throws toward the wall end. When a visitor approaches, Bryn calls ‘gate’ and Bea holds the ball until the visitor has passed. Nell can see the visitor's face and waves. Bea gets the throwing practice she wanted, but the group must keep watching the entrance and pause whenever it is needed."
   "Bea made three throws outside and stopped for an arrival; Nell kept her view." :pattern "start the outside game with ?thing" :after #("planned-outside") :group "game")
  (Beat "inside-game" "inside-game" bryn.id
   "You choose the indoor roll. Bea rolls four times on the Short Mat while Bryn and Nell watch the entrance from the deck. After the fourth roll Bea comes out and tells Nell that two stopped near the end. Nell points at a visitor and says she saw them arrive. The entrance stayed clear without a game crossing it. Bea had to change her throw into a roll, but she had four uninterrupted turns and promised to show Nell the result."
   "Bea made four indoor rolls; Nell watched the entrance from the deck." :pattern "start the indoor game with ?thing" :after #("planned-inside") :group "game")
  (Beat "ask-stop" "ask-stop" bea.id
   "You ask Bea what word she will use when someone needs the gate. She suggests ‘stop,’ but Nell is already using that word in her pretend game. Bryn suggests ‘gate’ because it names the reason for the pause. Bea tries it: Bryn says the word, and Bea holds the ball against her body rather than making one last throw. Nell tries the call too. Bea says she heard her and will wait until the person has passed before starting again."
   "Bea practiced stopping on the spoken word gate." :pattern "ask ?thing about a stop word" :after #("planned-outside"))
  (Beat "ask-sight" "ask-sight" nell.id
   "Nell shows you the difference between seeing a person's feet and seeing their face. She crouches, then sits at the edge again while you stand at the door. Bryn asks whether she wants the highest seat. ‘No, I want to see who it is,’ Nell says. You move half a step and the view opens. Bryn keeps that place in mind rather than assuming Nell wants the same view as an adult standing up."
   "Nell showed the group the sightline she needs from her own height." :pattern "ask ?thing what she can see" :after #("heard-bryn"))
  (Beat "ask-arrival" "ask-arrival" bryn.id
   "Bryn points out that an arrival can happen during either plan. Outside, someone must call the stop before Bea throws again. Inside, the game does not cross the gate, but Bea should still come out by the promised fourth roll. You repeat the two duties and Bryn corrects you when you say Nell has to call: ‘Any of us can. She's here to watch, not to guard the entrance for everyone.’ Nell laughs and calls ‘gate’ anyway."
   "Any participant can call the gate stop; Nell is not responsible for guarding it." :pattern "ask ?thing about arrivals" :after #("planned-outside"))
  (Beat "ask-mat-marker" "ask-mat-marker" celia.id
   "Celia shows you the marker at the Short Mat and explains that it belongs to the hut. She can shift it if work requires it, but there is no need for that today. ‘A person can see where the mat begins without moving the marker into the playing lane,’ she says. Bea tries the starting position again and keeps the marker on its shelf. Celia says the hut's things will be where the next group expects them."
   "Celia kept the hut’s mat marker in its usual place." :pattern "ask ?thing about the mat marker" :after #("checked-mat"))
  (Beat "check-space" "check-space" celia.id
   "You stand in the two-step strip and open your arms. Celia asks you to move to the side before the next visitor comes through. The exercise shows how quickly a person standing still can occupy the path even if no object has been put there. You mark the boundary in your own mind using the edge of the deck, not a line on the gate. Celia says that checking it again matters more than making a mark nobody watches."
   "The group checked the clear two-step strip without marking or obstructing the gate." :pattern "check the clear strip with ?thing" :after #("checked-gate")))
 :rooms [deck.id hut.id mat.id mirror.id lane.id]
 :cast {celia.id deck.id bea.id deck.id bryn.id deck.id nell.id deck.id}
 :props {pin.id None marker.id None}
 :local {}
 :fixtures [pin.id marker.id]
 :aliases {celia.id #("celia") bea.id #("bea") bryn.id #("bryn") nell.id #("nell") mat.id #("short mat" "mat") deck.id #("gate deck" "deck")}
 :answers {"what is the mat marker like" mat-detail "game" game-answer "entrance" entrance-answer "view" view-answer "signal" signal-answer}
 :village village))
(setv entry-room deck.id anchor-facts #("basin-sports-hut-gate-deck" "basin-sports-hut" "basin-sports-hut-gate-deck-gate-pin" "basin-sports-hut-short-mat" "basin-sports-hut-short-mat-location-marker" "celia-cruz" "bea-cruz" "bryn-lake" "nell-lake")
 walkthroughs {"outside-game" #("ask celia about the deck" "ask bea about the game" "ask bryn about watching" "check the gate with celia" "test the view with nell" "go to basin sports hut" "go to short mat" "test a roll on short mat" "go to basin sports hut" "go to gate deck" "plan the outside lane with bea" "start the outside game with bea") "inside-game" #("ask celia about the deck" "ask bea about the game" "ask bryn about watching" "check the gate with celia" "test the view with nell" "go to basin sports hut" "go to short mat" "test a roll on short mat" "go to basin sports hut" "go to gate deck" "plan the indoor game with bryn" "start the indoor game with bryn")})
(setv optional-walkthroughs {"outside-game" #("ask celia about the deck" "ask bea about the game" "ask bryn about watching" "ask nell what she can see" "check the gate with celia" "check the clear strip with celia" "test the view with nell" "go to basin sports hut" "go to short mat" "test a roll on short mat" "go to basin sports hut" "go to gate deck" "ask celia about the mat marker" "ask celia about finishing" "plan the outside lane with bea" "test the ball stop with bea" "ask bea about a stop word" "ask bryn about arrivals" "start the outside game with bea")})
(when (and (= __name__ "__main__") (in "--play" sys.argv)) (play-connected story-type))
