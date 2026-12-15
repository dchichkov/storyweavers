"A print can remain a surprise until its maker chooses to share it."
(import sys)
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story play-connected at-item])
(setv v (Village) desk (v.fact "cress-print-room-stamp-desk") room (v.one desk.id "building") road (v.one desk.id "street") marker (v.fact "cress-print-room-stamp-desk-location-marker") miles (v.one room.id "stewards") ewan (v.fact "ewan-knox") beth (v.fact "beth-knox") table "stamp-surprise-table" card "stamp-surprise-card" cover "stamp-surprise-cover" image "stamp-surprise-image" stamp "stamp-surprise-stamp" scrap "stamp-surprise-scrap" sample "stamp-surprise-sample" waiting "stamp-surprise-waiting" open-place "stamp-surprise-open-place" envelope "stamp-surprise-envelope" reminder "stamp-surprise-reminder" share-note "stamp-surprise-share-note" wait-note "stamp-surprise-wait-note" beth-place "stamp-surprise-beth-place")
(assert (= "staff" (get room.fields "access")))
(assert (= "staff" (get desk.fields "access")))
(assert (room.allowed? "manage" miles.id))
(assert (in miles.id (ewan.targets "parent")))
(assert (in beth.id (ewan.targets "parent")))
(assert (= room.id (marker.one "owner")))
(assert (= desk.id (marker.one "kept-at")))
(assert (marker.allowed? "shift" miles.id))
(assert (not (marker.allowed? "take" ewan.id)))
(defn image-answer [w] (cond (in "show-picture" w.story) "Beth has seen Ewan's stamped picture: a small tree under an umbrella." (in "finish-wait" w.story) "The picture remains covered in Ewan's envelope; Beth has not seen it during this visit." (in "choose-share" w.story) "Ewan chose to show the picture; the cover has not yet been lifted." True "Ewan's picture is covered; Beth has not yet seen it."))
(defn practice-answer [w] (if (in "stamp-scrap" w.story) "The practice stamp left a small square on the separate scrap; it did not reveal Ewan's picture." "The separate practice scrap has not yet been stamped."))
(defn plan-answer [w] (cond (in "finish-share" w.story) "Beth has seen the picture, and Ewan's card remains on the open work place." (in "finish-wait" w.story) "Ewan keeps the covered card in his envelope for a later surprise; Beth has the separate reminder." (in "choose-share" w.story) "Ewan chose to show Beth; the covered card is ready at the open work place." (in "choose-wait" w.story) "Ewan chose to wait; the card is still covered and needs to be put in its envelope." True "Ewan has not yet decided whether Beth will see the picture now."))
(setv story-type (connected-story "The Picture Under the Cover" road.id
 "Ewan has made a picture for Beth and asked Miles to help make a stamped card at the staff Cress Print Room. Miles brings the finished card outside under a cover. Before Beth sees the picture, Ewan can decide to show it now or keep it covered for a later surprise; a separate practice stamp lets everyone see how a mark is made without exposing his picture."
 "Test a separate stamp, keep Ewan's picture covered until he chooses, and carry out his choice."
 {"finish-share" #("finish-share" "Ewan opens the covered card and shows Beth his picture.") "finish-wait" #("finish-wait" "Ewan keeps the picture covered in his envelope for a later surprise.")}
 #(
 (Beat "ask-ewan" "ask-ewan" ewan.id
 "Ewan says he made a picture for Beth and asked Miles to help stamp it onto one card. He wants Beth to know the card is ready without having to show the picture before he is ready. ‘I might show it today, or I might save it,’ he says. Beth agrees that the choice belongs to him and says she can enjoy a surprise without trying to look."
 "Ewan may decide whether Beth sees his picture now or later." :pattern "ask ?thing about the card")
 (Beat "ask-miles" "ask-miles" miles.id
 "Miles manages Cress Print Room at 48 Fern Road. Ewan gave him the picture privately for this card. Miles says he will make the stamped card at the staff Stamp Desk, then carry it outside with a separate cover over the picture. ‘I can also bring a different stamp and scrap for a demonstration,’ he says. ‘That example will not be Ewan's picture.’"
 "Miles will cover Ewan's card and use a separate practice stamp." :after #("ask-ewan") :pattern "ask ?thing about the print")
 (Beat "ask-desk" "ask-desk" miles.id
 "Miles explains that the print room and Stamp Desk are staff places. Their wooden location marker belongs to the room and stays at the desk. Miles may move or lend it; Ewan may not take it. Miles will do the staff work himself while Ewan and Beth wait outside. Neither the location marker nor a staff key is part of Ewan's gift."
 "Miles controls the staff desk and leaves its marker in place." :after #("ask-miles") :pattern "ask ?thing about the desk")
 (Beat "bring-card" "bring-card" miles.id
 "Miles returns from the staff desk with Ewan's card under a separate plain cover. The picture is hidden. He places the covered card on a clean outside table and brings a different practice stamp and blank scrap. Beth stays on the other side of the table and agrees not to lift the cover. Miles leaves the staff desk marker inside; the door is closed to visitors."
 "The covered card and separate blank practice scrap are outside." :after #("ask-desk") :pattern "bring the covered card with ?thing" :reveal #(#(table road.id) #(card table) #(cover card) #(stamp table) #(scrap table) #(waiting table) #(open-place table) #(envelope table)))
 (Beat "check-cover" "check-cover" beth.id
 "Beth checks only the outside of the plain cover. It rests over the face of Ewan's card, and she cannot see the picture from her side. Ewan asks whether Beth would rather he showed it now. ‘I would like to see it when you want to show me,’ she says. Miles keeps the covered card on the table while the group prepares the separate practice."
 "Beth confirms the picture is still covered and leaves the decision to Ewan." :after #("bring-card") :pattern "check the plain cover with ?thing")
 (Beat "check-scrap" "check-scrap" ewan.id
 "Ewan points to the blank scrap and the practice stamp beside it. Miles says the practice stamp makes a simple square and is not the stamp used for Ewan's picture. Ewan checks that the scrap is blank before touching the stamp. Beth can watch this demonstration without learning what lies under the cover. The actual covered card stays separate on the table."
 "The separate practice scrap is blank before the stamp." :after #("check-cover") :pattern "check the practice scrap with ?thing")
 (Beat "stamp-scrap" "stamp-scrap" ewan.id
 "Ewan presses the practice stamp once onto the blank scrap and lifts it. A small square appears on the actual scrap. Beth points to the square and asks whether it is part of her picture. ‘No,’ Ewan says. ‘That was only the practice stamp.’ Miles leaves the covered card untouched and asks the group to let the separate practice mark dry."
 "The separate scrap now carries the practice square; the card stays covered." :after #("check-scrap") :pattern "stamp the practice scrap with ?thing" :reveal #(#(sample scrap)))
 (Beat "check-dry" "check-dry" miles.id
 "Miles checks the practice scrap by touching a clear corner, not the fresh square. He explains that the demonstration scrap needs time before another page is placed on it. Ewan's card was made earlier and has its own separate cover; the group does not infer that the card is ready just because the practice scrap is being checked. Miles keeps the two pieces apart."
 "The practice scrap and the covered card remain separate." :after #("stamp-scrap") :pattern "check the practice paper with ?thing")
 (Beat "ask-beth" "ask-beth" beth.id
 "Beth says she would enjoy seeing the picture, but she can wait if Ewan wants it to be a surprise. She will not lift the cover or open his envelope without an invitation. Ewan asks if waiting means she must go away. Beth says no: she can take a separate reminder and stay nearby while he keeps the picture private. Miles agrees to follow Ewan's choice."
 "Beth accepts either an invitation to look or a decision to wait." :after #("check-dry") :pattern "ask ?thing about waiting")
 (Beat "prepare-envelope" "prepare-envelope" ewan.id
 "Ewan opens his own empty envelope beside the covered card. It is large enough for the card and cover to fit without folding the picture. He leaves the card on the table for now. Miles writes a separate plain reminder, FOR BETH LATER, with no description of the picture. Beth may have the reminder if Ewan chooses to keep the card covered."
 "Ewan's empty envelope fits the covered card; the picture is still hidden." :after #("ask-beth") :pattern "prepare the envelope with ?thing" :reveal #(#(reminder table)))
 (Beat "discuss" "discuss" ewan.id
 "Ewan compares the choices. He can invite Beth to watch while he lifts the cover and shows the actual picture. Or he can put the covered card in his envelope and give Beth the plain reminder for later. In either case the practice square stays on its own scrap and the staff marker stays inside. Beth says she will be pleased to follow the choice he makes."
 "Ewan can reveal the card now or keep it covered for later." :after #("prepare-envelope") :pattern "discuss the surprise with ?thing")
 (Beat "choose-share" "choose-share" ewan.id
 "Ewan chooses to show Beth now. He moves the still-covered card to the separate open work place and asks her to look when he lifts the cover. Beth waits; the picture is not visible yet. Miles leaves the practice scrap away from the card and keeps the envelope open and empty. The invitation and the actual reveal are two separate moments."
 "Ewan invited Beth to look; the cover is still on the card." :after #("discuss") :group "choice" :pattern "choose to show beth with ?thing" :reveal #(#(card open-place)))
 (Beat "show-picture" "show-picture" ewan.id
 "Ewan lifts the cover and sets it beside the card. His stamped picture shows a small tree under an umbrella. Beth looks at the actual card and smiles. ‘The little tree is dry,’ she says. Ewan points to the umbrella and explains that he wanted the tree to have its own shelter. Miles says the picture is Ewan's choice to share; the practice square remains on its separate scrap."
 "Ewan showed Beth the picture after inviting her to look." :after #("choose-share") :pattern "lift the picture cover with ?thing" :reveal #(#(cover table) #(image card)))
 (Beat "finish-share" "finish-share" beth.id
 "Beth points to the tree and umbrella on the open card and thanks Ewan for showing her. Ewan leaves his card on the open work place while they talk; the separate cover is beside it. Miles keeps the staff marker at the desk and the practice scrap apart from the card. Beth has seen the picture now; the group does not describe it as a secret for this visit."
 "Beth has seen the picture; Ewan's card remains open on the work place." :after #("show-picture") :group "ending" :pattern "finish the shared picture with ?thing" :reveal #(#(share-note table)))
 (Beat "choose-wait" "choose-wait" ewan.id
 "Ewan chooses to keep the picture a surprise for later. Beth turns her attention to the blank side of the reminder rather than trying to see under the cover. The card remains covered on the table and the envelope is still empty. Ewan will put the actual card inside before giving Beth the separate reminder; the choice alone has not moved either item yet."
 "Ewan chose to wait; the covered card is still on the table." :after #("discuss") :group "choice" :pattern "choose to wait with ?thing")
 (Beat "put-away" "put-away" ewan.id
 "Ewan slides the still-covered card into his envelope. The cover stays on the card, so Beth does not see the picture during the move. He places the envelope at his separate waiting place on the outside table. Miles points out that the plain reminder contains no description of the image and stays outside the envelope for Beth."
 "The covered card is in Ewan's envelope; Beth has not seen it." :after #("choose-wait") :pattern "put the covered card away with ?thing" :reveal #(#(card envelope) #(envelope waiting)))
 (Beat "finish-wait" "finish-wait" beth.id
 "Ewan gives Beth the plain FOR BETH LATER reminder. Beth reads it, sets it at her own place on the table, and promises to wait for an invitation before opening the envelope. The covered card remains inside Ewan's envelope at his waiting place, and the picture has not been shown to Beth during this visit. Miles leaves the practice scrap apart and the staff marker at its desk."
 "Beth has a plain reminder; Ewan's picture remains covered in his envelope." :after #("put-away") :group "ending" :pattern "finish the waiting surprise with ?thing" :reveal #(#(beth-place table) #(reminder beth-place) #(wait-note waiting)))
 (Beat "ask-marker" "ask-marker" miles.id
 "Miles names the wooden Stamp Desk location marker. It belongs to the print room and stays at the staff desk. He may shift or lend it, while Ewan may not take it. It identifies the staff work place; it is not a tag for the gift or the reminder. The outside practice stamp and the covered card are separate things."
 "The staff marker remains at Stamp Desk." :after #("bring-card") :pattern "ask ?thing about the marker")
 (Beat "ask-practice" "ask-practice" beth.id
 "Beth describes the earlier practice: Ewan pressed the separate stamp on a blank scrap and a small square was made there. She says that square was not Ewan's gift picture. Miles agrees that watching the work on a different piece need not reveal what a maker has chosen to keep covered."
 "The small square is on the separate practice scrap." :after #("stamp-scrap") :pattern "ask ?thing about the practice square")
 (Beat "ask-choice" "ask-choice" beth.id
 "Beth recalls the two choices they discussed: Ewan could invite her to look, or keep the card covered with a plain reminder for later. She says a wish to see a gift does not give her permission to open it. The separate practice square does not describe his gift picture; Ewan decides when to show his own work."
 "Beth accepts Ewan's choice about revealing his own picture." :after #("discuss") :pattern "ask ?thing about the choice")
 ) :rooms [road.id room.id desk.id] :closed [room.id desk.id] :cast {miles.id road.id ewan.id road.id beth.id road.id} :props {marker.id desk.id table None card None cover None image None stamp None scrap None sample None waiting None open-place None envelope None reminder None share-note None wait-note None beth-place None}
 :local {table (Entity "feature" "outside print table" #("print table") "A clean table outside the staff Cress Print Room.") card (Entity "feature" "Ewan's picture card" #("picture card") "Ewan's own stamped card.") cover (Entity "feature" "plain picture cover" #("picture cover" "plain cover") "A separate plain cover for Ewan's card.") image (Entity "item" "Ewan's stamped picture" #("stamped picture" "picture") "A small tree under an umbrella.") stamp (Entity "feature" "practice square stamp" #("practice stamp") "A different stamp for a small square on a separate scrap.") scrap (Entity "feature" "practice paper scrap" #("practice scrap") "A separate scrap for the practice stamp.") sample (Entity "item" "practice square" #("practice square") "The small square made by the different practice stamp.") waiting (Entity "feature" "Ewan's waiting place" #("waiting place") "A place on the outside table for Ewan's envelope.") open-place (Entity "feature" "open picture place" #("open place") "A place on the outside table where Ewan may show his card.") envelope (Entity "feature" "Ewan's card envelope" #("card envelope" "envelope") "Ewan's own envelope, large enough for the covered card.") reminder (Entity "item" "plain later reminder" #("later reminder" "reminder") "FOR BETH LATER. It does not describe the picture.") share-note (Entity "item" "shared picture note" #("share note") "Ewan invited Beth to look and showed her the actual picture.") beth-place (Entity "feature" "Beth's reminder place" #("reminder place") "The place beside Beth where she set her reminder.") wait-note (Entity "item" "waiting surprise note" #("wait note") "The card remains covered in Ewan's envelope for a later invitation.")}
 :fixtures [marker.id table card cover image stamp scrap sample waiting open-place envelope reminder share-note wait-note beth-place] :open-holders {table "on" card "on" scrap "on" waiting "on" open-place "on" envelope "in" beth-place "on"} :aliases {miles.id #("miles") ewan.id #("ewan") beth.id #("beth") marker.id #("desk marker")} :answers {"picture" image-answer "practice" practice-answer "plan" plan-answer "where is the card" (fn [w] (at-item w card)) "where is the cover" (fn [w] (at-item w cover))} :village v))
(setv entry-room road.id anchor-facts #("cress-print-room-stamp-desk" "cress-print-room-stamp-desk-location-marker" "cress-print-room" "fern-road" "miles-knox" "ewan-knox" "beth-knox"))
(setv common #("ask ewan about the card" "ask miles about the print" "ask miles about the desk" "bring the covered card with miles" "check the plain cover with beth" "check the practice scrap with ewan" "stamp the practice scrap with ewan" "check the practice paper with miles" "ask beth about waiting" "prepare the envelope with ewan" "discuss the surprise with ewan"))
(setv walkthroughs {"finish-share" (+ common #("choose to show beth with ewan" "lift the picture cover with ewan" "finish the shared picture with beth")) "finish-wait" (+ common #("choose to wait with ewan" "put the covered card away with ewan" "finish the waiting surprise with beth"))})
(setv optional-walkthroughs {"finish-share" (+ common #("ask miles about the marker" "ask beth about the practice square" "ask beth about the choice" "choose to show beth with ewan" "lift the picture cover with ewan" "finish the shared picture with beth"))})
(when (and (= __name__ "__main__") (in "--play" sys.argv)) (play-connected story-type))
