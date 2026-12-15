"Tofu can choose whether to leave a familiar tunnel."
(import sys)
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item play-connected])
(setv v (Village) tofu (v.fact "hazelcross-tofu") pio (v.fact "pio-kish") aki (v.fact "aki-kish") hana (v.fact "hana-kish") bowl (v.fact "hazelcross-tofu-hay-bowl") home (v.fact "hazelcross-25-long-paddock") street (v.one home.id "street") road (v.fact "cross-piece") pen "tofu-choice-pen" tunnel "tofu-choice-tunnel" shell "tofu-choice-tunnel-wall" entrance "tofu-choice-entrance" near "tofu-choice-near" far "tofu-choice-far" hay "tofu-choice-hay" cover "tofu-choice-cover" note "tofu-choice-note")
(assert (= (tofu.one "owner") pio.id))
(assert (= (bowl.one "owner") pio.id))
(assert (= (bowl.one "used-with") tofu.id))
(assert (bowl.allowed? "shift" pio.id))
(assert (in pio.id (aki.targets "parent")))
(assert (in pio.id (hana.targets "parent")))
(assert (= (get home.fields "access") "family"))
(assert (in road.id (street.targets "joins")))
(setv entry-room street.id anchor-facts #("hazelcross-tofu" "hazelcross-tofu-hay-bowl" "pio-kish" "aki-kish" "hana-kish" "hazelcross-25-long-paddock" "long-paddock" "cross-piece"))
(defn bowl-place [w] (at-item w bowl.id))
(defn agreement [w] (cond (in "prepare" w.story) "Pio brought Tofu's secure pen and hay bowl; he moves the bowl and has not lent it." (in "permission" w.story) "Pio agreed to bring Tofu's secure pen and bowl; he has not brought them out yet." True "Pio has not yet agreed to bring Tofu's pen and bowl."))
(defn watched [w] (cond (in "tofu-eat" w.story) "Tofu came to the hay bowl and ate after Pio placed it near the tunnel." (in "tofu-rest" w.story) "Tofu stayed in the familiar tunnel while the bowl remained available farther away." (in "watch-hide" w.story) "Tofu went into the tunnel after the paper sound and remained there; nobody pulled Tofu out." True "The group has not yet seen Tofu go into the tunnel during this visit."))
(defn plan [w] (cond (in "place-near" w.story) "Pio chose to move the bowl near the tunnel and has placed it there." (in "leave-far" w.story) "Pio chose to leave the bowl farther from the tunnel and has left it there." (in "choose-near" w.story) "Pio chose the near place; he has not yet moved the bowl." (in "choose-far" w.story) "Pio chose the farther place; the bowl is still where he set it." True "Pio has not yet chosen where to leave the bowl."))
(defn result [w] (cond (in "end-near" w.story) "Tofu is at the nearby bowl, having chosen to come out and eat; the secure pen remains closed." (in "end-far" w.story) "Tofu remains in the tunnel; the hay bowl is available at the farther place and the secure pen remains closed." (in "near-check" w.story) "Hana checked the closed pen and clear tunnel entrance; Tofu is at the nearby bowl." (in "tofu-eat" w.story) "Tofu came to the nearby bowl; Hana has not yet checked the pen." (in "far-check" w.story) "Hana checked the closed pen and available hay; Tofu remains in the tunnel." (in "tofu-rest" w.story) "Tofu remained in the tunnel; Hana has not yet checked the pen." True "The group has not finished the chosen observation."))
(setv story-type (connected-story "Tofu's Tunnel" street.id
 "Pio's guinea pig Tofu likes a tunnel and has a hay bowl at home. Aki wants to show the visitor Tofu's quick movement; Hana wants the animal to have a place to hide. Pio can bring a closed, secure pen outside for a short observation. When Tofu chooses the tunnel, the family must decide where to put the hay bowl and let Tofu choose whether to come out."
 "Ask Pio about the secure pen, watch Tofu, and help the family carry out a bowl plan without pulling Tofu from the tunnel."
 {"end-near" #("hay-near-the-tunnel" "Tofu comes to the nearby hay bowl by choice.") "end-far" #("a-quiet-tunnel" "Tofu stays in the tunnel while hay remains available farther away.")}
 #((Beat "ask-aki" "ask-aki" aki.id
 "Aki tells you about Tofu, the family's guinea pig. ‘Tofu can move very quickly through the tunnel,’ Aki says. ‘I would like you to see.’ Hana replies that Tofu also needs somewhere to hide. Pio listens and suggests a brief observation in a secure pen, but says nobody should promise what Tofu will do."
 "Aki wants to show Tofu's movement; Hana wants a hiding place." :pattern "ask ?thing about tofu")
 (Beat "ask-hana" "ask-hana" hana.id
 "Hana describes the familiar tunnel. ‘Tofu can go inside and come out without someone lifting it,’ she says. Aki asks if hiding means Tofu cannot be seen at all. ‘We can wait and watch the entrance,’ Hana answers. ‘We should not take away the place that makes waiting possible.’ Pio agrees to handle the pen himself."
 "Hana wants Tofu's tunnel to remain available." :after #("ask-aki") :pattern "ask ?thing about the tunnel")
 (Beat "permission" "permission" pio.id
 "Pio says Tofu and the hay bowl are his responsibility. He agrees to bring a secure closed pen and the bowl for a short visit, provided the pen remains closed and he handles the bowl. ‘Please watch from here and don't reach in,’ he tells you. Aki and Hana agree to ask before touching the pen. Pio has not brought it outside yet."
 "Pio agreed to bring the secure pen and control the bowl." :after #("ask-hana") :pattern "ask ?thing about the pen")
 (Beat "prepare" "prepare" pio.id
 "Pio brings the secure pen from the family home and sets it beside the public path, out of the way. Tofu is inside with the familiar tunnel; Pio keeps the pen closed. He sets the hay bowl at the far side of the pen, away from the tunnel entrance, and puts hay in it. Aki and Hana stand with you outside. Pio points out that Tofu can reach both the tunnel and the bowl within the pen."
 "Pio set out the closed pen, tunnel, and hay bowl." :after #("permission") :reveal #(#(pen street.id) #(cover pen) #(tunnel pen) #(shell tunnel) #(entrance pen) #(near pen) #(far pen) #(tofu.id pen) #(bowl.id far) #(hay bowl.id) #(note None)) :pattern "prepare tofus secure pen with ?thing")
 (Beat "watch-open" "watch-open" aki.id
 "Tofu stands in the pen and sniffs toward the hay bowl. Aki wants to point, then remembers to keep both hands outside. ‘Tofu is looking at the bowl,’ Aki says. Hana answers, ‘Yes, but we don't know yet whether Tofu will go to it.’ Pio stays near enough to watch and keeps the pen closed."
 "Tofu looked toward the bowl; the group did not predict a move." :after #("prepare") :pattern "watch tofu in the pen with ?thing")
 (Beat "paper-sound" "paper-sound" hana.id
 "A piece of paper beside Hana gives a sudden rustle. Tofu moves quickly into the familiar tunnel. Hana holds the paper still and apologizes for the surprise. Pio says there is no need to bring Tofu out: the tunnel is doing its job. Aki watches the entrance without putting a hand into the pen."
 "Tofu entered the tunnel after the paper sound." :after #("watch-open") :reveal #(#(tofu.id tunnel)) :pattern "watch the paper sound with ?thing")
 (Beat "watch-hide" "watch-hide" pio.id
 "Pio waits with the others. Tofu stays inside the tunnel for a quiet moment; the bowl remains at the far side of the pen. ‘That is what we can see now,’ Pio says. ‘We don't know how long Tofu will stay there.’ Aki asks if the hay should be moved. Pio says they can talk about the bowl without moving Tofu."
 "Tofu stayed in the tunnel during the quiet observation." :after #("paper-sound") :pattern "wait beside the pen with ?thing")
 (Beat "discuss" "discuss" aki.id
 "Aki suggests putting the bowl close to the tunnel entrance, so Tofu can reach hay after a short trip. Hana suggests leaving the bowl where it is and giving Tofu more quiet time. Pio says either way hay must remain available and the pen must stay secure. He will move the bowl himself if he chooses the near place; nobody will reach in for Tofu."
 "The family compared a nearby bowl with more quiet time." :after #("watch-hide") :pattern "discuss the hay bowl with ?thing")
 (Beat "choose-near" "choose-near" pio.id
 "Pio chooses to put the bowl near the tunnel entrance. Aki likes that Tofu will not have far to go for hay. Hana asks Pio not to block the entrance, and he agrees. The bowl is still at the far side: Pio has decided, but has not yet moved it. Tofu remains in the tunnel."
 "Pio chose the near place; the bowl has not yet moved." :after #("discuss") :group "bowl-plan" :pattern "choose the near bowl place with ?thing")
 (Beat "place-near" "place-near" pio.id
 "Pio briefly opens the secured top of the pen while keeping Tofu safely inside the tunnel, moves the hay bowl to the near place beside the entrance, and closes the top again. The entrance remains clear. Tofu stays inside for the moment. ‘The bowl has moved,’ Aki says, ‘but Tofu has not come out yet.’ Pio agrees and waits."
 "Pio moved the bowl near the tunnel and secured the pen again." :after #("choose-near") :reveal #(#(bowl.id near)) :pattern "place the bowl near the tunnel with ?thing")
 (Beat "tofu-eat" "tofu-eat" pio.id
 "After a quiet wait, Tofu comes out of the tunnel, approaches the nearby bowl, and begins to eat hay. Nobody reaches into the pen. Aki sees the short movement and smiles; Hana sees that the tunnel entrance is still open. Pio says the family saw Tofu choose to come out this time, not that a nearby bowl will always cause the same response."
 "Tofu came out and began eating from the nearby bowl." :after #("place-near") :reveal #(#(tofu.id near)) :pattern "watch tofu approach the near bowl with ?thing")
 (Beat "near-check" "near-check" hana.id
 "Hana checks the pen from outside. The top is closed, the tunnel entrance remains clear, and Tofu can stay near the bowl or return to the tunnel. Aki asks whether to make another sound so Tofu will move again. Pio says no: the observation was enough, and Tofu may eat without being asked to perform."
 "Hana checked the closed pen and clear tunnel entrance." :after #("tofu-eat") :pattern "check the near pen place with ?thing")
 (Beat "end-near" "end-near" aki.id
 "Tofu eats beside the nearby bowl. Aki saw a short trip from the tunnel rather than the fast run first imagined, and accepts that it was Tofu's choice. Hana keeps the paper still. Pio will take the closed pen back inside when the family is ready; until then he watches from outside and leaves the bowl where it is."
 "Tofu has hay near the tunnel in the secure pen." :after #("near-check") :reveal #(#(note near)) :pattern "finish the near bowl visit with ?thing")
 (Beat "choose-far" "choose-far" pio.id
 "Pio chooses to leave the bowl at the far side and give Tofu more quiet time. Hana likes that nobody needs to open the pen again. Aki agrees to wait, though the quick movement they hoped to show may not happen. The bowl is still in its original place; Tofu is still in the tunnel."
 "Pio chose to leave the bowl farther away." :after #("discuss") :group "bowl-plan" :pattern "choose the far bowl place with ?thing")
 (Beat "leave-far" "leave-far" pio.id
 "Pio checks from outside that the hay bowl remains at the far side and the pen top is closed. He leaves both as they are. Tofu is still in the tunnel, which has a clear entrance. ‘We have chosen to wait,’ Pio says, ‘not decided that Tofu must stay there.’ Aki puts both hands behind their back and watches quietly."
 "Pio left the bowl in place and the pen closed." :after #("choose-far") :pattern "leave the bowl at the far place with ?thing")
 (Beat "tofu-rest" "tofu-rest" pio.id
 "During the quiet wait Tofu remains inside the tunnel. Aki can see a small movement at its entrance but does not ask Pio to lift it. Hana says the hay is still available whenever Tofu wants it. Pio agrees to watch the animal rather than treat this one pause as a promise that Tofu will stay hidden."
 "Tofu stayed in the tunnel while hay remained available." :after #("leave-far") :pattern "watch tofu remain in the tunnel with ?thing")
 (Beat "far-check" "far-check" hana.id
 "Hana checks from outside that the pen top is closed and the bowl remains within the pen. The tunnel entrance is clear. Aki asks whether to make another sound to bring Tofu out. Pio says no: Tofu may rest or come out without being asked to perform. Aki agrees to keep the paper still."
 "Hana checked the closed pen and available hay." :after #("tofu-rest") :pattern "check the far pen place with ?thing")
 (Beat "end-far" "end-far" aki.id
 "Tofu stays in the tunnel for this observation. Aki gives up showing a quick run for now but can still tell the visitor what was seen: Tofu chose a familiar hiding place and was left room to decide what to do next. Pio will take the closed pen back inside when the family is ready; hay stays available until then."
 "Tofu rests in the tunnel with hay available farther away." :after #("far-check") :reveal #(#(note far)) :pattern "finish the quiet tunnel visit with ?thing")
 (Beat "detail-owner" "detail-owner" pio.id "Pio says Tofu and the bowl are his responsibility. He controls the secure pen and has not lent the bowl to the visitor." "Pio explained care of the pen and bowl." :after #("prepare") :pattern "ask ?thing who handles the bowl")
 (Beat "detail-sound" "detail-sound" hana.id "Hana says the paper rustled and Tofu went into the tunnel. She can describe that order, but cannot know everything the animal felt. She holds the paper still now." "Hana recalled the paper sound and Tofu's movement." :after #("paper-sound") :pattern "ask ?thing about the paper sound")
 (Beat "detail-hay" "detail-hay" pio.id "Pio says the hay belongs in Tofu's bowl and remains available whichever place he chooses. Moving the bowl is not the same as making Tofu eat." "Pio explained the hay plan." :after #("prepare") :pattern "ask ?thing about the hay")
 (Beat "detail-choice" "detail-choice" aki.id "Aki says the near place offers a shorter trip to hay, while leaving the bowl farther away avoids opening the pen again. Pio will choose after listening to the family." "Aki compared the bowl plans." :after #("discuss") :pattern "ask ?thing what the choice changes")
 (Beat "detail-path" "detail-path" pio.id "Pio says the closed pen is beside the public path, not across it. If people need the space he will take the secure pen back inside, rather than leave it where somebody must step over it." "Pio explained the clear path." :after #("prepare") :pattern "ask ?thing about the public path")
 (Beat "detail-tunnel" "detail-tunnel" hana.id "Hana says Tofu can hide in the tunnel and come out without it being lifted. She likes being able to watch the entrance without asking the animal to leave." "Hana explained the tunnel." :after #("prepare") :pattern "ask ?thing why the tunnel matters")
 (Beat "detail-wait" "detail-wait" aki.id "Aki says waiting can be hard when someone hopes to see a quick run, but the family can still learn by noticing what Tofu chooses. They do not need to make a second sound." "Aki explained why the family can wait." :after #("watch-hide") :pattern "ask ?thing about waiting")
 ) :rooms [street.id road.id home.id] :closed [home.id] :cast {pio.id street.id aki.id street.id hana.id street.id tofu.id home.id} :props {bowl.id home.id pen None tunnel None shell None entrance None near None far None hay None cover None note None}
 :local {pen (Entity "feature" "the secure pen" #("pen") "A closed pen set clear of the public path.") tunnel (Entity "feature" "Tofu's tunnel" #("tunnel") "The familiar tunnel gives Tofu a place to hide.") shell (Entity "feature" "the tunnel wall" #("tunnel wall") "The wall hides the inside while the entrance remains clear.") entrance (Entity "feature" "the tunnel entrance" #("entrance") "The tunnel entrance is clear.") near (Entity "feature" "the near bowl place" #("near place") "A bowl place beside, but not blocking, the tunnel entrance.") far (Entity "feature" "the far bowl place" #("far place") "A bowl place across the pen from the tunnel.") hay (Entity "feature" "Tofu's hay" #("hay") "Hay remains available in Tofu's bowl.") cover (Entity "feature" "the closed pen top" #("top") "Pio keeps the secure top closed during the observation.") note (Entity "feature" "the observation note" #("note") "A note of the bowl plan and what Tofu did.")}
 :fixtures [bowl.id pen tunnel shell entrance near far hay cover note] :open-holders {pen "in" tunnel "in" near "on" far "on" bowl.id "in"} :holder-covers {tunnel shell} :aliases {pio.id #("pio") aki.id #("aki") hana.id #("hana") tofu.id #("tofu") bowl.id #("bowl")}
 :answers {"where is tofus hay bowl" bowl-place "what did pio agree" agreement "what did tofu do" watched "what did pio choose" plan "what is tofu doing now" result} :village v))
(defclass TofuTunnelChoice [story-type]
 (defn play-beat [self beat] (cond (= beat.id "detail-owner") (.play-beat (super) (beat._replace :reply (+ (agreement self) " " (bowl-place self)))) (= beat.id "detail-choice") (.play-beat (super) (beat._replace :reply (+ (plan self) " " (result self)))) True (.play-beat (super) beat))))
(setv story-type TofuTunnelChoice)
(setv walkthroughs {"end-near" #("ask aki about tofu" "ask hana about the tunnel" "ask pio about the pen" "prepare tofus secure pen with pio" "watch tofu in the pen with aki" "watch the paper sound with hana" "wait beside the pen with pio" "discuss the hay bowl with aki" "choose the near bowl place with pio" "place the bowl near the tunnel with pio" "watch tofu approach the near bowl with pio" "check the near pen place with hana" "finish the near bowl visit with aki") "end-far" #("ask aki about tofu" "ask hana about the tunnel" "ask pio about the pen" "prepare tofus secure pen with pio" "watch tofu in the pen with aki" "watch the paper sound with hana" "wait beside the pen with pio" "discuss the hay bowl with aki" "choose the far bowl place with pio" "leave the bowl at the far place with pio" "watch tofu remain in the tunnel with pio" "check the far pen place with hana" "finish the quiet tunnel visit with aki")})
(when (= __name__ "__main__") (when (in "--play" sys.argv) (play-connected story-type)))
