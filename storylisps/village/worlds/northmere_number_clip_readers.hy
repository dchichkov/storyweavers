"Kim keeps a practice card at a screen while Aled decides how Luka learns about it."
(import sys)
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item play-connected])
(setv v (Village) clip (v.fact "basin-edge-locker-number-rail-spring-clip") rail (v.fact "basin-edge-locker-number-rail") locker (v.one rail.id "building") road (v.one locker.id "street") kim (v.fact "kim-ross") aled (v.fact "aled-pond") luka (v.fact "luka-pond"))
(assert (= (clip.one "owner") locker.id))
(assert (= (clip.one "kept-at") rail.id))
(assert (clip.allowed? "take" kim.id))
(assert (clip.allowed? "shift" kim.id))
(assert (not (clip.allowed? "take" aled.id)))
(assert (locker.allowed? "manage" kim.id))
(assert (= (get locker.fields "access") "staff"))
(assert (= (get rail.fields "access") "staff"))
(assert (in aled.id (kim.targets "neighbor")))
(assert (= (luka.one "parent") aled.id))
(setv entry-room road.id anchor-facts #("basin-edge-locker-number-rail-spring-clip" "basin-edge-locker-number-rail" "basin-edge-locker" "mirror-turn" "kim-ross" "aled-pond" "luka-pond"))
(setv screen "number-reader-screen" cover "number-reader-cover" card "number-reader-card" mark "number-reader-mark" wait "number-reader-wait" table "number-reader-table" rest "number-reader-cover-rest" note "number-reader-note")
(defn knowledge-answer [w] (cond (in "show-luka" w.story) "Luka saw the blue circle on Aled's practice card at the screen." (in "tell-luka" w.story) "Luka heard Aled describe a blue circle; Luka has not seen the covered card." (in "cover-card" w.story) "Aled saw the blue circle; Luka waited and has not been shown or told it." (in "aled-read" w.story) "Aled saw the practice card; Luka is waiting and has not been shown or told its mark." True "Neither reader has reported the card's mark."))
(defn plan-answer [w] (cond (in "show-luka" w.story) "Aled chose Luka's private look; the uncovered card is at the screen and Luka has seen it." (in "tell-luka" w.story) "Aled chose to speak; Luka heard the account, the card stays covered, and Kim returned the clip." (in "choose-direct" w.story) "Aled chose to show Luka; the card remains covered until Kim opens it for him." (in "choose-spoken" w.story) "Aled chose a spoken account; Luka has not heard it yet, and the card remains covered." True "Aled has not chosen how Luka will learn about the card."))
(defn card-answer [w] (cond (in "show-luka" w.story) "The practice card is visible at the public screen by Aled's agreement." (in "cover-card" w.story) "The practice card is covered at the screen; Aled remembers its blue circle." (in "open-card" w.story) "The practice card is open at the screen for Aled's first look." (in "bring" w.story) "The practice card is covered at the screen; neither reader has looked yet." True "The practice card has not been set out."))
(setv story-type (connected-story "One Reader Before the Other" road.id
 "Kim manages the staff Basin Edge Locker. Aled brings a separate practice card and wants to see it before deciding how Luka will learn about it. Kim can bring the Number Rail clip outside to hold the cover at a public screen. Luka agrees to wait. Aled can then invite Luka to look at the card or describe what he saw while the card stays covered."
 "Let Aled read first, cover the card, and carry out his choice for Luka."
 {"finish-direct" #("luka-saw-card" "Luka saw the practice card at the screen by Aled's invitation.") "finish-spoken" #("luka-heard-account" "Luka heard Aled's account while the practice card stayed covered.")}
 #((Beat "ask" "ask-readers" kim.id
 "On Mirror Turn, Aled tells Kim he has a practice card with a mark on one side. ‘I want to look first, then decide how Luka learns about it,’ he says. Luka agrees to wait at a nearby public place rather than peep. Kim manages the staff locker and offers a small screen outside. They will use the store's Number Rail clip under Kim's care, not enter the staff room."
 "Aled asked to read first and Luka agreed to wait." :pattern "ask ?thing about the practice readers")
 (Beat "bring" "bring-clip" kim.id
 "Kim goes into the staff locker and brings out its actual Number Rail spring clip. Kim sets the public screen and clips Aled's cover at its edge. Aled places his practice card under the cover, while Luka waits at a separate public place. The card is out of view. Kim may take and shift the store clip; Aled, Luka and the visitor are not offered it to carry away."
 "The covered card is at the screen and the actual clip holds the cover." :after #("ask") :pattern "bring the number clip with ?thing" :reveal #(#(table road.id) #(screen table) #(cover screen) #(clip.id screen) #(card cover) #(mark card) #(wait road.id) #(rest table) #(aled.id screen) #(luka.id wait)))
 (Beat "agree" "agree-first" luka.id
 "Luka says, ‘I'll wait here while Aled looks. Please tell me when you decide what happens next.’ Aled thanks him and agrees not to treat waiting as permission to show the card to anyone else. Kim keeps the cover in place until Aled is ready. The public screen is outside; nobody enters the staff locker."
 "Luka agreed to wait during Aled's first look." :after #("bring") :pattern "agree to wait with ?thing")
 (Beat "open-card" "open-card" kim.id
 "At Aled's request, Kim lifts the cover at the screen and sets it at the separate rest, leaving the actual clip on the screen. Aled's practice card is visible at the screen, but Aled has not yet reported the mark. Luka stays at the waiting place and has not been invited over. The card is a separate practice object, not a parcel or a locker claim."
 "The practice card is visible at the screen for Aled's first look." :after #("agree") :pattern "open the practice card with ?thing" :reveal #(#(cover rest) #(card screen)))
 (Beat "aled-read" "aled-read" aled.id
 "Aled looks at his practice card. ‘There is a blue circle on it,’ he tells Kim quietly. Kim checks the same visible card. Luka remains at the waiting place and does not hear or see the mark. Aled says he wants the card covered again before he decides whether to invite Luka for a look or tell him about it."
 "Aled and Kim saw the blue circle; Luka waited." :after #("open-card") :pattern "read the practice card with ?thing")
 (Beat "cover-card" "cover-card" kim.id
 "Kim replaces the cover over Aled's card at the screen; the actual clip keeps the cover at the screen edge. The mark is hidden again. Aled remembers seeing a blue circle, but Luka has not seen it or been told its shape. Kim asks Aled to choose what he wants Luka to learn next."
 "The card is covered again and Aled remembers his first look." :after #("aled-read") :pattern "cover the practice card with ?thing" :reveal #(#(cover screen) #(card cover)))
 (Beat "offer" "offer-plans" kim.id
 "Kim offers two ways to continue. Aled can invite Luka to the screen, where Kim will show the card for a private look; the clip stays at the screen for that check. Or Aled can describe the mark to Luka at the waiting place while the card stays covered, and Kim will return the clip to the staff Number Rail. Luka says either is fine if Aled chooses."
 "Kim offered a direct look or Aled's spoken account." :after #("cover-card") :pattern "ask ?thing about the reading plans")
 (Beat "choose-direct" "choose-direct" aled.id
 "Aled chooses to invite Luka for a look. ‘You waited while I read; now you may see this card at the screen,’ he says. Luka has not come over yet. The card remains under the cover and Kim's clip remains at the screen. Choosing the look has not itself exposed the card or moved Luka."
 "Aled invited Luka; the card is still covered and Luka is still waiting." :after #("offer") :group "plan" :pattern "choose lukas private look with ?thing")
 (Beat "show-luka" "show-luka" kim.id
 "Kim lifts the cover and places Aled's card face up at the screen. Luka comes from the waiting place and sees the blue circle for himself. Aled checks that Luka is looking at the same practice card. The actual store clip remains at the screen under Kim's care; the card has not become a locker claim."
 "Luka saw the card at the screen; Kim's clip remains there." :after #("choose-direct") :pattern "show the card to luka with ?thing" :reveal #(#(cover rest) #(card screen) #(luka.id screen)))
 (Beat "finish-direct" "finish-direct" luka.id
 "Luka points to the blue circle he can now see at Aled's screen. He thanks Aled for inviting him after the first look. Kim stays with the store clip at the public screen for this check. Aled's practice card is visible here by his agreement; no visitor has entered the staff locker or taken its equipment."
 "Luka saw the practice card by Aled's invitation." :after #("show-luka") :pattern "finish the private look with ?thing")
 (Beat "choose-spoken" "choose-spoken" aled.id
 "Aled chooses to tell Luka about the mark while keeping the card covered. ‘I can describe what I saw without opening the card again,’ he says. Luka agrees to listen at the waiting place. The card and clip have not moved yet, and Luka has not yet heard Aled's account."
 "Aled chose to speak; the card remains covered and the account is pending." :after #("offer") :group "plan" :pattern "choose a spoken account with ?thing")
 (Beat "tell-luka" "tell-luka" aled.id
 "Aled tells Luka, ‘I saw a blue circle on the practice card.’ Luka says he heard the description but has not seen the card for himself. Kim returns the actual store clip to the staff Number Rail and comes back outside. Aled keeps his card covered at the screen; the spoken account does not show it."
 "Luka heard Aled's account; the covered card stays outside and the clip is back inside." :after #("choose-spoken") :pattern "tell luka about the card with ?thing" :reveal #(#(clip.id rail.id)))
 (Beat "finish-spoken" "finish-spoken" luka.id
 "Luka repeats that Aled described a blue circle. He says that is something he heard, not a mark he saw himself. Aled's card remains covered at the public screen. Kim has returned the actual store clip to the staff Number Rail, and nobody has entered the locker except Kim."
 "Luka heard Aled's account while the card remained covered." :after #("tell-luka") :pattern "finish the spoken account with ?thing")
 (Beat "detail-boundary" "detail-boundary" kim.id
 "Kim manages Basin Edge Locker and its Number Rail, both staff places. The spring clip belongs to the locker and normally stays at the rail. Kim may take or shift it, but the visitors cannot take it. Bringing it to the public screen for a supervised check does not invite anyone through the staff door or give the clip away."
 "Kim explained the staff boundary and clip ownership." :after #("bring") :pattern "ask ?thing about the locker boundary")
 (Beat "detail-wait" "detail-wait" luka.id
 "Luka says he agreed to wait while Aled looked first. The agreement did not mean Aled had already promised to show him the card. Luka could wait for an invitation or hear Aled describe what he saw. Kim says a person can keep an agreement about a first look without deciding in advance what the second person will learn."
 "Luka described the agreed waiting place." :after #("agree") :pattern "ask ?thing about waiting first")
 (Beat "detail-memory" "detail-memory" aled.id
 "Aled says he saw a blue circle while Kim held the cover aside. After Kim covered the card, he could remember the mark but could not see through the cover. He can decide to show Luka or describe his earlier observation. His memory concerns the practice card he actually saw, not a parcel or a record inside the locker."
 "Aled distinguished his first look from the covered view." :after #("cover-card") :pattern "ask ?thing what he remembers")
 (Beat "detail-clip" "detail-clip" kim.id
 "Kim says the Number Rail clip belongs to the locker and is normally kept at the staff rail. Kim brought the actual clip outside to hold the cover at the public screen. The clip does not decide who may read Aled's card. Kim remains responsible for the clip and returns it when the supervised check is over."
 "Kim described the clip and its limited job." :after #("bring") :pattern "ask ?thing about the number clip")
 (Beat "detail-choice" "detail-choice" aled.id
 "Aled compares the plans. A direct look lets Luka see the actual practice card at the screen after Aled invites him. A spoken account lets Luka hear what Aled saw while the card remains covered. Luka's first wait is respected in both plans. Kim controls the store clip; Aled controls whether to show his own card."
 "Aled compared showing the card and speaking about it." :after #("offer") :pattern "ask ?thing about choosing a reader")
 (Beat "detail-screen" "detail-screen" kim.id
 "Kim points to the separate screen and waiting place on the public side of Mirror Turn. They let the group take turns at the practice card without going into the staff locker. The cover hides the card until Kim moves it with Aled's agreement. A visitor may watch the public scene, but the physical card is out of reach while it is covered."
 "Kim described the screen and waiting place." :after #("bring") :pattern "ask ?thing about the public screen")
 (Beat "detail-card" "detail-card" aled.id
 "Aled says the card is his separate practice object. Its blue circle is something he saw when Kim lifted the cover for his first look. It is not a real parcel, a claim, or a number that gives anyone a place. He can invite Luka to inspect it or tell him about the mark without giving away the locker clip."
 "Aled described his practice card." :after #("cover-card") :pattern "ask ?thing about the practice card")
 (Beat "detail-hearing" "detail-hearing" luka.id
 "Luka says hearing a description and seeing the actual mark are different. If Aled speaks, Luka can repeat the words and say who told him; if Aled invites a look, Luka can report what he sees himself. He agreed to wait for the first look and is willing to follow either choice. Neither choice gives him the store's clip."
 "Luka described hearing and seeing." :after #("offer") :pattern "ask ?thing about hearing and seeing")
 (Beat "detail-return" "detail-return" kim.id
 "Kim says returning the clip means carrying the actual store object back to the staff Number Rail. The cover and Aled's card can remain at the public screen. If the clip stays for a direct look, Kim keeps it under supervision and will put it away after the check. The visitors do not need to carry it inside."
 "Kim described returning the clip." :after #("offer") :pattern "ask ?thing about returning the clip")
 (Beat "detail-agreement" "detail-agreement" aled.id
 "Aled says Luka's agreement to wait gave him time to inspect his own practice card first. It did not require Luka to leave the public street or give up the chance to speak. Aled can offer a later look or give a spoken account. The group can distinguish a decision from the actual movement of a cover or the telling of a mark."
 "Aled described the order of their agreement." :after #("offer") :pattern "ask ?thing about the first look")
 ) :rooms [road.id locker.id] :closed [locker.id] :cast {kim.id road.id aled.id road.id luka.id road.id}
 :props {rail.id locker.id clip.id rail.id screen None cover None card None mark None wait None table None rest None note None}
 :local {rail.id (Entity "feature" "the staff Number Rail" #("number rail" "rail") "The staff rail inside Basin Edge Locker.") table (Entity "feature" "the public reader table" #("reader table" "table") "A public table on Mirror Turn.") screen (Entity "feature" "the public reading screen" #("reading screen" "screen") "A small screen for Aled's practice card.") cover (Entity "feature" "the practice cover" #("practice cover" "cover") "A cover for Aled's practice card.") card (Entity "feature" "the practice card" #("practice card" "card") "Aled's separate practice card.") mark (Entity "feature" "the practice mark" #("practice mark" "mark") "A blue circle on Aled's practice card.") wait (Entity "feature" "the reader waiting place" #("waiting place") "A place for Luka to wait during Aled's first look.") rest (Entity "feature" "the cover rest" #("cover rest") "A place for the cover during a look.") note (Entity "feature" "the reader note" #("reader note") "A separate note about the reading agreement.")}
 :fixtures [rail.id clip.id table screen cover card mark wait rest note] :open-holders {table "on" screen "on" cover "on" card "on" wait "on" rest "on"} :aliases {clip.id #("rail clip" "number clip") kim.id #("kim") aled.id #("aled") luka.id #("luka")}
 :answers {"what does luka know" knowledge-answer "what did aled choose" plan-answer "what can be seen on the card" card-answer "where is the rail clip" (fn [w] (at-item w clip.id))} :village v))
(defclass NumberClipReaders [story-type]
 (defn here? [self id] (if (and (in id [card mark]) (= (.get self.positions card) cover)) False (.here? (super) id)))
 (defn description [self id] (cond (and (= id card) (not (= (.get self.positions card) cover))) "Aled's practice card shows a blue circle." True (.description (super) id))))
(setv story-type NumberClipReaders)
(setv common #("ask kim about the practice readers" "bring the number clip with kim" "agree to wait with luka" "open the practice card with kim" "read the practice card with aled" "cover the practice card with kim" "ask kim about the reading plans"))
(setv walkthroughs {"finish-direct" (+ common #("choose lukas private look with aled" "show the card to luka with kim" "finish the private look with luka")) "finish-spoken" (+ common #("choose a spoken account with aled" "tell luka about the card with aled" "finish the spoken account with luka"))})
(setv optional-walkthroughs {"finish-direct" (+ common #("ask kim about the locker boundary" "ask luka about waiting first" "ask aled what he remembers" "ask kim about the number clip" "ask aled about choosing a reader" "ask kim about the public screen" "ask aled about the practice card" "ask luka about hearing and seeing" "ask kim about returning the clip" "ask aled about the first look" "choose lukas private look with aled" "show the card to luka with kim" "finish the private look with luka"))})
(when (and (= __name__ "__main__") (in "--play" sys.argv)) (play-connected story-type))
