"A Place to Meet"
(import sys)
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story play-connected])
(setv v (Village) jetty (v.fact "leat-boat-workshop-short-jetty") workshop (v.one jetty.id "building") road (v.one workshop.id "street") beni (v.one workshop.id "stewards") salma (v.fact "salma-saab") fia (v.fact "fia-saab") rami (v.fact "rami-saab") marker (v.fact "leat-boat-workshop-short-jetty-location-marker") seat "jetty-meet-seat" way-place "jetty-meet-way-place" card "jetty-meet-wait-card")
(assert (= "public" (get jetty.fields "access")))
(assert (= "staff" (get workshop.fields "access")))
(assert (workshop.allowed? "manage" beni.id))
(assert (marker.allowed? "shift" beni.id))
(assert (= jetty.id (get (v.initial-placement marker.id) 0)))
(assert (in fia.id (beni.targets "child")))
(assert (in rami.id (beni.targets "child")))
(defn rami-answer [w] (cond (in "tell-rami" w.story) "Rami walked with Salma to the jetty after hearing Fia's choice." (in "find-rami" w.story) "Rami is at the clear place on Kingfisher Way; Salma checked with him there." True "Salma saw Rami on the way earlier, but his present place has not been checked."))
(defn meeting-answer [w] (cond (in "meet-jetty" w.story) "The family met at the jetty seat after Rami walked there with Salma." (in "meet-way" w.story) "The family met at the clear place on Kingfisher Way after Fia and Beni walked there." (in "tell-rami" w.story) "Rami and Salma have reached the jetty; the meeting has not yet been checked." (in "choose-jetty" w.story) "Fia chose to wait at the jetty; Rami has not yet been told and brought there." (in "choose-way" w.story) "Fia chose the way and went with Beni; the family has not yet checked the meeting." True "The family has not yet chosen where to meet."))
(defn card-answer [w] (cond (in "finish-jetty" w.story) "Fia took her waiting card after the jetty meeting and keeps it with her." (in "choose-way" w.story) "Fia took her waiting card from the jetty seat and keeps it with her on the way." (in "prepare" w.story) "Fia's waiting card rests on the jetty seat." True "Fia has not yet put her waiting card on the jetty seat."))
(setv story-type (connected-story "A Place to Meet" road.id
 "Fia and Beni wait at the public Short Jetty while Rami may be on Kingfisher Way. Salma's earlier sighting is not a present check. The visitor can find Rami with Salma, ask where he is willing to meet, and carry the answer back. The family then actually meets at the jetty or on the way."
 "Check Rami's place and agreement, then carry out a shared meeting at one of the two public places."
 {"finish-jetty" #("finish-jetty" "Rami walks with Salma to meet the others at the jetty.") "finish-way" #("finish-way" "Fia and Beni walk together to meet the others on the way.")}
 #(
 (Beat "ask-beni" "ask-beni" beni.id
  "Beni says he and Fia agreed to meet Rami near the workshop before a family walk. Fia thought the public Short Jetty meant the meeting place; Rami said Kingfisher Way. The two places are close, but Beni does not want anyone waiting in one while the others leave from the other. The workshop itself is staff only."
  "Beni says he and Fia agreed to meet Rami near the workshop before a family walk." :pattern "ask ?thing about the meeting")
 (Beat "ask-fia" "ask-fia" fia.id
  "Fia says she wants a place where she can sit for a moment and see who has arrived. She made a small waiting card and brought it herself. She would be happy to meet at the jetty, or to walk with Beni to Rami if Rami is actually waiting on the public way. She does not want either plan to depend on guessing."
  "Fia says she wants a place where she can sit for a moment and see who has arrived." :pattern "ask ?thing about waiting" :after #("ask-beni"))
 (Beat "ask-salma" "ask-salma" salma.id
  "Salma says she saw Rami on Kingfisher Way a little while ago, but she has not checked whether he is still there. She can accompany the visitor to the public way to ask him, then let Fia and Beni know his answer. An earlier sighting is a reason to check, not proof of where he is now."
  "Salma says she saw Rami on Kingfisher Way a little while ago, but she has not checked whether he is still there." :pattern "ask ?thing about rami" :after #("ask-fia"))
 (Beat "visit" "visit" beni.id
  "Beni takes the group to the public Short Jetty outside the staff workshop. He points to the workshop's own location marker at the jetty; he may shift it, but nobody needs to carry it for a family meeting. Fia puts her separate waiting card at the seat. Salma agrees to go with you to check the way."
  "Beni takes the group to the public Short Jetty outside the staff workshop." :pattern "visit the short jetty with ?thing" :after #("ask-salma") :reveal #(#(beni.id jetty.id) #(fia.id jetty.id) #(salma.id jetty.id) #(marker.id jetty.id)))
 (Beat "prepare" "prepare" fia.id
  "Fia identifies the jetty seat and a clear public place on Kingfisher Way. Her card rests on the seat so the group can find it again; the workshop's location marker stays at the jetty. Beni says the meeting can happen at either place if everyone agrees, and Salma will check Rami's actual place first."
  "Fia identifies the jetty seat and a clear public place on Kingfisher Way." :pattern "check the waiting places with ?thing" :after #("visit") :reveal #(#(seat jetty.id) #(way-place road.id) #(card seat)))
 (Beat "check-marker" "check-marker" beni.id
  "Beni says the location marker belongs to the workshop and is kept at Short Jetty. He can shift it if necessary, but he has not offered it to a visitor. It marks the public place, not a promise that Rami is there, and the family can meet without moving it."
  "Beni says the location marker belongs to the workshop and is kept at Short Jetty." :pattern "ask ?thing about the jetty marker" :after #("prepare"))
 (Beat "send-check" "send-check" salma.id
  "Salma goes ahead to the clear meeting place on Kingfisher Way. Fia and Beni remain beside the jetty seat with Fia's card. Salma asks the visitor to join her there; they will check with Rami directly and not describe his location from the earlier sighting alone."
  "Salma goes ahead to the clear meeting place on Kingfisher Way." :pattern "send salma to check the way with ?thing" :after #("prepare") :reveal #(#(salma.id road.id)))
 (Beat "find-rami" "find-rami" salma.id
  "At the clear place on Kingfisher Way, Salma finds Rami waiting. She asks rather than assumes: he says he came to the way and did not know Fia had chosen the jetty seat. He is here now, not at the jetty, and nobody has yet chosen where the family will meet. The visitor can speak to him directly."
  "At the clear place on Kingfisher Way, Salma finds Rami waiting." :pattern "check the way with ?thing" :after #("send-check") :reveal #(#(rami.id road.id)))
 (Beat "ask-rami" "ask-rami" rami.id
  "Rami says he can walk with Salma to the jetty if Fia prefers to wait there. He can also stay at this clear place and meet Fia and Beni here if they come together. He agrees to either actual plan, but asks them to let him know which one they choose."
  "Rami says he can walk with Salma to the jetty if Fia prefers to wait there." :pattern "ask ?thing about the two places" :after #("find-rami"))
 (Beat "agree-report" "agree-report" salma.id
  "Salma repeats Rami's answer with him present: he is at this place now and agrees either to walk with her to the jetty or to wait for Fia and Beni here. She and Rami will stay here while you tell Fia and Beni. The earlier sighting has become a checked present report, not a prediction about a later move."
  "Salma repeats Rami's answer with him present: he is at this place now and agrees either to walk with her to the jetty or to wait for Fia and Beni here." :pattern "agree the report with ?thing" :after #("ask-rami"))
 (Beat "report" "report" fia.id
  "Back at the jetty, you tell Fia that you and Salma found Rami on the way and heard both options from him. Beni thanks you for checking. Fia has her card at the seat and can choose to remain here while Rami comes with Salma, or bring the card and walk with Beni to the place Rami is already waiting."
  "Back at the jetty, you tell Fia that you and Salma found Rami on the way and heard both options from him." :pattern "tell fia the checked choices with ?thing" :after #("agree-report"))
 (Beat "compare" "compare" beni.id
  "Beni compares the actual arrangements. If Fia stays, the visitor must tell Rami the choice and Salma will walk with him to the jetty; Fia can use the seat. If Fia walks, she and Beni will go together to Rami on the way. In either case the workshop marker stays at the jetty, and no one is sent into the staff workshop."
  "Beni compares the actual arrangements." :pattern "compare the meeting places with ?thing" :after #("report"))
 (Beat "choose-jetty" "choose-jetty" fia.id
  "Fia chooses to stay at the jetty seat. Beni agrees to wait with her. She leaves her card on the seat and asks you to tell Rami that the jetty is the chosen place. Rami's earlier agreement covers walking with Salma, but the choice has not yet been carried to him and he has not moved."
  "Fia chooses to stay at the jetty seat." :pattern "choose the jetty meeting with ?thing" :after #("compare") :group "choice")
 (Beat "tell-rami" "tell-rami" rami.id
  "On Kingfisher Way you tell Rami that Fia chose the jetty seat and Beni is waiting with her. Rami confirms he still wants to walk there with Salma. He and Salma set off together toward Short Jetty; you can follow. Fia has not had to leave her seat or guess whether the message reached him."
  "On Kingfisher Way you tell Rami that Fia chose the jetty seat and Beni is waiting with her." :pattern "tell rami the jetty choice with ?thing" :after #("choose-jetty") :reveal #(#(rami.id jetty.id) #(salma.id jetty.id)))
 (Beat "meet-jetty" "meet-jetty" beni.id
  "At the jetty Beni welcomes Rami and Salma. Fia is at the seat with her card, and all four family are actually at the jetty. Salma says she and Rami walked there together after receiving the choice. The workshop's marker remains at the jetty; no boat or workshop tool was needed."
  "At the jetty Beni welcomes Rami and Salma." :pattern "meet at the jetty with ?thing" :after #("tell-rami"))
 (Beat "finish-jetty" "finish-jetty" fia.id
  "Fia checks that Rami and both parents are here, then takes her card from the seat for the family walk. They met at the place she chose after Rami agreed and heard the choice. The seat is clear and the workshop marker remains in its own place."
  "Fia checks that Rami and both parents are here, then takes her card from the seat for the family walk." :pattern "finish the jetty meeting with ?thing" :after #("meet-jetty") :group "ending" :reveal #(#(card fia.id)))
 (Beat "choose-way" "choose-way" fia.id
  "Fia chooses to walk with Beni to Rami on Kingfisher Way. She picks up her own card from the jetty seat so it will not be left behind. Beni goes with her to the clear place where Salma and Rami agreed to wait. The visitor can follow; no one claims they have met until the group reaches the way."
  "Fia chooses to walk with Beni to Rami on Kingfisher Way." :pattern "choose the way meeting with ?thing" :after #("compare") :group "choice" :reveal #(#(card fia.id) #(fia.id road.id) #(beni.id road.id)))
 (Beat "meet-way" "meet-way" rami.id
  "On Kingfisher Way, Rami sees Fia and Beni arrive together. Fia still has her waiting card, and Salma is with Rami at the clear meeting place. Rami says he had agreed to wait here and is glad the plan was checked. The family has actually met here rather than leaving someone at the jetty."
  "On Kingfisher Way, Rami sees Fia and Beni arrive together." :pattern "meet at the way with ?thing" :after #("choose-way"))
 (Beat "finish-way" "finish-way" fia.id
  "Fia checks that Rami and both parents are together on Kingfisher Way. Her card stays with her for the family walk; the jetty seat is clear and the workshop marker remains at the jetty. They chose a shared place and followed it with actual movement."
  "Fia checks that Rami and both parents are together on Kingfisher Way." :pattern "finish the way meeting with ?thing" :after #("meet-way") :group "ending")
 (Beat "ask-sighting" "ask-sighting" salma.id
  "Salma says the earlier sighting was only a reason to check. She and the visitor have now found Rami waiting at this clear place and can ask what he wants. If the group chooses to move later, this checked location will describe the earlier moment, not prove where he remains."
  "Salma says the earlier sighting was only a reason to check." :pattern "ask ?thing about the earlier sighting" :after #("find-rami"))
 (Beat "ask-card" "ask-card" fia.id
  "Fia says the small card is hers and rests at the jetty seat. She can take it if she walks to the way or leave it while she waits here, then take it when the family has met. It is separate from the workshop's own location marker."
  "Fia says the small card is hers and rests at the jetty seat." :pattern "ask ?thing about the waiting card" :after #("prepare"))
 (Beat "ask-plan" "ask-plan" beni.id
  "Beni says the visitor and Salma found Rami on the way and heard him agree to either option. The family has not chosen a meeting place yet. A choice still has to be carried out: Rami must actually come here, or Fia and Beni must actually go to him."
  "Beni says the visitor and Salma found Rami on the way and heard him agree to either option." :pattern "ask ?thing about the report" :after #("report"))
 ) :rooms [road.id workshop.id jetty.id] :closed [workshop.id] :cast {beni.id road.id salma.id road.id fia.id road.id rami.id road.id}
 :props {marker.id jetty.id seat None way-place None card None}
 :local {seat (Entity "feature" "the jetty seat" #("jetty seat" "seat") "The public seat where Fia can wait.") way-place (Entity "feature" "the clear meeting place" #("meeting place" "clear place") "A clear place on Kingfisher Way.") card (Entity "feature" "Fia's waiting card" #("waiting card" "card") "Fia's separate card for the meeting.")}
 :fixtures [marker.id seat way-place card] :open-holders {seat "on" way-place "on"} :aliases {beni.id #("beni") salma.id #("salma") fia.id #("fia") rami.id #("rami") marker.id #("jetty marker" "location marker")}
 :answers {"where is rami" rami-answer "where did the family meet" meeting-answer "where is fias waiting card" card-answer} :village v))
(defclass JettyMeeting [story-type]
 (defn beat-blocker [self beat]
  (or (when (and (= beat.id "meet-jetty") (not (in "tell-rami" self.story))) "First tell Rami the jetty choice on Kingfisher Way.") (.beat-blocker (super) beat)))
 (defn play-beat [self beat]
  (cond (and (= beat.id "ask-sighting") (in "tell-rami" self.story)) (.play-beat (super) (beat._replace :reply "Salma says the earlier sighting led to a check on the way; she and Rami have since walked to the jetty."))
        (and (= beat.id "ask-card") (in "finish-jetty" self.story)) (.play-beat (super) (beat._replace :reply "Fia took her card after the family met at the jetty."))
        (and (= beat.id "ask-card") (in "choose-way" self.story)) (.play-beat (super) (beat._replace :reply "Fia took her card from the seat and brought it with her to the way."))
        (and (= beat.id "ask-card") (in "meet-jetty" self.story)) (.play-beat (super) (beat._replace :reply "Fia's card still rests on the jetty seat; she plans to take it for the walk."))
        (and (= beat.id "ask-plan") (in "tell-rami" self.story)) (.play-beat (super) (beat._replace :reply "Beni says Rami and Salma have reached the jetty; the family can check the meeting now."))
        (and (= beat.id "ask-plan") (in "choose-jetty" self.story)) (.play-beat (super) (beat._replace :reply "Beni says Fia chose the jetty. Rami must hear the choice and walk here before the family has met."))
        (and (= beat.id "ask-plan") (in "choose-way" self.story)) (.play-beat (super) (beat._replace :reply "Beni says Fia chose the way and they have walked there to meet Rami and Salma."))
        True (.play-beat (super) beat)))
 (defn description [self item]
  (cond (= item card) (card-answer self)
        (= item seat) (if (= (.get self.positions card) seat) "The jetty seat holds Fia's waiting card." "The jetty seat is clear of Fia's card.")
        (= item marker.id) "The workshop's location marker remains at Short Jetty."
        (= item way-place) (cond (in "meet-way" self.story) "Fia, Rami, Beni and Salma met at the clear place on Kingfisher Way." (in "tell-rami" self.story) "Rami and Salma left the clear place together for Short Jetty." (in "find-rami" self.story) "Salma and the visitor found Rami at this clear place." True "The group has not yet checked this meeting place.")
        True (.description (super) item))))
(setv story-type JettyMeeting entry-room road.id anchor-facts #("leat-boat-workshop-short-jetty" "leat-boat-workshop-short-jetty-location-marker" "leat-boat-workshop" "kingfisher-way" "beni-saab" "salma-saab" "fia-saab" "rami-saab")
 walkthroughs {"finish-jetty" #("ask beni about the meeting" "ask fia about waiting" "ask salma about rami" "visit the short jetty with beni" "go to short jetty" "check the waiting places with fia" "send salma to check the way with salma" "go to kingfisher way" "check the way with salma" "ask rami about the two places" "agree the report with salma" "go to short jetty" "tell fia the checked choices with fia" "compare the meeting places with beni" "choose the jetty meeting with fia" "go to kingfisher way" "tell rami the jetty choice with rami" "go to short jetty" "meet at the jetty with beni" "finish the jetty meeting with fia")
 "finish-way" #("ask beni about the meeting" "ask fia about waiting" "ask salma about rami" "visit the short jetty with beni" "go to short jetty" "check the waiting places with fia" "send salma to check the way with salma" "go to kingfisher way" "check the way with salma" "ask rami about the two places" "agree the report with salma" "go to short jetty" "tell fia the checked choices with fia" "compare the meeting places with beni" "choose the way meeting with fia" "go to kingfisher way" "meet at the way with rami" "finish the way meeting with fia")})
(setv optional-walkthroughs {"finish-jetty" #("ask beni about the meeting" "ask fia about waiting" "ask salma about rami" "visit the short jetty with beni" "go to short jetty" "check the waiting places with fia" "ask beni about the jetty marker" "ask fia about the waiting card" "send salma to check the way with salma" "go to kingfisher way" "check the way with salma" "ask rami about the two places" "ask salma about the earlier sighting" "agree the report with salma" "go to short jetty" "tell fia the checked choices with fia" "ask beni about the report" "compare the meeting places with beni" "choose the jetty meeting with fia" "go to kingfisher way" "tell rami the jetty choice with rami" "go to short jetty" "meet at the jetty with beni" "finish the jetty meeting with fia")})
(when (and (= __name__ "__main__") (in "--play" sys.argv)) (play-connected story-type))
