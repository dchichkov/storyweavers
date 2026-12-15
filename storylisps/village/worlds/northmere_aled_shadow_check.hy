"Aled changes his mind after moving one actual card between a light and a screen."
(import sys)
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story play-connected at-item])
(setv v (Village) aled (v.fact "aled-pond") luka (v.fact "luka-pond") kim (v.fact "kim-ross") home (v.one aled.id "home") road (v.one home.id "street") pencil (v.fact "aled-pond-pencil") table "aled-shadow-table" lamp "aled-shadow-lamp" near "aled-shadow-near" far "aled-shadow-far" screen "aled-shadow-screen" card "aled-shadow-card" paper "aled-shadow-paper" small "aled-shadow-small" large "aled-shadow-large" small-note "aled-shadow-small-note" large-note "aled-shadow-large-note" small-outline "aled-shadow-small-outline" large-outline "aled-shadow-large-outline" result-note "aled-shadow-result-note")
(assert (= "family" (get home.fields "access")))
(assert (in luka.id (aled.targets "child")))
(assert (in kim.id (aled.targets "neighbor")))
(assert (= aled.id (pencil.one "owner")))
(assert (= home.id (pencil.one "kept-at")))
(assert (pencil.allowed? "shift" aled.id))
(assert (not (pencil.allowed? "take" luka.id)))
(setv shade-sample "aled-spare-shade-shape"
      shade-detail "Kim's spare square of stiff paper from the light test. She gave it to the visitor for checking what a shadow covers.")
