"Three Beads for Three Turns"
(import sys)
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story play-connected])

(setv village (Village)
      beads (village.fact "jo-reed-tally-beads") jo (village.one beads.id "owner")
      home (village.one beads.id "kept-at") ivo (village.fact "ivo-daw") em (village.fact "em-daw")
      dove (village.one home.id "street") spinney (village.fact "church-spinney"))
(assert (= 3 (get beads.fields "count")))
(assert (= "count" (get beads.fields "use")))
(assert (= (village.initial-placement beads.id) #(home.id "hook")))
(assert (beads.allowed? "lend" jo.id))
(assert (not (beads.allowed? "take" ivo.id)))
(assert (= em.id (ivo.one "parent")))
(assert (in spinney.id (dove.targets "joins")))
(defn beads-answer [w]
  (cond (in "finish-story" w.story) "Jo has all three beads back after Ivo counted the story." (in "finish-game" w.story) "Jo has all three beads after counting the game." (in "choose-story" w.story) "Ivo has all three beads on loan for the story." (in "choose-game" w.story) "Jo kept the three beads for the game." True "Jo has the three beads."))
(defn story-answer [w]
  (cond (in "finish-story" w.story) "Ivo used one bead after each story part and remembered the water." (in "finish-game" w.story) "Ivo turned each finished picture over and remembered the water." (in "test-order" w.story) "Ivo skipped the water picture on the first try." True "Ivo has not tried the pictures yet."))
(defn count-answer [w]
  (cond (in "ask-turn" w.story) "Jo counts a turn only when it is complete." True "Jo has not explained what counts as a turn."))
(defn loan-answer [w]
  (cond (in "ask-return" w.story) "Ivo will return all three beads to Jo to count after the loan." True "Jo has not yet explained the return."))

(setv story-type
 (connected-story "Three Beads for Three Turns" dove.id
 "On Dove Street, Jo has brought their three tally beads to a small table. Ivo has three pictures for a story and keeps losing his place. Jo also wants to count the three turns of a game. There is one set of beads, and Jo will lend it for one agreed use."
 "Try the story, then choose which activity gets the three beads."
 {"finish-story" #("finish-story" "Ivo uses the beads for the story, and Jo counts the game aloud.") "finish-game" #("finish-game" "Jo uses the beads for the game, and Ivo turns his pictures over.")}
 #(
  (Beat "heard-jo" "heard-jo" jo.id
   "Jo holds three beads in one hand. ‘These are mine. I use them to count the three turns of a game, but Ivo wants to use them to tell a story in three parts.’ Ivo has made a drawing for each part and does not want to lose his place. Jo is willing to lend the beads for one activity today, but wants them back afterward. You ask what each activity needs before touching the beads."
   "Jo owns three tally beads and offers one agreed use before taking them home." :pattern "ask ?thing about the beads")
  (Beat "heard-ivo" "heard-ivo" ivo.id
   "Ivo puts his three drawings beside Jo's hand. ‘When I get to the end, I can't remember whether I showed the first picture or only thought about it,’ he says. ‘I could move one bead each time I finish a picture.’ Jo says the same beads can count turns in their game, but then Ivo must use another way to keep his place. Ivo asks if he can choose after trying the three pictures without moving the beads."
   "Ivo wants a way to keep his place in three pictures; Jo also needs a turn count." :pattern "ask ?thing about the pictures" :after #("heard-jo"))
  (Beat "test-order" "test-order" ivo.id
   "Ivo tries telling the story from the pictures without any counter. The bird leaves a tree, finds water, and comes back. He puts the middle picture down before he tells you what happened there, then reaches for the last one. ‘I skipped the water,’ he says. You put the middle picture back without filling the story in for him. He tells that part and finishes. The test shows that his difficulty is knowing which picture is done, not remembering the words."
   "Ivo skipped the water picture and found that he needs to mark completed pictures." :pattern "try the picture order with ?thing" :after #("heard-ivo"))
  (Beat "test-one" "test-one" ivo.id
   "You ask Ivo to try one picture with no bead and no mark. He tells you about the bird leaving the tree, then stops. You ask him which picture is waiting. He points to the tree again, then notices that he has already said it. ‘I need to see the difference between done and waiting,’ he says. Jo agrees that remembering the story and remembering the place are separate jobs. The test does not use up a bead or change the loan."
   "Ivo showed that he needs to distinguish a finished picture from a waiting one." :pattern "try one picture with ?thing" :after #("test-order"))
  (Beat "ask-place" "ask-place" jo.id
   "You ask where the moved beads will go. Jo puts one finger on the far edge of the table and another on the near edge. ‘Waiting here, finished there. Keep the middle clear for the pictures or the game.’ Ivo repeats the two places and points from the waiting side to the finished side. Jo says the direction matters because nobody should have to remember whether a bead was moved toward them or away from them. They return all three to the waiting side before the choice."
   "Jo defined separate waiting and finished sides of the table." :pattern "ask ?thing about the two sides" :after #("test-order"))
  (Beat "ask-sharing" "ask-sharing" ivo.id
   "Ivo asks if he can move a bead for Jo during the game. Jo says the person who took the turn should move it, unless that person asks for help. You practice asking: ‘Would you like me to move yours?’ Jo says no and moves it themselves. Ivo says he likes knowing that helping is an offer rather than a way of taking someone else's turn. The bead goes back to the waiting side for the real game."
   "Jo and Ivo practiced asking before moving a bead for another player." :pattern "ask ?thing about helping" :after #("test-order"))
  (Beat "ask-count" "ask-count" jo.id
   "Jo counts the set in their palm again, not because a bead has disappeared but to show Ivo how the return will work. Ivo asks whether saying three is enough. ‘Let's touch each one once while we count, so we know we haven't counted the same one twice,’ Jo says. They lay the beads in a row and each points in turn without picking them up. All three remain together. Jo puts them back in their hand until the players decide which activity needs them."
   "Jo and Ivo checked the three beads by touching each one once." :pattern "ask ?thing to count the set" :after #("heard-ivo"))
  (Beat "ask-listener" "ask-listener" ivo.id
   "You ask what a listener should do if Ivo forgets where he is. ‘Don't say the next part for me straight away,’ he says. ‘First let me look at the waiting side or the picture pile.’ Jo asks what to do if he still looks uncertain. ‘Then ask if I want a hint.’ You practice holding a pause while Ivo looks at the drawings. He finds the water picture himself. The plan preserves his chance to tell the story even if the count takes a moment."
   "Ivo asked listeners to let him check his place before offering a hint." :pattern "ask ?thing about a hint" :after #("test-order"))
  (Beat "choose-story" "choose-story" jo.id
   "You ask Jo to lend the beads for Ivo's story. Jo gives Ivo all three and shows him the empty side of the table where he may move them. ‘One bead when a picture is finished, not when you begin it,’ Jo says. Ivo agrees. Jo will play the turn game without the beads, using a spoken count instead. This early choice reserves the beads for the story and makes the other game depend on a different count."
   "Jo lent the three beads to Ivo for the story; Jo will count game turns aloud." :pattern "reserve the beads for the story with ?thing" :after #("test-order") :group "use" :reveal #(#(beads.id ivo.id)))
  (Beat "choose-game" "choose-game" jo.id
   "You ask Jo to keep the beads for the turn game. Jo leaves them in a row by the game and agrees that each player will move one only when a turn is complete. Ivo puts his pictures in a face-down pile instead: after each part he will turn that picture over. ‘Then the pictures themselves tell me where I am,’ he says. This early choice reserves the beads for the game and gives Ivo a different way to mark his story."
   "Jo kept the beads for the game; Ivo will turn finished pictures over." :pattern "reserve the beads for the game with ?thing" :after #("test-order") :group "use")
  (Beat "story-practice" "story-practice" ivo.id
   "Ivo tells the tree part, then moves one bead across. He tells the water part and moves the second. Before starting the last picture he sees one bead still waiting. ‘I haven't done the return yet,’ he says. He tells it and moves the last bead. Jo counts the three beads back into one hand. The beads marked finished parts; Ivo did the telling himself and did not have to interrupt his story to ask where he was."
   "Ivo moved one bead after each of three story parts." :pattern "practice the story count with ?thing" :after #("choose-story"))
  (Beat "game-practice" "game-practice" jo.id
   "Jo explains the game: each person makes one small mark on the paper when it is their turn. After a turn the player moves one bead. The first player moves one, the second moves another, and Ivo takes the third turn. Three beads now sit on the far side. Ivo turns over his finished story pictures separately and sees that none remain face up. The two activities have distinct ways to show completion, with the beads used only for the game."
   "Three completed game turns moved all three beads; Ivo used his pictures to track his story." :pattern "practice the game count with ?thing" :after #("choose-game"))
  (Beat "finish-story" "finish-story" jo.id
   "Ivo tells the story once more with the beads, moving each only when the picture is done. He remembers the water without a reminder. Jo uses a spoken one, two, three for the separate game and returns the beads to their own hand afterward. Ivo asks to use the same method another day. Jo says he may ask again; today's loan was for this story, not a gift of the beads."
   "Ivo completed three story parts with the loaned beads; Jo recovered them afterward." :pattern "finish the counted story with ?thing" :after #("story-practice") :group "ending" :reveal #(#(beads.id jo.id)))
  (Beat "finish-game" "finish-game" jo.id
   "The group finishes the three-turn game. Jo gathers all three beads and checks the count before putting them away. Ivo tells the story from his face-down pile, turning each picture over after speaking. The water is no longer lost between the tree and the return. Jo keeps the beads for counting future turns, while Ivo keeps a method that works even when the beads are elsewhere."
   "Jo kept all three beads after the game; Ivo used turned pictures for his story." :pattern "finish the counted game with ?thing" :after #("game-practice") :group "ending")
  (Beat "ask-loan" "ask-loan" jo.id
   "You ask whether taking one bead for Ivo would be enough. Jo closes their hand. ‘Please ask me before taking any. They belong together, and I need to know whether all three are here when I go home.’ Jo lays them out and counts aloud: one, two, three. You count the same three without moving them. Jo agrees to lend the set for one activity, not to divide it or leave it somewhere without a return plan."
   "Jo asked that the three beads stay together and be returned after an agreed loan." :pattern "ask ?thing about lending" :after #("heard-jo"))
  (Beat "ask-water" "ask-water" ivo.id
   "You ask Ivo why he put the water between the tree and the return. ‘The bird is thirsty when it leaves. If I tell the return first, there is no reason for it to stop,’ he says. He draws a small line from the tree to the water and another back. You ask whether a listener needs to see both lines. Ivo says no; he can say them. What he needs to remember is which picture he has already finished."
   "Ivo explained why the water belongs between the departure and the return." :pattern "ask ?thing about the water" :after #("heard-ivo"))
  (Beat "ask-turn" "ask-turn" jo.id
   "Jo demonstrates a complete game turn with an empty hand. First a player makes one mark; only then does a bead move. You try moving a bead before making the mark, and Jo stops you. ‘That would count a turn nobody has had,’ they say. You put it back with permission. The distinction will matter if the beads are chosen for the game, and it also helps Ivo see why a bead should move after a picture, not before it."
   "Jo distinguished starting a turn from completing it." :pattern "ask ?thing what counts as a turn" :after #("heard-ivo"))
  (Beat "ask-picture" "ask-picture" ivo.id
   "Ivo turns one picture face down and leaves the others visible. ‘This one is done, even if I cannot see what I drew,’ he says. You ask what he will do if he wants to look at it again. He lifts a corner without moving it back into the waiting pile. Jo suggests keeping the done pile at the far edge of the table. Ivo tries it and can tell at a glance which two pictures are still waiting."
   "Ivo tried a separate face-down pile as an alternative to the beads." :pattern "ask ?thing how to mark a picture" :after #("test-order"))
  (Beat "ask-return" "ask-return" jo.id
   "You ask how the set will be returned if Ivo uses it. Jo points to their own open palm. ‘Give all three back to me, and I'll count them before I leave. If one is missing, we look together while we still know where we used them.’ Ivo agrees not to put the beads into his pocket. You repeat the plan so the loan has a clear end before anyone chooses it. Jo says that makes lending easier."
   "Jo and Ivo agreed to count all three beads into Jo’s hand after the loan." :pattern "ask ?thing about returning them" :after #("test-order"))
  (Beat "ask-finish" "ask-finish" ivo.id
   "You ask Ivo what the last picture needs. ‘The bird gets back to the same tree, but it isn't thirsty now,’ he says. He wants the return to be recognizable without drawing a new tree. You put the first and last pictures side by side. Their branches match, though the bird faces the other way. Ivo decides to say ‘the same tree’ in the last line. This gives a listener a clear ending whether a bead or a face-down picture marks his place."
   "Ivo added the same tree to the final line so listeners can recognize the return." :pattern "ask ?thing how the story ends" :after #("test-order")))
 :rooms [dove.id spinney.id]
 :cast {jo.id dove.id ivo.id dove.id}
 :props {beads.id jo.id}
 :local {}
 :fixtures [beads.id]
 :aliases {jo.id #("jo") ivo.id #("ivo")}
 :answers {"beads" beads-answer "story" story-answer "count" count-answer "loan" loan-answer}
 :village village))
(setv entry-room dove.id anchor-facts #("jo-reed-tally-beads" "jo-reed" "dovecote-21-dove-street" "ivo-daw" "em-daw" "dove-street")
 walkthroughs {"finish-story" #("ask jo about the beads" "ask ivo about the pictures" "try the picture order with ivo" "reserve the beads for the story with jo" "practice the story count with ivo" "finish the counted story with jo") "finish-game" #("ask jo about the beads" "ask ivo about the pictures" "try the picture order with ivo" "reserve the beads for the game with jo" "practice the game count with jo" "finish the counted game with jo")})
(setv optional-walkthroughs {"finish-story" #("ask jo about the beads" "ask jo about lending" "ask ivo about the pictures" "ask jo what counts as a turn" "ask jo to count the set" "ask ivo about the water" "try the picture order with ivo" "try one picture with ivo" "ask jo about the two sides" "ask ivo about helping" "ask ivo how to mark a picture" "ask jo about returning them" "ask ivo how the story ends" "ask ivo about a hint" "reserve the beads for the story with jo" "practice the story count with ivo" "finish the counted story with jo")})
(when (and (= __name__ "__main__") (in "--play" sys.argv)) (play-connected story-type))
