"What the Walk Counts"
(import sys)
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story play-connected])

(setv village (Village)
      haw (village.fact "haw-lane") steps (village.fact "well-steps") white (village.fact "whitepath")
      kiran (village.fact "kiran-patel") meera (village.fact "meera-patel") enid (village.fact "enid-pike")
      home (village.one kiran.id "home") card "haw-walk-card" step-result "personal-step-count" stop-result "shared-stop-count")
(assert (= "paved" (get haw.fields "surface")))
(assert (= "gravel" (haw.attribute "verge" "baseline")))
(assert (in steps.id (haw.targets "joins")))
(assert (in white.id (haw.targets "joins")))
(assert (in meera.id (kiran.targets "sibling")))
(assert (= steps.id (home.one "street")))
(assert (= 73 (get enid.fields "age")))
(defn walk-answer [w]
  (cond (in "finish-steps" w.story) "Kiran has a card with six steps for Meera and eight for Kiran over the same stretch." (in "finish-stops" w.story) "Kiran has a card with three shared stops: start, middle and end." (in "choose-steps" w.story) "Kiran chose separate step counts for one stretch." (in "choose-stops" w.story) "Kiran chose three shared stops without individual step counts." True "The group has not chosen a counting game."))
(defn lane-answer [w]
  (cond (in "check-lane" w.story) "Haw Lane has a paved walk and gravel edge; it joins Well Steps and Whitepath." True "The lane has not been checked together."))
(defn time-answer [w]
  (cond (in "ask-time" w.story) "A step count alone does not establish how long the walk took." True "The group has not discussed time."))
(defn pause-answer [w]
  (cond (in "ask-pause" w.story) "Either walker may ask for an extra pause, and the group will not hide it from the count." True "The group has not discussed an extra pause."))

