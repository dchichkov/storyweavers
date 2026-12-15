"Faris Changes the Story"
(import sys)
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story play-connected])
(setv village (Village) road (village.fact "east-avenue") home (village.fact "eastgate-21-east-avenue") faris (village.fact "faris-moss") rana (village.fact "rana-moss") reem (village.fact "reem-moss") board "faris-story-board" boat "faris-paper-boat" sun "faris-sun-card" rain "faris-rain-card" picture "faris-picture-cue" sound "faris-sound-cue" shelter "faris-story-shelter")
(assert (= road.id (home.one "street")))
(assert (= "family" (get home.fields "access")))
(assert (= reem.id (faris.one "parent")))
(assert (= reem.id (rana.one "parent")))
(assert (in rana.id (faris.targets "sibling")))
(assert (= 3 (get rana.fields "age")))
(defn story-answer [w] (cond (in "finish-picture" w.story) "Faris showed Rana the rain picture before changing the boat's story; she chose where the boat should wait." (in "finish-sound" w.story) "Faris used the agreed rain sound before changing the story; Rana chose where the boat should wait." True "Faris and Rana have not chosen the cue for the change."))
(defn cue-answer [w] (cond (in "test-sound" w.story) "Rana recognized both the rain picture and Faris's soft rain sound when tried separately." (in "test-picture" w.story) "Rana pointed to the rain picture when Faris offered it beside the sun." True "The two cues have not yet been tried."))
(defn choice-answer [w] (cond (in "choose-picture" w.story) "Faris and Rana chose the rain picture as the cue." (in "choose-sound" w.story) "Faris and Rana chose the soft rain sound as the cue." True "Rana has not chosen which cue Faris will use."))
(setv story-type (connected-story "Faris Changes the Story" road.id
 "Outside their home on East Avenue, Faris is telling his little sister Rana a story with a paper boat. He wants the weather in the story to change, but Rana wants time to decide what the boat should do when rain comes."
 "Try two cues with Rana, then use her chosen cue to change the story."
 {"finish-picture" #("finish-picture" "Faris uses the rain picture and Rana chooses a place for the boat.") "finish-sound" #("finish-sound" "Faris uses the rain sound and Rana chooses a place for the boat.")}
 #(
 (Beat "ask-faris" "ask-faris" faris.id
 "Faris sets a paper boat on a board outside the family home. ‘The boat is in the sun,’ he tells Rana. ‘I want rain to come next, but I do not want to move the boat before you know the story has changed.’ Reem offers two ways to give Rana notice: show a rain picture or make a soft rain sound. Faris says Rana should try both and choose which one she wants for this story."
 "Faris wants to signal rain before Rana decides what happens to the boat." :pattern "ask ?thing about the story")
 (Beat "ask-rana" "ask-rana" rana.id
 "Rana points at the boat and says ‘sun.’ Reem shows her a sun picture and a rain picture. Rana touches the sun, then points at the boat. Faris says the boat can stay there until she is ready for a change. Rana moves a finger toward the rain picture but does not move the boat. Reem asks Faris to try each cue separately so Rana has time to respond."
 "Rana recognizes the sun picture and wants time before the boat moves." :pattern "ask ?thing about the boat" :after #("ask-faris"))
 (Beat "test-picture" "test-picture" faris.id
 "Faris holds the rain picture beside the sun without moving either the boat or the board. Rana points to the rain and says ‘wet.’ Faris asks whether the boat must move at once. Rana shakes her head. Reem says the picture tells Rana what has changed, while the next move can still be hers. Faris puts the rain picture down and returns the sun to the board before trying the sound."
 "Rana points to the rain picture and keeps the boat still during the test." :pattern "test the picture with ?thing" :after #("ask-rana") :reveal #(#(rain board)))
 (Beat "test-sound" "test-sound" faris.id
 "Faris makes a soft rain sound with his fingers on the table. He does not show the rain picture this time. Rana looks up and says ‘rain,’ then points toward a small paper shelter. Faris stops the sound and asks if she wants the boat moved. ‘Wait,’ Rana says. Reem thanks him for stopping; the sound gives notice without taking the next choice away. Faris leaves the boat in the sun for now."
 "Rana identifies the soft rain sound and asks Faris to wait before moving the boat." :pattern "test the sound with ?thing" :after #("test-picture"))
 (Beat "ask-choice" "ask-choice" rana.id
 "Faris asks Rana whether she wants the picture or the sound to tell her when rain comes. Reem points to each cue without choosing for her. Rana can point to the picture or ask for the sound; either gives her a moment before the boat moves. Faris promises to wait after the cue and ask where she wants the boat. Reem says the story can change again later by agreement."
 "Rana can choose either cue, and Faris will wait for her boat decision." :pattern "ask ?thing about the cue" :after #("test-sound"))
 (Beat "choose-picture" "choose-picture" rana.id
 "Rana points to the rain picture. Faris puts it where she can see it and waits. ‘Rain,’ he says, then asks where the boat should go. Rana points to the paper shelter. Faris asks her to move the boat herself; she puts it beside the shelter. Reem notices that Faris did not move it while showing the picture. The chosen picture remains on the board with the boat."
 "Rana chooses the rain picture and moves the boat beside the shelter." :pattern "choose the picture with ?thing" :after #("ask-choice") :group "choice" :reveal #(#(picture board) #(boat shelter)))
 (Beat "choose-sound" "choose-sound" rana.id
 "Rana asks for the soft rain sound. Faris taps the table as they practiced, then stops and waits. He asks where the boat should go. Rana points to the paper shelter, and Faris invites her to move the boat herself. She puts it beside the shelter. Reem notices that the sound stopped before Rana made her choice. A small sound cue card stays on the board to record which cue they used."
 "Rana chooses the rain sound and moves the boat beside the shelter." :pattern "choose the sound with ?thing" :after #("ask-choice") :group "choice" :reveal #(#(sound board) #(boat shelter)))
 (Beat "finish-picture" "finish-picture" faris.id
 "Faris continues the story from the shelter. Rana points to the boat and says ‘dry,’ and he lets that become the next part. The rain picture is still beside the scene, so Reem can see how the change was signaled. Faris says the picture did not choose the boat's destination; Rana did. Rana smiles and asks for another story when they are ready."
 "The picture signaled rain; Rana placed the boat at the shelter." :pattern "finish the picture story with ?thing" :after #("choose-picture") :group "ending")
 (Beat "finish-sound" "finish-sound" faris.id
 "Faris continues the story from the shelter. Rana points to the boat and says ‘dry,’ and he lets that become the next part. The sound cue card is beside the scene so Reem can see which cue they chose, although the sound itself has stopped. Faris says the sound did not choose the boat's destination; Rana did. Rana smiles and asks for another story when they are ready."
 "The sound signaled rain; Rana placed the boat at the shelter." :pattern "finish the sound story with ?thing" :after #("choose-sound") :group "ending")
 (Beat "ask-home" "ask-home" reem.id
 "You ask if there are more story pieces inside. Reem says the family home is private, but Faris brought these paper pieces outside for the game. They are enough to tell today's story. Rana can reach the board from where she sits, and Reem keeps the walking path clear. Faris says he can make another piece later if Rana wants one; there is no need for a visitor to go inside."
 "The family plays with paper pieces outside while the home remains private." :pattern "ask ?thing about the home" :after #("ask-faris"))
 (Beat "ask-wait" "ask-wait" faris.id
 "Faris practices giving a cue and then keeping his hands still. ‘I was going to move the boat as soon as I said rain,’ he says. Reem asks what Rana might want to decide first. Faris points to the shelter and says she might choose it, or leave the boat where it is. He agrees to ask instead of filling the pause for her. Rana touches the boat but leaves it on the board."
 "Faris practices pausing after a cue so Rana can choose the next move." :pattern "ask ?thing about waiting" :after #("ask-rana"))
 (Beat "ask-shelter" "ask-shelter" rana.id
 "Rana points to the small paper shelter. Faris asks if it is where the boat must go when rain comes. Rana shakes her head and puts a finger on the open part of the board. Reem says both places are available. Faris agrees that a cue can introduce rain without choosing for Rana. The shelter stays on the board and the boat remains in the sun during practice."
 "Rana can choose the shelter or another place after hearing the cue." :pattern "ask ?thing about the shelter" :after #("ask-rana"))
 (Beat "ask-two" "ask-two" reem.id
 "Reem explains why Faris will try the cues one at a time. If he shows the rain picture and makes the sound at once, he may not know which one Rana noticed. Rana points to the picture, then listens as Faris taps softly. Reem asks him to leave time after each test for her response. Faris agrees and keeps the boat in the same place for both tests."
 "Separate tests let Faris see Rana's response to each cue." :pattern "ask ?thing about trying both" :after #("ask-rana"))
 (Beat "ask-sun" "ask-sun" faris.id
 "Faris points to the sun card that starts the story. He says the rain will be a change from that starting point, not a claim about the real weather on East Avenue. Rana touches the sun and says ‘warm.’ Reem asks Faris to tell her before the story changes. He promises to use whichever cue she chooses and then give her time to decide what the boat does."
 "The sun is the start of the story; the cue will announce a change to rain." :pattern "ask ?thing about the sun" :after #("ask-rana"))
 (Beat "ask-stop" "ask-stop" reem.id
 "Reem asks what Rana can do if she does not like a cue. Faris says she can say stop or put a hand up, and he will stop the sound or put the picture down. Rana raises her hand and Faris immediately stops tapping. She lowers it and points at the boat. Reem says they can still choose the picture, the sound, or pause the story before deciding."
 "Rana can stop a cue, and Faris practices stopping when she raises a hand." :pattern "ask ?thing about stopping" :after #("test-sound"))
 (Beat "ask-decide" "ask-decide" faris.id
 "Faris asks what he should do after the chosen cue. Reem suggests he wait, then ask Rana where the boat should go. ‘She may point, say a word, or need another moment,’ Reem says. Faris practices asking without moving the paper boat. Rana points to the shelter, and he leaves the boat where it is for now. This is only practice; Rana can choose again in the story."
 "Faris will wait and ask Rana where the boat should go after the cue." :pattern "ask ?thing about the next choice" :after #("test-sound"))
 (Beat "ask-record" "ask-record" reem.id
 "Reem sets out a small card for each cue. The picture story can keep its picture cue card on the board; the sound story can use a sound card because the sound itself does not remain. Faris asks whether the card should also decide the boat's place. ‘No,’ Reem says. ‘It only tells us how you announced the change. Rana will choose where the boat goes.’"
 "A cue card can record how the change was announced without deciding the boat's place." :pattern "ask ?thing about the cue card" :after #("test-sound"))
 (Beat "ask-again" "ask-again" rana.id
 "Faris asks Rana if she wants to hear both cues again before choosing. She points to the rain picture, then asks for a soft tap. He shows one, puts it down, and makes the other sound. Rana says ‘both’ and laughs. Reem says she can still choose one for the next change; trying both did not make the choice for her. Faris waits with his hands away from the boat."
 "Rana can try both cues again before choosing one for the story." :pattern "ask ?thing to try again" :after #("test-sound"))
 (Beat "ask-picture" "ask-picture" rana.id
 "Reem asks Rana to point to the sun picture and then the rain picture. Rana touches each in turn. Faris asks whether he can leave both visible. Reem says yes, but he should show which one is the new part of the story rather than assume Rana knows from the cards alone. Rana points again to the boat, and Faris leaves it in place for the sound test."
 "Rana can distinguish the two pictures; Faris will show the selected change." :pattern "ask ?thing about the pictures" :after #("test-picture"))
 (Beat "ask-sound" "ask-sound" faris.id
 "Faris tries a loud tap and then stops. Rana covers an ear, so he asks if a softer sound would be better. Rana nods, and he taps gently. She says ‘rain’ and keeps her hand down. Reem reminds Faris that Rana can ask him to stop at any time. He agrees and lets her choose whether to use the sound at all."
 "Faris makes the rain sound softer after Rana covers an ear at a loud tap." :pattern "ask ?thing about the rain sound" :after #("test-sound")))
 :rooms [road.id] :cast {faris.id road.id rana.id road.id reem.id road.id} :props {board road.id boat board sun board rain None picture None sound None shelter board}
 :local {shelter (Entity "feature" "paper shelter" #("shelter") "A paper shelter where Rana can place the story boat.") board (Entity "feature" "story board" #("board") "A board for Faris and Rana's paper boat story.") boat (Entity "item" "paper story boat" #("boat") "Faris's separate paper boat for the story.") sun (Entity "item" "sun picture" #("sun") "A sun picture for the start of the story.") rain (Entity "item" "rain picture" #("rain picture") "A picture Faris can show when rain comes in the story.") picture (Entity "feature" "picture cue place" #("picture place") "A card showing Faris used the rain picture.") sound (Entity "feature" "sound cue place" #("sound place") "A card showing Faris used the rain sound.")}
 :fixtures [board boat sun rain picture sound shelter] :open-holders {board "on" shelter "on"} :aliases {faris.id #("faris") rana.id #("rana") reem.id #("reem")}
 :answers {"story" story-answer "cue" cue-answer "choice" choice-answer} :village village))
(setv entry-room road.id anchor-facts #("east-avenue" "eastgate-21-east-avenue" "faris-moss" "rana-moss" "reem-moss") walkthroughs {"finish-picture" #("ask faris about the story" "ask rana about the boat" "test the picture with faris" "test the sound with faris" "ask rana about the cue" "choose the picture with rana" "finish the picture story with faris") "finish-sound" #("ask faris about the story" "ask rana about the boat" "test the picture with faris" "test the sound with faris" "ask rana about the cue" "choose the sound with rana" "finish the sound story with faris")})
(setv optional-walkthroughs {"finish-sound" #("ask faris about the story" "ask reem about the home" "ask rana about the boat" "ask faris about waiting" "ask rana about the shelter" "ask reem about trying both" "ask faris about the sun" "test the picture with faris" "ask rana about the pictures" "test the sound with faris" "ask faris about the rain sound" "ask reem about stopping" "ask faris about the next choice" "ask reem about the cue card" "ask rana to try again" "ask rana about the cue" "choose the sound with rana" "finish the sound story with faris")})
(when (and (= __name__ "__main__") (in "--play" sys.argv)) (play-connected story-type))
