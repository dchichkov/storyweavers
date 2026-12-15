"Nia and Ned decide what happens to a game at the shelter."
(import sys)
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.adventures.network [ItemView])
(import storylisps.rules [RuleError])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item play-connected])
(setv v (Village) bench (v.fact "gravel-bus-shelter-bench-end") brush (v.fact "gravel-bus-shelter-bench-end-bench-brush") shelter (v.one bench.id "building") road (v.one shelter.id "street") bina (v.fact "bina-gray") nia (v.fact "nia-gray") ned (v.fact "ned-lloyd") game "bench-game-card" token "bench-game-counter" first "bench-game-first-place" second "bench-game-second-place" tray "bench-game-side-tray" seat "bench-game-seat-place" box "bench-game-box" note "bench-game-note")
(assert (= (get bench.fields "access") "public"))
(assert (= (get shelter.fields "access") "public"))
(assert (= (brush.one "owner") shelter.id))
(assert (= (brush.one "kept-at") bench.id))
(assert (brush.allowed? "shift" bina.id))
(assert (shelter.allowed? "manage" bina.id))
(assert (in nia.id (bina.targets "child")))
(setv entry-room road.id anchor-facts #("gravel-bus-shelter-bench-end" "gravel-bus-shelter-bench-end-bench-brush" "gravel-bus-shelter" "gravel-cross" "bina-gray" "nia-gray" "ned-lloyd"))
(setv pocket "bench-enzo-pocket")
(defn game-answer [w] (cond (in "side-turn" w.story) "Nia moved the counter from first to second on the game card in the side tray; Ned had the bench end." (in "pause-choice" w.story) "Nia put the unfinished game card and counter in the box so Ned could use the bench end." (in "first-turn" w.story) "Nia placed the counter at the first place; the second turn has not happened." True "Nia has not yet played the first turn."))
(defn plan-answer [w] (cond (in "move-choice" w.story) "Nia chose to move the game to the side tray so Ned can sit and she can finish." (in "pause-choice" w.story) "Nia chose to pause the game and put it in the box so Ned can sit." True "Nia has not yet chosen how to clear the bench end."))
(setv story-type (connected-story "A Game Beside the Bench" road.id
 "Nia is playing a two-place counter game at the public Gravel Bus Shelter. Ned arrives and asks to sit at the Bench End. Bina helps them make room: Nia can move the game to a side tray and finish its second turn, or put it in a box and pause. Both plans leave Ned a seat and preserve which turn has already happened."
 "Learn the small game, hear Ned's request, and help Nia choose how to clear the seat."
 {"side-end" #("game-finished-beside-seat" "Nia finishes the game in the side tray while Ned sits.") "pause-end" #("game-paused-for-seat" "Nia puts the unfinished game away while Ned sits.")}
 #((Beat "heard" "ask-game" bina.id
 "On Gravel Cross, Bina says Nia is trying a small counter game in the public bus shelter. The game uses the Bench End for a moment, not the whole shelter. Bina tends the shelter and invites you in to watch. The shelter's own bench brush stays where it belongs; it is not a game piece."
 "Bina invited the visitor to watch Nia's game." :reveal #(#(bina.id shelter.id) #(nia.id shelter.id) #(bench.id shelter.id) #(game bench.id) #(first game) #(second game) #(token nia.id) #(tray shelter.id) #(seat bench.id) #(box shelter.id)) :pattern "ask ?thing about the bench game")
 (Beat "hear-rule" "ask-rule" nia.id
 "Nia shows the game card with a first place and a second place. 'First I put the counter here. On the next turn I move it there,' she says. Bina repeats the rule back, and Nia confirms it. The counter starts in Nia's hand; neither place has been played yet."
 "Nia explained a two-place counter rule." :after #("heard") :pattern "ask ?thing about the game rule")
 (Beat "first-turn" "play-first" nia.id
 "Nia puts the counter at the first place on the card. 'That was the first turn,' she says. Bina points to the second place and asks whether the counter has reached it yet. 'Not yet,' Nia says. The card remains at the bench end."
 "Nia placed the counter at the first place." :after #("hear-rule") :reveal #(#(token first) #(ned.id shelter.id)) :pattern "play the first turn with ?thing")
 (Beat "hear-ned" "ask-ned" ned.id
 "Ned arrives and asks whether he can sit at the Bench End. Nia says she wants to finish her game, but she does not want Ned to stand while the card occupies the seat. Bina offers a side tray or an open box. Ned says either is fine if he has a clear place to sit."
 "Ned asked for the seat and Nia explained her unfinished turn." :after #("first-turn") :pattern "ask ?thing about sitting")
 (Beat "tray-trial" "try-tray" nia.id
 "Nia lifts the game card, with the counter still at the first place, and sets it in Bina's side tray. The card sits inside the tray. Ned can see the counter has not made its second move. Nia leaves the card there while they inspect this trial."
 "Nia placed the unfinished game in the tray for a check." :after #("hear-ned") :reveal #(#(game tray)) :pattern "try the side tray with ?thing")
 (Beat "check-plans" "check-plans" bina.id
 "Bina and Nia check the card in the side tray and see that the counter remains at the first place. Nia returns the card to the bench while they choose. Or Nia can put the card and counter in the box and pause before the second turn. Nia wants to choose; Ned says he can sit as soon as either plan clears the bench."
 "Bina checked the tray and explained the pause." :after #("tray-trial") :reveal #(#(game bench.id)) :pattern "check the two game plans with ?thing")
 (Beat "move-choice" "move-game" nia.id
 "Nia chooses the side tray. She lifts the whole card with its counter still at the first place and sets it in the tray. Bina checks the Bench End is clear; Ned sits there. Nia has not made the second move yet, and the box stays empty."
 "Nia moved the unfinished game to the side tray and Ned sat." :after #("check-plans") :group "plan" :reveal #(#(game tray) #(ned.id seat)) :pattern "move the game to the tray with ?thing")
 (Beat "side-turn" "play-second" nia.id
 "Nia moves the counter from the first place to the second on the card in the tray. Ned watches from the bench and repeats the rule: one place first, the other on the next turn. Nia says the game is complete. The card stayed in the tray and Ned kept the seat."
 "Nia completed the second turn in the tray." :after #("move-choice") :reveal #(#(token second)) :pattern "play the second turn with ?thing")
 (Beat "side-end" "finish-side" bina.id
 "Bina writes that Nia completed both turns, with the second in the side tray, while Ned used the bench end. The note stays by the tray. Nia leaves the counter at the second place so another person can see the finished position. The shelter brush remains at the bench."
 "The completed game and seat are both available to inspect." :after #("side-turn") :reveal #(#(note tray)) :pattern "finish the side game with ?thing")
 (Beat "pause-choice" "pause-game" nia.id
 "Nia chooses to pause before the second turn. She puts the whole card, with the counter still at the first place, into the open box. Bina checks the Bench End is clear and Ned sits there. The side tray is not used; the counter has not moved to the second place."
 "Nia put the unfinished game in the box and Ned sat." :after #("check-plans") :group "plan" :reveal #(#(game box) #(ned.id seat)) :pattern "pause the game with ?thing")
 (Beat "pause-note" "note-pause" nia.id
 "Nia writes a small note: 'First place done; second place next.' She leaves it in the box beside the card. Ned reads it and says he can see where the game stopped. Nia says she may continue another time, but she has not promised when."
 "Nia recorded the unfinished second turn." :after #("pause-choice") :reveal #(#(note box)) :pattern "note the paused turn with ?thing")
 (Beat "pause-end" "finish-pause" bina.id
 "Bina checks that the card and note remain in the open box, with the counter at the first place. Ned remains seated at the cleared bench end. Nia kept the state of her game for later; no one claims the second turn happened. The shelter's bench brush stays at its own place."
 "The unfinished game is safely paused and Ned has the seat." :after #("pause-note") :pattern "finish the paused game with ?thing")
 (Beat "detail-bench" "detail-bench" bina.id "Bina tends the public Gravel Bus Shelter and its Bench End. Nia used that end briefly for a game card, but Ned asked to sit there. Bina can help clear the seat without taking the game away from Nia. The shelter's own bench brush remains at the bench for its usual work." "Bina described the Bench End." :after #("check-plans") :pattern "ask ?thing about the bench end")
 (Beat "detail-brush" "detail-brush" bina.id "The bench brush belongs to the shelter and is kept at the Bench End. Bina may shift or lend it, but has not offered it to take away. Nia's counter and card are separate from that brush. Clearing a game from a seat does not require moving the shelter's brush." "Bina explained the bench brush." :after #("check-plans") :pattern "ask ?thing about the bench brush")
 (Beat "detail-rule" "detail-rule" nia.id "Nia repeats the game rule: put the counter at the first place, then move it to the second on the next turn. She has already made the first move. The card can move while the counter stays where it is, so the group can tell a moved game from a completed second turn." "Nia repeated the two-place rule." :after #("check-plans") :pattern "ask ?thing about the two place rule")
 (Beat "detail-first" "detail-first" nia.id "Nia remembers placing the counter at the first place. That was one turn. The second place was still empty after it. Nia says the group considered finishing in the tray or leaving the counter at the first place in a box, then recording what actually happened." "Nia described the first turn." :after #("check-plans") :pattern "ask ?thing about the first turn")
 (Beat "detail-counter" "detail-counter" bina.id "Bina points to Nia's separate counter on the game card. Its place matters for the rule. The first place means the first move has happened; the second means Nia has made the next move. Carrying the card to a new holder does not by itself change the counter's place." "Bina described the counter." :after #("check-plans") :pattern "ask ?thing about the counter")
 (Beat "detail-tray" "detail-tray" bina.id "Bina shows the side tray. The game card fits inside, and Nia can move the whole card without moving the counter off its first place. The tray leaves the bench end free for Ned and gives Nia a place to finish. Bina will keep the tray clear of the shelter passage." "Bina described the side tray." :after #("check-plans") :pattern "ask ?thing about the side tray")
 (Beat "detail-box" "detail-box" nia.id "Nia shows the open game box. The card can wait inside with the counter at the first place. A note can say the second place is next. Closing the game for now is a choice to pause, not a claim that the second move has been played." "Nia described the box." :after #("check-plans") :pattern "ask ?thing about the game box")
 (Beat "detail-seat" "detail-seat" ned.id "Ned says he asked for the Bench End because he would like to sit while waiting. He does not need to take Nia's counter or decide her game. He accepts either a moved game or a pause if the bench end is clear. Bina asks him before placing anything else on the seat." "Ned described the seat request." :after #("check-plans") :pattern "ask ?thing about the seat")
 (Beat "detail-pause" "detail-pause" nia.id "Nia says pausing keeps the first move visible in the box but means she will not finish now. A note can say the second place is next. She may continue another time if she wants. The group should not invent a time or tell Ned that the second move already happened." "Nia described a pause." :after #("check-plans") :pattern "ask ?thing about pausing")
 (Beat "detail-note" "detail-note" bina.id "Bina says a note can describe the finished second turn in the tray or Nia's pause after the first turn. It should keep the card's actual counter place in mind. A note is a record, not the move itself; Nia must move the counter to play the second turn." "Bina described the note." :after #("check-plans") :pattern "ask ?thing about the note")
 (Beat "detail-shelter" "detail-shelter" ned.id "Ned says the Gravel Bus Shelter is public and Bina tends it. He can ask for a place to sit while Nia can choose what to do with her game. The group will leave room through the shelter. Ned does not claim the game or the shelter's brush just because he uses the bench." "Ned described the shelter." :after #("check-plans") :pattern "ask ?thing about the shelter")
 (Beat "detail-choice" "detail-choice" nia.id "Nia compares the plans. Moving the card to the side tray lets her finish the second turn while Ned sits, but takes a little room beside the bench. Putting it in the box gives Ned the same seat and pauses the game with its counter at the first place. Both clear the Bench End." "Nia compared the game plans." :after #("check-plans") :pattern "ask ?thing what the game plans change")
 ) :rooms [road.id shelter.id] :cast {bina.id road.id nia.id road.id ned.id road.id}
 :props {bench.id shelter.id brush.id bench.id game None token None first None second None tray None seat None box None note None}
 :local {bench.id (Entity "feature" "the Bench End" #("bench end" "bench") "The public shelter bench end Ned asked to use.") game (Entity "feature" "Nia's two-place game card" #("game card" "game") "A card with a first and second place for one counter.") token (Entity "item" "Nia's game counter" #("game counter" "counter") "One counter for Nia's two-place game.") first (Entity "feature" "the first game place" #("first place") "The place for the first turn.") second (Entity "feature" "the second game place" #("second place") "The place for the next turn.") tray (Entity "feature" "the side game tray" #("side tray" "tray") "A tray beside the bench for Nia's game.") seat (Entity "feature" "the clear bench seat" #("bench seat" "seat") "The place Ned can use after the game is moved.") box (Entity "feature" "the open game box" #("game box" "box") "A box for the game if Nia pauses.") note (Entity "item" "the game result note" #("game note" "note") "A note of the game position and plan.")}
 :fixtures [bench.id brush.id game token first second tray seat box note] :open-holders {bench.id "on" game "on" first "on" second "on" tray "in" seat "on" box "in"} :aliases {bina.id #("bina") nia.id #("nia") ned.id #("ned")}
 :answers {"what happened in nia's game" game-answer "what did nia choose for the game" plan-answer "where is the game counter" (fn [w] (at-item w token)) "where is the game card" (fn [w] (at-item w game)) "where is ned" (fn [w] (at-item w ned.id)) "where is the bench brush" (fn [w] (at-item w brush.id))} :village v))
(defclass BenchGame [story-type]
 (setv import-views {#("eastgate-dispatch-count" "enzo-folded-pocket")
     (ItemView pocket (Entity "item" "Enzo's folded pocket" #("folded pocket" "spare pocket") "The small open pocket Enzo tested with a paper strip."))}
       open-holders (| story-type.open-holders {pocket "in"})
       linked-outcomes {"story" {"finish-pocket" #("game-paused-with-pocket" "Ned has the seat. Nia kept the counter in Enzo's pocket beside the unfinished game.")}}
       beats (+ story-type.beats #(
 (Beat "test-pocket" "test-pocket" nia.id
  "You offer Enzo's now empty pocket. Nia sets it in the side tray, lifts her counter from the first place, and tries it inside. It fits flat. Nia leaves the counter in the pocket for you and Bina to see. ‘That was a fit test,’ she says. ‘My second turn still waits.’"
  "Nia tested the actual counter in Enzo's pocket." :after #("check-plans") :carry #(pocket)
  :reveal #(#(pocket tray) #(token pocket)) :pattern "test the pocket with ?thing")
 (Beat "restore-counter" "restore-counter" nia.id
  "Nia puts her counter back on the first place and hands you the empty pocket. Ned can see the second place is still empty. Nia says the pocket could keep the loose counter beside the card if she stops here."
  "The tested counter is back at first and the pocket is back in the pack." :after #("test-pocket")
  :reveal #(#(token first) #(pocket "pack")) :pattern "put the counter back with ?thing")
 (Beat "choose-pocket" "choose-pocket" nia.id
  "Nia chooses to pause. You offer her the pocket to keep, and she accepts it. Nia slides the card into the open box, puts the counter in the pocket beside it, and writes FIRST TURN DONE, SECOND TURN NEXT on a note. Bina checks the bench end is clear, and Ned sits."
  "Nia accepted the pocket and put the counter in it beside the card." :after #("restore-counter") :carry #(pocket)
  :group "plan" :reveal #(#(game box) #(pocket box) #(token pocket) #(note box) #(ned.id seat)) :pattern "leave the pocket with ?thing")
 (Beat "finish-pocket" "finish-pocket" bina.id
  "Bina reads Nia's note, then points to the counter in the pocket. ‘When you start again, first put it where you left off,’ she says. Nia points to the first place on the card. The second turn still waits. Ned keeps the seat, and Nia keeps the pocket with the game."
  "The unfinished game and its counter are together in the box." :after #("choose-pocket") :pattern "finish the pocket pause with ?thing")))
       answers (| story-type.answers
         {"what did the pocket test show" (fn [w] (cond
           (in "choose-pocket" w.story) "The counter now waits in the pocket beside the game card."
           (in "restore-counter" w.story) "The counter fit in the pocket and Nia put it back at the first place."
           (in "test-pocket" w.story) "The counter fits flat in the pocket; the second turn still waits."
           True "Nia has yet to check the counter in the pocket."))
          "what happened in nia's game" (fn [w] (cond
           (in "choose-pocket" w.story) "Nia played the first turn and paused. The counter waits in her pocket beside the card."
           (and (in "test-pocket" w.story) (not (in "restore-counter" w.story))) "Nia played the first turn, then lifted the counter to check its fit. The second turn still waits."
           True (game-answer w)))
          "what did nia choose for the game" (fn [w] (if (in "choose-pocket" w.story)
           "Nia chose to pause and keep the counter in Enzo's pocket beside the card." (plan-answer w)))}))
 (defn take [self item]
  (when (= item pocket)
   (cond
    (in "choose-pocket" self.story) (raise (RuleError "You gave the pocket to Nia."))
    (and (in "test-pocket" self.story) (not (in "restore-counter" self.story)))
     (raise (RuleError "Ask Nia to put the counter back first."))))
  (.take (super) item))
 (defn beat-blocker [self beat]
  (or (.beat-blocker (super) beat)
   (when (and (= beat.id "test-pocket") (or (in "move-choice" self.story) (in "pause-choice" self.story)))
    "Nia already chose how to clear the seat.")
   (when (and (in beat.id #("move-choice" "pause-choice")) (in "test-pocket" self.story) (not (in "restore-counter" self.story)))
    "Ask Nia to put the counter back first.")))
 (defn description [self item]
  (cond
   (and (= item note) (in "side-end" self.story)) "Nia completed both turns, with the second in the tray while Ned sat."
   (and (= item note) (in "choose-pocket" self.story)) "First turn done. The counter waits in the pocket. Second turn next."
   (and (= item note) (in "pause-end" self.story)) "First place done; second place next."
   True (.description (super) item))))
(setv story-type BenchGame)
(setv walkthroughs {"side-end" #("ask bina about the bench game" "go to gravel bus shelter" "ask nia about the game rule" "play the first turn with nia" "ask ned about sitting" "try the side tray with nia" "check the two game plans with bina" "move the game to the tray with nia" "play the second turn with nia" "finish the side game with bina") "pause-end" #("ask bina about the bench game" "go to gravel bus shelter" "ask nia about the game rule" "play the first turn with nia" "ask ned about sitting" "try the side tray with nia" "check the two game plans with bina" "pause the game with nia" "note the paused turn with nia" "finish the paused game with bina")})
(setv optional-walkthroughs {"pause-end" #("ask bina about the bench game" "go to gravel bus shelter" "ask nia about the game rule" "play the first turn with nia" "ask ned about sitting" "try the side tray with nia" "check the two game plans with bina" "ask bina about the bench end" "ask bina about the bench brush" "ask nia about the two place rule" "ask nia about the first turn" "ask bina about the counter" "ask bina about the side tray" "ask nia about the game box" "ask ned about the seat" "ask nia about pausing" "ask bina about the note" "ask ned about the shelter" "ask nia what the game plans change" "pause the game with nia" "note the paused turn with nia" "finish the paused game with bina")})
(when (and (= __name__ "__main__") (in "--play" sys.argv)) (play-connected story-type))
