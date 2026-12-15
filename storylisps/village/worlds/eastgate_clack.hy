"Clack's owner and Ciro make a care handoff."
(import sys)
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item play-connected])
(setv village (Village) clack (village.fact "eastgate-clack") scoop (village.fact "eastgate-clack-feed-scoop")
      enzo (village.fact "enzo-lane") ciro (village.fact "ciro-lane") home (village.one clack.id "home")
      street (village.one home.id "street") card "clack-care-card" bag "clack-feed-bag" note "clack-return-note")
(assert (= (get clack.fields "species") "hen"))
(assert (= (clack.one "owner") enzo.id))
(assert (= (scoop.one "owner") enzo.id))
(assert (= (scoop.one "used-with") clack.id))
(assert (scoop.allowed? "lend" enzo.id))
(assert (not (scoop.allowed? "take" ciro.id)))
(assert (in enzo.id (ciro.targets "parent")))
(setv entry-room street.id anchor-facts #("eastgate-clack" "eastgate-clack-feed-scoop" "enzo-lane" "ciro-lane" "eastgate-23-market-walk" "market-walk"))
(defn ending-answer [w]
 (cond (in "together-finished" w.story) "Enzo and Ciro checked Clack together. Enzo handled the feed scoop and Ciro recorded the portion."
       (in "wait-finished" w.story) "Enzo checked Clack while Ciro waited outside, then reported the portion. Ciro used that time to finish his note."
       True "The care handoff is not yet complete."))
(defn decision-answer [w]
 (cond (in "together-choice" w.story) "Ciro chose to go with Enzo, who remains responsible for Clack and the scoop."
       (in "wait-choice" w.story) "Ciro chose to wait and finish his note while Enzo checks Clack."
       True "Ciro has not yet chosen whether to join the check."))
(setv story-type
 (connected-story "The Check Before the Note" street.id
  "On Market Walk, Ciro is writing a note for a neighbor who will visit tomorrow. His father Enzo wants to check their hen Clack before leaving for work. Ciro can go with him and see the check, or stay to finish his note while Enzo does it. The visit will not happen until tomorrow, so neither should guess what the hen needs then."
  "Choose how to fit the check around Ciro's note, agree what can be recorded, and hear what Enzo actually finds."
  {"together-finished" #("checked-together" "Enzo and Ciro made the check together and recorded what they saw.") "wait-finished" #("checked-while-waiting" "Enzo checked while Ciro finished his note, then reported back.")}
  #((Beat "heard-enzo" "ask-task" enzo.id
      "Enzo explains that Clack is his hen and stays at home. ‘I check the feed before I leave, and I use Clack's scoop. It belongs to me and stays with her things.’ Ciro wants to help but has promised a neighbor a note. Enzo says they have time for either a shared check or a check while Ciro writes, provided they agree what happens before anyone leaves."
      "Enzo owns Clack and the feed scoop and offers two ways to fit in the check." :pattern "ask ?thing about clack")
    (Beat "heard-ciro" "ask-note" ciro.id
      "Ciro shows you the unfinished note. ‘The neighbor asked when I will be back tomorrow. I can write that while Dad checks, or I can go with him and finish afterward.’ Enzo says neither choice makes Ciro responsible for Clack by himself. Ciro asks to choose now so he knows whether to put his pencil away."
      "Ciro can join Enzo or finish his note while Enzo checks." :after #("heard-enzo") :pattern "ask ?thing about the note")
    (Beat "ask-scoop" "ask-scoop" enzo.id
      "Ciro asks why Enzo uses a scoop instead of pouring from the bag. Enzo says it lets him take the portion he has already decided on without moving the whole bag beside Clack. ‘Does a full scoop always mean the right amount?’ Ciro asks. ‘No. The tool holds an amount; I decide what is needed and check what is already there.’ He keeps the scoop on its shelf until the actual check."
      "Enzo chooses a portion rather than treating the size of the scoop as a rule." :after #("heard-ciro") :pattern "ask ?thing about the scoop")
    (Beat "ask-hen" "ask-hen" enzo.id
      "Enzo says Clack is a hen and lives at their home. He is responsible for her and does not need a visitor to go in or handle her. Ciro asks whether the neighbor can write down tomorrow's check. ‘If they agree to help and actually see it, yes. We should not put a mark there for them in advance.’ Enzo leaves the future line empty."
      "Clack stays at home in Enzo's care; tomorrow's observer must record their own check." :after #("heard-ciro") :pattern "ask ?thing about caring for clack")
    (Beat "ask-promise" "ask-promise" ciro.id
      "Ciro says he promised the neighbor a note because he might not be home when they call. The note gives a likely return time, not a promise about the hen's feed. Enzo asks if it needs to be delivered immediately. Ciro says it can go after the check, but finishing it now would leave him more time to meet the neighbor later. He does not want either choice described as neglecting the other."
      "Ciro's note can wait, though finishing it now would save time later." :after #("heard-ciro") :pattern "ask ?thing why the note matters")
    (Beat "ask-observer" "ask-observer" enzo.id
      "You ask how they will distinguish what was seen from what was reported. Enzo says the card can name the person who looked. If Ciro joins, both may describe the check. If he waits, he can record Enzo's report and say who supplied it. Ciro says that makes the card useful even when they choose different jobs."
      "The card will name who observed the check and who reported it." :after #("heard-ciro") :pattern "ask ?thing how to record a report")
    (Beat "ask-time" "ask-time" ciro.id
      "Ciro looks at the space left on the note. He estimates it will take only a few sentences, but says he does not want to hurry through them and give the wrong time. Enzo can wait until he has chosen; the check is due before Enzo leaves, not during this exact minute. They make the choice with that time in mind rather than pretending both tasks can happen in the same place."
      "Ciro has time to choose, but joining the check delays finishing the note." :after #("heard-ciro") :pattern "ask ?thing how much time he needs")
    (Beat "ask-entry" "ask-entry" enzo.id
      "Enzo points to his front door. The player can remain on the public pavement while the household goes in; there is no need to enter a private home to decide. If Ciro accompanies him, both will come back and report what they saw. If Ciro stays, Enzo will return alone. Enzo says he will not leave Clack outside for the sake of making the observation easier."
      "The check happens at home under Enzo's care, with the visitor waiting outside." :after #("heard-ciro") :pattern "ask ?thing where the check happens")
    (Beat "ask-memory" "ask-memory" ciro.id
      "Ciro remembers a time when he wrote down a check before it happened, then had to cross it out when the plan changed. ‘The crossed line looked like two checks,’ he says. Enzo suggests leaving a blank line until the work is done, then writing the time and name in one place. Ciro adds a small empty box to the draft care card, without marking it yet."
      "Ciro will leave the care card unmarked until the check happens." :after #("heard-ciro") :pattern "ask ?thing about the empty line")
    (Beat "ask-change" "ask-change" enzo.id
      "You ask what happens if Clack is not in her usual place. Enzo says he will look for her and deal with what he finds before returning; the card should record the actual result. ‘The choice we're making is who comes with me, not an agreement about what the hen must do.’ Ciro agrees that a blank space is better than a tidy answer written too soon."
      "The actual check, rather than the plan, will determine what the card says." :after #("heard-ciro") :pattern "ask ?thing what happens if plans change")
    (Beat "ask-return" "ask-return" ciro.id
      "Ciro asks Enzo to tell him when he comes back, even if Ciro is concentrating on the note. Enzo agrees and asks Ciro to keep the pavement clear while he waits. They choose a spot beside the door where Ciro can see him return without standing in the way of a neighbor. Ciro puts his folded paper there and waits for the choice."
      "Enzo will report back, and Ciro has a waiting place clear of the door." :after #("heard-ciro") :pattern "ask ?thing about waiting outside")
    (Beat "together-choice" "choose-together" ciro.id
      "Ciro chooses to go with Enzo. He puts the unfinished note in his pocket and asks Enzo to show him where to stand. Enzo keeps the scoop in his own care and agrees that Ciro may watch and write the amount afterward. The note for the neighbor will take a little longer, but Ciro will see the check himself."
      "Ciro chose to join the check and postponed finishing his note." :after #("heard-ciro") :group "way" :reveal #(#(note ciro.id)) :pattern "choose to go with ?thing")
    (Beat "together-rules" "ask-place" enzo.id
      "Enzo describes the visit before opening the door. ‘Stay beside me and let Clack move at her own pace. I will handle the scoop and check her usual portion; you can watch what I do.’ Ciro asks if he can carry the scoop. ‘Not today,’ Enzo says. ‘You can ask again another time, but this is my check.’ Ciro agrees without trying to take it."
      "Enzo keeps responsibility for the scoop and asks Ciro to observe calmly." :after #("together-choice") :pattern "ask ?thing how to join the check")
    (Beat "together-check" "check-together" enzo.id
      "Enzo and Ciro go inside together while you wait on the public pavement. When they return, Enzo says Clack was at her usual place and had feed left. He added the portion he had planned using her scoop, then put the scoop back on its shelf. Ciro confirms what he saw and notes the time. They did not ask Clack to perform or disturb her to make the visit more interesting."
      "Enzo checked Clack, added a portion, and returned the scoop; Ciro observed." :after #("together-rules") :reveal #(#(card street.id)) :pattern "wait for the check with ?thing")
    (Beat "together-record" "write-together" ciro.id
      "Ciro writes ‘Enzo checked Clack and added feed’ with today's time on the care card. Enzo asks him not to write that tomorrow's visitor has already checked her. Ciro adds a blank line for tomorrow instead. The old unfinished note is still in his pocket; he says he can finish it after agreeing where this card goes."
      "Ciro recorded today's check and left tomorrow's line blank." :after #("together-check") :pattern "write the care card with ?thing")
    (Beat "together-finished" "finish-together" card
      "Enzo reads the card back and agrees it says what they saw. Ciro keeps a copy of the time for his neighbor's note, but does not promise what Clack will need tomorrow. Enzo takes the care card home for the next check. Ciro opens his unfinished note and starts the last sentence a little later than planned."
      "The joint check is recorded; Ciro still has his neighbor's note to finish." :after #("together-record") :reveal #(#(card enzo.id) #(note ciro.id)) :pattern "finish the shared check on ?thing")
    (Beat "wait-choice" "choose-wait" ciro.id
      "Ciro chooses to stay outside and finish his note. Enzo will check Clack alone and return with the actual result. Ciro accepts that he will not see the check himself, so his care card must identify Enzo as the observer. Enzo takes the house key and leaves Clack's scoop in its usual place until he uses it."
      "Ciro chose writing time while Enzo makes the check alone." :after #("heard-ciro") :group "way" :reveal #(#(note ciro.id) #(card street.id)) :pattern "choose to wait with ?thing")
    (Beat "wait-note" "finish-note" ciro.id
      "Ciro writes the time he expects to return tomorrow and adds that the neighbor can ask him if plans change. He reads it to you and notices he nearly wrote ‘Clack has enough feed tomorrow’. ‘I don't know that yet,’ he says, crossing it out. He folds the finished note separately from the still-blank care card."
      "Ciro finished his neighbor's note without making an unsupported claim about tomorrow." :after #("wait-choice") :pattern "finish the neighbor note with ?thing")
    (Beat "wait-check" "send-enzo" enzo.id
      "Enzo goes inside while Ciro waits on Market Walk. He returns after checking Clack, adding the portion he planned, and replacing the scoop on its shelf. ‘Clack had some feed left when I looked,’ he reports. Ciro asks whether the scoop was full. Enzo says it was not, and explains that he used the amount he had planned rather than guessing from the scoop's size."
      "Enzo alone checked Clack, added feed, and returned the scoop." :after #("wait-note") :pattern "ask ?thing to make the check")
    (Beat "wait-record" "record-report" ciro.id
      "Ciro writes the time and ‘Enzo checked and added feed’ on the care card. He does not write ‘I saw’, because he stayed outside. Enzo reads it and confirms the report. Ciro leaves tomorrow's line empty for the person who actually makes that check. The finished neighbor note remains folded in his pocket."
      "Ciro recorded Enzo as the observer and left tomorrow's check blank." :after #("wait-check") :pattern "record the report with ?thing")
    (Beat "wait-finished" "finish-handoff" card
      "Enzo takes the care card home and puts it beside Clack's things. Ciro has the completed note ready for his neighbor. ‘I missed seeing the check, but I know who did it and what he reported,’ he says. Enzo agrees to show him another day if he asks. The blank line waits for tomorrow rather than pretending that tomorrow has already happened."
      "Enzo took the care card home; Ciro kept the completed neighbor note." :after #("wait-record") :reveal #(#(card enzo.id) #(note ciro.id)) :pattern "finish the handoff on ?thing"))
  :rooms [street.id] :cast {enzo.id street.id ciro.id street.id}
  :props {card None bag None note None}
  :local {card (Entity "item" "the care card" #("card") "A place for the person and time of a check.") bag (Entity "item" "the feed bag" #("bag") "Enzo's feed supply at home.") note (Entity "item" "the neighbor note" #("note") "Ciro's note about tomorrow.")}
  :fixtures [card bag note] :aliases {enzo.id #("enzo") ciro.id #("ciro")}
  :answers {"how was clack checked" ending-answer "who chose to go" decision-answer "where is the care card" (fn [w] (at-item w card)) "where is the neighbor note" (fn [w] (at-item w note))} :village village))
(setv walkthroughs {"together-finished" #("ask enzo about clack" "ask ciro about the note" "choose to go with ciro" "ask enzo how to join the check" "wait for the check with enzo" "write the care card with ciro" "finish the shared check on card")
 "wait-finished" #("ask enzo about clack" "ask ciro about the note" "choose to wait with ciro" "finish the neighbor note with ciro" "ask enzo to make the check" "record the report with ciro" "finish the handoff on card")})
(setv optional-walkthroughs {"together-finished" #("ask enzo about clack" "ask ciro about the note" "ask enzo about the scoop" "ask enzo about caring for clack" "ask ciro why the note matters" "ask enzo how to record a report" "ask ciro how much time he needs" "ask enzo where the check happens" "ask ciro about the empty line" "ask enzo what happens if plans change" "choose to go with ciro" "ask enzo how to join the check" "wait for the check with enzo" "write the care card with ciro" "finish the shared check on card")})
(when (and (= __name__ "__main__") (in "--play" sys.argv)) (play-connected story-type))
