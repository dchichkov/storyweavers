"Elin hears a report about a spot she did not see when the crate moved."
(import sys)
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story play-connected at-item])
(setv v (Village) step (v.fact "mill-bakehouse-delivery-step") shop (v.one step.id "building") road (v.one shop.id "street") mat (v.fact "mill-bakehouse-delivery-step-grip-mat") salim (v.one shop.id "stewards") mara (v.fact "mara-venn") elin (v.fact "elin-venn") shelf "mat-crate-shelf" spot "mat-crate-floor-place" side "mat-crate-side" crate "mat-crate-empty-crate" damp "mat-crate-surface-spot" cloth "mat-crate-cloth" tray "mat-crate-tray" sign "mat-crate-sign" note-a "mat-crate-wiped-note" note-b "mat-crate-wait-note")
(assert (= "public" (get shop.fields "access")))
(assert (= "public" (get step.fields "access")))
(assert (shop.allowed? "manage" salim.id))
(assert (in mara.id (shop.targets "workers")))
(assert (in mara.id (elin.targets "parent")))
(assert (= shop.id (mat.one "owner")))
(assert (= step.id (mat.one "kept-at")))
(assert (= #(step.id "shelf") (v.initial-placement mat.id)))
(assert (mat.allowed? "shift" salim.id))
(assert (mat.allowed? "lend" salim.id))
(assert (not (mat.allowed? "take" elin.id)))
(defn mat-answer [w]
 (cond (= (.get w.positions mat.id) shelf) "The original bakehouse mat is on its step shelf." (= (.get w.positions mat.id) spot) "The original mat is at the checked floor place on the Delivery Step." (= (.get w.positions mat.id) step.id) "The bakehouse mat is at the Delivery Step." True "The mat is not at a place in this check."))
(defn spot-answer [w]
 (cond (= (.get w.positions damp) cloth) "The water seen under the crate is now on the cloth." (and (= (.get w.positions damp) spot) (= (.get w.positions crate) spot)) "The floor under the crate has not yet been checked." (= (.get w.positions damp) spot) "The visible water remains at the floor place." True "The floor place has not yet been set out for inspection."))
(defn elin-answer [w]
 (cond (in "report" w.story) "Mara told Elin she moved the crate and saw water beneath it; Elin did not witness the move." (in "arrive-elin" w.story) "Elin arrived after the crate moved and has not yet heard Mara's report." True "Elin has not joined the step check."))
(defn plan-answer [w]
 (cond (in "finish-place" w.story) "Mara wiped the visible water, checked the surface, and Salim placed the mat at that floor place." (in "finish-wait" w.story) "The water stays visible, the mat stays on its shelf, and a wait note marks the floor place." (in "place-mat" w.story) "Salim placed the mat after the visible-water check; the final note remains." (in "check-wiped" w.story) "Mara saw no visible water at the floor place after wiping; the mat remains on its shelf." (in "set-cloth" w.story) "The water is on the cloth in the tray; the floor has not yet been checked." (in "wipe-spot" w.story) "Mara moved the water onto the cloth; the cloth is still at the floor place." (in "mark-wait" w.story) "The water remains and a wait note is at the separate sign; the mat remains on its shelf." (in "choose-place" w.story) "The group chose to wipe and check before placing the mat; the water remains for now." (in "choose-wait" w.story) "The group chose to leave the mat on its shelf while the visible water waits." True "The group has not chosen what to do with the mat."))
(setv base (connected-story "What Elin Was Told" road.id
 "Salim and Mara are checking the public Mill Bakehouse Delivery Step and its own grip mat. An empty crate covers part of the step. Elin is outside the check and will arrive later; the group can inspect the floor, tell her what was observed, and decide what to do with the mat."
 "Check beneath the crate, tell Elin what she missed, and choose whether to wipe and place the mat or leave the wet place marked."
 {"finish-place" #("finish-place" "The visible water is wiped and checked before the mat is placed.") "finish-wait" #("finish-wait" "The mat stays on its shelf while the wet place is marked.")}
 #(
 (Beat "ask-salim" "ask-salim" salim.id
 "Salim manages the public Mill Bakehouse. Its small blue grip mat belongs to the bakehouse and is kept at the public Delivery Step. An empty crate is resting on part of the step. ‘I'd like to check the place before I set the mat there,’ he says. He may shift the mat, but the visitor has not been offered it to take."
 "Salim will check the covered floor before placing the mat." :pattern "ask ?thing about the grip mat")
 (Beat "ask-mara" "ask-mara" mara.id
 "Mara works at the bakehouse. She says the crate is empty and can be lifted without moving any order. ‘I can look underneath and tell you what I see,’ she offers. Salim agrees to keep the mat on its shelf until they have checked. Elin, Mara's child, is still outside this step check and has not seen the floor beneath the crate."
 "Mara offers to lift the empty crate while Elin is away." :after #("ask-salim") :pattern "ask ?thing about the crate")
 (Beat "ask-elin" "ask-elin" elin.id
 "Elin says she will wait on Miller Row while Mara and Salim set up. ‘Please tell me what you find when I come over,’ she asks. Mara agrees to report what she actually sees, not a guess from before the crate moves. Elin stays on the street; the crate has not yet been lifted."
 "Elin will wait away from the step and ask for a report." :after #("ask-mara") :pattern "ask ?thing about waiting")
 (Beat "prepare" "prepare" salim.id
 "Salim leads Mara to the public Delivery Step. He keeps the actual blue grip mat on its step shelf and sets an empty tray, a cloth and a separate sign stand nearby. The empty crate remains over the floor place; the floor directly under it cannot be checked yet. Elin remains on Miller Row while Salim and Mara prepare."
 "The mat is on its shelf and the crate still covers the floor place." :after #("ask-elin") :pattern "prepare the step check with ?thing" :reveal #(#(salim.id step.id) #(mara.id step.id) #(shelf step.id) #(spot step.id) #(side step.id) #(tray step.id) #(sign step.id) #(crate spot) #(damp spot) #(cloth tray) #(mat.id shelf)))
 (Beat "inspect-crate" "inspect-crate" mara.id
 "Mara checks that the crate is empty and points to a clear side place where she can set it. Salim says the mat can remain on the shelf while she does so. The surface below the crate is still covered. Elin is on the street and is not watching the move from the step."
 "Mara checks the empty crate and a separate clear side place." :after #("prepare") :pattern "inspect the empty crate with ?thing")
 (Beat "move-crate" "move-crate" mara.id
 "Mara lifts the actual empty crate and sets it at the side. A small patch of water is visible on the floor place it covered. Salim sees it with Mara and leaves the mat on its shelf. Elin has not yet arrived at the step. The crate and the actual water remain in their new positions for inspection."
 "Mara moved the crate and saw water beneath it; Elin was not there." :after #("inspect-crate") :pattern "lift the empty crate with ?thing" :reveal #(#(crate side)))
 (Beat "inspect-spot" "inspect-spot" salim.id
 "Salim points to the actual water at the floor place and to the mat still on its shelf. He says the group can either wipe the visible water and check again, or leave the mat where it is and mark the place while they wait. He does not claim how the water got there or that a look alone establishes anything beyond what is visible."
 "Salim sees the water and leaves the mat on its shelf." :after #("move-crate") :pattern "inspect the revealed spot with ?thing")
 (Beat "arrive-elin" "arrive-elin" mara.id
 "Mara calls Elin over from Miller Row. Elin comes to the step after the crate has already been moved. The crate is at the side and the mat is on its shelf. Elin asks what the group found, but Mara has not answered yet. Elin can see the present setup without claiming she saw the earlier lift."
 "Elin arrived after the crate moved and has not yet heard the report." :after #("inspect-spot") :pattern "call elin to the step with ?thing" :reveal #(#(elin.id step.id)))
 (Beat "ask-before" "ask-before" elin.id
 "You ask Elin what was under the crate when Mara lifted it. ‘I wasn't here for that, and nobody has told me yet,’ she says. She can see the present floor place, but will not turn that view into a claim that she saw the earlier move. Mara says she can give the report now."
 "Elin says she missed the lift and has not yet been told." :after #("arrive-elin") :pattern "ask ?thing what she knows first")
 (Beat "report" "report" mara.id
 "Mara tells Elin, ‘I lifted the empty crate and saw a small patch of water beneath it. Salim saw it too. I don't know how the water got there.’ She points to the actual water still at the floor place. Elin listens; Mara's report comes from someone who saw the lift, not a claim that Elin saw it."
 "Mara reports her observed lift and the water to Elin." :after #("ask-before") :pattern "tell elin what was seen with ?thing")
 (Beat "ask-after" "ask-after" elin.id
 "You ask Elin again what happened under the crate. ‘Mara told me she lifted it and saw water; I arrived afterward,’ Elin says. She points to the water that remains visible now. Salim thanks her for distinguishing what Mara told her from what she saw herself. No plan for the mat has yet been chosen."
 "Elin names Mara as the source and does not claim to have seen the lift." :after #("report") :pattern "ask ?thing what she knows now")
 (Beat "check-options" "check-options" salim.id
 "Salim shows the cloth and tray. Mara could wipe the visible water into the cloth, place the cloth on the tray, and check the surface before he places the mat. Or the group could leave the water visible, leave the mat on its shelf, and put a wait note on the separate sign. Elin says either plan should describe only the work actually done."
 "Salim offers a wipe and check or a marked wait." :after #("ask-after") :pattern "check the mat options with ?thing")
 (Beat "discuss" "discuss" elin.id
 "Elin repeats the two plans. ‘In one, Mara does the wipe and checks before Salim moves the mat. In the other, no one says the floor was wiped, and the mat stays on its shelf,’ she says. Mara agrees. Salim says he will handle the bakehouse mat himself and the public route remains available beside the separate sign."
 "The group distinguishes a completed wipe from a marked wait." :after #("check-options") :pattern "discuss the step choice with ?thing")
 (Beat "choose-place" "choose-place" salim.id
 "Salim chooses to have Mara wipe and check the visible water before he places the mat. Mara accepts the task. The water is still at the floor place, the cloth is still in the tray and the mat is still on its shelf. Elin watches; a choice is not yet a completed wipe."
 "Salim chose a wipe and check; nothing has moved yet." :after #("discuss") :group "choice" :pattern "choose to wipe before the mat with ?thing")
 (Beat "wipe-spot" "wipe-spot" mara.id
 "Mara takes the cloth from the tray and wipes the visible water at the floor place. The water moves onto the cloth. She leaves the damp cloth at that place for a moment, and the mat stays on its shelf. Elin can inspect the actual cloth and surface before Mara moves the cloth and checks again."
 "Mara wiped the visible water onto the cloth." :after #("choose-place") :pattern "wipe the visible water with ?thing" :reveal #(#(cloth spot) #(damp cloth)))
 (Beat "set-cloth" "set-cloth" mara.id
 "Mara lifts the damp cloth from the floor place and puts it in the separate tray. The water remains on the cloth in that tray. The floor place is uncovered, but the group has not yet made its close visual check. Salim leaves the original mat on its shelf until that check happens."
 "The damp cloth is in the tray; the floor check remains." :after #("wipe-spot") :pattern "set the damp cloth aside with ?thing" :reveal #(#(cloth tray)))
 (Beat "check-wiped" "check-wiped" mara.id
 "Mara looks at the actual floor place after the cloth is removed. ‘I can see no water there now,’ she says. Elin checks the same place and agrees with that visible result. Salim says the observation concerns this surface now, not a promise about any later condition. He has not yet placed the mat."
 "Mara and Elin saw no visible water at the checked place." :after #("set-cloth") :pattern "check the wiped place with ?thing")
 (Beat "place-mat" "place-mat" salim.id
 "Salim shifts the original blue bakehouse mat from its shelf to the checked floor place. Mara leaves the damp cloth in the tray; Elin sees that the mat moved only after the check. The empty crate remains at the side and the sign is separate. The group can inspect the actual mat and cloth before writing a note."
 "Salim placed the original mat after the visible-water check." :after #("check-wiped") :pattern "place the checked mat with ?thing" :reveal #(#(mat.id spot)))
 (Beat "finish-place" "finish-place" elin.id
 "Elin writes WATER WIPED; NO WATER VISIBLE BEFORE MAT PLACED on a note at the separate sign. Mara reads it and says the order is right. The actual mat remains at the checked place, the damp cloth is in the tray, and the empty crate stays at the side. Elin does not claim she saw the first lift."
 "The wipe, visual check and mat placement are recorded in order." :after #("place-mat") :pattern "finish the checked mat plan with ?thing" :reveal #(#(note-a sign)))
 (Beat "choose-wait" "choose-wait" salim.id
 "Salim chooses to leave the mat on its shelf and mark the visible water while the group waits. Mara says she will not wipe it in this plan. Elin agrees that a wait note should not say the surface was checked after cleaning. The water remains at the floor place and the cloth remains unused in its tray."
 "Salim chose to wait with the mat still on its shelf." :after #("discuss") :group "choice" :pattern "choose to wait with the mat with ?thing")
 (Beat "mark-wait" "mark-wait" mara.id
 "Mara places a WATER VISIBLE; MAT NOT PLACED note on the separate sign stand beside the floor place. She does not cover the water or move the mat. Elin checks that the note says what is visible now, not that anyone wiped the place. The public route beside the stand remains open."
 "The water remains visible and the wait note is at the sign." :after #("choose-wait") :pattern "mark the waiting place with ?thing" :reveal #(#(note-b sign)))
 (Beat "finish-wait" "finish-wait" elin.id
 "Elin reads the wait note aloud. Salim confirms that the original mat is still on its step shelf, the water remains visible at the floor place, and the cloth remains unused in its tray. Mara keeps the crate at the side. The note records a wait, not a promise that the water will disappear by a particular time."
 "The water remains marked and the mat remains on its shelf." :after #("mark-wait") :pattern "finish the mat wait with ?thing")
 (Beat "ask-first-late" "ask-first-late" elin.id
 "Elin recalls waiting on Miller Row while Mara and Salim checked the step. ‘I arrived after the crate was moved,’ she says. Mara then told her that she had seen water beneath it. Elin says she can report Mara's words, but cannot claim to have seen the lift herself."
 "Elin distinguishes Mara's report from her own view." :after #("discuss") :pattern "ask ?thing about the earlier lift")
 (Beat "ask-owner-late" "ask-owner-late" salim.id
 "Salim says the blue grip mat belongs to Mill Bakehouse and is normally kept at the public Delivery Step. He may shift or lend it, but has not offered it to Elin or the visitor to take. He is responsible for its use in the step check; the cloth and empty crate are separate from the mat."
 "Salim describes the ownership of the mat and his responsibility." :after #("discuss") :pattern "ask ?thing about mat ownership")
 (Beat "ask-report-late" "ask-report-late" mara.id
 "Mara recalls lifting the empty crate and seeing water at the floor place. Salim was there; Elin arrived afterward. Mara told Elin what she saw and said she did not know how the water got there. That report is about the earlier check, regardless of which later plan the group chooses."
 "Mara recalls her own observation and the report to Elin." :after #("discuss") :pattern "ask ?thing about the first report")
 ) :rooms [road.id shop.id step.id] :cast {salim.id road.id mara.id road.id elin.id road.id}
 :props {mat.id step.id shelf None spot None side None crate None damp None cloth None tray None sign None note-a None note-b None}
 :local {shelf (Entity "feature" "step mat shelf" #("mat shelf" "shelf") "The Delivery Step shelf for the bakehouse grip mat.") spot (Entity "feature" "checked floor place" #("floor place") "The step place the empty crate first covered.") side (Entity "feature" "crate side place" #("side place") "A separate place clear of the step check.") crate (Entity "feature" "empty step crate" #("crate" "empty crate") "A separate empty crate that can be lifted by Mara.") damp (Entity "item" "step surface spot" #("surface spot" "water spot") "A small visible patch of water at the floor place.") cloth (Entity "feature" "step wiping cloth" #("cloth" "wiping cloth") "The separate cloth Mara may use for the visible water.") tray (Entity "feature" "cloth tray" #("tray" "cloth tray") "The tray for the wiping cloth.") sign (Entity "feature" "separate step sign" #("sign" "sign stand") "A sign stand beside the checked floor place.") note-a (Entity "item" "checked mat note" #("checked note") "WATER WIPED; NO WATER VISIBLE BEFORE MAT PLACED.") note-b (Entity "item" "mat wait note" #("wait note") "WATER VISIBLE; MAT NOT PLACED.")}
 :fixtures [mat.id shelf spot side crate damp cloth tray sign note-a note-b] :open-holders {shelf "on" spot "on" side "on" crate "in" cloth "on" tray "in" sign "on"} :aliases {salim.id #("salim") mara.id #("mara") elin.id #("elin") mat.id #("mat" "grip mat")} :answers {"mat" mat-answer "spot" spot-answer "elin" elin-answer "plan" plan-answer "where is the mat" (fn [w] (at-item w mat.id))} :village v))
(defclass MatCrate [base]
 (defn here? [self id]
  (if (and (= id damp) (= (.get self.positions damp) spot) (= (.get self.positions crate) spot)) False (.here? (super) id)))
 (defn description [self id]
  (if (and (= id damp) (= (.get self.positions damp) cloth)) "The visible water from the floor is on the wiping cloth." (.description (super) id))))
(setv story-type MatCrate entry-room road.id anchor-facts #("mill-bakehouse-delivery-step-grip-mat" "mill-bakehouse-delivery-step" "mill-bakehouse" "miller-row" "salim-dari" "mara-venn" "elin-venn"))
(setv common #("ask salim about the grip mat" "ask mara about the crate" "ask elin about waiting" "prepare the step check with salim" "go to mill bakehouse" "go to delivery step" "inspect the empty crate with mara" "lift the empty crate with mara" "inspect the revealed spot with salim" "call elin to the step with mara" "ask elin what she knows first" "tell elin what was seen with mara" "ask elin what she knows now" "check the mat options with salim" "discuss the step choice with elin"))
(setv walkthroughs {"finish-place" (+ common #("choose to wipe before the mat with salim" "wipe the visible water with mara" "set the damp cloth aside with mara" "check the wiped place with mara" "place the checked mat with salim" "finish the checked mat plan with elin")) "finish-wait" (+ common #("choose to wait with the mat with salim" "mark the waiting place with mara" "finish the mat wait with elin"))})
(setv optional-walkthroughs {"finish-place" (+ common #("ask elin about the earlier lift" "ask salim about mat ownership" "ask mara about the first report" "choose to wipe before the mat with salim" "wipe the visible water with mara" "set the damp cloth aside with mara" "check the wiped place with mara" "place the checked mat with salim" "finish the checked mat plan with elin"))})
(when (and (= __name__ "__main__") (in "--play" sys.argv)) (play-connected story-type))
