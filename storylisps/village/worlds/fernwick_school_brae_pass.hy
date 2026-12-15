"A passing game makes room for people using School Brae."
(import sys)
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [at-item connected-story play-connected])
(setv v (Village) brae (v.fact "school-brae") bothy (v.fact "bracken-bothy") mara (v.one bothy.id "stewards")
 ivy (v.fact "ivy-amin") tom (v.fact "tom-gill")
 bench (v.fact "bracken-bothy-west-bench") brush (v.fact "bracken-bothy-west-bench-bench-brush")
 hook (v.fact "bracken-bothy-lost-mittens-hook") loop (v.fact "bracken-bothy-lost-mittens-hook-loop")
 tap (v.fact "bracken-bothy-water-tap") cup (v.fact "bracken-bothy-water-tap-rinse-cup")
 route (v.fact "bracken-bothy-kit-route-card") chalk (v.fact "ivy-amin-chalk-box")
 board "brae-pass-board" card "brae-pass-card" marks "brae-pass-marks" seat "brae-pass-seat" timer "brae-pass-time")
(assert (= (bothy.one "street") brae.id)) (assert (= (get bothy.fields "access") "public"))
(assert (bothy.allowed? "manage" mara.id)) (assert (in tom.id (mara.targets "child")))
(assert (= (chalk.one "owner") ivy.id)) (assert (not (chalk.allowed? "take" tom.id)))
(for [item [brush loop cup route]] (assert (= (item.one "owner") bothy.id))
 (assert (item.allowed? "shift" mara.id)) (assert (not (item.allowed? "take" ivy.id))))

(defn plan-answer [w]
 (cond (in "paired-passes" w.story) "Ivy and Tom pass the board together, then step aside for anyone using School Brae."
       (in "alternate-passes" w.story) "Ivy and Tom pass one at a time and wait for the other person's ready signal."
       (in "rest-at-bench" w.story) "The game waits while Ivy and Tom rest at the public bench; the path stays clear."
       True "The players have not chosen how to pass the board."))
(defn choice-answer [w]
 (cond (in "choose-carry" w.story) "Ivy chose to test the space by carrying a board through it."
       (in "choose-walk" w.story) "Ivy chose to test the space by walking it without the board."
       True "Ivy has not chosen the first space test."))
(defn access-answer [w]
 (if (in "compare-space" w.story) "Two players can use the side place, but they must pause and step aside for another person using the path." "The players have not yet compared the space with the route used by another person."))
