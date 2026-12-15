"A cloth handoff at the public practice step."
(import sys)
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [at-item connected-story play-connected])
(setv v (Village) shed (v.fact "leat-road-lifeguard-shed") way (v.one shed.id "street") zora (v.one shed.id "stewards")
 liv (v.fact "liv-aster") mo (v.fact "mo-aster") step (v.fact "leat-road-lifeguard-shed-practice-step")
 mat (v.fact "leat-road-lifeguard-shed-practice-step-grip-mat")
 hook (v.fact "leat-road-lifeguard-shed-towel-hook") loop (v.fact "leat-road-lifeguard-shed-towel-hook-loop")
 box (v.fact "leat-road-lifeguard-shed-throw-line-box") marker (v.fact "leat-road-lifeguard-shed-throw-line-box-location-marker")
 inventory (v.fact "leat-road-lifeguard-shed-kit-inventory-board") liv-bag (v.fact "liv-aster-cloth-bag")
 cloth "liv-practice-cloth" mark "step-turn-mark" board "step-turn-board" cue "step-turn-cue" seat "step-turn-seat")
(assert (= (get shed.fields "access") "staff")) (assert (shed.allowed? "manage" zora.id))
(assert (= (get step.fields "access") "public")) (assert (= (step.one "building") shed.id))
(assert (= (mo.one "parent") liv.id)) (assert (= (liv-bag.one "owner") liv.id))
(assert (not (liv-bag.allowed? "take" mo.id)))
(for [item [mat loop marker inventory]] (assert (= (item.one "owner") shed.id))
 (assert (item.allowed? "shift" zora.id)) (assert (not (item.allowed? "take" mo.id))))
