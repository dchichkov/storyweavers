"Three Jars on the Rise"
(import sys)
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story play-connected])

(setv village (Village)
      basin (village.fact "basin-edge") lane (village.fact "northmere-lane") dock (village.fact "dock-leaf")
      store (village.fact "dock-leaf-food-store") orla (village.one store.id "stewards")
      asha (village.fact "asha-finn") pavel (village.fact "pavel-cruz") jars "three-empty-jars")
(assert (= "paved" (get basin.fields "surface")))
(assert (= "rise" (basin.attribute "slope" "baseline")))
(assert (in lane.id (basin.targets "joins")))
(assert (in dock.id (basin.targets "joins")))
(assert (= basin.id (store.one "street")))
(assert (= "staff" (get store.fields "access")))
(assert (store.allowed? "manage" orla.id))
(assert (= orla.id (asha.one "parent")))
(defn carry-answer [w]
  (cond (in "finish-together" w.story) "All three jars arrived in one shared tray carry." (in "finish-split" w.story) "All three jars arrived in two lighter trips while Orla kept the waiting jar." (in "choose-together" w.story) "Orla and Asha chose a shared tray with all three jars." (in "choose-split" w.story) "Asha will take two jars first while Orla keeps the third." True "The group has not chosen a carrying plan."))
(defn slope-answer [w]
  (cond (in "test-rise" w.story) "A paper square slid when the tray tilted on the rise; leveling the ends kept it near the middle." True "The empty tray has not been tested on the rise."))
(defn store-answer [w]
  (cond (in "ask-store" w.story) "Orla kept the staff store private and supplied the tray outside." True "The group has not discussed access to the store."))
(defn receiver-answer [w]
  (cond (in "ask-receiver" w.story) "Pavel will confirm a load is supported before a carrier lets go." True "The receiving words have not been practiced."))

