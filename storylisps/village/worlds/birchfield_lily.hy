"Lily Chooses the Pace"
(import sys)
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story play-connected])

(setv village (Village)
      lily (village.fact "birchfield-lily") lead (village.fact "birchfield-lily-lead")
      anwar (village.one lily.id "owner") naji (village.fact "naji-hess") home (village.one lily.id "home")
      fold (village.one home.id "street") rise (village.fact "kite-rise"))
(assert (= "dog" (get lily.fields "species")))
(assert (= anwar.id (lead.one "owner")))
(assert (= lily.id (lead.one "used-with")))
(assert (= (village.initial-placement lead.id) #(home.id "hook")))
(assert (lead.allowed? "shift" anwar.id))
(assert (not (lead.allowed? "take" naji.id)))
(assert (= anwar.id (naji.one "parent")))
(assert (in rise.id (fold.targets "joins")))
(defn pace-answer [w]
  (cond (in "finish-wait" w.story) "Lily stayed on Lime Fold, looked toward the sounds, and settled beside Anwar." (in "finish-walk" w.story) "Lily walked to Kite Rise, paused on a loose lead, and returned with Anwar." (in "choose-wait" w.story) "The family chose a quiet wait on Lime Fold." (in "choose-walk" w.story) "The family chose a short walk to Kite Rise." True "The family has not chosen a first step."))
(defn lead-answer [w]
  (cond (in "heard-anwar" w.story) "Anwar holds Lily’s lead; he did not lend it." True "Lily’s lead is with Anwar."))
(defn next-answer [w]
  (cond (in "finish-wait" w.story) "Naji will remember the quiet Lime Fold distance and Lily’s pauses." (in "finish-walk" w.story) "Naji will remember the turn as an option, not a required distance." (in "ask-next" w.story) "Anwar will note the loose lead and Lily’s pauses, not just distance." True "The family has not yet made a note for the next visit."))
(defn cue-answer [w]
  (cond (in "ask-sit" w.story) "Naji prefers watching Lily’s choices to repeating the familiar sit cue." True "Naji has not explained how he uses Lily’s sit cue."))

(setv story-type
 (connected-story "Lily Chooses the Pace" fold.id
 "On Lime Fold, Anwar Hess has brought Lily out on her familiar lead. Naji wants to help her get used to the sounds from Kite Rise. Lily is shy with people she does not know, and her family wants to leave her room to choose when to pause. They have not yet decided whether to wait here or offer a short walk to the turn."
 "Help the family choose a first step and notice Lily’s response."
 {"finish-wait" #("finish-wait" "The family saves the quiet wait as a useful starting point.") "finish-walk" #("finish-walk" "The family records the turn as an option and returns at Lily’s pace.")}
 #(
  (Beat "heard-anwar" "heard-anwar" anwar.id
   "Anwar comes to the gate with Lily on her lead. ‘She's shy with people she doesn't know,’ he says. ‘I'd like her to get used to the sound of the field, but I won't pull her over to it. Naji can walk with us. If Lily wants to stop, we stop.’ He holds the lead himself: it belongs to him and he has not offered it to you. You ask whether Lily likes a ball. ‘She does at home. Today let's see what she chooses to notice first.’"
   "Anwar keeps Lily’s lead and asks the group to follow her pace." :pattern "ask ?thing about lily")
  (Beat "heard-naji" "heard-naji" naji.id
   "Naji points along Lime Fold, where the path leads toward Kite Rise. ‘We could stay here and let the field sounds come to us, or walk together as far as the turn and stop there. I want her to know she can go back either way.’ Lily looks toward the sound and then back at Anwar. Naji does not tug at her. He asks you which first step to offer; that choice will decide where the family practices today."
   "Naji offers a quiet wait on Lime Fold or a short walk to the turn." :pattern "ask ?thing about the first step" :after #("heard-anwar"))
  (Beat "ask-passing" "ask-passing" anwar.id
   "You ask what to do if someone comes along the narrow part of the pavement. Anwar looks for a place where Lily can stand beside him without blocking the way. ‘Tell me they're coming, then let me move with her,’ he says. Naji practices saying ‘someone coming’ in an ordinary voice. Anwar steps to the side with Lily, and you leave a clear path between you. When the person has passed, nobody pulls Lily straight back into motion. Anwar waits to see which way she faces."
   "The group practiced giving a passer room while Anwar kept the lead." :pattern "ask ?thing about someone passing" :after #("heard-naji"))
  (Beat "ask-ball" "ask-ball" naji.id
   "You ask whether a ball would make Lily more interested in the field. Naji says she likes to chase one at home, but today the sound and the place are already new. ‘If I throw it, she may run after it before she has had a chance to decide about the noise,’ he says. He keeps the ball at home. You agree that a game she enjoys in one place does not have to be the way she meets every new place. Lily sniffs near the gate while you talk."
   "Naji left Lily’s ball at home so the group can watch her response to the place." :pattern "ask ?thing about the ball" :after #("heard-naji"))
  (Beat "check-collar" "check-collar" anwar.id
   "Anwar checks Lily's collar and lead before any walk. You notice the blue collar and the tan lead. He explains that he can see the connection without lifting Lily or making her stand still for you. ‘Please look from there,’ he says. You step back and he checks the fastening himself. The lead is his to handle, and the check does not mean that Lily must walk anywhere afterward. He thanks you for leaving her enough space to turn around."
   "Anwar checked Lily’s familiar collar and lead himself before choosing a walk." :pattern "ask ?thing to check the collar" :after #("heard-anwar"))
  (Beat "ask-familiar" "ask-familiar" naji.id
   "Naji says Lily usually looks for someone she knows before settling in a new place. You ask whether everyone should call her name. ‘No. One familiar voice is easier to find than three voices at once,’ he says. He lets Anwar speak and keeps his own hands by his sides. Lily turns toward Anwar. Naji smiles but does not move closer just because she looked. You agree to let the person holding the lead give the next cue if one is needed."
   "Naji chose one familiar voice instead of several people calling Lily at once." :pattern "ask ?thing about a familiar voice" :after #("heard-naji"))
  (Beat "ask-stop-sign" "ask-stop-sign" anwar.id
   "You ask whether a pause always means Lily wants to go home. ‘Not necessarily,’ Anwar says. ‘She might be looking, listening, or deciding. I can stop and give her time before I make that choice for her.’ He points out that a tight lead would make it harder to tell whether she wants to move. Naji says he will watch from the side and tell Anwar what he notices, while Anwar stays responsible for the lead. Nobody promises to interpret one movement as a complete answer."
   "Anwar will allow a pause before deciding whether Lily wants to return." :pattern "ask ?thing what a pause means" :after #("heard-naji"))
  (Beat "choose-wait" "choose-wait" anwar.id
   "‘Let's wait here first,’ you say. Anwar leaves a loose curve in Lily's lead and stands where she can see him. Naji moves to the side, giving her room to look down the street. A shout comes from the field. Lily lifts her head, takes one step toward Anwar, and then stands still. ‘That's enough to notice,’ Naji says. ‘We don't need to move her closer just because we heard it too.’ The group has chosen to stay on Lime Fold for this practice."
   "The group chose to wait on Lime Fold while Lily notices the field sounds." :pattern "choose to wait with ?thing" :after #("heard-naji") :group "first-step")
  (Beat "choose-walk" "choose-walk" anwar.id
   "‘Let's offer the short walk,’ you say. Anwar checks that Lily's lead is secure, then walks at her pace toward Kite Rise. Naji goes ahead only as far as the turn and waits. Lily follows with a loose lead, stops to look back, and moves on when Anwar stops beside her. Nobody tries to reach the field itself. At the turn there is room to stop or go home. The group has chosen the walk for today's practice."
   "The family chose a short walk to Kite Rise, with Anwar holding Lily’s lead." :pattern "choose the short walk with ?thing" :after #("heard-naji") :group "first-step" :reveal #(#(anwar.id rise.id) #(naji.id rise.id) #(lily.id rise.id) #(lead.id anwar.id)))
  (Beat "watch-wait" "watch-wait" naji.id
   "Naji crouches at the edge of the path, not in front of Lily. You watch her look toward the field and then turn her head toward the familiar voice. ‘She doesn't have to look at us the whole time,’ he says. ‘I just want to see whether she can look away and still settle.’ Another call carries down the street. Lily stays beside Anwar and sniffs the ground. You wait long enough to see her do it again, without calling her name over the sound."
   "On Lime Fold Lily looked toward the sound, then settled beside Anwar." :pattern "watch lily with ?thing" :after #("choose-wait"))
  (Beat "walk-look" "walk-look" naji.id
   "At Kite Rise, Naji points out the way back to Lime Fold before anyone asks Lily to go farther. A kite moves beyond the houses and Lily pauses to watch. Anwar stops rather than tightening the lead. She looks at him, then sniffs the path. ‘She has a way back and a place to stand,’ Naji says. You agree that reaching the turn is not a promise to enter the field. Lily remains beside the person she knows."
   "At Kite Rise Lily paused on a loose lead and the way home remained open." :pattern "check the turn with ?thing" :after #("choose-walk"))
  (Beat "finish-wait" "finish-wait" anwar.id
   "Anwar asks if Lily looks ready to leave. Naji says she has looked toward the field twice and settled again each time. The family walks the few steps home together, with Anwar holding the lead. Naji writes that they waited on Lime Fold and that Lily chose when to look away. Next time he can begin at the same quiet distance instead of assuming she must go closer. You leave having learned to notice her pause rather than fill it with a command."
   "The family ended after a quiet wait and saved that distance as a starting point for next time." :pattern "end the quiet wait with ?thing" :after #("watch-wait") :group "finish")
  (Beat "finish-walk" "finish-walk" anwar.id
   "At the turn Anwar asks Lily to come with him and waits for her to move. She turns toward Lime Fold on the loose lead. Naji walks alongside, not in front, until they reach home. He writes that the turn was enough for today and that Lily stopped before continuing. Next time the family can return to this point or choose the quiet wait instead; they do not have to treat today's distance as a new minimum."
   "The family returned from the turn and recorded it as an option, not a required distance." :pattern "return from the turn with ?thing" :after #("walk-look") :group "finish" :reveal #(#(anwar.id fold.id) #(naji.id fold.id) #(lily.id fold.id) #(lead.id anwar.id)))
  (Beat "ask-lead" "ask-lead" anwar.id
   "You ask to hold the lead. Anwar explains that it is Lily's familiar lead and he is keeping it while she listens to a new sound. He shows you the loose curve without handing it over. ‘You can help by giving us space, and by telling me if someone needs to pass,’ he says. You step to the side of the path. Anwar thanks you for asking before reaching for it; the lead and the decision to move remain with him."
   "Anwar kept the lead and accepted help with space on the path." :pattern "ask ?thing about the lead" :after #("heard-anwar"))
  (Beat "ask-sit" "ask-sit" naji.id
   "Naji describes Lily's familiar cue. ‘She knows sit, but I don't want to ask for it just to prove she can hear me. If she is looking at something new, I can wait.’ You ask what he watches instead. He points out her feet and the way the lead hangs, then waits while Lily chooses where to look. ‘A quiet dog isn't always a comfortable dog,’ he says. ‘I want to see whether she can notice things and return to us.’"
   "Naji prefers observing Lily’s choices to repeatedly asking for a familiar cue." :pattern "ask ?thing about the sit cue" :after #("heard-naji"))
  (Beat "ask-home" "ask-home" anwar.id
   "You ask how the group will know when to go home. ‘We'll look at Lily and ask one another, not set a number of steps she has to complete,’ Anwar says. Naji adds that a short visit can be a successful one. Lily comes beside Anwar and he leaves the lead loose. You repeat the plan: a pause or a turn back is allowed before, during, or after the walk. Anwar says that is the part he wants Lily to be able to rely on."
   "Anwar and Naji agreed that Lily may pause or return at any point." :pattern "ask ?thing about going home" :after #("heard-naji"))
  (Beat "look-sound" "look-sound" naji.id
   "You close your eyes for a moment and listen from Lime Fold. A call from Kite Rise reaches you after the sound of a door closing nearby. Naji asks which one Lily turned toward. You admit you were looking the other way. ‘That's why I like to watch before I decide what bothered her,’ he says. You listen again with your eyes open and see Lily turn first to the nearby door, then toward the distant voices. Neither sound needs a response from the group."
   "Naji showed that the nearest sound and the field sound are separate things to notice." :pattern "listen to the street with ?thing" :after #("heard-naji"))
  (Beat "ask-next" "ask-next" anwar.id
   "You ask how Anwar will tell the difference between a good day and a longer walk. ‘I'll write what she did, not only how far we got,’ he says. Naji suggests noting whether the lead stayed loose and whether Lily could stop. Anwar agrees to those details. He will not lend the lead or ask a visitor to handle her without a separate agreement. The record is a way for the family to remember what worked, not a score for Lily."
   "The family will remember Lily’s pauses and the loose lead, not just distance." :pattern "ask ?thing what to remember" :after #("heard-naji")))
 :rooms [fold.id rise.id]
 :cast {anwar.id fold.id naji.id fold.id lily.id fold.id}
 :props {lead.id anwar.id}
 :local {}
 :fixtures [lead.id]
 :aliases {anwar.id #("anwar") naji.id #("naji") lily.id #("lily")}
 :answers {"pace" pace-answer "lead" lead-answer "next" next-answer "cue" cue-answer}
 :village village))
(setv entry-room fold.id anchor-facts #("birchfield-lily" "birchfield-lily-lead" "birchfield-25-lime-fold" "anwar-hess" "naji-hess" "lime-fold" "kite-rise")
 walkthroughs {"finish-wait" #("ask anwar about lily" "ask naji about the first step" "choose to wait with anwar" "watch lily with naji" "end the quiet wait with anwar") "finish-walk" #("ask anwar about lily" "ask naji about the first step" "choose the short walk with anwar" "go to kite rise" "check the turn with naji" "return from the turn with anwar")})
(setv optional-walkthroughs {"finish-wait" #("ask anwar about lily" "ask anwar about the lead" "ask anwar to check the collar" "ask naji about the first step" "ask naji about the sit cue" "ask naji about the ball" "ask naji about a familiar voice" "ask anwar about someone passing" "ask anwar what a pause means" "ask anwar about going home" "listen to the street with naji" "ask anwar what to remember" "choose to wait with anwar" "watch lily with naji" "end the quiet wait with anwar")})
(when (and (= __name__ "__main__") (in "--play" sys.argv)) (play-connected story-type))
