"Nipkin's Scratch Space"
(import sys)
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story play-connected])
(setv village (Village) road (village.fact "dock-leaf") home (village.fact "northmere-25-dock-leaf") nipkin (village.fact "northmere-nipkin") scoop (village.fact "northmere-nipkin-feed-scoop") orla (village.fact "orla-finn") asha (village.fact "asha-finn") bryn (village.fact "bryn-lake") pen "nipkin-scratch-pen" rest "nipkin-rest-place" patch "nipkin-scratch-patch" tray "nipkin-scratch-tray" grain "nipkin-trial-grain" feed "nipkin-usual-feed" board "nipkin-scratch-board" played "nipkin-played-note" paused "nipkin-paused-note")
(assert (= road.id (home.one "street")))
(assert (= "family" (get home.fields "access")))
(assert (= "hen" (get nipkin.fields "species")))
(assert (= orla.id (nipkin.one "owner")))
(assert (= home.id (nipkin.one "home")))
(assert (= orla.id (scoop.one "owner")))
(assert (= nipkin.id (scoop.one "used-with")))
(assert (scoop.allowed? "shift" orla.id))
(assert (= orla.id (asha.one "parent")))
(assert (in bryn.id (orla.targets "neighbor")))
(assert (= "scratch" (nipkin.attribute "play" "baseline")))
(defn hen-answer [w] (cond (= (.get w.positions nipkin.id) patch) "Nipkin is at the scratch patch, where she moved after Orla offered grain." (= (.get w.positions nipkin.id) rest) "Nipkin is at the resting place; the scratch activity is not in progress." (= (.get w.positions nipkin.id) feed) "Nipkin is near the usual feed after scratching there." True "Orla is watching Nipkin before choosing an activity."))
(defn plan-answer [w] (cond (in "choose-scratch" w.story) "Orla offered a small amount of grain in the tray; Nipkin did some scratching and some grains moved within it." (in "choose-pause" w.story) "Orla paused the extra scratch activity; Nipkin's usual feed remains available." True "The family has not chosen whether to offer the extra scratch activity."))
(defn scoop-answer [w] "Orla owns Nipkin's feed scoop and handles it herself; the family home remains private.")
(setv story-type (connected-story "Nipkin's Scratch Space" road.id
 "At Orla's open doorway on Dock Leaf, Asha has noticed Nipkin scratching and moving grain toward the edge of the hen's space. Orla offers a shallow tray for a small extra scratch activity, or they can pause it while keeping Nipkin's usual feed available. Bryn helps Asha watch what actually happens."
 "Check the space and Nipkin's behavior, then choose whether to offer the extra activity."
 {"finish-scratch" #("finish-scratch" "Nipkin scratches in the offered tray.") "finish-pause" #("finish-pause" "The extra activity is paused while usual feed remains available.")}
 #(
 (Beat "ask-orla" "ask-orla" orla.id
 "Orla welcomes Asha and Bryn to the open doorway view of Nipkin's safe space. ‘Nipkin likes to scratch,’ she says. ‘Asha noticed grain moving toward the edge. I can offer a little extra grain in this shallow tray or leave the extra activity for later. Her usual feed is already available either way.’ Orla owns the feed scoop and will handle it herself."
 "Orla offers an extra scratch tray or a pause while usual feed remains available." :pattern "ask ?thing about nipkin")
 (Beat "ask-asha" "ask-asha" asha.id
 "Asha points to a few grains near the edge of Nipkin's space. She saw the hen scratch, but did not count where each grain began. ‘I want to watch without reaching in,’ she says. Bryn agrees to stand beside her at the offered doorway. Orla says they can check the tray and watch Nipkin before deciding, and nobody needs to enter the family home."
 "Asha saw scratching and grain near an edge but did not track each grain." :pattern "ask ?thing about scratching" :after #("ask-orla"))
 (Beat "watch-hen" "watch-hen" bryn.id
 "Bryn watches Nipkin take a step and scratch near the usual feed. A few grains shift on the floor of the safe space. Asha says she can see movement, but cannot tell how many grains left the original spot before she began watching. Orla leaves the scoop still and asks the group not to crowd the hen. Nipkin can move away or stay while they check the empty tray."
 "Bryn sees Nipkin scratch and move a few grains; the earlier amount is unknown." :pattern "watch nipkin with ?thing" :after #("ask-asha") :reveal #(#(nipkin.id feed)))
 (Beat "check-tray" "check-tray" orla.id
 "Orla shows an empty shallow tray and places it in the scratch patch, away from Nipkin's usual feed and the doorway. Asha checks that the hen has room to step in and out without crossing the visitors' path. Bryn asks whether the tray will keep every grain inside. ‘We have not tested that,’ Orla says. ‘We can watch what happens with a small amount and stop if it does not suit Nipkin.’"
 "The empty tray is in a clear scratch patch; its effect has not yet been tested." :pattern "check the tray with ?thing" :after #("watch-hen") :reveal #(#(tray patch)))
 (Beat "ask-choice" "ask-choice" orla.id
 "Orla compares the plans. She can use her scoop to offer a small extra amount in the tray and watch Nipkin, or leave that activity for later while the usual feed remains available. Asha asks if waiting means taking the usual feed away. Orla says no. Bryn asks her to report what Nipkin does rather than assume the hen will use the tray. Orla agrees and lets Asha choose which plan to try."
 "The extra tray can be offered now or paused; usual feed remains available in either plan." :pattern "ask ?thing about the two plans" :after #("check-tray"))
 (Beat "choose-scratch" "choose-scratch" asha.id
 "Asha chooses the extra tray activity. Orla uses her own scoop to place a small amount of grain in the tray and returns the scoop to its place. Nipkin steps from the resting place to the patch and scratches in the tray. Some grains move within it; the group does not claim every grain stayed inside. Asha watches from the doorway while Bryn keeps the path clear."
 "Orla offers grain in the tray and Nipkin moves there to scratch." :pattern "choose the scratch tray with ?thing" :after #("ask-choice") :group "choice" :reveal #(#(grain tray) #(nipkin.id patch) #(played board)))
 (Beat "choose-pause" "choose-pause" asha.id
 "Asha chooses to pause the extra activity. Orla leaves the scoop in its place and adds no extra grain to the tray. Nipkin returns to the resting place, with the usual feed still available nearby. Bryn steps away from the doorway so Orla has room to check later. Asha puts a note on the board: the extra activity was postponed, not Nipkin's ordinary food."
 "The extra activity is paused while Nipkin's usual feed remains available." :pattern "choose the pause with ?thing" :after #("ask-choice") :group "choice" :reveal #(#(paused board) #(nipkin.id rest)))
 (Beat "finish-scratch" "finish-scratch" bryn.id
 "Bryn reports that Nipkin stepped to the patch and did some scratching in the tray after Orla offered the grain. Asha points to grains that moved within the tray and says she did not count every one. Orla has returned the scoop and will check the area later. The note records this short activity, not a promise that the tray always keeps everything in place."
 "Nipkin did some scratching at the offered tray; Orla will check the area later." :pattern "finish the scratch activity with ?thing" :after #("choose-scratch") :group "ending")
 (Beat "finish-pause" "finish-pause" bryn.id
 "Bryn reads Asha's note: the extra scratch activity is paused, and Nipkin's usual feed remains available. The tray contains no added trial grain and the scoop stays in Orla's care. Nipkin remains at the resting place. Asha says waiting was a choice about this activity, not a claim that the hen did something wrong. Orla will decide later whether to offer the tray."
 "The extra activity remains paused; ordinary feed is still available." :pattern "finish the paused activity with ?thing" :after #("choose-pause") :group "ending")
 (Beat "ask-home" "ask-home" orla.id
 "You ask whether you should fetch the scoop from inside. Orla says the home is for family and she has offered a doorway view, not entry. She owns Nipkin and the scoop and will handle it herself. Asha and Bryn can help by watching and describing the hen's movement from the offered place. The usual feed stays where Nipkin can reach it."
 "Orla handles her scoop and keeps the family home private." :pattern "ask ?thing about the doorway" :after #("ask-orla"))
 (Beat "ask-feed" "ask-feed" asha.id
 "Asha asks if the grain in the tray replaces Nipkin's usual feed. Orla says no: it is a small extra activity, and the usual feed remains available whether they offer the tray or wait. Bryn repeats that the decision is about a scratch activity, not whether the hen gets food. Orla asks Asha to look at the actual tray before choosing."
 "The trial grain is extra; it does not replace Nipkin's usual feed." :pattern "ask ?thing about the feed" :after #("ask-asha"))
 (Beat "ask-count" "ask-count" bryn.id
 "Bryn asks Asha whether she knows how many grains moved before the group began watching. Asha says no. She can report that she now sees some near the edge, but not claim the hen moved a particular number there. Orla says the tray can be observed in the same careful way: describe what is seen during the activity, then check the area later."
 "Asha cannot count grain movement that happened before the observation began." :pattern "ask ?thing about the grains" :after #("watch-hen"))
 (Beat "ask-scoop" "ask-scoop" orla.id
 "Orla shows the feed scoop where she keeps it for Nipkin. She can move it herself and will put it back after any extra grain is offered. Asha asks to pour the grain. Orla says she will handle the scoop today and Asha can watch where Nipkin chooses to step. Bryn agrees that the visitor does not need to take the scoop to help describe the activity."
 "Orla keeps and handles the feed scoop for Nipkin." :pattern "ask ?thing about the scoop" :after #("ask-orla"))
 (Beat "ask-exit" "ask-exit" asha.id
 "Asha traces a way in and out of the empty tray area without stepping into the hen's space. She asks Bryn to stand beside her rather than at the opening. Orla checks the place from her side and says Nipkin can move away from the tray if she does not want to scratch there. The usual feed remains accessible away from the trial tray."
 "Asha and Bryn leave Nipkin a way in and out of the tray area." :pattern "ask ?thing about the way out" :after #("check-tray"))
 (Beat "ask-amount" "ask-amount" bryn.id
 "Bryn asks what the group means by a small extra amount. Orla says she will use a little of the hen's ordinary grain for this short activity, not add a second meal. Asha says the tray is not a measure of what Nipkin needs later. Orla agrees to watch the hen and check the area afterward instead of deciding from the amount alone."
 "The trial uses a little ordinary grain as an extra activity, not a second meal." :pattern "ask ?thing about the extra grain" :after #("check-tray"))
 (Beat "ask-decision" "ask-decision" asha.id
 "Asha repeats the two choices to Orla. Offering the tray means Orla places a little grain there and watches whether Nipkin uses it. Pausing means no extra grain in the tray while the usual feed stays available. Bryn asks whether a pause needs a reason from the hen. Asha says no; the people can wait and ask again later. Orla agrees."
 "Asha can offer the optional tray or pause without changing ordinary feed." :pattern "ask ?thing about choosing" :after #("ask-choice"))
 (Beat "ask-note" "ask-note" bryn.id
 "Bryn asks what the result note will say. Orla says it can report where Nipkin moved and what the group saw if the tray is offered, or state that the extra activity was paused. It should not claim a complete count of scattered grains. Asha agrees to write only the observed result and leave the board where the family can read it later."
 "The note will report today's observed activity or pause without inventing a grain count." :pattern "ask ?thing about the note" :after #("ask-choice"))
 (Beat "ask-tray" "ask-tray" orla.id
 "Orla points to the low edge of the empty tray. It makes a defined area to watch, but it is not a wall that proves every grain will stay inside. Asha asks whether Nipkin must step into it. ‘No,’ Orla says. ‘We can offer the activity and watch her choice, or pause it.’ Bryn agrees to keep the exit clear if the hen approaches."
 "The tray sets a watching area but does not guarantee all grain stays inside." :pattern "ask ?thing about the tray edge" :after #("check-tray")))
 :rooms [road.id] :cast {orla.id road.id asha.id road.id bryn.id road.id nipkin.id rest} :props {scoop.id pen pen road.id rest pen patch pen tray pen grain None feed pen board road.id played None paused None}
 :local {pen (Entity "feature" "Nipkin's safe space" #("safe space") "The hen's space visible from Orla's offered doorway.") rest (Entity "feature" "Nipkin's resting place" #("resting place") "A place where Nipkin can stay before the extra activity.") patch (Entity "feature" "scratch patch" #("scratch patch") "A clear place for the optional shallow tray.") tray (Entity "feature" "shallow scratch tray" #("tray") "An empty shallow tray for an optional small amount of grain.") grain (Entity "item" "trial grain" #("trial grain") "A small extra amount offered in the scratch tray.") feed (Entity "feature" "usual feed" #("usual feed") "Nipkin's ordinary feed remains available independently of the extra activity.") board (Entity "feature" "observation board" #("board") "A board for the chosen activity note.") played (Entity "item" "scratch activity note" #("note") "Orla offered extra grain; Nipkin did some scratching and some grains moved within the tray.") paused (Entity "item" "paused activity note" #("note") "The extra activity was paused; Nipkin's usual feed remains available.")}
 :fixtures [scoop.id pen rest patch tray grain feed board played paused] :open-holders {pen "in" rest "on" patch "on" tray "in" feed "on" board "on"} :aliases {orla.id #("orla") asha.id #("asha") bryn.id #("bryn") nipkin.id #("nipkin")}
 :answers {"hen" hen-answer "plan" plan-answer "scoop" scoop-answer} :village village))
(setv entry-room road.id anchor-facts #("dock-leaf" "northmere-25-dock-leaf" "northmere-nipkin" "northmere-nipkin-feed-scoop" "orla-finn" "asha-finn" "bryn-lake") walkthroughs {"finish-scratch" #("ask orla about nipkin" "ask asha about scratching" "watch nipkin with bryn" "check the tray with orla" "ask orla about the two plans" "choose the scratch tray with asha" "finish the scratch activity with bryn") "finish-pause" #("ask orla about nipkin" "ask asha about scratching" "watch nipkin with bryn" "check the tray with orla" "ask orla about the two plans" "ask asha about choosing" "ask bryn about the note" "choose the pause with asha" "finish the paused activity with bryn")})
(setv optional-walkthroughs {"finish-pause" #("ask orla about nipkin" "ask orla about the doorway" "ask orla about the scoop" "ask asha about scratching" "ask asha about the feed" "watch nipkin with bryn" "ask bryn about the grains" "check the tray with orla" "ask orla about the tray edge" "ask asha about the way out" "ask bryn about the extra grain" "ask orla about the two plans" "ask asha about choosing" "ask bryn about the note" "choose the pause with asha" "finish the paused activity with bryn")})
(when (and (= __name__ "__main__") (in "--play" sys.argv)) (play-connected story-type))