(setv story-type
 (connected-story "Three Jars on the Rise" basin.id
 "On Basin Edge, Orla and Asha have three clean empty jars to bring to Pavel on Northmere Lane. The paved street rises toward the meeting. They can carry the jars together in one tray or make two lighter trips while someone stays with the last jar."
 "Test the rise and agree how the three jars will reach Pavel."
 {"finish-together" #("finish-together" "The three jars arrive in one shared carry.") "finish-split" #("finish-split" "The three jars arrive in two lighter trips.")}
 #(
  (Beat "ask-orla" "ask-orla" orla.id
   "Orla has three empty jars in a shallow tray outside the food store. ‘These are for a neighbor on Northmere Lane,’ she says. ‘The tray is easy to lift together, but Basin Edge rises toward the lane. We can carry the whole tray with two people or take the jars in two smaller loads.’ Asha has come to help. Orla asks you to check what changes when the tray is on the slope before choosing."
   "Orla offers a shared tray carry or two smaller loads along the rise." :pattern "ask ?thing about the jars")
  (Beat "ask-asha" "ask-asha" asha.id
   "Asha puts one hand under the empty tray. ‘I can carry one end if someone tells me before changing pace,’ she says. ‘If we split the jars, I can take the first load while Orla waits with the rest.’ She asks whether both ways will leave the jars together at the end. Orla says yes, but the split plan takes a second trip and needs a person to stay with the waiting jars. They will not leave them unattended on the public path."
   "Asha can share the tray or carry a first small load while Orla keeps the rest." :pattern "ask ?thing about carrying" :after #("ask-orla"))
  (Beat "test-rise" "test-rise" basin.id
   "You walk a short part of Basin Edge with the empty tray. The paved street rises; when one end is held higher, a loose paper square slides toward the lower end. Asha raises her end until the square stays near the middle. Orla asks everyone to stop before adjusting hands. The paper is only a stand-in for a jar, and no jar is at risk during the test. You return to the level place outside the food store before deciding."
   "The rise tilted the tray; holding both ends level kept a paper square near the middle." :pattern "test the rise on ?thing" :after #("ask-asha"))
  (Beat "ask-meeting" "ask-meeting" pavel.id
   "Pavel meets the group at the junction with Northmere Lane. ‘I can receive the jars on the table by the path,’ he says. ‘Please don't leave them on the pavement while you come looking for me.’ He can take the full tray at once or receive the first small load and wait for the rest. Asha repeats both options. The destination is a public meeting place; nobody needs to enter Pavel's home or the staff-only store."
   "Pavel will receive either the full tray or two loads at a table on the public path." :pattern "ask ?thing about receiving the jars" :after #("test-rise"))
  (Beat "choose-together" "choose-together" orla.id
   "You choose the shared carry. Orla puts all three empty jars in the tray and checks that each stands flat. Asha takes the other end. ‘Say stop before either of us adjusts,’ she says. Orla agrees, and Pavel goes ahead to the table. This early choice moves all three jars in one shared trip but requires the two carriers to keep the tray level together."
   "Orla and Asha chose one shared trip with all three jars in the tray." :pattern "choose the shared carry with ?thing" :after #("ask-meeting") :group "carry")
  (Beat "choose-split" "choose-split" orla.id
   "You choose two loads. Orla puts two jars in Asha's small carrier and keeps the third beside her, away from the path. Asha will take the first two to Pavel and return while Orla waits with the last. ‘Tell me when you have them before I go back,’ Asha says. This early choice gives each carrier a lighter load but requires a second trip and a clear handoff at both ends."
   "Asha will take two jars first while Orla keeps the third for a second trip." :pattern "choose two loads with ?thing" :after #("ask-meeting") :group "carry")
  (Beat "try-together" "try-together" asha.id
   "Asha and Orla lift the tray from opposite ends. At the start of the rise Asha says ‘stop’ and both stop before she changes her grip. They level the tray, then walk at the slower pace. Pavel waits at the table and says when he has both hands under it. Only then do they release their ends. All three jars arrive in one trip. No one has to carry the full tray alone."
   "Asha and Orla kept the tray level and handed all three jars to Pavel in one trip." :pattern "carry the shared tray with ?thing" :after #("choose-together") :reveal #(#(orla.id lane.id) #(asha.id lane.id) #(pavel.id lane.id) #(jars pavel.id)))
  (Beat "try-split" "try-split" asha.id
   "Asha takes two jars to Pavel in the small carrier. He sets them on the table and says he has them before Asha turns back. Orla has stayed with the third jar at the start. Asha returns for it, and Orla hands it over only when Asha has the carrier open. On the second trip Pavel receives the last jar beside the first two. Each load was lighter, but Asha walked the rise twice and Orla waited through the first trip."
   "Asha made two trips while Orla kept the waiting jar; Pavel received all three." :pattern "carry the two loads with ?thing" :after #("choose-split") :reveal #(#(orla.id lane.id) #(asha.id lane.id) #(pavel.id lane.id) #(jars pavel.id)))
  (Beat "finish-together" "finish-together" pavel.id
   "Pavel counts three jars on the table and returns the empty tray to Orla. Asha says the spoken stop gave her time to level her end without surprising Orla. The jars are together at the destination, and both carriers are free for the next task after one trip. They agree that a shared load needs an agreed pace and a receiver ready before either person lets go."
   "Three jars arrived in one shared trip; Pavel returned the empty tray." :pattern "finish the shared carry with ?thing" :after #("try-together") :group "ending")
  (Beat "finish-split" "finish-split" pavel.id
   "Pavel counts three jars on the table and returns the small carrier to Asha. Orla joins them after the second trip. Asha says the lighter loads were easier to hold but the repeated walk took longer. The jars are together at the destination, and Orla's waiting place kept the third jar out of the way until it traveled. They agree to ask again next time rather than assume the same trade will suit the people present."
   "Three jars arrived in two lighter trips; Asha recovered the carrier." :pattern "finish the two loads with ?thing" :after #("try-split") :group "ending")
  (Beat "ask-empty" "ask-empty" orla.id
   "You ask why the jars are empty. Orla says they are clean containers for the neighbor to fill later; the group is not carrying food in open jars. She shows how each jar stands within the tray edge. Asha asks whether three are needed. ‘Yes, three separate jars, not one jar that happens to be large,’ Orla says. They count them on the level table and keep them there while the empty-tray test is made."
   "Orla confirmed that the task is to move three separate empty jars." :pattern "ask ?thing about the empty jars" :after #("ask-orla"))
  (Beat "ask-stop" "ask-stop" asha.id
   "Asha practices the word stop with Orla before either person lifts. She says it, and Orla puts both hands still rather than lowering one end immediately. Then Orla asks what Asha needs. ‘A moment to move my grip,’ she says. They agree that either carrier can call the stop and that neither must explain before the other pauses. After the adjustment they will ask whether both are ready before walking again."
   "Asha and Orla practiced stopping before either carrier changes grip." :pattern "ask ?thing about stopping together" :after #("ask-asha"))
  (Beat "ask-store" "ask-store" orla.id
   "You ask if you may go into the food store for another tray. Orla says the store is for staff and she can bring out what the group needs. She is its steward and keeps its things inside unless she offers them. The shallow tray for this scene is already outside. You agree to wait on the public path while she checks the load. Orla says no one needs to enter the store to decide whether one or two trips will work."
   "Orla kept the staff food store private and supplied the scene’s tray outside." :pattern "ask ?thing about the store" :after #("ask-orla"))
  (Beat "ask-grass" "ask-grass" asha.id
   "Asha points from Basin Edge toward the grass verge on Dock Leaf. ‘That is a different street. We should not tell Pavel to wait at the grass if the table is on Northmere Lane,’ she says. You name the street where you stand, then the one where the table will be. Orla agrees that the junction matters more than a vague instruction to stop by a green edge. The group keeps the path clear while talking."
   "Asha distinguished Dock Leaf’s grass edge from the Northmere Lane meeting place." :pattern "ask ?thing about the nearby grass" :after #("ask-asha"))
  (Beat "ask-slide" "ask-slide" orla.id
   "Orla puts the paper square at one end of the empty tray and lifts that end slightly. The square moves toward the lower side. You ask if a jar would move exactly the same way. ‘Not necessarily,’ she says. ‘The square lets us see the tilt without putting a jar at risk. We still need to hold the real load carefully.’ Asha practices bringing the tray back to level before anyone puts the jars in."
   "Orla used a paper square to show tilt without claiming it behaves exactly like a jar." :pattern "ask ?thing about the paper square" :after #("test-rise"))
  (Beat "ask-receiver" "ask-receiver" pavel.id
   "Pavel practices the receiving words with an empty tray. ‘I have both hands under it,’ he says before Orla releases her side. Asha keeps hold until he repeats that he has the weight. You ask what he will say for a small load. ‘I have both jars on the table,’ he replies. The exact words can change, but both plans need the person receiving a load to say when it is supported."
   "Pavel practiced confirming that a load is supported before a carrier lets go." :pattern "ask ?thing to practice receiving" :after #("ask-meeting"))
  (Beat "ask-third" "ask-third" orla.id
   "You ask where the third jar will wait if Asha carries two first. Orla puts an empty place on the table behind the path edge. ‘I will stay with it, not leave it here and follow Asha,’ she says. Asha asks her to hold the jar until the carrier is open for the return. Orla agrees. This makes the second load a real part of the plan, not a hope that somebody will remember the last jar."
   "Orla will remain with the third jar during the first small trip." :pattern "ask ?thing about the waiting jar" :after #("ask-meeting"))
  (Beat "ask-pace" "ask-pace" asha.id
   "Asha asks Orla to take three steps with her along the level path. Their first steps are not quite together, so they stop without either pulling the other. On the second try they agree to use the slower pace and speak before turning. ‘We don't need matching feet,’ Asha says. ‘We need the tray to stay level.’ Orla says the practice is useful even if the group chooses the smaller loads instead."
   "Asha and Orla practiced a shared pace without requiring matching steps." :pattern "ask ?thing about a shared pace" :after #("ask-meeting"))
  (Beat "ask-return" "ask-return" pavel.id
   "You ask who takes the empty carrier back after the jars are received. Pavel says he will hand the tray to Orla after the shared carry or the small carrier to Asha after the split carry. ‘I'll count the jars first, so the empty thing does not hide a missing one,’ he says. Asha agrees to wait for that count. The group has not yet chosen a plan, but both now have a defined ending."
   "Pavel will count three jars before returning the appropriate empty carrier." :pattern "ask ?thing about the empty carrier" :after #("ask-meeting")))
 :rooms [basin.id lane.id dock.id]
 :cast {orla.id basin.id asha.id basin.id pavel.id basin.id}
 :props {jars orla.id}
 :local {jars (Entity "feature" "the three empty jars" #("jars") "Three clean empty jars for Pavel to receive.")}
 :fixtures [jars]
 :aliases {orla.id #("orla") asha.id #("asha") pavel.id #("pavel") basin.id #("basin edge")}
 :answers {"carry" carry-answer "slope" slope-answer "store" store-answer "receiver" receiver-answer}
 :village village))
(setv entry-room basin.id anchor-facts #("basin-edge" "northmere-lane" "dock-leaf" "dock-leaf-food-store" "orla-finn" "asha-finn" "pavel-cruz")
 walkthroughs {"finish-together" #("ask orla about the jars" "ask asha about carrying" "test the rise on basin edge" "ask pavel about receiving the jars" "choose the shared carry with orla" "carry the shared tray with asha" "go to northmere lane" "finish the shared carry with pavel") "finish-split" #("ask orla about the jars" "ask asha about carrying" "test the rise on basin edge" "ask pavel about receiving the jars" "choose two loads with orla" "carry the two loads with asha" "go to northmere lane" "finish the two loads with pavel")})
(setv optional-walkthroughs {"finish-split" #("ask orla about the jars" "ask orla about the empty jars" "ask orla about the store" "ask asha about carrying" "ask asha about stopping together" "ask asha about the nearby grass" "test the rise on basin edge" "ask orla about the paper square" "ask pavel about receiving the jars" "ask pavel to practice receiving" "ask orla about the waiting jar" "ask asha about a shared pace" "ask pavel about the empty carrier" "choose two loads with orla" "carry the two loads with asha" "go to northmere lane" "finish the two loads with pavel")})
(when (and (= __name__ "__main__") (in "--play" sys.argv)) (play-connected story-type))
