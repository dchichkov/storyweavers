"A Piece That Fits Twice"
(import sys)
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story play-connected])
(setv village (Village) road (village.fact "mirror-turn") locker (village.fact "basin-edge-locker") tray (village.fact "basin-edge-locker-catch-tray") scoop (village.fact "basin-edge-locker-catch-tray-sorting-scoop") kim (village.fact "kim-ross") gita (village.fact "gita-sen") aled (village.fact "aled-pond") board "catch-piece-board" piece "catch-found-piece" first "catch-first-fitting" second "catch-second-fitting" envelope "catch-piece-envelope" holder "catch-piece-holder" loan-note "catch-piece-loan-note" wait-note "catch-piece-wait-note" actual "gita-actual-fitting" compare-note "catch-actual-note")
(assert (= road.id (locker.one "street")))
(assert (= locker.id (tray.one "building")))
(assert (= "staff" (get locker.fields "access") (get tray.fields "access")))
(assert (locker.allowed? "manage" kim.id))
(assert (= tray.id (scoop.one "kept-at")))
(assert (scoop.allowed? "shift" kim.id))
(assert (in gita.id (kim.targets "neighbor")))
(assert (in aled.id (kim.targets "neighbor")))
(defn piece-answer [w]
  (setv place (.get w.positions piece))
  (cond (in "finish-loan" w.story) "Gita has the fitting and the found piece after the broken edges matched. The path to the catch tray remains unknown."
        (= place actual) "The found piece is against Gita's actual fitting for the edge comparison."
        (= place first) "The found piece is at the first practice fitting."
        (= place second) "The found piece is at the second practice fitting."
        (= place board) "The found piece is on the board, beside the practice fittings."
        (= (.get w.positions envelope) gita.id) "Gita has the found piece in Kim's envelope for a comparison."
        (= (.get w.positions envelope) kim.id) "Kim keeps the found piece in the envelope for a later check."
        True "Kim keeps the found piece while the group considers it."))
(defn evidence-answer [w]
  (cond (in "check-actual" w.story) "The actual broken edges meet. The route to the catch tray remains unknown."
        (in "try-second" w.story) "The piece fits both practice fittings. They still need Gita's actual fitting to check its source."
        (in "try-first" w.story) "The piece fit the first practice fitting. The second still needs a check."
        True "The piece has not yet been tried against either fitting."))
