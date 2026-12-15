"The String That Stays Put"
(import sys)
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story play-connected])
(setv v (Village) bench (v.fact "kite-field-pavilion-string-bench") pavilion (v.one bench.id "building") rise (v.one bench.id "street") danny (v.one pavilion.id "stewards") oona (v.fact "oona-bell") lee (v.fact "lee-bell") brush (v.fact "kite-field-pavilion-string-bench-bench-brush") coil "bench-practice-coil" keeper "bench-string-keeper" spare "danny-spare-string-keeper" loose "bench-loose-end" card "bench-keeper-card" surface "bench-cleared-place")
(assert (= "public" (get bench.fields "access")))
(assert (pavilion.allowed? "manage" danny.id))
(assert (brush.allowed? "shift" danny.id))
(assert (= bench.id (get (v.initial-placement brush.id) 0)))
(assert (in oona.id (danny.targets "child")))
(assert (in lee.id (oona.targets "sibling")))
(defn end-answer [w] (cond (in "finish-keeper" w.story) "The practice string is coiled with the keeper around it on the bench. The free end is held under the keeper." (in "finish-open" w.story) "The practice string is coiled without the keeper on the bench. Lee keeps the free end in sight under the card." True "The children have not chosen how to leave the practice string."))
(defn test-answer [w] (if (in "test-fit" w.story) "The keeper held the practice coil during a gentle lift, and Danny removed it without cutting or tying the string." "They have not yet tested the keeper around the practice coil."))
(defn gift-answer [w] (if (in "give-spare" w.story) "Danny gave the visitor a separate spare keeper after testing the practice keeper. It needs its own fit check with another coil." "Danny has not given the visitor the separate spare keeper."))
(setv story-type (connected-story "The String That Stays Put" rise.id
 "At the public String Bench Danny, Oona and Lee have a length of practice kite string to put away. Lee wants its end easy to find; Oona wants the coil to stay together if it is lifted. Danny has a removable keeper that may do both. They can test it without changing the string, then decide whether to use it or leave the end visible under a card."
 "Go to the bench, prepare the string and compare two ways to leave it."
 {"finish-keeper" #("finish-keeper" "The removable keeper holds the practice coil on the bench.") "finish-open" #("finish-open" "The coil stays open with its end visible under a card.")}
 #((Beat "ask-danny" "ask-danny" danny.id
   "Danny, the pavilion steward, invites the visitor to the public String Bench. ‘This is a practice length, not a kite in the air. Lee and Oona want different things from putting it away, and I have a small keeper to try. We can make the bench clear before bringing the string out.’ The pavilion's bench brush stays here with Danny."
   "Danny invited everyone to prepare the public String Bench." :pattern "ask ?thing about the string")
  (Beat "ask-oona" "ask-oona" oona.id
   "Oona says a loose coil can spread when she lifts it. She wants to take the string to the other end of the bench without the loops dragging across the floor. She does not want a knot that has to be cut later. Danny says a test on the bench can show what their own coil does."
   "Oona wants the practice coil to stay together when lifted." :pattern "ask ?thing about the coil" :after #("ask-danny"))
  (Beat "ask-lee" "ask-lee" lee.id
   "Lee says the end can hide among the loops when a string is put away. ‘I want the next person to see where to start,’ he says. He is willing to try the keeper if he can still find and free the end. He also has a card to mark the end if the group leaves the coil open."
   "Lee wants the free end easy to find and release." :pattern "ask ?thing about the end" :after #("ask-oona"))
  (Beat "sweep-bench" "sweep-bench" danny.id
   "At the public String Bench Danny uses the pavilion brush to sweep a small clear place. He returns the brush to the bench instead of offering it to the visitor. Oona puts the practice length, keeper and card on the clear place. The line is on the bench, not attached to a kite or stretched across the public way."
   "Danny cleared the bench and returned its brush before setting out the practice materials." :pattern "sweep the bench with ?thing" :after #("ask-lee") :reveal #(#(surface bench.id) #(brush.id bench.id) #(coil surface) #(loose surface) #(keeper surface) #(card surface)))
  (Beat "lay-string" "lay-string" oona.id
   "Oona lays the practice string on the clear place and gathers it into a loose coil. Lee points to the free end before the last loop goes down. The coil and end are separate visible parts of this practice setup; the group can lift the coil gently without pulling a kite or anyone else's line."
   "Oona coiled the practice length while Lee pointed out its free end." :pattern "coil the practice string with ?thing" :after #("sweep-bench"))
  (Beat "inspect-keeper" "inspect-keeper" danny.id
   "Danny shows a short soft band with a fastening that opens and closes. It can go around a coil and lift off again. ‘It is a keeper, not a knot in the kite string,’ he says. Lee checks that the band has no sharp edge against the line. The spare Danny owns is separate from this practice keeper."
   "Danny showed a removable band for a practice coil." :pattern "inspect the keeper with ?thing" :after #("lay-string"))
  (Beat "fit-keeper" "fit-keeper" oona.id
   "Oona wraps the keeper around the middle of the coil. She leaves the free end just under the band so Lee can see its tip. Danny closes the fastening without tightening it into the string. The coil is held on the bench; the next check is whether it stays together and releases again."
   "Oona placed the keeper around the practice coil with the end visible." :pattern "fit the keeper with ?thing" :after #("inspect-keeper") :reveal #(#(keeper coil) #(loose keeper)))
  (Beat "test-fit" "test-fit" lee.id
   "Lee points to the tip under the band, then Oona gently lifts the coil just above the bench. The loops stay together for this small lift. Danny opens the keeper; Lee pulls the end free and the band comes off without cutting or tying the practice string. They set the coil and keeper separately on the clear place again. This is a test of this coil and this keeper, not a claim about every line."
   "The coil stayed together for one lift and the keeper came off without changing the string." :pattern "test the keeper with ?thing" :after #("fit-keeper") :reveal #(#(keeper surface) #(loose surface)))
  (Beat "compare-ways" "compare-ways" danny.id
   "Danny compares the two plans after the test. They may fasten the keeper around this coil and leave its tip visible, so the coil can be lifted together. Or they may leave the keeper off and place Lee's card over just the end, making the end easy to find but leaving the loops loose. Neither choice requires a permanent knot."
   "Danny compared the tested keeper with the card marking an open coil." :pattern "compare the ways with ?thing" :after #("test-fit"))
  (Beat "choose-keeper" "choose-keeper" oona.id
   "Oona chooses the keeper. She gathers the coil as before, places the tip under the band where Lee can see it, and closes the fastening around the middle. Lee checks that the free end is visible. The coil remains on the clear place rather than being taken away. The card and the spare stay separate."
   "Oona fitted again the keeper and left the tip visible on the bench." :pattern "choose the keeper with ?thing" :after #("compare-ways") :group "choice" :reveal #(#(keeper coil) #(loose keeper)))
  (Beat "check-kept" "check-kept" lee.id
   "Lee points out the visible tip and touches the edge of the keeper. He can tell the next person where to open it; he does not need to pull the line across the room. Oona makes one small lift and sets the coil back on the bench. The loops remain together in the keeper for this second lift."
   "Lee checked the visible tip and Oona set the held coil back down." :pattern "check the kept coil with ?thing" :after #("choose-keeper"))
  (Beat "finish-keeper" "finish-keeper" danny.id
   "Danny leaves the held practice coil on the cleared bench. The band remains fastened around its middle and the tip shows under the band. Lee says the next person can open the keeper before using the string. Danny's brush stays at the bench and the pavilion remains open for other visitors."
   "The keeper holds the practice coil on the public bench." :pattern "finish the kept coil with ?thing" :after #("check-kept") :group "ending")
  (Beat "choose-open" "choose-open" lee.id
   "Lee chooses to leave the practice coil open. He lays the free tip on the clear place and puts the card over just that tip, leaving enough of it showing to find. The keeper stays separate on the bench. Oona agrees that the loops will need to be gathered by hand before anyone lifts the coil."
   "Lee marked the free end with a card and left the keeper separate." :pattern "choose the open coil with ?thing" :after #("compare-ways") :group "choice" :reveal #(#(loose card)))
  (Beat "check-open" "check-open" oona.id
   "Oona points to the tip beside the card. She slides one loop on the bench to show that the open coil is not held together as it was by the keeper, then gathers that loop back. Lee agrees to tell the next person to gather the loops by hand before lifting. The string stays on the bench."
   "Oona checked the visible end and the loose loop of the open coil." :pattern "check the open coil with ?thing" :after #("choose-open"))
  (Beat "finish-open" "finish-open" danny.id
   "Danny leaves the open practice coil on the clear place, with Lee's card marking its end and the keeper beside it. The tip is easy to find, but the loops are not held together. Danny thanks Oona for showing the difference before the next person tries to carry it."
   "The practice coil remains open with its end marked by the card." :pattern "finish the open coil with ?thing" :after #("check-open") :group "ending")
  (Beat "give-spare" "give-spare" danny.id
   "Danny brings out a separate spare keeper of his own. He says the visitor may keep it. ‘Try it with the actual coil you want to hold,’ he says. ‘Make sure it fits, the end can be found, and the fastening opens again. Our bench test only showed how the practice keeper worked on this practice string.’ The spare goes into the visitor's pack; the pavilion brush and practice keeper stay here."
   "Danny gave the visitor a separate spare keeper to test with another coil." :pattern "ask ?thing for a spare keeper" :after #("test-fit") :reveal #(#(spare "pack")))
  (Beat "ask-brush" "ask-brush" danny.id
   "Danny says the bench brush belongs to the pavilion. As steward he may move it for sweeping and put it back; the visitor has not been offered it. Clearing the surface helps the group see the line, but does not prove that any particular keeper will fit the coil."
   "Danny retained the pavilion brush and explained its limited role." :pattern "ask ?thing about the brush" :after #("sweep-bench"))
  (Beat "ask-tip" "ask-tip" lee.id
   "Lee points to the free tip of the practice length. He wants just enough showing to find it without pulling on the rest. He can use the card with the open coil or put the tip under the edge of the keeper. Either way, he wants the next person to understand how it was left."
   "Lee explained why the visible tip matters to him." :pattern "ask ?thing about the tip" :after #("lay-string"))
  (Beat "ask-lift" "ask-lift" oona.id
   "Oona says her lift is only a little way above the bench and the string is not connected to a kite. She will put it down again before removing the keeper. If the loops move apart, she will stop and gather them rather than claim the band has held them."
   "Oona described the small reversible lift at the bench." :pattern "ask ?thing about the lift" :after #("inspect-keeper"))
  (Beat "ask-spare" "ask-spare" danny.id
   "Danny says the spare is his own separate band, not the pavilion's brush or the keeper being tested. He can give it away after the group tests the practice one. It is useful only if the receiving group tries it against its own coil; a different thickness or shape may need a different plan."
   "Danny distinguished his spare from the pavilion brush and the tested keeper." :pattern "ask ?thing about the spare" :after #("test-fit"))
  (Beat "ask-card" "ask-card" lee.id
   "Lee shows the card. It can lie on one short end without covering the whole coil. He does not claim it will hold all the loops together when lifted. He can point out the end first and let Oona check what happens to the other loops."
   "Lee explained that the card marks an end but does not hold the whole coil." :pattern "ask ?thing about the card" :after #("compare-ways")))
 :rooms [rise.id pavilion.id bench.id] :cast {danny.id bench.id oona.id bench.id lee.id bench.id}
 :props {brush.id bench.id surface None coil None loose None keeper None card None spare None}
 :local {surface (Entity "feature" "the clear bench place" #("clear place") "A swept place on the String Bench.") coil (Entity "feature" "the practice string coil" #("coil" "string") "One length of practice string gathered into a coil.") loose (Entity "feature" "the free string tip" #("tip" "end") "The free end of the practice length.") keeper (Entity "feature" "the practice keeper" #("keeper" "band") "A soft band with an opening fastening.") card (Entity "feature" "Lee's end card" #("card") "A card for marking the end of the string.") spare (Entity "item" "Danny's spare string keeper" #("spare keeper" "spare band") "A separate removable soft band, given by Danny to test on another coil.")}
 :fixtures [brush.id surface coil loose keeper card] :open-holders {surface "on" coil "on" keeper "on" card "on"} :aliases {danny.id #("danny") oona.id #("oona") lee.id #("lee")}
 :answers {"how was the string left" end-answer "what did the test show" test-answer "who gave the spare" gift-answer} :village v))
(defclass StringKeeper [story-type]
 (defn description [self item]
  (if (= item coil)
      (cond (in "finish-keeper" self.story) "The practice coil sits on the bench with the keeper around it and its tip visible under the band."
            (in "finish-open" self.story) "The practice coil sits open on the bench; its tip shows beside Lee's card and the keeper is separate."
            (in "test-fit" self.story) "The practice coil and tested keeper sit separately after the reversible lift."
            True "A length of practice string gathered into a coil on the bench.")
      (.description (super) item))))
(setv story-type StringKeeper entry-room rise.id anchor-facts #("kite-field-pavilion-string-bench" "kite-field-pavilion" "kite-rise" "danny-bell" "oona-bell" "lee-bell" "kite-field-pavilion-string-bench-bench-brush")
 walkthroughs {"finish-keeper" #("go to kite field pavilion" "go to string bench" "ask danny about the string" "ask oona about the coil" "ask lee about the end" "sweep the bench with danny" "coil the practice string with oona" "inspect the keeper with danny" "fit the keeper with oona" "test the keeper with lee" "compare the ways with danny" "choose the keeper with oona" "check the kept coil with lee" "finish the kept coil with danny")
 "finish-open" #("go to kite field pavilion" "go to string bench" "ask danny about the string" "ask oona about the coil" "ask lee about the end" "sweep the bench with danny" "coil the practice string with oona" "inspect the keeper with danny" "fit the keeper with oona" "test the keeper with lee" "compare the ways with danny" "choose the open coil with lee" "check the open coil with oona" "finish the open coil with danny")})
(setv optional-walkthroughs {"finish-keeper" #("go to kite field pavilion" "go to string bench" "ask danny about the string" "ask oona about the coil" "ask lee about the end" "sweep the bench with danny" "ask danny about the brush" "coil the practice string with oona" "ask lee about the tip" "inspect the keeper with danny" "ask oona about the lift" "fit the keeper with oona" "test the keeper with lee" "ask danny about the spare" "ask danny for a spare keeper" "compare the ways with danny" "ask lee about the card" "choose the keeper with oona" "check the kept coil with lee" "finish the kept coil with danny")})
(when (and (= __name__ "__main__") (in "--play" sys.argv)) (play-connected story-type))
