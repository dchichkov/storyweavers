"Nell Can Look First"
(import sys)
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story play-connected])

(setv village (Village)
      bryn (village.fact "bryn-lake") nell (village.fact "nell-lake") orla (village.fact "orla-finn")
      home (village.one bryn.id "home") mirror (village.one home.id "street") lane (village.fact "northmere-lane")
      notebook (village.fact "bryn-lake-notebook"))
(assert (= "host" (get bryn.fields "role")))
(assert (= 4 (get nell.fields "age")))
(assert (= bryn.id (nell.one "parent")))
(assert (in orla.id (bryn.targets "neighbor")))
(assert (= bryn.id (notebook.one "owner")))
(assert (= (get (village.initial-placement notebook.id) 0) home.id))
(assert (notebook.allowed? "shift" bryn.id))
(assert (in lane.id (mirror.targets "joins")))
(defn welcome-answer [w]
  (cond (in "finish-group" w.story) "Bryn gave one shared welcome; Orla then offered cups." (in "finish-arrivals" w.story) "Orla welcomes each arrival while Bryn stays beside Nell." (in "choose-group" w.story) "Bryn chose one shared welcome after the group arrives." (in "choose-arrivals" w.story) "Bryn chose individual welcomes as visitors arrive." True "Bryn has not chosen how to begin."))
(defn drawing-answer [w]
  (cond (in "try-group" w.story) "Nell chose to show the fish to one visitor after the shared greeting." (in "try-arrivals" w.story) "Nell showed the fish to one visitor after they had settled." (in "ask-picture" w.story) "Nell showed the fish’s tail while keeping the page in her own hands." True "Nell has not decided when to show the fish."))
(defn stop-answer [w]
  (cond (in "ask-stop" w.story) "Nell can say all done and turn the page face down." True "Nell has not chosen a way to stop showing the drawing."))
(defn path-answer [w]
  (cond (in "ask-path" w.story) "Orla checked that visitors can pass the table after Bryn moved a cup inward." True "The path has not been checked with the cups."))

