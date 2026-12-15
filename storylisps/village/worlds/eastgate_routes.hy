"The Pause on the Way"
(import sys)
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story play-connected])

(setv village (Village)
      shelter (village.fact "gravel-bus-shelter") board (village.fact "gravel-bus-shelter-route-board")
      card (village.fact "gravel-bus-shelter-kit-route-card") step (village.fact "market-repair-shed-wait-step")
      parcel (village.fact "eastgate-parcel-room") bina (village.one shelter.id "stewards")
      reem (village.one parcel.id "stewards") ned (village.fact "ned-lloyd") lia (village.fact "lia-kent")
      gravel (village.one shelter.id "street") avenue (village.one parcel.id "street")
      milk (village.fact "milk-row") market (village.fact "market-walk"))
(assert (= "public" (get shelter.fields "access") (get board.fields "access") (get step.fields "access") (get parcel.fields "access")))
(assert (= "outside" (get step.fields "setting")))
(assert (shelter.allowed? "manage" bina.id))
(assert (parcel.allowed? "manage" reem.id))
(assert (= shelter.id (board.one "building") (card.one "owner")))
(assert (card.allowed? "shift" bina.id))
(assert (in milk.id (gravel.targets "joins")))
(assert (in market.id (milk.targets "joins")))
(assert (in avenue.id (market.targets "joins")))
(assert (in avenue.id (gravel.targets "joins")))
(defn board-answer [w]
  (+ "The route board has " (board.attribute "cover" "spring-afternoon") " cover in spring. Its bus arrows do not by themselves establish a walking route."))
(defn route-answer [w]
  (cond (in "short-route" w.story) "The group took Gravel Cross and East Avenue; Ned rested at the parcel hatch." (in "long-route" w.story) "The group used Milk Row and Market Walk, stopped at the Wait Step, and continued to East Avenue." (in "heard-choice" w.story) "Ned will choose between a chair at the hatch and the known step." True "No route has been chosen."))
(defn chair-answer [w]
  (cond (in "ask-chair" w.story) "Reem reserved the chair at the hatch for Ned." True "Nobody has reserved the hatch chair yet."))
(defn crossing-answer [w]
  (cond (in "ask-crossing" w.story) "Lia agreed to coordinate the crossing when the cart stops." (in "study-crossing" w.story) "Lia showed where to wait but has not agreed to watch the group cross yet." True "The crossing arrangement has not been checked."))
(defn return-answer [w]
  (cond (in "check-return" w.story) "Bina will ask Ned which way he wants to return." True "The return walk has not been planned."))

