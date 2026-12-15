"The Boat Before the Stone"
(import sys)
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story play-connected])

(setv village (Village)
      boat (village.fact "lee-bell-toy-boat") lee (village.one boat.id "owner")
      home (village.one boat.id "kept-at") oona (village.fact "oona-bell") iona (village.fact "iona-bell")
      steps (village.fact "birchfield-reading-room-reading-steps") library (village.one steps.id "building")
      walk (village.one home.id "street") rise (village.fact "kite-rise"))
(assert (= "float" (get boat.fields "use")))
(assert (= (village.initial-placement boat.id) #(home.id "shelf")))
(assert (boat.allowed? "lend" lee.id))
(assert (boat.allowed? "shift" lee.id))
(assert (not (boat.allowed? "take" oona.id)))
(assert (in oona.id (lee.targets "sibling")))
(assert (in iona.id (oona.targets "parent")))
(assert (= "public" (get steps.fields "access")))
(assert (= "outside" (get steps.fields "setting")))
(assert (= library.id (steps.one "building")))
(assert (in rise.id (walk.targets "joins")))
(defn turn-answer [w]
  (cond (in "finish-first" w.story) "Oona chose the first load, and Lee agreed to ask before any addition." (in "finish-show" w.story) "Lee showed the empty boat, then Oona adjusted her own stone." (in "choose-first" w.story) "Oona has the boat for the first load." (in "choose-show" w.story) "Lee showed the empty boat and offered it to Oona." True "The players have not chosen who begins."))
(defn boat-answer [w]
  (cond (in "finish-first" w.story) "Lee has their boat after Oona’s first turn." (in "finish-show" w.story) "Lee has their boat after Oona’s test." (in "choose-first" w.story) "Lee lent the boat to Oona for her chosen first load." (in "choose-show" w.story) "Lee offered the boat to Oona after the demonstration." True "Lee has their own boat."))
(defn trust-answer [w]
  (cond (in "ask-last-time" w.story) "Oona said she could not see the extra stone before the last tip; Lee agreed to announce changes." (in "heard-oona" w.story) "Oona wants Lee to ask before adding anything." True "Oona has not explained what she needs yet."))
(defn water-answer [w]
  (cond (in "ask-wait" w.story) "The players will wait for the ripples to settle before judging a load." True "The players have not agreed how long to watch."))

(setv story-type
 (connected-story "The Boat Before the Stone" walk.id
 "Lee Bell has brought their wooden toy boat out to Birch Walk. At the Reading Steps, Oona is waiting beside a shallow basin. The last time they played, the boat tipped after an extra stone went in and Oona thought she had caused it. They want another game, but first they need a way for both players to see and choose what changes."
 "Help Lee and Oona agree who begins and make one clear boat test."
 {"finish-first" #("finish-first" "Oona chooses the first load, and Lee promises to ask before adding anything.") "finish-show" #("finish-show" "Lee demonstrates the empty boat, and Oona makes the next adjustment herself.")}
 #(
  (Beat "heard-lee" "heard-lee" lee.id
   "Lee brings a small wooden boat out to Birch Walk. ‘It's mine, and I want to show Oona how it floats,’ they say. ‘Last time I put all the little stones aboard before she had a turn. The boat tipped, and she thought she had done it.’ Oona is waiting by the low basin at the Reading Steps. Lee is willing to lend the boat for a try, but wants to agree on how they will handle it first."
   "Lee owns the boat and wants Oona to have a fair try after an earlier tip." :pattern "ask ?thing about the boat")
  (Beat "heard-oona" "heard-oona" oona.id
   "At the Reading Steps Oona points to the shallow basin and holds her hands behind her back. ‘I thought I broke it,’ she says. ‘If I touch it this time, will Lee tell me before adding anything?’ Lee says yes. Oona can either choose the first load herself while Lee watches, or ask Lee to show an empty float before she tries. She wants to choose before the boat goes in the water, not after someone has already started."
   "Oona wants to choose between a first turn and an empty demonstration." :pattern "ask ?thing about her turn" :after #("heard-lee") :reveal #(#(lee.id steps.id)))
  (Beat "ask-stone" "ask-stone" oona.id
   "You ask Oona how she will know which stone she used if the players try another day. She chooses the smooth one and puts it by the near corner of the step. ‘This one first, and I'll say if I want a different one,’ she says. Lee asks whether they may move the other stones away. Oona says yes, as long as her chosen one stays where she can reach it. They separate the possible loads without putting any weight into the boat before a turn has been agreed."
   "Oona selected one smooth stone and agreed that Lee could move the others aside." :pattern "ask ?thing to choose a stone" :after #("heard-oona"))
  (Beat "check-edge" "check-edge" lee.id
   "Lee shows you the edge of the Reading Steps where the basin rests. A person can pass behind the players without stepping over the stones. You ask Oona to try reaching the basin from her own place; she can touch the near rim without leaning across Lee. Lee shifts the unused stones closer to their own knee and leaves the walkway open. The boat stays with its owner during this check. Space to play and space to pass are both part of the agreement."
   "Lee kept the basin within Oona’s reach and left room for people using the steps." :pattern "check the space with ?thing" :after #("heard-oona"))
  (Beat "ask-help" "ask-help" oona.id
   "Oona practices asking for help without giving up the boat. ‘Can you hold the basin still while I move the stone?’ she asks Lee. Lee holds the outside rim and waits. Oona moves her finger from the edge to the middle of the dry step as a rehearsal. ‘You didn't do the part I wanted to try,’ she says, pleased. Lee answers that asking first lets them know which part is help and which part belongs to her turn. They have not put the boat in the water yet."
   "Oona and Lee practiced agreeing on a specific kind of help before acting." :pattern "ask ?thing to practice asking for help" :after #("heard-oona"))
  (Beat "ask-owner" "ask-owner" lee.id
   "You ask Lee whether lending the boat means Oona may take it home. ‘I'm offering a turn here, not giving it away,’ Lee says. Oona agrees and points to the dry cloth Lee brought for the end of the game. She will hand the boat back after her turn, and Lee will dry it. Both know what the loan includes before it begins. Lee places the cloth beside the basin without covering the route across the steps."
   "Lee offered a turn at the basin and will receive and dry the boat afterward." :pattern "ask ?thing when the loan ends" :after #("heard-oona"))
  (Beat "choose-first" "choose-first" lee.id
   "You ask Lee to offer Oona the first turn. Lee sets the boat beside the basin, within her reach, and says, ‘You choose whether anything goes in. I won't add a stone without asking.’ Oona takes the boat with both hands. She chooses one small stone and leaves the rest beside Lee. The early promise gives her control of this test: Lee cannot add to the load while she is deciding."
   "Lee agreed that Oona chooses the first load and no one adds a stone without asking." :pattern "offer oona the first turn with ?thing" :after #("heard-oona") :group "first-turn" :reveal #(#(boat.id oona.id)))
  (Beat "choose-show" "choose-show" lee.id
   "You ask Lee to show the empty boat first. Oona watches from beside the basin. Lee places the boat gently on the water with nothing aboard and keeps their hands nearby without holding it up. ‘It floats without either of us touching it,’ Oona says. Lee lifts it out and offers it to her for the next turn. The choice gives Oona a model to watch before deciding about a load, but Lee has used the first turn as a demonstration."
   "Lee showed an empty float before offering Oona the boat." :pattern "ask ?thing to show the empty boat" :after #("heard-oona") :group "first-turn" :reveal #(#(boat.id oona.id)))
  (Beat "first-load" "first-load" oona.id
   "Oona puts her one stone in the middle and lowers the boat into the basin. It settles a little but stays upright. She holds a finger near the rim without touching. Lee asks if she wants another stone. ‘Not yet. I want to see it stop moving,’ she says. Everyone waits until the little ripples fade. She asks Lee to take the stone out before they lift the boat, so she can see that the empty boat rises again."
   "Oona chose one stone, waited for the ripples, and saw the boat rise when it was removed." :pattern "try the first load with ?thing" :after #("choose-first"))
  (Beat "after-show" "after-show" oona.id
   "After watching Lee, Oona chooses one stone for her own turn. She puts it near the edge and the boat leans. Lee starts to reach toward it, then stops. ‘Can I help?’ they ask. Oona moves the stone toward the middle herself, and the boat comes level. ‘I wanted to try that,’ she says. Lee keeps their hands back while she watches the ripples fade. The empty demonstration gave her a way to compare the loaded boat with what she had seen before."
   "Oona adjusted her own stone after Lee asked before helping." :pattern "try after the demonstration with ?thing" :after #("choose-show"))
  (Beat "finish-first" "finish-first" lee.id
   "Oona hands the boat back to Lee after her one-stone test. ‘I knew what went in this time,’ she says. Lee dries their own boat and puts the stones aside. They agree that the next game starts with the person holding the boat choosing the load. Oona got the first turn rather than a demonstration; Lee learned that asking before adding a stone lets both players see what caused a change."
   "Oona chose the first load; Lee kept the boat and promised to ask before future additions." :pattern "finish oona first with ?thing" :after #("first-load") :group "ending" :reveal #(#(boat.id lee.id)))
  (Beat "finish-show" "finish-show" lee.id
   "Oona hands the boat back after making it level. Lee dries it and says, ‘Next time I'll ask before I reach in.’ Oona asks for another empty float next visit so she can remember where the water line starts. Lee agrees to show it only if she wants the demonstration; she may choose the first turn instead. The boat returns to its owner, and their plan for the next game now includes Oona's choice."
   "Lee kept the boat; both players agreed to ask before helping and offer Oona a choice next time." :pattern "finish after the demonstration with ?thing" :after #("after-show") :group "ending" :reveal #(#(boat.id lee.id)))
  (Beat "ask-loan" "ask-loan" lee.id
   "You ask if you may take the boat to the basin. Lee shakes their head gently. ‘I can carry it, and I can offer it to Oona when she is ready. Please don't take it without asking.’ They turn it over to show the smooth wooden bottom and the red side, then hold it level again. You agree to leave the boat with its owner until the agreed turn. Lee says it is easier to explain the game when everyone knows whose boat it is."
   "Lee kept their wooden boat and offered to lend it to Oona for an agreed turn." :pattern "ask ?thing about lending the boat" :after #("heard-lee"))
  (Beat "ask-last-time" "ask-last-time" oona.id
   "Oona tells you what happened last time. ‘Lee put in one more stone while I was looking at the water. Then it tipped. I thought my hand had done it.’ Lee hears her and says they should have told her first. Oona says she is willing to try again if the players say what they change. Lee agrees to name any addition before touching the boat. The story is not about proving which person was at fault; it gives them a rule they can use today."
   "Oona explained that an unseen extra stone made the earlier tip hard to understand." :pattern "ask ?thing about last time" :after #("heard-oona"))
  (Beat "check-basin" "check-basin" lee.id
   "Lee checks the basin before anyone puts the boat in. The water is shallow enough to see the bottom, and there is space on the step for the stones to stay dry. You ask where the boat will go if it drifts. Lee points to the opposite side, well inside the basin. Oona tries reaching from her place without leaning over anyone. They agree to keep the edge clear and take one action at a time so both can see what changes."
   "Lee checked the shallow basin and kept the stones beside it." :pattern "check the basin with ?thing" :after #("heard-oona"))
  (Beat "ask-middle" "ask-middle" oona.id
   "You ask how Oona can tell whether a stone is in the middle. She puts a finger on each side of the empty boat and brings them together above its floor. ‘Here is between my fingers,’ she says. Lee offers the stone rather than placing it for her. She sets it down and looks at both edges. The boat is still on the dry step; she has not yet committed to either first-turn plan. Lee keeps the remaining stones together so an extra one cannot be mistaken for part of the test."
   "Oona found a way to judge the middle without Lee placing the stone for her." :pattern "ask ?thing about the middle" :after #("heard-oona"))
  (Beat "ask-wait" "ask-wait" lee.id
   "You ask how long they should watch after a stone goes in. Lee says a number, then Oona points to a ripple still moving after the count. ‘Until the water gets still,’ she suggests. Lee agrees that the count is less useful than looking at what the water is doing. They practice waiting with the empty basin, letting a small ripple pass from one side to the other. No one has to rush the other into the next move."
   "Lee and Oona agreed to wait until the ripples settle before judging a load." :pattern "ask ?thing when to look" :after #("heard-oona"))
  (Beat "ask-next" "ask-next" oona.id
   "You ask Oona what she would tell someone new joining the game. ‘Say what you are going to put in, and wait until everyone sees it,’ she says. Lee adds that the person holding the boat can say no. Oona considers this and asks whether that includes Lee when the boat belongs to them. ‘Yes,’ Lee replies. ‘It's my boat, and I can still offer you a turn with rules we both understand.’ They agree to explain that before the next game."
   "Oona and Lee agreed to explain the load and ask the person holding the boat before changing it." :pattern "ask ?thing what to tell a new player" :after #("heard-oona")))
 :rooms [walk.id steps.id library.id rise.id]
 :cast {lee.id walk.id oona.id steps.id}
 :props {boat.id lee.id}
 :local {}
 :fixtures [boat.id]
 :aliases {lee.id #("lee") oona.id #("oona") steps.id #("reading steps" "steps")}
 :answers {"turn" turn-answer "boat" boat-answer "trust" trust-answer "water" water-answer}
 :village village))
(setv entry-room walk.id anchor-facts #("lee-bell-toy-boat" "lee-bell" "oona-bell" "iona-bell" "birchfield-21-birch-walk" "birchfield-reading-room-reading-steps" "birch-walk")
 walkthroughs {"finish-first" #("ask lee about the boat" "go to reading steps" "ask oona about her turn" "offer oona the first turn with lee" "try the first load with oona" "finish oona first with lee") "finish-show" #("ask lee about the boat" "go to reading steps" "ask oona about her turn" "ask lee to show the empty boat" "try after the demonstration with oona" "finish after the demonstration with lee")})
(setv optional-walkthroughs {"finish-first" #("ask lee about the boat" "ask lee about lending the boat" "go to reading steps" "ask oona about her turn" "ask oona about last time" "ask oona to choose a stone" "check the space with lee" "ask oona to practice asking for help" "ask lee when the loan ends" "check the basin with lee" "ask oona about the middle" "ask lee when to look" "ask oona what to tell a new player" "offer oona the first turn with lee" "try the first load with oona" "finish oona first with lee")})
(when (and (= __name__ "__main__") (in "--play" sys.argv)) (play-connected story-type))
