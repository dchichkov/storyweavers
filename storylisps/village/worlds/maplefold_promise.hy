"A promised first turn at the shelter."
(import sys)
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item play-connected])
(setv village (Village) shelter (village.fact "elm-turn-shelter") bench (village.fact "elm-turn-shelter-corner-bench")
      route (village.fact "elm-turn-shelter-kit-route-card") lise (village.fact "lise-clay")
      rin (village.fact "rin-dan") tao (village.fact "tao-park") moss (village.fact "moss-dan")
      street (village.one shelter.id "street") page "promise-story-page" cue "promise-turn-cue" box "promise-card-box")
(assert (= (get shelter.fields "access") "public"))
(assert (= (get bench.fields "access") "public"))
(assert (shelter.allowed? "manage" lise.id))
(assert (= (route.one "owner") shelter.id))
(assert (route.allowed? "lend" lise.id))
(assert (not (route.allowed? "take" rin.id)))
(assert (in moss.id (rin.targets "parent")))
(setv entry-room street.id anchor-facts #("elm-turn-shelter" "elm-turn-shelter-corner-bench" "elm-turn-shelter-kit-route-card" "lise-clay" "rin-dan" "tao-park" "moss-dan"))
(defn result [w]
 (cond (in "first-finished" w.story) "Rin told the first part at the shelter, with Tao waiting for their cue. The story page stays on the bench."
       (in "later-finished" w.story) "Rin chose to tell the first part to Moss at home first. Tao keeps the cue for a later shared telling."
       True "Rin has not yet decided how to take the promised first turn."))
(defn promise-answer [w]
 (cond (in "heard-promise" w.story) "Tao promised Rin the first turn. Rin wants the promise kept but can choose whether to speak here or practice at home first."
       True "The group has not yet discussed Tao's promise."))
(setv story-type
 (connected-story "The First Part Is Yours" street.id
  "Outside Elm Turn Shelter, Tao has brought a picture story for a small gathering. He promised Rin the first turn to tell it, but now several people are arriving and Rin has gone quiet. Moss is with Rin; Lise offers the public shelter bench as a place to talk. Tao wants to start on time and is afraid the promise has made things harder."
  "Hear what Rin wants, repair the promise together, and make a first turn Rin can actually choose."
  {"first-finished" #("first-at-bench" "Rin took the first turn at the shelter.") "later-finished" #("first-at-home" "Rin chose a first telling at home before the group hears it.")}
  #((Beat "hear-worry" "ask-worry" tao.id
      "Tao holds the picture page against the wind. ‘I said Rin could tell the first part. Now the others are nearly here and I don't know whether they still want to.’ Rin looks down at the pavement. Moss says, ‘Let's ask without making Rin answer in front of everyone.’ Lise invites you to use the public corner bench inside the shelter, away from the arriving group."
      "Tao is unsure how to honor his promise without putting Rin on the spot." :pattern "ask ?thing about the story")
    (Beat "enter" "accept-invitation" lise.id
      "Lise leads the group to the shelter's public Corner Bench. She leaves the shelter route card on its hook; it belongs to the shelter and only she can lend or shift it. This story needs the players' own page, not the route card. Tao puts the page beside him. Moss sits with Rin, leaving a space where Rin can choose to sit or stand."
      "Lise offered a quieter public bench and kept the shelter route card in place." :after #("hear-worry") :reveal #(#(lise.id bench.id) #(tao.id bench.id) #(rin.id bench.id) #(moss.id bench.id) #(page bench.id) #(box bench.id)) :pattern "accept the invitation from ?thing")
    (Beat "heard-promise" "ask-promise" tao.id
      "Tao tells Rin, ‘Yesterday I said you could tell the first part, and I meant it. I should have asked where you wanted to tell it.’ Rin looks up. ‘I thought I had to do it right away because everyone was coming.’ Tao shakes his head. ‘I want to keep your turn. We can work out what that means with you.’"
      "Tao restated his promise and admitted he had not asked where Rin wanted to speak." :after #("enter") :pattern "ask ?thing about the promise")
    (Beat "hear-rin" "ask-rin" rin.id
      "Rin points at the first picture. ‘I know what happens. I don't know if I want everyone looking at me yet.’ Moss asks whether Rin would like to tell one person first. ‘Maybe. And I want Tao to wait until I say he can go on.’ Tao puts his hands in his lap. ‘I can wait for a sign.’"
      "Rin knows the story but wants a choice of audience and control over Tao's turn." :after #("heard-promise") :pattern "ask ?thing what would help")
    (Beat "hear-moss" "ask-moss" moss.id
      "Moss tells Tao that Rin practiced the beginning at home. ‘They stopped once to find a word, and I waited. The word came.’ Rin says, ‘It was the word for the little boat.’ Tao asks if he may supply a word if Rin pauses. Rin says no, unless they ask. Tao repeats that back so Rin can hear he understood."
      "Rin wants time to find a word and will ask if help is wanted." :after #("hear-rin") :pattern "ask ?thing about practicing")
    (Beat "test-cue" "make-cue" rin.id
      "You place a blank card on the bench. Rin draws a small hand on it. ‘When I turn this over, Tao can start his part.’ Tao asks what happens if Rin wants a pause instead. Rin puts a finger on the card without turning it. They practice: Rin touches the card, Tao waits; Rin turns it, Tao says one line. Moss moves the card back so Rin can try once more."
      "Rin made and tested a cue that separates a pause from giving Tao the next turn." :after #("hear-moss") :reveal #(#(cue bench.id)) :pattern "make a turn cue with ?thing")
    (Beat "test-page" "test-page" page
      "Tao opens the page to the first picture and moves his hand away from it. Rin points to the small boat and says, very quietly, ‘It went looking for a place to stop.’ Tao waits instead of filling the silence. Rin adds, ‘It found a tree with a seat under it.’ Moss smiles but does not repeat the words for them. Rin turns the cue, and Tao gives the next line."
      "Rin tried two lines and used the cue; Tao waited for it." :after #("test-cue") :pattern "try the first picture on ?thing")
    (Beat "hear-tao" "ask-tao" tao.id
      "Tao says he was worried that starting late would disappoint the people arriving. Lise offers to tell them the story will begin after a short wait, without saying why Rin needs it. ‘I can do that,’ Tao says, ‘but I also want Rin to decide who hears the first part.’ Rin thanks him for asking and looks at Moss."
      "Lise can tell the arriving group to wait without explaining Rin's private choice." :after #("test-page") :pattern "ask ?thing what he needs")
    (Beat "hear-choice" "ask-choice" rin.id
      "Rin considers the page. ‘I could tell it here if Moss sits beside me and the others wait until I turn the card. Or I could tell Moss at home first, then come back for the group.’ Tao says either way the first part remains Rin's; he will not begin it while they are away. Lise offers to hold the group or make a clear later time."
      "Rin can tell the first part at the bench or choose a first telling at home." :after #("hear-tao") :pattern "ask ?thing how to use the first turn")
    (Beat "check-time" "ask-time" lise.id
      "Lise checks with the people waiting outside. They can wait a few minutes for a telling at the bench, or come back after tea if Rin chooses to practice at home. She does not tell them what Rin said. Back at the bench she gives the two times plainly. Tao writes the later time on a blank corner so nobody has to remember it for everyone."
      "Lise confirmed two possible times without sharing Rin's private discussion." :after #("hear-choice") :pattern "ask ?thing about the waiting group")
    (Beat "ask-route" "ask-route" lise.id
      "Tao notices the shelter's route card on its hook and asks if he can use its back for the story time. Lise says the card belongs to the shelter and she is responsible for lending or shifting it. Its directions need to stay available to visitors. She offers a blank corner of the players' own paper instead. Tao writes the later time there and leaves the route card untouched."
      "Lise kept the shelter route card available and offered the group's own paper for the time." :after #("check-time") :pattern "ask ?thing about the route card")
    (Beat "ask-listener" "ask-listener" rin.id
      "Rin says Moss is a good first listener because Moss does not finish a sentence for them. Moss asks if sitting close is enough or whether Rin would prefer a hand to hold. Rin chooses a hand for the beginning and says they will let go when ready. Tao hears the answer and does not make a rule for anyone else: Rin can choose again next time."
      "Rin chose Moss as a close listener and a hand to hold at the start." :after #("hear-choice") :pattern "ask ?thing about a first listener")
    (Beat "ask-wait" "ask-wait" tao.id
      "Tao admits that silence makes him think he has forgotten to do something. Rin touches the cue without turning it, and Tao counts quietly to himself until Rin gives the sign. ‘The card tells me waiting is my job,’ he says. Moss points out that Rin can stop even without turning the card; no one has to keep talking until a picture is finished."
      "Tao practiced treating a pause as a reason to wait, not as a prompt to speak." :after #("test-page") :pattern "ask ?thing about waiting")
    (Beat "ask-later" "ask-later" moss.id
      "Moss asks what the group should hear if Rin chooses home. Tao offers to tell a different story in the meantime. Rin says that is fine as long as it is not the one with the little boat. Lise offers the later time without asking Rin to explain the choice to the whole group. They agree that a different story can begin while this first turn remains Rin's."
      "Tao may tell a different story while preserving Rin's first turn in the boat story." :after #("check-time") :pattern "ask ?thing about the later time")
    (Beat "ask-place" "ask-place" lise.id
      "Lise checks the space around the bench. One listener can sit beside Rin, and others can stand where the shelter entrance stays clear. She asks Rin if the group should sit closer. Rin chooses a little distance for now, with the option to invite someone nearer. Lise agrees to tell the listeners where to wait rather than having Rin manage the whole group."
      "Lise will keep the entrance clear and give Rin control over listener distance." :after #("check-time") :pattern "ask ?thing about the bench space")
    (Beat "bench-plan" "choose-bench" rin.id
      "Rin chooses to tell the first part at the bench. Moss sits beside them. Tao puts the page where Rin can turn it and sets the cue within reach. Lise tells the waiting group that the story is ready to begin and asks them to leave a clear place by the bench. Rin checks that Tao can see the card before the first listener sits down."
      "Rin chose the bench, Moss sits beside them, and Tao can see the cue." :after #("check-time") :group "first-turn" :pattern "choose the bench with ?thing")
    (Beat "first-finished" "tell-bench" page
      "Rin points to the boat and tells the first part. They pause at the tree, touch the cue, and find the next word while Tao waits. When they finish, they turn the card. Tao begins his part only then. A listener asks Rin who chose the tree. ‘I did,’ Rin says. The page stays on the bench so the next listener can see both pictures."
      "Rin told the first part at the bench and gave Tao the cue to continue." :after #("bench-plan") :reveal #(#(cue tao.id) #(page bench.id)) :pattern "tell the first part from ?thing")
    (Beat "home-plan" "choose-home" rin.id
      "Rin chooses to tell Moss the first part at home before returning. Tao folds a spare copy of the first picture into Rin's bag and keeps the shared page at the shelter. Lise gives the waiting group the later time. Tao takes the cue but promises not to turn it or begin Rin's part while they are away. Rin asks him to keep the seat beside the bench clear."
      "Rin chose a first telling at home; Tao will wait with the cue and shared page." :after #("check-time") :group "first-turn" :reveal #(#(cue tao.id)) :pattern "choose home with ?thing")
    (Beat "later-finished" "leave-home" rin.id
      "Rin and Moss leave for home with the spare picture. At the corner Rin stops and tells Moss the opening line, then chooses to save the rest for their own room. Tao puts the cue face down beside the shared page and tells the waiting group the later time. He has kept the first part for Rin, and Rin has chosen the first listener."
      "Rin chose Moss as the first listener and left the group telling for later." :after #("home-plan") :reveal #(#(rin.id street.id) #(moss.id street.id) #(cue box)) :pattern "leave for home with ?thing"))
  :rooms [street.id shelter.id bench.id] :cast {lise.id street.id tao.id street.id rin.id street.id moss.id street.id}
  :props {page None cue None box None}
  :local {page (Entity "item" "the picture page" #("page" "picture") "Two pictures for a story about a small boat.") cue (Entity "item" "the turn cue" #("cue" "card") "A card Rin can touch or turn to guide the next turn.") box (Entity "feature" "the story card box" #("box") "A safe place for a card while the players are away.")}
  :fixtures [page cue box] :open-holders {box "in"} :aliases {lise.id #("lise") tao.id #("tao") rin.id #("rin") moss.id #("moss")}
  :answers {"how was the first turn kept" result "what was promised" promise-answer "where is the turn cue" (fn [w] (at-item w cue)) "where is the picture page" (fn [w] (at-item w page))} :village village))
(setv walkthroughs {"first-finished" #("ask tao about the story" "accept the invitation from lise" "go to elm turn shelter" "go to corner bench" "ask tao about the promise" "ask rin what would help" "ask moss about practicing" "make a turn cue with rin" "try the first picture on page" "ask tao what he needs" "ask rin how to use the first turn" "ask lise about the waiting group" "choose the bench with rin" "tell the first part from page")
 "later-finished" #("ask tao about the story" "accept the invitation from lise" "go to elm turn shelter" "go to corner bench" "ask tao about the promise" "ask rin what would help" "ask moss about practicing" "make a turn cue with rin" "try the first picture on page" "ask tao what he needs" "ask rin how to use the first turn" "ask lise about the waiting group" "choose home with rin" "leave for home with rin")})
(setv optional-walkthroughs {"first-finished" #("ask tao about the story" "accept the invitation from lise" "go to elm turn shelter" "go to corner bench" "ask tao about the promise" "ask rin what would help" "ask moss about practicing" "make a turn cue with rin" "try the first picture on page" "ask tao about waiting" "ask tao what he needs" "ask rin how to use the first turn" "ask rin about a first listener" "ask lise about the waiting group" "ask lise about the route card" "ask moss about the later time" "ask lise about the bench space" "choose the bench with rin" "tell the first part from page")})
(when (and (= __name__ "__main__") (in "--play" sys.argv)) (play-connected story-type))
