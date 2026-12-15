"A welcome on Low Meadow for people arriving at different times."
(import sys)
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [at-item connected-story play-connected])
(setv v (Village) meadow (v.fact "low-meadow") hall (v.fact "meadow-board-room")
 farah (v.one hall.id "stewards") tariq (v.fact "tariq-bakr") blythe (v.fact "blythe-pope")
 rail (v.fact "meadow-board-room-queue-rail") clip (v.fact "meadow-board-room-queue-rail-spring-clip")
 table (v.fact "meadow-board-room-vote-table") marker (v.fact "meadow-board-room-vote-table-place-marker")
 bay (v.fact "meadow-board-room-stacking-bay") bay-marker (v.fact "meadow-board-room-stacking-bay-location-marker")
 lamp (v.fact "meadow-board-room-front-lamp") ring (v.fact "meadow-board-room-front-lamp-shade-ring")
 slate (v.fact "meadow-board-room-kit-booking-slate")
 board "meadow-arrival-board" card "meadow-arrival-card" seat "meadow-arrival-seat" cue "meadow-arrival-cue" strip "meadow-arrival-strip")
(assert (= (hall.one "street") meadow.id))
(assert (= (get hall.fields "access") "public"))
(assert (hall.allowed? "manage" farah.id))
(assert (= (tariq.one "parent") farah.id))
(for [room [rail table bay lamp]] (assert (= (room.one "building") hall.id)))
(for [item [clip marker bay-marker ring slate]] (assert (= (item.one "owner") hall.id))
 (assert (item.allowed? "shift" farah.id)) (assert (not (item.allowed? "take" tariq.id))))
