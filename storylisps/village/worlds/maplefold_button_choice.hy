"Ron and Tom decide how to close a coat today."
(import sys)
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item play-connected])
(setv village (Village) drawer (village.fact "maplefold-menswear-button-drawer") shop (village.fact "maplefold-menswear") tab (village.fact "maplefold-menswear-button-drawer-index-tab") street (village.one shop.id "street") tom (village.fact "tom-soto") ron (village.fact "ron-ford") mina (village.fact "mina-soto") coat "button-ron-coat" old "button-old-button" spare "button-red-spare" note "button-wait-note")
(assert (= (get shop.fields "access") "public"))
(assert (in tom.id (shop.targets "stewards")))
(assert (= (drawer.one "building") shop.id))
(assert (= (tab.one "kept-at") drawer.id))
(assert (tab.allowed? "shift" tom.id))
(assert (in ron.id (tom.targets "neighbor")))
(assert (in tom.id (mina.targets "housemate")))
(setv entry-room street.id anchor-facts #("maplefold-menswear-button-drawer" "maplefold-menswear" "maplefold-menswear-button-drawer-index-tab" "maple-drive" "tom-soto" "ron-ford" "mina-soto"))
(defn outcome [w] (cond (in "red-end" w.story) "Tom attached the red spare so Ron can close the coat today; Ron kept the old button separately." (in "wait-end" w.story) "Ron kept the coat and old button while Tom looks for a matching button; the coat is still open at that place." True "Ron has not chosen a button plan."))
(defn check-answer [w] (if (in "checked" w.story) "The red spare fits the buttonhole, but its color does not match the other coat buttons. The old button is loose and split at its holes." "Tom and Ron have not yet checked the spare button."))
(setv story-type
 (connected-story "The Red Button" street.id
  "Ron has brought a coat to Tom at the public Maplefold Menswear shop. One old button has come loose and is split at its holes. Tom finds a red spare in the Button Drawer; it fits the buttonhole but looks different from the others. Ron wants the coat to close and also likes the old buttons together. Tom can attach the red one today, or Ron can wait while Tom looks for a match."
  "Check the spare, hear what Ron values, and agree what Tom should do."
  {"red-end" #("red-button-now" "Tom attached the red spare today.") "wait-end" #("match-later" "Ron waited for a matching button.")}
  #((Beat "heard" "ask-coat" tom.id
      "Tom welcomes Ron and the group into the public shop. ‘The old button came loose from Ron's coat. I have a red spare in the Button Drawer, but we should check it and ask Ron before I sew anything.’ Mina offers a clear place for the coat while Ron considers."
      "Tom invited the group to check a loose button and a spare." :reveal #(#(tom.id drawer.id) #(ron.id drawer.id) #(mina.id drawer.id)) :pattern "ask ?thing about the coat")
    (Beat "heard-ron" "ask-button" ron.id
      "Ron shows the loose old button; it is split at its holes, so Tom cannot sew it back on as it is. ‘I like the set as it was, but I also want to close the coat today.’ Tom says he may use the shop's Button Drawer and can shift its index tab, but the tab is not a button to give away. Mina asks whether the red spare fits before Ron decides about its color."
      "Ron wants both a usable coat and matching buttons." :after #("heard") :reveal #(#(coat drawer.id) #(old ron.id) #(spare drawer.id)) :pattern "ask ?thing about the button")
    (Beat "checked" "test-spare" tom.id
      "Tom holds the red spare beside the empty buttonhole and passes it through without sewing. It fits. Ron places it beside the other buttons: the red is easy to see and does not match their color. Tom returns it to the drawer while Ron chooses. The old button remains loose in Ron's hand."
      "The red spare fits but looks different from the other buttons." :after #("heard-ron") :pattern "test the spare with ?thing")
    (Beat "ask-choice" "ask-choice" mina.id
      "Mina says a red button can close the coat today, but the visible set will differ. Waiting gives Tom time to look for a match, but leaves the coat open at that place for now. Ron says the old button matters to him and asks to keep it whichever plan he chooses. Tom agrees."
      "Ron can close the coat now or wait for a matching button." :after #("checked") :pattern "ask ?thing about the two plans")
    (Beat "detail-shop" "detail-shop" tom.id
      "Tom works at and manages the public menswear shop. He invited the group to the Button Drawer to check a spare. The drawer is for shop buttons, and its index tab stays there. Ron can make the choice for his own coat while Tom handles the sewing."
      "The group discussed shop." :after #("ask-choice") :pattern "ask ?thing about the shop")
    (Beat "detail-old" "detail-old" ron.id
      "Ron holds the loose old button. Tom points out that it split at the holes where thread would hold it, so he cannot simply sew it back on as it is. Ron still wants to keep it. Tom agrees to return it whether Ron chooses the red spare or waits for a match."
      "The group discussed old." :after #("ask-choice") :pattern "ask ?thing about the old button")
    (Beat "detail-coat" "detail-coat" ron.id
      "Ron wants to close the coat at the empty buttonhole today. He also likes how the other buttons look together. Mina asks which matters more for this trip. Ron says he needs to see the red spare against the coat before answering."
      "The group discussed coat." :after #("ask-choice") :pattern "ask ?thing how he uses the coat")
    (Beat "detail-drawer" "detail-drawer" tom.id
      "Tom points to the Button Drawer at the public shop. Its index tab belongs there and Tom may shift it for shop work, but it is not the spare button. He finds one red button to try. The group will not take other buttons or move the tab without him."
      "The group discussed drawer." :after #("ask-choice") :pattern "ask ?thing about the drawer")
    (Beat "detail-fit" "detail-fit" mina.id
      "Mina asks Tom to test the red spare through the empty hole without attaching it. It passes through. Tom says that establishes a fit for this hole, not a match in color or a promise about every coat. Ron can weigh both what works and what he sees."
      "The group discussed fit." :after #("ask-choice") :pattern "ask ?thing about the buttonhole")
    (Beat "detail-color" "detail-color" ron.id
      "Ron puts the red spare beside the other coat buttons. It is easy to see that it differs. He says a different color is not wrong, but it changes a set he likes. Mina says he can decide whether closing the coat today is worth that change to him."
      "The group discussed color." :after #("ask-choice") :pattern "ask ?thing about the color")
    (Beat "detail-today" "detail-today" ron.id
      "Ron would like to wear the coat closed on his way home. The red spare can make that possible at this buttonhole if Tom attaches it. Waiting for a match leaves the coat open there. Ron asks whether he can keep the old button in either case; Tom says yes."
      "The group discussed today." :after #("ask-choice") :pattern "ask ?thing about using the coat")
    (Beat "detail-wait" "detail-wait" tom.id
      "Tom can look for a button closer to the old set if Ron chooses to wait. He cannot promise to find one today. The red spare stays in the shop drawer, and Ron keeps his coat and old button. Mina will write the need on a separate note so it is not forgotten."
      "The group discussed wait." :after #("ask-choice") :pattern "ask ?thing about finding a match")
    (Beat "detail-sew" "detail-sew" tom.id
      "Tom says he will attach the red spare only if Ron chooses it. He can test a loose button through the hole without sewing, but a sewn button is an actual change to the coat. Ron can later ask about replacing it if a match is found; Tom will not make that later choice now."
      "The group discussed sew." :after #("ask-choice") :pattern "ask ?thing about sewing")
    (Beat "detail-keep" "detail-keep" ron.id
      "Ron likes the old button and wants it back even though its split holes mean it cannot be used for this sewing job. Tom agrees it belongs to Ron and will not put it into the shop drawer. Mina can record that the old button went back to Ron."
      "The group discussed keep." :after #("ask-choice") :pattern "ask ?thing about keeping the old button")
    (Beat "detail-choice" "detail-choice" mina.id
      "Mina says the red spare closes the coat today but changes the visible set. Waiting preserves the chance of a matching replacement, but leaves the buttonhole open and has no promised finish time. Ron says both matter and asks to decide after testing the fit."
      "The group discussed choice." :after #("ask-choice") :pattern "ask ?thing what each plan costs")
    (Beat "detail-tab" "detail-tab" tom.id
      "The index tab belongs to the shop and is kept at the Button Drawer. Tom may shift it to find stock, but it is not a button and will not leave with Ron. Ron points to the separate red spare and the loose old button so the three items are not confused."
      "The group discussed tab." :after #("ask-choice") :pattern "ask ?thing about the index tab")
    (Beat "detail-care" "detail-care" mina.id
      "Mina offers to hold the coat on a clear surface while Tom checks the hole. Ron agrees and keeps the old button in his own hand. Tom will ask before changing the coat. The group can compare the spare without moving the drawer tab or sewing too soon."
      "The group discussed care." :after #("ask-choice") :pattern "ask ?thing about handling the coat")
    (Beat "detail-check" "detail-check" ron.id
      "Ron says he wants to pass the red button through the hole after Tom attaches it, if he chooses that plan. Mina can watch that the old button goes back to him. If he waits, he wants the note to say the coat is still open at that place."
      "The group discussed check." :after #("ask-choice") :pattern "ask ?thing how he will check")
    (Beat "detail-later" "detail-later" tom.id
      "Tom says a red button could be replaced later if Ron asks and a match is found, but no match is promised. If Ron waits now, he can still choose the red spare later if it remains available. Both plans describe what happens today, not a future repair already done."
      "The group discussed later." :after #("ask-choice") :pattern "ask ?thing about changing it later")
    (Beat "red-choice" "choose-red" ron.id
      "Ron chooses the red spare. Tom takes the shop's red button with permission, sews it to Ron's coat, and keeps the loose old button separate for him. Mina asks Ron to try the button through the hole. He does; the coat closes there, and the different color remains visible."
      "Tom attached the red spare and Ron kept the old button." :after #("ask-choice") :group "button" :reveal #(#(spare coat)) :pattern "choose the red button with ?thing")
    (Beat "red-check" "check-red" mina.id
      "Mina watches Ron close and open the red button once more. It passes through the hole, and Ron says he can use the coat today. Tom puts a note on the counter that the old button went back to Ron, not into the shop drawer. The coat now has one visible red button among the others."
      "The red button closes the coat and the old one stays with Ron." :after #("red-choice") :reveal #(#(note drawer.id)) :pattern "check the red button with ?thing")
    (Beat "red-end" "finish-red" tom.id
      "Tom gives Ron the coat with the red button attached. Ron keeps his old button and accepts the different color in exchange for using the coat now. Mina says they can look for a match later if Ron wants; the new button is real work already done, not merely a plan."
      "Ron took the coat with the red button and kept the old one." :after #("red-check") :reveal #(#(coat ron.id) #(note tom.id)) :pattern "finish the red button plan with ?thing")
    (Beat "wait-choice" "choose-wait" ron.id
      "Ron chooses to wait for a matching button. Tom returns the red spare to its drawer without attaching it. Ron keeps the loose old button and leaves the coat on the counter for one more look. Mina writes a separate note naming the missing match."
      "Ron chose to wait for a match and left the coat out for a check." :after #("ask-choice") :group "button" :reveal #(#(spare drawer.id) #(note drawer.id)) :pattern "choose to wait for a match with ?thing")
    (Beat "wait-check" "check-wait" mina.id
      "Mina reads the note: ‘Ron kept his coat and old button; Tom will look for a match.’ Ron checks the coat: the buttonhole is still open and the red spare is not attached. He accepts that the coat will not close at this place yet. Tom keeps the shop's drawer tab in place."
      "The coat remains open and the note names the future search." :after #("wait-choice") :pattern "check the waiting plan with ?thing")
    (Beat "wait-end" "finish-wait" tom.id
      "Ron leaves with his coat and old button. Tom keeps the note and will look for a matching button; he does not promise when one will be found. The red spare remains available in the Button Drawer. Ron kept the appearance he prefers for now, at the cost of an open place on the coat."
      "Ron waits with the old button and the coat still open there." :after #("wait-check") :reveal #(#(coat ron.id) #(ron.id street.id) #(note tom.id)) :pattern "finish the matching button plan with ?thing"))
  :rooms [street.id shop.id drawer.id] :cast {tom.id street.id ron.id street.id mina.id street.id}
  :props {tab.id drawer.id coat None old None spare None note None}
  :local {coat (Entity "item" "Ron's coat" #("coat") "Ron's coat has one buttonhole without its loose old button.") old (Entity "item" "Ron's loose old button" #("old button") "Ron's old button, loose and split at its sewing holes.") spare (Entity "item" "the red spare button" #("red button" "spare") "A red spare button from the shop's Button Drawer.") note (Entity "item" "the button plan note" #("button note" "note") "A separate note of what Tom did or will look for.")}
  :fixtures [tab.id coat old spare note] :open-holders {coat "on"}
  :aliases {tom.id #("tom") ron.id #("ron") mina.id #("mina")}
  :answers {"what happened to ron's coat" outcome "what did the spare check show" check-answer "where is the coat" (fn [w] (at-item w coat)) "where is the old button" (fn [w] (at-item w old)) "where is the red button" (fn [w] (at-item w spare))} :village village))
(defclass ButtonChoice [story-type]
 (defn description [self item]
  (if (= item coat)
   (cond (in "red-choice" self.story) "Ron's coat has a red spare button attached; it closes the hole and differs in color from the other buttons." (in "wait-choice" self.story) "Ron's coat still has an open buttonhole while Tom looks for a match." True (.description (super) item))
   (.description (super) item))))
(setv story-type ButtonChoice)
(setv walkthroughs {"red-end" #("ask tom about the coat" "go to maplefold menswear" "go to button drawer" "ask ron about the button" "test the spare with tom" "ask mina about the two plans" "choose the red button with ron" "check the red button with mina" "finish the red button plan with tom") "wait-end" #("ask tom about the coat" "go to maplefold menswear" "go to button drawer" "ask ron about the button" "test the spare with tom" "ask mina about the two plans" "choose to wait for a match with ron" "check the waiting plan with mina" "finish the matching button plan with tom")})
(setv optional-walkthroughs {"wait-end" #("ask tom about the coat" "go to maplefold menswear" "go to button drawer" "ask ron about the button" "test the spare with tom" "ask mina about the two plans" "ask tom about the shop" "ask ron about the old button" "ask ron how he uses the coat" "ask tom about the drawer" "ask mina about the buttonhole" "ask ron about the color" "ask ron about using the coat" "ask tom about finding a match" "ask tom about sewing" "ask ron about keeping the old button" "ask mina what each plan costs" "ask tom about the index tab" "ask mina about handling the coat" "ask ron how he will check" "ask tom about changing it later" "choose to wait for a match with ron" "check the waiting plan with mina" "finish the matching button plan with tom")})
(when (and (= __name__ "__main__") (in "--play" sys.argv)) (play-connected story-type))
