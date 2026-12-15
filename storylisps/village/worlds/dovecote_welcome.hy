"A Welcome in Two Places"
(import sys)
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story play-connected])

(setv village (Village)
      emmett (village.fact "emmett-reed") home (village.one emmett.id "home")
      hall (village.fact "dove-parish-hall") nell (village.one hall.id "stewards")
      tea (village.fact "dove-parish-hall-tea-nook") vestibule (village.fact "dove-parish-hall-side-vestibule")
      marker (village.fact "dove-parish-hall-tea-nook-location-marker") dove (village.one hall.id "street")
      spinney (village.one home.id "street"))
(assert (= 76 (get emmett.fields "age")))
(assert (in nell.id (emmett.targets "neighbor")))
(assert (= "public" (get hall.fields "access") (get tea.fields "access") (get vestibule.fields "access")))
(assert (= hall.id (tea.one "building") (vestibule.one "building") (marker.one "owner")))
(assert (= (get (village.initial-placement marker.id) 0) tea.id))
(assert (hall.allowed? "manage" nell.id))
(assert (in spinney.id (dove.targets "joins")))
(defn welcome-answer [w]
  (cond (in "finish-door" w.story) "Emmett welcomes at the side door; Nell is in the Tea Nook." (in "finish-seat" w.story) "Nell welcomes at the side door; Emmett is in the Tea Nook." (in "choose-door" w.story) "Emmett chose the side door and Nell chose the seat." (in "choose-seat" w.story) "Emmett chose the seat and Nell chose the side door." True "Emmett has not chosen where to begin."))
(defn visitor-answer [w]
  (cond (in "greet-first" w.story) "Emmett greeted the visitor and Nell offered the seated place." (in "sit-first" w.story) "Nell greeted the visitor and Emmett offered the seated place." True "The first visitor has not yet been welcomed."))
(defn switch-answer [w]
  (cond (in "ask-switch" w.story) "Nell and Emmett will ask and answer before changing places." True "They have not discussed changing places."))
(defn attention-answer [w]
  (cond (in "ask-attention" w.story) "Emmett says quiet company can be a welcome without demanding conversation." True "Emmett has not explained the seated welcome yet."))

