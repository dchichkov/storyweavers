"Lou brings a staff-board note to the public forecourt."
(import sys)
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item play-connected])
(setv v (Village) pump (v.fact "gorse-pump-house") board (v.fact "gorse-pump-house-water-board") board-card (v.fact "gorse-pump-house-water-board-notice-card") fore (v.fact "gorse-pump-house-gravel-forecourt") lou (v.fact "lou-hart") dev (v.fact "dev-patel") kit (v.fact "kit-hart") road (v.one pump.id "street") stone "water-note-wet-stone" dry "water-note-dry-place" table "water-note-service-table" wet-card "water-note-red-card" public "water-note-public-note" plan "water-note-plan-note" spare "lou-red-place-card")
(assert (= (get pump.fields "access") "staff"))
(assert (= (get board.fields "access") "staff"))
(assert (= (get fore.fields "access") "public"))
(assert (= (board.one "building") pump.id))
(assert (= (fore.one "building") pump.id))
(assert (= (board-card.one "owner") pump.id))
(assert (= (board-card.one "kept-at") board.id))
(assert (pump.allowed? "manage" lou.id))
(assert (board-card.allowed? "shift" lou.id))
(assert (= (dev.one "works-at") pump.id))
(assert (in lou.id (kit.targets "parent")))
(setv entry-room fore.id anchor-facts #("gorse-pump-house-water-board" "gorse-pump-house-water-board-notice-card" "gorse-pump-house" "gorse-pump-house-gravel-forecourt" "lou-hart" "dev-patel" "kit-hart" "gorse-way"))
(defn outcome [w] (cond (in "move-end" w.story) "Lou moved the public service table to the checked dry place; the red card marks the wet stone." (in "wait-end" w.story) "Lou left service paused and the table in place; the red card marks the wet stone for a later check." True "Lou has not yet settled the forecourt plan after reading the board."))
(defn note-answer [w] (if (in "heard-note" w.story) "Lou read Dev's board note: one forecourt stone is wet and the usual service spot should not be used until checked again." "Lou has not yet brought the staff-board note outside."))
(setv story-type (connected-story "The Note at the Water Board" fore.id
 "At the public Gravel Forecourt, Lou is preparing a place to serve visitors. Dev has written a new note on the staff Water Board: a particular forecourt stone is wet. Lou can read it inside and bring the information outside. The group can move the service table to a checked dry place, or leave service paused while the wet stone waits for another check."
 "Get the note from Lou, check the public places, and choose a plan that uses what is known."
 {"move-end" #("service-moved" "The table moved to the checked dry place.") "wait-end" #("service-waits" "Service waited for another check.")}
 #((Beat "heard" "ask-board" lou.id
 "On the public forecourt, Lou says Dev has written an note on the Water Board inside the staff pump house. The usual service table is beside a stone outside. Lou manages the pump house and will read the board; Kit and the visitor can wait on the public forecourt."
 "Lou offered to read the staff Water Board." :reveal #(#(stone fore.id) #(dry fore.id) #(table stone) ) :pattern "ask ?thing about the board")
 (Beat "heard-note" "read-note" lou.id
 "Lou goes into the staff pump house, reads Dev's card on the Water Board, and comes back. 'This stone on the forecourt is wet,' Lou says. 'Please do not use the usual service spot until it is checked again.' Dev confirms he wrote the note after seeing that stone. The card stays on the staff board."
 "Lou brought Dev's wet-stone note to the public forecourt." :after #("heard") :pattern "hear the board note from ?thing")
 (Beat "check-stone" "check-stone" dev.id
 "Dev points to the named stone without stepping onto it. Lou places a separate red card beside it as a visible marker. Kit asks if that means all nearby ground is wet. Dev says no: the note and this check concern the one stone. The public table is still beside the old place."
 "Dev checked the named stone and Lou marked it." :after #("heard-note") :reveal #(#(wet-card stone)) :pattern "check the named stone with ?thing")
 (Beat "check-dry" "check-dry" lou.id
 "Lou checks a separate place on the forecourt and finds it dry now. Dev confirms there is room there for the service table without blocking the public way. Kit says the board's wet-stone note changed the plan; the other place was checked separately, not assumed dry because of the board."
 "Lou separately checked a dry service place." :after #("check-stone") :pattern "check the other place with ?thing")
 (Beat "hear-choice" "ask-choice" kit.id
 "Kit asks whether the table must move. Lou says they can move it to the checked dry place and serve there, or leave the table where it is and pause service until the wet stone can be checked again. Dev cannot promise when the stone will be dry."
 "Lou can move service or leave it paused." :after #("check-dry") :pattern "ask ?thing about the two plans")
 (Beat "move-choice" "choose-move" lou.id
 "Lou chooses to move the service table. Dev helps carry it from beside the wet stone to the separately checked dry place. Kit keeps the public way clear. The red card stays by the wet stone; moving the table does not dry that stone."
 "Lou moved the table to the checked dry place." :after #("hear-choice") :group "plan" :reveal #(#(table dry)) :pattern "move the service table with ?thing")
 (Beat "write-move" "write-move" kit.id
 "Kit writes a separate public note: 'Service at the dry place; the marked stone is wet.' Lou reads it and puts it on the table. Dev says the staff Water Board still holds the original note. The new note tells visitors the changed plan without claiming the whole forecourt is dry."
 "Kit recorded the moved service place for visitors." :after #("move-choice") :reveal #(#(public table)) :pattern "write the moved service note with ?thing")
 (Beat "move-end" "finish-move" lou.id
 "Lou is ready to serve at the checked dry place. Kit's public note stays on the table, and the red card stays by the wet stone. Dev will check the stone again later. The staff board card remains inside; the visitors use the separate public note."
 "Service moved while the wet stone remained marked." :after #("write-move") :pattern "finish the moved service with ?thing")
 (Beat "wait-choice" "choose-wait" lou.id
 "Lou chooses to pause service until the wet stone can be checked again. The table stays by its usual place, but nobody is asked to use it now. Dev leaves the red card beside the stone and says he cannot name a drying time. Kit offers to tell waiting visitors."
 "Lou paused service and left the table in place." :after #("hear-choice") :group "plan" :pattern "pause the service with ?thing")
 (Beat "write-wait" "write-wait" kit.id
 "Kit writes a separate public note: 'Service is waiting; ask Lou for the next check.' Lou places it on the table where visitors can read it from the clear side. The note gives no time for the stone to dry. Dev leaves the red card at the wet stone."
 "Kit recorded that service is waiting for another check." :after #("wait-choice") :reveal #(#(public table)) :pattern "write the waiting service note with ?thing")
 (Beat "wait-end" "finish-wait" lou.id
 "Lou keeps service paused and agrees to tell visitors when Dev can check again. The table remains at the old place, the wet stone remains marked, and the staff board card remains inside. Kit keeps the public note visible without claiming a time or a result."
 "Service remained paused pending another check." :after #("write-wait") :pattern "finish the waiting service with ?thing")
 (Beat "gave-spare" "give-spare" lou.id
 "Lou shows the red place card they used beside the wet stone. 'It marks a place we actually checked,' Lou says. They give you a separate spare red card to keep, with no condition written on it. Lou says to check a new place for yourself before using it there; this card does not say that another place is wet."
 "Lou gave the visitor a separate red place card." :after #("check-stone") :reveal #(#(spare "pack")) :pattern "ask ?thing for a spare place card")
 (Beat "detail-board" "detail-board" lou.id "Lou manages the staff pump house. The Water Board is inside for staff to read; Dev wrote the note on its notice card. Lou can read it and report the information outside, but the visitor and Kit do not enter the staff room. The original card stays on the board." "They discussed board." :after #("hear-choice") :pattern "ask ?thing about the water board")
 (Beat "detail-dev" "detail-dev" dev.id "Dev says the note concerns a particular stone on the public forecourt. It does not say all the ground is wet or name another building. Lou can check a different place separately. Dev will check the marked stone again later but cannot say exactly when it will dry." "They discussed dev." :after #("hear-choice") :pattern "ask ?thing about the note")
 (Beat "detail-stone" "detail-stone" kit.id "Kit points to the red card beside the stone Lou and Dev discussed. The card marks that one checked place. It is not a measure of how deep the water is, and it does not describe a step or path somewhere else. Kit says a new place needs its own check." "They discussed stone." :after #("hear-choice") :pattern "ask ?thing about the marked stone")
 (Beat "detail-card" "detail-card" lou.id "Lou says the red card is a simple visible place marker, not a test by itself. Lou put it beside the stone after Dev identified the wet place. A spare card would be separate from this one and could mark another checked place if its holder chooses." "They discussed card." :after #("hear-choice") :pattern "ask ?thing about the red card")
 (Beat "detail-dry" "detail-dry" lou.id "Lou checked the other forecourt place and found it dry now. Dev checked that a table there would leave the public way clear. Neither says it will remain dry forever. If the table moves, Lou can watch the place and check again when needed." "They discussed dry." :after #("hear-choice") :pattern "ask ?thing about the dry place")
 (Beat "detail-table" "detail-table" dev.id "Dev says the service table is now by the usual place beside the wet stone. Lou can move it with help to the separately checked dry place, or leave it there while service is paused. The table itself does not make the stone dry." "They discussed table." :after #("hear-choice") :pattern "ask ?thing about the table")
 (Beat "detail-wait" "detail-wait" kit.id "Kit says pausing means visitors cannot use the service table yet. Lou can explain that another check is needed. Dev does not know when the stone will dry, so the note should not give a time. The red place card remains by the stone in either plan." "They discussed wait." :after #("hear-choice") :pattern "ask ?thing about waiting")
 (Beat "detail-move" "detail-move" lou.id "Lou says moving the table would let service use the checked dry place now. Dev can help carry it and Kit can keep the public way clear. The original wet stone stays marked. The note is not erased just because the group found a different place." "They discussed move." :after #("hear-choice") :pattern "ask ?thing about moving service")
 (Beat "detail-note" "detail-note" kit.id "Kit suggests writing a separate public note after Lou chooses a plan. It can say either where service moved or that service is waiting for another check. Lou says the staff card remains inside; the public note should not copy a result the group has not checked." "They discussed note." :after #("hear-choice") :pattern "ask ?thing about a public note")
 (Beat "detail-safety" "detail-safety" dev.id "Dev says a wet stone here does not tell them whether a different step or street is wet. A visible card does not test a surface. If someone carries a spare marker elsewhere, they should first ask the person responsible and check that particular place." "They discussed safety." :after #("hear-choice") :pattern "ask ?thing about another place")
 (Beat "detail-door" "detail-door" lou.id "Lou says the pump house and Water Board are for staff. Dev works there and Lou manages it. Lou can go in to read the card, then tell Kit and visitors outside. The public forecourt is separate; reading the note does not give the visitor access to staff equipment." "They discussed door." :after #("hear-choice") :pattern "ask ?thing about the staff door")
 (Beat "detail-choice" "detail-choice" kit.id "Kit says moving the table uses the checked dry place and lets Lou serve there, while the original wet stone remains marked. Waiting leaves the table in its old place and service paused. Both plans use the board note and avoid inventing a time for the next check." "They discussed choice." :after #("hear-choice") :pattern "ask ?thing what each plan changes")
 ) :rooms [fore.id road.id pump.id] :closed [pump.id] :cast {lou.id fore.id dev.id fore.id kit.id fore.id}
 :props {board.id pump.id board-card.id board.id stone None dry None table None wet-card None public None plan None spare None}
 :local {board.id (Entity "feature" "the staff Water Board" #("water board") "The staff board where Dev's note remains.") stone (Entity "feature" "the marked wet stone" #("wet stone" "stone") "The particular forecourt stone Dev reported wet.") dry (Entity "feature" "the checked dry place" #("dry place") "A separate forecourt place Lou checked dry now.") table (Entity "feature" "the service table" #("table") "A table Lou can move or leave while service waits.") wet-card (Entity "item" "the red wet-place card" #("wet place card") "Lou's card marks the checked wet stone.") public (Entity "item" "the public service note" #("public note") "A separate note of Lou's chosen service plan.") plan (Entity "item" "the service plan record" #("plan record") "A record of the chosen forecourt plan.") spare (Entity "item" "Lou's spare red place card" #("spare place card" "red place card") "A separate red card for marking a place after its holder checks that place.")}
 :fixtures [board.id board-card.id stone dry table wet-card public plan] :open-holders {stone "on" dry "on" table "on"} :aliases {lou.id #("lou") dev.id #("dev") kit.id #("kit")}
 :answers {"what did the water board say" note-answer "what happened to service" outcome "where is the service table" (fn [w] (at-item w table)) "where is the wet place card" (fn [w] (at-item w wet-card)) "where is the spare place card" (fn [w] (at-item w spare))} :village v))
(defclass BoardNote [story-type] (defn description [self item] (cond (= item board-card.id) "Dev wrote on this staff card that the named forecourt stone is wet and needs another check." (and (= item public) (in "move-end" self.story)) "The public note says service is at the checked dry place and the marked stone is wet." (and (= item public) (in "wait-end" self.story)) "The public note says service is waiting and visitors may ask Lou about the next check." True (.description (super) item))))
(setv story-type BoardNote)
(setv walkthroughs {"move-end" #("ask lou about the board" "hear the board note from lou" "check the named stone with dev" "check the other place with lou" "ask kit about the two plans" "move the service table with lou" "write the moved service note with kit" "finish the moved service with lou") "wait-end" #("ask lou about the board" "hear the board note from lou" "check the named stone with dev" "check the other place with lou" "ask kit about the two plans" "pause the service with lou" "write the waiting service note with kit" "finish the waiting service with lou")})
(setv optional-walkthroughs {"move-end" #("ask lou about the board" "hear the board note from lou" "check the named stone with dev" "ask lou for a spare place card" "check the other place with lou" "ask kit about the two plans" "ask lou about the water board" "ask dev about the note" "ask kit about the marked stone" "ask lou about the red card" "ask lou about the dry place" "ask dev about the table" "ask kit about waiting" "ask lou about moving service" "ask kit about a public note" "ask dev about another place" "ask lou about the staff door" "ask kit what each plan changes" "move the service table with lou" "write the moved service note with kit" "finish the moved service with lou")})
(when (and (= __name__ "__main__") (in "--play" sys.argv)) (play-connected story-type))