(setv story-type
 (connected-story "Nell Can Look First" mirror.id
 "On Mirror Turn, Bryn is preparing a neighborhood welcome with Orla. Nell has a fish drawing she may want to show, but she wants to see who comes first. Bryn needs to decide whether everyone begins together or each visitor is welcomed on arrival."
 "Test the table and help Bryn choose how the welcome begins."
 {"finish-group" #("finish-group" "A shared welcome gives the group one start; early arrivals wait.") "finish-arrivals" #("finish-arrivals" "Visitors settle as they arrive; there is no single shared speech.")}
 #(
  (Beat "ask-bryn" "ask-bryn" bryn.id
   "Bryn is setting a small table on Mirror Turn for a neighborhood welcome. ‘I can greet everyone together when the group has arrived, or leave the table open and speak to people as they come,’ they say. ‘I want Nell to join without needing her to speak to a crowd before she is ready.’ Orla is willing to help. Bryn asks you to find out what Nell and Orla want before choosing how the welcome begins."
   "Bryn is choosing between one shared welcome and individual arrivals." :pattern "ask ?thing about the welcome")
  (Beat "ask-nell" "ask-nell" nell.id
   "Nell points to a drawing of a fish and then to the empty place beside it. ‘I can show this,’ she says. You ask whether she wants to hold it in front of everyone. She puts it down. ‘Maybe after I see who comes.’ Bryn asks if she would like them to hold it with her. Nell nods. They agree that Nell can show the picture later, and that looking at the arrivals first is not the same as refusing to join."
   "Nell wants to see who arrives before choosing whether to show her fish drawing." :pattern "ask ?thing about her drawing" :after #("ask-bryn"))
  (Beat "ask-orla" "ask-orla" orla.id
   "Orla is on the public path with two cups. ‘I can greet a person at the end of the table, or carry cups to a group after Bryn gives the welcome,’ she says. ‘I can't promise both at the same instant.’ You ask whether she can wait for Nell to choose about the picture. ‘Of course. I can ask what people want to drink without asking them to look at the drawing.’ Bryn says they will choose an order and tell both helpers."
   "Orla can greet individuals or serve a group, and will not demand Nell’s drawing." :pattern "ask ?thing about helping" :after #("ask-nell"))
  (Beat "test-table" "test-table" bryn.id
   "Bryn places the drawing at Nell's side of the table and leaves the middle clear. Orla tries approaching as a visitor, then stops where the table edge would block the path. Bryn moves a cup inward, leaving a clear way along Mirror Turn. Nell can see the visitor without having to lift her page. The group tries a shared greeting and then a one-person greeting; both can happen without putting the drawing into anyone's hands."
   "Bryn checked the clear path and kept Nell’s drawing within her own reach." :pattern "test the table with ?thing" :after #("ask-orla"))
  (Beat "choose-group" "choose-group" bryn.id
   "Bryn chooses one shared welcome. Orla will wait until the group is present, then offer the cups. Nell may stand beside Bryn or stay by her drawing; she does not have to show it as part of the welcome. Bryn asks Nell if she heard the plan. ‘I can look first,’ she says. This early choice gives everyone one common start but asks the first arrivals to wait a little."
   "Bryn chose a shared welcome; early arrivals wait while Nell decides about her drawing." :pattern "choose a shared welcome with ?thing" :after #("test-table") :group "start")
  (Beat "choose-arrivals" "choose-arrivals" bryn.id
   "Bryn chooses to welcome people one at a time. Orla will greet at the end of the table while Bryn sits with Nell, then bring each person over if they want a cup. Nell can show the fish to one person when she is ready. This early choice lets visitors settle as they arrive, but there will be no single moment when everyone hears the same welcome together."
   "Bryn chose individual arrivals; Orla greets each visitor while Nell stays beside Bryn." :pattern "choose individual arrivals with ?thing" :after #("test-table") :group "start")
  (Beat "try-group" "try-group" nell.id
   "The first two visitors arrive and wait beside the table without blocking the path. Nell watches them while Bryn tells her who they are. When another visitor joins, Bryn gives the short welcome and says the cups are available. Nell lifts her drawing partway, then lowers it. Bryn continues without calling attention to the movement. After the greeting, Nell asks one visitor if they want to see the fish. She controls the moment even though the group began together."
   "Bryn welcomed the group; Nell chose afterward to show her drawing to one visitor." :pattern "try the group welcome with ?thing" :after #("choose-group"))
  (Beat "try-arrivals" "try-arrivals" orla.id
   "The first visitor arrives. Orla offers a cup and asks if they would rather sit or look around. They choose a seat. Bryn tells Nell who has come and leaves the drawing beside her. Nell asks the visitor if they can see the fish's tail from their chair. When they say yes, she slides the paper closer herself. A second visitor arrives while this happens; Orla greets them without asking Nell to repeat the first exchange."
   "Orla welcomed arrivals separately; Nell showed her drawing to one settled visitor." :pattern "try the individual welcome with ?thing" :after #("choose-arrivals"))
  (Beat "finish-group" "finish-group" bryn.id
   "Bryn leaves the table ready after the shared greeting. Orla brings cups, and the first visitors can refer back to the same welcome. The early arrivals waited, but nobody had to guess when the group began. Nell keeps the fish drawing at her place and can choose whether to show it again. Bryn says they will ask before making it part of any future group welcome."
   "The shared welcome is complete; Nell keeps control of her drawing." :pattern "finish the shared welcome with ?thing" :after #("try-group") :group "ending")
  (Beat "finish-arrivals" "finish-arrivals" bryn.id
   "Bryn leaves the table open for further arrivals. Orla stays at its end, ready to offer a seat or a look around, while Bryn remains beside Nell. Visitors did not all hear one shared speech, but each had time to choose how to settle. Nell keeps her drawing and asks Bryn to stay beside her when the next person comes. Bryn agrees to check again rather than assuming the same choice will suit her all afternoon."
   "Individual welcomes continue; Nell keeps the drawing and Bryn stays beside her." :pattern "finish the individual welcome with ?thing" :after #("try-arrivals") :group "ending")
  (Beat "ask-picture" "ask-picture" nell.id
   "You ask Nell what she likes about the drawing. She points to the tail, then makes a small movement with her hand. ‘It goes this way,’ she says. Bryn asks whether you may hold the page. Nell says no and turns it toward you herself. You can see the tail without taking it. Bryn thanks her for showing it in the way she chose, and leaves the page at her place rather than putting it at the front of the table."
   "Nell showed the fish’s tail while keeping the drawing in her own hands." :pattern "ask ?thing about the fish" :after #("ask-nell"))
  (Beat "ask-path" "ask-path" orla.id
   "Orla walks past the table carrying the two cups. You ask whether a visitor can get through without moving the table. She turns sideways at the narrow point and says she would rather move the cup than ask every visitor to squeeze past. Bryn moves it inward and Orla walks through again. This time the path is clear and the cups remain within reach. The check belongs to either welcome plan, not just the one chosen later."
   "Orla checked the walking space and Bryn moved a cup inward." :pattern "ask ?thing about the path" :after #("ask-orla"))
  (Beat "ask-wait" "ask-wait" bryn.id
   "You ask what early visitors will do if Bryn chooses the shared start. ‘They can sit, take a cup, or look around. Waiting does not mean standing in a line,’ Bryn says. Nell asks whether she has to wait with everyone. Bryn says she can stay beside them and decide about the drawing later. Orla offers to tell each arrival when the group welcome is about to begin, so no one has to watch Bryn for a signal the whole time."
   "Bryn and Orla planned how early arrivals can wait for a shared start." :pattern "ask ?thing about waiting" :after #("ask-orla"))
  (Beat "ask-repeat" "ask-repeat" orla.id
   "You ask Orla what she will say to the second visitor in the individual plan. ‘The same two choices: sit or look around. I won't assume they want what the first person wanted,’ she says. You practice arriving twice and choose differently each time. Orla accepts both answers and brings a cup only when you ask. Bryn says repeated greetings can share words without making every visitor take the same path."
   "Orla practiced offering each arrival an independent choice." :pattern "ask ?thing to practice two arrivals" :after #("test-table"))
  (Beat "ask-stop" "ask-stop" nell.id
   "Bryn asks Nell what she can say if she has shown enough of the drawing. ‘All done,’ Nell says, and turns the page face down. You wait instead of asking to see the other side. Bryn tells her the drawing can stay with her. Orla practices thanking her without reaching for it. Nell turns it back up when she is ready. The signal works whether the welcome begins with a group or individual arrivals."
   "Nell chose all done and a face-down page as a way to end showing her drawing." :pattern "ask ?thing how to stop showing it" :after #("ask-nell"))
  (Beat "ask-change" "ask-change" bryn.id
   "You ask what happens if the chosen welcome no longer works. Bryn says they will ask Nell and Orla before changing it. A group can become individual greetings, or the table can pause until a clear space opens. ‘I don't want Nell to learn that we ask her once and then decide for her the rest of the day,’ Bryn says. Orla agrees to say when she needs to leave her place. They practice a short handoff without starting the welcome yet."
   "Bryn will ask Nell and Orla before changing the welcome plan." :pattern "ask ?thing about changing the plan" :after #("test-table"))
  (Beat "ask-cup" "ask-cup" orla.id
   "Orla asks you to try reaching a cup from Nell's place without leaning over the drawing. You cannot quite reach the handle. Bryn moves the cup to the clear side and Nell can take it without shifting her page. ‘I want water,’ she says. Orla fills the cup and returns it to that place. The little test separates the welcome from the picture: Nell can have a drink whether or not she decides to show the fish."
   "Orla and Bryn arranged a cup Nell can reach without moving her drawing." :pattern "ask ?thing about nell and the cup" :after #("test-table"))
  (Beat "ask-names" "ask-names" bryn.id
   "You ask how Nell will know who has arrived. Bryn says they can tell her each name quietly and wait for her to look. Nell asks whether she must say the names back. ‘Only if you want to,’ Bryn says. Orla offers to greet the visitors while Bryn does that. Nell points to the end of the table where she can see the path. Knowing who is present gives her a real choice about showing the picture."
   "Bryn will tell Nell who has arrived without requiring her to speak to them." :pattern "ask ?thing about the visitors names" :after #("test-table")))
 :rooms [mirror.id lane.id]
 :cast {bryn.id mirror.id nell.id mirror.id orla.id mirror.id}
 :props {notebook.id bryn.id}
 :local {}
 :fixtures [notebook.id]
 :aliases {bryn.id #("bryn") nell.id #("nell") orla.id #("orla")}
 :answers {"welcome" welcome-answer "drawing" drawing-answer "stop" stop-answer "path" path-answer}
 :village village))
(setv entry-room mirror.id anchor-facts #("bryn-lake" "nell-lake" "orla-finn" "northmere-23-mirror-turn" "bryn-lake-notebook" "mirror-turn")
 walkthroughs {"finish-group" #("ask bryn about the welcome" "ask nell about her drawing" "ask orla about helping" "test the table with bryn" "choose a shared welcome with bryn" "try the group welcome with nell" "finish the shared welcome with bryn") "finish-arrivals" #("ask bryn about the welcome" "ask nell about her drawing" "ask orla about helping" "test the table with bryn" "choose individual arrivals with bryn" "try the individual welcome with orla" "finish the individual welcome with bryn")})
(setv optional-walkthroughs {"finish-arrivals" #("ask bryn about the welcome" "ask nell about her drawing" "ask nell about the fish" "ask nell how to stop showing it" "ask orla about helping" "ask orla about the path" "ask bryn about waiting" "test the table with bryn" "ask orla to practice two arrivals" "ask bryn about changing the plan" "ask orla about nell and the cup" "ask bryn about the visitors names" "choose individual arrivals with bryn" "try the individual welcome with orla" "finish the individual welcome with bryn")})
(when (and (= __name__ "__main__") (in "--play" sys.argv)) (play-connected story-type))
