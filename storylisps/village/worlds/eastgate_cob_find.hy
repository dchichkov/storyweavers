"Cob Finds the Cloth"
(import sys)
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story play-connected])
(setv village (Village) cob (village.fact "eastgate-cob") lead (village.fact "eastgate-cob-lead") lia (village.one cob.id "owner") home (village.one cob.id "home") row (village.one home.id "street") mel (village.fact "mel-kent") cloth "cob-familiar-cloth" mat "cob-game-mat" box "cob-open-box" note "cob-game-note")
(assert (= "dog" (get cob.fields "species")))
(assert (= lia.id (lead.one "owner")))
(assert (= cob.id (lead.one "used-with")))
(assert (= home.id (get (village.initial-placement lead.id) 0)))
(assert (= lia.id (mel.one "parent")))
(defn result-answer [w] (cond (in "finish-mat" w.story) "Cob found the familiar cloth on the mat; Lia kept the lead and Mel kept the note." (in "finish-box" w.story) "Cob found the familiar cloth in the open box; Lia kept the lead and Mel kept the note." True "Cob has not played the chosen finding game."))
(defn choice-answer [w] (if (in "watch-cob" w.story) "Cob looked toward the familiar cloth and paused; Lia gave Cob time and kept the lead loose." "The family has not watched Cob near the cloth yet."))
(defn tool-answer [w] "Cob's lead belongs to Lia, who holds it during the game and has not lent it.")
(setv story-type
 (connected-story "Cob Finds the Cloth" row.id
 "On Milk Row, Lia has brought Cob out on the familiar lead. Mel wants to play a short finding game with a familiar cloth. They can put the cloth on a mat or in an open box, but Lia wants to leave Cob room to pause and to keep the walking path clear."
 "Prepare a finding game and let Cob choose when to approach the cloth."
 {"finish-mat" #("finish-mat" "Cob finds the cloth on the mat.") "finish-box" #("finish-box" "Cob finds the cloth in the open box.")}
 #((Beat "ask-lia" "ask-lia" lia.id
    "Lia holds Cob's familiar lead on Milk Row. ‘Mel has a cloth Cob knows,’ she says. ‘We can set it on a mat or in an open box for a small finding game. I will hold the lead and stop if Cob wants to pause. Please give Cob room and do not take the lead.’ Mel puts the cloth beside the game things."
    "Lia retained Cob's lead and offered a mat or box finding game." :pattern "ask ?thing about cob" :reveal #(#(cob.id row.id) #(lead.id lia.id) #(cloth row.id) #(mat row.id) #(box row.id)))
   (Beat "ask-mel" "ask-mel" mel.id
    "Mel shows you the familiar cloth without waving it in Cob's face. ‘I can put it on the mat where it is easy to see, or in this open box where Cob can look and smell,’ they say. Lia asks them to let Cob approach rather than carry the cloth to Cob. Mel agrees to place it only after the game area is checked."
    "Mel offered two places for the familiar cloth and will let Cob approach." :pattern "ask ?thing about the cloth" :after #("ask-lia"))
   (Beat "check-space" "check-space" lia.id
    "Lia walks the edge of the game area and leaves a clear path along Milk Row. The mat and open box fit beside it, with room for Cob to turn back. Mel stands to one side rather than in front of the cloth. Lia keeps the lead loose enough for a pause and says they will stop the game if Cob wants to move away."
    "Lia checked the path and left Cob room to pause or turn away." :pattern "check the game space with ?thing" :after #("ask-mel"))
   (Beat "watch-cob" "watch-cob" mel.id
    "Cob looks toward the familiar cloth and takes a step, then pauses. Mel says what they saw without calling again. Lia waits and lets the lead remain loose. Cob turns its head toward Lia and then looks back at the cloth. The pause tells the family to allow time; it does not establish everything Cob wants."
    "Mel saw Cob look and pause, and Lia gave time on a loose lead." :pattern "watch cob with ?thing" :after #("check-space"))
   (Beat "try-mat" "try-mat" mel.id
    "Mel puts the cloth on the mat while Lia waits with Cob at the side. From there the cloth is visible. Mel picks it up again before Cob starts the game. ‘On the mat, Cob can see the cloth as well as smell it,’ they say. Lia agrees that the actual game should begin only after the group chooses and Cob has room to approach."
    "Mel showed how the cloth would sit visibly on the mat." :pattern "try the mat with ?thing" :after #("watch-cob"))
   (Beat "try-box" "try-box" lia.id
    "Mel puts the cloth inside the open box. Lia looks from Cob's height and sees that the sides hide some of the cloth, though the box remains open. She checks that Cob can put its nose near the opening without the box closing. Mel takes the cloth out again. This shows the setup; it does not prove that Cob will approach."
    "Lia checked an open box that partly hides the cloth from Cob's view." :pattern "try the box with ?thing" :after #("try-mat"))
   (Beat "compare" "compare" mel.id
    "Mel compares the places: on the mat the cloth is visible, while the open box partly hides it. Lia says either can be offered without pulling Cob toward it. Mel will watch from the side and write what Cob actually does, not decide that a pause means failure. They ask the visitor to choose which place to try first."
    "Mel compared visible cloth on a mat with partly hidden cloth in an open box." :pattern "compare the two places with ?thing" :after #("try-box"))
   (Beat "agree-stop" "agree-stop" lia.id
    "Lia asks Mel what to do if Cob turns away. ‘Stop and give Cob room,’ Mel says. Lia agrees. She will keep the lead in her hand, let it stay loose during a pause, and move away if Cob chooses. Mel writes a space for what happens today instead of promising the same response in a later game."
    "Lia and Mel agreed to stop and give Cob room if Cob turns away." :pattern "agree when to stop with ?thing" :after #("compare") :reveal #(#(note mel.id)))
   (Beat "choose-mat" "choose-mat" mel.id
    "You choose the mat. Mel puts the familiar cloth on it and steps to the side. Lia waits with Cob on the loose lead, leaving the path clear. Cob can see the cloth and has space to approach or turn away. Mel does not call or move the cloth toward Cob."
    "Mel placed the cloth visibly on the mat and stepped aside." :pattern "choose the mat with ?thing" :after #("agree-stop") :group "plan" :reveal #(#(cloth mat)))
   (Beat "finish-mat" "finish-mat" lia.id
    "Cob pauses, then walks to the mat and sniffs the familiar cloth. Lia keeps the lead loose and waits until Cob turns back toward her. Mel writes that Cob approached the visible cloth after a pause. The cloth stays on the mat, the note stays with Mel, and the family leaves the path clear."
    "Cob found the visible cloth on the mat after a pause." :pattern "finish the mat game with ?thing" :after #("choose-mat") :group "ending")
   (Beat "choose-box" "choose-box" mel.id
    "You choose the open box. Mel puts the familiar cloth inside and steps to the side. Lia waits with Cob on the loose lead, leaving the path clear. The sides partly hide the cloth, but the opening is clear. Cob has room to approach or turn away; Mel does not call or move the box toward Cob."
    "Mel placed the cloth in the open box and stepped aside." :pattern "choose the box with ?thing" :after #("agree-stop") :group "plan" :reveal #(#(cloth box)))
   (Beat "finish-box" "finish-box" lia.id
    "Cob pauses, then walks to the open box and sniffs at its opening. Cob finds the familiar cloth inside and turns back toward Lia. She keeps the lead loose while Mel writes that Cob approached the box after a pause. The cloth stays in the open box, the note stays with Mel, and the path remains clear."
    "Cob found the familiar cloth inside the open box after a pause." :pattern "finish the box game with ?thing" :after #("choose-box") :group "ending")
   (Beat "ask-path" "ask-path" lia.id
    "Lia shows Mel the edge of the game space. The mat and box sit beside the public path rather than across it. Cob can turn without the lead stretching across the walking space. Mel agrees to pick up the game things if more room is needed. The family can stop the game before anyone has to step around them."
    "Lia kept the game beside a clear walking path." :pattern "ask ?thing about the path" :after #("check-space"))
   (Beat "ask-pause" "ask-pause" mel.id
    "Mel describes the pause: Cob took one step and stopped, then looked toward Lia. Mel does not say that the stop proves Cob is afraid or finished. Lia gives Cob time and keeps the lead loose. The next movement will be another observation, not a reason to pull Cob toward the cloth."
    "Mel described Cob's step and pause without guessing a complete reason." :pattern "ask ?thing about the pause" :after #("watch-cob"))
   (Beat "ask-familiar" "ask-familiar" lia.id
    "Lia says Cob knows this cloth from home. A familiar thing makes a useful starting point for the game, but the family still watches Cob's response today. Mel asks whether everyone should call Cob at once. Lia says one familiar voice is enough if a call is needed; for the trial they will first let Cob notice the cloth."
    "Lia chose a familiar cloth and will not have everyone call at once." :pattern "ask ?thing about the familiar cloth" :after #("watch-cob"))
   (Beat "ask-mat" "ask-mat" mel.id
    "Mel smooths the mat flat and sets the cloth where it can be seen from Cob's starting place. Lia asks whether seeing the cloth guarantees Cob will walk over. Mel says no: the setup gives Cob a chance, not an instruction. They pick up the cloth again until the group has chosen a game."
    "Mel checked a visible mat setup without requiring Cob to approach." :pattern "ask ?thing about seeing the cloth" :after #("try-mat"))
   (Beat "ask-box" "ask-box" lia.id
    "Lia checks that the box is open and cannot close over Cob's nose during the game. Mel asks if the cloth is completely hidden. Lia looks from the side and says only part is hidden; Cob may still see an edge from some positions. They will describe what happened rather than claim the dog used only one sense."
    "Lia checked the open box and noted that it only partly hides the cloth." :pattern "ask ?thing about the open box" :after #("try-box"))
   (Beat "ask-senses" "ask-senses" mel.id
    "Mel says the cloth on the mat can be seen and smelled, while the box hides part of the view. Lia asks whether finding it in the box would prove Cob used smell alone. Mel says no: they can observe where Cob went, but cannot see exactly what Cob noticed. They will record the place and the approach without claiming more."
    "Mel distinguished observing Cob's approach from knowing exactly what Cob noticed." :pattern "ask ?thing what the test can show" :after #("compare"))
   (Beat "ask-away" "ask-away" lia.id
    "You ask what happens if Cob turns away from the chosen place. Lia says she will stop and let Cob move away, keeping the lead loose. Mel can write that Cob did not approach at that moment. They do not need to bring the cloth closer or call repeatedly to make a result happen. Cob's choice of whether to approach matters."
    "Lia will stop and give Cob room if Cob turns away." :pattern "ask ?thing if cob turns away" :after #("agree-stop"))
   (Beat "ask-note" "ask-note" mel.id
    "Mel shows the note: it has space for the chosen place and what Cob does. They leave the result blank for now. Lia asks whether a note from today tells them exactly what will happen next time. Mel says no; it can remind them what they observed, and they can watch again on another day."
    "Mel will record the chosen place and Cob's actual response." :pattern "ask ?thing about the note" :after #("agree-stop"))
   (Beat "ask-space" "ask-space" lia.id
    "Lia points out a clear route away from both game places. Cob can turn toward her or move away without squeezing between the box and a wall. Mel moves to the side so they do not block that route. The family has prepared for a pause or a refusal as well as an approach."
    "Lia and Mel left a clear way for Cob to move away." :pattern "ask ?thing about room to turn" :after #("agree-stop"))
   (Beat "ask-help" "ask-help" mel.id
    "Mel asks whether they should hold the box while Cob looks. Lia says the box can sit open on its own and Mel can stay to one side. Mel can help by noticing where Cob goes and by leaving the opening clear. They do not need to put a hand near Cob's face to make the game work."
    "Mel will leave the box opening clear and observe from the side." :pattern "ask ?thing about helping" :after #("agree-stop"))
   (Beat "ask-repeat" "ask-repeat" lia.id
    "Lia says this is one short game, not a demand for several games. If Cob finds the cloth, they can let Cob turn back and rest. If the family wants to play again later, they can ask whether Cob is interested and check the space again. Mel agrees not to treat this single result as a rule for every game."
    "Lia planned one short game and will check Cob's response before another." :pattern "ask ?thing about another game" :after #("agree-stop"))
   (Beat "ask-choice" "ask-choice" mel.id
    "Mel names both choices: cloth visible on the mat, or cloth partly hidden in the open box. Lia will hold the lead in either plan, and Cob can pause or move away. Mel is ready to set up either place and asks the visitor to choose the first one. The group will watch what Cob actually does."
    "Mel accepted either setup with the same room for Cob to choose." :pattern "ask ?thing which place to use" :after #("agree-stop"))
   (Beat "ask-lead" "ask-lead" lia.id
    "You ask to hold Cob's lead. Lia says the lead is hers and she will hold it during this game. She may lend it, but has not offered it to the visitor. Mel can help by setting the cloth and observing Cob, while Lia stays responsible for the lead and for stopping when Cob needs room."
    "Lia retained the familiar lead and responsibility for Cob's space." :pattern "ask ?thing about the lead" :after #("ask-lia")))
 :rooms [row.id home.id] :cast {lia.id row.id mel.id row.id cob.id row.id}
 :props {lead.id None cloth None mat None box None note None}
 :local {cloth (Entity "feature" "the familiar cloth" #("cloth") "A cloth Cob knows for the finding game.") mat (Entity "feature" "the game mat" #("mat") "A flat place where the cloth can remain visible.") box (Entity "feature" "the open game box" #("box") "An open box whose sides partly hide the cloth.") note (Entity "feature" "Mel's game note" #("note") "A note of the place and Cob's response today.")}
 :fixtures [lead.id cloth mat box note] :closed [home.id] :open-holders {mat "on" box "in"} :aliases {lia.id #("lia") mel.id #("mel") cob.id #("cob")}
 :answers {"where did cob find the cloth" result-answer "what did cob do before the game" choice-answer "who holds cob's lead" tool-answer} :village village))
(setv entry-room row.id anchor-facts #("eastgate-cob" "eastgate-cob-lead" "lia-kent" "mel-kent" "eastgate-25-milk-row" "milk-row")
 walkthroughs {"finish-mat" #("ask lia about cob" "ask mel about the cloth" "check the game space with lia" "watch cob with mel" "try the mat with mel" "try the box with lia" "compare the two places with mel" "agree when to stop with lia" "choose the mat with mel" "finish the mat game with lia") "finish-box" #("ask lia about cob" "ask mel about the cloth" "check the game space with lia" "watch cob with mel" "try the mat with mel" "try the box with lia" "compare the two places with mel" "agree when to stop with lia" "choose the box with mel" "finish the box game with lia")})
(setv optional-walkthroughs {"finish-mat" #("ask lia about cob" "ask lia about the lead" "ask mel about the cloth" "check the game space with lia" "ask lia about the path" "watch cob with mel" "ask mel about the pause" "ask lia about the familiar cloth" "try the mat with mel" "ask mel about seeing the cloth" "try the box with lia" "ask lia about the open box" "compare the two places with mel" "ask mel what the test can show" "agree when to stop with lia" "ask lia if cob turns away" "ask mel about the note" "ask lia about room to turn" "ask mel about helping" "ask lia about another game" "ask mel which place to use" "choose the mat with mel" "finish the mat game with lia")})
(when (and (= __name__ "__main__") (in "--play" sys.argv)) (play-connected story-type))
