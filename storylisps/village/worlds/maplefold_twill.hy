"Twill's walk and Ray's choice of where to pause."
(import sys)
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item play-connected])
(setv village (Village) twill (village.fact "maplefold-twill") lead (village.fact "maplefold-twill-lead")
      tom (village.fact "tom-soto") ray (village.fact "ray-soto") mina (village.fact "mina-soto")
      drive (village.fact "maple-drive") red (village.fact "red-sill") elm (village.fact "elm-turn")
      card "twill-walk-card" leaf "twill-leaf-card" bench "twill-pause-bench")
(assert (= (twill.one "owner") tom.id))
(assert (= (lead.one "owner") tom.id))
(assert (= (lead.one "used-with") twill.id))
(assert (lead.allowed? "shift" tom.id))
(assert (not (lead.allowed? "take" ray.id)))
(assert (in tom.id (ray.targets "parent")))
(assert (in mina.id (ray.targets "parent")))
(assert (in red.id (drive.targets "joins")))
(assert (in elm.id (drive.targets "joins")))
(setv entry-room drive.id anchor-facts #("maplefold-twill" "maplefold-twill-lead" "tom-soto" "ray-soto" "mina-soto" "maple-drive" "red-sill" "elm-turn"))
(defn outcome [w]
 (cond (in "red-finished" w.story) "Tom and Ray paused with Twill on Red Sill so Twill could smell the leaves. They saved the shelter visit for another walk."
       (in "elm-finished" w.story) "Tom and Ray walked with Twill to Elm Turn and rested by the shelter. They left the longer leaf stop for another day."
       True "The group has not yet finished the chosen walk."))
(defn plan [w]
 (cond (in "red-choice" w.story) "The group chose the Red Sill leaf stop, with Tom holding Twill's lead."
       (in "elm-choice" w.story) "The group chose the Elm Turn shelter and a rest, with Tom holding Twill's lead."
       True "The group has not yet chosen which walk to take."))
(setv story-type
 (connected-story "Twill Chooses a Pause" drive.id
  "On Maple Drive, Tom is ready to walk his dog Twill. Ray wants to draw leaves on Red Sill, while Mina hopes the group can reach the shelter on Elm Turn before her next task. Tom says there is time for one unhurried stop, not both. Twill is on Tom's lead and has paused to sniff by the path."
  "Notice what Twill needs, choose one walk, and give the people and dog a real pause."
  {"red-finished" #("leaf-pause" "Twill has time to sniff and Ray draws a leaf.") "elm-finished" #("shelter-pause" "The group reaches the shelter and rests together.")}
  #((Beat "heard" "ask-walk" tom.id
      "Tom holds Twill's lead and waits while the dog sniffs. ‘Twill is mine and I will handle the lead. We have time for a slow leaf stop on Red Sill or a walk to Elm Turn's shelter, not both before Mina needs to leave.’ Ray asks whether Twill gets a choice. Tom says they will watch the dog and can pause or turn back if needed."
      "Tom will handle Twill's lead and the group has time for one stop." :pattern "ask ?thing about the walk")
    (Beat "hear-ray" "ask-ray" ray.id
      "Ray shows a pencil and a small card. ‘I want to draw a leaf while Twill smells around it. I can do that on Red Sill without picking it up.’ Mina says she would like the shelter seat, but can save it for another day. Tom asks the group to choose before setting off, so no one has to hurry Twill to make two plans fit."
      "Ray wants to draw a leaf; Mina would value a shelter seat." :after #("heard") :pattern "ask ?thing about the leaf")
    (Beat "ask-lead-detail" "ask-lead-detail" tom.id
      "Tom says the lead belongs to him and is used with Twill. He will hold it on this walk; Ray may ask if he wants to help another time. Mina says the lead should not stretch across the public path. Tom keeps Twill close enough for passersby to move past while leaving room for the dog to sniff."
      "Tom will hold his own lead and keep the path clear." :after #("hear-ray") :pattern "ask ?thing about the lead")
    (Beat "ask-pace-detail" "ask-pace-detail" tom.id
      "Twill stops at the edge of the path. Tom waits rather than pulling the dog on. “This is a walk with Twill, not a race against the clock,” he says. Ray asks what happens if the pause takes a long time. Tom says they can make the human stop shorter or turn back; the dog does not have to hurry to save the plan."
      "Tom will adjust the human plan to Twill’s pace." :after #("hear-ray") :pattern "ask ?thing about a pause")
    (Beat "ask-leaf-detail" "ask-leaf-detail" ray.id
      "Ray wants to try drawing what he actually sees rather than a leaf from memory. He likes the little uneven edge that is hard to remember later. Mina says that will take time, and Ray agrees not to promise a quick sketch. If they choose the shelter today, he can leave a blank place on the card for another walk."
      "Ray wants time to draw an observed leaf and can save a blank space if needed." :after #("hear-ray") :pattern "ask ?thing why the leaf matters")
    (Beat "ask-seat-detail" "ask-seat-detail" mina.id
      "Mina says a seat will help her rest before her next task. She does not want the others to give up a walk for her if she can rest at home instead. Tom asks whether the public shelter is a place she would enjoy, rather than treating it as a requirement. “Yes,” she says. “I would enjoy the change of view.”"
      "Mina would enjoy resting at the shelter but can rest at home." :after #("hear-ray") :pattern "ask ?thing about the shelter seat")
    (Beat "ask-time-detail" "ask-time-detail" mina.id
      "Mina has enough time for one unhurried stop and the return, but not a long leaf drawing followed by a full rest at the shelter. She does not know the exact minute each will take. Tom says they should choose what to save rather than make a schedule that assumes Twill will walk at a fixed speed."
      "The group has time for one unhurried stop, with no exact walking time promised." :after #("hear-ray") :pattern "ask ?thing about the time")
    (Beat "ask-route-detail" "ask-route-detail" tom.id
      "Tom points toward Red Sill in one direction and Elm Turn in another. Both connect to Maple Drive; neither plan requires entering a private home or a shop. Ray asks whether choosing one makes the other unavailable forever. Tom says they can come back another day, but today Mina needs to know which stop to expect."
      "Red Sill and Elm Turn both connect to Maple Drive." :after #("hear-ray") :pattern "ask ?thing about the streets")
    (Beat "ask-draw-detail" "ask-draw-detail" ray.id
      "Ray says he can sit to one side of the path and draw a leaf where it has fallen. He will not pick it up merely to hold it in front of Twill. Mina asks what happens if the dog moves away before he finishes. “I can draw another leaf or finish from memory and say which,” Ray replies."
      "Ray can draw without moving the leaf or directing Twill." :after #("hear-ray") :pattern "ask ?thing how to draw a leaf")
    (Beat "ask-dog-detail" "ask-dog-detail" tom.id
      "Tom says Twill may sniff, stop, or show that the walk should be shorter. The people choose a direction, but that is not a promise that the dog will behave on command. Ray asks whether he can call Twill over for the drawing. Tom says not during a sniffing pause; he will watch the lead and let Twill move at a comfortable pace."
      "The chosen route does not require Twill to perform for the group." :after #("hear-ray") :pattern "ask ?thing what twill may choose")
    (Beat "ask-space-detail" "ask-space-detail" mina.id
      "Mina walks around the place where Twill is sniffing and finds a clear way past. Tom shortens his hold enough that the lead does not cross the path, without dragging the dog away. Ray moves his drawing card to the side. Mina says the group can enjoy a pause and still leave room for a neighbor."
      "The group can leave room on the public path during a pause." :after #("hear-ray") :pattern "ask ?thing about the path")
    (Beat "ask-finish-detail" "ask-finish-detail" ray.id
      "Ray wants to show Mina whatever he makes. If he draws the leaf, he will say where he saw it. If he saves a blank place, he will not fill it with a made-up account of this walk. Mina agrees that a blank space can be a useful reminder rather than a failed drawing. Tom checks that the card fits Ray’s pocket."
      "Ray will distinguish an observed leaf from a future plan." :after #("hear-ray") :pattern "ask ?thing what happens afterward")
    (Beat "ask-return-detail" "ask-return-detail" tom.id
      "Tom says either street connects directly back to Maple Drive. He will return at Twill’s pace and can turn back early if the dog needs to. Mina asks whether choosing the shelter means staying for a full rest no matter what. “No,” Tom says. “The plan is a place to try, not a reason to ignore Twill.”"
      "Tom can shorten either route if Twill needs to return." :after #("hear-ray") :pattern "ask ?thing about getting home")
    (Beat "ask-choice-detail" "ask-choice-detail" mina.id
      "Mina asks Ray what he would miss if they choose the shelter. “A real leaf to draw today,” he says. Ray asks her the same question about Red Sill. “A rest somewhere other than home.” Neither says the other need is unimportant. Tom suggests choosing one and naming the other as a future possibility, not a promise."
      "Ray and Mina named what each plan gives up." :after #("hear-ray") :pattern "ask ?thing how to decide")
    (Beat "red-choice" "choose-red" ray.id
      "The group chooses the Red Sill leaf stop. Mina gives up the shelter visit today and agrees to rest at home before her task. Tom keeps Twill's lead and walks at the dog's pace. Ray takes his card and promises not to pull Twill toward a particular leaf."
      "The group chose the leaf stop and saved the shelter visit for later." :after #("hear-ray") :group "walk" :reveal #(#(tom.id red.id) #(ray.id red.id) #(twill.id red.id) #(lead.id tom.id) #(card red.id)) :pattern "choose the leaf walk with ?thing")
    (Beat "red-look" "notice-leaf" ray.id
      "On Red Sill, Twill pauses near a dry leaf. Tom gives the dog room on the lead without letting it trail across the path. Ray sits on a low clear edge and draws the leaf's outline. He asks if Twill should move so he can see it better. ‘We can wait or draw a different leaf,’ Tom says. Ray waits."
      "Twill sniffed while Ray drew without moving the dog for a better view." :after #("red-choice") :reveal #(#(leaf red.id)) :pattern "notice the leaf with ?thing")
    (Beat "red-test" "check-drawing" ray.id
      "Twill moves on, and Ray checks his outline against the leaf. One side is rounder than he remembered. He adds a short line instead of claiming the first outline was exact. Tom says the dog has had a real pause, not a timed task to finish for the drawing. Ray writes ‘Red Sill leaf’ on the card and leaves the leaf where it fell."
      "Ray revised his drawing after Twill moved on and left the real leaf in place." :after #("red-look") :pattern "check the drawing with ?thing")
    (Beat "red-finished" "finish-red" tom.id
      "Tom and Ray walk back with Twill. Ray keeps the leaf card and tells Mina that the shelter is still waiting for another day. Twill had time to sniff and Tom kept the lead. Mina likes the card and asks Ray to show her where the real leaf lay rather than saying every leaf on the street has the same shape."
      "The leaf walk is complete; the shelter visit remains for another day." :after #("red-test") :reveal #(#(twill.id drive.id) #(tom.id drive.id) #(ray.id drive.id) #(card ray.id)) :pattern "finish the leaf walk with ?thing")
    (Beat "elm-choice" "choose-elm" mina.id
      "The group chooses the shelter. Ray saves his leaf drawing for another day, and Mina joins Tom and Twill on the walk. Tom keeps the lead. They agree not to hurry the dog to reach the seat: if Twill needs to stop, they will stop and accept a shorter rest there."
      "The group chose the shelter and agreed not to hurry Twill." :after #("hear-ray") :group "walk" :reveal #(#(tom.id elm.id) #(ray.id elm.id) #(mina.id elm.id) #(twill.id elm.id) #(lead.id tom.id) #(bench elm.id)) :pattern "choose the shelter walk with ?thing")
    (Beat "elm-pause" "rest-shelter" mina.id
      "At Elm Turn, Mina sits at the clear place beside the public shelter. Tom keeps the lead loose enough for Twill to settle near him without blocking the path. Ray checks that another visitor can pass the seat. Twill stops to smell the ground, then lies beside Tom. The rest is shorter than a leaf stop would have been, but Mina has her seat."
      "Mina rested by the shelter while Tom kept Twill beside him and the path clear." :after #("elm-choice") :pattern "rest at the shelter with ?thing")
    (Beat "elm-plan" "plan-leaf" ray.id
      "Ray draws a small empty square on his card and labels it for the Red Sill leaf on another day. He does not pretend to know what the leaf will look like then. Mina says she can come if her next task allows, and Tom says Twill's pace will still decide how far they go. Ray puts the card in his pocket."
      "Ray saved a blank place for a later leaf drawing without predicting the walk." :after #("elm-pause") :reveal #(#(card ray.id)) :pattern "plan another leaf walk with ?thing")
    (Beat "elm-finished" "finish-elm" tom.id
      "Tom brings Twill and the group back along Maple Drive. Mina had a seat and can leave for her task. Ray still has a blank place on his card rather than a finished leaf drawing. Tom keeps Twill's lead in his hand on the return and thanks Ray for letting the dog set the pace."
      "The shelter walk is complete; Ray's leaf drawing is saved for another day." :after #("elm-plan") :reveal #(#(twill.id drive.id) #(tom.id drive.id) #(ray.id drive.id) #(mina.id drive.id) #(lead.id tom.id)) :pattern "finish the shelter walk with ?thing"))
  :rooms [drive.id red.id elm.id] :cast {tom.id drive.id ray.id drive.id mina.id drive.id twill.id drive.id}
  :props {lead.id tom.id card None leaf None bench None}
  :local {card (Entity "item" "Ray's walk card" #("card") "A small card for a leaf drawing.") leaf (Entity "feature" "the fallen leaf" #("leaf") "A dry leaf on Red Sill.") bench (Entity "feature" "the shelter seat" #("seat" "bench") "A place to rest beside the public shelter.")}
  :fixtures [lead.id card leaf bench twill.id] :aliases {tom.id #("tom") ray.id #("ray") mina.id #("mina") twill.id #("twill") lead.id #("lead")}
  :answers {"what happened on the walk" outcome "which walk was chosen" plan "where is twill" (fn [w] (at-item w twill.id)) "where is the walk card" (fn [w] (at-item w card))} :village village))
(setv walkthroughs {"red-finished" #("ask tom about the walk" "ask ray about the leaf" "choose the leaf walk with ray" "go to red sill" "notice the leaf with ray" "check the drawing with ray" "finish the leaf walk with tom")
 "elm-finished" #("ask tom about the walk" "ask ray about the leaf" "choose the shelter walk with mina" "go to elm turn" "rest at the shelter with mina" "plan another leaf walk with ray" "finish the shelter walk with tom")})
(setv optional-walkthroughs {"red-finished" #("ask tom about the walk" "ask ray about the leaf" "ask tom about the lead" "ask tom about a pause" "ask ray why the leaf matters" "ask mina about the shelter seat" "ask mina about the time" "ask tom about the streets" "ask ray how to draw a leaf" "ask tom what twill may choose" "ask mina about the path" "ask ray what happens afterward" "ask tom about getting home" "ask mina how to decide" "choose the leaf walk with ray" "go to red sill" "notice the leaf with ray" "check the drawing with ray" "finish the leaf walk with tom")})
(when (and (= __name__ "__main__") (in "--play" sys.argv)) (play-connected story-type))
