"A junction joins a quick walk and a useful stop."
(import sys)
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item play-connected])
(setv village (Village) turn (village.fact "brook-turn") birch (village.fact "birch-walk") wren (village.fact "wren-lane") bridge (village.fact "brook-footbridge") jules (village.fact "jules-penn") rafi (village.fact "rafi-penn") shed (village.fact "brook-cycle-shed") pencil (village.fact "jules-penn-pencil") guide "brook-birch-route-card" quick "brook-quick-note" stop "brook-stop-note")
(assert (in birch.id (turn.targets "joins")))
(assert (in wren.id (turn.targets "joins")))
(assert (= (bridge.one "street") turn.id))
(assert (= (shed.one "street") turn.id))
(assert (in rafi.id (jules.targets "child")))
(assert (= (pencil.one "owner") jules.id))
(assert (pencil.allowed? "lend" jules.id))
(setv entry-room turn.id anchor-facts #("brook-turn" "birch-walk" "wren-lane" "brook-footbridge" "brook-cycle-shed" "jules-penn" "rafi-penn" "jules-penn-pencil"))
(defn result [w] (cond (in "quick-end" w.story) "Jules and Rafi took the direct turn from Brook Turn to Birch Walk. The stop on Wren Lane will wait." (in "stop-end" w.story) "Jules and Rafi went to Wren Lane first, then returned through Brook Turn to Birch Walk. They made the extra stop but took longer." True "Jules and Rafi have not yet completed a route to Birch Walk."))
(defn map-answer [w] (if (in "checked" w.story) "Brook Turn joins Birch Walk directly and also joins Wren Lane. Wren Lane is a separate turn, so the stop needs a return through Brook Turn." "Jules and Rafi have not yet checked the turns."))
(defn guide-answer [w] (if (in "guide-made" w.story) "Jules drew the meeting of Brook Turn and Birch Walk after checking the two street names. The card shows that one connection, not a full village map." "Jules has not made a route card to carry."))
(setv story-type
 (connected-story "Two Turns at the Brook" turn.id
  "Jules is outside the Brook Cycle Shed with Rafi. They want to meet someone on Birch Walk. Rafi also wants to leave a small drawing for a friend on Wren Lane. Brook Turn joins both streets, but the Wren Lane stop takes extra time. Jules asks you to help Rafi read the turns and choose what fits their time."
  "Check the joined streets, choose a route, and accompany Jules and Rafi to Birch Walk."
  {"quick-end" #("direct-walk" "They reached Birch Walk directly.") "stop-end" #("walk-with-stop" "They reached Birch Walk after the Wren Lane stop.")}
  #((Beat "heard" "ask-walk" jules.id
      "Jules says, ‘We agreed to meet on Birch Walk, and I can take Rafi there. He wants to leave his drawing on Wren Lane too. We have enough time for a stop if we keep walking, but the direct way would leave more time at our meeting.’ Rafi holds the drawing. ‘I want to know which turn is ours,’ he says."
      "Jules and Rafi have a meeting and an optional stop." :pattern "ask ?thing about the walk")
    (Beat "heard-rafi" "ask-drawing" rafi.id
      "Rafi shows a small drawing for his friend, who agreed to meet him on Wren Lane today. ‘I don't want to leave it at a door without asking,’ he says. Jules agrees: they can give it to the friend at the meeting place, or keep it for another day. They will not enter anyone's home."
      "Rafi can give the drawing to his friend or keep it." :after #("heard") :pattern "ask ?thing about the drawing")
    (Beat "checked" "check-turns" jules.id
      "Jules points along Brook Turn to each named street. Wren Lane joins here, and Birch Walk joins here too. Rafi points toward Wren Lane first. ‘That is the street where my friend waits. The other turn is Birch Walk.’ Jules checks both names with him. To visit the friend first, they must return to this junction before taking the Birch Walk turn."
      "Brook Turn joins both Wren Lane and Birch Walk." :after #("heard-rafi") :pattern "check the turns with ?thing")
    (Beat "detail-friend" "detail-friend" rafi.id
      "Rafi says he and his friend agreed to meet on Wren Lane, not inside a house. He would like to hand the drawing to his friend. Jules says they must keep the stop short if they also want to arrive at Birch Walk on time. Rafi agrees not to leave the drawing where someone else might take it."
      "Jules and Rafi discussed friend." :after #("checked") :pattern "ask ?thing about his friend")
    (Beat "detail-meeting" "detail-meeting" jules.id
      "Jules has promised to meet someone on Birch Walk. He allows enough time for the direct walk and a comfortable wait, or for a short stop on Wren Lane followed by a quick return to Brook Turn. He will not claim there is spare time for a long visit as well. Rafi asks him to say when it is time to go."
      "Jules and Rafi discussed meeting." :after #("checked") :pattern "ask ?thing about the meeting")
    (Beat "detail-names" "detail-names" rafi.id
      "Rafi reads Brook Turn on the note and finds it again at the junction. Jules asks him to find Birch Walk and Wren Lane separately. Rafi puts a finger on each name. He says that two names near each other on paper do not mean he should choose without checking where the roads actually meet."
      "Jules and Rafi discussed names." :after #("checked") :pattern "ask ?thing about the street names")
    (Beat "detail-shed" "detail-shed" jules.id
      "Jules points to the Brook Cycle Shed where he works. Its address is on Brook Turn, so it is a useful place to begin their directions. The shed is for staff; the group stays outside on the public street. Rafi says he can recognize the building when they return from Wren Lane."
      "Jules and Rafi discussed shed." :after #("checked") :pattern "ask ?thing about the shed")
    (Beat "detail-bridge" "detail-bridge" rafi.id
      "Rafi points toward Brook Footbridge, another public place on Brook Turn. Jules says it can help them recognize this part of the street, but they still need to read the street names at the turn. A bridge in a drawing cannot by itself say which of the other streets leads to their meeting."
      "Jules and Rafi discussed bridge." :after #("checked") :pattern "ask ?thing about the bridge")
    (Beat "detail-pencil" "detail-pencil" jules.id
      "Jules has his own pencil and offers to write the checked names. Rafi asks to write one of them. Jules lends it to him for the card, then takes it back with Rafi’s agreement. They can make a separate card for the visitor without giving away the pencil Jules uses for work."
      "Jules and Rafi discussed pencil." :after #("checked") :pattern "ask ?thing about his pencil")
    (Beat "detail-direct" "detail-direct" rafi.id
      "Rafi traces Brook Turn straight to the Birch Walk name. Jules says the direct route leaves the drawing in Rafi’s bag, so he will have to arrange another chance to give it to his friend. Rafi likes the idea of time to look around before the meeting, but does not want anyone to think the drawing has already been delivered."
      "Jules and Rafi discussed direct." :after #("checked") :pattern "ask ?thing about the direct way")
    (Beat "detail-stop" "detail-stop" rafi.id
      "Rafi wants to see his friend smile when he gives the drawing. Jules says they can make the stop if the friend is at their agreed place and they leave together soon after. They will return along Wren Lane to Brook Turn, then take the other named turn. The meeting will have less waiting time."
      "Jules and Rafi discussed stop." :after #("checked") :pattern "ask ?thing about the stop")
    (Beat "detail-return" "detail-return" jules.id
      "Jules asks Rafi what happens after the Wren Lane stop. Rafi points back to Brook Turn and then to Birch Walk. “We come back to the place where we chose,” he says. Jules agrees and asks him not to assume that every street on a drawing joins every other street."
      "Jules and Rafi discussed return." :after #("checked") :pattern "ask ?thing about coming back")
    (Beat "detail-note" "detail-note" rafi.id
      "Rafi wants the note to name the roads they actually use. If they walk directly, it should say Brook Turn and Birch Walk. If they stop, it should also say Wren Lane and the return to Brook Turn. Jules says they can write the note after the route, when they know what happened."
      "Jules and Rafi discussed note." :after #("checked") :pattern "ask ?thing what the note should say")
    (Beat "detail-late" "detail-late" jules.id
      "Jules checks the time before they leave. There is room for one short stop, but a longer visit would make the meeting uncertain. Rafi asks what will happen if the friend is not there. Jules says they should keep the drawing and go to the meeting, then arrange another handoff later."
      "Jules and Rafi discussed late." :after #("checked") :pattern "ask ?thing about the time")
    (Beat "detail-draw" "detail-draw" rafi.id
      "Rafi has drawn his friend beside the water with a small boat. He made the picture for that friend and wants to hand it over himself. Jules asks whether he would rather keep it dry in the bag until they arrive. Rafi agrees, leaving one edge where he can find it."
      "Jules and Rafi discussed draw." :after #("checked") :pattern "ask ?thing what is in the drawing")
    (Beat "detail-map" "detail-map" jules.id
      "Jules sketches only the roads they have checked. A card showing Brook Turn meeting Birch Walk can help someone find that connection later, but cannot show the whole route to every home or building on Birch Walk. Rafi offers to add both names so the sketch will not be mistaken for another turn."
      "Jules and Rafi discussed map." :after #("checked") :pattern "ask ?thing about a map")
    (Beat "detail-choice" "detail-choice" rafi.id
      "Rafi wants both the meeting and the handoff. The direct walk gives him more time with the first person; the Wren Lane stop gives the drawing to his friend today. He asks Jules whether either plan keeps their promise to meet. Jules says yes, if they make the stop short and follow the checked return."
      "Jules and Rafi discussed choice." :after #("checked") :pattern "ask ?thing what he wants most")
    (Beat "detail-walking" "detail-walking" jules.id
      "Jules says he and Rafi will stay together while changing streets. At each turn he will ask Rafi to point before they move on. Rafi wants to lead the choice, not be sent on alone. Jules agrees to check each name with him, and invites you to come with them."
      "Jules and Rafi discussed walking." :after #("checked") :pattern "ask ?thing about walking together")
    (Beat "detail-card" "detail-card" rafi.id
      "Rafi suggests drawing just the two checked street names and the point where they meet. Jules says that is a useful small record for a visitor going between the two districts. The card should not claim a time for every walker or imply that the Wren Lane stop is part of the direct connection."
      "Jules and Rafi discussed card." :after #("checked") :pattern "ask ?thing about the route card")
    (Beat "guide-made" "make-guide" jules.id
      "Jules uses his own pencil to draw the checked meeting of Brook Turn and Birch Walk on a separate card. Rafi writes both street names and points from one to the other. Jules gives you the card to keep. ‘It records this one connection,’ he says. ‘It doesn't show every street in either place.’ He keeps his pencil."
      "Jules gave you a card showing the checked Brook Turn and Birch Walk connection." :after #("checked") :reveal #(#(guide "pack")) :pattern "ask ?thing for a route card")
    (Beat "choose-quick" "choose-quick" rafi.id
      "Rafi chooses the direct turn. ‘I can give my drawing to my friend another day. I want more time at our meeting on Birch Walk.’ Jules agrees and asks him to keep the drawing in his bag. They set off together toward Birch Walk; the extra stop remains undone."
      "Rafi chose more time at the meeting and kept his drawing." :after #("checked") :group "route" :reveal #(#(quick birch.id) #(jules.id birch.id) #(rafi.id birch.id)) :pattern "choose the direct walk with ?thing")
    (Beat "quick-arrive" "arrive-quick" rafi.id
      "On Birch Walk, Rafi looks back and names Brook Turn. Jules asks him which street they did not visit. ‘Wren Lane,’ Rafi says. He has his drawing for another day, and they have time to settle before the meeting. Jules writes the two street names on a small note for Rafi to read again."
      "Rafi named the direct turn and kept the drawing." :after #("choose-quick") :pattern "check the direct walk with ?thing")
    (Beat "quick-end" "finish-quick" jules.id
      "Jules and Rafi reach the meeting place with time to spare. Rafi keeps the note and drawing. He is pleased he found the direct turn himself, although he still wants to see his friend another day. Jules thanks you for letting Rafi read the street names before choosing."
      "The direct walk left more time at the meeting." :after #("quick-arrive") :reveal #(#(quick rafi.id)) :pattern "finish the direct walk with ?thing")
    (Beat "choose-stop" "choose-stop" rafi.id
      "Rafi chooses to see his friend on Wren Lane first. Jules says they have enough time if they make the handoff without delay and return to Brook Turn. Rafi takes his drawing in his hand. They turn toward Wren Lane; the later meeting will have less spare time."
      "Rafi chose the extra stop and accepted a shorter wait at the meeting." :after #("checked") :group "route" :reveal #(#(stop wren.id) #(jules.id wren.id) #(rafi.id wren.id)) :pattern "choose the wren lane stop with ?thing")
    (Beat "deliver" "deliver-drawing" rafi.id
      "On Wren Lane, Rafi's friend is waiting at the agreed place. Rafi gives the drawing directly to the friend, who thanks him. Jules checks the time. ‘We can still get to Birch Walk, but we need to go now.’ Rafi points back toward Brook Turn; the group returns there rather than treating Wren Lane as a direct entrance to Birch Walk."
      "Rafi gave his drawing to his friend and returned to Brook Turn." :after #("choose-stop") :reveal #(#(jules.id turn.id) #(rafi.id turn.id)) :pattern "give the drawing with ?thing")
    (Beat "turn-birch" "turn-birch" jules.id
      "Back at Brook Turn, Jules asks Rafi which way leads to Birch Walk. Rafi names the street and points to the checked turn. Jules agrees, and they set off together. The stop has taken time, so they will reach the meeting with less time to spare than on the direct route."
      "Rafi found the Birch Walk turn after the stop." :after #("deliver") :reveal #(#(jules.id birch.id) #(rafi.id birch.id) #(stop birch.id)) :pattern "choose the birch turn with ?thing")
    (Beat "stop-end" "finish-stop" rafi.id
      "On Birch Walk, Rafi tells Jules he is glad his friend has the drawing. Jules is glad they named the return turn before leaving Wren Lane. They arrive in time, but have only a short wait before the meeting. Jules gives Rafi a note recording the two streets they took and the return through Brook Turn."
      "The drawing reached his friend, with less time at the meeting." :after #("turn-birch") :reveal #(#(stop rafi.id)) :pattern "finish the walk with the stop and ?thing"))
  :rooms [turn.id birch.id wren.id] :cast {jules.id turn.id rafi.id turn.id}
  :props {pencil.id jules.id guide None quick None stop None}
  :local {guide (Entity "item" "the Brook Turn route card" #("route card" "brook card") "Jules and Rafi's card names the checked connection between Brook Turn and Birch Walk. It is not a full map.") quick (Entity "item" "the direct walk note" #("direct note") "A note naming Brook Turn and Birch Walk.") stop (Entity "item" "the walk with a stop note" #("stop note") "A note recording Wren Lane, the return to Brook Turn, and Birch Walk.")}
  :fixtures [pencil.id quick stop] :aliases {jules.id #("jules") rafi.id #("rafi")}
  :answers {"where do the turns lead" map-answer "which route did they take" result "what does the route card show" guide-answer "where is the direct walk note" (fn [w] (at-item w quick)) "where is the stop note" (fn [w] (at-item w stop))} :village village))
(setv walkthroughs {"quick-end" #("ask jules about the walk" "ask rafi about the drawing" "check the turns with jules" "choose the direct walk with rafi" "go to birch walk" "check the direct walk with rafi" "finish the direct walk with jules") "stop-end" #("ask jules about the walk" "ask rafi about the drawing" "check the turns with jules" "choose the wren lane stop with rafi" "go to wren lane" "give the drawing with rafi" "go to brook turn" "choose the birch turn with jules" "go to birch walk" "finish the walk with the stop and rafi")})
(setv optional-walkthroughs {"stop-end" #("ask jules about the walk" "ask rafi about the drawing" "check the turns with jules" "ask rafi about his friend" "ask jules about the meeting" "ask rafi about the street names" "ask jules about the shed" "ask rafi about the bridge" "ask jules about his pencil" "ask rafi about the direct way" "ask rafi about the stop" "ask jules about coming back" "ask rafi what the note should say" "ask jules about the time" "ask rafi what is in the drawing" "ask jules about a map" "ask rafi what he wants most" "ask jules about walking together" "ask rafi about the route card" "ask jules for a route card" "choose the wren lane stop with rafi" "go to wren lane" "give the drawing with rafi" "go to brook turn" "choose the birch turn with jules" "go to birch walk" "finish the walk with the stop and rafi")})
(when (and (= __name__ "__main__") (in "--play" sys.argv)) (play-connected story-type))
