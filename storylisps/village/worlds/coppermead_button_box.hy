"Button settles in a box that Mira wanted for a picture."
(import sys)
(import storylisps.adventures.runtime [Beat Entity RuleError])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item play-connected])
(setv v (Village) cat (v.fact "coppermead-button") brush (v.fact "coppermead-button-brush") ravi (v.fact "ravi-kaur") mira (v.fact "mira-kaur") home (v.one cat.id "home") road (v.one home.id "street") box "button-picture-box" lid "button-box-lid" table "button-family-table" rug "button-family-rug" rest "button-rest-place" picture "button-mira-picture" tray "button-picture-tray" left "button-tray-left" right "button-tray-right" strip-a "button-left-strip" strip-b "button-right-strip" note "button-picture-note")
(assert (= (get home.fields "access") "family"))
(assert (= (cat.one "owner") ravi.id))
(assert (= (brush.one "owner") ravi.id))
(assert (= (brush.one "used-with") cat.id))
(assert (= (brush.one "kept-at") home.id))
(assert (brush.allowed? "shift" ravi.id))
(assert (in mira.id (ravi.targets "child")))
(setv entry-room road.id anchor-facts #("coppermead-button" "coppermead-button-brush" "ravi-kaur" "mira-kaur" "coppermead-21-copper-way" "copper-way"))
(defn box-answer [w] (cond (in "cat-leaves" w.story) "Button left the box on its own and went to its rest place; Mira can use the empty box." (in "cat-enters" w.story) "Button stepped into the empty picture box; the family has left it there." True "Button has not yet stepped into the picture box."))
(defn plan-answer [w] (cond (in "box-end" w.story) "Mira waited for Button to leave, then packed her picture in the box and put its lid on." (in "tray-end" w.story) "Mira left Button its box and secured the picture on an open tray; the picture stays at home." (in "wait-choice" w.story) "Mira chose to wait and see whether Button would leave the box." (in "tray-choice" w.story) "Mira chose to leave the box to Button and use the open tray at home." True "Mira has not yet chosen a picture plan."))
(setv story-type (connected-story "Button Takes the Box" road.id
 "Mira wants to put her picture in a box. Button climbs into the empty box first. Ravi and Mira leave the cat free to stay or leave. Mira can wait for the box, or keep it for Button and secure her picture on an open tray at home. Each choice costs something she wanted."
 "See what Button does and help Mira make a plan for her picture."
 {"box-end" #("picture-packed-after-wait" "Mira waits and packs the picture after Button leaves.") "tray-end" #("picture-stays-on-tray" "Mira leaves Button the box and secures the picture on an open tray.")}
 #((Beat "invite" "invite" ravi.id
 "On Copper Way, Mira holds up a picture. 'I want it in my box,' she tells Ravi. 'You may come in for this visit and help us find a place for it,' Ravi says. 'Button is inside. The cat can come and go, and we won't move it to make room.' Mira carries her picture; Ravi brings the empty box."
 "Ravi invited you to help with Mira's picture." :reveal #(#(ravi.id home.id) #(mira.id home.id) #(cat.id rest) #(table home.id) #(rug home.id) #(rest rug) #(box ravi.id) #(lid table) #(picture mira.id) #(tray table) #(left tray) #(right tray) #(strip-a table) #(strip-b table)) :pattern "ask ?thing about button")
 (Beat "set-box" "set-box" mira.id
 "Inside, Mira asks Ravi to set the empty box on the rug. She keeps the picture in her hands while Ravi puts the separate lid on the table. 'There,' she says. 'It fits in there.' Ravi suggests looking inside before putting the picture down; the box is still empty."
 "Ravi set the empty box on the rug." :after #("invite") :reveal #(#(box rug)) :pattern "set the empty box with ?thing")
 (Beat "cat-enters" "cat-enters" ravi.id
 "Button walks from its rest place to the empty box, steps in and settles. Mira stops with the picture still in her hands. 'That was my box,' she says. 'You can be cross,' says Ravi. 'We can also leave Button where it chose to sit while we make another plan.'"
 "Button stepped into the box before the picture was packed." :after #("set-box") :reveal #(#(cat.id box)) :pattern "watch button with ?thing")
 (Beat "hear-mira" "hear-mira" mira.id
 "Mira says she hoped to put the lid on the box and carry the picture later. Ravi agrees the open tray would hold the picture flat but would not cover it for carrying outside. Mira sets the picture on the table while they talk. Button stays in the box."
 "Mira explained why she wanted the box." :after #("cat-enters") :reveal #(#(picture table)) :pattern "ask ?thing about the picture plan")
 (Beat "ask-options" "ask-options" ravi.id
 "Ravi offers two plans. They can wait quietly to see whether Button leaves, then use the box if it is empty; that takes time and may not happen. Or Mira can leave the box for Button and hold the picture flat on an open tray at home. 'Then I don't get to carry it yet,' Mira says. 'That's right,' Ravi replies."
 "Mira considered waiting or using the open tray." :after #("hear-mira") :pattern "ask ?thing about the two plans")
 (Beat "wait-choice" "choose-wait" mira.id
 "Mira chooses to wait for a while. She sits beside Ravi, away from the box, and leaves her picture on the table. No one calls Button or takes the lid toward it. The box remains Button's place for as long as it stays there."
 "Mira chose to wait for Button to leave." :after #("ask-options") :group "plan" :pattern "wait for the box with ?thing")
 (Beat "cat-leaves" "cat-leaves" ravi.id
 "After a while Button gets up, steps out of the box and returns to the rest place on the rug. 'It went by itself,' Mira says. Ravi agrees; the family did not lift or call it. The box is empty now, while the picture is still on the table."
 "Button left the box and returned to rest." :after #("wait-choice") :reveal #(#(cat.id rest)) :pattern "watch the box with ?thing")
 (Beat "pack-picture" "pack-picture" mira.id
 "Mira puts her picture flat in the empty box. The lid is still on the table, so the picture can be seen in the box before it is covered. Ravi checks that Button remains at its rest place and that no part of the picture is folded over the edge."
 "Mira placed her picture in the empty box." :after #("cat-leaves") :reveal #(#(picture box)) :pattern "place the picture in the box with ?thing")
 (Beat "box-end" "finish-box" ravi.id
 "Ravi puts the lid on the box with Mira's agreement. Mira has a covered box for her picture, after waiting for Button to leave. Button stays at its rest place. Ravi writes that the cat left on its own and the picture was packed only after that."
 "The picture is packed after the wait." :after #("pack-picture") :reveal #(#(lid box) #(note table)) :pattern "finish the covered box with ?thing")
 (Beat "tray-choice" "choose-tray" mira.id
 "Mira decides Button can keep the box for now. She puts her picture flat on the open tray and asks Ravi to help hold its two sides down. 'I won't carry it outside like this,' she says. Button remains in the box and the separate lid stays on the table."
 "Mira chose the open tray and leaves Button in the box." :after #("ask-options") :group "plan" :reveal #(#(picture tray)) :pattern "choose the open tray with ?thing")
 (Beat "place-left" "place-left" mira.id
 "Mira places one paper strip at the left edge of her picture, on the tray. The other edge is still loose. Ravi points to the second strip on the table and waits for Mira to decide where it goes. Button stays in the box."
 "The left picture edge is held on the tray." :after #("tray-choice") :reveal #(#(strip-a left)) :pattern "hold the left edge with ?thing")
 (Beat "place-right" "place-right" ravi.id
 "With Mira's agreement, Ravi places the second strip at the right edge. The picture now lies flat between the two strips on the open tray. It is not covered; Mira still plans to leave it at home rather than carry it outside in the tray."
 "Both picture edges are held on the open tray." :after #("place-left") :reveal #(#(strip-b right)) :pattern "hold the right edge with ?thing")
 (Beat "tray-end" "finish-tray" mira.id
 "Mira leaves her picture on the tray on the family table. Both edges have their strips and the top remains open. Button keeps the box. Ravi writes that Mira used the tray at home and has not yet packed a covered picture for carrying."
 "The picture stays flat on its open tray." :after #("place-right") :reveal #(#(note table)) :pattern "finish the open tray with ?thing")
 (Beat "detail-button" "detail-button" ravi.id "Ravi says Button is the family cat. It has its own rest place and can move between there and the room. Today it stepped into the empty box. No one knows how long it will stay, and Ravi will not lift it out for a picture." "Ravi described Button." :after #("ask-options") :pattern "ask ?thing about the cat")
 (Beat "detail-brush" "detail-brush" ravi.id "Button's brush belongs to Ravi and is kept at home. Ravi may shift or lend it, but has not offered it to the visitor. The box and picture plan does not require the brush or a call to the cat. The brush remains where Ravi keeps it." "Ravi described Button's brush." :after #("ask-options") :pattern "ask ?thing about the brush")
 (Beat "detail-picture" "detail-picture" mira.id "Mira says the picture is hers. She wanted to carry it in a covered box, but does not want Button lifted out. If she uses the open tray, the picture can stay flat at home, though it will not yet be covered for a trip. She chooses who may move it." "Mira described her picture." :after #("ask-options") :pattern "ask ?thing about the picture")
 (Beat "detail-lid" "detail-lid" ravi.id "Ravi points to the separate lid on the table. It can cover the box after the picture is inside, if the box becomes empty. Nobody will put it over Button. A covered box and an open tray offer different things for Mira's picture." "Ravi described the lid." :after #("ask-options") :pattern "ask ?thing about the lid")
 (Beat "detail-tray" "detail-tray" mira.id "Mira shows the open tray and its left and right places. Two paper strips can hold the edges of her picture flat. The tray has no top; she says she will leave it on the family table rather than carry the open picture outside." "Mira described the open tray." :after #("ask-options") :pattern "ask ?thing about the tray")
 (Beat "detail-wait" "detail-wait" ravi.id "Ravi says waiting gives Button the choice to stay or leave. The picture can stay on the table while the family waits. If Button does leave, Mira may pack it; if it does not, waiting alone will not produce an empty box. The family has not set a time for that choice." "Ravi described the wait." :after #("ask-options") :pattern "ask ?thing about waiting")
 (Beat "detail-strips" "detail-strips" mira.id "Mira points to the two paper strips. One can sit at each side of the picture on the tray. She will check each side in turn. The strips do not make a lid or turn the open tray into a covered carrier." "Mira described the strips." :after #("ask-options") :pattern "ask ?thing about the strips")
 (Beat "detail-rest" "detail-rest" ravi.id "Button has a rest place on the rug apart from the picture box. Ravi will not carry the cat there or tell it when to move. If Button chooses to leave the box, that place remains available. Everyone can keep the way open." "Ravi described the rest place." :after #("ask-options") :pattern "ask ?thing about the rest place")
 (Beat "detail-room" "detail-room" ravi.id "Ravi says this is the family's home, and the invitation is for one visit. When you leave, that visit ends. Another entry needs another invitation. Mira keeps her picture, and Ravi remains responsible for Button and its brush." "Ravi described the visit." :after #("ask-options") :pattern "ask ?thing about the visit")
 (Beat "detail-note" "detail-note" ravi.id "Ravi can write what happened after Mira chooses. The note should say whether Button left the box before the picture went in, or stayed while Mira used the open tray. It should not say that an uncovered picture is already packed for carrying." "Ravi described the note." :after #("ask-options") :pattern "ask ?thing about the note")
 (Beat "detail-choice" "detail-choice" mira.id "Mira says waiting might give her the covered box, but she has to give up some time. The open tray lets her put the picture flat now and lets Button keep the box, but she cannot carry the picture outside in a covered box yet. She wants Ravi to respect either choice." "Mira compared the two plans." :after #("ask-options") :pattern "ask ?thing what the plans change")
 (Beat "detail-edges" "detail-edges" mira.id "Mira points to the picture edges. She can place one strip at the left and ask Ravi to place the other at the right. Checking after the first strip shows that the other side is still loose. The picture belongs to Mira throughout." "Mira described the two edges." :after #("ask-options") :pattern "ask ?thing about the picture edges")
 ) :rooms [road.id home.id] :cast {ravi.id road.id mira.id road.id cat.id home.id} :props {brush.id home.id table None rug None rest None box None lid None picture None tray None left None right None strip-a None strip-b None note None}
 :local {table (Entity "feature" "the family picture table" #("picture table" "table") "The family table for Mira's picture things.") rug (Entity "feature" "the family rug" #("rug") "The rug has room for Button's rest place and the box.") rest (Entity "feature" "Button's rest place" #("rest place") "A rest place Button can reach by itself.") box (Entity "feature" "the picture box" #("picture box" "box") "Mira's picture box has a separate lid.") lid (Entity "feature" "the box lid" #("box lid" "lid") "A separate lid for the picture box.") picture (Entity "feature" "Mira's picture" #("picture") "Mira's picture, which she wants to keep flat.") tray (Entity "feature" "the open picture tray" #("picture tray" "tray") "An open tray for a picture kept at home.") left (Entity "feature" "the left tray edge" #("left edge") "The left side of the picture tray.") right (Entity "feature" "the right tray edge" #("right edge") "The right side of the picture tray.") strip-a (Entity "feature" "the left paper strip" #("left strip") "A paper strip for the left picture edge.") strip-b (Entity "feature" "the right paper strip" #("right strip") "A paper strip for the right picture edge.") note (Entity "feature" "the picture plan note" #("picture note" "note") "Ravi's note of the picture plan and Button's place.")}
 :fixtures [brush.id table rug rest box lid picture tray left right strip-a strip-b note] :open-holders {table "on" rug "on" rest "on" box "in" tray "on" left "on" right "on"} :holder-covers {box lid} :aliases {ravi.id #("ravi") mira.id #("mira") cat.id #("button" "cat")}
 :answers {"what happened to the picture box" box-answer "what did mira choose for the picture" plan-answer "where is button" (fn [w] (at-item w cat.id)) "where is mira's picture" (fn [w] (at-item w picture)) "where is the box lid" (fn [w] (at-item w lid)) "where is button's brush" (fn [w] (at-item w brush.id))} :village v))
(defclass ButtonBox [story-type]
 (defn before-travel [self room]
  (when (and (= room home.id) (not (in "invite" self.story))) (raise (RuleError "This is a family home. Ask Ravi before entering.")))
  (when (and (= room home.id) (in home.id self.visited)) (raise (RuleError "That visit ended when you left. Ask Ravi for a new invitation another day.")))
  (.before-travel (super) room))
 (defn description [self item]
  (cond
   (and (= item box) (= (.get self.positions lid) box)) "The lid is on the picture box."
   (and (= item lid) (= (.get self.positions lid) box)) "The lid covers Mira's picture in the box."
   (and (= item note) (in "box-end" self.story)) "Button left the box on its own; Mira packed her picture and Ravi put on the lid."
   (and (= item note) (in "tray-end" self.story)) "Button stayed in the box; Mira secured the picture on the open tray at home."
   True (.description (super) item))))
(setv story-type ButtonBox)
(setv walkthroughs {"box-end" #("ask ravi about button" "go to 21 copper way" "set the empty box with mira" "watch button with ravi" "ask mira about the picture plan" "ask ravi about the two plans" "wait for the box with mira" "watch the box with ravi" "place the picture in the box with mira" "finish the covered box with ravi") "tray-end" #("ask ravi about button" "go to 21 copper way" "set the empty box with mira" "watch button with ravi" "ask mira about the picture plan" "ask ravi about the two plans" "choose the open tray with mira" "hold the left edge with mira" "hold the right edge with ravi" "finish the open tray with mira")})
(setv optional-walkthroughs {"tray-end" #("ask ravi about button" "go to 21 copper way" "set the empty box with mira" "watch button with ravi" "ask mira about the picture plan" "ask ravi about the two plans" "ask ravi about the cat" "ask ravi about the brush" "ask mira about the picture" "ask ravi about the lid" "ask mira about the tray" "ask ravi about waiting" "ask mira about the strips" "ask ravi about the rest place" "ask ravi about the visit" "ask ravi about the note" "ask mira what the plans change" "ask mira about the picture edges" "choose the open tray with mira" "hold the left edge with mira" "hold the right edge with ravi" "finish the open tray with mira")})
(when (and (= __name__ "__main__") (in "--play" sys.argv)) (play-connected story-type))
