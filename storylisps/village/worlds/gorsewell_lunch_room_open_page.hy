"A page and a cup tray need different movements at the lunch room table."
(import sys)
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item play-connected])
(setv v (Village) room (v.fact "haw-lane-lunch-room") corner (v.fact "haw-lane-lunch-room-corner-table") road (v.one room.id "street") usha (v.fact "usha-patel") kiran (v.fact "kiran-patel") meera (v.fact "meera-patel"))
(assert (= (get room.fields "access") "public"))
(assert (= (get corner.fields "access") "public"))
(assert (= (corner.one "building") room.id))
(assert (room.allowed? "manage" usha.id))
(assert (in usha.id (kiran.targets "parent")))
(assert (in usha.id (meera.targets "parent")))
(assert (in kiran.id (meera.targets "sibling")))
(setv entry-room road.id anchor-facts #("haw-lane-lunch-room" "haw-lane-lunch-room-corner-table" "well-steps" "usha-patel" "kiran-patel" "meera-patel"))
(setv tray "lunch-page-cup-tray" cup-a "lunch-page-cup-a" cup-b "lunch-page-cup-b" counter "lunch-page-side-counter" folded "lunch-page-folded-place" paper "lunch-page-paper" hidden "lunch-page-covered-mark" mark "lunch-page-mark" space "lunch-page-open-space" hands "lunch-page-hand-place" opened "lunch-page-open-face" note "lunch-page-note")
(defn tray-answer [w] (cond (= (.get w.positions tray) counter) "The cup tray and both cups are at the side counter." (= (.get w.positions tray) corner.id) "The cup tray and both cups are on the Corner Table." True "Usha has not yet set out the tray."))
(defn page-answer [w] (cond (in "open-table" w.story) "The page is open on the cleared table; its round mark is visible." (in "open-hands" w.story) "Meera and Kiran hold the open page beside the table; its round mark is visible." (in "take-page" w.story) "The page is still folded in Kiran's hands; the inside mark is not visible." (in "prepare" w.story) "The page is folded on the table; its inside mark is not visible." True "Kiran has not yet set out the page."))
(defn plan-answer [w] (cond (in "open-table" w.story) "The group moved the cup tray to the counter and opened the page on the table." (in "open-hands" w.story) "The cups remain on the table and Meera and Kiran opened the page in their hands." (in "move-cups" w.story) "Usha moved the cups to the counter; Kiran has not opened the page yet." (in "take-page" w.story) "Kiran took the folded page; it has not yet been opened." (in "choose-clear" w.story) "The group chose to clear the table; the cups have not moved yet." (in "choose-hold" w.story) "The group chose to hold the page; the folded page has not moved yet." True "The group has not yet chosen how to open the page."))
(defn memory-answer [w] (cond (in "open-table" w.story) "Meera saw the round mark when Kiran opened the page on the table." (in "open-hands" w.story) "Meera saw the round mark when she and Kiran opened the page together." True "Meera has not yet seen the inside mark."))
(setv story-type (connected-story "Room to Open the Page" road.id
 "At the public Haw Lane Lunch Room, Kiran wants Meera to see an entire folded page. Usha has a tray of two empty cups on the Corner Table. The open page would cover the tray's working space. The family can move the cups first and open the page on the table, or leave the cups and hold the page together beside it."
 "Check the real space, agree how to make room, and open Kiran's page."
 {"finish-table" #("page-on-table" "The cups are at the counter and the page is open on the table.") "finish-hands" #("page-in-hands" "The cups remain on the table and the two children hold the open page.")}
 #((Beat "ask" "ask-page" usha.id
 "On Well Steps, Kiran tells Usha he wants to open a folded page for Meera. Usha, their mother, tends the public lunch room. ‘There are two empty cups on the Corner Table for me to carry,’ she says. ‘Let's look at the actual space before we put a big page over them.’ Meera offers to hold one edge if Kiran wants help."
 "Usha offered to check the actual table space." :pattern "ask ?thing about opening the page")
 (Beat "prepare" "prepare-table" usha.id
 "Usha brings the family into the public lunch room and shows its Corner Table. A tray with two separate empty cups rests on the table. Kiran puts his folded page beside it. The page's inside is covered by the fold; Meera has not yet seen its mark. Usha points out a separate side counter where she can put the tray if the group chooses."
 "The folded page and cup tray are on the public Corner Table." :after #("ask") :pattern "prepare the corner table with ?thing" :reveal #(#(usha.id corner.id) #(kiran.id corner.id) #(meera.id corner.id) #(tray corner.id) #(cup-a tray) #(cup-b tray) #(folded corner.id) #(paper folded) #(hidden paper) #(mark hidden) #(counter corner.id) #(space corner.id) #(hands corner.id)))
 (Beat "check-tray" "check-tray" meera.id
 "Meera points to both empty cups in the tray. ‘If the page goes right across this part, Usha cannot lift the tray without moving it,’ she says. Kiran checks the folded page against the available table and agrees that its full opening needs more space. Neither child moves a cup. The inside mark is still hidden."
 "Meera checked the tray and the space needed for the full page." :after #("prepare") :pattern "check the table space with ?thing")
 (Beat "ask-kiran" "ask-kiran" kiran.id
 "Kiran says the page has a mark on its inside and he wants Meera to see it all at once. He could wait while Usha moves the tray, or he and Meera could lift the page and hold its edges beside the table. He does not want to lay it across the cups. Meera agrees to help only if Kiran chooses the hand-held plan."
 "Kiran offered a table opening or a shared hand-held opening." :after #("check-tray") :pattern "ask ?thing about the two openings")
 (Beat "ask-usha" "ask-usha" usha.id
 "Usha says she can carry the tray and both cups together to the side counter before the page opens. She also agrees the cups can remain on the Corner Table while the children hold the page beside it. ‘Either way, let's do the move before saying the page is open,’ she says. Kiran and Meera can choose together."
 "Usha offered to move the cups or leave them in place." :after #("ask-kiran") :pattern "ask ?thing about moving the cups")
 (Beat "choose-clear" "choose-clear" kiran.id
 "Kiran chooses to open the page on the cleared table. Meera agrees; she wants both hands free to point. Usha agrees to carry the cups first. The tray is still on the table, and Kiran's page remains folded. Choosing a plan has not yet moved the cups or exposed the inside mark."
 "The group chose to clear the table; nothing has moved yet." :after #("ask-usha") :group "plan" :pattern "choose the cleared table with ?thing")
 (Beat "move-cups" "move-cups" usha.id
 "Usha lifts the actual tray with both empty cups and carries it to the side counter. Meera checks that both cups moved with it. Kiran's page is still folded on the Corner Table; the inside mark remains hidden. The table space is now free for opening the page."
 "The tray and both cups are at the counter; the page is still folded." :after #("choose-clear") :pattern "move the cup tray with ?thing" :reveal #(#(tray counter)))
 (Beat "open-table" "open-table" kiran.id
 "Kiran opens his actual page across the cleared part of the Corner Table. A small round mark on the inside is now visible. Meera points to it without touching either cup. Usha can still see the tray and both cups at the side counter. Kiran leaves the page open so the group can inspect what changed."
 "Kiran opened the page on the cleared table." :after #("move-cups") :pattern "open the page on the table with ?thing" :reveal #(#(paper space) #(mark opened) #(opened paper)))
 (Beat "finish-table" "finish-table" meera.id
 "Meera points to the round mark on Kiran's open page. She saw it only after he opened the fold. Usha has both cups together at the counter, and the page rests on the Corner Table. Kiran says moving the tray gave them the space he wanted without placing paper over the cups."
 "The cups are at the counter and the page is open on the table." :after #("open-table") :pattern "finish the table opening with ?thing")
 (Beat "choose-hold" "choose-hold" kiran.id
 "Kiran chooses to hold the page beside the table. Meera agrees to take the other edge, and Usha says the cup tray can stay where it is. The page remains folded on the table for now. The decision has not yet moved or opened it, and Meera cannot see the inside mark."
 "The group chose to hold the page; it is still folded." :after #("ask-usha") :group "plan" :pattern "choose to hold the page with ?thing")
 (Beat "take-page" "take-page" kiran.id
 "Kiran lifts his folded page from the Corner Table and takes it to the hand-holding place beside Meera. Usha leaves the actual tray and both cups on the table. Meera is ready to take the other edge, but the page is still folded and the mark has not been shown."
 "Kiran has the folded page; the cups remain on the table." :after #("choose-hold") :pattern "lift the folded page with ?thing" :reveal #(#(paper hands)))
 (Beat "open-hands" "open-hands" meera.id
 "Meera takes one edge and Kiran keeps the other. Together they open his actual page at the hand-holding place. A small round mark is visible inside. The cup tray remains on the Corner Table; the open page is held beside it rather than laid across the cups. They hold the page there for a moment so Usha can check both positions."
 "Meera and Kiran opened the page in their hands." :after #("take-page") :pattern "open the page together with ?thing" :reveal #(#(mark opened) #(opened paper) #(meera.id hands) #(kiran.id hands)))
 (Beat "finish-hands" "finish-hands" usha.id
 "Usha sees the two children holding the open page beside the table and the two cups still in their tray. Meera points to the round mark she can now see. Kiran says they made room by holding the page, rather than moving Usha's cups. The family can put everything away after the check."
 "The cups remain on the table and the page is held open beside it." :after #("open-hands") :pattern "finish the held opening with ?thing")
 (Beat "detail-room" "detail-room" usha.id
 "Usha tends the public Haw Lane Lunch Room. The Corner Table is a public place inside it. The two cups and their tray are part of this small table arrangement, while Kiran's page is his separate paper. The family can look at actual positions here without claiming the table is reserved for every other visitor or promising a later time."
 "Usha described the public room and this arrangement." :after #("prepare") :pattern "ask ?thing about the lunch room")
 (Beat "detail-cups" "detail-cups" usha.id
 "Usha says the two cups are empty and remain together in the tray. She can carry the tray to the side counter, or leave it at the Corner Table while the children hold the page elsewhere. Either plan avoids laying the open page across the cups. The group checks the actual tray after a move rather than assuming the cups followed it."
 "Usha described the two cups." :after #("check-tray") :pattern "ask ?thing about the cups")
 (Beat "detail-page" "detail-page" kiran.id
 "Kiran says the folded page is his. The small mark is on the inside, so Meera cannot see it until he opens the fold. He wants her to see the entire page rather than guess from its outside. A plan to open it is not the same as an open page; the chosen space must be made before opening."
 "Kiran described his folded page." :after #("check-tray") :pattern "ask ?thing about the folded page")
 (Beat "detail-space" "detail-space" meera.id
 "Meera says the full page and the cup tray both need room at the Corner Table. She checked where the cups sat before offering another position. Holding the page beside the table is possible with two people; opening it on the table first needs Usha to move the tray. She does not say the cups moved merely because they agreed on a plan."
 "Meera described the competing space." :after #("check-tray") :pattern "ask ?thing about the table space")
 (Beat "detail-choice" "detail-choice" kiran.id
 "Kiran compares the plans. A cleared table gives Meera free hands while Usha moves both cups to the counter. Holding the page leaves the cups on the table but needs Meera to take an edge. Both let her see the same inside mark after the fold opens. The choice concerns this check, not a booking for a future group."
 "Kiran compared the two openings." :after #("ask-usha") :pattern "ask ?thing about choosing the opening")
 (Beat "detail-counter" "detail-counter" usha.id
 "Usha shows the separate side counter inside the lunch room. It can hold the whole tray if they choose to clear the Corner Table. She can carry the tray herself and check that both cups remain with it. If the children hold the page instead, the counter can remain empty. The counter is not another promise of a table time."
 "Usha described the side counter." :after #("prepare") :pattern "ask ?thing about the side counter")
 (Beat "detail-hands" "detail-hands" meera.id
 "Meera says she can hold one edge of Kiran's page if he chooses that plan. He can keep the other. The two children would hold it beside the cup tray, not above the cups. Meera's offer is help with this page, not permission to move Usha's cups without asking her."
 "Meera described her offer to help." :after #("ask-kiran") :pattern "ask ?thing about holding an edge")
 (Beat "detail-mark" "detail-mark" meera.id
 "Meera says a mark inside a folded page is hidden until the fold opens. Once Kiran shows it, she can say what she saw. Closing or opening a page changes what is visible, not what was already drawn on the paper. She does not need to guess its shape before Kiran shows her."
 "Meera described the covered mark." :after #("check-tray") :pattern "ask ?thing about seeing the mark")
 (Beat "detail-order" "detail-order" usha.id
 "Usha says the order of the actions matters. For the table plan, she moves the cups before Kiran opens the page there. For the hand-held plan, the children lift the folded paper before opening it beside the cups. Either sequence leaves a moment to inspect the actual holder before the next action."
 "Usha described the two sequences." :after #("ask-usha") :pattern "ask ?thing about the order")
 (Beat "detail-family" "detail-family" kiran.id
 "Kiran says Meera is his sibling and Usha is their mother. He wants to show Meera his page, and she can decide whether to help hold it. Usha is managing the lunch room and has a job with the cups. Kiran asks her before treating the cup tray as empty space."
 "Kiran described the family's separate jobs." :after #("ask-usha") :pattern "ask ?thing about helping together")
 ) :rooms [road.id room.id corner.id] :cast {usha.id road.id kiran.id road.id meera.id road.id}
 :props {tray None cup-a None cup-b None counter None folded None paper None hidden None mark None space None hands None opened None note None}
 :local {tray (Entity "feature" "the cup tray" #("cup tray" "tray") "A tray holding Usha's two empty cups.") cup-a (Entity "feature" "the first empty cup" #("first cup") "One empty cup in Usha's tray.") cup-b (Entity "feature" "the second empty cup" #("second cup") "The other empty cup in Usha's tray.") counter (Entity "feature" "the side counter" #("side counter" "counter") "A separate counter in the public lunch room.") folded (Entity "feature" "the folded page place" #("folded place") "The place for Kiran's folded page on the Corner Table.") paper (Entity "feature" "Kiran's page" #("kiran page" "page") "Kiran's separate paper page.") hidden (Entity "feature" "the covered page place" #("covered place") "The inside of the folded page.") mark (Entity "feature" "the inside mark" #("inside mark" "mark") "A small round mark inside Kiran's page.") space (Entity "feature" "the open table space" #("open space") "The part of the Corner Table used for the open page.") hands (Entity "feature" "the hand-holding place" #("hand place") "A place beside the table where the children can hold the page.") opened (Entity "feature" "the open page face" #("open face") "The inside face of the open page.") note (Entity "feature" "the page note" #("page note") "A note about the page opening.")}
 :fixtures [tray cup-a cup-b counter folded paper hidden mark space hands opened note] :open-holders {tray "in" counter "on" folded "on" paper "on" space "on" hands "on" opened "on"} :aliases {usha.id #("usha") kiran.id #("kiran") meera.id #("meera")}
 :answers {"where are the cups" tray-answer "where is kirans page" page-answer "what did the family choose" plan-answer "what did meera see" memory-answer} :village v))
(defclass LunchPage [story-type]
 (defn here? [self id] (cond (and (= id mark) (= (.get self.positions mark) hidden)) False (and (= id hidden) (not (= (.get self.positions mark) hidden))) False True (.here? (super) id)))
 (defn description [self id] (cond (and (= id paper) (or (in "open-table" self.story) (in "open-hands" self.story))) "Kiran's page is open, showing a small round mark." (and (= id paper) (in "prepare" self.story)) "Kiran's page is folded; its inside is hidden." True (.description (super) id))))
(setv story-type LunchPage)
(setv common #("ask usha about opening the page" "prepare the corner table with usha" "go to haw lane lunch room" "go to corner table" "check the table space with meera" "ask kiran about the two openings" "ask usha about moving the cups"))
(setv walkthroughs {"finish-table" (+ common #("choose the cleared table with kiran" "move the cup tray with usha" "open the page on the table with kiran" "finish the table opening with meera")) "finish-hands" (+ common #("choose to hold the page with kiran" "lift the folded page with kiran" "open the page together with meera" "finish the held opening with usha"))})
(setv optional-walkthroughs {"finish-table" (+ common #("ask usha about the lunch room" "ask usha about the cups" "ask kiran about the folded page" "ask meera about the table space" "ask kiran about choosing the opening" "ask usha about the side counter" "ask meera about holding an edge" "ask meera about seeing the mark" "ask usha about the order" "ask kiran about helping together" "choose the cleared table with kiran" "move the cup tray with usha" "open the page on the table with kiran" "finish the table opening with meera"))})
(when (and (= __name__ "__main__") (in "--play" sys.argv)) (play-connected story-type))
