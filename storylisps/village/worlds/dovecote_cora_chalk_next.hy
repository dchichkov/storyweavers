"Ivo sees Cora's line but asks why she stopped before making the next mark."
(import sys)
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story play-connected at-item])
(setv v (Village) cora (v.fact "cora-yu") anna (v.fact "anna-yu") ivo (v.fact "ivo-daw") box (v.fact "cora-yu-chalk-box") home (v.one cora.id "home") road (v.one home.id "street") spinney (v.fact "church-spinney") work "cora-chalk-work-place" board "cora-chalk-board" first "cora-chalk-first-place" turn "cora-chalk-turn-place" straight "cora-chalk-straight-place" cora-hand "cora-chalk-cora-hand" ivo-hand "cora-chalk-ivo-hand" piece "cora-chalk-piece" first-mark "cora-chalk-first-mark" turn-mark "cora-chalk-turn-mark" straight-mark "cora-chalk-straight-mark" point "cora-chalk-point" note-a "cora-chalk-loan-note" note-b "cora-chalk-point-note")
(assert (= 8 (get cora.fields "age")))
(assert (= anna.id (cora.one "parent")))
(assert (= cora.id (box.one "owner")))
(assert (= home.id (box.one "kept-at")))
(assert (= #(home.id "shelf") (v.initial-placement box.id)))
(assert (box.allowed? "take" cora.id))
(assert (box.allowed? "lend" cora.id))
(assert (not (box.allowed? "take" ivo.id)))
(assert (= "family" (get home.fields "access")))
(assert (in spinney.id (road.targets "joins")))
(defn line-answer [w]
 (cond (in "draw-turn" w.story) "Cora made the first short line; Ivo added a turn with the chalk she lent for that stroke." (in "draw-straight" w.story) "Cora made the first short line and then drew a straight line after Ivo pointed." (in "make-first" w.story) "Cora made one short line ending at the middle; no next mark has been made." True "Cora has not yet made the first line."))
(defn ivo-answer [w]
 (cond (in "tell-ivo" w.story) "Cora told Ivo she stopped the first line deliberately so they could decide the next move together; he did not see her make it." (in "arrive-ivo" w.story) "Ivo arrived after the first stroke. He sees its end but has not yet heard why Cora stopped." True "Ivo has not yet joined the work board."))
(defn chalk-answer [w]
 (cond (= (.get w.positions piece) box.id) "The separate chalk piece is in Cora's box on the work board." (= (.get w.positions piece) cora-hand) "Cora has the chalk piece at her hand." (= (.get w.positions piece) ivo-hand) "Ivo has the chalk piece for the one stroke Cora agreed to." True "Cora has not yet set out the chalk piece."))
(defn plan-answer [w]
 (cond (in "finish-turn" w.story) "Ivo made the turn during a one-stroke loan and returned the chalk to Cora's box." (in "finish-straight" w.story) "Ivo pointed to the straight place and Cora drew the next line with her own chalk." (in "return-piece" w.story) "Ivo's turn is on the board and the chalk is back in Cora's box; the final note remains." (in "return-own" w.story) "Cora drew the straight line and returned the chalk to her box; the final note remains." (in "draw-straight" w.story) "Cora drew the straight line; the chalk is still at her hand." (in "draw-turn" w.story) "Ivo drew the turn; the chalk has not yet been returned." (in "lend-piece" w.story) "Cora lent Ivo the chalk for one turn stroke; he has not yet drawn." (in "point-straight" w.story) "Ivo pointed to the straight place; Cora has not yet drawn there." (in "choose-loan" w.story) "Cora agreed to a one-stroke loan; the chalk is still in her box." (in "choose-point" w.story) "Cora chose to keep her chalk while Ivo points; neither action has happened yet." True "Cora has not chosen who will make the next mark."))
(setv base (connected-story "Why Cora Stopped" road.id
 "Cora brings her own chalk box to a small work board on Pear Tree Row. Ivo is on Church Spinney while she begins. When he arrives he can see the line, but Cora must tell him why she stopped before he can know her reason. The children then choose who makes the next mark."
 "Make the first line, let Ivo ask what he missed, and carry out Cora's agreed next-stroke plan."
 {"finish-turn" #("finish-turn" "Ivo makes one turn with Cora's loaned chalk and returns it.") "finish-straight" #("finish-straight" "Ivo points and Cora draws the straight line herself.")}
 #(
 (Beat "ask-cora" "ask-cora" cora.id
 "Cora, who is eight, lives with her mother Anna at 25 Pear Tree Row. She owns a small chalk box normally kept at home. ‘I'd like to start a line and let Ivo help decide what comes next,’ she says. Ivo is on Church Spinney, so Cora and Anna can set up before he arrives. Cora will bring her own box outside."
 "Cora plans a first line before Ivo joins her." :pattern "ask ?thing about the chalk")
 (Beat "ask-anna" "ask-anna" anna.id
 "Anna says the family home is private and the group can work on a small board outside instead. She offers a work place at the side of Pear Tree Row, leaving the public way open. ‘Cora decides whether to lend her own chalk,’ she says. Cora agrees to show Anna the first line without deciding Ivo's next move for him."
 "Anna offers an outside work place and leaves Cora's chalk choice to her." :after #("ask-cora") :pattern "ask ?thing about the work place")
 (Beat "prepare" "prepare" cora.id
 "Cora brings her actual chalk box from the family home to the outside work board. She opens it enough to show one separate chalk piece. The box rests on the board, which is on the side work place; the public way remains clear. Ivo is still on Church Spinney, and the board has no first line yet."
 "Cora's own chalk box and one piece are set out on the board." :after #("ask-anna") :pattern "set out the chalk board with ?thing" :reveal #(#(work road.id) #(board work) #(first board) #(turn board) #(straight board) #(cora-hand board) #(ivo-hand board) #(box.id board) #(piece box.id)))
 (Beat "inspect-box" "inspect-box" anna.id
 "Anna points to Cora's actual brown chalk box. Cora may take, shift or lend her own box, but Ivo cannot simply take it. The single chalk piece for this game is inside the box. ‘We can ask about a stroke without taking the box,’ Anna says. Cora agrees and keeps the work board at the side."
 "Cora owns the box and the separate chalk is still inside it." :after #("prepare") :pattern "inspect the chalk box with ?thing")
 (Beat "check-board" "check-board" cora.id
 "Cora shows three places on the board: a first place ending in the middle, a place for a turn and a place for a straight line. None has a chalk mark yet. She says the first stroke will not itself tell a later visitor why she stopped. Anna agrees to listen when Cora explains, and Ivo remains away."
 "The board has three places and no chalk marks yet." :after #("inspect-box") :pattern "check the board places with ?thing")
 (Beat "take-piece" "take-piece" cora.id
 "Cora takes the separate chalk piece from her box into her own hand. She has not offered it to the visitor or to Ivo. Anna can see the empty piece place in the box and the still-blank board. Cora asks Anna to watch the first stroke so that someone present can later distinguish it from a guess."
 "Cora holds her own chalk piece before making the first stroke." :after #("check-board") :pattern "lift the chalk for the first line with ?thing" :reveal #(#(piece cora-hand)))
 (Beat "make-first" "make-first" cora.id
 "Cora draws a short chalk line from the first place to the middle and stops. The actual first mark stays on the board; the turn and straight places remain unmarked. Anna watches her draw it. Ivo is still on Church Spinney and did not see the stroke. Cora keeps the chalk in her hand so the group can inspect the first line before it is put away."
 "Cora made one short line while Ivo was away." :after #("take-piece") :pattern "draw the first chalk line with ?thing" :reveal #(#(first-mark first)))
 (Beat "tell-anna" "tell-anna" cora.id
 "Cora tells Anna, ‘I stopped here on purpose so Ivo and I can decide the next move together.’ Anna repeats the words and Cora agrees. A line ending at the middle is what Anna can see; the reason for stopping is what Cora has just said. Ivo has not heard that explanation because he is still away."
 "Cora told Anna why she deliberately stopped the first line." :after #("make-first") :pattern "tell anna why the line stopped with ?thing")
 (Beat "return-first" "return-first" cora.id
 "Cora puts the chalk piece back inside her own box on the board. The first line stays where she drew it. Anna says Cora can decide who may use the chalk; Cora says she will choose what to lend after Ivo arrives. Neither next place has a mark yet."
 "The chalk is back in Cora's box and only the first line is on the board." :after #("tell-anna") :pattern "return the first chalk piece with ?thing" :reveal #(#(piece box.id)))
 (Beat "arrive-ivo" "arrive-ivo" anna.id
 "Anna calls Ivo over from Church Spinney. He comes to the work board after Cora has drawn and returned her chalk. He can see the short line and its end, but he did not watch Cora draw it or hear her explanation. Cora welcomes him and waits for his question."
 "Ivo arrived after the first stroke and can see the end of the first line." :after #("return-first") :pattern "call ivo to the board with ?thing" :reveal #(#(ivo.id road.id)))
 (Beat "ask-before" "ask-before" ivo.id
 "You ask Ivo why Cora stopped her line. ‘I can see it ends here, but I wasn't here and she hasn't told me why,’ he says. ‘Maybe it is finished, or maybe she wants to decide something else. I can't tell from looking.’ Cora says she can explain what she intended."
 "Ivo says he can see the end of the first line but does not know Cora's reason." :after #("arrive-ivo") :pattern "ask ?thing why cora stopped first")
 (Beat "tell-ivo" "tell-ivo" cora.id
 "Cora tells Ivo, ‘I stopped on purpose so we could decide the next move together.’ Anna confirms she heard the same explanation when Cora made the first line. Ivo listens and points to the end of the first line; he still did not witness the earlier stroke himself. The chalk stays inside Cora's box during the report."
 "Cora reports her reason to Ivo after he says he did not know." :after #("ask-before") :pattern "tell ivo why the line stopped with ?thing")
 (Beat "ask-after" "ask-after" ivo.id
 "You ask Ivo again why Cora stopped. ‘Cora told me she stopped on purpose so we could choose what comes next,’ he says. ‘I saw the line when I arrived, not when she drew it.’ Cora agrees that is what she told him. No next mark has been made during the explanation."
 "Ivo names Cora as the source of the reason for stopping." :after #("tell-ivo") :pattern "ask ?thing why cora stopped now")
 (Beat "offer-plans" "offer-plans" ivo.id
 "Ivo suggests two next moves. With Cora's permission, he could use her chalk for one turn from the end of the first line and return it to the box. Or he could point to the straight place while Cora keeps her chalk and draws the next line herself. ‘I don't need to take the box to help,’ he says. Cora asks to choose after looking at both."
 "Ivo offers a one-stroke turn or a point for Cora's straight stroke." :after #("ask-after") :pattern "ask ?thing about the next moves")
 (Beat "check-places" "check-places" anna.id
 "Anna points to the actual turn and straight places, both still unmarked. The first line ends before them, and the chalk piece remains inside Cora's box. Cora traces the possible routes in the air without touching the board. Ivo agrees that pointing is not the same as making a chalk mark."
 "The two next places are unmarked and the chalk remains in the box." :after #("offer-plans") :pattern "check the next places with ?thing")
 (Beat "discuss" "discuss" cora.id
 "Cora says she could lend Ivo the single piece for one turn stroke, with the piece returned immediately afterward. Or she can keep it while Ivo points, then draw a straight line herself. Ivo agrees to return it if she chooses the loan, and says he is also happy to point without taking it. Anna waits for Cora's answer."
 "Cora will choose whether Ivo draws one turn or points for her stroke." :after #("check-places") :pattern "discuss the next stroke with ?thing")
 (Beat "choose-loan" "choose-loan" cora.id
 "Cora chooses the turn. ‘Ivo may use this piece for one turn stroke, then please put it back in my box,’ she says. Ivo accepts that limit. The chalk is still in the box, and neither next mark is there until Cora hands it over and Ivo draws."
 "Cora agrees to a one-stroke loan; the chalk remains in the box for now." :after #("discuss") :group "choice" :pattern "allow ivo one turn stroke with ?thing")
 (Beat "lend-piece" "lend-piece" cora.id
 "Cora lifts the separate chalk piece from her box and lends it to Ivo for the agreed single stroke. The box stays on the board and remains Cora's. Ivo holds the piece above the turn place without touching the board yet. Anna can inspect the actual chalk and the still-unmarked turn before he moves."
 "Ivo has the loaned chalk for one stroke; the turn is still unmarked." :after #("choose-loan") :pattern "lend the chalk for one stroke with ?thing" :reveal #(#(piece ivo-hand)))
 (Beat "draw-turn" "draw-turn" ivo.id
 "Ivo uses the loaned chalk to add a turn from the first line. The actual turn mark is now on the turn place; the straight place remains unmarked. Cora looks and says this is the one stroke she offered. Ivo keeps the chalk for a moment so the group can inspect the mark before he returns it."
 "Ivo added the turn and still holds the borrowed chalk." :after #("lend-piece") :pattern "draw the turn with ?thing" :reveal #(#(turn-mark turn)))
 (Beat "return-piece" "return-piece" ivo.id
 "Ivo puts the same chalk piece back inside Cora's box as agreed. The first line and his turn remain on the board; the straight place remains empty. Cora checks the box and thanks him for returning it. The piece was loaned for one stroke, not given away."
 "The same chalk is back in Cora's box after Ivo's turn." :after #("draw-turn") :pattern "return the loaned chalk with ?thing" :reveal #(#(piece box.id)))
 (Beat "finish-turn" "finish-turn" anna.id
 "Anna writes IVO DREW ONE TURN; CHALK RETURNED on a small note beside the board. Cora checks the first line and Ivo's turn and agrees. Ivo says he learned why Cora stopped because she told him, not because he saw her earlier stroke. Cora's box and returned chalk remain on the board."
 "The turn and one-stroke loan are recorded." :after #("return-piece") :pattern "finish the turn drawing with ?thing" :reveal #(#(note-a work)))
 (Beat "choose-point" "choose-point" cora.id
 "Cora chooses to keep the chalk and draw the straight line herself. Ivo agrees to point at the place without taking her chalk or box. The piece is still in the box and no next mark has been made. Anna says pointing first will leave Cora free to check where he means."
 "Cora keeps the chalk and asks Ivo to point." :after #("discuss") :group "choice" :pattern "choose a point for the straight line with ?thing")
 (Beat "point-straight" "point-straight" ivo.id
 "Ivo points to the straight place just beyond the end of the first line. Anna sets a small point marker there so Cora can inspect the place he pointed to. It is not a chalk mark. Cora's chalk remains in her box; she has not yet drawn the next line."
 "Ivo pointed to the straight place without making a chalk mark." :after #("choose-point") :pattern "point to the straight place with ?thing" :reveal #(#(point straight)))
 (Beat "draw-straight" "draw-straight" cora.id
 "Cora takes the chalk piece from her box into her own hand and draws a straight line at the place Ivo pointed to. The actual straight mark appears there; the turn place remains unmarked. Ivo checks that she drew at the place he meant. Cora keeps the chalk in her hand while the group checks the result."
 "Cora drew the straight line at the place Ivo pointed to." :after #("point-straight") :pattern "draw the straight line with ?thing" :reveal #(#(piece cora-hand) #(straight-mark straight)))
 (Beat "return-own" "return-own" cora.id
 "Cora puts her own chalk piece back in her box. The first line and her straight line stay on the board; the turn place remains empty. Ivo's point marker stays beside the straight mark, showing the place he selected, not a second chalk stroke. The box remains Cora's throughout."
 "Cora returned her own chalk after drawing the straight line." :after #("draw-straight") :pattern "return coras chalk with ?thing" :reveal #(#(piece box.id)))
 (Beat "finish-straight" "finish-straight" anna.id
 "Anna writes IVO POINTED; CORA DREW THE STRAIGHT LINE on a note beside the board. Cora and Ivo agree it describes their actual roles. The first line and the straight line remain on the board, and the chalk is back in Cora's box. Ivo knows why Cora stopped because she told him after he arrived."
 "The point and Cora's straight stroke are recorded separately." :after #("return-own") :pattern "finish the straight drawing with ?thing" :reveal #(#(note-b work)))
 (Beat "ask-owner-late" "ask-owner-late" cora.id
 "Cora says the brown chalk box is hers and is normally kept at her family home. She brought it out herself, and she may take, shift or lend it. She has not offered the box to the visitor to take. A loan of one chalk piece for one stroke would not give away the box or the rest of her chalk."
 "Cora describes ownership and the difference between box and piece." :after #("discuss") :pattern "ask ?thing about chalk ownership")
 (Beat "ask-first-late" "ask-first-late" anna.id
 "Anna recalls watching Cora draw the first short line while Ivo was away. Cora told her she stopped deliberately so the children could decide the next move together. Anna heard that explanation before Ivo arrived; she did not assume he heard it too. Cora told Ivo separately after he asked."
 "Anna recalls her own view and Cora's separate report to Ivo." :after #("discuss") :pattern "ask ?thing about the first stroke")
 (Beat "ask-ivo-late" "ask-ivo-late" ivo.id
 "Ivo recalls that when he arrived he could see where the first line ended, but did not know why Cora stopped. Cora then told him her reason. ‘Seeing a mark and knowing what the person intended are different,’ he says. He does not claim to have watched the earlier stroke."
 "Ivo recalls what he saw and what Cora later told him." :after #("discuss") :pattern "ask ?thing about his first answer")
 ) :rooms [road.id spinney.id home.id] :closed [home.id] :cast {cora.id road.id anna.id road.id ivo.id spinney.id}
 :props {box.id home.id work None board None first None turn None straight None cora-hand None ivo-hand None piece None first-mark None turn-mark None straight-mark None point None note-a None note-b None}
 :local {work (Entity "feature" "side chalk work place" #("work place") "A work place beside Pear Tree Row, away from the public way.") board (Entity "feature" "chalk work board" #("board" "work board") "Cora's work board has a first place and two next places.") first (Entity "feature" "first line place" #("first place") "The place for Cora's first short line.") turn (Entity "feature" "turn line place" #("turn place") "The place where a turn may be drawn.") straight (Entity "feature" "straight line place" #("straight place") "The place where a straight line may be drawn.") cora-hand (Entity "feature" "Cora's chalk hand" #("cora hand") "The place where Cora holds the piece she owns.") ivo-hand (Entity "feature" "Ivo's chalk hand" #("ivo hand") "The place where Ivo can hold a piece Cora lends.") piece (Entity "item" "Cora's chalk piece" #("chalk piece" "chalk") "The separate chalk piece from Cora's box.") first-mark (Entity "item" "first chalk line" #("first line") "Cora's short chalk line ends at the middle.") turn-mark (Entity "item" "turn chalk line" #("turn line") "Ivo's one turn from the end of the first line.") straight-mark (Entity "item" "straight chalk line" #("straight line") "Cora's straight line from the end of the first line.") point (Entity "item" "straight place pointer" #("point marker" "pointer") "A marker at the place Ivo pointed to; it is not a chalk line.") note-a (Entity "item" "one stroke loan note" #("loan note") "IVO DREW ONE TURN; CHALK RETURNED.") note-b (Entity "item" "point and stroke note" #("point note") "IVO POINTED; CORA DREW THE STRAIGHT LINE.")}
 :fixtures [box.id work board first turn straight cora-hand ivo-hand piece first-mark turn-mark straight-mark point note-a note-b] :open-holders {work "on" board "on" first "on" turn "on" straight "on" cora-hand "on" ivo-hand "on" box.id "in"} :aliases {cora.id #("cora") anna.id #("anna") ivo.id #("ivo") box.id #("chalk box")} :answers {"line" line-answer "ivo" ivo-answer "chalk" chalk-answer "plan" plan-answer "where is the chalk box" (fn [w] (at-item w box.id))} :village v))
(setv story-type base entry-room road.id anchor-facts #("cora-yu-chalk-box" "cora-yu" "anna-yu" "ivo-daw" "dovecote-25-pear-tree-row" "pear-tree-row" "church-spinney"))
(setv common #("ask cora about the chalk" "ask anna about the work place" "set out the chalk board with cora" "inspect the chalk box with anna" "check the board places with cora" "lift the chalk for the first line with cora" "draw the first chalk line with cora" "tell anna why the line stopped with cora" "return the first chalk piece with cora" "call ivo to the board with anna" "ask ivo why cora stopped first" "tell ivo why the line stopped with cora" "ask ivo why cora stopped now" "ask ivo about the next moves" "check the next places with anna" "discuss the next stroke with cora"))
(setv walkthroughs {"finish-turn" (+ common #("allow ivo one turn stroke with cora" "lend the chalk for one stroke with cora" "draw the turn with ivo" "return the loaned chalk with ivo" "finish the turn drawing with anna")) "finish-straight" (+ common #("choose a point for the straight line with cora" "point to the straight place with ivo" "draw the straight line with cora" "return coras chalk with cora" "finish the straight drawing with anna"))})
(setv optional-walkthroughs {"finish-turn" (+ common #("ask cora about chalk ownership" "ask anna about the first stroke" "ask ivo about his first answer" "allow ivo one turn stroke with cora" "lend the chalk for one stroke with cora" "draw the turn with ivo" "return the loaned chalk with ivo" "finish the turn drawing with anna"))})
(when (and (= __name__ "__main__") (in "--play" sys.argv)) (play-connected story-type))
