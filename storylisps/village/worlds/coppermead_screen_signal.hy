"A turn-taking game changes when the next move is hidden."
(import sys)
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story play-connected at-item])
(setv v (Village) screen (v.fact "copper-notice-room-folding-screen") room (v.one screen.id "building") road (v.one screen.id "street") marker (v.fact "copper-notice-room-folding-screen-location-marker") ula (v.one room.id "stewards") june (v.fact "june-cope") selma (v.fact "selma-kaur") table "screen-signal-table" board "screen-signal-board" start "screen-signal-start" left "screen-signal-left" right "screen-signal-right" arrow "screen-signal-arrow" panel "screen-signal-panel" closed-place "screen-signal-closed" open-place "screen-signal-open" card "screen-signal-card" hidden-place "screen-signal-hidden-card-place" shown-place "screen-signal-shown-card-place" secret "screen-signal-secret" spoken "screen-signal-spoken" call-note "screen-signal-call-note" open-note "screen-signal-open-note" proof "screen-signal-proof")
(assert (= "public" (get room.fields "access")))
(assert (= "public" (get screen.fields "access")))
(assert (room.allowed? "manage" ula.id))
(assert (= room.id (marker.one "owner")))
(assert (= screen.id (marker.one "kept-at")))
(assert (marker.allowed? "shift" ula.id))
(assert (not (marker.allowed? "take" selma.id)))
(assert (in selma.id (ula.targets "neighbor")))
(defn visibility-answer [w] (cond (or (in "reveal-call" w.story) (in "open-screen" w.story)) "The screen panel is open and June's card is visible: its arrow points left." (in "call-left" w.story) "The screen remains closed; June has said LEFT, but the card itself is still hidden." (in "set-screen" w.story) "The screen panel is closed and June's card is hidden from Selma's side." True "The group has not yet set the screen for the game."))
(defn move-answer [w] (cond (in "finish-call" w.story) "Selma turned the arrow after June called LEFT and before the screen opened; the revealed card matched." (in "finish-open" w.story) "Selma turned the arrow after the screen opened and she saw June's card; it matched." (in "reveal-call" w.story) "Selma turned left after the spoken cue; the revealed card now matches." (in "turn-call" w.story) "Selma turned left after the spoken cue; the hidden card has not yet been revealed." (in "turn-open" w.story) "Selma turned left after seeing the revealed card; the final comparison remains." (in "call-left" w.story) "June has called LEFT; Selma has not yet moved the arrow." (in "open-screen" w.story) "The card is visible; Selma has not yet moved the arrow." True "Selma has not yet made the game move."))
(defn plan-answer [w] (cond (in "choose-call" w.story) "June's spoken cue comes before Selma moves; the card remains hidden until afterward." (in "choose-open" w.story) "The screen opens before Selma moves; she can read the card first." True "The players have not yet chosen when Selma may learn the next move."))
(setv story-type (connected-story "Before the Screen Opens" road.id
 "At the public Copper Notice Room, June and Selma invent a turn-taking game with a small movable arrow. June has chosen a move on a card behind the Folding Screen. Selma can act on June's spoken cue while the card stays hidden, or wait until Ula opens the screen and read the card first. Both games finish by checking the actual card and arrow."
 "Set the screen, agree when the next move may be known, and help Selma act and check June's actual card."
 {"finish-call" #("finish-call" "Selma follows a spoken cue before seeing June's card, then checks it.") "finish-open" #("finish-open" "Selma sees June's card before moving and then checks it.")}
 #(
 (Beat "ask-ula" "ask-ula" ula.id
 "Ula manages the public Copper Notice Room at 50 Bell Green. June and Selma have asked to use its Folding Screen for a small turn-taking game. Ula agrees if the screen stays steady and the path through the room remains clear. ‘The interesting part is when the next move becomes known,’ June says. Selma wants to try a move without guessing what is on a hidden card."
 "Ula agrees to a screen game with a clear path through the public room." :pattern "ask ?thing about the game")
 (Beat "ask-june" "ask-june" june.id
 "June says she has chosen one move for a small arrow on a practice board. She wants to put her move card behind the screen and let Selma either hear a cue or see the card before acting. ‘I will not make you guess which rule I am using,’ she says. Selma agrees that a spoken cue and a visible card give information at different times."
 "June has chosen one move but has not yet shown the card." :after #("ask-ula") :pattern "ask ?thing about the next move")
 (Beat "ask-selma" "ask-selma" selma.id
 "Selma says she can turn a practice arrow left or right when given an instruction, but she does not want to look around the screen secretly. She asks for a clear rule before the game starts: either June tells her the move while the card stays hidden, or the screen opens and she reads the card herself. Ula says both are fair if the players agree."
 "Selma asks the players to agree when she will learn the move." :after #("ask-june") :pattern "ask ?thing about the rule")
 (Beat "visit-screen" "visit-screen" ula.id
 "Ula leads June and Selma through the public room to the Folding Screen. Its location marker belongs to the room and stays at the screen; Ula may shift or lend it, but Selma may not take it. Ula brings a separate practice board, a movable arrow, and June's face-down move card to a table. The room marker is not a game piece."
 "The group reaches the public screen; its room marker stays in place." :after #("ask-selma") :pattern "visit the folding screen with ?thing" :reveal #(#(ula.id screen.id) #(june.id screen.id) #(selma.id screen.id) #(table screen.id) #(board table) #(start board) #(left board) #(right board) #(arrow start) #(closed-place screen.id) #(open-place screen.id) #(panel open-place) #(card table) #(hidden-place table) #(shown-place table)))
 (Beat "check-board" "check-board" selma.id
 "Selma points to the arrow at the board's start place and the separate left and right places. She moves an empty finger from start to each side without moving the actual arrow. June checks they both mean the same sides of this board, not a direction on a street. Ula confirms the board is steady and the table leaves a clear route around the screen."
 "The actual arrow is still at start; the board's left place is identified." :after #("visit-screen") :pattern "check the arrow board with ?thing")
 (Beat "set-screen" "set-screen" ula.id
 "Ula sets the screen panel in the checked closed position between June's card place and Selma's side. June puts her face-down card behind it and turns the card toward herself. Selma stays on her side and cannot see the card face. Ula checks that the panel is stable and does not block the public path. The actual arrow remains at start."
 "The screen is closed; June's card is hidden from Selma." :after #("check-board") :pattern "set the screen with ?thing" :reveal #(#(panel closed-place) #(card hidden-place)))
 (Beat "test-view" "test-view" selma.id
 "Selma looks from her agreed place. The closed panel prevents her seeing the card face. June does not say the chosen move yet. Ula asks Selma not to treat the absence of a view as evidence for either direction. Selma agrees to wait for the rule and either June's cue or the actual card. The arrow is still at start."
 "Selma cannot see the hidden card from her agreed place." :after #("set-screen") :pattern "test the hidden view with ?thing")
 (Beat "agree-rules" "agree-rules" june.id
 "June explains the two possible rules. In the call-first game, she will say the move while the card is hidden, Selma will act, and Ula will open the screen afterward for a check. In the see-first game, Ula will open the screen before Selma acts, so Selma reads the card herself. Neither rule asks Selma to guess, and both use the same actual card and arrow."
 "The players compare call-before-view with view-before-move." :after #("test-view") :pattern "agree the two rules with ?thing")
 (Beat "check-path" "check-path" ula.id
 "Ula folds the edge of the panel slightly to check its movement, without exposing the card to Selma, then leaves it closed. June keeps the card behind it. Selma checks that she can reach the practice arrow without leaning over the panel or blocking the path. Ula says she will open the panel fully only when the chosen rule calls for it."
 "The screen can open while the board and public path remain clear." :after #("agree-rules") :pattern "check the screen path with ?thing")
 (Beat "discuss" "discuss" selma.id
 "Selma compares what she will know. In the call-first game she can hear June's words, make the move, and only then compare the card. In the see-first game she waits for the screen and reads the card before moving. June is happy with either; Ula will move the screen at the agreed time. The actual card remains hidden and the arrow remains at start."
 "Selma may choose whether to hear a cue or see the card before moving." :after #("check-path") :pattern "discuss the game rule with ?thing")
 (Beat "choose-call" "choose-call" selma.id
 "Selma chooses to hear June's cue first. The screen remains closed, June's card remains hidden, and the arrow stays at start. June will say the move once; Selma can then act on those words. Ula will open the screen only after the move so the players can check the card rather than assume the spoken cue matched it."
 "The call-first rule is chosen; June has not yet spoken." :after #("discuss") :group "choice" :pattern "choose the spoken cue with ?thing")
 (Beat "call-left" "call-left" june.id
 "From behind the closed screen, June says, ‘LEFT.’ Selma repeats the word but does not yet move the arrow. Ula leaves the screen closed. June's spoken cue is now known to the group; the actual card is still hidden, so they have not yet checked whether it carries the same move."
 "June said LEFT while the card stayed hidden; Selma has not moved." :after #("choose-call") :pattern "call the next move with ?thing" :reveal #(#(spoken table)))
 (Beat "turn-call" "turn-call" selma.id
 "Selma moves the actual arrow from start to the left place after hearing June's cue. Ula leaves the screen closed so the group can inspect the moved arrow while the card is still hidden. Selma says she followed the word she heard, not a card she had already seen. The comparison remains to be made."
 "Selma moved left after the spoken cue; the card is still hidden." :after #("call-left") :pattern "follow the spoken cue with ?thing" :reveal #(#(arrow left)))
 (Beat "reveal-call" "reveal-call" ula.id
 "After Selma's move, Ula opens the screen. June turns the actual card so Selma can see its face: an arrow points left. Selma compares that face with the practice arrow already at the left place. The card agrees with June's spoken cue and with Selma's move. The panel remains open so everyone can inspect the card and the board."
 "The revealed left card matches the arrow moved after the spoken cue." :after #("turn-call") :pattern "open the screen after the cue with ?thing" :reveal #(#(panel open-place) #(card shown-place) #(secret card) #(proof table)))
 (Beat "finish-call" "finish-call" june.id
 "June and Selma point to the revealed left arrow on the card and the actual practice arrow at the left place. Ula writes CALL, MOVE, OPEN on a separate note. Selma says the spoken cue let her act while the card was still hidden; opening afterward let her check what June had chosen. The room marker stays at the screen and the public path remains clear."
 "The call-first game ended with a checked match." :after #("reveal-call") :group "ending" :pattern "finish the called game with ?thing" :reveal #(#(call-note table)))
 (Beat "choose-open" "choose-open" selma.id
 "Selma chooses to see the card before moving. The screen is still closed for this moment and the practice arrow stays at start. June will wait without calling the move; Ula will open the screen and June will turn the card toward Selma. Only then will Selma move the actual arrow."
 "The see-first rule is chosen; the screen is still closed." :after #("discuss") :group "choice" :pattern "choose to see the card with ?thing")
 (Beat "open-screen" "open-screen" ula.id
 "Ula opens the screen before Selma moves. June turns the actual card toward Selma: its arrow points left. Selma reads the card but leaves the practice arrow at start for now. June has not called a cue. The open screen and visible card remain in place so the group can inspect what Selma can see before the action."
 "The left-pointing card is visible; the practice arrow is still at start." :after #("choose-open") :pattern "open the screen before the move with ?thing" :reveal #(#(panel open-place) #(card shown-place) #(secret card)))
 (Beat "turn-open" "turn-open" selma.id
 "Selma reads the visible card, then moves the actual practice arrow from start to the left place. June points to the card and says she did not need to call the word. Ula keeps the screen open. The group can inspect both the card and the moved arrow before the final comparison."
 "Selma moved left after seeing the card." :after #("open-screen") :pattern "follow the visible card with ?thing" :reveal #(#(arrow left)))
 (Beat "finish-open" "finish-open" june.id
 "June and Selma point to the left arrow on the visible card and the actual practice arrow at the left place. Ula writes OPEN, SEE, MOVE on a separate note. Selma says she read the chosen move before acting; no spoken cue was needed. The room marker stays at the screen and the public path remains clear."
 "The see-first game ended with a checked match." :after #("turn-open") :group "ending" :pattern "finish the visible game with ?thing" :reveal #(#(open-note table) #(proof table)))
 (Beat "ask-marker" "ask-marker" ula.id
 "Ula names the Folding Screen location marker. It belongs to the public room and stays at the screen. Ula may shift or lend it, but Selma may not take it. The small arrow and card are separate game pieces; moving the panel does not require moving the room's marker."
 "The room marker remains at the Folding Screen." :after #("visit-screen") :pattern "ask ?thing about the marker")
 (Beat "ask-hidden" "ask-hidden" selma.id
 "Selma recalls the earlier view test: with the panel closed, she could not see the face of June's card from her agreed place. That was what she saw from that position, not a claim that the card had no mark. Opening the screen lets the group check the actual face. June agrees that the chosen rule determines whether the check happens before or after the move."
 "The earlier closed screen kept the card out of sight from Selma's place." :after #("test-view") :pattern "ask ?thing about the hidden view")
 (Beat "ask-rule" "ask-rule" june.id
 "June recalls the two rules they discussed. One allowed Selma to act on a spoken cue before the screen opened; the other opened the screen before Selma moved. Both end with a comparison of the actual card and arrow. June says the important difference is when Selma learns the move and from which source, not whether one person wins."
 "The rules differ in when and how Selma learns the move." :after #("agree-rules") :pattern "ask ?thing about the two rules")
 ) :rooms [road.id room.id screen.id] :cast {ula.id road.id june.id road.id selma.id road.id} :props {marker.id screen.id table None board None start None left None right None arrow None panel None closed-place None open-place None card None hidden-place None shown-place None secret None spoken None call-note None open-note None proof None}
 :local {table (Entity "feature" "screen game table" #("game table") "A table for the separate game board and cards.") board (Entity "feature" "arrow game board" #("game board") "A practice board with a start and two side places.") start (Entity "feature" "arrow start place" #("start place") "The starting place for the practice arrow.") left (Entity "feature" "arrow left place" #("left place") "The left place on this game board.") right (Entity "feature" "arrow right place" #("right place") "The right place on this game board.") arrow (Entity "feature" "movable game arrow" #("game arrow") "The separate arrow Selma can move on the board.") panel (Entity "feature" "folding screen panel" #("screen panel") "The movable panel of the public Folding Screen.") closed-place (Entity "feature" "closed panel place" #("closed place") "The checked position that hides June's card from Selma.") open-place (Entity "feature" "open panel place" #("open place") "The checked position that leaves June's card visible.") card (Entity "feature" "June's move card" #("move card") "June's card for this game.") hidden-place (Entity "feature" "hidden card place" #("hidden place") "The place behind the closed screen for June's card.") shown-place (Entity "feature" "visible card place" #("visible place") "The table place where June's card can be read after the screen opens.") secret (Entity "item" "June's card arrow" #("card arrow") "The arrow on June's card points left.") spoken (Entity "item" "spoken cue note" #("cue note") "June said LEFT before Selma moved.") call-note (Entity "item" "call first note" #("call note") "CALL, MOVE, OPEN: the card was checked after Selma moved.") open-note (Entity "item" "see first note" #("open note") "OPEN, SEE, MOVE: Selma read the card before moving.") proof (Entity "item" "matching arrows note" #("match note") "The card arrow and the moved practice arrow both point left.")}
 :fixtures [marker.id table board start left right arrow panel closed-place open-place card hidden-place shown-place secret spoken call-note open-note proof] :open-holders {table "on" board "on" start "on" left "on" right "on" hidden-place "on" shown-place "on" closed-place "on" open-place "on" card "on"} :aliases {ula.id #("ula") june.id #("june") selma.id #("selma") marker.id #("screen marker")} :answers {"visibility" visibility-answer "move" move-answer "plan" plan-answer "where is the arrow" (fn [w] (at-item w arrow)) "where is the panel" (fn [w] (at-item w panel))} :village v))
(defclass ScreenSignal [story-type]
 (defn here? [self id]
  (if (and (= id card) (in "set-screen" self.story) (not (or (in "reveal-call" self.story) (in "open-screen" self.story)))) False
    (.here? (super) id))))
(setv story-type ScreenSignal)
(setv entry-room road.id anchor-facts #("copper-notice-room-folding-screen" "copper-notice-room-folding-screen-location-marker" "copper-notice-room" "bell-green" "ula-dunn" "june-cope" "selma-kaur"))
(setv common #("ask ula about the game" "ask june about the next move" "ask selma about the rule" "visit the folding screen with ula" "go to copper notice room" "go to folding screen" "check the arrow board with selma" "set the screen with ula" "test the hidden view with selma" "agree the two rules with june" "check the screen path with ula" "discuss the game rule with selma"))
(setv walkthroughs {"finish-call" (+ common #("choose the spoken cue with selma" "call the next move with june" "follow the spoken cue with selma" "open the screen after the cue with ula" "finish the called game with june")) "finish-open" (+ common #("choose to see the card with selma" "open the screen before the move with ula" "follow the visible card with selma" "finish the visible game with june"))})
(setv optional-walkthroughs {"finish-call" (+ common #("ask ula about the marker" "ask selma about the hidden view" "ask june about the two rules" "choose the spoken cue with selma" "call the next move with june" "follow the spoken cue with selma" "open the screen after the cue with ula" "finish the called game with june"))})
(when (and (= __name__ "__main__") (in "--play" sys.argv)) (play-connected story-type))
