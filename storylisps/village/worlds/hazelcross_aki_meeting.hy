"Where Aki Meets Hana"
(import sys)
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story play-connected])
(setv village (Village) aki (village.fact "aki-kish") hana (village.fact "hana-kish") pio (village.fact "pio-kish") home (village.one aki.id "home") long (village.one home.id "street") cross (village.fact "cross-piece") cafe (village.fact "cross-piece-cafe") lodge (village.fact "paddock-lodge") drawing "aki-meeting-drawing" note "aki-meeting-note")
(assert (in hana.id (aki.targets "sibling")))
(assert (= pio.id (aki.one "parent")))
(assert (= long.id (lodge.one "street")))
(assert (= cross.id (cafe.one "street")))
(assert (in cross.id (long.targets "joins")))
(assert (= "public" (get cafe.fields "access") (get lodge.fields "access")))
(defn result-answer [w] (cond (in "finish-cafe" w.story) "Aki met Hana at Cross Piece Cafe and gave her the drawing; Pio kept the meeting note." (in "finish-lodge" w.story) "Aki met Hana at Paddock Lodge and gave her the drawing; Pio kept the meeting note." True "Aki and Hana have not finished their meeting."))
(defn route-answer [w] (cond (in "choose-cafe" w.story) "From Long Paddock, Aki follows the joining road to Cross Piece and the cafe." (in "choose-lodge" w.story) "Aki stays on Long Paddock to reach Paddock Lodge." (in "check-map" w.story) "The lodge is on Long Paddock; Cross Piece joins it and leads to the cafe." True "The two meeting routes have not been checked."))
(defn agreement-answer [w] (if (in "agree-wait" w.story) "Hana will wait at the chosen place; if Aki cannot come, Pio will be told rather than leaving Hana guessing." "The Aki and Hana have not agreed what to do if the meeting changes."))
(setv story-type
 (connected-story "Where Aki Meets Hana" long.id
 "On Long Paddock, Aki wants to give their sibling Hana a drawing after a short walk. Hana can meet them at Paddock Lodge on this street or at Cross Piece Cafe on the joining street. Pio asks them to agree on one place and a way to report a change before anyone leaves."
 "Check both routes and bring Aki's drawing to Hana at the chosen place."
 {"finish-lodge" #("finish-lodge" "Aki meets Hana at Paddock Lodge.") "finish-cafe" #("finish-cafe" "Aki meets Hana at Cross Piece Cafe.")}
 #((Beat "ask-aki" "ask-aki" aki.id
    "Aki holds a drawing flat against a card. ‘I want Hana to see it before she leaves for her next visit,’ they say. ‘We can meet at Paddock Lodge or Cross Piece Cafe, but I don't want to arrive at one while she waits at the other.’ Hana agrees to choose the place together, and Pio offers to keep a note of the plan."
    "Aki wants to give Hana a drawing at one agreed meeting place." :pattern "ask ?thing about the drawing" :reveal #(#(drawing aki.id) #(note pio.id)))
   (Beat "ask-hana" "ask-hana" hana.id
    "Hana points along Long Paddock toward the lodge, then toward the turn to Cross Piece. ‘I can wait at either place,’ she says. ‘Please tell me before I leave which one you choose.’ Aki asks whether Hana wants the drawing folded. She says she would rather see it flat, so Aki keeps it on the card."
    "Hana can wait at either place and prefers the drawing flat." :pattern "ask ?thing about meeting" :after #("ask-aki"))
   (Beat "check-map" "check-map" pio.id
    "Pio points to the two street names on a small route sketch. Paddock Lodge is on Long Paddock, the street where they stand. Cross Piece joins Long Paddock, and the cafe is on Cross Piece. Aki traces each route from the start. The sketch establishes which street to follow; it does not give a travel time or say that Hana is already at either place."
    "Pio checked the lodge on Long Paddock and the cafe on the joining Cross Piece." :pattern "check the two routes with ?thing" :after #("ask-hana"))
   (Beat "try-lodge" "try-lodge" aki.id
    "Aki traces the lodge route on the sketch: stay on Long Paddock until the public lodge. Pio asks where Hana will be. Aki points to the lodge entrance, and Hana says she can wait inside the public place. The route avoids a turn onto another street. This is a plan on paper; neither sibling has gone there yet."
    "Aki followed a route to Paddock Lodge along the current street." :pattern "trace the lodge route with ?thing" :after #("check-map"))
   (Beat "try-cafe" "try-cafe" aki.id
    "Aki traces the cafe route: follow Long Paddock to the turn, take Cross Piece, and find the public cafe on that street. Hana points to the same cafe on the sketch. Pio asks if the sketch proves how long the walk will take. Aki says no; it shows the joining streets and destination, not a clock time."
    "Aki followed the turn onto Cross Piece and the route to the cafe." :pattern "trace the cafe route with ?thing" :after #("try-lodge"))
   (Beat "compare" "compare" hana.id
    "Hana says she can sit at either public place while waiting. The lodge plan stays on Long Paddock; the cafe plan uses the turn onto Cross Piece. Aki likes that the cafe route gives them a turn to practice, but the lodge is also a place Hana can reach. Neither plan matters unless both Aki and Hana know the same choice."
    "Hana compared waiting at the lodge with waiting at the cafe." :pattern "compare the meeting places with ?thing" :after #("try-cafe"))
   (Beat "agree-wait" "agree-wait" pio.id
    "Pio writes space for one chosen place on the meeting note. Hana says she will wait there, not switch places without telling anyone. If Aki cannot come, they will tell Pio, who can help get a message to Hana rather than assuming she already knows. Aki agrees to carry the drawing flat and tell Hana the chosen place before leaving."
    "The group agreed on one waiting place and a way to report a change." :pattern "agree the meeting plan with ?thing" :after #("compare"))
   (Beat "choose-lodge" "choose-lodge" hana.id
    "You choose Paddock Lodge. Aki tells Hana to wait at the public lodge on Long Paddock. Pio writes ‘Paddock Lodge’ on the note and reads it back to both Aki and Hana. Hana goes ahead to the lodge; Aki keeps the drawing flat and prepares to follow along the same street."
    "Hana went to Paddock Lodge and Pio recorded that choice." :pattern "choose the lodge with ?thing" :after #("agree-wait") :group "plan" :reveal #(#(hana.id lodge.id)))
   (Beat "finish-lodge" "finish-lodge" hana.id
    "At Paddock Lodge, Aki finds Hana at the agreed public place and gives her the drawing. Hana looks at it flat, then points out a line she likes. Pio keeps the meeting note back on Long Paddock. The group has completed the lodge meeting; nobody was sent to the cafe."
    "Aki gave Hana the drawing at Paddock Lodge." :pattern "give the drawing to ?thing" :after #("choose-lodge") :group "ending" :reveal #(#(drawing hana.id) #(aki.id lodge.id)))
   (Beat "choose-cafe" "choose-cafe" hana.id
    "You choose Cross Piece Cafe. Aki tells Hana to wait at the public cafe on Cross Piece. Pio writes ‘Cross Piece Cafe’ on the note and reads it back to both Aki and Hana. Hana goes ahead to the cafe; Aki keeps the drawing flat and prepares to follow the joining street."
    "Hana went to Cross Piece Cafe and Pio recorded that choice." :pattern "choose the cafe with ?thing" :after #("agree-wait") :group "plan" :reveal #(#(hana.id cafe.id) #(aki.id cross.id)))
   (Beat "check-turn" "check-turn" aki.id
    "At Cross Piece, Aki checks the street name and points back toward Long Paddock. The turn matches the route Pio showed. Aki keeps the drawing flat and points toward the public cafe on this street. They have reached the joining road, not yet met Hana; the next step is to go to the cafe."
    "Aki checked the turn from Long Paddock onto Cross Piece before continuing." :pattern "check the turn with ?thing" :after #("choose-cafe"))
   (Beat "finish-cafe" "finish-cafe" hana.id
    "At Cross Piece Cafe, Aki finds Hana at the agreed public place and gives her the drawing. Hana looks at it flat, then points out a line she likes. Pio keeps the meeting note back on Long Paddock. The group has completed the cafe meeting; nobody was sent to the lodge."
    "Aki gave Hana the drawing at Cross Piece Cafe." :pattern "give the drawing at the cafe to ?thing" :after #("check-turn") :group "ending" :reveal #(#(drawing hana.id) #(aki.id cafe.id)))
   (Beat "ask-siblings" "ask-siblings" hana.id
    "Hana says Aki is her sibling, so she knows how much care they put into the drawing. Aki says being family does not tell either of them which place the other has in mind. They still want to name a destination and repeat it before leaving. Pio agrees that a familiar person can be left waiting at the wrong place just like anyone else."
    "Aki and Hana chose to name a meeting place despite knowing each other well." :pattern "ask ?thing why the place matters" :after #("ask-hana"))
   (Beat "ask-lodge" "ask-lodge" pio.id
    "Pio points to the lodge on Long Paddock. He looks after the public place and says Hana may wait there. Aki follows the line from their starting street to the lodge without taking a turn. Pio does not write a time on the note because the sketch only shows places and joining streets."
    "Pio confirmed the public lodge is on the starting street." :pattern "ask ?thing about the lodge route" :after #("check-map"))
   (Beat "ask-cross" "ask-cross" aki.id
    "Aki points to the junction on the sketch and reads Long Paddock, then Cross Piece. The cafe is on the second street. Hana asks whether the two streets are the same road. Aki shows the turn between them. They will look for the street name at the turn rather than assume a particular walking time."
    "Aki identified the turn onto Cross Piece before the cafe." :pattern "ask ?thing about the turn" :after #("check-map"))
   (Beat "ask-lodge-wait" "ask-lodge-wait" hana.id
    "Hana says she can wait inside the public lodge if that place is chosen. Aki asks whether they should look at the cafe first. Hana says no: a meeting needs one chosen place, and going to the other would delay them without checking where she promised to wait. Pio leaves the note blank until the choice."
    "Hana will wait at the lodge if it is the chosen place." :pattern "ask ?thing about waiting at the lodge" :after #("try-lodge"))
   (Beat "ask-cafe-wait" "ask-cafe-wait" hana.id
    "Hana says she can wait at the public cafe if that place is chosen. She points to Cross Piece on the sketch. Aki repeats that the cafe is after the turn, not on Long Paddock. Pio asks whether that establishes when Aki will arrive; Aki says it does not, so no time is added to the route sketch."
    "Hana will wait at the cafe if chosen, after Aki takes the Cross Piece turn." :pattern "ask ?thing about waiting at the cafe" :after #("try-cafe"))
   (Beat "ask-note" "ask-note" pio.id
    "Pio holds the meeting note with one blank place for a destination. He will write the chosen place and read it to both Aki and Hana. Aki asks why there is not a second destination. Pio says writing both without saying which is the meeting place could bring them to different places. A later change needs another message."
    "Pio will record one destination and read it to both people." :pattern "ask ?thing about the meeting note" :after #("compare"))
   (Beat "ask-change" "ask-change" hana.id
    "Hana asks what happens if the chosen cafe or lodge is not available. Aki suggests telling Pio before changing the meeting place. Hana agrees not to leave a new destination only in her own head. The group can make a new plan, but the current note will name just the place they have actually chosen."
    "Hana will tell Pio if the chosen meeting place needs to change." :pattern "ask ?thing about a changed plan" :after #("agree-wait"))
   (Beat "ask-flat" "ask-flat" aki.id
    "Aki checks that the drawing lies flat against its card. Hana does not need to see it until they meet, and Aki wants to hand it over themselves. Pio offers to carry it; Aki thanks him but keeps it. The separate meeting note can travel with Pio without giving away the drawing."
    "Aki kept the drawing flat and retained it for the handoff." :pattern "ask ?thing about carrying it flat" :after #("agree-wait"))
   (Beat "ask-choice" "ask-choice" hana.id
    "Hana repeats the choices to Aki: lodge on Long Paddock or cafe on Cross Piece. She can wait at either. Aki agrees to tell her the chosen place before they separate, and Pio will read it from the note. Hana asks the visitor to choose the route for this meeting."
    "Hana accepted either destination after both people hear the choice." :pattern "ask ?thing which place to choose" :after #("agree-wait"))
   (Beat "ask-drawing" "ask-drawing" aki.id
    "You ask to take Aki's drawing ahead. Aki says they want to give it to Hana themselves and have not offered it to the visitor. Pio can keep the separate meeting note. Aki keeps the drawing flat against the card, so the route and the choice of place do not require someone else to handle it."
    "Aki retained the drawing for their own handoff to Hana." :pattern "ask ?thing who carries the drawing" :after #("ask-aki")))
 :rooms [long.id cross.id lodge.id cafe.id] :cast {aki.id long.id hana.id long.id pio.id long.id}
 :props {drawing None note None}
 :local {drawing (Entity "feature" "Aki's drawing" #("drawing") "A drawing kept flat for Hana to see.") note (Entity "feature" "Pio's meeting note" #("meeting note" "note") "A note naming the meeting place Aki and Hana choose.")}
 :fixtures [drawing note] :aliases {aki.id #("aki") hana.id #("hana") pio.id #("pio")}
 :answers {"where did aki meet hana" result-answer "which route was chosen" route-answer "what if the plan changes" agreement-answer} :village village))
(setv entry-room long.id anchor-facts #("aki-kish" "hana-kish" "pio-kish" "hazelcross-25-long-paddock" "long-paddock" "cross-piece" "paddock-lodge" "cross-piece-cafe")
 walkthroughs {"finish-lodge" #("ask aki about the drawing" "ask hana about meeting" "check the two routes with pio" "trace the lodge route with aki" "trace the cafe route with aki" "compare the meeting places with hana" "agree the meeting plan with pio" "choose the lodge with hana" "go to paddock lodge" "give the drawing to hana") "finish-cafe" #("ask aki about the drawing" "ask hana about meeting" "check the two routes with pio" "trace the lodge route with aki" "trace the cafe route with aki" "compare the meeting places with hana" "agree the meeting plan with pio" "choose the cafe with hana" "go to cross piece" "check the turn with aki" "go to cross piece cafe" "give the drawing at the cafe to hana")})
(setv optional-walkthroughs {"finish-lodge" #("ask aki about the drawing" "ask aki who carries the drawing" "ask hana about meeting" "ask hana why the place matters" "check the two routes with pio" "ask pio about the lodge route" "ask aki about the turn" "trace the lodge route with aki" "ask hana about waiting at the lodge" "trace the cafe route with aki" "ask hana about waiting at the cafe" "compare the meeting places with hana" "ask pio about the meeting note" "agree the meeting plan with pio" "ask hana about a changed plan" "ask aki about carrying it flat" "ask hana which place to choose" "choose the lodge with hana" "go to paddock lodge" "give the drawing to hana")})
(when (and (= __name__ "__main__") (in "--play" sys.argv)) (play-connected story-type))
