"William's Quiet Room"
(import sys)
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.rules [RuleError])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story play-connected at-item])
(setv v (Village) cat (v.fact "birchfield-william") mae (v.one cat.id "owner") home (v.one cat.id "home") rise (v.one home.id "street") pavilion (v.fact "kite-field-pavilion") erin (v.fact "erin-cole") anwar (v.fact "anwar-hess") brush (v.fact "birchfield-william-brush") box "william-care-box" bowl "william-care-water" picture "william-care-picture" table "william-care-table")
(assert (= "family" (get home.fields "access"))) (assert (= "public" (get pavilion.fields "access"))) (assert (= rise.id (pavilion.one "street"))) (assert (= mae.id (erin.one "parent"))) (assert (in anwar.id (mae.targets "neighbor"))) (assert (= mae.id (brush.one "owner")))
(defn care [w] (cond (in "leave-with-anwar" w.story) "Mae stays at home with William and its water bowl; Anwar accompanied Erin." (in "leave-with-mae" w.story) "Anwar stays at home with William and its water bowl; Mae accompanied Erin." (in "choose-stay" w.story) "Mae agreed to stay with William; Anwar and Erin have not yet left." (in "choose-go" w.story) "Anwar agreed to stay with William; Mae and Erin have not yet left." (in "check-water" w.story) "Mae checked the water and has not yet chosen who stays." True "Mae has not yet completed the water check."))
(defn visit [w] (cond (in "show-with-anwar" w.story) "Erin has shown her picture at the pavilion with Anwar; Mae remains at home." (in "show-with-mae" w.story) "Erin has shown her picture at the pavilion with Mae; Anwar remains at home." (in "leave-with-anwar" w.story) "Anwar accompanied Erin to the pavilion; the picture has not yet been set out." (in "leave-with-mae" w.story) "Mae accompanied Erin to the pavilion; the picture has not yet been set out." True "Erin has not yet visited the pavilion with the picture."))
(defn cat-answer [w] (if (in "set-up" w.story) "William was resting in its open box when checked. It is free to move; no future position or drinking is promised." "Mae has not yet checked William's resting place."))
(setv base (connected-story "William's Quiet Room" rise.id
 "Mae promised to accompany Erin to show a picture, but also wants to check her cat William at home. Anwar can accompany Erin or stay quietly with William. Mae chooses after checking the cat and speaking with both people."
 "Check William's water and make an agreed plan for the care and the picture visit."
 {"finish-stay" #("finish-stay" "Mae stays with William while Anwar accompanies Erin.") "finish-go" #("finish-go" "Anwar stays with William while Mae accompanies Erin.")}
 #(
 (Beat "ask-mae" "ask-mae" mae.id
  "Mae cares for William, her cat. She promised to accompany Erin to the public Kite Field Pavilion to show Erin's picture. Before they leave, Mae wants to check William's water and whether the cat is resting comfortably at home. Anwar offers to listen to the plan rather than deciding who should stay."
  "Mae cares for William, her cat." :pattern "ask ?thing about william")
 (Beat "ask-erin" "ask-erin" erin.id
  "Erin says she would like someone to come with her to the pavilion and help her set out her own picture. She had hoped that person would be Mae. If Mae needs to stay with William, Erin is willing to go with Anwar instead, provided he agrees. Erin keeps the picture; she is not giving it away."
  "Erin says she would like someone to come with her to the pavilion and help her set out her own picture." :pattern "ask ?thing about the picture visit" :after #("ask-mae"))
 (Beat "ask-anwar" "ask-anwar" anwar.id
  "Anwar says he can accompany Erin to the pavilion, or, if Mae asks and invites him, remain with William while Mae goes with Erin. He does not expect to handle the cat or the brush. He can sit nearby and leave William free to rest. Mae keeps responsibility for deciding whether to leave the cat in his care."
  "Anwar says he can accompany Erin to the pavilion, or, if Mae asks and invites him, remain with William while Mae goes with Erin." :pattern "ask ?thing about helping mae" :after #("ask-erin"))
 (Beat "invite" "invite" mae.id
  "Mae invites the visitor and Anwar into her family home for one short supervised visit to check William's water. Erin is already welcome at home. Mae says the visit does not grant permission to take William's brush or make the cat come close. Leaving ends the visitor's invitation to this private home."
  "Mae invites the visitor and Anwar into her family home for one short supervised visit to check William's water." :pattern "ask ?thing for a care visit" :after #("ask-anwar") :reveal #(#(mae.id home.id) #(erin.id home.id) #(anwar.id home.id)))
 (Beat "set-up" "set-up" mae.id
  "Inside, Mae points to William resting in an open box in a quiet place. The cat remains free to move and is not held there. Mae sets a separate clean water bowl nearby, within the cat's reach but not in the doorway. Erin keeps her own picture. The brush remains at its home hook; nobody is brushing William."
  "Inside, Mae points to William resting in an open box in a quiet place." :pattern "check williams resting place with ?thing" :after #("invite") :reveal #(#(box home.id) #(cat.id box) #(bowl home.id) #(picture erin.id)))
 (Beat "check-water" "check-water" mae.id
  "Mae looks in the actual bowl and adds fresh water from a small jug. The bowl remains beside William's resting place. William stays in the box during this check; the cat has not been made to drink, and one quiet moment cannot predict what it will do later. Mae says she can now decide who stays while Erin goes out."
  "Mae looks in the actual bowl and adds fresh water from a small jug." :pattern "check williams water with ?thing" :after #("set-up"))
 (Beat "ask-erin-plan" "ask-erin-plan" erin.id
  "Erin says she still wants Mae to see her picture at the pavilion, but can show it with Anwar if Mae stays. She agrees to have Anwar accompany her for this visit, not to go alone. She will carry her own picture and choose where to set it out. Mae listens before making a plan."
  "Erin says she still wants Mae to see her picture at the pavilion, but can show it with Anwar if Mae stays." :pattern "ask ?thing about going with anwar" :after #("check-water"))
 (Beat "ask-anwar-plan" "ask-anwar-plan" anwar.id
  "Anwar says he can sit in the room while Mae accompanies Erin. He will keep the door shut, leave the water bowl accessible, and let William choose whether to approach. He will not brush or carry the cat. Mae says a quiet room is not a promise that William will remain in the box."
  "Anwar says he can sit in the room while Mae accompanies Erin." :pattern "ask ?thing about staying with william" :after #("ask-erin-plan"))
 (Beat "discuss" "discuss" mae.id
  "Mae repeats both agreed possibilities. She can stay with William while Anwar accompanies Erin, and make a later visit with Erin herself. Or she can ask Anwar to stay in the room with William while she accompanies Erin as promised. Erin and Anwar agree to either plan. The picture belongs to Erin and the brush stays at home."
  "Mae repeats both agreed possibilities." :pattern "discuss the care and visit with ?thing" :after #("ask-anwar-plan"))
 (Beat "choose-stay" "choose-stay" mae.id
  "Mae chooses to stay in the room with William. Erin agrees to go with Anwar and carries her own picture. Mae asks Erin to show her the picture at the pavilion on another visit; no later visit is claimed now. Anwar agrees to accompany Erin today. William remains free to leave its box."
  "Mae chooses to stay in the room with William." :pattern "choose to stay with william with ?thing" :after #("discuss") :group "choice")
 (Beat "leave-with-anwar" "leave-with-anwar" anwar.id
  "Anwar accompanies Erin from the family home to the public Kite Field Pavilion on Kite Rise. Erin carries her own picture. Mae remains at home with William and the water bowl; the cat is not moved or handled. The visitor can follow the public street to the pavilion after leaving the family home."
  "Anwar accompanies Erin from the family home to the public Kite Field Pavilion on Kite Rise." :pattern "escort erin with ?thing" :after #("choose-stay") :reveal #(#(anwar.id pavilion.id) #(erin.id pavilion.id)))
 (Beat "show-with-anwar" "show-with-anwar" erin.id
  "At the pavilion Erin sets her own picture on a clear table and points it out to Anwar. He stays with her for the visit as agreed. Mae remains at home with William and will need a separate later visit if Erin wants to show her the picture there. Erin has shown the actual picture; she has not given it to Anwar."
  "At the pavilion Erin sets her own picture on a clear table and points it out to Anwar." :pattern "show the picture with anwar and ?thing" :after #("leave-with-anwar") :reveal #(#(table pavilion.id) #(picture table)))
 (Beat "finish-stay" "finish-stay" anwar.id
  "Anwar checks that Erin's picture is on the pavilion table and that Erin can take it back when she chooses. He accompanied her, while Mae stayed at home with William and the water bowl. Neither person claims Mae has already seen the picture at the pavilion. William remains free to rest or move at home."
  "Anwar checks that Erin's picture is on the pavilion table and that Erin can take it back when she chooses." :pattern "finish the pavilion visit with ?thing" :after #("show-with-anwar") :group "ending")
 (Beat "choose-go" "choose-go" mae.id
  "Mae asks Anwar to remain in the room with William while she accompanies Erin. Anwar agrees to the quiet care he described; Mae accepts his help and remains responsible for her cat. Erin keeps her picture. William is still free to move, and the brush is not part of the plan."
  "Mae asks Anwar to remain in the room with William while she accompanies Erin." :pattern "ask anwar to stay with william with ?thing" :after #("discuss") :group "choice")
 (Beat "leave-with-mae" "leave-with-mae" mae.id
  "Mae accompanies Erin from the family home to the public Kite Field Pavilion on Kite Rise. Erin carries her own picture. Anwar remains in the room with William and the accessible water bowl. He sits nearby without handling the cat. The visitor can follow the public street after leaving the family home."
  "Mae accompanies Erin from the family home to the public Kite Field Pavilion on Kite Rise." :pattern "accompany erin with ?thing" :after #("choose-go") :reveal #(#(mae.id pavilion.id) #(erin.id pavilion.id)))
 (Beat "show-with-mae" "show-with-mae" erin.id
  "At the pavilion Erin sets her own picture on a clear table and points it out to Mae. Mae looks at it with Erin, keeping the promise she made. Anwar remains at home with William under the agreed care plan. Erin has shown the actual picture; she has not given it to Mae."
  "At the pavilion Erin sets her own picture on a clear table and points it out to Mae." :pattern "show the picture with mae and ?thing" :after #("leave-with-mae") :reveal #(#(table pavilion.id) #(picture table)))
 (Beat "finish-go" "finish-go" mae.id
  "Mae checks that Erin's picture is on the pavilion table and that Erin can take it back when she chooses. Mae accompanied Erin and saw it there; Anwar stayed at home with William and the water bowl. The cat was not carried to the pavilion or required to approach anyone."
  "Mae checks that Erin's picture is on the pavilion table and that Erin can take it back when she chooses." :pattern "finish the shared pavilion visit with ?thing" :after #("show-with-mae") :group "ending")
 (Beat "ask-brush" "ask-brush" mae.id
  "Mae says William's brush belongs to her and stays on its hook at home. She can lend or move it, but has not offered it for this visit. Neither plan requires anyone to brush William. The cat can rest without being asked to come close, and the visitor cannot take the brush."
  "Mae says William's brush belongs to her and stays on its hook at home." :pattern "ask ?thing about williams brush" :after #("set-up"))
 (Beat "ask-cat" "ask-cat" mae.id
  "Mae says William was resting in the open box when they checked, with fresh water nearby. That observation does not promise it will stay there or drink. The door will stay closed and whoever remains can sit quietly without taking hold of the cat. Mae will choose who stays before anyone leaves."
  "Mae says William was resting in the open box when they checked, with fresh water nearby." :pattern "ask ?thing about williams choice" :after #("check-water"))
 ) :rooms [rise.id home.id pavilion.id] :cast {mae.id rise.id erin.id rise.id anwar.id rise.id cat.id home.id} :props {brush.id home.id box None bowl None picture None table None}
 :local {box (Entity "feature" "William's open rest box" #("rest box" "box") "The open resting place where William was seen.") bowl (Entity "feature" "William's water bowl" #("water bowl" "bowl") "A separate bowl for William's fresh water.") picture (Entity "feature" "Erin's picture" #("erin picture" "picture") "Erin's own picture for the pavilion visit.") table (Entity "feature" "the pavilion picture table" #("picture table" "table") "A clear table for Erin's picture.")}
 :fixtures [brush.id box bowl picture table] :open-holders {box "in" table "on"} :aliases {mae.id #("mae") erin.id #("erin") anwar.id #("anwar") cat.id #("william") brush.id #("william brush")} :answers {"who stays with william" care "who saw erins picture" visit "where is william" cat-answer "where is erins picture" (fn [w] (at-item w picture))} :village v))
(defclass WilliamCare [base]
 (defn before-travel [self room] (when (= room home.id) (when (not (in "invite" self.story)) (raise (RuleError "Mae must invite you for the short care visit first."))) (when (in home.id self.visited) (raise (RuleError "The supervised family visit has ended.")))) (.before-travel (super) room))
 (defn beat-blocker [self beat] (or (when (and (in beat.id #("leave-with-anwar" "leave-with-mae")) (not (or (in "choose-stay" self.story) (in "choose-go" self.story)))) "Mae must agree who stays before anyone leaves.") (.beat-blocker (super) beat)))
 (defn play-beat [self beat] (cond
  (and (= beat.id "ask-cat") (or (in "choose-stay" self.story) (in "choose-go" self.story))) (.play-beat (super) (beat._replace :reply (+ (cat-answer self) " " (care self))))
  True (.play-beat (super) beat)))
 (defn description [self item] (cond (= item bowl) (if (in "check-water" self.story) "Mae checked the bowl and added fresh water; it remains beside William's resting place." "The separate water bowl has not yet been checked.") True (.description (super) item))))
(setv story-type WilliamCare entry-room rise.id anchor-facts #("birchfield-william" "birchfield-william-brush" "birchfield-23-kite-rise" "kite-rise" "kite-field-pavilion" "mae-cole" "erin-cole" "anwar-hess")
 walkthroughs {"finish-stay" #("ask mae about william" "ask erin about the picture visit" "ask anwar about helping mae" "ask mae for a care visit" "go to 23 kite rise" "check williams resting place with mae" "check williams water with mae" "ask erin about going with anwar" "ask anwar about staying with william" "discuss the care and visit with mae" "choose to stay with william with mae" "escort erin with anwar" "go to kite rise" "go to kite field pavilion" "show the picture with anwar and erin" "finish the pavilion visit with anwar") "finish-go" #("ask mae about william" "ask erin about the picture visit" "ask anwar about helping mae" "ask mae for a care visit" "go to 23 kite rise" "check williams resting place with mae" "check williams water with mae" "ask erin about going with anwar" "ask anwar about staying with william" "discuss the care and visit with mae" "ask anwar to stay with william with mae" "accompany erin with mae" "go to kite rise" "go to kite field pavilion" "show the picture with mae and erin" "finish the shared pavilion visit with mae")})
(setv optional-walkthroughs {"finish-stay" #("ask mae about william" "ask erin about the picture visit" "ask anwar about helping mae" "ask mae for a care visit" "go to 23 kite rise" "check williams resting place with mae" "ask mae about williams brush" "check williams water with mae" "ask mae about williams choice" "ask erin about going with anwar" "ask anwar about staying with william" "discuss the care and visit with mae" "choose to stay with william with mae" "escort erin with anwar" "go to kite rise" "go to kite field pavilion" "show the picture with anwar and erin" "finish the pavilion visit with anwar")})
(when (and (= __name__ "__main__") (in "--play" sys.argv)) (play-connected story-type))
