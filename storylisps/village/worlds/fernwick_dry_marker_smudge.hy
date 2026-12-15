"A Smudge for Ivy"
(import sys)
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story play-connected at-item])
(setv v (Village) marker (v.fact "fernwick-school-annex-dry-lobby-location-marker") lobby (v.one marker.id "kept-at") school (v.one marker.id "owner") road (v.one lobby.id "street") hal (v.one school.id "stewards") mara (v.fact "mara-gill") ivy (v.fact "ivy-amin") table "dry-marker-table" tray "dry-marker-tray" cloth "dry-marker-cloth" smudge "dry-marker-smudge" note "dry-marker-note")
(assert (= "staff" (get school.fields "access"))) (assert (= "staff" (get lobby.fields "access"))) (assert (= school.id (lobby.one "building"))) (assert (school.allowed? "manage" hal.id)) (assert (marker.allowed? "take" hal.id)) (assert (not (marker.allowed? "take" ivy.id))) (assert (= #(lobby.id "shelf") (v.initial-placement marker.id))) (assert (in mara.id (school.targets "workers"))) (assert (in ivy.id (hal.targets "child")))
(defn marker-answer [w] (if (= (.get w.positions marker.id) table) "The school marker is on the outside table." "The school marker is at the staff Dry Lobby shelf."))
(defn smudge-answer [w] (cond (= (.get w.positions smudge) marker.id) "The loose smudge is on the school marker." (= (.get w.positions smudge) cloth) "The loose smudge is on the dry cloth." True "The smudge has not yet been shown outside."))
(defn permission-answer [w] (cond (in "choose-wait" w.story) "Ivy chose not to wipe; Hal will handle the mark later." (in "wipe" w.story) "Hal allowed one light wipe, and Ivy made it." (in "ask-wipe" w.story) "Hal allowed Ivy one light wipe; she can still leave it to him." (in "bring" w.story) "Hal allowed Ivy to look; he has not yet allowed a wipe." True "Hal has not yet set out the marker."))
(defn mara-answer [w] (cond (in "tell-wipe" w.story) "Ivy told Mara about the wipe; Mara then saw the clear marker and smudge on the cloth, but did not watch the wipe." (in "tell-wait" w.story) "Ivy told Mara she did not wipe; Mara then saw the smudge still on the marker." (in "show-smudge" w.story) "Mara saw the initial smudge but has not heard what Ivy chose afterward." True "Mara has not yet seen the smudge."))
(setv base (connected-story "A Smudge for Ivy" road.id
 "Hal brings the staff Dry Lobby marker outside with one loose smudge on it. Ivy may look first and ask before using a dry cloth. Mara sees the initial mark, goes inside, and later hears Ivy's account. Ivy can wipe the mark or leave it for Hal."
 "Respect Hal's permission, choose what Ivy does, and report the actual result to Mara."
 {"finish-wipe" #("finish-wipe" "Ivy wipes the smudge onto the cloth and Hal returns the marker.") "finish-wait" #("finish-wait" "Ivy leaves the smudge for Hal and the marker returns as it is.")}
 #(
 (Beat "ask-hal" "ask-hal" hal.id
  "Hal manages the staff Fernwick School Annex. Its Dry Lobby location marker belongs to the school and is kept at the staff lobby shelf. He noticed a small loose smudge on its face and can bring it outside for a look. The visitor cannot enter the staff area or take the marker."
  "Hal manages the staff Fernwick School Annex." :pattern "ask ?thing about the lobby marker")
 (Beat "ask-ivy" "ask-ivy" ivy.id
  "Ivy would like to help her father with the marker. She says she can look first and ask before touching it. Hal agrees to show it outside but has not yet authorized a wipe. Ivy can decide later whether she wants to help with the cloth."
  "Ivy would like to help her father with the marker." :pattern "ask ?thing about helping" :after #("ask-hal"))
 (Beat "ask-mara" "ask-mara" mara.id
  "Mara works at the annex and offers to look at the mark before going inside for another job. She wants to hear what Ivy actually does, rather than assume that the marker is clean merely because a cloth is nearby. Hal says the marker will return to its own staff shelf afterward."
  "Mara works at the annex and offers to look at the mark before going inside for another job." :pattern "ask ?thing about the marker" :after #("ask-ivy"))
 (Beat "bring" "bring" hal.id
  "Hal carries the actual school marker from the staff Dry Lobby to a public table on Fern Road. He sets a separate tray with a clean dry cloth beside it. A small loose smudge is visible on the marker face. Ivy may look; Hal has not yet allowed a wipe or offered the marker to the visitor."
  "Hal carries the actual school marker from the staff Dry Lobby to a public table on Fern Road." :pattern "bring the lobby marker outside with ?thing" :after #("ask-mara") :reveal #(#(table road.id) #(tray table) #(cloth tray) #(marker.id table) #(smudge marker.id) #(note table)))
 (Beat "show-smudge" "show-smudge" mara.id
  "Mara points to the actual smudge on the marker. Ivy sees the same spot. Mara says she is going inside for her other work and will not see which action Ivy chooses outside. Hal keeps the cloth on its tray and the marker on the table."
  "Mara points to the actual smudge on the marker." :pattern "show the smudge with ?thing" :after #("bring"))
 (Beat "go-inside" "go-inside" mara.id
  "Mara goes into the staff annex for her other work. Hal and Ivy remain on Fern Road with the marker and cloth. Mara has seen the initial smudge but will need a report before she knows what happened afterward. The visitor remains outside."
  "Mara goes into the staff annex for her other work." :pattern "go inside for the other work with ?thing" :after #("show-smudge") :reveal #(#(mara.id school.id)))
 (Beat "ask-wipe" "ask-wipe" ivy.id
  "Ivy asks whether she may use the dry cloth for one light wipe on this smudge. Hal agrees to that specific action while he watches. He does not offer the school marker or the cloth to the visitor. Ivy can still say she would rather leave the work to Hal."
  "Ivy asks whether she may use the dry cloth for one light wipe on this smudge." :pattern "ask hal about one wipe with ?thing" :after #("go-inside"))
 (Beat "check-cloth" "check-cloth" hal.id
  "Hal points to the actual clean dry cloth on the tray and the smudge on the marker. He explains that permission to try a light wipe is not a claim that the mark is already gone. Ivy will choose whether to use the cloth or leave the marker for him."
  "Hal points to the actual clean dry cloth on the tray and the smudge on the marker." :pattern "check the dry cloth with ?thing" :after #("ask-wipe"))
 (Beat "discuss" "discuss" ivy.id
  "Ivy compares the two actions. She can use the cloth once and then show the actual marker and cloth to Hal. Or she can leave the smudge in place for Hal to handle later; he will return the marker as it is today. Mara is still inside and has not seen either action."
  "Ivy compares the two actions." :pattern "discuss the marker choice with ?thing" :after #("check-cloth"))
 (Beat "choose-wipe" "choose-wipe" ivy.id
  "Ivy chooses the light wipe Hal allowed. The smudge is still on the marker and the cloth is still on its tray until she actually moves them. Hal watches. Mara remains inside and has not yet heard Ivy’s choice."
  "Ivy chooses the light wipe Hal allowed." :pattern "choose to wipe the marker with ?thing" :after #("discuss") :group "choice")
 (Beat "wipe" "wipe" ivy.id
  "Ivy takes the actual dry cloth, wipes the visible smudge once and puts the cloth back on its tray. The loose smudge has moved from the marker face to the cloth. Hal checks the same place and sees it clear. The marker stays on the table; Mara is still inside."
  "Ivy takes the actual dry cloth, wipes the visible smudge once and puts the cloth back on its tray." :pattern "wipe the smudge with ?thing" :after #("choose-wipe") :reveal #(#(smudge cloth)))
 (Beat "check-wipe" "check-wipe" hal.id
  "Hal points to the cleared place on the marker and the smudge on the cloth. Ivy agrees that this one mark moved to the cloth. They do not claim the marker was cleaned elsewhere or that every mark would behave the same way. Mara has not yet heard the result."
  "Hal points to the cleared place on the marker and the smudge on the cloth." :pattern "check the marker and cloth with ?thing" :after #("wipe"))
 (Beat "choose-wait" "choose-wait" ivy.id
  "Ivy chooses not to wipe the marker. Hal agrees to handle the smudge later and will return the marker as it is today. The smudge remains on the actual marker and the clean cloth remains on its tray. Mara has not yet heard the choice."
  "Ivy chooses not to wipe the marker." :pattern "leave the smudge for hal with ?thing" :after #("discuss") :group "choice")
 (Beat "check-wait" "check-wait" hal.id
  "Hal points to the smudge still on the marker and the clean cloth still on its tray. Ivy confirms she did not wipe. Hal says he will handle that mark later, not that it has already been cleaned. Mara remains inside and has not yet heard the result."
  "Hal points to the smudge still on the marker and the clean cloth still on its tray." :pattern "check the waiting marker with ?thing" :after #("choose-wait"))
 (Beat "call-mara-wipe" "call-mara-wipe" hal.id
  "Hal asks Mara to come back outside. Mara returns to the public table; she has not seen Ivy wipe and has not yet been told what happened. The marker remains on the table and the smudge remains on the cloth."
  "Hal asks Mara to come back outside." :pattern "call mara after the wipe with ?thing" :after #("check-wipe") :reveal #(#(mara.id road.id)))
 (Beat "tell-wipe" "tell-wipe" ivy.id
  "Ivy tells Mara that she used the cloth once and the smudge moved from the marker to the cloth. Mara looks at the actual marker and cloth, then repeats Ivy’s account as a report and her own present observation. She does not claim she watched the wipe."
  "Ivy tells Mara that she used the cloth once and the smudge moved from the marker to the cloth." :pattern "tell mara about the wipe with ?thing" :after #("call-mara-wipe"))
 (Beat "return-wipe" "return-wipe" hal.id
  "Hal carries the actual marker back to the staff Dry Lobby shelf, then comes outside. The smudge stays on the cloth in its tray on the public table. Mara and Ivy remain outside; the visitor does not enter the staff annex."
  "Hal carries the actual marker back to the staff Dry Lobby shelf, then comes outside." :pattern "return the wiped marker with ?thing" :after #("tell-wipe") :reveal #(#(marker.id lobby.id)))
 (Beat "finish-wipe" "finish-wipe" ivy.id
  "The marker is back at its staff Dry Lobby shelf without that loose smudge. The smudge remains on the cloth at the public table. Mara heard Ivy’s account and saw the later result, not the wipe itself."
  "The marker is back at its staff Dry Lobby shelf without that loose smudge." :pattern "finish the wiped marker visit with ?thing" :after #("return-wipe") :group "ending")
 (Beat "call-mara-wait" "call-mara-wait" hal.id
  "Hal asks Mara to come back outside. Mara returns to the public table; she has not seen Ivy’s decision and has not yet been told what happened. The smudge remains on the marker and the clean cloth on its tray."
  "Hal asks Mara to come back outside." :pattern "call mara after the choice with ?thing" :after #("check-wait") :reveal #(#(mara.id road.id)))
 (Beat "tell-wait" "tell-wait" ivy.id
  "Ivy tells Mara she chose not to wipe and Hal will handle the smudge later. Mara looks at the actual marker and clean cloth, then repeats Ivy’s account and her own present observation. She does not say that Hal has already cleaned it."
  "Ivy tells Mara she chose not to wipe and Hal will handle the smudge later." :pattern "tell mara about the waiting mark with ?thing" :after #("call-mara-wait"))
 (Beat "return-wait" "return-wait" hal.id
  "Hal carries the actual marker back to the staff Dry Lobby shelf with the smudge still on its face, then comes outside. The clean cloth remains on the tray at the public table. Hal has not yet done the later cleaning."
  "Hal carries the actual marker back to the staff Dry Lobby shelf with the smudge still on its face, then comes outside." :pattern "return the waiting marker with ?thing" :after #("tell-wait") :reveal #(#(marker.id lobby.id)))
 (Beat "finish-wait" "finish-wait" ivy.id
  "The marker is back at its staff Dry Lobby shelf with the smudge still on it. The clean cloth remains on the outside tray. Mara heard Ivy’s account and saw the later state; Hal’s later cleaning has not happened."
  "The marker is back at its staff Dry Lobby shelf with the smudge still on it." :pattern "finish the waiting marker visit with ?thing" :after #("return-wait") :group "ending")
 (Beat "ask-marker" "ask-marker" hal.id
  "Hal says the marker is on the outside table."
  "Hal says the marker is on the outside table.." :pattern "ask ?thing where the marker is" :after #("bring"))
 (Beat "ask-smudge" "ask-smudge" ivy.id
  "Ivy says the smudge is on the marker."
  "Ivy says the smudge is on the marker.." :pattern "ask ?thing where the smudge is" :after #("bring"))
 (Beat "ask-permission" "ask-permission" hal.id
  "Hal says Ivy may look at the marker."
  "Hal says Ivy may look at the marker.." :pattern "ask ?thing what ivy may do" :after #("bring"))
 (Beat "ask-mara-result" "ask-mara-result" mara.id
  "Mara saw the initial smudge."
  "Mara saw the initial smudge.." :pattern "ask ?thing what she knows" :after #("show-smudge"))
 ) :rooms [road.id school.id lobby.id] :closed [school.id lobby.id] :cast {hal.id road.id mara.id road.id ivy.id road.id} :props {marker.id lobby.id table None tray None cloth None smudge None note None}
 :local {table (Entity "feature" "the outside marker table" #("marker table" "table") "A public table for the marker check.") tray (Entity "feature" "the dry cloth tray" #("cloth tray" "tray") "A tray for the dry cloth.") cloth (Entity "feature" "the dry marker cloth" #("dry cloth" "cloth") "A dry cloth for one possible wipe.") smudge (Entity "feature" "the loose marker smudge" #("smudge") "The small loose mark shown on the marker.") note (Entity "feature" "the marker visit note" #("visit note") "A separate blank note for the visit.")}
 :fixtures [marker.id table tray cloth smudge note] :open-holders {table "on" tray "on" marker.id "on" cloth "on"} :aliases {hal.id #("hal") mara.id #("mara") ivy.id #("ivy") marker.id #("lobby marker" "marker")} :answers {"where is the school marker" marker-answer "where is the smudge" smudge-answer "what may ivy do" permission-answer "what does mara know" mara-answer} :village v))
(defclass DryMarker [base]
 (defn beat-blocker [self beat] (or (when (and (= beat.id "wipe") (not (in "choose-wipe" self.story))) "Hal and Ivy have not agreed to this wipe." ) (.beat-blocker (super) beat)))
 (defn play-beat [self beat] (cond (= beat.id "ask-marker") (.play-beat (super) (beat._replace :reply (marker-answer self))) (= beat.id "ask-smudge") (.play-beat (super) (beat._replace :reply (smudge-answer self))) (= beat.id "ask-permission") (.play-beat (super) (beat._replace :reply (permission-answer self))) (= beat.id "ask-mara-result") (.play-beat (super) (beat._replace :reply (mara-answer self))) True (.play-beat (super) beat)))
 (defn description [self item] (cond (= item marker.id) (+ (marker-answer self) " " (smudge-answer self)) (= item cloth) (smudge-answer self) True (.description (super) item))))
(setv story-type DryMarker entry-room road.id anchor-facts #("fernwick-school-annex-dry-lobby-location-marker" "fernwick-school-annex-dry-lobby" "fernwick-school-annex" "fern-road" "hal-amin" "mara-gill" "ivy-amin") walkthroughs {"finish-wipe" #("ask hal about the lobby marker" "ask ivy about helping" "ask mara about the marker" "bring the lobby marker outside with hal" "show the smudge with mara" "go inside for the other work with mara" "ask hal about one wipe with ivy" "check the dry cloth with hal" "discuss the marker choice with ivy" "choose to wipe the marker with ivy" "wipe the smudge with ivy" "check the marker and cloth with hal" "call mara after the wipe with hal" "tell mara about the wipe with ivy" "return the wiped marker with hal" "finish the wiped marker visit with ivy") "finish-wait" #("ask hal about the lobby marker" "ask ivy about helping" "ask mara about the marker" "bring the lobby marker outside with hal" "show the smudge with mara" "go inside for the other work with mara" "ask hal about one wipe with ivy" "check the dry cloth with hal" "discuss the marker choice with ivy" "leave the smudge for hal with ivy" "check the waiting marker with hal" "call mara after the choice with hal" "tell mara about the waiting mark with ivy" "return the waiting marker with hal" "finish the waiting marker visit with ivy")})
(setv optional-walkthroughs {"finish-wait" #("ask hal about the lobby marker" "ask ivy about helping" "ask mara about the marker" "bring the lobby marker outside with hal" "ask hal where the marker is" "ask ivy where the smudge is" "ask hal what ivy may do" "show the smudge with mara" "ask mara what she knows" "go inside for the other work with mara" "ask hal about one wipe with ivy" "check the dry cloth with hal" "discuss the marker choice with ivy" "leave the smudge for hal with ivy" "check the waiting marker with hal" "call mara after the choice with hal" "tell mara about the waiting mark with ivy" "return the waiting marker with hal" "finish the waiting marker visit with ivy")})
(when (and (= __name__ "__main__") (in "--play" sys.argv)) (play-connected story-type))