(setv story-type
 (connected-story "What the Walk Counts" haw.id
 "On Haw Lane, Kiran and Meera want to make a walk card for Kit. They can count their own steps over the same stretch or walk together and count three stopping places. Enid will read the card at the Well Steps end. The result needs to say exactly what was counted."
 "Choose one counting game and walk to the clear place beyond the turn."
 {"finish-steps" #("finish-steps" "Kiran keeps two personal step counts for one stretch.") "finish-stops" #("finish-stops" "Kiran keeps three shared stopping places without personal step counts.")}
 #(
  (Beat "ask-kiran" "ask-kiran" kiran.id
   "Kiran stands on Haw Lane with Meera and a small blank card. ‘I want to show Kit how a walk can be counted,’ they say. ‘We could each count our own steps to Well Steps, or walk together and count the places where we stop. The two counts would answer different questions.’ Meera offers to try either game, but wants the card to say what was counted. They ask you to check the street before choosing."
   "Kiran offers a count of separate steps or shared stopping places." :pattern "ask ?thing about the walk")
  (Beat "ask-meera" "ask-meera" meera.id
   "Meera points to the paved walk and the gravel edge. ‘We can stay where people can pass, and we can stop before the turn into Well Steps rather than in it,’ she says. Kiran asks whether her steps must match theirs. ‘No. A step count belongs to the person who took the steps. A shared stop is something we both agree has happened.’ The group will decide which result to make for Kit."
   "Meera distinguished one person’s steps from a shared stop." :pattern "ask ?thing about counting" :after #("ask-kiran"))
  (Beat "check-lane" "check-lane" haw.id
   "You look along Haw Lane. Its walk is paved, with a gravel edge. It joins Well Steps at one end and Whitepath at the other. Kiran chooses the Well Steps end for this game and points to a place beyond the turn where the group can stop without blocking it. Meera asks a passer to go first, then stands beside Kiran. They have checked where the walk will go but have not chosen what to count."
   "Haw Lane has a paved walk and gravel edge and joins Well Steps and Whitepath." :pattern "check the lane at ?thing" :after #("ask-meera"))
  (Beat "ask-enid" "ask-enid" enid.id
   "Enid meets the group on Haw Lane before returning to Well Steps. ‘If you give Kit a number, tell him what it counts and where the walk began and ended,’ she says. Kiran asks whether a shorter step count means a faster walk. ‘Not by itself. We have not measured time,’ Enid replies. She offers to wait at the clear place beyond the Well Steps turn and read the card after the group arrives."
   "Enid will read a labeled count at the Well Steps end; steps alone do not show speed." :pattern "ask ?thing about the card" :after #("check-lane"))
  (Beat "ask-same" "ask-same" kiran.id
   "Kiran asks how they will know that both step counts cover the same stretch. Meera points to the agreed start and the clear place beyond the Well Steps turn. ‘Use the same two places, even though we walk one at a time,’ she says. Kiran repeats both names. Enid offers to wait at the end rather than walk the distance for them. The plan does not require their steps to begin on the same foot or match in size."
   "Kiran and Meera agreed to the same start and end for separate step counts." :pattern "ask ?thing about the same stretch" :after #("ask-enid"))
  (Beat "ask-middle" "ask-middle" meera.id
   "Meera asks Kiran how a shared middle stop should be chosen. Kiran points to a clear place along the walk, away from the turn. ‘We can both say when we are there, then wait until we are ready to go on,’ they say. Enid asks if that place must always be the middle by distance. Meera says no; it is the middle stop in their sequence, not a claim that the route has been measured into equal halves."
   "Meera and Kiran chose a clear middle stop without claiming it divides the distance equally." :pattern "ask ?thing about the middle stop" :after #("ask-enid"))
  (Beat "choose-steps" "choose-steps" kiran.id
   "Kiran chooses separate step counts. Meera will walk the marked part once and count her steps; Kiran will walk the same part and count theirs. The other person waits at the side rather than trying to match their feet. This early choice can show that two people use different numbers of steps for the same stretch, but it does not record how many places they stopped together."
   "Kiran chose two separate step counts over the same stretch." :pattern "choose the step counts with ?thing" :after #("ask-enid") :group "count")
  (Beat "choose-stops" "choose-stops" kiran.id
   "Kiran chooses shared stops. Meera and Kiran will walk together and agree on three places to stop: the start, a clear place along Haw Lane, and the place beyond the Well Steps turn. They will not count their individual steps. This early choice records a sequence both can use together, but it will not tell Kit how many steps either person took."
   "Kiran chose three shared stops without counting individual steps." :pattern "choose the shared stops with ?thing" :after #("ask-enid") :group "count")
  (Beat "walk-steps" "walk-steps" meera.id
   "Meera walks the agreed stretch and counts six steps. Kiran then walks the same stretch and counts eight. Each stops beyond the turn where Enid is waiting. ‘My eight does not mean I went farther,’ Kiran says. Meera agrees: the start and end were the same, and their steps were different sizes. They put SIX FOR MEERA and EIGHT FOR KIRAN on the card without adding a time."
   "Meera counted six steps and Kiran eight over the same stretch." :pattern "walk the step counts with ?thing" :after #("choose-steps") :reveal #(#(meera.id steps.id) #(kiran.id steps.id) #(enid.id steps.id) #(card steps.id)))
  (Beat "walk-stops" "walk-stops" meera.id
   "Kiran and Meera stand at the start and call it one. They walk to the clear place along Haw Lane and call it two. At the place beyond the Well Steps turn they stop and call it three. Enid waits there without counting their feet. The group writes START, MIDDLE, END on the card. They have made a sequence of shared places, not a number of individual steps or a time for the walk."
   "Kiran and Meera counted three shared stops: start, middle and end." :pattern "walk the shared stops with ?thing" :after #("choose-stops") :reveal #(#(meera.id steps.id) #(kiran.id steps.id) #(enid.id steps.id) #(card steps.id)))
  (Beat "finish-steps" "finish-steps" enid.id
   "Enid reads the card at Well Steps. It says six steps for Meera and eight for Kiran over the same stretch; it does not say how long either walk took. She gives the card to Kiran to show Kit. Kiran can explain why different step counts need not mean different distances. The group leaves the turn clear and does not claim to have counted shared stops."
   "Kiran keeps a card with two personal step counts for the same stretch." :pattern "finish the step card with ?thing" :after #("walk-steps") :group "ending" :reveal #(#(card kiran.id) #(step-result steps.id)))
  (Beat "finish-stops" "finish-stops" enid.id
   "Enid reads the card at Well Steps. It says START, MIDDLE, END for three shared stops; it does not give either person's step count. She gives the card to Kiran to show Kit. Kiran can use the three places to explain the walk together. The group leaves the turn clear and does not claim to have measured how long the walk took."
   "Kiran keeps a card with three shared stopping places and no personal step counts." :pattern "finish the stop card with ?thing" :after #("walk-stops") :group "ending" :reveal #(#(card kiran.id) #(stop-result steps.id)))
  (Beat "ask-gravel" "ask-gravel" meera.id
   "You ask whether the gravel edge is the place where the group must walk. Meera says the walk is paved and the gravel lies beside it. ‘We can use the edge as something to notice, but we shouldn't tell Kit to step off the path to touch it,’ she says. Kiran points from the paved surface to the gravel without leaving the walk. Enid agrees that a clue can be seen without making it a new destination."
   "Meera used the gravel edge as something to notice, not a place to step." :pattern "ask ?thing about the gravel" :after #("check-lane"))
  (Beat "ask-time" "ask-time" enid.id
   "You ask if six steps are necessarily faster than eight. Enid asks what time each walk took. Nobody has measured it. ‘Then the step counts don't answer that question,’ she says. Kiran puts a blank beside TIME on the practice card and asks whether a later person can measure it. Enid says yes, but today's card should not fill that blank from a guess about step count."
   "Enid said a step count alone does not establish how long a walk took." :pattern "ask ?thing about time" :after #("ask-enid"))
  (Beat "ask-start" "ask-start" kiran.id
   "Kiran places a small paper mark on the start place and asks Meera to point to the end before counting. Meera points beyond the turn, not into it. They agree to use the same start and end if they choose separate counts. You ask if the paper will stay on the public path. Kiran picks it up and says it was only for the check; they will name the places instead of leaving paper underfoot."
   "Kiran and Meera agreed on the same start and end without leaving paper on the path." :pattern "ask ?thing about the start" :after #("ask-enid"))
  (Beat "ask-pause" "ask-pause" meera.id
   "You ask how a shared stop begins. Meera says either walker can ask for a pause, and both wait until the other is ready before continuing. Kiran asks whether an extra pause would spoil the three-stop plan. ‘No. We can say we paused there too, rather than hide it to keep the number neat,’ Meera says. Enid agrees that a count should describe what happened, not force the walk to match a card."
   "Either walker may ask for an extra pause without hiding it from the count." :pattern "ask ?thing about a pause" :after #("ask-enid"))
  (Beat "ask-turn" "ask-turn" enid.id
   "Enid stands beyond the Well Steps turn and shows where the group can meet her. She does not wait in the middle of the turn. Kiran walks the last few steps without counting them as the real round, then returns to the start. Enid asks to be told when the actual count begins so she does not mistake the practice for a result. The two possible games still share a clear end."
   "Enid showed a clear end beyond the turn and distinguished practice from the real count." :pattern "ask ?thing about the end" :after #("ask-enid"))
  (Beat "ask-size" "ask-size" meera.id
   "Meera puts one foot beside Kiran's and asks them to compare a comfortable step, not stretch to match her. Kiran's next step ends sooner on the path. You ask whether that means Kiran must take smaller steps every day. ‘Only that we saw these two steps today,’ Meera says. They return to the agreed start without recording a count. The later step game will use the steps each person actually takes."
   "Meera and Kiran compared comfortable steps without making a rule for every day." :pattern "ask ?thing about step size" :after #("ask-enid"))
  (Beat "ask-other" "ask-other" kiran.id
   "You ask why the group is not walking toward Whitepath too. Kiran says Haw Lane really joins it, but they chose Well Steps as the end for this game. ‘I could count the other way another day. I won't put its number on this card without walking it,’ they say. Enid agrees to read a card for the chosen stretch rather than expect the group to complete every street in one visit."
   "Kiran left the Whitepath direction for another walk." :pattern "ask ?thing about whitepath" :after #("check-lane"))
  (Beat "ask-reader" "ask-reader" enid.id
   "Enid practices reading a card that says only EIGHT. She asks whether it means steps, minutes, or stops. Kiran adds KIRAN STEPS and names the start and end on the practice card. Meera says the shared-stop version would need a different label. Enid reads that one as THREE STOPS, not three steps. The group will make only the card for the chosen game, but either label can be clear."
   "Enid asked for a label saying who or what was counted." :pattern "ask ?thing to read a sample card" :after #("ask-enid")))
 :rooms [haw.id steps.id white.id]
 :cast {kiran.id haw.id meera.id haw.id enid.id haw.id}
 :props {card haw.id step-result haw.id stop-result haw.id}
 :local {card (Entity "feature" "the walk card" #("walk card" "card") "A card for the chosen count.") step-result (Entity "feature" "the step count" #("step count") "The separate step counts for the chosen stretch.") stop-result (Entity "feature" "the shared stop count" #("stop count") "The three places used for a shared walk.")}
 :fixtures [card step-result stop-result]
 :aliases {kiran.id #("kiran") meera.id #("meera") enid.id #("enid") haw.id #("haw lane")}
 :answers {"walk" walk-answer "lane" lane-answer "time" time-answer "pause" pause-answer}
 :village village))
(setv entry-room haw.id anchor-facts #("haw-lane" "well-steps" "whitepath" "kiran-patel" "meera-patel" "enid-pike" "gorsewell-23-well-steps")
 walkthroughs {"finish-steps" #("ask kiran about the walk" "ask meera about counting" "check the lane at haw lane" "ask enid about the card" "choose the step counts with kiran" "walk the step counts with meera" "go to well steps" "finish the step card with enid") "finish-stops" #("ask kiran about the walk" "ask meera about counting" "check the lane at haw lane" "ask enid about the card" "choose the shared stops with kiran" "walk the shared stops with meera" "go to well steps" "finish the stop card with enid")})
(setv optional-walkthroughs {"finish-stops" #("ask kiran about the walk" "ask meera about counting" "check the lane at haw lane" "ask meera about the gravel" "ask kiran about whitepath" "ask enid about the card" "ask enid about time" "ask kiran about the start" "ask meera about a pause" "ask enid about the end" "ask meera about step size" "ask enid to read a sample card" "ask kiran about the same stretch" "ask meera about the middle stop" "choose the shared stops with kiran" "walk the shared stops with meera" "go to well steps" "finish the stop card with enid")})
(when (and (= __name__ "__main__") (in "--play" sys.argv)) (play-connected story-type))