(defn position-answer [w] (cond (= (.get w.positions card) near) "The same paper shape is at the checked near-light place." (= (.get w.positions card) far) "The same paper shape is at the checked far-from-light place." True "The paper shape has not yet been placed between the lamp and screen."))
(defn shadow-answer [w] (cond (= (.get w.positions large) screen) "The larger shadow is visible on the screen while the actual card is at the near-light place." (= (.get w.positions small) screen) (if (in "check-near" w.story) "The smaller shadow is visible on the screen while the actual card is at the far-from-light place." "The first shadow is visible on the screen while the actual card is at the far-from-light place; the near-place check remains.") True "No checked shadow is now marked on the screen."))
(defn belief-answer [w] (cond (in "compare" w.story) "Aled first thought the larger shadow needed a larger shape. Seeing the same card moved between checked places, he changed his mind for this setup." (in "ask-aled" w.story) "Aled expects that a larger shadow would mean the paper shape itself is larger; he has not yet compared the same shape at both places." True "Aled has not yet stated what he expects."))
(defn plan-answer [w] (cond (in "finish-small" w.story) "Aled drew the smaller shadow on Luka's paper as Luka pointed; the card remains at the far-from-light place." (in "finish-large" w.story) "Aled drew the larger shadow on Luka's paper as Luka pointed; the card remains at the near-light place." (in "set-small" w.story) "The card is at the far place and the smaller shadow is visible; the tracing remains." (in "set-large" w.story) "The card is at the near place and the larger shadow is visible; the tracing remains." (in "choose-small" w.story) "Luka chose the smaller outline, but the card is still at the near place." (in "choose-large" w.story) "Luka chose the larger outline; the card is already at the near place, and the tracing remains." True "Luka has not yet chosen an outline to trace."))
(setv story-type (connected-story "The Same Shape in the Light" road.id
 "Aled expects a larger shadow to require a larger paper shape. Outside his family home, Luka and neighbor Kim suggest testing one actual card at two positions between the same lamp and screen. The visible shadow changes when the card moves. Aled revises his idea, and Luka chooses a small or large outline to trace from the checked setup."
 "Move the same paper shape between two checked places, compare its visible shadows, and trace the chosen outline."
 {"finish-small" #("finish-small" "Aled draws the smaller shadow for Luka with the card farther from the lamp.") "finish-large" #("finish-large" "Aled draws the larger shadow for Luka with the card nearer the lamp.")}
 #(
 (Beat "ask-aled" "ask-aled" aled.id
 "Aled meets his child Luka and neighbor Kim outside 27 Basin Edge. Luka wants an outline for a paper picture. Aled suggests making a larger paper shape if Luka wants a larger shadow on a screen. ‘I think the shadow tells us which shape is larger,’ he says. Kim asks whether the same shape could be tried in different places before anyone cuts another piece. The family home remains closed to the visitor."
 "Aled expects a larger shadow to require a larger paper shape." :pattern "ask ?thing about the shadow")
 (Beat "ask-luka" "ask-luka" luka.id
 "Luka says he would like to trace a shadow onto his own blank paper. He has only one small paper shape for the test and does not want it cut. ‘Can the same shape give me a choice?’ he asks. Aled offers to bring his own pencil and keep it under his care while Luka points to the outline. Kim says they can compare actual shadows before choosing."
 "Luka wants an outline without cutting his one paper shape." :after #("ask-aled") :pattern "ask ?thing about the outline")
 (Beat "ask-kim" "ask-kim" kim.id
 "Kim proposes a small lamp fixed at one end of an outside table and a paper screen fixed at the other. They can hold the same card between them at two marked places, then check the shadow on the same screen. She asks Aled not to move the lamp or screen between checks. Aled agrees the comparison could answer his question about this particular setup."
 "Kim suggests moving the same card while the lamp and screen stay fixed." :after #("ask-luka") :pattern "ask ?thing about the test")
 (Beat "ask-belief" "ask-belief" aled.id
 "Aled says what he expects before trying: if the shadow is larger, he thinks the paper shape must itself be larger. Luka repeats that they will use only one shape. Aled agrees to keep that prediction separate from what the group actually sees. He is willing to change his mind if the same card makes different outlines when moved."
 "Aled predicts that a larger shadow needs a larger shape." :after #("ask-kim") :pattern "ask ?thing what he expects")
 (Beat "set-table" "set-table" aled.id
 "Aled sets a small outside table, a fixed shaded lamp, a separate screen and Luka's blank tracing paper. He marks one card place nearer the lamp and another farther from it. Luka's single paper shape starts on the table, outside the light path. Aled brings his own pencil from the family home and keeps it himself; he may shift or lend it, while Luka may not take it without his agreement."
 "One actual paper shape, two marked places and a fixed lamp and screen are ready." :after #("ask-belief") :pattern "set the light table with ?thing" :reveal #(#(table road.id) #(lamp table) #(near table) #(far table) #(screen table) #(paper screen) #(card table) #(pencil.id aled.id)))
 (Beat "check-places" "check-places" kim.id
 "Kim points out the actual fixed lamp and screen. The near place is closer to the lamp; the far place is closer to the screen. She checks that the single paper shape fits at either place without moving the lamp or screen. Luka keeps his tracing paper clear. They have not yet placed the card in the light path or observed either shadow."
 "The one shape fits at both marked places; no shadow has been checked." :after #("set-table") :pattern "check the two light places with ?thing")
 (Beat "set-far" "set-far" luka.id
 "Luka places his actual paper shape upright at the far-from-light place, closer to the screen. The lamp and screen remain fixed, and Aled keeps the pencil. Kim asks everyone to look at the placement before turning the lamp on. The group has not yet checked a shadow; there is still only one card."
 "The single paper shape is at the far place before the lamp is switched on." :after #("check-places") :pattern "place the shape at the far place with ?thing" :reveal #(#(card far)))
 (Beat "light-far" "light-far" kim.id
 "Kim switches on the fixed lamp. On the screen, the actual card casts a small clear shadow. Luka points to its edge; Aled checks that the card remains at the far place. Kim leaves the light on and the shadow visible for inspection. Aled writes FAR PLACE: FIRST SHADOW on a separate note, but has not yet tried the near place."
 "The first shadow is visible from the far place." :after #("set-far") :pattern "light the far shape with ?thing" :reveal #(#(small screen) #(small-note table)))
 (Beat "move-near" "move-near" luka.id
 "Luka moves the actual paper shape from the far place to the near-light place. The lamp remains on, and neither lamp nor screen moves. The earlier small shadow disappears from the screen as the same shape moves; a larger shadow now appears. Kim asks everyone to inspect the new position and shadow before Aled draws any conclusion."
 "The card is near the lamp and its larger shadow has replaced the smaller one." :after #("light-far") :pattern "move the shape to the near place with ?thing" :reveal #(#(card near) #(small None) #(large screen)))
 (Beat "check-near" "check-near" aled.id
 "Aled checks the actual near place, the unchanged paper shape and the larger shadow on the same screen. He writes NEAR PLACE: LARGER SHADOW on a second note. ‘The card did not grow,’ he says. Luka confirms that he moved the very same card and left the lamp and screen in place. The group now has two observations for this arrangement."
 "The near-place check records a larger shadow from the same card." :after #("move-near") :pattern "check the near shadow with ?thing" :reveal #(#(large-note table)))
 (Beat "compare" "compare" aled.id
 "Aled compares the two notes and the actual card. The far place gave a smaller shadow; the near place gives a larger one, although the card is the same size. ‘I was wrong to say the larger shadow needed a larger card here,’ he tells Luka. Kim says the test concerns this fixed lamp and screen, not every shadow in every light. Aled thanks her for asking to check his idea."
 "Aled revises his idea after the same card produced two shadows." :after #("check-near") :pattern "compare the shadow checks with ?thing")
 (Beat "discuss" "discuss" luka.id
 "Luka can trace either result for his picture. The card is already at the near place, giving the larger shadow; Aled can hold his pencil while Luka points around it. Or Luka can return the same card to the checked far place and trace the smaller shadow. The tracing paper is still blank. Kim asks them to leave the selected card position and chosen outline visible when they finish."
 "Luka can trace the larger near shadow or the smaller far shadow." :after #("compare") :pattern "discuss the outline choice with ?thing")
 (Beat "choose-large" "choose-large" luka.id
 "Luka chooses the larger outline. The card remains at the near place and the larger shadow remains on the screen. Aled keeps hold of his own pencil; Luka will point along the shadow edge while Aled traces. The blank tracing paper has not yet been marked."
 "Luka chose the larger outline; the tracing paper is still blank." :after #("discuss") :group "choice" :pattern "choose the larger outline with ?thing")
 (Beat "set-large" "set-large" kim.id
 "Kim checks the actual card at the near place and the larger shadow still on the screen. She holds the blank tracing paper flat over the screen without moving the card, lamp or screen. Aled positions his pencil at the paper edge but does not draw yet. Luka says he can point to the shadow while the group keeps the setup still."
 "The near setup and blank paper are ready for the larger tracing." :after #("choose-large") :pattern "ready the larger tracing with ?thing")
 (Beat "finish-large" "finish-large" aled.id
 "Luka points along the visible larger shadow, and Aled uses his own pencil to trace it onto Luka's actual paper. They leave the large outline on the paper at the screen and the card at the near place. Kim writes LARGE OUTLINE FROM NEAR PLACE on a separate result note. Aled keeps his pencil. The outline records this setup; it does not mean the paper shape changed size."
 "The paper holds the larger outline and the card remains near the lamp." :after #("set-large") :group "ending" :pattern "trace the larger outline with ?thing" :reveal #(#(large-outline paper) #(result-note table)))
 (Beat "choose-small" "choose-small" luka.id
 "Luka chooses the smaller outline. The card is still at the near place and the larger shadow remains visible until he moves it. Aled says he will keep hold of his pencil and trace only after the smaller shadow is back. Kim agrees to check the actual card position before anyone marks the paper."
 "Luka chose the smaller outline; the card remains near for now." :after #("discuss") :group "choice" :pattern "choose the smaller outline with ?thing")
 (Beat "set-small" "set-small" luka.id
 "Luka moves the same actual card back to the checked far place, nearer the screen. The larger shadow disappears and the smaller shadow returns on the same screen. Kim holds the blank tracing paper flat; Aled positions his pencil without drawing yet. The lamp and screen have not moved, and the group can inspect the returned smaller result before tracing."
 "The far setup and blank paper are ready for the smaller tracing." :after #("choose-small") :pattern "ready the smaller tracing with ?thing" :reveal #(#(card far) #(large None) #(small screen)))
 (Beat "give-shade-shape" "give-shade-shape" kim.id
 "Kim cuts a separate square from her own stiff paper and gives it to you. ‘Use one edge to see what a shadow actually covers,’ she says. ‘Try it at the front lamp on Low Meadow. Luka's shape stays right where he set it. He's ready to trace its shadow.’"
 "Kim gave the visitor her spare shade shape."
 :after #("set-small") :pattern "ask ?thing for the spare shade shape" :reveal #(#(shade-sample "pack")))
 (Beat "finish-small" "finish-small" aled.id
 "Luka points along the visible smaller shadow, and Aled uses his own pencil to trace it onto Luka's actual paper. They leave the small outline on the paper at the screen and the card at the far place. Kim writes SMALL OUTLINE FROM FAR PLACE on a separate result note. Aled keeps his pencil. The outline records this setup; it does not mean the paper shape changed size."
 "The paper holds the smaller outline and the card remains far from the lamp." :after #("set-small") :group "ending" :pattern "trace the smaller outline with ?thing" :reveal #(#(small-outline paper) #(result-note table)))
 (Beat "ask-pencil" "ask-pencil" luka.id
 "Luka identifies Aled's pencil as Aled's own, kept at the family home. Aled may take, shift or lend it; Luka may not take it without agreement. For this tracing Aled keeps hold of it while Luka points. Bringing the pencil to the outside table does not invite the visitor into the family home."
 "Aled keeps control of his own pencil." :after #("set-table") :pattern "ask ?thing about the pencil")
 (Beat "ask-far" "ask-far" kim.id
 "Kim recalls the first shadow from the actual card at the far-from-light place. The first observation stays the same wherever the card is now. The far note records that observation, not a claim about what remains visible."
 "The far note records the first shadow." :after #("light-far") :pattern "ask ?thing about the first shadow")
 (Beat "ask-belief-again" "ask-belief-again" luka.id
 "Luka recalls Aled's first idea: he thought a larger shadow needed a larger card. Aled then saw this one unchanged card give a smaller and a larger shadow at different places. Aled changed his mind about that claim for the tested lamp and screen. Luka says an honest change of mind is a useful part of a check."
 "The same actual card changed Aled's idea for this setup." :after #("compare") :pattern "ask ?thing about aleds first idea")
 ) :rooms [road.id home.id] :closed [home.id] :cast {aled.id road.id luka.id road.id kim.id road.id} :props {pencil.id home.id table None lamp None near None far None screen None card None paper None small None large None small-note None large-note None small-outline None large-outline None result-note None shade-sample None}
 :local {shade-sample (Entity "item" "Kim's spare shade shape" #("spare shade shape" "shade shape") shade-detail)
  table (Entity "feature" "outside light table" #("light table") "The outside table for Aled's fixed lamp and screen.") lamp (Entity "feature" "fixed small lamp" #("small lamp" "lamp") "The lamp remains at one end during both checks.") near (Entity "feature" "near light place" #("near place") "The marked place nearer the fixed lamp.") far (Entity "feature" "far light place" #("far place") "The marked place farther from the lamp and nearer the screen.") screen (Entity "feature" "fixed paper screen" #("paper screen" "screen") "The screen remains at the other end of the table.") card (Entity "item" "single paper shape" #("paper shape" "shape") "Luka's one paper shape for both light checks.") paper (Entity "feature" "Luka's tracing paper" #("tracing paper") "Luka's separate paper for the chosen outline.") small (Entity "item" "far place shadow" #("smaller shadow") "The shadow now visible from the far place.") large (Entity "item" "larger current shadow" #("larger shadow") "The larger shadow now visible from the near place.") small-note (Entity "item" "far shadow check note" #("far note") "FAR PLACE: FIRST SHADOW.") large-note (Entity "item" "near shadow check note" #("near note") "NEAR PLACE: LARGER SHADOW.") small-outline (Entity "item" "small drawn outline" #("small outline") "The smaller shadow outline drawn on Luka's paper.") large-outline (Entity "item" "large drawn outline" #("large outline") "The larger shadow outline drawn on Luka's paper.") result-note (Entity "item" "chosen outline note" #("outline note") "The selected shadow was drawn from its checked place.")}
 :fixtures [pencil.id table lamp near far screen card paper small large small-note large-note small-outline large-outline result-note] :open-holders {table "on" near "on" far "on" screen "on" paper "on"} :aliases {aled.id #("aled") luka.id #("luka") kim.id #("kim") pencil.id #("pencil")} :answers {"position" position-answer "shadow" shadow-answer "belief" belief-answer "plan" plan-answer "where is the shape" (fn [w] (at-item w card))} :village v))
(setv entry-room road.id anchor-facts #("aled-pond" "luka-pond" "kim-ross" "northmere-27-basin-edge" "basin-edge" "aled-pond-pencil"))
(setv common #("ask aled about the shadow" "ask luka about the outline" "ask kim about the test" "ask aled what he expects" "set the light table with aled" "check the two light places with kim" "place the shape at the far place with luka" "light the far shape with kim" "move the shape to the near place with luka" "check the near shadow with aled" "compare the shadow checks with aled" "discuss the outline choice with luka"))
(setv walkthroughs {"finish-small" (+ common #("choose the smaller outline with luka" "ready the smaller tracing with luka" "trace the smaller outline with aled")) "finish-large" (+ common #("choose the larger outline with luka" "ready the larger tracing with kim" "trace the larger outline with aled"))})
(setv optional-walkthroughs {"finish-small" (+ common #("ask luka about the pencil" "ask kim about the first shadow" "ask luka about aleds first idea" "choose the smaller outline with luka" "ready the smaller tracing with luka" "ask kim for the spare shade shape" "trace the smaller outline with aled"))})
(when (and (= __name__ "__main__") (in "--play" sys.argv)) (play-connected story-type))
