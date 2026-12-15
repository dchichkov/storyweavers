"One Game on Orchard Bank"
(import sys)
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story play-connected])

(setv village (Village)
      bank (village.fact "orchard-bank") fold (village.fact "lime-fold") walk (village.fact "birch-walk")
      copper (village.fact "copper-way") shelter (village.fact "lime-fold-shelter") noel (village.fact "noel-kim")
      ari (village.fact "ari-kim") erin (village.fact "erin-cole") naji (village.fact "naji-hess"))
(assert (= "paved" (get bank.fields "surface")))
(assert (in fold.id (bank.targets "joins")))
(assert (in walk.id (bank.targets "joins")))
(assert (in copper.id (bank.targets "joins")))
(assert (!= bank.district copper.district))
(assert (= bank.id (shelter.one "street")))
(assert (= "46 Orchard Bank" (get shelter.fields "address")))
(assert (= "public" (get shelter.fields "access")))
(assert (= noel.id (ari.one "parent")))
(defn game-answer [w]
  (cond (in "finish-sound" w.story) "The visitor played a near-and-far listening game using their own sounds." (in "finish-shape" w.story) "The visitor and Ari played a shape game using their own observations." (in "choose-sound" w.story) "Erin and Naji chose to prepare the listening game near Lime Fold." (in "choose-shape" w.story) "Erin and Naji chose to prepare the looking game near Birch Walk." True "The group has not chosen a game."))
(defn street-answer [w]
  (cond (in "check-bank" w.story) "Orchard Bank joins Lime Fold, Birch Walk and Copper Way; the shelter stands on Orchard Bank." True "The street connections have not been checked."))
(defn answer-answer [w]
  (cond (in "ask-answer" w.story) "Erin will invite visitors to show or describe their own observations." True "Erin has not discussed another answer."))
(defn shelter-answer [w]
  (cond (in "ask-shelter" w.story) "The shelter is at 46 Orchard Bank, and its entrance stays clear." True "The shelter address has not been discussed."))

