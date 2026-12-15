"Oat's stopping places on Bell Green."
(import sys)
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [at-item connected-story play-connected])
(setv v (Village) oat (v.fact "coppermead-oat") june (v.one oat.id "owner")
 lead (v.fact "coppermead-oat-lead") home (v.one oat.id "home") green (v.one home.id "street")
 hut (v.fact "pond-watch-hut") steps (v.fact "pond-watch-hut-reed-steps") marker (v.fact "pond-watch-hut-reed-steps-location-marker")
 bench (v.fact "pond-watch-hut-log-bench") brush (v.fact "pond-watch-hut-log-bench-bench-brush")
 card (v.fact "pond-watch-hut-kit-route-card")
 strip "oat-walk-strip" bowl "oat-walk-water" mat "oat-walk-mat" note "oat-walk-note" stone "oat-walk-stone")
(assert (= (get oat.fields "species") "dog"))
(assert (= (lead.one "owner") june.id))
(assert (= (lead.one "used-with") oat.id))
(assert (lead.allowed? "shift" june.id))
(assert (not (lead.allowed? "take" "selma-kaur")))
(assert (= (v.initial-placement lead.id) #(home.id "hook")))
(assert (= (get hut.fields "access") "public"))
(assert (= (hut.one "street") green.id))
(assert (hut.allowed? "manage" june.id))
(for [item [marker brush card]]
 (assert (= (item.one "owner") hut.id))
 (assert (item.allowed? "shift" june.id))
 (assert (not (item.allowed? "take" "selma-kaur"))))

(defn route-answer [w]
 (cond (in "short-walk" w.story) "June and Oat take a short walk to the marked top step, stopping before Oat pulls toward the reeds."
       (in "bench-break" w.story) "June and Oat rest beside Log Bench, then return along Bell Green at Oat's pace."
       (in "wait-at-home" w.story) "June takes Oat home for water and tries the walk another time; no trip to the steps is promised today."
       True "June is still learning where Oat wants to stop."))
(defn choice-answer [w]
 (cond (in "choose-walk" w.story) "June chose to test a short walk on the lead. The home-water plan is no longer today's route."
       (in "choose-water" w.story) "June chose to return for water before trying another walk."
       True "June has not chosen whether to try the walk or return for water."))
(defn dog-answer [w]
 (cond (in "wait-at-home" w.story) "Oat is resting with June at their home on Bell Green."
       (in "short-walk" w.story) "Oat is with June at Reed Steps, on the dry top step."
       (in "bench-break" w.story) "Oat is with June beside Log Bench."
       True "Oat is with June while they test the plan."))
(setv story-type
 (connected-story "Oat Stops to Look" green.id
  (+ "June comes down " green.name " with Oat's lead in her hand. Its loose end rests at her feet while she waits. Her young dog has stopped at the same patch of ground for the third time. A child is waiting at the top of the pond steps to show June a drawing, but Oat plants all four feet and watches the reeds instead of following. June does not pull. ‘I can't tell whether he wants water, a rest, or a closer look,’ she says. ‘If I hurry him, I won't learn which.’")
  "Help June notice what Oat does and choose a walk or a return for water."
  {"short-walk" #("the-short-way-to-the-steps" "Oat pauses once more, then follows June to the marked top step. The child shows the drawing from a safe distance. June has time to look because Oat has time to stop.")
   "bench-break" #("a-rest-before-the-return" "Oat settles beside the bench while June watches the door for other visitors. After a while he stands on his own. June leaves the steps for another day and walks back with him.")
   "wait-at-home" #("water-and-another-day" "Oat drinks, then lies down at June's feet. She puts the drawing appointment off until tomorrow. ‘I would rather arrive late with a dog who can rest,’ she says, ‘than drag him somewhere to prove we went.’")}
  #((Beat "ask-june" "ask-about-oat" june.id
     (+ "‘He is only " (str (get oat.fields "age")) ",’ June says. ‘Some days a small thing holds his attention for a long time.’ Oat looks from the reeds to June and then back again. You ask whether he usually stops here. ‘Sometimes. I haven't worked out whether the stopping means the same thing each time.’ June holds the lead loosely and gives him room to look, without letting him cross the path.")
     "June does not assume every stop means the same thing and keeps Oat on a loose lead." :pattern "ask ?thing about oat")
    (Beat "look-dog" "watch-oat" oat.id
     (+ "Oat's " (oat.attribute "coat" "spring-morning") " coat moves as he turns his head. He sniffs the ground, looks toward the reeds, and then looks back at June. When she takes a small step, he follows and stops again. June notices that he is not pulling. ‘That's different from when he sees something he wants to chase,’ she says. ‘Let's wait before we decide for him.’")
     "Oat follows a small step but stops again to look; he is not pulling." :after #("ask-june") :pattern "watch ?thing")
    (Beat "check-lead" "ask-about-lead" lead.id
     (+ "The " (lead.attribute "hue" "spring-morning") " lead belongs to June and is used with Oat. She brought it from its hook at home and is holding one end; the loose loop rests at her feet. ‘I'll keep hold,’ she says when you offer a hand. ‘You can help me watch the path instead.’ You step to the side so a person can pass. Oat looks at the passerby and stays beside June.")
     "June brought and holds her own lead; the visitor helps watch the path." :after #("look-dog") :pattern "ask june about ?thing")
    (Beat "offer-water" "discuss-water" june.id
     "You ask when Oat last drank. ‘Before we left, but I can take him back for more,’ June says. She points to the home end of Bell Green. ‘Or we can try a very short walk and turn back as soon as he asks to stop. I don't want to promise the child we'll reach the steps unless Oat is ready.’ You agree to choose one plan and tell the child honestly what happened."
     "June offers a return for water or a short walk with permission to turn back." :after #("check-lead") :pattern "discuss water with ?thing")
    (Beat "choose-walk" "choose-short-walk" june.id
     "‘Let's try a few steps, then ask again,’ you say. June checks the path and invites Oat forward. He walks beside her to the next stone, stops, and looks at the hut. June stops too. ‘We can still turn back,’ she says. ‘Choosing a short walk is not a promise to finish a long one.’ You mark the first stopping place on a scrap so you can compare what he does farther on."
     "June chooses a short, reversible walk and records Oat's first stopping place." :after #("offer-water") :group "first-choice" :reveal #(#(strip green.id)) :pattern "choose a short walk with ?thing")
    (Beat "choose-water" "choose-water-return" june.id
     "‘Let's go back for water first,’ you say. June turns toward her home and calls Oat gently. He follows without being pulled. She tells you to tell the child that the visit may be tomorrow, not that it is about to happen. At the home end of the street she brings out his own water bowl. Oat drinks, then looks back toward the pond. June waits to see whether he wants to move again."
     "June chooses the home-water plan and does not promise the child a visit today." :after #("offer-water") :group "first-choice" :reveal #(#(bowl green.id)) :pattern "choose a water return with ?thing")
    (Beat "water-check" "watch-water" oat.id
     "Oat drinks a little and steps away from the bowl. June does not ask him to finish it. He sniffs the ground by the door, circles once, and lies down. ‘That is a clearer answer than the one I had at the reeds,’ she says. You offer to take the message to the child, and June writes TOMORROW IF OAT IS READY on a scrap. She keeps the lead in her hand until they are safely back together."
     "After drinking, Oat lies down; June prepares an honest message about tomorrow." :after #("choose-water") :reveal #(#(note green.id)) :pattern "observe ?thing after water")
    (Beat "wait-at-home" "settle-at-home" june.id
     "June takes Oat inside and puts his lead back on its hook. You carry her message to the child, who folds the drawing carefully. ‘I'll keep it for tomorrow,’ the child says. When you return, June tells you that Oat is resting. She thanks you for giving her time to watch him instead of deciding that every stopped walk needs to be finished."
     "Oat rests at home and the child keeps the drawing for a possible visit tomorrow." :after #("water-check") :group "ending" :reveal #(#(lead.id home.id) #(oat.id home.id) #(june.id home.id) #(note steps.id)) :pattern "settle at home with ?thing")
    (Beat "read-route" "read-pond-route" card.id
     (+ "At the hut, the " (card.attribute "hue" "spring-morning") " route card shows Log Bench and Reed Steps. June leaves it on its hook for visitors. ‘We don't have to go all the way to the steps,’ she says. ‘The bench is a good place to stop if Oat needs a break.’ Oat sniffs at the entrance while you read; he does not pull toward either route.")
     "The hut's route card shows a bench and steps, either of which can be a stopping point." :after #("choose-walk") :pattern "read ?thing")
    (Beat "bench-test" "check-bench" brush.id
     "At Log Bench, June points out the hut's brush on its shelf. She may shift it, but leaves it there for visitors to find. Oat walks to the clear end of the bench, sniffs once, and sits. A visitor approaches, so June moves him beside her and leaves the seat free. ‘He chose to sit without being asked,’ she says. ‘We could stop here until he decides he wants to move.’"
     "Oat sits beside Log Bench; June keeps the public seat and brush available." :after #("read-route") :pattern "check the bench by ?thing")
    (Beat "step-test" "check-top-step" marker.id
     "You walk to the Reed Steps marker without Oat first. The top step is dry and wide enough to stop above the lower treads. The marker belongs to the hut and remains on its shelf. A reed brushes the lower step when the wind shifts. You tell June what you saw. She says she will bring Oat only to the top and turn back if he pulls toward the reeds."
     "The top step offers a stopping point; June will turn back if Oat pulls toward the reeds." :after #("bench-test") :pattern "check the top step by ?thing")
    (Beat "compare-stops" "compare-stops" june.id
     "You show June the first mark on the scrap. At the bench Oat sat; at the next step he stood and watched. June lets the lead remain loose and asks him to come. He takes two steps, then looks back at the bench. ‘We have two useful options,’ she says. ‘We can stop at the bench now, or see whether he wants the last short stretch to the top step. Either way he gets a say by what he does.’"
     "June compares Oat's sitting and watching and offers a bench rest or the short stretch to the step." :after #("step-test") :pattern "compare the stops with ?thing")
    (Beat "short-walk" "try-last-stretch" june.id
     "June invites Oat forward. He walks beside her to the marker, pauses, and then steps onto the dry top tread. When he leans toward the reeds she stops and calls him back beside her. The child holds the drawing where June can see it without coming close to Oat. June praises the child for waiting and keeps the visit short. Oat stays beside her, and the lower steps remain empty."
     "Oat reaches the dry top step with June; the child shares the drawing from a distance." :after #("compare-stops") :group "ending" :reveal #(#(oat.id steps.id) #(june.id steps.id) #(lead.id june.id)) :pattern "try the last stretch with ?thing")
    (Beat "bench-break" "rest-by-bench" june.id
     "June leads Oat back to the clear floor beside Log Bench and sits at one end. Oat circles the mat you put down, then lies with his head toward the doorway. June asks the child to leave the drawing for tomorrow rather than bring it into the crowded space. After a rest Oat stands and shakes himself. June takes that as a good time to go home, without asking him for the steps as well."
     "Oat rests beside the bench; June postpones the drawing visit and plans a return home." :after #("compare-stops") :group "ending" :reveal #(#(oat.id bench.id) #(june.id bench.id) #(mat bench.id) #(lead.id june.id)) :pattern "rest by the bench with ?thing"))
  :rooms [green.id home.id hut.id steps.id bench.id] :closed [home.id] :cast {june.id green.id oat.id green.id}
  :props {lead.id green.id marker.id None brush.id None card.id None strip None bowl None mat None note None stone green.id}
  :local {strip (Entity "item" "the stopping strip" #("strip") "A scrap for marking where Oat pauses.") bowl (Entity "feature" "Oat's water bowl" #("water bowl") "June brings Oat's bowl from home.") mat (Entity "feature" "the resting mat" #("mat") "A small mat beside the bench, clear of the seat.") note (Entity "item" "the drawing note" #("note") "June's note says tomorrow if Oat is ready.") stone (Entity "feature" "the path stone" #("stone") "A place to stop without blocking the path.")}
  :fixtures [lead.id marker.id brush.id card.id strip note] :open-holders {mat "on"}
  :aliases {june.id #("june") oat.id #("oat") lead.id #("lead") marker.id #("steps marker") brush.id #("bench brush") card.id #("route card")}
  :answers {"what is the walk plan" route-answer "what did june choose first" choice-answer "where is oat" dog-answer "where is the lead" (fn [w] (at-item w lead.id)) "where is the route card" (fn [w] (at-item w card.id))}
  :village v))
(setv entry-room green.id anchor-facts #("coppermead-oat" "coppermead-oat-lead" "june-cope" "pond-watch-hut" "pond-watch-hut-kit-route-card" "pond-watch-hut-reed-steps-location-marker" "pond-watch-hut-log-bench-bench-brush"))
(setv walkthroughs {"short-walk" #("Ask June Cope about oat." "Watch Oat." "Ask june about Oat's lead." "Discuss water with June Cope." "Choose a short walk with June Cope." "Go to Pond Watch Hut." "Read Pond Watch Hut route card." "Go to Log Bench." "Check the bench by Log Bench bench brush." "Go to Pond Watch Hut." "Go to Reed Steps." "Check the top step by Reed Steps location marker." "Go to Bell Green." "Compare the stops with June Cope." "Try the last stretch with June Cope.")
 "bench-break" #("Ask June Cope about oat." "Watch Oat." "Ask june about Oat's lead." "Discuss water with June Cope." "Choose a short walk with June Cope." "Go to Pond Watch Hut." "Read Pond Watch Hut route card." "Go to Log Bench." "Check the bench by Log Bench bench brush." "Go to Pond Watch Hut." "Go to Reed Steps." "Check the top step by Reed Steps location marker." "Go to Bell Green." "Compare the stops with June Cope." "Rest by the bench with June Cope.")
 "wait-at-home" #("Ask June Cope about oat." "Watch Oat." "Ask june about Oat's lead." "Discuss water with June Cope." "Choose a water return with June Cope." "Observe Oat after water." "Settle at home with June Cope.")})
(when (and (= __name__ "__main__") (in "--play" sys.argv)) (play-connected story-type))