(defn access-answer [w] "Kim manages the staff locker and catch tray. They brought the found piece outside; the sorting scoop remains inside.")
(setv story-type (connected-story "A Piece That Fits Twice" road.id
 "Outside the Basin Edge Locker on Mirror Turn, Kim has brought a small loose piece from the staff catch tray. Gita has a fitting at home that might need a piece like it, but Aled has a similar fitting. The group will test what a fit can show before deciding who keeps the found piece for the next check."
 "Try the found piece against two fittings, then arrange a careful next check."
 {"finish-loan" #("finish-loan" "Kim gives Gita the likely piece after the broken edges match.") "finish-wait" #("finish-wait" "Kim keeps the piece while Gita brings her fitting for a later check.")}
 #(
 (Beat "ask-kim" "ask-kim" kim.id
 "Kim comes out of the staff locker with a small loose piece on a separate board. ‘I found it in the catch tray,’ they say. ‘I do not know whose it is or exactly where it came from.’ Gita says a fitting at her home is missing a piece like it. Aled has a similar spare fitting and offers it for a comparison. Kim asks everyone not to attach the found piece permanently while its history is uncertain."
 "Kim found a loose piece in the catch tray but does not know its owner." :pattern "ask ?thing about the piece")
 (Beat "ask-gita" "ask-gita" gita.id
 "Gita describes the fitting she remembers at home. She would like to see whether the found piece matches it, but says she cannot identify the piece by sight alone. ‘Please do not give it to me as mine just because it fits,’ she says. Aled puts two separate practice fittings on the board: one like Gita's and one like his. Kim will keep the found piece during the comparison."
 "Gita wants a careful comparison and does not claim ownership from appearance." :pattern "ask ?thing about her fitting" :after #("ask-kim"))
 (Beat "set-test" "set-test" aled.id
 "Aled places the two practice fittings on the outside board, clear of the locker door and public path. Kim brings the found piece to the board and sets an open envelope beside it. The staff catch tray and sorting scoop stay inside. Gita can point without reaching into the locker; Kim will place and remove the piece so both trials use the same object."
 "Aled sets two practice fittings outside; Kim keeps the found piece for the tests." :pattern "set the test with ?thing" :after #("ask-gita") :reveal #(#(piece board) #(first board) #(second board) #(envelope board)))
 (Beat "try-first" "try-first" kim.id
 "Kim gently sets the found piece into the first practice fitting. It sits in the opening without force. Gita says that is promising because the first fitting is like hers. Kim asks whether that proves the piece came from her fitting. Gita says they need to try the second one too. Kim leaves the piece in the first fitting so the group can inspect the fit before moving it."
 "The found piece fits the first practice fitting without force." :pattern "try the first fitting with ?thing" :after #("set-test") :reveal #(#(piece first)))
 (Beat "try-second" "try-second" kim.id
 "Kim removes the found piece from the first fitting and places it in the second. It also sits in that opening without force. Aled says his fitting can accept the piece too. Gita looks again and agrees that one fit alone would have pointed too quickly to her. Kim leaves the piece in the second fitting for inspection; neither fitting has been changed."
 "The same found piece also fits the second practice fitting." :pattern "try the second fitting with ?thing" :after #("try-first") :reveal #(#(piece second)))
 (Beat "compare-fit" "compare-fit" gita.id
 "Gita compares the two results. Both fittings accept the found piece, so the test cannot identify which one it came from. Kim puts it in the separate envelope and asks what would help next. Gita can borrow the envelope to compare the piece with her actual fitting and return it with the result, or bring her fitting here while Kim keeps the piece. Either way, no one records the piece as hers yet."
 "Both fits leave ownership and source not settled; the envelope can travel or wait with Kim." :pattern "compare the two fits with ?thing" :after #("try-second") :reveal #(#(piece envelope) #(envelope kim.id)))
 (Beat "choose-loan" "choose-loan" kim.id
 "Kim agrees to lend Gita the envelope for a careful comparison at home, not to give her ownership. Gita says she will keep the piece separate, compare it with her actual fitting, and return to Kim with the piece and what she observed. Aled writes that the fit was not enough to identify it. Kim hands Gita the envelope only after she repeats the return plan."
 "Gita borrows the found piece for comparison and will return it to Kim." :pattern "lend the piece with ?thing" :after #("compare-fit") :group "choice" :reveal #(#(envelope gita.id) #(loan-note holder)))
 (Beat "choose-wait" "choose-wait" kim.id
 "Kim keeps the envelope while Gita agrees to bring her actual fitting to the locker later. Aled writes that the found piece fits two practice openings and remains unassigned. Gita says she will not tell anyone the piece has already been identified. Kim places the waiting note in the outside holder, where the agreed next step can be checked without opening the staff catch tray."
 "Kim keeps the found piece while Gita plans to bring her actual fitting." :pattern "keep the piece with ?thing" :after #("compare-fit") :group "choice" :reveal #(#(envelope kim.id) #(wait-note holder)))
 (Beat "bring-fitting" "bring-fitting" kim.id
 "Gita returns with her actual fitting, still carrying the piece separately in the envelope. She places the fitting on the board and asks Kim to compare the two broken edges, rather than attach the piece. Aled keeps the practice fittings apart. Gita says the piece is still on loan; bringing her fitting has not yet settled what it is."
 "Gita brings her actual fitting back while the found piece remains separate." :pattern "bring the actual fitting with ?thing" :after #("choose-loan") :reveal #(#(actual board) #(envelope gita.id)))
 (Beat "check-actual" "check-actual" kim.id
 "Kim places the found piece beside the broken edge on Gita's actual fitting. The two uneven edges meet along the break, which is different from the smooth openings used in the first test. Aled can see the match and Gita recognizes the break on her own fitting. Kim says it is more evidence than a simple fit, though it still does not show when or how the piece reached the catch tray. Gita agrees to accept it with that limit and to tell Kim if the comparison later proves wrong."
 "The actual broken edges meet; the route to the catch tray remains unknown." :pattern "check the actual edges with ?thing" :after #("bring-fitting") :reveal #(#(piece actual) #(compare-note holder)))
 (Beat "finish-loan" "finish-loan" gita.id
 "After the edge check, Kim returns the found piece to Gita with the actual fitting. Gita accepts it as the likely missing piece and agrees to tell Kim if she finds something different later. The note records the matching broken edges and the unknown trip to the catch tray; nobody claims a witness saw it fall. Aled says two ordinary fits were not enough, but the actual edge added a useful check."
 "Kim returns the likely piece to Gita after the edge check; its route to the tray remains unknown." :pattern "finish the comparison loan with ?thing" :after #("check-actual") :group "ending" :reveal #(#(actual gita.id)))
 (Beat "finish-wait" "finish-wait" gita.id
 "Gita reads the waiting note and points to Kim holding the envelope. She will bring her fitting later; Kim will keep the found piece separate until then. Aled says the two practice fits did not identify its source. Kim agrees and leaves the note in the holder, so the group can resume without repeating an unsupported claim about ownership."
 "Kim keeps the piece pending Gita's later comparison; its source remains unconfirmed." :pattern "finish the waiting check with ?thing" :after #("choose-wait") :group "ending")
 (Beat "ask-access" "ask-access" kim.id
 "You ask to look in the catch tray for more pieces. Kim says the locker and tray are for staff. They manage them and can use the sorting scoop, but the scoop stays inside for locker work. The found piece and two practice fittings are outside for the group to examine. Gita agrees that looking here does not require opening the staff tray."
 "Kim handles the staff catch tray and keeps its sorting scoop inside." :pattern "ask ?thing about the tray" :after #("ask-kim"))
 (Beat "ask-source" "ask-source" aled.id
 "Aled asks whether finding the piece in the catch tray tells them who dropped it. Kim says no. The tray catches loose things brought to the locker, but the place where it was found is not a name. Gita says she remembers a similar piece, not the moment this one was lost. They agree to describe both facts separately when they write the next-check note."
 "The catch tray is the place where it was found, not proof of who lost the piece." :pattern "ask ?thing about where it was found" :after #("set-test"))
 (Beat "ask-fit" "ask-fit" gita.id
 "Gita points to the piece sitting in Aled's practice fitting as well as it sat in the first. ‘It fits both,’ she says. Kim asks whether that rules out her fitting. ‘No, but it does not prove it either.’ Aled agrees that a useful test can leave a question open. Kim will remove the piece before anyone puts the fittings away."
 "A fit in two openings neither proves nor rules out Gita's fitting." :pattern "ask ?thing about the fit" :after #("try-second"))
 (Beat "ask-envelope" "ask-envelope" kim.id
 "Kim shows the separate envelope for the found piece. If Gita borrows it, the note will say it remains a loan and must return to Kim with her observations. If Kim keeps it, the note will say Gita will bring her fitting instead. The envelope prevents the small piece from being confused with either practice fitting. No note will call the piece identified before the next check."
 "The envelope and note keep the piece separate and record who has the next check." :pattern "ask ?thing about the envelope" :after #("compare-fit")))
 :rooms [road.id locker.id tray.id] :closed [locker.id tray.id] :cast {kim.id road.id gita.id road.id aled.id road.id} :props {scoop.id tray.id board road.id piece kim.id first None second None envelope None holder road.id loan-note None wait-note None actual None compare-note None}
 :local {actual (Entity "feature" "Gita's actual fitting" #("actual fitting") "Gita brought the fitting with a broken edge for a careful comparison.") compare-note (Entity "item" "comparison result note" #("result note") "The broken edges meet on Gita's actual fitting; both agree this is good evidence, not a complete history.") board (Entity "feature" "outside test board" #("board") "A board for two practice fittings and the found piece.") piece (Entity "item" "found loose piece" #("piece") "A small piece found in the staff catch tray; its source is not shown.") first (Entity "feature" "first practice fitting" #("first fitting") "A practice fitting like the one Gita remembers.") second (Entity "feature" "second practice fitting" #("second fitting") "A similar practice fitting offered by Aled.") envelope (Entity "feature" "piece envelope" #("envelope") "A separate envelope for keeping the found piece apart from the fittings.") holder (Entity "feature" "next check holder" #("holder") "A holder for the agreed next-check note.") loan-note (Entity "item" "comparison loan note" #("note") "Gita borrows the found piece for comparison and will return it to Kim with the result; ownership is not settled.") wait-note (Entity "item" "waiting check note" #("note") "Kim keeps the found piece while Gita brings her actual fitting; ownership is not settled.")}
 :fixtures [scoop.id board piece first second envelope holder loan-note wait-note actual compare-note] :open-holders {board "on" first "in" second "in" envelope "in" holder "in" actual "on"} :aliases {kim.id #("kim") gita.id #("gita") aled.id #("aled")}
 :answers {"piece" piece-answer "evidence" evidence-answer "access" access-answer} :village village))
(setv entry-room road.id anchor-facts #("mirror-turn" "basin-edge-locker" "basin-edge-locker-catch-tray" "basin-edge-locker-catch-tray-sorting-scoop" "kim-ross" "gita-sen" "aled-pond") walkthroughs {"finish-loan" #("ask kim about the piece" "ask gita about her fitting" "set the test with aled" "try the first fitting with kim" "try the second fitting with kim" "compare the two fits with gita" "lend the piece with kim" "bring the actual fitting with kim" "check the actual edges with kim" "finish the comparison loan with gita") "finish-wait" #("ask kim about the piece" "ask gita about her fitting" "set the test with aled" "try the first fitting with kim" "try the second fitting with kim" "compare the two fits with gita" "keep the piece with kim" "finish the waiting check with gita")})
(setv optional-walkthroughs {"finish-wait" #("ask kim about the piece" "ask kim about the tray" "ask gita about her fitting" "set the test with aled" "ask aled about where it was found" "try the first fitting with kim" "try the second fitting with kim" "ask gita about the fit" "compare the two fits with gita" "ask kim about the envelope" "keep the piece with kim" "finish the waiting check with gita")})
(when (and (= __name__ "__main__") (in "--play" sys.argv)) (play-connected story-type))
