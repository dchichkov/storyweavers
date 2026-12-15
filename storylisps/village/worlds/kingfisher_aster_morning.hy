"A morning departure planned by the people at 23 Leat Road."
(import sys)
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [at-item connected-story play-connected])
(setv v (Village) home (v.fact "kingfisher-23-leat-road") road (v.one home.id "street")
 liv (v.fact "liv-aster") mo (v.fact "mo-aster") doormat (v.fact "kingfisher-23-leat-road-doormat")
 chalk (v.fact "mo-aster-chalk-box") notebook (v.fact "mo-aster-notebook") ruler (v.fact "liv-aster-pocket-ruler")
 shed (v.fact "leat-road-lifeguard-shed") way (v.one shed.id "street") zora (v.one shed.id "stewards")
 step (v.fact "leat-road-lifeguard-shed-practice-step") grip (v.fact "leat-road-lifeguard-shed-practice-step-grip-mat")
 hook (v.fact "leat-road-lifeguard-shed-towel-hook") loop (v.fact "leat-road-lifeguard-shed-towel-hook-loop")
 board "aster-morning-board" card "aster-morning-card" bag "aster-morning-bag" marker "aster-morning-marker" seat "aster-morning-seat")
(assert (= (get home.fields "access") "family"))
(assert (in liv.id (home.targets "residents")))
(assert (in mo.id (home.targets "residents")))
(assert (= (mo.one "parent") liv.id))
(assert (= (doormat.one "owner") home.id))
(assert (not (doormat.allowed? "shift" zora.id)))
(for [[item owner] [[chalk mo] [notebook mo] [ruler liv]]]
 (assert (= (item.one "owner") owner.id))
 (assert (item.allowed? "shift" owner.id)))
