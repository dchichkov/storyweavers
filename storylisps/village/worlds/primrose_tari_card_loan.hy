"Tari decides how to share a dough card and a working method."
(import sys)
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [at-item connected-story play-connected])
(setv v (Village) card (v.fact "tari-day-dough-card") tari (v.one card.id "owner") pencil (v.fact "tari-day-pencil")
 home (v.one tari.id "home") rose (v.one home.id "street") shop (v.fact "primrose-cake-shop") road (v.one shop.id "street")
 sacha (v.one shop.id "stewards") window (v.fact "primrose-cake-shop-window-shelf") slip (v.fact "primrose-cake-shop-window-shelf-stock-slip")
 spike (v.fact "primrose-cake-shop-order-spike") marker (v.fact "primrose-cake-shop-order-spike-location-marker")
 rack (v.fact "primrose-cake-shop-cooling-rack") peg (v.fact "primrose-cake-shop-cooling-rack-rack-peg")
 paddle (v.fact "primrose-cake-shop-kit-order-paddle")
 board "tari-card-practice-board" clay "tari-card-practice-dough" guide "tari-card-paper-guide" loan "tari-card-loan-note" cloth "tari-card-clean-cloth")
(assert (= (card.one "owner") tari.id)) (assert (card.allowed? "lend" tari.id))
(assert (not (card.allowed? "take" sacha.id)))
(assert (= (v.initial-placement card.id) #(home.id "hook")))
(assert (= (pencil.one "owner") tari.id))
(assert (= (get shop.fields "access") "public"))
(assert (shop.allowed? "manage" sacha.id))
(assert (in tari.id (shop.targets "workers")))
(assert (in road.id (rose.targets "joins")))
(for [item [slip marker peg paddle]] (assert (= (item.one "owner") shop.id))
 (assert (item.allowed? "shift" sacha.id)) (assert (not (item.allowed? "take" tari.id))))

(defn plan-answer [w]
 (cond (in "loan-card" w.story) "Tari lends Sacha his cleaned dough card until the agreed time; the loan note stays with Tari."
       (in "teach-together" w.story) "Tari keeps his card and teaches Sacha the scraping movement on a separate practice board."
       (in "keep-guide" w.story) "Tari keeps his card; Sacha takes a separate paper guide and will practice with a different tool later."
       True "Tari has not chosen whether to lend the card, teach with it, or keep it."))
(defn test-answer [w]
 (if (in "compare-angles" w.story) "A shallow angle lifted the practice dough in one strip; the upright edge pushed it into a ridge. Both tests used the same board." "Tari and Sacha have not yet compared the two angles."))
(defn permission-answer [w]
 (if (in "ask-card" w.story) "Tari owns the dough card. Sacha asks before using it, and Tari chooses the terms of any loan." "Tari has not yet discussed the card's use."))
(setv story-type
 (connected-story "The Edge Tari Shares" rose.id
  (+ "Tari has brought his dough card from " (get home.fields "address") " to the cake shop. Sacha has seen him lift a soft strip cleanly from a board and asks to try. Tari does not mind showing the movement, but he needs his own card for tomorrow's baking. ‘I want to help,’ he says, ‘and I want to know when it will be back if it leaves my hand.’ Sacha agrees that trying a tool and borrowing it are two different requests.")
  "Help Tari and Sacha compare a movement, then choose whether to lend the card, teach, or make a guide."
  {"loan-card" #("a-loan-with-a-time" "Sacha reads the return time back and places the cleaned card in a separate sleeve. Tari keeps the loan note. Both know who has the tool and when the next handoff will happen.")
   "teach-together" #("a-turn-on-the-board" "Sacha tries the shallow angle, stops, and changes the grip without Tari taking over. The strip lifts cleanly. Tari keeps his card and Sacha has felt the movement rather than only hearing about it.")
   "keep-guide" #("a-paper-guide-for-later" "Sacha follows the arrows on the separate guide with a finger. Tari puts his own card away for tomorrow. The guide keeps the idea available even though the tool stays with its owner.")}
  #((Beat "ask-tari" "ask-about-card" tari.id
     "‘I use the edge to lift dough from the board,’ Tari says. ‘When I hold it too upright, I push the dough into a ridge instead.’ Sacha asks whether the shape of the card or the way it is held matters more. ‘Let's keep the card and board the same and change the angle,’ Tari suggests. He puts the card on the clear side of his own bag while Sacha brings out a separate practice board."
     "Tari proposes comparing two angles with the same card and board." :pattern "ask ?thing about the card")
    (Beat "ask-card" "ask-about-lending" tari.id
     (+ "The " (card.attribute "hue" "spring-morning") " dough card belongs to Tari and normally hangs at his home. Sacha cannot take it without his permission. Tari says Sacha may try it while he is present, after asking each time. A loan away from the shop would need a return time. Sacha repeats the difference: ‘I can ask to try it here; taking it home is a separate agreement.’ Tari nods.")
     "Tari permits a supervised trial but has not agreed to a loan." :after #("ask-tari") :pattern "ask ?thing about lending")
    (Beat "ask-sacha" "ask-about-shop-space" sacha.id
     (+ "Sacha manages the public cake shop at " (get shop.fields "address") ". ‘The window shelf and order spike are busy, but we can use a small board at the side if the way to the counter stays clear.’ Tari brings his own card from Rose Bend; Sacha brings a little practice dough on a separate board. They leave the shop's order paddle on its hook for serving, not for the test.")
     "Sacha permits a small practice at the shop while the order route and paddle remain available." :after #("ask-card") :reveal #(#(board shop.id) #(clay shop.id) #(tari.id shop.id) #(card.id shop.id)) :pattern "ask ?thing about shop space")
    (Beat "check-orders" "check-the-order-spike" marker.id
     "The order spike marker belongs to the shop and remains on its shelf. A customer needs to reach the counter without stepping around the board. Sacha moves the practice board to the side and asks you to approach as if collecting an order. You can stop without touching the board. Tari says they can pause a test whenever someone needs the space; a clean result is not worth blocking a real order."
     "The practice board stays clear of the order spike and customer route." :after #("ask-sacha") :pattern "check the order space by ?thing")
    (Beat "check-stock" "read-the-stock-slip" slip.id
     (+ "The " (slip.attribute "hue" "spring-morning") " Window Shelf stock slip lists " (str (get slip.fields "count")) " rolls. Sacha leaves it on the shelf for customers and staff. Tari checks that the practice dough is separate from those rolls and the serving paddle. ‘Our test must not change the count or get in the way of food for sale,’ he says. Sacha keeps the practice board at the side, away from the window shelf.")
     "The shop's roll count and serving area stay separate from the practice dough." :after #("check-orders") :pattern "read ?thing")
    (Beat "test-upright" "test-upright-edge" tari.id
     "Tari holds the card nearly upright and pushes it across the practice board. The soft dough gathers in a small ridge ahead of the edge. He stops before it reaches the far side and shows Sacha the ridge. ‘That's the movement I want to compare, not a mistake to hide,’ he says. Sacha returns the dough to the same starting place. Tari keeps the card until Sacha asks for a turn."
     "The upright edge pushes the practice dough into a ridge on the board." :after #("check-stock") :pattern "test the upright edge with ?thing")
    (Beat "test-shallow" "test-shallow-edge" tari.id
     "Tari lowers the edge and slides it under the same strip. This time the card lifts the dough in one piece. Sacha asks to see the side of his hand and Tari repeats the movement slowly. ‘The card is not sharper now,’ Sacha says. ‘You changed how it meets the board.’ Tari agrees, then asks Sacha to compare the two results rather than memorize his exact hand position."
     "The shallower angle lifts the same practice dough in one strip." :after #("test-upright") :pattern "test the shallow edge with ?thing")
    (Beat "compare-angles" "compare-the-angles" sacha.id
     "Sacha sets the dough back and names the two trials: upright made a ridge; shallow lifted a strip. Tari asks what else changed. They used the same board, same card, and same small piece of practice dough. Sacha says the pressure may not have been exactly the same, so they repeat slowly and get the same difference. Tari writes ANGLE, not MAGIC EDGE, on a separate note. They both laugh at the second label."
     "The repeated comparison supports the effect of the angle for this practice dough." :after #("test-shallow") :reveal #(#(guide shop.id)) :pattern "compare the angles with ?thing")
    (Beat "try-sacha" "try-a-turn" sacha.id
     "Sacha asks, ‘May I try your card here?’ Tari hands it over for this turn. Sacha holds it upright first, sees the ridge, and stops. Tari points to the side of the board rather than taking the card back. Sacha lowers the edge and lifts the strip. ‘I can feel the difference now,’ Sacha says. After the turn Sacha returns the card to Tari without being asked; the supervised trial has ended."
     "Tari explicitly lets Sacha try the card at the board, and Sacha returns it afterward." :after #("compare-angles") :pattern "try a turn with ?thing")
    (Beat "ask-rack" "check-the-rack" peg.id
     "The cooling rack's peg belongs to the shop and stays on its shelf. Sacha says no practice dough or personal tool should be set on the rack while rolls cool. Tari puts his card on the separate board instead. A customer passes the order area and can still reach the counter. The tool has a clear place during the lesson, and the rack keeps its food use."
     "The cooling rack and peg stay for shop work; the personal card rests on the practice board." :after #("compare-angles") :pattern "check the rack by ?thing")
    (Beat "make-guide" "draw-a-guide" tari.id
     (+ "Tari uses his own " (pencil.attribute "hue" "spring-morning") " pencil to draw the board and two card positions. Sacha asks him to label the ridge and the lifted strip, so the arrows show a result as well as a movement. They test the paper guide by asking you which edge to lower. You point to the shallow drawing. Tari folds the guide separately from the dough card and keeps the pencil in his bag.")
     "A separate paper guide shows both positions and their different results." :after #("compare-angles") :reveal #(#(guide shop.id)) :pattern "draw a guide with ?thing")
    (Beat "agree-loan" "agree-on-return" tari.id
     "Sacha asks whether the cleaned card may go home until the next morning. Tari checks when he needs it and agrees to a return before his baking begins. He writes the time and Sacha's name on a separate note. Sacha repeats the time and says the card will be carried in a clean sleeve. Tari makes clear that the permission is for this loan, not for taking the card another day without asking."
     "Tari offers a specific cleaned-card loan to Sacha with a return before tomorrow's baking." :after #("compare-angles") :reveal #(#(loan shop.id)) :pattern "agree on a return with ?thing")
    (Beat "discuss-sharing" "discuss-sharing" tari.id
     "You ask what Tari wants to share. ‘I can lend the card until the agreed time, keep it here while we practice, or give Sacha the paper guide and keep the tool,’ he says. Sacha says a guided turn gives the feel of the movement, while a loan gives time to practice alone. The guide preserves the idea without needing the tool today. Tari chooses knowing each option leaves a different thing with Sacha."
     "Tari considers an explicit loan, a supervised lesson, or a separate paper guide." :after #("compare-angles") :pattern "discuss sharing with ?thing")
    (Beat "loan-card" "lend-the-card" tari.id
     "Tari cleans his card and places it in a separate sleeve. He hands it to Sacha and keeps the loan note with the return time. Sacha says the time aloud and promises to bring it back before Tari's baking. The practice board is cleared, and the shop's paddle, rack peg, and stock slip stay where they belong. The card is with Sacha only because Tari chose this loan."
     "Tari lends his cleaned card to Sacha under an explicit return agreement." :after #("discuss-sharing" "agree-loan") :group "share-card" :reveal #(#(card.id sacha.id) #(loan tari.id)) :pattern "lend the card with ?thing")
    (Beat "teach-together" "teach-the-movement" sacha.id
     "Sacha asks for another supervised turn. Tari gives the card for that turn and watches while Sacha tests the upright edge, stops, and lowers it. The strip lifts. Sacha returns the card to Tari at the end, and Tari cleans it for tomorrow. They clear the practice dough before it can be confused with a shop order. Sacha has learned the movement, while the personal tool remains with its owner."
     "Sacha practices under Tari's supervision and returns the card at the end of the turn." :after #("discuss-sharing" "try-sacha") :group "share-card" :reveal #(#(card.id tari.id) #(clay shop.id)) :pattern "teach the movement with ?thing")
    (Beat "keep-guide" "give-the-guide" tari.id
     "Tari gives Sacha the separate paper guide and keeps his own cleaned card for tomorrow. Sacha traces the shallow position with a finger and says which result to look for. They agree that the guide is not a loan of the card; Sacha will ask before trying the personal tool again. The stock slip and order paddle remain at the shop, and the practice board is cleared for customers to pass."
     "Sacha keeps the paper guide while Tari keeps the personal dough card." :after #("discuss-sharing" "make-guide") :group "share-card" :reveal #(#(guide sacha.id) #(card.id tari.id)) :pattern "give the guide with ?thing"))
  :rooms [rose.id home.id road.id shop.id window.id spike.id rack.id] :closed [home.id] :cast {tari.id rose.id sacha.id shop.id}
  :props {card.id rose.id pencil.id None slip.id None marker.id None peg.id None paddle.id None board None clay None guide None loan None cloth None}
  :local {board (Entity "feature" "the practice board" #("board") "A separate board for comparing two card angles.") clay (Entity "feature" "the practice dough" #("practice dough") "A small piece kept separate from the shop's food for sale.") guide (Entity "item" "the paper angle guide" #("guide") "Two positions show a ridge and a lifted strip.") loan (Entity "item" "the card loan note" #("loan note") "The note names Sacha and the agreed return time.") cloth (Entity "feature" "the clean cloth" #("cloth") "A cloth for cleaning the card after practice.")}
  :fixtures [card.id pencil.id slip.id marker.id peg.id paddle.id guide loan] :open-holders {board "on"}
  :aliases {tari.id #("tari") sacha.id #("sacha") card.id #("dough card") pencil.id #("pencil") slip.id #("stock slip") marker.id #("order marker") peg.id #("rack peg") paddle.id #("order paddle")}
  :answers {"what was shared" plan-answer "what did the angle test show" test-answer "who controls the dough card" permission-answer "where is tari's dough card" (fn [w] (at-item w card.id)) "where is the stock slip" (fn [w] (at-item w slip.id))}
  :village v))
(setv entry-room rose.id anchor-facts #("tari-day-dough-card" "tari-day-pencil" "tari-day" "sacha-noel" "primrose-cake-shop" "primrose-cake-shop-window-shelf-stock-slip" "primrose-cake-shop-order-spike-location-marker" "primrose-cake-shop-cooling-rack-rack-peg" "primrose-cake-shop-kit-order-paddle"))
(setv walkthroughs {"loan-card" #("Ask Tari Day about the card." "Ask Tari Day about lending." "Go to Primrose Road." "Go to Primrose Cake Shop." "Ask Sacha Noel about shop space." "Go to Order Spike." "Check the order space by Order Spike location marker." "Go to Primrose Cake Shop." "Go to Window Shelf." "Read Window Shelf stock slip." "Go to Primrose Cake Shop." "Test the upright edge with Tari Day." "Test the shallow edge with Tari Day." "Compare the angles with Sacha Noel." "Discuss sharing with Tari Day." "Agree on a return with Tari Day." "Lend the card with Tari Day.")
 "teach-together" #("Ask Tari Day about the card." "Ask Tari Day about lending." "Go to Primrose Road." "Go to Primrose Cake Shop." "Ask Sacha Noel about shop space." "Go to Order Spike." "Check the order space by Order Spike location marker." "Go to Primrose Cake Shop." "Go to Window Shelf." "Read Window Shelf stock slip." "Go to Primrose Cake Shop." "Test the upright edge with Tari Day." "Test the shallow edge with Tari Day." "Compare the angles with Sacha Noel." "Discuss sharing with Tari Day." "Try a turn with Sacha Noel." "Teach the movement with Sacha Noel.")
 "keep-guide" #("Ask Tari Day about the card." "Ask Tari Day about lending." "Go to Primrose Road." "Go to Primrose Cake Shop." "Ask Sacha Noel about shop space." "Go to Order Spike." "Check the order space by Order Spike location marker." "Go to Primrose Cake Shop." "Go to Window Shelf." "Read Window Shelf stock slip." "Go to Primrose Cake Shop." "Test the upright edge with Tari Day." "Test the shallow edge with Tari Day." "Compare the angles with Sacha Noel." "Discuss sharing with Tari Day." "Draw a guide with Tari Day." "Give the guide with Tari Day.")})
(when (and (= __name__ "__main__") (in "--play" sys.argv)) (play-connected story-type))
