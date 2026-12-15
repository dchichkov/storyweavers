"Two Waits at the Yard"
(import sys)
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.rules [RuleError])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story play-connected])
(setv v (Village) yard (v.fact "mill-bakehouse-oven-yard") bakery (v.one yard.id "building") road (v.one bakery.id "street") salim (v.one bakery.id "stewards") mara (v.fact "mara-venn") tile (v.fact "mill-bakehouse-oven-yard-heat-tile") counter "yard-wait-counter" mat "yard-wait-mat" rack "yard-wait-rack" card "yard-wait-card" left "yard-wait-left" right "yard-wait-right" cover "yard-wait-cover" note "yard-wait-note")
(assert (= "staff" (get yard.fields "access")))
(assert (= "public" (get bakery.fields "access")))
(assert (bakery.allowed? "manage" salim.id))
(assert (tile.allowed? "shift" salim.id))
(assert (= yard.id (get (v.initial-placement tile.id) 0)))
(defn result-answer [w] (cond (in "check-second" w.story) "On this check the left mark was less clear after the second wait. The right mark was still visible. This says only what happened to these two marks here." (in "check-first" w.story) "After the first wait both marks were still visible. The second wait has not yet been checked." (in "mark-card" w.story) "The two marks are made. Neither waiting check has happened yet." True "The two marks have not yet been made or checked."))
(defn card-answer [w] (cond (in "place-rack" w.story) "The marked card is on the separate rack for Mara to show the two waits. The bakehouse tile is back in its yard." (in "place-cover" w.story) "The marked card is in the cover on the counter for a later comparison. The bakehouse tile is back in its yard." (in "return-tile" w.story) "The checked card is on the counter; its final place is not chosen yet." (in "check-second" w.story) "The checked card is on the tile; its final place is not chosen yet." (in "mark-card" w.story) "The marked card is on the tile for the two checks." True "The card has not yet been marked for this check."))
(defn tile-answer [w] (cond (in "return-tile" w.story) "Salim returned the bakehouse heat tile to the yard after the check. It was not given to the visitor." (in "set-tile" w.story) "Salim placed the bakehouse heat tile on the yard mat for the check. He is responsible for moving it." True "The bakehouse heat tile is kept in the staff Oven Yard. Salim may move it; the visitor has not been offered it."))
(setv story-type (connected-story "Two Waits at the Yard" road.id
 "Mara wants to explain why looking once at a test can be misleading. Salim offers a supervised check in the staff Oven Yard, using the bakehouse heat tile and one card with two separate water marks. The group will look after a short wait and again after another equal wait, then decide whether to show the checked card or keep it covered for a later comparison."
 "Enter with Salim, make and check the marks at two waiting points, and place the actual card where Mara and Salim agree."
 {"finish-show" #("finish-show" "The checked card is on the rack for Mara to show.") "finish-save" #("finish-save" "The checked card is covered on the counter for a later comparison.")}
 #((Beat "ask-salim" "ask-salim" salim.id
 "Salim meets you on Miller Row outside the public bakehouse. ‘The Oven Yard is a staff place, even though it is outside,’ he says. ‘I can invite you for one supervised visit. I will handle the bakehouse tile and return it when we are done. Leaving the yard ends this invitation.’"
 "Salim offered one supervised Oven Yard test." :pattern "ask ?thing about the yard")
 (Beat "ask-mara" "ask-mara" mara.id
 "Mara says she once looked at a water mark only once and called the result finished. ‘I could see a mark then, but I did not look later. It may have changed, or it may not. I would like to show that a second look can tell us something a first look cannot.’ She wants an actual comparison rather than a story about a mark she has not watched."
 "Mara proposed looking at one small test at two different waiting points." :pattern "ask ?thing about the waits" :after #("ask-salim"))
 (Beat "agree-test" "agree-test" salim.id
 "Salim proposes two small water marks on separate halves of one card. The card will rest on the mild tile; the group will check it after a short wait and again after another equal wait. ‘The tile is here for the yard test, but the marks are on a separate card, not on a hot oven or food. We will describe what we see rather than claim a heat reading.’"
 "Salim proposed two observed marks and two checks, without claiming an oven heat." :pattern "agree the two checks with ?thing" :after #("ask-mara"))
 (Beat "invite" "invite" salim.id
 "Salim invites you and Mara through the public bakehouse to the staff Oven Yard for this one supervised visit. He will move the bakehouse tile himself and set the separate card safely on it. Mara will make the water marks. The invitation ends when you leave; it does not grant general access to the yard."
 "Salim invited the group for one supervised yard visit." :pattern "ask ?thing to invite us to the yard" :after #("agree-test") :reveal #(#(salim.id yard.id) #(mara.id yard.id)))
 (Beat "prepare" "prepare" salim.id
 "In the open yard Salim sets a small mat on the counter, and an empty rack and cover on the other side. Mara places one clean card on the counter. Salim points to the bakehouse heat tile where it is kept. The card, mat, rack and cover are separate objects, and no test mark has been made."
 "Salim prepared the mat, card and two possible final places." :pattern "prepare the yard check with ?thing" :after #("invite") :reveal #(#(counter yard.id) #(mat counter) #(rack counter) #(cover counter) #(card counter) #(left card) #(right card) #(note counter) #(tile.id yard.id)))
 (Beat "set-tile" "set-tile" salim.id
 "Salim moves the bakehouse heat tile from its place in the yard onto the mat. He checks that it is mild and ready for Mara's card. He says that he has permission to shift this tile; he has not offered it to the visitor. It is a part of the yard setup and will go back after this check."
 "Salim placed the bakehouse tile on the mat for the supervised setup." :pattern "set the tile on the mat with ?thing" :after #("prepare") :reveal #(#(tile.id mat)))
 (Beat "check-board" "check-board" mara.id
 "Mara points out the left and right halves of the same dry card. They are side by side on the card, which is still on the counter. She will put it on the tile for both checks. She will put a separate small drop of water on each half, and Salim will help count the same short wait twice. Neither mark is there yet."
 "Mara identified two halves of one card before marking them." :pattern "check the two card places with ?thing" :after #("set-tile"))
 (Beat "mark-card" "mark-card" mara.id
 "Mara places the card on the mild tile, then puts one small drop of water on the left half and one on the right. Both leave visible marks. She does not move the card, and Salim keeps the tile on its mat. ‘These are two actual marks,’ Mara says. ‘We should look at both each time, not remember only the one we expected to change.’"
 "Mara made two visible water marks on the card." :pattern "make the two water marks with ?thing" :after #("check-board") :reveal #(#(card tile.id)))
 (Beat "wait-first" "wait-first" salim.id
 "Salim counts one short wait while Mara watches the card on the tile. The visitor can see that no one has lifted it or changed its place. When the count is finished he asks Mara to say what she can actually see on both halves before anyone decides what another wait might show."
 "Salim counted the first short wait without moving the card." :pattern "count the first wait with ?thing" :after #("mark-card"))
 (Beat "check-first" "check-first" mara.id
 "Mara looks closely at both halves. Both water marks are still visible after the first wait, although their edges are not exactly alike. She writes ‘both visible at first look’ on the note. Salim asks her not to call that the result of a later look, because the second wait has not happened yet."
 "Mara recorded both marks visible at the first look." :pattern "check both marks the first time with ?thing" :after #("wait-first"))
 (Beat "wait-second" "wait-second" salim.id
 "Salim counts a second wait of the same length as the first. The card stays on the tile in the same place; the group does not add water or lift either half. Mara says a second look is useful even if nothing changes, because then she can say what she actually checked."
 "Salim counted the second equal wait with the same card in place." :pattern "count the second wait with ?thing" :after #("check-first"))
 (Beat "check-second" "check-second" mara.id
 "Mara looks at both halves again. The left mark is less clear and is now hard to see; the right mark is still visible. She writes both observations beside the first-look note. Salim points out that the marks may not have been identical drops. The check shows a change on this card; it does not measure the tile or predict how every mark will dry."
 "Mara checked the same marks a second time and recorded their different appearances." :pattern "check both marks the second time with ?thing" :after #("wait-second"))
 (Beat "compare" "compare" mara.id
 "Mara reads the note aloud: both marks were visible at the first look; at the second, the left was less clear while the right was still visible. ‘If I had stopped at the first look, I could not have described the second,’ she says. Salim agrees and adds that their two observations still do not tell them exactly why the marks changed differently."
 "Mara compared the two observations without claiming a cause." :pattern "compare the two looks with ?thing" :after #("check-second"))
 (Beat "return-tile" "return-tile" salim.id
 "Mara moves the card from the tile back to the counter. Salim lifts the bakehouse tile from the mat and puts it back at its yard place. The card remains on the counter and the two observations remain on Mara's separate note. He checks that the mat is clear. He is not lending the tile; the choice now concerns only the card made during this visit."
 "Salim returned the heat tile to its place in the yard." :pattern "return the yard tile with ?thing" :after #("compare") :reveal #(#(card counter) #(tile.id yard.id)))
 (Beat "discuss" "discuss" mara.id
 "Mara has two uses for the actual checked card. She can put it on the separate rack and use the note to show how its appearance changed between looks. Or she can put it in a cover on the counter and return to compare it later. The marks may keep changing; either way the written observations remain a record of the two checks already made."
 "Mara compared showing the card now with keeping it for another look." :pattern "discuss the card places with ?thing" :after #("return-tile"))
 (Beat "choose-show" "choose-show" mara.id
 "Mara chooses to show the checked card now. Salim is glad for the separate rack to stand on the yard counter. Mara will keep the written first and second observations with the card so that a later viewer is not asked to infer earlier appearances from a mark that may have continued changing."
 "Mara chose to place the checked card on the rack with its note." :pattern "choose to show the card with ?thing" :after #("discuss") :group "choice")
 (Beat "place-rack" "place-rack" mara.id
 "Mara lifts the checked card from the counter and places it on the separate rack. She puts the note beside it. The note records both marks visible at the first look and the left less clear at the second. The actual card is available to show, but its present appearance alone does not show either earlier look."
 "Mara put the checked card on the rack and its note beside it." :pattern "place the card on the rack with ?thing" :after #("choose-show") :reveal #(#(card rack) #(note rack)))
 (Beat "finish-show" "finish-show" salim.id
 "Salim checks that the heat tile is back at its yard place and that Mara's card and note are on the separate rack. Mara can show the checked card with the written observations. The visit has not measured an oven heat or shown why one small mark was less clear."
 "The checked card and note are available on the rack." :pattern "finish the card display with ?thing" :after #("place-rack") :group "ending")
 (Beat "choose-save" "choose-save" mara.id
 "Mara chooses to keep the checked card for another look instead of showing it now. Salim agrees to the separate cover on the counter. The note will remain with the card, recording the two looks already made; a later look would be a new observation, not a change to the old ones."
 "Mara chose to keep the checked card covered for a later look." :pattern "choose to save the card with ?thing" :after #("discuss") :group "choice")
 (Beat "place-cover" "place-cover" mara.id
 "Mara lifts the actual card from the counter, puts it in the separate cover on the counter, and places the note beside the cover. The rack remains empty. She does not claim the marks will stay unchanged in the cover; she has simply chosen where the card will wait for another look."
 "Mara placed the checked card in the cover and its note beside it." :pattern "place the card in the cover with ?thing" :after #("choose-save") :reveal #(#(card cover) #(note counter)))
 (Beat "finish-save" "finish-save" salim.id
 "Salim checks the covered card and the note on the counter, and sees that the bakehouse tile is back at its yard place. The card waits for a later look. Mara has not described that later look as already done, and the rack has not been used for a display."
 "The checked card waits in the cover for another look." :pattern "finish the saved card with ?thing" :after #("place-cover") :group "ending")
 (Beat "ask-tile" "ask-tile" salim.id
 "Salim says the tile belongs to the bakehouse and is kept in the Oven Yard. He can shift it for the supervised setup and will return it. It is not offered to the visitor; the two water marks are on a separate card, and their appearances alone do not measure the tile's heat."
 "Salim explained the bakehouse tile and the limit of the card test." :pattern "ask ?thing about the tile" :after #("prepare"))
 (Beat "ask-first" "ask-first" mara.id
 "Mara says she wants to look at both marks at the first waiting point and write what she sees. That look will answer what the marks look like then; it will not answer what they will look like after a second wait."
 "Mara described what the first look can and cannot establish." :pattern "ask ?thing about the first look" :after #("mark-card"))
 (Beat "ask-card" "ask-card" mara.id
 "Mara says the same card stays on the tile for both waits. She will record the result of each look separately, and the group can then decide where to put the actual card. A later viewer will need the note to know what was seen earlier."
 "Mara explained how the card and written observations go together." :pattern "ask ?thing about the card" :after #("mark-card")))
 :rooms [road.id bakery.id yard.id] :cast {salim.id road.id mara.id road.id}
 :props {tile.id None counter None mat None rack None card None left None right None cover None note None}
 :local {counter (Entity "feature" "the yard counter" #("yard counter" "counter") "The staff counter for this check.") mat (Entity "feature" "the tile mat" #("tile mat" "mat") "A separate mat for the tile.") rack (Entity "feature" "the card rack" #("card rack" "rack") "A rack for the card if Mara chooses to show it.") card (Entity "feature" "Mara's checked card" #("checked card" "card") "One card with two separate places for water marks.") left (Entity "feature" "the left mark" #("left mark") "The left place on the card.") right (Entity "feature" "the right mark" #("right mark") "The right place on the card.") cover (Entity "feature" "the card cover" #("card cover" "cover") "A separate cover for the card if Mara saves it.") note (Entity "feature" "Mara's observation note" #("observation note" "note") "The separate note for the two looks.")}
 :fixtures [tile.id counter mat rack card left right cover note] :open-holders {tile.id "on" counter "on" mat "on" rack "on" card "on" cover "in"} :aliases {salim.id #("salim") mara.id #("mara") tile.id #("heat tile" "tile")}
 :answers {"what did the two looks show" result-answer "where is the checked card" card-answer "where is the heat tile" tile-answer} :village v))
(defclass YardWait [story-type]
 (defn before-travel [self room]
  (when (= room yard.id)
   (when (not (in "invite" self.story)) (raise (RuleError "Salim must invite you for the supervised yard check first.")))
   (when (in yard.id self.visited) (raise (RuleError "That supervised yard visit has ended; the staff yard is closed to this visitor."))))
  (.before-travel (super) room))
 (defn beat-blocker [self beat]
  (or (when (and (= beat.id "check-second") (not (in "wait-second" self.story))) "First count the second wait with Salim.") (.beat-blocker (super) beat)))
 (defn play-beat [self beat]
  (cond (and (= beat.id "ask-first") (in "check-first" self.story)) (.play-beat (super) (beat._replace :reply "Mara says both marks were visible at the first look. The note records that observation separately from the later look."))
        (and (= beat.id "ask-card") (in "place-rack" self.story)) (.play-beat (super) (beat._replace :reply "Mara says the checked card and note are on the rack for her to show. The note records both earlier looks."))
        (and (= beat.id "ask-card") (in "place-cover" self.story)) (.play-beat (super) (beat._replace :reply "Mara says the checked card is in the cover and the note is beside it; another look has not yet happened."))
        (and (= beat.id "ask-tile") (in "return-tile" self.story)) (.play-beat (super) (beat._replace :reply "Salim says he returned the bakehouse heat tile to its yard place; it was not lent to the visitor."))
        True (.play-beat (super) beat)))
 (defn description [self item]
  (cond (= item card) (cond (= (.get self.positions card) rack) "The checked card is on Mara's rack for showing with the note." (= (.get self.positions card) cover) "The checked card is in the cover for a later look." (= (.get self.positions card) tile.id) "The card rests on the tile." True "The card rests on the counter.")
        (= item rack) (if (= (.get self.positions card) rack) "The card rack holds the checked card and Mara's note." "The card rack is empty.")
        (= item cover) (if (= (.get self.positions card) cover) "The cover holds the checked card; Mara's note is beside it." "The cover does not hold the checked card.")
        (= item note) (result-answer self)
        (= item left) (cond (in "check-second" self.story) "At the second look the left water mark was less clear." (in "check-first" self.story) "The left water mark was visible at the first look." (in "mark-card" self.story) "The left water mark has been made but not checked after a wait." True "The left card place has not yet been marked.")
        (= item right) (cond (in "check-second" self.story) "At the second look the right water mark was still visible." (in "check-first" self.story) "The right water mark was visible at the first look." (in "mark-card" self.story) "The right water mark has been made but not checked after a wait." True "The right card place has not yet been marked.")
        (= item tile.id) (tile-answer self)
        True (.description (super) item))))
(setv story-type YardWait entry-room road.id anchor-facts #("mill-bakehouse-oven-yard" "mill-bakehouse-oven-yard-heat-tile" "mill-bakehouse" "miller-row" "salim-dari" "mara-venn")
 walkthroughs {"finish-show" #("ask salim about the yard" "ask mara about the waits" "agree the two checks with salim" "ask salim to invite us to the yard" "go to mill bakehouse" "go to oven yard" "prepare the yard check with salim" "set the tile on the mat with salim" "check the two card places with mara" "make the two water marks with mara" "count the first wait with salim" "check both marks the first time with mara" "count the second wait with salim" "check both marks the second time with mara" "compare the two looks with mara" "return the yard tile with salim" "discuss the card places with mara" "choose to show the card with mara" "place the card on the rack with mara" "finish the card display with salim")
 "finish-save" #("ask salim about the yard" "ask mara about the waits" "agree the two checks with salim" "ask salim to invite us to the yard" "go to mill bakehouse" "go to oven yard" "prepare the yard check with salim" "set the tile on the mat with salim" "check the two card places with mara" "make the two water marks with mara" "count the first wait with salim" "check both marks the first time with mara" "count the second wait with salim" "check both marks the second time with mara" "compare the two looks with mara" "return the yard tile with salim" "discuss the card places with mara" "choose to save the card with mara" "place the card in the cover with mara" "finish the saved card with salim")})
(setv optional-walkthroughs {"finish-show" #("ask salim about the yard" "ask mara about the waits" "agree the two checks with salim" "ask salim to invite us to the yard" "go to mill bakehouse" "go to oven yard" "prepare the yard check with salim" "ask salim about the tile" "set the tile on the mat with salim" "check the two card places with mara" "make the two water marks with mara" "ask mara about the first look" "ask mara about the card" "count the first wait with salim" "check both marks the first time with mara" "count the second wait with salim" "check both marks the second time with mara" "compare the two looks with mara" "return the yard tile with salim" "discuss the card places with mara" "choose to show the card with mara" "place the card on the rack with mara" "finish the card display with salim")})
(when (and (= __name__ "__main__") (in "--play" sys.argv)) (play-connected story-type))
