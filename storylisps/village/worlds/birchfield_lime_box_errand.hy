"One Box, Two Offers"
(import sys)
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.rules [RuleError])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story play-connected at-item])
(setv v (Village) lime (v.fact "lime-fold") rise (v.fact "kite-rise") bank (v.fact "orchard-bank") anwar (v.fact "anwar-hess") naji (v.fact "naji-hess") mae (v.fact "mae-cole") noel (v.fact "noel-kim") box "lime-errand-box" board "lime-errand-board")
(assert (in rise.id (lime.targets "joins"))) (assert (in bank.id (lime.targets "joins"))) (assert (= anwar.id (naji.one "parent"))) (assert (in mae.id (anwar.targets "neighbor"))) (assert (in noel.id (anwar.targets "neighbor")))
(defn person [w] (cond (in "offer-mae" w.story) "Mae has accepted Anwar's box on Kite Rise." (in "offer-noel" w.story) "Noel has accepted Anwar's box on Orchard Bank." (in "choose-mae" w.story) "Anwar chose Mae; Naji carries the box to offer her, but she has not yet accepted delivery." (in "choose-noel" w.story) "Anwar chose Noel; Naji carries the box to offer him, but he has not yet accepted delivery." True "Anwar has not yet chosen which neighbor will receive the box."))
(defn mistake [w] (if (in "explain" w.story) "Naji thought the gift was already settled. Anwar explained that he would choose a person and the person must agree." "Naji heard the box was to go to Mae; the group has not yet shared the full explanation."))
(defn routes [w] (cond (in "check-bank" w.story) "Lime Fold joins Kite Rise for Mae and Orchard Bank for Noel; both routes have been checked." (in "check-rise" w.story) "The direct Kite Rise route has been checked; the Orchard Bank route has not yet been discussed." True "The two routes have not yet been checked together."))
(setv base (connected-story "One Box, Two Offers" lime.id
 "Anwar asks Naji to take an empty box to Mae, and Naji thinks the gift is already settled. A shared explanation reveals two willing neighbors, two roads and a choice Anwar has not made yet."
 "Explain the offer and carry the single box to the person Anwar chooses."
 {"finish-mae" #("finish-mae" "Mae accepts Anwar's box on Kite Rise.") "finish-noel" #("finish-noel" "Noel accepts Anwar's box on Orchard Bank.")}
 #(
 (Beat "ask-anwar" "ask-anwar" anwar.id
  "Anwar asks Naji to take an empty box to Mae. Naji thinks Anwar means that the box is already a gift for Mae and starts toward Kite Rise. Anwar stops him: he meant to ask whether Mae would like to use it, not to decide for her. Noel is here too and says he could use an empty box if Mae does not want it."
  "Anwar asks Naji to take an empty box to Mae." :pattern "ask ?thing about the box errand")
 (Beat "ask-naji" "ask-naji" naji.id
  "Naji says he heard ‘take the box to Mae’ as a finished gift. He was ready to leave it with her without asking. Anwar explains he owns the empty box and wants it used, but the person must agree. Naji asks both neighbors before taking it anywhere. Neither a route nor a person has been chosen."
  "Naji says he heard ‘take the box to Mae’ as a finished gift." :pattern "ask ?thing what he heard" :after #("ask-anwar"))
 (Beat "ask-mae" "ask-mae" mae.id
  "Mae says she could use the clean empty box for her own small papers. She is happy to receive it as a gift if Anwar chooses her, but does not need it at the cost of Noel's turn. She will be on public Kite Rise outside her home after this conversation. She does not ask the visitor to enter her family home."
  "Mae says she could use the clean empty box for her own small papers." :pattern "ask ?thing about the empty box" :after #("ask-naji"))
 (Beat "ask-noel" "ask-noel" noel.id
  "Noel says he could use the same empty box for his own loose cards. He is also happy for Mae to have it if the group chooses her. He will be on public Orchard Bank outside his home after this conversation. Anwar says the box is his to give and he will name the person before Naji carries it."
  "Noel says he could use the same empty box for his own loose cards." :pattern "ask ?thing about his use" :after #("ask-mae"))
 (Beat "show-box" "show-box" anwar.id
  "Anwar sets his own small box on a low board on Lime Fold and opens it. Naji and both neighbors can see it is empty. The box is a single object, not two separate boxes. Anwar closes it again. No one has accepted it yet; either Mae or Noel can receive it if chosen and asked at the agreed public place."
  "Anwar sets his own small box on a low board on Lime Fold and opens it." :pattern "show the empty box with ?thing" :after #("ask-noel") :reveal #(#(board lime.id) #(box board)))
 (Beat "check-rise" "check-rise" naji.id
  "Naji points along Lime Fold to its direct junction with Kite Rise. Mae confirms that she will wait on the public street there, not inside her home. Naji says he can carry the box that way if Anwar names Mae. Merely naming this route has not sent either person or delivered the box."
  "Naji points along Lime Fold to its direct junction with Kite Rise." :pattern "check the kite rise route with ?thing" :after #("show-box"))
 (Beat "check-bank" "check-bank" naji.id
  "Naji points to the other direct junction: Lime Fold also joins Orchard Bank. Noel confirms he will wait on that public street. Naji can carry the same box there if Anwar chooses Noel. He checks that he has not treated Mae's earlier offer as a promise to accept a delivery."
  "Naji points to the other direct junction: Lime Fold also joins Orchard Bank." :pattern "check the orchard bank route with ?thing" :after #("check-rise"))
 (Beat "explain" "explain" anwar.id
  "Anwar says it plainly: ‘The box is mine and empty. I want to give it to one of you, if you agree. Naji will carry it only after I name the person.’ Naji repeats that he had mistaken a request to ask for an already completed gift. Mae and Noel both say they understand. No delivery has yet happened."
  "Anwar says it plainly: ‘The box is mine and empty." :pattern "explain the box offer with ?thing" :after #("check-bank"))
 (Beat "discuss" "discuss" naji.id
  "Naji repeats the two possible errands. One goes to Mae on Kite Rise for her papers; the other goes to Noel on Orchard Bank for his cards. Anwar may choose either person because both have offered a use, and Naji will ask the chosen person again at the handoff. The other neighbor keeps no claim to the single box."
  "Naji repeats the two possible errands." :pattern "discuss the two people with ?thing" :after #("explain"))
 (Beat "choose-mae" "choose-mae" anwar.id
  "Anwar chooses to give his empty box to Mae, who has said she would accept. Noel accepts that choice. Mae sets off for her agreed public place on Kite Rise. Anwar gives the closed box to Naji for this one carry, with instructions to offer it to Mae there. The handoff to Mae has not happened yet."
  "Anwar chooses to give his empty box to Mae, who has said she would accept." :pattern "choose mae for the box with ?thing" :after #("discuss") :group "choice" :reveal #(#(box naji.id) #(mae.id rise.id)))
 (Beat "walk-rise" "walk-rise" naji.id
  "Naji carries Anwar's closed box from Lime Fold to the adjoining Kite Rise. Mae is waiting on the public street, as agreed. Naji still holds the box; no gift is complete until Mae accepts it. Anwar and Noel remain on Lime Fold, and nobody enters Mae's home."
  "Naji carries Anwar's closed box from Lime Fold to the adjoining Kite Rise." :pattern "carry the box to kite rise with ?thing" :after #("choose-mae") :reveal #(#(naji.id rise.id)))
 (Beat "offer-mae" "offer-mae" mae.id
  "Naji asks Mae whether she still wants Anwar's empty box for her papers. Mae says yes and takes the box from him. It is now her gift from Anwar; Naji's carry has ended. She has not yet put papers inside, and Noel has not received another box."
  "Naji asks Mae whether she still wants Anwar's empty box for her papers." :pattern "ask ?thing to accept maes box" :after #("walk-rise") :reveal #(#(box mae.id)))
 (Beat "finish-mae" "finish-mae" naji.id
  "Naji checks that Mae actually holds the box on Kite Rise. Mae thanks Anwar for the gift through Naji and says she can use it for her papers later. The earlier mistake was corrected before the box left Lime Fold. Noel did not receive a box, and no papers have been placed inside yet."
  "Naji checks that Mae actually holds the box on Kite Rise." :pattern "finish the kite rise errand with ?thing" :after #("offer-mae") :group "ending")
 (Beat "choose-noel" "choose-noel" anwar.id
  "Anwar chooses to give his empty box to Noel, who has said he would accept. Mae accepts that choice. Noel sets off for his agreed public place on Orchard Bank. Anwar gives the closed box to Naji for this one carry, with instructions to offer it to Noel there. The handoff to Noel has not happened yet."
  "Anwar chooses to give his empty box to Noel, who has said he would accept." :pattern "choose noel for the box with ?thing" :after #("discuss") :group "choice" :reveal #(#(box naji.id) #(noel.id bank.id)))
 (Beat "walk-bank" "walk-bank" naji.id
  "Naji carries Anwar's closed box from Lime Fold to the adjoining Orchard Bank. Noel is waiting on the public street, as agreed. Naji still holds the box; no gift is complete until Noel accepts it. Anwar and Mae remain on Lime Fold, and nobody enters Noel's home."
  "Naji carries Anwar's closed box from Lime Fold to the adjoining Orchard Bank." :pattern "carry the box to orchard bank with ?thing" :after #("choose-noel") :reveal #(#(naji.id bank.id)))
 (Beat "offer-noel" "offer-noel" noel.id
  "Naji asks Noel whether he still wants Anwar's empty box for his cards. Noel says yes and takes the box from him. It is now his gift from Anwar; Naji's carry has ended. He has not yet put cards inside, and Mae has not received another box."
  "Naji asks Noel whether he still wants Anwar's empty box for his cards." :pattern "ask ?thing to accept noels box" :after #("walk-bank") :reveal #(#(box noel.id)))
 (Beat "finish-noel" "finish-noel" naji.id
  "Naji checks that Noel actually holds the box on Orchard Bank. Noel thanks Anwar for the gift through Naji and says he can use it for his cards later. The earlier mistake was corrected before the box left Lime Fold. Mae did not receive a box, and no cards have been placed inside yet."
  "Naji checks that Noel actually holds the box on Orchard Bank." :pattern "finish the orchard bank errand with ?thing" :after #("offer-noel") :group "ending")
 (Beat "ask-owner" "ask-owner" anwar.id
  "Anwar says the empty box is his and he has offered to give it to one neighbor. Neither person has accepted delivery yet. Naji may carry it after Anwar names a person, but a carry is not itself a transfer of ownership."
  "Anwar says the empty box is his and he has offered to give it to one neighbor." :pattern "ask ?thing who owns the box" :after #("show-box"))
 (Beat "ask-mistake" "ask-mistake" naji.id
  "Naji says he first thought ‘take the box to Mae’ meant that the gift had already been settled. Anwar explained that Mae could choose whether to accept and that Noel also wanted to use the single box. The group has now named two possible people and two actual direct roads; Anwar has not yet chosen between them."
  "Naji says he first thought ‘take the box to Mae’ meant that the gift had already been settled." :pattern "ask ?thing about the mistake" :after #("explain"))
 (Beat "ask-mae-use" "ask-mae-use" mae.id
  "Mae says she would use the box for her own small papers, not for a delivery that someone else has already promised. She can say no at the actual handoff even after saying the box would be useful. Anwar agrees that the box must remain with Naji until she accepts it. Noel says his own offer is also a possibility, not a claim on Mae's things."
  "Mae's possible use is for her own papers; she can still say yes or no." :pattern "ask ?thing about the papers" :after #("ask-mae"))
 (Beat "ask-noel-use" "ask-noel-use" noel.id
  "Noel says he could use the box for a few loose cards. The cards are his and are not inside the box now. He is willing to let Mae have the one box instead. Anwar says he will name one person before asking Naji to take it anywhere, and a name alone will not mean the box has already reached that person."
  "Noel's possible use is for his own cards; the box is still empty." :pattern "ask ?thing about the cards" :after #("ask-noel"))

 ) :rooms [lime.id rise.id bank.id] :cast {anwar.id lime.id naji.id lime.id mae.id lime.id noel.id lime.id} :props {board None box None}
 :local {board (Entity "feature" "the box board" #("box board" "board") "A low board for the empty box on Lime Fold.") box (Entity "feature" "Anwar's empty box" #("empty box" "box") "A separate closed box Anwar may give to one neighbor.")}
 :fixtures [board box] :open-holders {board "on"} :aliases {anwar.id #("anwar") naji.id #("naji") mae.id #("mae") noel.id #("noel")} :answers {"who will receive the box" person "what was misunderstood" mistake "which roads lead to the neighbors" routes "where is the empty box" (fn [w] (at-item w box))} :village v))
(defclass BoxErrand [base]
 (defn beat-blocker [self beat] (or (when (and (in beat.id #("walk-rise" "walk-bank")) (not (or (in "choose-mae" self.story) (in "choose-noel" self.story)))) "Anwar must choose a person before Naji carries the box.") (.beat-blocker (super) beat)))
 (defn play-beat [self beat] (cond
  (and (= beat.id "ask-mae-use") (in "choose-mae" self.story)) (.play-beat (super) (beat._replace :reply (person self)))
  (and (= beat.id "ask-noel-use") (in "choose-noel" self.story)) (.play-beat (super) (beat._replace :reply (person self)))
  (and (= beat.id "ask-owner") (or (in "choose-mae" self.story) (in "choose-noel" self.story))) (.play-beat (super) (beat._replace :reply (person self)))
  (and (= beat.id "ask-mistake") (or (in "choose-mae" self.story) (in "choose-noel" self.story))) (.play-beat (super) (beat._replace :reply (+ "Naji first thought the gift was settled. Anwar explained the offer and asked for agreement. " (person self))))
  True (.play-beat (super) beat))))
(setv story-type BoxErrand entry-room lime.id anchor-facts #("lime-fold" "kite-rise" "orchard-bank" "anwar-hess" "naji-hess" "mae-cole" "noel-kim")
 walkthroughs {"finish-mae" #("ask anwar about the box errand" "ask naji what he heard" "ask mae about the empty box" "ask noel about his use" "show the empty box with anwar" "check the kite rise route with naji" "check the orchard bank route with naji" "explain the box offer with anwar" "discuss the two people with naji" "choose mae for the box with anwar" "carry the box to kite rise with naji" "go to kite rise" "ask mae to accept maes box" "finish the kite rise errand with naji") "finish-noel" #("ask anwar about the box errand" "ask naji what he heard" "ask mae about the empty box" "ask noel about his use" "show the empty box with anwar" "check the kite rise route with naji" "check the orchard bank route with naji" "explain the box offer with anwar" "discuss the two people with naji" "choose noel for the box with anwar" "carry the box to orchard bank with naji" "go to orchard bank" "ask noel to accept noels box" "finish the orchard bank errand with naji")})
(setv optional-walkthroughs {"finish-mae" #("ask anwar about the box errand" "ask naji what he heard" "ask mae about the empty box" "ask noel about his use" "show the empty box with anwar" "ask anwar who owns the box" "check the kite rise route with naji" "check the orchard bank route with naji" "explain the box offer with anwar" "ask naji about the mistake" "discuss the two people with naji" "choose mae for the box with anwar" "carry the box to kite rise with naji" "go to kite rise" "ask mae to accept maes box" "finish the kite rise errand with naji")})
(when (and (= __name__ "__main__") (in "--play" sys.argv)) (play-connected story-type))