(assert (= (v.initial-placement mat.id) #(step.id "shelf")))
(assert (= (v.initial-placement inventory.id) #(shed.id "hook")))

(defn plan-answer [w]
 (cond (in "spoken-turns" w.story) "Liv and Mo use a spoken ready-and-held exchange before passing the cloth."
       (in "visible-turns" w.story) "Liv and Mo use a raised hand before the pass and wait for a visible answer."
       (in "rest-and-watch" w.story) "Mo chooses to watch Liv and Zora pass the cloth from the side seat."
       True "Liv and Mo have not yet chosen a handoff for the cloth."))
(defn first-answer [w]
 (cond (in "choose-voice" w.story) "Mo chose to try a spoken signal first."
       (in "choose-hand" w.story) "Mo chose to try a visible hand signal first."
       True "Mo has not yet chosen a first signal."))
(defn cloth-answer [w]
 (if (in "give-cloth" w.story) "Liv gave you her separate wide practice cloth to carry; the shed's towel loop and grip mat stayed in place." "Liv has not offered you the separate practice cloth."))
(setv story-type
 (connected-story "The Turn Before Letting Go" way.id
  (+ "Liv and Mo are passing a wide strip of cloth beside the public Practice Step at " (get shed.fields "address") ". Mo lets go when Liv reaches for it, but Liv has only one corner and the strip falls. ‘I thought you had it,’ Mo says. Liv answers, ‘I thought you would wait for me to say so.’ Zora manages the staff shed and offers them the public side place for a short practice. The cloth is Liv's own, not a shed towel or a real rescue line.")
  "Help Liv and Mo choose a signal, make a clear handoff, and decide whether to play or watch."
  {"spoken-turns" #("a-word-before-the-pass" "Mo asks ‘ready?’ Liv answers ‘I have it,’ and only then does Mo let go. They swap places for the return. The cloth stays between their hands rather than falling because both know when the turn changes.")
   "visible-turns" #("a-hand-before-the-pass" "Mo raises a hand and Liv answers with hers. They pass the cloth after both are ready, then lower their hands together. A visitor can pass while the cloth is held still at the side.")
   "rest-and-watch" #("a-turn-from-the-side" "Mo sits at the side and tells Liv and Zora when to begin. They wait for Mo's signal, pass the cloth, and stop. Watching is a real turn because Mo controls when the pass starts.")}
  #((Beat "ask-mo" "ask-about-the-drop" mo.id
     "‘I saw Liv's hand come close and thought that meant she had it,’ Mo says. Liv shows how she had only one corner. ‘I needed a moment to hold it with both hands.’ Mo asks whether a hand can mean ready. Zora says a hand or a word can work if both people agree what the answer means. She asks Mo to pick one to test first; neither signal should require a person using the path to stop."
     "Mo and Liv need an answer that shows when the receiver really holds the cloth." :pattern "ask ?thing about the drop")
    (Beat "ask-zora" "ask-about-step" zora.id
     (+ "Zora manages the staff shed at " (get shed.fields "address") ". Practice Step outside is public. The grip mat belongs to the shed and stays on its shelf; she may shift it, but Mo cannot take it. Zora offers the side place for Liv's separate cloth and asks them to pause when another visitor uses the step. The staff throw-line box and towel hook remain inside for their own work.")
     "Zora permits a separate cloth practice at the public step while staff equipment stays inside." :after #("ask-mo") :pattern "ask ?thing about the step")
    (Beat "check-place" "check-the-step" mat.id
     (+ "The " (mat.attribute "hue" "spring-morning") " grip mat stays on its shelf at Practice Step. Liv and Mo stand at the side and hold the cloth folded between them. A visitor can pass when they stop and hold it close; if they stretch it across the path, the visitor has to wait. Mo folds the spare end back. ‘We can make the pass short,’ they say. Zora keeps the mat available for its actual use.")
     "A short cloth pass at the side leaves the public path open when the players pause." :after #("ask-zora") :reveal #(#(board step.id) #(liv.id step.id) #(mo.id step.id) #(zora.id step.id) #(liv-bag.id step.id)) :pattern "check the step by ?thing")
    (Beat "ask-cloth" "ask-about-the-cloth" liv.id
     (+ "Liv brings the wide practice strip from her own " (liv-bag.attribute "hue" "spring-morning") " cloth bag. The bag belongs to her; Mo asks before opening it. Liv says the strip is hers to use and may be shared for this practice. It is separate from the shed's towels and throw line. She keeps a second clean strip in the bag and asks Mo to choose the first signal before the pass begins.")
     "Liv owns the separate practice cloth; the shed's own equipment stays in place." :after #("check-place") :pattern "ask ?thing about the cloth")
    (Beat "choose-voice" "choose-a-spoken-signal" mo.id
     "Mo chooses to ask ‘ready?’ and wait for ‘I have it.’ Liv agrees to say the answer only once both hands hold the cloth. They try the words before moving it. Zora listens from the side and says she can hear both without the children having to shout across the path. They set aside the hand-first test for this first turn."
     "Mo chooses a spoken question and answer before passing." :after #("ask-cloth") :group "first-signal" :pattern "choose a spoken signal with ?thing")
    (Beat "choose-hand" "choose-a-hand-signal" mo.id
     "Mo chooses to raise a hand before the pass. Liv agrees to raise hers in reply when she is ready, then take the cloth with both hands. Zora points out that the hands must be visible to both players before the cloth moves. They turn toward each other and set aside the spoken-first test for this first turn."
     "Mo chooses a visible hand and answer before passing." :after #("ask-cloth") :group "first-signal" :pattern "choose a hand signal with ?thing")
    (Beat "test-voice" "try-the-spoken-pass" liv.id
     "Mo asks ‘ready?’ Liv takes the two corners and says ‘I have it.’ Mo releases the cloth. On the return, Liv asks and Mo answers after both hands hold the fabric. A visitor approaches, so Liv says ‘pause’ and both keep the cloth close while the person passes. They resume only after asking again. Mo says the answer was the part missing in the first try."
     "A spoken question and answer mark the moment the receiver holds the cloth." :after #("choose-voice") :pattern "try the spoken pass with ?thing")
    (Beat "test-hand" "try-the-visible-pass" liv.id
     "Mo raises a hand. Liv raises hers in reply, then takes the two corners. Mo waits until Liv closes both hands before letting go. On the return, Liv raises a hand and waits for Mo's answer. A visitor approaches; both lower their hands and hold the cloth still while the person passes. They begin the signal again afterward instead of treating an old answer as a new one."
     "A visible hand and reply come before a new pass; the players pause for a visitor." :after #("choose-hand") :pattern "try the visible pass with ?thing")
    (Beat "compare-signals" "compare-the-signals" zora.id
     "Zora asks what both signals have in common. Mo says, ‘I ask, and Liv answers before I let go.’ Liv adds that a raised hand must be seen, while a spoken answer must be heard. The cloth itself does not tell either player whether the other is ready. They agree that either signal can be repeated after a pause, and a person may choose not to take a turn."
     "Both signal choices require an answer before release and a fresh signal after a pause." :after #("ask-cloth") :pattern "compare the signals with ?thing")
    (Beat "check-hook" "ask-about-towel-hook" zora.id
     (+ "The " (loop.attribute "hue" "spring-morning") " towel-hook loop belongs to the shed and stays on its staff shelf. Mo asks whether Liv's strip can hang there. Zora says the loop needs to remain available for the shed's towels. Liv folds her own strip into her bag instead. The separate practice material does not take a place needed by the staff equipment.")
     "The staff towel loop remains for shed towels; Liv keeps her own strip separate." :after #("compare-signals") :pattern "ask ?thing about the towel hook")
    (Beat "check-line" "ask-about-line-box" zora.id
     "Zora checks the throw-line box and its location marker inside the staff shed. She says the marker identifies real equipment and must stay on its shelf. ‘This cloth game is not a rescue lesson,’ she tells Mo. ‘We are practicing how to ask and answer while passing something between us.’ Mo agrees not to take a real line out for the game. They keep the public step and doorway clear."
     "The staff throw-line box remains inside; the cloth activity is only a handoff game." :after #("compare-signals") :pattern "ask ?thing about the line box")
    (Beat "check-board" "ask-about-inventory" zora.id
     "Zora checks the shed's inventory board on its staff hook. It records the equipment for the shed, not Liv's personal cloth. Liv asks whether her strip must be entered. ‘No,’ Zora says. ‘You brought it and you decide where it goes. If a shed item leaves under an agreement, that is a different record.’ The board remains inside and Liv's bag stays with her."
     "The shed inventory stays on its hook and does not claim Liv's personal cloth." :after #("compare-signals") :pattern "ask ?thing about the inventory")
    (Beat "practice-voice" "practice-the-words" liv.id
     "Liv and Mo put both hands on the folded cloth. Mo asks ready and waits for Liv to answer ‘I have it.’ Liv takes a turn asking, and Mo answers only after holding both corners. Zora plays a passerby; they say pause, move aside, and ask again before passing. Liv says a quiet clear answer works better than calling over the visitor. Mo practices waiting through the whole answer."
     "Liv and Mo practice spoken handoffs and repeat the signal after a pause." :after #("compare-signals") :pattern "practice the words with ?thing")
    (Beat "practice-visible" "practice-the-hand-signal" mo.id
     "Mo raises a hand while facing Liv. Liv raises hers in reply, then takes the cloth and waits until Mo can see both hands holding it. They reverse the roles. Zora walks between the players and they pause rather than signal through her. When the path is clear they face each other and begin again. Mo says a hand helps when they can see the other person's answer."
     "Liv and Mo practice a visible hand signal and pause when their view is blocked." :after #("compare-signals") :pattern "practice the hand signal with ?thing")
    (Beat "practice-watch" "practice-watching" mo.id
     "Mo chooses a side seat while Liv and Zora hold the cloth. Mo raises a hand when ready to watch; the adults answer and make one pass. Mo lowers the hand and asks them to stop. Both stop before handing it back. ‘I can choose when the turn starts even when I'm not holding it,’ Mo says. Liv agrees that watching is not a turn lost to someone else."
     "Mo can lead a watched turn by starting and stopping it from the side." :after #("compare-signals") :reveal #(#(seat step.id)) :pattern "practice watching with ?thing")
    (Beat "give-cloth" "ask-for-the-spare-cloth" liv.id
     "You ask Liv about the second clean strip in her own bag. She takes it out: a wide piece of cloth with a small fold at one end. ‘This is mine, and you may keep this spare for another practice,’ she says. She shows you the fold and puts the separate strip into your pack. Her first strip stays with the game. The shed's grip mat, towel loop, and throw-line equipment remain in their places."
     "Liv gave the visitor her own spare wide cloth strip, separate from the shed equipment." :after #("compare-signals") :reveal #(#(cloth "pack")) :pattern "ask ?thing for the spare cloth")
    (Beat "discuss-turn" "discuss-the-turn" mo.id
     "Mo looks at Liv and Zora. ‘We can use words, use hands, or I can watch and tell you when to start,’ they say. Liv says words work when they can hear each other; hands work when they can see each other. Zora adds that watching still needs a clear start and stop. Mo chooses the next turn. None of the choices moves the shed's equipment or asks a passerby to wait for the game."
     "Mo can choose spoken signals, visible signals, or a watched turn." :after #("compare-signals") :pattern "discuss the turn with ?thing")
    (Beat "spoken-turns" "begin-spoken-turns" mo.id
     "Mo asks Liv ‘ready?’ and waits. Liv holds both corners and says ‘I have it.’ Mo lets go. They swap roles and repeat the words before the return. A visitor approaches the public step; both pause at the side and begin with a new question when the person has passed. Zora keeps the staff door and equipment clear."
     "Mo and Liv use spoken signals before each cloth handoff." :after #("discuss-turn" "practice-voice") :group "turn-result" :reveal #(#(mo.id step.id) #(liv.id step.id)) :pattern "begin spoken turns with ?thing")
    (Beat "visible-turns" "begin-visible-turns" mo.id
     "Mo faces Liv and raises a hand. Liv answers with her own hand before taking both corners. Mo waits to see the cloth held before releasing it. They pause for a person using the step and begin the signal again afterward. Liv's practice strip stays with them; the shed's grip mat and towel loop remain in their places."
     "Mo and Liv use visible signals before each cloth handoff." :after #("discuss-turn" "practice-visible") :group "turn-result" :reveal #(#(mo.id step.id) #(liv.id step.id)) :pattern "begin visible turns with ?thing")
    (Beat "rest-and-watch" "begin-a-watched-turn" mo.id
     "Mo sits at the side and raises a hand to start Liv and Zora's pass. Both adults answer, move the cloth once, and stop when Mo lowers the hand. A visitor uses the step without moving around the players. Mo may ask for another pass or finish the game; the watched turn does not take away a later chance to hold the cloth. Liv keeps her own practice strip."
     "Mo controls a watched pass from the side while Liv and Zora handle the cloth." :after #("discuss-turn" "practice-watch") :group "turn-result" :reveal #(#(mo.id step.id) #(liv.id step.id) #(zora.id step.id)) :pattern "begin a watched turn with ?thing"))
  :rooms [way.id shed.id step.id hook.id box.id] :closed [shed.id hook.id box.id] :cast {zora.id way.id liv.id way.id mo.id way.id}
  :props {mat.id None loop.id None marker.id None inventory.id None liv-bag.id way.id cloth None mark None board None cue None seat None}
  :local {cloth (Entity "item" "Liv's spare practice cloth" #("spare cloth" "practice cloth") "A wide separate cloth strip with a small fold, given by Liv.") mark (Entity "feature" "the passing mark" #("mark") "A place to stand at the side of the public step.") board (Entity "feature" "the side practice board" #("board") "A separate board keeps the cloth activity at the side.") cue (Entity "feature" "the agreed signal" #("signal") "A question and answer come before the pass.") seat (Entity "feature" "the side seat" #("seat") "A place for a person to watch and choose when to begin.")}
  :fixtures [mat.id loop.id marker.id inventory.id liv-bag.id] :aliases {zora.id #("zora") liv.id #("liv") mo.id #("mo") mat.id #("grip mat") loop.id #("towel loop") marker.id #("line marker") inventory.id #("inventory board") liv-bag.id #("cloth bag")}
  :answers {"how is the cloth passed" plan-answer "which signal came first" first-answer "what cloth did liv give me" cloth-answer "where is the spare cloth" (fn [w] (at-item w cloth)) "where is the grip mat" (fn [w] (at-item w mat.id))}
  :village v))
(defclass ClothTurn [story-type]
 (defn beat-blocker [self beat]
  (or (.beat-blocker (super) beat)
   (when (and (= beat.id "compare-signals") (not (or (in "test-voice" self.story) (in "test-hand" self.story)))) "Choose and test a first signal before comparing them.")))
 (defn toward-beat [self id]
  (if (and (= id "compare-signals") (not (or (in "test-voice" self.story) (in "test-hand" self.story))))
   (self.toward-beat (if (in "choose-hand" self.story) "test-hand" "test-voice")) (.toward-beat (super) id))))
(setv story-type ClothTurn entry-room way.id anchor-facts #("leat-road-lifeguard-shed" "zora-fay" "liv-aster" "mo-aster" "liv-aster-cloth-bag" "leat-road-lifeguard-shed-practice-step-grip-mat" "leat-road-lifeguard-shed-towel-hook-loop" "leat-road-lifeguard-shed-throw-line-box-location-marker" "leat-road-lifeguard-shed-kit-inventory-board"))
(setv walkthroughs {"spoken-turns" #("Ask Mo Aster about the drop." "Ask Zora Fay about the step." "Go to Practice Step." "Check the step by Practice Step grip mat." "Ask Liv Aster about the cloth." "Choose a spoken signal with Mo Aster." "Try the spoken pass with Liv Aster." "Compare the signals with Zora Fay." "Discuss the turn with Mo Aster." "Practice the words with Liv Aster." "Begin spoken turns with Mo Aster.")
 "visible-turns" #("Ask Mo Aster about the drop." "Ask Zora Fay about the step." "Go to Practice Step." "Check the step by Practice Step grip mat." "Ask Liv Aster about the cloth." "Choose a spoken signal with Mo Aster." "Try the spoken pass with Liv Aster." "Compare the signals with Zora Fay." "Discuss the turn with Mo Aster." "Practice the hand signal with Mo Aster." "Begin visible turns with Mo Aster.")
 "rest-and-watch" #("Ask Mo Aster about the drop." "Ask Zora Fay about the step." "Go to Practice Step." "Check the step by Practice Step grip mat." "Ask Liv Aster about the cloth." "Choose a spoken signal with Mo Aster." "Try the spoken pass with Liv Aster." "Compare the signals with Zora Fay." "Discuss the turn with Mo Aster." "Practice watching with Mo Aster." "Begin a watched turn with Mo Aster.")})
(setv optional-walkthroughs {"rest-and-watch" #("Ask Mo Aster about the drop." "Ask Zora Fay about the step." "Go to Practice Step." "Check the step by Practice Step grip mat." "Ask Liv Aster about the cloth." "Choose a spoken signal with Mo Aster." "Try the spoken pass with Liv Aster." "Compare the signals with Zora Fay." "Ask Liv Aster for the spare cloth." "Discuss the turn with Mo Aster." "Practice watching with Mo Aster." "Begin a watched turn with Mo Aster.")})
(when (and (= __name__ "__main__") (in "--play" sys.argv)) (play-connected story-type))