(setv story-type
 (connected-story "One Game on Orchard Bank" bank.id
 "On Orchard Bank, Erin and Naji want to make one small game for a visitor. They can listen for near and far sounds or look for shapes from the public path. Noel and Ari are waiting at the shelter. There is time to walk one end of the street and test one game before the visitor arrives."
 "Choose and prepare one game for the visitor."
 {"finish-sound" #("finish-sound" "The visitor plays a near-and-far listening game.") "finish-shape" #("finish-shape" "The visitor and Ari play a game of finding shapes.")}
 #(
  (Beat "ask-erin" "ask-erin" erin.id
   "Erin wants to make a small game for a visitor arriving on Orchard Bank. ‘I can ask them to listen for a sound or look for a shape,’ she says. ‘I don't want to tell them what the street is like from my window and pretend they have walked it.’ Naji offers to help test one kind of clue today. They can return another day for the other kind, but they have time to prepare only one game before the visitor arrives."
   "Erin can make a listening game or a looking game for a visitor on Orchard Bank." :pattern "ask ?thing about the visitor")
  (Beat "ask-naji" "ask-naji" naji.id
   "Naji points along the paved street. ‘I could listen from the shelter end, or look for shapes near Birch Walk. The same street joins both places, but I don't want to write a clue from one end as if it were at the other.’ Erin asks if he can let the visitor answer before explaining. ‘Yes. We can test the clue without making them guess the one word I had in mind.’ You agree to check the street connections before choosing."
   "Naji offers a listening clue near Lime Fold or a shape clue near Birch Walk." :pattern "ask ?thing about the two games" :after #("ask-erin"))
  (Beat "check-bank" "check-bank" bank.id
   "You look at Orchard Bank's paved walk and name the adjoining streets: Lime Fold on one side, Birch Walk on another, and Copper Way across the district boundary. Naji says the visitor is starting here, not at the boundary. Erin points out the shelter on this street, even though its name includes Lime Fold. They agree to label the place they actually use. The group has not yet decided whether to listen or look."
   "Orchard Bank joins Lime Fold, Birch Walk and Copper Way; the shelter stands on Orchard Bank." :pattern "check the street at ?thing" :after #("ask-naji"))
  (Beat "ask-noel" "ask-noel" noel.id
   "Noel comes out of the shelter with Ari and listens to the two ideas. ‘If you listen for something, tell the visitor that a sound may not happen at the same moment tomorrow,’ he says. ‘If you look for a shape, leave room for a different answer if they see another one.’ Ari points at the shelter entrance and says ‘square.’ Erin smiles and asks Noel to help the visitor begin without giving away the answer. Noel agrees."
   "Noel will help begin the game while leaving room for the visitor’s own observation." :pattern "ask ?thing about the clue" :after #("check-bank"))
  (Beat "choose-sound" "choose-sound" erin.id
   "The group chooses the listening game. Erin and Naji walk toward the Lime Fold end while Noel stays by the shelter to meet the visitor. They will listen together, choose one sound, and leave a blank for the visitor to name what they hear. This early choice uses the available preparation time for a sound rather than making a shape card too. Erin keeps the path open and does not ask anyone to make the sound again for her."
   "Erin and Naji chose a listening game near the Lime Fold end." :pattern "choose the listening game with ?thing" :after #("ask-noel") :group "game" :reveal #(#(erin.id fold.id) #(naji.id fold.id)))
  (Beat "choose-shape" "choose-shape" erin.id
   "The group chooses the looking game. Erin and Naji walk toward the Birch Walk end while Noel stays by the shelter to meet the visitor. They will find a shape that can be seen without entering a private doorway, then leave room for the visitor's own shape. This early choice uses the available preparation time for looking rather than making a sound game as well."
   "Erin and Naji chose a looking game near the Birch Walk end." :pattern "choose the looking game with ?thing" :after #("ask-noel") :group "game" :reveal #(#(erin.id walk.id) #(naji.id walk.id)))
  (Beat "try-sound" "try-sound" naji.id
   "At the Lime Fold end, Naji hears a door close and then a voice from farther along the path. Erin asks which is the street's sound. ‘Both happened here, but either could be different later,’ he says. They make a rhythm with one soft tap for the nearby close and two for the distant voice. The visitor will listen for any near and far sounds, not be told to hear the same door. They return toward the shelter with the rhythm ready to teach."
   "Naji made a one-and-two tap game for near and far sounds without promising the same sound will recur." :pattern "make the listening game with ?thing" :after #("choose-sound") :reveal #(#(erin.id bank.id) #(naji.id bank.id)))
  (Beat "try-shape" "try-shape" naji.id
   "At the Birch Walk end, Erin sees a round wheel and Naji sees a square window. They stand on the public path to look; neither needs to approach a private door. ‘If I ask for a square, the wheel disappears from the game,’ Erin says. They decide to ask the visitor for any shape, then take turns showing each other where they saw it. They return toward the shelter with the looking game ready."
   "Erin and Naji made a shape game that accepts more than one observed shape." :pattern "make the looking game with ?thing" :after #("choose-shape") :reveal #(#(erin.id bank.id) #(naji.id bank.id)))
  (Beat "finish-sound" "finish-sound" noel.id
   "Noel welcomes the visitor at the shelter and asks them to listen for one near sound and one far sound. The visitor hears footsteps close by and a voice farther away. Erin taps once and twice as Naji showed her. They do not claim the visitor heard the same door. The listening game can be played again with different sounds, and the group leaves the shape idea for another visit."
   "The visitor played the near-and-far listening game with their own sounds." :pattern "play the listening game with ?thing" :after #("try-sound") :group "ending")
  (Beat "finish-shape" "finish-shape" noel.id
   "Noel welcomes the visitor and asks them to find a shape from the public path. They point to a round wheel. Ari points to a square opening at the shelter. Erin accepts both and asks each person to show where they looked. The looking game can be played again with new shapes, while the listening idea remains for another visit. No one needs to enter a private doorway to answer."
   "The visitor and Ari played the shape game with different observed shapes." :pattern "play the looking game with ?thing" :after #("try-shape") :group "ending")
  (Beat "ask-boundary" "ask-boundary" naji.id
   "You ask why Naji named Copper Way if the visitor is not coming from there. He points toward the district boundary. ‘It tells us the street really continues that way, but it doesn't belong in today's clue unless we walk there.’ Erin agrees not to draw an arrow to Copper Way merely to fill space on a page. The boundary remains a possible future route, not evidence that today's visitor has seen it."
   "Naji kept the Copper Way boundary separate from the place checked for today’s game." :pattern "ask ?thing about copper way" :after #("check-bank"))
  (Beat "ask-near" "ask-near" naji.id
   "Naji closes his eyes and asks you to make a soft tap near him. He points toward it, then you make one from farther away. He can hear a difference, but says the path may sound different when a cart or bus passes. Erin tries making one tap and two taps after hearing them. ‘The rhythm records the difference we noticed, not the exact sound,’ she says. They stop before choosing the listening game."
   "Naji and Erin practiced a near-and-far rhythm without promising a particular sound." :pattern "ask ?thing about near and far" :after #("check-bank"))
  (Beat "ask-shape" "ask-shape" erin.id
   "Erin makes a circle with a finger and asks you to find one without leaving the public path. You point to a wheel. She asks if a round handle would count too; Naji says yes. They agree that a shape clue should not require a person to touch or move somebody else's things. Erin lowers her hand and leaves the choice of game open. The example is a way to practice looking, not an answer every visitor must give."
   "Erin practiced accepting more than one round shape from the public path." :pattern "ask ?thing about finding a shape" :after #("check-bank"))
  (Beat "ask-shelter" "ask-shelter" noel.id
   "Noel points to the address on the shelter: 46 Orchard Bank. ‘Its name says Lime Fold, but this door is on Orchard Bank,’ he tells Erin. She checks the street name before placing the visitor's starting dot on her page. Ari points at the doorway again. Noel asks that the game leave the entrance and timetable clear for passengers. Erin moves her paper to the side so a person can still read the times."
   "Noel confirmed the shelter’s Orchard Bank address and kept its entrance clear." :pattern "ask ?thing about the shelter address" :after #("ask-noel"))
  (Beat "ask-answer" "ask-answer" erin.id
   "You ask what Erin will say if the visitor notices a shape or sound she did not expect. ‘Show me where you heard or saw it,’ she says. Naji suggests asking the visitor to repeat an answer before saying it is wrong. Erin agrees. The group can still check whether a clue was heard or seen from the public path, but it need not force everyone to produce the same word."
   "Erin will ask the visitor to show or describe their observation rather than insist on one answer." :pattern "ask ?thing about another answer" :after #("ask-noel"))
  (Beat "ask-time" "ask-time" naji.id
   "You ask how long the group will spend preparing. Naji says there is time to walk one short end and return before Noel expects the visitor. ‘We could make a tiny start on both games, but neither would have been tested,’ he says. Erin prefers one game she can actually explain. They agree to leave the unused idea for another visit rather than claim two finished games from one short walk."
   "The group has time to test one game before the visitor arrives." :pattern "ask ?thing about preparation time" :after #("ask-noel"))
  (Beat "ask-pass" "ask-pass" noel.id
   "Noel asks you to approach the shelter as if you were a passenger. Erin moves her page against her side, and Naji steps away from the entrance. You can pass without walking between Ari and Noel. Noel says the game can pause when someone needs the path; the visitor does not lose a turn just because another person passes. Ari points to the open way and Noel thanks them for noticing it."
   "Noel practiced pausing the game to keep the shelter entrance clear." :pattern "ask ?thing about people passing" :after #("ask-noel"))
  (Beat "ask-repeat" "ask-repeat" erin.id
   "Erin asks how the visitor can try again if the first sound is covered or the first shape is hard to see. Naji suggests saying ‘choose another’ instead of repeating the answer for them. They practice: you choose a round wheel, then a square window, and both fit the looking game. For listening, a later sound could replace one that has stopped. The game follows the visitor's actual observation, not a fixed recording of the street."
   "Erin will let a visitor choose a different observation if the first is missed." :pattern "ask ?thing about trying again" :after #("ask-noel")))
 :rooms [bank.id fold.id walk.id copper.id shelter.id]
 :cast {erin.id bank.id naji.id bank.id noel.id bank.id ari.id bank.id}
 :props {}
 :local {}
 :fixtures []
 :aliases {erin.id #("erin") naji.id #("naji") noel.id #("noel") ari.id #("ari") bank.id #("orchard bank")}
 :answers {"game" game-answer "street" street-answer "answer" answer-answer "shelter" shelter-answer}
 :village village))
(setv entry-room bank.id anchor-facts #("orchard-bank" "lime-fold" "birch-walk" "copper-way" "lime-fold-shelter" "erin-cole" "naji-hess" "noel-kim" "ari-kim")
 walkthroughs {"finish-sound" #("ask erin about the visitor" "ask naji about the two games" "check the street at orchard bank" "ask noel about the clue" "choose the listening game with erin" "go to lime fold" "make the listening game with naji" "go to orchard bank" "play the listening game with noel") "finish-shape" #("ask erin about the visitor" "ask naji about the two games" "check the street at orchard bank" "ask noel about the clue" "choose the looking game with erin" "go to birch walk" "make the looking game with naji" "go to orchard bank" "play the looking game with noel")})
(setv optional-walkthroughs {"finish-shape" #("ask erin about the visitor" "ask naji about the two games" "check the street at orchard bank" "ask naji about copper way" "ask naji about near and far" "ask erin about finding a shape" "ask noel about the clue" "ask noel about the shelter address" "ask erin about another answer" "ask naji about preparation time" "ask noel about people passing" "ask erin about trying again" "choose the looking game with erin" "go to birch walk" "make the looking game with naji" "go to orchard bank" "play the looking game with noel")})
(when (and (= __name__ "__main__") (in "--play" sys.argv)) (play-connected story-type))
