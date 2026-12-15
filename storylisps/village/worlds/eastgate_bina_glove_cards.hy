"Bina tests two card edges and reports the result to Nia."
(import sys)
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item play-connected])
(setv v (Village) gloves (v.fact "bina-gray-gloves") bina (v.one gloves.id "owner") home (v.one gloves.id "kept-at") road (v.one home.id "street") shelter (v.fact "gravel-bus-shelter") nia (v.fact "nia-gray") meg (v.fact "meg-gray") table "bina-glove-card-table" tray "bina-glove-card-tray" hand "bina-glove-card-hand" edge "bina-glove-card-edge" thick "bina-glove-thick-card" thin "bina-glove-thin-card" frame "bina-glove-picture-frame" note "bina-glove-check-note" plan "bina-glove-plan")
(assert (= (gloves.one "owner") bina.id))
(assert (gloves.allowed? "shift" bina.id))
(assert (= (gloves.one "kept-at") home.id))
(assert (= (get home.fields "access") "family"))
(assert (= (get shelter.fields "access") "public"))
(assert (in nia.id (bina.targets "child")))
(assert (in nia.id (meg.targets "child")))
(setv entry-room road.id anchor-facts #("bina-gray-gloves" "bina-gray" "nia-gray" "meg-gray" "eastgate-27-gravel-cross" "gravel-cross" "gravel-bus-shelter"))
(defn gloves-place [w] (cond (= (.get w.positions gloves.id) bina.id) "Bina is wearing her gloves." (= (.get w.positions gloves.id) table) "Bina's gloves are on the outside card table." True (at-item w gloves.id)))
(defn checked [w] (cond (in "thin-result" w.story) "Bina lifted the thick card with her gloves; the thin card slipped back onto the tray during her one try." (in "thin-try" w.story) "Bina has the thin card at the edge for a try; its result has not yet been checked." (in "thick-result" w.story) "Bina lifted the thick card with her gloves and returned it to the tray; the thin card has not yet been tried." (in "thick-lift" w.story) "Bina has lifted the thick card with her gloves; she has not returned it to the tray yet." True "Bina has not yet finished a grip check."))
(defn nia-knows [w] (cond (in "tell-nia" w.story) "The visitor told Nia that Bina lifted the thick card and that the thin card slipped in one try with her gloves." (in "ask-before" w.story) "Nia said she had not seen the check or heard its result." True "Nia has not yet been asked what she knows about the check."))
(defn choice [w] (cond (in "choose-thick" w.story) "Nia chose her thick card for the picture; Bina agreed to keep her gloves on while placing it." (in "choose-thin" w.story) "Nia chose her thin card for the picture; Bina agreed to remove her gloves before placing it." (in "ask-options" w.story) "Nia is choosing between her thick and thin cards after hearing the report." True "Nia has not yet chosen a card after hearing the report."))
(defn placed [w] (cond (in "place-thick" w.story) "Bina placed Nia's thick card in the picture frame while wearing her gloves." (in "place-thin" w.story) "Bina placed Nia's thin card in the picture frame after removing her gloves." True "Nia's chosen card has not yet been placed in the frame."))
(setv story-type (connected-story "Bina's Gloves and Nia's Cards" road.id
 "Bina is wearing her own gloves when Nia asks her to help place a card in a picture frame. Bina tests a thick and a thin card outside; Nia is with Meg in the public shelter and cannot see that check. The visitor can report what actually happened, then Nia chooses her card and Bina chooses how to handle it."
 "Watch Bina's check, tell Nia what happened, and help carry out the agreed card choice."
 {"thick-end" #("thick-card-gloves-on" "Bina places the thick card while wearing her gloves.") "thin-end" #("thin-card-gloves-off" "Bina removes her gloves and places the thin card.")}
 #((Beat "ask-bina" "ask-bina" bina.id
 "On Gravel Cross, Bina wears her own gloves. 'Nia wants one of her cards in a little picture frame,' she says. 'I can help, but I want to see how these edges feel with my gloves before I promise to pick one up.' Nia and Meg are waiting in the public bus shelter. Bina has not offered her gloves to anyone else."
 "Bina wants to test the card edges with her own gloves." :pattern "ask ?thing about the gloves")
 (Beat "ask-meg" "ask-meg" meg.id
 "Meg stands outside and explains that Nia has a thick card and a thin card for her picture. 'She wants to choose after hearing what Bina can handle,' Meg says. 'Nia is still inside and cannot see this table from her place.' Meg returns to Nia while Bina sets up outside."
 "Meg says Nia will choose after hearing Bina's check." :after #("ask-bina") :reveal #(#(meg.id shelter.id)) :pattern "ask ?thing about nias cards")
 (Beat "set-out" "set-out" bina.id
 "Bina sets a small table and tray outside on Gravel Cross, away from the shelter entrance. She puts Nia's thick and thin cards on the tray, with an empty picture frame beside them. The cards belong to Nia; setting them out is not choosing one for her. Bina keeps her gloves on."
 "Bina set out both cards and the empty frame." :after #("ask-meg") :reveal #(#(table road.id) #(tray table) #(hand road.id) #(edge tray) #(thick tray) #(thin tray) #(frame table)) :pattern "set out the cards with ?thing")
 (Beat "check-tray" "check-tray" bina.id
 "Bina points to the separate cards. The thick one has a firm edge; the thin one has a narrow edge. She says she will try each once and report only what happens in that try. Neither card is in the frame, and Nia has not seen the check."
 "Bina identified the two edges before the check." :after #("set-out") :pattern "check the card edges with ?thing")
 (Beat "thick-lift" "thick-lift" bina.id
 "Bina takes the thick card between her gloved fingers and lifts it from the tray. She holds it there for you to inspect. 'I have it,' she says. The thin card remains on the tray, and this lift has not placed anything in the frame."
 "Bina lifted the thick card with her gloves." :after #("check-tray") :reveal #(#(thick hand)) :pattern "lift the thick card with ?thing")
 (Beat "thick-result" "thick-result" bina.id
 "Bina puts the thick card back on the tray. You both saw her hold it in this one lift. She says that does not prove she could hold every thick thing or do it every time. She leaves the frame empty while she tries Nia's thin card."
 "Bina returned the thick card after the lift." :after #("thick-lift") :reveal #(#(thick tray)) :pattern "return the thick card with ?thing")
 (Beat "thin-try" "thin-try" bina.id
 "Bina slides the thin card to the tray edge and closes her gloved fingers around it. The card stays at the edge for a moment so you can see where she is trying to hold it. She has not reported the result yet."
 "Bina put the thin card at the edge for one try." :after #("thick-result") :reveal #(#(thin edge)) :pattern "try the thin card with ?thing")
 (Beat "thin-result" "thin-result" bina.id
 "The thin card slips from Bina's gloved fingers back onto the tray. It stays whole. 'That one slipped in this try,' she says. 'Please tell Nia what we actually saw, not that nobody can hold a thin card.' Bina leaves both cards on the tray and keeps her gloves on."
 "The thin card slipped back to the tray during Bina's try." :after #("thin-try") :reveal #(#(thin tray) #(note table)) :pattern "check the thin card result with ?thing")
 (Beat "ask-before" "ask-before" nia.id
 "In the public shelter, Nia says she did not see Bina's check. 'I was here with Meg,' she says. 'I know Bina was going to try, but I do not know what happened.' Meg agrees that they should hear the result before Nia chooses a card."
 "Nia said she has not seen or heard the check result." :after #("thin-result") :pattern "ask ?thing what she heard")
 (Beat "tell-nia" "tell-nia" nia.id
 "You tell Nia that Bina lifted the thick card with her gloves and that the thin card slipped back onto the tray in one try. You do not say that thin cards can never be held. Nia repeats the two different observations, and Meg says she heard the report too. Bina and the cards remain outside."
 "The visitor reported both observed results to Nia and Meg." :after #("ask-before") :pattern "tell ?thing the grip check")
 (Beat "ask-after" "ask-after" nia.id
 "Nia says, 'Bina held the thick one, and the thin one slipped that time.' She adds that she heard this from you rather than seeing the check herself. Meg agrees that Nia can use the report to choose without pretending she watched."
 "Nia repeated the report and named its source." :after #("tell-nia") :pattern "ask ?thing what she knows now")
 (Beat "ask-options" "ask-options" meg.id
 "Meg asks Nia whether she wants the thick card placed with Bina's gloves on, or the thin card after Bina takes her gloves off. Nia says she wants to ask Bina too. Meg agrees: Nia owns the cards, and Bina decides whether to remove her own gloves."
 "Meg offered two card plans requiring both people's agreement." :after #("ask-after") :pattern "ask about the card plans with ?thing")
 (Beat "join-bina" "join-bina" nia.id
 "Nia and Meg come outside with you to Bina's table. Nia can see both cards on the tray and the empty frame. She tells Bina she heard your report; Bina says the account matches her one check. Nia will choose her own card and Bina will say whether she agrees to handle it."
 "Nia and Meg joined Bina outside after the report." :after #("ask-options") :reveal #(#(nia.id road.id) #(meg.id road.id)) :pattern "join bina at the table with ?thing")
 (Beat "choose-thick" "choose-thick" nia.id
 "Nia points to the thick card. 'That one, please,' she says. Bina agrees to place it while keeping her gloves on. Nia keeps the thin card on the tray. Their agreement has not moved the thick card to the frame yet."
 "Nia chose the thick card and Bina agreed to keep her gloves on." :after #("join-bina") :group "choice" :pattern "choose the thick card with ?thing")
 (Beat "place-thick" "place-thick" bina.id
 "Bina picks up Nia's thick card with her gloved fingers and places it in the frame. Nia checks that it is the card she chose. The thin card remains on the tray, and Bina still wears her own gloves."
 "Bina placed the thick card in the frame with gloves on." :after #("choose-thick") :reveal #(#(thick frame)) :pattern "place the thick card with ?thing")
 (Beat "thick-end" "thick-end" nia.id
 "Nia looks at the thick card in the frame and thanks Bina. Meg checks the path remains clear. Bina keeps her gloves on, and the thin card is still on the tray. Nia says the report helped her choose, although she did not see the original check."
 "The thick card is in the frame and Bina wears her gloves." :after #("place-thick") :reveal #(#(plan table)) :pattern "finish with the thick card with ?thing")
 (Beat "choose-thin" "choose-thin" nia.id
 "Nia points to the thin card. 'I like this one,' she says. Bina agrees to take her own gloves off before handling it. Nia agrees to wait while Bina puts them down; the thin card remains on the tray until Bina is ready."
 "Nia chose the thin card and Bina agreed to remove her gloves." :after #("join-bina") :group "choice" :pattern "choose the thin card with ?thing")
 (Beat "remove-gloves" "remove-gloves" bina.id
 "Bina takes off her own gloves and lays them together on the table beside the tray. She keeps the cards where they are. 'Now I can try the narrow edge with my bare fingers,' she says. The visitor may look at the gloves, but Bina has not lent them."
 "Bina removed her gloves and put them on the table." :after #("choose-thin") :reveal #(#(gloves.id table)) :pattern "remove the gloves with ?thing")
 (Beat "place-thin" "place-thin" bina.id
 "Bina picks up the thin card with her bare fingers and places it in Nia's frame. Nia confirms that it is the card she wanted. The thick card stays on the tray. Bina's gloves remain together on the table, where she put them."
 "Bina placed the thin card after removing her gloves." :after #("remove-gloves") :reveal #(#(thin frame)) :pattern "place the thin card with ?thing")
 (Beat "thin-end" "thin-end" nia.id
 "Nia looks at the thin card in the frame and thanks Bina for asking before changing how she held it. Meg checks the path stays clear. Bina's gloves are still on the table, and the thick card remains on the tray. Nia says she chose after hearing the report, not after seeing the check."
 "The thin card is in the frame and Bina's gloves rest on the table." :after #("place-thin") :reveal #(#(plan table)) :pattern "finish with the thin card with ?thing")
 (Beat "detail-gloves" "detail-gloves" bina.id "Bina says these gloves are hers. She can choose when to take them off; she has not lent them. They helped her hold the thick card in one check, but the thin card slipped during a different try." "Bina explained her gloves." :after #("thin-result") :pattern "ask ?thing about her gloves")
 (Beat "detail-report" "detail-report" nia.id "Nia says she was in the shelter with Meg during the check. She learned the two results from the visitor, not by watching Bina. She can ask Bina whether the report matches what happened." "Nia named how she learned the results." :after #("tell-nia") :pattern "ask ?thing about the report")
 (Beat "detail-meg" "detail-meg" meg.id "Meg says Nia can choose which of her cards she wants, while Bina decides what to do with her own gloves. A card choice does not give anyone permission to take Bina's gloves." "Meg explained the two decisions." :after #("ask-options") :pattern "ask ?thing who decides")
 (Beat "detail-thick" "detail-thick" bina.id "Bina says she lifted the thick card once and returned it to the tray. It was one observation, not a promise about every card or every later lift." "Bina described the thick-card check." :after #("thin-result") :pattern "ask ?thing about the thick check")
 (Beat "detail-thin" "detail-thin" bina.id "Bina says the thin card slipped back to the tray during one gloved try. It stayed whole. She could choose to remove the gloves before trying that card again." "Bina described the thin-card check." :after #("thin-result") :pattern "ask ?thing about the thin check")
 (Beat "detail-choice" "detail-choice" nia.id "Nia says the cards are hers and she will choose after hearing the check. She wants Bina to agree to how she handles the chosen one; hearing a report does not make the choice for them." "Nia explained the card choice." :after #("ask-options") :pattern "ask ?thing what the choice changes")
 ) :rooms [road.id shelter.id home.id] :closed [home.id] :cast {bina.id road.id meg.id road.id nia.id shelter.id} :props {gloves.id bina.id table None tray None hand None edge None thick None thin None frame None note None plan None}
 :local {table (Entity "feature" "the outside card table" #("table") "A small table clear of the shelter entrance.") tray (Entity "feature" "Nia's card tray" #("tray") "A tray for Nia's two cards.") hand (Entity "feature" "Bina's hand" #("gloved fingers" "fingers" "hand") "Bina uses her hand to check the cards.") edge (Entity "feature" "the tray edge" #("tray edge" "edge") "The edge where Bina tries the thin card.") thick (Entity "feature" "Nia's thick card" #("thick card") "Nia's card with a firm edge.") thin (Entity "feature" "Nia's thin card" #("thin card") "Nia's card with a narrow edge.") frame (Entity "feature" "Nia's picture frame" #("frame") "An empty frame for whichever card Nia chooses.") note (Entity "feature" "the grip check note" #("check note") "A note of Bina's two separate tries.") plan (Entity "feature" "the card choice note" #("choice note") "A note of Nia's chosen card.")}
 :fixtures [gloves.id table tray hand edge thick thin frame note plan] :open-holders {table "on" tray "on" hand "in" edge "on" frame "in"} :aliases {bina.id #("bina") nia.id #("nia") meg.id #("meg") gloves.id #("gloves")}
 :answers {"where are binas gloves" gloves-place "what did bina find" checked "what did nia hear" nia-knows "what did nia choose" choice "what is in the frame" placed "where is the thick card" (fn [w] (at-item w thick)) "where is the thin card" (fn [w] (at-item w thin))} :village v))
(defclass BinaGloveCards [story-type]
 (defn play-beat [self beat]
  (cond
   (= beat.id "detail-gloves") (.play-beat (super) (beat._replace :reply (+ "Bina says these gloves are hers and she has not lent them. " (gloves-place self) " " (checked self))))
   (= beat.id "detail-report") (.play-beat (super) (beat._replace :reply (+ "Nia says she was in the shelter during the check and heard the results from the visitor. " (if (in "join-bina" self.story) "Bina confirmed the report when Nia joined her outside." "Nia has not yet asked Bina to confirm the report."))))
   (= beat.id "detail-thin") (.play-beat (super) (beat._replace :reply (+ "Bina says the thin card slipped back to the tray during one gloved try and stayed whole. " (if (in "remove-gloves" self.story) "She has since removed her gloves." "She still wears her gloves."))))
   (= beat.id "detail-choice") (.play-beat (super) (beat._replace :reply (+ (choice self) " " (placed self))))
   True (.play-beat (super) beat)))
 (defn description [self item] (cond (= item gloves.id) (+ "Bina's own gloves. " (gloves-place self)) (= item frame) (+ "Nia's picture frame. " (placed self)) (= item note) (checked self) True (.description (super) item))))
(setv story-type BinaGloveCards)
(setv walkthroughs {"thick-end" #("ask bina about the gloves" "ask meg about nias cards" "set out the cards with bina" "check the card edges with bina" "lift the thick card with bina" "return the thick card with bina" "try the thin card with bina" "check the thin card result with bina" "go to gravel bus shelter" "ask nia what she heard" "tell nia the grip check" "ask nia what she knows now" "ask about the card plans with meg" "join bina at the table with nia" "go to gravel cross" "choose the thick card with nia" "place the thick card with bina" "finish with the thick card with nia") "thin-end" #("ask bina about the gloves" "ask meg about nias cards" "set out the cards with bina" "check the card edges with bina" "lift the thick card with bina" "return the thick card with bina" "try the thin card with bina" "check the thin card result with bina" "go to gravel bus shelter" "ask nia what she heard" "tell nia the grip check" "ask nia what she knows now" "ask about the card plans with meg" "join bina at the table with nia" "go to gravel cross" "choose the thin card with nia" "remove the gloves with bina" "place the thin card with bina" "finish with the thin card with nia")})
(when (and (= __name__ "__main__") (in "--play" sys.argv)) (play-connected story-type))