(assert (not (chalk.allowed? "take" liv.id)))
(assert (= (get shed.fields "access") "staff"))
(assert (= (get step.fields "access") "public"))
(assert (shed.allowed? "manage" zora.id))
(assert (= (grip.one "owner") shed.id))
(assert (grip.allowed? "shift" zora.id))
(assert (not (grip.allowed? "take" mo.id)))
(assert (= (v.initial-placement grip.id) #(step.id "shelf")))
(assert (= (loop.one "owner") shed.id))
(assert (in way.id (road.targets "joins")))

(defn plan-answer [w]
 (cond (in "picture-order" w.story) "Mo moves the picture cards in order: bag, shoes, then door. Liv waits for Mo to signal before they leave."
       (in "spoken-order" w.story) "Liv and Mo call the three steps to each other; Mo may ask for a repeat before they leave."
       (in "prepare-tonight" w.story) "Liv and Mo pack the bag together tonight, leaving the shoes and door check for morning."
       True "Liv and Mo have not chosen their morning plan."))
(defn mat-answer [w]
 (if (in "test-door" w.story) "The doormat stays clear for shoes and the opening door; their bag waits beside the path rather than on it." "They have not yet tested the doorway with the bag."))
(defn ownership-answer [w]
 (if (in "ask-chalk" w.story) "Mo owns the chalk box and chooses when Liv may use a piece; Liv's ruler remains Liv's." "Mo has not yet offered chalk for the plan."))
(setv story-type
 (connected-story "Before the Morning Door" road.id
  (+ "At " (get home.fields "address") ", Mo is ready to leave before the bag has been packed. Liv is looking for the shoes and calling the next instruction at the same time. Mo stands on the doormat with a chalk box and asks, ‘Are we late?’ Liv stops. ‘Not yet. I think I made it sound as if everything had to happen at once.’ They have another morning together tomorrow and want a way to tell what is done without blocking the door.")
  "Help Mo and Liv test a departure order they can both follow."
  {"picture-order" #("mo-moves-the-cards" "Mo moves the bag card, then the shoes card, and leaves the door card until both are ready. Liv sees the remaining card and waits for Mo's signal. The next morning starts with one thing at a time.")
   "spoken-order" #("a-call-and-a-reply" "Liv says ‘bag,’ and Mo answers ‘ready.’ They do the same for shoes, then stop at the door until both have answered. When Mo asks to hear a word again, Liv repeats it without adding another instruction.")
   "prepare-tonight" #("the-bag-is-ready-early" "The bag waits beside the path, packed before the busy morning. Mo closes the notebook with the two remaining steps marked. Liv has fewer things to call out, and Mo knows what still needs doing.")}
  #((Beat "ask-mo" "ask-about-morning" mo.id
     "‘First you said shoes, then bag, then shoes again,’ Mo tells Liv. ‘I didn't know which one you wanted.’ Liv kneels at the side of the path. ‘I was looking for two things and said both out loud. You weren't late; I was mixed up.’ Mo taps the chalk box. ‘Can we make the things go one at a time?’ Liv agrees to try and asks Mo which part should come first."
     "Mo wants one instruction at a time; Liv acknowledges that the mixed order sounded urgent." :pattern "ask ?thing about the morning")
    (Beat "ask-liv" "ask-about-departure" liv.id
     "Liv says the bag, shoes, and door check all matter, but not every task must happen in the morning. ‘The bag can be packed tonight if we know what belongs in it. The shoes need to go on after breakfast, and we check the door when we're both outside.’ Mo asks whether the bag can wait on the mat. Liv points to the opening door. ‘Let's try with an empty bag and find out.’"
     "Liv separates a task that can happen tonight from shoes and the final door check." :after #("ask-mo") :pattern "ask ?thing about departure")
    (Beat "test-door" "test-the-doorway" doormat.id
     "The doormat belongs to the home and stays on the floor for wiping shoes. Liv brings an empty practice bag to the front path while the visitor stays on Leat Road. When Mo sets the bag on the mat, the door catches its handle. They move it beside the path, clear of the swing. Mo opens and closes the door with Liv watching. ‘That place doesn't make the door stop,’ Mo says. They leave the doormat clear."
     "The bag blocks the opening door on the doormat but fits beside the path." :after #("ask-liv") :reveal #(#(bag road.id)) :pattern "test the doorway by ?thing")
    (Beat "ask-chalk" "ask-about-chalk" mo.id
     (+ "Mo's " (chalk.attribute "hue" "spring-morning") " chalk box belongs to Mo and came from the family's shelf. Liv asks to use one piece. Mo chooses a short one and gives it to her, then keeps the box. ‘You can use this one for our plan,’ Mo says. Liv draws a bag on a separate board, not on the doormat. She returns the piece to Mo when the drawing is done. The loan is for the plan, not permission to take the box.")
     "Mo lends one piece of chalk for the plan and keeps control of the box." :after #("test-door") :reveal #(#(chalk.id mo.id) #(board road.id)) :pattern "ask ?thing about the chalk")
    (Beat "make-pictures" "make-picture-order" mo.id
     "Mo draws a shoe beside Liv's bag and asks for a square to stand for the door. Liv offers her own ruler for making the square; Mo asks before taking it and returns it after one line. They put each drawing on a separate card. Mo can move the bag card first, the shoe card second, and the door card last. Liv asks whether the pictures make sense without her explaining them. Mo points to each task in that order."
     "Mo makes three movable picture cards and briefly uses Liv's ruler with permission." :after #("ask-chalk") :reveal #(#(card road.id) #(ruler.id liv.id)) :pattern "make picture cards with ?thing")
    (Beat "practice-pictures" "practice-with-cards" mo.id
     "Mo moves the bag card to the done side of the board. Liv starts to say ‘shoes’ before Mo has put it down, then stops herself. Mo finishes placing the card and points to the shoe. ‘Now shoes,’ Mo says. They pretend to put them on and move the second card. The door card stays where it is. Liv asks what will show her that Mo is ready to leave. Mo raises a hand after looking at the last card."
     "Mo controls the card movement and raises a hand when ready for the door check." :after #("make-pictures") :pattern "practice the cards with ?thing")
    (Beat "practice-words" "practice-call-and-reply" liv.id
     "Liv says ‘bag’ and waits. Mo answers ‘ready’ after setting the empty bag beside the path. Liv says ‘shoes’ and waits again. Mo asks her to repeat it; she repeats only that word. They reach the door check without either adding a second instruction over the first. ‘I like knowing when you've heard me,’ Liv says. Mo answers, ‘I like being able to ask again.’"
     "A call and reply lets Mo request a repeat before Liv gives the next step." :after #("make-pictures") :pattern "practice call and reply with ?thing")
    (Beat "check-notebook" "ask-about-notebook" mo.id
     (+ "Mo opens the " (notebook.attribute "hue" "spring-morning") " notebook they brought from home. It belongs to Mo; Liv asks before looking inside. Mo draws a small bag on a page and leaves room for two more marks. ‘If we pack the bag tonight, this can tell me what is left tomorrow,’ Mo says. Liv suggests a tick for done, but Mo prefers a line through the bag. They use Mo's mark because Mo will read it.")
     "Mo controls the notebook and chooses a line through the bag to mark it done." :after #("make-pictures") :reveal #(#(notebook.id mo.id)) :pattern "ask ?thing about the notebook")
    (Beat "visit-step" "ask-about-practice-step" zora.id
     (+ "Zora is outside the lifeguard shed at " (get shed.fields "address") ". The shed is for staff; Practice Step is public. Liv asks whether Mo can try waiting for a signal there. Zora agrees and points to the grip mat on its shelf. It belongs to the shed and stays there; she may shift it, but Mo cannot take it. Mo stands beside the step rather than on the mat while Zora checks that the path is clear.")
     "Zora permits a public practice at the step while the staff shed and grip mat stay in place." :after #("make-pictures") :reveal #(#(mo.id step.id) #(liv.id step.id) #(zora.id step.id)) :pattern "ask ?thing about the practice step")
    (Beat "test-signal" "test-ready-signal" mo.id
     "At Practice Step, Mo waits beside Liv. Liv names one task: ‘step.’ Mo raises a hand when ready and steps up, then down. A visitor passes; Mo lowers the hand and Liv waits. Once the path is clear, Mo raises it again. ‘The hand means I'm ready for the next thing,’ Mo explains, ‘not that I have already done it.’ Liv repeats the distinction so they can use it at their own door."
     "Mo's raised hand means ready for the next step; lowering it pauses the plan." :after #("visit-step") :pattern "test the ready signal with ?thing")
    (Beat "check-hook" "ask-about-towel-hook" zora.id
     "Zora points to the towel hook and its loop inside the staff shed. They belong to the shed and remain where workers expect them. Mo asks if the loop could hold a morning card. ‘Not this one,’ Zora says. ‘You can make your own card at home, and keep the shed's loop for towels.’ Liv agrees that their family plan should not take a place someone else needs for work."
     "The shed's towel loop stays for towels; the family makes its own cards." :after #("visit-step") :pattern "ask ?thing about the towel hook")
    (Beat "discuss-order" "discuss-morning-plan" liv.id
     "You review the tests: the bag sits beside the path, Mo can move picture cards, and the call-and-reply gives time to ask again. Liv asks which way Mo wants tomorrow to begin. Mo says they could use the pictures, call the steps together, or pack the bag tonight and mark it done. Liv agrees that any plan must leave the door clear and let either of them stop if something is missing. They choose one to set up now."
     "Mo and Liv can use picture cards, spoken turns, or an early bag preparation." :after #("make-pictures") :pattern "discuss the morning plan with ?thing")
    (Beat "picture-order" "set-picture-order" mo.id
     "At the side of the home path, Mo puts the three cards on the separate board in the order bag, shoes, door. Liv checks the empty bag is beside the path, not on the doormat. Mo practices moving each card only after the task is done and raises a hand before the door check. Liv waits for the signal. The chalk returns to Mo's box, and the board can be carried inside by Liv after the practice."
     "Mo controls a three-card order and signals before the door check." :after #("discuss-order" "practice-pictures") :group "morning-plan" :reveal #(#(board road.id) #(card board) #(chalk.id mo.id) #(bag road.id) #(mo.id road.id) #(liv.id road.id)) :pattern "set the picture order with ?thing")
    (Beat "spoken-order" "set-spoken-order" liv.id
     "Liv and Mo stand beside the clear doormat and call the three tasks in order. Liv says ‘bag’ and waits for Mo's ‘ready.’ Mo asks her to repeat ‘shoes,’ and she does without adding the door check. At the door they both say ‘ready’ before Liv checks it. Mo keeps the cards for another day. They have a spoken plan in which a repeat or a pause does not mean anyone is late."
     "Liv and Mo use a call and reply, including a repeat when Mo asks." :after #("discuss-order" "practice-words") :group "morning-plan" :reveal #(#(card mo.id) #(bag road.id) #(mo.id road.id) #(liv.id road.id)) :pattern "set the spoken order with ?thing")
    (Beat "prepare-tonight" "pack-the-bag-early" mo.id
     "Liv brings the real bag to the front path and Mo checks each thing against the notebook. They put the needed items inside and close it together. Mo draws a line through the bag on the page, leaving shoes and door unmarked for morning. Liv places the bag beside the path rather than on the doormat. Mo keeps the notebook and chalk box; Liv will carry the packed bag inside after they finish."
     "Mo and Liv pack the bag tonight and leave two marked tasks for morning." :after #("discuss-order" "check-notebook") :group "morning-plan" :reveal #(#(bag road.id) #(notebook.id mo.id) #(chalk.id mo.id) #(mo.id road.id) #(liv.id road.id)) :pattern "pack the bag early with ?thing"))
  :rooms [road.id home.id way.id shed.id step.id hook.id] :closed [home.id shed.id hook.id]
  :cast {liv.id road.id mo.id road.id zora.id way.id}
  :props {doormat.id road.id chalk.id road.id notebook.id None ruler.id road.id grip.id None loop.id None board None card None bag None marker None seat None}
  :local {board (Entity "feature" "the morning board" #("board") "A separate board holds Mo's task pictures.") card (Entity "item" "the task cards" #("cards") "Pictures show bag, shoes, and the door check.") bag (Entity "item" "the morning bag" #("bag") "The bag fits beside the path, clear of the door.") marker (Entity "feature" "the done mark" #("mark") "A line through a picture shows a task is done.") seat (Entity "feature" "the waiting seat" #("seat") "A place to wait while the path clears.")}
  :fixtures [doormat.id chalk.id notebook.id ruler.id grip.id loop.id card bag] :open-holders {board "on"}
  :aliases {liv.id #("liv") mo.id #("mo") zora.id #("zora") doormat.id #("doormat") chalk.id #("chalk box") notebook.id #("notebook") ruler.id #("ruler") grip.id #("grip mat") loop.id #("towel loop")}
  :answers {"what is the morning plan" plan-answer "what did the doorway test show" mat-answer "who owns the chalk" ownership-answer "where is the morning bag" (fn [w] (at-item w bag)) "where is the grip mat" (fn [w] (at-item w grip.id))}
  :village v))
(setv entry-room road.id anchor-facts #("kingfisher-23-leat-road" "kingfisher-23-leat-road-doormat" "liv-aster" "mo-aster" "mo-aster-chalk-box" "mo-aster-notebook" "liv-aster-pocket-ruler" "leat-road-lifeguard-shed" "leat-road-lifeguard-shed-practice-step-grip-mat" "leat-road-lifeguard-shed-towel-hook-loop" "zora-fay"))
(setv walkthroughs {"picture-order" #("Ask Mo Aster about the morning." "Ask Liv Aster about departure." "Test the doorway by 23 Leat Road doormat." "Ask Mo Aster about the chalk." "Make picture cards with Mo Aster." "Discuss the morning plan with Liv Aster." "Practice the cards with Mo Aster." "Set the picture order with Mo Aster.")
 "spoken-order" #("Ask Mo Aster about the morning." "Ask Liv Aster about departure." "Test the doorway by 23 Leat Road doormat." "Ask Mo Aster about the chalk." "Make picture cards with Mo Aster." "Discuss the morning plan with Liv Aster." "Practice call and reply with Liv Aster." "Set the spoken order with Liv Aster.")
 "prepare-tonight" #("Ask Mo Aster about the morning." "Ask Liv Aster about departure." "Test the doorway by 23 Leat Road doormat." "Ask Mo Aster about the chalk." "Make picture cards with Mo Aster." "Discuss the morning plan with Liv Aster." "Ask Mo Aster about the notebook." "Pack the bag early with Mo Aster.")})
(when (and (= __name__ "__main__") (in "--play" sys.argv)) (play-connected story-type))
