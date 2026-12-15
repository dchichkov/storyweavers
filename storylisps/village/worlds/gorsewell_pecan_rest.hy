"Pecan Can Stay in the Box"
(import sys)
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story play-connected])

(setv village (Village)
      pecan (village.fact "gorsewell-pecan") brush (village.fact "gorsewell-pecan-brush")
      lou (village.one pecan.id "owner") home (village.one pecan.id "home") kit (village.fact "kit-hart")
      gorse (village.one home.id "street") steps (village.fact "well-steps") game-card "kit-game-card")
(assert (= "cat" (get pecan.fields "species")))
(assert (= "box" (pecan.attribute "rest" "baseline")))
(assert (= lou.id (brush.one "owner")))
(assert (= pecan.id (brush.one "used-with")))
(assert (= (village.initial-placement brush.id) #(home.id "hook")))
(assert (brush.allowed? "shift" lou.id))
(assert (not (brush.allowed? "take" kit.id)))
(assert (= lou.id (kit.one "parent")))
(assert (in steps.id (gorse.targets "joins")))
(defn order-answer [w]
  (cond (in "finish-rest" w.story) "Kit packed while Pecan rested; Lou saved brushing for later." (in "finish-offer" w.story) "Lou offered a short brush after Pecan approached; Kit packed afterward." (in "choose-rest" w.story) "Lou chose rest first and Kit packed his game card." (in "choose-offer" w.story) "Lou chose to offer the brush while Kit waits." True "Lou and Kit have not chosen an order."))
(defn pecan-answer [w]
  (cond (in "try-rest" w.story) "Lou saw Pecan still resting in the familiar box." (in "try-offer" w.story) "Pecan came beside Lou for a short brush, then moved back toward the box." True "Pecan is in the familiar home rest place."))
(defn brush-answer [w]
  (cond (in "try-offer" w.story) "Lou returned Pecan’s brush to its hook after the offer." (in "ask-brush" w.story) "Lou showed the brush and returned it to its hook." True "Pecan’s brush is at home."))
(defn home-answer [w]
  (cond (in "ask-home" w.story) "Lou kept the private home closed while the group planned on the public path." True "The family home is private."))

(setv story-type
 (connected-story "Pecan Can Stay in the Box" gorse.id
 "On Gorse Way, Lou and Kit are deciding the order of two tasks. Pecan is resting inside the family home, and Lou has been meaning to offer a brush. Kit needs to pack his game card. Lou can offer the brush now if Pecan approaches, or let the cat rest and do the brushing later."
 "Help Lou and Kit agree an order without pulling Pecan from the box."
 {"finish-rest" #("finish-rest" "Pecan rests while Kit packs; Lou saves brushing for later.") "finish-offer" #("finish-offer" "Lou offers a short brush; Kit packs afterward.")}
 #(
  (Beat "ask-lou" "ask-lou" lou.id
   "Lou is outside on Gorse Way with Kit. Pecan is resting in a familiar box inside their home, and Lou has been meaning to brush the cat. ‘We can leave the brush for later and let Pecan rest, or I can put it near me and see whether Pecan comes over,’ Lou says. ‘I won't pull the cat out of the box.’ Kit wants to help but will stay outside with you while Lou handles Pecan's own brush."
   "Lou offers either a later brushing or an invitation for Pecan to approach." :pattern "ask ?thing about pecan")
  (Beat "ask-kit" "ask-kit" kit.id
   "Kit says he wanted to brush Pecan before going to his game. ‘But the box is where Pecan goes to rest. I can wait while Lou checks,’ he says. He asks whether he may take the brush to Lou. Lou says they will handle it themselves; it belongs to them and normally hangs at home. Kit can help by deciding which of his own tasks to do while they wait, rather than reaching into the box."
   "Kit wants to help but agrees that Lou will handle the brush." :pattern "ask ?thing about helping" :after #("ask-lou"))
  (Beat "ask-brush" "ask-brush" lou.id
   "Lou shows Pecan's brush at the threshold and returns it to its hook. It belongs to Lou and is used with Pecan. ‘If I offer a short brush now, I'll stay beside the box and let Pecan come to me. If not, the brush stays here until later,’ Lou says. Kit asks whether touching the brush to the box would count as brushing the cat. Lou says no: the box is the resting place, and Pecan can remain there."
   "Lou showed and returned Pecan’s brush without disturbing the resting box." :pattern "ask ?thing about the brush" :after #("ask-kit"))
  (Beat "check-routine" "check-routine" kit.id
   "Kit tells you the other thing he needs to do: put his game card in his bag before he leaves. ‘I can do that now if Pecan rests, or I can wait here while Lou offers the brush,’ he says. Lou checks that both plans leave the door and Pecan's box in their usual places. The decision concerns the order of their own tasks; nobody can promise that Pecan will come over just because a brush is nearby."
   "Kit can pack his game card during a rest or wait while Lou offers the brush." :pattern "check the order with ?thing" :after #("ask-brush"))
  (Beat "ask-sound" "ask-sound" kit.id
   "Kit hears a sound at the door and turns toward it. Lou opens the door a little and sees a loose paper move in the air. Pecan is still in the box. ‘I thought that meant Pecan had come out,’ Kit says. Lou asks him to wait for an actual look before deciding. They move the paper away from the door and close it gently. The sound was real, but it did not show what the cat had done."
   "Kit learned that a sound at the door did not by itself show Pecan had left the box." :pattern "ask ?thing about the sound" :after #("check-routine"))
  (Beat "ask-space" "ask-space" lou.id
   "Lou points to a place beside the box where they can sit without blocking its opening. If Pecan stays inside, the cat can still look out. If Pecan comes beside Lou, there is room to turn back. Kit asks whether he should stand at the other side. Lou says it is enough for Kit to wait outside today. Giving the box a clear opening matters more than having another person watching it."
   "Lou will leave the box opening clear during any brush offer." :pattern "ask ?thing about space by the box" :after #("check-routine"))
  (Beat "choose-rest" "choose-rest" lou.id
   "Lou chooses to let Pecan rest and brush later. They return the brush to its hook and close the door gently. Kit uses the time to put his game card in his bag. This early choice completes Kit's packing now and leaves the brushing task for Lou; Pecan is not asked to leave the box for the group. Lou says they will check again later without promising a time based on the cat's movement."
   "Lou chose rest now and later brushing; Kit packed his game card." :pattern "choose rest first with ?thing" :after #("check-routine") :group "order" :reveal #(#(game-card kit.id)))
  (Beat "choose-offer" "choose-offer" lou.id
   "Lou chooses to offer the brush now. They invite no one else inside, take the brush from its hook, and sit beside the box without reaching into it. Kit waits on the path with you; his game card remains unpacked for the moment. This early choice gives Lou time for a short brush if Pecan approaches, while Kit waits before packing. Lou can stop and put the brush away if Pecan stays in the box."
   "Lou chose to offer the brush while Kit waits before packing." :pattern "choose a brush offer with ?thing" :after #("check-routine") :group "order" :reveal #(#(brush.id lou.id)))
  (Beat "try-rest" "try-rest" kit.id
   "Kit folds the game card once and puts it in his bag. Lou looks in from the doorway and sees Pecan still in the box. They tell you what they saw, not what they think the cat is thinking. Kit asks whether he should call Pecan. Lou says no; the chosen plan is to leave the resting place alone. Kit checks that his bag is closed and waits beside you rather than entering the private home."
   "Kit packed his card while Pecan remained in the familiar box." :pattern "pack the card with ?thing" :after #("choose-rest"))
  (Beat "try-offer" "try-offer" kit.id
   "Lou waits beside the box with the brush resting on their own knee. Pecan comes out and stands beside Lou. Lou gives a short brush, then stops when Pecan moves back toward the box. They put the brush on its hook and tell Kit what happened. Kit asks if that means Pecan will always come out for the brush. Lou says no; it happened this time, and another day they will watch again. Kit can now pack his card."
   "Lou offered a short brush after Pecan approached and stopped when the cat moved away." :pattern "wait for lou with ?thing" :after #("choose-offer") :reveal #(#(brush.id home.id)))
  (Beat "finish-rest" "finish-rest" lou.id
   "Lou tells Kit that Pecan remains in the box and the brush remains on its hook. Kit has his game card packed and can leave with Lou when they are ready. The family will offer brushing later rather than disturb Pecan for the task. Lou makes no claim that the later offer is certain to be accepted; they will look at what Pecan does then. The private home remains closed to the player."
   "Pecan kept the quiet rest; Kit packed his card and Lou saved brushing for later." :pattern "finish the rest plan with ?thing" :after #("try-rest") :group "ending")
  (Beat "finish-offer" "finish-offer" lou.id
   "Kit packs his game card after Lou returns. Lou says Pecan approached for a short brush, then went back toward the box, and the brush is on its hook. The family has done the brushing task now, while Kit packed later than in the other plan. They can leave when ready without asking Pecan to repeat the approach. The private home remains closed to the player."
   "Lou completed a short offered brush; Kit packed his card afterward." :pattern "finish the brush plan with ?thing" :after #("try-offer") :group "ending" :reveal #(#(game-card kit.id)))
  (Beat "ask-home" "ask-home" lou.id
   "You ask whether you may go inside to see Pecan. Lou says the cat is resting and the home is private. They can tell you what they observe from the doorway without inviting you in. Kit agrees to stay on the path with you. Lou says an invitation to help plan their tasks is not permission to enter the home or take Pecan's brush."
   "Lou kept the home private while the group planned on the path." :pattern "ask ?thing about going inside" :after #("ask-lou"))
  (Beat "ask-box" "ask-box" kit.id
   "Kit points toward the closed door and says Pecan's box is the place the cat usually uses to rest. ‘I wanted to look inside it, but Lou says I can wait until Pecan comes out,’ he says. You ask whether an empty box later would prove the cat wants brushing. Kit says no; Pecan could be doing something else. He agrees to ask Lou what they saw rather than make a guess from the box alone."
   "Kit knows the box is a familiar rest place but will not guess what an empty box means." :pattern "ask ?thing about the box" :after #("ask-kit"))
  (Beat "ask-cup" "ask-cup" lou.id
   "You ask whether the brushing plan also changes Pecan's food or water. Lou says no. They will keep the usual food and water routine and are only deciding when to offer the brush. Kit repeats the limit so he does not add another task while Lou is inside. Pecan's box and the brush hook remain separate from the game card Kit needs to pack."
   "Lou kept food and water outside the brush decision." :pattern "ask ?thing about the rest of the routine" :after #("ask-brush"))
  (Beat "ask-card" "ask-card" kit.id
   "Kit shows you his game card, which is his own paper. He wants to fold it so the writing is protected inside his bag. You hold the bag open while he folds the paper along its existing line. ‘I can do this while Lou is with Pecan, or now while the cat rests,’ he says. He keeps the card until the group chooses an order; showing it has not yet packed it."
   "Kit can pack his own card in either order without using Pecan’s brush." :pattern "ask ?thing about the game card" :after #("check-routine"))
  (Beat "ask-wait" "ask-wait" lou.id
   "You ask how long Lou will wait beside the box if they offer the brush. Lou says they will not set a number that requires Pecan to come out. ‘If the cat stays in the box, I can put the brush back and try another day,’ they say. Kit asks whether that would mean he failed to help. Lou says no: keeping the place quiet can be the help they need. The offer is a choice, not a promise of a particular response."
   "Lou can put the brush away if Pecan stays in the box." :pattern "ask ?thing about waiting by the box" :after #("check-routine"))
  (Beat "ask-stop" "ask-stop" lou.id
   "Lou explains that a short brush can end when Pecan moves away. They do not need to follow the cat back into the box. You ask Kit to practice saying ‘let Pecan go’ while Lou holds the brush at the threshold. Lou lowers their hand. Kit says he can report what he sees without reaching in. The practice is about the family's agreed response, not a command for Pecan to remain still."
   "Lou and Kit practiced letting Pecan move away from an offered brush." :pattern "ask ?thing about stopping" :after #("check-routine"))
  (Beat "ask-return" "ask-return" kit.id
   "Kit asks where the brush goes after the offer. Lou says it returns to the hook at home, whether or not Pecan approaches. Kit repeats the place and asks whether he needs to take it there. ‘I'll do that,’ Lou says. The game card goes in Kit's bag, while the brush returns to Lou's hook. The two objects have different owners and jobs even though both are part of today's plan."
   "Lou will return the brush to its hook; Kit will pack his own card." :pattern "ask ?thing about putting things away" :after #("check-routine"))
  (Beat "ask-later" "ask-later" lou.id
   "You ask what Lou will tell Kit if they choose to wait. ‘I'll say I haven't offered the brush yet, not that the brushing is done,’ Lou replies. Kit says he can remember his packed card separately. Lou agrees to keep the later task in mind without making Kit responsible for entering the home. A finished packing job and an unfinished brushing job can be recorded honestly at the same time."
   "Lou will describe later brushing as still to do, separately from Kit’s packed card." :pattern "ask ?thing about later" :after #("check-routine")))
 :rooms [gorse.id steps.id home.id]
 :cast {lou.id gorse.id kit.id gorse.id pecan.id home.id}
 :props {brush.id None game-card gorse.id}
 :local {game-card (Entity "feature" "Kit game card" #("game card") "Kit paper for the next game.")}
 :fixtures [brush.id game-card] :closed [home.id]
 :aliases {lou.id #("lou") kit.id #("kit")}
 :answers {"order" order-answer "pecan" pecan-answer "brush" brush-answer "home" home-answer}
 :village village))
(setv entry-room gorse.id anchor-facts #("gorsewell-pecan" "gorsewell-pecan-brush" "lou-hart" "kit-hart" "gorsewell-21-gorse-way" "gorse-way")
 walkthroughs {"finish-rest" #("ask lou about pecan" "ask kit about helping" "ask lou about the brush" "check the order with kit" "choose rest first with lou" "pack the card with kit" "finish the rest plan with lou") "finish-offer" #("ask lou about pecan" "ask kit about helping" "ask lou about the brush" "check the order with kit" "choose a brush offer with lou" "wait for lou with kit" "finish the brush plan with lou")})
(setv optional-walkthroughs {"finish-offer" #("ask lou about pecan" "ask lou about going inside" "ask kit about helping" "ask kit about the box" "ask lou about the brush" "ask lou about the rest of the routine" "check the order with kit" "ask kit about the game card" "ask lou about waiting by the box" "ask lou about stopping" "ask kit about putting things away" "ask lou about later" "ask kit about the sound" "ask lou about space by the box" "choose a brush offer with lou" "wait for lou with kit" "finish the brush plan with lou")})
(when (and (= __name__ "__main__") (in "--play" sys.argv)) (play-connected story-type))
