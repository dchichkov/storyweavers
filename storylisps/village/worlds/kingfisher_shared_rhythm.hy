"A cooperative rhythm game at Dock Tea Stall."
(import sys)
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [at-item connected-story play-connected])
(setv v (Village) stall (v.fact "dock-tea-stall") dock (v.one stall.id "street")
 vik (v.one stall.id "stewards") salma (v.fact "salma-saab") mo (v.fact "mo-aster")
 counter (v.fact "dock-tea-stall-steam-counter") token (v.fact "dock-tea-stall-steam-counter-claim-token")
 queue (v.fact "dock-tea-stall-queue-turn") marker (v.fact "dock-tea-stall-queue-turn-location-marker")
 cups (v.fact "dock-tea-stall-used-cups-tray") scoop (v.fact "dock-tea-stall-used-cups-tray-sorting-scoop")
 dish (v.fact "dock-tea-stall-kit-change-dish")
 mat "stall-rhythm-mat" card "stall-rhythm-card" counters "stall-rhythm-counters" board "stall-rhythm-board" cue "stall-rhythm-cue")
(assert (= (get stall.fields "access") "public"))
(assert (stall.allowed? "manage" vik.id))
(assert (in salma.id (stall.targets "workers")))
(for [room [counter queue cups]] (assert (= (room.one "building") stall.id)))
(for [item [token marker scoop dish]]
 (assert (= (item.one "owner") stall.id))
 (assert (item.allowed? "shift" vik.id))
 (assert (not (item.allowed? "take" mo.id))))
