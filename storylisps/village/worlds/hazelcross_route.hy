"A route with time for one stop before the lodge."
(import sys)
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item play-connected])
(setv village (Village) start (village.fact "hazel-crescent") clock (village.fact "clock-lane")
      cross (village.fact "cross-piece") long (village.fact "long-paddock") lodge (village.fact "paddock-lodge")
      fitting (village.fact "clock-lane-fitting-shop") cafe (village.fact "cross-piece-cafe")
      pio (village.fact "pio-kish") rosa (village.fact "rosa-dale") deniz (village.fact "deniz-lowe")
      card "route-visit-card" cloth "route-cloth-sample" picture "route-picture-sample")
(assert (in clock.id (start.targets "joins")))
(assert (in cross.id (start.targets "joins")))
(assert (in long.id (clock.targets "joins")))
(assert (in long.id (cross.targets "joins")))
(assert (= (fitting.one "street") clock.id))
(assert (= (cafe.one "street") cross.id))
(assert (= (lodge.one "street") long.id))
(assert (= (get fitting.fields "access") "public"))
(assert (= (get cafe.fields "access") "public"))
(assert (= (get lodge.fields "access") "public"))
(assert (lodge.allowed? "manage" pio.id))
(setv entry-room start.id anchor-facts #("hazel-crescent" "clock-lane" "cross-piece" "long-paddock" "paddock-lodge" "clock-lane-fitting-shop" "cross-piece-cafe" "pio-kish" "rosa-dale" "deniz-lowe"))
(defn outcome [w]
 (cond (in "cloth-finished" w.story) "Pio went by Clock Lane, checked Rosa's cloth, and brought its sample to Long Paddock. Deniz's picture remains for another visit."
       (in "picture-finished" w.story) "Pio went by Cross Piece, checked Deniz's picture, and brought its sample to Long Paddock. Rosa's cloth remains for another visit."
       True "Pio has not yet reached the lodge with a sample."))
(defn route-facts [w] "Hazel Crescent joins Clock Lane and Cross Piece. Each of those streets joins Long Paddock, where Paddock Lodge stands.")
(setv story-type
 (connected-story "One Stop on the Way" start.id
  "Pio is going from Hazel Crescent to Paddock Lodge on Long Paddock. Rosa has a cloth sample on Clock Lane; Deniz has a picture sample on Cross Piece. Both want his view before a later gathering. Pio has time to stop at one place on the way and will tell the other person when he can return."
  "Check the two real routes, choose a stop, and take that sample to the lodge."
  {"cloth-finished" #("cloth-at-lodge" "Pio brought Rosa's checked cloth sample to the lodge.") "picture-finished" #("picture-at-lodge" "Pio brought Deniz's checked picture sample to the lodge.")}
  #((Beat "heard" "ask-trip" pio.id
      "Pio points toward Clock Lane and Cross Piece. ‘Both join Long Paddock, where the lodge is. Rosa wants me to look at cloth near the fitting shop; Deniz wants me to look at a picture near the cafe. I have time for one stop on the way, not both.’ He asks you to help him check the street names before choosing."
      "Pio can make one stop before reaching the lodge." :pattern "ask ?thing about the trip")
    (Beat "check-routes" "check-routes" pio.id
      "You trace the two routes on a card. Hazel Crescent joins Clock Lane, which joins Long Paddock. Hazel Crescent also joins Cross Piece, which joins Long Paddock. Pio points out the public fitting shop on Clock Lane and the public cafe on Cross Piece. Neither route requires entering a private home."
      "Both named streets offer a real connection to Long Paddock." :after #("heard") :reveal #(#(card start.id)) :pattern "check the routes with ?thing")
    (Beat "ask-clock-detail" "ask-clock-detail" pio.id
      "Pio traces Hazel Crescent to Clock Lane, then Long Paddock. Rosa will be near the public fitting shop on Clock Lane with the cloth. He will not need to go into a private home to see her. The route card names both streets so a reader does not confuse the stop with the final place."
      "Clock Lane connects Hazel Crescent to Long Paddock." :after #("check-routes") :pattern "ask ?thing about clock lane")
    (Beat "ask-cross-detail" "ask-cross-detail" pio.id
      "Pio traces Hazel Crescent to Cross Piece, then Long Paddock. Deniz will be near the public cafe with the picture. Pio will not claim to have seen it until he reaches that stop. He writes Cross Piece on the card beside the other route and leaves the choice open."
      "Cross Piece also connects Hazel Crescent to Long Paddock." :after #("check-routes") :pattern "ask ?thing about cross piece")
    (Beat "ask-lodge-detail" "ask-lodge-detail" pio.id
      "Pio looks after Paddock Lodge, a public place on Long Paddock. He wants to reach it before the later gathering and leave the sample where the group can see it. A person can still use the lodge while he works; the sample will not be left across the public entrance."
      "Pio is going to the public lodge he manages." :after #("check-routes") :pattern "ask ?thing about the lodge")
    (Beat "ask-one-detail" "ask-one-detail" pio.id
      "Pio says each stop needs a real look and a conversation. He could hurry past both, but would not give either sample the attention its owner asked for. He has time for one before the lodge. The other visit can be arranged later rather than marked as done without a look."
      "Pio has time for one full stop before the lodge." :after #("check-routes") :pattern "ask ?thing why one stop")
    (Beat "ask-cloth-detail" "ask-cloth-detail" pio.id
      "Rosa asked Pio to look at both sides of a small cloth sample. He has not seen it yet, so he does not claim to know whether its edge is folded. If he chooses Clock Lane, he will ask Rosa to show him and take the sample only after she agrees. A note on the card will name the actual stop."
      "Rosa’s cloth has not yet been checked." :after #("check-routes") :pattern "ask ?thing about the cloth")
    (Beat "ask-picture-detail" "ask-picture-detail" pio.id
      "Deniz asked Pio to look at a small picture sample. He does not know what is on its back until Deniz shows him. If he chooses Cross Piece, he will ask before taking the sample. The card can say the picture was checked only after that visit."
      "Deniz’s picture has not yet been checked." :after #("check-routes") :pattern "ask ?thing about the picture")
    (Beat "ask-other-detail" "ask-other-detail" pio.id
      "Pio says the person whose sample waits should know, not discover a blank card later. He will tell them the visit must happen another time. He does not promise a new hour before checking it. The group will not mark the untouched sample as checked just to make the plan look complete."
      "The unchosen visit will be named as waiting for another time." :after #("check-routes") :pattern "ask ?thing about the other visit")
    (Beat "ask-card-detail" "ask-card-detail" pio.id
      "The card has two route names and one blank place for the stop Pio actually makes. It can travel with the sample. Pio asks you to read it with him before leaving, so Clock Lane is not mistaken for Cross Piece. The card is not a ticket and does not reserve either public place."
      "The card will record one real stop, not reserve a place." :after #("check-routes") :pattern "ask ?thing about the card")
    (Beat "ask-fit-detail" "ask-fit-detail" pio.id
      "The fitting shop is public and stands on Clock Lane. Rosa can meet Pio outside with her sample; he need not enter the shop to receive it. Pio says the stop is to look at a small piece of cloth, not to take a shop tool. Rosa remains free to keep anything she has not offered."
      "Rosa’s stop is outside the public fitting shop." :after #("check-routes") :pattern "ask ?thing about the fitting shop")
    (Beat "ask-cafe-detail" "ask-cafe-detail" pio.id
      "The cafe is public and stands on Cross Piece. Deniz can show the picture outside, leaving the entrance clear for customers. Pio asks whether a look at the sample proves a whole display is ready. “No,” he says after thinking. “I can only report what I saw on this piece.”"
      "Deniz’s stop is outside the public cafe." :after #("check-routes") :pattern "ask ?thing about the cafe")
    (Beat "ask-walk-detail" "ask-walk-detail" pio.id
      "Pio will take the named street to Long Paddock after the chosen stop. He does not need to cross through either shop. He will keep the sample flat and stop if someone needs the path. The route card does not claim that he checked the other street during this trip."
      "Pio will use public streets and carry only the chosen sample." :after #("check-routes") :pattern "ask ?thing about walking")
    (Beat "ask-future-detail" "ask-future-detail" pio.id
      "Pio wants one checked sample at the lodge for a later gathering. He can explain which one he saw and what still needs a visit. A sample helps people discuss an idea, but is not the whole finished item. He leaves the card blank until the chosen owner shows him the actual piece."
      "The lodge will get one checked sample, not a claim about a whole item." :after #("check-routes") :pattern "ask ?thing about the gathering")
    (Beat "ask-choose-detail" "ask-choose-detail" pio.id
      "Pio says the cloth route gives him a real look at Rosa’s fold, while Deniz’s picture remains unseen. The picture route gives him a look at the picture while the cloth waits. He asks you to choose with him after checking both street names. Either way, he will tell the other person what is waiting."
      "Each route gives Pio one look and leaves the other for later." :after #("check-routes") :pattern "ask ?thing what he gives up")
    (Beat "choice" "ask-choice" pio.id
      "Pio says he can check Rosa's cloth and carry its sample, or check Deniz's picture and carry that sample. He cannot promise a full visit to both before the lodge. He will tell the person whose stop is saved that the sample has not been checked today. The card has one blank place for the stop he actually makes."
      "Pio can take one checked sample and must save the other visit." :after #("check-routes") :pattern "ask ?thing which stop to make")
    (Beat "cloth-choice" "choose-cloth" pio.id
      "Pio chooses Clock Lane and sends word to Deniz that her picture will wait for another visit. He takes the route card and walks toward the public fitting shop. Rosa waits on Clock Lane with a small cloth sample; Pio will ask her before taking it."
      "Pio chose Rosa's cloth stop and saved Deniz's picture visit." :after #("choice") :group "stop" :reveal #(#(pio.id clock.id) #(rosa.id clock.id) #(card clock.id)) :pattern "choose the cloth stop with ?thing")
    (Beat "cloth-check" "check-cloth" rosa.id
      "On Clock Lane, Rosa shows Pio the cloth sample outside the public fitting shop. He feels both sides and finds a fold on one edge. Rosa asks him to say what he checked: the sample and its fold, not a whole finished item. She gives him the small sample to take to the lodge."
      "Rosa gave Pio a cloth sample after he checked its two sides." :after #("cloth-choice") :reveal #(#(cloth pio.id)) :pattern "check the cloth with ?thing")
    (Beat "cloth-leave" "leave-cloth" pio.id
      "Pio thanks Rosa and carries her sample toward Long Paddock. Rosa keeps her place on Clock Lane. Pio asks you to meet him on the public street by the lodge; he has not checked Deniz's picture."
      "Pio left Clock Lane with Rosa's checked sample." :after #("cloth-check") :reveal #(#(pio.id long.id)) :pattern "walk to the lodge with ?thing")
    (Beat "cloth-finished" "finish-cloth" pio.id
      "Pio follows Clock Lane to Long Paddock and reaches the lodge with Rosa's cloth. He writes ‘cloth checked on Clock Lane’ on the card and sets the sample beside it. Deniz's picture has not been checked, and he plans a separate visit. The public lodge remains open to other visitors."
      "Pio brought the checked cloth to Long Paddock; the picture waits." :after #("cloth-leave") :reveal #(#(cloth long.id) #(card long.id)) :pattern "finish the cloth trip with ?thing")
    (Beat "picture-choice" "choose-picture" pio.id
      "Pio chooses Cross Piece and sends word to Rosa that her cloth will wait for another visit. He takes the route card and walks toward the public cafe. Deniz waits on Cross Piece with a small picture sample; Pio will ask before taking it."
      "Pio chose Deniz's picture stop and saved Rosa's cloth visit." :after #("choice") :group "stop" :reveal #(#(pio.id cross.id) #(deniz.id cross.id) #(card cross.id)) :pattern "choose the picture stop with ?thing")
    (Beat "picture-check" "check-picture" deniz.id
      "On Cross Piece, Deniz shows Pio the picture sample outside the public cafe. He turns it toward the light and notices a line on the back as well as the front. Deniz asks him to say what he checked: this small sample, not a full display. They give him the sample to take to the lodge."
      "Deniz gave Pio a picture sample after he checked both sides." :after #("picture-choice") :reveal #(#(picture pio.id)) :pattern "check the picture with ?thing")
    (Beat "picture-leave" "leave-picture" pio.id
      "Pio thanks Deniz and carries the picture toward Long Paddock. Deniz stays on Cross Piece. Pio asks you to meet him on the public street by the lodge; he has not checked Rosa's cloth."
      "Pio left Cross Piece with Deniz's checked sample." :after #("picture-check") :reveal #(#(pio.id long.id)) :pattern "walk to the lodge carrying the picture with ?thing")
    (Beat "picture-finished" "finish-picture" pio.id
      "Pio follows Cross Piece to Long Paddock and reaches the lodge with Deniz's picture. He writes ‘picture checked on Cross Piece’ on the card and sets the sample beside it. Rosa's cloth has not been checked, and he plans a separate visit. The public lodge remains open to other visitors."
      "Pio brought the checked picture to Long Paddock; the cloth waits." :after #("picture-leave") :reveal #(#(picture long.id) #(card long.id)) :pattern "finish the picture trip with ?thing"))
  :rooms [start.id clock.id cross.id long.id] :cast {pio.id start.id rosa.id clock.id deniz.id cross.id}
  :props {card None cloth None picture None}
  :local {card (Entity "item" "the route visit card" #("card") "A card for the one stop actually made.") cloth (Entity "item" "Rosa's cloth sample" #("cloth") "A small piece with a fold on one edge.") picture (Entity "item" "Deniz's picture sample" #("picture") "A small picture with marks on both sides.")}
  :fixtures [card cloth picture] :aliases {pio.id #("pio") rosa.id #("rosa") deniz.id #("deniz")}
  :answers {"which stop did pio make" outcome "which streets reach long paddock" route-facts "where is the cloth sample" (fn [w] (at-item w cloth)) "where is the picture sample" (fn [w] (at-item w picture))} :village village))
(setv walkthroughs {"cloth-finished" #("ask pio about the trip" "check the routes with pio" "ask pio which stop to make" "choose the cloth stop with pio" "go to clock lane" "check the cloth with rosa" "walk to the lodge with pio" "go to long paddock" "finish the cloth trip with pio")
 "picture-finished" #("ask pio about the trip" "check the routes with pio" "ask pio which stop to make" "choose the picture stop with pio" "go to cross piece" "check the picture with deniz" "walk to the lodge carrying the picture with pio" "go to long paddock" "finish the picture trip with pio")})
(setv optional-walkthroughs {"picture-finished" #("ask pio about the trip" "check the routes with pio" "ask pio about clock lane" "ask pio about cross piece" "ask pio about the lodge" "ask pio why one stop" "ask pio about the cloth" "ask pio about the picture" "ask pio about the other visit" "ask pio about the card" "ask pio about the fitting shop" "ask pio about the cafe" "ask pio about walking" "ask pio about the gathering" "ask pio what he gives up" "ask pio which stop to make" "choose the picture stop with pio" "go to cross piece" "check the picture with deniz" "walk to the lodge carrying the picture with pio" "go to long paddock" "finish the picture trip with pio")})
(when (and (= __name__ "__main__") (in "--play" sys.argv)) (play-connected story-type))