(assert (= (v.initial-placement slate.id) #(hall.id "hook")))

(defn welcome-answer [w]
 (cond (in "one-welcome" w.story) "Farah gives one welcome after the agreed waiting time; Tariq greets anyone arriving later."
       (in "repeat-welcome" w.story) "Tariq gives a short welcome to each arrival at the rail while Farah begins inside."
       (in "bring-welcome" w.story) "Blythe receives the first welcome on Low Meadow, and Tariq carries the same words to the hall for later arrivals."
       True "The group has not yet chosen how to welcome people arriving at different times."))
(defn wait-answer [w]
 (if (in "compare-arrivals" w.story) "Blythe expects to arrive after the first visitors. Waiting for everyone gives one shared beginning but delays those already there." "The arrival times have not yet been compared."))
(defn place-answer [w]
 (if (in "test-passage" w.story) "The route from Low Meadow through the hall door and past Queue Rail stays clear; a waiting person can stand at the side." "The entrance route has not yet been tested."))
(setv story-type
 (connected-story "When Low Meadow Arrives" meadow.id
  (+ "Farah is getting the public hall at " (get hall.fields "address") " ready for a small neighborhood gathering. The first visitors are expected soon, but Blythe has said she will arrive later. Tariq wants everyone to hear the same welcome. Farah worries that people who arrive first will wait without knowing when anything begins. On " meadow.name ", the two look at the open door and try to make a plan that gives both groups a real beginning.")
  "Help Farah, Tariq, and Blythe compare the arrival times and choose how to welcome everyone."
  {"one-welcome" #("one-beginning-with-a-wait" "The first visitors hear the agreed waiting time and find a place to sit. When Blythe arrives, Farah gives the welcome once to the whole group. Tariq stays by the door for anyone who comes later.")
   "repeat-welcome" #("a-welcome-for-each-arrival" "Farah begins inside while Tariq greets the next visitor at the rail. He gives the same short words without asking the group to start over, then points to a seat near the door.")
   "bring-welcome" #("a-welcome-on-the-street" "Blythe hears the welcome on Low Meadow before she reaches the door. Tariq carries the same words inside on the card and is ready to give them to the next visitor.")}
  #((Beat "ask-farah" "ask-about-gathering" farah.id
     "‘I want the first people to know they haven't come too early,’ Farah says. ‘And I don't want Blythe to arrive after the only welcome is over.’ Tariq suggests waiting until everyone is there. Farah asks how the first visitors will know how long that is. ‘We can tell them a time,’ he says, ‘or I can welcome people as they come.’ Farah agrees both deserve a fair try."
     "Farah wants early and later arrivals to receive a welcome; Tariq offers to help." :pattern "ask ?thing about the gathering")
    (Beat "check-booking" "ask-about-booking" farah.id
     (+ "The " (slate.attribute "hue" "spring-morning") " booking slate hangs on the hall hook. Farah manages the room and checks that the group has the space for its planned gathering. The slate belongs to the hall and stays on its hook. ‘We have time to welcome people,’ she says, ‘but another booking follows ours. A long wait at the start would take time from the gathering itself.’ Tariq writes the end time on a separate card.")
     "Farah checks the hall booking; waiting too long would shorten the gathering before the next group." :after #("ask-farah") :reveal #(#(card meadow.id)) :pattern "ask ?thing about the booking")
    (Beat "ask-blythe" "ask-about-arrival" blythe.id
     "Blythe says she expects to arrive after the first visitors because she has an earlier errand. ‘Please don't make everyone wait for me without telling them why,’ she says. Tariq offers to repeat the welcome when she arrives. Blythe likes that he asked. ‘I would also be glad to hear it on the way in. I just don't want to guess whether I missed something important.’ Farah agrees to tell her what plan they choose."
     "Blythe expects to be later and wants to know what she may have missed without imposing an unexplained wait." :after #("check-booking") :pattern "ask ?thing about arrival")
    (Beat "compare-arrivals" "compare-arrival-times" tariq.id
     "Tariq places one paper mark for the first visitors and another for Blythe's expected arrival. There is a gap between them. If the group waits, everyone can hear one welcome, but the first visitors use some gathering time waiting. If Farah begins earlier, someone needs to welcome Blythe separately. Tariq leaves room after both marks for people who arrive later than expected. ‘The plan can't depend on the street being a clock,’ he says."
     "The group weighs one shared welcome after a wait against a separate welcome for later arrivals." :after #("ask-blythe") :reveal #(#(board meadow.id)) :pattern "compare the arrival times with ?thing")
    (Beat "test-passage" "test-the-entrance" clip.id
     (+ "The " (clip.attribute "base" "spring-morning") " spring clip belongs to the hall and stays on its shelf at Queue Rail. Farah can shift it, but Tariq cannot take it. You walk from Low Meadow through the open door while Tariq stands beside the rail as a waiting visitor. There is room when he stays to the side. When he moves into the middle, you stop. He steps back and says, ‘A welcome can't be a gate that people have to ask us to open.’")
     "The side of Queue Rail gives a waiting place while the route through the door stays clear." :after #("compare-arrivals") :pattern "test the entrance by ?thing")
    (Beat "check-table" "check-welcome-table" marker.id
     "The vote table's place marker is on its shelf and belongs to the hall. Farah leaves it there for future meetings. She places a separate welcome card at the side of the table, where a visitor can see it without standing across the entrance. Tariq reads the first line from the doorway. He can make out the words, but the lower line is hidden by a folded sheet. Farah removes the sheet and checks again."
     "A separate welcome card can be read at the table without moving the hall's marker." :after #("test-passage") :reveal #(#(card table.id)) :pattern "check the table by ?thing")
    (Beat "check-seat" "check-the-seats" bay-marker.id
     "At Stacking Bay, Farah shows you the location marker and the chairs reserved for this booking. She leaves the marker on its shelf. Tariq carries one chair to the side of the hall door and sits while you try the entrance. His feet stay clear of the route. ‘Someone who waits should be able to sit without being treated as if they have left the line,’ he says. Farah agrees to tell early visitors where they can sit and still hear the welcome."
     "A chair at the side lets an early visitor wait without blocking the entrance." :after #("test-passage") :reveal #(#(seat hall.id)) :pattern "check the seats by ?thing")
    (Beat "check-light" "check-front-light" ring.id
     (+ "The front lamp's " (ring.attribute "base" "spring-morning") " shade ring belongs to the hall and stays on its shelf. Farah asks you to read the welcome card from the side of the door. The first line is clear, but the folded card casts a shadow over the second. Tariq lays it flatter and you can read both. Nobody needs to move the lamp or ring. Farah says the written version should remain useful even when she is speaking to someone else.")
     "The card is readable from the side when laid flat; the hall's lamp and shade ring remain in place." :after #("test-passage") :pattern "check the front light by ?thing")
    (Beat "write-welcome" "write-short-welcome" tariq.id
     "Tariq and Farah choose the same three points for each visitor: where to leave a coat, where to sit, and who can answer a question. Tariq wants to add the entire afternoon plan. Blythe asks him to leave room for a visitor to ask what they need first. He crosses out the extra lines on their separate card. Farah reads the short version aloud, and Tariq can repeat it without rushing."
     "The shared welcome gives three practical points and leaves time for questions." :after #("check-table") :reveal #(#(cue hall.id)) :pattern "write a short welcome with ?thing")
    (Beat "test-one-wait" "test-a-wait" farah.id
     "Farah tells you an exact waiting time as if you were the first visitor. Tariq offers the side chair and says where the welcome will happen. You ask whether you can get a drink and still hear it; Farah says yes and points to the doorway. They compare the waiting time with the next booking on the slate. The pause fits today, but it does reduce the time available for the gathering. They write the cost on the card rather than calling the wait free."
     "One shared welcome can fit after a stated wait, at the cost of some gathering time." :after #("write-welcome" "check-seat") :pattern "test a wait with ?thing")
    (Beat "test-repeat" "practice-a-repeat" tariq.id
     "Tariq greets you as a later arrival at the side of the rail: where to leave a coat, where to sit, and who can answer a question. You ask whether the group has started. ‘Yes,’ he says, ‘and I can show you a seat without interrupting them.’ Farah pretends to speak inside while Tariq gives the welcome softly. The two voices do not cover each other when he stays at the side."
     "Tariq can repeat the short welcome to a later arrival while Farah begins inside." :after #("write-welcome") :pattern "practice a repeat with ?thing")
    (Beat "test-street" "practice-street-welcome" blythe.id
     "Blythe stands on Low Meadow where she can see the hall door but is clear of people passing. Tariq gives her the three points from the card. She asks which person can answer a question; he points to Farah inside and says her name. A passerby approaches, so both step aside and pause until the path is clear. Blythe says she likes hearing the welcome before entering, as long as Tariq can still return to the door for someone else."
     "Tariq practices the welcome with Blythe on the street, pausing for passersby." :after #("write-welcome") :reveal #(#(strip meadow.id)) :pattern "practice the street welcome with ?thing")
    (Beat "choose-welcome" "discuss-arrival-plan" farah.id
     "Farah looks at the two arrival marks and the short welcome. ‘We can wait until the agreed time and say it once, begin earlier while Tariq repeats it, or greet Blythe on the street and bring the words back inside,’ she says. Blythe reminds them that a stated wait is different from leaving people wondering. Tariq says a repeated welcome needs him to stay available. They choose a plan knowing what time and attention each one costs."
     "The group can wait for one welcome, repeat it at the rail, or give Blythe the first welcome on the street." :after #("write-welcome") :pattern "discuss the arrival plan with ?thing")
    (Beat "one-welcome" "begin-after-the-wait" farah.id
     "Farah tells the first visitors exactly when the welcome will begin and offers the side chair. Tariq remains at the entrance. When Blythe arrives, Farah gives the three points once to everyone, leaving time for a question. The stated wait uses part of the booking, so Farah shortens the first activity rather than run into the next group's time. Tariq stays ready to welcome anyone who arrives after the shared beginning."
     "Farah waits until the agreed time and gives one shared welcome; the first activity is shortened." :after #("choose-welcome" "test-one-wait") :group "welcome-plan" :reveal #(#(farah.id table.id) #(tariq.id rail.id) #(blythe.id hall.id) #(card table.id)) :pattern "begin after the wait with ?thing")
    (Beat "repeat-welcome" "begin-with-repeats" tariq.id
     "Farah begins the gathering at the earlier time. Tariq stays beside Queue Rail, leaving the doorway clear, and gives Blythe the same three points when she arrives. He answers her question about the coat place and shows her the side seat without interrupting Farah. The separate card remains at the table for reference. Tariq gives his attention to arrivals instead of joining the opening activity."
     "Tariq repeats the short welcome for later arrivals while Farah begins inside." :after #("choose-welcome" "test-repeat") :group "welcome-plan" :reveal #(#(farah.id table.id) #(tariq.id rail.id) #(blythe.id hall.id) #(card table.id)) :pattern "begin with repeats with ?thing")
    (Beat "bring-welcome" "welcome-on-meadow" blythe.id
     "Tariq meets Blythe on Low Meadow and gives her the three welcome points from the card. They step aside for a passerby. Blythe asks where to sit, and Tariq points to the side chair before walking with her to the hall. He returns with the card to greet anyone else, while Farah begins inside. This choice gives Blythe the words before she enters but requires Tariq to make the extra trip."
     "Tariq welcomes Blythe on Low Meadow and brings the card back to the hall." :after #("choose-welcome" "test-street") :group "welcome-plan" :reveal #(#(tariq.id hall.id) #(blythe.id hall.id) #(farah.id table.id) #(card hall.id)) :pattern "welcome blythe on meadow with ?thing"))
  :rooms [meadow.id hall.id rail.id table.id bay.id lamp.id] :cast {farah.id hall.id tariq.id meadow.id blythe.id meadow.id}
  :props {clip.id None marker.id None bay-marker.id None ring.id None slate.id None board None card None seat None cue None strip None}
  :local {board (Entity "feature" "the arrival time board" #("board") "Two marks show that the visitors may arrive at different times.") card (Entity "item" "the welcome card" #("card") "The card gives three short points and leaves time for questions.") seat (Entity "feature" "the side chair" #("chair") "A waiting place that leaves the entrance clear.") cue (Entity "feature" "the three welcome points" #("points") "Coat, seat, and who can answer a question.") strip (Entity "item" "the street welcome strip" #("strip") "The same short welcome can be carried outside.")}
  :fixtures [clip.id marker.id bay-marker.id ring.id slate.id card strip] :open-holders {board "on"}
  :aliases {farah.id #("farah") tariq.id #("tariq") blythe.id #("blythe") clip.id #("spring clip") marker.id #("table marker") bay-marker.id #("bay marker") ring.id #("shade ring") slate.id #("booking slate")}
  :answers {"how are visitors welcomed" welcome-answer "what are the arrival tradeoffs" wait-answer "what must stay clear" place-answer "where is the welcome card" (fn [w] (at-item w card)) "where is the booking slate" (fn [w] (at-item w slate.id))}
  :village v))
(setv entry-room meadow.id anchor-facts #("low-meadow" "meadow-board-room" "farah-bakr" "tariq-bakr" "blythe-pope" "meadow-board-room-queue-rail-spring-clip" "meadow-board-room-vote-table-place-marker" "meadow-board-room-stacking-bay-location-marker" "meadow-board-room-front-lamp-shade-ring" "meadow-board-room-kit-booking-slate"))
(setv walkthroughs {"one-welcome" #("Go to Meadow Board Room." "Ask Farah Bakr about the gathering." "Ask Farah Bakr about the booking." "Go to Low Meadow." "Ask Blythe Pope about arrival." "Compare the arrival times with Tariq Bakr." "Go to Meadow Board Room." "Go to Queue Rail." "Test the entrance by Queue Rail spring clip." "Go to Meadow Board Room." "Go to Vote Table." "Check the table by Vote Table place marker." "Go to Meadow Board Room." "Go to Low Meadow." "Write a short welcome with Tariq Bakr." "Go to Meadow Board Room." "Discuss the arrival plan with Farah Bakr." "Go to Stacking Bay." "Check the seats by Stacking Bay location marker." "Go to Meadow Board Room." "Test a wait with Farah Bakr." "Begin after the wait with Farah Bakr.")
 "repeat-welcome" #("Go to Meadow Board Room." "Ask Farah Bakr about the gathering." "Ask Farah Bakr about the booking." "Go to Low Meadow." "Ask Blythe Pope about arrival." "Compare the arrival times with Tariq Bakr." "Go to Meadow Board Room." "Go to Queue Rail." "Test the entrance by Queue Rail spring clip." "Go to Meadow Board Room." "Go to Vote Table." "Check the table by Vote Table place marker." "Go to Meadow Board Room." "Go to Low Meadow." "Write a short welcome with Tariq Bakr." "Go to Meadow Board Room." "Discuss the arrival plan with Farah Bakr." "Go to Low Meadow." "Practice a repeat with Tariq Bakr." "Begin with repeats with Tariq Bakr.")
 "bring-welcome" #("Go to Meadow Board Room." "Ask Farah Bakr about the gathering." "Ask Farah Bakr about the booking." "Go to Low Meadow." "Ask Blythe Pope about arrival." "Compare the arrival times with Tariq Bakr." "Go to Meadow Board Room." "Go to Queue Rail." "Test the entrance by Queue Rail spring clip." "Go to Meadow Board Room." "Go to Vote Table." "Check the table by Vote Table place marker." "Go to Meadow Board Room." "Go to Low Meadow." "Write a short welcome with Tariq Bakr." "Go to Meadow Board Room." "Discuss the arrival plan with Farah Bakr." "Go to Low Meadow." "Practice the street welcome with Blythe Pope." "Welcome blythe on meadow with Blythe Pope.")})
(when (and (= __name__ "__main__") (in "--play" sys.argv)) (play-connected story-type))
