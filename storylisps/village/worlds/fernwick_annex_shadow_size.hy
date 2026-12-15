"A shadow comparison in the annex's public yard."
(import sys)
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [at-item connected-story play-connected])
(setv v (Village) school (v.fact "fernwick-school-annex") road (v.one school.id "street") hal (v.one school.id "stewards")
 mara (v.fact "mara-gill") ivy (v.fact "ivy-amin")
 yard (v.fact "fernwick-school-annex-stone-yard") yard-marker (v.fact "fernwick-school-annex-stone-yard-location-marker")
 paper-table (v.fact "fernwick-school-annex-paper-table") table-marker (v.fact "fernwick-school-annex-paper-table-place-marker")
 shelf (v.fact "fernwick-school-annex-projects-shelf") slip (v.fact "fernwick-school-annex-projects-shelf-stock-slip")
 lobby (v.fact "fernwick-school-annex-dry-lobby") lobby-marker (v.fact "fernwick-school-annex-dry-lobby-location-marker")
 register (v.fact "fernwick-school-annex-kit-register")
 lamp "annex-shadow-lamp" shape "annex-shadow-shape" screen "annex-shadow-screen" near "annex-shadow-near" far "annex-shadow-far" card "annex-shadow-card")
(assert (= (get school.fields "access") "staff")) (assert (school.allowed? "manage" hal.id))
(assert (= (get yard.fields "access") "public")) (assert (= (yard.one "building") school.id))
(assert (in mara.id (school.targets "workers"))) (assert (= (ivy.one "parent") hal.id))
(for [item [yard-marker table-marker slip lobby-marker register]] (assert (= (item.one "owner") school.id))
 (assert (item.allowed? "shift" hal.id)))
