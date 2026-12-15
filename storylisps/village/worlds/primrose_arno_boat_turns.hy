"Arno changes his idea about a boat after turning the boat itself."
(import sys)
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [at-item connected-story play-connected])
(setv v (Village) boat (v.fact "arno-noel-toy-boat") arno (v.one boat.id "owner") suri (v.fact "suri-noel") sacha (v.fact "sacha-noel")
 home (v.one arno.id "home") road (v.one home.id "street") shop (v.fact "primrose-cake-shop")
 window (v.fact "primrose-cake-shop-window-shelf") slip (v.fact "primrose-cake-shop-window-shelf-stock-slip")
 rack (v.fact "primrose-cake-shop-cooling-rack") peg (v.fact "primrose-cake-shop-cooling-rack-rack-peg")
 spike (v.fact "primrose-cake-shop-order-spike") marker (v.fact "primrose-cake-shop-order-spike-location-marker")
 paddle (v.fact "primrose-cake-shop-kit-order-paddle")
 tray "arno-turn-tray" basin "arno-turn-basin" mark "arno-turn-mark" arrow "arno-turn-arrow" box "arno-turn-box")
(assert (= (boat.one "owner") arno.id)) (assert (boat.allowed? "lend" arno.id))
(assert (not (boat.allowed? "take" suri.id))) (assert (= (v.initial-placement boat.id) #(home.id "shelf")))
(assert (= (arno.one "sibling") suri.id)) (assert (= (arno.one "parent") sacha.id))
(assert (= (get shop.fields "access") "public")) (assert (shop.allowed? "manage" sacha.id))
(for [item [slip peg marker paddle]] (assert (= (item.one "owner") shop.id))
 (assert (item.allowed? "shift" sacha.id)) (assert (not (item.allowed? "take" arno.id))))

(defn result-answer [w]
 (cond (in "lend-boat" w.story) "Arno lends Suri his boat for one basin turn and receives it back in his hand."
       (in "keep-boat" w.story) "Arno keeps the boat boxed for another day; the turning marks remain separate."
       (in "carry-boat" w.story) "Arno carries his boat home while Suri carries the empty tray back to Sacha."
       True "Arno has not chosen what happens to the boat after the turn test."))
(defn belief-answer [w]
 (if (in "compare-turns" w.story) "The marked front stayed on the boat as it turned; it pointed to a different side of the tray after the turn." "Arno has not yet compared the boat before and after the turn."))
(defn first-answer [w]
 (cond (in "choose-guess" w.story) "Arno chose to make a guess before turning the boat."
       (in "choose-watch" w.story) "Arno chose to watch the boat turn before making a claim."
       True "Arno has not chosen whether to guess or watch first."))
(setv story-type
 (connected-story "Arno Turns the Boat" road.id
  (str "Arno has brought his toy boat to the cake shop. He points to the front and then to the right side of the tray. ‘The front is the right side,’ he tells Suri. Suri asks what happens if the boat turns. Arno thinks it will still point right because the front has not changed. Sacha offers a separate shallow basin at the public side of the shop, away from the food and the order route. Arno can guess before the turn or watch first.")
  "Help Arno turn his own boat and separate its front from the side of the tray it points toward."
  {"lend-boat" #("one-turn-for-suri" "Suri turns the boat in the basin and stops at the agreed mark. She says where the front points, then returns the boat to Arno's ready hand. He keeps his boat and she keeps the result of her own turn.")
   "keep-boat" #("a-boat-saved-for-later" "Arno puts the boat in its box and takes the two separate marks with him. He has changed his mind about the front without needing to lend the boat today.")
   "carry-boat" #("the-boat-goes-home" "Arno carries his boat home while Suri returns the empty tray to Sacha. The boat has moved through the turn and comes back to the person who owns it.")}
  #((Beat "ask-arno" "ask-about-the-front" arno.id
     (+ "Arno's " (boat.attribute "hue" "spring-morning") " toy boat belongs to him and came from its shelf at home. He points to one end. ‘This is the front. It points right, so the front is the right side.’ Suri asks whether she may touch it. Arno says she may point but should ask before lifting it. He wants to decide whether to lend it after he sees the turn.")
     "Arno identifies the boat's front but at first treats right as a part of the boat." :pattern "ask ?thing about the front")
    (Beat "ask-sacha" "ask-about-test-space" sacha.id
     (+ "Sacha manages the public cake shop at " (get shop.fields "address") ". They offer a separate shallow basin and tray at the side, away from the food and the customer route. The order paddle stays on its hook for shop work. ‘This is a small toy test, not a reason to put the boat by the cooling rack,’ Sacha says. Arno agrees to keep the boat in his own hands until the space is ready.")
     "Sacha offers a separate basin at the shop side while the food and order route stay clear." :after #("ask-arno") :reveal #(#(tray shop.id) #(basin shop.id) #(arno.id shop.id) #(suri.id shop.id) #(boat.id shop.id)) :pattern "ask ?thing about test space")
    (Beat "check-orders" "check-the-order-path" marker.id
     "The order spike marker belongs to the shop and stays on its shelf. A customer can reach the counter when the basin tray is at the side. Suri asks whether they can put the boat on the spike while waiting. Sacha says the spike is for orders and offers a separate box instead. Arno keeps his boat off the customer path and asks Suri to help only after he has chosen the first test."
     "The order marker stays in place and the toy test remains outside the customer route." :after #("ask-sacha") :reveal #(#(box shop.id)) :pattern "check the order path by ?thing")
    (Beat "make-mark" "mark-the-front" arno.id
     "Arno places a small removable paper mark at the end he calls the front. He puts a separate arrow beside the right side of the tray, not on the boat. Suri can now point to the marked end and to the tray side as two different things. Arno says the front cannot move to the other end of his boat; Suri agrees and asks him to watch what happens to the direction when the whole boat turns."
     "Arno marks the boat's front and the tray's right side separately." :after #("check-orders") :reveal #(#(mark shop.id) #(arrow shop.id)) :pattern "mark the front with ?thing")
    (Beat "choose-guess" "choose-to-guess" arno.id
     "Arno chooses to make a guess first. He says the marked front will still point to the right side of the tray after he turns the whole boat. Suri writes his words on a separate scrap without changing them. Arno says she can keep the guess visible if it proves wrong. They set aside the watch-first route for this round."
     "Arno predicts the marked front will still point right after the boat turns." :after #("make-mark") :group "first-choice" :pattern "choose to guess with ?thing")
    (Beat "choose-watch" "choose-to-watch" arno.id
     "Arno chooses to watch before making a claim. He keeps the marked front visible and asks Suri to point to the tray's right side after he turns the boat. She agrees not to move the tray. They set aside the guess-first route for this round and will describe the new position before explaining it."
     "Arno chooses to observe the turn before making a claim." :after #("make-mark") :group "first-choice" :pattern "choose to watch with ?thing")
    (Beat "turn-after-guess" "turn-after-guess" arno.id
     "Arno turns his boat halfway around in the basin. The paper mark remains on the same end of the boat, but that end now points to the left side of the tray. He checks that Suri has not turned the tray. ‘My front didn't move to the other end,’ he says, ‘but it isn't pointing right now.’ Suri leaves his original guess on the scrap beside the result."
     "After predicting right, Arno sees the same marked front point left when the boat turns." :after #("choose-guess") :pattern "turn the boat after the guess with ?thing")
    (Beat "turn-before-claim" "turn-before-claim" arno.id
     "Arno turns his boat halfway around in the basin. The paper mark remains on the same end of the boat, but that end now points to the left side of the tray. He checks that Suri has not turned the tray. ‘The front stayed on the boat and changed which way it points,’ he says. Suri points to the separate right arrow and agrees that the arrow stayed where it was."
     "Before making a claim, Arno sees the marked front point left after the boat turns." :after #("choose-watch") :pattern "turn the boat before a claim with ?thing")
    (Beat "compare-turns" "compare-the-turn" suri.id
     "Suri asks Arno to put the boat back the way it started. The marked front points toward the right arrow again. He turns it halfway and the same front points left. ‘Right was where it pointed, not the name of that end,’ he says. Suri asks if the front changed. ‘No. The whole boat turned.’ They keep the tray fixed while checking, so the two observations answer the same question."
     "The boat's marked front stays the same end while its direction changes with the turn." :after #("make-mark") :pattern "compare the turn with ?thing")
    (Beat "check-window" "check-the-window-shelf" slip.id
     (+ "The window shelf stock slip lists " (str (get slip.fields "count")) " rolls and stays on its shelf. Sacha says no toy or basin should cover the list or sit among the food. Arno checks that their separate tray is well away from the shelf. Suri asks whether the number of rolls changes which way the boat points. Arno laughs and says it is a different question; the shop count should stay readable either way.")
     "The shop's roll list remains visible and separate from the boat test." :after #("compare-turns") :pattern "check the window shelf by ?thing")
    (Beat "check-rack" "check-the-cooling-rack" peg.id
     "The cooling-rack peg belongs to the shop and stays on its shelf. Sacha explains that the rack is for cooling food, not for holding a damp toy. Arno puts his boat back on the separate tray after the test. Suri says she can carry the empty tray to Sacha when the game ends, if Sacha agrees. The cooling rack remains available for the shop's work."
     "The cooling rack and peg stay for food; the toy uses a separate tray." :after #("compare-turns") :pattern "check the cooling rack by ?thing")
    (Beat "practice-loan" "agree-on-suris-turn" arno.id
     "Suri asks for one basin turn with Arno's boat. He says she may turn it once and should return it directly to his hand afterward. Sacha steadies the tray while Suri practices with an empty paper shape. When Arno says ‘stop,’ she stops and waits until his hand is ready before releasing it. He agrees that the same words will end the boat turn. The agreement is for this turn, not a gift of the boat."
     "Arno permits one basin turn for Suri with a direct return on his signal." :after #("compare-turns") :pattern "agree on suris turn with ?thing")
    (Beat "prepare-box" "prepare-the-boat-box" arno.id
     "Arno checks a separate box for his boat. It fits without pressing the top, and he can close it himself. Suri asks to hold the box; he says he wants to carry the boat. She offers to return the empty tray to Sacha instead. Sacha accepts that specific help and says the workshop's order paddle and rack peg stay in place. They have a way to end without another basin turn."
     "Arno prepares to carry his boxed boat while Suri may return the separate tray." :after #("compare-turns") :pattern "prepare the boat box with ?thing")
    (Beat "practice-explain" "practice-the-new-answer" suri.id
     "Suri points to the right side of the tray and asks Arno which end is the front. He points to the paper mark on the boat. She asks him to turn the boat without moving the tray. He turns it and says, ‘The front points left now, but it is still the front.’ Sacha asks whether that means left is always the front. Arno says no; it describes where this turned boat points from their current side."
     "Arno explains the changed direction without changing the name of the boat's front." :after #("compare-turns") :pattern "practice the new answer with ?thing")
    (Beat "discuss-boat" "discuss-the-boat" arno.id
     "Arno considers a one-turn loan to Suri, putting the boat in its box for another day, or carrying it home while she returns the tray. Suri says she would enjoy a turn but will accept a no. Sacha asks them to leave the order path clear whichever plan they choose. Arno says the new answer about the front belongs in the story even if he decides not to lend the boat."
     "Arno chooses a one-turn loan, a boxed wait, or a shared carry with different jobs." :after #("compare-turns") :pattern "discuss the boat with ?thing")
    (Beat "lend-boat" "give-suri-one-turn" arno.id
     "Arno gives Suri the boat for the agreed basin turn. Sacha steadies the separate tray. Suri turns the boat, points to its marked front, and says which tray side it faces. When Arno says stop, she stops and waits for his ready hand before giving it back. The agreement ends with the boat returned to Arno; the shop's food, stock slip, and order paddle remain separate."
     "Suri uses the boat for one agreed basin turn and returns it directly to Arno." :after #("discuss-boat" "practice-loan") :group "boat-result" :reveal #(#(boat.id arno.id) #(suri.id shop.id) #(arno.id shop.id)) :pattern "give suri one turn with ?thing")
    (Beat "keep-boat" "save-the-boat" arno.id
     "Arno removes the temporary mark, puts his boat in the separate box, and closes it himself. He keeps the paper arrow and the new result so he can explain what changed later. Suri returns the empty basin to Sacha. The cooling rack remains for food and the order route stays clear. Arno has not lent the boat, but he has revised his answer."
     "Arno keeps his boat boxed and saves the comparison for another day." :after #("discuss-boat" "prepare-box") :group "boat-result" :reveal #(#(boat.id box) #(box arno.id) #(arrow arno.id)) :pattern "save the boat with ?thing")
    (Beat "carry-boat" "carry-the-boat-home" arno.id
     "Arno carries the boxed boat himself while Suri returns the empty tray to Sacha, who agreed to receive it. They walk toward their family home on Primrose Road. At the door Arno turns the box so its front faces the other way and laughs: ‘The front still didn't move to the back.’ He takes the boat inside; the visitor remains on the public street."
     "Arno carries his own boat home and Suri returns the separate tray." :after #("discuss-boat" "prepare-box") :group "boat-result" :reveal #(#(boat.id box) #(box arno.id) #(tray shop.id) #(arno.id home.id) #(suri.id home.id)) :pattern "carry the boat home with ?thing"))
  :rooms [road.id home.id shop.id window.id rack.id spike.id] :closed [home.id]
  :cast {arno.id road.id suri.id road.id sacha.id road.id} :props {boat.id road.id slip.id None peg.id None marker.id None paddle.id None tray None basin None mark None arrow None box None}
  :local {tray (Entity "feature" "the separate boat tray" #("tray") "A tray keeps the toy test away from the shop's food.") basin (Entity "feature" "the shallow boat basin" #("basin") "A separate basin holds the toy during the turn test.") mark (Entity "feature" "the boat front mark" #("front mark") "A removable mark stays at the same end of Arno's boat.") arrow (Entity "item" "the tray right arrow" #("arrow") "A separate arrow marks the right side of the fixed tray.") box (Entity "feature" "Arno's boat box" #("box") "A box carries Arno's toy without pressing its top.")}
  :fixtures [boat.id slip.id peg.id marker.id paddle.id arrow] :open-holders {tray "on" box "in"}
  :aliases {arno.id #("arno") suri.id #("suri") sacha.id #("sacha") boat.id #("toy boat") slip.id #("stock slip") peg.id #("rack peg") marker.id #("order marker") paddle.id #("order paddle")}
  :answers {"what happened to arnos boat" result-answer "what changed when the boat turned" belief-answer "what did arno do first" first-answer "where is arnos toy boat" (fn [w] (at-item w boat.id)) "where is the stock slip" (fn [w] (at-item w slip.id))}
  :village v))
(defclass ArnoTurn [story-type]
 (defn beat-blocker [self beat]
  (or (.beat-blocker (super) beat)
   (when (and (= beat.id "compare-turns") (not (or (in "turn-after-guess" self.story) (in "turn-before-claim" self.story)))) "Choose and turn the boat before comparing positions.")))
 (defn toward-beat [self id]
  (if (and (= id "compare-turns") (not (or (in "turn-after-guess" self.story) (in "turn-before-claim" self.story))))
   (self.toward-beat (if (in "choose-watch" self.story) "turn-before-claim" "turn-after-guess")) (.toward-beat (super) id))))
(setv story-type ArnoTurn entry-room road.id anchor-facts #("arno-noel-toy-boat" "arno-noel" "suri-noel" "sacha-noel" "primrose-cake-shop" "primrose-cake-shop-window-shelf-stock-slip" "primrose-cake-shop-cooling-rack-rack-peg" "primrose-cake-shop-order-spike-location-marker" "primrose-cake-shop-kit-order-paddle"))
(setv walkthroughs {"lend-boat" #("Ask Arno Noel about the front." "Ask Sacha Noel about test space." "Go to Primrose Cake Shop." "Go to Order Spike." "Check the order path by Order Spike location marker." "Go to Primrose Cake Shop." "Mark the front with Arno Noel." "Choose to guess with Arno Noel." "Turn the boat after the guess with Arno Noel." "Compare the turn with Suri Noel." "Discuss the boat with Arno Noel." "Agree on suris turn with Arno Noel." "Give suri one turn with Arno Noel.")
 "keep-boat" #("Ask Arno Noel about the front." "Ask Sacha Noel about test space." "Go to Primrose Cake Shop." "Go to Order Spike." "Check the order path by Order Spike location marker." "Go to Primrose Cake Shop." "Mark the front with Arno Noel." "Choose to guess with Arno Noel." "Turn the boat after the guess with Arno Noel." "Compare the turn with Suri Noel." "Discuss the boat with Arno Noel." "Prepare the boat box with Arno Noel." "Save the boat with Arno Noel.")
 "carry-boat" #("Ask Arno Noel about the front." "Ask Sacha Noel about test space." "Go to Primrose Cake Shop." "Go to Order Spike." "Check the order path by Order Spike location marker." "Go to Primrose Cake Shop." "Mark the front with Arno Noel." "Choose to guess with Arno Noel." "Turn the boat after the guess with Arno Noel." "Compare the turn with Suri Noel." "Discuss the boat with Arno Noel." "Prepare the boat box with Arno Noel." "Carry the boat home with Arno Noel.")})
(when (and (= __name__ "__main__") (in "--play" sys.argv)) (play-connected story-type))
