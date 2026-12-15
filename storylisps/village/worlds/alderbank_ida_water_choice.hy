"Ida decides how to use the last water in her own bottle."
(import sys)
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item play-connected])
(setv v (Village) bottle (v.fact "ida-vale-water-bottle") ida (v.one bottle.id "owner") home (v.one bottle.id "kept-at") road (v.one home.id "street") board (v.fact "alderbank-notice-board") event (v.fact "alderbank-event-card") hall (v.fact "alderbank-hall") ada (v.fact "ada-firth") nora (v.fact "nora-vale") rose (v.fact "rose-bend") table "ida-water-choice-table" cap "ida-water-choice-cap" cup "ida-water-choice-cup" water "ida-water-choice-water" cloth "ida-water-choice-cloth" slate "ida-water-choice-slate" chalk "ida-water-choice-chalk-line" dry "ida-water-choice-dry-place" wet "ida-water-choice-wet-mark" note "ida-water-choice-note")
(assert (= (get home.fields "access") "family"))
(assert (= (get board.fields "access") "public"))
(assert (= (bottle.one "owner") ida.id))
(assert (bottle.allowed? "shift" ida.id))
(assert (hall.allowed? "post-notice" ida.id))
(assert (= (event.one "kept-at") board.id))
(assert (= (event.one "tended-by") ida.id))
(assert (in nora.id (ida.targets "child")))
(setv entry-room road.id anchor-facts #("ida-vale-water-bottle" "ida-vale" "nora-vale" "ada-firth" "four-wren-lane" "wren-lane" "rose-bend" "alderbank-notice-board" "alderbank-event-card" "alderbank-hall"))
(defn bottle-place [w] (at-item w bottle.id))
(defn water-state [w] (cond (in "drink" w.story) "Ida drank the water from the cup; no water remains in the bottle or cup." (in "wet-cloth" w.story) "Ida poured the water onto the cloth; no water remains in the bottle or cup." (in "pour-cup" w.story) "Ida poured the last water from her bottle into the clear cup; it has not yet been used." (in "open-bottle" w.story) "Ida opened her bottle; its remaining water has not yet been poured." True "Ida has not yet opened her bottle for the check."))
(defn decision [w] (cond (in "choose-drink" w.story) "Ida and Ada agreed that Ida will drink the water and leave the slate for later." (in "choose-wipe" w.story) "Ida and Ada agreed to use the water on the cloth and clear the separate slate; Ida will have her drink later." (in "plans" w.story) "Ida and Ada are choosing between Ida's drink and making the cloth damp for the slate." True "Ida and Ada have not yet agreed how to use the water."))
(defn slate-state [w] (cond (in "wipe" w.story) "Ada used the damp cloth to clear the practice line from the separate slate." (in "drink" w.story) "The practice line remains on the slate; Ida drank the available water." (in "wet-cloth" w.story) "The cloth is damp; Ada has not yet wiped the practice line." (in "choose-drink" w.story) "Ida chose to drink; the practice line is still on the slate and the water remains in the cup." (in "choose-wipe" w.story) "Ida chose the cloth; the practice line is still on the slate and the water remains in the cup." (in "set-out" w.story) "The separate slate has a practice line; the public event card has not been moved." True "Ada has not yet set out the separate slate."))
(setv story-type (connected-story "Ida's Last Cup" road.id
 "Ida has a little water left in her own bottle. She would like a drink, while Ada would like a damp cloth to clear a separate practice slate. After they check how much is available, Ida chooses whether to drink it now or use it on the cloth. The public event card stays at the Notice Board."
 "Check the actual water, hear both needs, and follow Ida's decision."
 {"drink-end" #("ida-drinks-slate-waits" "Ida drinks the water and the practice slate waits.") "wipe-end" #("slate-cleared-drink-waits" "Ada clears the practice slate and Ida's drink waits.")}
 #((Beat "ask-ida" "ask-ida" ida.id
 "On Wren Lane, Ida holds her own water bottle. 'I would like a drink,' she says, 'but I also said I would help Ada with a practice slate.' She does not yet know exactly how much is left. The bottle is hers; the visitor may not take it, and Ida will decide what to do with its water."
 "Ida wants a drink and will check her own bottle." :pattern "ask ?thing about the bottle")
 (Beat "ask-ada" "ask-ada" ada.id
 "Ada has a separate practice slate with one chalk line on it. 'A damp cloth would clear the line before I make a new one,' she says. 'I can wait if you need your drink.' Ida says the slate is separate from the public event card, which she tends at the Notice Board."
 "Ada wants a damp cloth for a separate practice slate." :after #("ask-ida") :pattern "ask ?thing about the slate")
 (Beat "ask-nora" "ask-nora" nora.id
 "Nora offers a clear cup and a clean cloth so Ida can see and use what remains. 'The cup does not add more water,' Nora says. 'We should not decide for you before you see it.' Ida agrees to check the bottle herself."
 "Nora offered a cup and cloth without deciding for Ida." :after #("ask-ada") :pattern "ask ?thing about checking the water")
 (Beat "set-out" "set-out" ida.id
 "Ida sets a small table beside the public Notice Board, clear of the path. She puts her closed bottle on it. Ada sets down her separate practice slate with its chalk line; Nora puts the empty cup and dry cloth beside it. The public event card remains at the board and is not the practice slate."
 "Ida set out the closed bottle, cup, cloth and separate slate." :after #("ask-nora") :reveal #(#(table road.id) #(bottle.id table) #(cap bottle.id) #(water bottle.id) #(cup table) #(cloth table) #(dry cloth) #(slate table) #(chalk slate)) :pattern "set out the water check with ?thing")
 (Beat "check-slate" "check-slate" ada.id
 "Ada points to the chalk line on her separate slate. She can leave it until later or clear it with a damp cloth. Ida confirms that nothing in this check moves or wipes the public event card. The cloth is still dry and the bottle is still closed."
 "Ada showed the practice line and kept the event card separate." :after #("set-out") :pattern "check the practice slate with ?thing")
 (Beat "open-bottle" "open-bottle" ida.id
 "Ida removes the cap from her own bottle and sets it on the table. A little water is visible inside. She says she will pour it into the clear cup to check the amount. The water is still in the bottle; the cup is empty and the cloth remains dry."
 "Ida opened her bottle without pouring yet." :after #("check-slate") :reveal #(#(cap table)) :pattern "open the water bottle with ?thing")
 (Beat "pour-cup" "pour-cup" ida.id
 "Ida pours the remaining water into Nora's clear cup and sets the empty bottle beside it. The water is visible in the cup for the group to inspect. 'That is the last of what I brought,' Ida says. Nobody has had a drink or wet the cloth."
 "Ida poured her remaining water into the clear cup." :after #("open-bottle") :reveal #(#(water cup)) :pattern "pour the water into the cup with ?thing")
 (Beat "check-amount" "check-amount" nora.id
 "Nora points to the small amount in the cup. Ida says she could drink it or use it to damp the cloth, but there is not enough here to do both jobs. Ada says she can wait with her slate. The choice belongs to Ida because the bottle and water are hers."
 "The group checked one small amount for two possible uses." :after #("pour-cup") :pattern "check the water amount with ?thing")
 (Beat "plans" "plans" ada.id
 "Ada asks whether Ida would rather drink now or use the water to damp the cloth. If Ida drinks, Ada will leave the practice line and wait to clear it later. If Ida uses it for the cloth, Ada can wipe the practice slate and Ida's drink will wait. Ida says she will choose; Ada agrees not to pour for her."
 "Ida and Ada compared a drink with making the cloth damp." :after #("check-amount") :pattern "discuss the two uses with ?thing")
 (Beat "choose-drink" "choose-drink" ida.id
 "Ida chooses to drink the water now. Ada agrees to leave the line on her practice slate. The water is still in the cup, the cloth is still dry, and Ida has not yet had her drink. Their agreement is not the use itself."
 "Ida chose to drink and Ada agreed the slate can wait." :after #("plans") :group "choice" :pattern "choose to drink the water with ?thing")
 (Beat "lift-cup" "lift-cup" ida.id
 "Ida lifts the clear cup with the water still inside. Ada leaves the practice line untouched. Ida has not yet had her drink, and she holds the cup for the group to see."
 "Ida lifted the cup without drinking yet." :after #("choose-drink") :reveal #(#(cup ida.id)) :pattern "lift the cup with ?thing")
 (Beat "drink" "drink" ida.id
 "Ida drinks the water from the clear cup and sets the empty cup back on the table. Ada leaves the practice line where it is and sets the dry cloth beside the slate. Ida says they can return to the slate when water is available later; no refill has happened yet."
 "Ida drank the water and the practice line remains." :after #("lift-cup") :reveal #(#(water None) #(cup table)) :pattern "drink the water with ?thing")
 (Beat "drink-end" "drink-end" ada.id
 "Ada checks the separate slate and dry cloth with Ida. The chalk line remains, and Ida's bottle and cup are empty. Ida thanks Ada for waiting rather than deciding for her. The public event card is still at the Notice Board."
 "Ida drank; Ada's practice slate waits with its line." :after #("drink") :reveal #(#(note table)) :pattern "finish with the drink with ?thing")
 (Beat "choose-wipe" "choose-wipe" ida.id
 "Ida chooses to use her water on the cloth and have her drink later. Ada agrees to wipe only the separate practice slate. The water is still in the cup and the cloth is still dry; the choice has not yet cleared the line."
 "Ida chose to dampen the cloth and Ada agreed to wipe the slate." :after #("plans") :group "choice" :pattern "choose water for the cloth with ?thing")
 (Beat "wet-cloth" "wet-cloth" ida.id
 "Ida pours the cup's water onto the clean cloth. The cloth becomes damp, and the cup is empty. Ada leaves the chalk line on the slate for the moment so the group can inspect the wet cloth before it is used. Ida has not had her drink."
 "Ida made the cloth damp; the practice line is still present." :after #("choose-wipe") :reveal #(#(water cloth) #(dry None) #(wet cloth)) :pattern "dampen the cloth with ?thing")
 (Beat "wipe" "wipe" ada.id
 "With Ida's agreement, Ada uses the damp cloth on her separate practice slate and clears the chalk line. The public event card stays at the Notice Board. The cloth remains on the table after the wipe; Ida's bottle and cup are empty and her drink will be later."
 "Ada cleared the practice line with the damp cloth." :after #("wet-cloth") :reveal #(#(chalk None)) :pattern "wipe the practice slate with ?thing")
 (Beat "wipe-end" "wipe-end" ida.id
 "Ida checks the clear practice slate with Ada. The damp cloth remains on the table, her bottle and cup are empty, and she has not had a drink from them. Ada thanks her for choosing freely. They leave the public event card where it was."
 "The practice slate is clear and Ida's drink waits." :after #("wipe") :reveal #(#(note table)) :pattern "finish with the cleared slate with ?thing")
 (Beat "detail-bottle" "detail-bottle" ida.id "Ida says the water bottle is hers. She can open it and decide how to use its contents. She has not lent it to the visitor, and a request for help does not transfer that choice." "Ida explained control of her bottle." :after #("set-out") :pattern "ask ?thing who uses the bottle")
 (Beat "detail-slate" "detail-slate" ada.id "Ada says her practice slate is separate from the public event card. The chalk line can wait; Ida's bottle is not Ada's to use without asking." "Ada explained the practice slate." :after #("set-out") :pattern "ask ?thing about the practice line")
 (Beat "detail-cup" "detail-cup" nora.id "Nora says the clear cup makes the remaining amount easy to see. It is a separate cup, not extra water. Ida chooses where the water goes." "Nora explained the clear cup." :after #("pour-cup") :pattern "ask ?thing about the clear cup")
 (Beat "detail-choice" "detail-choice" ida.id "Ida says one use gives her a drink now and leaves the slate for later; the other clears the slate and leaves her drink for later. She wants Ada to know she may choose either." "Ida compared the two uses." :after #("plans") :pattern "ask ?thing what the choice changes")
 (Beat "detail-card" "detail-card" ida.id "Ida tends the public event card at the Notice Board. Ada's practice slate is separate, and neither plan needs to move or wipe the event card." "Ida explained the separate event card." :after #("set-out") :pattern "ask ?thing about the event card")
 (Beat "detail-wait" "detail-wait" ada.id "Ada says her practice line can wait if Ida drinks. If Ida chooses the cloth, Ada will wait until it is actually damp before wiping; an agreement alone does not clear the line." "Ada explained what can wait." :after #("plans") :pattern "ask ?thing what can wait")
 ) :rooms [road.id rose.id board.id home.id] :closed [home.id] :cast {ida.id road.id ada.id road.id nora.id road.id} :props {event.id board.id bottle.id ida.id table None cap None cup None water None cloth None slate None chalk None dry None wet None note None}
 :local {table (Entity "feature" "the water check table" #("table") "A small table clear of the public path.") cap (Entity "feature" "the bottle cap" #("cap") "The cap of Ida's water bottle.") cup (Entity "feature" "the clear cup" #("cup") "Nora's separate clear cup.") water (Entity "feature" "the remaining water" #("water") "Ida's remaining water for one use.") cloth (Entity "feature" "the clean cloth" #("cloth") "A separate cloth for Ada's practice slate.") slate (Entity "feature" "the practice slate" #("slate") "Ada's separate practice slate.") chalk (Entity "feature" "the practice line" #("practice line" "line") "A chalk line on Ada's separate slate.") dry (Entity "feature" "the dry cloth mark" #("dry mark") "The cloth is still dry.") wet (Entity "feature" "the damp cloth mark" #("damp mark") "The cloth is damp with Ida's water.") note (Entity "feature" "the water choice note" #("choice note") "A note of Ida's chosen use.")}
 :fixtures [event.id bottle.id table cap cup water cloth slate chalk dry wet note] :open-holders {table "on" bottle.id "in" cup "in" cloth "on" slate "on"} :holder-covers {bottle.id cap} :aliases {ida.id #("ida") ada.id #("ada") nora.id #("nora") bottle.id #("water bottle" "bottle")}
 :answers {"where is idas bottle" bottle-place "what happened to the water" water-state "what did ida and ada agree" decision "what happened to the practice line" slate-state "where is the remaining water" (fn [w] (if (in "drink" w.story) "Ida drank it; no water remains in the bottle or cup." (at-item w water))) "where is the cloth" (fn [w] (at-item w cloth))} :village v))
(defclass IdaWaterChoice [story-type]
 (defn play-beat [self beat]
  (cond
   (= beat.id "detail-bottle") (.play-beat (super) (beat._replace :reply (+ "Ida says the bottle is hers and she has not lent it. " (bottle-place self) " " (water-state self))))
   (= beat.id "detail-slate") (.play-beat (super) (beat._replace :reply (+ "Ada says her practice slate is separate from the public event card. " (slate-state self))))
   (= beat.id "detail-cup") (.play-beat (super) (beat._replace :reply (+ "Nora says the clear cup is not extra water. " (water-state self))))
   (= beat.id "detail-choice") (.play-beat (super) (beat._replace :reply (+ (decision self) " " (water-state self) " " (slate-state self))))
   (= beat.id "detail-wait") (.play-beat (super) (beat._replace :reply (+ (decision self) " " (slate-state self))))
   True (.play-beat (super) beat)))
 (defn description [self item] (cond (= item bottle.id) (+ "Ida's own water bottle. " (water-state self) " " (bottle-place self)) (= item cloth) (if (in "wet-cloth" self.story) "The cloth is damp with Ida's water." "The separate cloth is dry.") (= item slate) (slate-state self) (= item note) (+ (decision self) " " (slate-state self)) True (.description (super) item))))
(setv story-type IdaWaterChoice)
(setv walkthroughs {"drink-end" #("ask ida about the bottle" "ask ada about the slate" "ask nora about checking the water" "set out the water check with ida" "check the practice slate with ada" "open the water bottle with ida" "pour the water into the cup with ida" "check the water amount with nora" "discuss the two uses with ada" "choose to drink the water with ida" "lift the cup with ida" "drink the water with ida" "finish with the drink with ada") "wipe-end" #("ask ida about the bottle" "ask ada about the slate" "ask nora about checking the water" "set out the water check with ida" "check the practice slate with ada" "open the water bottle with ida" "pour the water into the cup with ida" "check the water amount with nora" "discuss the two uses with ada" "choose water for the cloth with ida" "dampen the cloth with ida" "wipe the practice slate with ada" "finish with the cleared slate with ida")})
(when (and (= __name__ "__main__") (in "--play" sys.argv)) (play-connected story-type))
