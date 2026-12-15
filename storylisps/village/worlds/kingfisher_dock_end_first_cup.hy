"Vik and Salma choose the order of two jobs at Dock End."
(import sys)
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [at-item connected-story play-connected])
(setv v (Village) dock (v.fact "dock-end") stall (v.fact "dock-tea-stall") vik (v.one stall.id "stewards") salma (v.fact "salma-saab") eli (v.fact "eli-fay")
 counter (v.fact "dock-tea-stall-steam-counter") token (v.fact "dock-tea-stall-steam-counter-claim-token")
 queue (v.fact "dock-tea-stall-queue-turn") marker (v.fact "dock-tea-stall-queue-turn-location-marker")
 cups (v.fact "dock-tea-stall-used-cups-tray") scoop (v.fact "dock-tea-stall-used-cups-tray-sorting-scoop")
 dish (v.fact "dock-tea-stall-kit-change-dish")
 tray "dock-first-cup-tray" cup "dock-first-cup-clean" card "dock-first-cup-card" seat "dock-first-cup-seat" cloth "dock-first-cup-cloth")
(assert (= (stall.one "street") dock.id)) (assert (= (get stall.fields "access") "public"))
(assert (stall.allowed? "manage" vik.id)) (assert (in salma.id (stall.targets "workers")))
(for [item [token marker scoop dish]] (assert (= (item.one "owner") stall.id))
 (assert (item.allowed? "shift" vik.id)) (assert (not (item.allowed? "take" eli.id))))
