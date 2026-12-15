"Two sounds and one counter on Well Steps."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      mat (v.fact "haw-lane-lunch-room-back-step-grip-mat")
      step (v.fact "haw-lane-lunch-room-back-step")
      lunch (v.fact "haw-lane-lunch-room")
      road (v.fact "well-steps")
      usha (v.fact "usha-patel")
      meera (v.fact "meera-patel")
      kiran (v.fact "kiran-patel"))

(assert (and (= (mat.attribute "base") "rubber")
             (= (mat.attribute "grip") "firm")))
(assert (= (mat.one "owner") lunch.id))
(assert (and (mat.allowed? "shift" usha.id)
             (mat.allowed? "lend" usha.id)))
(assert (and (= (get (get step.slots "shelf") "access") "keeper")
             (= (step.one "street") road.id)))
(assert (and (= (get usha.fields "pronouns") "she")
             (= (get meera.fields "pronouns") "she")
             (= (get kiran.fields "pronouns") "they")
             (= (road.attribute "access") "open")))

(setv entry-room road.id
      anchor-facts #("haw-lane-lunch-room-back-step-grip-mat"
                     "haw-lane-lunch-room-back-step"
                     "haw-lane-lunch-room"
                     "well-steps"
                     "usha-patel"
                     "meera-patel"
                     "kiran-patel")
      shelf "haw-count-shelf"
      ledge "haw-count-ledge"
      line "haw-count-line"
      near "haw-count-near-patch"
      far "haw-count-far-patch"
      block "haw-count-block"
      blue "haw-count-blue"
      red "haw-count-red"
      marker "haw-count-marker")

(defn mat-place [w]
  (if (= (.get w.positions mat.id) shelf)
    "The mat is on the covered high shelf. It is not visible from the street."
    (at-item w mat.id)))

(defn rule-state [w]
  (cond
    (in "choose-distance" w.story)
      "The final round will count the counter nearest the block. Each player has one roll."
    (in "choose-landing" w.story)
      "The final round will count counters that finish on the mat. Each player has one roll."
    (in "negotiate" w.story)
      "The players have agreed on two possible rules, but have not chosen one."
    True
      "Kiran called a point for each sound. The players have not yet agreed on a final rule."))

(defn score-state [w]
  (cond
    (in "distance-end" w.story)
      "Blue finished nearest the block, so Kiran won the distance round."
    (in "landing-end" w.story)
      "Blue finished on the mat and red finished beside it, so Kiran won the landing round."
    (in "distance-red" w.story)
      "Both counters have stopped. Blue is closer to the block than red."
    (in "distance-blue" w.story)
      "Blue has stopped near the block. Meera has not rolled red yet."
    (in "landing-red" w.story)
      "Both counters have stopped. Blue is on the mat; red is beside it."
    (in "landing-blue" w.story)
      "Blue is on the mat. Meera has not rolled red yet."
    (in "second-roll" w.story)
      "In the first round each player rolled one counter. Kiran first called two for blue's two sounds."
    True
      "Kiran called two for blue's two sounds. Meera has not rolled red yet."))

(defn first-round [w]
  (if (in "second-roll" w.story)
    "Blue struck the block twice on one roll. Red made one sound on its one roll. The sounds did not count the number of counters."
    "Blue struck the block twice on one roll. Kiran called two; red has not been rolled yet."))