(setv story-type
 (connected-story "The Pause on the Way" shelter.id
 "Bina is waiting at Gravel Bus Shelter with a question about Ned's walk to the parcel room. The sky has turned gray, and the group has time to agree a route before leaving. Ned wants to read his own label at the hatch. You can investigate the walk with Bina before choosing how to travel."
 "Learn what the walkers need and agree a route."
 {"short-route" #("short-route" "The short walk leaves Lia free and gives Ned a chair at the hatch.") "long-route" #("long-route" "The longer walk includes a known rest and a coordinated crossing.")}
 #(
  (Beat "heard-bina" "heard-bina" bina.id
   "‘Ned wants to get to the parcel room before the rain,’ Bina says. ‘The short way goes along East Avenue. The other way goes through Milk Row and Market Walk. He told me he may need a seat, and Lia said a cart could be crossing Milk Row. Please find out what matters to them before you draw a line.’ You ask if she can wait. ‘I'll be here at the shelter until you return,’ she says."
   "Bina asked you to check Ned's need for a seat and the cart on Milk Row." :pattern "ask ?thing about the walk")
  (Beat "read-board" "read-board" board.id
   "The route board lists the bus stops, not a walking time. Its arrows point toward Gravel Cross and East Avenue. You trace them with your finger and discover that a bus route is not necessarily the path a person will walk. Bina points out the shelter's address at 46 Gravel Cross. ‘Start there,’ she says. ‘Then ask a person on each part of the walk. A tidy arrow cannot tell us whether someone needs to stop.’"
   "The board shows the shelter and bus directions but does not answer the walkers’ needs." :pattern "read ?thing" :after #("heard-bina"))
  (Beat "heard-lia" "heard-lia" lia.id
   "Lia is on Milk Row, with her work bag tucked against her side. ‘The milk cart will cross the path near the dairy while the bottles come in,’ she says. ‘People can still pass, but they may have to wait for the driver to stop. I can stand there and tell the walkers when the path is clear, if they come this way.’ You ask whether that makes the path closed. ‘No. It makes it a place to take turns,’ she says."
   "Lia can watch the cart crossing on Milk Row; the path is usable with a pause." :pattern "ask ?thing about milk row" :after #("read-board"))
  (Beat "heard-ned" "heard-ned" ned.id
   "Ned is outside on Market Walk. ‘I can walk as far as the parcel room,’ he says, ‘but if I hurry all the way I will arrive too tired to read the label. A pause would help more than someone telling me to be quick.’ You ask if he would rather take the short way. ‘It depends where I can sit. I don't mind a longer walk if I know when we can stop.’ He offers to try the step outside the repair shed with you."
   "Ned wants a planned pause so he can read his own parcel label." :pattern "ask ?thing about his walk" :after #("heard-lia"))
  (Beat "checked-step" "checked-step" step.id
   "At the Wait Step, you sit and then stand while Ned watches. The outside step is beside Market Walk, with enough room to pause away from the shed door. Ned tries it. ‘I can get up from here if you give me a moment,’ he says. ‘I'd like to know before we set off that stopping is part of the plan, not a delay I've caused.’ You agree to tell Bina exactly that."
   "Ned tried the public Wait Step and asked for the pause to be part of the plan." :pattern "try ?thing" :after #("heard-ned"))
  (Beat "compared-routes" "compared-routes" bina.id
   "Back at the shelter you trace the two walks for Bina. The direct walk is Gravel Cross to East Avenue and the parcel room. The longer walk goes Gravel Cross, Milk Row, Market Walk, then East Avenue; the Wait Step is on Market Walk. ‘The short one gets us there sooner if Ned can rest at the parcel room,’ Bina says. ‘The longer one gives us the step, but Lia would need to watch the cart. Ask Ned which arrangement he wants before we decide.’"
   "Bina compared the short route with the longer route and its planned stop." :pattern "compare the routes with ?thing" :after #("checked-step"))
  (Beat "heard-choice" "heard-choice" ned.id
   "You repeat both plans to Ned at Market Walk. ‘If Reem can keep a chair for me at the parcel room, I'd like the short way,’ he says. ‘If not, I know this step works and I'd rather come by Milk Row.’ You ask whether he is happy for Lia to help at the crossing. ‘Please ask her first. I don't want to volunteer her while she's doing something else.’ You bring his answer back to Bina."
   "Ned accepts a short route with a chair or the longer route with the known step." :pattern "ask ?thing which route works" :after #("compared-routes"))
  (Beat "ask-chair" "ask-chair" reem.id
   "At the parcel room, Reem listens to the plan. ‘I can keep the chair beside the hatch until Ned arrives,’ she says. ‘He can sit and keep his place. Please tell him that before you start, so he doesn't have to guess whether the chair will still be here.’ She shifts the chair herself and leaves the way to the hatch open. You repeat her words back. Reem corrects one part: the chair is for his wait, not a reason to rush him."
   "Reem reserved a chair at the parcel hatch for Ned." :pattern "ask ?thing about a chair" :after #("heard-choice"))
  (Beat "ask-crossing" "ask-crossing" lia.id
   "Lia watches the cart move through once. ‘I'll be on Milk Row for a while,’ she says. ‘I can ask the driver to pause when you reach the dairy. Don't follow my hand unless the cart has actually stopped; I want you all to look too.’ You practice the words you will use to tell the others. ‘Wait at the edge, then walk when Lia and the driver say it is clear.’ Lia agrees that is the plan."
   "Lia agreed to coordinate a safe pause at the milk cart crossing." :pattern "ask ?thing to watch the crossing" :after #("heard-choice"))
  (Beat "check-weather" "check-weather" bina.id
   "You look up at the gray sky with Bina. A few drops strike the edge of the shelter, but the road is still dry. ‘We cannot promise when it will rain,’ she says. ‘We can promise not to send Ned on a route he has not agreed to just because the clouds look cross.’ You check that there is room under the shelter while the group gathers. Bina says she will ask everyone before changing the plan if the weather gets worse."
   "Bina will ask the walkers before changing the route if rain comes." :pattern "ask ?thing about the rain" :after #("heard-bina"))
  (Beat "check-chair-space" "check-chair-space" reem.id
   "Reem shows you where the chair will go at the hatch. The person waiting there can still hear their name without standing in the doorway. ‘Will he lose his place if he sits?’ you ask. ‘No,’ Reem says. ‘I'll keep his place and call him from here.’ She tries the view from the seat, then turns the chair slightly so the label will catch the light. She leaves room for other people to reach the hatch."
   "Reem checked that Ned can sit, hear his name, and keep his place." :pattern "check the chair with ?thing" :after #("ask-chair"))
  (Beat "ask-pause" "ask-pause" ned.id
   "You ask Ned how he wants someone to notice he needs a pause. ‘I'd rather say it than have everyone watch my feet,’ he replies. You agree that he can call a stop at any point, even if the plan already includes a seat. Ned tries the words ‘a moment here’ and you stop beside him, leaving space for someone else on the path. He nods. ‘That's all I meant. You don't have to make it into a meeting.’"
   "Ned can ask for another pause at any point on either walk." :pattern "ask ?thing about another pause" :after #("heard-ned"))
  (Beat "review-turn" "review-turn" lia.id
   "Lia points along Milk Row toward Market Walk and asks you to name the next turn. You point at the wrong corner first. ‘That would take us back toward the dairy,’ she says. You walk a few steps until the Market Walk sign is visible, then point again. She confirms it. The longer route is not just a line on paper now: you know where to wait for the cart and where the next street begins."
   "Lia helped you identify the turn from Milk Row to Market Walk." :pattern "review the turn with ?thing" :after #("heard-lia"))
  (Beat "short-route" "short-route" bina.id
   "You tell Bina that Reem will keep a chair. ‘Let's take the short walk,’ Ned says when Bina checks with him. From Gravel Cross you go along East Avenue to the parcel room. The chair is waiting at the hatch; Ned sits, catches his breath, and reads the label with Reem. Lia remains free to attend to her own work. The walkers miss the longer stop at the repair shed, but Ned has the pause he asked for."
   "Ned took the direct route and rested at the parcel hatch." :pattern "choose the short route with ?thing" :after #("ask-chair") :group "route")
  (Beat "long-route" "long-route" bina.id
   "You tell Bina that Lia agreed to watch the crossing. Ned chooses the longer route. At Milk Row the cart is moving, so everyone waits at the edge until the driver stops. On Market Walk Ned sits at the Wait Step and gets up when he is ready. Then the group goes along East Avenue to the parcel room. It takes longer and Lia spends part of her time helping, but Ned knows exactly where his rest comes."
   "Ned took the longer route, waited for the cart, and rested at the step." :pattern "choose the long route with ?thing" :after #("ask-crossing") :group "route")
  (Beat "study-crossing" "study-crossing" lia.id
   "You ask Lia to show you where she would stand. She points to the edge of the path, away from the place where the cart turns. You take one step back and see the driver can look toward you before moving. ‘If the driver cannot see you, ask me to speak,’ Lia says. You try saying ‘we'll wait here’ in a voice she can hear over the bottles. She replies that the words are clear. This is practice only; the cart has not been stopped for your group yet."
   "Lia showed a waiting place where the driver can see the walkers." :pattern "practice waiting with ?thing" :after #("heard-lia"))
  (Beat "study-label" "study-label" ned.id
   "Ned takes out an old empty envelope and shows you how he holds it in the light. ‘I like to read the address myself. When I am tired, the lines run together, so I put my thumb under the one I want.’ You try with your own thumb. Ned laughs when you cover the number. ‘Under it, not on it.’ Now you understand why a seat at the end matters to him even if the short path itself is easy."
   "Ned showed how he reads an address and why he wants to rest." :pattern "ask ?thing about reading" :after #("heard-ned"))
  (Beat "practice-map" "practice-map" board.id
   "You trace the longer route on a small copy beside the shelter board. Bina asks you to name each street rather than drawing a line through the middle of a block. ‘Gravel Cross, Milk Row, Market Walk, East Avenue,’ you say. She follows your finger and stops at Market Walk. ‘And the step is here.’ You add a dot. The dot does not promise a time; it tells the group where the planned pause belongs."
   "The route copy names four real streets and marks the Wait Step." :pattern "trace the long walk at ?thing" :after #("compared-routes"))
  (Beat "check-return" "check-return" bina.id
   "‘What if Ned wants to stop again on the way back?’ you ask. Bina looks at the two routes. ‘Then we ask him. The plan is an offer, not a rule that stops us listening.’ She says she can wait at the parcel room until he is ready to choose. You add a space to the bottom of the copy for the return, leaving it blank rather than making a promise for him."
   "Bina will ask Ned about the return instead of assuming the outward plan fits." :pattern "ask ?thing about the return" :after #("compared-routes")))
 :rooms [shelter.id board.id gravel.id milk.id market.id avenue.id step.id parcel.id]
 :cast {bina.id shelter.id lia.id milk.id ned.id market.id reem.id parcel.id}
 :props {card.id None}
 :local {}
 :fixtures [card.id]
 :aliases {bina.id #("bina") lia.id #("lia") ned.id #("ned") reem.id #("reem") board.id #("route board" "board") step.id #("wait step" "step")}
 :answers {"what is the board like" board-answer "route" route-answer "chair" chair-answer "crossing" crossing-answer "return" return-answer}
 :village village))
(setv entry-room shelter.id anchor-facts #("gravel-bus-shelter-route-board" "gravel-bus-shelter" "gravel-bus-shelter-kit-route-card" "market-repair-shed-wait-step" "eastgate-parcel-room" "bina-gray" "reem-moss" "ned-lloyd" "lia-kent")
 walkthroughs {"short-route" #("ask bina about the walk" "go to route board" "read route board" "go to gravel bus shelter" "go to gravel cross" "go to milk row" "ask lia about milk row" "go to market walk" "ask ned about his walk" "go to wait step" "try wait step" "go to market walk" "go to east avenue" "go to gravel cross" "go to gravel bus shelter" "compare the routes with bina" "go to gravel cross" "go to east avenue" "go to market walk" "ask ned which route works" "go to east avenue" "go to eastgate parcel room" "ask reem about a chair" "go to east avenue" "go to gravel cross" "go to gravel bus shelter" "choose the short route with bina") "long-route" #("ask bina about the walk" "go to route board" "read route board" "go to gravel bus shelter" "go to gravel cross" "go to milk row" "ask lia about milk row" "go to market walk" "ask ned about his walk" "go to wait step" "try wait step" "go to market walk" "go to east avenue" "go to gravel cross" "go to gravel bus shelter" "compare the routes with bina" "go to gravel cross" "go to east avenue" "go to market walk" "ask ned which route works" "go to milk row" "ask lia to watch the crossing" "go to gravel cross" "go to gravel bus shelter" "choose the long route with bina")})
(setv optional-walkthroughs {"short-route" #("ask bina about the walk" "ask bina about the rain" "go to route board" "read route board" "go to gravel bus shelter" "go to gravel cross" "go to milk row" "ask lia about milk row" "practice waiting with lia" "review the turn with lia" "go to market walk" "ask ned about his walk" "ask ned about reading" "ask ned about another pause" "go to wait step" "try wait step" "go to market walk" "go to east avenue" "go to gravel cross" "go to gravel bus shelter" "compare the routes with bina" "ask bina about the return" "go to route board" "trace the long walk at route board" "go to gravel bus shelter" "go to gravel cross" "go to east avenue" "go to market walk" "ask ned which route works" "go to east avenue" "go to eastgate parcel room" "ask reem about a chair" "check the chair with reem" "go to east avenue" "go to gravel cross" "go to gravel bus shelter" "choose the short route with bina")})
(when (and (= __name__ "__main__") (in "--play" sys.argv)) (play-connected story-type))
