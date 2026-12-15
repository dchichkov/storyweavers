"A game whose players decide how a turn ends."
(import sys)
(import storylisps.adventures.network [ItemView])
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.rules [RuleError])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item play-connected])
(setv village (Village) hall (village.fact "dove-parish-hall") nook (village.fact "dove-parish-hall-tea-nook")
      bell (village.fact "dove-parish-hall-bell-rope") marker (village.fact "dove-parish-hall-bell-rope-location-marker")
      nell (village.fact "nell-reed") jo (village.fact "jo-reed") ivo (village.fact "ivo-daw") em (village.fact "em-daw")
      street (village.one hall.id "street") mat "hall-game-mat" counters "hall-game-counters" rulecard "hall-game-rule-card" score "hall-game-score")
(setv cue "hall-loaned-turn-cue" rain-side "hall-cue-rain-side" sun-side "hall-cue-sun-side"
      start "hall-cue-start" middle "hall-cue-middle" home "hall-cue-home"
      rest "hall-cue-rest" cup "hall-cue-cup" spares "hall-cue-spares"
      first-counter "hall-cue-jo-counter" second-counter "hall-cue-ivo-counter")
(assert (= (get hall.fields "access") "public"))
(assert (= (get nook.fields "access") "public"))
(assert (= (get bell.fields "access") "public"))
(assert (hall.allowed? "manage" nell.id))
(assert (= (marker.one "owner") hall.id))
(assert (in em.id (ivo.targets "parent")))
(assert (in nell.id (jo.targets "parent")))
(setv entry-room street.id anchor-facts #("dove-parish-hall" "dove-parish-hall-tea-nook" "dove-parish-hall-bell-rope" "dove-parish-hall-bell-rope-location-marker" "nell-reed" "jo-reed" "ivo-daw" "em-daw"))
(defn outcome-answer [w]
 (cond (in "cue-finish" w.story) "Jo and Ivo picked up the round at Ivo's turn, then brought one counter each home. Em returned Inez's card."
       (in "cue-ivo-first" w.story) "They picked up the round at Ivo's saved turn. The round has yet to finish."
       (in "cue-resume" w.story) "Both players are back at the table. Ivo has yet to make his saved move."
       (in "cue-pause" w.story) "Ivo called a pause. Neither player finished the round during the pause."
       (in "shared-finished" w.story) "Jo and Ivo won together by getting all four counters home. Each took four turns, and they could ask for a hint."
       (in "race-finished" w.story) "Jo and Ivo played their own routes. They agreed that a player can stop to think before moving; Ivo finished first."
       True "The children have not yet chosen and finished a round."))
(defn rule-answer [w]
 (cond (in "cue-game" w.story) "RAIN marks Jo's turn and SUN marks Ivo's. The card turns after a finished move and stays up during a pause."
       (in "shared-ready" w.story) "The counters belong to both players. They alternate turns, and a player may ask for a hint."
       (in "race-ready" w.story) "Each player has two counters. A player may pause to think, and the first to bring both home wins."
       (in "trial-finished" w.story) "The first trial showed that a fast call can interrupt a player's turn. The group is choosing a rule."
       True "The game rules are still being tried."))
(defn next-answer [w]
 (cond
  (in "cue-finish" w.story) "Both active counters are home. The round is over and the turn cue is back with you."
  (and (in "cue-pause" w.story) (not (in "cue-resume" w.story))) "SUN still faces up. The round is paused and Ivo has the next move when he is ready."
  (= (.get w.positions sun-side) mat) "SUN faces up. Ivo has the next move."
  (= (.get w.positions rain-side) mat) "RAIN faces up. Jo has the next move."
  True "They have yet to set the turn cue on the mat."))
(setv story-type
 (connected-story "A Turn to Think" street.id
  "At Dove Parish Hall, Nell has set aside a little time before tea. Jo and Ivo have a mat with four counters and a path of two squares. Ivo wants a race; Jo wants time to work out each move. Em has come with Ivo. Nell invites you all inside the public hall to try the game and agree on rules before other visitors arrive."
  "Try a round, hear both players, and make a game whose rules they can explain and change."
  {"shared-finished" #("shared-game" "The players have brought the counters home together.") "race-finished" #("thinking-race" "The players have finished a race with room to think.")}
  #((Beat "heard-invitation" "ask-invitation" nell.id
      "Nell opens the hall door. ‘The Tea Nook has a clear table and is open to visitors,’ she says. ‘Please leave the bell rope where it hangs. We are not using the bell to start the game.’ Jo has the mat rolled under one arm. Ivo rattles the four counters in a cup and asks if that sound can be the starting signal. ‘Let us agree inside,’ says Em."
      "Nell invited the group to the public Tea Nook and kept the bell rope in place." :pattern "ask ?thing where to play")
    (Beat "entered" "accept-hall" nell.id
      "You accept Nell's invitation. She leads the group into the Tea Nook and sets a clear space at the table. Jo unrolls the mat, while Ivo puts the counters in a row beside the starting square. Em keeps the cup so it will not roll onto the path. The group is ready for you to join them; the bell rope remains in its public place."
      "The group set out the game in the Tea Nook." :after #("heard-invitation") :reveal #(#(nell.id nook.id) #(jo.id nook.id) #(ivo.id nook.id) #(em.id nook.id) #(mat nook.id) #(counters mat)) :pattern "accept the invitation from ?thing")
    (Beat "heard-game" "ask-game" ivo.id
      "Ivo points from the start to the square marked home. ‘Move one counter one square each turn. First person to get two home wins.’ Jo asks who says when a turn is over. ‘The other person,’ Ivo says. Jo looks at the squares. ‘What if I am still choosing which counter?’ Ivo opens his mouth, then closes it. ‘We could try it and see.’"
      "Ivo proposed a race in which the other player calls the end of each turn." :after #("entered") :pattern "ask ?thing about the game")
    (Beat "try-first" "try-turn" mat
      "Jo moves one counter, then reaches for another to compare their places. Ivo says ‘done’ before Jo has decided. Jo pulls their hand back. ‘I wasn't moving that one yet.’ Ivo says he thought a touch meant a move. Em asks them to leave the counters as they are so they can describe exactly where the confusion started."
      "The first trial stopped when Ivo called done while Jo was still choosing." :after #("heard-game") :pattern "try a turn on ?thing")
    (Beat "hear-jo" "ask-jo" jo.id
      "‘I like choosing between the two,’ Jo says. ‘I need to touch a counter to see which square comes next. When someone calls done, I feel I have to choose the first one.’ Ivo asks whether Jo wants unlimited time. ‘I want to know I can say when I'm ready. We can agree on a pause if the game takes too long.’"
      "Jo wants to inspect choices and say when their move is ready." :after #("try-first") :pattern "ask ?thing what went wrong")
    (Beat "hear-ivo" "ask-ivo" ivo.id
      "Ivo puts the cup down. ‘I like the rush of a race. I thought calling done made it fair because both of us got the same quick turn.’ Jo asks, ‘Does it have to be quick to be fair?’ Ivo considers the counters. ‘Maybe we can both have time to think and still see who gets home first.’"
      "Ivo wants the excitement of a race and is willing to change the turn rule." :after #("hear-jo") :pattern "ask ?thing what he likes")
    (Beat "trial-finished" "try-pause" ivo.id
      "You suggest that the player says ‘ready’ before moving, then says ‘done’ after the move. Ivo tries it. He touches both counters and chooses the farther one. Jo waits without calling. Ivo says ‘done’ and gives Jo the turn. ‘That still feels like a race,’ he says. Jo tries the same rule and is able to compare both choices."
      "Both players tested saying ready and done for their own turns." :after #("hear-ivo") :pattern "try a pause with ?thing")
    (Beat "hear-choice" "ask-options" em.id
      "Em asks whether the counters need to belong to separate players. Jo suggests a shared game: four counters to bring home, with the players taking turns and offering hints only when asked. Ivo likes the idea of trying that, though he still wants a race. Nell says there is time for one full game now and another after tea. Both children agree to choose the first together."
      "The children can play a thinking race or bring all four counters home together." :after #("trial-finished") :pattern "ask ?thing about another way to play")
    (Beat "ask-bell" "ask-bell" nell.id
      "Ivo asks if the hall bell can announce the winner. Nell points to the public bell rope. ‘It is there for people using the hall, but a sudden bell would surprise the visitors coming for tea. Let's leave it alone for this round.’ Jo suggests saying the result together instead. Ivo tries ‘all four home’ in a normal voice, and Em can hear him from the doorway. The rope remains hanging where it was."
      "Nell and the children chose a spoken finish and left the hall bell rope alone." :after #("hear-choice") :pattern "ask ?thing about the bell")
    (Beat "ask-hints" "ask-hints" jo.id
      "Jo explains that a hint can be useful after a player has had time to look. ‘If someone tells me before I ask, I stop trying my own idea.’ Ivo says he sometimes wants help straight away. They decide either player can ask, and the other may answer, but no hint is required. Em suggests trying that rule in a practice turn rather than assuming it works."
      "Both players may ask for a hint, and either can choose to play without one." :after #("hear-choice") :pattern "ask ?thing about hints")
    (Beat "ask-race" "ask-race" ivo.id
      "Ivo remembers a race where the players kept moving whenever they wished. ‘I couldn't see which counter had moved, and then we argued about it.’ Jo asks if a turn after each move would help. Ivo lines two counters up and tries alternating with Jo. They can both follow the moves, even when one takes a little longer to choose."
      "Ivo found alternating turns easier to follow than simultaneous moves." :after #("hear-choice") :pattern "ask ?thing about his other race")
    (Beat "ask-break" "ask-break" em.id
      "Em asks what a player can do if they need to stop before the end. Ivo offers to leave the counters exactly where they are. Jo adds that the player whose turn is next can put a finger beside the start of the path, away from the counters. They try the sign and agree that a pause needs no explanation. Nell keeps the doorway clear so anyone can leave the table without moving the game."
      "The players can pause, leave the counters in place, and mark whose turn comes next." :after #("hear-choice") :pattern "ask ?thing about taking a break")
    (Beat "check-path" "check-path" mat
      "You follow the squares from start to home with a finger. One square has a small mark that Ivo thought meant ‘miss a turn’. Jo thought it was a smudge. Ivo admits that he made it while drawing the path and never made a rule for it. They agree it is just a mark today. Nell writes that down so the next visitor does not have to guess."
      "The stray mark is not a penalty; the players agreed it has no rule today." :after #("hear-choice") :pattern "check the path on ?thing")
    (Beat "check-end" "ask-end" nell.id
      "Nell asks how everyone will know a game is over. Ivo points at home; Jo asks what happens to a counter already there. ‘It stays there,’ Ivo says. Em suggests saying the end aloud so a visitor joining late can follow. The children agree to say either ‘both mine are home’ or ‘all four are home’, depending on which game they choose."
      "A finished counter stays home, and the players will say when the game ends." :after #("check-path") :pattern "ask ?thing how a game ends")
    (Beat "write-rules" "write-rules" jo.id
      "Jo writes the shared points on a card: a player chooses a counter, says ready, moves it one square, and says done. Ivo adds that the stray mark has no penalty. Nell reads the card back while Em follows with a counter. When Em reaches home, Jo points out the final rule: it stays there. They put all four counters back at the start for the real game."
      "The common rules are written and the four counters are reset." :after #("check-end") :reveal #(#(rulecard mat)) :pattern "write the rules with ?thing")
    (Beat "race-ready" "choose-race" ivo.id
      "You suggest the thinking race. Jo and Ivo each choose two counters. Ivo wants to rattle the cup at the start; Jo asks for a quiet count instead. They agree that Em will hold up three fingers, then lower them one at a time. ‘Ready doesn't mean hurry,’ Ivo says, testing the words. Jo nods and puts a hand beside the first counter."
      "Each player chose two counters and agreed to a quiet start and unhurried turns." :after #("write-rules") :group "game" :pattern "choose the race with ?thing")
    (Beat "race-trial" "practice-race" jo.id
      "Em lowers three fingers. Jo touches both counters, says ‘ready’, and moves one. Ivo waits until Jo says ‘done’ before taking his turn. ‘I nearly called for you,’ he admits. ‘I could see the square I wanted you to choose.’ Jo smiles. ‘You can tell me after my move.’ They reset for the full race."
      "The players practiced waiting and reset the race." :after #("race-ready") :pattern "practice the race with ?thing")
    (Beat "race-finished" "play-race" mat
      "The counters move along the squares in turns. Jo pauses to compare two moves; Ivo waits. Later Ivo pauses too, and Jo keeps quiet. Ivo gets his second counter home one turn before Jo. ‘Both mine are home,’ he says. Jo moves their last counter on the next turn. They shake hands, and Ivo asks if the shared game can be next after tea."
      "Ivo won the race by one turn, with both players able to pause." :after #("race-trial") :reveal #(#(score mat)) :pattern "play the race on ?thing")
    (Beat "shared-ready" "choose-shared" jo.id
      "You suggest bringing all four counters home together. Jo and Ivo arrange them in one row. ‘Can I suggest a move?’ Ivo asks. Jo says yes if the player asks for help first. Ivo agrees, and Em offers to count their turns on a scrap of paper so they can check that each has played four times."
      "The players chose shared counters, alternating turns, and hints only when requested." :after #("write-rules") :group "game" :pattern "choose the shared game with ?thing")
    (Beat "shared-trial" "practice-shared" ivo.id
      "Ivo takes the first turn and asks Jo for a hint. ‘Move the counter nearest home,’ Jo says. Ivo does, then says ‘done’. On Jo's turn Ivo begins to speak and catches himself. Jo asks for no hint this time. They reset the counters and Em sets aside the practice count, ready to count the real turns."
      "The children practiced asking before giving a hint and reset the game." :after #("shared-ready") :pattern "practice sharing with ?thing")
    (Beat "shared-finished" "play-shared" mat
      "Jo and Ivo alternate moves. Each asks for one hint and makes one choice alone. When the last counter reaches home, Jo says, ‘All four are home.’ Em shows the count: four turns each. Ivo sets the cup beside the mat. ‘We did it together. Can we race after tea?’ Jo agrees, provided they keep the rule about saying when a move is done."
      "The children brought all four home, taking four turns each." :after #("shared-trial") :reveal #(#(score mat)) :pattern "play the shared game on ?thing"))
  :rooms [street.id hall.id nook.id] :cast {nell.id street.id jo.id street.id ivo.id street.id em.id street.id}
  :props {mat None counters None rulecard None score None rain-side None sun-side None start None
          middle None home None rest None cup None spares None first-counter None second-counter None}
  :local {mat (Entity "feature" "the game mat" #("mat" "path") "Two squares from start to home.") counters (Entity "item" "the four counters" #("counters") "Four small counters for the path.") rulecard (Entity "item" "the rule card" #("card") "The rules agreed by the players.") score (Entity "item" "the turn count" #("count") "A record of the finished round.")
          rain-side (Entity "feature" "the rain side" #("rain side") "RAIN. Jo can move when ready.")
          sun-side (Entity "feature" "the sun side" #("sun side") "SUN. Ivo can move when ready.")
          start (Entity "feature" "the starting square" #("start square") "A square for counters before either step.")
          middle (Entity "feature" "the middle square" #("middle square") "A square one move from home.")
          home (Entity "feature" "the home square" #("home square") "The last square. A counter that reaches it can rest here.")
          rest (Entity "feature" "the pause seat" #("pause seat") "A seat beyond the board that leaves the way clear.")
          cup (Entity "feature" "Em's counter cup" #("counter cup") "Em's cup at the side of the board.")
          spares (Entity "feature" "the two spare game counters" #("spare counters") "Two of the four game counters, waiting in Em's cup.")
          first-counter (Entity "feature" "Jo's active counter" #("jos counter" "first counter") "The counter Jo is moving in this round.")
          second-counter (Entity "feature" "Ivo's active counter" #("ivos counter" "second counter") "The counter Ivo is moving in this round.")}
  :fixtures [mat counters rulecard score rain-side sun-side start middle home rest cup spares first-counter second-counter]
  :open-holders {mat "on" start "on" middle "on" home "on" rest "on" cup "in"}
  :aliases {nell.id #("nell") jo.id #("jo") ivo.id #("ivo") em.id #("em")}
  :answers {"how did the game end" outcome-answer "what are the rules" rule-answer "whose turn is next" next-answer
            "where is the rule card" (fn [w] (at-item w rulecard)) "where is the turn count" (fn [w] (at-item w score)) "what happened in the first trial" (fn [w] (if (in "try-first" w.story) "Ivo called done while Jo was still choosing a counter." "The first trial has not yet taken place."))} :village village))
(defclass HallTurnCue [story-type]
 (setv import-views {#("hazelcross-inez-echo" "inez-two-sided-turn-cue")
        (ItemView cue (Entity "item" "Inez's turn cue" #("turn cue" "two sided cue")
         "Inez's spare turn card. One side shows RAIN and the other shows SUN. The two sides can mark separate turns."))}
       linked-outcomes {"story" {"cue-finish" #("the-round-picks-up-again" "The picture on Inez's card helps the players pick up the round after a break.")}}
       beats (+ story-type.beats #(
        (Beat "cue-game" "cue-game" jo.id
         "You lend Inez's turn cue to Jo. Jo chooses rain and Ivo chooses sun. They agree to leave the next player's side up, even if that player wants a break. Each sets one counter at the start for a short round. Em leaves the other two in the cup. Jo puts the cue down with RAIN facing up."
         "Jo starts with RAIN up and both active counters at the start."
         :after #("write-rules") :group "game" :carry #(cue) :pattern "try the two sided cue with ?thing"
         :reveal #(#(cue mat) #(rain-side mat) #(start mat) #(middle mat) #(home mat) #(rest nook.id)
                   #(cup nook.id) #(spares cup) #(counters None) #(first-counter start) #(second-counter start)))
        (Beat "cue-jo-first" "cue-jo-first" jo.id
         "Jo says ‘Ready’, moves one counter to the middle square, and says ‘Done’. Jo turns Inez's card over to SUN. Ivo has yet to touch his starting counter."
         "Jo moved to the middle. SUN now marks Ivo's turn."
         :after #("cue-game") :pattern "move the first counter to the middle with ?thing"
         :reveal #(#(first-counter middle) #(rain-side None) #(sun-side mat)))
        (Beat "cue-pause" "cue-pause" ivo.id
         "Ivo looks at his counter. ‘Can I stop for a minute?’ Jo says yes and points to SUN. Ivo steps away from the table to the pause seat. Both counters stay in their squares. No one turns the cue or uses the bell."
         "Ivo paused before moving. The sun picture stayed up."
         :after #("cue-jo-first") :pattern "leave the sun side up with ?thing"
         :reveal #(#(ivo.id rest)))
        (Beat "cue-resume" "cue-resume" em.id
         "Ivo comes back to the mat. Em asks whose turn they saved. Ivo reads the sun side and points to his counter at the start. Jo points to the middle square. ‘My turn is done. You haven't moved yours yet.’ Both leave the counters where they are while they check."
         "The players used Inez's cue to recover Ivo's unfinished turn without moving the counters."
         :after #("cue-pause") :pattern "read the saved turn with ?thing" :reveal #(#(ivo.id nook.id)))
        (Beat "cue-ivo-first" "cue-ivo-first" ivo.id
         "Ivo says ‘Ready’ and moves his counter from the start to the middle beside Jo's. Then he says ‘Done’ and turns the card to RAIN. Jo waits for the turn of the card before reaching for a counter."
         "Ivo took the saved move. Both active counters are in the middle."
         :after #("cue-resume") :pattern "move the second counter to the middle with ?thing"
         :reveal #(#(second-counter middle) #(sun-side None) #(rain-side mat)))
        (Beat "cue-jo-home" "cue-jo-home" jo.id
         "Jo moves the first counter home and turns the cue to SUN. ‘Mine is home. Yours still has a turn,’ Jo says. Ivo leaves Jo's counter where it is."
         "Jo's counter reached home. SUN marks the last move."
         :after #("cue-ivo-first") :pattern "bring the first counter home with ?thing"
         :reveal #(#(first-counter home) #(rain-side None) #(sun-side mat)))
        (Beat "cue-finish" "cue-finish" ivo.id
         "Ivo moves the second counter home and says ‘Done’. Em counts two moves for each player and writes that Ivo kept his turn through the break. The spare counters stay in the cup. Em gives you Inez's card and Jo leaves the played counters side by side at home."
         "Jo and Ivo picked up the saved turn, brought both counters home, and returned the cue."
         :after #("cue-jo-home") :pattern "bring the second counter home with ?thing"
         :reveal #(#(second-counter home) #(sun-side None) #(score mat) #(cue "pack"))))))
 (defn take [self item]
  (when (and (= item cue) (= (.get self.positions item) mat))
   (raise (RuleError "The players are using the turn cue. Em will return it when the round is over.")))
  (.take (super) item))
 (defn description [self item]
  (cond
   (and (= item cue) (= (.get self.positions rain-side) mat)) "Inez's card rests with RAIN facing up."
   (and (= item cue) (= (.get self.positions sun-side) mat)) "Inez's card rests with SUN facing up."
   (and (= item score) (in "cue-finish" self.story)) "TWO MOVES EACH. IVO KEPT HIS TURN THROUGH THE BREAK."
   True (.description (super) item))))
(setv story-type HallTurnCue)
(setv walkthroughs {"race-finished" #("ask nell where to play" "accept the invitation from nell" "go to dove parish hall" "go to tea nook" "ask ivo about the game" "try a turn on mat" "ask jo what went wrong" "ask ivo what he likes" "try a pause with ivo" "ask em about another way to play" "check the path on mat" "ask nell how a game ends" "write the rules with jo" "choose the race with ivo" "practice the race with jo" "play the race on mat")
                    "shared-finished" #("ask nell where to play" "accept the invitation from nell" "go to dove parish hall" "go to tea nook" "ask ivo about the game" "try a turn on mat" "ask jo what went wrong" "ask ivo what he likes" "try a pause with ivo" "ask em about another way to play" "check the path on mat" "ask nell how a game ends" "write the rules with jo" "choose the shared game with jo" "practice sharing with ivo" "play the shared game on mat")})
(setv optional-walkthroughs {"shared-finished" #("ask nell where to play" "accept the invitation from nell" "go to dove parish hall" "go to tea nook" "ask ivo about the game" "try a turn on mat" "ask jo what went wrong" "ask ivo what he likes" "try a pause with ivo" "ask em about another way to play" "ask nell about the bell" "ask jo about hints" "ask ivo about his other race" "ask em about taking a break" "check the path on mat" "ask nell how a game ends" "write the rules with jo" "choose the shared game with jo" "practice sharing with ivo" "play the shared game on mat")})
(when (and (= __name__ "__main__") (in "--play" sys.argv)) (play-connected story-type))
