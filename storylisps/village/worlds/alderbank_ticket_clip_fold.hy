"A store clip keeps a practice sheet open long enough for two readers to compare it."
(import sys)
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item play-connected])
(setv v (Village) clip (v.fact "alder-boat-store-ticket-rail-spring-clip") rail (v.fact "alder-boat-store-ticket-rail") store (v.one rail.id "building") road (v.one store.id "street") jules (v.fact "jules-penn") rafi (v.fact "rafi-penn") kit (v.fact "kit-vale"))
(assert (= (clip.one "owner") store.id))
(assert (= (clip.one "kept-at") rail.id))
(assert (clip.allowed? "shift" jules.id))
(assert (clip.allowed? "take" jules.id))
(assert (not (clip.allowed? "take" kit.id)))
(assert (store.allowed? "manage" jules.id))
(assert (= (get store.fields "access") "staff"))
(assert (= (get rail.fields "access") "staff"))
(assert (= (rafi.one "parent") jules.id))
(setv entry-room road.id anchor-facts #("alder-boat-store-ticket-rail-spring-clip" "alder-boat-store-ticket-rail" "alder-boat-store" "wren-lane" "jules-penn" "rafi-penn" "kit-vale"))
(setv table "fold-public-table" sheet "fold-practice-sheet" fold "fold-closed-place" mark "fold-practice-mark" tray "fold-wait-tray" rest "fold-clip-rest" card "fold-comparison-card" note "fold-plan-note")
(defn sheet-answer [w] (cond (in "close-sheet" w.story) "The practice sheet is folded in the waiting tray; its inside mark is covered." (in "clip-sheet" w.story) "The practice sheet is open on the table, held by the store clip; the inside round mark is visible." (in "open-sheet" w.story) "The practice sheet is open, and its round mark is visible; the clip has not yet been fitted." (in "bring" w.story) "The practice sheet is folded on the public table; its inside mark is covered." True "Jules has not yet brought out the practice sheet."))
(defn plan-answer [w] (cond (in "close-sheet" w.story) "Rafi's sheet is folded in the tray and Jules has returned the clip to the staff rail." (in "leave-open" w.story) "Rafi's open sheet remains on the table with the store clip holding it." (in "choose-close" w.story) "Rafi chose to fold the sheet; it remains open and clipped until Jules makes the change." (in "choose-open" w.story) "Rafi chose to leave the sheet open; it remains clipped while Jules checks the arrangement." True "Rafi has not yet chosen whether to leave the sheet open or fold it."))
(defn compare-answer [w] (cond (in "compare" w.story) "Kit saw that the round mark on the sheet and his comparison card's round mark match in shape." (in "clip-sheet" w.story) "The sheet is held open; Kit has not yet compared the marks." (in "open-sheet" w.story) "The inside mark is visible but the sheet is not held open for the comparison." True "The inside mark has not been shown for a comparison."))
(setv story-type (connected-story "The Sheet That Wants to Fold" road.id
 "Rafi has a folded practice sheet, and Kit has a separate comparison card. Jules manages the staff Alder Boat Store and can bring its Ticket Rail spring clip outside. The children want to compare the actual marks while the sheet stays open, then Rafi can decide whether to leave it open for another look or fold it away."
 "Show and hold the sheet open, compare the marks, and carry out Rafi's choice."
 {"finish-open" #("sheet-open" "Rafi's sheet stays open with the store clip holding it.") "finish-close" #("sheet-folded" "Rafi's sheet is folded in the waiting tray and the clip is back at the rail.")}
 #((Beat "ask" "ask-sheet" jules.id
 "On Wren Lane, Rafi holds a folded practice sheet. ‘I drew something inside, but it keeps folding shut when I let go,’ he says. Kit has a separate comparison card and wants to look at both marks at once. Jules, who is Rafi's father, manages the staff Alder Boat Store. He offers a supervised check on a public table outside; nobody needs to enter the staff store."
 "Jules offered a public check of Rafi's folded sheet." :pattern "ask ?thing about the folded sheet")
 (Beat "bring" "bring-clip" jules.id
 "Jules goes into the staff store and brings its actual Ticket Rail spring clip outside himself. He sets the clip at a rest on the public table. Rafi puts his folded sheet beside it, and Kit sets his comparison card on the same table. The inside of the sheet is still covered. Jules says the store owns its clip and has not offered it for a visitor to take home."
 "The folded sheet and the store clip are at the public table." :after #("ask") :pattern "bring the rail clip with ?thing" :reveal #(#(table road.id) #(rest table) #(clip.id rest) #(sheet table) #(fold sheet) #(mark fold) #(tray table) #(card table)))
 (Beat "inspect-fold" "inspect-fold" rafi.id
 "Rafi lifts one edge of the folded sheet, then lets it settle shut without showing the inside. ‘I can hold it open with both hands,’ he says, ‘but then I cannot point to the mark for Kit.’ Kit offers to wait while Jules checks whether the store clip can hold this actual sheet without covering its mark. They have not yet opened the inside for the comparison."
 "Rafi showed why he wants a way to hold the sheet open." :after #("bring") :pattern "inspect the fold with ?thing")
 (Beat "open-sheet" "open-sheet" rafi.id
 "Rafi opens his actual sheet on the public table. A small round mark is visible inside. Kit's separate card also has a mark, but he has not compared them yet. Rafi keeps one hand on the sheet while Jules leaves the clip at its rest; the group can inspect the open sheet before anything holds it."
 "The inside mark is visible while Rafi holds the sheet open." :after #("inspect-fold") :pattern "open the practice sheet with ?thing" :reveal #(#(mark sheet)))
 (Beat "clip-sheet" "clip-sheet" jules.id
 "Jules asks Rafi where he is happy for the clip to touch. Rafi indicates a clear edge away from the mark. Jules moves the store's actual clip onto that edge and lets Rafi lift his hand slowly. The sheet stays open for this check, and the round mark is still visible. Kit has not yet compared it with his card."
 "The actual clip holds the actual sheet open without covering the mark." :after #("open-sheet") :pattern "clip the open sheet with ?thing" :reveal #(#(clip.id sheet)))
 (Beat "compare" "compare-marks" kit.id
 "Kit sets his comparison card beside the open sheet. He points to the mark on each: both are round. Rafi checks them from his side and agrees that the shapes match. Jules says the check shows those two shapes are alike; it does not say who drew either mark or make the separate card part of Rafi's sheet. The clip stays where it is."
 "Kit and Rafi compared the two round marks." :after #("clip-sheet") :pattern "compare the two marks with ?thing")
 (Beat "offer" "offer-plans" jules.id
 "Jules asks Rafi whether he wants the practice sheet left open for another look or folded into the waiting tray. The first keeps the store clip on the sheet for this supervised table practice. The second lets Jules return the clip to the staff rail and keeps the inside mark covered. Kit says he can keep his own card either way. Rafi asks for a moment to choose."
 "Jules offered an open sample or a folded sheet." :after #("compare") :pattern "ask ?thing about the sheet plans")
 (Beat "choose-open" "choose-open" rafi.id
 "Rafi chooses to leave his sheet open for another look. ‘Kit and I can point to the two marks again without holding the fold,’ he says. Jules agrees to keep the store clip at the public table for this supervised practice. The sheet and clip remain exactly where they were while Jules prepares the final check."
 "Rafi chose to keep the sheet open; no holder has changed yet." :after #("offer") :group "plan" :pattern "choose the open sheet with ?thing")
 (Beat "leave-open" "leave-open" jules.id
 "Jules checks that the clip is still on the clear edge and the open sheet remains on the public table. Rafi and Kit can each see the round marks on their separate pieces. Jules retains responsibility for the store clip; leaving it for this practice is not a gift, and he will return it to the staff rail after the group is done later."
 "The open sheet remains clipped at the public table." :after #("choose-open") :pattern "check the open sheet with ?thing")
 (Beat "finish-open" "finish-open" kit.id
 "Kit points to the round mark on his card and the round mark inside Rafi's open sheet. Both are still visible, and the clip remains on the clear edge. Rafi says he likes being able to look again without holding the paper down. Jules keeps the store clip under his supervision while the practice continues."
 "Both marks remain visible with the sheet held open." :after #("leave-open") :pattern "finish the open sheet with ?thing")
 (Beat "choose-close" "choose-close" rafi.id
 "Rafi chooses to fold the sheet for later. ‘We've seen the two shapes, and I want to keep mine in the tray now,’ he says. Kit agrees to keep his separate card. Jules says he will remove the clip and return it to the rail. For the moment the sheet is still open, the mark still visible, and the clip still holds the edge."
 "Rafi chose to fold the sheet; Jules has not moved it or the clip yet." :after #("offer") :group "plan" :pattern "choose the folded sheet with ?thing")
 (Beat "close-sheet" "close-sheet" jules.id
 "Jules removes the store's clip from the sheet and takes it back inside to the staff Ticket Rail. Rafi folds his sheet and sets it in the public waiting tray, with the round mark inside and covered. Kit keeps his comparison card on the table. Jules returns outside; the folded paper is Rafi's, and the rail clip remains the store's."
 "The sheet is folded in the tray and the clip is back at the staff rail." :after #("choose-close") :pattern "fold the sheet with ?thing" :reveal #(#(clip.id rail.id) #(sheet tray) #(mark fold)))
 (Beat "finish-close" "finish-close" kit.id
 "Kit can still see his own card, but the mark inside Rafi's folded sheet is covered. He remembers that the two shapes matched when both were visible. Rafi says he can open his sheet again later if he wants another comparison. Jules has returned the store clip to the staff rail and does not invite anyone into the staff room."
 "The folded sheet waits, and the store clip is back inside." :after #("close-sheet") :pattern "finish the folded sheet with ?thing")
 (Beat "detail-store" "detail-store" jules.id
 "Jules manages the staff Alder Boat Store and its staff Ticket Rail. The small spring clip belongs to the store and is normally kept at the rail. He may take or shift it; the visitor and the children cannot simply take it. Bringing it to a public table for a supervised check does not open the store to visitors or change who owns the clip."
 "Jules explained the staff boundary and clip ownership." :after #("bring") :pattern "ask ?thing about the staff rail")
 (Beat "detail-fold" "detail-fold" rafi.id
 "Rafi says the sheet wants to fold along the place where he closed it. He could hold it with his hands, but wanted one hand free to point. He agreed to let Jules clip a clear edge, away from the mark. The sheet is his; asking for help with its fold does not give the sheet or the store clip to someone else."
 "Rafi described his sheet and the clear edge." :after #("clip-sheet") :pattern "ask ?thing about the fold")
 (Beat "detail-compare" "detail-compare" kit.id
 "Kit remembers looking at his card and Rafi's sheet while the sheet was open. Both visible marks were round, so the shapes matched for this check. That does not prove the pieces have the same size or that somebody drew them for the same reason. If Rafi folds his sheet, Kit can remember the observation without saying he can still see the inside."
 "Kit described what the comparison showed." :after #("compare") :pattern "ask ?thing about comparing the marks")
 (Beat "detail-choice" "detail-choice" rafi.id
 "Rafi says keeping the sheet open lets him and Kit point to both marks again while Jules looks after the store clip. Folding it covers his inside mark and lets Jules put the clip back at its rail. Neither choice changes Kit's separate card. Rafi wanted to decide after seeing how the clip worked, rather than promise in advance that he would keep the sheet open."
 "Rafi compared the two plans." :after #("offer") :pattern "ask ?thing about choosing the sheet")
 (Beat "detail-clip" "detail-clip" jules.id
 "Jules says the spring clip was made available for this short check by the store. He moved it to the edge Rafi chose and checked that it did not cover the round mark. He remains responsible for it while it is outside, and can return it to the Ticket Rail himself. A visitor's permission to look at the practice table is not permission to carry away store equipment."
 "Jules described the supervised use of the clip." :after #("clip-sheet") :pattern "ask ?thing about the spring clip")
 (Beat "detail-card" "detail-card" kit.id
 "Kit says his comparison card is separate from Rafi's sheet. Its own round mark remains on the card when Rafi opens or closes his fold. Kit can compare both while the inside of the sheet is visible; afterward he can report what he saw without claiming a covered mark is still visible. He is happy for Rafi to choose what happens to the sheet."
 "Kit described his comparison card." :after #("compare") :pattern "ask ?thing about the comparison card")
 (Beat "detail-tray" "detail-tray" jules.id
 "Jules shows the open waiting tray on the public table. It can hold Rafi's folded sheet if he chooses to put it there. The tray is a place for this sheet, not an invitation to leave other people's papers or enter the staff store. If the sheet is open instead, the tray can remain empty while Rafi and Kit look at their marks."
 "Jules described the waiting tray." :after #("bring") :pattern "ask ?thing about the waiting tray")
 (Beat "detail-point" "detail-point" rafi.id
 "Rafi says he wanted a hand free to point when comparing the sheet with Kit's card. The clip does not draw or change a mark; it only holds an edge for the check. Jules asked before putting it there, and Rafi chose a clear place. Rafi can still decide when he wants his own sheet folded."
 "Rafi described his reason for using the clip." :after #("clip-sheet") :pattern "ask ?thing about pointing")
 (Beat "detail-outside" "detail-outside" kit.id
 "Kit likes that Jules brought the agreed objects to the public side of Wren Lane. He can help with the comparison without going into the staff store. Jules still manages the clip, while Rafi decides about the paper. Kit says seeing both objects on one table does not mean either belongs to him."
 "Kit described the public check." :after #("bring") :pattern "ask ?thing about the public table")
 (Beat "detail-result" "detail-result" jules.id
 "Jules says a successful short check is limited to the actual clip, the actual clear edge and the time they watched. It shows the sheet stayed open without the mark being covered during that comparison. It does not promise every folded sheet will behave the same way. The children checked the arrangement before deciding what to do next."
 "Jules described the limited clip check." :after #("compare") :pattern "ask ?thing about the clip check")
 ) :rooms [road.id store.id] :closed [store.id] :cast {jules.id road.id rafi.id road.id kit.id road.id}
 :props {rail.id store.id clip.id rail.id table None sheet None fold None mark None tray None rest None card None note None}
 :local {rail.id (Entity "feature" "the staff Ticket Rail" #("ticket rail" "rail") "The staff rail inside Alder Boat Store.") table (Entity "feature" "the public practice table" #("practice table" "table") "A table on Wren Lane for the supervised practice.") sheet (Entity "feature" "Rafi's practice sheet" #("practice sheet" "sheet") "Rafi's folded practice sheet.") fold (Entity "feature" "the closed fold" #("closed fold" "fold") "The covered inside of Rafi's folded sheet.") mark (Entity "feature" "the practice mark" #("practice mark" "mark") "A small round mark inside Rafi's sheet.") tray (Entity "feature" "the sheet waiting tray" #("waiting tray" "tray") "An open tray for the folded sheet.") rest (Entity "feature" "the public clip rest" #("clip rest" "rest") "A rest for the store clip during the check.") card (Entity "feature" "Kit's comparison card" #("comparison card" "card") "Kit's card has a small round mark.") note (Entity "feature" "the sheet note" #("sheet note") "A note about the sheet practice.")}
 :fixtures [rail.id clip.id table sheet fold mark tray rest card note] :open-holders {table "on" sheet "on" tray "in" rest "on"} :aliases {clip.id #("rail clip" "spring clip") jules.id #("jules") rafi.id #("rafi") kit.id #("kit")}
 :answers {"what is visible on the sheet" sheet-answer "what did rafi choose" plan-answer "what did kit compare" compare-answer "where is the rail clip" (fn [w] (at-item w clip.id)) "where is the practice sheet" (fn [w] (at-item w sheet))} :village v))
(defclass TicketFold [story-type]
 (defn here? [self id] (cond (and (= id mark) (= (.get self.positions mark) fold)) False (and (= id fold) (in "open-sheet" self.story) (not (in "close-sheet" self.story))) False True (.here? (super) id)))
 (defn description [self id] (cond (and (= id sheet) (in "close-sheet" self.story)) "Rafi's practice sheet is folded, with its mark covered." (and (= id sheet) (in "open-sheet" self.story)) "Rafi's practice sheet is open, with a round mark visible." True (.description (super) id))))
(setv story-type TicketFold)
(setv common #("ask jules about the folded sheet" "bring the rail clip with jules" "inspect the fold with rafi" "open the practice sheet with rafi" "clip the open sheet with jules" "compare the two marks with kit" "ask jules about the sheet plans"))
(setv walkthroughs {"finish-open" (+ common #("choose the open sheet with rafi" "check the open sheet with jules" "finish the open sheet with kit")) "finish-close" (+ common #("choose the folded sheet with rafi" "fold the sheet with jules" "finish the folded sheet with kit"))})
(setv optional-walkthroughs {"finish-open" (+ common #("ask jules about the staff rail" "ask rafi about the fold" "ask kit about comparing the marks" "ask rafi about choosing the sheet" "ask jules about the spring clip" "ask kit about the comparison card" "ask jules about the waiting tray" "ask rafi about pointing" "ask kit about the public table" "ask jules about the clip check" "choose the open sheet with rafi" "check the open sheet with jules" "finish the open sheet with kit"))})
(when (and (= __name__ "__main__") (in "--play" sys.argv)) (play-connected story-type))
