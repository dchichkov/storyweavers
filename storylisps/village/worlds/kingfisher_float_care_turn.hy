"A family agrees who will feed Float while Vik works."
(import sys)
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [at-item connected-story play-connected])
(setv v (Village) fish (v.fact "kingfisher-float") vik (v.one fish.id "owner") spoon (v.fact "kingfisher-float-food-spoon")
 home (v.one fish.id "home") willow (v.one home.id "street") mat (v.fact "kingfisher-25-willow-run-doormat")
 tara (v.fact "tara-crow") dock (v.fact "dock-end") stall (v.fact "dock-tea-stall")
 counter (v.fact "dock-tea-stall-steam-counter") token (v.fact "dock-tea-stall-steam-counter-claim-token")
 queue (v.fact "dock-tea-stall-queue-turn") marker (v.fact "dock-tea-stall-queue-turn-location-marker")
 cups (v.fact "dock-tea-stall-used-cups-tray") scoop (v.fact "dock-tea-stall-used-cups-tray-sorting-scoop")
 dish (v.fact "dock-tea-stall-kit-change-dish")
 guide "float-care-guide" bowl "float-care-bowl" seat "float-care-seat" timer "float-care-time" mark "float-care-mark")
(assert (= (get fish.fields "species") "fish")) (assert (= (spoon.one "owner") vik.id))
(assert (= (spoon.one "used-with") fish.id)) (assert (spoon.allowed? "lend" vik.id))
(assert (not (spoon.allowed? "take" tara.id))) (assert (= (v.initial-placement spoon.id) #(home.id "shelf")))
(assert (= (tara.one "parent") vik.id)) (assert (= (tara.one "home") home.id))
(assert (= (mat.one "owner") home.id)) (assert (in dock.id (willow.targets "joins")))
(assert (= (get stall.fields "access") "public")) (assert (stall.allowed? "manage" vik.id))
(for [item [token marker scoop dish]] (assert (= (item.one "owner") stall.id))
 (assert (item.allowed? "shift" vik.id)) (assert (not (item.allowed? "take" tara.id))))

(defn care-answer [w]
 (cond (in "tara-feeds" w.story) "Tara gives Float the agreed portion at home, then tells Vik it is done and returns the spoon to its shelf."
       (in "vik-feeds" w.story) "Vik keeps responsibility for the feeding; Tara gives the time reminder without using the spoon."
       (in "wait-together" w.story) "Tara and Vik meet at home for the feeding; neither gives an extra portion while waiting."
       True "Vik and Tara have not yet agreed who will feed Float."))
(defn choice-answer [w]
 (cond (in "choose-observe" w.story) "Tara chose to watch Vik's routine before asking for a turn."
       (in "choose-ask" w.story) "Tara chose to ask about a care turn before watching the routine."
       True "Tara has not chosen how to begin the care discussion."))
(defn handoff-answer [w]
 (if (in "practice-report" w.story) "The person who feeds Float tells the other person it is done, so they do not both give a portion." "Vik and Tara have not yet practiced reporting a finished feeding."))
(setv story-type
 (connected-story "Float's Turn at Home" willow.id
  (+ "Vik is getting ready for work at the Dock Tea Stall while Tara is at " (get home.fields "address") ". Float's feeding time falls during Vik's shift. Tara offers to help, but both stop when each sees that they might think the other has already fed the fish. Float stays in the family home; the visitor remains on Willow Run. Vik asks Tara whether she wants to watch the usual routine first or discuss the care turn before anyone touches the food spoon.")
  "Help Vik and Tara agree who will feed Float and how they will tell each other it is done."
  {"tara-feeds" #("one-portion-reported" "Tara tells Vik the agreed portion is done and the spoon is back on its shelf. Vik does not feed Float a second time on returning from the stall. Their handoff has an answer as well as a request.")
   "vik-feeds" #("a-reminder-not-a-second-feed" "Tara reminds Vik at the agreed time and waits for his reply. Vik handles the feeding and tells her it is done. The reminder helps without making two people responsible for the same portion.")
   "wait-together" #("a-time-to-feed-together" "Vik and Tara meet at home before feeding Float. They check the agreed portion together, and one person uses the spoon. There is no uncertain gap in which either might repeat the task.")}
  #((Beat "ask-vik" "ask-about-float" vik.id
     (+ "‘Float is a " (str (get fish.fields "age")) "-year-old fish,’ Vik says. ‘The food and its spoon stay at home. I normally handle the feeding, but my stall shift overlaps it today.’ Tara says she can help if Vik shows her the usual amount and tells her when. Vik agrees to make one person responsible for the portion and to hear a clear ‘done’ before anyone considers feeding again.")
     "Vik's shift overlaps Float's routine; one named person must give and report the agreed portion." :pattern "ask ?thing about float")
    (Beat "ask-tara" "ask-about-help" tara.id
     "‘I don't want to guess whether Dad did it,’ Tara says. Vik says he can check with her before leaving and after the feeding time. Tara asks if she can either watch first or ask what she would do on a care turn. Vik offers both, but says the visitor should remain outside the family home and Float will not be moved for the lesson. They choose what to discuss first."
     "Tara wants a clear answer about who feeds Float; the family home stays private." :after #("ask-vik") :pattern "ask ?thing about helping")
    (Beat "choose-observe" "choose-to-watch" tara.id
     "Tara chooses to watch Vik's usual routine first. Vik will show her the food measure and return the spoon before they discuss a later turn. ‘Watching doesn't mean I have to do it alone today,’ Tara says. Vik agrees. They set aside the ask-first route for this discussion, and the visitor stays on the public path while the family handles the fish inside."
     "Tara chooses to watch the routine before deciding whether to take a care turn." :after #("ask-tara") :group "first-choice" :pattern "choose to watch with ?thing")
    (Beat "choose-ask" "choose-to-ask-first" tara.id
     "Tara chooses to ask about the care turn before watching. ‘What would I need to tell you afterward?’ she asks. Vik says the agreed amount, the time, and the word ‘done’ matter more than a long story. Tara says she would also tell him if she could not do it. They set aside the watch-first route for this discussion and leave the spoon on its shelf for now."
     "Tara asks about responsibility and reporting before watching the feeding routine." :after #("ask-tara") :group "first-choice" :pattern "choose to ask first with ?thing")
    (Beat "watch-routine" "watch-viks-routine" tara.id
     (+ "Vik shows Tara Float's " (spoon.attribute "hue" "spring-morning") " food spoon inside their home. It belongs to Vik, is used with Float, and normally stays on its shelf. He shows Tara the family's usual measure using the empty spoon; no food is given during practice, and the visitor stays outside. Tara watches him return the spoon and say ‘done’ as practice. She repeats the words and makes clear that today's feeding has not happened yet.")
     "Tara watches Vik use and return the empty spoon and practices the report without feeding Float." :after #("choose-observe") :reveal #(#(spoon.id home.id)) :pattern "watch viks routine with ?thing")
    (Beat "ask-responsibility" "ask-about-the-care-turn" vik.id
     "Tara asks what happens if she is delayed. ‘Tell me before the agreed time if you can,’ Vik says. ‘I will not assume you fed Float just because I left the spoon where you can see it.’ She asks if she may use it. Vik says he can give her permission for one named feeding after they agree the measure and report, but the spoon stays his and goes back on its shelf. Tara repeats that she must not add another portion if the task is already marked done."
     "Vik offers a specific one-feeding permission with a clear report, not an open loan of the spoon." :after #("choose-ask") :pattern "ask ?thing about the care turn")
    (Beat "check-door" "check-the-home-door" mat.id
     "The doormat belongs at the family home and stays on its floor. You wait on Willow Run while Vik opens the door to speak with Tara. A bag on the mat would catch the door; he keeps it beside the path. Tara can go in to care for Float without asking a visitor to enter or handle the fish. Vik says their agreement can be made outside, while the food and scoop remain in their proper place inside."
     "The family doorway stays clear and Float's care remains inside the private home." :after #("ask-tara") :pattern "check the home door by ?thing")
    (Beat "check-stall" "ask-about-stall-shift" vik.id
     (+ "Vik manages the public Dock Tea Stall at " (get stall.fields "address") ". It is on Dock End, which joins Willow Run. He checks the shift and says he can return at a named break, but cannot leave the counter without arranging cover. Tara asks if a reminder at the stall means the feeding is complete. ‘No,’ Vik says. ‘It means I still have to answer who will do it and when.’")
     "Vik can use a named stall break only after someone agreeing to take the counter; a reminder is not a completed feed." :after #("ask-tara") :pattern "ask ?thing about the stall shift")
    (Beat "check-counter" "check-the-stall-counter" token.id
     (+ "The " (token.attribute "hue" "spring-morning") " claim token belongs to the stall and stays on its shelf at Steam Counter. Vik says it identifies a customer's pickup, not Float's food. Tara asks before touching it; he keeps it at the counter. A separate reminder can stay with the family, leaving the customer's token and public hatch available for their own work.")
     "The stall claim token remains for customer orders, separate from the family care plan." :after #("check-stall") :pattern "check the stall counter by ?thing")
    (Beat "check-queue" "check-the-queue" marker.id
     "The Queue Turn marker belongs to the stall and stays on its shelf. Tara tries standing at the side while a customer approaches; the path to the counter remains clear. ‘If I come to remind you, I'll wait here until you can answer,’ she says. Vik agrees that a shouted word from the middle of the queue could be missed. A reminder must receive an answer before Tara knows Vik heard it."
     "Tara can wait at the side of the queue and get an answer without blocking customers." :after #("check-stall") :pattern "check the queue by ?thing")
    (Beat "check-cups" "check-the-cup-route" scoop.id
     "The Used Cups Tray sorting scoop stays on its shelf for the stall's work. Vik walks an empty cup toward the tray while Tara stands at the side. She has room to speak after he sets it down, but not if she stands across the return route. They agree the reminder can wait for an answer without holding up a customer. Float's food spoon remains a separate item at home."
     "The stall's cup return remains clear, and its scoop is not confused with Float's spoon." :after #("check-stall") :pattern "check the cup route by ?thing")
    (Beat "check-dish" "ask-about-change-dish" vik.id
     (+ "The stall's " (dish.attribute "hue" "spring-morning") " change dish hangs on its hook. Tara suggests leaving a feeding reminder there. Vik says the dish belongs to the stall and needs to remain available for change; a private family plan should use a separate card. He leaves the dish in place. Tara keeps the reminder with her rather than turning a place for a customer to pay into a family notice.")
     "The stall change dish stays for its own work; the family keeps a separate reminder." :after #("check-stall") :pattern "ask ?thing about the change dish")
    (Beat "agree-portion" "agree-the-portion" vik.id
     "Vik describes the family's usual portion to Tara at home and asks her to show the measure with the empty spoon. She does so without adding food. Vik confirms the measure and tells her where the spoon returns. ‘If I am unsure, I ask you before doing it,’ Tara says. Vik agrees. The visitor remains outside; no second portion is given as part of the practice."
     "Vik and Tara agree the family's usual measure using the empty spoon, without feeding twice." :after #("ask-tara") :pattern "agree the portion with ?thing")
    (Beat "practice-report" "practice-the-report" tara.id
     "Tara says, ‘I fed Float at the agreed time, and the spoon is back.’ Vik repeats, ‘Done; I won't feed another portion.’ Then they try the other case: Tara says she could not do it. Vik answers that he will take responsibility and tell her when it is done. They do not treat silence or a reminder as proof of a feeding. Both know which words require an answer."
     "The feeder reports completion, and an unfinished turn is explicitly handed back." :after #("agree-portion") :pattern "practice the report with ?thing")
    (Beat "check-cover" "ask-about-shift-cover" vik.id
     "Vik asks the person covering the stall whether a short break at the agreed time is possible. They agree to take the counter and tell him when they are ready; Vik will not leave the stall unattended. Tara hears the answer and writes the time on a separate family reminder. If cover changes, Vik will tell her before the feeding time. The stall's claim token and change dish stay where customers need them."
     "Vik arranges named counter cover before taking a feeding break." :after #("check-stall") :reveal #(#(timer dock.id)) :pattern "ask ?thing about shift cover")
    (Beat "discuss-care" "discuss-floats-care" tara.id
     "Tara and Vik compare three plans. Tara can take one agreed feeding and report it; Vik can feed during a covered break with a reminder from Tara; or they can meet at home and do the routine together. Tara asks what happens if one plan changes. Vik says the responsible person must tell the other, not leave them to guess. Float stays at home in every plan, and the spoon returns to its shelf."
     "The family chooses one named feeder or an agreed shared time, with a report if the plan changes." :after #("practice-report" "check-stall") :pattern "discuss the care plan with ?thing")
    (Beat "tara-feeds" "give-tara-the-care-turn" vik.id
     "Vik gives Tara permission for this one feeding, names the agreed measure, and asks her to report afterward. At home Tara uses Float's own spoon for the usual portion and puts it back on its shelf. She tells Vik, ‘Done, and the spoon is back.’ Vik repeats that he heard and will not give a second portion. The permission covers this agreed turn, not an unlimited loan of the spoon."
     "Tara feeds Float once under Vik's specific permission and reports completion." :after #("discuss-care") :group "care-result" :reveal #(#(spoon.id home.id) #(fish.id home.id) #(tara.id home.id)) :pattern "give tara the care turn with ?thing")
    (Beat "vik-feeds" "remind-vik-at-the-stall" tara.id
     "Tara waits at the side of the stall queue and reminds Vik at the agreed time. The covering worker takes the counter before Vik leaves. He goes home, uses Float's spoon for the usual portion, and returns it to the shelf. He tells Tara ‘done’ before returning to work; Tara does not feed Float as well. The stall token, cup scoop, and change dish remain at their posts."
     "Tara reminds Vik, who feeds Float during a covered break and reports completion." :after #("discuss-care" "check-cover" "check-queue") :group "care-result" :reveal #(#(spoon.id home.id) #(fish.id home.id) #(vik.id dock.id)) :pattern "remind vik at the stall with ?thing")
    (Beat "wait-together" "meet-for-the-feeding" tara.id
     "Vik arranges counter cover and meets Tara at home at the agreed time. They check that the feeding has not already happened, then Vik uses Float's spoon for the usual portion while Tara watches. Vik returns the spoon to its shelf and they both say the task is done. No one gives a second portion while waiting for the other. The visitor remains on Willow Run; the fish and food stay inside."
     "Vik and Tara meet for one feeding and agree it is complete before separating." :after #("discuss-care" "check-cover") :group "care-result" :reveal #(#(spoon.id home.id) #(fish.id home.id) #(tara.id home.id) #(vik.id home.id)) :pattern "meet for the feeding with ?thing"))
  :rooms [willow.id home.id dock.id stall.id counter.id queue.id cups.id] :closed [home.id]
  :cast {vik.id willow.id tara.id willow.id fish.id home.id}
  :props {spoon.id None mat.id willow.id token.id None marker.id None scoop.id None dish.id None guide None bowl None seat None timer None mark None}
  :local {guide (Entity "item" "the family care guide" #("guide") "The family names the measure and the person responsible.") bowl (Entity "feature" "the empty practice bowl" #("bowl") "A separate bowl for discussing the measure without food.") seat (Entity "feature" "the queue side place" #("seat") "A place to wait without blocking the stall.") timer (Entity "feature" "the agreed break time" #("time") "Vik has named cover before leaving the counter.") mark (Entity "feature" "the done mark" #("mark") "A mark is used only after a person reports the feeding.")}
  :fixtures [spoon.id mat.id token.id marker.id scoop.id dish.id guide] :aliases {vik.id #("vik") tara.id #("tara") fish.id #("float") spoon.id #("food spoon") mat.id #("doormat") token.id #("claim token") marker.id #("queue marker") scoop.id #("sorting scoop") dish.id #("change dish")}
  :answers {"who feeds float" care-answer "how did tara begin" choice-answer "how is a feeding reported" handoff-answer "where is float's food spoon" (fn [w] (at-item w spoon.id)) "where is the change dish" (fn [w] (at-item w dish.id))}
  :village v))
(defclass FloatCare [story-type]
 (defn beat-blocker [self beat]
  (or (.beat-blocker (super) beat)
   (when (and (= beat.id "agree-portion") (not (or (in "watch-routine" self.story) (in "ask-responsibility" self.story)))) "Choose how to begin and complete that conversation first.")))
 (defn toward-beat [self id]
  (if (and (= id "agree-portion") (not (or (in "watch-routine" self.story) (in "ask-responsibility" self.story))))
   (self.toward-beat (if (in "choose-ask" self.story) "ask-responsibility" "watch-routine")) (.toward-beat (super) id))))
(setv story-type FloatCare entry-room willow.id anchor-facts #("kingfisher-float" "kingfisher-float-food-spoon" "vik-crow" "tara-crow" "kingfisher-25-willow-run-doormat" "dock-tea-stall" "dock-tea-stall-steam-counter-claim-token" "dock-tea-stall-queue-turn-location-marker" "dock-tea-stall-used-cups-tray-sorting-scoop" "dock-tea-stall-kit-change-dish"))
(setv walkthroughs {"tara-feeds" #("Ask Vik Crow about float." "Ask Tara Crow about helping." "Choose to watch with Tara Crow." "Watch viks routine with Tara Crow." "Agree the portion with Vik Crow." "Practice the report with Tara Crow." "Ask Vik Crow about the stall shift." "Discuss the care plan with Tara Crow." "Give tara the care turn with Vik Crow.")
 "vik-feeds" #("Ask Vik Crow about float." "Ask Tara Crow about helping." "Choose to watch with Tara Crow." "Watch viks routine with Tara Crow." "Agree the portion with Vik Crow." "Practice the report with Tara Crow." "Ask Vik Crow about the stall shift." "Discuss the care plan with Tara Crow." "Ask Vik Crow about shift cover." "Go to Dock End." "Go to Dock Tea Stall." "Go to Queue Turn." "Check the queue by Queue Turn location marker." "Go to Dock Tea Stall." "Go to Dock End." "Go to Willow Run." "Remind vik at the stall with Tara Crow.")
 "wait-together" #("Ask Vik Crow about float." "Ask Tara Crow about helping." "Choose to watch with Tara Crow." "Watch viks routine with Tara Crow." "Agree the portion with Vik Crow." "Practice the report with Tara Crow." "Ask Vik Crow about the stall shift." "Discuss the care plan with Tara Crow." "Ask Vik Crow about shift cover." "Meet for the feeding with Tara Crow.")})
(when (and (= __name__ "__main__") (in "--play" sys.argv)) (play-connected story-type))
