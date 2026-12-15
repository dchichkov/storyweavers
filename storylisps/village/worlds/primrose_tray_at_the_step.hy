"A fit and timing puzzle at Primrose Cake Shop."
(import sys)
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [at-item connected-story play-connected])
(setv v (Village) shop (v.fact "primrose-cake-shop") road (v.one shop.id "street")
 sacha (v.one shop.id "stewards") tari (v.fact "tari-day") blythe (v.fact "blythe-pope")
 rack (v.fact "primrose-cake-shop-cooling-rack") peg (v.fact "primrose-cake-shop-cooling-rack-rack-peg")
 nook (v.fact "primrose-cake-shop-delivery-nook") marker (v.fact "primrose-cake-shop-delivery-nook-location-marker")
 window (v.fact "primrose-cake-shop-window-shelf") slip (v.fact "primrose-cake-shop-window-shelf-stock-slip")
 spike (v.fact "primrose-cake-shop-order-spike") spike-marker (v.fact "primrose-cake-shop-order-spike-location-marker")
 paddle (v.fact "primrose-cake-shop-kit-order-paddle")
 tray "cake-step-tray" box "cake-step-box" paper "cake-step-paper" guide "cake-step-guide" stand "cake-step-stand" cloth "cake-step-cloth")
(assert (= (get shop.fields "access") "public"))
(assert (shop.allowed? "manage" sacha.id))
(assert (in tari.id (shop.targets "workers")))
(for [room [rack nook window spike]] (assert (= (room.one "building") shop.id)))
(for [item [peg marker slip spike-marker paddle]]
 (assert (= (item.one "owner") shop.id))
 (assert (item.allowed? "shift" sacha.id))
 (assert (not (item.allowed? "take" blythe.id))))
