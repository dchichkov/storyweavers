"Faris tests a paper bridge above his toy boat."
(import sys)
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item play-connected])
(setv village (Village) boat (village.fact "faris-moss-toy-boat") faris (village.fact "faris-moss")
      reem (village.fact "reem-moss") ciro (village.fact "ciro-lane") home (village.one faris.id "home")
      street (village.one home.id "street") tray "faris-bridge-tray" bridge "faris-paper-bridge"
      feet "faris-bridge-feet" flag "faris-paper-flag" card "faris-bridge-card")
(assert (= (boat.one "owner") faris.id))
(assert (= (get boat.fields "use") "float"))
(assert (boat.allowed? "lend" faris.id))
(assert (not (boat.allowed? "take" ciro.id)))
(assert (in reem.id (faris.targets "parent")))
(assert (= (get ciro.fields "age") 15))
(setv entry-room street.id anchor-facts #("faris-moss-toy-boat" "faris-moss" "reem-moss" "ciro-lane" "eastgate-21-east-avenue" "east-avenue"))
(defn outcome [w]
 (cond (in "lower-finished" w.story) "Faris lowered the paper flag and floated his boat beneath the bridge. The flag is folded."
       (in "raise-finished" w.story) "Faris raised the paper bridge and floated his boat beneath it with the flag upright. The bridge needs its paper feet."
       True "The boat has not yet passed beneath the bridge."))
(defn result [w] (if (in "test-fit" w.story) "The upright flag touches the low paper bridge; the boat itself fits beneath it." "The boat and flag have not yet been checked against the bridge."))
(setv story-type
 (connected-story "A Flag Under the Bridge" street.id
  "Faris has a toy boat, a paper flag, and a low paper bridge over a shallow tray of water on East Avenue. The boat fits beneath the bridge, but the flag touches it. Ciro suggests folding the flag; Reem suggests raising the bridge on two paper feet. Faris wants to choose what changes before the boat moves."
  "Test the height, choose a change Faris accepts, and float the boat without touching the bridge."
  {"lower-finished" #("folded-flag" "The boat passed under with its flag folded.") "raise-finished" #("raised-bridge" "The boat passed under with the bridge raised.")}
  #((Beat "heard" "ask-boat" faris.id
      "Faris sets his toy boat beside the tray. ‘It is mine. I will move it on the water, and you can help me test the bridge.’ He points to a paper flag resting in the boat. Ciro asks before touching it. Reem says the group can compare the heights while the boat is dry, then choose one change."
      "Faris owns the boat and will move it himself." :pattern "ask ?thing about the boat")
    (Beat "test-fit" "test-fit" bridge
      "Faris holds the boat still beside the low paper bridge. The boat fits under the opening, but its upright paper flag touches the top. Ciro asks whether pushing would help. ‘It would bend the bridge without telling us what fits,’ Reem says. Faris keeps the boat dry and sets it back on the tray edge."
      "The boat fits, but the upright flag touches the low bridge." :after #("heard") :pattern "test the height of ?thing")
    (Beat "water-test" "test-water" faris.id
      "Faris sets his boat on the still water and lets go. It floats with the flag upright. He moves it toward the bridge and stops when the flag reaches the top. A small wave makes the boat rise and fall against the paper, so he brings it back instead of pushing. ‘We need room for the moving boat, not just a fit while I hold it,’ he says."
      "Faris floated the boat and saw the flag touch as the water moved." :after #("test-fit") :reveal #(#(boat.id tray) #(flag boat.id)) :pattern "test the boat on water with ?thing")
    (Beat "wait-water" "wait-water" reem.id
      "Reem asks everyone to wait until the water is still again. Faris watches the last small wave reach the edge of the tray. He lifts his boat out himself before changing the bridge or flag. Ciro says they should leave a little space above the flag, since the boat moved on the water even when no one touched it."
      "The group waited for still water and allowed space for the boat to move." :after #("water-test") :reveal #(#(boat.id faris.id)) :pattern "wait for the water with ?thing")
    (Beat "ask-owner-detail" "ask-owner-detail" faris.id
      "Faris says the toy boat belongs to him and normally stays at home. He brought it to the tray and will move it on the water. Ciro can ask to handle it another time, but today he will help by looking from the side. Reem agrees to ask before changing the paper flag as well."
      "Faris owns and moves the boat in this test." :after #("wait-water") :pattern "ask ?thing who owns the boat")
    (Beat "ask-dry-detail" "ask-dry-detail" ciro.id
      "Ciro says the dry check let them see the flag touching without moving water. Faris then tried it afloat and saw a small wave lift the flag into the bridge. The two looks answer different questions: one shows the still height, and the other shows what happened on the water. Neither requires pushing the paper bridge."
      "The dry and water checks showed different parts of the fit." :after #("wait-water") :pattern "ask ?thing why they checked it dry")
    (Beat "ask-water-detail" "ask-water-detail" reem.id
      "Reem says the tray is shallow and sits clear of the public path. A moving boat can rise on a small wave even if no one is touching it. Faris asks to wait for the water to settle before the next run. Ciro keeps the paper card away from the tray while they wait."
      "The group will wait for still water and keep paper clear of the tray." :after #("wait-water") :pattern "ask ?thing about the water")
    (Beat "ask-flag-detail" "ask-flag-detail" faris.id
      "Faris made the paper flag for his boat. A fold would make it lower, but it would leave a line even if opened again. He does not want someone else to crease it before he agrees. Reem asks him to check that a fold would not cover the picture he drew."
      "A folded flag stays with the boat but keeps a crease." :after #("wait-water") :pattern "ask ?thing about the flag")
    (Beat "ask-feet-detail" "ask-feet-detail" reem.id
      "Reem shows two separate paper feet that can hold the bridge higher. They must sit level and stay away from the water. Ciro asks if they travel with the bridge when it is moved. “We would need to set them again,” Reem says. The flag could stay upright, but the bridge would depend on the extra pieces."
      "Two paper feet can raise the bridge but must be set again if it moves." :after #("wait-water") :pattern "ask ?thing about the paper feet")
    (Beat "ask-path-detail" "ask-path-detail" ciro.id
      "Ciro walks around the tray and checks that a neighbor can pass on East Avenue. He moves a bag away from the edge. Faris can reach the boat without leaning across the paper bridge. Reem leaves a dry place for the card so its words do not run into the water."
      "The tray and drawing card leave the public path clear." :after #("wait-water") :pattern "ask ?thing about the path")
    (Beat "ask-push-detail" "ask-push-detail" faris.id
      "Faris pushes a spare strip of paper gently and sees its edge bend. “If I pushed the flag into the bridge, I would change it before choosing,” he says. Ciro agrees to watch rather than help by pushing. The boat will be stopped if the flag touches, and Faris will decide what to change."
      "Faris will stop rather than push the flag into the bridge." :after #("wait-water") :pattern "ask ?thing about pushing")
    (Beat "ask-card-detail" "ask-card-detail" reem.id
      "Reem offers a card for the result. If the flag is folded, she can write that the bridge stayed low. If the bridge is raised, she can write that two feet held it. Faris says a card should name the change, because a later player may otherwise think the boat passed in the first setup."
      "The card will name the actual change used in the test." :after #("wait-water") :pattern "ask ?thing what to write")
    (Beat "ask-space-detail" "ask-space-detail" ciro.id
      "Ciro holds a finger above the flag without touching it. The water test showed a little movement, so just touching the top is not enough room. Reem asks him to look from the side after the chosen change. Faris will move the boat only after Ciro says what he can see."
      "The group will leave space above the moving flag." :after #("wait-water") :pattern "ask ?thing about space above")
    (Beat "ask-retry-detail" "ask-retry-detail" faris.id
      "Faris wants to try both changes eventually. Reem says he can choose the other method another day, but should reset the flag and bridge before comparing. A crease cannot be made to disappear, and paper feet take separate pieces. Ciro says they will write which setup was used rather than call both runs the same."
      "A later comparison needs the setup and remaining crease named." :after #("wait-water") :pattern "ask ?thing about another run")
    (Beat "ask-lend-detail" "ask-lend-detail" faris.id
      "Faris says he may lend his boat for another game, but today he will move it himself. Ciro says watching the height is a real job too. Reem will keep the paper bridge steady without touching the moving boat. They agree each person has a role before the next run."
      "Faris moves his boat; Ciro watches and Reem tends the bridge." :after #("wait-water") :pattern "ask ?thing about lending")
    (Beat "ask-choice-detail" "ask-choice-detail" ciro.id
      "Ciro points to the flag and then the bridge. Folding leaves a line in the flag but keeps the low bridge. Raising leaves the flag upright but uses two feet that need to be kept with the bridge. Faris says both are small changes, and he still wants to choose which one his game uses."
      "Faris chooses between a flag crease and two extra bridge feet." :after #("wait-water") :pattern "ask ?thing what each change costs")
    (Beat "ask-count-detail" "ask-count-detail" reem.id
      "Reem places two paper pieces beside the bridge, one for each end. Faris asks why one will not do. She tips a spare strip on a single piece and the other end stays low. With two pieces under its ends, it can sit level. They keep the test pieces dry until Faris chooses."
      "Two feet can raise both ends of the paper bridge." :after #("wait-water") :pattern "ask ?thing how many feet")
    (Beat "ask-wait-detail" "ask-wait-detail" faris.id
      "Faris says he will stop the boat before the opening if he sees the flag touch. Ciro can say “stop” if he sees it first. Reem agrees not to move the bridge while the boat is under it. They try the words once with the boat out of the water."
      "Either player can call stop before the boat touches the bridge." :after #("wait-water") :pattern "ask ?thing how to stop")
    (Beat "hear-choice" "ask-choice" faris.id
      "Ciro offers to fold the paper flag down. Reem offers to put a paper foot beneath each side of the bridge. The first choice leaves a crease in the flag; the second uses two extra pieces and leaves the bridge higher than before. Faris says either is possible, but he wants to choose before anyone changes his flag or the bridge."
      "Faris can fold his flag or raise the bridge on paper feet." :after #("wait-water") :pattern "ask ?thing about the two changes")
    (Beat "lower-choice" "choose-lower" faris.id
      "Faris chooses to fold his flag. He folds the upper part himself and checks that it does not cover the little picture below. Ciro leaves the bridge at its first height. Reem asks Faris if he is ready for the crease to stay. He says yes and places the boat on the water."
      "Faris folded his own flag and accepted the crease." :after #("hear-choice") :group "change" :reveal #(#(flag boat.id) #(boat.id tray)) :pattern "choose the folded flag with ?thing")
    (Beat "lower-check" "check-lower" ciro.id
      "Ciro watches from the side while Faris brings the boat slowly toward the bridge. The folded flag clears the top. Ciro does not push the boat; Faris stops it just before the opening to check the line. Reem keeps the paper card away from the water."
      "The folded flag cleared the top during a slow approach." :after #("lower-choice") :pattern "check the folded flag with ?thing")
    (Beat "lower-finished" "float-lower" faris.id
      "Faris floats the boat through the low opening. The folded flag does not touch the bridge. He lifts the boat out and opens the flag; the crease remains. Ciro says the bridge stayed at its first height, and Reem writes that on the card. Faris keeps his boat and flag."
      "The boat passed under the unchanged bridge; the flag keeps its crease." :after #("lower-check") :reveal #(#(boat.id faris.id) #(card reem.id)) :pattern "float the folded flag with ?thing")
    (Beat "raise-choice" "choose-raise" faris.id
      "Faris chooses to raise the bridge and keep his flag upright. Reem sets a paper foot beneath each side, away from the water. Ciro checks that both ends sit at the same height. The bridge now takes two extra pieces and must be set up again if moved. Faris places his boat on the water."
      "Reem raised the bridge on two paper feet, leaving Faris's flag upright." :after #("hear-choice") :group "change" :reveal #(#(feet street.id) #(bridge feet) #(flag boat.id) #(boat.id tray)) :pattern "choose the raised bridge with ?thing")
    (Beat "raise-check" "check-raise" ciro.id
      "Ciro checks each paper foot without moving the boat. The bridge sits level, and the upright flag clears the top when Faris holds the boat beside it. Reem asks whether the feet are part of the bridge. ‘For this test they are,’ Faris says. He brings the boat to the opening slowly."
      "The two feet hold the bridge level and the upright flag clears it." :after #("raise-choice") :pattern "check the raised bridge with ?thing")
    (Beat "raise-finished" "float-raise" faris.id
      "Faris floats his boat through the raised bridge without folding the flag. Reem writes ‘two paper feet’ on the card so the next player knows what held it up. Ciro leaves the feet with the bridge. Faris lifts his boat out; the flag stays upright, but the bridge now depends on its extra pieces."
      "The boat passed with its flag upright under the bridge on two feet." :after #("raise-check") :reveal #(#(boat.id faris.id) #(card reem.id)) :pattern "float under the raised bridge with ?thing"))
  :rooms [street.id] :cast {faris.id street.id reem.id street.id ciro.id street.id}
  :props {boat.id faris.id tray street.id bridge street.id feet None flag street.id card street.id}
  :local {tray (Entity "feature" "the water tray" #("tray") "A shallow tray for Faris's toy boat.") bridge (Entity "feature" "the paper bridge" #("bridge") "A paper bridge above the tray.") flag (Entity "item" "the paper flag" #("flag") "A paper flag that can stand or fold.") card (Entity "item" "the bridge test card" #("card") "A card for what changed in the test.")
          feet (Entity "feature" "the paper feet" #("feet") "Two paper feet beside the tray hold the ends of the bridge.")}
  :fixtures [boat.id tray bridge feet flag card] :open-holders {tray "in" feet "on" boat.id "in"} :aliases {faris.id #("faris") reem.id #("reem") ciro.id #("ciro") boat.id #("boat")}
  :answers {"how did the boat pass" outcome "what did the height test show" result "where is the boat" (fn [w] (at-item w boat.id)) "where is the test card" (fn [w] (at-item w card))
            "what holds the bridge" (fn [w] (if (= (get w.positions bridge) feet) "Two paper feet hold the bridge." "The bridge is at its first height."))} :village village))
(setv walkthroughs {"lower-finished" #("ask faris about the boat" "test the height of bridge" "test the boat on water with faris" "wait for the water with reem" "ask faris about the two changes" "choose the folded flag with faris" "check the folded flag with ciro" "float the folded flag with faris")
 "raise-finished" #("ask faris about the boat" "test the height of bridge" "test the boat on water with faris" "wait for the water with reem" "ask faris about the two changes" "choose the raised bridge with faris" "check the raised bridge with ciro" "float under the raised bridge with faris")})
(setv optional-walkthroughs {"raise-finished" #("ask faris about the boat" "test the height of bridge" "test the boat on water with faris" "wait for the water with reem" "ask faris who owns the boat" "ask ciro why they checked it dry" "ask reem about the water" "ask faris about the flag" "ask reem about the paper feet" "ask ciro about the path" "ask faris about pushing" "ask reem what to write" "ask ciro about space above" "ask faris about another run" "ask faris about lending" "ask ciro what each change costs" "ask reem how many feet" "ask faris how to stop" "ask faris about the two changes" "choose the raised bridge with faris" "check the raised bridge with ciro" "float under the raised bridge with faris")})
(when (and (= __name__ "__main__") (in "--play" sys.argv)) (play-connected story-type))