(setv story-type
 (connected-story "Room to Pass on School Brae" brae.id
  (+ "Ivy and Tom want to pass a small board back and forth outside " bothy.name ". Their first try ends with both reaching for it while a person approaches along School Brae. Mara asks them to leave the path clear and to decide who is holding the board before either lets go. Ivy wants to test the space with the board; Tom wonders whether walking the path first would be easier. They can try both, but the first choice decides what they learn before they change anything.")
  "Help Ivy and Tom test the passing space, then choose a game that leaves room for others."
  {"paired-passes" #("a-pass-with-two-hands" "Ivy says ‘ready,’ Tom answers, and they pass the board between them. A visitor approaches; they stop together and step aside before beginning the next pass.")
   "alternate-passes" #("one-pass-at-a-time" "Tom waits while Ivy sets the board at the next mark. She signals before he moves. The slower game gives both a clear start without making another walker wait.")
   "rest-at-bench" #("the-game-can-wait" "The board rests beside the bench while Ivy and Tom sit. Mara returns the brush to its shelf. When the path is quiet again, the children can decide whether they want another turn.")}
  #((Beat "ask-ivy" "ask-about-the-board" ivy.id
     "‘I thought Tom had the board when I let go,’ Ivy says. Tom replies, ‘I was reaching for it, but I didn't have both hands on it yet.’ Mara holds the board steady while they talk. She asks them to use a word before passing and another after the receiver has it. Ivy wants to check where the game can fit before choosing the words. Tom agrees that a good handoff still needs room for other people to pass."
     "Ivy and Tom need a clear handoff and a place that leaves the path open." :pattern "ask ?thing about the board")
    (Beat "ask-mara" "ask-about-the-path" mara.id
     (+ "Mara manages " bothy.name " at " (get bothy.fields "address") ". The bothy is public, but its doorway and School Brae are used by other people. She offers a separate board for a brief game on the side, not across the path. The bothy's route card, brush, cup, and mittens loop remain for their ordinary work. She asks Ivy which space test they want to do first.")
     "Mara permits a brief game at the side while the public path and bothy doorway stay clear." :after #("ask-ivy") :reveal #(#(board brae.id)) :pattern "ask ?thing about the path")
    (Beat "choose-carry" "choose-board-test" ivy.id
     "Ivy chooses to carry the board through the space first. Tom will walk beside her as if he is holding the other end; Mara will approach as a passerby. They agree to stop before anyone is crowded. The walking-without-board test is set aside for the first round, so they can see what the board itself changes."
     "Ivy chooses a first test with the board." :after #("ask-mara") :group "first-choice" :pattern "choose the board test with ?thing")
    (Beat "choose-walk" "choose-walking-test" ivy.id
     "Ivy chooses to walk the space without the board first. Tom will be the other player and Mara will approach as a passerby. They will add the board only after seeing where their feet need to go. The carry-first test is set aside for this round, so they can remember which part of the problem they saw before the board was added."
     "Ivy chooses a first test on foot without the board." :after #("ask-mara") :group "first-choice" :pattern "choose the walking test with ?thing")
    (Beat "carry-test" "try-the-board-space" tom.id
     "Ivy and Tom hold opposite ends of the separate board and walk two steps along the side. Mara approaches with her hands free. They stop and turn the board so she has room to pass. Tom says the board makes them wider than he expected. Ivy asks him not to turn it until she says she is ready. They reset it at the side and mark that a pause is needed before a passerby reaches them."
     "The board makes the pair wider; they pause and turn it only after both are ready." :after #("choose-carry") :pattern "try the board space with ?thing")
    (Beat "walk-test" "try-the-walking-space" tom.id
     "Ivy and Tom walk two steps at the side without the board. Mara approaches and all three stop while she passes. Tom notices that he can stand beside Ivy only when they leave the middle free. They add the board and try again without moving forward. It takes more room than the two people alone. Ivy says the board can wait while anyone passes; the people using the street do not have to wait for the game."
     "The players first test their own space, then see that the board takes more room." :after #("choose-walk") :pattern "try the walking space with ?thing")
    (Beat "compare-space" "compare-the-space" mara.id
     "Mara asks Ivy and Tom to stand at their side place while she walks the normal path. They fit if both stop and hold the board close; if either steps into the middle to catch it, she must wait. Ivy suggests keeping passes short enough that nobody has to chase the board. Tom adds that either player may call ‘pause’ before a person reaches them. Mara agrees to watch the first trial from the side."
     "A short pass works at the side only if both players pause and make room for others." :after #("ask-mara") :pattern "compare the space with ?thing")
    (Beat "read-route" "read-the-bothy-route" route.id
     (+ "The " (route.attribute "hue" "spring-morning") " route card hangs inside Bracken Bothy. Mara leaves it on its hook for visitors. It shows West Bench, Water Tap, and Lost Mittens Hook. Tom points to the bench as a place to rest if the game stops. Ivy points to the hook and says a person must still be able to come in for mittens. Mara agrees: the game cannot claim the whole entrance.")
     "The bothy's route card identifies the bench and hook and remains available to visitors." :after #("compare-space") :pattern "read ?thing")
    (Beat "check-hook" "check-mitten-route" loop.id
     "The lost mittens loop belongs to the bothy and stays on its shelf. Ivy watches a visitor approach it while Tom holds the board at the side. The visitor reaches the loop without stepping over the board. Tom asks whether he can hang the game card on the loop. Mara says the loop is for mittens; a separate card can stay with the players. Tom keeps it in his hand."
     "The mittens loop remains reachable and is not borrowed for the game card." :after #("read-route") :pattern "check the mitten route by ?thing")
    (Beat "check-bench" "check-the-bench" brush.id
     "Mara clears one end of West Bench with its own brush and returns the brush to its shelf. Ivy sits while Tom holds the board beside the bench, clear of the other seat. A visitor can still sit at the far end. Ivy says a rest can be a whole turn, not just a wait for someone else to finish. Tom agrees to ask whether she wants to start again before carrying the board back outside."
     "Mara prepares a shared bench space and returns the brush; a rest can end the game." :after #("read-route") :reveal #(#(seat bench.id)) :pattern "check the bench by ?thing")
    (Beat "check-tap" "check-the-water-tap" cup.id
     "The rinse cup stays on its shelf at Water Tap. Tom asks if they can use it to mark the end of a pass. Mara says the cup belongs to the bothy and is needed at the tap. Ivy draws a separate mark on their small board instead. A visitor can reach the water without asking for the game to stop inside; the players keep their own materials out of the way."
     "The tap and its rinse cup stay available; Ivy uses a separate mark for the game." :after #("read-route") :pattern "check the water tap by ?thing")
    (Beat "ask-chalk" "ask-about-chalk" ivy.id
     (+ "Ivy's " (chalk.attribute "hue" "spring-morning") " chalk box belongs to her. Tom asks before taking a piece. She lends him one short piece for this test and keeps the box. He draws two marks on the separate board, not on the bothy's route card or the public doorway, and returns the chalk to Ivy. The marks can travel with their board when the players step aside.")
     "Ivy lends Tom one piece for the test and keeps her own chalk box." :after #("compare-space") :reveal #(#(marks brae.id)) :pattern "ask ?thing about the chalk")
    (Beat "practice-handoff" "practice-the-handoff" tom.id
     "Ivy holds the board and asks, ‘Ready?’ Tom puts both hands on his end and says, ‘I have it.’ Ivy lets go only after that answer. They swap roles. Tom starts to move before Ivy has answered, notices, and waits. Mara says the two words are not a race: the answer from the person receiving it tells the other person when the board is actually held. They put the board down at the side before trying a moving pass."
     "Ivy and Tom use a question and answer before either releases the board." :after #("compare-space") :pattern "practice the handoff with ?thing")
    (Beat "practice-pair" "practice-a-paired-pass" ivy.id
     "Ivy and Tom stand at the two board marks. Ivy asks ready; Tom answers that he has it. They move together for two short steps and stop before passing the board back. Mara approaches as a passerby, so they pause, hold the board close, and step aside. Ivy says paired steps are fun but need both players to agree on the same pace. Tom asks for a slower first step and Ivy tries it."
     "A paired pass requires a shared pace and a pause for a passerby." :after #("practice-handoff" "ask-chalk") :pattern "practice a paired pass with ?thing")
    (Beat "practice-alternate" "practice-an-alternating-pass" tom.id
     "Ivy sets the board at the first mark and steps back. Tom asks if she is clear, then carries it to the second mark. He sets it down and signals before Ivy moves. The pass takes longer than moving together, but each has an open place to put both feet. They stop when Mara approaches and resume only when she has passed. Tom says the wait helps him know where Ivy is before he starts."
     "An alternating pass takes longer but gives each player a clear start and place to stand." :after #("practice-handoff" "ask-chalk") :pattern "practice an alternating pass with ?thing")
    (Beat "discuss-game" "discuss-the-passing-game" mara.id
     "Mara goes over what the children tried. They can move together at an agreed pace, pass one at a time with a ready signal, or rest at the bench and leave the board down. Ivy says the paired game feels faster. Tom says waiting for a signal makes him more certain of his footing. Neither preference has to be wrong. Mara asks them to choose one way for this round and keep the public path clear in any case."
     "The children weigh a faster paired pass, a slower alternating pass, and a rest." :after #("practice-handoff") :pattern "discuss the passing game with ?thing")
    (Beat "paired-passes" "begin-paired-passes" ivy.id
     "Ivy and Tom agree on a slow first step, hold the board together, and move between the short marks. Ivy asks ready and waits for Tom's answer before letting go. When a visitor approaches, both pause and move to the side. The visitor reaches the bothy without waiting for their count. Mara watches the first round and leaves the route card, mittens loop, and tap cup where they belong."
     "Ivy and Tom make paired passes at an agreed pace and pause for visitors." :after #("discuss-game" "practice-pair") :group "result" :reveal #(#(board brae.id) #(ivy.id brae.id) #(tom.id brae.id)) :pattern "begin paired passes with ?thing")
    (Beat "alternate-passes" "begin-alternating-passes" tom.id
     "Ivy places the board at the first mark and steps back. Tom asks whether she is clear, waits for her answer, and carries it to the second mark. He sets it down before she moves. The game is slower, but each player knows when the other has the board. When a person approaches, both stop at the side. Mara keeps the bothy doorway open and the mittens loop available."
     "Ivy and Tom alternate passes, asking and answering before each move." :after #("discuss-game" "practice-alternate") :group "result" :reveal #(#(board brae.id) #(ivy.id brae.id) #(tom.id brae.id)) :pattern "begin alternating passes with ?thing")
    (Beat "rest-at-bench" "rest-before-another-game" ivy.id
     "Ivy chooses a rest. Tom sets the board beside the bench without covering the other seat, and Mara puts the brush back on its shelf. Ivy sits; Tom stays nearby without starting another pass. When a visitor enters for mittens, the route remains clear. The children can choose another game later, but this turn is complete as a rest."
     "Ivy and Tom rest at the bench with the board put aside and the public route clear." :after #("discuss-game" "check-bench") :group "result" :reveal #(#(board bench.id) #(ivy.id bench.id) #(tom.id bench.id)) :pattern "rest before another game with ?thing"))
  :rooms [brae.id bothy.id bench.id hook.id tap.id] :cast {mara.id brae.id ivy.id brae.id tom.id brae.id}
  :props {brush.id None loop.id None cup.id None route.id None chalk.id brae.id board None card None marks None seat None timer None}
  :local {board (Entity "feature" "the passing board" #("board") "A small board two players can hold without blocking the path.") card (Entity "item" "the game card" #("card") "A separate card can name a pause.") marks (Entity "feature" "the board marks" #("marks") "Two short marks show the limits of a pass.") seat (Entity "feature" "the bench rest" #("seat") "A side place for a rest.") timer (Entity "feature" "the turn time" #("time") "The time of a turn is set by the players, not by a race.")}
  :fixtures [brush.id loop.id cup.id route.id chalk.id card] :aliases {mara.id #("mara") ivy.id #("ivy") tom.id #("tom") brush.id #("bench brush") loop.id #("mittens loop") cup.id #("rinse cup") route.id #("route card") chalk.id #("chalk box")}
  :answers {"what is the passing plan" plan-answer "which space test came first" choice-answer "how does the path stay clear" access-answer "where is the passing board" (fn [w] (at-item w board)) "where is the mittens loop" (fn [w] (at-item w loop.id))}
  :village v))
(defclass PassingStory [story-type]
 (defn beat-blocker [self beat]
  (or (.beat-blocker (super) beat)
   (when (and (= beat.id "compare-space") (not (or (in "carry-test" self.story) (in "walk-test" self.story)))) "Choose and complete a first space test.")))
 (defn toward-beat [self id]
  (if (and (= id "compare-space") (not (or (in "carry-test" self.story) (in "walk-test" self.story))))
   (self.toward-beat (if (in "choose-walk" self.story) "walk-test" "carry-test")) (.toward-beat (super) id))))
(setv story-type PassingStory entry-room brae.id anchor-facts #("school-brae" "bracken-bothy" "mara-gill" "tom-gill" "ivy-amin" "ivy-amin-chalk-box" "bracken-bothy-west-bench-bench-brush" "bracken-bothy-lost-mittens-hook-loop" "bracken-bothy-water-tap-rinse-cup" "bracken-bothy-kit-route-card"))
(setv walkthroughs {"paired-passes" #("Ask Ivy Amin about the board." "Ask Mara Gill about the path." "Choose the board test with Ivy Amin." "Try the board space with Tom Gill." "Compare the space with Mara Gill." "Practice the handoff with Tom Gill." "Discuss the passing game with Mara Gill." "Ask Ivy Amin about the chalk." "Practice a paired pass with Ivy Amin." "Begin paired passes with Ivy Amin.")
 "alternate-passes" #("Ask Ivy Amin about the board." "Ask Mara Gill about the path." "Choose the board test with Ivy Amin." "Try the board space with Tom Gill." "Compare the space with Mara Gill." "Practice the handoff with Tom Gill." "Discuss the passing game with Mara Gill." "Ask Ivy Amin about the chalk." "Practice an alternating pass with Tom Gill." "Begin alternating passes with Tom Gill.")
 "rest-at-bench" #("Ask Ivy Amin about the board." "Ask Mara Gill about the path." "Choose the board test with Ivy Amin." "Try the board space with Tom Gill." "Compare the space with Mara Gill." "Practice the handoff with Tom Gill." "Discuss the passing game with Mara Gill." "Go to Bracken Bothy." "Read Bracken Bothy route card." "Go to West Bench." "Check the bench by West Bench bench brush." "Go to Bracken Bothy." "Go to School Brae." "Rest before another game with Ivy Amin.")})
(when (and (= __name__ "__main__") (in "--play" sys.argv)) (play-connected story-type))
