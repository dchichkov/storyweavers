"Mara and Ivy decide where a bothy guide can be read."
(import sys)
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story play-connected at-item])
(setv v (Village) bothy (v.fact "bracken-bothy") brae (v.one bothy.id "street") mara (v.one bothy.id "stewards") ivy (v.fact "ivy-amin") bench (v.fact "bracken-bothy-west-bench") route (v.fact "bracken-bothy-kit-route-card") hook (v.fact "bracken-bothy-lost-mittens-hook") tap (v.fact "bracken-bothy-water-tap") board "route-rest-board" rest "route-rest-card-rest" slip "route-rest-reading-slip" pocket "route-rest-slip-pocket" sign "route-rest-hook-sign")
(assert (= "public" (get bothy.fields "access")))
(assert (bothy.allowed? "manage" mara.id))
(assert (= bothy.id (route.one "owner")))
(assert (= #(bothy.id "hook") (v.initial-placement route.id)))
(assert (route.allowed? "lend" mara.id))
(assert (route.allowed? "shift" mara.id))
(assert (= bothy.id (bench.one "building")))
(defn route-answer [w] (cond (= (.get w.positions route.id) rest) "Mara has placed the bothy's route card on the reading rest at West Bench." (= (.get w.positions route.id) mara.id) "Mara holds the bothy's route card for the agreed reading test." (= (.get w.positions route.id) bothy.id) (if (in "return-card" w.story) "Mara returned the route card to its hook in the bothy." "The route card hangs on its hook in the bothy.") True "The route card is not set out."))
(defn slip-answer [w] (cond (= (.get w.positions slip) pocket) "Ivy's separate reading slip is in the pocket at West Bench. It names the hook where the original hangs." (= (.get w.positions slip) board) (if (in "place-card" w.story) "Ivy's unused direction lies face down on the board at West Bench." "Ivy's separate reading slip is on the board at West Bench.") True "Ivy has not yet made a separate reading slip."))
(defn decision-answer [w] (cond (in "place-card" w.story) "Mara placed the original card on the reading rest at West Bench; the hook sign tells visitors where it is." (in "return-card" w.story) "Mara returned the original card to its hook; Ivy's separate slip at West Bench points back to it." True "Mara and Ivy have not decided where the original card will wait."))
(defn report-answer [w] (cond (in "report" w.story) "Ivy told Mara she could read at the bench and reach the card on the rest; Mara heard that report." (in "test-rest" w.story) "Ivy has tried the rest; Mara has not yet heard her report." True "Ivy has not yet tested the reading rest."))
(setv base (connected-story "Where the Bothy Card Waits" brae.id
 "Mara keeps the public bothy's route card on its hook. Ivy can see the card there but wants time to read it while sitting at West Bench. Mara is willing to consider moving it if a visitor entering the bothy can still find it. A separate direction at the bench might also help without moving the original."
 "Try the reading rest and a direction to the card, then help Mara and Ivy agree where the original waits."
 {"finish-rest" #("card-at-the-bench" "The actual bothy card rests at West Bench and a sign at its old hook says where to find it.") "finish-hook" #("card-at-the-hook" "The original is back on its hook and Ivy's separate slip at the bench points to it.")}
 #(
 (Beat "ask-mara" "ask-mara" mara.id
 "Mara manages the public bothy and its route card. ‘The card belongs here,’ she says. ‘A person coming through the door ought to be able to find it without asking me.’ Ivy says the hook is useful when she is standing, but she would like to sit and take time over the words. Mara will decide where the original stays after they try the bench."
 "Mara manages the bothy and wants the route card easy to find." :pattern "ask ?thing about the route card")
 (Beat "ask-ivy" "ask-ivy" ivy.id
 "Ivy says she can read the card at the hook, but cannot keep her place while moving between the hook and the bench. ‘I don't need to take it home,’ she says. ‘I would like a place to read it here.’ Mara suggests a separate rest on the bench, then asks whether someone entering the bothy would know to look there. Ivy agrees that a sign at the empty hook could help, if they choose that plan."
 "Ivy wants a place to read while sitting, and Mara wants an arriving visitor to find the card." :after #("ask-mara") :pattern "ask ?thing about reading")
 (Beat "enter" "enter" mara.id
 "Mara leads Ivy into the public bothy. She points to the route card on its own hook, not the separate hook for lost mittens. Ivy can see where it is before anyone moves it. The route card remains on its hook while Mara explains the short test; there has been no loan to the visitor."
 "Mara and Ivy enter the public bothy and find its route card on the hook." :after #("ask-ivy") :pattern "visit the bothy with ?thing" :reveal #(#(mara.id bothy.id) #(ivy.id bothy.id)))
 (Beat "read-card" "read-card" route.id
 "Ivy reads the route card where it hangs. It points to the West Bench, the water tap and the lost mittens hook in the public bothy. She follows the route with one finger but leaves the card hanging. Mara says the card is a guide to these places, not a promise that a particular person or object will be waiting at one of them. Ivy agrees: ‘We can check the places themselves.’"
 "Ivy reads the card on its hook; it names the bench, tap and mittens hook." :after #("enter") :pattern "read ?thing")
 (Beat "check-entry" "check-entry" ivy.id
 "Ivy stands just inside the door and looks toward the card's hook. She can see the hanging card from there. Mara takes a step toward West Bench and asks whether Ivy can also see the bench from the entrance. Ivy can see the end of the bench, but a small card laid flat there would not be easy to read from the doorway. They agree that moving it without leaving a direction would make it harder to find."
 "From the entrance Ivy can see the hanging card but cannot read a small flat card at the bench." :after #("read-card") :pattern "check the view from the door with ?thing")
 (Beat "prepare" "prepare" mara.id
 "Mara and Ivy go to West Bench and set up a small board at one end, leaving the other end open for someone to sit. On the board Mara puts a reading rest and a separate paper pocket. Ivy leaves a blank slip on the board; it is not the route card. The card itself is still on its original hook in the bothy. A visitor can still pass the bench and reach the lost mittens hook."
 "A board, empty rest and paper pocket are placed at West Bench; the original card remains on its hook." :after #("check-entry") :pattern "prepare the bench with ?thing" :reveal #(#(mara.id bench.id) #(ivy.id bench.id) #(board bench.id) #(rest board) #(pocket board) #(slip board)))
 (Beat "request" "request" ivy.id
 "Ivy asks Mara to bring the original card to the rest for one test. Mara agrees to handle it herself and to decide its final place only after Ivy has tried reading and reported what worked. She asks Ivy not to write on the bothy's card. Ivy can make a separate direction on her own slip. The card has not moved yet, and the visitor has not been invited to take it."
 "Mara agrees to handle the original for a short reading test, but has not moved it yet." :after #("prepare") :pattern "ask mara to test the card with ?thing")
 (Beat "collect" "collect" mara.id
 "Mara goes to the card's hook, lifts the actual route card and brings it back in her hand to West Bench. The original hook is now empty. Ivy waits at the board with the reading rest; she does not take the card from Mara. Mara still has it and can return it to the hook if the test does not lead to a different agreement."
 "Mara holds the actual card after lifting it from the bothy's hook." :after #("request") :pattern "bring the route card with ?thing" :reveal #(#(route.id mara.id)))
 (Beat "test-rest" "test-rest" ivy.id
 "Mara places the actual card on the rest. Ivy sits at the end of the bench and reads it without holding it up. She follows the line from the door to the tap, then finds the lost mittens hook on the card and in the room. She can lift the card from the rest while Mara is beside her, and sets it back where it was. Mara asks her to say what worked before either of them decides where the card should stay."
 "Ivy reads the actual card on the bench rest and returns it to the rest after a reach test." :after #("collect") :pattern "test the reading rest with ?thing" :reveal #(#(route.id rest)))
 (Beat "report" "report" ivy.id
 "Ivy tells Mara, ‘I could sit and keep my place. I could also reach the card on the rest. But someone at the door might not know it is here.’ Mara repeats the two parts: the rest works for Ivy, and the old hook needs a direction if the card stays at the bench. ‘Thank you for testing it before I decided,’ she says. She has heard the report directly and has not yet selected an ending."
 "Ivy reports both the useful rest and the need for a direction at the old hook." :after #("test-rest") :pattern "report the reading test to mara with ?thing")
 (Beat "make-slip" "make-slip" ivy.id
 "Ivy writes a separate slip: ROUTE CARD ON HOOK BY THE DOOR. She sets it on the board, not inside the card. ‘This would help someone sitting here if the original goes back,’ she says. Mara reads it and points out that those words would only be true after she actually returns the card. Ivy agrees to wait before putting the slip into the pocket."
 "Ivy writes a separate direction that is right only if the original returns to its hook." :after #("report") :pattern "write the bench direction with ?thing")
 (Beat "make-sign" "make-sign" mara.id
 "Mara makes a separate sign for the card's old hook: ROUTE CARD AT WEST BENCH. She holds it by the board while Ivy reads the words. ‘That would help someone at the door only if the card stays here,’ Ivy says. Mara agrees. The sign is not yet at the hook, and the route card is still on the test rest."
 "Mara prepares a separate hook sign that is right only if the card stays at the bench." :after #("make-slip") :pattern "prepare the hook sign with ?thing" :reveal #(#(sign board)))
 (Beat "discuss" "discuss" mara.id
 "Mara asks Ivy which arrangement would serve people using the bothy. Ivy says the rest makes reading easier, and the sign would tell an arriving visitor where the original went. The other plan keeps the original at its familiar hook and puts Ivy's direction in the bench pocket. Mara says both are possible, but neither direction should be left claiming a place the card is not actually in. She will make the final placement as the bothy's steward."
 "Mara and Ivy consider the bench rest with a hook sign or the original hook with a bench direction." :after #("make-sign") :pattern "discuss the card places with ?thing")
 (Beat "place-card" "place-card" mara.id
 "Mara decides the card may stay on the reading rest for visitors. She checks that the board leaves space to sit and that the card is easy to lift. She takes her separate sign to the original hook and hangs it there. The sign says ROUTE CARD AT WEST BENCH, and the actual card is on the rest at that bench. Ivy turns her unused direction face down on the board instead of placing it in the pocket."
 "Mara leaves the actual card on the bench rest and puts the matching sign at its old hook." :after #("discuss") :group "choice" :pattern "place the card at the bench with ?thing" :reveal #(#(sign bothy.id)))
 (Beat "check-rest" "check-rest" ivy.id
 "Ivy walks back to the entrance and reads Mara's sign at the empty card hook. She follows it to West Bench, sees the card on the rest and reads it while sitting. Mara asks if the direction says that the card is still on the hook. ‘No,’ Ivy says. ‘It tells me where it really is.’ They leave the separate unused slip face down on the board."
 "Ivy follows the hook sign to the actual card on the bench rest." :after #("place-card") :pattern "check the bench card plan with ?thing")
 (Beat "finish-rest" "finish-rest" mara.id
 "Mara confirms that the route card is on the rest and the sign is at its old hook. Ivy can read while seated, and someone entering the public bothy has a direction to the original. The rest occupies only one end of the bench. Mara remains responsible for the bothy's card."
 "The route card remains on the bench rest, with its direction at the old hook." :after #("check-rest") :pattern "finish the bench card plan with ?thing" :group "ending")
 (Beat "return-card" "return-card" mara.id
 "Mara lifts the actual card from the reading rest and returns it to its original hook in the bothy. Ivy puts her separate slip in the pocket at West Bench. The slip says ROUTE CARD ON HOOK BY THE DOOR, which now describes the actual placement. Mara turns the unused sign face down on the board instead of hanging it at the hook."
 "Mara returns the actual card to its hook and Ivy places the matching direction in the bench pocket." :after #("discuss") :group "choice" :pattern "return the route card to the hook with ?thing" :reveal #(#(route.id bothy.id) #(slip pocket)))
 (Beat "check-hook" "check-hook" ivy.id
 "Ivy sits at West Bench and reads her separate slip in the pocket. She walks to the door and finds the actual route card on its hook, exactly where the slip says. She reads the card there, then returns to the bench. ‘I will need to stand to read the whole card,’ she says, ‘but I know where to find it.’ Mara thanks her for explaining the difference."
 "Ivy follows the bench direction and finds the actual route card back on its hook." :after #("return-card") :pattern "check the hook card plan with ?thing")
 (Beat "finish-hook" "finish-hook" mara.id
 "The original route card hangs on its familiar hook. Ivy's separate direction sits in the bench pocket, and the unused rest remains available on the board. Ivy can find the card from the bench, though she must stand to read it at its hook. Mara keeps responsibility for the original."
 "The route card is on its hook and the separate bench direction points to it." :after #("check-hook") :pattern "finish the hook card plan with ?thing" :group "ending")
 (Beat "ask-location" "ask-location" mara.id "Mara answers about the card." "Mara answers about the card." :after #("enter") :pattern "ask ?thing where the route card is")
 (Beat "ask-report" "ask-report" ivy.id "Ivy answers about her test." "Ivy answers about her test." :after #("prepare") :pattern "ask ?thing what mara knows about the test")
 (Beat "ask-plan" "ask-plan" mara.id "Mara answers about the final plan." "Mara answers about the final plan." :after #("discuss") :pattern "ask ?thing what the card plan is")
 ) :rooms [brae.id bothy.id bench.id] :cast {mara.id brae.id ivy.id brae.id} :props {route.id bothy.id board None rest None slip None pocket None sign None}
 :local {board (Entity "feature" "the bench reading board" #("reading board" "board") "A board at one end of the bench supports the reading rest and pocket.") rest (Entity "feature" "the card reading rest" #("reading rest" "rest") "A rest can hold the route card at a seated reader's place.") pocket (Entity "feature" "the direction pocket" #("direction pocket" "pocket") "A pocket can hold Ivy's separate direction.") slip (Entity "feature" "the separate reading slip" #("reading slip" "slip") "A separate slip for Ivy's direction.") sign (Entity "feature" "the separate hook sign" #("hook sign" "sign") "A separate sign for the original hook.")}
 :fixtures [route.id board rest pocket slip sign] :open-holders {board "on" rest "on" pocket "in"} :aliases {mara.id #("mara") ivy.id #("ivy") route.id #("route card" "card")} :answers {"where is the route card" route-answer "where is the reading slip" slip-answer "what is the card plan" decision-answer "what does mara know about the test" report-answer} :village v))
(defclass RouteRest [base]
 (defn play-beat [self beat] (cond (= beat.id "ask-location") (.play-beat (super) (beat._replace :reply (route-answer self))) (= beat.id "ask-report") (.play-beat (super) (beat._replace :reply (report-answer self))) (= beat.id "ask-plan") (.play-beat (super) (beat._replace :reply (decision-answer self))) True (.play-beat (super) beat)))
 (defn description [self item] (cond (= item route.id) (route-answer self) (= item slip) (slip-answer self) (= item sign) (cond (in "place-card" self.story) "The hook sign says ROUTE CARD AT WEST BENCH." (in "return-card" self.story) "The unused sign is face down on the board." True "The separate sign says ROUTE CARD AT WEST BENCH; Mara has not put it at the hook.") True (.description (super) item))))
(setv story-type RouteRest entry-room brae.id anchor-facts #("bracken-bothy-kit-route-card" "bracken-bothy" "bracken-bothy-west-bench" "school-brae" "mara-gill" "ivy-amin")
 walkthroughs {"finish-rest" #("ask mara about the route card" "ask ivy about reading" "visit the bothy with mara" "go to bracken bothy" "read route card" "check the view from the door with ivy" "prepare the bench with mara" "go to west bench" "ask mara to test the card with ivy" "bring the route card with mara" "test the reading rest with ivy" "report the reading test to mara with ivy" "write the bench direction with ivy" "prepare the hook sign with mara" "discuss the card places with mara" "place the card at the bench with mara" "check the bench card plan with ivy" "finish the bench card plan with mara")
 "finish-hook" #("ask mara about the route card" "ask ivy about reading" "visit the bothy with mara" "go to bracken bothy" "read route card" "check the view from the door with ivy" "prepare the bench with mara" "go to west bench" "ask mara to test the card with ivy" "bring the route card with mara" "test the reading rest with ivy" "report the reading test to mara with ivy" "write the bench direction with ivy" "prepare the hook sign with mara" "discuss the card places with mara" "return the route card to the hook with mara" "check the hook card plan with ivy" "finish the hook card plan with mara")})
(when (and (= __name__ "__main__") (in "--play" sys.argv)) (play-connected story-type))
