"Pio and Aki make a plan for a wide picture at the lodge gate."
(import sys)
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item play-connected])
(setv v (Village) seat (v.fact "paddock-lodge-gate-seat") pin (v.fact "paddock-lodge-gate-seat-gate-pin") lodge (v.one seat.id "building") road (v.one lodge.id "street") pio (v.fact "pio-kish") aki (v.fact "aki-kish") hana (v.fact "hana-kish") gate "gate-seat-leaf" open-place "gate-seat-open-place" shut-place "gate-seat-shut-place" hole "gate-seat-pin-hole" inside "gate-seat-inside-place" outside "gate-seat-outside-place" drawing "gate-seat-wide-picture" table "gate-seat-work-table" cover "gate-seat-paper-cover" small "gate-seat-small-copy" note "gate-seat-plan-note" tray "gate-seat-copy-tray")
(assert (= (get seat.fields "access") "public"))
(assert (= (get lodge.fields "access") "public"))
(assert (= (pin.one "owner") lodge.id))
(assert (= (pin.one "kept-at") seat.id))
(assert (pin.allowed? "shift" pio.id))
(assert (lodge.allowed? "manage" pio.id))
(assert (in aki.id (pio.targets "child")))
(setv entry-room road.id anchor-facts #("paddock-lodge-gate-seat" "paddock-lodge-gate-seat-gate-pin" "paddock-lodge" "pio-kish" "aki-kish" "hana-kish" "long-paddock"))
(defn gate-answer [w]
 (cond
  (in "gate-closed" w.story) "Pio closed the gate after the picture crossed and returned the lodge pin to the Gate Seat."
  (in "secure-gate" w.story) "Pio secured the open gate with the lodge pin for the picture crossing."
  (in "open-gate" w.story) "Pio opened the gate for a fit check; the pin has not been used to secure it."
  (or (in "copy-end" w.story) (in "copy-gift-end" w.story)) "The gate stayed closed while Aki made and showed the small copy. The pin stayed at the Gate Seat."
  (in "copy-choice" w.story) "The gate stays closed while Aki prepares a smaller copy."
  True "The gate is closed; Pio has not yet checked the open position."))
(defn picture-answer [w] (cond (in "carry-picture" w.story) "Aki and Hana carried the wide picture through the secured open gate and put it at the outside place." (in "copy-gift-end" w.story) "Aki kept the wide picture at the lodge, showed Hana the small copy and gave it to the visitor." (in "copy-end" w.story) "Aki left the wide picture at the lodge and made a smaller copy to show Hana now." (in "copy-finish" w.story) "Aki finished the small copy while the wide picture stayed at the lodge." (in "copy-choice" w.story) "Aki chose to make a smaller copy rather than carry the wide picture now." True "The wide picture is still at the lodge."))
(setv story-type (connected-story "A Wide Picture at the Gate" road.id
 "Aki wants Hana to see a wide picture at Paddock Lodge. Pio manages the lodge and its public Gate Seat. Aki can ask Pio to secure the gate so the wide picture can pass without folding, or leave it at the lodge and make a smaller copy to show Hana now. The first plan needs an actual gate check; the second leaves the original where it is."
 "Hear what Aki wants, check the gate position and follow the chosen picture plan."
 {"wide-end" #("wide-picture-crossed" "Aki and Hana carry the wide picture through the secured gate.")
  "copy-end" #("small-copy-shown" "Aki shows Hana a smaller copy while the wide picture stays at the lodge.")
  "copy-gift-end" #("small-copy-given" "Aki shows Hana the small copy and gives it to the visitor.")}
 #((Beat "heard" "hear-picture" pio.id
 "On Long Paddock, Aki says they want Hana to see a wide picture from the lodge. Hana would like to see the whole thing without a fold across it. Pio manages Paddock Lodge and offers to check the public Gate Seat and its lodge-owned gate pin before they decide what to do."
 "Pio offered to check the lodge gate with Aki." :reveal #(#(pio.id lodge.id) #(aki.id lodge.id) #(hana.id lodge.id) #(seat.id lodge.id) #(gate shut-place) #(open-place lodge.id) #(shut-place lodge.id) #(hole open-place) #(inside lodge.id) #(outside lodge.id) #(table inside) #(drawing table) #(tray table)) :pattern "ask ?thing about the wide picture")
 (Beat "hear-aki" "hear-aki" aki.id
 "At the lodge, Aki shows the wide picture flat on the table. 'I want the whole tree and the path together,' they say. Hana says she can help carry it if there is enough room. Pio says nobody should move the lodge gate pin without asking him; he may shift it for the gate check."
 "Aki showed the wide picture to Hana." :after #("heard") :pattern "ask ?thing about the picture")
 (Beat "look-gate" "look-gate" pio.id
 "Pio points to the public Gate Seat and the gate pin kept there. The gate is closed. Aki can make a smaller copy at the table instead of taking the wide picture through now. If Aki wants to carry the original, Pio can first check whether the open gate and pin line up."
 "Pio described the closed gate and its pin." :after #("hear-aki") :pattern "ask ?thing about the gate seat")
 (Beat "ask-plans" "ask-plans" aki.id
 "Aki compares the choices. The wide picture could cross flat if Pio checks and secures the gate, and Hana helps carry it. Or Aki can leave the gate closed and draw a smaller copy to show Hana here. 'It won't have all the little marks,' Aki says, 'but I can show you the tree now.'"
 "Aki considered the wide picture or a smaller copy." :after #("look-gate") :pattern "ask ?thing about the picture plans")
 (Beat "wide-choice" "choose-wide" aki.id
 "Aki chooses to try the wide picture. Pio agrees to handle the lodge gate and pin. Hana stays by the picture with Aki; nobody has carried it yet. Pio will open the gate, check the fit and secure it before the crossing."
 "Aki chose to try carrying the wide picture." :after #("ask-plans") :group "plan" :pattern "choose the wide picture with ?thing")
 (Beat "open-gate" "open-gate" pio.id
 "Pio swings the gate to its open place and holds it there. He has not put the pin in yet. Aki and Hana can see the gate and its pin hole before asking Pio to check the fit. The wide picture remains on the table."
 "Pio holds the gate open before the pin check." :after #("wide-choice") :reveal #(#(gate open-place)) :pattern "open the gate with ?thing")
 (Beat "check-hole" "check-hole" pio.id
 "Pio checks the gate at the open place. The hole lines up with the place for the lodge pin. He keeps holding the gate while Aki looks at the clear space for the picture. The pin is still at the Gate Seat; the gate is not secured yet."
 "Pio checked that the pin hole lines up." :after #("open-gate") :pattern "check the pin hole with ?thing")
 (Beat "secure-gate" "secure-gate" pio.id
 "Pio takes the lodge gate pin from the Gate Seat and puts it in the aligned hole. The gate stays open while he lets go. Aki checks the space and Hana stands beside the table. The picture has not crossed yet; the pin can be seen in the open gate."
 "Pio secured the open gate with its pin." :after #("check-hole") :reveal #(#(pin.id hole)) :pattern "secure the gate with ?thing")
 (Beat "carry-picture" "carry-picture" aki.id
 "Aki and Hana lift the wide picture together and carry it flat through the secured gate to the outside place. 'The tree and path are both here,' Hana says. They put it down without a fold. Pio stays by the gate; the pin remains in place until the picture is clear."
 "Aki and Hana carried the wide picture through." :after #("secure-gate") :reveal #(#(drawing outside) #(aki.id outside) #(hana.id outside)) :pattern "carry the wide picture with ?thing")
 (Beat "gate-closed" "close-gate" pio.id
 "Once the picture is clear, Pio removes the pin, closes the gate and returns the pin to the public Gate Seat. The picture remains flat at the outside place with Aki and Hana. The lodge pin was used by its steward and is not given away."
 "Pio closed the gate and returned its pin." :after #("carry-picture") :reveal #(#(pin.id seat.id) #(gate shut-place)) :pattern "close the gate with ?thing")
 (Beat "wide-end" "finish-wide" hana.id
 "Hana looks at Aki's tree and path together. Pio writes that the wide picture crossed flat after the gate was checked and secured, and that he returned the pin after closing it. Aki keeps the picture at the outside place for this visit."
 "The wide picture crossed flat and the pin was returned." :after #("gate-closed") :reveal #(#(note outside)) :pattern "finish the wide picture with ?thing")
 (Beat "copy-choice" "choose-copy" aki.id
 "Aki decides not to move the wide picture now. Pio leaves the gate closed and the lodge pin at the Gate Seat. Hana comes to the table while Aki takes a separate sheet from the copy tray. The original stays flat on the table."
 "Aki chose to make a smaller copy." :after #("ask-plans") :group "plan" :reveal #(#(small aki.id)) :pattern "choose the small copy with ?thing")
 (Beat "copy-start" "start-copy" aki.id
 "Aki draws the tree on the separate small sheet and puts it on the copy tray. The path is not on it yet. Hana can inspect the first part beside the unchanged wide picture before Aki decides which line to add. The gate remains closed."
 "Aki drew the tree on the smaller sheet." :after #("copy-choice") :reveal #(#(small tray)) :pattern "draw the tree with ?thing")
 (Beat "copy-finish" "finish-copy" aki.id
 "Aki adds the path to the right of the tree on the small copy. They keep the branches on the left so they do not cross the path. 'There isn't room for every little mark,' they say. Hana agrees the tree and path are enough. The wide picture remains flat at the table."
 "Aki added a path to the small copy." :after #("copy-start") :pattern "draw the path with ?thing")
 (Beat "copy-end" "show-copy" hana.id
 "Hana looks at the small copy and points from the tree to the path. Aki leaves the wide picture flat on the table for the wait. Pio writes that the original stayed at the lodge, the small copy was shown here and the gate pin stayed in its place."
 "The small copy was shown while the wide picture stayed." :after #("copy-finish") :group "copy-close" :reveal #(#(note table)) :pattern "show the small copy with ?thing")
 (Beat "copy-gift-end" "give-copy" aki.id
 "Aki shows Hana how the branches stay to one side of the path. After Hana has looked, Aki offers you that same small sheet. 'You can keep this if someone wants to see how both lines fit,' they say. 'Keep it dry near the paint.' Aki gives you the small copy. Their wide picture stays flat at the lodge and Pio leaves the pin at the Gate Seat."
 "Aki gave the tree and path copy while keeping the original at the lodge."
 :after #("copy-finish") :group "copy-close" :reveal #(#(small "pack") #(note table)) :pattern "ask ?thing for the small copy")
 (Beat "detail-seat" "detail-seat" pio.id "Pio manages the public Paddock Lodge. The Gate Seat is a public place at the lodge, and the lodge gate pin is kept there. Pio may shift or lend the pin for lodge work. He returns it after the gate is closed." "Pio described the Gate Seat." :after #("ask-plans") :pattern "ask ?thing about the gate pin")
 (Beat "detail-owner" "detail-owner" aki.id "Aki says the wide picture is theirs. Hana may help carry it if Aki chooses that plan. The smaller sheet would be a separate copy, not a cut from the original. Aki wants to keep the wide picture flat in either plan." "Aki described the picture." :after #("ask-plans") :pattern "ask ?thing about the wide original")
 (Beat "detail-hole" "detail-hole" pio.id "Pio says he can open the gate and check whether its hole lines up before putting in the pin. The gate is not secure simply because it is open. He will keep hold of it until the pin has been placed and checked." "Pio described the pin hole." :after #("ask-plans") :pattern "ask ?thing about the pin hole")
 (Beat "detail-copy" "detail-copy" aki.id "Aki has a smaller sheet for a separate copy. They can draw the tree first, then add a line for the path. Hana will be able to see the idea now, although the small copy will not hold all the little marks of the wide picture." "Aki described the small copy." :after #("ask-plans") :pattern "ask ?thing about the small copy")
 (Beat "detail-wide" "detail-wide" hana.id "Hana says she would like to see the tree and path together on the wide picture. She agrees to help Aki carry it flat if Pio opens and secures the gate. Hana will wait until Pio says the gate is ready, rather than pull the picture through a moving gate." "Hana described carrying the picture." :after #("ask-plans") :pattern "ask ?thing about carrying")
 (Beat "detail-place" "detail-place" hana.id "Hana points to the outside place where she and Aki can put the picture down after carrying it. It is a separate place from the table inside the lodge. The picture can lie flat there, and Pio can close the gate after they are clear." "Hana described the outside place." :after #("ask-plans") :pattern "ask ?thing about the outside place")
 (Beat "detail-table" "detail-table" aki.id "Aki says the family table at the lodge holds the wide picture flat for this visit. In the copy plan it stays there while Aki uses a separate small sheet. Aki will not call the original carried if it has remained at the table." "Aki described the table." :after #("ask-plans") :pattern "ask ?thing about the table")
 (Beat "detail-gate" "detail-gate" pio.id "Pio says the gate and its pin belong to the lodge. He can move the pin and will return it to the Gate Seat after use. The visitor has not been offered the pin to take. Closing the gate happens only after the picture is clear of it." "Pio described the gate work." :after #("ask-plans") :pattern "ask ?thing about the gate work")
 (Beat "detail-tree" "detail-tree" aki.id "Aki points to the tree and path in the wide picture. The small copy can show the tree and one path line, but there is less room for the little marks. Aki can make that trade for a quick look without changing the original." "Aki described the picture details." :after #("ask-plans") :pattern "ask ?thing about the tree")
 (Beat "detail-tray" "detail-tray" hana.id "Hana shows the copy tray on the table. Aki can put the small sheet there after drawing the tree, then add the path. The tray keeps that sheet separate from the wide picture. Hana can look at the first part before the second line is added." "Hana described the copy tray." :after #("ask-plans") :pattern "ask ?thing about the copy tray")
 (Beat "detail-note" "detail-note" pio.id "Pio can record what actually happened. If the wide picture crosses, the note can say the gate was secured and the pin returned. If Aki makes a copy, it can say the original stayed at the lodge and no gate check was needed." "Pio described the note." :after #("ask-plans") :pattern "ask ?thing about the note")
 (Beat "detail-choice" "detail-choice" aki.id "Aki says carrying the original lets Hana see every little mark together, but needs a gate check and help from two people. The small copy can be made here with the gate closed, but leaves out some marks and leaves the original at the table. Aki can choose either." "Aki compared the picture plans." :after #("ask-plans") :pattern "ask ?thing what the picture plans change")
 ) :rooms [road.id lodge.id] :cast {pio.id road.id aki.id road.id hana.id road.id} :props {seat.id lodge.id pin.id seat.id gate None open-place None shut-place None hole None inside None outside None drawing None table None small None note None tray None}
 :local {seat.id (Entity "feature" "the Gate Seat" #("gate seat") "The public lodge place where its gate pin is kept.") gate (Entity "feature" "the lodge gate" #("lodge gate" "gate") "The lodge gate, which Pio can open and secure.") open-place (Entity "feature" "the open gate place" #("open place") "The gate position for a pin check.") shut-place (Entity "feature" "the closed gate place" #("closed place") "The gate position when closed.") hole (Entity "feature" "the gate pin hole" #("pin hole" "hole") "The hole Pio checks at the open gate position.") inside (Entity "feature" "the inside picture place" #("inside place") "The lodge place for Aki's picture table.") outside (Entity "feature" "the outside picture place" #("outside place") "The place beyond the gate for the wide picture.") table (Entity "feature" "the picture table" #("picture table" "table") "The lodge table where Aki's picture can lie flat.") drawing (Entity "feature" "Aki's wide picture" #("wide picture" "original picture") "Aki's picture of a tree and a path.") small (Entity "item" "Aki's small copy" #("small copy" "small sheet") "A separate small sheet for Aki's picture.") tray (Entity "feature" "the copy tray" #("copy tray") "A tray for the separate small sheet.") note (Entity "feature" "the gate picture note" #("picture note" "note") "Pio's note of Aki's chosen picture plan.")}
 :fixtures [seat.id pin.id gate open-place shut-place hole inside outside table drawing small tray note] :open-holders {seat.id "on" open-place "on" shut-place "on" hole "in" inside "on" outside "on" table "on" tray "on"} :aliases {pio.id #("pio") aki.id #("aki") hana.id #("hana") pin.id #("gate pin" "pin")}
 :answers {"what happened to the gate" gate-answer "what happened to the picture" picture-answer "where is the wide picture" (fn [w] (at-item w drawing)) "where is the gate pin" (fn [w] (at-item w pin.id)) "where is the small copy" (fn [w] (at-item w small))} :village v))
(defclass GatePicture [story-type] (defn description [self item] (cond (and (= item gate) (in "gate-closed" self.story)) "The lodge gate is closed and Pio returned the pin to the Gate Seat." (and (= item gate) (in "secure-gate" self.story)) "The lodge gate is open and secured with the pin." (and (= item gate) (in "open-gate" self.story)) "Pio holds the lodge gate open; the pin is not in place yet." (and (= item small) (in "copy-finish" self.story)) "Aki's small copy shows branches on the left and the path on the right." (and (= item small) (in "copy-start" self.story)) "Aki's small copy shows the tree; the path has not been added yet." (and (= item note) (in "wide-end" self.story)) "The wide picture crossed flat and Pio returned the gate pin." (and (= item note) (in "copy-end" self.story)) "Aki showed a small copy while the wide picture stayed at the lodge." True (.description (super) item))))
(setv story-type GatePicture)
(setv common #("ask pio about the wide picture" "go to paddock lodge" "ask aki about the picture"
              "ask pio about the gate seat" "ask aki about the picture plans")
      make-copy #("choose the small copy with aki" "draw the tree with aki" "draw the path with aki")
      give-copy (+ common make-copy #("ask aki for the small copy"))
      walkthroughs {"wide-end" (+ common #("choose the wide picture with aki" "open the gate with pio"
                                     "check the pin hole with pio" "secure the gate with pio"
                                     "carry the wide picture with aki" "close the gate with pio"
                                     "finish the wide picture with hana"))
                    "copy-end" (+ common make-copy #("show the small copy with hana"))
                    "copy-gift-end" give-copy}
      optional-walkthroughs
      {"copy-end" (+ common #("ask pio about the gate pin" "ask aki about the wide original" "ask pio about the pin hole"
                     "ask aki about the small copy" "ask hana about carrying" "ask hana about the outside place"
                     "ask aki about the table" "ask pio about the gate work" "ask aki about the tree"
                     "ask hana about the copy tray" "ask pio about the note" "ask aki what the picture plans change")
                    make-copy #("show the small copy with hana"))
       "copy-gift-end" (+ (cut give-copy 0 (len common)) #("ask aki about the wide original") (cut give-copy (len common) None))})
(when (and (= __name__ "__main__") (in "--play" sys.argv)) (play-connected story-type))
