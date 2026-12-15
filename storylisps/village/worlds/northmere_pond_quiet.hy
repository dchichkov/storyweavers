"A family changes a practice plan after a sound test."
(import sys)
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story play-connected at-item])
(setv v (Village) home (v.fact "northmere-27-basin-edge") road (v.one home.id "street") aled (v.fact "aled-pond") irma (v.fact "irma-pond") luka (v.fact "luka-pond") doormat (v.fact "northmere-27-basin-edge-doormat")
 box "pond-quiet-box" soft "pond-quiet-soft-stick" hard "pond-quiet-hard-stick" near "pond-quiet-near" far "pond-quiet-far" rest "pond-quiet-rest" card "pond-quiet-card" quiet-note "pond-quiet-soft-note" later-note "pond-quiet-later-note" test-note "pond-quiet-test-note")
(assert (= "family" (get home.fields "access")))
(assert (in aled.id (home.targets "residents")))
(assert (in irma.id (home.targets "residents")))
(assert (in luka.id (home.targets "residents")))
(assert (= aled.id (luka.one "parent")))
(assert (= irma.id (aled.one "parent")))
(assert (= home.id (doormat.one "owner")))
(assert (not (doormat.allowed? "shift" luka.id)))
(defn sound-answer [w] (cond (in "test-soft" w.story) "Irma heard the firm taps clearly from her reading place; the soft taps were quieter and she could continue reading during the short test." (in "test-firm" w.story) "Irma heard the firm taps clearly; the soft taps have not yet been tried." True "The two tap sounds have not yet been tested from Irma's reading place."))
(defn agreement-answer [w] (cond (in "finish-soft" w.story) "Luka practices soft taps now while Irma reads; either can ask to pause." (in "finish-later" w.story) "Luka puts the box down for now and will practice firm taps after Irma's reading time." (in "choose-soft" w.story) "The soft practice plan is chosen; the final check remains." (in "choose-later" w.story) "The later practice plan is chosen; the final check remains." True "The family has not yet chosen a practice plan."))
(defn need-answer [w] (if (in "ask-irma" w.story) "Irma wants a short quiet reading time and is willing to test a quieter practice sound." "Irma has not yet described her reading need."))
(setv story-type (connected-story "A Quiet Turn at Home" road.id
 "Luka wants to practice a short box pattern outside 27 Basin Edge. Irma has planned a quiet reading time at the same part of the front path. Aled invites them to test what she can actually hear, then agree whether Luka will use a softer sound now or wait for a later turn. The family home remains private."
 "Hear both needs, test the sounds from Irma's place, and help the family agree on a plan."
 {"finish-soft" #("finish-soft" "Luka practices soft taps while Irma reads nearby.") "finish-later" #("finish-later" "Luka leaves the box at rest until after Irma's reading time.")}
 #(
 (Beat "ask-aled" "ask-aled" aled.id
 (+ "Aled, Irma and Luka live at " (get home.fields "address") ". Their home is for family; they bring the short discussion to the public side of the front path. Aled says Luka planned to practice while Irma planned to read nearby. ‘Let us ask each other what we need before deciding that either plan must disappear,’ he says. The house door remains closed to the visitor.")
 "Aled asks the family to compare the practice and reading needs outside." :pattern "ask ?thing about the plans")
 (Beat "ask-luka" "ask-luka" luka.id
 "Luka shows a small box and says he wants to practice a short pattern. His first plan was to use the firm stick immediately, but he did not know Irma wanted quiet reading time. ‘I can try a softer stick or wait if that sound still bothers her,’ he says. Aled agrees to listen before deciding for him. Luka keeps the box until they check the space."
 "Luka wants to practice and can test a softer sound or wait." :after #("ask-aled") :pattern "ask ?thing about the box" :reveal #(#(box luka.id)))
 (Beat "ask-irma" "ask-irma" irma.id
 "Irma says she wants a short time to read without a firm tapping sound beside her. She is willing to try a quieter sound and say whether she can still follow the words. ‘Please ask me after I try, rather than assume I will mind or assume I will not,’ she says. Luka agrees that either person can ask to pause if the shared plan stops working."
 "Irma wants quiet reading and agrees to test a softer sound." :after #("ask-luka") :pattern "ask ?thing about reading")
 (Beat "check-path" "check-path" aled.id
 "Aled checks a small practice place and a reading place beside the front path. Irma can sit at the reading place while Luka stands at the practice mark, and a neighbor can still pass to the family door. The home doormat is fixed at its place and cannot be shifted or taken; it is not a box mat. Aled places a separate resting board beside the practice mark."
 "The checked places leave the family route and fixed doormat clear." :after #("ask-irma") :pattern "check the front path with ?thing" :reveal #(#(near road.id) #(far road.id) #(rest road.id) #(test-note road.id)))
 (Beat "prepare-test" "prepare-test" luka.id
 "Luka sets his box on the separate resting board and shows a firm stick and a soft stick. Irma takes her reading place with her own page. Aled stands beside the path and asks Luka to use the same short pattern for both tests. They agree Irma can stop either test at once and will say what she actually hears from her place."
 "The box and two sticks are ready; Irma can stop either test." :after #("check-path") :pattern "prepare the sound test with ?thing" :reveal #(#(box rest) #(hard luka.id) #(soft luka.id) #(irma.id far) #(luka.id near)))
 (Beat "test-firm" "test-firm" luka.id
 "Luka gives the box the short pattern with the firm stick and stops. From her reading place Irma says she hears the taps clearly and lost her place on the page during that brief try. Luka puts the firm stick beside the box. Aled records FIRM TAPS HEARD on the test note, without claiming that every listener or every distance would hear the same thing."
 "Irma heard the firm taps and lost her place during this short test." :after #("prepare-test") :pattern "test the firm taps with ?thing" :reveal #(#(hard rest)))
 (Beat "test-soft" "test-soft" luka.id
 "Luka uses the soft stick for the same short pattern and stops. Irma listens from the same reading place, then reads a sentence while he repeats the quiet pattern once. She says she can follow the words during this short try and would like the right to ask for a pause later. Luka agrees. Aled records SOFT TAPS WORKED FOR THIS TRY beside the firm result."
 "Irma could continue reading during this short soft-tap test." :after #("test-firm") :pattern "test the soft taps with ?thing" :reveal #(#(soft rest)))
 (Beat "compare-results" "compare-results" irma.id
 "Irma compares what she actually heard. The firm taps interrupted her reading; the softer taps let her follow a sentence during the short test. She does not promise that the soft sound will work indefinitely. Luka says he can stop when asked and switch to the later plan if she needs quiet. Aled keeps both test results distinct from the final family agreement."
 "The short tests differ, and Irma can still request a pause later." :after #("test-soft") :pattern "compare the sounds with ?thing")
 (Beat "check-time" "check-time" aled.id
 "Aled checks how long Irma wants for her reading and when Luka can practice if they choose to wait. Irma names a short reading interval; Luka can practice firm taps afterward. Aled writes the order on a separate card and reads it back to both. He does not claim the later practice has happened, and the family can change the agreement by talking again."
 "The family has a possible reading-first order and a later practice time." :after #("compare-results") :pattern "check the later turn with ?thing" :reveal #(#(card road.id)))
 (Beat "discuss-plans" "discuss-plans" luka.id
 "Luka compares the options with Irma. He can practice the tested soft pattern now while she reads, with either person able to ask for a pause. Or he can put the box at rest and wait until her reading interval is over before using the firm stick. Irma agrees to either plan after the short test. Aled asks them to choose together and name what will happen now."
 "The family can choose soft practice now or a reading-first turn." :after #("check-time") :pattern "discuss the two plans with ?thing")
 (Beat "choose-soft" "choose-soft" luka.id
 "Luka and Irma choose the soft practice now. Luka takes the soft stick and leaves the firm one on the resting board. Irma keeps her reading place and agrees to say PAUSE if she loses her place. Aled writes SOFT NOW, PAUSE IF ASKED on a note beside the box. The family will check the arrangement once more before the visit ends."
 "Luka chooses soft practice now; the firm stick stays at rest." :after #("discuss-plans") :group "choice" :pattern "choose soft practice with ?thing" :reveal #(#(soft luka.id) #(quiet-note rest)))
 (Beat "finish-soft" "finish-soft" irma.id
 "Luka plays the short soft pattern once while Irma reads at her place. She says she can follow her sentence and knows she can ask for a pause later. Aled checks the front path and fixed doormat remain clear. Luka puts the soft stick on the practice mark within reach between patterns; the box and soft-plan note remain on the resting board. No one claims the plan will work for every length of time."
 "Luka practiced softly and Irma confirmed the shared plan for this moment." :after #("choose-soft") :group "ending" :pattern "finish the soft plan with ?thing" :reveal #(#(soft near)))
 (Beat "choose-later" "choose-later" luka.id
 "Luka and Irma choose the reading-first plan. Luka places the box and both sticks on the separate resting board and agrees to wait until Irma says her reading interval is over. Aled puts the written order beside them: READ FIRST, FIRM PRACTICE LATER. The current quiet time begins; the later practice has not happened."
 "The box and sticks are at rest during Irma's reading time." :after #("discuss-plans") :group "choice" :pattern "choose the later practice with ?thing" :reveal #(#(box rest) #(hard rest) #(soft rest) #(later-note rest)))
 (Beat "finish-later" "finish-later" irma.id
 "Irma begins reading at her checked place while Luka leaves the box and sticks on the resting board. She thanks him for waiting and says she will tell him when her short reading interval is over. Aled checks the written order and the clear front path. The family has agreed on the later firm practice, but nobody says it has occurred yet."
 "Irma reads now and Luka's box remains at rest for the later turn." :after #("choose-later") :group "ending" :pattern "finish the later plan with ?thing")
 (Beat "ask-home" "ask-home" aled.id
 "Aled points out the family house and its fixed doormat. The visitor can help the family talk from the public side but cannot enter the home. Luka may use his separate box and resting board; nobody may shift the house doormat to make room for them. The checked practice and reading places leave a clear route to the door."
 "The family home stays closed and the fixed doormat stays in place." :after #("ask-aled") :pattern "ask ?thing about the house")
 (Beat "ask-box" "ask-box" luka.id
 "Luka shows the small box and the two sticks. He wants to practice the same pattern with each for a fair short comparison, not make the firm one longer or the soft one shorter. Irma can ask him to stop if either test interrupts her. He will keep the box in his care and put the sticks on the separate resting board between tries."
 "Luka will test the same short pattern and stop if Irma asks." :after #("prepare-test") :pattern "ask ?thing about the sticks")
 (Beat "ask-firm" "ask-firm" irma.id
 "Irma describes the firm-tap test: she heard the short pattern clearly and lost her place on the page. That is what happened from her reading place during that try. She does not say the box is bad or that nobody can read near it. Luka agrees that the family can use her observation to decide when and how to practice."
 "Irma reports her actual response to the firm-tap test." :after #("test-firm") :pattern "ask ?thing about the firm test")
 (Beat "ask-soft" "ask-soft" irma.id
 "Irma describes the soft-tap test: she followed one sentence during the quiet pattern. She says this short observation does not promise that every later reading will be easy. Luka accepts her request to be able to say PAUSE. Aled says the family can check again or change plans without treating the test as a rule for everyone."
 "Irma could read during the short soft test and keeps the right to pause." :after #("test-soft") :pattern "ask ?thing about the soft test")
 (Beat "ask-time" "ask-time" aled.id
 "Aled reads the possible order on the separate card: Irma's short reading interval first, then Luka's firm practice. Luka says that is a workable later plan, not a claim that either event has already finished. Irma agrees to tell him when she is done. If they choose soft practice now instead, both can still ask for a pause and revise the plan together."
 "The time card describes an available order, not a completed later practice." :after #("check-time") :pattern "ask ?thing about the time card")
 (Beat "ask-pause" "ask-pause" luka.id
 "Luka says PAUSE is a request to stop the pattern, and does not mean his playing is wrong. Irma can use it if the soft sound becomes hard to ignore, and Luka can ask for a pause too. Aled suggests they check the route before starting again. The later-practice plan remains available if they decide the shared soft plan no longer works."
 "Either person can request a pause during the shared soft plan." :after #("discuss-plans") :pattern "ask ?thing about the pause")
 ) :rooms [road.id home.id] :closed [home.id] :cast {aled.id road.id irma.id road.id luka.id road.id} :props {doormat.id home.id box None soft None hard None near None far None rest None card None quiet-note None later-note None test-note None}
 :local {box (Entity "item" "Luka's small box" #("box") "A small box Luka uses for a short pattern.") soft (Entity "item" "soft stick" #("soft stick") "A soft stick for the quieter tested pattern.") hard (Entity "item" "firm stick" #("firm stick") "A firm stick that made the clear tapping sound in the first test.") near (Entity "feature" "practice mark" #("practice mark") "Luka's checked place beside the front path.") far (Entity "feature" "reading place" #("reading place") "Irma's checked place for a short reading time.") rest (Entity "feature" "box resting board" #("resting board") "A separate board for the box and sticks between turns.") card (Entity "item" "possible turn card" #("time card") "The possible order: Irma reads first, then Luka practices firm taps.") quiet-note (Entity "item" "soft practice note" #("soft note") "SOFT NOW, PAUSE IF ASKED.") later-note (Entity "item" "later practice note" #("later note") "READ FIRST, FIRM PRACTICE LATER.") test-note (Entity "item" "sound test note" #("test note") "The firm and soft sounds were checked from Irma's place.")}
 :fixtures [doormat.id box soft hard near far rest card quiet-note later-note test-note] :open-holders {near "on" far "on" rest "on"} :aliases {aled.id #("aled") irma.id #("irma") luka.id #("luka") doormat.id #("doormat")} :answers {"sound tests" sound-answer "agreement" agreement-answer "reading need" need-answer "where is the box" (fn [w] (at-item w box)) "where is the soft stick" (fn [w] (at-item w soft))} :village v))
(setv entry-room road.id anchor-facts #("northmere-27-basin-edge" "northmere-27-basin-edge-doormat" "aled-pond" "irma-pond" "luka-pond" "basin-edge"))
(setv walkthroughs {"finish-soft" #("ask aled about the plans" "ask luka about the box" "ask irma about reading" "check the front path with aled" "prepare the sound test with luka" "test the firm taps with luka" "test the soft taps with luka" "compare the sounds with irma" "check the later turn with aled" "discuss the two plans with luka" "choose soft practice with luka" "finish the soft plan with irma") "finish-later" #("ask aled about the plans" "ask luka about the box" "ask irma about reading" "check the front path with aled" "prepare the sound test with luka" "test the firm taps with luka" "test the soft taps with luka" "compare the sounds with irma" "check the later turn with aled" "discuss the two plans with luka" "choose the later practice with luka" "finish the later plan with irma")})
(setv optional-walkthroughs {"finish-later" #("ask aled about the plans" "ask aled about the house" "ask luka about the box" "ask irma about reading" "check the front path with aled" "prepare the sound test with luka" "ask luka about the sticks" "test the firm taps with luka" "ask irma about the firm test" "test the soft taps with luka" "ask irma about the soft test" "compare the sounds with irma" "check the later turn with aled" "ask aled about the time card" "discuss the two plans with luka" "ask luka about the pause" "choose the later practice with luka" "finish the later plan with irma")})
(when (and (= __name__ "__main__") (in "--play" sys.argv)) (play-connected story-type))
