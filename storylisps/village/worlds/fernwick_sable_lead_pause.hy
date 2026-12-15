"A spoken stop gives a dropped bag time to be dealt with."
(import sys)
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item play-connected])
(setv v (Village) lead (v.fact "fernwick-sable-lead") sable (v.fact "fernwick-sable") mara (v.fact "mara-gill") tom (v.fact "tom-gill") home (v.fact "fernwick-25-school-brae") street (v.one home.id "street") road (v.fact "bracken-hill") bag "sable-pause-bag" ground "sable-pause-ground" rest "sable-pause-rest-place" table "sable-pause-table" clip "sable-pause-clip" note "sable-pause-note")
(assert (= (get home.fields "access") "family"))
(assert (= (lead.one "owner") mara.id))
(assert (= (lead.one "used-with") sable.id))
(assert (lead.allowed? "shift" mara.id))
(assert (lead.allowed? "take" mara.id))
(assert (= (sable.one "owner") mara.id))
(assert (in mara.id (tom.targets "parent")))
(assert (in road.id (street.targets "joins")))
(setv entry-room street.id anchor-facts #("fernwick-sable-lead" "fernwick-sable" "mara-gill" "tom-gill" "fernwick-25-school-brae" "school-brae" "bracken-hill"))
(defn owner-plan [w] (cond (in "attach" w.story) "Mara attached her lead and keeps its end in her own hand." (in "permission" w.story) "Mara agreed to attach and hold her lead; she has not attached it yet." True "Mara has not agreed to attach her lead for this walk."))
(defn lead-place [w] (at-item w lead.id))
(defn bag-state [w] (cond (in "place-bag" w.story) "Tom placed his bag on the small table; it is no longer on the ground." (in "take-bag" w.story) "Tom picked up his bag and holds it; it is no longer on the ground." (in "choose-table" w.story) "Tom chose the table, but the bag is not yet off the ground." (in "choose-hand" w.story) "Tom chose to carry his bag, but it is not yet off the ground." (in "drop-bag" w.story) "Tom's bag is on the ground; he has not yet decided how to deal with it." True "Tom has not yet dropped his bag."))
(defn stop-state [w] (cond (in "stop" w.story) "Mara said wait. Sable paused, then looked at Mara; the bag was still on the ground." (in "drop-bag" w.story) "The bag is on the ground. Mara has not yet asked Sable to wait." True "Mara has not yet needed to ask Sable to wait for the bag."))
(setv story-type (connected-story "The Bag That Fell" street.id
 "Tom carries a bag beside Mara and Sable on School Brae. Mara owns Sable's lead and handles it herself. When the bag falls, Sable starts toward it; Mara has a chance to ask for a pause. Tom can pick it up and carry it or put it on a small table while he checks the bag. The choice matters to Tom, and neither person treats Sable's response as a promise about another day."
 "Watch the pause, then help Tom choose and carry out a safe way to deal with his bag."
 {"hand-end" #("bag-in-hand" "Tom carries his bag while Mara waits with Sable.") "table-end" #("bag-on-table" "Tom puts his bag on the table to check it while Mara waits with Sable.")}
 #((Beat "ask-mara" "ask-mara" mara.id
 "Mara comes to the public street with Sable close beside her. Tom stands nearby with his own small bag. ‘I am going to use Sable's lead,’ Mara says. ‘I keep hold of it myself. You can help us watch what happens, but please don't take it.’ Sable turns toward Tom's bag, curious about a sound from inside. Tom says there are only his own things in it."
 "Mara plans a short walk and will handle Sable's lead herself." :pattern "ask ?thing about the walk")
 (Beat "ask-tom" "ask-tom" tom.id
 "Tom lifts the bag by its handles. ‘I want to take this with me,’ he says. ‘The handles are together now, but if I put it down I want to check that my things stay inside.’ Mara says she can stop with Sable if Tom needs a moment. Tom asks you to watch the bag while he checks his grip; you agree without taking it from him."
 "Tom wants to carry and check his own bag." :after #("ask-mara") :pattern "ask ?thing about the bag")
 (Beat "permission" "permission" mara.id
 "Mara says she owns Sable's lead and will attach it herself. She is happy for you and Tom to watch and speak up if the bag needs attention. ‘Please leave the lead to me. If Sable starts after something, I can ask for a pause and watch how Sable responds.’ Tom agrees to wait until the lead is ready before they begin."
 "Mara agreed to attach and hold her own lead." :after #("ask-tom") :pattern "ask ?thing about the lead")
 (Beat "attach" "attach" mara.id
 "Mara brings Sable's lead from home and attaches it. She keeps the other end in her hand, without passing it to you or Tom. Sable stands beside her, looking at the street. Tom holds his bag while you check that there is room on the public path. Mara asks everyone to start slowly; she can stop if Sable needs a moment."
 "Mara attached and holds Sable's lead." :after #("permission") :reveal #(#(lead.id mara.id) #(clip sable.id) #(ground street.id) #(rest street.id) #(table street.id) #(bag tom.id) #(note None)) :pattern "ask ?thing to attach the lead")
 (Beat "drop-bag" "drop-bag" tom.id
 "One handle slips from Tom's hand, and his bag falls onto a clear patch beside the path. Tom stops; he does not reach across Sable for it. Sable turns toward the sound and begins one step toward the bag. Mara holds the lead and watches the dog rather than pulling the bag away. The bag is still on the ground."
 "Tom dropped his bag; Sable began to turn toward it." :after #("attach") :reveal #(#(bag ground)) :pattern "watch the bag fall with ?thing")
 (Beat "stop" "stop" mara.id
 "Mara says, ‘Sable, wait.’ Sable takes a short step, pauses, and looks back at her. Mara keeps the lead loose and gives Sable time to stand. Tom keeps his hands away from the bag for the moment. ‘That pause gives us time to decide,’ Mara says. ‘It is what happened now, not a promise that the same word will always work.’"
 "Mara spoke; Sable paused and looked back." :after #("drop-bag") :pattern "ask ?thing to speak to sable")
 (Beat "discuss" "discuss" tom.id
 "Tom looks at the bag from where he stands. One handle has fallen over the opening, but he cannot tell from here whether everything is inside. ‘I could pick it up and hold it,’ he says. ‘Or I could put it on that small table and check the opening before carrying it.’ Mara says she can stay with Sable while he does either, provided the dog has enough room."
 "Tom compared carrying the bag and checking it on the table." :after #("stop") :pattern "discuss the bag with ?thing")
 (Beat "choose-hand" "choose-hand" tom.id
 "Tom chooses to pick up the bag and hold it. He wants to keep his things close and check them later. Mara agrees to wait with Sable while he moves; she keeps the lead in her own hand. Tom has not picked up the bag yet. ‘Please tell me if Sable wants to move,’ he says. Mara says she will."
 "Tom chose to carry the bag; it is still on the ground." :after #("discuss") :group "bag-choice" :pattern "choose to carry the bag with ?thing")
 (Beat "take-bag" "take-bag" tom.id
 "Tom walks around Sable, reaches the bag from the other side, and picks it up by both handles. He holds it against his side. Sable watches him; Mara stays beside the dog and keeps the lead loose. ‘I haven't checked inside yet,’ Tom says. ‘I can do that when we get where we're going.’ The ground where the bag fell is clear."
 "Tom picked up and holds his bag; he has not checked inside." :after #("choose-hand") :reveal #(#(bag tom.id)) :pattern "recover the bag with ?thing")
 (Beat "hand-check" "hand-check" mara.id
 "Mara asks Tom whether he has room to carry the bag without it brushing Sable. He takes one short step and shows that he does. Sable stands, then turns toward Mara instead of the bag. Mara gives the dog a little room and waits for Tom to say he is ready. Nobody treats the earlier pause as proof of what will happen next."
 "Tom checked that he can carry the bag clear of Sable." :after #("take-bag") :pattern "check the carrying space with ?thing")
 (Beat "hand-end" "hand-end" tom.id
 "Tom keeps his bag in his hand for the walk and plans to check the contents later. Mara keeps Sable's lead; the dog stands beside her without being made to move on command. ‘Thank you for waiting while I picked it up,’ Tom says. Mara answers, ‘We can stop again if either of you needs time.’"
 "Tom carries the bag; Mara holds the lead." :after #("hand-check") :reveal #(#(note tom.id)) :pattern "finish with the carried bag with ?thing")
 (Beat "choose-table" "choose-table" tom.id
 "Tom chooses to put the bag on the small table. ‘I want to see inside before I carry it again,’ he says. Mara agrees to wait with Sable while he does that; she keeps the lead in her own hand. The bag is still on the ground. Tom points to the clear side of the table he intends to use."
 "Tom chose the table; the bag is still on the ground." :after #("discuss") :group "bag-choice" :pattern "choose to check the bag with ?thing")
 (Beat "place-bag" "place-bag" tom.id
 "Tom walks around Sable, reaches the bag from the other side, and lifts it onto the small table. He leaves the handles together and has not opened it yet. Sable watches his movement; Mara stays beside the dog with the lead loose. ‘Now I can check without putting my hands near Sable's feet,’ Tom says. The ground is clear."
 "Tom moved his bag from the ground to the table." :after #("choose-table") :reveal #(#(bag table)) :pattern "put the bag on the table with ?thing")
 (Beat "table-check" "table-check" tom.id
 "Tom opens the bag on the table and checks his own things. He finds them all still inside and brings the handles together again. Mara stays with Sable while he looks. ‘I wanted to know before we walked on,’ Tom says. ‘Now I do.’ Sable looks toward the open street, and Mara lets the dog stand without asking for another trick."
 "Tom checked his own bag on the table and closed it." :after #("place-bag") :pattern "check inside the bag with ?thing")
 (Beat "table-end" "table-end" tom.id
 "Tom leaves the checked bag on the table for a moment while he tells Mara what he found. Mara holds Sable's lead and says they can wait for Tom to take his bag when he is ready. Tom knows its contents were in place at the check; he does not claim that the bag can never fall again. Sable remains beside Mara."
 "The checked bag remains on the table while Tom reports." :after #("table-check") :reveal #(#(note table)) :pattern "finish with the checked bag with ?thing")
 (Beat "detail-next" "detail-next" tom.id
 "Tom says he wants to decide when to continue rather than be hurried by the fallen bag. ‘If I carry it, I can check the opening at our next stop. If I check it on the table, I will have to go back and pick it up before we walk on.’ Mara agrees that either takes time. She asks him to tell her when he is ready so she can look at Sable as well. Tom says that a short pause is easier to manage than reaching past the dog in a rush."
 "Tom explained the time each bag plan needs." :after #("discuss") :pattern "ask ?thing about continuing")
 (Beat "detail-owner" "detail-owner" mara.id "Mara says the lead is hers and she is holding it. She has not lent it to the visitor or to Tom." "Mara explained who holds the lead." :after #("attach") :pattern "ask ?thing who holds the lead")
 (Beat "detail-stop" "detail-stop" mara.id "Mara says she asked Sable to wait, then watched what the dog did. The pause allowed Tom to decide; it did not make the bag move or guarantee another pause." "Mara described the spoken stop." :after #("stop") :pattern "ask ?thing about the stop")
 (Beat "detail-witness" "detail-witness" tom.id "Tom says he saw Sable turn toward the falling bag and then look back at Mara after she spoke. He did not reach for the bag while that was happening." "Tom described what he saw." :after #("stop") :pattern "ask ?thing what he saw")
 (Beat "detail-bag" "detail-bag" tom.id "Tom says the bag belongs to him. He can decide whether to pick it up or check it on the table; neither choice requires the visitor to take it from him." "Tom explained his control of the bag." :after #("drop-bag") :pattern "ask ?thing who owns the bag")
 (Beat "detail-room" "detail-room" mara.id "Mara asks you to leave Sable a clear way to stand and turn. If the dog moves toward the bag again, she can stop and ask Tom to wait. She will watch the dog, not simply assume that a loose lead means there is no need to pay attention." "Mara explained how she watches for space." :after #("stop") :pattern "ask ?thing about the space")
 (Beat "detail-check" "detail-check" tom.id "Tom says seeing a closed bag is different from checking inside it. If he chooses to carry it first, he will not claim to know what happened to the contents during the fall." "Tom separated a closed bag from a checked bag." :after #("discuss") :pattern "ask ?thing about checking inside")
 ) :rooms [street.id road.id home.id] :closed [home.id] :cast {mara.id street.id tom.id street.id sable.id street.id} :props {lead.id mara.id bag tom.id ground None rest None table None clip None note None}
 :local {bag (Entity "feature" "Tom's bag" #("bag") "Tom's own bag has two handles.") ground (Entity "feature" "the clear patch" #("patch") "A clear patch beside the public path.") rest (Entity "feature" "the waiting place" #("waiting place") "A place beside the path where Sable has room to stand.") table (Entity "feature" "the small table" #("table") "A small table with room to put down Tom's bag.") clip (Entity "feature" "the lead clip" #("clip") "Mara attached the lead clip to Sable's collar.") note (Entity "feature" "the walk note" #("note") "A note of Tom's plan for his bag.")}
 :fixtures [lead.id bag ground rest table clip note] :open-holders {ground "on" table "on"} :aliases {mara.id #("mara") tom.id #("tom") sable.id #("sable") lead.id #("lead")}
 :answers {"where is sables lead" lead-place "what did mara agree" owner-plan "what happens to the bag" bag-state "what did sable do" stop-state "where is toms bag" (fn [w] (at-item w bag))} :village v))
(defclass SableLeadPause [story-type]
 (defn play-beat [self beat]
  (cond (= beat.id "detail-owner") (.play-beat (super) (beat._replace :reply (+ (owner-plan self) " " (lead-place self))))
   (= beat.id "detail-stop") (.play-beat (super) (beat._replace :reply (+ (stop-state self) " " (bag-state self))))
   True (.play-beat (super) beat))))
(setv story-type SableLeadPause)
(setv walkthroughs {"hand-end" #("ask mara about the walk" "ask tom about the bag" "ask mara about the lead" "ask mara to attach the lead" "watch the bag fall with tom" "ask mara to speak to sable" "discuss the bag with tom" "choose to carry the bag with tom" "recover the bag with tom" "check the carrying space with mara" "finish with the carried bag with tom")
 "table-end" #("ask mara about the walk" "ask tom about the bag" "ask mara about the lead" "ask mara to attach the lead" "watch the bag fall with tom" "ask mara to speak to sable" "discuss the bag with tom" "choose to check the bag with tom" "put the bag on the table with tom" "check inside the bag with tom" "finish with the checked bag with tom")})
(when (= __name__ "__main__") (when (in "--play" sys.argv) (play-connected story-type)))
