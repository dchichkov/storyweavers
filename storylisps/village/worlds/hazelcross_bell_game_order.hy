"A cafe game makes the order of a bell and a move visible."
(import sys)
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item play-connected])
(setv v (Village) cafe (v.fact "cross-piece-cafe") chair (v.fact "cross-piece-cafe-window-chair") bell (v.fact "cross-piece-cafe-window-chair-desk-bell") deniz (v.fact "deniz-lowe") oded (v.fact "oded-lowe") hana (v.fact "hana-kish") street (v.one cafe.id "street") table "bell-game-table" start "bell-game-start" finish "bell-game-finish" token "bell-game-token" paper "bell-game-paper" before "bell-game-before-mark" after "bell-game-after-mark" pen "bell-game-pen")
(assert (= (get cafe.fields "access") "public"))
(assert (= (get chair.fields "access") "public"))
(assert (= (chair.one "building") cafe.id))
(assert (= (bell.one "owner") cafe.id))
(assert (bell.allowed? "shift" deniz.id))
(assert (cafe.allowed? "manage" deniz.id))
(assert (in deniz.id (oded.targets "parent")))
(setv entry-room street.id anchor-facts #("cross-piece-cafe-window-chair-desk-bell" "cross-piece-cafe-window-chair" "cross-piece-cafe" "deniz-lowe" "oded-lowe" "hana-kish" "cross-piece"))
(defn permission [w] (if (in "permission" w.story) "Deniz agreed to one game ring at the table and will move the cafe bell themselves." "Deniz has not yet agreed to a game ring or moved the cafe bell."))
(defn order [w] (cond (in "record-before" w.story) "Hana marked that the bell came before the move." (in "record-after" w.story) "Hana marked that the move came before the bell." (in "move-after-ring" w.story) "Oded rang, then moved the token; Hana has not marked the order yet." (in "ring-after-move" w.story) "Oded moved the token, then rang; Hana has not marked the order yet." (in "ring-first" w.story) "Oded rang first; the token has not made its game move yet." (in "move-first" w.story) "Oded moved first; he has not made the game ring yet." True "The game turn has not yet begun."))
(defn choice [w] (cond (in "choose-before" w.story) "Oded chose to ring before the move." (in "choose-after" w.story) "Oded chose to move before ringing." True "Oded has not yet chosen the order."))
(defn bell-place [w] (at-item w bell.id))
(setv story-type (connected-story "A Turn at the Bell" street.id
 "At Cross Piece Cafe Oded is making a game about the order in which two things happen. Hana wants to write only what she has actually seen. Deniz owns the cafe's time and manages its bell, so they must agree before anyone uses it for a game. The same token and one ring can make two different turns."
 "Agree a game turn, carry it out, and let Hana mark the order she saw."
 {"before-end" #("bell-first" "The bell came before the move, and the game is ready for another turn.") "after-end" #("move-first" "The move came before the bell, and Deniz puts the bell back by the chair.")}
 #((Beat "ask-game" "ask-game" oded.id
 "Oded draws two places on a scrap of paper. ‘I can move a token from one to the other. Hana says that if we add the bell, we can play a game about which happened first.’ Hana nods. ‘I must watch the turn, not guess from where the token ends.’ Deniz is at the cafe door. Oded asks if there is room for a short game."
 "Oded proposed a game about the order of a move and a ring." :pattern "ask ?thing about the order game")
 (Beat "ask-hana" "ask-hana" hana.id
 "Hana says, ‘If I only arrive after both things, I cannot tell which came first. I will stay where I can see Oded and hear the bell.’ Oded asks whether he can change the order. ‘Yes,’ she says, ‘but tell us your choice before we begin. I shall mark what I see after the turn, not before it.’"
 "Hana will witness the whole turn before marking its order." :after #("ask-game") :pattern "ask ?thing about watching")
 (Beat "permission" "ask-permission" deniz.id
 "Deniz says the cafe owns the desk bell and they may shift it. ‘I can put it on the game table for one ring. Please keep the path clear and don't take it out of the cafe.’ Oded agrees. Hana offers to wait until the table is ready. ‘One ring is part of this game,’ Deniz adds. ‘It does not call me to the chair or promise another turn.’"
 "Deniz permitted one game ring and will place the cafe bell." :after #("ask-hana") :pattern "ask ?thing to use the bell")
 (Beat "enter" "enter-game" deniz.id
 "Deniz invites the group to the public window chair. They bring the bell to a table by the chair, set a small game paper alongside it, and place Oded's token at the start. Hana can see both places and the bell without standing in the path. ‘I'll put it back if we stop,’ Deniz says. ‘For now, try the move without a ring.’"
 "Deniz placed the bell and the group went to the window chair." :after #("permission") :reveal #(#(deniz.id chair.id) #(oded.id chair.id) #(hana.id chair.id) #(bell.id table) #(table chair.id) #(paper table) #(start paper) #(finish paper) #(token start) #(pen table)) :pattern "set up the game with ?thing")
 (Beat "practice" "practice" oded.id
 "Oded slides his token from the start place to the far place. Hana watches his hand and says, ‘That is the move. We have not rung the bell yet.’ Oded slides it back to the start himself. Deniz asks him to keep the token on the paper so it cannot roll into the path. Now everyone knows what the move will be."
 "Oded practiced the move and returned the token." :after #("enter") :pattern "practice the move with ?thing")
 (Beat "discuss" "discuss" hana.id
 "Hana puts a pencil beside the paper. ‘I can put a mark near the start for bell first, or near the far place for move first. I won't put either mark down until I have seen the whole turn.’ Oded asks if either order wins. ‘No,’ she says. ‘The test is whether my mark tells our turn truthfully.’ Deniz says the one ring they agreed is enough for either order."
 "Hana explained how the two marks will record the witnessed order." :after #("practice") :pattern "discuss the marks with ?thing")
 (Beat "choose-before" "choose-before" oded.id
 "Oded wants to ring first. ‘Then you can hear that the move is still to come.’ Hana puts her hand by the pencil but does not write. The token remains at the start, and nobody has rung yet. Deniz agrees to watch this one turn from beside the table."
 "Oded chose bell first; the turn is still waiting." :after #("discuss") :group "order" :pattern "choose bell first with ?thing")
 (Beat "ring-first" "ring-first" bell.id
 "With Deniz beside him, Oded presses the cafe bell once. Its clear ring ends. He keeps the token at the start while Hana points to it. ‘I heard the bell and I can see that the move is still waiting,’ she says. Deniz reminds him that the agreement was for this one ring."
 "Oded rang once before moving the token." :after #("choose-before") :pattern "ring the bell first on ?thing")
 (Beat "move-after-ring" "move-after" oded.id
 "Oded slides the token to the far place. ‘Bell, then move,’ says Hana, following his hand. The bell stays on the table; Oded does not move it. Hana has witnessed both actions but her pencil is still on the table. She asks if she may mark the order now."
 "Oded moved after the bell; Hana has not yet made the mark." :after #("ring-first") :reveal #(#(token finish)) :pattern "move after the bell with ?thing")
 (Beat "record-before" "record-before" hana.id
 "Oded agrees. Hana draws a small bell mark near the start place, then points to the token at the far place. ‘I heard the ring before I saw it move. This mark records that turn, not a rule for every turn.’ Deniz reads it and asks whether they want the game to remain ready."
 "Hana marked the bell-first turn she witnessed." :after #("move-after-ring") :reveal #(#(before start)) :pattern "mark bell first with ?thing")
 (Beat "before-end" "before-end" deniz.id
 "Oded wants to show the bell-first turn to another player later. Deniz agrees to leave the cafe bell on the game table for now, and returns the token to the start so the next player can see where to begin. Hana leaves her mark on the paper. ‘Ask me before you ring again,’ Deniz says. Oded agrees; permission for one turn did not silently become permission for another."
 "The marked game remains ready, with the bell on the table." :after #("record-before") :reveal #(#(token start)) :pattern "leave the game ready with ?thing")
 (Beat "choose-after" "choose-after" oded.id
 "Oded wants to move first. ‘The bell can tell us the move is done.’ Hana puts her hand by the pencil but does not write. The token remains at the start and nobody has rung yet. Deniz agrees to watch this one turn from beside the table."
 "Oded chose move first; the turn is still waiting." :after #("discuss") :group "order" :pattern "choose move first with ?thing")
 (Beat "move-first" "move-first" oded.id
 "Oded slides his token to the far place. Hana sees his hand stop and points to the bell. ‘The move has happened, and the ring is still waiting.’ Deniz confirms that Oded may make the one agreed ring. Hana has not yet made a mark."
 "Oded moved before ringing the bell." :after #("choose-after") :reveal #(#(token finish)) :pattern "move before the bell with ?thing")
 (Beat "ring-after-move" "ring-after" bell.id
 "Oded presses the cafe bell once. Its clear ring follows the movement Hana saw. ‘Move, then bell,’ she says. The token remains at the far place and the bell remains on the table. Hana asks if she may mark the order rather than rely on everyone remembering it."
 "Oded rang once after the move; Hana has not yet made the mark." :after #("move-first") :pattern "ring after the move on ?thing")
 (Beat "record-after" "record-after" hana.id
 "Oded agrees. Hana draws a small bell mark near the far place and points back toward the start. ‘I saw the move before I heard the bell. This is our record of one turn.’ Deniz reads her mark. Oded says he would rather end the game here than ask someone else to repeat it."
 "Hana marked the move-first turn she witnessed." :after #("ring-after-move") :reveal #(#(after finish)) :pattern "mark move first with ?thing")
 (Beat "after-end" "after-end" deniz.id
 "Deniz returns the cafe bell to the window chair. Oded leaves the token at the far place beside Hana's mark, so they can talk about the turn they just made. ‘We would ask again before getting the bell out for another game,’ he says. Hana agrees; the mark records what happened, not permission for a new ring."
 "Deniz put the bell back; the token and mark show the completed turn." :after #("record-after") :reveal #(#(bell.id chair.id)) :pattern "put the bell back with ?thing")
 (Beat "ask-repeat" "ask-repeat" hana.id
 "Hana says a mark from an earlier turn should stay with that turn. ‘If a new player tries the other order, I can use a fresh bit of paper. I should not cross out what I saw just because the next turn differs.’ Oded asks if she will always be the one to write. ‘Only while I agree to watch,’ she replies. ‘Someone else may watch, but they must be there for both parts.’ Deniz likes that nobody is being asked to guess about an action they missed."
 "Hana explained how a later turn could have its own record." :after #("discuss") :pattern "ask ?thing about a later turn")
 (Beat "ask-table" "ask-table" deniz.id
 "Deniz shows Oded the space between the game table and the way through the cafe. A person can pass without moving the table, and the paper can lie flat without covering the bell. ‘If the room gets busy, we may need to stop and clear this space,’ they say. Oded asks what happens to the mark then. Hana offers to keep the game paper for him; the cafe bell would still go back to its chair. Deniz agrees that the paper and the bell have different owners."
 "Deniz explained the clear path and who would put away the two things." :after #("enter") :pattern "ask ?thing about the game table")
 (Beat "ask-owner" "ask-owner" deniz.id "Deniz says the bell belongs to the cafe. They can shift it, and a visitor cannot take it away. A ring for the game needs their agreement." "Deniz explained who controls the bell." :after #("enter") :pattern "ask ?thing who controls the bell")
 (Beat "ask-watch" "ask-watch" hana.id "Hana says she watches the token and listens for the bell. A token at the far place by itself cannot tell her whether the ring came first." "Hana explained what she needs to observe." :after #("enter") :pattern "ask ?thing what the far place shows")
 (Beat "ask-again" "ask-again" oded.id "Oded says he will ask Deniz before another ring. A mark can help describe this turn; it cannot give permission for the next one." "Oded explained the limit of the agreement." :after #("discuss") :pattern "ask ?thing about another ring")
 ) :rooms [street.id cafe.id chair.id] :cast {deniz.id street.id oded.id street.id hana.id street.id} :props {bell.id chair.id table None start None finish None token None paper None before None after None pen None}
 :local {table (Entity "feature" "the game table" #("table") "A table beside the window chair, clear of the path.") paper (Entity "feature" "the game paper" #("paper") "The paper has a start place and a far place for the token.") start (Entity "feature" "the start place" #("start place") "The place where the token starts.") finish (Entity "feature" "the far place" #("far place") "The place where the token goes during its move.") token (Entity "feature" "Oded's game token" #("token") "Oded's token can slide between the two places.") before (Entity "feature" "the bell first mark" #("bell first mark") "Hana's mark records that she heard the bell before the move.") after (Entity "feature" "the move first mark" #("move first mark") "Hana's mark records that she saw the move before the bell.") pen (Entity "feature" "the pencil" #("pencil") "Hana's pencil is ready to make a mark after the turn.")}
 :fixtures [bell.id table paper start finish token before after pen] :open-holders {table "on" paper "on" start "on" finish "on"} :aliases {deniz.id #("deniz") oded.id #("oded") hana.id #("hana") bell.id #("bell")}
 :answers {"where is the cafe bell" bell-place "what did deniz agree" permission "what did oded choose" choice "what happened in the turn" order "where is the game token" (fn [w] (at-item w token))} :village v))
(defclass BellGameOrder [story-type]
 (defn play-beat [self beat]
  (cond (= beat.id "ask-owner") (.play-beat (super) (beat._replace :reply (+ (permission self) " " (bell-place self))))
   (= beat.id "ask-watch") (.play-beat (super) (beat._replace :reply (+ "Hana says she watches the token and listens for the bell. " (order self))))
   True (.play-beat (super) beat))))
(setv story-type BellGameOrder)
(setv walkthroughs {"before-end" #("ask oded about the order game" "ask hana about watching" "ask deniz to use the bell" "set up the game with deniz" "go to cross piece cafe" "go to window chair" "practice the move with oded" "discuss the marks with hana" "choose bell first with oded" "ring the bell first on bell" "move after the bell with oded" "mark bell first with hana" "leave the game ready with deniz")
 "after-end" #("ask oded about the order game" "ask hana about watching" "ask deniz to use the bell" "set up the game with deniz" "go to cross piece cafe" "go to window chair" "practice the move with oded" "discuss the marks with hana" "choose move first with oded" "move before the bell with oded" "ring after the move on bell" "mark move first with hana" "put the bell back with deniz")})
(when (= __name__ "__main__") (when (in "--play" sys.argv) (play-connected story-type)))
