"Lena and Inez make room for Handel's walk."
(import sys)
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item play-connected])
(setv v (Village) dog (v.fact "hazelcross-handel") lead (v.fact "hazelcross-handel-lead") lena (v.fact "lena-vega") inez (v.fact "inez-vega") santi (v.fact "santi-vega") home (v.one dog.id "home") road (v.one home.id "street") lane (v.fact "clock-lane") cross (v.fact "cross-piece") stool "handel-snack-stool" plate "handel-snack-plate" food "handel-piece-of-bread" bag "handel-snack-bag" mark "handel-pause-mark" note "handel-walk-note")
(assert (= (dog.one "owner") lena.id))
(assert (= (dog.one "home") home.id))
(assert (= (get dog.fields "species") "dog"))
(assert (= (lead.one "owner") lena.id))
(assert (= (lead.one "used-with") dog.id))
(assert (lead.allowed? "lend" lena.id))
(assert (in inez.id (lena.targets "parent")))
(assert (in lena.id (santi.targets "parent")))
(assert (in lane.id (road.targets "joins")))
(assert (in cross.id (road.targets "joins")))
(setv entry-room road.id anchor-facts #("hazelcross-handel" "hazelcross-handel-lead" "lena-vega" "inez-vega" "santi-vega" home.id "hazel-crescent" "clock-lane" "cross-piece"))
(defn result [w] (cond (in "move-end" w.story) "Inez packed her bread away and Lena walked Handel toward Cross Piece; Santi stayed with Inez." (in "other-end" w.story) "Inez kept her bread on the plate, and Lena took Handel toward Clock Lane instead." True "Lena has not yet chosen how to continue Handel's walk."))
(defn observed [w] (if (in "heard-dog" w.story) "Handel turned toward the bread and stopped; Lena paused with the lead. The group did not need to decide what Handel was thinking." "Lena has not yet described what Handel did near the bread."))
(setv story-type (connected-story "Room for Handel to Pass" road.id
 "Lena is walking Handel on Hazel Crescent with her own lead. Inez and Santi have stopped for bread near the way toward Cross Piece. Handel turns toward the plate, so Lena pauses. Inez can pack her bread away to leave that way clear, or Lena can take Handel toward Clock Lane while Inez and Santi finish their snack."
 "Notice what Handel does, hear Inez's choice, and continue the walk with a clear plan."
 {"move-end" #("snack-packed" "Inez packed her snack and Handel walked toward Cross Piece.") "other-end" #("other-way" "Lena and Handel took the Clock Lane way.")}
 #((Beat "heard" "ask-walk" lena.id
 "On Hazel Crescent, Lena walks Handel on the lead she owns. Inez sits beside Santi with a plate of bread near the way to Cross Piece. Handel turns toward the plate and stops. Lena pauses, keeping the lead in her own hand, while Inez moves the plate closer to herself."
 "Handel turned toward the plate, and Lena paused." :reveal #(#(dog.id road.id) #(lead.id lena.id) #(stool road.id) #(plate stool) #(food plate) #(bag inez.id) #(mark road.id)) :pattern "ask ?thing about the walk")
 (Beat "heard-dog" "ask-handel" inez.id
 "Inez says she saw Handel look toward the bread. Lena says, 'I saw the turn and the stop too. We do not need to guess what Handel is thinking.' Santi keeps his hands beside the plate. Inez asks whether packing the snack or using another street would help."
 "The group described Handel's turn and stop." :after #("heard") :pattern "ask ?thing what handel did")
 (Beat "heard-santi" "ask-santi" santi.id
 "Santi says, 'Bread here,' and points to the plate. Inez says she can put it into her own bag if he is ready to pause his snack. Santi says he can finish it later. Lena adds that she can use the Clock Lane way if Inez would rather keep the plate out."
 "Santi and Inez can pause their snack or keep it out." :after #("heard-dog") :pattern "ask ?thing about the bread")
 (Beat "hear-choice" "ask-choice" inez.id
 "Inez says she is willing to pack the bread if Lena and Handel want the Cross Piece way. She can instead keep the plate and finish with Santi while Lena uses Clock Lane. Lena will hold the lead herself and give Handel time to move; no one needs to pull the dog toward the plate."
 "Inez offered two ways to make room." :after #("heard-santi") :pattern "ask ?thing about the two ways")
 (Beat "pack-choice" "pack-snack" inez.id
 "Inez asks Santi once more if he is ready to pause. He nods. She puts the bread and plate into her bag and closes it. Santi stays beside her at the stool. Lena keeps Handel at the pause mark until the snack is put away."
 "Inez packed the bread with Santi's agreement." :after #("hear-choice") :group "plan" :reveal #(#(food plate) #(plate bag)) :pattern "pack the snack with ?thing")
 (Beat "check-clear" "check-clear" lena.id
 "Lena looks along the Cross Piece side. The plate is in Inez's closed bag, and the way is clear. Handel turns away from the stool and stands beside Lena. She says she will start slowly and let the dog move with her rather than pulling toward the place where the bread was."
 "Lena checked the Cross Piece way after the snack was packed." :after #("pack-choice") :pattern "check the clear way with ?thing")
 (Beat "mark-snack" "mark-snack" inez.id
 "Inez sets a small note on the stool: the bread is in her bag for Santi to finish later. Santi points to the bag and says, 'Later.' Lena thanks them and checks that the note stays clear of the way. The note records their plan; it does not mean Santi has finished eating."
 "Inez marked where the paused snack is kept." :after #("check-clear") :reveal #(#(note stool)) :pattern "mark the paused snack with ?thing")
 (Beat "walk-cross" "walk-cross" lena.id
 "Lena walks with Handel toward Cross Piece, holding her lead. Handel moves beside her past the place where Inez sat. Inez and Santi stay on Hazel Crescent with the packed snack. Lena thanks them for making room and says they can finish it now."
 "Lena and Handel went to Cross Piece." :after #("check-clear") :reveal #(#(lena.id cross.id) #(dog.id cross.id)) :pattern "walk to cross piece with ?thing")
 (Beat "move-end" "finish-move" lena.id
 "At Cross Piece, Handel pauses beside Lena. The lead is still in her hand. Inez and Santi remain on Hazel Crescent with their bread packed in her bag; the dog did not take it. Lena says the group made a little space for the walk while letting Handel pause and look."
 "Lena and Handel continued after the snack was packed." :after #("walk-cross") :pattern "finish the clear walk with ?thing")
 (Beat "other-choice" "choose-other" lena.id
 "Lena chooses the Clock Lane way so Inez and Santi can keep their snack out. Inez leaves the bread on her plate and moves it onto the stool beside her. Lena waits until Handel turns toward her, then points herself toward the other street."
 "Lena chose the Clock Lane way while the snack stays out." :after #("hear-choice") :group "plan" :pattern "choose clock lane with ?thing")
 (Beat "check-other" "check-other" inez.id
 "Inez checks that Santi is seated beside her and the plate stays on the stool. Lena says she has room to walk Handel toward Clock Lane without passing the plate. Santi waves. Inez says they will finish the snack here; no one has packed it or given it to Handel."
 "Inez and Santi stayed with the plate." :after #("other-choice") :pattern "check the snack place with ?thing")
 (Beat "walk-lane" "walk-lane" lena.id
 "Lena and Handel walk toward Clock Lane. Lena holds her own lead, and Handel moves with her away from the snack place. Inez and Santi stay on Hazel Crescent with the bread on the plate. The group did not need to decide whether Handel wanted the food."
 "Lena and Handel went to Clock Lane." :after #("check-other") :reveal #(#(lena.id lane.id) #(dog.id lane.id)) :pattern "walk to clock lane with ?thing")
 (Beat "other-end" "finish-other" lena.id
 "On Clock Lane, Handel stands beside Lena and looks along the street. Lena still holds the lead. Inez and Santi can finish the snack at their stool on Hazel Crescent. Lena took a different route; the bread stayed out, and the dog did not take it."
 "Lena and Handel continued by the other street." :after #("walk-lane") :pattern "finish the other walk with ?thing")
 (Beat "detail-lead" "detail-lead" lena.id "Lena owns Handel's lead and uses it for walks. She is holding it herself. She can lend it, but there is no need to give it to the visitor for this plan. Inez says she will keep her own bag and plate while Lena stays responsible for the dog." "They discussed lead." :after #("hear-choice") :pattern "ask ?thing about the lead")
 (Beat "detail-look" "detail-look" inez.id "Inez says Handel turned toward the plate and stopped. She cannot say from that alone what the dog intended. Lena says it was enough to pause and make room. Santi keeps his hands next to the plate while the adults decide what to do with the snack and the walk." "They discussed look." :after #("hear-choice") :pattern "ask ?thing about the turn")
 (Beat "detail-bread" "detail-bread" santi.id "Santi points to the bread and says, 'Later.' Inez asks if he is willing to pause the snack while it goes in her bag. He nods. Inez says he may finish it later if they choose that plan; she does not give it to Handel or assume Santi wants to throw it away." "They discussed bread." :after #("hear-choice") :pattern "ask ?thing about keeping bread")
 (Beat "detail-bag" "detail-bag" inez.id "Inez shows her bag, which has room for the plate and bread. She can close it after packing the snack. The bag belongs to her, and she will keep it while Lena walks Handel. If Lena chooses Clock Lane instead, the bag can stay with Inez and the plate can stay out." "They discussed bag." :after #("hear-choice") :pattern "ask ?thing about her bag")
 (Beat "detail-cross" "detail-cross" lena.id "Lena points toward Cross Piece, one of the streets joining Hazel Crescent. If Inez packs the snack, Lena can check that way and walk Handel past the stool. The choice gives her the route she first planned but asks Inez and Santi to pause their snack." "They discussed cross." :after #("hear-choice") :pattern "ask ?thing about cross piece")
 (Beat "detail-lane" "detail-lane" lena.id "Lena points toward Clock Lane, another street joining Hazel Crescent. Taking it means changing the planned route, but Inez and Santi can finish their snack without packing it. Lena says the choice is about making space today, not a rule that Handel cannot use Cross Piece." "They discussed lane." :after #("hear-choice") :pattern "ask ?thing about clock lane")
 (Beat "detail-stool" "detail-stool" inez.id "Inez put the plate on a small stool beside her. She can keep it there while Santi eats or put the plate into her bag. Santi stays beside her in either plan. The stool is not a place for Handel to take food, and Inez keeps her own things under her care." "They discussed stool." :after #("hear-choice") :pattern "ask ?thing about the stool")
 (Beat "detail-pause" "detail-pause" lena.id "Lena says she stopped when Handel stopped. She can wait at the mark until the group has made a little room. Pausing does not require pulling the dog or moving the plate herself. Inez can decide what to do with her own snack, and Lena can decide which way to walk." "They discussed pause." :after #("hear-choice") :pattern "ask ?thing about pausing")
 (Beat "detail-santi" "detail-santi" inez.id "Inez says Santi is with her for the snack while Lena walks Handel. She asks him before packing the food, and he says he can have it later. If Lena chooses the other way, Inez and Santi can stay at the stool and finish. In both plans he stays with Inez." "They discussed santi." :after #("hear-choice") :pattern "ask ?thing about santi")
 (Beat "detail-dog" "detail-dog" lena.id "Lena says Handel is her dog and lives with her. The dog turned toward the plate, but Lena does not claim to know whether that was because of the bread. She will keep the lead and watch Handel as they move. Handel can pause; nobody needs to hurry past the food." "They discussed dog." :after #("hear-choice") :pattern "ask ?thing about handel")
 (Beat "detail-choice" "detail-choice" inez.id "Inez says packing lets Lena use the Cross Piece way but delays Santi's snack. Taking Clock Lane lets the snack stay out but changes Lena's route. Both are possible. Lena thanks her for offering rather than deciding for her, and asks Santi before they pack anything." "They discussed choice." :after #("hear-choice") :pattern "ask ?thing what each way changes")
 (Beat "detail-after" "detail-after" lena.id "Lena says neither plan requires the visitor to take the lead or carry the bread. Inez can open her bag and finish the snack later if it is packed. If it stays out, Lena and Handel will already be on the other street. The group can remember what each person agreed to." "They discussed after." :after #("hear-choice") :pattern "ask ?thing about after the walk")
 ) :rooms [road.id lane.id cross.id] :cast {lena.id road.id inez.id road.id santi.id road.id dog.id road.id}
 :props {lead.id lena.id stool None plate None food None bag None mark None note None}
 :local {stool (Entity "feature" "the snack stool" #("stool") "A small stool beside Inez and Santi.") plate (Entity "feature" "Inez's snack plate" #("plate") "Inez's plate holds the bread.") food (Entity "item" "the piece of bread" #("bread") "Bread Inez and Santi are sharing.") bag (Entity "feature" "Inez's snack bag" #("snack bag") "Inez's bag can hold the plate and bread.") mark (Entity "feature" "the pause mark" #("pause mark") "A clear place where Lena paused with Handel.") note (Entity "item" "the walk note" #("walk note") "A note of the plan the group chose.")}
 :fixtures [lead.id stool plate food bag mark note] :open-holders {stool "on" plate "on" bag "in"} :aliases {lena.id #("lena") inez.id #("inez") santi.id #("santi") dog.id #("handel")}
 :answers {"how did handel continue" result "what did handel do" observed "where is handel" (fn [w] (at-item w dog.id)) "where is the bread" (fn [w] (at-item w food)) "where is the lead" (fn [w] (at-item w lead.id))} :village v))
(setv walkthroughs {"move-end" #("ask lena about the walk" "ask inez what handel did" "ask santi about the bread" "ask inez about the two ways" "pack the snack with inez" "check the clear way with lena" "walk to cross piece with lena" "go to cross piece" "finish the clear walk with lena") "other-end" #("ask lena about the walk" "ask inez what handel did" "ask santi about the bread" "ask inez about the two ways" "choose clock lane with lena" "check the snack place with inez" "walk to clock lane with lena" "go to clock lane" "finish the other walk with lena")})
(setv optional-walkthroughs {"move-end" #("ask lena about the walk" "ask inez what handel did" "ask santi about the bread" "ask inez about the two ways" "ask lena about the lead" "ask inez about the turn" "ask santi about keeping bread" "ask inez about her bag" "ask lena about cross piece" "ask lena about clock lane" "ask inez about the stool" "ask lena about pausing" "ask inez about santi" "ask lena about handel" "ask inez what each way changes" "ask lena about after the walk" "pack the snack with inez" "check the clear way with lena" "mark the paused snack with inez" "walk to cross piece with lena" "go to cross piece" "finish the clear walk with lena")})
(when (and (= __name__ "__main__") (in "--play" sys.argv)) (play-connected story-type))
