"A Pause Between Lines"
(import sys)
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story play-connected])

(setv village (Village)
      shale (village.fact "northmere-shale") lead (village.fact "northmere-shale-lead")
      pavel (village.one shale.id "owner") home (village.one shale.id "home") bea (village.fact "bea-cruz")
      bryn (village.fact "bryn-lake") lane (village.one home.id "street") mirror (village.fact "mirror-turn")
      offstage "shale-home-place")
(assert (= "dog" (get shale.fields "species")))
(assert (= pavel.id (lead.one "owner")))
(assert (= shale.id (lead.one "used-with")))
(assert (= (village.initial-placement lead.id) #(home.id "hook")))
(assert (lead.allowed? "shift" pavel.id))
(assert (not (lead.allowed? "take" bea.id)))
(assert (in pavel.id (bea.targets "parent")))
(assert (in pavel.id (bryn.targets "neighbor")))
(assert (in mirror.id (lane.targets "joins")))
(defn practice-answer [w]
  (cond (in "finish-turns" w.story) "Bea and Bryn kept a quiet version with a pause between lines while Pavel and Shale were nearby." (in "finish-separate" w.story) "Bea and Bryn kept a group version after Pavel took Shale home." (in "choose-turns" w.story) "The group chose quiet turns with Pavel and Shale nearby." (in "choose-separate" w.story) "Pavel took Shale home for a separate group practice." True "The group has not chosen a rehearsal arrangement."))
(defn shale-answer [w]
  (cond (in "finish-separate" w.story) "Pavel took Shale home and returned the lead to its hook after settling him." (in "choose-separate" w.story) "Pavel took Shale home on his lead." (in "try-turns" w.story) "Shale remained beside Pavel during the quiet lines and the group paused for a passer." (in "ask-bryn" w.story) "Shale looked toward the voice, then back at Pavel." True "Pavel has Shale on his lead."))
(defn lead-answer [w]
  (cond (in "ask-lead" w.story) "Pavel kept the lead and accepted help keeping the path clear." True "Pavel holds Shale’s lead."))
(defn record-answer [w]
  (cond (in "ask-record" w.story) "Bea will record the order and who was present without guessing Shale’s feelings." True "The rehearsal card has not been discussed."))

(setv story-type
 (connected-story "A Pause Between Lines" lane.id
 "On Northmere Lane, Pavel has Shale on his familiar lead. Bea and Bryn want to rehearse a short welcome before visitors arrive. They can try one quiet line, then decide whether to speak in turns nearby or practice together after Pavel takes Shale home."
 "Observe the first line and choose a rehearsal arrangement."
 {"finish-turns" #("finish-turns" "Bea and Bryn keep a quiet version with a pause between lines.") "finish-separate" #("finish-separate" "Bea and Bryn keep a group version after Pavel takes Shale home.")}
 #(
  (Beat "ask-pavel" "ask-pavel" pavel.id
   "Pavel has Shale on his familiar lead on Northmere Lane. Bea wants to practice a short spoken welcome with Bryn before visitors arrive. ‘Shale is with me, and I will decide where we stand together,’ Pavel says. ‘We can listen to one quiet line and see what he does. If he needs more space, I can take him home while you practice. Please don't call him from the other side of the path.’ He keeps his own lead in hand."
   "Pavel will hold Shale’s lead and check his response to a quiet line." :pattern "ask ?thing about the welcome")
  (Beat "ask-bea" "ask-bea" bea.id
   "Bea has two lines to practice. ‘The first says hello. The second tells people where the table is,’ she says. ‘I thought we all needed to say them together, but we could take turns if that is quieter.’ Bryn says a visitor should be able to hear each word, not just a loud sound. Bea asks to try one line before deciding where the whole practice should happen."
   "Bea can practice the two lines in turns instead of everyone speaking at once." :pattern "ask ?thing about the lines" :after #("ask-pavel"))
  (Beat "ask-bryn" "ask-bryn" bryn.id
   "Bryn stands beside Bea and tries the first line at an ordinary speaking level. Shale looks toward the voice, then back at Pavel. Pavel waits and watches without pulling the lead. ‘Looking is something we can see; I won't claim it tells us everything he feels,’ Pavel says. Bea asks whether to say the second line immediately. ‘Let's pause and decide together,’ Bryn replies. The practice has not yet become a full welcome."
   "The group tried one quiet line and observed Shale look toward the voice and back." :pattern "try one line with ?thing" :after #("ask-bea"))
  (Beat "check-space" "check-space" pavel.id
   "Pavel points out the clear route home along Northmere Lane. The group stands to one side so another person can pass. Shale remains beside him on the loose lead. ‘We have two workable plans,’ Pavel says. ‘I can stay here with Shale while Bea and Bryn say the lines one at a time, with pauses. Or I can take him home and they can practice together at the other end of the lane.’ Both plans leave Pavel in charge of the lead and let Bea practice."
   "Pavel offered a quiet turn-taking practice nearby or a separate group practice after he takes Shale home." :pattern "check the space with ?thing" :after #("ask-bryn"))
  (Beat "choose-turns" "choose-turns" pavel.id
   "The group chooses to speak one at a time. Pavel stays with Shale where the path remains clear. Bryn will give the first line and Bea the second, with a pause between. Bea agrees not to raise her voice just because she is excited to finish. This choice keeps everyone nearby and makes the pause part of the rehearsal; Pavel can still end the practice or move with Shale if he thinks that is needed."
   "The group chose a quiet turn-taking practice while Pavel stays with Shale." :pattern "choose quiet turns with ?thing" :after #("check-space") :group "practice")
  (Beat "choose-separate" "choose-separate" pavel.id
   "The group chooses separate places. Pavel takes Shale home along the clear path, holding the lead himself. Bea and Bryn stay on Northmere Lane to practice both lines together after he has gone. Pavel agrees to return when Shale is settled if there is time. This choice gives the speakers a group rehearsal and gives Pavel the ability to settle Shale away from the practice; the group must wait for his report rather than watching Shale during it."
   "Pavel took Shale home while Bea and Bryn prepared a separate group practice." :pattern "choose separate places with ?thing" :after #("check-space") :group "practice" :reveal #(#(pavel.id offstage) #(shale.id offstage) #(lead.id pavel.id)))
  (Beat "try-turns" "try-turns" bea.id
   "Bryn says hello. The group waits while Pavel watches Shale, who stands beside him and then looks down the path. Bea says the second line after Bryn has finished: ‘The table is just along here.’ She does not speak over Bryn. A passer goes by, and Pavel makes room with Shale while Bea waits to repeat the line. When the path is clear she says it once more. The two speakers can be heard without becoming one loud call."
   "Bryn and Bea spoke in quiet turns, pausing for a passer while Pavel stayed with Shale." :pattern "practice the quiet turns with ?thing" :after #("choose-turns"))
  (Beat "try-separate" "try-separate" bea.id
   "After Pavel and Shale have gone, Bea and Bryn stand side by side and say both lines together. Their first hello begins at different moments, so Bea suggests that Bryn lift a hand before they speak. On the second try the lines start together. They agree to tell Pavel what they practiced rather than claiming Shale heard it. The group rehearsal has a clear cue, but Pavel and Shale are not present for it."
   "Bea and Bryn practiced together with a raised-hand starting cue while Pavel settled Shale." :pattern "practice together with ?thing" :after #("choose-separate"))
  (Beat "finish-turns" "finish-turns" pavel.id
   "Pavel says Shale remained beside him during the two quiet lines and the group made room when a passer came through. He will decide when to take Shale home; nobody else reaches for the lead. Bryn writes FIRST LINE, PAUSE, SECOND LINE on a small rehearsal card. Bea can use that order again when Pavel and Shale are nearby. They have a workable quiet version, not proof that every sound or every day will be the same."
   "The group kept a quiet turn-taking version for use when Pavel and Shale are nearby." :pattern "keep the quiet version with ?thing" :after #("try-turns") :group "ending")
  (Beat "finish-separate" "finish-separate" bea.id
   "Bea writes START TOGETHER beside Bryn's raised-hand cue. Pavel later tells them he took Shale home and left the lead at its usual hook after settling him. Bea does not write that Shale enjoyed the rehearsal: he was not there for it. The speakers keep a group version for a separate place, and Pavel can choose whether to join them another day. The plan records what each part of the group actually did."
   "Bea and Bryn kept a group version; Pavel settled Shale at home separately." :pattern "keep the separate version with ?thing" :after #("try-separate") :group "ending" :reveal #(#(lead.id offstage)))
  (Beat "ask-lead" "ask-lead" pavel.id
   "You ask whether you may hold Shale's lead while Pavel listens. He says he will keep it. The lead belongs to him, and Shale knows him. ‘You can help by keeping the path clear and telling Bea when someone is coming,’ he says. You step to the side rather than reaching for the lead. Pavel thanks you for asking. The people can share the work of the rehearsal without transferring responsibility for the dog."
   "Pavel kept his own lead and accepted help watching the path." :pattern "ask ?thing about the lead" :after #("ask-pavel"))
  (Beat "ask-hello" "ask-hello" bea.id
   "Bea tries the hello at two volumes. Bryn can hear the quieter one from the place where a visitor would stand. ‘I thought louder meant clearer,’ Bea says. Bryn asks her to leave a small gap between the words instead. She tries again and the words are easier to distinguish without shouting. Pavel listens to the people and watches Shale, rather than treating Bea's volume as a test of the dog."
   "Bea found that separating words made her hello clear without shouting." :pattern "ask ?thing to try hello" :after #("ask-bea"))
  (Beat "ask-look" "ask-look" pavel.id
   "You ask what Shale's glance toward the voice means. ‘It tells me he noticed something in that direction,’ Pavel says. ‘I also want to see what he does next, and I know what he is usually like. One look isn't a complete answer.’ Shale turns back toward him. Pavel leaves the lead loose and asks for a pause before any more lines. The group records the visible actions without giving Shale a speech he did not make."
   "Pavel distinguished an observed glance from a claim about everything Shale feels." :pattern "ask ?thing about the glance" :after #("ask-bryn"))
  (Beat "ask-passer" "ask-passer" bryn.id
   "Bryn practices stopping the line when you approach as a passer. Bea moves to the edge of the path, and Pavel makes room with Shale. You pass without stepping between Pavel and the dog. Only then does Bryn ask whether they are ready to continue. Bea says the rehearsal can wait for a real person to pass; a finished sentence is not worth making someone squeeze through the group."
   "Bryn and Bea practiced pausing the line to keep the path clear." :pattern "ask ?thing about a passer" :after #("check-space"))
  (Beat "ask-start" "ask-start" bea.id
   "Bea and Bryn practice a silent starting signal. Bryn raises one hand, Bea waits until she sees it, and they say a single word together. The first time Bea starts before the hand is up. She laughs and asks to try again. Bryn holds the hand where Bea can see it rather than moving closer to her face. On the second try they start together. They can use this cue in the separate group version without needing to shout a count."
   "Bea and Bryn practiced a visible cue for beginning together." :pattern "ask ?thing about starting together" :after #("check-space"))
  (Beat "ask-home" "ask-home" pavel.id
   "You ask what Pavel will do with the lead if he takes Shale home. He says he will settle Shale at his own place, then return the lead to its hook. The lead is equipment for the walk, not something to leave with Bea as a sign that the rehearsal has ended. Bea says she can write the chosen plan on her own card instead. Pavel agrees to tell them when he is free to come back, without promising a time before he has settled the dog."
   "Pavel will settle Shale and return the lead to its hook if they go home." :pattern "ask ?thing about the way home" :after #("check-space"))
  (Beat "ask-change" "ask-change" bryn.id
   "Bryn asks Pavel what the speakers should do if he wants to stop the quiet version halfway through. ‘Stop when I ask and let me make room for Shale,’ he says. ‘You can choose a separate practice after that.’ Bea repeats the plan and asks whether stopping means the welcome has failed. Bryn says it means the group has learned which arrangement works for that moment. They agree to change plans together rather than finish a line over Pavel's request."
   "The group will stop a quiet practice if Pavel asks and may then choose a separate place." :pattern "ask ?thing about changing the plan" :after #("check-space"))
  (Beat "ask-record" "ask-record" bea.id
   "Bea asks what belongs on the rehearsal card. Bryn suggests the words they actually used and the order in which they spoke. Pavel asks them not to write that Shale liked or disliked the practice based on one glance. Bea writes a blank place for the chosen order and another for who was present. The group can fill it after the rehearsal. The card will help them repeat an arrangement without turning a short observation into a claim about every future day."
   "Bea will record the rehearsal order and who was present, not guess Shale’s feelings." :pattern "ask ?thing what to record" :after #("check-space")))
 :rooms [lane.id mirror.id]
 :cast {pavel.id lane.id bea.id lane.id bryn.id lane.id shale.id lane.id}
 :props {lead.id pavel.id offstage None}
 :local {offstage (Entity "feature" "Shale home place" #("home place") "The private home is offstage; Pavel settles Shale there.")}
 :fixtures [lead.id offstage]
 :aliases {pavel.id #("pavel") bea.id #("bea") bryn.id #("bryn") shale.id #("shale")}
 :answers {"practice" practice-answer "shale" shale-answer "lead" lead-answer "record" record-answer}
 :village village))
(setv entry-room lane.id anchor-facts #("northmere-shale" "northmere-shale-lead" "northmere-21-northmere-lane" "pavel-cruz" "bea-cruz" "bryn-lake" "northmere-lane")
 walkthroughs {"finish-turns" #("ask pavel about the welcome" "ask bea about the lines" "try one line with bryn" "check the space with pavel" "choose quiet turns with pavel" "practice the quiet turns with bea" "keep the quiet version with pavel") "finish-separate" #("ask pavel about the welcome" "ask bea about the lines" "try one line with bryn" "check the space with pavel" "choose separate places with pavel" "practice together with bea" "keep the separate version with bea")})
(setv optional-walkthroughs {"finish-separate" #("ask pavel about the welcome" "ask pavel about the lead" "ask bea about the lines" "ask bea to try hello" "try one line with bryn" "ask pavel about the glance" "check the space with pavel" "ask bryn about a passer" "ask bea about starting together" "ask pavel about the way home" "ask bryn about changing the plan" "ask bea what to record" "choose separate places with pavel" "practice together with bea" "keep the separate version with bea")})
(when (and (= __name__ "__main__") (in "--play" sys.argv)) (play-connected story-type))
