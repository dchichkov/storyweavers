"Miles shows how an edge moves paste, then chooses what to leave ready."
(import sys)
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item play-connected])
(setv v (Village) miles (v.fact "miles-knox") card (v.fact "miles-knox-dough-card") beth (v.fact "beth-knox") ewan (v.fact "ewan-knox") home (v.fact "fernwick-27-bracken-hill") street (v.one home.id "street") road (v.fact "school-brae") table "miles-scrape-table" board "miles-scrape-board" paste "miles-scrape-paste" bowl "miles-scrape-bowl" tray "miles-scrape-card-tray" line "miles-scrape-line" mark "miles-scrape-mark" beth-paper "miles-scrape-beth-paper" note "miles-scrape-note")
(assert (= (card.one "owner") miles.id))
(assert (card.allowed? "shift" miles.id))
(assert (card.allowed? "lend" miles.id))
(assert (in miles.id (ewan.targets "parent")))
(assert (in beth.id (miles.targets "housemate")))
(assert (= (get home.fields "access") "family"))
(assert (in road.id (street.targets "joins")))
(setv entry-room street.id anchor-facts #("miles-knox" "miles-knox-dough-card" "beth-knox" "ewan-knox" "fernwick-27-bracken-hill" "bracken-hill" "school-brae"))
(defn card-place [w] (at-item w card.id))
(defn permission [w] (cond (in "bring" w.story) "Miles brought his card for the practice and keeps control of it; he has not lent it to the visitor." (in "ask-card" w.story) "Miles agreed to bring and use his own card; he has not brought it out yet." True "Miles has not yet agreed to bring his card for the practice."))
(defn paste-state [w] (cond (in "spread" w.story) "Miles spread the practice paste into a thin line on the board for Ewan to see." (in "collect" w.story) "Miles collected the practice paste in the bowl; the board is clear." (in "try-edge" w.story) "Miles moved the paste into a small line on the board during the test." (in "set-out" w.story) "The practice paste is on the board; Miles has not tested his card against it yet." True "The group has not yet put out the practice paste."))
(defn choice [w] (cond (in "collect" w.story) "Miles chose to clear the board and has collected the paste in the bowl." (in "spread" w.story) "Miles chose to leave a line for Ewan and has spread the paste on the board." (in "choose-clear" w.story) "Miles chose to clear the board; the paste has not yet been collected." (in "choose-show" w.story) "Miles chose to leave a line for Ewan; the paste has not yet been spread." True "Miles has not yet chosen what to do with the practice paste."))
(defn outcome [w] (cond (in "end-clear" w.story) "Beth can use the cleared board; the practice paste stays in its bowl." (in "end-show" w.story) "Ewan can study the line on the board; Beth must wait for that board." (in "check-clear" w.story) "Beth checked the cleared board and laid her paper on it; the paste is in the bowl." (in "collect" w.story) "The paste is in the bowl, but Beth has not yet checked the cleared board." (in "check-show" w.story) "Ewan checked the line on the board; Beth is waiting with her paper." (in "spread" w.story) "The line is on the board, but Ewan has not yet checked what it shows." True "The group has not finished the chosen plan."))
(setv story-type (connected-story "The Edge of Miles's Card" street.id
 "Miles, a baker, offers to show Ewan how the edge of his dough card can move a little flour paste on a board. Beth wants the same board clear for her own work. Ewan wants a line left long enough to study. Miles will test his card before deciding whether to collect the paste and free the board or leave a line for Ewan. The paste is only for practice."
 "Watch Miles test the edge, then help him carry out and check the plan he chooses."
 {"end-clear" #("board-clear" "Miles collects the paste and Beth has the board.") "end-show" #("line-to-study" "Miles leaves a line on the board for Ewan to study.")}
 #((Beat "ask-miles" "ask-miles" miles.id
 "Miles stands outside with Ewan and Beth. ‘When I work with dough, I use an edge to bring a soft bit off the board,’ he says. Ewan asks to see the movement slowly. Beth has her own paper ready and would like to use the same board. Miles suggests trying a little flour paste first, then deciding whether to leave it out or clear it away."
 "Miles offered an edge practice while Beth needs the board." :pattern "ask ?thing about the card practice")
 (Beat "ask-ewan" "ask-ewan" ewan.id
 "Ewan says he can watch the first movement, but would like a line left on the board so he can study its edge after Miles stops. ‘I don't need to take the card,’ he says. Beth answers that she needs the board flat and clear to put down her paper. Neither asks the other to give up without hearing what the practice shows."
 "Ewan wants a line to study and Beth wants a clear board." :after #("ask-miles") :pattern "ask ?thing what he wants to see")
 (Beat "ask-beth" "ask-beth" beth.id
 "Beth shows the paper she wants to use. It needs a clean flat place; putting it over wet paste would mark the paper. ‘I can wait for a short lesson,’ she says, ‘but please tell me if the board will stay in use.’ Ewan agrees that leaving a line has a cost for her. Miles says the choice will be his to make after they test the card."
 "Beth can wait briefly but needs to know whether the board will be clear." :after #("ask-ewan") :pattern "ask ?thing about the board")
 (Beat "ask-card" "ask-card" miles.id
 "Miles says the dough card is his. He agrees to bring it out and use it for this practice. ‘Please don't take it from me,’ he tells you. ‘I can show the angle slowly while Ewan watches.’ ‘Does it cut?’ Beth asks. ‘It has a flat edge for pushing,’ Miles says. He keeps his hand clear of its path."
 "Miles agreed to bring and control his own card." :after #("ask-beth") :pattern "ask ?thing about his card")
 (Beat "bring" "bring" miles.id
 "Miles goes to his family home and returns with his dough card. He puts it on a small tray by the board. Beth sets her paper aside, and Ewan leaves the public path clear. ‘This is a practice bit, not food we are making for a meal,’ Miles says. He will put a little paste on the board only after everyone is ready to watch."
 "Miles brought his card and set it on a tray." :after #("ask-card") :reveal #(#(card.id tray) #(table street.id) #(board table) #(bowl table) #(tray table) #(note table)) :pattern "prepare the card practice with ?thing")
 (Beat "set-out" "set-out" miles.id
 "Miles sets a small bit of flour paste on the board. It sits in a small pile. He places the bowl beside the board and leaves the card on its tray until Ewan can see. Beth keeps her paper back from the wet practice bit. ‘Tell me when you can see my hand,’ Miles says."
 "Miles put one bit of practice paste on the board." :after #("bring") :reveal #(#(paste board)) :pattern "set out the practice paste with ?thing")
 (Beat "look-edge" "look-edge" ewan.id
 "Ewan looks at the flat face of the card and then its edge. He asks Miles to make the first movement away from his hand so he can see the paste collect in front of it. Miles agrees. Beth watches from the side of the board and can see the paste as well. Nobody has moved it with the card yet."
 "Ewan asked to see the edge move away from Miles's hand." :after #("set-out") :pattern "inspect the card edge with ?thing")
 (Beat "try-edge" "try-edge" miles.id
 "Miles sets the edge against the paste and pushes slowly across a short part of the board. The paste gathers into a little line in front of the card. He lifts the card and sets it back on its tray. Ewan points to the line: ‘I saw the paste move, but I want another look at its edge.’ Beth says she can see what he means; her paper is still waiting."
 "Miles moved the paste into a small line and returned the card to its tray." :after #("look-edge") :reveal #(#(line board)) :pattern "try the card edge with ?thing")
 (Beat "discuss" "discuss" beth.id
 "Beth asks whether Ewan can remember the line from this one look. He says he might, but would rather follow it with his eyes after Miles puts the card away. Beth can wait for that, though her paper will not have the board yet. Miles points to the bowl: he could instead collect the paste now, clear the board, and describe the movement again later."
 "Beth and Ewan named what each plan would give them and cost the other." :after #("try-edge") :pattern "discuss the board with ?thing")
 (Beat "choose-clear" "choose-clear" miles.id
 "Miles chooses to clear the board for Beth. ‘Ewan, I will tell you how I moved the card, but you won't have this line to look at afterward,’ he says. Ewan agrees and asks to watch the collection as well. The paste is still on the board. Miles has not yet moved it into the bowl."
 "Miles chose to clear the board; paste remains there for now." :after #("discuss") :group "plan" :pattern "choose to clear the board with ?thing")
 (Beat "collect" "collect" miles.id
 "Miles uses his card to bring the practice paste together and lift it into the bowl. He returns the card to its tray. Beth can see the board, but she has not yet checked it with her paper. Ewan watches the edge and says he saw where the paste went. Miles does not claim Ewan has a line left to study."
 "Miles collected the paste in the bowl." :after #("choose-clear") :reveal #(#(paste bowl) #(line None)) :pattern "collect the practice paste with ?thing")
 (Beat "check-clear" "check-clear" beth.id
 "Beth looks over the board and touches a clear corner with her own paper. There is no paste under it. She lays the paper flat and thanks Miles for making the space available. Ewan asks Miles to describe the card's short push once more. Miles points to the tray and explains the movement without pretending the old line is still on the board."
 "Beth checked the clear board and laid down her paper." :after #("collect") :reveal #(#(mark board) #(beth-paper board)) :pattern "check the cleared board with ?thing")
 (Beat "end-clear" "end-clear" beth.id
 "Beth begins her work on the clear board. The practice paste remains in the bowl and Miles's card stays on its tray. Ewan gives up the chance to study the old line, but has seen both the first push and the collection. Miles says they can arrange another demonstration when the board is free again."
 "Beth has the board; the paste is collected." :after #("check-clear") :reveal #(#(note bowl)) :pattern "finish with the clear board with ?thing")
 (Beat "choose-show" "choose-show" miles.id
 "Miles chooses to leave a line for Ewan. ‘Beth, the board will stay in use a little longer,’ he says. Beth agrees to wait, and asks him to tell her when they are done. The small test line is still on the board. Miles has not yet spread the longer line Ewan will study."
 "Miles chose a line for Ewan; the new line has not yet been spread." :after #("discuss") :group "plan" :pattern "choose to leave a line with ?thing")
 (Beat "spread" "spread" miles.id
 "Miles uses his card to draw the practice paste into a longer thin line on the board, then returns the card to its tray. Ewan can see the edge of the line without touching it. Beth keeps her paper aside. ‘Does the line look the same from end to end?’ Miles asks Ewan."
 "Miles spread a longer line for Ewan to study." :after #("choose-show") :reveal #(#(line paste)) :pattern "spread the practice line with ?thing")
 (Beat "check-show" "check-show" ewan.id
 "Ewan follows the line with his eyes. At one end the paste is thicker; at the other he can see more board through it. ‘Your hand did not move quite the same way all along,’ he says. Miles agrees that this is what this line shows; one line does not prove what will happen every time. Beth waits with her paper and asks them to tell her when the board is clear."
 "Ewan checked the line while Beth waited for the board." :after #("spread") :reveal #(#(mark line)) :pattern "study the practice line with ?thing")
 (Beat "end-show" "end-show" ewan.id
 "Ewan stays to look at the line again. The practice paste remains on the board, and Miles's card stays on its tray. Beth keeps her paper aside and gives up the board for now. Miles promises to collect the paste and tell Beth when he has actually cleared the board; until then nobody claims it is ready for her work."
 "Ewan has a line to study; Beth waits for the board." :after #("check-show") :reveal #(#(note board)) :pattern "finish with the line to study with ?thing")
 (Beat "detail-owner" "detail-owner" miles.id "Miles says the card is his and he has not lent it. He will move it himself for the practice and return it to the tray between movements." "Miles explained who controls the card." :after #("bring") :pattern "ask ?thing who controls the card")
 (Beat "detail-edge" "detail-edge" miles.id "Miles says the edge pushed the soft bit in the direction his hand moved. It did not cut the board, and a different paste or a different movement might leave another line." "Miles explained what the test showed." :after #("try-edge") :pattern "ask ?thing about the edge test")
 (Beat "detail-wait" "detail-wait" beth.id "Beth says she can wait, but she wants an honest answer about whether the board is actually clear. A promise to clear it later is not the same as having space for her paper now." "Beth explained the difference between a plan and a clear board." :after #("discuss") :pattern "ask ?thing about waiting")
 (Beat "detail-line" "detail-line" ewan.id "Ewan says he wants to look at the line itself, not merely hear that there was one. If Miles collects it, Ewan can remember what he saw but cannot inspect the old line again." "Ewan explained why the line matters to him." :after #("try-edge") :pattern "ask ?thing why the line matters")
 (Beat "detail-paste" "detail-paste" miles.id "Miles says the flour paste is a small practice bit. They are using it to watch movement, not preparing it as a meal. Once the practice ends, he will deal with it before putting the board away." "Miles explained the practice material." :after #("set-out") :pattern "ask ?thing about the paste")
 (Beat "detail-choice" "detail-choice" ewan.id "Ewan says either choice has a cost: Beth waits for a line, or Ewan loses the chance to study it. Miles can choose after hearing both of them." "Ewan compared the two plans." :after #("discuss") :pattern "ask ?thing what the choice changes")
 (Beat "detail-space" "detail-space" beth.id "Beth points out that the table is beside the public path. People can pass without moving the board. She keeps her paper near her rather than spreading it across the path while she waits." "Beth explained the space beside the table." :after #("bring") :pattern "ask ?thing about the path")
 ) :rooms [street.id road.id home.id] :closed [home.id] :cast {miles.id street.id beth.id street.id ewan.id street.id} :props {card.id home.id table None board None paste None bowl None tray None line None mark None beth-paper beth.id note None}
 :local {table (Entity "feature" "the practice table" #("table") "A small table beside the public path.") board (Entity "feature" "the shared board" #("board") "The board can hold the paste practice or Beth's paper.") paste (Entity "feature" "the practice paste" #("paste") "A small bit of flour paste for the practice.") bowl (Entity "feature" "the paste bowl" #("bowl") "A bowl for collecting the practice paste.") tray (Entity "feature" "the card tray" #("tray") "A tray where Miles puts his card between movements.") line (Entity "feature" "the paste line" #("line") "A line made by the movement of Miles's card.") mark (Entity "feature" "the work mark" #("work mark") "A mark of the checked work.") beth-paper (Entity "feature" "Beth's paper" #("beths paper") "Beth's own paper for her work.") note (Entity "feature" "the practice note" #("note") "A note of the chosen use of the board.")}
 :fixtures [card.id table board paste bowl tray line mark beth-paper note] :open-holders {table "on" board "on" bowl "in" tray "on" paste "on" line "on"} :aliases {miles.id #("miles") beth.id #("beth") ewan.id #("ewan") card.id #("card")}
 :answers {"where is miles card" card-place "what did miles agree" permission "where is the practice paste" (fn [w] (at-item w paste)) "what did miles choose" choice "what happened to the paste" paste-state "who can use the board" outcome} :village v))
(defclass MilesScrapePractice [story-type]
 (defn play-beat [self beat] (cond (= beat.id "detail-owner") (.play-beat (super) (beat._replace :reply (+ (permission self) " " (card-place self)))) (= beat.id "detail-line") (.play-beat (super) (beat._replace :reply (+ "Ewan wants to look at the line itself. " (paste-state self)))) (= beat.id "detail-choice") (.play-beat (super) (beat._replace :reply (+ (choice self) " " (outcome self)))) True (.play-beat (super) beat))))
(setv story-type MilesScrapePractice)
(setv walkthroughs {"end-clear" #("ask miles about the card practice" "ask ewan what he wants to see" "ask beth about the board" "ask miles about his card" "prepare the card practice with miles" "set out the practice paste with miles" "inspect the card edge with ewan" "try the card edge with miles" "discuss the board with beth" "choose to clear the board with miles" "collect the practice paste with miles" "check the cleared board with beth" "finish with the clear board with beth") "end-show" #("ask miles about the card practice" "ask ewan what he wants to see" "ask beth about the board" "ask miles about his card" "prepare the card practice with miles" "set out the practice paste with miles" "inspect the card edge with ewan" "try the card edge with miles" "discuss the board with beth" "choose to leave a line with miles" "spread the practice line with miles" "study the practice line with ewan" "finish with the line to study with ewan")})
(when (= __name__ "__main__") (when (in "--play" sys.argv) (play-connected story-type)))