(setv story-type
 (connected-story "A Welcome in Two Places" dove.id
 "Emmett Reed is helping welcome visitors to a reading at Dove Parish Hall. He wants people to find both a greeting at the door and company if they want to sit. Nell can help, but each person can begin in only one place. They have not decided who will stand where."
 "Test the two places and help Emmett choose how to begin."
 {"finish-door" #("finish-door" "Emmett greets at the door and Nell offers company at the seat.") "finish-seat" #("finish-seat" "Nell greets at the door and Emmett offers company at the seat.")}
 #(
  (Beat "ask-emmett" "ask-emmett" emmett.id
   "Emmett has offered to welcome the first visitor to a reading at the hall. ‘I can stand at the door and greet people, or sit with the first person who wants company,’ he says. ‘I can't be in both places at once, and I don't want anyone to think a seat means I have stopped welcoming them.’ He asks you to find Nell, who manages the hall, and see what help she can give before he chooses."
   "Emmett can greet at the door or sit with the first visitor, but cannot do both at once." :pattern "ask ?thing about welcoming")
  (Beat "ask-nell" "ask-nell" nell.id
   "Nell says the hall is public and both the side entrance and Tea Nook are in use. ‘I can cover one place while Emmett covers the other,’ she says. ‘The question is where he wants to begin. I can also check that a seated visitor can see me if they need anything.’ She offers to walk the two spaces with you. Neither of them has promised a visitor a particular kind of greeting yet."
   "Nell can cover whichever welcome place Emmett does not choose." :pattern "ask ?thing about the hall" :after #("ask-emmett"))
  (Beat "test-door" "test-door" vestibule.id
   "From the Side Vestibule, you can see people coming in without standing across the doorway. Nell opens the door and asks you to stand where Emmett might greet. You move to one side so the door can swing and a person can enter beside you. ‘I can hear a hello from here,’ Nell says from the path. You try speaking without raising your voice. The entrance is usable, but the Tea Nook cannot be seen around the corner from this place."
   "The side door works for a greeting but does not give a view of the Tea Nook." :pattern "test the view at ?thing" :after #("ask-nell"))
  (Beat "test-seat" "test-seat" tea.id
   "In the Tea Nook you sit in the spare chair while Nell stands near the doorway. You can see the cup table and hear a person come in, but not see their face until they turn the corner. Emmett tries the chair too. ‘I can give someone my attention here without making them stand in the entrance,’ he says. He asks Nell to make sure whoever greets outside knows they may bring a visitor to him, not just point toward the room."
   "The Tea Nook seat supports a conversation but does not show the side door." :pattern "try the seat at ?thing" :after #("test-door") :reveal #(#(emmett.id tea.id) #(nell.id tea.id)))
  (Beat "ask-name" "ask-name" emmett.id
   "You ask whether he will ask a new visitor for their name at the door. Emmett says he may offer his own first, then wait. ‘Some people like a name straight away. Others want to see the room before they give one.’ He practices saying, ‘I'm Emmett, and you're welcome to come in.’ You answer without giving your name. Emmett smiles and shows you the open door. The welcome still works, and you can introduce yourself later if you choose."
   "Emmett practiced offering his name without requiring a visitor to give theirs." :pattern "ask ?thing about names" :after #("ask-emmett"))
  (Beat "ask-path" "ask-path" nell.id
   "Nell walks the short path from the side door to the Tea Nook with you. At the turn she stops and looks back. ‘If a visitor wants company, I can walk with them rather than point around a corner they cannot see yet,’ she says. You try giving directions from the door and find that the table is hidden until the last turn. Nell agrees that a person should be free to walk alone too; she will offer her arm only if it is wanted."
   "Nell practiced offering to accompany a visitor around the hidden turn." :pattern "ask ?thing about the path" :after #("ask-nell"))
  (Beat "choose-door" "choose-door" emmett.id
   "You describe both views. Emmett chooses to begin at the side door. ‘I'll say hello and show each person where Nell is sitting. If somebody wants company at once, I'll ask Nell to make room beside her.’ Nell agrees to sit in the Tea Nook and look up whenever a visitor arrives. This early choice gives Emmett the first greeting, and Nell takes responsibility for the seated place."
   "Emmett chose the side door; Nell agreed to sit in the Tea Nook." :pattern "choose the door with ?thing" :after #("test-seat") :group "place" :reveal #(#(emmett.id vestibule.id) #(nell.id tea.id)))
  (Beat "choose-seat" "choose-seat" emmett.id
   "You describe both views. Emmett chooses to begin in the Tea Nook. ‘I'd rather sit beside the first person who wants company and give them time to settle,’ he says. Nell agrees to greet at the side door and bring anyone who asks for company to him. This early choice gives Emmett the seated conversation, while Nell takes responsibility for the first greeting at the entrance."
   "Emmett chose the Tea Nook seat; Nell agreed to greet at the side door." :pattern "choose the seat with ?thing" :after #("test-seat") :group "place" :reveal #(#(emmett.id tea.id) #(nell.id vestibule.id)))
  (Beat "greet-first" "greet-first" emmett.id
   "A visitor pauses at the door. Emmett says hello from the side of the entrance and asks whether they would like to find a seat or look around first. They want company, so he points to Nell and walks with them as far as the turn. Nell comes forward and offers the spare chair. Emmett returns to the door, leaving the entrance clear. The visitor got both a greeting and a person to sit with because the two people kept their distinct places in mind."
   "Emmett greeted the visitor and Nell offered the seated place." :pattern "greet the visitor with ?thing" :after #("choose-door"))
  (Beat "sit-first" "sit-first" emmett.id
   "Nell welcomes a visitor at the side door and asks if they want company. The visitor does. She brings them around the corner to Emmett, who makes room beside him and asks if they would like tea before talking. They sit without having to explain themselves from the doorway. Nell returns to the entrance for the next person. Emmett's seated place matters because he can give the first visitor his attention while the door remains covered."
   "Nell greeted the visitor and Emmett gave them a seated welcome." :pattern "sit with the visitor and ?thing" :after #("choose-seat"))
  (Beat "finish-door" "finish-door" emmett.id
   "After the visitor settles with Nell, Emmett tells you that standing at the entrance let him see the moment the visitor hesitated. ‘I could ask rather than guess why they stopped,’ he says. Nell calls from the Tea Nook that there is still room beside her. They agree to keep the same arrangement for the next arrival, and to ask each other before swapping places. Emmett's choice has become a plan both can rely on."
   "Emmett remains at the entrance while Nell keeps the seated welcome available." :pattern "keep the door plan with ?thing" :after #("greet-first") :group "ending")
  (Beat "finish-seat" "finish-seat" emmett.id
   "The visitor asks Emmett about the reading, and he shows them where the first page will begin. Nell stays where she can welcome another arrival. Emmett says he likes being able to listen without watching over the visitor's shoulder for the next person. They agree to keep this arrangement until one of them asks to change it. The visitor knows where to find company; the next arrival will still meet Nell at the entrance."
   "Emmett remains with the seated visitor while Nell covers the entrance." :pattern "keep the seat plan with ?thing" :after #("sit-first") :group "ending")
  (Beat "ask-voice" "ask-voice" emmett.id
   "You ask how Emmett wants to greet someone who looks unsure. ‘I'll say hello and offer a choice, not ask why they hesitated,’ he says. He practices with you: ‘Would you like a seat, or a look around first?’ You choose to look around. Emmett lets you walk past without following you into the room. Then you ask for a seat and he points to the Tea Nook. He says the second question mattered because you got to change your mind."
   "Emmett practiced offering a choice and accepting a visitor’s change of mind." :pattern "ask ?thing to practice a welcome" :after #("ask-emmett"))
  (Beat "ask-door" "ask-door" nell.id
   "Nell opens and closes the side door while you watch its path. A coat left beside the hinge would be brushed by the door, so she puts it on the hall's coat rack instead. She is the hall steward and returns the rack peg to its usual place. ‘A welcome is easier when nobody has to squeeze through our things,’ she says. You stand just outside the door's path and can still see a visitor coming along Dove Street."
   "Nell checked the door swing and kept the hall’s peg in its usual place." :pattern "ask ?thing about the door" :after #("ask-nell"))
  (Beat "ask-attention" "ask-attention" emmett.id
   "You ask what Emmett means by giving someone attention. ‘I can listen without asking them to perform a reason for being here,’ he says. ‘If they want quiet, I can sit quietly too.’ You practice a short silence, and he does not rush to fill it. Then he offers you a cup and waits for your answer. He says sitting with someone can be a welcome even when neither person has a story ready."
   "Emmett explained that sitting quietly can be a welcome without demanding conversation." :pattern "ask ?thing about listening" :after #("ask-emmett"))
  (Beat "ask-switch" "ask-switch" nell.id
   "You ask what happens if the person at the door needs a break. Nell says the other person must be told before anyone moves. ‘If we both go to the Tea Nook because we each thought the other was at the door, the next person meets an empty entrance.’ Emmett agrees to say ‘please take the door’ rather than leaving a place unannounced. They practice the words and wait for an answer. A change is allowed, but the handoff needs to be heard."
   "Nell and Emmett will ask and answer before swapping welcome places." :pattern "ask ?thing about changing places" :after #("ask-nell"))
  (Beat "ask-first" "ask-first" emmett.id
   "You ask whether the first visitor must sit with him. Emmett shakes his head. ‘A person can come for the reading and want a quiet seat alone. I can say where I am if they change their mind.’ He asks you to try refusing the offer. You say you would rather sit alone, and he answers, ‘Of course. I'll be in the Tea Nook if you want company later.’ You tell him that leaves the choice open without making another demand."
   "Emmett will accept a visitor’s wish to sit alone and leave the offer open." :pattern "ask ?thing about a visitor who wants quiet" :after #("test-seat"))
  (Beat "ask-cups" "ask-cups" nell.id
   "Nell checks that two cups can fit on the Tea Nook table without covering the place where a book will open. She moves the cups, not the location marker belonging to the hall. Emmett tries reaching one from the seat and leaves the other for a visitor. ‘If they don't want tea, the cup can stay empty,’ he says. Nell agrees and moves a chair far enough back that a person can sit without carrying the cup first."
   "Nell prepared a clear place for a book and two optional cups." :pattern "ask ?thing about the cups" :after #("test-seat")))
 :rooms [dove.id spinney.id hall.id tea.id vestibule.id]
 :cast {emmett.id dove.id nell.id hall.id}
 :props {marker.id None}
 :local {}
 :fixtures [marker.id]
 :aliases {emmett.id #("emmett") nell.id #("nell") tea.id #("tea nook") vestibule.id #("side vestibule" "vestibule")}
 :answers {"welcome" welcome-answer "visitor" visitor-answer "switch" switch-answer "attention" attention-answer}
 :village village))
(setv entry-room dove.id anchor-facts #("emmett-reed" "dovecote-31-church-spinney" "dove-parish-hall" "dove-parish-hall-tea-nook" "dove-parish-hall-side-vestibule" "dove-parish-hall-tea-nook-location-marker" "nell-reed")
 walkthroughs {"finish-door" #("ask emmett about welcoming" "go to dove parish hall" "ask nell about the hall" "go to side vestibule" "test the view at side vestibule" "go to dove parish hall" "go to tea nook" "try the seat at tea nook" "choose the door with emmett" "go to dove parish hall" "go to side vestibule" "greet the visitor with emmett" "keep the door plan with emmett") "finish-seat" #("ask emmett about welcoming" "go to dove parish hall" "ask nell about the hall" "go to side vestibule" "test the view at side vestibule" "go to dove parish hall" "go to tea nook" "try the seat at tea nook" "choose the seat with emmett" "sit with the visitor and emmett" "keep the seat plan with emmett")})
(setv optional-walkthroughs {"finish-seat" #("ask emmett about welcoming" "ask emmett to practice a welcome" "ask emmett about listening" "ask emmett about names" "go to dove parish hall" "ask nell about the hall" "ask nell about the door" "ask nell about changing places" "ask nell about the path" "go to side vestibule" "test the view at side vestibule" "go to dove parish hall" "go to tea nook" "try the seat at tea nook" "ask emmett about a visitor who wants quiet" "ask nell about the cups" "choose the seat with emmett" "sit with the visitor and emmett" "keep the seat plan with emmett")})
(when (and (= __name__ "__main__") (in "--play" sys.argv)) (play-connected story-type))
