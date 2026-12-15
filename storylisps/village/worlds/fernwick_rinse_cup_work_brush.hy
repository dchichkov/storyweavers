"Mara and Sam agree how to clean a work brush without wetting its paper tag."
(import sys)
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story play-connected at-item])
(setv v (Village) tap (v.fact "bracken-bothy-water-tap") bothy (v.one tap.id "building") road (v.one bothy.id "street") cup (v.fact "bracken-bothy-water-tap-rinse-cup") mara (v.one bothy.id "stewards") tom (v.fact "tom-gill") sam (v.fact "sam-flint") table "rinse-work-table" support "rinse-work-support" brush "rinse-work-sam-brush" head "rinse-work-bristles" handle "rinse-work-handle" tag "rinse-work-paper-tag" loose "rinse-work-loose-clay" stuck "rinse-work-stuck-clay" basin "rinse-work-basin" basin-place "rinse-work-basin-place" water "rinse-work-water" cloth "rinse-work-cloth" wet-tray "rinse-work-wet-tray" dry-tray "rinse-work-dry-tray" cup-rest "rinse-work-cup-rest" note-a "rinse-work-wet-note" note-b "rinse-work-dry-note")
(assert (= "public" (get bothy.fields "access")))
(assert (= "public" (get tap.fields "access")))
(assert (bothy.allowed? "manage" mara.id))
(assert (= bothy.id (cup.one "owner")))
(assert (= tap.id (cup.one "kept-at")))
(assert (= #(tap.id "shelf") (v.initial-placement cup.id)))
(assert (cup.allowed? "shift" mara.id))
(assert (cup.allowed? "lend" mara.id))
(assert (not (cup.allowed? "take" sam.id)))
(assert (= mara.id (tom.one "parent")))
(assert (in sam.id (mara.targets "neighbor")))
(defn brush-answer [w]
 (cond (= (.get w.positions brush) wet-tray) "Sam's work brush is on the wet tray after the agreed head rinse; its paper tag remains on the handle." (= (.get w.positions brush) dry-tray) "Sam's work brush is on the dry tray after the dry wipe; its paper tag remains on the handle." (= (.get w.positions brush) support) "Sam's work brush rests on the support with its paper tag on the handle." True "Sam's work brush has not yet been set out."))
(defn clay-answer [w]
 (cond (and (= (.get w.positions loose) basin) (= (.get w.positions stuck) basin)) "Both the loose and the attached clay came off the bristles into the basin during the head rinse." (= (.get w.positions loose) cloth) "The loose clay is on Sam's dry cloth; the attached clay remains on the bristles." (= (.get w.positions loose) head) "The loose clay and the attached clay are still on the bristles." True "The clay on the work brush has not yet been set out."))
(defn consent-answer [w]
 (cond (in "choose-rinse" w.story) "For this rinse, Sam agreed that Mara could hold the handle and rinse only the bristles, and asked that the paper tag stay dry." (in "choose-dry" w.story) "Sam declined the water rinse for now and chose to wipe the loose clay with their own cloth." True "Sam has not yet chosen whether Mara may rinse the brush."))
(defn plan-answer [w]
 (cond (in "finish-rinse" w.story) "The rinsed brush is on the wet tray, the two clay pieces are in the basin, and the Bothy cup is back at the tap." (in "finish-dry" w.story) "The brush is on the dry tray, loose clay is on the cloth, attached clay remains on the bristles, and the Bothy cup stayed at the tap." (in "return-cup" w.story) "The brush is on the wet tray and the cup is back at the tap; the final note remains." (in "set-wet" w.story) "The rinsed brush is on the wet tray; the cup still needs to go back to the tap." (in "rinse-head" w.story) "Mara rinsed the bristles into the basin; the brush is on the support and the cup is at the work rest." (in "fill-cup" w.story) "The Bothy cup holds water at the work rest; the head rinse has not happened." (in "set-dry" w.story) "Sam set the partly cleaned brush on the dry tray; the final note remains." (in "wipe-head" w.story) "Sam moved the loose clay to the cloth; the attached clay remains on the bristles." (in "choose-rinse" w.story) "Sam agreed to a bristle-only rinse; the cup has not yet been filled." (in "choose-dry" w.story) "Sam chose a dry wipe; the cloth has not yet moved the loose clay." True "Sam has not yet chosen a cleaning plan."))
(setv base (connected-story "The Tag Above the Rinse" road.id
 "Sam has a work brush with clay on its bristles and a paper name tag on its handle. At the public Bracken Bothy Water Tap, Mara can use the Bothy's rinse cup if Sam agrees to a careful bristle-only rinse. Sam can instead keep the brush dry and wipe only the loose clay. The group checks what remains before calling either job complete."
 "Hear Sam's conditions, inspect the brush and tag, and carry out the cleaning method Sam chooses."
 {"finish-rinse" #("finish-rinse" "The bristles are rinsed while the paper tag stays dry.") "finish-dry" #("finish-dry" "The loose clay is wiped away while the attached clay remains.")}
 #(
 (Beat "ask-sam" "ask-sam" sam.id
 "Sam, a mechanic and Mara's neighbor, has brought a small work brush to School Brae. ‘I used it near clay and I need it again,’ they say. Some clay is loose at the bristle tips, while another bit is attached farther in. A little paper name tag is fixed around the handle. Sam owns this separate work brush and wants to decide before anyone handles it."
 "Sam describes their work brush, clay and paper tag." :pattern "ask ?thing about the work brush")
 (Beat "ask-mara" "ask-mara" mara.id
 "Mara manages the public Bracken Bothy and its Water Tap. The rinse cup belongs to the Bothy and is normally kept at the tap. She may shift or lend it, but has not offered it to the visitor. ‘I can use the cup for a small rinse if Sam wants that,’ she says. ‘I will ask how to hold the work brush first.’"
 "Mara offers to use the Bothy's own cup with Sam's agreement." :after #("ask-sam") :pattern "ask ?thing about the rinse cup")
 (Beat "ask-tom" "ask-tom" tom.id
 "Tom, Mara's child, offers to hold a basin under the bristles if Sam chooses the rinse. Sam offers their own dry cloth, and Tom brings two separate trays. ‘One tray can hold the wet brush and the other can hold it if Sam keeps it dry,’ he says. Sam asks that the cloth not be used on the paper tag without asking; Tom agrees."
 "Tom offers a basin, a dry cloth and separate trays." :after #("ask-mara") :pattern "ask ?thing about the work place")
 (Beat "visit" "visit" mara.id
 "Mara leads Sam and Tom to the public Water Tap inside the Bothy. She leaves the Bothy's rinse cup at its tap place for now. Sam sets their own work brush on a support over the table, with its handle and paper tag separate from the bristles. Tom places his basin and two trays nearby; Sam sets their dry cloth beside them. No water has been put in the cup for this job."
 "The cup, work brush, basin, cloth and trays are set out separately." :after #("ask-tom") :pattern "visit the tap with ?thing" :reveal #(#(mara.id tap.id) #(tom.id tap.id) #(sam.id tap.id) #(table tap.id) #(support table) #(brush support) #(head brush) #(handle brush) #(tag handle) #(loose head) #(stuck head) #(basin table) #(basin-place table) #(cloth table) #(wet-tray table) #(dry-tray table) #(cup-rest table) #(cup.id tap.id)))
 (Beat "inspect-bristles" "inspect-bristles" sam.id
 "Sam points to the two actual pieces of clay on the bristles. One bit is loose at the tips; the other remains attached farther in. Tom does not pull either off while Sam explains. ‘A dry wipe may take the loose bit, but let's not call the deeper bit gone until we see it move,’ Sam says. Mara agrees to describe what each action actually does."
 "Sam showed loose and attached clay on the actual bristles." :after #("visit") :pattern "inspect the bristles with ?thing")
 (Beat "inspect-tag" "inspect-tag" sam.id
 "Sam points to the paper name tag on the brush handle. ‘I want this to stay dry and readable,’ they say. They show where the handle ends and the bristles begin, without taking the tag off. Mara says that if Sam permits a rinse she will hold the handle above the basin and direct water only over the bristles. Sam has not yet given that permission."
 "Sam asks to keep the paper tag dry; no rinse permission is given yet." :after #("inspect-bristles") :pattern "inspect the paper tag with ?thing")
 (Beat "check-basin" "check-basin" tom.id
 "Tom sets his basin below the bristle end of the support. The handle and its paper tag remain beyond the edge of the basin. Mara points out where water would go if a rinse is chosen: from the Bothy cup over the bristles into this basin. The cup is still at the tap and empty for this job. Sam can inspect the actual positions before deciding."
 "Tom placed the basin under the bristle end, away from the paper tag." :after #("inspect-tag") :pattern "place the basin with ?thing" :reveal #(#(basin basin-place)))
 (Beat "check-cloth" "check-cloth" tom.id
 "Tom unfolds the separate dry cloth on the table. Sam touches it and says they can use it to remove the loose clay themselves if they prefer not to rinse. The attached bit might remain. Mara says a partial dry clean is an honest result if they leave the remaining clay visible; no one needs to say the brush is fully clean."
 "Sam can use the dry cloth on the loose bit without promising the attached bit will move." :after #("check-basin") :pattern "inspect the dry cloth with ?thing")
 (Beat "ask-terms" "ask-terms" sam.id
 "Sam explains their choice. If they accept a rinse, Mara may hold only the handle and pour over the bristles while Tom holds the basin; the paper tag must stay above the water. Or Sam can keep the brush dry and wipe the loose bit with the cloth. Mara says she will follow the choice Sam actually makes, not touch the brush merely because she offered."
 "Sam names two possible methods and the condition for a rinse." :after #("check-cloth") :pattern "ask ?thing about the two methods")
 (Beat "check-cup" "check-cup" mara.id
 "Mara points to the Bothy's original tin rinse cup at its Water Tap place. It is ready for this task but has not yet been filled. She can move it for a rinse and return it afterward, while the visitor and Sam do not take it. Tom checks there is room at the separate cup rest without placing the cup there yet."
 "The Bothy cup remains at the tap before Sam chooses." :after #("ask-terms") :pattern "check the cup place with ?thing")
 (Beat "discuss" "discuss" sam.id
 "Sam looks at the actual work brush, basin and cloth. ‘The rinse may remove both bits, but it needs a careful pour and my permission for you to hold the handle,’ they tell Mara. ‘The dry wipe leaves the tag away from water, but I may have a bit left in the bristles.’ Tom agrees to report the actual remaining pieces rather than guess."
 "Sam can accept a bristle-only rinse or choose a partial dry wipe." :after #("check-cup") :pattern "discuss the brush choice with ?thing")
 (Beat "choose-rinse" "choose-rinse" sam.id
 "Sam agrees to the rinse and says Mara may hold the handle for this task. ‘Please keep the tag dry and pour only over the bristles into Tom's basin,’ they say. Mara repeats the condition and agrees to stop if the position changes. The brush remains on its support, and the Bothy cup remains empty at the tap until Mara moves it."
 "Sam permits a bristle-only rinse under the stated condition." :after #("discuss") :group "choice" :pattern "agree to the bristle rinse with ?thing")
 (Beat "fill-cup" "fill-cup" mara.id
 "Mara fills the actual Bothy rinse cup with a little water at the tap and sets it on the separate cup rest. Sam's brush remains on its support, and both bits of clay remain on the bristles. Tom holds the basin below the bristle end. ‘The cup is ready; the rinse has not happened yet,’ he says. The paper tag is still on the dry handle."
 "The actual cup holds water at the rest; both clay pieces remain." :after #("choose-rinse") :pattern "fill the rinse cup with ?thing" :reveal #(#(water cup.id) #(cup.id cup-rest)))
 (Beat "rinse-head" "rinse-head" mara.id
 "With Sam watching, Mara holds the handle where Sam allowed and pours from the Bothy cup over the bristles into Tom's basin. The loose and attached clay come away with this rinse. The paper tag stays above the water on the handle. Mara sets the brush back on the support and leaves the cup at its rest so Sam can inspect the bristles and the basin."
 "The two clay pieces came into the basin; the paper tag stayed dry." :after #("fill-cup") :pattern "rinse only the bristles with ?thing" :reveal #(#(water basin) #(loose basin) #(stuck basin)))
 (Beat "check-rinse" "check-rinse" sam.id
 "Sam looks at the actual bristles and then at the two pieces in Tom's basin. The loose and attached bits they identified are no longer on the head. They touch the outside of the paper tag and say it stayed dry. ‘That is the work I agreed to,’ Sam says. Mara has not yet returned the cup or put the wet brush away."
 "Sam checked the bristles, basin and dry tag after the rinse." :after #("rinse-head") :pattern "check the rinsed brush with ?thing")
 (Beat "set-wet" "set-wet" sam.id
 "Sam lifts their own rinsed work brush from the support and sets it on the separate wet tray. The paper tag stays on the handle, and the two clay pieces stay in the basin. Tom keeps the dry tray and cloth apart. Mara has not yet returned the Bothy cup, which remains empty of the rinse water at its work rest."
 "Sam placed the rinsed brush on the wet tray." :after #("check-rinse") :pattern "set the rinsed brush with ?thing" :reveal #(#(brush wet-tray)))
 (Beat "return-cup" "return-cup" mara.id
 "Mara returns the actual Bothy rinse cup from the work rest to its place at the Water Tap. The rinse water and the two removed bits remain in Tom's basin; they are not poured back into the cup. Sam's brush stays on the wet tray with its tag on the handle. The group can inspect the cup, basin and brush before the final note."
 "The original cup is back at the tap after the rinse." :after #("set-wet") :pattern "return the rinse cup with ?thing" :reveal #(#(cup.id tap.id)))
 (Beat "finish-rinse" "finish-rinse" tom.id
 "Tom writes BRISTLES RINSED; PAPER TAG KEPT DRY on a note beside the wet tray. Sam reads it and agrees that Mara followed the permission they gave. The work brush remains on the wet tray, the two removed clay pieces remain in the basin, and the Bothy's rinse cup remains at the Water Tap for shared use."
 "The rinsed brush and returned cup remain available to inspect." :after #("return-cup") :pattern "finish the bristle rinse with ?thing" :reveal #(#(note-a wet-tray)))
 (Beat "choose-dry" "choose-dry" sam.id
 "Sam decides not to rinse now. They want to keep the paper tag away from water and will use their own dry cloth on the loose bit. ‘Please leave the Bothy cup where it is,’ they tell Mara. Mara agrees and does not fill or move the cup. The two clay pieces remain on the bristles until Sam acts."
 "Sam chose a dry wipe instead of the rinse." :after #("discuss") :group "choice" :pattern "choose the dry wipe with ?thing")
 (Beat "wipe-head" "wipe-head" sam.id
 "Sam uses the dry cloth on the bristle tips. The loose clay comes off onto the cloth, but the attached piece stays farther in the bristles. They stop without rubbing the paper tag. Mara leaves the Bothy cup at the tap and Tom keeps the basin empty. Sam sets down the cloth so the group can inspect the actual moved piece and the piece that remains."
 "The loose piece is on the cloth and the attached piece remains on the brush." :after #("choose-dry") :pattern "wipe the loose clay with ?thing" :reveal #(#(loose cloth)))
 (Beat "check-dry" "check-dry" sam.id
 "Sam points to the loose clay on the cloth, then to the attached bit still in the bristles. ‘The dry wipe helped, but it did not finish the head,’ they say. Tom checks that the paper tag remains on the handle and no water was used. Mara agrees not to fill the cup unless Sam asks for a different plan."
 "Sam checked the partial dry result and kept the tag away from water." :after #("wipe-head") :pattern "check the dry wipe with ?thing")
 (Beat "set-dry" "set-dry" sam.id
 "Sam places their own partly cleaned brush on the separate dry tray. The attached clay stays on the bristles and the tag stays on the handle. Tom puts the cloth with its loose clay beside the tray. The Bothy cup remains at its Water Tap place; the basin remains empty. They can inspect these actual holders before the final note."
 "The partly cleaned brush is on the dry tray; the cup stayed at the tap." :after #("check-dry") :pattern "set the dry brush with ?thing" :reveal #(#(brush dry-tray) #(cloth dry-tray)))
 (Beat "finish-dry" "finish-dry" tom.id
 "Tom writes LOOSE CLAY WIPED; MORE REMAINS ON BRISTLES on a note beside the dry tray. Sam reads it and agrees it does not claim a full clean. The actual brush and cloth stay at the dry tray, the attached clay remains on the bristles, the paper tag is still dry, and the Bothy cup remains at the Water Tap."
 "The dry result and the unused rinse cup remain available to inspect." :after #("set-dry") :pattern "finish the dry brush work with ?thing" :reveal #(#(note-b dry-tray)))
 (Beat "ask-cup-late" "ask-cup-late" mara.id
 "Mara says the tin rinse cup belongs to the Bothy and is normally kept at the Water Tap. She may shift or lend it; Sam and the visitor were not offered the cup to take. Mara offered to use it if Sam chose a rinse of Sam's own brush. The Bothy cup and Sam's work brush are different objects."
 "Mara recalls the cup's ownership and her offer if Sam agrees." :after #("discuss") :pattern "ask ?thing about cup ownership")
 (Beat "ask-first-late" "ask-first-late" sam.id
 "Sam remembers showing Tom the two pieces at the start: a loose bit at the bristle tips and a separate attached bit farther in. Both were on the same work brush. Sam asked everyone to look after the chosen action before claiming either had moved. That first description does not by itself state the later result."
 "Sam recalls the two clay pieces before the work." :after #("discuss") :pattern "ask ?thing about the first clay")
 (Beat "ask-tag-late" "ask-tag-late" tom.id
 "Tom recalls Sam's paper name tag on the handle and their request to keep it dry and readable. He placed the basin under the bristle end and away from the tag. Sam's request did not give anyone permission to handle the work brush before Sam chose a method. Tom says the tag and basin each have their own position."
 "Tom recalls Sam's tag condition and his basin placement." :after #("discuss") :pattern "ask ?thing about the paper tag")
 ) :rooms [road.id bothy.id tap.id] :cast {mara.id road.id tom.id road.id sam.id road.id}
 :props {cup.id tap.id table None support None brush None head None handle None tag None loose None stuck None basin None basin-place None water None cloth None wet-tray None dry-tray None cup-rest None note-a None note-b None}
 :local {table (Entity "feature" "work table" #("table" "work table") "A separate work table beside the public Water Tap.") support (Entity "feature" "brush support" #("support") "A support holding Sam's brush for inspection.") brush (Entity "feature" "Sam's work brush" #("work brush" "brush") "Sam's separate work brush has bristles and a handle.") head (Entity "feature" "work brush bristles" #("bristles" "brush head") "The bristles where Sam first showed two pieces of clay.") handle (Entity "feature" "work brush handle" #("handle") "The handle carries Sam's paper name tag.") tag (Entity "item" "Sam's paper name tag" #("paper tag" "name tag") "Sam's paper name tag stays on the work brush handle.") loose (Entity "item" "loose clay piece" #("loose clay" "loose piece") "The clay piece first seen at the bristle tips.") stuck (Entity "item" "attached clay piece" #("attached clay" "attached piece") "The clay piece first seen farther in the bristles.") basin (Entity "feature" "Tom's rinse basin" #("basin") "Tom's basin receives water from the bristles if Sam agrees to rinse.") basin-place (Entity "feature" "basin position" #("basin position") "The place Tom used under the bristle end, away from the paper tag.") water (Entity "item" "rinse water" #("rinse water" "water") "A little water used in the chosen bristle rinse.") cloth (Entity "feature" "Sam's dry cloth" #("dry cloth" "cloth") "Sam's separate cloth for a partial dry wipe.") wet-tray (Entity "feature" "wet brush tray" #("wet tray") "A separate tray for the rinsed brush.") dry-tray (Entity "feature" "dry brush tray" #("dry tray") "A separate tray for the dry work brush.") cup-rest (Entity "feature" "rinse cup work rest" #("cup rest") "A separate rest for the Bothy cup during a rinse.") note-a (Entity "item" "rinse result note" #("rinse note") "BRISTLES RINSED; PAPER TAG KEPT DRY.") note-b (Entity "item" "dry wipe result note" #("dry note") "LOOSE CLAY WIPED; MORE REMAINS ON BRISTLES.")}
 :fixtures [cup.id table support brush head handle tag loose stuck basin basin-place water cloth wet-tray dry-tray cup-rest note-a note-b] :open-holders {table "on" support "on" brush "on" head "on" handle "on" basin "in" basin-place "on" cup.id "in" cloth "on" wet-tray "on" dry-tray "on" cup-rest "on"} :aliases {mara.id #("mara") tom.id #("tom") sam.id #("sam") cup.id #("cup" "rinse cup")} :answers {"brush" brush-answer "clay" clay-answer "consent" consent-answer "plan" plan-answer "where is the cup" (fn [w] (at-item w cup.id))} :village v))
(setv story-type base entry-room road.id anchor-facts #("bracken-bothy-water-tap-rinse-cup" "bracken-bothy-water-tap" "bracken-bothy" "school-brae" "mara-gill" "tom-gill" "sam-flint"))
(setv common #("ask sam about the work brush" "ask mara about the rinse cup" "ask tom about the work place" "visit the tap with mara" "go to bracken bothy" "go to water tap" "inspect the bristles with sam" "inspect the paper tag with sam" "place the basin with tom" "inspect the dry cloth with tom" "ask sam about the two methods" "check the cup place with mara" "discuss the brush choice with sam"))
(setv walkthroughs {"finish-rinse" (+ common #("agree to the bristle rinse with sam" "fill the rinse cup with mara" "rinse only the bristles with mara" "check the rinsed brush with sam" "set the rinsed brush with sam" "return the rinse cup with mara" "finish the bristle rinse with tom")) "finish-dry" (+ common #("choose the dry wipe with sam" "wipe the loose clay with sam" "check the dry wipe with sam" "set the dry brush with sam" "finish the dry brush work with tom"))})
(setv optional-walkthroughs {"finish-rinse" (+ common #("ask mara about cup ownership" "ask sam about the first clay" "ask tom about the paper tag" "agree to the bristle rinse with sam" "fill the rinse cup with mara" "rinse only the bristles with mara" "check the rinsed brush with sam" "set the rinsed brush with sam" "return the rinse cup with mara" "finish the bristle rinse with tom"))})
(when (and (= __name__ "__main__") (in "--play" sys.argv)) (play-connected story-type))
