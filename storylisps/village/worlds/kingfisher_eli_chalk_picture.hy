"Eli chooses where to make a picture for Zora."
(import sys)
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item play-connected])
(setv v (Village) box (v.fact "eli-fay-chalk-box") eli (v.one box.id "owner") home (v.one box.id "kept-at") road (v.one home.id "street") zora (v.fact "zora-fay") vik (v.fact "vik-crow") stall (v.fact "dock-tea-stall") table "eli-chalk-picture-table" lid "eli-chalk-picture-lid" chalk "eli-chalk-picture-piece" board "eli-chalk-picture-board" card "eli-chalk-picture-card" tray "eli-chalk-picture-tray" card-mark "eli-chalk-card-mark" board-mark "eli-chalk-board-mark" note "eli-chalk-picture-note")
(assert (= (get home.fields "access") "family"))
(assert (= (get stall.fields "access") "public"))
(assert (= (box.one "owner") eli.id))
(assert (box.allowed? "shift" eli.id))
(assert (in eli.id (zora.targets "child")))
(assert (in vik.id (zora.targets "neighbor")))
(assert (stall.allowed? "manage" vik.id))
(setv entry-room road.id anchor-facts #("eli-fay-chalk-box" "eli-fay" "zora-fay" "vik-crow" "kingfisher-27-dock-end" "dock-end" "dock-tea-stall"))
(defn box-place [w] (at-item w box.id))
(defn decision [w] (cond (in "choose-card" w.story) "Eli chose the separate card so Zora can take the picture with her." (in "choose-board" w.story) "Eli chose the stall board so Zora can see the picture there." (in "plans" w.story) "Eli and Zora are choosing between the separate card and the stall board." True "Eli has not yet chosen a surface for the picture."))
(defn drawing [w] (cond (in "give-card" w.story) "Eli gave Zora the card with his circle." (in "draw-card" w.story) "Eli drew a small circle on the separate card; Zora has not yet taken it." (in "draw-board" w.story) "Eli drew a small circle on the stall board." (or (in "take-card-chalk" w.story) (in "take-board-chalk" w.story)) "Eli has taken a chalk piece from his open box; neither surface has been marked." (in "choose-card" w.story) "The card was chosen, but both surfaces are still blank and the chalk is in the box." (in "choose-board" w.story) "The board was chosen, but both surfaces are still blank and the chalk is in the box." True "Eli has not yet drawn the picture."))
(defn box-state [w] (cond (or (in "close-card-box" w.story) (in "close-board-box" w.story)) "Eli returned his chalk to the box and closed the lid." (or (in "return-card-chalk" w.story) (in "return-board-chalk" w.story)) "Eli returned the chalk; the box is open on the table." (or (in "take-card-chalk" w.story) (in "take-board-chalk" w.story)) "Eli has a chalk piece; the box is open on the table." (in "open-box" w.story) "Eli opened his chalk box; the chalk is inside." (in "set-out" w.story) "Eli's chalk box is closed on the table." True "Eli has his chalk box; it has not been set on the table."))
(setv story-type (connected-story "A Picture for Zora" road.id
 "Eli wants to make a small picture for Zora with chalk from his own box. At the public tea stall, Vik offers a board while Zora has a separate card. Eli can draw on the card for Zora to take, or leave the picture on the stall board for her to see there. He opens and closes his own chalk box."
 "Help Eli and Zora choose where the picture should be, then follow that choice from blank surface to finished drawing."
 {"card-end" #("picture-on-card" "Zora takes Eli's picture on the separate card.") "board-end" #("picture-on-board" "Eli's picture stays on Vik's stall board.")}
 #((Beat "ask-eli" "ask-eli" eli.id
 "On Dock End, Eli holds his own chalk box. 'I want to make a picture for Zora,' he says. 'I have not chosen where to put it.' Zora stands with him and says she would like to see what he makes. Their family home is private, and Eli has not lent the box."
 "Eli wants to make a picture for Zora." :pattern "ask ?thing about the chalk box")
 (Beat "ask-zora" "ask-zora" zora.id
 "Zora says she could take a small picture on a separate card, or come back to see one on a board. 'I don't need to take it to enjoy it,' she says. Eli says he wants to choose after looking at both places. Zora agrees not to open his chalk box for him."
 "Zora can take a card or look at a board." :after #("ask-eli") :pattern "ask ?thing about the picture")
 (Beat "ask-vik" "ask-vik" vik.id
 "Vik manages the public Dock Tea Stall. He offers a small board and a clear table inside for the visit. 'The board can stay here if you choose it,' he says. 'Leave the serving place clear.' Zora offers her separate blank card. Eli still holds his closed box."
 "Vik offered a public table and a board for Eli's choice." :after #("ask-zora") :pattern "ask ?thing about a drawing place")
 (Beat "visit" "visit" vik.id
 "Vik welcomes Eli, Zora and the visitor into the public stall. Eli carries his own chalk box; Zora brings the separate card. Vik takes the board to a clear table away from the serving place. The family home is not part of the visit."
 "The group went to the public tea stall." :after #("ask-vik") :reveal #(#(eli.id stall.id) #(zora.id stall.id) #(vik.id stall.id)) :pattern "visit the tea stall with ?thing")
 (Beat "set-out" "set-out" eli.id
 "Eli sets his closed chalk box on the table. The lid is on the box. Zora places her blank card beside it, and Vik sets down his clean board and a small tray. Both drawing surfaces are blank. Eli says the visitor may look at the box, but he has not offered it to take."
 "Eli set his closed box beside the two blank surfaces." :after #("visit") :reveal #(#(table stall.id) #(tray table) #(box.id table) #(lid box.id) #(chalk box.id) #(card table) #(board table)) :pattern "set out the drawing things with ?thing")
 (Beat "check-surfaces" "check-surfaces" zora.id
 "Zora points to the blank card and the clean board. The card is separate and can be carried; the board belongs to Vik's stall and can remain on its stand. Eli says either could show a small circle. No drawing has been made, and his chalk is still in the closed box."
 "Zora checked the blank card and clean board." :after #("set-out") :pattern "check the blank surfaces with ?thing")
 (Beat "open-box" "open-box" eli.id
 "Eli lifts the lid from his own chalk box and places it on the tray. A chalk piece inside is now visible. He leaves the piece in the open box while everyone checks the two surfaces. Opening the box does not choose a surface or make a mark."
 "Eli opened his box and exposed the chalk piece." :after #("check-surfaces") :reveal #(#(lid tray)) :pattern "open the chalk box with ?thing")
 (Beat "check-chalk" "check-chalk" eli.id
 "Eli points to the chalk in the open box. 'Mine,' he says. Vik asks before touching it, and Eli says he will draw himself. Zora agrees to wait for his surface choice. The chalk remains in the box; both card and board remain blank."
 "Eli kept control of the chalk before choosing a surface." :after #("open-box") :pattern "check the chalk piece with ?thing")
 (Beat "plans" "plans" vik.id
 "Vik compares the two places with Eli and Zora. On Zora's card, the picture can go with her when she leaves. On the stall board, it can stay here for Zora to see at the table. Eli wants to decide whether the picture travels or stays; Zora agrees to either. The box remains open, and no one has picked up the chalk."
 "Eli and Zora considered a card to carry or a board to leave." :after #("check-chalk") :pattern "discuss the picture places with ?thing")
 (Beat "choose-card" "choose-card" eli.id
 "Eli chooses Zora's separate card. 'You can take it with you,' he says. Zora agrees to accept it after he draws. The card and board are still blank, and the chalk is still in Eli's open box. Choosing the card has not yet made the picture."
 "Eli chose the card and Zora agreed to take it after the drawing." :after #("plans") :group "choice" :pattern "choose the separate card with ?thing")
 (Beat "choose-board" "choose-board" eli.id
 "Eli chooses Vik's board. 'It can stay here,' he says. Zora agrees to look at it at the stall, and Vik agrees to leave the board at the table for this visit. Both surfaces are still blank, and the chalk remains in Eli's open box."
 "Eli chose the board and Zora and Vik agreed." :after #("plans") :group "choice" :pattern "choose the stall board with ?thing")
 (Beat "take-card-chalk" "take-card-chalk" eli.id
 "Eli takes his chalk piece from the open box and holds it over Zora's card. The card and board are still blank. Zora waits for him to draw; she does not move his chalk or accept a finished picture yet."
 "Eli took the chalk for the chosen card." :after #("choose-card") :reveal #(#(chalk eli.id)) :pattern "lift the chalk for the card with ?thing")
 (Beat "draw-card" "draw-card" eli.id
 "Eli draws a small circle on Zora's separate card. He sets the card on the table where Zora can see it. The stall board remains clean. Eli still holds his chalk, and Zora has not yet taken the card."
 "Eli drew a circle on the separate card." :after #("take-card-chalk") :reveal #(#(card-mark card)) :pattern "draw the circle on the card with ?thing")
 (Beat "give-card" "give-card" eli.id
 "Eli offers the card to Zora. She accepts it and says she can take his picture with her. The board remains at the stall without a drawing. Eli still holds his chalk until he puts it back in his own box."
 "Zora accepted Eli's picture card." :after #("draw-card") :reveal #(#(card zora.id)) :pattern "give zora the picture card with ?thing")
 (Beat "take-board-chalk" "take-board-chalk" eli.id
 "Eli takes his chalk piece from the open box and holds it over Vik's board. The board and Zora's separate card are still blank. Vik waits for the drawing; taking the chalk has not yet changed either surface."
 "Eli took the chalk for the chosen board." :after #("choose-board") :reveal #(#(chalk eli.id)) :pattern "lift the chalk for the board with ?thing")
 (Beat "draw-board" "draw-board" eli.id
 "Eli draws a small circle on Vik's board. Zora looks at the board on the stall table, and Vik says it may stay there for the visit. Zora's separate card remains blank. Eli still holds his chalk until he puts it away."
 "Eli drew a circle on the stall board." :after #("take-board-chalk") :reveal #(#(board-mark board)) :pattern "draw the circle on the board with ?thing")
 (Beat "return-card-chalk" "return-card-chalk" eli.id
 "After giving Zora the card, Eli returns his chalk piece to his open box. The lid remains on the tray until he closes it. Zora holds her picture; the board is still clean."
 "Eli returned his chalk after the card drawing." :after #("give-card") :reveal #(#(chalk box.id)) :pattern "return the chalk after the card with ?thing")
 (Beat "return-board-chalk" "return-board-chalk" eli.id
 "After drawing on the board, Eli returns his chalk piece to his open box. The lid remains on the tray until he closes it. The board stays at the table with his circle; Zora's card is still blank."
 "Eli returned his chalk after the board drawing." :after #("draw-board") :reveal #(#(chalk box.id)) :pattern "return the chalk after the board with ?thing")
 (Beat "close-card-box" "close-card-box" eli.id
 "Eli places the lid back on his chalk box. The chalk piece is inside and no longer visible through the closed lid. Zora holds the picture card, and the stall board remains clean."
 "Eli closed his chalk box after the card drawing." :after #("return-card-chalk") :reveal #(#(lid box.id)) :pattern "close the box after the card with ?thing")
 (Beat "close-board-box" "close-board-box" eli.id
 "Eli places the lid back on his chalk box. The chalk piece is inside and no longer visible through the closed lid. His circle remains on the stall board, and Zora's card remains blank on the table."
 "Eli closed his chalk box after the board drawing." :after #("return-board-chalk") :reveal #(#(lid box.id)) :pattern "close the box after the board with ?thing")
 (Beat "card-end" "card-end" zora.id
 "Zora thanks Eli and holds the separate card with his circle. Vik checks the clean board and clear serving place. Eli's closed box stays on the table for him to take later; he has not lent it. The picture can travel with Zora because Eli chose the card."
 "Zora has Eli's picture card and the board is clean." :after #("close-card-box") :reveal #(#(note table)) :pattern "finish with the picture card with ?thing")
 (Beat "board-end" "board-end" zora.id
 "Zora thanks Eli and looks at his circle on the board at the stall. Vik agrees to keep that board at the table for this visit; the separate card remains blank. Eli's closed box stays on the table for him to take later. The picture stays here because Eli chose the board."
 "Eli's circle remains on the stall board and the card is blank." :after #("close-board-box") :reveal #(#(note table)) :pattern "finish with the picture board with ?thing")
 (Beat "detail-owner" "detail-owner" eli.id "Eli says the chalk box is his and he has not lent it. He can open it and use his chalk; the visitor may look when he shows it but may not take it." "Eli explained control of the chalk box." :after #("set-out") :pattern "ask ?thing who uses the box")
 (Beat "detail-card" "detail-card" zora.id "Zora says her separate card can carry a picture with her. It starts blank and belongs to her; she offered it to Eli for the picture if he chooses it." "Zora explained the separate card." :after #("set-out") :pattern "ask ?thing about the card")
 (Beat "detail-board" "detail-board" vik.id "Vik says the board is available at the public stall for this visit. If Eli uses it, Zora can look at the picture here. It does not belong to Eli, and the serving place must stay clear." "Vik explained the stall board." :after #("set-out") :pattern "ask ?thing about the board")
 (Beat "detail-choice" "detail-choice" eli.id "Eli says the card can travel with Zora, while the board can stay at the stall. He wants to choose before picking up the chalk." "Eli compared the two places." :after #("plans") :pattern "ask ?thing what the choice changes")
 (Beat "detail-chalk" "detail-chalk" eli.id "Eli says the chalk was inside his box when he opened it. He can take it out to draw and put it away afterward. Opening the box did not itself make a picture." "Eli explained his chalk." :after #("open-box") :pattern "ask ?thing about the chalk piece")
 (Beat "detail-table" "detail-table" vik.id "Vik says the public table is for this visit and the serving place stays clear. He offered the board, but Eli decides where to draw and Zora decides whether to accept the separate card." "Vik explained the shared space." :after #("plans") :pattern "ask ?thing about the table")
 ) :rooms [road.id stall.id home.id] :closed [home.id] :cast {eli.id road.id zora.id road.id vik.id road.id} :props {box.id eli.id table None lid None chalk None board None card None tray None card-mark None board-mark None note None}
 :local {table (Entity "feature" "the stall drawing table" #("table") "A clear table away from the serving place.") lid (Entity "feature" "the chalk box lid" #("box lid" "lid") "The lid of Eli's chalk box.") chalk (Entity "feature" "the chalk piece" #("chalk piece" "chalk") "One piece of Eli's chalk.") board (Entity "feature" "the stall drawing board" #("board" "drawing board") "Vik's board for the visit.") card (Entity "feature" "the separate picture card" #("card" "picture card") "Zora's separate card for the picture.") tray (Entity "feature" "the lid tray" #("tray") "A tray for the lid while the box is open.") card-mark (Entity "feature" "the card circle" #("card circle") "Eli's circle on Zora's card.") board-mark (Entity "feature" "the board circle" #("board circle") "Eli's circle on Vik's board.") note (Entity "feature" "the picture plan" #("picture plan") "A note of Eli's chosen picture place.")}
 :fixtures [box.id table lid chalk board card tray card-mark board-mark note] :open-holders {table "on" tray "on" box.id "in" card "on" board "on"} :holder-covers {box.id lid} :aliases {eli.id #("eli") zora.id #("zora") vik.id #("vik") box.id #("chalk box" "box")}
 :answers {"where is elis chalk box" box-place "what did eli choose" decision "what happened to the picture" drawing "what happened to the chalk box" box-state "where is the chalk piece" (fn [w] (at-item w chalk)) "where is the picture card" (fn [w] (at-item w card)) "where is the drawing board" (fn [w] (at-item w board))} :village v))
(defclass EliChalkPicture [story-type]
 (defn play-beat [self beat]
  (cond
   (= beat.id "detail-owner") (.play-beat (super) (beat._replace :reply (+ "Eli says the chalk box is his and he has not lent it. " (box-place self) " " (box-state self))))
   (= beat.id "detail-card") (.play-beat (super) (beat._replace :reply (+ "Zora says the separate card is hers. " (drawing self))))
   (= beat.id "detail-board") (.play-beat (super) (beat._replace :reply (+ "Vik says the board is for this visit. " (drawing self))))
   (= beat.id "detail-table") (.play-beat (super) (beat._replace :reply (+ "Vik says the public table is for this visit and the serving place stays clear. " (decision self) " " (drawing self))))
   (= beat.id "detail-choice") (.play-beat (super) (beat._replace :reply (+ (decision self) " " (drawing self))))
   (= beat.id "detail-chalk") (.play-beat (super) (beat._replace :reply (+ (box-state self) " " (drawing self))))
   True (.play-beat (super) beat)))
 (defn description [self item] (cond (= item box.id) (+ "Eli's own chalk box. " (box-state self) " " (box-place self)) (= item card) (if (in "draw-card" self.story) "Zora's separate card has Eli's small chalk circle." "Zora's separate card is blank.") (= item board) (if (in "draw-board" self.story) "Vik's stall board has Eli's small chalk circle." "Vik's stall board is clean.") (= item note) (+ (decision self) " " (drawing self)) True (.description (super) item))))
(setv story-type EliChalkPicture)
(setv walkthroughs {"card-end" #("ask eli about the chalk box" "ask zora about the picture" "ask vik about a drawing place" "visit the tea stall with vik" "go to dock tea stall" "set out the drawing things with eli" "check the blank surfaces with zora" "open the chalk box with eli" "check the chalk piece with eli" "discuss the picture places with vik" "choose the separate card with eli" "lift the chalk for the card with eli" "draw the circle on the card with eli" "give zora the picture card with eli" "return the chalk after the card with eli" "close the box after the card with eli" "finish with the picture card with zora") "board-end" #("ask eli about the chalk box" "ask zora about the picture" "ask vik about a drawing place" "visit the tea stall with vik" "go to dock tea stall" "set out the drawing things with eli" "check the blank surfaces with zora" "open the chalk box with eli" "check the chalk piece with eli" "discuss the picture places with vik" "choose the stall board with eli" "lift the chalk for the board with eli" "draw the circle on the board with eli" "return the chalk after the board with eli" "close the box after the board with eli" "finish with the picture board with zora")})
(when (and (= __name__ "__main__") (in "--play" sys.argv)) (play-connected story-type))