(assert (= (v.initial-placement marker.id) #(queue.id "shelf")))
(assert (= (v.initial-placement dish.id) #(stall.id "hook")))

(defn game-answer [w]
 (cond (in "shared-pattern" w.story) "Mo and Salma make one shared pattern on the mat, adding one move each before passing the turn."
       (in "two-patterns" w.story) "Mo and Salma make separate patterns and trade places to try each other's sequence."
       (in "quiet-leader" w.story) "Mo leads a quiet pointing game while Salma follows; the next player may choose to lead or follow."
       True "The players are still testing how to take turns."))
(defn turn-answer [w]
 (if (in "practice-pass" w.story) "The player holding the cue finishes a move, passes the cue, and waits for the other player to begin. A player may pass without adding a move." "The players have not yet tested the pass."))
(defn space-answer [w]
 (cond (in "shared-pattern" w.story) "The game is at the side of Queue Turn, with the marker and the route to the counter clear."
       (in "two-patterns" w.story) "The two patterns are on the board outside the stall, clear of the entrance."
       (in "quiet-leader" w.story) "The quiet game is at the side of the used cups area, with the tray and scoop free for their usual use."
       True "No final game place has been chosen."))
(setv story-type
 (connected-story "The Pattern We Pass" dock.id
  (+ "At " (get stall.fields "address") ", Mo is tapping a little pattern on the edge of a table while Salma waits for the tea queue to shorten. Salma joins in, but each time she adds a tap Mo starts the pattern over before she can hear it. ‘I thought we were making it together,’ Salma says. ‘I thought you wanted to copy mine,’ says Mo. Vik has a clear space in mind, provided the game leaves people room to collect their cups.")
  "Help Mo and Salma make a game with a fair way to take turns, and choose how to share it."
  {"shared-pattern" #("one-pattern-for-two" "Mo adds a slow tap and passes the cue. Salma adds two quiet rubs and passes it back. They repeat the whole pattern together, and both can tell which part the other gave it.")
   "two-patterns" #("a-pattern-each" "Salma tries Mo's three moves and stops before the last. Mo waits while she looks at the marks, then tries Salma's pattern in return. Neither player has to give up a favorite move to make room for the other.")
   "quiet-leader" #("follow-if-you-wish" "Mo points to the first mark, then waits. Salma copies it with her finger and points to the next player. A visitor asks to follow for one round. Mo nods and leaves a place for them without making the pattern louder.")}
  #((Beat "hear-players" "ask-about-pattern" mo.id
     "‘I was making a pattern for Salma to copy,’ Mo says. Salma taps the table once. ‘I wanted to add something to it. When you start again at once, I can't tell whether my part counts.’ Mo tries to repeat Salma's tap and gets the timing wrong. ‘I didn't wait long enough to learn it,’ he says. You ask what would show that a turn has finished. Both players look for something they can pass."
     "Mo wanted a copying game; Salma wanted her own move to count." :pattern "ask ?thing about the pattern")
    (Beat "ask-vik" "ask-about-space" vik.id
     "Vik points to Queue Turn. ‘People need the turn by the marker to reach the counter, and the used cups need to come back the other way. You can use the side if you stop when someone needs to pass.’ Salma offers to hold the game on a mat small enough to lift. Vik agrees, and asks them to keep the stall's things where visitors and staff expect to find them."
     "Vik permits a liftable game at the side while the queue and cup return remain clear." :after #("hear-players") :pattern "ask ?thing about space")
    (Beat "check-queue" "check-queue" marker.id
     (+ "The " (marker.attribute "hue" "spring-morning") " marker shows where the queue turns. You follow it to the counter and back while Mo holds an empty mat at the side. A visitor can pass without turning sideways. When Mo puts the mat in the middle, you have to step around it. He moves it back. ‘Side, not middle,’ he says. Vik leaves the marker on its shelf so the turn stays easy to find.")
     "The side of Queue Turn fits a small game; the middle must stay clear." :after #("ask-vik") :reveal #(#(mat queue.id)) :pattern "check the route by ?thing")
    (Beat "check-cups" "check-cup-return" scoop.id
     "Salma points to the sorting scoop at the used cups tray. ‘I need to get here while I'm working,’ she says. The scoop belongs to the stall and stays on its shelf. You carry an imaginary cup along the return path while Mo lifts the mat. He can clear the way before you arrive, but not if he is trying to remember a long pattern at the same time. ‘We'll make a pause part of the rules,’ Salma says."
     "The cup return needs a clear route; a player must be able to pause and lift the mat." :after #("check-queue") :pattern "check the return by ?thing")
    (Beat "check-counter" "check-counter-token" token.id
     "At the steam counter, Vik shows you the claim token. It helps a customer collect the right order and must stay available for that work. Mo reaches toward it as a possible turn marker, then pulls his hand back. ‘We need our own,’ he says. Salma folds a spare piece of card into a small triangle. It is easy to pick up, and nobody will confuse it with a claim token."
     "The stall's claim token remains at the counter; the players make their own cue." :after #("check-cups") :reveal #(#(cue counter.id)) :pattern "check the token at ?thing")
    (Beat "make-cue" "make-turn-cue" salma.id
     "Salma brings the paper triangle to the mat. Mo points to the broad side and says it could mean ‘my turn.’ Salma turns it toward him. ‘Then I can see who has it, but what if I want to listen instead of adding?’ You suggest that a player may pass it on without a move. They try: Mo taps once, passes the triangle, and waits. Salma passes it back. ‘That was still my turn,’ she says."
     "A separate paper cue marks the turn, and passing without adding is allowed." :after #("check-counter") :reveal #(#(cue queue.id) #(salma.id queue.id) #(mo.id queue.id)) :pattern "make a turn cue with ?thing")
    (Beat "practice-pass" "practice-pass" mo.id
     "You ask Mo and Salma to make a pattern of two moves. Mo taps, then passes the cue. Salma rubs the mat, then passes it back. Mo starts to tap over her final rub and stops himself. ‘I passed it but didn't wait,’ he says. They try again: the holder finishes, passes, and waits until the other player begins. A customer approaches with a cup and Salma says ‘pause.’ Mo lifts the mat and lets the customer through before they continue."
     "A finished move, a passed cue, and a pause for a passerby make the turn clear." :after #("make-cue") :pattern "practice the pass with ?thing")
    (Beat "test-quiet" "test-quiet-moves" mat
     "Mo taps the mat softly. Salma rubs its edge with two fingers, making a different sound without raising her voice. Vik stands at the counter and asks them to repeat the pair while he serves a customer. ‘I can hear the order and you can hear each other,’ he says. Mo tries a louder tap; Vik raises a hand and Mo stops. Together they agree the quiet version works better inside."
     "A soft tap and a rub make distinct moves without covering an order at the counter." :after #("practice-pass") :pattern "test quiet moves on ?thing")
    (Beat "try-separate" "try-two-patterns" salma.id
     "Salma makes a tap, a rub, and a tap. Mo makes two taps and a long rub. They mark each sequence on a separate paper strip, using a dot for a tap and a line for a rub. Then they exchange strips. Mo forgets the last move and starts to hand it back. ‘Look at the marks,’ Salma says. ‘It's your turn to try; I can wait.’ He finishes and asks her to try his."
     "Separate marked sequences let each player make a pattern and then try the other's." :after #("practice-pass") :reveal #(#(card queue.id)) :pattern "try two patterns with ?thing")
    (Beat "try-leading" "try-pointing" mo.id
     "Mo puts three paper marks on the mat and points to them one at a time. Salma follows each point with her finger. There is no need to make a sound; Mo can lead at a pace Salma can follow, and she can signal when she wants a pause. They swap roles. Mo points too quickly at first when Salma leads, so she waits with her finger on the mark until he catches up. ‘That makes the waiting visible,’ he says."
     "A pointing game lets either player lead or follow without making a sound." :after #("practice-pass") :pattern "try pointing with ?thing")
    (Beat "ask-dish" "ask-about-dish" dish.id
     (+ "The stall's " (dish.attribute "hue" "spring-morning") " change dish hangs on its hook. Mo asks whether the players could use it to hold their paper marks. Vik shakes his head. ‘I need that for change. You can make a small paper fold for your own pieces.’ Salma folds a corner of the game card up to make a pocket. They test it with three marks and leave the change dish in its place.")
     "The change dish stays on its hook; the players make a paper pocket for their pieces." :after #("practice-pass") :pattern "ask vik about ?thing")
    (Beat "choose-game" "discuss-game" mo.id
     "‘We can build one pattern together,’ Mo says, passing the triangle to Salma. ‘Or make two and try each other's.’ Salma points to the marks. ‘Or one of us can lead a quiet pointing game, and a person waiting for tea can follow if they like.’ Vik reminds them that a player must be free to pause and make room for a cup. They agree to pick one version for the next few visitors, then ask how it went."
     "Mo and Salma consider a shared pattern, two exchanged patterns, or a quiet leader-and-follower game." :after #("practice-pass") :pattern "discuss the game with ?thing")
    (Beat "shared-pattern" "set-shared-pattern" salma.id
     "At the side of Queue Turn, you place the mat where the marker stays visible. Mo makes a soft tap and passes the cue. Salma makes a rub and passes it back. Together they repeat both moves before Mo adds one more. A customer walks up; Salma says ‘pause,’ lifts the mat, and puts it down again when the way is clear. They resume at the move they had reached, rather than starting over without her."
     "Mo and Salma build one shared pattern, passing the cue and pausing for the queue." :after #("choose-game" "test-quiet") :group "game" :reveal #(#(salma.id queue.id) #(mo.id queue.id) #(card queue.id) #(cue queue.id)) :pattern "set the shared pattern with ?thing")
    (Beat "two-patterns" "set-two-patterns" salma.id
     "You take the separate paper strips to a small board outside the stall, away from the entrance. Mo and Salma lay their patterns side by side and exchange places. Salma follows Mo's dots and lines with one finger before tapping them. Mo studies hers, then asks her to show the long rub once. She does, and he tries again. Vik can see the entrance is clear; both players keep the cue handy so either can stop for someone passing."
     "Mo and Salma exchange two marked patterns outside, clear of the entrance." :after #("choose-game" "try-separate") :group "game" :reveal #(#(salma.id dock.id) #(mo.id dock.id) #(board dock.id) #(card board) #(cue dock.id)) :pattern "set two patterns with ?thing")
    (Beat "quiet-leader" "set-pointing-game" mo.id
     "Mo puts the paper marks at the side of the used cups area, leaving the tray and its scoop open for Salma's work. He points to the first mark and waits while Salma follows with her finger. When she needs to collect a cup, she says ‘pause’ and steps away. Mo holds his place. On her return she points to the next mark herself, becoming the leader. A waiting visitor asks whether they can follow once, and the two make room."
     "Mo and Salma run a silent pointing game, changing leaders and pausing for cup collection." :after #("choose-game" "try-leading") :group "game" :reveal #(#(salma.id cups.id) #(mo.id cups.id) #(card cups.id) #(cue cups.id)) :pattern "set the pointing game with ?thing"))
  :rooms [dock.id stall.id counter.id queue.id cups.id] :cast {vik.id counter.id salma.id queue.id mo.id queue.id}
  :props {token.id None marker.id None scoop.id None dish.id None mat None card None counters None board None cue None}
  :local {mat (Entity "feature" "the small game mat" #("mat") "The mat can be lifted when someone needs to pass.") card (Entity "item" "the pattern card" #("card") "Dots and lines show taps and rubs.") counters (Entity "item" "the paper marks" #("marks") "Small paper marks for a quiet pointing game.") board (Entity "feature" "the outside board" #("board") "The board has room for two paper strips.") cue (Entity "item" "the paper turn cue" #("cue") "The holder has the turn and can pass without adding a move.")}
  :fixtures [token.id marker.id scoop.id dish.id card cue] :open-holders {board "on"}
  :aliases {vik.id #("vik") salma.id #("salma") mo.id #("mo") token.id #("claim token") marker.id #("queue marker") scoop.id #("sorting scoop") dish.id #("change dish")}
  :answers {"what is the game" game-answer "how does a turn work" turn-answer "where is the game" space-answer "where is the claim token" (fn [w] (at-item w token.id)) "where is the change dish" (fn [w] (at-item w dish.id))}
  :village v))
(setv entry-room dock.id anchor-facts #("dock-tea-stall" "dock-tea-stall-steam-counter-claim-token" "dock-tea-stall-queue-turn-location-marker" "dock-tea-stall-used-cups-tray-sorting-scoop" "dock-tea-stall-kit-change-dish" "vik-crow" "salma-saab" "mo-aster"))
(setv walkthroughs {"shared-pattern" #("Go to Dock Tea Stall." "Go to Queue Turn." "Ask Mo Aster about the pattern." "Go to Dock Tea Stall." "Go to Steam Counter." "Ask Vik Crow about space." "Go to Dock Tea Stall." "Go to Queue Turn." "Check the route by Queue Turn location marker." "Go to Dock Tea Stall." "Go to Used Cups Tray." "Check the return by Used Cups Tray sorting scoop." "Go to Dock Tea Stall." "Go to Steam Counter." "Check the token at Steam Counter claim token." "Go to Dock Tea Stall." "Go to Queue Turn." "Make a turn cue with Salma Saab." "Practice the pass with Mo Aster." "Discuss the game with Mo Aster." "Test quiet moves on the small game mat." "Set the shared pattern with Salma Saab.")
 "two-patterns" #("Go to Dock Tea Stall." "Go to Queue Turn." "Ask Mo Aster about the pattern." "Go to Dock Tea Stall." "Go to Steam Counter." "Ask Vik Crow about space." "Go to Dock Tea Stall." "Go to Queue Turn." "Check the route by Queue Turn location marker." "Go to Dock Tea Stall." "Go to Used Cups Tray." "Check the return by Used Cups Tray sorting scoop." "Go to Dock Tea Stall." "Go to Steam Counter." "Check the token at Steam Counter claim token." "Go to Dock Tea Stall." "Go to Queue Turn." "Make a turn cue with Salma Saab." "Practice the pass with Mo Aster." "Discuss the game with Mo Aster." "Try two patterns with Salma Saab." "Set two patterns with Salma Saab.")
 "quiet-leader" #("Go to Dock Tea Stall." "Go to Queue Turn." "Ask Mo Aster about the pattern." "Go to Dock Tea Stall." "Go to Steam Counter." "Ask Vik Crow about space." "Go to Dock Tea Stall." "Go to Queue Turn." "Check the route by Queue Turn location marker." "Go to Dock Tea Stall." "Go to Used Cups Tray." "Check the return by Used Cups Tray sorting scoop." "Go to Dock Tea Stall." "Go to Steam Counter." "Check the token at Steam Counter claim token." "Go to Dock Tea Stall." "Go to Queue Turn." "Make a turn cue with Salma Saab." "Practice the pass with Mo Aster." "Discuss the game with Mo Aster." "Try pointing with Mo Aster." "Set the pointing game with Mo Aster.")})
(when (and (= __name__ "__main__") (in "--play" sys.argv)) (play-connected story-type))
