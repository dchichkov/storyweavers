"Inez chooses whether to use her own needle or temporarily tie her practice cloth."
(import sys)
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story play-connected at-item])
(setv v (Village) inez (v.fact "inez-vega") lena (v.fact "lena-vega") huw (v.fact "huw-lang") case (v.fact "inez-vega-needle-case") home (v.one inez.id "home") road (v.one home.id "street") lane (v.fact "clock-lane") work "inez-case-work" board "inez-case-board" tray "inez-case-tray" rest "inez-case-rest" closed "inez-case-closed" opened "inez-case-open" lid "inez-case-lid" needle "inez-case-needle" hand "inez-case-hand" thread "inez-case-thread" cloth "inez-case-cloth" edge-a "inez-case-edge-a" edge-b "inez-case-edge-b" together "inez-case-together" left-side "inez-case-left-side" right-side "inez-case-right-side" stitch "inez-case-stitch" tie "inez-case-tie" note-a "inez-case-sewn-note" note-b "inez-case-tied-note")
(assert (= inez.id (case.one "owner")))
(assert (= home.id (case.one "kept-at")))
(assert (= #(home.id "shelf") (v.initial-placement case.id)))
(assert (case.allowed? "take" inez.id))
(assert (case.allowed? "lend" inez.id))
(assert (not (case.allowed? "take" huw.id)))
(assert (= inez.id (lena.one "parent")))
(assert (in huw.id (inez.targets "neighbor")))
(assert (= "family" (get home.fields "access")))
(defn case-answer [w]
 (cond (= (.get w.positions lid) opened) "Inez's needle case is open at her work place." (= (.get w.positions lid) closed) "Inez's needle case is closed at her work place." True "Inez has not yet set out her needle case."))
(defn needle-answer [w]
 (cond (= (.get w.positions needle) hand) "Inez has her needle at her hand for the agreed sewing." (= (.get w.positions needle) case.id) (if (= (.get w.positions lid) closed) "Inez's needle remains inside her closed case." "Inez's needle is visible inside her open case.") True "The needle has not yet been set out for this work."))
(defn cloth-answer [w]
 (cond (in "finish-sew" w.story) "Inez's practice cloth has the sewn stitch; the needle is back inside the closed case." (in "finish-tie" w.story) "Inez's practice cloth is held by a separate temporary tie; no sewing was done." (in "make-stitch" w.story) "Inez has made the stitch in her practice cloth." (in "place-tie" w.story) "Inez put the temporary tie around her practice cloth." (in "show-edges" w.story) "Inez separated the two edges for a check; neither a stitch nor a tie has been added." True "The two edges have not yet been checked together."))
(defn plan-answer [w]
 (cond (in "finish-sew" w.story) "The stitched cloth remains on the board and the closed case rests on the tray." (in "finish-tie" w.story) "The tied cloth rests on the tray and the closed case remains at its work rest." (in "close-case" w.story) "The stitched cloth is on the board and the needle is in the closed case; the final note remains." (in "set-tied" w.story) "The temporarily tied cloth is on the tray; the case stayed closed and the final note remains." (in "return-needle" w.story) "The needle is back in the open case; Inez has not yet closed it." (in "make-stitch" w.story) "The stitch is on the cloth; Inez still has the needle at her hand." (in "place-tie" w.story) "The tie is around the cloth; Inez has not yet moved the cloth to its waiting tray." (in "take-needle" w.story) "Inez holds her needle with thread; no stitch has been made yet." (in "open-case" w.story) "Inez opened the case; the needle is still inside." (in "choose-sew" w.story) "Inez chose to sew; the case is still closed." (in "choose-tie" w.story) "Inez chose a temporary tie; the case remains closed." True "Inez has not chosen what to do with the practice cloth."))
(defn huw-answer [w]
 (cond (in "tell-huw" w.story) "Inez told Huw she separated the edges, and Lena confirmed it; Huw arrived afterward." (in "call-huw" w.story) "Huw arrived after the first handling and has not yet heard what moved." True "Huw has not yet joined the work board."))
(defn edge-answer [w]
 (cond (in "make-stitch" w.story) "Both cloth edges meet at the together place, with Inez's stitch on the cloth." (in "show-edges" w.story) "The first and second edges are at separate places on the cloth." (= (.get w.positions edge-a) together) "The two edges are together; Inez has not yet separated them for the check." True "The cloth edges have not yet been set out."))
(setv base (connected-story "Inez Chooses the Cloth Work" road.id
 "Inez has a small practice cloth with an opening and her own needle case. Lena offers a separate soft strip. Inez can decide to sew the opening herself or use the strip as a temporary tie while she waits. Huw will join the public outside work place after the first check."
 "Inspect the actual cloth and case, tell Huw what he missed, and follow Inez's choice."
 {"finish-sew" #("finish-sew" "Inez makes a stitch and returns her needle to the case.") "finish-tie" #("finish-tie" "Inez leaves the cloth temporarily tied without opening the case.")}
 #(
 (Beat "ask-inez" "ask-inez" inez.id
 "Inez lives with her family at 21 Hazel Crescent. She has a small practice cloth with an opening and her own wooden needle case, normally kept at home. ‘I want to decide what to do with this cloth myself,’ she says. ‘A stitch might help, or I may want to wait.’ She will bring the case outside; the family home remains private."
 "Inez owns the case and will choose what happens to her cloth." :pattern "ask ?thing about the case")
 (Beat "ask-lena" "ask-lena" lena.id
 "Lena, Inez's child, offers a separate soft strip that could hold a folded practice cloth temporarily. ‘You can use it if you like, or leave it with me,’ she says. Inez thanks her but has not chosen. Huw, their neighbor, is on Clock Lane and plans to come by after the first look."
 "Lena offers a separate strip and Huw is away for the first look." :after #("ask-inez") :pattern "ask ?thing about the strip")
 (Beat "prepare" "prepare" inez.id
 "Inez brings her actual needle case from its family-home shelf to a board at a side work place on Hazel Crescent. She sets her practice cloth beside it. Lena puts the separate strip and a waiting tray nearby. The case is closed; its needle is inside. Huw remains on Clock Lane while they prepare, and the public way stays clear."
 "Inez sets out her closed case and cloth at the outside board." :after #("ask-lena") :pattern "set the outside work with ?thing" :reveal #(#(work road.id) #(board work) #(tray work) #(rest board) #(closed case.id) #(opened board) #(lid closed) #(needle case.id) #(case.id rest) #(cloth board) #(together cloth) #(left-side cloth) #(right-side cloth) #(edge-a together) #(edge-b together) #(tie board)))
 (Beat "inspect-case" "inspect-case" inez.id
 "Inez points to the closed wooden case. It is hers, and only she can decide whether to take or lend it. She has not offered the case or needle to the visitor. ‘It can stay shut while we look at the cloth,’ she says. Lena agrees not to open it for her. The case remains on its work rest."
 "Inez keeps control of her own closed needle case." :after #("prepare") :pattern "inspect the closed case with ?thing")
 (Beat "show-edges" "show-edges" inez.id
 "Inez separates the two edges of the opening in her actual practice cloth and lays them out on the board. Lena watches and can see where the edges meet. Inez does not sew or tie them yet. Huw is still on Clock Lane and has not watched this first handling of the cloth."
 "Inez separated the cloth edges for an actual first look." :after #("inspect-case") :pattern "separate the cloth edges with ?thing" :reveal #(#(edge-a left-side) #(edge-b right-side)))
 (Beat "look-edges" "look-edges" lena.id
 "Lena points to each of the two actual edges. ‘I can see where you opened the gap, but I won't choose the repair for you,’ she says. Inez agrees to leave the edges in place until Huw arrives. The needle case stays closed; no stitch or tie has been added."
 "Lena saw the separate edges before any plan was chosen." :after #("show-edges") :pattern "check the separate edges with ?thing")
 (Beat "call-huw" "call-huw" lena.id
 "Lena calls Huw over from Clock Lane. He arrives at the outside board after Inez separated the edges. Huw can see the present cloth, but he did not watch Inez's earlier handling. He asks what has been done; Inez has not answered yet."
 "Huw arrives after the first handling and has not heard its report." :after #("look-edges") :pattern "call huw to the board with ?thing" :reveal #(#(huw.id road.id)))
 (Beat "ask-before" "ask-before" huw.id
 "You ask Huw what Inez did before he came. ‘I can see the two edges now, but I wasn't here and no one has told me what moved,’ he says. He does not pick up the cloth or the case. Inez offers to explain her own action."
 "Huw says he missed the handling and has not been told." :after #("call-huw") :pattern "ask ?thing what he knows first")
 (Beat "tell-huw" "tell-huw" inez.id
 "Inez tells Huw, ‘I separated these two edges so Lena and I could see the opening. I haven't sewn or tied it.’ Lena confirms that she watched. Huw hears their report and looks at the actual cloth. He does not claim that he saw the earlier movement himself."
 "Inez reports her edge check to Huw, with Lena's confirmation." :after #("ask-before") :pattern "tell huw about the edge check with ?thing")
 (Beat "ask-after" "ask-after" huw.id
 "You ask Huw again what was done. ‘Inez told me she separated the edges, and Lena said she saw it,’ he answers. ‘I arrived afterward.’ He can see the edges now, but the history of their movement came from their report. Inez has not chosen a repair."
 "Huw names Inez and Lena as the people who told him about the earlier action." :after #("tell-huw") :pattern "ask ?thing what he knows now")
 (Beat "ask-plans" "ask-plans" inez.id
 "Inez says she can open her own case, take her needle and make a stitch across the opening, then return the needle and close the case. Or she can use Lena's offered strip as a temporary tie around the folded cloth and leave the case closed. ‘The tie won't be a stitch,’ she says. Lena agrees to either use of her strip."
 "Inez describes sewing or a separate temporary tie." :after #("ask-after") :pattern "ask ?thing about the two cloth plans")
 (Beat "check-materials" "check-materials" lena.id
 "Lena points to the separate strip and the waiting tray. The strip belongs to her until Inez chooses to use it. Inez points to her closed needle case and the practice cloth she owns. Huw notes that neither a stitch nor a tie is present yet. The group can inspect the actual materials before Inez chooses."
 "The strip, case and unaltered cloth are separate." :after #("ask-plans") :pattern "check the work materials with ?thing")
 (Beat "discuss" "discuss" inez.id
 "Inez considers the choice. A stitch would use her needle and thread on the opening, while the soft tie could hold the folded cloth for later without sewing. Lena says she will not open the needle case for Inez or promise the tie is a repair. Huw agrees to describe whichever work actually happens."
 "Inez will choose sewing or a temporary tie." :after #("check-materials") :pattern "discuss the cloth choice with ?thing")
 (Beat "choose-sew" "choose-sew" inez.id
 "Inez chooses to make a stitch herself. She will open her own case, use one needle and return it before closing the case. Lena keeps her offered strip on the board. Huw agrees to wait while Inez handles the needle; the case remains closed and the cloth has no stitch until she acts."
 "Inez chose to sew but has not opened the case." :after #("discuss") :group "choice" :pattern "choose to sew the cloth with ?thing")
 (Beat "open-case" "open-case" inez.id
 "Inez opens her own wooden case and sets its lid at the open position. One needle is visible inside. She has not taken it out yet. Huw and Lena can inspect the open case while Inez keeps control of it; Lena's strip remains separate on the board."
 "Inez opened her case and the needle is still inside." :after #("choose-sew") :pattern "open the needle case with ?thing" :reveal #(#(lid opened)))
 (Beat "take-needle" "take-needle" inez.id
 "Inez lifts her own needle from the open case to her hand and threads it. The case remains open at its rest, and no stitch has been made yet. Huw keeps his hands away from the needle. Inez asks Lena to hold the board rather than the cloth edges."
 "Inez holds her own needle with thread before sewing." :after #("open-case") :pattern "lift the needle for sewing with ?thing" :reveal #(#(needle hand) #(thread needle)))
 (Beat "make-stitch" "make-stitch" inez.id
 "Inez brings the two edges together and makes one stitch across the opening in her actual practice cloth. The stitch stays on the cloth; the separate soft strip remains unused. Inez still has the needle with thread at her hand. Lena looks at the stitch before Inez returns the needle."
 "Inez made one stitch and still holds the needle." :after #("take-needle") :pattern "make the cloth stitch with ?thing" :reveal #(#(edge-a together) #(edge-b together) #(stitch cloth)))
 (Beat "return-needle" "return-needle" inez.id
 "Inez removes the loose thread from her needle and puts the same needle back inside her open case. She sets the loose thread on the board, separate from the stitch already made. The lid remains open for a moment so Lena and Huw can see the needle has actually been returned."
 "The same needle is back inside the still-open case." :after #("make-stitch") :pattern "return the needle to the case with ?thing" :reveal #(#(thread board) #(needle case.id)))
 (Beat "close-case" "close-case" inez.id
 "Inez closes the lid over her needle and moves the closed case to the separate tray. The stitched practice cloth remains on the board, and Lena's strip remains unused. Huw can inspect the case and cloth before writing any final note. The needle is no longer visible through the closed case."
 "The needle case is closed on the tray and the stitched cloth remains on the board." :after #("return-needle") :pattern "close the needle case with ?thing" :reveal #(#(lid closed) #(case.id tray)))
 (Beat "finish-sew" "finish-sew" huw.id
 "Huw writes ONE STITCH MADE; NEEDLE RETURNED AND CASE CLOSED on a note beside the board. Inez reads it and agrees. Her practice cloth remains on the board with the stitch, and her closed case remains on the tray with the needle inside. Lena's separate strip remains unused."
 "The stitch and returned needle are recorded." :after #("close-case") :pattern "finish the sewn cloth with ?thing" :reveal #(#(note-a work)))
 (Beat "choose-tie" "choose-tie" inez.id
 "Inez chooses to leave the needle case closed and use Lena's offered soft strip as a temporary tie. Lena agrees to that use. The strip is still separate, and the cloth has no tie or stitch yet. Huw says he will not describe the tie as a sewn repair."
 "Inez chose the offered strip and left the case closed." :after #("discuss") :group "choice" :pattern "choose the temporary tie with ?thing")
 (Beat "place-tie" "place-tie" inez.id
 "Inez folds her practice cloth and wraps Lena's separate strip around it as a temporary tie. The actual strip stays around the cloth; no stitch is added. The needle case remains closed at its work rest. Lena checks the tie without pulling on the cloth, while Huw can inspect both objects."
 "The actual strip holds the folded cloth temporarily." :after #("choose-tie") :pattern "tie the practice cloth with ?thing" :reveal #(#(tie cloth)))
 (Beat "set-tied" "set-tied" inez.id
 "Inez puts her temporarily tied cloth on the separate waiting tray. The soft strip stays around it, and the closed needle case remains at its work rest with the needle inside. Huw checks that the case was never opened for this plan. The cloth and case remain separate for inspection before a note is written."
 "The tied cloth is on the tray and the needle case remains closed." :after #("place-tie") :pattern "set the tied cloth aside with ?thing" :reveal #(#(cloth tray)))
 (Beat "finish-tie" "finish-tie" huw.id
 "Huw writes TEMPORARY TIE; NO STITCH MADE on a note beside the tray. Inez reads it and agrees. Her tied cloth stays on the tray, Lena's strip remains around it for now, and Inez's needle stays inside her closed case at the work rest. Nobody calls the opening sewn."
 "The temporary tie and closed case are recorded separately." :after #("set-tied") :pattern "finish the tied cloth with ?thing" :reveal #(#(note-b work)))
 (Beat "ask-first-late" "ask-first-late" huw.id
 "Huw recalls arriving after Inez had separated the cloth edges. He saw their later positions, then heard Inez say what she had done and Lena confirm it. ‘I didn't watch the earlier movement,’ he says. A report from them is not his own first-hand observation."
 "Huw distinguishes the reported movement from his later view." :after #("discuss") :pattern "ask ?thing about the first handling")
 (Beat "ask-owner-late" "ask-owner-late" inez.id
 "Inez says the wooden needle case belongs to her and normally stays at her family home. She may take, shift or lend it, but has not offered it or its needle to Huw or the visitor. The practice cloth is also hers; Lena's soft strip is separate and was offered for a temporary tie."
 "Inez identifies her case, cloth and Lena's separate strip." :after #("discuss") :pattern "ask ?thing about case ownership")
 (Beat "ask-edges-late" "ask-edges-late" lena.id
 "Lena recalls watching Inez separate the two cloth edges before Huw arrived. Inez later told him about that action, and Lena confirmed it. ‘Seeing an opening now is not the same as having watched it opened,’ Lena says. She did not choose a repair for Inez at that first look."
 "Lena recalls the first edge check and the later report to Huw." :after #("discuss") :pattern "ask ?thing about the earlier edges")
 ) :rooms [road.id lane.id home.id] :closed [home.id] :cast {inez.id road.id lena.id road.id huw.id lane.id}
 :props {case.id home.id work None board None tray None rest None closed None opened None lid None needle None hand None thread None cloth None edge-a None edge-b None together None left-side None right-side None stitch None tie None note-a None note-b None}
 :local {work (Entity "feature" "outside cloth work place" #("work place") "A work place beside Hazel Crescent and clear of the public way.") board (Entity "feature" "cloth work board" #("board" "work board") "A board where Inez can lay out her practice cloth.") tray (Entity "feature" "waiting work tray" #("tray" "waiting tray") "A separate tray for the case or the temporarily tied cloth.") rest (Entity "feature" "needle case work rest" #("case rest" "rest") "The place for Inez's case beside the cloth.") closed (Entity "feature" "closed case position" #("closed position") "The position of the lid when it covers Inez's case.") opened (Entity "feature" "open case position" #("open position") "The position of the lid when Inez opens the case.") lid (Entity "feature" "needle case lid" #("lid" "case lid") "The lid of Inez's wooden case.") needle (Entity "item" "Inez's needle" #("needle") "Inez's own needle for the practice stitch.") hand (Entity "feature" "Inez's needle hand" #("needle hand") "Inez's hand while she works with her needle.") thread (Entity "item" "Inez's sewing thread" #("thread") "The loose thread used with Inez's needle.") cloth (Entity "feature" "Inez's practice cloth" #("practice cloth" "cloth") "Inez's own cloth with two edges at an opening.") together (Entity "feature" "edges together place" #("together place") "The place where both cloth edges meet.") left-side (Entity "feature" "first edge place" #("first edge place") "The place for the first cloth edge when the opening is spread.") right-side (Entity "feature" "second edge place" #("second edge place") "The place for the second cloth edge when the opening is spread.") edge-a (Entity "item" "first cloth edge" #("first edge") "One edge of Inez's practice cloth.") edge-b (Entity "item" "second cloth edge" #("second edge") "The other edge of Inez's practice cloth.") stitch (Entity "item" "cloth stitch" #("stitch") "The stitch Inez made across the opening.") tie (Entity "item" "Lena's soft strip" #("soft strip" "strip" "tie") "Lena's separate strip, offered for a temporary tie.") note-a (Entity "item" "sewn cloth note" #("sewn note") "ONE STITCH MADE; NEEDLE RETURNED AND CASE CLOSED.") note-b (Entity "item" "tied cloth note" #("tied note") "TEMPORARY TIE; NO STITCH MADE.")}
 :fixtures [case.id work board tray rest closed opened lid needle hand thread cloth together left-side right-side edge-a edge-b stitch tie note-a note-b] :open-holders {work "on" board "on" tray "on" rest "on" closed "on" opened "on" case.id "in" hand "on" needle "on" cloth "on" together "on" left-side "on" right-side "on"} :aliases {inez.id #("inez") lena.id #("lena") huw.id #("huw") case.id #("needle case" "case")} :answers {"case" case-answer "needle" needle-answer "cloth" cloth-answer "plan" plan-answer "huw" huw-answer "edges" edge-answer "where is the case" (fn [w] (at-item w case.id))} :village v))
(defclass InezCase [base]
 (defn here? [self id]
  (if (and (= id needle) (= (.get self.positions needle) case.id) (= (.get self.positions lid) closed)) False (.here? (super) id))))
(setv story-type InezCase entry-room road.id anchor-facts #("inez-vega-needle-case" "inez-vega" "lena-vega" "huw-lang" "hazelcross-21-hazel-crescent" "hazel-crescent" "clock-lane"))
(setv common #("ask inez about the case" "ask lena about the strip" "set the outside work with inez" "inspect the closed case with inez" "separate the cloth edges with inez" "check the separate edges with lena" "call huw to the board with lena" "ask huw what he knows first" "tell huw about the edge check with inez" "ask huw what he knows now" "ask inez about the two cloth plans" "check the work materials with lena" "discuss the cloth choice with inez"))
(setv walkthroughs {"finish-sew" (+ common #("choose to sew the cloth with inez" "open the needle case with inez" "lift the needle for sewing with inez" "make the cloth stitch with inez" "return the needle to the case with inez" "close the needle case with inez" "finish the sewn cloth with huw")) "finish-tie" (+ common #("choose the temporary tie with inez" "tie the practice cloth with inez" "set the tied cloth aside with inez" "finish the tied cloth with huw"))})
(setv optional-walkthroughs {"finish-sew" (+ common #("ask huw about the first handling" "ask inez about case ownership" "ask lena about the earlier edges" "choose to sew the cloth with inez" "open the needle case with inez" "lift the needle for sewing with inez" "make the cloth stitch with inez" "return the needle to the case with inez" "close the needle case with inez" "finish the sewn cloth with huw"))})
(when (and (= __name__ "__main__") (in "--play" sys.argv)) (play-connected story-type))
