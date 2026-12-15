"Five Minutes for Two Turns"
(import sys)
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story play-connected])

(setv village (Village)
      beads (village.fact "asha-finn-tally-beads") asha (village.one beads.id "owner") home (village.one beads.id "kept-at")
      orla (village.fact "orla-finn") bryn (village.fact "bryn-lake") nell (village.fact "nell-lake")
      dock (village.one home.id "street") mirror (village.fact "mirror-turn"))
(assert (= 5 (get beads.fields "count")))
(assert (= (village.initial-placement beads.id) #(home.id "hook")))
(assert (beads.allowed? "lend" asha.id))
(assert (not (beads.allowed? "take" nell.id)))
(assert (= orla.id (asha.one "parent")))
(assert (= bryn.id (nell.one "parent")))
(assert (in bryn.id (orla.targets "neighbor")))
(assert (in mirror.id (dock.targets "joins")))
(defn order-answer [w]
  (cond (in "finish-nell" w.story) "Nell used two minutes first, then Bryn used three; Asha recovered all five beads." (in "finish-bryn" w.story) "Bryn used three minutes first, then Nell used two; Asha recovered all five beads." (in "choose-nell" w.story) "Nell has the first two minutes and Bryn the last three." (in "choose-bryn" w.story) "Bryn has the first three minutes and Nell the last two." True "The group has not chosen the order."))
(defn count-answer [w]
  (cond (in "check-five" w.story) "Two plus three uses all five minutes; there is no spare minute." (in "ask-asha" w.story) "Asha has five beads for the five minutes." True "The time has not been divided."))
(defn beads-answer [w]
  (cond (in "ask-return" w.story) "Asha will count all five beads back into her bag after the meeting." True "Asha has her own five beads."))
(defn handoff-answer [w]
  (cond (in "ask-second" w.story) "The first person finishes and Asha moves the last bead before the second begins." True "The handoff has not been discussed."))

(setv story-type
 (connected-story "Five Minutes for Two Turns" dock.id
 "On Dock Leaf, Asha has brought her five tally beads to help count a short meeting. Nell wants two minutes to show her boat, and Bryn wants three to practice a welcome. Orla can listen for five minutes and will read each minute from her watch. The group needs to decide which task comes first and how to know when each minute is complete."
 "Divide the five minutes and agree the order of the two turns."
 {"finish-nell" #("finish-nell" "Nell uses the first two minutes; Bryn uses the last three.") "finish-bryn" #("finish-bryn" "Bryn uses the first three minutes; Nell uses the last two.")}
 #(
  (Beat "ask-asha" "ask-asha" asha.id
   "Asha has five tally beads in her hand on Dock Leaf. ‘Orla can listen for five minutes before she must go. Nell wants two minutes to show her boat, and Bryn needs three minutes to try a welcome. If we count both tasks, there is no spare minute between them.’ The beads belong to Asha; she offers to move one after each complete minute, then take the set home. She asks everyone to choose which task comes first."
   "Asha has five beads for five minutes: two for Nell and three for Bryn." :pattern "ask ?thing about the five minutes")
  (Beat "ask-nell" "ask-nell" nell.id
   "Nell holds up her toy boat. ‘I want to show the front and then the tail,’ she says, pointing to the two ends. Bryn asks if one minute for each would be enough. Nell tries showing the front without speaking, then says she wants time to explain the tail. She agrees to two minutes if Asha tells her when the first is complete. Orla says she can watch either first or second, provided she knows the order."
   "Nell wants two minutes to show the boat’s front and tail." :pattern "ask ?thing about the boat" :after #("ask-asha"))
  (Beat "ask-bryn" "ask-bryn" bryn.id
   "Bryn has three short lines for the welcome: hello, where to sit, and how to ask for help. ‘I can say one each minute, with time for Orla to answer,’ they say. Nell asks whether Bryn will stop if she needs to show her boat. ‘Yes, but if your two minutes come first I can listen without waiting to start. If mine come first, you can see where the boat turn begins.’ The group still needs to choose which wait is easier."
   "Bryn wants three minutes for a welcome and an answer to each line." :pattern "ask ?thing about the welcome" :after #("ask-nell"))
  (Beat "check-five" "check-five" orla.id
   "Orla checks her watch and places five paper squares beside Asha's beads. Asha moves two squares toward Nell and three toward Bryn, then counts the remaining squares: none. ‘The first task ends when its last minute is complete; the second starts then,’ Orla says. Asha agrees not to move a bead as soon as a minute begins. Nell asks what happens if she needs more time. Bryn says they will stop and make a new plan rather than pretend five minutes became six."
   "Orla and Asha confirmed that two plus three uses all five minutes." :pattern "check the five minutes with ?thing" :after #("ask-bryn"))
  (Beat "choose-nell" "choose-nell" asha.id
   "The group chooses Nell first. Asha places two beads by Nell's boat and leaves three beside Bryn's page. ‘One bead moves after each complete minute,’ she says. Nell will show the boat while Bryn waits; Bryn's welcome follows without a gap. Orla agrees to tell them if she must leave early. This early choice gives Nell the first two minutes and Bryn the last three."
   "Nell has the first two minutes; Bryn will use the last three." :pattern "choose nell first with ?thing" :after #("check-five") :group "order")
  (Beat "choose-bryn" "choose-bryn" asha.id
   "The group chooses Bryn first. Asha places three beads by the welcome page and leaves two beside Nell's boat. ‘One bead moves after each complete minute,’ she says. Nell can watch while Bryn practices; her boat turn follows without a gap. Orla agrees to tell them if she must leave early. This early choice gives Bryn the first three minutes and Nell the last two."
   "Bryn has the first three minutes; Nell will use the last two." :pattern "choose bryn first with ?thing" :after #("check-five") :group "order")
  (Beat "nell-first" "nell-first" nell.id
   "Nell shows the front of the boat and waits for Asha to say the first minute has ended. Asha moves one bead. Nell turns the boat and shows the tail; when the second minute ends, Asha moves the other bead. Bryn begins the first welcome line only after Nell says she is finished. Orla listens to each of Bryn's three lines and answers. Asha moves the remaining beads after those minutes. All five are on the finished side."
   "Nell used two minutes first, then Bryn used three; all five beads moved." :pattern "try nell before bryn with ?thing" :after #("choose-nell"))
  (Beat "bryn-first" "bryn-first" bryn.id
   "Bryn says hello and waits for Orla's answer. Asha moves one bead after the minute. Bryn explains where to sit, then how to ask for help; Orla answers each line, and Asha moves the next two beads. Nell watches the three beads reach the finished side before beginning her boat turn. She shows the front and tail in the last two minutes. Asha moves the remaining beads after each minute, not before."
   "Bryn used three minutes first, then Nell used two; all five beads moved." :pattern "try bryn before nell with ?thing" :after #("choose-bryn"))
  (Beat "finish-nell" "finish-nell" asha.id
   "Asha counts all five beads back into her hand. Nell has shown both ends of the boat, and Bryn has practiced all three lines with Orla. Nell got the first turn while she was ready; Bryn waited and had no extra time after their three minutes. The group notes the order so they can choose differently another day. Asha takes her own beads home after the agreed use."
   "Nell went first, Bryn second, and Asha recovered all five beads." :pattern "finish after nell goes first with ?thing" :after #("nell-first") :group "ending")
  (Beat "finish-bryn" "finish-bryn" asha.id
   "Asha counts all five beads back into her hand. Bryn has practiced all three lines with Orla, and Nell has shown the front and tail of the boat. Bryn got the first turn while their words were fresh; Nell watched and waited for the last two minutes. There was no extra minute between tasks. The group records the order and returns the beads to Asha, their owner."
   "Bryn went first, Nell second, and Asha recovered all five beads." :pattern "finish after bryn goes first with ?thing" :after #("bryn-first") :group "ending")
  (Beat "ask-loan" "ask-loan" asha.id
   "You ask whether Nell may take the beads home afterward. Asha shakes her head. ‘I'm offering to count this meeting, not giving away the set. Please give all five back to me when we finish.’ Nell asks if she can touch one. Asha offers one into her hand and takes it back when Nell is done. The group counts all five before beginning. A clear end to the loan lets everyone use the beads without assuming they have changed owners."
   "Asha kept ownership and agreed to one meeting’s use of all five beads." :pattern "ask ?thing about lending the beads" :after #("ask-asha"))
  (Beat "ask-complete" "ask-complete" asha.id
   "You try moving a bead as soon as the first minute starts. Asha stops you and moves it back. ‘That minute is still being used,’ she says. ‘Move it after the minute ends, so the finished side tells us what has happened, not what we hope will happen.’ Orla practices saying ‘one minute complete,’ and Asha moves one bead. They return it to the waiting side before the real plan begins."
   "Asha moves a bead only after a complete minute." :pattern "ask ?thing when a bead moves" :after #("ask-asha"))
  (Beat "ask-boat" "ask-boat" nell.id
   "Nell shows you the bow and then the tail of her boat. You point to the bow again when she asks for the tail. She turns the boat so you can see the other end. ‘That's why I want two turns to show it,’ she says. Bryn explains that the parts are in one two-minute task, not two separate claims on the five minutes. Nell agrees that the two parts can follow one another without anyone taking the boat from her."
   "Nell demonstrated why she wants to show both ends of her boat." :pattern "ask ?thing which end comes first" :after #("ask-nell"))
  (Beat "ask-line" "ask-line" bryn.id
   "Bryn tries the first welcome line on you. You ask where to sit before they have offered a place. Bryn pauses, then makes the second line an invitation rather than a direction. ‘Would you like this seat, or time to look around?’ Orla says the answer may take a moment. Bryn keeps the third line about asking for help separate. The three lines have different jobs and can each receive an answer."
   "Bryn revised the seat line to offer a choice rather than issue a direction." :pattern "ask ?thing to try a welcome line" :after #("ask-bryn"))
  (Beat "ask-more" "ask-more" orla.id
   "You ask what the group should do if one task runs longer. Orla moves no beads while answering. ‘Say that we need a new plan. I may be able to stay, or someone else may need to listen later, but we cannot count a minute we don't have.’ Nell asks if a longer turn means she was wrong. Bryn says no: it means the plan needs changing, and everyone affected should be asked. The five-minute practice remains a plan, not a promise to rush."
   "Orla will ask for a new agreement if a task needs more than the allotted time." :pattern "ask ?thing about needing more time" :after #("check-five"))
  (Beat "ask-order" "ask-order" nell.id
   "You ask Nell what she will do while Bryn speaks if her turn comes second. She puts the boat in her lap and watches the beads beside Bryn's page. ‘When those three are done, mine start,’ she says. Bryn asks if she wants them to point at the boat then. ‘Ask me first,’ Nell replies. They practice the question without starting the clock. If she goes first instead, the same request keeps control of her boat with her."
   "Nell can watch the three beads and wants Bryn to ask before pointing at her boat." :pattern "ask ?thing about waiting for her turn" :after #("check-five"))
  (Beat "ask-return" "ask-return" asha.id
   "Asha shows you the small bag where the beads will go afterward. She counts them once into her hand and once back into the bag: five each time. ‘If one stays on the table, we look before everyone leaves,’ she says. Nell offers to help check under the page. Asha agrees to ask her if a bead is missing rather than having everyone move the things at once. The owner and the return are clear before the first minute begins."
   "Asha will count the five beads back into her bag after the meeting." :pattern "ask ?thing how the beads return" :after #("check-five"))
  (Beat "ask-second" "ask-second" bryn.id
   "You ask Bryn what happens at the handoff between the tasks. ‘The first person says they have finished, and Asha moves that task's last bead. Then the second person begins,’ they say. Orla points out that the beads show elapsed minutes, not whether the person feels ready. Nell agrees to say if she wants a pause even though the plan has no spare minute. Everyone understands that a pause would mean asking for a new agreement."
   "Bryn distinguished the counted time from the person’s readiness for a handoff." :pattern "ask ?thing about the handoff" :after #("check-five")))
 :rooms [dock.id mirror.id]
 :cast {asha.id dock.id orla.id dock.id bryn.id dock.id nell.id dock.id}
 :props {beads.id asha.id}
 :local {}
 :fixtures [beads.id]
 :aliases {asha.id #("asha") orla.id #("orla") bryn.id #("bryn") nell.id #("nell")}
 :answers {"order" order-answer "count" count-answer "beads" beads-answer "handoff" handoff-answer}
 :village village))
(setv entry-room dock.id anchor-facts #("asha-finn-tally-beads" "asha-finn" "northmere-25-dock-leaf" "orla-finn" "bryn-lake" "nell-lake" "dock-leaf")
 walkthroughs {"finish-nell" #("ask asha about the five minutes" "ask nell about the boat" "ask bryn about the welcome" "check the five minutes with orla" "choose nell first with asha" "try nell before bryn with nell" "finish after nell goes first with asha") "finish-bryn" #("ask asha about the five minutes" "ask nell about the boat" "ask bryn about the welcome" "check the five minutes with orla" "choose bryn first with asha" "try bryn before nell with bryn" "finish after bryn goes first with asha")})
(setv optional-walkthroughs {"finish-nell" #("ask asha about the five minutes" "ask asha about lending the beads" "ask asha when a bead moves" "ask nell about the boat" "ask nell which end comes first" "ask bryn about the welcome" "ask bryn to try a welcome line" "check the five minutes with orla" "ask orla about needing more time" "ask nell about waiting for her turn" "ask asha how the beads return" "ask bryn about the handoff" "choose nell first with asha" "try nell before bryn with nell" "finish after nell goes first with asha")})
(when (and (= __name__ "__main__") (in "--play" sys.argv)) (play-connected story-type))
