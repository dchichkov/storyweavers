"One Flag, Two Places"
(import sys)
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story play-connected at-item])
(setv v (Village) marker (v.fact "elm-turn-shelter-wind-screen-location-marker") screen (v.one marker.id "kept-at") shelter (v.one marker.id "owner") road (v.one screen.id "street") lise (v.one shelter.id "stewards") tao (v.fact "tao-park") sami (v.fact "sami-park") stand "wind-flag-stand" table "wind-flag-table" flag "wind-flag-card" flat "wind-flag-flat" raised "wind-flag-raised" strip "wind-flag-strip" note "wind-flag-note")
(assert (= "public" (get shelter.fields "access"))) (assert (= "public" (get screen.fields "access"))) (assert (= shelter.id (screen.one "building"))) (assert (shelter.allowed? "manage" lise.id)) (assert (marker.allowed? "shift" lise.id)) (assert (not (marker.allowed? "take" tao.id))) (assert (= #(screen.id "shelf") (v.initial-placement marker.id))) (assert (in tao.id (sami.targets "child")))
(defn marker-answer [w] (if (= (.get w.positions marker.id) stand) "Lise set the shelter marker on the flag stand at the Wind Screen." "The shelter location marker is at its keeper shelf at the Wind Screen."))
(defn flag-answer [w] (cond (= (.get w.positions flag) stand) (if (= (.get w.positions stand) road.id) "Lise's flag is on the stand on Elm Turn." "Lise's flag is on the stand at the Wind Screen.") (= (.get w.positions flag) tao.id) "Tao holds Lise's flag under the short agreed loan." (= (.get w.positions flag) lise.id) "Lise holds her returned flag." True "Lise has not set out her flag."))
(defn permission-answer [w] (cond (in "return-gift" w.story) "Tao returned the flag and stand to Lise; the short loan ended." (in "choose-street" w.story) "Lise agreed to lend Tao the flag and stand for one street check and return." (in "choose-stay" w.story) "Lise kept the flag at the screen and did not lend it." True "Tao may look; Lise has not offered the flag or stand to carry."))
(defn sami-answer [w] (cond (in "report" w.story) "Sami saw the flat sheltered check and heard Tao and Lise report that the street gust lifted the strip." (in "watch-shelter" w.story) "Sami saw the strip stay flat during the sheltered check; he has not heard a street result." True "Sami has not yet watched the sheltered strip."))
(defn note-answer [w] (cond (in "record-trip" w.story) "The note says SHELTER CHECK FLAT; STREET CHECK LIFTED." (in "record-stay" w.story) "The note says SHELTER CHECK FLAT; STREET NOT TESTED." (in "visit" w.story) "The flag note is blank." True "The flag note has not been set out."))
(setv base (connected-story "One Flag, Two Places" road.id
 "Lise and Tao watch a loose paper strip behind the Wind Screen. Lise can lend Tao her flag and stand for a short street check, or keep them at the screen and record only what they saw there. Sami waits at the screen and learns about a street check only if Tao reports it."
 "Check the sheltered strip, follow Lise's choice and record only the actual observation."
 {"finish-street" #("finish-street" "Tao checks the flag on Elm Turn, reports and returns it.") "finish-stay" #("finish-stay" "The flag stays at the screen and the street is not tested.")}
 #(
 (Beat "ask-lise" "ask-lise" lise.id
  "Lise manages the public Elm Turn Shelter. Its Wind Screen location marker belongs to the shelter and stays at the screen; the visitor may not take it. She has a separate paper flag with a loose strip and wants to see what happens to it during a brief check behind the screen."
  "Lise manages the public Elm Turn Shelter." :pattern "ask ?thing about the wind marker")
 (Beat "ask-tao" "ask-tao" tao.id
  "Tao says he would also like to see the same flag outside on Elm Turn. He will ask Lise before carrying her flag and its small stand. A single check would show what happened then, not how the wind will act on every day. The shelter marker is not his flag."
  "Tao says he would also like to see the same flag outside on Elm Turn." :pattern "ask ?thing about the paper flag" :after #("ask-lise"))
 (Beat "ask-sami" "ask-sami" sami.id
  "Sami offers to watch the first check at the Wind Screen. If Tao and Lise later go outside, Sami will wait here rather than claim he can see their street test. He asks Tao to tell him what happened when they return. Lise agrees that a report and a direct view are different."
  "Sami offers to watch the first check at the Wind Screen." :pattern "ask ?thing about watching the flag" :after #("ask-tao"))
 (Beat "visit" "visit" lise.id
  "Lise brings Tao and Sami to the public Wind Screen inside the public shelter. The actual shelter marker stays at its keeper shelf. Lise sets a separate flag stand and a small table beside the screen. The visitor is welcome in the public shelter."
  "Lise brings Tao and Sami to the public Wind Screen inside the public shelter." :pattern "visit the wind screen with ?thing" :after #("ask-sami") :reveal #(#(lise.id screen.id) #(tao.id screen.id) #(sami.id screen.id) #(stand screen.id) #(table screen.id) #(note table)))
 (Beat "prepare" "prepare" lise.id
  "Lise puts her actual paper flag on the separate stand. Its loose strip rests at the flat place on the flag; a lifted place is also marked on the same flag. The stand remains at the Wind Screen. Lise sets the shelter marker on it to mark this check place. Tao may look, but has not borrowed the flag or stand."
  "Lise puts her actual paper flag on the separate stand." :pattern "set out the paper flag with ?thing" :after #("visit") :reveal #(#(flag stand) #(flat flag) #(raised flag) #(strip flat) #(marker.id stand)))
 (Beat "check-marker" "check-marker" lise.id
  "Lise points to the actual shelter marker on the stand at the Wind Screen. It marks the check place and is not the separate paper flag. Sami can look at the flag without moving or taking the marker. Lise says the visitor cannot take the marker, and Tao has not yet been offered her flag to carry."
  "Lise points to the actual shelter marker at the Wind Screen." :pattern "check the screen marker with ?thing" :after #("prepare"))
 (Beat "watch-shelter" "watch-shelter" sami.id
  "Sami watches the actual loose strip during one short check behind the Wind Screen. In this check it stays at the flat place on Lise’s flag. Tao sees that too. Sami says this is what they observed here just now, not a guarantee that the strip can never lift behind the screen."
  "Sami watches the actual loose strip during one short check behind the Wind Screen." :pattern "watch the sheltered strip with ?thing" :after #("check-marker"))
 (Beat "discuss" "discuss" lise.id
  "Lise asks Tao whether he wants to test the same flag once outside on Elm Turn or leave the sheltered result as the only check. If she lends it for the street test, he must carry and return both flag and stand. If not, she can record the sheltered observation here without claiming what happened outside."
  "Lise asks Tao whether he wants to test the same flag once outside on Elm Turn or leave the sheltered result as the only check." :pattern "discuss the next flag check with ?thing" :after #("watch-shelter"))
 (Beat "choose-street" "choose-street" lise.id
  "Lise agrees to lend her separate flag and stand to Tao for one street check, with a direct return afterward. Tao accepts. The flag is still on the stand at the screen until Lise actually hands the two objects to him. The shelter marker remains at the screen."
  "Lise agrees to lend her separate flag and stand to Tao for one street check, with a direct return afterward." :pattern "lend the flag for a street check with ?thing" :after #("discuss") :group "choice")
 (Beat "return-marker" "return-marker" lise.id
  "Before the stand leaves the screen, Lise lifts the actual shelter marker off it and returns it to its keeper shelf at the Wind Screen. The marker belongs to the shelter and is not part of the loan. The flag and stand remain ready for Tao."
  "Lise returned the shelter marker before the stand leaves." :pattern "return the shelter marker before the trip with ?thing" :after #("choose-street") :reveal #(#(marker.id screen.id)))
 (Beat "give" "give" lise.id
  "Lise gives Tao her actual flag and its separate stand for the agreed check. Tao holds both; the paper strip remains at the flat place on the flag. The shelter marker remains at the Wind Screen, and Sami stays there. Tao has not yet left."
  "Lise gives Tao her actual flag and its separate stand for the agreed check." :pattern "give the flag and stand to tao with ?thing" :after #("return-marker") :reveal #(#(flag tao.id) #(stand tao.id)))
 (Beat "go-street" "go-street" tao.id
  "Tao carries Lise’s actual flag and stand through the shelter to Elm Turn. Lise goes with him. Sami remains at the Wind Screen and cannot see the street test from there. The strip is still at the flat place on the flag until they set it down and check."
  "Tao carries Lise’s actual flag and stand through the shelter to Elm Turn." :pattern "carry the flag to elm turn with ?thing" :after #("give") :reveal #(#(tao.id road.id) #(lise.id road.id)))
 (Beat "set-street" "set-street" tao.id
  "Tao places the actual stand at the public side of Elm Turn and sets Lise’s flag on it. The strip is still at its flat place. Lise watches beside him. Sami remains at the Wind Screen and has not seen a street result."
  "Tao places the actual stand at the public side of Elm Turn and sets Lise’s flag on it." :pattern "set the flag on the street stand with ?thing" :after #("go-street") :reveal #(#(stand road.id) #(flag stand)))
 (Beat "watch-street" "watch-street" tao.id
  "During this short street check a gust lifts the actual loose strip from the flat place to the lifted place on the same flag. Tao and Lise see it. The stand stays on Elm Turn. Sami has not seen or heard this result yet; one gust is not a rule for every later visit."
  "During this short street check a gust lifts the actual loose strip from the flat place to the lifted place on the same flag." :pattern "watch the street strip with ?thing" :after #("set-street") :reveal #(#(strip raised)))
 (Beat "collect" "collect" tao.id
  "Tao lifts Lise’s actual flag and stand from the street and holds both for the return. The strip remains at its lifted place on the flag. Lise stays with him; Sami remains at the Wind Screen. The loan has not yet been returned."
  "Tao lifts Lise’s actual flag and stand from the street and holds both for the return." :pattern "collect the flag and stand with ?thing" :after #("watch-street") :reveal #(#(flag tao.id) #(stand tao.id)))
 (Beat "return-screen" "return-screen" tao.id
  "Tao and Lise return from Elm Turn through the public shelter to the Wind Screen. Tao still holds the flag and stand. Sami is there, but has not yet heard what happened outside. The actual shelter marker has stayed at the screen throughout."
  "Tao and Lise return from Elm Turn through the public shelter to the Wind Screen." :pattern "carry the flag back to the screen with ?thing" :after #("collect") :reveal #(#(tao.id screen.id) #(lise.id screen.id)))
 (Beat "report" "report" tao.id
  "Tao tells Sami that the strip lifted during their one street check. Lise confirms she saw it. Sami says he now knows their report, not a street event he watched himself. The strip remains at the lifted place; the borrowed flag and stand are still in Tao’s hands."
  "Tao tells Sami that the strip lifted during their one street check." :pattern "tell sami about the street check with ?thing" :after #("return-screen"))
 (Beat "return-gift" "return-gift" tao.id
  "Tao gives Lise her actual flag and stand and she accepts them, ending the short loan. The strip remains at the lifted place on the flag. Lise holds both objects before setting them down; the shelter marker is separate and has not moved."
  "Tao gives Lise her actual flag and stand and she accepts them, ending the short loan." :pattern "return the flag and stand to lise with ?thing" :after #("report") :reveal #(#(flag lise.id) #(stand lise.id)))
 (Beat "record-trip" "record-trip" lise.id
  "Lise sets the actual stand at the Wind Screen and puts her returned flag on it. The strip remains at the lifted place. She writes SHELTER CHECK FLAT; STREET CHECK LIFTED on the separate note. Sami reads it as two observations, the second reported to him by Tao and Lise."
  "Lise sets the actual stand at the Wind Screen and puts her returned flag on it." :pattern "set down the returned flag with ?thing" :after #("return-gift") :reveal #(#(stand screen.id) #(flag stand)))
 (Beat "finish-street" "finish-street" sami.id
  "Lise’s returned flag is on its stand with the strip at the lifted place. The note records the sheltered and street checks. Sami heard Tao’s report of the street result, while the actual shelter marker remains at the Wind Screen."
  "Lise’s returned flag is on its stand with the strip at the lifted place." :pattern "finish the reported street check with ?thing" :after #("record-trip") :group "ending")
 (Beat "choose-stay" "choose-stay" lise.id
  "Lise chooses not to lend her flag and stand for a street check. Tao agrees to leave them at the Wind Screen. The strip remains at its flat place after the sheltered observation. They have not tested the street."
  "Lise chooses not to lend her flag and stand for a street check." :pattern "keep the flag at the screen with ?thing" :after #("discuss") :group "choice")
 (Beat "record-stay" "record-stay" tao.id
  "Lise returns the actual shelter marker from the stand to its keeper shelf. Tao writes SHELTER CHECK FLAT; STREET NOT TESTED on the separate note. Lise’s flag remains on its stand at the Wind Screen with the strip at the flat place. Sami checks that the note does not invent a street result."
  "Lise returns the actual shelter marker from the stand to its keeper shelf. Tao writes SHELTER CHECK FLAT; STREET NOT TESTED on the separate note." :pattern "record the sheltered check with ?thing" :after #("choose-stay") :reveal #(#(marker.id screen.id)))
 (Beat "finish-stay" "finish-stay" sami.id
  "The flag remains on its stand at the Wind Screen with the strip at the flat place. The note records the one sheltered check and says the street was not tested. The shelter marker remains at its own place."
  "The flag remains on its stand at the Wind Screen with the strip at the flat place." :pattern "finish the sheltered check with ?thing" :after #("record-stay") :group "ending")
 (Beat "ask-marker" "ask-marker" lise.id
  "Lise says the marker is at the Wind Screen."
  "Lise says the marker is at the Wind Screen." :pattern "ask ?thing where the shelter marker is" :after #("prepare"))
 (Beat "ask-flag" "ask-flag" tao.id
  "Tao says the flag is on the stand."
  "Tao says the flag is on the stand." :pattern "ask ?thing where the flag is" :after #("prepare"))
 (Beat "ask-result" "ask-result" sami.id
  "Sami says he saw the sheltered check."
  "Sami says he saw the sheltered check." :pattern "ask ?thing what he knows" :after #("watch-shelter"))
 (Beat "ask-permission" "ask-permission" lise.id
  "Lise says Tao may look at the flag."
  "Lise says Tao may look at the flag." :pattern "ask ?thing what tao may carry" :after #("prepare"))
 ) :rooms [road.id shelter.id screen.id] :cast {lise.id road.id tao.id road.id sami.id road.id} :props {marker.id screen.id stand None table None flag None flat None raised None strip None note None}
 :local {stand (Entity "feature" "Lise's flag stand" #("flag stand" "stand") "Lise's separate stand for the paper flag.") table (Entity "feature" "the flag note table" #("flag table" "table") "A table at the Wind Screen for the note.") flag (Entity "feature" "Lise's paper flag" #("paper flag" "flag") "Lise's separate flag with a loose strip.") flat (Entity "feature" "the flag flat place" #("flat place") "The place where the strip begins flat.") raised (Entity "feature" "the flag lifted place" #("lifted place") "The place reached by the strip when it lifts.") strip (Entity "feature" "the loose paper strip" #("paper strip" "strip") "The loose strip on Lise's flag.") note (Entity "feature" "the flag observation note" #("flag note" "note") "A separate note of the checks.")}
 :fixtures [marker.id stand table flag flat raised strip note] :open-holders {table "on" stand "on" flag "on" flat "on" raised "on"} :aliases {lise.id #("lise") tao.id #("tao") sami.id #("sami") marker.id #("shelter marker" "location marker" "marker")} :answers {"where is the shelter marker" marker-answer "where is lises flag" flag-answer "what may tao carry" permission-answer "what does sami know" sami-answer "what does the flag note say" note-answer "where is the paper strip" (fn [w] (at-item w strip))} :village v))
(defclass WindFlag [base]
 (defn beat-blocker [self beat] (or (when (and (= beat.id "give") (not (in "choose-street" self.story))) "Lise has not agreed to lend the flag and stand for a street check.") (.beat-blocker (super) beat)))
 (defn play-beat [self beat] (cond (= beat.id "ask-marker") (.play-beat (super) (beat._replace :reply (marker-answer self))) (= beat.id "ask-flag") (.play-beat (super) (beat._replace :reply (flag-answer self))) (= beat.id "ask-result") (.play-beat (super) (beat._replace :reply (sami-answer self))) (= beat.id "ask-permission") (.play-beat (super) (beat._replace :reply (permission-answer self))) True (.play-beat (super) beat)))
 (defn description [self item] (cond (= item marker.id) (marker-answer self) (= item flag) (flag-answer self) (= item note) (note-answer self) True (.description (super) item))))
(setv story-type WindFlag entry-room road.id anchor-facts #("elm-turn-shelter-wind-screen-location-marker" "elm-turn-shelter-wind-screen" "elm-turn-shelter" "elm-turn" "lise-clay" "tao-park" "sami-park") walkthroughs {"finish-street" #("ask lise about the wind marker" "ask tao about the paper flag" "ask sami about watching the flag" "visit the wind screen with lise" "go to elm turn shelter" "go to wind screen" "set out the paper flag with lise" "check the screen marker with lise" "watch the sheltered strip with sami" "discuss the next flag check with lise" "lend the flag for a street check with lise" "return the shelter marker before the trip with lise" "give the flag and stand to tao with lise" "carry the flag to elm turn with tao" "go to elm turn shelter" "go to elm turn" "set the flag on the street stand with tao" "watch the street strip with tao" "collect the flag and stand with tao" "carry the flag back to the screen with tao" "go to elm turn shelter" "go to wind screen" "tell sami about the street check with tao" "return the flag and stand to lise with tao" "set down the returned flag with lise" "finish the reported street check with sami") "finish-stay" #("ask lise about the wind marker" "ask tao about the paper flag" "ask sami about watching the flag" "visit the wind screen with lise" "go to elm turn shelter" "go to wind screen" "set out the paper flag with lise" "check the screen marker with lise" "watch the sheltered strip with sami" "discuss the next flag check with lise" "keep the flag at the screen with lise" "record the sheltered check with tao" "finish the sheltered check with sami")})
(setv optional-walkthroughs {"finish-stay" #("ask lise about the wind marker" "ask tao about the paper flag" "ask sami about watching the flag" "visit the wind screen with lise" "go to elm turn shelter" "go to wind screen" "set out the paper flag with lise" "ask lise where the shelter marker is" "ask tao where the flag is" "ask lise what tao may carry" "check the screen marker with lise" "watch the sheltered strip with sami" "discuss the next flag check with lise" "ask sami what he knows" "keep the flag at the screen with lise" "record the sheltered check with tao" "finish the sheltered check with sami")})
(when (and (= __name__ "__main__") (in "--play" sys.argv)) (play-connected story-type))