(setv story-type
 (connected-story
  "Kiran's Two Clacks"
  road.id
  "‘Two!’ Kiran calls. Their blue counter has just struck a wooden block twice and come to rest on the paving beside it. Meera holds a red counter at the line and looks from the block to Kiran. Usha is outside the Lunch Room, close to its Back Step. A covered high shelf and a low counter stand nearby. Meera says, ‘Wait. What are we counting?’"
  "Help the players agree on a rule and play their last round."
  {"landing-end" #("landing-round" "The blue counter stays on the mat; the red counter stays beside it.")
   "distance-end" #("distance-round" "The blue counter stays near the block; the red counter stays on the mat beyond it.")}
  #(
   (Beat "question-score" "question-score" kiran.id
    "Kiran holds up two fingers. ‘Clack, clack. That's two points.’ They point at the blue counter beside the block, not at a second counter. Meera turns her red counter over in her hand. ‘I heard both sounds too,’ she says. ‘Let me have my turn before we say who is ahead.’ Kiran grins and makes room at the line."
    "Kiran counted two sounds from one blue counter."
    :pattern "question the score with ?thing")

   (Beat "second-roll" "second-roll" meera.id
    "Meera rolls red from the line. It taps the block once and stops on the paving beside blue. ‘One for me,’ she says, then makes a face. ‘But we each sent one counter.’ Kiran bends to see both small circles. The block is between the line and the patch beyond it; a straight roll to that far patch would meet the wood."
    "Meera rolled red once; it stopped beside blue."
    :after #("question-score")
    :reveal #(#(red near))
    :pattern "roll the red counter with ?thing")

   (Beat "challenge" "challenge" meera.id
    "Meera points first to blue, then to red. ‘One each. Blue made two sounds because it hit the wood twice. That doesn't make another counter.’ Kiran opens their mouth, then looks down again. ‘I wanted the sounds to count,’ they say. Meera isn't ready to give up the game. She wants a last round they can both understand."
    "Meera distinguished counters from sounds."
    :after #("second-roll")
    :pattern "compare the counters with ?thing")

   (Beat "test-sound" "test-sound" block
    "You tap the block twice with one finger. The two dry clacks sound much like blue's roll. Kiran taps it three times and laughs. ‘My finger didn't turn into three fingers.’ Meera smiles, but points out that a sound can still be fun. Kiran agrees to leave the first call behind and find something they can count at the end."
    "A sound test changed Kiran's mind about the first call."
    :after #("challenge")
    :pattern "tap the wood on ?thing")

   (Beat "negotiate" "negotiate-rule" kiran.id
    "Kiran wants a target; Meera wants each counter to get one roll. Together they offer two rules. They could count counters that stop on a mat on the near side of the block. Or they could roll from the same line and see whose counter stops closest to the block, with the mat beyond it. Each player will roll once. Neither rule has been chosen."
    "The players offered a landing rule and a distance rule."
    :after #("test-sound")
    :pattern "settle the possible rules with ?thing")

   (Beat "ask-mat" "ask-mat" usha.id
    "Usha looks toward the covered shelf at the Back Step. ‘There's a small grip mat up there,’ she says. ‘The Lunch Room owns it, and I can shift it for your game.’ She wants it kept clear of passing feet. Kiran asks whether it can be a target as well as a stop. ‘Let's see where you need it,’ Usha says."
    "Usha agreed to shift the Lunch Room mat for the game."
    :after #("negotiate")
    :pattern "ask ?thing about the grip mat")

   (Beat "bring-mat" "bring-mat" usha.id
    "Usha reaches the covered high shelf and brings down the green oval mat. Its gray edge bends in her hand. She sets it on the low counter beside the street, where everyone can see its plain face. ‘Tell me which place you want,’ she says. ‘I'll move it there.’ The two game counters remain beside the block."
    "Usha moved the mat from the shelf to the low counter."
    :after #("ask-mat")
    :reveal #(#(mat.id ledge))
    :pattern "ask ?thing to bring the mat")

   (Beat "reset" "reset-counters" meera.id
    "Meera gathers red while Kiran picks up blue. They bring both counters back to the line and leave them there, ready for another roll. Kiran gives blue a little spin with one finger, but catches it before it crosses the line. ‘One roll each,’ they say. Meera nods. The block stays where it is, with a patch on either side."
    "Meera and Kiran returned the counters to the line."
    :after #("bring-mat")
    :reveal #(#(blue line) #(red line))
    :pattern "reset the counters with ?thing")

   (Beat "sound-memory" "remember-sounds" kiran.id
    "Kiran taps two fingers against their knee. ‘I really did hear two,’ they say. ‘I didn't make that part up. I just called them two counters when blue was the only one moving.’ They look pleased at the memory of the clacks anyway. ‘A quiet roll can win now, if it does what the rule says.’"
    "Kiran remembered the two sounds without treating them as two counters."
    :after #("challenge")
    :pattern "ask ?thing about those sounds")

   (Beat "mat-detail" "explain-mat" usha.id
    "Usha describes the mat as small, light and made with a rubber base. Its firm grip makes it useful at the Back Step; its plain face gives the counters a clear place to land. ‘It's not a prize,’ she says with a quick smile. ‘It's a piece of the game for now.’ She asks the players to leave room for people passing."
    "Usha described the mat and its use."
    :after #("ask-mat")
    :pattern "ask ?thing what the mat is like")

   (Beat "choose-landing" "choose-landing" meera.id
    "Meera chooses the landing rule, and Kiran agrees. Each will roll once from the line; a counter scores one only if it finishes on the mat. The near patch gives a straight roll a chance without having to pass through the block. ‘A sound doesn't score,’ Kiran adds. The mat is still on the low counter; nobody has moved it yet."
    "The players chose to count counters that finish on the mat."
    :after #("reset")
    :group "final-rule"
    :pattern "choose the landing round with ?thing")

   (Beat "mark-landing" "mark-landing" meera.id
    "You move the little marker from the line to the near patch, on the line side of the block. Meera crouches beside it and looks back toward the counters. ‘Here. The wood won't be in the way of a straight roll.’ Kiran tries the view too, then steps back. The marker shows the place; the mat has not arrived there yet."
    "The visitor marked the near patch for the mat."
    :after #("choose-landing")
    :reveal #(#(marker near))
    :pattern "mark the near patch with ?thing")

   (Beat "place-landing" "place-landing" usha.id
    "Usha lifts the mat from the low counter and lays it on the near patch beside the marker. Its green face is up, with the block beyond it. Kiran runs a finger around the gray edge and draws their hand away. ‘There's a target now.’ Meera checks the line with her eyes; she can see the whole mat from there."
    "Usha moved the mat onto the near patch."
    :after #("mark-landing")
    :reveal #(#(mat.id near))
    :pattern "ask ?thing to set the near mat")

   (Beat "landing-blue" "roll-landing-blue" kiran.id
    "Kiran crouches at the line and gives blue a careful push. The counter slides onto the mat, turns a little and stops there without touching the block. Kiran starts to call out, then looks at Meera. ‘One counter on the mat. That's one point.’ Meera holds red ready and studies the open space beside blue before she rolls."
    "Kiran rolled blue onto the mat."
    :after #("place-landing")
    :reveal #(#(blue mat.id))
    :pattern "roll blue for the landing with ?thing")

   (Beat "landing-red" "roll-landing-red" meera.id
    "Meera sends red toward the mat. It slips past the rounded edge and stops on the paving beside it. The red counter is close enough for its shadow to touch green, but the counter itself is not on the mat. ‘Oh, that's a good near miss,’ Kiran says. Meera laughs. ‘Near doesn't count under this rule. I chose it too.’"
    "Meera rolled red beside the mat, not onto it."
    :after #("landing-blue")
    :reveal #(#(red near))
    :pattern "roll red for the landing with ?thing")

   (Beat "landing-end" "finish-landing" meera.id
    "Meera points to blue on the mat and red on the paving. ‘One to Kiran, none to me.’ Kiran gives a small bow from the line. Usha smiles at the two counters, then leaves the mat where it is while the players look at the result. ‘Next time,’ Meera says, ‘I'll aim a little more to the left.’"
    "Kiran won the landing round with blue on the mat."
    :after #("landing-red")
    :pattern "finish the landing round with ?thing")

   (Beat "choose-distance" "choose-distance" kiran.id
    "Kiran chooses the distance rule, and Meera agrees. Each will roll once from the line. The counter that stops closest to the block wins, whether it is on the near side or beyond the wood. Usha can set the mat on the far patch as a stop. The mat remains on the low counter while Kiran and Meera look at the route."
    "The players chose to compare distance from the block."
    :after #("reset")
    :group "final-rule"
    :pattern "choose the distance round with ?thing")

   (Beat "mark-distance" "mark-distance" kiran.id
    "You carry the little marker from the line around the block to the far patch. Kiran follows its path with a finger. ‘A straight roll would hit the block. I can aim beside it, though.’ Meera walks her eyes from the line to the marker and back. It marks a place for the mat, not a point already won."
    "The visitor marked the far patch beyond the block."
    :after #("choose-distance")
    :reveal #(#(marker far))
    :pattern "mark the far patch with ?thing")

   (Beat "place-distance" "place-distance" usha.id
    "Usha lifts the mat from the low counter and carries it around the block. She lays it green side up on the far patch beside the marker. From the line, part of the mat is hidden by the wood. Kiran steps to one side to see the whole oval, then returns to the line. Meera says she'll aim around the block."
    "Usha moved the mat onto the far patch."
    :after #("mark-distance")
    :reveal #(#(mat.id far))
    :pattern "ask ?thing to set the far mat")

   (Beat "distance-blue" "roll-distance-blue" kiran.id
    "Kiran rolls blue from the line. It reaches the near side of the block, taps the wood and stops right beside it. ‘That's close,’ Meera says. Kiran starts to count the tap, then stops and grins. ‘No points for noise. You can still get close on the other side.’ Blue stays beside the block while Meera takes her place."
    "Kiran rolled blue to the near side of the block."
    :after #("place-distance")
    :reveal #(#(blue near))
    :pattern "roll blue for distance with ?thing")

   (Beat "distance-red" "roll-distance-red" meera.id
    "Meera aims to one side of the wood. Red passes the block and comes to rest on the mat beyond it. Kiran walks around for a better look. Red is on green, but there is more paving between red and the block than between blue and the block. ‘I got around it,’ Meera says. ‘You did,’ Kiran answers, ‘but I'm closer.’"
    "Meera rolled red onto the far mat; blue is closer to the block."
    :after #("distance-blue")
    :reveal #(#(red mat.id))
    :pattern "roll red for distance with ?thing")

   (Beat "distance-end" "finish-distance" kiran.id
    "Kiran points to the short space between blue and the block, then to the longer space on the far side. Meera agrees that blue is closer. ‘You win this one,’ she says, ‘and I got my counter past the wood.’ Usha leaves the mat in place while they enjoy looking at the two routes. Kiran gives the block one last quiet tap."
    "Kiran won the distance round with blue nearest the block."
    :after #("distance-red")
    :pattern "finish the distance round with ?thing")
   )
  :rooms [road.id]
  :cast {usha.id road.id meera.id road.id kiran.id road.id}
  :props {mat.id shelf
          shelf road.id ledge road.id line road.id near road.id far road.id
          block near blue near red line marker line}
  :local {
    shelf (Entity "feature" "the covered high shelf" #("high shelf" "shelf")
                  "A covered shelf at the Back Step, too high for the game. Usha can reach it.")
    ledge (Entity "feature" "the low counter" #("low counter" "counter")
                  "A low counter beside the Back Step, clear enough to hold the small mat.")
    line (Entity "feature" "the starting line" #("starting line" "line")
                 "A line on the paving from which each player rolls.")
    near (Entity "feature" "the near patch" #("near patch")
                 "Paving between the starting line and the wooden block.")
    far (Entity "feature" "the far patch" #("far patch")
                "Paving beyond the block, partly hidden from the starting line.")
    block (Entity "feature" "the wooden block" #("wooden block" "block")
                  "A small wooden block in the path of a straight roll to the far patch.")
    blue (Entity "feature" "the blue counter" #("blue counter" "blue")
                 "Kiran's small blue game counter.")
    red (Entity "feature" "the red counter" #("red counter" "red")
                "Meera's small red game counter.")
    marker (Entity "feature" "the little marker" #("little marker" "marker")
                   "A small marker for showing where the mat should go.")}
  :details {mat.id "The Lunch Room's small green oval grip mat has a gray edge and a plain face."}
  :aliases {usha.id #("usha") meera.id #("meera") kiran.id #("kiran")
            mat.id #("mat" "grip mat")}
  :fixtures [mat.id shelf ledge line near far block blue red marker]
  :open-holders {ledge "on" line "on" near "on" far "on" mat.id "on"}
  :answers {
    "where is the mat" mat-place
    "where is the blue counter" (fn [w] (at-item w blue))
    "where is the red counter" (fn [w] (at-item w red))
    "where is the marker" (fn [w] (at-item w marker))
    "what is the rule" rule-state
    "what is the score" score-state
    "what happened in the first round" first-round}
  :village v))

(setv common
  #("question the score with kiran"
    "where is the mat"
    "roll the red counter with meera"
    "where is the mat"
    "compare the counters with meera"
    "tap the wood on block"
    "settle the possible rules with kiran"
    "ask usha about the grip mat"
    "where is the mat"
    "ask usha to bring the mat"
    "where is the mat"
    "reset the counters with meera"
    "where is the mat"))

(setv landing-route
  #("choose the landing round with meera"
    "where is the mat"
    "mark the near patch with meera"
    "where is the mat"
    "ask usha to set the near mat"
    "where is the mat"
    "roll blue for the landing with kiran"
    "where is the mat"
    "roll red for the landing with meera"
    "where is the mat"
    "finish the landing round with meera"))

(setv distance-route
  #("choose the distance round with kiran"
    "where is the mat"
    "mark the far patch with kiran"
    "where is the mat"
    "ask usha to set the far mat"
    "where is the mat"
    "roll blue for distance with kiran"
    "where is the mat"
    "roll red for distance with meera"
    "where is the mat"
    "finish the distance round with kiran"))

(setv walkthroughs
  {"landing-end" (+ common landing-route)
   "distance-end" (+ common distance-route)})

(setv optional-walkthroughs
  {"landing-end"
    (+ common #("ask kiran about those sounds"
                "ask usha what the mat is like"
                "what happened in the first round"
                "what is the rule")
       landing-route)
   "distance-end"
    (+ common #("ask kiran about those sounds"
                "ask usha what the mat is like"
                "where is the blue counter"
                "what is the score")
       distance-route)})