(assert (not (yard-marker.allowed? "take" ivy.id)))
(assert (not (slip.allowed? "take" ivy.id)))
(assert (= (v.initial-placement slip.id) #(shelf.id "shelf")))
(assert (= (v.initial-placement register.id) #(school.id "hook")))

(defn lesson-answer [w]
 (cond (in "show-both" w.story) "Hal shows both drawn shadow sizes and lets a learner move the shape between the two marks."
       (in "teach-one" w.story) "Ivy leads a short comparison, moving the shape while Mara keeps the light and screen in place."
       (in "save-test" w.story) "Hal keeps the two traces and records the setup for a later class; the equipment goes back."
       True "The group has not chosen how to use the shadow comparison."))
(defn choice-answer [w]
 (cond (in "choose-near" w.story) "Ivy chose to test the shape near the light first."
       (in "choose-far" w.story) "Ivy chose to test the shape nearer the screen first."
       True "Ivy has not chosen which position to test first."))
(defn finding-answer [w]
 (if (in "compare-traces" w.story) "With the same light and screen, the shape nearer the light made the larger shadow; the shape nearer the screen made the smaller one." "The two drawn shadows have not yet been compared."))
(setv story-type
 (connected-story "A Shadow Has Two Sizes" road.id
  (+ "Hal has a light, a paper shape, and a screen outside " (get school.fields "address") ". Ivy thinks the shape makes one shadow size wherever it is held. Mara asks what would happen if it moved closer to the light while the screen stayed put. The annex rooms are for staff, but Stone Yard is public. Hal offers a short test there and asks Ivy which position she wants to try first.")
  "Help Ivy compare two shadow sizes while keeping the light and screen in the same places."
  {"show-both" #("two-shadows-side-by-side" "A learner points to the larger trace and moves the shape toward the light to check it. Both outlines stay visible, so the learner can see what changed without being asked to trust a label.")
   "teach-one" #("ivy-leads-the-comparison" "Ivy asks the learner where to put the shape first. Mara holds the light and screen still while the learner moves it. The learner describes the change before Ivy shows the two traces.")
   "save-test" #("a-setup-for-later" "Hal puts the two traces with the setup note and carries the light back inside. The next class can repeat the comparison instead of treating the outlines as unexplained shapes.")}
  #((Beat "ask-ivy" "ask-about-shadow" ivy.id
     "‘The paper shape stays the same size,’ Ivy says. ‘Why would its shadow change?’ Mara agrees that the paper itself does not grow. ‘Let's leave the light and screen where they are and move only the shape,’ she suggests. Hal asks Ivy to choose which position to try first so they can record the order. Ivy wants to see the yard before she decides."
     "Ivy expects one shadow size; Mara proposes moving only the shape." :pattern "ask ?thing about the shadow")
    (Beat "ask-hal" "ask-about-yard" hal.id
     (+ "Hal manages the annex at " (get school.fields "address") ". Its rooms are staff-only; the Stone Yard outside is public. He checks the projects shelf and its stock slip, which lists " (str (get slip.fields "count")) " items, then brings a separate light, screen, and paper shape outside. The stock slip stays on its shelf. Mara agrees to help hold the light still while Ivy moves the paper.")
     "Hal brings a separate demonstration set to the public yard while staff supplies remain inside." :after #("ask-ivy") :reveal #(#(lamp yard.id) #(shape yard.id) #(screen yard.id) #(hal.id yard.id) #(mara.id yard.id) #(ivy.id yard.id)) :pattern "ask ?thing about the yard")
    (Beat "check-yard" "check-the-yard" yard-marker.id
     (+ "The " (yard-marker.attribute "hue" "spring-morning") " Stone Yard marker belongs to the annex and stays on its shelf. Hal sets the screen at the side, leaving a route to the door. Mara walks past as if carrying a bag. She fits when the light stays close to the screen side, but not when it is in the middle of the path. They move the separate light aside before making their two position marks.")
     "The public route stays clear when the light and screen use the side of Stone Yard." :after #("ask-hal") :reveal #(#(near yard.id) #(far yard.id)) :pattern "check the yard by ?thing")
    (Beat "mark-positions" "mark-the-positions" ivy.id
     "Ivy puts a near mark and a far mark on a separate strip between the light and screen. Hal checks that the light and screen will not be moved during either trial. Mara points to the near mark: it is closer to the light. The far mark is closer to the screen. Ivy repeats both names before choosing so the group will not confuse ‘near the light’ with ‘near the screen.’"
     "Two separate marks identify positions near the light and near the screen." :after #("check-yard") :pattern "mark the positions with ?thing")
    (Beat "choose-near" "choose-near-first" ivy.id
     "Ivy chooses the position near the light first. She predicts the shadow will be the same size as at the other mark. Mara writes the prediction on a separate card and does not change it after the test. Hal asks Ivy to hold the shape at the mark without touching the light. The far-first plan is set aside for this round."
     "Ivy chooses the near-light position first and predicts the same shadow size." :after #("mark-positions") :group "first-position" :reveal #(#(card yard.id)) :pattern "choose near first with ?thing")
    (Beat "choose-far" "choose-far-first" ivy.id
     "Ivy chooses the position near the screen first. She predicts the shadow will be the same size at the other mark. Mara writes that prediction on a separate card and keeps it visible for comparison. Hal asks Ivy to hold the shape at the mark without moving the screen. The near-first plan is set aside for this round."
     "Ivy chooses the near-screen position first and predicts the same shadow size." :after #("mark-positions") :group "first-position" :reveal #(#(card yard.id)) :pattern "choose far first with ?thing")
    (Beat "near-test" "trace-near-first" ivy.id
     "Ivy holds the paper shape at the mark near the light. Mara keeps the light fixed while Hal traces the shadow on the separate screen paper. Ivy lowers the shape and checks that the trace stays in place. ‘This is the near-light one,’ she says. Hal writes NEAR LIGHT beside it, then asks her to move to the other mark without moving the light or screen."
     "The near-light shadow is drawn and labeled before the shape moves." :after #("choose-near") :pattern "trace near first with ?thing")
    (Beat "near-then-far" "trace-far-second" ivy.id
     "Ivy moves the same paper shape to the mark nearer the screen. Mara and Hal keep the light and screen still. Hal traces the new shadow on the same screen paper. It fits inside the first outline. Ivy checks both labels and asks to put the shape back at the near-light mark. The larger shadow reaches the first line again. Their prediction remains on the separate card."
     "Moving the shape toward the screen makes a smaller drawn shadow in this setup." :after #("near-test") :pattern "trace far second with ?thing")
    (Beat "far-test" "trace-far-first" ivy.id
     "Ivy holds the paper shape at the mark nearer the screen. Mara keeps the light fixed while Hal traces the shadow on the separate screen paper. Ivy lowers the shape and checks that the trace stays in place. ‘This is near the screen,’ she says. Hal labels it, then asks her to move to the other mark without moving the light or screen."
     "The near-screen shadow is drawn and labeled before the shape moves." :after #("choose-far") :pattern "trace far first with ?thing")
    (Beat "far-then-near" "trace-near-second" ivy.id
     "Ivy moves the same paper shape to the mark nearer the light. Mara and Hal keep the light and screen still. Hal traces the new shadow on the same screen paper. It reaches outside the first outline. Ivy checks both labels and asks to put the shape back near the screen. The smaller shadow fits the first line again. Their prediction remains on the separate card."
     "Moving the shape toward the light makes a larger drawn shadow in this setup." :after #("far-test") :pattern "trace near second with ?thing")
    (Beat "compare-traces" "compare-the-traces" mara.id
     "Mara points to the two outlines and asks Ivy what changed. ‘The paper went from one mark to the other,’ Ivy says. The light and screen stayed in their places. The outline made near the light is larger; the one made near the screen is smaller. Ivy points to her same-size prediction and draws a line to the different result. Hal says the record should name the fixed setup, because it does not describe every possible light or screen."
     "The near-light trace is larger while the light and screen stay fixed." :after #("mark-positions") :pattern "compare the traces with ?thing")
    (Beat "check-table" "ask-about-paper-table" hal.id
     (+ "Hal checks the " (table-marker.attribute "hue" "spring-morning") " place marker at Paper Table inside the staff annex. It belongs to the school and stays on its shelf. He brings out a separate sheet for the two traces, rather than moving the marker or inviting a visitor into the workroom. Ivy asks whether the next class may use the table. Hal says staff will make that decision when the class is ready.")
     "The staff paper-table marker stays inside; Hal brings out a separate sheet for the traces." :after #("compare-traces") :pattern "ask ?thing about the paper table")
    (Beat "check-lobby" "ask-about-lobby" hal.id
     "Hal points to Dry Lobby and its location marker through the staff door. The marker belongs to the annex and remains on its shelf. Mara checks that the demonstration screen does not cover the approach to the lobby. A person with a bag can pass when the screen stays at the side. Ivy says a shadow test needs a clear path just as much as it needs a clear screen."
     "The demonstration leaves the staff lobby approach clear and does not move its marker." :after #("compare-traces") :pattern "ask ?thing about the lobby")
    (Beat "check-register" "ask-about-register" hal.id
     (+ "The annex register hangs on its staff hook and lists " (str (get register.fields "count")) " items. Hal checks it before deciding where to return the separate light and screen. The register belongs to the school and is not lent to Ivy. Mara writes the demonstration setup on their own card instead. The stock list and the test note have different jobs and remain separate.")
     "Hal checks the staff register and keeps the demonstration note separate from the stock record." :after #("compare-traces") :pattern "ask ?thing about the register")
    (Beat "practice-learner" "practice-explaining" ivy.id
     "Ivy asks Mara to be a learner. Mara holds the shape at the near-screen mark and describes the small shadow. Ivy asks her to move it to the other mark while Hal holds the light and screen still. Mara says the shadow got bigger. Ivy waits until Mara has described the change before showing the labels. Hal says the learner has made the comparison, not just repeated the answer."
     "Ivy practices letting a learner move the shape and describe the change." :after #("compare-traces") :pattern "practice explaining with ?thing")
    (Beat "prepare-traces" "prepare-the-traces" mara.id
     "Mara places the two outlines side by side on a separate board and labels each position. Ivy checks that the larger trace is labeled NEAR LIGHT and the smaller NEAR SCREEN. Hal asks her to show the two fixed objects too, so a visitor knows what stayed still. They draw the light and screen at the ends of the strip. No staff marker is moved to make the explanation."
     "The display labels both shadow sizes and the fixed light and screen." :after #("compare-traces") :pattern "prepare the traces with ?thing")
    (Beat "write-setup" "write-the-setup" hal.id
     "Hal writes a short note: same light, same screen, same paper shape, two marked positions. Ivy adds the result in her own words. Mara checks that the first prediction is still separate from the result. They put the note with the two traces, so a later class can repeat the setup without needing to infer why one outline is larger. Hal will return the light and screen to their proper staff places."
     "A separate setup note records what stayed fixed and what moved." :after #("compare-traces") :pattern "write the setup with ?thing")
    (Beat "discuss-lesson" "discuss-the-lesson" hal.id
     "The group considers what a learner needs next. Showing both traces makes the comparison visible at once. Letting a learner move the shape gives a chance to see the change happen. Saving the setup allows a later class to repeat it, but no visitor will try it now. Ivy says she would like the learner to describe the shadow before hearing the answer. Hal agrees that all three options must keep the public yard route clear."
     "The group can show both traces, let a learner move the shape, or save the setup for later." :after #("compare-traces") :pattern "discuss the lesson with ?thing")
    (Beat "show-both" "show-both-traces" mara.id
     "Mara places the two labeled traces beside the fixed light and screen, at the side of Stone Yard. A learner can compare the outlines before moving the paper shape. Ivy asks which mark they want to try first and waits while they choose. Hal keeps the path to the staff door clear and remains responsible for the equipment. The traces and the tested setup are visible together."
     "The two labeled traces and fixed setup are shown together in the public yard." :after #("discuss-lesson" "prepare-traces") :group "result" :reveal #(#(card yard.id) #(shape yard.id)) :pattern "show both traces with ?thing")
    (Beat "teach-one" "lead-the-shadow-test" ivy.id
     "Ivy asks the learner to choose either mark. Mara holds the light and screen in place while the learner moves the paper shape, describes the shadow, and tries the other mark. Ivy shows the traces only after the learner has spoken. Hal watches the public route and stops the test while a person passes. The learner can see a change happen without needing to accept the answer first."
     "Ivy leads a learner through moving the shape while Mara holds the setup fixed." :after #("discuss-lesson" "practice-learner") :group "result" :reveal #(#(ivy.id yard.id) #(mara.id yard.id) #(shape yard.id)) :pattern "lead the shadow test with ?thing")
    (Beat "save-test" "save-the-shadow-setup" hal.id
     "Hal gathers the two traces and their setup note, then returns the separate light and screen through the staff door. Ivy keeps her prediction on the card beside the result. Mara clears the yard so a visitor can pass without moving any equipment. Hal records where the materials belong and will bring them out for the later class. The existing staff register and stock slip remain in their own places."
     "Hal keeps the traces and setup note for a later class and returns the equipment." :after #("discuss-lesson" "write-setup") :group "result" :reveal #(#(lamp school.id) #(screen school.id) #(shape school.id) #(card school.id)) :pattern "save the shadow setup with ?thing"))
  :rooms [road.id school.id yard.id paper-table.id shelf.id lobby.id] :closed [school.id paper-table.id shelf.id lobby.id]
  :cast {hal.id road.id mara.id road.id ivy.id road.id}
  :props {yard-marker.id None table-marker.id None slip.id None lobby-marker.id None register.id None lamp None shape None screen None near None far None card None}
  :local {lamp (Entity "feature" "the separate light" #("light") "Hal brings this light out and keeps it fixed during each trial.") shape (Entity "item" "the paper shadow shape" #("shape") "The same shape moves between two marked positions.") screen (Entity "feature" "the shadow screen" #("screen") "The screen stays in one place for both traces.") near (Entity "feature" "the near light mark" #("near mark") "This mark is closer to the light.") far (Entity "feature" "the near screen mark" #("far mark") "This mark is closer to the screen.") card (Entity "item" "the shadow test card" #("card") "The card keeps the prediction separate from the result.")}
  :fixtures [yard-marker.id table-marker.id slip.id lobby-marker.id register.id shape card]
  :aliases {hal.id #("hal") mara.id #("mara") ivy.id #("ivy") yard-marker.id #("yard marker") table-marker.id #("table marker") slip.id #("stock slip") lobby-marker.id #("lobby marker") register.id #("register")}
  :answers {"what is the shadow lesson" lesson-answer "which shadow position came first" choice-answer "what did the shadow test show" finding-answer "where is the paper shape" (fn [w] (at-item w shape)) "where is the annex register" (fn [w] (at-item w register.id))}
  :village v))
(defclass ShadowStory [story-type]
 (defn beat-blocker [self beat]
  (or (.beat-blocker (super) beat)
   (when (and (= beat.id "compare-traces") (not (or (in "near-then-far" self.story) (in "far-then-near" self.story)))) "Choose and trace both positions before comparing them.")))
 (defn toward-beat [self id]
  (if (and (= id "compare-traces") (not (or (in "near-then-far" self.story) (in "far-then-near" self.story))))
   (self.toward-beat (if (in "choose-far" self.story) "far-then-near" "near-then-far")) (.toward-beat (super) id))))
(setv story-type ShadowStory entry-room road.id anchor-facts #("fernwick-school-annex" "hal-amin" "mara-gill" "ivy-amin" "fernwick-school-annex-stone-yard-location-marker" "fernwick-school-annex-paper-table-place-marker" "fernwick-school-annex-projects-shelf-stock-slip" "fernwick-school-annex-dry-lobby-location-marker" "fernwick-school-annex-kit-register"))
(setv walkthroughs {"show-both" #("Ask Ivy Amin about the shadow." "Ask Hal Amin about the yard." "Go to Stone Yard." "Check the yard by Stone Yard location marker." "Mark the positions with Ivy Amin." "Choose near first with Ivy Amin." "Trace near first with Ivy Amin." "Trace far second with Ivy Amin." "Compare the traces with Mara Gill." "Discuss the lesson with Hal Amin." "Prepare the traces with Mara Gill." "Show both traces with Mara Gill.")
 "teach-one" #("Ask Ivy Amin about the shadow." "Ask Hal Amin about the yard." "Go to Stone Yard." "Check the yard by Stone Yard location marker." "Mark the positions with Ivy Amin." "Choose near first with Ivy Amin." "Trace near first with Ivy Amin." "Trace far second with Ivy Amin." "Compare the traces with Mara Gill." "Discuss the lesson with Hal Amin." "Practice explaining with Ivy Amin." "Lead the shadow test with Ivy Amin.")
 "save-test" #("Ask Ivy Amin about the shadow." "Ask Hal Amin about the yard." "Go to Stone Yard." "Check the yard by Stone Yard location marker." "Mark the positions with Ivy Amin." "Choose near first with Ivy Amin." "Trace near first with Ivy Amin." "Trace far second with Ivy Amin." "Compare the traces with Mara Gill." "Discuss the lesson with Hal Amin." "Write the setup with Hal Amin." "Save the shadow setup with Hal Amin.")})
(when (and (= __name__ "__main__") (in "--play" sys.argv)) (play-connected story-type))
