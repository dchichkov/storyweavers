"Billy checks whether a shop marker can guide a return without naming its contents."
(import sys)
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item play-connected])
(setv v (Village) marker (v.fact "pear-row-frame-shop-offcut-bin-location-marker") bin (v.fact "pear-row-frame-shop-offcut-bin") shop (v.one bin.id "building") road (v.one shop.id "street") billy (v.fact "billy-dean") tari (v.fact "tari-okoro") edna (v.fact "edna-marsh"))
(assert (= (marker.one "owner") shop.id))
(assert (= (marker.one "kept-at") bin.id))
(assert (marker.allowed? "shift" billy.id))
(assert (= (get shop.fields "access") "staff"))
(setv entry-room road.id anchor-facts #("pear-row-frame-shop-offcut-bin-location-marker" "pear-row-frame-shop-offcut-bin" "pear-row-frame-shop" "dove-street" "billy-dean" "tari-okoro" "edna-marsh"))
(setv table "marker-public-table" tray "marker-return-tray" card "marker-return-card" sample "marker-practice-piece" stand "marker-public-stand" note "marker-plan-note")
(defn marker-answer [w] (at-item w marker.id))
(defn result-answer [w] (cond (in "test" w.story) "Edna followed the marker to the return tray, but the marker alone did not say which piece belonged there." (in "set" w.story) "Billy has set the marker at the tray; Edna has not tried the route yet." True "The marker has not yet been set out for a route check."))
(defn plan-answer [w] (cond (in "finish-guide" w.story) "Billy left the marker at the public stand and the written return card at the tray." (in "finish-return" w.story) "Billy returned the marker to the staff bin and left the return card at the public stand." (in "place-guide" w.story) "The marker is at the public stand and the card is at the tray; Tari still holds the practice piece." (in "place-card" w.story) "The marker is back at the staff bin and the card points from the public stand to the tray." (in "choose-guide" w.story) "Tari chose the public guide. Billy still needs to set the card and marker in their final places." (in "choose-return" w.story) "Tari chose to return the marker. Billy still needs to place the card." True "Tari has not yet chosen a plan."))
(setv story-type (connected-story "A Marker for the Way Back" road.id
 "Billy manages the staff Pear Row Frame Shop. Tari wants to return one practice piece without asking anyone to enter the shop. Billy offers to bring the shop's offcut-bin marker outside for a supervised check. Edna offers to try following it before they decide how to guide the return."
 "Check what the marker can guide, find what it does not say, then carry out Tari's choice."
 {"finish-guide" #("guide-left" "The marker guides the public return, with a separate card at the tray.") "finish-return" #("marker-returned" "The marker is back at the staff bin and a separate card guides the public return.")}
 #((Beat "ask" "ask-return" billy.id
 "Tari holds a short practice piece. ‘I can finish with this later, but where do I bring it back?’ Billy says the Frame Shop and its Offcut Bin are for staff. He can arrange a public return place without asking her to enter. Edna offers to try whatever sign they make, because she has not been told the route yet."
 "Billy offered a public return place and Edna offered to test the route." :pattern "ask ?thing about returning a piece" :reveal #(#(table road.id) #(tray table) #(stand table) #(sample tari.id) #(card table)))
 (Beat "bring" "bring-marker" billy.id
 "Billy goes into the staff shop himself and brings out its cream wooden marker. He is allowed to shift it; Tari and the visitor are not given permission to take it. ‘This normally marks the offcut bin,’ he says. ‘Let's see whether it tells Edna where to go when it is here instead.’ He sets it on the table, away from the tray for now."
 "Billy brought the shop marker to the public table for a supervised check." :after #("ask") :pattern "bring the marker with ?thing" :reveal #(#(marker.id table)))
 (Beat "set" "set-marker" billy.id
 "Billy puts the actual marker in the public return tray. He asks Tari to keep holding her practice piece for the moment. The blank card is still on the table. Edna turns away while he arranges the check; she knows they are testing a route, but not the tray's place until she looks."
 "Billy set the marker beside the tray while the card remains blank." :after #("bring") :pattern "set the marker with ?thing" :reveal #(#(marker.id tray)))
 (Beat "test" "test-marker" edna.id
 "Edna turns back, follows the marker to the tray and points to it. ‘I found the place,’ she says, ‘but this doesn't tell me which piece is meant to come here.’ Tari agrees: the marker marks a place, not an account of every piece. Billy suggests a separate card naming this one return. No one has left a piece in the tray yet."
 "Edna found the tray but the marker did not identify the piece." :after #("set") :pattern "test the marker with ?thing")
 (Beat "write" "write-card" tari.id
 "Tari writes PRACTICE PIECE RETURN on the separate card. Edna reads it aloud and checks with Tari that it names the piece she is holding. It does not say that the piece has already been returned. Billy says the card could stand at the public table on its own, or sit at the tray while the marker shows the way."
 "Tari wrote a card for the practice piece; she still holds the piece." :after #("test") :pattern "write the return card with ?thing")
 (Beat "choose-guide" "choose-guide" tari.id
 "Tari chooses the marker as a temporary guide. ‘Edna found the place with it, and the card can say what goes there,’ she says. Billy agrees to keep the shop marker on the public table for this supervised arrangement. It is a temporary shift, not a gift to the visitor."
 "Tari chose the temporary public marker." :after #("write") :group "plan" :pattern "choose the marker guide with ?thing")
 (Beat "place-guide" "place-guide" billy.id
 "Billy puts the marker at the public stand and Tari's written card by the return tray. Edna follows the marker to the tray again and reads the card there. Tari keeps her practice piece until she actually returns it; the card describes a future return, not a completed one."
 "The marker stands at the public guide and the card is at the tray." :after #("choose-guide") :pattern "place the marker guide with ?thing" :reveal #(#(marker.id stand) #(card tray)))
 (Beat "finish-guide" "finish-guide" edna.id
 "Edna points from the marker to the tray and reads the separate card. Tari says she knows where to return her piece when she is done. Billy will remain responsible for the shop marker during this public arrangement. The piece stays with Tari, so their checked route is not mistaken for a return that has already happened."
 "The public marker and card are in place; Tari keeps the piece." :after #("place-guide") :pattern "finish the marker guide with ?thing")
 (Beat "choose-return" "choose-return" tari.id
 "Tari chooses the card on its own. She would rather Billy put the shop marker back at its normal bin than keep it outside for her. Billy agrees: the card can point to the tray from the public stand. Edna asks to read the finished card before they call the plan ready."
 "Tari chose to return the shop marker." :after #("write") :group "plan" :pattern "choose the card guide with ?thing")
 (Beat "place-card" "place-card" billy.id
 "Billy carries the shop marker back into his staff shop and returns it to the Offcut Bin. Tari adds an arrow to her card and puts it at the public stand, pointing toward the tray. Edna checks the actual direction from the stand. The arrow guides this public return; it does not invite anyone into the staff shop."
 "The marker is at the staff bin and the card points to the public tray." :after #("choose-return") :pattern "place the card guide with ?thing" :reveal #(#(marker.id bin.id) #(card stand)))
 (Beat "finish-return" "finish-return" edna.id
 "Edna follows the card's arrow to the tray and reads the name of Tari's practice piece. Tari agrees that she can return it here when she is finished. Billy has his shop marker back at its bin. Neither the arrow nor the empty tray claims a return has already taken place."
 "The separate card guides the public return while the shop marker is back inside." :after #("place-card") :pattern "finish the card guide with ?thing")
 (Beat "detail-shop" "detail-shop" billy.id "Billy says the shop and its Offcut Bin are staff places. He can go inside and shift its marker himself. The visitor can help with the public check without being invited through the staff door. The public table is on Dove Street, so Edna can try the route there." "Billy explained the boundary." :after #("bring") :pattern "ask ?thing about the shop boundary")
 (Beat "detail-piece" "detail-piece" tari.id "Tari holds the practice piece while the others check the signs. She will decide when she is finished with it. A place for a future return is useful, but nobody should write that the return has happened while the piece is still in her hand." "Tari explained the practice piece." :after #("bring") :pattern "ask ?thing about the practice piece")
 (Beat "detail-test" "detail-test" edna.id "Edna says she followed the marker to the tray, but the marker alone did not name Tari's practice piece. She can report what she saw on this table today; that does not prove what a different marker or another street would show. The separate card gives the missing detail." "Edna described the checked route." :after #("test") :pattern "ask ?thing about the route check")
 (Beat "detail-choice" "detail-choice" tari.id "Tari says both arrangements give her a public place to bring the piece. The difference is where Billy's marker stays: outside as a temporary guide, or back at the staff bin while the card points the way. She wants Billy to agree before it is moved, because the shop owns it." "Tari compared the plans." :after #("write") :pattern "ask ?thing about the return plans")
 (Beat "detail-card" "detail-card" edna.id "Edna reads PRACTICE PIECE RETURN on Tari's card. That names the future return, rather than saying it has happened. She can check an arrow from the stand or read the card at the tray; in either arrangement the card and the marker have different jobs." "Edna described the card." :after #("write") :pattern "ask ?thing about the return card")
 (Beat "detail-tray" "detail-tray" billy.id
 "Billy points to the open tray. ‘This is for Tari's practice piece when she has finished with it. The tray is on our public table; there is no need to take a path through the staff shop.’ Edna says that seeing a tray is not the same as knowing which thing belongs in it. That is why she wanted to read Tari's card as well as find the place. Billy agrees that a clear sign has to help someone who was not present when the plan was made."
 "Billy described the public tray and why it needs a separate card." :after #("write") :pattern "ask ?thing about the return tray")
 (Beat "detail-edna" "detail-edna" edna.id
 "Edna says she turned away while Billy set the marker. ‘If I watched him put it there, I would already know the answer before I tried,’ she says. She looked back, followed the marker, and found the tray. She could see a place, but could not tell from the marker alone which piece was expected. Tari's own words on the card fill that gap for this one return, without making claims about the rest of the shop."
 "Edna explained why she tried the route without watching it being set." :after #("test") :pattern "ask ?thing about trying the route")
 (Beat "detail-time" "detail-time" tari.id
 "Tari says she has not finished with the practice piece yet. She wants to be able to bring it back after her work, but she cannot name an exact time today. Billy says the public arrangement can describe the place without promising that he will receive it at a particular minute. Edna asks whether a blank tray means the return failed. ‘No,’ Tari says. ‘It means I still have my piece. We agreed to a place; we did not agree that I had already used it.’"
 "Tari distinguished a return place from a completed return." :after #("write") :pattern "ask ?thing about the return time")
 (Beat "detail-control" "detail-control" billy.id
 "Billy says he is responsible for the actual shop marker whatever Tari chooses. If it stays outside as a guide, that is his supervised temporary arrangement, not an offer to take it home. If it returns to the bin, he will carry it into the staff shop himself. The visitor can still inspect the public card and tray. ‘The important thing is that Tari can find the place without being asked to enter a room that is not open to her,’ he says."
 "Billy explained his responsibility for the shop marker." :after #("write") :pattern "ask ?thing about responsibility")
 (Beat "detail-marker" "detail-marker" billy.id "Billy says the cream wooden marker belongs to the Frame Shop and normally stays at its Offcut Bin. He can shift it for a check and put it back. A visitor cannot simply carry it away; Billy's temporary arrangement keeps responsibility for the marker with the shop." "Billy described the marker and its ownership." :after #("bring") :pattern "ask ?thing about the shop marker")
 ) :rooms [road.id shop.id] :closed [shop.id] :cast {billy.id road.id tari.id road.id edna.id road.id}
 :props {bin.id shop.id marker.id bin.id table None tray None card None sample None stand None note None}
 :local {table (Entity "feature" "the public work table" #("work table" "table") "A table on Dove Street for the return check.") tray (Entity "feature" "the public return tray" #("return tray" "tray") "An open tray for Tari's piece when she returns it.") stand (Entity "feature" "the public guide stand" #("guide stand" "stand") "A place beside the public table for a guide.") card (Entity "feature" "the return card" #("return card" "card") "A card for Tari's return instructions.") sample (Entity "feature" "Tari's practice piece" #("practice piece" "piece") "The piece Tari is still using.") note (Entity "feature" "the plan note" #("plan note") "A note about the return arrangement.")}
 :fixtures [bin.id marker.id table tray card sample stand note] :open-holders {table "on" tray "in" stand "on"} :aliases {marker.id #("shop marker" "offcut marker") billy.id #("billy") tari.id #("tari") edna.id #("edna")}
 :answers {"where is the shop marker" marker-answer "what did edna find" result-answer "what is the return plan" plan-answer "where is the practice piece" (fn [w] (at-item w sample)) "where is the return card" (fn [w] (at-item w card))} :village v))
(defclass MarkerReturn [story-type]
 (defn description [self id] (cond (and (= id card) (not (in "write" self.story))) "The return card is blank." (and (= id card) (in "place-card" self.story)) "PRACTICE PIECE RETURN, with an arrow pointing toward the public tray." (and (= id card) (in "write" self.story)) "PRACTICE PIECE RETURN." True (.description (super) id))))
(setv story-type MarkerReturn)
(setv common #("ask billy about returning a piece" "bring the marker with billy" "set the marker with billy" "test the marker with edna" "write the return card with tari"))
(setv walkthroughs {"finish-guide" (+ common #("choose the marker guide with tari" "place the marker guide with billy" "finish the marker guide with edna")) "finish-return" (+ common #("choose the card guide with tari" "place the card guide with billy" "finish the card guide with edna"))})
(setv optional-walkthroughs {"finish-guide" (+ common #("ask billy about the shop boundary" "ask tari about the practice piece" "ask edna about the route check" "ask tari about the return plans" "ask edna about the return card" "ask billy about the shop marker" "choose the marker guide with tari" "place the marker guide with billy" "finish the marker guide with edna"))})
(when (and (= __name__ "__main__") (in "--play" sys.argv)) (play-connected story-type))
