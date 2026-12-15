"Frond's Hay Basket"
(import sys)
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.rules [RuleError])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story play-connected at-item])
(setv v (Village) basket (v.fact "maplefold-frond-hay-basket") sami (v.one basket.id "owner") home (v.one basket.id "kept-at") road (v.one home.id "street") rabbit (v.fact "maplefold-frond") tao (v.fact "tao-park") rest "frond-hay-rest" first "frond-hay-first-mat" second "frond-hay-second-mat" shelf "frond-hay-low-shelf" cloth "frond-hay-cloth" hay "frond-hay-portion" note "frond-hay-note")
(assert (= "family" (get home.fields "access"))) (assert (= sami.id (rabbit.one "owner"))) (assert (= rabbit.id (basket.one "used-with"))) (assert (basket.allowed? "shift" sami.id)) (assert (not (basket.allowed? "take" tao.id))) (assert (= #(home.id "shelf") (v.initial-placement basket.id)))
(defn basket-answer [w] (cond (= (.get w.positions basket.id) first) "Sami's hay basket is on the first mat." (= (.get w.positions basket.id) second) "Sami's hay basket is on the second mat." True "Sami's hay basket is at the family home."))
(defn cloth-answer [w] (cond (= (.get w.positions cloth) basket.id) "Tao's cloth covers the hay basket." (= (.get w.positions cloth) shelf) "Tao's cloth is on the low shelf." (= (.get w.positions cloth) first) "Tao's folded cloth is on the first mat." True "Tao has not yet set out the cloth."))
(defn hay-answer [w] (if (= (.get w.positions cloth) basket.id) "The cloth covers the hay; the family has not seen Frond eat." (if (in "prepare" w.story) "The hay is uncovered in Sami's basket; the family has not seen Frond eat." "Sami has not yet set out the basket.")))
(defn note-answer [w] (cond (in "check-shelf" w.story) "The note says BASKET FIRST MAT; CLOTH SHELF." (in "check-second" w.story) "The note says BASKET SECOND MAT; CLOTH FIRST MAT." (in "prepare" w.story) "The family note is blank." True "The family note has not yet been set out."))
(setv base (connected-story "Frond's Hay Basket" road.id
 "Sami prepares his rabbit Frond's hay basket during a family visit. Tao's cloth covers the hay. They can put the cloth on a low shelf and keep the basket on the first mat, or fold the cloth on the first mat and move the basket to the second. Frond is free to rest."
 "Help Sami and Tao clear the cloth from the basket and agree where the cloth and basket go."
 {"finish-shelf" #("finish-shelf" "The basket stays on the first mat and the cloth goes to the shelf.") "finish-second" #("finish-second" "The basket goes to the second mat and the cloth stays on the first.")}
 #(
 (Beat "invite" "invite" sami.id
  "Sami says Frond is his rabbit and its hay basket is normally kept on the family shelf. He has put a clean cloth over the basket while he arranged the room. “You may come in for this one visit,” he says. “Frond can stay at its rest place or come over. Please leave the rabbit room, and ask again another day after you leave.”"
  "Sami says Frond is his rabbit and its hay basket is normally kept on the family shelf." :pattern "ask ?thing about fronds hay" :reveal #(#(sami.id home.id) #(tao.id home.id) #(rabbit.id rest) #(rest home.id)))
 (Beat "ask-tao" "ask-tao" tao.id
  "Tao says he put a folded cloth across the basket while helping Sami clear a table. He did not mean to leave it across the hay when Frond’s basket was set out. He can move the cloth or leave it on the first mat while Sami uses a different mat. Frond is resting and does not have to approach."
  "Tao says he put a folded cloth across the basket while helping Sami clear a table." :pattern "ask ?thing about the cloth" :after #("invite"))
 (Beat "ask-sami" "ask-sami" sami.id
  "Sami owns the basket and can shift it himself. It is used for Frond’s hay and is not offered to the visitor. He wants to prepare a clear place without assuming Frond will come over or eat. Tao offers to describe where the cloth and basket end up so the family can find them later."
  "Sami owns the basket and can shift it himself." :pattern "ask ?thing about the basket" :after #("ask-tao"))
 (Beat "prepare" "prepare" sami.id
  "Sami takes his actual hay basket from the shelf and sets it on the first family mat. Tao’s separate cloth lies across the top, covering the hay inside. A second mat and a low shelf are clear. Frond stays at the rest place; no one handles or calls the rabbit."
  "Sami takes his actual hay basket from the shelf and sets it on the first family mat." :pattern "set out the hay basket with ?thing" :after #("ask-sami") :reveal #(#(basket.id first) #(cloth basket.id) #(hay basket.id) #(first home.id) #(second home.id) #(shelf home.id) #(note home.id)))
 (Beat "check-cover" "check-cover" tao.id
  "Tao points to the cloth across the basket. They cannot see the hay through it. Sami says the cover can be lifted without moving Frond and that the basket is not yet ready in either of their proposed places. The cloth is still on the basket, and the rabbit remains at the rest place."
  "Tao points to the cloth across the basket." :pattern "check the covered basket with ?thing" :after #("prepare"))
 (Beat "ask-rest" "ask-rest" sami.id
  "Sami says Frond is resting and can remain there, approach later, or leave. He will not use the basket to make the rabbit move. Tao will watch from the side and say only what happens during this visit. The group has not seen Frond eat."
  "Sami says Frond is resting and can remain there, approach later, or leave." :pattern "ask ?thing about fronds rest" :after #("check-cover"))
 (Beat "check-places" "check-places" tao.id
  "Tao checks the first mat where the basket stands and the separate second mat. Both are clear around their edges. If the cloth goes to the low shelf, the basket can stay on the first mat. If Tao leaves the cloth on the first mat, Sami can put the basket on the second. Neither plan requires moving Frond."
  "Tao checks the first mat where the basket stands and the separate second mat." :pattern "check the two mats with ?thing" :after #("ask-rest"))
 (Beat "discuss" "discuss" sami.id
  "Sami asks Tao which arrangement he wants to help make. The shelf plan clears the cloth away from the basket and leaves the hay at the first mat. The second-mat plan leaves the folded cloth on the first mat and shifts the basket. They will check the actual positions before writing a family note."
  "Sami asks Tao which arrangement he wants to help make." :pattern "discuss the basket places with ?thing" :after #("check-places"))
 (Beat "choose-shelf" "choose-shelf" tao.id
  "Tao chooses the low shelf for the cloth. Sami agrees that the hay basket may remain on the first mat. The cloth is still over the basket until Tao actually lifts it. Frond remains free to stay at the rest place."
  "Tao chooses the low shelf for the cloth." :pattern "choose the shelf for the cloth with ?thing" :after #("discuss") :group "choice")
 (Beat "move-cloth" "move-cloth" tao.id
  "Tao lifts the actual cloth from the basket and sets it on the low shelf. The hay inside the basket is visible now. The basket remains on the first mat, and the second mat stays clear. Frond remains at the rest place; nobody claims the rabbit has eaten."
  "Tao lifts the actual cloth from the basket and sets it on the low shelf." :pattern "put the cloth on the shelf with ?thing" :after #("choose-shelf") :reveal #(#(cloth shelf)))
 (Beat "check-shelf" "check-shelf" sami.id
  "Sami checks the basket on the first mat and the cloth on the low shelf. The hay is uncovered. Frond is still resting, so Sami leaves the basket available and does not move the rabbit. Tao writes BASKET FIRST MAT; CLOTH SHELF on the family note."
  "Sami checks the basket on the first mat and the cloth on the low shelf." :pattern "check the first mat with ?thing" :after #("move-cloth"))
 (Beat "finish-shelf" "finish-shelf" sami.id
  "The uncovered hay basket remains on the first mat and Tao’s cloth remains on the low shelf. Frond stays at the rest place during this visit. The note records the arrangement; it does not say the rabbit ate or predict what it will do later."
  "The uncovered hay basket remains on the first mat and Tao’s cloth remains on the low shelf." :pattern "finish the shelf arrangement with ?thing" :after #("check-shelf") :group "ending")
 (Beat "choose-second" "choose-second" tao.id
  "Tao chooses to leave the cloth on the first mat while Sami moves the hay basket to the second. Sami agrees. The cloth still covers the basket until Tao removes it; the basket has not yet moved. Frond remains at its rest place."
  "Tao chooses to leave the cloth on the first mat while Sami moves the hay basket to the second." :pattern "choose the second mat with ?thing" :after #("discuss") :group "choice")
 (Beat "clear-first" "clear-first" tao.id
  "Tao lifts the actual cloth from the basket and folds it on the first mat beside the basket. The hay is visible. Sami has not yet moved the basket to the second mat. Frond stays at the rest place, and no one reaches toward the rabbit."
  "Tao lifts the actual cloth from the basket and folds it on the first mat beside the basket." :pattern "put the cloth on the first mat with ?thing" :after #("choose-second") :reveal #(#(cloth first)))
 (Beat "move-basket" "move-basket" sami.id
  "Sami moves his actual uncovered hay basket from the first mat to the separate second mat. Tao’s cloth remains folded on the first mat. Frond watches from the rest place; the family has not made it approach or claimed it has eaten."
  "Sami moves his actual uncovered hay basket from the first mat to the separate second mat." :pattern "move the basket to the second mat with ?thing" :after #("clear-first") :reveal #(#(basket.id second)))
 (Beat "check-second" "check-second" tao.id
  "Tao checks the actual basket on the second mat and cloth on the first. Frond remains at its rest place for this check. Sami leaves the basket available and gives the rabbit space. Tao writes BASKET SECOND MAT; CLOTH FIRST MAT on the separate family note."
  "Tao checks the actual basket on the second mat and cloth on the first." :pattern "check the second mat with ?thing" :after #("move-basket"))
 (Beat "finish-second" "finish-second" sami.id
  "The uncovered hay basket remains on the second mat and Tao’s folded cloth remains on the first. Frond stays at the rest place during this visit. The note records the arrangement; it does not say the rabbit ate or predict what it will do later."
  "The uncovered hay basket remains on the second mat and Tao’s folded cloth remains on the first." :pattern "finish the second mat arrangement with ?thing" :after #("check-second") :group "ending")
 (Beat "ask-where" "ask-where" sami.id
  "Sami says the hay basket is on the first mat."
  "Sami says the hay basket is on the first mat.." :pattern "ask ?thing where the basket is" :after #("prepare"))
 (Beat "ask-cloth" "ask-cloth" tao.id
  "Tao says the cloth covers the basket."
  "Tao says the cloth covers the basket.." :pattern "ask ?thing where the cloth is" :after #("prepare"))
 (Beat "ask-hay" "ask-hay" sami.id
  "Sami says the cloth covers the hay."
  "Sami says the cloth covers the hay.." :pattern "ask ?thing whether the hay is covered" :after #("prepare"))
 ) :rooms [road.id home.id] :cast {sami.id road.id tao.id road.id rabbit.id home.id} :props {basket.id home.id rest None first None second None shelf None cloth None hay None note None}
 :local {rest (Entity "feature" "Frond's rest place" #("rest place") "A place for Frond to rest without being handled.") first (Entity "feature" "the first family mat" #("first mat") "A clear place for the basket or folded cloth.") second (Entity "feature" "the second family mat" #("second mat") "A separate clear place for the basket.") shelf (Entity "feature" "the low family shelf" #("low shelf") "A shelf for Tao's folded cloth.") cloth (Entity "feature" "Tao's clean cloth" #("cloth") "A separate cloth Tao put over the basket.") hay (Entity "feature" "Frond's hay" #("hay") "Hay in Sami's basket for Frond.") note (Entity "feature" "the family arrangement note" #("family note" "note") "A separate record of the basket and cloth places.")}
 :fixtures [basket.id rest first second shelf cloth hay note] :open-holders {rest "on" first "on" second "on" shelf "on" basket.id "in"} :aliases {sami.id #("sami") tao.id #("tao") rabbit.id #("frond") basket.id #("hay basket" "basket")} :answers {"where is fronds hay basket" basket-answer "where is taos cloth" cloth-answer "is the hay covered" hay-answer "what does the family note say" note-answer "where is frond" (fn [w] (at-item w rabbit.id))} :village v))
(defclass FrondHay [base]
 (defn before-travel [self room]
  (when (and (= room home.id) (not (in "invite" self.story))) (raise (RuleError "This is a family home. Ask Sami before entering.")))
  (when (and (= room home.id) (in home.id self.visited)) (raise (RuleError "That visit ended when you left. Ask Sami for a new invitation another day.")))
  (.before-travel (super) room))
 (defn covered-hay? [self item] (and (= item hay) (= (.get self.positions cloth) basket.id)))
 (defn here? [self item] (and (not (self.covered-hay? item)) (.here? (super) item)))
 (defn accessible? [self item] (and (not (self.covered-hay? item)) (.accessible? (super) item)))
 (defn beat-blocker [self beat] (or (when (and (= beat.id "move-basket") (not (in "clear-first" self.story))) "Tao has not yet cleared the cloth for the second mat plan.") (.beat-blocker (super) beat)))
 (defn play-beat [self beat] (cond (= beat.id "ask-where") (.play-beat (super) (beat._replace :reply (basket-answer self))) (= beat.id "ask-cloth") (.play-beat (super) (beat._replace :reply (cloth-answer self))) (= beat.id "ask-hay") (.play-beat (super) (beat._replace :reply (hay-answer self))) True (.play-beat (super) beat)))
 (defn description [self item] (cond (= item basket.id) (+ (basket-answer self) " " (hay-answer self)) (= item cloth) (cloth-answer self) (= item note) (note-answer self) True (.description (super) item))))
(setv story-type FrondHay entry-room road.id anchor-facts #("maplefold-frond-hay-basket" "maplefold-frond" "sami-park" "tao-park" "maplefold-27-elm-turn" "elm-turn") walkthroughs {"finish-shelf" #("ask sami about fronds hay" "go to 27 elm turn" "ask tao about the cloth" "ask sami about the basket" "set out the hay basket with sami" "check the covered basket with tao" "ask sami about fronds rest" "check the two mats with tao" "discuss the basket places with sami" "choose the shelf for the cloth with tao" "put the cloth on the shelf with tao" "check the first mat with sami" "finish the shelf arrangement with sami") "finish-second" #("ask sami about fronds hay" "go to 27 elm turn" "ask tao about the cloth" "ask sami about the basket" "set out the hay basket with sami" "check the covered basket with tao" "ask sami about fronds rest" "check the two mats with tao" "discuss the basket places with sami" "choose the second mat with tao" "put the cloth on the first mat with tao" "move the basket to the second mat with sami" "check the second mat with tao" "finish the second mat arrangement with sami")})
(setv optional-walkthroughs {"finish-shelf" #("ask sami about fronds hay" "go to 27 elm turn" "ask tao about the cloth" "ask sami about the basket" "set out the hay basket with sami" "ask sami where the basket is" "ask tao where the cloth is" "ask sami whether the hay is covered" "check the covered basket with tao" "ask sami about fronds rest" "check the two mats with tao" "discuss the basket places with sami" "choose the shelf for the cloth with tao" "put the cloth on the shelf with tao" "check the first mat with sami" "finish the shelf arrangement with sami")})
(when (and (= __name__ "__main__") (in "--play" sys.argv)) (play-connected story-type))
