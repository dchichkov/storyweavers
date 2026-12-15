"Bryn tests the work-rail clip while Orla turns a cloth edge."
(import sys)
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item play-connected])
(setv v (Village) clip (v.fact "mirror-embroidery-shop-work-rail-spring-clip") rail (v.fact "mirror-embroidery-shop-work-rail") shop (v.one rail.id "building") road (v.one shop.id "street") bryn (v.fact "bryn-lake") orla (v.fact "orla-finn") asha (v.fact "asha-finn"))
(assert (= (clip.one "owner") shop.id))
(assert (= (clip.one "kept-at") rail.id))
(assert (clip.allowed? "take" bryn.id))
(assert (clip.allowed? "shift" bryn.id))
(assert (not (clip.allowed? "take" orla.id)))
(assert (shop.allowed? "manage" bryn.id))
(assert (= (get shop.fields "access") "staff"))
(assert (= (get rail.fields "access") "staff"))
(assert (in orla.id (bryn.targets "neighbor")))
(assert (in orla.id (asha.targets "parent")))
(setv entry-room road.id anchor-facts #("mirror-embroidery-shop-work-rail-spring-clip" "mirror-embroidery-shop-work-rail" "mirror-embroidery-shop" "dock-leaf" "bryn-lake" "orla-finn" "asha-finn"))
(setv table "work-turn-table" rest "work-turn-clip-rest" practice "work-turn-practice-cloth" practice-turn "work-turn-practice-turned" work "work-turn-orla-cloth" hidden "work-turn-hidden-face" mark "work-turn-mark" turned "work-turn-visible-face" stand "work-turn-stand" hand "work-turn-hand-place" note "work-turn-note")
(defn clip-answer [w] (at-item w clip.id))
(defn choice-answer [w] (cond (in "turn-clipped" w.story) "Orla turned her cloth with Bryn's clip holding its edge; the reverse mark is visible." (in "turn-hand" w.story) "Orla turned her cloth while holding the edge herself; the clip is back at the staff rail." (in "fit-work" w.story) "Bryn fitted the clip to Orla's cloth, but Orla has not turned it yet." (in "return-clip" w.story) "Bryn returned the clip to the staff rail; Orla has not yet turned her cloth." (in "choose-clip" w.story) "Orla chose the clip; it remains at the public rest until Bryn fits it." (in "choose-hand" w.story) "Orla chose her hand; the clip remains at the public rest until Bryn returns it." True "Orla has not yet chosen how to hold her cloth for the turn."))
(defn test-answer [w] (cond (in "release-practice" w.story) "Asha turned the spare cloth while the clip held its edge; Bryn then released it and set the clip at the rest." (in "turn-practice" w.story) "Asha turned the spare cloth while the actual clip held its edge." (in "fit-practice" w.story) "The clip is fitted to the spare cloth; Asha has not yet turned it." True "The clip has not yet been tested on the spare cloth."))
(defn mark-answer [w] (cond (in "turn-clipped" w.story) "The small round reverse mark is visible on Orla's turned cloth." (in "turn-hand" w.story) "The small round reverse mark is visible on Orla's turned cloth." (in "cover-first" w.story) "Asha saw the round reverse mark when Orla lifted the edge; it is covered again." (in "show-first" w.story) "Asha can see the round reverse mark while Orla holds the edge up." True "Orla has not yet shown the reverse mark."))
(setv story-type (connected-story "An Edge While It Turns" road.id
 "Orla wants to turn her own cloth edge without losing its place. Bryn manages the staff Mirror Embroidery Shop and offers to test its Work Rail clip on a separate spare cloth first. Asha will watch the reverse of Orla's cloth. After the test, Orla can use the clip for her own turn or hold the edge herself while Bryn puts the clip away."
 "Try the clip on spare cloth, let Orla choose a hold, and turn her actual cloth."
 {"finish-clip" #("clipped-turn" "Orla's turned cloth stays on the public table with the shop clip holding its edge.") "finish-hand" #("hand-turn" "Orla holds her turned cloth and the shop clip is back at its staff rail.")}
 #((Beat "ask" "ask-turn" bryn.id
 "On Dock Leaf, Orla says she wants to turn the edge of her cloth without letting the other edge slip. Asha asks whether she may watch the reverse when Orla chooses to show it. Bryn manages the staff Mirror Embroidery Shop and offers to bring its Work Rail clip outside, but first asks Orla whether a separate spare cloth would be a good way to try it."
 "Bryn offered a spare-cloth check before touching Orla's cloth." :pattern "ask ?thing about the cloth turn")
 (Beat "agree" "agree-practice" orla.id
 "Orla agrees to a test on a separate spare cloth. ‘Please ask again before the clip touches mine,’ she says. Bryn agrees. Asha says she can turn the spare edge slowly while Bryn watches the clip. The shop and its work rail are staff places; agreeing to the public test does not invite anyone into the shop or give away its clip."
 "Orla agreed to a spare-cloth test, with a separate choice for her cloth." :after #("ask") :pattern "agree to the spare test with ?thing")
 (Beat "bring" "bring-clip" bryn.id
 "Bryn goes into the staff shop and brings out the actual red Work Rail spring clip. They set it at a rest on the public table beside a separate spare cloth. Orla sets her own cloth nearby with its reverse face down, and Asha waits. Bryn may shift the shop clip; Orla, Asha and the visitor cannot take it away. The clip has not touched either cloth yet."
 "The actual clip, spare cloth and Orla's face-down cloth are at the public table." :after #("agree") :pattern "bring the work clip with ?thing" :reveal #(#(table road.id) #(rest table) #(clip.id rest) #(practice table) #(work table) #(hidden work) #(mark hidden) #(stand table) #(hand table)))
 (Beat "fit-practice" "fit-practice" bryn.id
 "Bryn places the actual shop clip on the near edge of the separate spare cloth, holding it to the public table. Asha checks that the other edge is free to turn. Orla's own cloth stays separate and face down. The group pauses to inspect the fitted clip before Asha moves the spare cloth."
 "The clip holds the spare cloth; the turn has not happened." :after #("bring") :pattern "clip the spare cloth with ?thing" :reveal #(#(clip.id practice)))
 (Beat "turn-practice" "turn-practice" asha.id
 "Asha slowly turns the free edge of the spare cloth while Bryn watches the clipped edge. The near edge stays where the clip holds it during this short turn. Asha leaves the spare cloth turned for inspection. This check concerns this spare cloth and this gentle movement; it does not prove that the clip is suitable for every fabric."
 "Asha turned the spare cloth and the clipped edge stayed in place." :after #("fit-practice") :pattern "turn the spare cloth with ?thing" :reveal #(#(practice-turn practice)))
 (Beat "release-practice" "release-practice" bryn.id
 "Bryn releases the actual clip from the spare cloth and sets it back at the public rest. Asha sets the spare cloth aside. Orla's own cloth remains face down and has not been clipped. Bryn asks whether Orla wants to see the reverse before deciding how to hold her own edge."
 "Bryn released the tested clip; Orla's own cloth remains separate." :after #("turn-practice") :pattern "release the spare cloth with ?thing" :reveal #(#(clip.id rest) #(practice table)))
 (Beat "show-first" "show-first" orla.id
 "Orla lifts the reverse edge of her own cloth for Asha and Bryn. A small round mark is visible on the reverse. Asha says she can see it now. Orla holds the edge up so the group can inspect the actual mark before she puts it face down again. Bryn has not placed the shop clip on Orla's cloth."
 "Orla holds the reverse up and Asha sees the mark." :after #("release-practice") :pattern "show the reverse briefly with ?thing" :reveal #(#(turned work) #(mark turned)))
 (Beat "cover-first" "cover-first" orla.id
 "Orla lays the edge face down again, covering the small round mark. Asha says she remembers seeing it but cannot see it through the cloth now. Bryn has not placed the shop clip on Orla's cloth."
 "The reverse mark is covered again after Asha saw it." :after #("show-first") :pattern "cover the reverse again with ?thing" :reveal #(#(mark hidden)))
 (Beat "offer" "offer-holds" bryn.id
 "Bryn offers two ways to make the actual turn. With Orla's agreement they can fit the tested clip to her cloth and let her turn the free edge, or return the clip to the staff rail while Orla holds her own near edge by hand. Asha says she can watch either movement. Orla asks for a moment to decide; her cloth remains face down."
 "Orla may choose the shop clip or her own hand for the actual turn." :after #("cover-first") :pattern "ask ?thing about the cloth holds")
 (Beat "choose-clip" "choose-clip" orla.id
 "Orla chooses to use the clip on her own cloth. ‘The spare check showed me how you will place it,’ she says. Bryn agrees to use the clear edge she indicates. The clip remains at the rest and her cloth is still face down; choosing has not fitted the clip or turned the fabric yet."
 "Orla chose the clip; the cloth and clip have not yet moved." :after #("offer") :group "plan" :pattern "choose the clip hold with ?thing")
 (Beat "fit-work" "fit-work" bryn.id
 "Bryn moves the actual shop clip from its public rest to the clear near edge of Orla's own cloth. Orla checks the placement and says she is ready. The reverse is still face down and its mark remains hidden. Asha can inspect the clipped edge before Orla actually turns the free edge."
 "The clip is fitted to Orla's cloth; the turn has not happened." :after #("choose-clip") :pattern "clip orlas cloth with ?thing" :reveal #(#(clip.id work)))
 (Beat "turn-clipped" "turn-clipped" orla.id
 "Orla turns the free edge of her actual cloth while Bryn watches the clip. The held edge stays at the public work place and the reverse face turns up. Asha sees the same small round mark she saw during the brief look. They leave the cloth at the table with the clip holding its near edge, so the finished position can be checked."
 "Orla turned her cloth while the actual clip held the edge." :after #("fit-work") :pattern "turn the clipped cloth with ?thing" :reveal #(#(mark turned) #(turned work)))
 (Beat "finish-clip" "finish-clip" asha.id
 "Asha points to the round mark now visible on Orla's turned cloth. She remembers the earlier brief look and can see it again after the turn. Bryn stays with the shop clip at the public table and will return it to the staff rail after this supervised check. Orla has a held edge, not a promise about any other cloth."
 "The clip holds Orla's turned cloth for the public check." :after #("turn-clipped") :pattern "finish the clipped turn with ?thing")
 (Beat "choose-hand" "choose-hand" orla.id
 "Orla chooses to hold the near edge herself. ‘The spare test was useful, but I can feel where my own cloth wants to move,’ she says. Bryn agrees to return the shop clip to its staff rail. For now the clip is still at its public rest and Orla's cloth remains face down; the choice has not moved either object."
 "Orla chose her hand; the clip has not yet been returned." :after #("offer") :group "plan" :pattern "choose the hand hold with ?thing")
 (Beat "return-clip" "return-clip" bryn.id
 "Bryn carries the actual shop clip from the public rest back into the staff embroidery shop and returns it to the Work Rail. They come outside again. Orla places her hand at the marked holding place beside her still face-down cloth. Asha waits for the actual turn; the reverse mark is not visible yet."
 "The clip is back at the staff rail; Orla has not turned her cloth." :after #("choose-hand") :pattern "return the work clip with ?thing" :reveal #(#(clip.id rail.id) #(orla.id hand)))
 (Beat "turn-hand" "turn-hand" orla.id
 "Orla holds the near edge of her actual cloth and turns the free edge with her other hand. Asha sees the same small round reverse mark she saw during the brief look. Orla keeps holding her own turned cloth at the public table. The shop clip remains at its staff rail; no one claims it is holding this edge."
 "Orla turned and holds her own cloth; the shop clip stays inside." :after #("return-clip") :pattern "turn the hand held cloth with ?thing" :reveal #(#(work hand) #(mark turned) #(turned work)))
 (Beat "finish-hand" "finish-hand" asha.id
 "Asha points to the round mark on Orla's turned cloth, now held by Orla. She remembers the earlier brief view and can see the mark again. Bryn has returned the actual shop clip to the staff Work Rail. Orla says the spare test helped her decide, even though she chose to use her hand for her own cloth."
 "Orla holds her turned cloth and the shop clip is back inside." :after #("turn-hand") :pattern "finish the hand turn with ?thing")
 (Beat "detail-shop" "detail-shop" bryn.id
 "Bryn manages the staff Mirror Embroidery Shop and its staff Work Rail. The red spring clip belongs to the shop and normally stays at the rail. Bryn may take or shift it; Orla, Asha and a visitor cannot simply carry it away. Bryn brought it to the public table for a supervised test. The staff shop remains closed to visitors."
 "Bryn explained the staff boundary and the shop clip." :after #("bring") :pattern "ask ?thing about the staff rail")
 (Beat "detail-test" "detail-test" asha.id
 "Asha says she turned the separate spare cloth slowly while the actual shop clip held its near edge. She saw the edge stay in place during that small movement. Bryn then released the clip and put it at the rest. The result is about that spare and that turn, not a guarantee about all fabric or a decision about Orla's own cloth."
 "Asha described the actual spare-cloth turn." :after #("release-practice") :pattern "ask ?thing about the spare test")
 (Beat "detail-memory" "detail-memory" asha.id
 "Asha says Orla briefly lifted the reverse edge and she saw a small round mark. Orla then put the edge face down, hiding it again. Asha could remember the earlier view without claiming to see through the cloth. Asha can compare a later visible view with what she saw before."
 "Asha distinguished her earlier view from the covered reverse." :after #("cover-first") :pattern "ask ?thing what she remembers")
 (Beat "detail-choice" "detail-choice" orla.id
 "Orla compares the two holds. The actual shop clip can hold the near edge while she turns the free edge, if she agrees to its placement. Her own hand can hold the edge while Bryn returns the clip. Both plans turn her actual cloth; the separate spare test does not make the choice for her. She wanted to feel free to choose after watching the clip work."
 "Orla compared the clip and hand holds." :after #("offer") :pattern "ask ?thing about choosing a hold")
 (Beat "detail-permission" "detail-permission" orla.id
 "Orla says she agreed first to a test on spare cloth, not automatically to a clip on her own piece. Bryn asked again before fitting anything to her cloth. Asha was invited to see the reverse briefly. Orla keeps control of her own piece while Bryn keeps responsibility for the shop clip. Watching a public test does not give the visitor either object."
 "Orla described the separate promises." :after #("offer") :pattern "ask ?thing about the cloth permission")
 (Beat "detail-clip" "detail-clip" bryn.id
 "Bryn says the red Work Rail clip belongs to the shop. They moved the actual clip to a separate spare cloth and watched Asha turn it. They can shift it to Orla's cloth with her agreement or return it to the staff rail. The visitor cannot take it, and the result on the spare does not itself establish a result on Orla's fabric."
 "Bryn described the supervised clip test." :after #("release-practice") :pattern "ask ?thing about the work clip")
 (Beat "detail-reverse" "detail-reverse" asha.id
 "Asha remembers a small round mark on Orla's reverse from the brief view. She knows it was hidden again when Orla put the edge face down. After an actual turn she can look again, but a decision to turn is not the same as a new view. Her observation says what she saw, not who made the mark or what it means."
 "Asha described the reverse mark." :after #("cover-first") :pattern "ask ?thing about the reverse mark")
 (Beat "detail-edge" "detail-edge" orla.id
 "Orla says she wants the near edge to stay in place while the free edge turns. She can choose a clear place for the shop clip or use her own hand. Turning slowly lets Asha and Bryn observe the actual movement. A choice of hold does not by itself turn the cloth; the free edge must be moved as a separate action."
 "Orla described the two edges." :after #("offer") :pattern "ask ?thing about the cloth edge")
 (Beat "detail-table" "detail-table" bryn.id
 "Bryn points to the public table, the rest for the shop clip and the stand for the turned cloth. The separate spare and Orla's piece have different owners and jobs in the test. Bryn brought the shop clip outside rather than opening the staff Work Rail to visitors. The positions make it possible to inspect the clip before and after a move."
 "Bryn described the public work table." :after #("bring") :pattern "ask ?thing about the work table")
 (Beat "detail-observation" "detail-observation" asha.id
 "Asha says an observed turn and a remembered earlier look are different pieces of information. She saw Orla's reverse only when Orla deliberately lifted it, and can watch the actual turn Orla chooses. She will not say she can see a covered mark before it is shown. The spare cloth test also remains separate from the result on Orla's own piece."
 "Asha described what the group can observe." :after #("cover-first") :pattern "ask ?thing about watching the turn")
 ) :rooms [road.id shop.id] :closed [shop.id] :cast {bryn.id road.id orla.id road.id asha.id road.id}
 :props {rail.id shop.id clip.id rail.id table None rest None practice None practice-turn None work None hidden None mark None turned None stand None hand None note None}
 :local {rail.id (Entity "feature" "the staff Work Rail" #("work rail" "rail") "The staff rail inside Mirror Embroidery Shop.") table (Entity "feature" "the public cloth table" #("cloth table" "table") "A work table on Dock Leaf for this supervised test.") rest (Entity "feature" "the public clip rest" #("clip rest" "rest") "A rest for the shop clip during the test.") practice (Entity "feature" "the spare practice cloth" #("spare cloth" "practice cloth") "A separate spare cloth for the gentle turn.") practice-turn (Entity "feature" "the turned spare edge" #("turned spare edge") "The spare edge Asha turned during the check.") work (Entity "feature" "Orla's cloth" #("orla cloth" "cloth") "Orla's own cloth for the turn.") hidden (Entity "feature" "the covered reverse face" #("covered reverse") "The covered reverse of Orla's cloth.") mark (Entity "feature" "the reverse mark" #("reverse mark" "mark") "A small round mark on the reverse of Orla's cloth.") turned (Entity "feature" "the turned reverse face" #("turned reverse") "The reverse face after Orla's turn.") stand (Entity "feature" "the public cloth stand" #("cloth stand" "stand") "A place for the cloth during the check.") hand (Entity "feature" "the hand holding place" #("holding place") "A public place for Orla to hold her cloth.") note (Entity "feature" "the cloth note" #("cloth note") "A separate note about the cloth test.")}
 :fixtures [rail.id clip.id table rest practice practice-turn work hidden mark turned stand hand note] :open-holders {table "on" rest "on" practice "on" work "on" turned "on" stand "on" hand "on"} :aliases {clip.id #("work clip" "shop clip") bryn.id #("bryn") orla.id #("orla") asha.id #("asha")}
 :answers {"where is the work clip" clip-answer "what did orla choose" choice-answer "what happened in the spare test" test-answer "what can asha see on the reverse" mark-answer "where is orlas cloth" (fn [w] (at-item w work))} :village v))
(defclass WorkClipTurn [story-type]
 (defn here? [self id] (cond (and (= id mark) (= (.get self.positions mark) hidden)) False (and (= id hidden) (= (.get self.positions mark) turned)) False (and (= id turned) (not (= (.get self.positions mark) turned))) False True (.here? (super) id)))
 (defn description [self id] (cond (and (= id work) (or (in "turn-clipped" self.story) (in "turn-hand" self.story))) "Orla's cloth is turned, with a small round reverse mark visible." (and (= id work) (= (.get self.positions mark) turned)) "Orla holds up the reverse edge; its small round mark is visible." (and (= id work) (in "bring" self.story)) "Orla's cloth is face down; its reverse is hidden." True (.description (super) id))))
(setv story-type WorkClipTurn)
(setv common #("ask bryn about the cloth turn" "agree to the spare test with orla" "bring the work clip with bryn" "clip the spare cloth with bryn" "turn the spare cloth with asha" "release the spare cloth with bryn" "show the reverse briefly with orla" "cover the reverse again with orla" "ask bryn about the cloth holds"))
(setv walkthroughs {"finish-clip" (+ common #("choose the clip hold with orla" "clip orlas cloth with bryn" "turn the clipped cloth with orla" "finish the clipped turn with asha")) "finish-hand" (+ common #("choose the hand hold with orla" "return the work clip with bryn" "turn the hand held cloth with orla" "finish the hand turn with asha"))})
(setv optional-walkthroughs {"finish-clip" (+ common #("ask bryn about the staff rail" "ask asha about the spare test" "ask asha what she remembers" "ask orla about choosing a hold" "ask orla about the cloth permission" "ask bryn about the work clip" "ask asha about the reverse mark" "ask orla about the cloth edge" "ask bryn about the work table" "ask asha about watching the turn" "choose the clip hold with orla" "clip orlas cloth with bryn" "turn the clipped cloth with orla" "finish the clipped turn with asha"))})
(when (and (= __name__ "__main__") (in "--play" sys.argv)) (play-connected story-type))
