"The Brush Bina Will Need"
(import sys)
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story play-connected])
(setv village (Village) comb (village.fact "bina-gray-paint-comb") bina (village.one comb.id "owner") home (village.one comb.id "kept-at") cross (village.one home.id "street") nia (village.fact "nia-gray") brush "bina-practice-brush" cloth "bina-brush-cloth" card "bina-brush-check-card" dry "bina-brush-dry-place" work "bina-brush-work-place" line "bina-added-line")
(assert (= "clean" (get comb.fields "use")))
(assert (= home.id (get (village.initial-placement comb.id) 0)))
(assert (comb.allowed? "lend" bina.id))
(assert (in bina.id (nia.targets "parent")))
(defn result-answer [w] (cond (in "finish-work" w.story) "Bina cleaned the brush, checked it, and kept it at the work place for the next mark." (in "finish-dry" w.story) "Bina cleaned the brush, checked it, and left it at the dry place for later." True "Bina has not chosen where to leave the cleaned brush."))
(defn check-answer [w] (if (in "check-brush" w.story) "Bina separated the brush hair with her comb and checked for paint; Nia watched without pulling." "The brush has not yet been checked with the comb."))
(defn owner-answer [w] "Bina owns the paint comb and handles it herself unless she chooses to lend it.")
(setv story-type
 (connected-story "The Brush Bina Will Need" cross.id
 "Outside on Gravel Cross, Bina has finished a small paint sample. Nia wants to help get the brush ready for its next use. Bina can clean it with her paint comb and either keep it at the work place for another mark or leave it at a dry place for later."
 "Help Bina check the brush and choose where it goes after cleaning."
 {"finish-work" #("finish-work" "Bina keeps the cleaned brush ready at the work place.") "finish-dry" #("finish-dry" "Bina leaves the cleaned brush at the dry place.")}
 #((Beat "ask-bina" "ask-bina" bina.id
    "Bina shows Nia a brush from the paint sample. ‘Paint has gathered near the brush hair,’ she says. ‘My paint comb helps me clean between them. I will handle the comb and the brush; you can help me check what comes away and decide whether we need the brush again today.’ She has not offered the comb to the visitor."
    "Bina offered to clean the brush with her own paint comb." :pattern "ask ?thing about the brush" :reveal #(#(comb.id bina.id) #(brush bina.id) #(cloth cross.id) #(card cross.id)))
   (Beat "ask-nia" "ask-nia" nia.id
    "Nia points to the paint sample. ‘I wanted to add one more line, but I might wait until tomorrow,’ she says. Bina asks her not to decide until they have checked the brush. If Nia wants another mark, the clean brush can stay at the work place. If she is done, Bina can leave it at the dry place."
    "Nia may make another mark or stop for today." :pattern "ask ?thing about the sample" :after #("ask-bina"))
   (Beat "check-place" "check-place" bina.id
    "Bina puts a cloth beside the work place and keeps the walking path on Gravel Cross clear. She shows Nia the separate dry place, where the brush can rest without touching the paint sample. The two places have different jobs: one keeps the brush near the work; the other gives it room to dry away from it. Nia agrees to look from the side."
    "Bina prepared separate work and dry places beside a clear path." :pattern "check the two places with ?thing" :after #("ask-nia"))
   (Beat "check-brush" "check-brush" bina.id
    "Bina holds the brush over the cloth and carefully draws her comb through the brush hair. A little paint comes away onto the cloth. Nia points to it rather than pulling at the brush hair. Bina turns the brush and checks the other side, then puts the comb down beside her. The check shows where paint remains; it is not permission to use the comb on another tool."
    "Bina used her comb to separate the brush hair and check the paint." :pattern "check the brush with ?thing" :after #("check-place"))
   (Beat "clean-brush" "clean-brush" bina.id
    "Bina cleans the brush over the cloth and checks both sides again. She draws the comb through once more and sees no more paint come away in this check. Nia compares the clean side with the first mark on the cloth. Bina says the cloth records what came off; it does not mean a brush will stay clean after another paint mark."
    "Bina cleaned and checked the brush while Nia observed the cloth." :pattern "clean the brush with ?thing" :after #("check-brush"))
   (Beat "try-work" "try-work" nia.id
    "Nia holds the sample card at the work place while Bina places the cleaned brush beside it. Nia points where she would like another line. She has not made the mark yet. Bina says the brush can wait there for that job, but should be cleaned again after touching paint. She lifts it away while they check the dry place too."
    "Nia planned another mark with the clean brush at the work place." :pattern "try the work place with ?thing" :after #("clean-brush"))
   (Beat "try-dry" "try-dry" bina.id
    "Bina places the brush at the dry place, apart from the sample card. Nia can see where to find it later, but the brush is no longer next to the card for an immediate line. Bina lifts it again and asks Nia whether she wants to make another mark now or leave the brush here for later."
    "Bina showed where the brush can rest away from the sample." :pattern "try the dry place with ?thing" :after #("try-work"))
   (Beat "agree-choice" "agree-choice" nia.id
    "Nia says she is willing to try either plan. If the brush stays at the work place she can make one more line with Bina. If it goes to the dry place she will stop painting for now. Bina will put her paint comb away in either case. They ask the visitor to choose what happens today."
    "Nia compared another paint mark with stopping and drying the brush." :pattern "agree the two plans with ?thing" :after #("try-dry"))
   (Beat "choose-work" "choose-work" bina.id
    "You choose one more line. Bina returns the clean brush to the work place and puts her comb away. Nia points to the sample card and asks Bina to help make the line. Bina agrees to clean the brush again afterward; the earlier clean check does not cover a fresh use of paint."
    "Bina placed the brush at the work place for Nia's next line." :pattern "choose another line with ?thing" :after #("agree-choice") :group "plan" :reveal #(#(brush work) #(comb.id home.id)))
   (Beat "finish-work" "finish-work" nia.id
    "Nia points to the chosen place and Bina helps her add a short line to the sample. Bina cleans and checks the brush once more after the new paint, then leaves it at the work place while they look at the line. Nia keeps the sample card. The comb is back at home; the brush is clean again after its second use."
    "Nia made a line, and Bina cleaned the brush again and left it at the work place." :pattern "finish the work plan with ?thing" :after #("choose-work") :group "ending" :reveal #(#(card nia.id) #(line card)))
   (Beat "choose-dry" "choose-dry" bina.id
    "You choose to stop painting for now. Bina puts the checked brush at the dry place, away from the sample, and returns her comb home. Nia keeps the sample card as it is. No new paint line is made in this plan."
    "Bina placed the clean brush at the dry place and put her comb away." :pattern "choose the dry place with ?thing" :after #("agree-choice") :group "plan" :reveal #(#(brush dry) #(comb.id home.id) #(card nia.id)))
   (Beat "finish-dry" "finish-dry" nia.id
    "Nia looks at the sample and says she can add a line another day. Bina leaves the clean brush at the dry place and the cloth beside the work area. Nia keeps the unchanged sample card. The comb is back at home and the path remains clear."
    "The clean brush remains at the dry place and Nia keeps the unchanged sample." :pattern "finish the dry plan with ?thing" :after #("choose-dry") :group "ending")
   (Beat "ask-path" "ask-path" bina.id
    "Bina points to the edge of the work area beside Gravel Cross. She sets the cloth and sample away from the walking path, and Nia stands on the same side. A passer can go by without crossing the wet work. Bina asks Nia to keep the two brush places on the table until the group is ready to choose."
    "Bina kept the work area and two brush places beside a clear path." :pattern "ask ?thing about the path" :after #("check-place"))
   (Beat "ask-cloth" "ask-cloth" nia.id
    "Nia points to a small paint mark on the cloth. Bina says it shows paint came off the brush during the check. Nia asks whether the cloth can say what color the next line will be. Bina says no: it shows what came off this brush, not what they will choose next. They leave the cloth in place while Bina works."
    "Nia observed the paint on the cloth without treating it as a choice of next color." :pattern "ask ?thing about the cloth" :after #("check-brush"))
   (Beat "ask-gentle" "ask-gentle" bina.id
    "Bina shows how she holds the brush near its handle while she draws the comb through. She does not ask Nia to pull the brush hair. Nia watches for paint coming away instead. Bina says she can stop and check if the comb catches; pulling harder would not be a useful test of whether the brush is clean."
    "Bina handled the brush and comb gently while Nia watched." :pattern "ask ?thing about using the comb" :after #("check-brush"))
   (Beat "ask-side" "ask-side" nia.id
    "Nia points to the side Bina checked first, then to the side facing away. Bina turns the brush so both can see and checks that side too. Nia says the cloth has a small mark from the first pass. Bina agrees that checking one visible side alone would not describe the other."
    "Nia asked Bina to check both sides of the brush." :pattern "ask ?thing about the other side" :after #("check-brush"))
   (Beat "ask-clean" "ask-clean" bina.id
    "You ask whether the brush can never need cleaning again. Bina says this check concerns the brush as it is now. If it touches paint for another line, she will clean and check it again. Nia repeats ‘after the line’ and points to the cloth. The group will not treat an earlier clean check as proof about a later use."
    "Bina explained that another paint use needs another clean check." :pattern "ask ?thing about a later use" :after #("clean-brush"))
   (Beat "ask-line" "ask-line" nia.id
    "Nia points to a small open place on her sample card. She wants a line there rather than over the first paint mark. Bina asks her to show the start and end with a finger without touching the paint. Nia does. This is a plan for a line; no new mark has been made while they compare the two places."
    "Nia identified where a possible new line would go." :pattern "ask ?thing about the next line" :after #("try-work"))
   (Beat "ask-rest" "ask-rest" bina.id
    "Bina checks the dry place with her hand. It is separate from the sample card, so the brush can rest without leaving another mark on the picture. Nia asks if she can see it there. Bina moves the card aside and shows her. The dry place is a place to leave the brush, not a promise that it has already dried."
    "Bina found a visible resting place away from the sample." :pattern "ask ?thing about the dry place" :after #("try-dry"))
   (Beat "ask-card" "ask-card" nia.id
    "Nia holds her sample card by a clear edge. She says she wants to keep the first mark whether or not she adds a line today. Bina agrees not to wipe the card with the brush cloth. If they stop now, the sample stays as it is; if they continue, the new line will be in the place Nia showed."
    "Nia chose to keep the first mark in either plan." :pattern "ask ?thing about the sample card" :after #("try-dry"))
   (Beat "ask-time" "ask-time" nia.id
    "Nia asks whether waiting means she can never add the line. Bina says they can choose another day and check the brush before using it again. Nia also asks whether choosing the line now means they must paint a whole picture. Bina says no: the offer is one short line, followed by another clean check. The choice concerns today's work."
    "Nia may add a line later, and the current work plan offers one line." :pattern "ask ?thing about another day" :after #("agree-choice"))
   (Beat "ask-owner" "ask-owner" bina.id
    "Bina points to her comb and says it has a place at home when she is not using it. She may lend it, but this task uses it in her own hand. Nia asks if the cloth belongs in the same place; Bina says she will deal with the cloth separately. Returning the comb does not put the paint back into the brush."
    "Bina will return her comb separately from the used cloth." :pattern "ask ?thing about putting the comb away" :after #("agree-choice"))
   (Beat "ask-evidence" "ask-evidence" bina.id
    "Bina asks Nia to describe what she saw. ‘Paint on the cloth, then less,’ Nia says. Bina agrees and adds that they checked both sides before the next choice. They have evidence from this brush and cloth today, not a test of every brush at home. Nia can look again after another line if they choose to make one."
    "Nia described the paint seen during this brush check." :pattern "ask ?thing what the check showed" :after #("agree-choice"))
   (Beat "ask-choice" "ask-choice" nia.id
    "Nia names the two plans: make a short line with Bina and clean the brush again, or stop for now and leave the cleaned brush at the dry place. She likes both ideas. Bina agrees that Nia can keep her sample either way and asks the visitor to choose today's plan."
    "Nia accepted either one-line or stop-for-now plan." :pattern "ask ?thing which plan to use" :after #("agree-choice"))
   (Beat "ask-comb" "ask-comb" bina.id
    "You ask to borrow the paint comb. Bina says it is hers and she needs it for the brush now. She may lend it for another job, but has not offered it today. Nia can help observe the paint on the cloth without taking or pulling the comb. Bina will put it back at home when she finishes."
    "Bina retained her paint comb for the brush check." :pattern "ask ?thing about the paint comb" :after #("ask-bina")))
 :rooms [cross.id home.id] :cast {bina.id cross.id nia.id cross.id}
 :props {comb.id None brush None cloth None card None line None dry cross.id work cross.id}
 :local {line (Entity "feature" "the new paint line" #("line") "A short line Nia added to the sample with Bina.") brush (Entity "feature" "the sample brush" #("brush") "Bina's brush for the small paint sample.") cloth (Entity "feature" "the brush cloth" #("cloth") "A cloth showing paint removed from the brush.") card (Entity "feature" "Nia's sample card" #("sample card" "card") "A small paint sample that may receive another line.") dry (Entity "feature" "the brush dry place" #("dry place") "A place away from the sample where the brush can rest.") work (Entity "feature" "the brush work place" #("work place") "A place beside the sample for the next paint mark.")}
 :fixtures [comb.id brush cloth card line dry work] :closed [home.id] :open-holders {dry "on" work "on" card "on"} :aliases {bina.id #("bina") nia.id #("nia")}
 :answers {"where is the brush now" result-answer "how was the brush checked" check-answer "who owns the paint comb" owner-answer} :village village))
(setv entry-room cross.id anchor-facts #("bina-gray-paint-comb" "bina-gray" "nia-gray" "eastgate-27-gravel-cross" "gravel-cross")
 walkthroughs {"finish-work" #("ask bina about the brush" "ask nia about the sample" "check the two places with bina" "check the brush with bina" "clean the brush with bina" "try the work place with nia" "try the dry place with bina" "agree the two plans with nia" "choose another line with bina" "finish the work plan with nia") "finish-dry" #("ask bina about the brush" "ask nia about the sample" "check the two places with bina" "check the brush with bina" "clean the brush with bina" "try the work place with nia" "try the dry place with bina" "agree the two plans with nia" "choose the dry place with bina" "finish the dry plan with nia")})
(setv optional-walkthroughs {"finish-work" #("ask bina about the brush" "ask bina about the paint comb" "ask nia about the sample" "check the two places with bina" "ask bina about the path" "check the brush with bina" "ask nia about the cloth" "ask bina about using the comb" "ask nia about the other side" "clean the brush with bina" "ask bina about a later use" "try the work place with nia" "ask nia about the next line" "try the dry place with bina" "ask bina about the dry place" "ask nia about the sample card" "agree the two plans with nia" "ask nia about another day" "ask bina about putting the comb away" "ask bina what the check showed" "ask nia which plan to use" "choose another line with bina" "finish the work plan with nia")})
(when (and (= __name__ "__main__") (in "--play" sys.argv)) (play-connected story-type))
