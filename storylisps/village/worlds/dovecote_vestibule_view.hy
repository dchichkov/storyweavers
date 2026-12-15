"A View Past the Screen"
(import sys)
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story play-connected])
(setv v (Village) room (v.fact "dove-parish-hall-side-vestibule") hall (v.one room.id "building") street (v.one hall.id "street") nell (v.one hall.id "stewards") jo (v.fact "jo-reed") marker (v.fact "dove-parish-hall-side-vestibule-location-marker") screen "vestibule-low-screen" initial "vestibule-first-place" notice "vestibule-visit-notice" low "vestibule-low-view" high "vestibule-high-view" above "vestibule-high-place" beside "vestibule-side-place" note "vestibule-view-note")
(assert (= "public" (get hall.fields "access") (get room.fields "access")))
(assert (hall.allowed? "manage" nell.id))
(assert (in nell.id (jo.targets "parent")))
(assert (= room.id (get (v.initial-placement marker.id) 0)))
(defn result-answer [w] (cond (in "finish-above" w.story) "Jo left the notice above the low screen, where Nell could read it from the low viewing place." (in "finish-beside" w.story) "Jo left the notice beside the screen, where Nell could read it from the low viewing place." True "The notice has not yet been placed for the visit."))
(defn test-answer [w] (if (in "compare-view" w.story) "From the low place the screen blocked the notice; from the higher place the same notice could be read above it." "The two views have not both been checked."))
(defn limit-answer [w] "The group checked these two positions and this screen. The result does not establish what a person can see from every other place.")
(setv story-type
 (connected-story "A View Past the Screen" hall.id
 "At Dove Parish Hall, Jo and Nell are preparing a small notice for a visitor who will wait in the Side Vestibule. A low screen sits between the visitor's seat and the place where Jo first put the notice. Jo could read it standing up, but Nell asks them to check the view from the seat before choosing where the notice should go."
 "Compare the two views and put the notice where it can be read from the low place."
 {"finish-above" #("finish-above" "Jo leaves the notice above the screen.") "finish-beside" #("finish-beside" "Jo leaves the notice beside the screen.")}
 #((Beat "ask-nell" "ask-nell" nell.id
   "Nell manages the public hall. She has made room in the Side Vestibule for a visitor to sit, with a separate low screen at the edge of the waiting place. ‘It gives the waiting place a little cover and leaves the way open,’ she says. Jo has written a notice saying where Nell will meet the visitor. Nell wants to know if it can actually be read from the seat."
   "Nell offered the public vestibule and asked for a check from the waiting seat." :pattern "ask ?thing about the waiting place" :reveal #(#(notice jo.id) #(note jo.id)))
   (Beat "ask-jo" "ask-jo" jo.id
   "Jo says they put the notice behind the low screen and could read it while standing. ‘I thought that meant it was fine,’ Jo says. Nell asks whether they tried the seat. Jo has not yet. Jo is happy to move the notice, and wants to see exactly what the screen hides before choosing a new place."
   "Jo could read the notice standing but has not checked the seat." :pattern "ask ?thing about the notice" :after #("ask-nell"))
   (Beat "agree-visit" "agree-visit" nell.id
   "Nell explains that she will meet the visitor in the Side Vestibule, not somewhere named on a general hall schedule. Jo's notice is for this particular meeting. They will compare the seat and standing views, keep the path clear, and leave the hall's own location marker where it belongs."
   "Nell agreed to a specific vestibule notice and two view checks." :pattern "agree the view check with ?thing" :after #("ask-jo"))
   (Beat "visit" "visit" nell.id
   "Nell and Jo go to the Side Vestibule with you. The low screen stands at the edge of the waiting place, clear of the path. Jo puts the notice behind it at a height that Jo could read while standing. The seat is on the other side of the screen. Two separate places, one above the screen and one beside it, are available for a later choice."
   "Nell and Jo prepared the low screen and the first notice position in the public vestibule." :pattern "visit the vestibule with ?thing" :after #("agree-visit") :reveal #(#(nell.id room.id) #(jo.id room.id) #(screen room.id) #(initial room.id) #(notice initial) #(low room.id) #(high room.id) #(above room.id) #(beside room.id)))
   (Beat "check-low" "check-low" nell.id
   "At the low viewing place, Nell sits and looks toward the notice. The screen lies between her eyes and the notice, so the notice is hidden from this position. Jo does not lift the screen or move the seat. Nell says this is a test of the view from this particular place, not a claim that no seated person could see it from anywhere."
   "Nell could not read the notice from the tested low viewing place." :pattern "check the low view with ?thing" :after #("visit"))
   (Beat "check-high" "check-high" jo.id
   "Jo stands at the marked high viewing place and looks over the same screen. From here the notice is visible. Nell checks that Jo has not moved the notice between the two looks. Jo says the different result comes from the view they tried; the notice and screen are still in their original places."
   "Jo read the same notice from the tested standing view without moving it." :pattern "check the high view with ?thing" :after #("check-low"))
   (Beat "compare-view" "compare-view" nell.id
   "Nell points out the difference: at the low place the screen blocks the notice, while at the high place Jo can look over it. Jo repeats the two checks and agrees that a standing view alone did not establish the seated view. They will move the notice rather than ask the visitor to stand to find it."
   "Nell and Jo compared the blocked low view with the clear standing view." :pattern "compare the two views with ?thing" :after #("check-high"))
   (Beat "test-above" "test-above" jo.id
   "Jo puts the notice at the above-screen place, supported so its face is upright and clear of the screen. Nell sits at the low place again and reads the meeting words over the screen. The way remains clear. Jo returns the notice to the first position while they try the other option; the test does not yet make the final choice."
   "Jo tested the notice above the screen and Nell read it from the low place." :pattern "test the place above with ?thing" :after #("compare-view"))
   (Beat "test-beside" "test-beside" jo.id
   "Jo moves the notice to the separate place beside the screen, outside its edge and away from the walking path. Nell sits at the same low place and can read the notice around the screen. Jo returns it to the first position. Both proposed places worked for the tested seat; the group can now choose which one to leave."
   "Jo tested the notice beside the screen from the same low place." :pattern "test the place beside with ?thing" :after #("test-above"))
   (Beat "check-entry" "check-entry" nell.id
   "Nell tries the view from the vestibule entrance while Jo puts the notice in each tested place in turn. Above the screen, Nell can read it from the entrance as well as from the low place. Beside the screen, the edge hides the notice from this entrance view, though the low place can still see it. Jo returns the notice to its first place. Nell can greet a visitor at the entrance if they choose the side position."
   "Nell checked that the above notice can be read from the entrance while the side notice cannot." :pattern "check the entrance view with ?thing" :after #("test-beside"))
   (Beat "choose-above" "choose-above" jo.id
   "Jo chooses the above-screen place. They place the notice on its support, facing the low viewing place. Nell sits down once more and reads where the meeting will be. Jo keeps the separate beside-screen place clear. The hall marker remains at the vestibule; the notice is only for this meeting."
   "Jo placed the notice above the screen and Nell checked the low view again." :pattern "place the notice above with ?thing" :after #("check-entry") :group "placement" :reveal #(#(notice above)))
   (Beat "finish-above" "finish-above" nell.id
   "Nell leaves the notice above the low screen, readable from the entrance as well as the low place. Jo writes on the separate note that the above-screen position was checked from the low place, and keeps the note. The screen remains at the side, the path remains open, and the visitor can still decide where to wait."
   "The notice remains above the screen and Jo keeps the view note." :pattern "finish the above view with ?thing" :after #("choose-above") :group "ending" :reveal #(#(note jo.id)))
   (Beat "choose-beside" "choose-beside" jo.id
   "Jo chooses the place beside the screen. They turn the notice toward the low viewing place and leave it clear of the path. Nell sits down once more and reads the meeting words around the screen. Jo keeps the above-screen support free. The location marker remains at the vestibule."
   "Jo placed the notice beside the screen and Nell checked the low view again." :pattern "place the notice beside with ?thing" :after #("check-entry") :group "placement" :reveal #(#(notice beside)))
   (Beat "finish-beside" "finish-beside" nell.id
   "Nell leaves the notice beside the low screen, readable from the low place but hidden from the entrance. She agrees to greet the visitor at the entrance. Jo writes on the separate note that the beside-screen position was checked from the low place, and keeps the note. The screen remains at the side, the above-screen support is free, and the visitor may choose where to wait."
   "The notice remains beside the screen and Jo keeps the view note." :pattern "finish the beside view with ?thing" :after #("choose-beside") :group "ending" :reveal #(#(note jo.id)))
   (Beat "ask-screen" "ask-screen" nell.id
   "Nell says the low screen is a separate piece she set at the edge of the waiting place for this visit. It does not close the vestibule or give anyone the hall to themselves. The group can see around it and over it from some positions, so they will not call it a private room."
   "Nell described the screen as limited cover at a public waiting place." :pattern "ask ?thing about the screen" :after #("visit"))
   (Beat "ask-seat" "ask-seat" jo.id
   "Jo points out the low viewing place. It stands for the position they are actually testing today. Nell can sit there to see what is blocked; no one has to move the visitor or assume every visitor uses the same seat. If the visitor prefers another place, Nell can ask and adjust when they arrive."
   "Jo limited the seat check to the tested position." :pattern "ask ?thing about the low place" :after #("visit"))
   (Beat "ask-standing" "ask-standing" jo.id
   "Jo says that their first reading was from the higher place. It was true that they could see the notice there, but they did not check what Nell would see while seated. Jo would rather test the other view than tell the visitor to stand merely because the first position was easy for Jo."
   "Jo distinguished a true standing view from an untested seated view." :pattern "ask ?thing about standing" :after #("check-high"))
   (Beat "ask-marker" "ask-marker" nell.id
   "The Side Vestibule location marker belongs at this place in the hall. Nell can manage the hall, but she has not moved or lent that marker. Jo's notice is a separate page for one meeting; it does not replace the marker or change the hall's general arrangements."
   "Nell kept the hall marker in place and distinguished Jo's meeting notice." :pattern "ask ?thing about the marker" :after #("visit"))
   (Beat "ask-path" "ask-path" nell.id
   "Nell walks the open way past the screen. She asks Jo to keep both possible notice places outside that way, and Jo points to the support above the screen and the clear space beside it. The group will check that the chosen position does not put a loose page on the floor."
   "Nell checked a clear path past both proposed notice positions." :pattern "ask ?thing about the path" :after #("compare-view"))
   (Beat "ask-words" "ask-words" jo.id
   "The notice says that Nell will meet the visitor in the Side Vestibule. Jo reads it aloud so Nell can check the words before they place it. It does not say a time, claim that the visitor has already arrived, or describe any other event in the hall."
   "Jo read the limited meeting notice to Nell." :pattern "ask ?thing about the words" :after #("visit"))
   (Beat "ask-above" "ask-above" nell.id
   "Nell likes that the notice above the screen can be read from the tested low place without moving the screen. She asks Jo to make sure its support holds the page upright. The other position beside the screen also needs a test; one successful view need not make the other impossible."
   "Nell considered the above-screen position and its support." :pattern "ask ?thing about the higher place" :after #("test-above"))
   (Beat "ask-beside" "ask-beside" jo.id
   "Jo likes that the notice beside the screen leaves the top of the screen clear. Nell asks whether it is still outside the walking path. Jo points to the separate place they tested, away from the open way. The visitor will not have to move the screen to read the page."
   "Jo considered the beside-screen position and the open way." :pattern "ask ?thing about the side place" :after #("test-beside"))
   (Beat "ask-change" "ask-change" nell.id
   "Nell says that when the visitor arrives she can ask whether the notice is easy to read and move it again if needed. The two checks today show only what Nell and Jo saw from their marked places. A successful test is useful for this arrangement; it is not a promise about every person's view."
   "Nell can ask the visitor and adjust the notice later." :pattern "ask ?thing about changing the view" :after #("test-beside")))
 :rooms [hall.id room.id] :cast {nell.id hall.id jo.id hall.id}
 :props {marker.id None screen None initial None notice None low None high None above None beside None note None}
 :local {initial (Entity "feature" "the first notice place" #("first place") "The first notice position, behind the screen from the low view.") screen (Entity "feature" "the low screen" #("screen") "A separate low screen at the edge of the vestibule waiting place.") notice (Entity "feature" "Jo's meeting notice" #("notice" "meeting notice") "A notice saying Nell will meet the visitor in the Side Vestibule.") low (Entity "feature" "the low viewing place" #("low place" "seat") "The particular seated view that Nell checks.") high (Entity "feature" "the high viewing place" #("high place") "The particular standing view that Jo checks.") above (Entity "feature" "the above-screen support" #("above place" "support") "A support above the low screen, facing the tested seat.") beside (Entity "feature" "the beside-screen place" #("beside place" "side place") "A place beyond the side of the screen and clear of the path.") note (Entity "feature" "Jo's view note" #("view note" "note") "Jo's note records which final place was checked from the low viewing place.")}
 :fixtures [marker.id screen initial notice low high above beside note] :open-holders {initial "on" above "on" beside "on"} :aliases {nell.id #("nell") jo.id #("jo")}
 :answers {"where is the meeting notice" result-answer "what happened in the two views" test-answer "what does the view check prove" limit-answer} :village v))
(setv entry-room hall.id anchor-facts #("dove-parish-hall-side-vestibule" "dove-parish-hall-side-vestibule-location-marker" "dove-parish-hall" "dove-street" "nell-reed" "jo-reed")
 walkthroughs {"finish-above" #("ask nell about the waiting place" "ask jo about the notice" "agree the view check with nell" "visit the vestibule with nell" "go to side vestibule" "check the low view with nell" "check the high view with jo" "compare the two views with nell" "test the place above with jo" "test the place beside with jo" "check the entrance view with nell" "place the notice above with jo" "finish the above view with nell") "finish-beside" #("ask nell about the waiting place" "ask jo about the notice" "agree the view check with nell" "visit the vestibule with nell" "go to side vestibule" "check the low view with nell" "check the high view with jo" "compare the two views with nell" "test the place above with jo" "test the place beside with jo" "check the entrance view with nell" "place the notice beside with jo" "finish the beside view with nell")})
(setv optional-walkthroughs {"finish-above" #("ask nell about the waiting place" "ask jo about the notice" "agree the view check with nell" "visit the vestibule with nell" "go to side vestibule" "ask nell about the screen" "ask jo about the low place" "ask nell about the marker" "ask jo about the words" "check the low view with nell" "check the high view with jo" "ask jo about standing" "compare the two views with nell" "ask nell about the path" "test the place above with jo" "ask nell about the higher place" "test the place beside with jo" "ask jo about the side place" "ask nell about changing the view" "check the entrance view with nell" "place the notice above with jo" "finish the above view with nell")})
(when (and (= __name__ "__main__") (in "--play" sys.argv)) (play-connected story-type))
