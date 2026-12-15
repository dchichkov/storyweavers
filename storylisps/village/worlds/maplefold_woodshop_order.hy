"The Work Before the Door Opens"
(import sys)
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story play-connected])
(setv village (Village) shop (village.fact "acorn-woodshop") mina (village.one shop.id "stewards") lise (village.one shop.id "workers") red (village.one shop.id "street") rack (village.fact "acorn-woodshop-short-offcuts-rack") peg (village.fact "acorn-woodshop-short-offcuts-rack-rack-peg") board "woodshop-sample-board" card "woodshop-order-card")
(assert (= "staff" (get shop.fields "access")))
(assert (shop.allowed? "manage" mina.id))
(assert (= shop.id (lise.one "works-at")))
(assert (= shop.id (rack.one "building")))
(assert (= rack.id (get (village.initial-placement peg.id) 0)))
(defn result-answer [w]
 (cond (= w.prepared-surface "edge") "Mina prepared the smooth edge first. Lise has the order card."
       (= w.prepared-surface "end") "Mina prepared the flat end first. Lise has the order card."
       True "The group has not finished the work order."))
(defn access-answer [w] "Acorn Woodshop is for staff; Mina brings the sample outside and does the work inside.")
(defn test-answer [w] (if (in "test-end" w.story) "The edge helps a card lean; the end lets the piece stand, but one setup cannot do both first." "The group has not compared the edge and end."))
(setv story-type
 (connected-story "The Work Before the Door Opens" red.id
 "Outside Acorn Woodshop, Mina and Lise are planning a short lesson. The staff shop has time for one job before the lesson begins: Mina can prepare a smooth edge or a flat end on a sample. Lise wants visitors to test both uses before choosing which job comes first."
 "Try the sample outside and agree which work Mina will do first."
 {"finish-edge" #("finish-edge" "Mina prepares the edge first and Lise keeps the order.") "finish-end" #("finish-end" "Mina prepares the end first and Lise keeps the order.")}
 #((Beat "ask-mina" "ask-mina" mina.id
    "Mina opens the staff woodshop door only far enough to bring out a loose sample. ‘The shop is for staff,’ she says. ‘I can show you this outside, then take the agreed job in myself. There is time for one setup before Lise starts her lesson.’ She leaves the rack and its peg inside. Lise asks to see both possible uses before Mina begins."
    "Mina brought a sample outside and retained the staff-only shop and rack." :pattern "ask ?thing about the shop")
   (Beat "ask-lise" "ask-lise" lise.id
    "Lise sets a card beside the sample. ‘A smooth edge would be pleasant for someone to hold while leaning this card against it. A flat end would let the piece stand so the end can be seen,’ she says. The same sample cannot be in both work positions at once, and Mina only has time for one setup before the lesson. Lise wants the group to choose the first job, not promise that the other is finished."
    "Lise described two uses and the limit of one setup before the lesson." :pattern "ask ?thing about the lesson" :after #("ask-mina") :reveal #(#(board red.id) #(card red.id)))
   (Beat "test-edge" "test-edge" lise.id
    "Lise holds the sample on its side and leans the card against its long edge. You can read the card when it faces you. She keeps her hand away from the edge that Mina would smooth and says the test shows the position, not a finished surface. Mina points to the edge she could prepare first. The card has not been fixed to the wood."
    "The sample's long edge supported a leaning card in a trial." :pattern "test the edge with ?thing" :after #("ask-lise"))
   (Beat "test-end" "test-end" mina.id
    "Mina stands the sample on its end while Lise holds a hand nearby. It rocks on the uneven end, so Mina steadies it before it falls. ‘A flat end could let it stand for the lesson,’ she says, ‘but I would set the work up differently for the long edge.’ She lays it down again. Neither test changes the sample or does the work."
    "The sample moved on its end; Mina described a different setup for flattening it." :pattern "test the end with ?thing" :after #("test-edge"))
   (Beat "ask-group" "ask-group" lise.id
    "Lise describes the people coming to the lesson. Some will look at the end of the sample; others will try a card against the side. She first thinks the standing sample should come first, because everyone can see it. Mina asks whether a standing piece would also give the card a smooth edge. Lise checks and says no. The first choice changes which part of the lesson can use the prepared sample."
    "Lise prefers a standing sample, while Mina points out that its edge would remain unfinished." :pattern "ask ?thing about the people coming" :after #("test-end"))
   (Beat "try-side" "try-side" lise.id
    "You ask Lise to hold the practice card at the side again. She leans it while Mina keeps the wood from moving. From a chair, the card can be read; when Lise puts it flat on the table, the words face upward instead. Lise says the leaning card would give the group a useful way to compare views. Mina reminds her that only the chosen edge will be prepared before the lesson."
    "Lise compared a leaning card with a flat one from a chair." :pattern "try the card from the chair with ?thing" :after #("ask-group"))
   (Beat "try-standing" "try-standing" mina.id
    "Mina stands the piece on its end again, keeping a hand ready. Lise sits in the same chair and can see the end facing her when Mina tips the piece toward the light. When the piece is upright, the top end is above her eye and she sees the side instead. ‘Standing is useful, but it doesn't make both ends easy to see,’ Lise says. Mina lays it down before it can fall."
    "The standing position showed the side from the chair but did not show both ends." :pattern "try the standing view with ?thing" :after #("try-side"))
   (Beat "agree-order" "agree-order" lise.id
    "Lise changes her first answer. Standing the sample would help one part of the lesson, but the card trial showed another reason to prepare the edge. Mina agrees that either could be useful and asks the visitor to choose which the group will need first. Lise takes the order card, ready to write the choice clearly before Mina goes inside."
    "Lise and Mina agree that either job can support a different part of the lesson." :pattern "compare the lesson needs with ?thing" :after #("try-standing"))
   (Beat "ask-door" "ask-door" mina.id
    "You ask whether visitors can watch the work from the doorway. Mina says the woodshop is for staff, and the door needs to stay clear while she sets up. She can describe the job outside before taking the sample in and show the result when she returns. Lise moves the chair away from the doorway. The lesson can compare the before and after without standing in Mina's way."
    "Mina keeps the staff doorway clear and will show the result outside." :pattern "ask ?thing about the doorway" :after #("ask-mina"))
   (Beat "ask-peg" "ask-peg" mina.id
    "Mina explains that the rack peg has a place in the staff shop. She may shift it while managing the rack and will put it back; she has not offered it for the lesson. Lise points to the loose sample outside and asks if that is the only piece being discussed. Mina agrees. Choosing a surface to prepare does not give anyone permission to take other stock."
    "Mina distinguished the rack peg and other stock from the offered sample." :pattern "ask ?thing about the peg" :after #("ask-rack"))
   (Beat "ask-card" "ask-card" lise.id
    "Lise turns the card over. One side can be used in the leaning trial; the other has room to write the work order. You ask whether the writing will hide the lesson side. She checks that a few words fit on the back and agrees to keep the front clear. The card can serve both uses without pretending it is the sample itself."
    "Lise reserved one side of the card for the trial and the other for the order." :pattern "ask ?thing about the card" :after #("ask-lise"))
   (Beat "ask-surface" "ask-surface" mina.id
    "Mina points along the edge, then at the end. The edge runs along the side of the sample; the end is the small face at its tip. Lise repeats those names while pointing to each place. Mina says a short work order should use the name and the position, so she will not mistake the long side for the end when she carries the piece inside."
    "Mina and Lise named the long edge and the end before writing the order." :pattern "ask ?thing about the two surfaces" :after #("test-end"))
   (Beat "ask-position" "ask-position" lise.id
    "Lise repeats the card trial with the sample in a different position. With the card on the table it does not need support; with the card leaning against the side the words face the chair. Mina notes that smoothing the edge makes a surface smooth to hold, but it will not itself fasten the card. The group can describe the trial without claiming the wood is a complete stand."
    "Lise distinguished a leaning card from a card fixed to a stand." :pattern "ask ?thing about the card position" :after #("try-side"))
   (Beat "ask-end" "ask-end" mina.id
    "You ask whether a flat end will keep the sample standing wherever it is put. Mina sets it on the table and points out that the table itself is level. An uneven place could still make it tip. She will check the end on this table after the work; Lise should not promise that the sample will stand on every surface."
    "Mina limited the standing test to the table used in the lesson." :pattern "ask ?thing about standing anywhere" :after #("try-standing"))
   (Beat "ask-later" "ask-later" lise.id
    "Lise asks what to tell the group about the surface not chosen. Mina suggests saying it remains for a later job, with no time promised. Lise writes a space on the card for that note and checks with Mina that the words are clear. Both surfaces can be discussed today, but only one will be prepared in time for the lesson."
    "Lise will describe the unchosen surface as a possible later job." :pattern "ask ?thing about the later job" :after #("agree-order"))
   (Beat "ask-order" "ask-order" mina.id
    "Mina asks Lise to read back a practice order: first the name of the surface, then the fact that the other surface is still to do. Lise tries ‘edge first, end later’ and then ‘end first, edge later.’ Mina understands both. They leave the real card blank until you choose, so a practice order cannot be mistaken for the instruction."
    "Mina and Lise practiced reading both possible orders without choosing one." :pattern "ask ?thing about the order" :after #("agree-order"))
   (Beat "ask-return" "ask-return" lise.id
    "You ask how the group will know Mina has returned. Lise says she will wait outside with the card and leave the door clear. Mina will bring the sample out to her, and together they will check the selected surface before the lesson. If the result needs more work, Lise will say so instead of describing the untested surface as ready."
    "Lise will wait outside and check the selected surface with Mina." :pattern "ask ?thing about the return" :after #("agree-order"))
   (Beat "ask-owner" "ask-owner" mina.id
    "Mina says the sample is offered for this lesson; it is not an offer of every piece in the shop. Lise may use the sample for the agreed demonstration and return it to Mina afterward. A visitor who wants a separate piece should ask first. Mina keeps responsibility for the shop and for the work done inside."
    "Mina offered the sample for this lesson while retaining responsibility for shop stock." :pattern "ask ?thing who keeps the sample" :after #("agree-order"))
   (Beat "ask-chair" "ask-chair" lise.id
    "Lise moves the chair a little to one side and looks at the card again. The leaning words remain visible, but the angle is different. She asks Mina not to promise that a single position will suit everyone who comes. At the lesson they can invite each person to choose a place to look, while keeping the shop doorway clear."
    "Lise tried a second chair position and kept the doorway clear." :pattern "ask ?thing about another chair position" :after #("agree-order"))
   (Beat "ask-read" "ask-read" lise.id
    "Lise reads the two possible order lines back to Mina. ‘Edge first, with the end still to do; or end first, with the edge still to do.’ Mina agrees that each line names what is done and what is not. The card will go with Lise for the lesson after Mina returns, so the group can see the same words that guided the work."
    "Lise will keep an order naming the chosen and unchosen surfaces." :pattern "ask ?thing to read the choices" :after #("ask-time"))
   (Beat "ask-time" "ask-time" mina.id
    "Mina explains the limit. She can prepare one surface before the lesson, put away the tools, and bring the sample outside. There may be time for the other job later, but she cannot promise that until she sees the rest of the day's work. Lise agrees to tell visitors what was actually prepared rather than calling the whole sample finished."
    "Mina can prepare one surface now and will not promise the other job today." :pattern "ask ?thing about the time" :after #("agree-order"))
   (Beat "choose-edge" "choose-edge" mina.id
    "You ask Mina to prepare the long edge first. Lise writes ‘edge first’ on the order card and shows it to Mina. Mina repeats the words, takes the sample into the staff shop, and closes the door. The end remains an unfinished later job; the group does not enter or use the rack."
    "Mina took the sample inside to prepare its long edge first." :pattern "choose the edge with ?thing" :after #("ask-time") :group "plan" :reveal #(#(board shop.id)))
   (Beat "finish-edge" "finish-edge" lise.id
    "Mina returns outside with the prepared edge. Lise checks the smooth surface with Mina and leans the card against it again. The end is still uneven, so she lays the sample on its side rather than claiming it can stand. She keeps the order card for the lesson and names the work that was actually done."
    "Lise kept the order card; Mina prepared the long edge and left the end for later." :pattern "finish the edge plan with ?thing" :after #("choose-edge") :group "ending" :reveal #(#(board red.id) #(card lise.id)))
   (Beat "choose-end" "choose-end" mina.id
    "You ask Mina to prepare the end first. Lise writes ‘end first’ on the order card and shows it to Mina. Mina repeats the words, takes the sample into the staff shop, and closes the door. The long edge remains an unfinished later job; the group does not enter or use the rack."
    "Mina took the sample inside to prepare its end first." :pattern "choose the end with ?thing" :after #("ask-time") :group "plan" :reveal #(#(board shop.id)))
   (Beat "finish-end" "finish-end" lise.id
    "Mina returns outside with the prepared end. Lise stands the sample while Mina keeps a hand nearby; it stays up on the flat end. The long edge has not been smoothed, so Lise does not ask a visitor to hold it there. She keeps the order card and names the work that was actually done."
    "Lise kept the order card; Mina prepared the end and left the edge for later." :pattern "finish the end plan with ?thing" :after #("choose-end") :group "ending" :reveal #(#(board red.id) #(card lise.id)))
   (Beat "ask-rack" "ask-rack" mina.id
    "You ask whether the rack can be used to hold the sample during the lesson. Mina says the Short Offcuts Rack and its peg are inside the staff shop. She manages the shop and may shift the peg, but the offer to show this loose sample outside does not give a visitor access to the rack. Lise agrees to keep the public lesson outside the door."
    "Mina kept the staff rack and peg inside and offered a loose sample outside." :pattern "ask ?thing about the rack" :after #("ask-mina")))
 :rooms [red.id shop.id rack.id] :cast {mina.id red.id lise.id red.id}
 :props {peg.id None board None card None}
 :local {board (Entity "feature" "the wood sample" #("sample") "A loose piece with a long edge and an uneven end.") card (Entity "feature" "the lesson card" #("card") "A card that can lean against the sample or record the work order.")}
 :fixtures [peg.id board card] :closed [shop.id rack.id] :aliases {mina.id #("mina") lise.id #("lise")}
 :answers {"what work was chosen" result-answer "who can use the woodshop" access-answer "what did the tests show" test-answer} :village village))
(defclass WoodshopOrder [story-type]
 (setv prepared-surface None)
 (defn play-beat [self beat]
  (.play-beat (super) beat)
  (setv surface (.get {"finish-edge" "edge" "finish-end" "end"} beat.id))
  (when surface (setv self.prepared-surface surface)))
 (defn description [self item]
  (cond (and (= item board) (= self.prepared-surface "edge")) "The wood sample lies on its smooth long edge."
        (and (= item board) (= self.prepared-surface "end")) "The wood sample stands on its flat end."
        True (.description (super) item))))
(setv story-type WoodshopOrder)
(setv entry-room red.id anchor-facts #("acorn-woodshop" "acorn-woodshop-short-offcuts-rack" "acorn-woodshop-short-offcuts-rack-rack-peg" "mina-soto" "lise-clay" "red-sill")
 walkthroughs {"finish-edge" #("ask mina about the shop" "ask lise about the lesson" "test the edge with lise" "test the end with mina" "ask lise about the people coming" "try the card from the chair with lise" "try the standing view with mina" "compare the lesson needs with lise" "ask mina about the time" "choose the edge with mina" "finish the edge plan with lise") "finish-end" #("ask mina about the shop" "ask lise about the lesson" "test the edge with lise" "test the end with mina" "ask lise about the people coming" "try the card from the chair with lise" "try the standing view with mina" "compare the lesson needs with lise" "ask mina about the time" "choose the end with mina" "finish the end plan with lise")})
(setv optional-walkthroughs {"finish-edge" #("ask mina about the shop" "ask mina about the rack" "ask mina about the peg" "ask mina about the doorway" "ask lise about the lesson" "ask lise about the card" "test the edge with lise" "test the end with mina" "ask mina about the two surfaces" "ask lise about the people coming" "try the card from the chair with lise" "ask lise about the card position" "try the standing view with mina" "ask mina about standing anywhere" "compare the lesson needs with lise" "ask lise about the later job" "ask mina about the order" "ask lise about the return" "ask mina who keeps the sample" "ask lise about another chair position" "ask mina about the time" "ask lise to read the choices" "choose the edge with mina" "finish the edge plan with lise")})
(when (and (= __name__ "__main__") (in "--play" sys.argv)) (play-connected story-type))
