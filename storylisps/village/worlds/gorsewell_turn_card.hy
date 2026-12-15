"The Next Place at the Pump"
(import sys)
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story play-connected])

(setv village (Village)
      pump (village.fact "gorse-pump-house") forecourt (village.fact "gorse-pump-house-gravel-forecourt")
      marker (village.fact "gorse-pump-house-gravel-forecourt-location-marker") lou (village.one pump.id "stewards")
      dev (village.one pump.id "workers") kit (village.fact "kit-hart") gorse (village.one pump.id "street")
      steps (village.fact "well-steps"))
(assert (= "staff" (get pump.fields "access")))
(assert (= "public" (get forecourt.fields "access")))
(assert (= "outside" (get forecourt.fields "setting")))
(assert (= pump.id (forecourt.one "building") (marker.one "owner")))
(assert (= (get (village.initial-placement marker.id) 0) forecourt.id))
(assert (pump.allowed? "manage" lou.id))
(assert (marker.allowed? "shift" lou.id))
(assert (= lou.id (kit.one "parent")))
(assert (= pump.id (dev.one "works-at")))
(assert (in steps.id (gorse.targets "joins")))
(defn turn-answer [w]
  (cond (in "finish-card" w.story) "Dev holds a visible arrow for the next place while Kit watches the door." (in "finish-voice" w.story) "Dev calls the next name and waits for an answer while Kit watches the door." (in "choose-card" w.story) "The group chose a visible arrow." (in "choose-voice" w.story) "The group chose a spoken call and answer." True "The group has not chosen a turn signal."))
(defn marker-answer [w]
  (cond (in "ask-marker" w.story) "Lou kept the pump house place marker separate from the group’s signal." (in "ask-dev" w.story) "Lou returned the marker to its shelf after checking the view." True "The forecourt marker is at its usual place."))
(defn handoff-answer [w]
  (cond (in "ask-handoff" w.story) "Kit will ask Dev to take over and wait for an answer before leaving." True "The helpers have not practiced changing places."))
(defn door-answer [w]
  (cond (in "ask-door" w.story) "Lou checked the door swing and kept the public waiting place clear." True "The door swing has not been checked."))

