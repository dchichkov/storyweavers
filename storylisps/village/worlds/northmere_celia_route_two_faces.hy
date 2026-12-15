"Celia checks one real road join and keeps two observations of a practice sign separate."
(import sys)
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story play-connected at-item])
(setv v (Village) celia (v.fact "celia-cruz") bea (v.fact "bea-cruz") pavel (v.fact "pavel-cruz") pad (v.fact "celia-cruz-route-pad") home (v.one celia.id "home") lane (v.one home.id "street") basin (v.fact "basin-edge") table "celia-route-table" sign "celia-route-sign" front "celia-route-front-place" back "celia-route-back-place" face-cover "celia-route-face-cover" arrow "celia-route-arrow" blank "celia-route-blank-face" front-note "celia-route-front-note" back-note "celia-route-back-note" join-note "celia-route-join-note" copy "celia-route-copy" copy-note "celia-route-copy-note" walk-note "celia-route-walk-note")
(assert (= "driver" (get celia.fields "role")))
(assert (= "family" (get home.fields "access")))
(assert (in celia.id (bea.targets "parent")))
(assert (in pavel.id (bea.targets "parent")))
(assert (= celia.id (pad.one "owner")))
(assert (= home.id (pad.one "kept-at")))
(assert (pad.allowed? "shift" celia.id))
(assert (pad.allowed? "lend" celia.id))
(assert (not (pad.allowed? "take" bea.id)))
(assert (in basin.id (lane.targets "joins")))
(assert (in lane.id (basin.targets "joins")))
(defn accounts-answer [w] (cond (in "check-back" w.story) "Celia reported an arrow; Bea reported a plain face. The present practice sign has an arrow on one face and a plain other face; this does not prove the details of their earlier views." (in "check-front" w.story) "Celia reported an arrow and the present front face has one. Bea's plain-face check remains." (in "ask-bea" w.story) "Celia reported an arrow; Bea reported a plain face. The two present sign faces have not yet been checked." True "The two accounts have not yet both been heard."))
(defn view-answer [w] (cond (= (.get w.positions sign) back) (if (in "check-back" w.story) "The checked plain face of the practice sign is turned toward the lane table; the arrow face is behind it." "The other sign face is turned toward the lane table, but has not yet been checked.") (= (.get w.positions sign) front) (if (in "check-front" w.story) "The checked arrow face of the practice sign is turned toward the lane table; the plain face is behind it." "The first sign face is covered and has not yet been checked.") True "The practice sign has not yet been set out."))
(defn route-answer [w] (cond (in "check-basin" w.story) "Celia and Bea walked the direct join between Northmere Lane and Basin Edge, and Celia recorded that checked connection in her pad." (in "walk-basin" w.story) "Celia and Bea have walked to Basin Edge; Celia has not yet made the connection note there." True "Celia and Bea have not yet walked and recorded the direct road join."))
(defn plan-answer [w] (cond (in "finish-copy" w.story) "Celia holds her route pad; Bea holds her own copy of the checked join and two limited observations on Northmere Lane." (in "finish-walk" w.story) "Celia carries her route pad to Basin Edge and shows Pavel the checked notes there." (in "make-copy" w.story) "Bea has the separate checked copy; reading it to Pavel remains." (in "choose-copy" w.story) "Bea chose her own copy; it has not yet been written." (in "walk-again" w.story) "Celia carried her pad to Basin Edge with Bea and Pavel; showing its notes remains." (in "choose-walk" w.story) "Celia chose to show Pavel the pad at Basin Edge; the group has not yet gone there for that showing." True "The family has not yet chosen how to show Pavel the checked notes."))
(setv base (connected-story "The Sign Had Two Faces" lane.id
 "Celia and Bea disagree about a sign they noticed near the Northmere Lane and Basin Edge connection: Celia remembers an arrow, while Bea remembers a plain face. With Pavel, they check the actual two faces of a separate practice sign and walk the real direct road join. Celia keeps her own route pad; the family can show the checked notes at Basin Edge or give Bea a separate copy on the lane."
 "Hear both accounts, check the sign faces and the actual road join, then choose how Pavel will see the result."
 {"finish-copy" #("finish-copy" "Bea takes a separate copy of the checked join and the two observations.") "finish-walk" #("finish-walk" "Celia carries her pad to Basin Edge and shows Pavel the checked notes.")}
 #(
 (Beat "ask-celia" "ask-celia" celia.id
 "Celia is a driver and lives with her child Bea and Pavel at 21 Northmere Lane. She recalls seeing an arrow on a small practice sign near the connection toward Basin Edge. Bea remembers a plain sign instead. Celia says they should ask what each person saw before deciding who is wrong. Her family home remains closed to the visitor."
 "Celia recalls an arrow on a practice sign near the Basin Edge connection." :pattern "ask ?thing about the route")
 (Beat "ask-bea" "ask-bea" bea.id
 "Bea says she looked at the same small practice sign from the other side and saw a plain face. ‘I thought there was no arrow,’ she says. Celia does not ask her to take back what she saw. They agree that one sign may have two faces, but will check the actual practice sign before using that explanation. Neither account alone establishes the road connection."
 "Bea recalls a plain face on the practice sign." :after #("ask-celia") :pattern "ask ?thing about the sign")
 (Beat "ask-pavel" "ask-pavel" pavel.id
 "Pavel asks Celia to name both the observations and the road connection separately. A drawing of an arrow could be useful in a practice, he says, but it does not by itself prove which roads join. Bea suggests walking the direct connection with Celia and then showing him a note. Pavel agrees to stay on the public streets and let Celia decide what happens to her route pad."
 "Pavel asks for separate evidence about the sign and the road join." :after #("ask-bea") :pattern "ask ?thing about the two accounts")
 (Beat "ask-pad" "ask-pad" celia.id
 "Celia owns her route pad and normally keeps it at the family home. She may take, shift or lend it; Bea may not take it without her agreement. Celia offers to bring the actual pad outside and keep it under her care while they make notes. A separate copy for Bea would need Celia's later agreement; a note in the pad does not itself give the pad away."
 "Celia retains control of her own route pad." :after #("ask-pavel") :pattern "ask ?thing about the route pad")
 (Beat "set-sign" "set-sign" celia.id
 "Celia sets her own route pad on a public-side table under her care and brings out the separate small two-faced practice sign the family has been discussing. The first face is turned toward them beneath a removable cover. Bea and Pavel can inspect the covered sign before the cover is lifted. The sign is a practice object, not an official road sign, and the visitor has no permission to take Celia's pad."
 "Celia's pad and the practice sign are outside on Northmere Lane." :after #("ask-pad") :pattern "set the practice sign with ?thing" :reveal #(#(table lane.id) #(pad.id table) #(front table) #(back table) #(sign front) #(face-cover sign)))
 (Beat "check-front" "check-front" bea.id
 "Celia lifts the removable cover onto the table, and Bea looks at the actual face now turned toward the group. It has an arrow. Celia says that matches what she remembers seeing; Bea says it does not change her own plain-face account. Celia writes FRONT FACE: ARROW on a note in her actual route pad. They leave this face turned toward the viewer so the arrow can be checked before turning the sign."
 "The present front face has an arrow." :after #("set-sign") :pattern "check the first sign face with ?thing" :reveal #(#(face-cover table) #(arrow sign) #(front-note pad.id)))
 (Beat "turn-sign" "turn-sign" celia.id
 "Celia turns the actual practice sign to its other face. The arrow face is now behind the sign and cannot be seen from the group's place. Bea can inspect the other face before they write what it shows. The front-face note remains in Celia's pad as a record of the earlier check; neither road has been walked during the turn."
 "The sign's other face is toward the group; the arrow is hidden behind it." :after #("check-front") :pattern "turn the practice sign with ?thing" :reveal #(#(sign back) #(blank sign)))
 (Beat "check-back" "check-back" bea.id
 "Bea checks the actual other face and finds it plain. She says that matches her earlier account. Celia writes OTHER FACE: PLAIN on a separate note in her pad. Pavel says the present two faces make the different accounts possible, but do not prove every detail of either earlier look. The arrow remains on the opposite face, out of view from here."
 "The checked other face is plain." :after #("turn-sign") :pattern "check the other sign face with ?thing" :reveal #(#(blank sign) #(back-note pad.id)))
 (Beat "compare-views" "compare-views" pavel.id
 "Pavel compares the two notes. Celia reported an arrow and Bea reported a plain face; both present faces were checked separately. ‘The sign can show either face,’ he says. ‘We should not turn that into a claim about something neither of you saw.’ Bea agrees that her plain view did not show the hidden arrow. Celia agrees her arrow view did not show the plain back."
 "The checked faces explain how the two limited reports can both stand." :after #("check-back") :pattern "compare the sign accounts with ?thing")
 (Beat "restore-front" "restore-front" celia.id
 "Celia turns the same practice sign back to its arrow face. The arrow is visible again and the plain face is behind it. Both earlier check notes remain in her pad; turning the sign does not change what either person reported. She keeps the sign at the table while the family checks the actual road connection separately."
 "The same sign is turned back to its arrow face." :after #("compare-views") :pattern "turn the sign back with ?thing" :reveal #(#(sign front)))
 (Beat "walk-basin" "walk-basin" celia.id
 "Celia takes her own route pad from the table and walks with Bea and Pavel from Northmere Lane onto the directly joining Basin Edge. They use the public connection itself, not the practice arrow, as their road check. The sign stays at the lane table. The visitor can follow the family to Basin Edge; Celia has not yet written the checked connection in her pad."
 "Celia and the family have walked the direct connection to Basin Edge." :after #("restore-front") :pattern "walk the direct join with ?thing" :reveal #(#(pad.id celia.id) #(celia.id basin.id) #(bea.id basin.id) #(pavel.id basin.id)))
 (Beat "check-basin" "check-basin" bea.id
 "From Basin Edge, Bea points back to the same direct connection with Northmere Lane. Celia writes NORTHMERE LANE JOINS BASIN EDGE on a separate note in her own route pad. Pavel confirms that they walked this connection; the check does not establish any farther address or delivery. The pad remains with Celia."
 "Celia recorded the directly walked Northmere Lane and Basin Edge connection." :after #("walk-basin") :pattern "record the direct join with ?thing" :reveal #(#(join-note pad.id)))
 (Beat "return-lane" "return-lane" celia.id
 "Celia, Bea and Pavel return together to Northmere Lane. Celia carries her actual pad with the checked road note and the two separate face notes. The practice sign is still at the lane table with its arrow face toward the viewer. Pavel asks how he should see the checked result: a copy for Bea to read here, or Celia showing the pad at Basin Edge."
 "The family returns to the lane with Celia's checked pad." :after #("check-basin") :pattern "return to the lane with ?thing" :reveal #(#(celia.id lane.id) #(bea.id lane.id) #(pavel.id lane.id)))
 (Beat "discuss" "discuss" bea.id
 "Bea compares the ways to show Pavel. She can ask Celia to make a separate copy of the checked road join and each person's limited sign view, then read it to Pavel on the lane. Or Celia can carry her original pad back to Basin Edge and show Pavel its actual notes at the checked connection. The copy would belong to Bea; the pad remains Celia's in either plan."
 "Bea can read a separate copy or Celia can show the pad at Basin Edge." :after #("return-lane") :pattern "discuss showing the notes with ?thing")
 (Beat "choose-copy" "choose-copy" bea.id
 "Bea chooses a separate copy to read to Pavel on Northmere Lane. Celia agrees to copy only the checked direct connection and the two separately named observations. She keeps her original pad; the copy has not yet been written or given to Bea. Pavel waits to hear the actual words."
 "Bea chose a separate copy; it has not yet been written." :after #("discuss") :group "choice" :pattern "choose beas copy with ?thing")
 (Beat "make-copy" "make-copy" celia.id
 "Celia writes LANE JOINS BASIN EDGE; CELIA SAW ARROW; BEA SAW PLAIN FACE on a separate copy. She reads it against the three actual pad notes, then gives that copy to Bea. Celia keeps her own pad. The copy says what was checked or reported, not that any farther road, delivery or person's unseen view has been shown. Bea has not yet read it to Pavel."
 "Bea holds a separate copy of the checked join and limited accounts." :after #("choose-copy") :pattern "make beas route copy with ?thing" :reveal #(#(copy bea.id)))
 (Beat "finish-copy" "finish-copy" bea.id
 "Bea reads her actual copy to Pavel on Northmere Lane. Pavel repeats the checked connection and says the two sign accounts remain separately named. Bea keeps the copy; Celia keeps her own pad. Pavel writes BEA READ HER COPY ON THE LANE on a separate result note at the table. No one has promised a delivery or taken Celia's pad."
 "Bea keeps her copy after reading it to Pavel on the lane." :after #("make-copy") :group "ending" :pattern "finish reading beas copy with ?thing" :reveal #(#(copy-note table)))
 (Beat "choose-walk" "choose-walk" celia.id
 "Celia chooses to show her actual pad to Pavel at Basin Edge. She keeps the pad and asks Bea and Pavel to walk with her on the checked direct connection. They remain on Northmere Lane until they actually walk. The separate copy has not been made; the practice sign stays at the lane table."
 "Celia chose to show the pad at Basin Edge; the family has not yet walked there again." :after #("discuss") :group "choice" :pattern "choose the basin showing with ?thing")
 (Beat "walk-again" "walk-again" celia.id
 "Celia carries her own pad while she, Bea and Pavel walk the checked direct connection back to Basin Edge. The practice sign and its table stay on Northmere Lane. Celia has not yet shown the notes at the destination. The visitor can follow on the same public road connection."
 "The family has walked to Basin Edge for the pad showing." :after #("choose-walk") :pattern "walk to the basin showing with ?thing" :reveal #(#(celia.id basin.id) #(bea.id basin.id) #(pavel.id basin.id)))
 (Beat "finish-walk" "finish-walk" pavel.id
 "At Basin Edge, Celia shows Pavel the actual notes in her own pad: the direct join and the two separately named sign-face checks. Pavel reads them and points back toward Northmere Lane. Celia keeps the pad. He writes PAD SHOWN AT CHECKED BASIN JOIN on a separate result note at the public Basin Edge place. No copy or farther route is claimed."
 "Celia keeps her pad after showing its notes at Basin Edge." :after #("walk-again") :group "ending" :pattern "finish the basin showing with ?thing" :reveal #(#(walk-note basin.id)))
 (Beat "ask-first" "ask-first" bea.id
 "Bea recalls saying that the practice sign face she saw was plain. The group's later check found an arrow on one face and a plain other face. That does not make her earlier limited observation wrong or prove what Celia could see from Bea's place. The notes keep the reports separate."
 "Bea's earlier plain-face report remains separate." :after #("check-back") :pattern "ask ?thing about her first view")
 (Beat "ask-pad-late" "ask-pad-late" pavel.id
 "Pavel identifies the actual route pad as Celia's, normally kept at her family home. Celia may shift or lend it; Bea may not take it without her agreement. A separate copy, if Celia makes one, is not the original pad. The family can show or read a checked note without changing who owns the pad."
 "The route pad remains Celia's, separate from any copy." :after #("check-basin") :pattern "ask ?thing about the pad ownership")
 ) :rooms [lane.id basin.id home.id] :closed [home.id] :cast {celia.id lane.id bea.id lane.id pavel.id lane.id} :props {pad.id home.id table None sign None front None back None face-cover None arrow None blank None front-note None back-note None join-note None copy None copy-note None walk-note None}
 :local {table (Entity "feature" "outside route table" #("route table") "The separate public-side table on Northmere Lane.") sign (Entity "feature" "two faced practice sign" #("practice sign" "sign") "The separate practice sign with two faces, not an official road sign.") front (Entity "feature" "first sign facing place" #("first face place") "The place showing the first practice-sign face to the viewer.") back (Entity "feature" "other sign facing place" #("other face place") "The place showing the other practice-sign face to the viewer.") face-cover (Entity "item" "removable sign cover" #("sign cover") "The separate cover used before checking the first sign face.") arrow (Entity "item" "practice sign arrow" #("sign arrow" "arrow") "The arrow visible on the checked first face.") blank (Entity "item" "plain sign face" #("plain face") "The other face of the sign is plain.") front-note (Entity "item" "first face note" #("front note") "FRONT FACE: ARROW.") back-note (Entity "item" "other face note" #("back note") "OTHER FACE: PLAIN.") join-note (Entity "item" "checked road join note" #("join note") "NORTHMERE LANE JOINS BASIN EDGE, directly walked.") copy (Entity "item" "Bea's separate route copy" #("route copy" "copy") "LANE JOINS BASIN EDGE; CELIA SAW ARROW; BEA SAW PLAIN FACE.") copy-note (Entity "item" "copy reading note" #("result note") "BEA READ HER COPY ON THE LANE.") walk-note (Entity "item" "basin showing note" #("result note") "PAD SHOWN AT CHECKED BASIN JOIN.")}
 :fixtures [pad.id table sign front back face-cover arrow blank front-note back-note join-note copy copy-note walk-note] :open-holders {table "on" front "on" back "on" sign "on" pad.id "on"} :aliases {celia.id #("celia") bea.id #("bea") pavel.id #("pavel") pad.id #("route pad")} :answers {"accounts" accounts-answer "view" view-answer "route" route-answer "plan" plan-answer "where is route pad" (fn [w] (at-item w pad.id))} :village v))
(defclass RouteFaces [base]
 (defn here? [self id]
  (if (or (and (= id arrow) (not (= (.get self.positions sign) front))) (and (= id blank) (not (= (.get self.positions sign) back)))) False (.here? (super) id))))
(setv story-type RouteFaces entry-room lane.id anchor-facts #("celia-cruz-route-pad" "celia-cruz" "bea-cruz" "pavel-cruz" "northmere-21-northmere-lane" "northmere-lane" "basin-edge"))
(setv common #("ask celia about the route" "ask bea about the sign" "ask pavel about the two accounts" "ask celia about the route pad" "set the practice sign with celia" "check the first sign face with bea" "turn the practice sign with celia" "check the other sign face with bea" "compare the sign accounts with pavel" "turn the sign back with celia" "walk the direct join with celia" "go to basin edge" "record the direct join with bea" "return to the lane with celia" "go to northmere lane" "discuss showing the notes with bea"))
(setv walkthroughs {"finish-copy" (+ common #("choose beas copy with bea" "make beas route copy with celia" "finish reading beas copy with bea")) "finish-walk" (+ common #("choose the basin showing with celia" "walk to the basin showing with celia" "go to basin edge" "finish the basin showing with pavel"))})
(setv optional-walkthroughs {"finish-copy" (+ common #("ask bea about her first view" "ask pavel about the pad ownership" "choose beas copy with bea" "make beas route copy with celia" "finish reading beas copy with bea"))})
(when (and (= __name__ "__main__") (in "--play" sys.argv)) (play-connected story-type))
