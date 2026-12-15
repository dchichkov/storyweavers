"Zo and Blythe revise a two-counter game and play the new turn."
(import sys)
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.adventures.network [ItemView])
(import storylisps.rules [RuleError])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item play-connected])
(import storylisps.village.worlds.primrose-dian-pencil-correction [addendum])
(setv v (Village) rail (v.fact "meadow-board-room-queue-rail") clip (v.fact "meadow-board-room-queue-rail-spring-clip") room (v.one rail.id "building") road (v.one room.id "street") farah (v.fact "farah-bakr") zo (v.fact "zo-webb") blythe (v.fact "blythe-pope") table "queue-rule-table" red "queue-rule-red-counter" blue "queue-rule-blue-counter" rs "queue-rule-red-start" rm "queue-rule-red-middle" re "queue-rule-red-end" bs "queue-rule-blue-start" bm "queue-rule-blue-middle" be "queue-rule-blue-end" old "queue-rule-old-card" free "queue-rule-free-card" share "queue-rule-share-card" note "queue-rule-turn-note" check "queue-rule-check-card")
(assert (= (get rail.fields "access") "public"))
(assert (= (get room.fields "access") "public"))
(assert (= (clip.one "owner") room.id))
(assert (= (clip.one "kept-at") rail.id))
(assert (clip.allowed? "shift" farah.id))
(assert (room.allowed? "manage" farah.id))
(setv entry-room road.id anchor-facts #("meadow-board-room-queue-rail" "meadow-board-room-queue-rail-spring-clip" "meadow-board-room" "low-meadow" "farah-bakr" "zo-webb" "blythe-pope"))
(defn current-rule [w] (cond (in "free-choice" w.story) "Zo and Blythe agreed to two moves that may both use one counter." (in "share-choice" w.story) "Zo and Blythe agreed to two moves, one for each counter." (in "old-rule" w.story) "The starting rule allowed one move total in the turn." True "The players have not yet set a rule for the turn."))
(defn position-answer [w]
 (cond
  (and (= (.get w.positions red) rs) (= (.get w.positions blue) bm)) "Blue is at its middle. Red is still at its start, with one move waiting."
  (and (= (.get w.positions red) rs) (= (.get w.positions blue) bs) (in "reset-after-correction" w.story)) "Both counters are back at their starts. Nobody has moved in the new turn yet."
  (in "free-second" w.story) "Red is at its end after two moves; blue remains at its start."
  (in "share-second" w.story) "Red and blue are each at their middle after one move each."
  (or (in "free-first" w.story) (in "share-first" w.story)) "Red is at its middle after the first move; blue remains at its start."
  (in "reset" w.story) "Both counters are back at their start places for a new turn."
  (in "old-move" w.story) "The old one-move turn left red at its middle and blue at its start."
  True "Both counters are at their start places."))
(setv story-type (connected-story "Two Moves at the Queue Rail" road.id
 "Zo and Blythe try a small two-counter game at the public Meadow Board Room. The original rule allows only one move total. After playing that turn, they agree to revise the rule: two moves may be used on one counter, or each counter must get one move. Farah lends the room's rail clip for the chosen rule card, and the players actually play the new turn."
 "Play the original turn, agree a new rule and carry out its two moves."
 {"free-end" #("one-counter-reaches-end" "The players use both moves on red, which reaches its end.") "share-end" #("both-counters-advance" "The players move red and blue once each.")}
 #((Beat "heard" "hear-game" farah.id
 "On Low Meadow, Farah says Zo and Blythe are setting up a counter game in the public Meadow Board Room. Each counter has a start, middle and end place. The room's Queue Rail has a spring clip she can lend for the rule card. Zo wants to see what happens before they decide whether the rule works for both players."
 "Farah invited the players to test their game rule." :reveal #(#(farah.id room.id) #(zo.id room.id) #(blythe.id room.id) #(rail.id room.id) #(table room.id) #(rs table) #(rm table) #(re table) #(bs table) #(bm table) #(be table) #(red rs) #(blue bs) #(old table)) :pattern "ask ?thing about the counter turn")
 (Beat "old-rule" "set-old-rule" zo.id
 "Inside, Zo reads the starting rule: one move total in the turn. Farah places that rule card in the Queue Rail clip with the room's permission. Red and blue are each at their start. Blythe agrees to try the rule before changing it."
 "Zo and Blythe agreed to try one move total." :after #("heard") :reveal #(#(old clip.id)) :pattern "read the first rule with ?thing")
 (Beat "old-move" "play-old" zo.id
 "Zo moves red one place from its start to its middle. The one allowed move is used, so blue remains at its start and red has not reached its end. Blythe says she would like both counters to get a turn; Zo says they would like a way to reach an end."
 "The original one-move turn left red in the middle." :after #("old-rule") :reveal #(#(red rm)) :pattern "play the one move with ?thing")
 (Beat "ask-zo" "ask-zo" zo.id
 "Zo proposes two moves in the next turn, with the option to use both on the same counter. 'Then red could reach its end,' they say. Blythe likes having two moves but wants the players to consider moving both colors. No new rule has been chosen yet."
 "Zo proposed allowing both moves on one counter." :after #("old-move") :pattern "ask ?thing about another turn")
 (Beat "ask-blythe" "ask-blythe" blythe.id
 "Blythe proposes that the two moves be shared: one for red and one for blue. 'Then both get nearer,' she says. Zo agrees it is another way to play. Farah asks the players to choose together; the room's clip can hold whichever rule card they agree."
 "Blythe proposed one move for each color." :after #("ask-zo") :pattern "ask ?thing about sharing moves")
 (Beat "reset" "reset-turn" zo.id
 "Zo returns red from the middle to its start. Blue has stayed at its start. Farah takes the old rule card from the clip and places it on the table. Both counters and the now empty clip can be checked before the players choose a new rule."
 "Zo reset red and Farah cleared the old rule card." :after #("ask-blythe") :reveal #(#(red rs) #(old table)) :pattern "reset the game turn with ?thing")
 (Beat "ask-plans" "ask-plans" farah.id
 "Farah asks what Zo and Blythe agree to try. Zo repeats the two-free-move rule; Blythe repeats the one-each rule. Both say they will accept either for this one new turn. The free rule can take red to the end; the shared rule moves both colors once."
 "The players agreed to choose one of their two new rules." :after #("reset") :pattern "ask ?thing about the revised rules")
 (Beat "free-choice" "choose-free" zo.id
 "Zo and Blythe agree to two moves that may both use one counter. Farah clips their free-move rule card to the Queue Rail. Both counters remain at their starts; agreeing the rule has not played either move."
 "The players chose the two-free-move rule." :after #("ask-plans") :group "plan" :reveal #(#(free clip.id)) :pattern "choose the free moves with ?thing")
 (Beat "free-first" "play-free-first" zo.id
 "Zo uses the first move on red, from its start to its middle. Blue remains at its start. One free move remains. Blythe points at the red middle place and says the card allows them to use the second move on red too."
 "Zo used the first free move on red." :after #("free-choice") :reveal #(#(red rm)) :pattern "make the first free move with ?thing")
 (Beat "free-second" "play-free-second" blythe.id
 "Blythe uses the second move on red, from its middle to its end. Blue remains at its start. The free-move rule allowed this, and red has actually reached the end; no one calls blue moved."
 "Blythe used the second free move on red." :after #("free-first") :reveal #(#(red re)) :pattern "make the second free move with ?thing")
 (Beat "free-end" "finish-free" farah.id
 "Farah checks the agreed rule card and the actual positions: red is at its end after two moves, blue is at its start. Zo and Blythe say this gave them the result Zo wanted. The free rule card stays clipped at the rail for this visit."
 "The free rule produced a red finish." :after #("free-second") :reveal #(#(check table) #(note table)) :pattern "finish the free turn with ?thing")
 (Beat "share-choice" "choose-share" blythe.id
 "Zo and Blythe agree to two moves, one for each counter. Farah clips their one-each rule card to the Queue Rail. Both counters remain at their starts; agreeing the rule has not played either move."
 "The players chose one move for each color." :after #("ask-plans") :group "plan" :reveal #(#(share clip.id)) :pattern "choose one move each with ?thing")
 (Beat "share-first" "play-share-first" zo.id
 "Zo uses the first move on red, from its start to its middle. Blue remains at its start. Blythe points to the rule card: the remaining move belongs to the other counter. Neither counter has reached an end."
 "Zo used the first shared move on red." :after #("share-choice") :reveal #(#(red rm)) :pattern "make the first shared move with ?thing")
 (Beat "share-second" "play-share-second" blythe.id
 "Blythe uses the second move on blue, from its start to its middle. Red stays at its middle. The one-each rule is complete: both colors moved forward once, and neither reached an end."
 "Blythe used the second shared move on blue." :after #("share-first") :reveal #(#(blue bm)) :pattern "make the second shared move with ?thing")
 (Beat "share-end" "finish-share" farah.id
 "Farah checks the agreed rule card and actual positions: red and blue are each at their middle after one move. Zo and Blythe say this gave them the shared result Blythe wanted. The one-each card stays clipped at the rail for this visit."
 "The shared rule moved forward both counters." :after #("share-second") :group "share-close" :reveal #(#(check table) #(note table)) :pattern "finish the shared turn with ?thing")
 (Beat "detail-rail" "detail-rail" farah.id "Farah manages the public Meadow Board Room. The Queue Rail is public and its spring clip belongs to the room. She may shift or lend the clip and offered it to hold the agreed rule card. The clip stays at the rail after the game turn." "Farah described the Queue Rail." :after #("ask-plans") :pattern "ask ?thing about the queue rail")
 (Beat "detail-clip" "detail-clip" farah.id "The spring clip is kept at the Queue Rail and belongs to the Board Room. Farah may shift or lend it, but has not offered it to the visitor to take. It holds the old card during the first turn and the chosen new rule card afterward." "Farah described the spring clip." :after #("ask-plans") :pattern "ask ?thing about the spring clip")
 (Beat "detail-old" "detail-old" zo.id "Zo remembers the first rule: one move total. They moved red to its middle, leaving blue at its start and red short of its end. The players reset both counters before choosing a different rule, so the old position is not confused with the next turn." "Zo described the old turn." :after #("ask-plans") :pattern "ask ?thing about the first turn")
 (Beat "detail-zo" "detail-zo" zo.id "Zo says two free moves could go to one counter or be divided. They want to try using both on red to reach its end. Zo agrees that Blythe's one-each rule would make a different turn, and both players will accept the rule they choose together." "Zo described the free-move idea." :after #("ask-plans") :pattern "ask ?thing about free moves")
 (Beat "detail-blythe" "detail-blythe" blythe.id "Blythe says her one-each rule gives each color one of the two moves. Both would advance to the middle if they begin at their starts. She agrees that Zo's free rule could use both moves on red; the players must name their chosen rule before playing." "Blythe described the shared-move idea." :after #("ask-plans") :pattern "ask ?thing about one move each")
 (Beat "detail-red" "detail-red" zo.id "Zo points to the red start, middle and end places. A move takes red to the next place, not directly from start to end. Two moves on red can reach its end; one move stops at the middle. The actual position depends on the turn they play." "Zo described the red places." :after #("ask-plans") :pattern "ask ?thing about the red places")
 (Beat "detail-blue" "detail-blue" blythe.id "Blythe points to the blue start, middle and end places. One move takes blue from start to middle. Under the shared rule blue gets one of the two moves; under the free rule the players may use both on red instead." "Blythe described the blue places." :after #("ask-plans") :pattern "ask ?thing about the blue places")
 (Beat "detail-cards" "detail-cards" farah.id "Farah has separate rule cards for the old one-move turn and the two new rules. She can put the card the players choose in the room's rail clip. The card gives a rule; it does not move either counter or prove a turn was played." "Farah described the rule cards." :after #("ask-plans") :pattern "ask ?thing about the rule cards")
 (Beat "detail-reset" "detail-reset" zo.id "Zo says red was returned from its middle to its start after the first turn, while blue stayed at its start. That reset lets both revised plans begin from the same arrangement. The first turn remains part of the story, but its position is not the final result." "Zo described the reset." :after #("ask-plans") :pattern "ask ?thing about the reset")
 (Beat "detail-agreement" "detail-agreement" blythe.id "Blythe says both players proposed a change and agreed to accept either new rule for one turn. Farah helps hold the chosen card but does not choose the rule for them. The players make the actual moves; agreement alone does not move a counter." "Blythe described the players' agreement." :after #("ask-plans") :pattern "ask ?thing about the agreement")
 (Beat "detail-note" "detail-note" farah.id "Farah can write the chosen rule and final counter positions after the two moves. The note should distinguish red at its end from both colors at their middle places. It should not name a final result before the players have made the moves." "Farah described the turn note." :after #("ask-plans") :pattern "ask ?thing about the note")
 (Beat "detail-choice" "detail-choice" zo.id "Zo compares the new rules. Free moves let the players finish red by using both moves on it, leaving blue at the start. One move each moves both colors to their middle places, but neither reaches an end. The chosen rule changes what they can do on the second move." "Zo compared the two rule changes." :after #("ask-plans") :pattern "ask ?thing what the revised rules change")
 ) :rooms [road.id room.id] :cast {farah.id road.id zo.id road.id blythe.id road.id} :props {rail.id room.id clip.id rail.id table None rs None rm None re None bs None bm None be None red None blue None old None free None share None note None check None}
 :local {rail.id (Entity "feature" "the Queue Rail" #("queue rail" "rail") "The public Board Room rail for a rule card.") table (Entity "feature" "the counter game table" #("game table" "table") "A table with separate places for red and blue.") rs (Entity "feature" "the red start place" #("red start") "The red starting place.") rm (Entity "feature" "the red middle place" #("red middle") "The place one move from the red start.") re (Entity "feature" "the red end place" #("red end") "The place two moves from the red start.") bs (Entity "feature" "the blue start place" #("blue start") "The blue starting place.") bm (Entity "feature" "the blue middle place" #("blue middle") "The place one move from the blue start.") be (Entity "feature" "the blue end place" #("blue end") "The place two moves from the blue start.") red (Entity "feature" "the red game counter" #("red counter") "The red counter for the game.") blue (Entity "feature" "the blue game counter" #("blue counter") "The blue counter for the game.") old (Entity "feature" "the first rule card" #("first rule card" "old card") "The starting rule: one move total.") free (Entity "feature" "the free-move rule card" #("free rule card") "Two moves may both use one counter.") share (Entity "feature" "the one-each rule card" #("one each card") "Two moves: one for each counter.") check (Entity "feature" "the game position check" #("position check" "check card") "A check of the played turn and counter places.") note (Entity "feature" "the game turn note" #("turn note" "note") "Farah's note of the chosen rule and actual moves.")}
 :fixtures [rail.id clip.id table rs rm re bs bm be red blue old free share check note] :open-holders {rail.id "on" clip.id "in" table "on" rs "on" rm "on" re "on" bs "on" bm "on" be "on"} :aliases {farah.id #("farah") zo.id #("zo") blythe.id #("blythe") clip.id #("spring clip" "clip")}
 :answers {"what rule did the players agree" current-rule "where are the counters now" position-answer "where is the red counter" (fn [w] (at-item w red)) "where is the blue counter" (fn [w] (at-item w blue)) "where is the spring clip" (fn [w] (at-item w clip.id))} :village v))
(defclass QueueRuleTurn [story-type] (defn description [self item] (cond (and (= item note) (in "free-end" self.story)) "Two free moves took red to its end; blue stayed at its start." (and (= item note) (in "share-end" self.story)) "One move each took red and blue to their middle places." (and (= item check) (in "free-end" self.story)) "Red is at its end and blue is at its start." (and (= item check) (in "share-end" self.story)) "Red and blue are both at their middle places." True (.description (super) item))))
(setv borrowed "queue-rule-zo-correction" correction-rest "queue-rule-correction-rest"
      last-turn "queue-rule-last-turn-rest" pending "queue-rule-red-move-waits")
(defn correction-use [w]
 (if (in "show-piece-correction" w.story)
   (+ "Farah wrote a separate record of the finished turn. "
      (cond
        (in "finish-blue-first" w.story) "The earlier result is at its own rest. Blue moved first this time. Red is still waiting."
        (in "finish-counter-display" w.story) "Both counters are at their middle places beside the record."
        (in "move-blue-first" w.story) "Blue moved first this time. The record of the earlier turn stays at its own rest."
        (in "reset-after-correction" w.story) "The earlier result is at its own rest. Both counters are at their starts."
        True "Blythe used Zo's four-piece count as an example of recording what happened."))
   "Zo has yet to show the piece correction to Blythe."))
(defclass QueueWithCorrection [QueueRuleTurn]
 (setv import-views {#("primrose-dian-pencil-correction" addendum)
         (ItemView borrowed (Entity "item" "Zo's piece correction" #("piece correction" "borrowed correction") "CHECKED FOUR PIECES. Zo wrote this after counting the paper game pieces."))}
       entities (| QueueRuleTurn.entities
         {correction-rest (Entity "feature" "the correction rest" #("correction rest") "Blythe can set Zo's card here while they talk.")
          last-turn (Entity "feature" "the earlier turn rest" #("earlier turn rest") "Farah keeps records of turns that have ended here.")
          pending (Entity "feature" "the red move card" #("red move card") "RED STILL TO MOVE in this turn.")})
       starting-positions (| QueueRuleTurn.starting-positions {correction-rest None last-turn None pending None})
       fixtures (| QueueRuleTurn.fixtures #{correction-rest last-turn pending})
       open-holders (| QueueRuleTurn.open-holders {correction-rest "on" last-turn "on"})
       answers (| QueueRuleTurn.answers {"what did zo's correction change" correction-use})
       linked-outcomes {"story"
         {"finish-counter-display" #("played-turn-stays-out" "Both counters and the record stay out for the next player.")
          "finish-blue-first" #("blue-first-red-waits" "Blue has made the first move, and the card by red shows whose move comes next.")}}
       beats (+ QueueRuleTurn.beats #(
         (Beat "show-piece-correction" "show-piece-correction" blythe.id
          "Blythe reads Zo's correction. 'Four pieces. That's what you counted.' She points to the two counters at their middle places. 'Could we write where these ended too? Then we could try another turn without losing the first one.' Farah writes the result on her turn note and leaves Zo's borrowed card on its own rest. The rule card stays on the rail."
          "Zo's correction prompted Farah to keep a separate record of the completed turn."
          :after #("share-second") :carry #(borrowed) :group "share-close"
          :pattern "show the piece correction to ?thing"
          :reveal #(#(correction-rest table) #(borrowed correction-rest) #(note table)))
         (Beat "choose-counter-display" "choose-counter-display" blythe.id
          "Blythe wants the next visitor to see where both counters ended. 'Leave this turn out for them,' she says. The counters are still at their middles and Farah has the written result to set beside them."
          "Blythe chose to leave the completed turn for the next player."
          :after #("show-piece-correction") :group "correction-choice" :pattern "choose to show the finished turn with ?thing")
         (Beat "finish-counter-display" "finish-counter-display" farah.id
          "Farah sets the position check beside both middle places. It matches what a visitor can see. Blythe lifts Zo's correction from its rest and hands it back to you. 'Tell Zo we kept ours too.'"
          "Farah left the finished turn on view and Blythe sent Zo's correction back with the visitor."
          :after #("choose-counter-display") :pattern "set out the finished turn with ?thing"
          :reveal #(#(check table) #(borrowed "pack")))
         (Beat "choose-blue-first" "choose-blue-first" blythe.id
          "'Could blue go first this time?' Blythe asks. Zo reads the clipped one-each rule again. It gives both counters a move, so they agree to start with blue and leave red's move for the next player. Both counters are still at their middles until they reset."
          "Zo and Blythe agreed to try blue first under the same one-each rule."
          :after #("show-piece-correction") :group "correction-choice" :pattern "choose to try blue first with ?thing")
         (Beat "reset-after-correction" "reset-after-correction" farah.id
          "Farah moves the written result to its own rest. Zo and Blythe move red and blue back to their start places. Blythe touches blue. 'Ready when you are.' Nobody has played a move in this turn yet."
          "The earlier result was set apart and both counters returned to their starts."
          :after #("choose-blue-first") :pattern "set the counters back with ?thing"
          :reveal #(#(last-turn table) #(note last-turn) #(red rs) #(blue bs)))
         (Beat "move-blue-first" "move-blue-first" blythe.id
          "Blythe moves blue one place to its middle. Red stays at its start. Zo sets a small card by red: RED STILL TO MOVE. Farah points to the earlier result on its own rest. A visitor can read how the first turn ended while the new one waits."
          "Blue moved one place in the new turn, and red's move was left for the next player."
          :after #("reset-after-correction") :pattern "play blue first with ?thing"
          :reveal #(#(blue bm) #(pending rs)))
         (Beat "finish-blue-first" "finish-blue-first" farah.id
          "Farah checks the red move card at the red starting place. 'That player has a turn waiting,' she says. Blythe hands you Zo's correction. 'I wanted to see how you left the old count where it made sense. Now I can leave mine that way too.'"
          "The same correction went back to the visitor and the new turn stopped after blue's first move."
          :after #("move-blue-first") :pattern "leave the red move for later with ?thing"
          :reveal #(#(borrowed "pack"))))))
 (defn description [self item]
  (cond
   (and (= item note) (in "show-piece-correction" self.story)) "EARLIER TURN. One move each took red and blue to their middle places."
   (and (= item check) (in "finish-counter-display" self.story)) "FINISHED TURN. Red and blue are both at their middle places."
   True (.description (super) item)))
 (defn take [self item]
  (when (and (= item borrowed) (= (.get self.positions item) correction-rest))
    (raise (RuleError "Blythe will give back Zo's correction when the turn is ready.")))
  (.take (super) item)))
(setv story-type QueueWithCorrection)
(setv walkthroughs {"free-end" #("ask farah about the counter turn" "go to meadow board room" "read the first rule with zo" "play the one move with zo" "ask zo about another turn" "ask blythe about sharing moves" "reset the game turn with zo" "ask farah about the revised rules" "choose the free moves with zo" "make the first free move with zo" "make the second free move with blythe" "finish the free turn with farah") "share-end" #("ask farah about the counter turn" "go to meadow board room" "read the first rule with zo" "play the one move with zo" "ask zo about another turn" "ask blythe about sharing moves" "reset the game turn with zo" "ask farah about the revised rules" "choose one move each with blythe" "make the first shared move with zo" "make the second shared move with blythe" "finish the shared turn with farah")})
(setv optional-walkthroughs {"share-end" #("ask farah about the counter turn" "go to meadow board room" "read the first rule with zo" "play the one move with zo" "ask zo about another turn" "ask blythe about sharing moves" "reset the game turn with zo" "ask farah about the revised rules" "ask farah about the queue rail" "ask farah about the spring clip" "ask zo about the first turn" "ask zo about free moves" "ask blythe about one move each" "ask zo about the red places" "ask blythe about the blue places" "ask farah about the rule cards" "ask zo about the reset" "ask blythe about the agreement" "ask farah about the note" "ask zo what the revised rules change" "choose one move each with blythe" "make the first shared move with zo" "make the second shared move with blythe" "finish the shared turn with farah")})
(when (and (= __name__ "__main__") (in "--play" sys.argv)) (play-connected story-type))