(assert (= (v.initial-placement token.id) #(counter.id "shelf")))
(assert (= (v.initial-placement dish.id) #(stall.id "hook")))

(defn plan-answer [w]
 (cond (in "clear-then-serve" w.story) "Salma clears the return space first; Vik serves Eli after the clean cup has a clear place."
       (in "serve-then-clear" w.story) "Vik serves Eli at the counter first; Salma clears the return space immediately afterward."
       (in "offer-a-wait" w.story) "Eli chooses a stated wait at the side while Vik and Salma finish the return work together."
       True "Vik and Salma have not chosen the order of the two jobs."))
(defn first-answer [w]
 (cond (in "choose-clear" w.story) "Vik chose to check the cup return route before testing the first service."
       (in "choose-serve" w.story) "Vik chose to test the first service before checking the cup return route."
       True "Vik has not chosen which job to test first."))
(defn order-answer [w]
 (if (in "compare-jobs" w.story) "The return route and the first service share a small space. Either can go first if the other person knows when to wait and the public path stays clear." "The two jobs have not yet been compared in the shared space."))
(setv story-type
 (connected-story "The First Cup on Dock End" dock.id
  (+ "Vik and Salma are opening " stall.name " at " (get stall.fields "address") ". One clean cup is ready for Eli, while the used-cup return needs clearing before more people arrive. The two jobs meet at a small space by the counter. Salma wants the return ready first; Vik does not want Eli to wait without knowing why. They ask which job to test first, then plan to tell the other person what happens next.")
  "Help Vik and Salma test the order of service and clearing, then agree a plan Eli can understand."
  {"clear-then-serve" #("the-return-cleared-first" "Salma clears the return space and tells Vik it is ready. Eli waits at the side with a stated reason, then receives the first cup at the counter. The next used cup has a place to go.")
   "serve-then-clear" #("the-first-cup-served" "Vik gives Eli the first cup while Salma holds the return work at the side. Once Eli has cleared the counter, Salma moves the used cups. Each person knows when their turn begins.")
   "offer-a-wait" #("a-wait-with-an-answer" "Eli chooses the side seat after hearing how long the clearing is expected to take. Vik and Salma finish together, then Vik calls Eli by name. The wait has a reason and a named end.")}
  #((Beat "ask-vik" "ask-about-opening" vik.id
     "‘Eli was first to ask,’ Vik says. ‘I want him to know I have seen him.’ Salma points to the used-cup tray. ‘And I need that route before more cups come back.’ Eli says he can wait, but asks not to be told ‘soon’ without knowing what they are doing. Vik agrees to test the two jobs and say which one comes first."
     "Vik wants Eli acknowledged; Salma needs the used-cup route before more returns arrive." :pattern "ask ?thing about opening")
    (Beat "ask-salma" "ask-about-the-two-jobs" salma.id
     (+ "Salma works at the public stall at " (get stall.fields "address") ". She points from the counter to Used Cups Tray. ‘The clean cup goes one way, used cups the other. If we both start without looking, we meet in the middle.’ Vik says he can either serve Eli first or wait while she clears the route. They will test both, but he asks which should be checked first so the record is clear.")
     "The first service and cup return use the same small space and need a stated order." :after #("ask-vik") :pattern "ask ?thing about the two jobs")
    (Beat "check-queue" "check-the-queue-turn" marker.id
     (+ "The " (marker.attribute "hue" "spring-morning") " Queue Turn marker belongs to the stall and stays on its shelf. Eli stands at the side where Vik can see him without blocking the route. Salma walks an empty tray past. She can reach the return if Eli stays there, but not if both of them step into the narrow place at once. Vik asks Eli before moving his waiting place; Eli agrees to try the side seat.")
     "The queue marker stays in place and Eli can wait at the side without blocking the return." :after #("ask-salma") :reveal #(#(seat queue.id)) :pattern "check the queue turn by ?thing")
    (Beat "choose-clear" "choose-to-check-return" vik.id
     "Vik chooses to test clearing the return first. Salma will move an empty practice tray while Eli waits at the side; then Vik can test the first service. ‘We will tell Eli what the wait is for,’ he says. The serve-first test is set aside as the first step, not ruled out as a possible final plan."
     "Vik chooses to test the return route before first service." :after #("check-queue") :group "first-job" :pattern "choose to check the return with ?thing")
    (Beat "choose-serve" "choose-to-check-service" vik.id
     "Vik chooses to test serving first. Eli will approach the counter while Salma keeps the empty return tray at the side; then they will check the return route. ‘I will tell Salma when the counter is clear,’ he says. The clear-first test is set aside as the first step, not ruled out as a possible final plan."
     "Vik chooses to test the first service before the cup return route." :after #("check-queue") :group "first-job" :pattern "choose to check service with ?thing")
    (Beat "clear-first" "test-return-first" salma.id
     "Salma carries an empty practice tray along the return route while Vik waits at the counter. Eli watches from the side seat. She sets the tray down without crossing anyone's hands, then says ‘return clear.’ Vik repeats the words before bringing a clean practice cup to the counter. Eli knows the first pause was for the return route, not because his order was forgotten."
     "Salma tests the return route first and tells Vik when it is clear." :after #("choose-clear") :reveal #(#(tray cups.id)) :pattern "test the return first with ?thing")
    (Beat "serve-after-clear" "test-service-after-return" vik.id
     "After Salma says the return is clear, Vik calls Eli from the side and puts the clean practice cup at the counter. Eli takes it and steps back before Salma brings the empty tray through once more. Vik says the two actions fit when each waits for a clear answer. Eli asks him to use the same words for a real order, not just the practice."
     "After the return check, Vik tests calling Eli and serving from the clear counter." :after #("clear-first") :reveal #(#(cup counter.id)) :pattern "test service after the return with ?thing")
    (Beat "serve-first" "test-service-first" vik.id
     "Vik calls Eli to the counter and places the clean practice cup there. Salma holds the empty tray at the side, rather than starting the return while Eli reaches. Eli takes the cup and says he is clear. Vik repeats that to Salma. She now has room to move the tray without asking Eli to step around her."
     "Vik tests serving first while Salma waits with the tray at the side." :after #("choose-serve") :reveal #(#(cup counter.id)) :pattern "test service first with ?thing")
    (Beat "clear-after-serve" "test-return-after-service" salma.id
     "After Eli steps back with the practice cup, Salma carries the empty tray to the return place. Vik keeps the counter path clear until she says it is done. ‘It works in this order too,’ she says, ‘but I need to know when Eli has the cup before I start.’ Eli asks that his being first not mean Salma has to guess. Vik agrees to give the clear signal every time."
     "After first service, Salma tests the return and receives a clear signal." :after #("serve-first") :reveal #(#(tray cups.id)) :pattern "test the return after service with ?thing")
    (Beat "compare-jobs" "compare-the-two-jobs" eli.id
     "Eli describes the two jobs back to Vik and Salma: a clean cup goes to the counter, and the used-cup tray goes to its return. The order can change, but the shared place cannot hold both movements at once. Salma says she can wait if Vik tells her when Eli has stepped back. Vik says he can wait if Salma tells him when the return is clear. Eli asks for the same clear answer about his own wait."
     "Either job can go first if each person signals when the shared route is clear." :after #("check-queue") :pattern "compare the two jobs with ?thing")
    (Beat "check-token" "check-the-claim-token" token.id
     "The Steam Counter claim token belongs to the stall and stays on its shelf. Vik explains that it identifies a customer's order, not permission to cross in front of someone carrying cups. Eli asks whether a person holding it goes first. ‘It tells me which order is theirs,’ Vik says. ‘We still tell each other when the path is clear.’ The token remains at the counter through the practice."
     "The claim token identifies an order; it does not replace a clear-path signal." :after #("compare-jobs") :pattern "check the claim token by ?thing")
    (Beat "check-scoop" "check-the-return-scoop" scoop.id
     (+ "The " (scoop.attribute "hue" "spring-morning") " sorting scoop belongs to the stall and stays at Used Cups Tray. Salma checks that the tray can be reached without moving it from its shelf. Eli suggests using the scoop to hold their order card; Vik says it has its own job. They keep a separate card for the two jobs and leave the scoop available for the return.")
     "The stall's sorting scoop remains available for used cups, separate from the order plan." :after #("compare-jobs") :pattern "check the return scoop by ?thing")
    (Beat "check-dish" "check-the-change-dish" vik.id
     "The change dish hangs on its hook at the stall. Vik may shift it, but Eli cannot take it. Salma asks whether a waiting-time note belongs there. Vik says the dish is for change, and a separate card at the side will leave it free. Eli reads the proposed card: RETURN FIRST or CUP FIRST. He asks them to circle only the plan they actually choose, not promise both at once."
     "The change dish stays on its hook; a separate card can name the chosen order." :after #("compare-jobs") :reveal #(#(card dock.id)) :pattern "check the change dish with ?thing")
    (Beat "ask-eli" "ask-about-waiting" eli.id
     "Eli says he can wait if he knows what comes next and where to stand. He does not want Salma to hurry with a tray just because he is watching. Vik offers the side seat and a named call; Salma offers to say when the return is clear. Eli asks them to tell him before he sits, rather than deciding for him that he cannot stand. They agree he may choose either while keeping the queue route open."
     "Eli can choose to stand or sit once he knows the reason and end of a wait." :after #("compare-jobs") :pattern "ask ?thing about waiting")
    (Beat "practice-clear" "practice-clearing-first" salma.id
     "Salma takes the empty tray along the checked route and says ‘return clear.’ Vik repeats the words and calls Eli only after the tray is down. Eli approaches from the side. They reverse the practice once so Vik can see why Salma needs room to turn the tray. ‘Clearing first takes a little time,’ Salma says. ‘But the next cup has somewhere to go.’"
     "Salma practices clearing first and gives Vik a clear signal before service." :after #("compare-jobs") :pattern "practice clearing first with ?thing")
    (Beat "practice-serve" "practice-serving-first" vik.id
     "Vik calls Eli while Salma holds the empty tray at the side. Eli takes the practice cup, steps back, and says ‘clear.’ Vik repeats it to Salma, who moves the tray only then. ‘Serving first helps Eli now,’ Vik says, ‘but the return still has to be the next job.’ Salma agrees as long as the first cup does not become a reason to forget the tray."
     "Vik practices serving first and signals Salma to clear the return immediately afterward." :after #("compare-jobs") :pattern "practice serving first with ?thing")
    (Beat "practice-wait" "agree-a-stated-wait" eli.id
     "Vik tells Eli the expected wait and what will happen during it: Salma and Vik will clear the return together. Eli chooses the side seat after checking he can still hear his name. Salma asks what happens if the work takes longer. Vik says he will come tell Eli before the stated time passes. Eli agrees to wait only with that answer, not an open-ended ‘soon.’"
     "Eli agrees to a stated wait, with a named call and a word if it changes." :after #("compare-jobs" "ask-eli") :pattern "agree a stated wait with ?thing")
    (Beat "discuss-order" "discuss-the-order" vik.id
     "Vik goes over the two tests with Salma and Eli. Clearing first makes the return ready before service but means Eli waits. Serving first gets Eli his cup sooner but requires Salma to wait and then clear immediately. Working together while Eli chooses a stated wait finishes the return with both staff, but Eli's order begins later. They choose a real order, not just the order they happened to test first."
     "Vik, Salma, and Eli compare the costs of three service orders." :after #("compare-jobs") :pattern "discuss the order with ?thing")
    (Beat "clear-then-serve" "clear-before-serving" salma.id
     "Salma clears the used-cup route and tells Vik it is ready. Vik tells Eli what they are doing and asks him to wait at the side until the clear signal. When Salma finishes, Vik calls Eli by name and serves the first cup. The clean cup moves to Eli only after the return is ready; the claim token and sorting scoop remain where the stall needs them."
     "Salma clears the return first and Vik serves Eli after the clear signal." :after #("discuss-order" "practice-clear") :group "service-result" :reveal #(#(cup eli.id) #(tray cups.id) #(eli.id counter.id)) :pattern "clear before serving with ?thing")
    (Beat "serve-then-clear" "serve-before-clearing" vik.id
     "Vik calls Eli to the counter and serves the first clean cup. Salma holds the return tray at the side while Eli takes it and steps back. Vik says ‘clear,’ and Salma moves the tray immediately afterward. The token remains at the counter and the scoop stays with the used cups. Eli gets the first service sooner; Salma's job is delayed only until the signal, not forgotten."
     "Vik serves Eli first and signals Salma to clear the return immediately afterward." :after #("discuss-order" "practice-serve") :group "service-result" :reveal #(#(cup eli.id) #(tray cups.id) #(eli.id counter.id)) :pattern "serve before clearing with ?thing")
    (Beat "offer-a-wait" "clear-together-after-agreement" eli.id
     "Eli chooses the side seat after Vik gives the agreed waiting time. Vik and Salma clear the used-cup route together while the counter remains open for questions. They finish, and Vik calls Eli by name. Eli comes to the counter and receives the first cup. The stated wait has an end and a clear reason; the public queue route and stall equipment stay available."
     "Eli accepts a stated wait while Vik and Salma clear together, then receives the cup." :after #("discuss-order" "practice-wait") :group "service-result" :reveal #(#(cup eli.id) #(tray cups.id) #(eli.id counter.id)) :pattern "clear together after agreement with ?thing"))
  :rooms [dock.id stall.id counter.id queue.id cups.id] :cast {vik.id dock.id salma.id dock.id eli.id queue.id}
  :props {token.id None marker.id None scoop.id None dish.id None tray None cup None card None seat None cloth None}
  :local {tray (Entity "feature" "the empty return tray" #("tray") "A separate empty tray is used to test the route.") cup (Entity "item" "the first clean cup" #("cup") "A clean cup waits for Eli after the agreed order of work.") card (Entity "item" "the job order card" #("card") "A separate card can name the chosen order.") seat (Entity "feature" "the queue side seat" #("seat") "A side seat leaves the path to the counter open.") cloth (Entity "feature" "the counter cloth" #("cloth") "A cloth stays clear of the customer route.")}
  :fixtures [token.id marker.id scoop.id dish.id cup card] :aliases {vik.id #("vik") salma.id #("salma") eli.id #("eli") token.id #("claim token") marker.id #("queue marker") scoop.id #("sorting scoop") dish.id #("change dish")}
  :answers {"what is the service order" plan-answer "which job was tested first" first-answer "what did the jobs test show" order-answer "where is the first clean cup" (fn [w] (at-item w cup)) "where is the claim token" (fn [w] (at-item w token.id))}
  :village v))
(defclass FirstCup [story-type]
 (defn beat-blocker [self beat]
  (or (.beat-blocker (super) beat)
   (when (and (= beat.id "compare-jobs") (not (or (in "serve-after-clear" self.story) (in "clear-after-serve" self.story)))) "Choose and complete both first tests before comparing the jobs.")))
 (defn toward-beat [self id]
  (if (and (= id "compare-jobs") (not (or (in "serve-after-clear" self.story) (in "clear-after-serve" self.story))))
   (self.toward-beat (if (in "choose-serve" self.story) "clear-after-serve" "serve-after-clear")) (.toward-beat (super) id))))
(setv story-type FirstCup entry-room dock.id anchor-facts #("dock-end" "dock-tea-stall" "vik-crow" "salma-saab" "eli-fay" "dock-tea-stall-steam-counter-claim-token" "dock-tea-stall-queue-turn-location-marker" "dock-tea-stall-used-cups-tray-sorting-scoop" "dock-tea-stall-kit-change-dish"))
(setv walkthroughs {"clear-then-serve" #("Ask Vik Crow about opening." "Ask Salma Saab about the two jobs." "Go to Dock Tea Stall." "Go to Queue Turn." "Check the queue turn by Queue Turn location marker." "Go to Dock Tea Stall." "Go to Dock End." "Choose to check the return with Vik Crow." "Test the return first with Salma Saab." "Test service after the return with Vik Crow." "Go to Dock Tea Stall." "Go to Queue Turn." "Compare the two jobs with Eli Fay." "Go to Dock Tea Stall." "Go to Dock End." "Discuss the order with Vik Crow." "Practice clearing first with Salma Saab." "Clear before serving with Salma Saab.")
 "serve-then-clear" #("Ask Vik Crow about opening." "Ask Salma Saab about the two jobs." "Go to Dock Tea Stall." "Go to Queue Turn." "Check the queue turn by Queue Turn location marker." "Go to Dock Tea Stall." "Go to Dock End." "Choose to check the return with Vik Crow." "Test the return first with Salma Saab." "Test service after the return with Vik Crow." "Go to Dock Tea Stall." "Go to Queue Turn." "Compare the two jobs with Eli Fay." "Go to Dock Tea Stall." "Go to Dock End." "Discuss the order with Vik Crow." "Practice serving first with Vik Crow." "Serve before clearing with Vik Crow.")
 "offer-a-wait" #("Ask Vik Crow about opening." "Ask Salma Saab about the two jobs." "Go to Dock Tea Stall." "Go to Queue Turn." "Check the queue turn by Queue Turn location marker." "Go to Dock Tea Stall." "Go to Dock End." "Choose to check the return with Vik Crow." "Test the return first with Salma Saab." "Test service after the return with Vik Crow." "Go to Dock Tea Stall." "Go to Queue Turn." "Compare the two jobs with Eli Fay." "Go to Dock Tea Stall." "Go to Dock End." "Discuss the order with Vik Crow." "Go to Dock Tea Stall." "Go to Queue Turn." "Ask Eli Fay about waiting." "Agree a stated wait with Eli Fay." "Clear together after agreement with Eli Fay.")})
(when (and (= __name__ "__main__") (in "--play" sys.argv)) (play-connected story-type))