(setv story-type
 (connected-story "The Next Place at the Pump" forecourt.id
 "On the public Gravel Forecourt outside the staff pump house, Lou, Dev and Kit want to keep a waiting order without blocking the door. Kit wants to help the next person find their place. The group needs a signal and a way to hand responsibility to the next helper."
 "Try the waiting order, then choose and practice a signal."
 {"finish-card" #("finish-card" "A visible arrow marks the next place, with a named handoff.") "finish-voice" #("finish-voice" "A spoken call and answer marks the next turn.")}
 #(
  (Beat "ask-lou" "ask-lou" lou.id
   "Lou is looking after the pump house, and Dev has come outside to help the people waiting. ‘The tap is inside for staff,’ Lou says. ‘Visitors can wait here on the Gravel Forecourt, but we need to know whose turn comes next without blocking the door.’ Kit wants to help. Lou asks you to listen to him and Dev before choosing a signal; the pump equipment and its marker stay in the care of the people who manage them."
   "Lou wants a clear waiting place outside the staff pump house." :pattern "ask ?thing about the waiting place")
  (Beat "ask-kit" "ask-kit" kit.id
   "Kit holds up his hand and then puts it down. ‘I can point to the next person,’ he says. ‘But if I am looking at the door when they arrive, I might miss them raising a hand.’ Dev asks if Kit wants someone to help keep the order. ‘Yes, but tell me before you take my place,’ Kit replies. You agree that the signal must say both who is next and when the person keeping the place has changed."
   "Kit wants a visible turn signal and a clear handoff to the next helper." :pattern "ask ?thing about keeping a place" :after #("ask-lou"))
  (Beat "ask-dev" "ask-dev" dev.id
   "Dev walks from the forecourt marker to the public edge of Gorse Way. ‘From here I can see the waiting place, but I can't see around the pump door,’ he says. Lou turns the forecourt marker toward the clear edge and returns it to its shelf after the check. ‘The marker belongs to the pump house. We can use our own hands or a card for the turn without moving it away,’ Lou says. Dev offers to test both."
   "Dev checked the view; Lou kept the pump marker in its usual place." :pattern "ask ?thing about the view" :after #("ask-kit"))
  (Beat "test-order" "test-order" kit.id
   "Kit and Dev practice with three places marked by their feet. Kit points to Dev, who steps forward; then Kit turns to the next empty place. You ask what happens while Kit looks toward the door. He misses your raised hand. Dev suggests either holding a simple card where both can see it, or naming the next person aloud when the turn changes. They try the pause between turns: the next person waits until the first has stepped clear."
   "The first practice showed that a raised hand can be missed while Kit looks at the door." :pattern "test the turn order with ?thing" :after #("ask-dev"))
  (Beat "ask-side" "ask-side" kit.id
   "Kit holds his hand where he thinks the next visitor should stand. You approach from Gorse Way and see that his arm crosses the clear path. He moves beside the forecourt marker and points from there instead. Now a visitor can follow the direction without anyone standing in the doorway. ‘The same signal changes when I stand somewhere else,’ Kit says. Dev agrees to check from the approach each time a new helper takes over."
   "Kit found a place to point without crossing the public path." :pattern "ask ?thing where to stand" :after #("test-order"))
  (Beat "ask-two" "ask-two" dev.id
   "You ask what happens if two visitors arrive together. Dev says he will ask which person was waiting first rather than guessing from where they stand. If they arrived together, he can ask them which order they prefer. Kit tries the question with you and Lou. Lou offers you the first turn, and you thank her. Dev says that is a decision by the visitors, not a rule that the person nearest the door always goes first."
   "Dev will ask visitors about their order instead of guessing from their position." :pattern "ask ?thing about two arrivals" :after #("test-order"))
  (Beat "choose-card" "choose-card" lou.id
   "Lou agrees to a card for the next person. Kit draws one large arrow on a scrap and points it toward Dev. Dev stands where the arrow ends and can see it without entering the doorway. ‘I can hold this until Kit asks me to take over,’ he says. Lou checks that the arrow is not fixed to the pump house marker. The early choice makes the visible card the way this group will keep the turn."
   "The group chose a visible arrow card, separate from the pump house marker." :pattern "choose a visible turn with ?thing" :after #("test-order") :group "signal")
  (Beat "choose-voice" "choose-voice" lou.id
   "Lou agrees to a spoken turn. Kit says Dev's name and waits until Dev answers before pointing him forward. Dev practices taking over by saying, ‘I'm keeping the next place now.’ Kit repeats that he heard. Lou checks that the doorway remains clear while they speak. The early choice makes a named call and answer the way this group will keep the turn; a person who cannot hear it will need another arrangement."
   "The group chose a spoken name and answer for each change of turn." :pattern "choose a spoken turn with ?thing" :after #("test-order") :group "signal")
  (Beat "practice-card" "practice-card" kit.id
   "Kit holds the arrow toward Dev, then asks Dev to take over. Dev takes the card, turns it toward the next waiting place, and tells Kit that he has it. Kit steps aside without leaving the order without a keeper. Lou approaches as the next visitor and follows the arrow only after Dev confirms it is her turn. The card tells the eye where to look; the spoken handoff tells the helpers who is responsible for it."
   "Kit and Dev handed over the arrow card and kept the waiting order clear." :pattern "practice the card handoff with ?thing" :after #("choose-card"))
  (Beat "practice-voice" "practice-voice" kit.id
   "Kit calls Dev's name. Dev answers, steps to the clear edge, and says that he is keeping the next place. Kit asks Lou to be the next visitor. Dev calls her name and waits for her answer before she steps forward. Kit says the answer is important: without it, he might think someone heard when the pump had covered the sound. They practice the handoff once more without relying on a card."
   "Kit and Dev practiced a spoken call, answer, and named handoff." :pattern "practice the spoken handoff with ?thing" :after #("choose-voice"))
  (Beat "finish-card" "finish-card" lou.id
   "A visitor arrives while Dev has the arrow. He points it to the clear waiting place and tells them when Lou is ready. Kit watches that the doorway remains free. Lou thanks them and leaves the group's own card with Dev for the next turn. The arrow can be seen without hearing a name, but it still needs a person to hold it and a clear handoff when that person leaves."
   "Dev kept the visible arrow for the next turn and Kit watched the doorway." :pattern "start the visible turn with ?thing" :after #("practice-card") :group "ending")
  (Beat "finish-voice" "finish-voice" lou.id
   "A visitor arrives. Dev asks their name and says he will call it when Lou is ready. When the turn comes, he calls and waits for the visitor to answer before they move. Kit remains beside him and keeps the doorway clear. The spoken plan needs no card, but it depends on each person hearing the call and answering; Dev is ready to change the plan if a visitor cannot use it."
   "Dev used a spoken call and answer, while Kit watched the doorway." :pattern "start the spoken turn with ?thing" :after #("practice-voice") :group "ending")
  (Beat "ask-marker" "ask-marker" lou.id
   "You ask whether the forecourt marker can be turned into the arrow. Lou says it marks the pump house place, not a person's turn. It belongs to the pump house and Lou may shift it, but will return it where the next worker expects it. Kit tries pointing his own scrap beside it instead of attaching anything. Dev can see both the place marker and the separate turn arrow. The two marks have different jobs and do not need to be confused."
   "Lou kept the place marker separate from any turn signal." :pattern "ask ?thing about the marker" :after #("ask-dev"))
  (Beat "ask-answer" "ask-answer" dev.id
   "Dev practices a call while Kit faces the door. Kit hears his name but does not answer at first. Dev waits rather than calling the next name. ‘I need to know you heard, not just make a sound,’ he says. Kit answers and turns around. They agree a person can ask for the name to be repeated. Lou says the words may change for a different group; the important part of this practice is that the caller waits for a response."
   "Dev practiced waiting for an answer rather than assuming a call was heard." :pattern "ask ?thing about an answer" :after #("test-order"))
  (Beat "ask-handoff" "ask-handoff" kit.id
   "You ask Kit what should happen if he needs to go home while holding the turn. ‘I'll ask Dev to take it, and wait until he says yes,’ Kit replies. Dev tries being busy for a moment and asks Kit to wait. Kit keeps his place until Dev is ready. ‘Now I have it,’ Dev says, and Kit steps away. The order was not lost in the middle. The same spoken agreement can accompany either the arrow or the named call."
   "Kit and Dev practiced asking and answering before a helper leaves." :pattern "ask ?thing about handing over" :after #("test-order"))
  (Beat "ask-door" "ask-door" lou.id
   "Lou opens the staff door far enough to show how much space it needs. Everyone steps out of its path before Lou closes it. ‘The forecourt is for waiting, but the door still has to open,’ Lou says. Kit points to a place beside the marker where a visitor can wait without needing to know what is inside. Dev agrees to check the path again if the group grows. The pump house remains staff-only throughout the practice."
   "Lou checked the staff door swing from the public forecourt." :pattern "ask ?thing about the door" :after #("ask-dev"))
  (Beat "ask-card" "ask-card" kit.id
   "Kit draws the arrow on a spare scrap and asks you to stand at the point. You first stand on the wrong side because he is holding the card sideways. He turns it so the arrow points toward the waiting place and asks again. This time you find it. ‘The direction belongs to where I hold it, not to the paper by itself,’ he says. Lou agrees to check the card from a visitor's place before using it."
   "Kit tested the arrow from a visitor’s position and turned it toward the waiting place." :pattern "ask ?thing to test an arrow" :after #("test-order"))
  (Beat "ask-change" "ask-change" dev.id
   "You ask what happens if someone cannot see the arrow or cannot hear a name. Dev says the group should ask what would work rather than require the plan they practiced. Lou offers to speak directly to a visitor or show them the waiting place. Kit says he can hold the order while Dev does that. They agree that changing a signal for one person does not remove the queue; it gives that person a way to join it."
   "Dev will ask what works if a visitor cannot use the chosen signal." :pattern "ask ?thing about a different signal" :after #("test-order")))
 :rooms [forecourt.id gorse.id steps.id]
 :cast {lou.id forecourt.id dev.id forecourt.id kit.id forecourt.id}
 :props {marker.id None}
 :local {}
 :fixtures [marker.id]
 :aliases {lou.id #("lou") dev.id #("dev") kit.id #("kit")}
 :answers {"turn" turn-answer "marker" marker-answer "handoff" handoff-answer "door" door-answer}
 :village village))
(defclass PumpTurn [story-type]
  (setv entities (| story-type.entities {"pump-turn-sketch"
    (Entity "item" "Kit's turn sketch" #("turn sketch" "sketch") "Kit drew an arrow toward the waiting place and a hand beside it for the handoff.")})
    beats (+ story-type.beats #((Beat "made-turn-sketch" "make-turn-sketch" kit.id
      "Kit draws the waiting place and a clear arrow on a small sheet. Beside it he draws a hand passing the sheet to another hand. ‘The arrow says where to wait. The hands say ask before I leave,’ he explains. He hands you this separate sketch to carry, while the group keeps its own turn plan at the pump. Dev checks that the drawing does not name a private person or move the pump marker. Kit says you may show the idea to someone arranging another waiting place."
      "Kit gave you a portable sketch showing a waiting place and a handoff." :after #("test-order") :reveal #(#("pump-turn-sketch" "pack")) :pattern "ask ?thing for a turn sketch")))
    answers (| story-type.answers {"what is on the turn sketch" (fn [w] (if (in "made-turn-sketch" w.story) "Kit drew the waiting place, an arrow and hands passing the responsibility." "Kit has not made a turn sketch."))})))
(setv story-type PumpTurn)
(setv entry-room forecourt.id anchor-facts #("gorse-pump-house-gravel-forecourt-location-marker" "gorse-pump-house-gravel-forecourt" "gorse-pump-house" "lou-hart" "kit-hart" "dev-patel" "gorse-way")
 walkthroughs {"finish-card" #("ask lou about the waiting place" "ask kit about keeping a place" "ask dev about the view" "test the turn order with kit" "choose a visible turn with lou" "practice the card handoff with kit" "start the visible turn with lou") "finish-voice" #("ask lou about the waiting place" "ask kit about keeping a place" "ask dev about the view" "test the turn order with kit" "choose a spoken turn with lou" "practice the spoken handoff with kit" "start the spoken turn with lou")})
(setv optional-walkthroughs {"finish-card" #("ask lou about the waiting place" "ask kit about keeping a place" "ask dev about the view" "ask lou about the marker" "ask lou about the door" "test the turn order with kit" "ask dev about an answer" "ask kit about handing over" "ask kit to test an arrow" "ask dev about a different signal" "ask kit where to stand" "ask dev about two arrivals" "ask kit for a turn sketch" "choose a visible turn with lou" "practice the card handoff with kit" "start the visible turn with lou")})
(when (and (= __name__ "__main__") (in "--play" sys.argv)) (play-connected story-type))
