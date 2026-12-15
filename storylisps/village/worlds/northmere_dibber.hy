"The Line on the Dibber"
(import sys)
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story play-connected])

(setv village (Village)
      dibber (village.fact "pavel-cruz-sowing-dibber") pavel (village.one dibber.id "owner")
      home (village.one dibber.id "kept-at") bea (village.fact "bea-cruz") gita (village.fact "gita-sen")
      house (village.fact "northmere-greenhouse") lane (village.one house.id "street") mirror (village.fact "mirror-turn")
      tray "dibber-practice-tray" holes "dibber-three-holes" card "dibber-practice-card")
(assert (= "plant" (get dibber.fields "use")))
(assert (= (village.initial-placement dibber.id) #(home.id "hook")))
(assert (dibber.allowed? "lend" pavel.id))
(assert (not (dibber.allowed? "take" bea.id)))
(assert (in pavel.id (bea.targets "parent")))
(assert (in pavel.id (gita.targets "neighbor")))
(assert (= "staff" (get house.fields "access")))
(assert (house.allowed? "manage" pavel.id))
(assert (in mirror.id (lane.targets "joins")))
(defn lesson-answer [w]
  (cond (in "finish-one" w.story) "Bea checked one hole against the mark and smoothed the tray." (in "finish-three" w.story) "Bea checked three equal holes and left them labeled as practice with no seeds." (in "choose-one" w.story) "Bea chose a single depth practice." (in "choose-three" w.story) "Bea chose three holes to compare." True "Bea has not chosen a practice."))
(defn tool-answer [w]
  (cond (in "finish-one" w.story) "Pavel has his dibber back after the one-hole lesson." (in "finish-three" w.story) "Pavel has his dibber back after the three-hole lesson." (in "choose-one" w.story) "Pavel lent the dibber to Bea for one practice hole." (in "choose-three" w.story) "Pavel lent the dibber to Bea for three practice holes." True "Pavel has his dibber."))
(defn seed-answer [w]
  (cond (in "ask-seeds" w.story) "The seed packet stays closed during the practice." True "No seed has been planted."))
(defn shadow-answer [w]
  (cond (in "ask-shadow" w.story) "Gita showed that the shadow changes with the light without changing the hole depth." True "The group has not checked the shadow."))

(setv story-type
 (connected-story "The Line on the Dibber" lane.id
 "Pavel has brought his sowing dibber and a tray of damp soil out to Northmere Lane. Bea wants to learn to use the depth mark before any seed is planted. Gita can help her compare what she sees with the mark. The greenhouse is for staff, so the lesson takes place on the public path."
 "Choose one depth lesson and return Pavel’s tool after the practice."
 {"finish-one" #("finish-one" "One hole is checked and smoothed; the seeds remain closed.") "finish-three" #("finish-three" "Three labeled practice holes remain; the seeds remain closed.")}
 #(
  (Beat "ask-pavel" "ask-pavel" pavel.id
   "Pavel has brought his sowing dibber out to Northmere Lane. Bea wants to learn how deep to make a hole before opening a packet of seeds. ‘This tool belongs to me, and I can lend it for a practice on the damp soil in this tray,’ Pavel says. ‘The greenhouse is for staff, so we can do the lesson here.’ He asks Bea to decide what she wants to learn before anyone makes a hole."
   "Pavel offered his dibber for an agreed practice outside the staff greenhouse." :pattern "ask ?thing about the tool")
  (Beat "ask-bea" "ask-bea" bea.id
   "Bea points to the round end of the dibber. ‘I can push it in, but I can't see how far it goes once the soil covers it,’ she says. ‘I could make one hole and learn to feel the depth, or make three holes and learn to keep them the same.’ She wants a way to check without putting seeds in the wrong place. Pavel says both practices can use the same tray and leave the seed packet closed."
   "Bea offers a single depth practice or three matched holes, with the seed packet closed." :pattern "ask ?thing what she wants to learn" :after #("ask-pavel"))
  (Beat "test-depth" "test-depth" pavel.id
   "Pavel presses the dibber into the practice tray to a line he can see on its side, then draws it out. Bea looks into the hole and guesses how deep it is. Pavel holds the tool beside the opening; the line shows where it stopped. ‘The hole looks dark, but the mark gives us something to compare,’ she says. Pavel smooths that hole with his hand. The tray is ready for either lesson, and no seed has gone into it."
   "Pavel showed the depth mark beside one practice hole and smoothed the soil afterward." :pattern "test the depth with ?thing" :after #("ask-bea"))
  (Beat "ask-gita" "ask-gita" gita.id
   "Gita comes to the public path from Mirror Turn. ‘If Bea chooses one hole, she can put her finger beside the mark and learn where to stop. If she chooses three, she can check each against the same mark before moving on,’ she says. Bea asks whether three holes mean three seeds. ‘Not today,’ Gita replies. ‘We can learn the motion with soil and leave the packet shut.’ Pavel agrees to lend the dibber for whichever one practice Bea chooses."
   "Gita distinguished a single depth lesson from a lesson in matching three holes." :pattern "ask ?thing about the two lessons" :after #("test-depth"))
  (Beat "choose-one" "choose-one" pavel.id
   "Bea chooses one hole. Pavel offers her his dibber handle first and says he will take it back when the practice is complete. Gita holds the tray steady while Bea places a finger beside the depth mark. ‘One hole, then check it before smoothing,’ Bea says. This choice reserves the tool for a lesson in feeling the stopping point; there will not be three holes to compare in this turn."
   "Pavel lent Bea the dibber for one depth practice while Gita steadies the tray." :pattern "choose one hole with ?thing" :after #("ask-gita") :group "practice" :reveal #(#(dibber.id bea.id)))
  (Beat "choose-three" "choose-three" pavel.id
   "Bea chooses three holes. Pavel offers her the dibber handle first and asks her to return it after the trial. Gita holds the tray steady. Bea points to three separate places and checks that there is a finger's width between them. ‘Same mark each time, then compare,’ she says. This choice uses the tool for a matching lesson; the group will not treat the three empty holes as a planted row."
   "Pavel lent Bea the dibber for three matched practice holes." :pattern "choose three holes with ?thing" :after #("ask-gita") :group "practice" :reveal #(#(dibber.id bea.id)))
  (Beat "try-one" "try-one" bea.id
   "Bea presses until the side mark reaches the soil, stopping with her finger beside it. She lifts the dibber and holds it next to the hole. Gita can see that the mark meets the top edge. Bea asks to try feeling the stop again without making a second hole, so Pavel lets her set the tool into the same opening. She finds the line by touch, then smooths the soil. The practice teaches the stopping point without making a row."
   "Bea checked one hole against the mark and smoothed the tray." :pattern "practice one hole with ?thing" :after #("choose-one"))
  (Beat "try-three" "try-three" bea.id
   "Bea presses at the first place, checks the line, and lifts the dibber straight out. She repeats at the next two places. The second hole looks deeper until Gita holds the tool beside it: loose soil at the rim made the shadow longer. Bea checks all three against the same line and finds the bottoms match. She has learned to compare the depth rather than the size of the dark patch. The seed packet remains closed."
   "Bea checked three holes against one mark; a longer shadow did not mean a deeper hole." :pattern "practice three holes with ?thing" :after #("choose-three") :reveal #(#(holes tray)))
  (Beat "finish-one" "finish-one" pavel.id
   "Bea returns Pavel's dibber handle first. He checks it and puts it back with his things. Gita writes ONE HOLE, CHECK THE LINE on the tray's practice card. Bea can use that stopping point when they later choose a seed, but today the tray is smooth and the packet is still closed. The group has one clear skill to repeat, not a planted row that someone might water by mistake."
   "Bea returned the dibber after one depth practice; the tray is smooth and seeds remain closed." :pattern "finish the one hole lesson with ?thing" :after #("try-one") :group "ending" :reveal #(#(dibber.id pavel.id) #(card lane.id)))
  (Beat "finish-three" "finish-three" pavel.id
   "Bea returns the dibber handle first. Pavel checks it and keeps it with his own things. Gita puts a card beside the tray: THREE PRACTICE HOLES, NO SEEDS. The holes remain visible for the next learner to compare, but nobody should water them as a planted row. Bea can point to the equal depths and explain why the shadow in the second one was misleading."
   "Bea returned the dibber; three labeled practice holes remain with no seeds." :pattern "finish the three hole lesson with ?thing" :after #("try-three") :group "ending" :reveal #(#(dibber.id pavel.id) #(card lane.id)))
  (Beat "ask-loan" "ask-loan" pavel.id
   "You ask if you can take the dibber while Bea thinks. Pavel keeps it in his hand. ‘It's mine, and I'm offering it to Bea for the practice we agree on,’ he says. ‘Please don't take it before she chooses.’ He shows the rounded end and the line without putting the point in anyone's hand. You agree to leave the tool with him until the lesson begins. Bea says knowing the return is part of the loan helps her ask for it confidently."
   "Pavel kept his dibber until Bea chooses the agreed practice." :pattern "ask ?thing about lending the dibber" :after #("ask-pavel"))
  (Beat "ask-seeds" "ask-seeds" bea.id
   "Bea holds the closed seed packet up for you to see. ‘If we put seeds in before we know what the holes mean, someone could water the wrong place,’ she says. Gita agrees to keep the packet shut while the group practices. You ask whether that makes the lesson less real. Bea presses a finger into the damp soil and says the soil still gives her hand something to feel. The seed can wait until she is ready to plant."
   "Bea will practice in damp soil while keeping the seeds closed." :pattern "ask ?thing about the seeds" :after #("ask-bea"))
  (Beat "ask-shadow" "ask-shadow" gita.id
   "Gita points to a shallow mark on the tray that looks dark on one side. She turns the tray a little, and the dark side changes. ‘Light can make the opening look different without moving its bottom,’ she says. Bea tries looking from the other side, then holds a finger at the soil level. Pavel says a depth line gives them a more useful comparison than the shadow alone. They return the tray to a flat place before the choice."
   "Gita showed that the shadow changes with the light while the soil depth stays the same." :pattern "ask ?thing about the shadow" :after #("ask-gita"))
  (Beat "ask-clean" "ask-clean" pavel.id
   "Pavel asks Bea to wipe the dibber gently after the practice, then return it handle first. He explains that the tool is for making a clean opening, not for levering a lump of soil out of the tray. You try the motion with a finger in the air and stop when the soil would reach the line. Bea repeats the return plan. The tool stays with Pavel until he offers it for the chosen lesson."
   "Pavel explained how Bea will wipe and return the dibber after the loan." :pattern "ask ?thing about returning the tool" :after #("ask-gita"))
  (Beat "ask-space" "ask-space" gita.id
   "You ask Gita why the three places need space between them. She presses two fingers into a spare bit of damp soil, very close together. Their edges collapse into one wide opening. With a gap, each opening has its own edge to compare. Bea uses her fingers to show a gap without touching the practice tray. Gita says the exact future planting distance will depend on the seed; today the gap is only for seeing the three practice holes clearly."
   "Gita showed why the practice holes need separate edges, without claiming a planting distance." :pattern "ask ?thing about space between holes" :after #("ask-gita"))
  (Beat "ask-next" "ask-next" bea.id
   "You ask Bea what she wants the next learner to know. ‘A mark is useful only if we check where it meets the soil,’ she says. ‘A dark hole can fool you.’ She asks whether the group can leave the three holes visible if that lesson is chosen. Pavel agrees only if a clear card says there are no seeds. If the one-hole lesson is chosen, Bea will smooth it and leave the stopping instruction instead. The two possible endings preserve different evidence."
   "Bea proposed either a smooth tray with a depth reminder or labeled empty practice holes." :pattern "ask ?thing about the next learner" :after #("ask-gita"))
  (Beat "ask-wet" "ask-wet" pavel.id
   "Pavel takes a small pinch of soil from the edge of the tray and presses it between his fingers. It holds together lightly without water running out. ‘If it were dry and loose, the side might fall in before we could compare the holes,’ he says. Gita asks whether this proves it is right for every seed. ‘No. It is useful for today's practice.’ He returns the pinch at the same edge. The rest of the tray stays as it was."
   "Pavel checked that the practice soil holds a hole, without claiming it suits every seed." :pattern "ask ?thing about the soil" :after #("test-depth"))
  (Beat "ask-check" "ask-check" bea.id
   "Bea shows you how she will check her work. She puts the dibber beside a practice mark, not back inside it, so the tool does not push the bottom deeper during the check. ‘If I press again, I can't tell whether it was already that deep,’ she says. Gita agrees and offers to steady the tray while Bea looks. The group returns the tool to Pavel until the choice is made."
   "Bea will check beside a hole so the measurement does not deepen it." :pattern "ask ?thing how she will check" :after #("ask-gita")))
 :rooms [lane.id mirror.id]
 :cast {pavel.id lane.id bea.id lane.id gita.id lane.id}
 :props {dibber.id pavel.id tray lane.id holes None card None}
 :local {tray (Entity "feature" "the practice tray" #("tray") "The damp soil has a smooth surface.")
         holes (Entity "feature" "the three practice holes" #("holes") "Three holes reach to the same depth.")
         card (Entity "feature" "the practice card" #("card") "Gita has the practice card ready to write.")}
 :fixtures [dibber.id] :open-holders {tray "in"}
 :aliases {pavel.id #("pavel") bea.id #("bea") gita.id #("gita")}
 :answers {"lesson" lesson-answer "tool" tool-answer "seed" seed-answer "shadow" shadow-answer}
 :village village))
(defclass DibberPractice [story-type]
  (defn description [self item]
    (setv three (= (.get self.positions holes) tray))
    (cond
      (and (= item tray) three) "Three practice holes remain in the tray at the same depth."
      (and (= item card) self.ending) (if three "THREE PRACTICE HOLES. NO SEEDS." "ONE HOLE. CHECK THE LINE.")
      True (.description (super) item))))
(setv story-type DibberPractice)
(setv entry-room lane.id anchor-facts #("pavel-cruz-sowing-dibber" "pavel-cruz" "northmere-21-northmere-lane" "bea-cruz" "gita-sen" "northmere-greenhouse" "northmere-lane")
 walkthroughs {"finish-one" #("ask pavel about the tool" "ask bea what she wants to learn" "test the depth with pavel" "ask gita about the two lessons" "choose one hole with pavel" "practice one hole with bea" "finish the one hole lesson with pavel") "finish-three" #("ask pavel about the tool" "ask bea what she wants to learn" "test the depth with pavel" "ask gita about the two lessons" "choose three holes with pavel" "practice three holes with bea" "finish the three hole lesson with pavel")})
(setv optional-walkthroughs {"finish-three" #("ask pavel about the tool" "ask pavel about lending the dibber" "ask bea what she wants to learn" "ask bea about the seeds" "test the depth with pavel" "ask pavel about the soil" "ask gita about the two lessons" "ask gita about the shadow" "ask pavel about returning the tool" "ask gita about space between holes" "ask bea about the next learner" "ask bea how she will check" "choose three holes with pavel" "practice three holes with bea" "finish the three hole lesson with pavel")})
(when (and (= __name__ "__main__") (in "--play" sys.argv)) (play-connected story-type))
