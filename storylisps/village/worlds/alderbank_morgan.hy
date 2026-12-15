"Morgan makes a clear welcome for a small public meeting."
(import sys)
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item play-connected])
(setv village (Village) morgan (village.fact "morgan-dill") ada (village.fact "ada-firth")
      nora (village.fact "nora-vale") board (village.fact "alderbank-notice-board")
      hall (village.fact "alderbank-hall") ida (village.fact "ida-vale") street (village.one board.id "street")
      plan "morgan-welcome-plan" sign "morgan-welcome-sign" card "morgan-welcome-card")
(assert (= (get morgan.fields "role") "carpenter"))
(assert (in ada.id (morgan.targets "neighbor")))
(assert (in nora.id (morgan.targets "neighbor")))
(assert (= (get board.fields "access") "public"))
(assert (= (get hall.fields "access") "booked"))
(assert (hall.allowed? "post-notice" ida.id))
(setv entry-room street.id anchor-facts #("morgan-dill" "ada-firth" "nora-vale" "alderbank-notice-board" "alderbank-hall" "ida-vale"))
(defn result [w]
 (cond (in "sign-finished" w.story) "Morgan's large welcome sign is posted at the board. Ada will greet arrivals from the covered end."
       (in "greet-finished" w.story) "Morgan will greet arrivals in person. Nora has the small card with the time and place."
       True "Morgan has not yet settled how to welcome the visitors."))
(defn priority [w] (if (in "heard-morgan" w.story) "Morgan wants visitors to find the meeting without thinking they must enter the booked hall early." "Morgan has not yet explained the welcome."))
(setv story-type
 (connected-story "Where the Welcome Begins" street.id
  "Morgan Dill is helping neighbors find a small meeting at Alderbank Hall. The hall is booked for later; people gathering now should wait outside. Ada thinks a large sign will help. Nora thinks a person at the board could answer questions. Morgan wants the welcome to be clear without blocking the door."
  "Find out what visitors need, try a welcome, and agree who will carry it through."
  {"sign-finished" #("welcome-sign" "The sign is ready and Ada will greet visitors.") "greet-finished" #("welcome-person" "Morgan will greet visitors with Nora's written reminder.")}
  #((Beat "heard-morgan" "ask-morgan" morgan.id
      "Morgan points to the hall door. ‘Our booking starts later. I don't want someone to see a sign and think they should go straight in.’ Ada asks where they can wait. ‘At the public notice board, if we leave the path clear,’ Morgan says. Nora offers a piece of paper for testing the words before anything is put up."
      "Morgan wants a clear welcome without sending people into the booked hall early." :pattern "ask ?thing about the welcome")
    (Beat "move-board" "go-board" morgan.id
      "Morgan leads the group to the public notice board. The hall itself is booked, so you stay outside. Ida is already there, checking its covered end. She says she can decide whether to post a notice for the hall; Morgan's group may draft words and ask her. Ada stands to one side to see the door and the path at the same time."
      "The group moved to the public board and will ask Ida before posting." :after #("heard-morgan") :reveal #(#(morgan.id board.id) #(ada.id board.id) #(nora.id board.id) #(ida.id board.id) #(plan board.id)) :pattern "walk to the board with ?thing")
    (Beat "hear-ada" "ask-ada" ada.id
      "Ada says she once walked past a meeting because a small note faced the wall. ‘A large sign could be seen from the lane. It needs to say where to wait, not just the hall name.’ Morgan asks whether she would stand by it. ‘Yes, if I can see anyone coming from both ways.’ Nora points to a place beside the covered end."
      "Ada wants a visible sign and can greet people beside the covered end." :after #("move-board") :pattern "ask ?thing what visitors might miss")
    (Beat "hear-nora" "ask-nora" nora.id
      "Nora says a person could answer questions that a short sign cannot. ‘Someone might need to know when the door opens, or whether they are in the right place.’ Ada asks what happens if Morgan has to step away. Nora offers a small card with the time and place, so another greeter can take over without guessing."
      "Nora suggests a greeter backed by a small written reminder." :after #("hear-ada") :pattern "ask ?thing about greeting people")
    (Beat "hear-ida" "ask-ida" ida.id
      "Ida checks the board's covered end. She can post a sign there if the wording and size leave the existing notice visible. ‘I will put it up myself,’ she says. Morgan agrees not to shift the event card or its clip. Ida offers to check the draft from a few steps away once the group has chosen the words."
      "Ida can post a suitable sign while keeping the existing notice visible." :after #("hear-nora") :pattern "ask ?thing about posting a sign")
    (Beat "test-words" "draft" plan
      "You write ‘MEETING LATER — WAIT BY THE BOARD’ on Nora's paper, with the time beneath. Morgan reads it as if arriving for the first time. ‘It says where to wait, and it doesn't invite me through the door.’ Ada asks for the time to be larger. Nora writes it again so it can be read without standing directly in front of the board."
      "The draft gives the time and tells visitors to wait by the board." :after #("hear-ida") :pattern "draft the welcome on ?thing")
    (Beat "test-place" "check-place" ada.id
      "Ada stands where Morgan suggested and waves to Nora coming from each direction. She can see both approaches without standing in front of the hall door. Morgan walks past with an imaginary bag and still has room. Ida points out the covered end of the board, where a sign could stay dry while leaving the existing notice uncovered."
      "The group found a greeting place that leaves the door and path clear." :after #("test-words") :pattern "check the greeting place with ?thing")
    (Beat "ask-role" "ask-role" morgan.id
      "Morgan says they work as a carpenter and are used to checking whether something fits a space. ‘A welcome needs to fit too. A sign that hides the old notice or a greeter in the doorway would make another problem.’ Ada likes the idea of checking the space before deciding. Morgan laughs. ‘I brought no tools. Today my feet and eyes will do.’"
      "Morgan applies their habit of checking a space to the welcome." :after #("test-place") :pattern "ask ?thing how they chose the place")
    (Beat "ask-early" "ask-early" ida.id
      "Ida explains that a booking gives the group a time for the hall, not permission to send people inside before it begins. The public board remains available outside. Ada asks whether the sign can go on the door instead. Ida prefers the covered board, where it will not interfere with the door or its use by someone else. The group agrees to ask Ida to post any sign."
      "Ida distinguishes the public board from the hall's later booking." :after #("test-place") :pattern "ask ?thing about the hall booking")
    (Beat "ask-shift" "ask-shift" nora.id
      "Nora asks Morgan how long they can stand at the board. Morgan can greet the first arrivals but may need to leave to bring a chair later. ‘Then the handoff matters,’ Nora says. She offers to take over when Morgan asks, rather than waiting until the place is empty. Ada says a posted sign would still need someone prepared to answer an unusual question."
      "Nora offered a named handoff if Morgan needs to leave." :after #("test-place") :pattern "ask ?thing about the greeting shift")
    (Beat "ask-approach" "ask-approach" ada.id
      "Ada walks the approach from the lane once more, imagining she has never seen the hall. She can see the board before the door, but a person standing directly in front of it would hide the writing. Morgan moves to one side and Ada tries again. She can see both Morgan and the draft paper. They keep that place for the eventual welcome."
      "Ada found a place where a greeter will not hide the board." :after #("test-place") :pattern "ask ?thing to try the approach")
    (Beat "ask-words" "ask-words" ida.id
      "Ida asks whether ‘wait by the board’ leaves room for people who need to sit. Nora suggests that a greeter can offer a nearby seat when asked, while the written words identify a place to find the group. Morgan adds ‘ask us if you need a place to sit’ to the spoken welcome. They do not promise a particular seat before checking it is available."
      "The spoken welcome can include a request for seating without promising an unchecked seat." :after #("test-place") :pattern "ask ?thing about the wording")
    (Beat "first-choice" "ask-choice" morgan.id
      "Morgan weighs the choices. ‘If we make the large sign, Ida can post it and Ada will be the greeter. If we make the small card, I can stay and greet, and Nora can take over if I need to leave.’ Ada says she is happy to greet, but only if she knows exactly what the sign says. Nora says the same about taking over from Morgan."
      "A sign gives Ada the greeting role; a small card supports Morgan and Nora." :after #("test-place") :pattern "ask ?thing how to prepare")
    (Beat "sign-chosen" "choose-sign" ada.id
      "You choose the large sign. Ada copies the time and waiting place in broad letters while Morgan holds the paper steady. Nora checks the words against the draft. Ida holds a clear space at the covered end, without shifting the existing event card. Ada reads the sign aloud so everyone agrees what she will tell an arrival."
      "Ada made the large sign and learned the exact welcome." :after #("first-choice") :group "welcome-method" :reveal #(#(sign board.id)) :pattern "prepare the sign with ?thing")
    (Beat "sign-reading" "read-sign" ada.id
      "Ada takes the sign a few steps away and reads it as if she has just arrived. She notices that the time is large but the word ‘later’ is hidden by her thumb. Morgan suggests holding the paper by a blank edge. Ada does, then reads the whole welcome without covering it. Nora listens for whether a visitor would know to wait outside. She does not have to add any missing direction."
      "Ada practiced reading the complete sign from a visitor's position." :after #("sign-chosen") :pattern "read the sign with ?thing")
    (Beat "sign-check" "check-sign" ida.id
      "Ida tests the sign's size against the clear area. Its lower corner overlaps the old notice. Morgan folds that blank corner back; the time and waiting place remain visible. Ida asks Ada to read it from the lane. Ada can, and the old notice can still be read. Ida accepts the folded sign for posting."
      "Ida checked the sign fits without covering the existing notice." :after #("sign-reading") :pattern "check the sign with ?thing")
    (Beat "sign-finished" "post-sign" ida.id
      "Ida posts the folded sign at the covered end. Ada takes the agreed place beside it and welcomes Nora as a practice visitor: ‘The meeting starts at the time on the sign; please wait here for the door.’ Nora can read the time and still pass the door. Morgan thanks Ada for taking the first greeting shift."
      "Ida posted the sign, and Ada practiced the welcome." :after #("sign-check") :reveal #(#(sign board.id)) :pattern "ask ?thing to post the sign")
    (Beat "greet-chosen" "choose-greeter" nora.id
      "You choose a person at the board. Nora writes the time and place on a small card and gives it to Morgan. Ada walks to the lane as a practice visitor. Morgan greets her without sending her through the door. Ada asks about the time, and Morgan checks the card instead of relying on memory."
      "Morgan practiced greeting with Nora's card." :after #("first-choice") :group "welcome-method" :reveal #(#(card morgan.id)) :pattern "prepare a greeter with ?thing")
    (Beat "greet-questions" "practice-question" morgan.id
      "Nora plays a visitor who arrives early and asks if the hall is already open. Morgan answers that the booking begins at the time on the card and points to the waiting place. Nora then asks where to stand with a large bag. Morgan moves aside and shows her a place that leaves the door clear. Ada says neither answer required the visitor to know who organized the meeting."
      "Morgan practiced answering an early arrival and keeping a clear path." :after #("greet-chosen") :pattern "practice a question with ?thing")
    (Beat "handoff" "practice-handoff" nora.id
      "Morgan asks Nora to take over for a moment and hands her the card. Nora reads the time and points to the same waiting place. Ada asks whether the door is open yet. ‘Not until the booking starts,’ Nora says. Morgan returns and accepts the card back. Both now know the handoff without leaving the place unattended."
      "Nora practiced taking over Morgan's greeting shift." :after #("greet-questions") :pattern "practice the handoff with ?thing")
    (Beat "greet-finished" "begin-greeting" morgan.id
      "The first visitor approaches. Morgan welcomes them, checks the time on the card, and indicates the place by the board. Nora stands nearby and keeps her own copy of the reminder. Ada sees that the path is still open. Morgan says, ‘I'm glad we tried it before anyone needed an answer.’"
      "Morgan greeted the first visitor; Nora has a reminder for the next shift." :after #("handoff") :reveal #(#(card nora.id)) :pattern "begin the welcome with ?thing"))
  :rooms [street.id board.id] :cast {morgan.id street.id ada.id street.id nora.id street.id ida.id board.id}
  :props {plan None sign None card None}
  :local {plan (Entity "feature" "the draft paper" #("paper" "draft") "Paper for testing the welcome.") sign (Entity "item" "the large sign" #("sign") "A clear sign for the covered end.") card (Entity "item" "the greeting card" #("card") "The meeting time and waiting place.")}
  :fixtures [plan sign card] :aliases {morgan.id #("morgan") ada.id #("ada") nora.id #("nora") ida.id #("ida")}
  :answers {"how will visitors be welcomed" result "what does morgan want" priority "where is the sign" (fn [w] (at-item w sign)) "where is the greeting card" (fn [w] (at-item w card))} :village village))
(setv walkthroughs {"sign-finished" #("ask morgan about the welcome" "walk to the board with morgan" "go to alderbank notice board" "ask ada what visitors might miss" "ask nora about greeting people" "ask ida about posting a sign" "draft the welcome on paper" "check the greeting place with ada" "ask morgan how to prepare" "prepare the sign with ada" "read the sign with ada" "check the sign with ida" "ask ida to post the sign")
 "greet-finished" #("ask morgan about the welcome" "walk to the board with morgan" "go to alderbank notice board" "ask ada what visitors might miss" "ask nora about greeting people" "ask ida about posting a sign" "draft the welcome on paper" "check the greeting place with ada" "ask morgan how to prepare" "prepare a greeter with nora" "practice a question with morgan" "practice the handoff with nora" "begin the welcome with morgan")})
(setv optional-walkthroughs {"sign-finished" #("ask morgan about the welcome" "walk to the board with morgan" "go to alderbank notice board" "ask ada what visitors might miss" "ask nora about greeting people" "ask ida about posting a sign" "draft the welcome on paper" "check the greeting place with ada" "ask morgan how they chose the place" "ask ida about the hall booking" "ask nora about the greeting shift" "ask ada to try the approach" "ask ida about the wording" "ask morgan how to prepare" "prepare the sign with ada" "read the sign with ada" "check the sign with ida" "ask ida to post the sign")})
(when (and (= __name__ "__main__") (in "--play" sys.argv)) (play-connected story-type))
