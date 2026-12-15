"The Fourth Mark"
(import sys)
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story play-connected])

(setv village (Village)
      meera (village.fact "meera-patel") chalk (village.fact "meera-patel-chalk-box")
      home (village.one meera.id "home") kiran (village.fact "kiran-patel") usha (village.fact "usha-patel")
      room (village.fact "haw-lane-lunch-room") steps (village.one room.id "street")
      gorse (village.fact "gorse-way"))
(assert (= 15 (get meera.fields "age")))
(assert (in kiran.id (meera.targets "sibling")))
(assert (in usha.id (meera.targets "parent")))
(assert (= meera.id (chalk.one "owner")))
(assert (= (village.initial-placement chalk.id) #(home.id "shelf")))
(assert (chalk.allowed? "lend" meera.id))
(assert (not (chalk.allowed? "take" kiran.id)))
(assert (= "public" (get room.fields "access")))
(assert (room.allowed? "manage" usha.id))
(assert (in gorse.id (steps.targets "joins")))
(defn pattern-answer [w]
  (cond (in "finish-mark" w.story) "Five marks remain: dot, line, dot, line, dot, with a sixth place to try." (in "finish-words" w.story) "Four marks remain; Kiran can offer the spoken rule to the next player." (in "choose-mark" w.story) "Meera added a fourth line as the visual clue." (in "choose-words" w.story) "Meera chose a spoken rule and left the fourth place open." True "Meera has shown three marks, but no clue has been chosen."))
(defn fairness-answer [w]
  (cond (in "try-marks" w.story) "The first three marks fit more than one rule; Meera accepted that another answer could fit." True "The first three marks have not been tested."))
(defn chalk-answer [w]
  (cond (in "ask-chalk" w.story) "Meera offered a short piece for a trial and kept her chalk box." True "Meera has her own chalk box."))
(defn next-answer [w]
  (cond (in "ask-next" w.story) "Kiran will invite a guess and wait before offering a clue." True "The group has not discussed how to welcome the next player."))

(setv story-type
 (connected-story "The Fourth Mark" steps.id
 "At Well Steps, Meera has drawn dot, line, dot with her own chalk. She wants Kiran to solve the next mark, but she already knows a rule that the marks alone may not show. Usha can watch from the public lunch room. The three need a clue that helps without simply giving the answer."
 "Test the marks and choose a fair clue for Kiran."
 {"finish-mark" #("finish-mark" "A fourth mark gives the next player a visual clue.") "finish-words" #("finish-words" "A spoken rule leaves an earlier mark for a player to fill.")}
 #(
  (Beat "ask-meera" "ask-meera" meera.id
   "Meera has three small chalk marks on the path at Well Steps: dot, line, dot. ‘I want Kiran to find the missing part of a pattern,’ she says. ‘But if I tell them the rule first, it stops being a puzzle. If I say nothing, they may think any answer is wrong.’ She asks you to try the marks before Kiran sees them. Her chalk box stays with her; she can offer a piece when she is ready."
   "Meera wants a puzzle that offers enough information without giving away the answer." :pattern "ask ?thing about the marks")
  (Beat "try-marks" "try-marks" meera.id
   "You see dot, line, dot and guess that a line comes next. Meera draws it, then points out another possible rule: a dot at each end of a three-mark group. With only the first three marks, both answers could fit. ‘I thought it was obvious because I already knew my rule,’ she says. She wipes the extra line from her own practice patch and asks what clue could make her intended rule fair to Kiran."
   "The first three marks allow more than one rule; Meera needs to give another clue." :pattern "try the marks with ?thing" :after #("ask-meera"))
  (Beat "ask-kiran" "ask-kiran" kiran.id
   "Kiran joins you without looking at the solution. ‘I like working things out, but I don't like being told I'm wrong when the question has two answers,’ they say. Meera admits the three marks were not enough to fix her rule. Kiran asks whether they may make a guess and then ask for a clue. Meera agrees. She can add a fourth mark now or give Kiran a spoken clue when they ask; she will let the group choose which first."
   "Kiran may guess and ask for a clue; Meera offers a fourth mark or a spoken clue." :pattern "ask ?thing how they want to solve" :after #("try-marks"))
  (Beat "check-space" "check-space" usha.id
   "Usha comes out of the public lunch room and sees the chalk on the path. ‘Keep the doorway and the walking strip clear,’ she says. Meera moves her own chalk box to the side and leaves space for someone to pass. She points to the three marks already in a clear corner. Kiran can stand beside them without blocking the door. Usha agrees to be a listener, not the person who supplies the answer."
   "Usha checked the clear walking strip and agreed to listen without giving the answer." :pattern "check the path with ?thing" :after #("ask-kiran"))
  (Beat "ask-answer" "ask-answer" kiran.id
   "Kiran asks what Meera will say if the next player draws a different mark. Meera says she will ask what rule they used before erasing anything. Kiran tries a rule of their own and points to the first three places. Usha asks whether that rule also fits a fourth mark. Kiran checks it and finds where it differs from Meera's. They agree that the player should be able to explain a rule even when the group chooses one intended answer for this game."
   "Meera will ask a player to explain a different answer before changing it." :pattern "ask ?thing about a different answer" :after #("check-space"))
  (Beat "ask-line" "ask-line" meera.id
   "You ask Meera why she chose a line and a dot rather than two colors. She says Usha can draw them with the same short piece of chalk and Kiran can name them aloud. Kiran traces each shape in the air without touching the path. ‘I can say dot or line without having to reach across someone else's mark,’ they say. The marks are small enough to leave the walking strip clear, and the group can still discuss their order."
   "Meera chose two shapes that can be drawn with one piece of chalk and named aloud." :pattern "ask ?thing about the two shapes" :after #("check-space"))
  (Beat "ask-wait" "ask-wait" usha.id
   "Usha practices waiting after a question. Kiran looks at the marks for a few moments while Usha keeps her hands to herself. Meera starts to offer the clue, then notices that Kiran is still tracing the sequence with a finger in the air. She waits. Kiran says they would like the clue now. Usha offers it only after the request. ‘The pause belongs to the person thinking,’ she says. Meera agrees to leave that time for the next player too."
   "Usha and Meera practiced waiting for Kiran to request a clue." :pattern "ask ?thing about waiting for a guess" :after #("check-space"))
  (Beat "ask-leave" "ask-leave" meera.id
   "Meera checks with Usha before leaving chalk on the path. Usha says the small clear corner is fine for this game, but the marks should not cross the walking strip or the doorway. Meera puts her box on the table beside her rather than leaving it open on the pavement. Kiran can still reach the offered piece when asked. The next player will find a puzzle without finding a box of someone else's things left in the way."
   "Meera kept her chalk box and left the walking strip clear for the next player." :pattern "ask ?thing about leaving the puzzle" :after #("check-space"))
  (Beat "choose-mark" "choose-mark" meera.id
   "You ask Meera to add the fourth mark. She draws a line after the second dot: dot, line, dot, line. ‘That suggests alternating marks,’ Kiran says, ‘though I still want to see what comes after I guess.’ Meera leaves the next place blank. The early choice gives Kiran a visible fourth mark; Meera will not also give the spoken rule before their guess."
   "Meera added a fourth mark and left the next place blank." :pattern "choose a fourth mark with ?thing" :after #("check-space") :group "clue")
  (Beat "choose-words" "choose-words" meera.id
   "You ask Meera to keep the three marks and offer a spoken clue when Kiran asks. Kiran studies them and asks for it. ‘Each mark is different from the one just before it,’ Meera says. Kiran points to the second dot and says the next should be a line. Meera has not drawn it yet. The early choice gives Kiran words to reason from and keeps the fourth place open for their own answer."
   "Meera gave a spoken clue and left the fourth place open for Kiran." :pattern "choose a spoken clue with ?thing" :after #("check-space") :group "clue")
  (Beat "solve-mark" "solve-mark" kiran.id
   "Kiran points to the empty fifth place. ‘A dot, because the last mark is a line,’ they say. Meera asks them to draw it with a piece of her chalk that she has offered for this turn. Kiran makes a dot, then points back along all five marks: dot, line, dot, line, dot. Usha follows the sequence without being told which one comes next. The added fourth mark made the alternating rule visible before Kiran placed the fifth."
   "Kiran used the fourth mark to place a fifth dot and explain the alternation." :pattern "solve after the fourth mark with ?thing" :after #("choose-mark"))
  (Beat "solve-words" "solve-words" kiran.id
   "Kiran asks Meera for the offered chalk and draws a line in the fourth place. ‘Different from the dot before it,’ they explain. Usha repeats the spoken clue and points from the third mark to the fourth. Meera then asks what Kiran expects in the fifth place. ‘A dot, if the same rule keeps going.’ They say it rather than draw it, leaving the next mark for someone else to try."
   "Kiran used Meera’s spoken clue to draw a fourth line and predict a fifth dot." :pattern "solve from the spoken clue with ?thing" :after #("choose-words"))
  (Beat "finish-mark" "finish-mark" meera.id
   "Meera leaves the five-mark sequence in the clear corner and writes a small question beside the sixth place. Kiran tells the next player that the first three marks alone did not settle the rule, so the fourth was added as a clue. The visible pattern gives the next player something to inspect without needing Meera to repeat a sentence. Meera keeps her chalk box and the path remains clear."
   "The five-mark pattern remains as a visual clue for the next player." :pattern "leave the visual puzzle with ?thing" :after #("solve-mark") :group "ending")
  (Beat "finish-words" "finish-words" meera.id
   "Meera leaves the four marks and asks Kiran to offer the spoken clue to the next player only if they want it. Kiran repeats it without naming the next mark: ‘Each is different from the one before it.’ The next person can make a guess first. This version needs someone to offer the words, but it leaves an earlier space for that person to fill. Meera takes back her chalk and keeps the walking strip clear."
   "The four-mark pattern remains with Kiran’s offer of a spoken clue." :pattern "leave the spoken puzzle with ?thing" :after #("solve-words") :group "ending")
  (Beat "ask-rule" "ask-rule" meera.id
   "You ask why Meera did not say simply ‘wrong’ when you suggested another rule. ‘Because your rule fit what I showed you,’ she says. ‘The person making a puzzle has to give enough for the person solving it, or admit there may be more than one answer.’ Kiran hears her and asks if they can offer a different rule later. Meera says yes; they can discuss what extra mark would distinguish it from hers."
   "Meera accepts that more than one rule can fit an incomplete pattern." :pattern "ask ?thing about more than one rule" :after #("try-marks"))
  (Beat "ask-chalk" "ask-chalk" meera.id
   "Meera opens her chalk box and offers you a short piece to test a mark on her practice patch. She owns the box and asks you to give the piece back after the trial. You make a dot and return it to her hand. Kiran asks if they may use it later. ‘Yes, when you are ready to place your answer,’ Meera says. The loan is for a particular turn, not permission for everyone to take pieces from the box."
   "Meera offered chalk for an agreed trial and kept her box." :pattern "ask ?thing about the chalk" :after #("ask-meera"))
  (Beat "ask-guess" "ask-guess" kiran.id
   "You ask what Kiran wants to do if their first guess fits a different rule. ‘I'd like Meera to ask how I got it before she gives the clue,’ they say. Meera agrees to listen. Kiran points to a dot at each end of the first three and explains that a line could follow if the group repeats. Meera says that is a reasonable reading of what is there. They will use the extra clue to find out which rule she intended."
   "Kiran wants to explain a first guess before hearing the intended clue." :pattern "ask ?thing about a first guess" :after #("ask-kiran"))
  (Beat "ask-clue" "ask-clue" usha.id
   "Usha tries giving too much away: ‘The answer is a line.’ Kiran immediately points to the empty place but has had nothing to work out. Usha tries again with Meera's sentence about each mark being different from the one before it. Kiran can use the sentence without hearing the answer itself. Usha asks which version the group prefers to offer, and Meera chooses the second if they use words."
   "Usha practiced offering a rule without naming the answer." :pattern "ask ?thing to practice a clue" :after #("check-space"))
  (Beat "ask-other" "ask-other" meera.id
   "You ask whether dot, line, dot could begin a repeating group of three. Meera points to the first dot of a possible second group and says yes. She draws the idea with her finger in the air rather than changing the real marks. Kiran says the fourth mark is where the two possible rules first differ. Meera agrees that a clue at that point does useful work; it is not just another mark for decoration."
   "Meera and Kiran found where two possible rules first give different marks." :pattern "ask ?thing about another pattern" :after #("check-space"))
  (Beat "ask-next" "ask-next" kiran.id
   "You ask what should happen when the next player arrives. Kiran says they can invite a guess, wait, and ask whether a clue would help. ‘I don't have to explain before they have looked,’ they say. Meera offers to stand where she can see the marks without pointing at an answer. Usha says she will keep the doorway clear. Each person has a job, and none requires the next player to guess on a time limit."
   "Kiran will let the next player look before offering a clue." :pattern "ask ?thing about the next player" :after #("check-space")))
 :rooms [steps.id gorse.id room.id]
 :cast {meera.id steps.id kiran.id steps.id usha.id steps.id}
 :props {chalk.id meera.id}
 :local {}
 :fixtures [chalk.id]
 :aliases {meera.id #("meera") kiran.id #("kiran") usha.id #("usha")}
 :answers {"pattern" pattern-answer "fairness" fairness-answer "chalk" chalk-answer "next" next-answer}
 :village village))
(setv entry-room steps.id anchor-facts #("meera-patel" "meera-patel-chalk-box" "gorsewell-23-well-steps" "kiran-patel" "usha-patel" "haw-lane-lunch-room" "well-steps")
 walkthroughs {"finish-mark" #("ask meera about the marks" "try the marks with meera" "ask kiran how they want to solve" "check the path with usha" "choose a fourth mark with meera" "solve after the fourth mark with kiran" "leave the visual puzzle with meera") "finish-words" #("ask meera about the marks" "try the marks with meera" "ask kiran how they want to solve" "check the path with usha" "choose a spoken clue with meera" "solve from the spoken clue with kiran" "leave the spoken puzzle with meera")})
(setv optional-walkthroughs {"finish-words" #("ask meera about the marks" "ask meera about the chalk" "try the marks with meera" "ask meera about more than one rule" "ask kiran how they want to solve" "ask kiran about a first guess" "check the path with usha" "ask usha to practice a clue" "ask meera about another pattern" "ask kiran about the next player" "ask kiran about a different answer" "ask meera about the two shapes" "ask usha about waiting for a guess" "ask meera about leaving the puzzle" "choose a spoken clue with meera" "solve from the spoken clue with kiran" "leave the spoken puzzle with meera")})
(when (and (= __name__ "__main__") (in "--play" sys.argv)) (play-connected story-type))
