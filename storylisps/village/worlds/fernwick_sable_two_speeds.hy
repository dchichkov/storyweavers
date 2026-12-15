"Two dogs and a walk that can change speed."
(import sys)
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [at-item connected-story play-connected])
(setv v (Village) sable (v.fact "fernwick-sable") dice (v.fact "fernwick-dice")
 mara (v.one sable.id "owner") home (v.one sable.id "home") brae (v.one home.id "street")
 sable-lead (v.fact "fernwick-sable-lead") dice-lead (v.fact "fernwick-dice-lead")
 bothy (v.fact "bracken-bothy") route (v.fact "bracken-bothy-kit-route-card")
 bench (v.fact "bracken-bothy-west-bench") brush (v.fact "bracken-bothy-west-bench-bench-brush")
 tap (v.fact "bracken-bothy-water-tap") cup (v.fact "bracken-bothy-water-tap-rinse-cup")
 hook (v.fact "bracken-bothy-lost-mittens-hook") loop (v.fact "bracken-bothy-lost-mittens-hook-loop")
 neighbor "sable-familiar-neighbor" mat "sable-walk-mat" water "sable-walk-water" note "sable-walk-note" stone "sable-walk-stone" cue "sable-walk-cue")
(assert (= (get sable.fields "species") "dog"))
(assert (= (dice.one "owner") mara.id))
(assert (= (dice.one "home") home.id))
(for [[lead dog] [[sable-lead sable] [dice-lead dice]]]
 (assert (= (lead.one "owner") mara.id)) (assert (= (lead.one "used-with") dog.id))
 (assert (= (v.initial-placement lead.id) #(home.id "hook")))
 (assert (lead.allowed? "shift" mara.id)) (assert (not (lead.allowed? "take" "ivy-amin"))))
(assert (= (get bothy.fields "access") "public"))
(assert (= (bothy.one "street") brae.id))
(assert (bothy.allowed? "manage" mara.id))
(for [item [route brush cup loop]] (assert (= (item.one "owner") bothy.id))
 (assert (item.allowed? "shift" mara.id)) (assert (not (item.allowed? "take" "ivy-amin"))))

(defn plan-answer [w]
 (cond (in "take-turns" w.story) "Mara takes Sable for a short turn while Dice rests with a familiar person, then gives Dice a separate turn."
       (in "walk-together" w.story) "Mara walks both dogs together in short sections, stopping whenever Dice needs room."
       (in "rest-first" w.story) "Both dogs rest by the bothy before Mara decides whether either wants another walk."
       True "Mara is still testing a way to meet both dogs' needs."))
(defn dogs-answer [w]
 (cond (in "take-turns" w.story) "Sable is with Mara on School Brae; Dice waits beside the bothy bench with a familiar person."
       (in "walk-together" w.story) "Sable and Dice are both with Mara on School Brae."
       (in "rest-first" w.story) "Sable and Dice are resting with Mara at West Bench."
       True "Both dogs are with Mara while she tests the walk."))
(defn cue-answer [w]
 (if (in "test-cues" w.story) "Mara waits for a loose lead and each dog's attention before moving; a stop is not treated as a mistake." "Mara has not finished testing the separate cues."))
(setv story-type
 (connected-story "The Walk at Two Speeds" brae.id
  (+ "Mara comes along " brae.name " with Sable and Dice. Sable moves ahead to investigate every sound, while Dice stops when a group approaches. Their leads pull in opposite directions. Mara stops before either dog is pulled off balance. ‘I promised both of them a walk,’ she says, ‘but I don't want either one to spend it being dragged along for the other.’ The public bothy is close enough to offer a place to pause while the group passes.")
  "Help Mara observe both dogs, test a pause, and choose a walk they can manage."
  {"take-turns" #("a-turn-for-each-dog" "Sable explores the short stretch with Mara while Dice rests beside the bench with a familiar person. When they return, Dice stands and chooses the first step of a quieter turn. Both walks are short, and both belong to the dog taking them.")
   "walk-together" #("a-walk-in-short-sections" "The dogs move together as far as the next stone. Sable stops with Mara while Dice watches a passerby. When both leads are loose again, Mara invites them forward. There is no prize for reaching the end first.")
   "rest-first" #("a-pause-for-both" "Sable settles on the mat and Dice rests on its far side. Mara sits where she can see both. The group goes by; nobody asks the dogs to get up simply because the path is empty again.")}
  #((Beat "ask-mara" "ask-about-dogs" mara.id
     (+ "‘Sable is " (str (get sable.fields "age")) " and wants to go and see everything,’ Mara says. ‘Dice is " (str (get dice.fields "age")) " and likes more room when people pass.’ She does not describe either dog as badly behaved. Sable looks toward the group and wags; Dice stands behind Mara's leg. ‘They are telling me different things at the same time,’ she says. You offer to watch the path while she watches the dogs.")
     "Sable moves toward the group while Dice asks for more space; Mara watches both." :pattern "ask ?thing about the dogs")
    (Beat "watch-sable" "watch-sable" sable.id
     (+ "Sable's " (sable.attribute "coat" "spring-morning") " coat catches the light as the dog turns toward the approaching voices. Mara holds the lead without pulling and asks Sable to wait. Sable takes one more step, then looks back at her. ‘There,’ Mara says. ‘That look gives me a chance to invite the next step instead of having to stop a rush.’ She lets Sable stand and watch while the group is still at a distance.")
     "Sable turns back toward Mara after a step; Mara waits for attention before moving." :after #("ask-mara") :pattern "watch ?thing")
    (Beat "watch-dice" "observe-dice" dice.id
     "Dice stays behind Mara until the nearest person has gone by, then puts a nose past her knee. Mara lets the lead hang loose. ‘I could make Dice walk past now,’ she says, ‘but I would rather give a choice when there is room.’ You stand at the edge of the path and let another visitor through. Dice takes one step forward, pauses, and looks at Mara. Sable waits on the other side."
     "Dice waits for space before taking a step; Sable can wait on Mara's other side." :after #("watch-sable") :pattern "observe ?thing")
    (Beat "check-leads" "ask-about-leads" mara.id
     (+ "Mara shows you the two leads she brought from their hooks at home. Sable's lead is " (sable-lead.attribute "hue" "spring-morning") "; Dice's is " (dice-lead.attribute "hue" "spring-morning") ". Both belong to Mara, and each is linked to its dog. She keeps hold of both ends and leaves the loose loops at her feet. ‘You can watch for people, but I'll handle the leads,’ she says. You agree and point out a clear route toward the bothy.")
     "Mara holds the dogs' own leads; the visitor watches the path rather than taking either lead." :after #("watch-dice") :pattern "ask ?thing about the leads")
    (Beat "read-route" "read-bothy-card" route.id
     (+ "The " (route.attribute "hue" "spring-morning") " route card hangs in Bracken Bothy. It shows West Bench, Water Tap, and Lost Mittens Hook. Mara leaves it on its hook for other visitors. ‘The bench gives us a place to stop without blocking the door,’ she says. You point to the tap, and Mara says the bothy's rinse cup is for visitors; she has brought a separate bowl for the dogs.")
     "The bothy route card identifies a bench and tap; Mara has a separate bowl for the dogs." :after #("check-leads") :reveal #(#(water bothy.id)) :pattern "read ?thing")
    (Beat "test-bench" "check-bench-brush" brush.id
     "At West Bench, Mara brushes a few leaves from one end with the bothy's brush and returns it to its shelf. You put a small mat on the floor beside the bench, leaving the seat and doorway free. Sable steps onto the mat. Dice stops at its edge, so Mara lets the second dog choose a place on the other side of her. ‘They don't have to lie shoulder to shoulder,’ she says."
     "The mat offers Sable a rest while Dice has a separate place; the public seat and brush remain available." :after #("read-route") :reveal #(#(mat bench.id)) :pattern "check the bench by ?thing")
    (Beat "test-water" "check-water-cup" cup.id
     "Mara fills the dogs' own bowl at Water Tap and leaves the bothy's rinse cup on its shelf. She places the bowl where neither dog must pass the other to approach. Sable drinks first and walks away. Dice waits, then drinks after the path to the bowl is clear. You ask whether to take it away immediately. ‘Let's leave it a moment,’ Mara says. ‘They can decide if they want more while we think.’"
     "The dogs can use a separate bowl in turn; the bothy's rinse cup remains on its shelf." :after #("test-bench") :reveal #(#(water tap.id)) :pattern "check the water by ?thing")
    (Beat "check-hook" "check-doorway" loop.id
     "A visitor comes for a mitten at the hook. The loop belongs to the bothy and stays on its shelf. Mara asks both dogs to wait while you step aside with the mat. Sable watches the visitor; Dice moves behind Mara and remains there until the visitor leaves. The doorway is clear throughout. ‘A pause gave them different ways to cope with the same person,’ Mara says. ‘I don't need them to react alike.’"
     "The dogs use the pause differently while a visitor reaches the mittens hook." :after #("test-water") :pattern "check the doorway by ?thing")
    (Beat "test-cues" "test-separate-cues" mara.id
     "Mara asks Sable to look at her and waits for the lead to loosen. She then invites Dice one step forward, giving that lead room as well. Sable starts to move before Dice is ready. Mara stops, waits for Sable to look back, and begins again with a smaller step. Dice follows when the path is clear. ‘If either lead tightens, we stop and make more room,’ she says. You repeat the plan so you can watch for the same signs."
     "Mara tests a separate cue for each dog and stops if either lead tightens." :after #("check-hook") :pattern "test separate cues with ?thing")
    (Beat "test-together" "try-short-section" mara.id
     "On School Brae, Mara invites both dogs to the next stone. Sable reaches it first and turns back. Dice pauses halfway while a person crosses the street, then continues after the person has gone. Mara waits with Sable instead of pulling Dice along. Both leads are loose at the stone. ‘That was a short section,’ she says. ‘It worked because we could stop, not because they walked at the same speed.’"
     "A short shared section works when Mara can stop for Dice without pulling Sable." :after #("test-cues") :reveal #(#(stone brae.id)) :pattern "try a short section with ?thing")
    (Beat "ask-help" "ask-about-separate-turns" mara.id
     "You ask whether one dog could rest while the other has a turn. Mara points to a familiar neighbor sitting by the bench. ‘They know Dice, and Dice knows them. I would ask before leaving either dog, and I'd stay close enough to come back at once.’ The neighbor offers to sit with Dice for a short time. Mara checks that Dice approaches the neighbor willingly; when Dice does, Mara thanks them but does not hand over a lead yet."
     "A familiar neighbor offers to sit with Dice, if Mara chooses separate short turns." :after #("test-cues") :pattern "ask ?thing about separate turns")
    (Beat "check-rest" "check-resting-places" mat
     "At the bench, Sable settles on the mat and Dice lies beside Mara's foot. A visitor can still use the other end of the seat. You move the water bowl away from the doorway after both dogs have finished. Mara watches them for a full quiet moment. ‘If we end the walk here for now, they both get a rest,’ she says. ‘We can decide about another turn when they stand, not before.’"
     "Both dogs can rest separately beside the bench while the doorway and seat remain usable." :after #("test-cues") :pattern "check the resting places by ?thing")
    (Beat "choose-plan" "discuss-the-walk" mara.id
     "You describe the three things you tried: short shared sections, a familiar person waiting with Dice for separate turns, and a rest for both. Mara looks at each dog before she answers. ‘Sable wants to explore, and Dice needs room to watch first. We can meet both needs without making them do the same thing.’ She asks which plan you will help her set up. The leads remain in her hands until she agrees a specific handoff."
     "Mara can choose a shared walk, separate turns with a familiar helper, or a rest for both." :after #("test-cues") :pattern "discuss the walk with ?thing")
    (Beat "take-turns" "arrange-separate-turns" mara.id
     "Mara asks the familiar neighbor to sit with Dice beside the bench. Dice approaches the neighbor and settles. Only then does Mara explicitly hand them Dice's lead, explaining where she is going and when she will return. Sable walks with her to the next stone. Dice remains with the neighbor at the bench. Mara plans to return, take Dice's lead, and wait for Dice to stand before offering a quiet turn. The neighbor holds Dice's lead until Mara returns."
     "Mara arranges a short, explicit lead handoff for Dice while Sable takes a turn." :after #("choose-plan" "ask-help") :group "walk-plan" :reveal #(#(sable.id brae.id) #(mara.id brae.id) #(dice.id bench.id) #(dice-lead.id neighbor) #(sable-lead.id mara.id)) :pattern "arrange separate turns with ?thing")
    (Beat "walk-together" "walk-in-sections" mara.id
     "Mara takes both leads and invites the dogs to the next stone. Sable trots ahead, then waits when Mara stops. Dice looks at a person across the street and takes a step after the person moves on. You keep the path clear, and Mara offers the next short section only when both leads are loose. At the stone she checks the dogs again. ‘That is far enough for this turn,’ she says, giving them both time to look."
     "Mara walks both dogs in short sections, stopping when either needs space." :after #("choose-plan" "test-together") :group "walk-plan" :reveal #(#(sable.id brae.id) #(dice.id brae.id) #(mara.id brae.id) #(sable-lead.id mara.id) #(dice-lead.id mara.id)) :pattern "walk in sections with ?thing")
    (Beat "rest-first" "rest-with-both" mara.id
     "Mara brings both dogs back beside the bench. Sable circles the mat and lies down. Dice chooses the clear floor on Mara's other side. She keeps both leads loose and within reach while a visitor uses the seat. You take the empty bowl away from the doorway. Mara says she will wait for the dogs to stand before deciding whether to walk again; a rest is a complete plan, not a failed walk."
     "Both dogs rest separately beside the bench while Mara keeps their leads." :after #("choose-plan" "check-rest") :group "walk-plan" :reveal #(#(sable.id bench.id) #(dice.id bench.id) #(mara.id bench.id) #(sable-lead.id mara.id) #(dice-lead.id mara.id)) :pattern "rest with both dogs and ?thing"))
  :rooms [brae.id home.id bothy.id bench.id tap.id hook.id] :closed [home.id] :cast {mara.id brae.id sable.id brae.id dice.id brae.id neighbor bench.id}
  :props {sable-lead.id brae.id dice-lead.id brae.id route.id None brush.id None cup.id None loop.id None mat None water None note None stone None cue None}
  :local {neighbor (Entity "person" "the familiar neighbor" #("neighbor") "A person Dice knows, waiting beside the bench.") mat (Entity "feature" "the dogs' resting mat" #("mat") "A place to settle beside the bench, clear of the doorway.") water (Entity "feature" "the dogs' water bowl" #("water bowl") "Mara's separate bowl lets the dogs drink in turn.") note (Entity "item" "the walking note" #("note") "A note of where each dog chose to stop.") stone (Entity "feature" "the path stone" #("stone") "A short distance from the bothy, with room to stop.") cue (Entity "feature" "the waiting cue" #("cue") "A cue to stop and wait for a loose lead.")}
  :fixtures [sable-lead.id dice-lead.id route.id brush.id cup.id loop.id note] :open-holders {mat "on"}
  :aliases {mara.id #("mara") sable.id #("sable") dice.id #("dice") sable-lead.id #("sable lead") dice-lead.id #("dice lead") route.id #("route card") brush.id #("bench brush") cup.id #("rinse cup") loop.id #("mittens loop")}
  :answers {"what is the walk plan" plan-answer "where are the dogs" dogs-answer "how does mara start a step" cue-answer "where is sable's lead" (fn [w] (at-item w sable-lead.id)) "where is the rinse cup" (fn [w] (at-item w cup.id))}
  :village v))
(setv entry-room brae.id anchor-facts #("fernwick-sable" "fernwick-dice" "fernwick-sable-lead" "fernwick-dice-lead" "mara-gill" "bracken-bothy" "bracken-bothy-kit-route-card" "bracken-bothy-west-bench-bench-brush" "bracken-bothy-water-tap-rinse-cup" "bracken-bothy-lost-mittens-hook-loop"))
(setv walkthroughs {"take-turns" #("Ask Mara Gill about the dogs." "Watch Sable." "Observe Dice." "Ask Mara Gill about the leads." "Go to Bracken Bothy." "Read Bracken Bothy route card." "Go to West Bench." "Check the bench by West Bench bench brush." "Go to Bracken Bothy." "Go to Water Tap." "Check the water by Water Tap rinse cup." "Go to Bracken Bothy." "Go to Lost Mittens Hook." "Check the doorway by Lost Mittens Hook loop." "Go to Bracken Bothy." "Go to School Brae." "Test separate cues with Mara Gill." "Discuss the walk with Mara Gill." "Ask Mara Gill about separate turns." "Arrange separate turns with Mara Gill.")
 "walk-together" #("Ask Mara Gill about the dogs." "Watch Sable." "Observe Dice." "Ask Mara Gill about the leads." "Go to Bracken Bothy." "Read Bracken Bothy route card." "Go to West Bench." "Check the bench by West Bench bench brush." "Go to Bracken Bothy." "Go to Water Tap." "Check the water by Water Tap rinse cup." "Go to Bracken Bothy." "Go to Lost Mittens Hook." "Check the doorway by Lost Mittens Hook loop." "Go to Bracken Bothy." "Go to School Brae." "Test separate cues with Mara Gill." "Discuss the walk with Mara Gill." "Try a short section with Mara Gill." "Walk in sections with Mara Gill.")
 "rest-first" #("Ask Mara Gill about the dogs." "Watch Sable." "Observe Dice." "Ask Mara Gill about the leads." "Go to Bracken Bothy." "Read Bracken Bothy route card." "Go to West Bench." "Check the bench by West Bench bench brush." "Go to Bracken Bothy." "Go to Water Tap." "Check the water by Water Tap rinse cup." "Go to Bracken Bothy." "Go to Lost Mittens Hook." "Check the doorway by Lost Mittens Hook loop." "Go to Bracken Bothy." "Go to School Brae." "Test separate cues with Mara Gill." "Discuss the walk with Mara Gill." "Go to Bracken Bothy." "Go to West Bench." "Check the resting places by the dogs' resting mat." "Go to Bracken Bothy." "Go to School Brae." "Rest with both dogs and Mara Gill.")})
(when (and (= __name__ "__main__") (in "--play" sys.argv)) (play-connected story-type))