(assert (= (v.initial-placement paddle.id) #(shop.id "hook")))
(assert (= (v.initial-placement peg.id) #(rack.id "shelf")))

(defn plan-answer [w]
 (cond (in "low-stand" w.story) "Sacha sets a low stand beside the delivery nook; Blythe can lift the cooled box while seated."
       (in "two-hands" w.story) "Tari holds the tray at the nook while Blythe lifts the cooled box with both hands."
       (in "later-pickup" w.story) "The box waited on the window shelf until Blythe returned; Sacha brought it to the low stand, and Blythe lifted it."
       True "Sacha and Blythe are still testing how the box can be collected."))
(defn fit-answer [w]
 (if (in "test-box" w.story) "The box fits between the guide marks when carried level, but the wide tray does not fit through the narrow part of the nook." "The box and tray have not yet been compared at the nook."))
(defn cool-answer [w]
 (if (in "check-cooling" w.story) "Sacha checked the rolls at the rack and released them only after they cooled; the order stays separate from the practice box until then." "The rolls have not yet been cleared for packing."))
(setv story-type
 (connected-story "A Place to Lift" road.id
  (+ "Blythe is collecting a box of rolls from " shop.name " at " (get shop.fields "address") ". She can carry the box once it is level in both hands, but the usual high handoff makes her reach before she has a firm grip. Tari has brought a broad tray to the delivery nook. Sacha is still checking whether the rolls have cooled. Blythe looks at the gap beside the nook and says, ‘Please let me try the empty box before we put the food in it.’")
  "Help Blythe test a comfortable handoff, keeping the order at the cooling rack until Sacha says it is ready."
  {"low-stand" #("a-lift-at-her-height" "Blythe settles on the chair, puts both hands around the box, and lifts it from the low stand. She pauses with it level on her knees, then stands when she is ready. Sacha moves the empty stand clear for the next visitor.")
   "two-hands" #("a-held-tray" "Tari holds the tray steady at the edge of the nook. Blythe takes the box with both hands and tells Tari when she has its weight. Only then does Tari lower the tray; neither has to guess who is holding what.")
   "later-pickup" #("a-time-to-return" "The box waits on the window shelf under its own clear card. Blythe returns at the agreed time, sits by the low stand, and lifts it herself after Sacha brings it out. The waiting order and the public shelf remain easy to tell apart.")}
  #((Beat "ask-blythe" "ask-about-lift" blythe.id
     "‘I don't mind carrying it,’ Blythe says. ‘It is the moment before I have both hands on it. If it comes down from above my shoulder I have to reach and hold the weight at once.’ Tari offers to carry it all the way for her. Blythe thanks Tari but shakes her head. ‘I would like to take it myself. A steady place low enough to reach would help.’ Sacha brings an empty practice box and asks her to show the height she means."
     "Blythe can carry the box but wants a steady, lower place to get both hands around it." :pattern "ask ?thing about the lift")
    (Beat "ask-sacha" "ask-about-order" sacha.id
     "Sacha points toward the cooling rack. ‘The rolls are still there. We'll use the empty box until I've checked them. I can give you a little time before the next order is due, but I must keep the passage to the nook clear.’ Tari offers a tray from the work area for a trial. Sacha agrees to bring it out and take it back afterward. ‘The shop's markers and paddle stay where people use them,’ she adds."
     "Sacha offers an empty-box trial and a temporary tray while the rolls remain on the rack." :after #("ask-blythe") :reveal #(#(box nook.id) #(tray nook.id)) :pattern "ask ?thing about the order")
    (Beat "check-nook" "check-nook-width" marker.id
     (+ "The " (marker.attribute "hue" "spring-morning") " marker identifies Delivery Nook. It belongs to the shop and stays on its shelf. You lay a paper guide across the narrow part of the space, leaving room for someone to walk past. Tari places the tray beside the guide. Its handles extend beyond both marks. Blythe points to the wider area just outside the nook. ‘The tray could wait there, but I would need to reach across its handle.’")
     "The tray is wider than the narrow part of the nook; the marker remains on its shelf." :after #("ask-sacha") :reveal #(#(guide nook.id)) :pattern "check the width by ?thing")
    (Beat "test-box" "test-empty-box" box
     "Blythe puts both hands on the empty box at a low height, lifts it, and carries it between the paper marks. The box fits with room for her fingers on either side. Tari tries the wide tray and stops at the marks rather than forcing it through. ‘The box fits; the tray doesn't,’ Blythe says. She turns the box once and finds she can still keep it level. You put it down at the height where she can reach its near edge."
     "The box fits between the marks with space for Blythe's hands; the wide tray does not." :after #("check-nook") :pattern "test the empty ?thing")
    (Beat "check-rack" "ask-about-rack" peg.id
     (+ "The " (peg.attribute "base" "spring-morning") " rack peg is on its shelf beside the cooling rack. Sacha explains that the peg belongs to the shop and is not a handle for the tray. She checks the rolls without moving them from the rack. ‘Still warm at the bottom,’ she says. ‘Let's finish the empty-box test first. I'll tell you when they can be packed.’ Blythe asks her not to hurry the food just because she is waiting.")
     "Sacha keeps the rolls at the rack while they are warm; the rack peg stays in place." :after #("test-box") :pattern "ask sacha about ?thing")
    (Beat "try-height" "test-lower-height" blythe.id
     "Tari holds the empty box at the usual high handoff. Blythe reaches up, touches it, and asks Tari to keep holding. You lower a separate stand until the near edge is just above Blythe's knees when she sits. She puts both hands around the box and lifts it without reaching upward. ‘I can feel when I have it,’ she says. Tari lets go only after Blythe says so. They set the box down and try again, with Blythe giving the same clear signal."
     "At the lower height Blythe can grip the box with both hands and say when she has its weight." :after #("check-rack") :reveal #(#(stand nook.id)) :pattern "test a lower height with ?thing")
    (Beat "try-held-tray" "test-held-tray" tari.id
     "Tari holds the wide tray in the space outside the narrow marks. You place the empty box near its edge, not against the handle. Blythe sits beside the tray and wraps both hands around the box. ‘Please hold until I say I have it,’ she tells Tari. She lifts; Tari waits for her words before moving. They change places for a second practice so Tari can see why a hand over the box would get in the way."
     "A helper can steady the tray outside the narrow gap until Blythe confirms her grip." :after #("try-height") :pattern "test a held tray with ?thing")
    (Beat "check-window" "check-waiting-shelf" slip.id
     (+ "At Window Shelf, the " (slip.attribute "hue" "spring-morning") " stock slip lists " (str (get slip.fields "count")) " items. Tari reads the count and leaves the shop's slip on its shelf. Sacha shows you a separate place at the end where a labeled order can wait without covering the stock information. ‘If Blythe wants to return later, I can bring her box down when she arrives,’ Sacha says. Blythe asks for an agreed time rather than a promise to wait all day.")
     "A separate labeled order can wait without covering the stock slip, with a definite return time." :after #("try-height") :pattern "check waiting space at ?thing")
    (Beat "check-spike" "check-order-marker" spike-marker.id
     "The order spike and its marker are used for the shop's current orders. Sacha points to the list and explains that Blythe's name must stay with her rolls until the box is packed. Tari asks whether the practice paper can go on the spike. ‘Use a separate card,’ Sacha says. ‘I don't want a test mark mistaken for an order.’ You write PRACTICE on one side and leave the shop marker untouched."
     "The order spike remains for real orders; the practice card is kept separate." :after #("try-height") :reveal #(#(paper nook.id)) :pattern "check the orders by ?thing")
    (Beat "check-cooling" "check-rolls" sacha.id
     "Sacha checks the bottom of each roll at the rack and waits another moment for the last one. When she checks again, she says they are ready to pack. She takes the empty practice card away from the order area, lines the box, and places the rolls inside. Tari closes the lid without pressing it down on the food. Blythe watches the box rather than reaching for it yet. ‘Now we can choose the handoff we practiced,’ she says."
     "Sacha checks and packs the cooled rolls only after the empty-box trials." :after #("try-height") :reveal #(#(box nook.id) #(cloth nook.id)) :pattern "check the rolls with ?thing")
    (Beat "choose-handoff" "discuss-handoff" blythe.id
     "Blythe looks at the low stand and then at Tari holding the wide tray. ‘Both gave me time to get my hands in place,’ she says. ‘I can lift from the stand by myself, or tell Tari when to let the tray go.’ Sacha adds that a labeled box can wait on the window shelf if Blythe would rather return after her other errand. ‘Tell me a time, and I'll bring it down for you.’ Blythe asks to choose the method before anyone moves the packed box."
     "Blythe chooses a low stand, a held tray, or a scheduled return for the packed box." :after #("check-cooling") :pattern "discuss the handoff with ?thing")
    (Beat "low-stand" "set-low-stand" sacha.id
     "Sacha sets the stand beside the nook, outside the paper guide marks, and puts the packed box on top. Blythe sits and checks that both hands fit around it. She lifts it to her knees, says she has it, and takes the time she needs before standing. Tari folds the paper guide and removes the broad tray from the passage. Sacha makes a note of the useful stand height for another visit, with Blythe's agreement."
     "Blythe lifts the packed box from the low stand with both hands." :after #("choose-handoff") :group "handoff" :reveal #(#(box blythe.id) #(stand nook.id) #(tray shop.id)) :pattern "set the low stand with ?thing")
    (Beat "two-hands" "hold-tray-for-lift" tari.id
     "Tari stands outside the narrow part of the nook with the tray level. Sacha puts the packed box near the edge, leaving the handles clear. Blythe sits and puts both hands around the box. ‘I have it,’ she says after lifting it free. Tari waits for those words before lowering the tray. Blythe sets the box on her knees for a moment, then stands. The two thank each other for the clear signal."
     "Tari steadies the tray until Blythe says she has the box." :after #("choose-handoff" "try-held-tray") :group "handoff" :reveal #(#(box blythe.id) #(tray nook.id)) :pattern "hold the tray with ?thing")
    (Beat "later-pickup" "arrange-return" sacha.id
     "Blythe has another errand and chooses to return after it. Sacha writes her name and the agreed time on a separate card, puts it with the closed box at the end of Window Shelf, and leaves the stock slip readable. Tari takes the practice tray back. When Blythe returns, Sacha brings the box to the low stand and waits while she grips it. ‘That is the height I wanted,’ Blythe says. She takes the box herself and the waiting card comes down."
     "The box waits under a separate card; Sacha brings it to the low stand at Blythe's agreed return." :after #("choose-handoff" "check-window") :group "handoff" :reveal #(#(box blythe.id) #(paper shop.id) #(tray shop.id) #(stand nook.id)) :pattern "arrange a return with ?thing"))
  :rooms [road.id shop.id rack.id nook.id window.id spike.id] :cast {sacha.id rack.id tari.id nook.id blythe.id nook.id}
  :props {peg.id None marker.id None slip.id None spike-marker.id None paddle.id None tray None box None paper None guide None stand None cloth None}
  :local {tray (Entity "feature" "the broad practice tray" #("tray") "A wide tray with handles beyond the narrow guide marks.") box (Entity "item" "the order box" #("box") "The box fits between the guide marks with room for two hands.") paper (Entity "item" "the separate order card" #("order card") "A separate card can mark the agreed pickup time.") guide (Entity "feature" "the paper width guide" #("guide") "Two marks show the narrow part of the nook.") stand (Entity "feature" "the low stand" #("stand") "A steady surface low enough for Blythe to reach while seated.") cloth (Entity "feature" "the box lining" #("lining") "A clean lining for the cooled rolls.")}
  :fixtures [peg.id marker.id slip.id spike-marker.id paddle.id box paper]
  :aliases {sacha.id #("sacha") tari.id #("tari") blythe.id #("blythe") peg.id #("rack peg") marker.id #("nook marker") slip.id #("stock slip") spike-marker.id #("order marker") paddle.id #("order paddle")}
  :answers {"how will blythe collect the box" plan-answer "what fits at the nook" fit-answer "are the rolls ready" cool-answer "where is the order box" (fn [w] (at-item w box)) "where is the stock slip" (fn [w] (at-item w slip.id))}
  :village v))
(setv entry-room road.id anchor-facts #("primrose-cake-shop" "primrose-cake-shop-cooling-rack-rack-peg" "primrose-cake-shop-delivery-nook-location-marker" "primrose-cake-shop-window-shelf-stock-slip" "primrose-cake-shop-order-spike-location-marker" "primrose-cake-shop-kit-order-paddle" "sacha-noel" "tari-day" "blythe-pope"))
(setv walkthroughs {"low-stand" #("Go to Primrose Cake Shop." "Go to Delivery Nook." "Ask Blythe Pope about the lift." "Go to Primrose Cake Shop." "Go to Cooling Rack." "Ask Sacha Noel about the order." "Go to Primrose Cake Shop." "Go to Delivery Nook." "Check the width by Delivery Nook location marker." "Test the empty the order box." "Go to Primrose Cake Shop." "Go to Cooling Rack." "Ask sacha about Cooling Rack rack peg." "Go to Primrose Cake Shop." "Go to Delivery Nook." "Test a lower height with Blythe Pope." "Go to Primrose Cake Shop." "Go to Cooling Rack." "Check the rolls with Sacha Noel." "Go to Primrose Cake Shop." "Go to Delivery Nook." "Discuss the handoff with Blythe Pope." "Go to Primrose Cake Shop." "Go to Cooling Rack." "Set the low stand with Sacha Noel.")
 "two-hands" #("Go to Primrose Cake Shop." "Go to Delivery Nook." "Ask Blythe Pope about the lift." "Go to Primrose Cake Shop." "Go to Cooling Rack." "Ask Sacha Noel about the order." "Go to Primrose Cake Shop." "Go to Delivery Nook." "Check the width by Delivery Nook location marker." "Test the empty the order box." "Go to Primrose Cake Shop." "Go to Cooling Rack." "Ask sacha about Cooling Rack rack peg." "Go to Primrose Cake Shop." "Go to Delivery Nook." "Test a lower height with Blythe Pope." "Go to Primrose Cake Shop." "Go to Cooling Rack." "Check the rolls with Sacha Noel." "Go to Primrose Cake Shop." "Go to Delivery Nook." "Discuss the handoff with Blythe Pope." "Test a held tray with Tari Day." "Hold the tray with Tari Day.")
 "later-pickup" #("Go to Primrose Cake Shop." "Go to Delivery Nook." "Ask Blythe Pope about the lift." "Go to Primrose Cake Shop." "Go to Cooling Rack." "Ask Sacha Noel about the order." "Go to Primrose Cake Shop." "Go to Delivery Nook." "Check the width by Delivery Nook location marker." "Test the empty the order box." "Go to Primrose Cake Shop." "Go to Cooling Rack." "Ask sacha about Cooling Rack rack peg." "Go to Primrose Cake Shop." "Go to Delivery Nook." "Test a lower height with Blythe Pope." "Go to Primrose Cake Shop." "Go to Cooling Rack." "Check the rolls with Sacha Noel." "Go to Primrose Cake Shop." "Go to Delivery Nook." "Discuss the handoff with Blythe Pope." "Go to Primrose Cake Shop." "Go to Window Shelf." "Check waiting space at Window Shelf stock slip." "Go to Primrose Cake Shop." "Go to Cooling Rack." "Arrange a return with Sacha Noel.")})
(when (and (= __name__ "__main__") (in "--play" sys.argv)) (play-connected story-type))
