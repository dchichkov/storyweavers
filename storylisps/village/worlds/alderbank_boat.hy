"A public demonstration at Alder Boat Store."
(import sys)
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.adventures.network [ItemView])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item play-connected])

(setv village (Village)
      store (village.fact "alder-boat-store")
      porch (village.fact "alder-boat-store-boat-porch")
      gate (village.fact "alder-boat-store-slip-gate")
      jules (village.fact "jules-penn")
      kit (village.fact "kit-vale")
      nora (village.fact "nora-vale")
      lane (village.one store.id "street")
      pin (village.fact "alder-boat-store-slip-gate-gate-pin")
      board "boat-demo-board" boat "boat-demo-model" weight "boat-demo-weight" card "boat-demo-card")
(assert (store.allowed? "manage" jules.id))
(assert (= (get porch.fields "access") "public"))
(assert (= (get gate.fields "access") "public"))
(assert (= (pin.one "owner") store.id))
(assert (in nora.id (kit.targets "parent")))
(setv anchor-facts #( "alder-boat-store" "alder-boat-store-boat-porch" "alder-boat-store-slip-gate" "alder-boat-store-slip-gate-gate-pin" "jules-penn" "kit-vale" "nora-vale"))
(setv entry-room lane.id)
(defn plan-answer [w]
  (cond (in "float-finished" w.story) "The boat went on the water with the weight in the middle. Kit will show the next visitor how to test it."
        (in "dry-finished" w.story) "The boat stayed dry on the board. The card asks visitors to guess which place will keep it level."
        (in "compared" w.story) "Kit and Jules have compared two places for the weight. They have yet to choose a demonstration."
        True "Jules and Kit have not yet compared the two places for the weight."))
(defn test-answer [w]
  (if (in "compared" w.story) "At the end the boat tipped; in the middle it stayed level. Both tests used the same weight." "The two weight positions have not both been tested."))
(setv story-type
 (connected-story "The Weight in the Boat" lane.id
  "At 44 Wren Lane, Jules has brought a small model boat out to the public Boat Porch. Kit wants to show a visitor why a load belongs in the middle. The visitor is due soon, and the model has only one loose weight. Nora waits with Kit."
  "Help Kit compare the two positions, then make either a wet test or a dry guessing game."
  {"float-finished" #("water-test" "Kit is ready to show the next visitor the water test.")
   "dry-finished" #("dry-game" "The dry guessing game is ready for the next visitor.")}
  #((Beat "heard-task" "ask-task" jules.id
      "Jules points to the model on a board. ‘We have one weight and one boat. Kit thinks the place matters more than the weight itself.’ Kit says, ‘I can show it, but I want to know first.’ Jules nods. ‘Good. We can put it in two places and keep everything else the same.’"
      "Jules and Kit agreed to compare two positions with one weight." :pattern "ask ?thing about the boat")
    (Beat "heard-memory" "ask-memory" kit.id
      "Kit traces the edge of the little boat. ‘My first paper one sank because I put every stone at the front. I thought it needed help to go that way.’ Nora says, ‘You were trying to give it a job.’ Kit grins. ‘This time I want it to stay up long enough to do it.’"
      "Kit remembers loading a paper boat with stones at one end." :after #("heard-task") :pattern "ask ?thing about his first boat")
    (Beat "heard-kit" "ask-kit" kit.id
      "Kit puts a finger at the far end of the boat. ‘I thought a weight here would make the front go faster.’ Nora asks, ‘What would happen to the other end?’ Kit pauses. ‘It might come up. Can we look before we tell anyone?’ Jules moves the board into the light."
      "Kit predicted the boat would tip when the weight was at one end." :after #("heard-task") :pattern "ask ?thing what he expects")
    (Beat "end-tested" "test-end" board
      "You place the weight at one end. The model rocks on its curved bottom and that end drops. Kit crouches to see the gap under the other end. ‘It went down here,’ he says, ‘and up there.’ Jules asks him to keep the weight; changing it would make the next test harder to compare."
      "The end position made the model tilt." :after #("heard-kit") :reveal #(#(weight boat)) :pattern "test the end on ?thing")
    (Beat "compared" "test-middle" board
      "Kit shifts the same weight to the middle. The model settles with both ends at the same height. Nora looks along the board. ‘That is easier to see from here.’ Kit moves the weight back once and then to the middle again. ‘Same weight, different place,’ he says. Jules smiles. ‘That is the part to show.’"
      "The middle position kept the model level on the board." :after #("end-tested") :pattern "test the middle on ?thing")
    (Beat "checked-sight" "check-view" nora.id
      "Nora stands back where a visitor might wait. From there the lifted end is hard to see against the edge of the board. ‘Could you turn it sideways?’ she asks. Kit turns the boat; now she can see the space underneath. Jules checks from the other side too. ‘We should leave room for someone to stand here,’ he says, moving the board away from the edge."
      "Nora checked the sightline and Kit turned the boat so the tilt can be seen." :after #("compared") :pattern "check the view with ?thing")
    (Beat "asked-visitor" "ask-welcome" kit.id
      "Kit tries an invitation on Nora. ‘Would you like to watch?’ Nora says she would rather move the weight herself, if that is allowed. Jules says yes, the model is here to be handled. Kit changes his invitation: ‘Would you like to try where it goes?’ He waits for Nora to answer before passing it to her."
      "Kit practiced inviting a visitor to handle the weight." :after #("checked-sight") :pattern "practice a welcome with ?thing")
    (Beat "heard-options" "ask-options" nora.id
      "Nora asks whether the visitor will get a turn. Jules says the public slip gate is a short walk away; he can bring a shallow tray of water there without touching the store's gate pin. Kit suggests a dry game on the porch instead: let the visitor guess, then move the weight. ‘I like both,’ he says. ‘Which shall we set up first?’"
      "The group can show the result in water or let a visitor guess on the dry board." :after #("asked-visitor") :pattern "ask ?thing about the visitor")
    (Beat "asked-jules" "ask-work" jules.id
      "Jules turns the model over to show its rounded bottom. ‘It is useful for this because it can move. A flat box would stay put on this board even if the load were badly placed.’ Kit asks whether a real boat behaves exactly like the model. ‘Not exactly,’ Jules says. ‘Its shape and load matter too. This is a small test of one idea, not a promise about every boat.’ Nora suggests putting that in the welcome."
      "Jules explained that the model shows one idea and real boats can differ." :after #("heard-options") :pattern "ask ?thing about the model")
    (Beat "asked-nora" "ask-nora" nora.id
      "Nora remembers Kit's paper boat coming home in a bowl. ‘He was cross when it fell over, so we let the paper dry and tried again the next day.’ Kit says, ‘It took all day to dry.’ Nora laughs. ‘The bowl took less time.’ She asks Kit whether he wants the visitor to know about that first try. He says yes, provided he can tell it himself."
      "Nora and Kit remembered an earlier boat test, and Kit wants to tell it himself." :after #("heard-options") :pattern "ask ?thing about the paper boat")
    (Beat "checked-clearance" "check-gate" gate.id
      "At the public gate you stand to one side and watch someone pass along the path. There is room for a shallow tray by the wall, but not across the middle. You tell Jules what you saw when you return. ‘Then that is where the tray goes, if we use it,’ he says. The gate pin stays in place."
      "A tray can go by the wall while the gate path remains open." :after #("heard-options") :pattern "check the path at ?thing")
    (Beat "asked-shape" "ask-shape" kit.id
      "Kit turns the model over in his hands. Its bottom curves from side to side. ‘If we prop it up, it won't show the tilt,’ he says. Jules lets him try pressing gently on one side and letting go. The little hull rocks and settles again. ‘That makes the test a bit slow,’ Kit says. ‘We have to wait for it to stop.’ Nora offers to count to three after each move."
      "Kit found that the model needs time to stop rocking before a comparison." :after #("heard-options") :pattern "ask ?thing about the shape")
    (Beat "asked-time" "ask-time" jules.id
      "Jules checks the light at the edge of the porch. There is time to set up one demonstration before the visitor comes, but not to leave water on the path while changing plans. ‘We can try the other way another day,’ he says. Kit asks if the same weight can be used again. Jules says yes, and points out where it is kept on the board."
      "There is time to prepare one demonstration today and try another later." :after #("heard-options") :pattern "ask ?thing how much time there is")
    (Beat "asked-load" "ask-load" jules.id
      "Jules asks Kit to describe the weight without saying where it goes. ‘It is small and heavy for its size,’ Kit says. Nora asks if they will use a second weight in the test. ‘No,’ says Kit. ‘Then we would not know if it was the new weight or its place that made the difference.’ Jules puts the single weight back in Kit's view. The three of you look at the empty boat before Kit lays it down. The open space makes the two possible positions easy to point out."
      "Kit explained why both tests used the same single weight." :after #("heard-options") :pattern "ask ?thing about the load")
    (Beat "asked-room" "ask-room" nora.id
      "Nora steps to the side of the board and asks Kit to stand where the visitor will stand. He can see the boat but has to reach across her to touch the weight. They swap places. Now both can see and Kit can pass the weight without putting his arm in front of her. ‘That feels more like a welcome,’ Nora says. Jules leaves that side of the board clear. Kit tries the movement once more, holding the weight out on his open palm rather than dropping it into Nora's hand. She takes it and places it carefully back beside the boat."
      "Nora and Kit found a place from which a visitor can both see and reach the model." :after #("heard-options") :pattern "ask ?thing about room to reach")
    (Beat "water-ready" "prepare-water" jules.id
      "You choose the water test. Jules carries his shallow tray to the slip gate and sets it away from the path. Kit carries the model with the weight in the middle. Nora checks that the gate still opens freely. ‘The pin stays where it belongs,’ Jules says, and leaves it alone."
      "Jules set a tray by the gate, clear of the path." :after #("checked-clearance") :group "format" :reveal #(#(boat gate.id) #(weight boat) #(jules.id gate.id) #(kit.id gate.id) #(nora.id gate.id)) :pattern "prepare the water test with ?thing")
    (Beat "water-invitation" "practice-water" kit.id
      "Kit stands beside the tray and rehearses what to say. ‘Please put the weight at the end.’ Nora asks, ‘What if I want to guess first?’ Kit thinks for a moment. ‘Then I can ask where you think it should go, and let you try.’ Jules reminds him to keep a hand near the tray, not over the visitor's hand. Kit tries the question again and waits through a whole quiet moment for Nora to answer."
      "Kit practiced inviting a guess before the water test." :after #("water-ready") :pattern "practice the water invitation with ?thing")
    (Beat "float-finished" "float-boat" boat
      "At the gate Kit lowers the model onto the water. It floats level. He moves the weight to the end and waits until the tilt is clear, then puts it back. ‘May I let the visitor do that part?’ he asks. ‘Please do,’ says Jules. Nora holds the tray steady while Kit practices the invitation."
      "Kit tried both positions on water and will invite the visitor to try." :after #("water-invitation") :pattern "float ?thing")
    (Beat "dry-ready" "prepare-dry" kit.id
      "You choose the dry game. Kit draws two marks on a card, one at the end and one in the middle. ‘Point first, then try it,’ he says. Nora asks him to add a little boat so the marks make sense without an explanation. Jules leaves the model and weight on the board, ready for a hand."
      "Kit made a card for a dry guessing game." :after #("heard-options") :group "format" :reveal #(#(card board)) :pattern "prepare the dry game with ?thing")
    (Beat "dry-invitation" "practice-card" nora.id
      "Nora looks at Kit's card from a step away. ‘I can see the two marks, but I don't know which is the front of the boat.’ Kit adds a little pointed bow and turns the card the same way as the model. Jules asks whether someone can choose either mark. ‘Yes,’ Kit says. ‘The test gives the answer, so I don't need to mark one right yet.’ He places the weight between the card and the boat."
      "Kit added a bow to the card and left both answers open for the visitor." :after #("dry-ready") :pattern "practice the card with ?thing")
    (Beat "dry-finished" "try-card" card
      "Nora points to the end mark. Kit does not tell her the answer: he hands her the weight. She sets it at the end, sees the tilt, and moves it to the middle. ‘Now I know why,’ she says. Kit leaves the card beside the boat. ‘The next person gets the first guess.’"
      "Nora tested her guess; the card and model are ready for a visitor." :after #("dry-invitation") :pattern "try ?thing"))
  :rooms [lane.id porch.id gate.id] :cast {jules.id porch.id kit.id porch.id nora.id porch.id}
  :props {pin.id None board porch.id boat board weight board card None}
  :local {board (Entity "feature" "the boat board" #("board") "A flat board for comparing the model's balance.") boat (Entity "item" "the model boat" #("boat" "model") "A small boat with a curved bottom.") weight (Entity "item" "the test weight" #("weight") "One small weight for both positions.") card (Entity "item" "the guessing card" #("card") "A drawing with an end mark and a middle mark.")}
  :fixtures [pin.id board boat weight card] :open-holders {board "on" boat "in"}
  :aliases {jules.id #("jules") kit.id #("kit") nora.id #("nora")}
  :answers {"what is the demonstration" plan-answer "what did the tests show" test-answer "where is the boat" (fn [w] (at-item w boat)) "where is the card" (fn [w] (at-item w card))} :village village))
(defclass BoatStore [story-type]
  (setv import-views {#("puddles" "boat") (ItemView "park-skiff"
    (Entity "item" "the park paper boat" #("paper boat" "boat from the park")
      "The paper boat has a blue stripe and a pointed bow."))}
    entities (| story-type.entities {"boat-bow-sketch"
      (Entity "item" "Kit's boat sketch" #("boat sketch") "Kit drew the sharp bow beside the curved model.")})
    beats (+ story-type.beats #(
      (Beat "compared-park-boat" "compare-paper-boat" kit.id
        "You hold your paper boat beside the model and keep the weight on the board. Kit follows the blue stripe to the fold. ‘I can tell which way this one is going, even from over there.’ He sketches the sharp bow and the curved model on a scrap, then hands it to you. ‘I'll ask the visitor to point out the front before we move the weight.’"
        "Kit used the paper boat from the park to show which end is the bow without moving the weight."
        :after #("compared") :carry #("park-skiff") :reveal #(#("boat-bow-sketch" "pack"))
        :pattern "compare the paper boat with ?thing")))
    answers (| story-type.answers {"what did kit learn from the paper boat"
      (fn [world] (.get world.story "compared-park-boat" "Kit has yet to compare a paper boat with the model."))})))
(setv story-type BoatStore
      walkthroughs {"float-finished" #("go to boat porch" "ask jules about the boat" "ask kit what he expects" "test the end on board" "test the middle on board" "check the view with nora" "practice a welcome with kit" "ask nora about the visitor" "go to wren lane" "go to slip gate" "check the path at slip gate" "go to wren lane" "go to boat porch" "prepare the water test with jules" "go to wren lane" "go to slip gate" "practice the water invitation with kit" "float boat")
                    "dry-finished" #("go to boat porch" "ask jules about the boat" "ask kit what he expects" "test the end on board" "test the middle on board" "check the view with nora" "practice a welcome with kit" "ask nora about the visitor" "ask nora about room to reach" "prepare the dry game with kit" "practice the card with nora" "try card")})
(when (and (= __name__ "__main__") (in "--play" sys.argv)) (play-connected story-type))
