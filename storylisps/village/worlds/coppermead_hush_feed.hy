"Ravi and Mira make a quiet feeding place for Hush."
(import sys)
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.rules [RuleError])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item play-connected])
(setv v (Village) hen (v.fact "coppermead-hush") scoop (v.fact "coppermead-hush-feed-scoop") ravi (v.fact "ravi-kaur") mira (v.fact "mira-kaur") home (v.one hen.id "home") road (v.one home.id "street") mat "hush-feed-mat" tin "hush-feed-tin" grain "hush-grain" near "hush-near-place" far "hush-far-place" screen "hush-low-screen" note "hush-feed-note" water "hush-water-tin")
(assert (= (get hen.fields "species") "hen"))
(assert (= (hen.one "owner") ravi.id))
(assert (= (hen.one "home") home.id))
(assert (= (scoop.one "owner") ravi.id))
(assert (= (scoop.one "used-with") hen.id))
(assert (scoop.allowed? "shift" ravi.id))
(assert (in mira.id (ravi.targets "child")))
(assert (= (get home.fields "access") "family"))
(setv entry-room road.id anchor-facts #("coppermead-hush" "coppermead-hush-feed-scoop" "ravi-kaur" "mira-kaur" "coppermead-21-copper-way" "copper-way"))
(defn feed-answer [w] (cond (in "feed-near" w.story) "Ravi put the grain in the tin at the near place. Hush came to the tin on this turn." (in "feed-far" w.story) "Ravi put the grain in the tin at the far place behind the low screen. Hush came to the tin on this turn." (in "measured" w.story) "Ravi measured one scoop of grain, but has not put it in the feeding tin yet." True "Ravi has not measured the grain for this turn yet."))
(defn place-answer [w] (cond (in "near-end" w.story) "The tin is at the near place on the mat, and the low screen stays at the side." (in "far-end" w.story) "The tin is at the far place on the mat, behind the low screen." True "The family has not finished setting a feeding place."))
(setv story-type (connected-story "A Quiet Place for Hush" road.id
 "Hush is Ravi's shy hen. Ravi invites the visitor inside the family home for one feed. Mira wants to see Hush come to the tin, but knows that standing close may give the hen less room. Ravi measures the grain in Hush's own scoop, and the family can choose a near place with everyone waiting back or a far place with a low screen. They will watch what happens on this turn."
 "Ask Ravi, prepare one feed, and choose a place where Hush can approach without being held."
 {"near-end" #("near-feed" "Hush came to the near tin while the group waited back.") "far-end" #("screen-feed" "Hush came to the far tin behind the screen.")}
 #((Beat "invite" "ask-hush" ravi.id
 "On Copper Way, Ravi says Hush is his hen and it is time for a feed. Mira wants to watch but remembers the hen can be shy. 'Come inside for this feed,' Ravi says. 'I will use Hush's scoop. We can leave a clear way to the tin and give Hush room to choose.' Mira goes in with him."
 "Ravi invited the visitor to watch one feed." :reveal #(#(ravi.id home.id) #(mira.id home.id) #(mat home.id) #(near mat) #(far mat) #(tin home.id) #(screen home.id) #(water home.id) #(hen.id home.id)) :pattern "ask ?thing about hush")
 (Beat "heard" "ask-feed" ravi.id
 "Inside, Ravi points to Hush's feed scoop on the shelf. 'This is mine to use for Hush. Please ask rather than taking it.' Mira sees Hush standing at the side of the room. Ravi says the hen can walk to the tin or stay where it is; no one needs to catch it."
 "Ravi explained the scoop and left Hush room to move." :after #("invite") :pattern "ask ?thing about the feed")
 (Beat "measured" "measure-feed" ravi.id
 "Ravi takes Hush's own scoop from the shelf and measures one scoop of grain. He sets the scoop and its grain beside the empty feeding tin, within his reach. Mira asks, 'Is the grain in the tin yet?' 'Not yet,' Ravi says. 'First we choose where the tin will go.'"
 "Ravi measured one scoop; the grain is still in the scoop." :after #("heard") :reveal #(#(scoop.id mat) #(grain scoop.id)) :pattern "measure the grain with ?thing")
 (Beat "heard-mira" "ask-mira" mira.id
 "Mira points to the near end of the mat. 'I could see from here, but I do not want to stand over Hush.' Ravi agrees she can move back after setting the tin there. Mira also sees a far place where a low screen could give Hush a side away from the group. Both places leave an open route."
 "Mira described a near place and a far place with a screen." :after #("measured") :pattern "ask ?thing about the feeding place")
 (Beat "near-choice" "place-near" ravi.id
 "Ravi sets the empty feeding tin at the near place on the mat. Mira steps back to the side of the room, leaving the way from Hush to the tin clear. The screen stays aside. Ravi keeps the measured grain in the scoop until the family is ready to watch."
 "Ravi placed the empty tin at the near place." :after #("heard-mira") :group "place" :reveal #(#(tin near) #(mira.id home.id)) :pattern "place the tin near with ?thing")
 (Beat "feed-near" "put-near" ravi.id
 "Ravi tips the measured grain from Hush's scoop into the tin. He returns the scoop to the shelf, then joins Mira at the side. Hush walks to the near tin and begins to eat. Mira smiles but stays back; Ravi says this is what happened for this feed, not a promise for another day."
 "Hush approached the near tin on this feed." :after #("near-choice") :reveal #(#(grain tin) #(scoop.id home.id) #(hen.id near)) :pattern "put the grain in the near tin with ?thing")
 (Beat "near-end" "finish-near" mira.id
 "Mira writes that Hush came to the near tin while everyone waited back. She leaves the note on the shelf. The screen was not needed for this turn, and the tin stays at the near place until Ravi is ready to clear it. Ravi thanks her for waiting rather than moving toward the hen."
 "Mira recorded the near feed." :after #("feed-near") :reveal #(#(note home.id)) :pattern "finish the near feed with ?thing")
 (Beat "far-choice" "place-far" ravi.id
 "Ravi sets the empty tin at the far place on the mat. Mira puts the low screen beside it, not across the route from Hush. She moves to the side with Ravi. 'I can see less from here,' she says, 'but Hush has a side away from us.' Ravi keeps the grain in the scoop for now."
 "Ravi placed the tin at the far place and Mira set the screen beside it." :after #("heard-mira") :group "place" :reveal #(#(tin far) #(screen far)) :pattern "place the tin far with ?thing")
 (Beat "feed-far" "put-far" ravi.id
 "Ravi tips the measured grain from Hush's scoop into the far tin and returns the scoop to the shelf. Hush walks around the open side of the screen and begins to eat. Mira can see the tin only from the side, so she stays there. Ravi says the result belongs to this one feed."
 "Hush approached the far tin on this feed." :after #("far-choice") :reveal #(#(grain tin) #(scoop.id home.id) #(hen.id far)) :pattern "put the grain in the far tin with ?thing")
 (Beat "far-end" "finish-far" mira.id
 "Mira writes that Hush came to the far tin with the screen at one side. She leaves the note on the shelf. The tin and screen stay at the far place until Ravi clears them. 'I saw less,' Mira says, 'but I saw Hush come by the open side.' Ravi thanks her for keeping that way clear."
 "Mira recorded the far feed." :after #("feed-far") :reveal #(#(note home.id)) :pattern "finish the far feed with ?thing")
 (Beat "detail-scoop" "detail-scoop" ravi.id "Ravi shows Mira the feed scoop. It belongs to him, is kept at this family home, and is used with Hush. He has agreed to shift it for this feed. The visitor may watch and ask, but Ravi has not given the scoop away. Once the grain is in the tin, he will put it back on the shelf." "Ravi explained the scoop." :after #("heard-mira") :pattern "ask ?thing about the scoop")
 (Beat "detail-hen" "detail-hen" ravi.id "Ravi says Hush is a hen and tends to be shy. The family knows Hush, but that does not tell them exactly how the hen will act today. He looks for an open route and gives the hen space. Mira says she can wait without reaching toward Hush or asking someone to hold it." "Ravi described Hush." :after #("heard-mira") :pattern "ask ?thing about the hen")
 (Beat "detail-near" "detail-near" mira.id "Mira points to the near end of the mat. From a place at the side she can see the tin clearly, but only if she remembers to step away after helping. 'I want a good look,' she says. 'Hush still needs a way in and a way out.' Ravi agrees that waiting back is part of the near plan." "Mira explained the near place." :after #("heard-mira") :pattern "ask ?thing about the near place")
 (Beat "detail-far" "detail-far" mira.id "Mira points to the far end of the mat and holds the low screen beside it. She can see only part of the tin from the side of the room. The screen would give Hush a side away from the people, provided its open end faces the hen's route. Ravi says they must set it without closing that route." "Mira explained the far place." :after #("heard-mira") :pattern "ask ?thing about the far place")
 (Beat "detail-water" "detail-water" ravi.id "Ravi shows the separate water tin. It stays where Hush can reach it and is not the grain tin. He will check the water as part of his own care. The family is deciding where to put this one feed, not moving all of Hush's things or deciding that a screen is always needed." "Ravi showed the water tin." :after #("heard-mira") :pattern "ask ?thing about the water")
 (Beat "detail-mat" "detail-mat" mira.id "Mira points out the two ends of the feeding mat. The near place gives her a clearer view if she waits back. The far place has room for the low screen but gives her a less direct view. Both are inside the family home, and both can leave Hush a clear route to and from the tin." "Mira showed the feeding mat." :after #("heard-mira") :pattern "ask ?thing about the mat")
 (Beat "detail-amount" "detail-amount" ravi.id "Ravi says he measured a single scoop for this feed. ‘I keep it in the scoop until we choose a place for the tin,’ he says. ‘Then I tip it in myself and put my scoop back.’ The amount is for Hush now, not a rule for every hen." "Ravi explained the measured grain." :after #("heard-mira") :pattern "ask ?thing about the amount")
 (Beat "detail-screen" "detail-screen" mira.id "Mira holds the low screen upright to show how it could stand beside the far place. It is not a box and does not close around Hush. One end stays open for the hen. Mira can move it away later with Ravi's agreement; the screen itself does not make Hush approach." "Mira showed the low screen." :after #("heard-mira") :pattern "ask ?thing about the screen")
 (Beat "detail-wait" "detail-wait" ravi.id "Ravi says the group can set the tin down and wait to one side. If Hush does not come, they can leave space and consider the feed again; nobody needs to carry the hen to the tin. In this visit they will describe the one turn they actually see, rather than speak for every future feed." "Ravi discussed waiting." :after #("heard-mira") :pattern "ask ?thing about waiting")
 (Beat "detail-visit" "detail-visit" mira.id "Mira says the home is for the family and Hush. Ravi invited the visitor in for this feed, while Ravi and Mira prepare it. The invitation does not make the scoop or hen the visitor's. Mira is glad of company, but says the group can keep its voices low and leave the hen an open path." "Mira described the visit." :after #("heard-mira") :pattern "ask ?thing about visiting")
 (Beat "detail-note" "detail-note" mira.id "Mira has paper for a short note after the feed. She can write where the tin stood and whether Hush came to it on this turn. Ravi asks her not to write that Hush will always choose the same place. The note will stay at home, where the family can read what they observed." "Mira explained her note." :after #("heard-mira") :pattern "ask ?thing about the note")
 (Beat "detail-choice" "detail-choice" ravi.id "Ravi asks Mira to name what changes. She says the near tin is easy for her to see, with everyone waiting back. The far tin stands beside a screen, so Hush has one side away from the group and Mira has a smaller view. Ravi says either arrangement keeps the route open and uses the same measured grain." "Ravi and Mira compared the plans." :after #("heard-mira") :pattern "ask ?thing what the places change")
 ) :rooms [road.id home.id] :cast {ravi.id road.id mira.id road.id hen.id home.id}
 :props {scoop.id home.id mat None tin None grain None near None far None screen None note None water None}
 :local {mat (Entity "feature" "Hush's feeding mat" #("feeding mat" "mat") "The mat has a near place and a far place for the feed tin.") near (Entity "feature" "the near place" #("near place") "The near end of Hush's feeding mat.") far (Entity "feature" "the far place" #("far place") "The far end of Hush's feeding mat.") tin (Entity "feature" "Hush's feed tin" #("feed tin" "tin") "A tin for the measured grain.") grain (Entity "item" "the measured grain" #("grain") "One scoop of grain for Hush's feed.") screen (Entity "feature" "the low screen" #("screen") "A low screen that can stand beside the far place.") note (Entity "item" "Mira's feed note" #("feed note" "note") "Mira's note of this feed.") water (Entity "feature" "Hush's water tin" #("water tin") "A separate tin of water for Hush.")}
 :fixtures [scoop.id mat near far tin grain screen note water] :open-holders {mat "on" near "on" far "on" tin "in" scoop.id "in"} :aliases {ravi.id #("ravi") mira.id #("mira") hen.id #("hush")}
 :answers {"where is the grain" (fn [w] (at-item w grain)) "what happened to the feed" feed-answer "where is the feeding tin" (fn [w] (at-item w tin)) "what feeding place did they choose" place-answer "where is hush" (fn [w] (at-item w hen.id)) "where is the feed scoop" (fn [w] (at-item w scoop.id))} :village v))
(defclass HushFeed [story-type]
 (defn before-travel [self room]
  (when (= room home.id)
   (when self.ending (raise (RuleError "Ravi's invitation was for the feed that just ended.")))
   (when (not (in "invite" self.story)) (raise (RuleError "This is a family home. Ask Ravi before entering for the feed."))))
  (.before-travel (super) room))
 (defn description [self item] (cond (and (= item note) (in "near-end" self.story)) "Mira wrote that Hush came to the near tin while everyone waited back." (and (= item note) (in "far-end" self.story)) "Mira wrote that Hush came to the far tin beside the low screen." True (.description (super) item))))
(setv story-type HushFeed)
(setv walkthroughs {"near-end" #("ask ravi about hush" "go to 21 copper way" "ask ravi about the feed" "measure the grain with ravi" "ask mira about the feeding place" "place the tin near with ravi" "put the grain in the near tin with ravi" "finish the near feed with mira") "far-end" #("ask ravi about hush" "go to 21 copper way" "ask ravi about the feed" "measure the grain with ravi" "ask mira about the feeding place" "place the tin far with ravi" "put the grain in the far tin with ravi" "finish the far feed with mira")})
(setv optional-walkthroughs {"far-end" #("ask ravi about hush" "go to 21 copper way" "ask ravi about the feed" "measure the grain with ravi" "ask mira about the feeding place" "ask ravi about the scoop" "ask ravi about the hen" "ask mira about the near place" "ask mira about the far place" "ask ravi about the water" "ask mira about the mat" "ask ravi about the amount" "ask mira about the screen" "ask ravi about waiting" "ask mira about visiting" "ask mira about the note" "ask ravi what the places change" "place the tin far with ravi" "put the grain in the far tin with ravi" "finish the far feed with mira")})
(when (and (= __name__ "__main__") (in "--play" sys.argv)) (play-connected story-type))
