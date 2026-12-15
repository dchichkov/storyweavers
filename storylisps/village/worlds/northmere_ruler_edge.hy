"Aled's Two Edges"
(import sys)
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story play-connected])
(setv village (Village) lane (village.fact "basin-edge") home (village.fact "northmere-27-basin-edge") aled (village.fact "aled-pond") luka (village.fact "luka-pond") irma (village.fact "irma-pond") ruler (village.fact "aled-pond-pocket-ruler") table "ruler-edge-table" long "ruler-long-strip" short "ruler-short-strip" card-one "ruler-long-card" card-two "ruler-short-card" start "ruler-start-edge" label "ruler-made-label")
(assert (= lane.id (home.one "street")))
(assert (= "family" (get home.fields "access")))
(assert (= aled.id (ruler.one "owner")))
(assert (= home.id (ruler.one "kept-at")))
(assert (ruler.allowed? "lend" aled.id))
(assert (= aled.id (luka.one "parent")))
(assert (= irma.id (luka.one "grandparent")))
(defn result-answer [w] (cond (in "finish-long" w.story) "Luka kept the long strip whole for Irma's drawing; the short strip remains for a small label." (in "finish-short" w.story) "Luka used the short strip for a label and kept the long strip whole for a later drawing." True "The group has not decided which strip to use now."))
(defn measure-answer [w] (cond (in "compare-strips" w.story) "With matching starting ends, the long strip reaches farther than the short strip." True "The strips have not been compared from the same starting point."))
(defn ruler-answer [w] "Aled owns the pocket ruler and lends it to Luka for this check; it goes back to Aled after the decision.")
(setv story-type (connected-story "Aled's Two Edges" lane.id
 "Outside their home on Basin Edge, Aled has lent Luka his pocket ruler. Luka and Irma have two paper strips and need to decide which one to use now. One task needs a long edge for a drawing; another needs only a small label."
 "Compare the two strips from the same start, then choose which task to do first."
 {"finish-long" #("finish-long" "The long strip is used whole for a drawing.") "finish-short" #("finish-short" "The short strip becomes a label; the long one waits.")}
 #(
 (Beat "ask-aled" "ask-aled" aled.id
 "Aled brings his pocket ruler outside and offers it to Luka. ‘These two strips look close when their ends are at different places,’ he says. ‘Put the starts together before deciding which reaches farther.’ Irma wants a long straight edge for a drawing; Luka also wants to make a small label. They can use either task first, but cutting the long strip for the small label would leave less length for the drawing."
 "Aled lends his ruler and asks Luka to bring the starting ends together." :pattern "ask ?thing about the ruler" :reveal #(#(ruler.id luka.id)))
 (Beat "ask-luka" "ask-luka" luka.id
 "Luka places the paper strips on the outside table. Their near ends do not line up, and the short strip is pushed farther forward. ‘This one looks longer from here,’ he says, pointing to it. Irma asks him to compare the paper itself rather than the place it happens to lie. Luka agrees to use Aled's ruler as a straight starting line and keep both strips flat."
 "The strips begin at different positions, making their far ends misleading." :pattern "ask ?thing about the strips" :after #("ask-aled"))
 (Beat "compare-strips" "compare-strips" luka.id
 "Luka lays Aled's ruler across the table and brings one end of each strip to its straight edge. Now the long strip reaches beyond the short one. Irma checks the two starting ends with a finger before reading the far ends. ‘It is the same paper we had before,’ Luka says. ‘Moving the start changed what we could compare.’ He leaves both strips on the table so you can inspect the result."
 "With aligned starts, the long strip reaches farther than the short one." :pattern "compare the strips with ?thing" :after #("ask-luka") :reveal #(#(long start) #(short start)))
 (Beat "ask-irma" "ask-irma" irma.id
 "Irma lays a drawing beside the strips. Its edge needs the longer piece to reach from end to end; the short one stops before the far end. Luka's label needs much less paper, and either strip could supply it. ‘The longer piece is useful as it is,’ Irma says. ‘We should decide what we need first before changing either piece.’ Luka agrees that the short strip can make the label without taking length from the long one."
 "The drawing needs the whole long strip; the label can use the short one." :pattern "ask ?thing about the drawing" :after #("compare-strips"))
 (Beat "choose-long" "choose-long" luka.id
 "You suggest helping with Irma's drawing first. Luka gives Irma the long strip whole and sets the short one aside for a label later. Irma checks that the long edge reaches across her drawing before using it as a guide. Aled asks for his ruler back after the comparison; Luka places it in his hand. The group has kept both pieces whole and made the drawing the first task."
 "Irma receives the long strip whole; the short one waits for a label." :pattern "choose the drawing with ?thing" :after #("ask-irma") :group "choice" :reveal #(#(long irma.id) #(ruler.id aled.id)))
 (Beat "choose-short" "choose-short" luka.id
 "You suggest making Luka's label first. He selects the short strip and leaves the long one whole for Irma's drawing later. Irma checks the long strip will remain flat and tells him where she will keep it. Aled asks for his ruler back after the comparison; Luka places it in his hand. The short piece is enough for the label, so the longer one does not need to be cut."
 "Luka takes the short strip for his label; Irma keeps the long one whole." :pattern "choose the label with ?thing" :after #("ask-irma") :group "choice" :reveal #(#(short luka.id) #(long irma.id) #(ruler.id aled.id)))
 (Beat "finish-long" "finish-long" irma.id
 "Irma uses the long strip as a guide for the drawing and leaves it whole. Luka sets a card on the table saying the short strip is waiting for his label. Aled has his ruler back. ‘We did not need a number to see which was longer,’ Irma says. ‘We needed the starts in the same place.’ Luka points to the far end that showed the difference."
 "Irma used the whole long strip; the short strip waits for Luka's label." :pattern "finish the drawing with ?thing" :after #("choose-long") :group "ending" :reveal #(#(card-one table)))
 (Beat "finish-short" "finish-short" luka.id
 "Luka writes a label on the short strip. Irma keeps the long strip flat for the drawing, and Aled has his ruler back. Luka sets a card on the table to show the label is made and the long edge still waits. ‘The short piece was enough for this,’ he says. Irma agrees that comparing first let them keep a useful length for the later task."
 "Luka made the label from the short strip; the long one waits for the drawing." :pattern "finish the label with ?thing" :after #("choose-short") :group "ending" :reveal #(#(short label) #(label luka.id) #(card-two table)))
 (Beat "ask-access" "ask-access" aled.id
 "You ask whether you should fetch another ruler from the house. Aled says the house is for family; he has already brought his ruler outside and has lent it to Luka. The three can work at the table without anyone entering. Luka agrees to return the ruler after the check. Irma says the loan makes the measuring possible without changing who owns the tool."
 "Aled lent his ruler outside while keeping the family home private." :pattern "ask ?thing about the house" :after #("ask-aled"))
 (Beat "ask-start" "ask-start" irma.id
 "Irma places her finger at the near end of each strip. One begins farther forward than the other. ‘If we look only at the far ends now, we are comparing paper and the distance it was moved,’ she says. Luka uses the ruler as a common starting line. Irma agrees to check that both ends touch the same edge before judging which piece reaches farther."
 "Different starting positions can make the far ends misleading." :pattern "ask ?thing about the start" :after #("ask-luka"))
 (Beat "ask-number" "ask-number" luka.id
 "Luka asks if he needs to read a number on the ruler. Aled says not for this comparison: the straight edge gives both strips the same start, and the far ends can be compared directly. If someone needs an exact length later, they can measure it separately. Luka repeats the limit and says he will not write down a number they have not checked."
 "The aligned ends show which is longer without claiming an exact length." :pattern "ask ?thing about the number" :after #("compare-strips"))
 (Beat "ask-paper" "ask-paper" luka.id
 "Luka lifts the two strips separately and puts them back without folding either. He says the ends are easy to mistake when one strip is pushed forward. Irma asks him not to trim either one yet. ‘We can choose after we know what each one can do,’ she says. Aled offers the ruler as a straight edge rather than asking Luka to guess from where he is sitting."
 "Luka keeps both strips whole while the group prepares to compare them." :pattern "ask ?thing about the paper" :after #("ask-luka"))
 (Beat "ask-edge" "ask-edge" aled.id
 "Aled shows how to rest one end of each strip against the same side of the ruler. He does not place one strip on top of the other, so both far ends remain visible. Luka tries the placement while Irma watches the starting ends. Aled says the ruler is a guide for the start here; nobody needs to mark the paper or change the strips to make this check."
 "The ruler gives both pieces the same starting edge without marking them." :pattern "ask ?thing about the straight edge" :after #("ask-luka"))
 (Beat "ask-far" "ask-far" irma.id
 "Irma points at the far end of the short strip, then follows the long strip farther along the table. Luka checks the near ends once more before agreeing. ‘If one near end had moved, we would need to put it back first,’ he says. Irma agrees. They leave the strips at the shared start while they discuss what each task needs."
 "The long strip reaches beyond the short one when both start together." :pattern "ask ?thing about the far ends" :after #("compare-strips"))
 (Beat "ask-drawing" "ask-drawing" irma.id
 "Irma explains that she wants to draw a straight line across the page. The long strip can serve as a guide from one end to the other without a join. She does not need to cut it, and she can give it back after drawing. Luka asks if the ruler itself could do the job. Aled says it is useful for the starting check but does not reach across this page."
 "Irma can use the long strip whole as a guide across the page." :pattern "ask ?thing about the long edge" :after #("ask-irma"))
 (Beat "ask-first" "ask-first" luka.id
 "Luka considers doing the label first. He can write it on the short strip and leave the long one flat with Irma. If the drawing comes first instead, he can keep the short piece for later. ‘Either way we can do both,’ he says. Irma agrees; the choice is which task they do now, and the pieces should end up in places everyone can name."
 "Both tasks remain possible; the choice sets which one happens now." :pattern "ask ?thing about doing a task first" :after #("ask-irma"))
 (Beat "ask-cut" "ask-cut" irma.id
 "You ask what would happen if Luka cut the long strip for his small label. Irma says the remaining part might no longer reach across her drawing. They have not cut it and do not need to test that by cutting it. Luka points to the short strip, which already fits the label. Aled says preserving a useful length is a reason to compare before choosing, not a rule that the long strip may never be changed."
 "Cutting the long strip could leave too little for the drawing; the short strip fits the label." :pattern "ask ?thing about cutting" :after #("ask-irma"))
 (Beat "ask-return" "ask-return" aled.id
 "Aled asks Luka to return the ruler when the comparison is finished. Luka says he will put it directly in Aled's hand, rather than leave it on the public table. Irma asks whether they still need it to remember which strip was longer. Luka points to the two pieces at the common start. ‘We can see the result now and keep the right strip for each task,’ he says."
 "Luka will return the borrowed ruler directly to Aled after comparing." :pattern "ask ?thing about returning the ruler" :after #("compare-strips"))
 (Beat "ask-note" "ask-note" irma.id
 "Irma suggests leaving a short card on the table after the choice. If the drawing comes first, the card can say the short strip still waits for a label. If the label comes first, it can say the long strip is saved for the drawing. Luka says a person arriving later should not have to guess which task remains. Aled agrees to read the card before putting the ruler away."
 "The result card will name the task still waiting." :pattern "ask ?thing about the result card" :after #("ask-irma"))
 (Beat "ask-label" "ask-label" luka.id
 "Luka lays a small example label across the short strip. It fits with paper to spare. He asks Irma whether she needs the short piece for the drawing. She says the drawing needs a longer edge and she can keep the long strip intact. Luka says he can make the label later if the drawing comes first; both tasks can still be done."
 "The example label fits on the short strip, leaving the long strip for the drawing." :pattern "ask ?thing about the label" :after #("ask-irma")))
 :rooms [lane.id] :cast {aled.id lane.id luka.id lane.id irma.id lane.id} :props {ruler.id aled.id table lane.id long table short table card-one None card-two None start table label None}
 :local {start (Entity "feature" "starting edge" #("starting edge") "The shared starting line beside the ruler.") label (Entity "item" "made label" #("label") "Luka wrote the label on the short piece.") table (Entity "feature" "outside table" #("table") "A table for comparing the strips.") long (Entity "item" "long paper strip" #("long strip") "The longer strip can reach across Irma's drawing.") short (Entity "item" "short paper strip" #("short strip") "The shorter strip is enough for Luka's label.") card-one (Entity "item" "drawing plan card" #("card") "The drawing came first; the short strip waits for a label.") card-two (Entity "item" "label plan card" #("card") "The label is made; the long strip waits for the drawing.")}
 :fixtures [table start long short card-one card-two label] :open-holders {table "on" start "on" label "on"} :aliases {aled.id #("aled") luka.id #("luka") irma.id #("irma") ruler.id #("ruler")}
 :answers {"result" result-answer "measure" measure-answer "ruler" ruler-answer} :village village))
(setv entry-room lane.id anchor-facts #("basin-edge" "northmere-27-basin-edge" "aled-pond" "luka-pond" "irma-pond" "aled-pond-pocket-ruler") walkthroughs {"finish-long" #("ask aled about the ruler" "ask luka about the strips" "compare the strips with luka" "ask irma about the drawing" "choose the drawing with luka" "finish the drawing with irma") "finish-short" #("ask aled about the ruler" "ask luka about the strips" "compare the strips with luka" "ask irma about the drawing" "choose the label with luka" "finish the label with luka")})
(setv optional-walkthroughs {"finish-short" #("ask aled about the ruler" "ask aled about the house" "ask luka about the strips" "ask irma about the start" "ask luka about the paper" "ask aled about the straight edge" "compare the strips with luka" "ask luka about the number" "ask irma about the far ends" "ask aled about returning the ruler" "ask irma about the drawing" "ask luka about the label" "ask irma about the long edge" "ask luka about doing a task first" "ask irma about cutting" "ask irma about the result card" "choose the label with luka" "finish the label with luka")})
(when (and (= __name__ "__main__") (in "--play" sys.argv)) (play-connected story-type))
