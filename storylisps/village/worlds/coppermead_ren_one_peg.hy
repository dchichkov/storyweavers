"Ren arranges a play-shed loan around an existing return."
(import sys)
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [at-item connected-story play-connected])
(setv v (Village) ren (v.fact "ren-tan") shed (v.fact "bell-play-shed") way (v.one shed.id "street")
 mika (v.fact "mika-north") jay (v.fact "jay-north") strap (v.fact "ren-tan-parcel-strap")
 home (v.one ren.id "home") shelf (v.fact "bell-play-shed-hoop-shelf") slip (v.fact "bell-play-shed-hoop-shelf-stock-slip")
 crate (v.fact "bell-play-shed-chalk-crate") tag (v.fact "bell-play-shed-chalk-crate-stock-tag")
 peg-room (v.fact "bell-play-shed-corner-peg") marker (v.fact "bell-play-shed-corner-peg-location-marker")
 inventory (v.fact "bell-play-shed-kit-inventory-board")
 hoop "ren-return-hoop" chalk "ren-return-chalk" ticket "ren-return-ticket" board "ren-return-board" mat "ren-return-mat")
(assert (= (get shed.fields "access") "staff"))
(assert (shed.allowed? "manage" ren.id))
(assert (= (shed.one "stewards") ren.id))
(assert (in mika.id (ren.targets "neighbor")))
(assert (= (jay.one "parent") mika.id))
(assert (= (strap.one "owner") ren.id))
(assert (strap.allowed? "shift" ren.id)) (assert (not (strap.allowed? "take" jay.id)))
(assert (= (v.initial-placement strap.id) #(home.id "hook")))
(for [item [slip tag marker inventory]] (assert (= (item.one "owner") shed.id))
 (assert (item.allowed? "shift" ren.id)) (assert (not (item.allowed? "take" jay.id))))
(assert (= (v.initial-placement slip.id) #(shelf.id "shelf")))
(assert (= (v.initial-placement inventory.id) #(shed.id "hook")))

(defn plan-answer [w]
 (cond (in "lend-hoop" w.story) "Ren lends Jay one hoop until the agreed return; Mika will bring it to Ren rather than leave it at the staff door."
       (in "chalk-now" w.story) "Jay plays a chalk game outside while the hoop remains reserved for its expected return."
       (in "wait-for-return" w.story) "Jay waits for the named return and will ask Ren for a turn after it is checked."
       True "Ren has not yet chosen how to meet the request and the expected return."))
(defn choice-answer [w]
 (cond (in "choose-hoop" w.story) "Jay chose to ask for a timed hoop loan; Ren must record a return before it can leave."
       (in "choose-wait" w.story) "Jay chose to keep the hoop available for its expected return and consider a different game or a wait."
       True "Jay has not chosen whether to request a loan or leave the hoop available."))
(defn stock-answer [w]
 (cond (in "lend-hoop" w.story) (+ "The stock slip listed " (str (get slip.fields "count")) " hoops before the loan; Ren recorded one out separately.")
       True (+ "The stock slip listed " (str (get slip.fields "count")) " hoops; Jay has not taken one.")))
(setv story-type
 (connected-story "The Peg Kept Free" way.id
  (+ "Ren is outside " (get shed.fields "address") " when Jay asks for a hoop. Mika is waiting with Jay, and another neighbor has promised to return a hoop later. The shed is for staff, so Ren will bring out anything he agrees to lend. ‘I don't want to tell two people they have the same turn,’ he says. Jay wants to play now, but also wants the returning neighbor to know where the hoop should go.")
  "Help Ren and Jay choose whether to request a timed loan or keep the hoop available, then make the chosen plan clear."
  {"lend-hoop" #("one-hoop-with-a-return" "Jay rolls the hoop once in the clear space and stops it with a foot. Mika reads the return time back to Ren. The other neighbor has a named person to return to, rather than a hoop left at a closed door.")
   "chalk-now" #("a-game-while-the-peg-waits" "Jay tries the first chalk mark and steps aside for a passerby. The hoop is still at the shed, and the returning neighbor can find Ren at the agreed place.")
   "wait-for-return" #("a-turn-after-the-check" "Jay waits with Mika while Ren greets the returning neighbor. Ren checks the hoop before offering a later turn. Nobody has been promised an item that has not yet come back.")}
  #((Beat "ask-ren" "ask-about-return" ren.id
     "‘A neighbor said they would bring a hoop back this afternoon,’ Ren says. ‘I need to be here to receive it and check it, not just assume it has returned.’ Jay asks whether there is another hoop to borrow. ‘There may be,’ Ren says. ‘I need to check the shelf and make sure we agree when it comes back. Or we can leave it here and find another way to play.’ Mika asks Jay which matters more today: a hoop now or leaving the return arrangement simple."
     "Ren must receive and check an expected return; Jay can request a separate timed loan or wait." :pattern "ask ?thing about the return")
    (Beat "check-shed" "ask-about-shed" ren.id
     (+ "Ren points to " shed.name ". ‘The shed is staff-only. Wait outside and I'll check the shelf.’ He reads the " (slip.attribute "hue" "spring-morning") " stock slip at Hoop Shelf: it lists " (str (get slip.fields "count")) " hoops. The slip belongs to the shed and stays on the shelf. He returns outside without bringing a hoop yet. ‘A count is not a loan,’ he says. ‘Let's decide first which arrangement Jay wants to ask for.’")
     "Ren checks the staff shelf and its stock slip, but has not lent a hoop." :after #("ask-ren") :pattern "ask ?thing about the shed")
    (Beat "ask-jay" "ask-about-game" jay.id
     "Jay says, ‘I want to play before lunch, but I don't want the other person to lose their place.’ Mika asks whether Jay would enjoy a chalk game if the hoop must wait. ‘Maybe, if I can choose the marks,’ Jay says. Ren explains that a hoop loan needs a time and a named return, while a chalk game keeps the hoop at the shed. Jay asks to make the choice before anyone brings something out."
     "Jay can request a timed hoop loan or keep the hoop available and consider a chalk game." :after #("check-shed") :pattern "ask ?thing about the game")
    (Beat "choose-hoop" "request-hoop-loan" jay.id
     "Jay chooses to ask for one hoop now. Ren checks the board and says a loan is possible if it returns before the next use. Mika offers to bring it back to Ren in person. ‘I'll write that down before it leaves,’ Ren says. Jay agrees that the loan is not complete until the return time and holder are clear. The chalk option is set aside for this visit so the two plans do not claim the same time."
     "Jay chooses a hoop request; an agreed holder and return time are required before lending." :after #("ask-jay") :group "early-choice" :pattern "request a hoop loan with ?thing")
    (Beat "choose-wait" "keep-hoop-available" jay.id
     "Jay decides not to take a hoop before the expected return. ‘I can still play something,’ they say. Ren keeps the shelf as it is and offers either a small chalk game outside or a wait until he has checked the returned hoop. Mika asks Jay not to count the returning item as available until Ren has received it. Jay agrees. The timed loan plan is set aside for today."
     "Jay keeps the hoop available and chooses between chalk now and waiting for the checked return." :after #("ask-jay") :group "early-choice" :pattern "keep the hoop available with ?thing")
    (Beat "check-peg" "ask-about-corner-peg" ren.id
     (+ "Ren points through the staff doorway to the " (marker.attribute "hue" "spring-morning") " location marker at Corner Peg. It belongs to the shed and remains on its shelf. ‘The peg tells me where the returned hoop goes after I check it,’ he says. ‘It is not a place for a visitor to leave a hoop without telling me.’ Jay agrees to return any borrowed hoop to Ren, not hang it inside the staff shed.")
     "The corner marker identifies a staff storage place, not an unattended visitor return." :after #("ask-jay") :pattern "ask ?thing about the corner peg")
    (Beat "check-board" "ask-about-inventory" ren.id
     "The inventory board hangs on the staff shed hook. Ren checks it himself and shows you a separate blank loan ticket outside. ‘The board records what is out and who is responsible,’ he says. ‘The stock slip stays on the shelf; the loan ticket tells us what changed today.’ Mika asks to read a ticket before agreeing to carry anything. Ren leaves it blank until the plan is chosen."
     "Ren keeps the inventory board inside and uses a separate ticket for a specific loan." :after #("ask-jay") :pattern "ask ?thing about the inventory")
    (Beat "check-path" "test-outside-space" ren.id
     "The corner marker remains in the staff shed, so Ren stands at the public doorway and points out a flat space on Copper Way. Jay walks the outline of a small game while Mika pretends to carry a parcel past it. They fit if the game stays on one side of the path. Ren asks Jay to stop whenever anyone needs the space. ‘The marker stays where staff use it; we can make our own boundary outside,’ he says."
     "A game can use one side of the public path while the staff marker stays in place." :after #("choose-wait") :pattern "test the outside space with ?thing")
    (Beat "agree-time" "agree-on-loan-time" mika.id
     "Mika offers to return one hoop to Ren after the game and before the other neighbor's expected arrival. Ren names a time and asks Mika to repeat it. ‘I'll hand it to you, not leave it at the shed,’ Mika says. Jay checks that there is still time for a short roll. Ren writes Jay's name, Mika's return, and the time on the separate ticket. The shed's stock slip remains unchanged on the shelf."
     "Mika agrees to return the hoop directly to Ren before the expected arrival." :after #("choose-hoop") :reveal #(#(ticket way.id)) :pattern "agree on a loan time with ?thing")
    (Beat "prepare-hoop" "ask-for-one-hoop" ren.id
     "Ren checks the ticket, goes into the staff shed, and brings one hoop outside. He looks over its rim before handing it to Jay for the agreed game. The ticket stays with Ren so the return is visible on the inventory record. Jay does not enter the shed or take the stock slip. Mika repeats that they will return the hoop to Ren in person."
     "Ren explicitly lends one checked hoop to Jay under the recorded return agreement." :after #("agree-time") :reveal #(#(hoop way.id) #(ticket ren.id)) :pattern "ask ?thing for the agreed hoop")
    (Beat "practice-hoop" "practice-return" jay.id
     "Jay rolls the hoop slowly along the clear side and catches it before the path. Mika asks what happens at return time. Jay says, ‘We bring it to Ren and tell him it is back.’ Ren adds that he will check it and put it on Corner Peg himself. They practice the words once without putting the hoop away. The returning neighbor's later visit remains a separate event."
     "Jay practices a slow roll and names the direct return to Ren." :after #("prepare-hoop") :pattern "practice the return with ?thing")
    (Beat "check-chalk" "ask-about-chalk" ren.id
     (+ "Ren checks the " (tag.attribute "hue" "spring-morning") " stock tag at Chalk Crate in the staff shed. The tag stays on its shelf. He brings out one small piece of chalk for Jay to use outside; no hoop leaves the shed. ‘Draw where people can step around the marks,’ he says. Jay asks whether a watcher may choose not to jump, and Mika says watching can be a turn too.")
     "Ren brings out one chalk piece while the hoop remains at the shed." :after #("choose-wait" "check-path") :reveal #(#(chalk way.id)) :pattern "ask ?thing about the chalk")
    (Beat "try-chalk" "draw-a-short-game" jay.id
     "Jay draws two short marks and a longer one on the clear side of the path. Mika tries the short pair; Jay steps to the long mark. A passerby approaches, and both stop to let them through. Jay redraws one mark farther from the edge after noticing where the person walked. ‘We can change the game without taking the hoop,’ they say. Ren checks that the doorway remains clear for the later return."
     "Jay tests a chalk game and moves a mark to leave the public path clear." :after #("check-chalk") :reveal #(#(mat way.id)) :pattern "draw a short game with ?thing")
    (Beat "plan-wait" "plan-the-wait" mika.id
     "Mika asks Ren where Jay should wait without covering the shed door. Ren points to a seat at the side of Copper Way. He will greet the returning neighbor at the door, check the hoop, and then tell Jay whether it is ready for another turn. Jay asks if that is a promise of a hoop. ‘It is a promise to ask after it is checked,’ Mika says. Jay agrees and writes ASK AFTER CHECK on a separate card."
     "Jay and Mika arrange to wait and ask only after Ren checks the returned hoop." :after #("choose-wait" "check-path") :reveal #(#(board way.id)) :pattern "plan the wait with ?thing")
    (Beat "check-strap" "ask-about-strap" ren.id
     (+ "Ren's " (strap.attribute "hue" "spring-morning") " parcel strap came from his hook at home. It belongs to him, not the shed. Jay asks whether it could hold a hoop to the door. Ren says no: he needs the strap for his own work, and a returned hoop must be handed to him for a check. He keeps the strap in his bag and offers the separate loan ticket for the record instead.")
     "Ren keeps his personal parcel strap; a direct handoff and separate ticket record a hoop return." :after #("ask-jay") :pattern "ask ?thing about the strap")
    (Beat "lend-hoop" "begin-the-hoop-game" jay.id
     "Jay rolls the borrowed hoop along the marked clear side and catches it before it reaches the public path. Mika keeps the agreed return time and stays available to carry it back. Ren has the loan ticket and will receive the other neighbor separately. The hoop belongs to the shed; the agreement gives Jay a short use, not a change of ownership."
     "Jay plays with one hoop under Ren's timed loan and Mika's direct return agreement." :after #("practice-hoop") :group "result" :reveal #(#(hoop jay.id)) :pattern "begin the hoop game with ?thing")
    (Beat "chalk-now" "begin-the-chalk-game" jay.id
     "Jay uses the chalk marks they tested, giving Mika the shorter turn and choosing the longer mark for themselves. When someone approaches, both stop and leave the path clear. Ren puts the unused hoop plan aside and remains ready to receive the later return. The game can begin now, but it does not use or promise the hoop."
     "Jay begins a chalk game while Ren keeps the hoop available for the expected return." :after #("try-chalk") :group "result" :reveal #(#(chalk way.id) #(jay.id way.id)) :pattern "begin the chalk game with ?thing")
    (Beat "wait-for-return" "wait-for-the-check" mika.id
     "Jay and Mika wait at the side while Ren meets the returning neighbor. Ren receives the hoop, checks its rim, and only then says it is ready for another turn. Jay asks to use it later; Ren agrees a new time rather than treating the earlier return as a loan already made. The staff peg and stock slip remain inside under Ren's care."
     "Ren receives and checks the returned hoop before Jay asks for a later turn." :after #("plan-wait") :group "result" :reveal #(#(jay.id way.id) #(mika.id way.id) #(board way.id)) :pattern "wait for the check with ?thing"))
  :rooms [way.id shed.id shelf.id crate.id peg-room.id home.id] :closed [shed.id shelf.id crate.id peg-room.id home.id]
  :cast {ren.id way.id mika.id way.id jay.id way.id}
  :props {strap.id None slip.id None tag.id None marker.id None inventory.id None hoop None chalk None ticket None board None mat None}
  :local {hoop (Entity "item" "the borrowed hoop" #("hoop") "Ren lends this hoop only under a specific return agreement.") chalk (Entity "item" "the short chalk" #("chalk") "Ren brings out chalk for a game beside the path.") ticket (Entity "item" "the hoop loan ticket" #("ticket") "The ticket names Jay, Mika, and the agreed return time.") board (Entity "feature" "the waiting card" #("waiting card") "A card says to ask after Ren checks the return.") mat (Entity "feature" "the chalk marks" #("marks") "The marks leave room for people to pass.")}
  :fixtures [strap.id slip.id tag.id marker.id inventory.id hoop chalk ticket] :aliases {ren.id #("ren") mika.id #("mika") jay.id #("jay") strap.id #("parcel strap") slip.id #("stock slip") tag.id #("chalk tag") marker.id #("corner marker") inventory.id #("inventory board")}
  :answers {"what is the game plan" plan-answer "what did jay choose first" choice-answer "what is on the stock slip" stock-answer "where is the borrowed hoop" (fn [w] (at-item w hoop)) "where is the inventory board" (fn [w] (at-item w inventory.id))}
  :village v))
(setv entry-room way.id anchor-facts #("ren-tan" "ren-tan-parcel-strap" "mika-north" "jay-north" "bell-play-shed" "bell-play-shed-hoop-shelf-stock-slip" "bell-play-shed-chalk-crate-stock-tag" "bell-play-shed-corner-peg-location-marker" "bell-play-shed-kit-inventory-board"))
(setv walkthroughs {"lend-hoop" #("Ask Ren Tan about the return." "Ask Ren Tan about the shed." "Ask Jay North about the game." "Request a hoop loan with Jay North." "Agree on a loan time with Mika North." "Ask Ren Tan for the agreed hoop." "Practice the return with Jay North." "Begin the hoop game with Jay North.")
 "chalk-now" #("Ask Ren Tan about the return." "Ask Ren Tan about the shed." "Ask Jay North about the game." "Keep the hoop available with Jay North." "Test the outside space with Ren Tan." "Ask Ren Tan about the chalk." "Draw a short game with Jay North." "Begin the chalk game with Jay North.")
 "wait-for-return" #("Ask Ren Tan about the return." "Ask Ren Tan about the shed." "Ask Jay North about the game." "Keep the hoop available with Jay North." "Test the outside space with Ren Tan." "Plan the wait with Mika North." "Wait for the check with Mika North.")})
(when (and (= __name__ "__main__") (in "--play" sys.argv)) (play-connected story-type))
