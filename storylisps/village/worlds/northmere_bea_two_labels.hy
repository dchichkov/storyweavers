"Bea checks which plant is which before using her own labels."
(import sys)
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.adventures.network [ItemView])
(import storylisps.rules [RuleError])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [at-item connected-story play-connected])
(import storylisps.village.worlds.coppermead-jay-labels-unknown [card question-detail reply-key reply-detail])
(setv v (Village) labels (v.fact "bea-cruz-plant-labels") bea (v.one labels.id "owner") home (v.one labels.id "kept-at") road (v.one home.id "street") pavel (v.fact "pavel-cruz") celia (v.fact "celia-cruz") greenhouse (v.fact "northmere-greenhouse") stand (v.fact "northmere-greenhouse-plant-stand") marker (v.fact "northmere-greenhouse-plant-stand-location-marker") trayplace (v.fact "northmere-greenhouse-potting-tray") scoop (v.fact "northmere-greenhouse-potting-tray-sorting-scoop") bench (v.fact "northmere-greenhouse-seed-bench") brush (v.fact "northmere-greenhouse-seed-bench-bench-brush") key (v.fact "northmere-greenhouse-kit-bench-key") first "bea-label-plant-one" second "bea-label-plant-two" tag-one "bea-label-first-tag" tag-two "bea-label-second-tag" outside "bea-label-outside-tray" box "bea-label-wait-box")
(assert (= (labels.one "owner") bea.id)) (assert (= (v.initial-placement labels.id) #(home.id "shelf"))) (assert (labels.allowed? "lend" bea.id)) (assert (not (labels.allowed? "take" pavel.id))) (assert (in bea.id (pavel.targets "child"))) (assert (in bea.id (celia.targets "child"))) (assert (= (get greenhouse.fields "access") "staff")) (assert (greenhouse.allowed? "manage" pavel.id)) (for [item [marker scoop brush key]] (assert (= (item.one "owner") greenhouse.id)) (assert (not (item.allowed? "take" bea.id))))
(defn first-answer [w] (cond (in "choose-stems" w.story) "Bea checks the plant stems first." (in "choose-notes" w.story) "Bea reads her earlier notes first." True "Bea has not chosen what to check first."))
(defn clue-answer [w] (if (in "compare-clues" w.story) "The first plant has a bent stem and Bea's note calls it Bend; the second has a straight stem and is called Straight." "Bea has not yet compared the notes with both stems."))
(defn label-answer [w] (cond (in "label-both" w.story) "Bea puts her Bend label with the bent-stem plant and her Straight label with the straight-stem plant." (in "label-one" w.story) "Bea labels the bent-stem plant and leaves the second label in her own set for later." (in "wait-labels" w.story) "Bea keeps both labels separate and waits to label either plant." True "Bea has not chosen where to put her labels."))
(setv story-type (connected-story "Bea Names the Two Plants" road.id
 "Bea has two young plants and her own plant labels. The labels came loose while she moved them, and the pots look alike from the front. Her earlier note says one plant has a bent stem and the other a straight stem. Pavel can bring the separate plants outside his staff greenhouse so Bea and Celia can check without entering. Bea can look at the stems or read her notes first, then decide whether to use both labels, one, or neither."
 "Help Bea compare her notes with the plants and choose where her own labels go."
 {"label-both" #("two-labels-in-place" "Bea puts both labels with the plants they describe and keeps the rest of her label set.") "label-one" #("one-label-and-a-wait" "Bea labels the bent-stem plant and keeps the second label for a later check.") "wait-labels" #("both-labels-wait" "Bea keeps both labels separate and leaves the plants together for another check.")}
 #((Beat "ask-bea" "ask-about-the-labels" bea.id
    "Bea says the plant labels are hers and are usually kept on a shelf at the family home. She named one plant Bend and the other Straight because of their stems. The separate labels came loose when she moved the pots. ‘I don't want to guess just to make them look finished,’ she says. She can put a label back herself, lend one, or leave it off while she checks."
    "Bea owns the labels and wants to check the plants before putting them back." :pattern "ask ?thing about the labels")
   (Beat "ask-pavel" "ask-about-the-plants" pavel.id
    (+ "Pavel manages the staff-only Northmere Greenhouse at " (get greenhouse.fields "address") ". Bea's separate plants are just inside with his agreement. He can bring them outside for a look, but the visitor and Bea need not enter the staff work space. Pavel says the Plant Stand marker and Potting Tray scoop belong to the greenhouse; they are not Bea's personal labels. He asks Bea before moving her plants.")
    "Pavel offers to bring Bea's plants outside without moving greenhouse markers." :after #("ask-bea") :pattern "ask ?thing about the plants")
   (Beat "ask-celia" "ask-about-the-note" celia.id
    "Celia says Bea wrote the two names and stem shapes before the labels came loose. The note says Bend has a bent stem and Straight has a straight stem. Celia asks whether Bea wants the note read before she looks at the plants. Bea says she can choose either order, but wants to compare both kinds of evidence before fixing a label. Celia will not write a name on a plant for her."
    "Celia offers Bea's earlier note and leaves the labeling decision to her." :after #("ask-pavel") :pattern "ask ?thing about the note")
   (Beat "bring-plants" "bring-the-plants-out" pavel.id
    "With Bea's permission, Pavel carries her two small pots out of the staff greenhouse on a separate tray. He sets the tray beside the public Northmere Lane path, away from the greenhouse door. Bea brings her own label set and separate note; Celia joins her outside. The visitor remains in public space. The two pots look alike until the stems can be seen."
    "Pavel brings Bea's two pots outside with permission while Bea keeps her labels." :after #("ask-celia") :reveal #(#(outside road.id) #(first outside) #(second outside) #(labels.id bea.id) #(tag-one bea.id) #(tag-two bea.id)) :pattern "bring the plants out with ?thing")
   (Beat "choose-stems" "check-the-stems-first" bea.id
    "Bea chooses to look at the stems first. One bends near the top and the other grows straight. She does not yet put either label in a pot. ‘I can see the shapes, but I want to check what I called them,’ she says. Pavel agrees to hold the tray steady without turning it away from her. Celia offers the earlier note next."
    "Bea sees one bent and one straight stem before reading her note." :after #("bring-plants") :group "first-check" :pattern "check the stems first with ?thing")
   (Beat "choose-notes" "read-the-notes-first" bea.id
    "Bea chooses to read her earlier note first: Bend has a bent stem, and Straight has a straight stem. She says the note gives the names but does not tell her which pot she is holding now. Pavel agrees not to put a label in either pot until she looks at the stems. Celia asks her to keep the note available for a comparison rather than relying on memory."
    "Bea reads the names and stem shapes before looking at the pots." :after #("bring-plants") :group "first-check" :pattern "read the notes first with ?thing")
   (Beat "notes-after-stems" "read-after-the-stems" bea.id
    "After looking at the stems, Bea reads her note. Bend is the name she gave the bent-stem plant; Straight is the name she gave the straight-stem plant. She points from the words to each stem, not merely to the side of the tray. Pavel says he can turn the tray if she asks, but will not switch the labels for her. Bea wants one more comparison before choosing."
    "Bea reads the earlier names after observing the stem shapes." :after #("choose-stems") :pattern "read after the stems with ?thing")
   (Beat "stems-after-notes" "check-after-the-notes" bea.id
    "After reading her note, Bea looks at both stems. One bends near the top and the other is straight. She points from each written name to the matching stem, not merely to the side of the tray. Pavel says he can turn the tray if she asks, but will not switch the labels for her. Bea wants one more comparison before choosing."
    "Bea observes the stem shapes after reading the earlier names." :after #("choose-notes") :pattern "check after the notes with ?thing")
   (Beat "compare-clues" "compare-the-stems-and-note" bea.id
    "Bea points to the bent stem and reads ‘Bend’ from her note. She points to the straight stem and reads ‘Straight.’ Pavel slowly turns the tray at her request; Bea follows each actual plant and repeats the names. The names do not follow left and right when the tray turns. Celia asks whether the two observations agree. Bea says they do, and she can now decide whether to label both plants or wait."
    "The bent stem matches Bend and the straight stem matches Straight even when the tray turns." :after #("bring-plants") :pattern "compare the stems and note with ?thing")
   (Beat "check-stand" "ask-about-the-plant-stand" pavel.id
    "Bea asks if she can use the greenhouse Plant Stand location marker as one of her labels. Pavel says it belongs to the staff greenhouse and marks the stand, not an individual plant. He leaves it inside. Bea keeps her own separate labels and points to each stem. Celia says the name of the stand would not answer which of Bea's plants is Bend."
    "The greenhouse Plant Stand marker stays inside and is not used as Bea's label." :after #("compare-clues") :pattern "ask ?thing about the plant stand")
   (Beat "check-scoop" "ask-about-the-potting-scoop" pavel.id
    "Celia asks whether the Potting Tray sorting scoop should be brought out to hold the labels. Pavel says the scoop belongs to the staff greenhouse and has its own place. Bea has her label set and a separate tray already. No one needs to take a greenhouse tool to compare two stems. Pavel leaves the scoop inside and keeps the public-side tray away from the greenhouse door."
    "The staff potting scoop stays inside while Bea uses her own labels." :after #("compare-clues") :pattern "ask ?thing about the potting scoop")
   (Beat "check-brush" "ask-about-the-seed-brush" pavel.id
    "Bea asks whether the Seed Bench brush could clear soil from a label. Pavel says the brush belongs to the greenhouse and stays at the seed bench for that work. Bea can wipe her own label with a separate clean cloth if she chooses. She says neither stem needs to be moved to read the note. Pavel leaves the brush inside and does not change Bea's label set."
    "The greenhouse seed brush stays at its bench; Bea controls her own labels." :after #("compare-clues") :pattern "ask ?thing about the seed brush")
   (Beat "check-key" "ask-about-the-bench-key" pavel.id
    "Celia asks if Bea should take the greenhouse bench key to return the plants. Pavel says it is a staff tool belonging to the greenhouse. He will handle the door himself if Bea asks for the pots to go back inside. Bea and the visitor can remain on the public street. The labels belong to Bea, while the key remains for Pavel's staff work."
    "Pavel keeps the staff greenhouse key and will handle any return through the door." :after #("compare-clues") :pattern "ask ?thing about the bench key")
   (Beat "check-labels" "inspect-beas-labels" bea.id
    "Bea opens her own label set and finds the two loose labels she made. She reads Bend and Straight aloud. Pavel asks whether he may hold one. Bea says he may point while she decides, but she will place the labels herself. Celia says knowing the owner and asking about use are separate from knowing which stem each word describes. Bea sets both labels beside her note."
    "Bea keeps her label set and chooses to place any label herself." :after #("compare-clues") :pattern "inspect beas labels with ?thing")
   (Beat "practice-turn" "practice-following-the-plants" bea.id
    "Pavel turns the separate tray again while Bea follows the bent stem with her finger. When it changes sides she still calls that plant Bend. Celia asks about the other one; Bea points to the straight stem and says Straight. Pavel stops turning before she picks up a label. Bea says the practice helped her avoid naming a position on the tray instead of the plant."
    "Bea follows each plant through a tray turn instead of relying on left and right." :after #("check-labels" "check-stand") :pattern "practice following the plants with ?thing")
   (Beat "prepare-one" "prepare-one-label" bea.id
    "Bea selects her Bend label and checks it beside the bent stem. She leaves the Straight label in her own set. Celia asks if labeling only one means she forgot the other. Bea says no: she wants to check the second plant again later. Pavel offers to carry both pots back inside after she decides, without changing either label."
    "Bea prepares the Bend label and reserves the other for later." :after #("practice-turn") :pattern "prepare one label with ?thing")
   (Beat "prepare-both" "prepare-both-labels" bea.id
    "Bea holds each label beside the matching stem without pushing it into the pot. She reads both names to Celia, who checks them against Bea's note. Pavel says he will wait until Bea has put them where she wants before carrying the tray. Bea says she is ready to label both if she chooses that plan. The greenhouse marker remains inside, separate from her labels."
    "Bea prepares both personal labels against the matching stems." :after #("practice-turn") :pattern "prepare both labels with ?thing")
   (Beat "prepare-wait" "prepare-the-label-box" bea.id
    "Bea opens her own small box for the two loose labels. She asks Pavel to keep the pots together if she decides not to label today. Pavel says he can return the tray to his staff work area with her permission, and she can ask to see the plants again later. Celia puts the note beside the box so the names will not be lost. No plant is given a guessed label."
    "Bea prepares to keep both labels separate for a later check." :after #("practice-turn") :reveal #(#(box road.id)) :pattern "prepare the label box with ?thing")
   (Beat "discuss-labels" "discuss-the-label-choice" bea.id
    "Bea considers putting both labels in place, using only Bend while saving Straight for later, or keeping both loose until another check. Pavel says he can return the plants inside after any of those choices; the visitor will remain outside. Celia says the matching evidence is useful even if Bea decides she wants more time. Bea keeps the labels in her own hands while choosing."
    "Bea chooses whether to place both labels, one, or neither." :after #("practice-turn" "check-scoop" "check-brush" "check-key") :pattern "discuss the label choice with ?thing")
   (Beat "label-both" "place-both-labels" bea.id
    "Bea places her Bend label with the bent-stem plant and her Straight label with the straight-stem plant. Celia reads each label and follows the stem, then Bea agrees that Pavel may carry the separate tray back inside. He handles the staff door himself. Bea keeps the rest of her label set. The two labels now move with their respective plants rather than staying at fixed sides of the tray."
    "Bea labels both plants and Pavel returns the tray inside with permission." :after #("discuss-labels" "prepare-both") :group "finish" :reveal #(#(tag-one first) #(tag-two second) #(outside greenhouse.id) #(labels.id bea.id)) :pattern "place both labels with ?thing")
   (Beat "label-one" "place-the-bend-label" bea.id
    "Bea places her Bend label with the bent-stem plant and keeps the Straight label in her own set. She asks Pavel to carry both pots back inside and to leave the second plant without a label until she checks again. He agrees and handles the staff door. Celia says one confirmed label does not require a second decision today. Bea keeps her note and remaining label for the next look."
    "Bea labels the bent-stem plant and saves the second label." :after #("discuss-labels" "prepare-one") :group "finish" :reveal #(#(tag-one first) #(tag-two bea.id) #(outside greenhouse.id) #(labels.id bea.id)) :pattern "place the bend label with ?thing")
   (Beat "wait-labels" "save-the-labels-for-later" bea.id
    "Bea puts both loose labels into her own box and keeps the note with them. She asks Pavel to carry the plants back inside together without adding a label. He agrees and takes the tray through the staff door. Celia says Bea has not lost the evidence just because she chose to wait. The visitor remains on Northmere Lane; both personal labels stay with Bea for another check."
    "Bea keeps both labels loose while Pavel returns the plants inside." :after #("discuss-labels" "prepare-wait") :group "finish" :reveal #(#(tag-one box) #(tag-two box) #(box bea.id) #(outside greenhouse.id) #(labels.id bea.id)) :pattern "save the labels for later with ?thing"))
 :rooms [road.id home.id greenhouse.id stand.id trayplace.id bench.id] :closed [home.id greenhouse.id stand.id trayplace.id bench.id] :cast {bea.id road.id pavel.id road.id celia.id road.id} :props {labels.id road.id marker.id None scoop.id None brush.id None key.id None first None second None tag-one None tag-two None outside None box None}
 :local {first (Entity "feature" "Bea's bent-stem plant" #("bent plant") "The plant whose stem bends near the top.") second (Entity "feature" "Bea's straight-stem plant" #("straight plant") "The plant whose stem is straight.") tag-one (Entity "item" "Bea's Bend label" #("bend label") "Bea's personal label for her bent-stem plant.") tag-two (Entity "item" "Bea's Straight label" #("straight label") "Bea's personal label for her straight-stem plant.") outside (Entity "feature" "the separate plant tray" #("plant tray") "A tray Pavel can carry outside and back with Bea's permission.") box (Entity "feature" "Bea's label box" #("label box") "Bea's own box for loose plant labels.")}
 :fixtures [labels.id marker.id scoop.id brush.id key.id tag-one tag-two] :open-holders {outside "on" first "on" second "on" box "in"} :aliases {bea.id #("bea") pavel.id #("pavel") celia.id #("celia") labels.id #("plant labels")}
 :answers {"what did bea check first" first-answer "which plant is bend" clue-answer "what did bea do with the labels" label-answer "where is the bend label" (fn [w] (at-item w tag-one)) "where is the straight label" (fn [w] (at-item w tag-two))} :village v))
(defclass BeaLabels [story-type]
 (defn beat-blocker [self beat] (or (.beat-blocker (super) beat) (when (and (= beat.id "compare-clues") (not (or (in "notes-after-stems" self.story) (in "stems-after-notes" self.story)))) "Read the note and inspect the stems before comparing them.")))
 (defn toward-beat [self id] (if (and (= id "compare-clues") (not (or (in "notes-after-stems" self.story) (in "stems-after-notes" self.story)))) (self.toward-beat (if (in "choose-notes" self.story) "stems-after-notes" "notes-after-stems")) (.toward-beat (super) id))))
(setv story-type BeaLabels entry-room road.id anchor-facts #("bea-cruz-plant-labels" "bea-cruz" "northmere-21-northmere-lane" "pavel-cruz" "celia-cruz" "northmere-greenhouse" "northmere-greenhouse-plant-stand-location-marker" "northmere-greenhouse-potting-tray-sorting-scoop" "northmere-greenhouse-seed-bench-bench-brush" "northmere-greenhouse-kit-bench-key"))

(setv borrowed-question "bea-label-jay-question"
      question-rest "bea-label-question-rest" drawing "bea-label-stem-drawing"
      bend-mark "bea-label-drawn-bend" straight-mark "bea-label-drawn-straight")

(defn jay-question-answer [w]
 (cond
  (in "finish-stem-drawing" w.story) "Jay's plant still has no name. Bea set both of her labels in place and drew their two shapes. She sent questions about Jay's own pot."
  (in "finish-stem-wait" w.story) "Jay's plant still has no name. Bea kept her labels in their box and left Jay's question at the outside rest. She sent questions about Jay's own pot."
  (in "choose-stem-drawing" w.story) "Bea chose to draw her two stem shapes first. The paper is still clear and Jay's plant has no name."
  (in "choose-stem-wait" w.story) "Bea chose to put her labels away first. They are still outside, and Jay's plant has no name."
  (in "read-jay-question" w.story) "Bea read Jay's question card. Jay's plant still has no name. Bea asks to see or hear more about the actual pot."
  True "Bea has not seen Jay's question card."))

(defclass BeaWithJayQuestion [BeaLabels]
 (setv import-views {#("coppermead-jay-labels-unknown" card)
                     (ItemView borrowed-question
                       (Entity "item" "Jay's plant question card" #("plant question card" "question card") question-detail))}
       entities (| BeaLabels.entities
         {question-rest (Entity "feature" "the plant question rest" #("question rest") "A small rest on Northmere Lane for Jay's question.")
          drawing (Entity "feature" "Bea's two stem shapes" #("stem drawing" "two shapes") "Bea's picture of her own two plants.")
          bend-mark (Entity "feature" "the bent stem mark" #("bent stem mark") "A line that bends near the top.")
          straight-mark (Entity "feature" "the straight stem mark" #("straight stem mark") "A line that stays straight.")
          reply-key (Entity "item" "Bea's stem check reply" #("stem check reply" "stem reply") reply-detail)})
       starting-positions (| BeaLabels.starting-positions {question-rest None drawing None bend-mark None straight-mark None reply-key None})
       fixtures (| BeaLabels.fixtures #{question-rest drawing bend-mark straight-mark})
       open-holders (| BeaLabels.open-holders {question-rest "on" drawing "on"})
       answers (| BeaLabels.answers
         {"what can bea tell jay" jay-question-answer
          "what did bea do with the labels" (fn [w] (if (in "read-jay-question" w.story) (jay-question-answer w) (label-answer w)))})
       linked-outcomes {"story"
         {"finish-stem-drawing" #("bea-draws-two-stems" "Bea leaves a drawing of her own stems and sends her reply to Jay.")
          "finish-stem-wait" #("bea-keeps-jays-question" "Bea saves Jay's question at the outside rest and sends a reply.")}}
       beats (+ BeaLabels.beats #(
        (Beat "read-jay-question" "read-jay-question" bea.id
         "Bea lays Jay's question card on a rest beside the tray. 'Jay says there are two pots. The card asks about the second,' she says. She points to her own two stems. 'I can show how I checked these. For Jay's plant I would ask to see the stem and ask who planted it.' Pavel leaves Jay's question on the rest while they talk."
         "Bea read Jay's question about the second pot and asked for observations of that pot."
         :after #("discuss-labels") :carry #(borrowed-question) :group "finish"
         :pattern "show the plant question to ?thing" :reveal #(#(question-rest road.id) #(borrowed-question question-rest)))
        (Beat "choose-stem-drawing" "choose-stem-drawing" bea.id
         "Bea says she can draw the two stems she has in front of her. 'I can put their names beside them, too. They are the names I gave my own plants.' Celia sets a clear sheet on the rest. Bea keeps both labels in her hands until she is ready to place them."
         "Bea chose to draw the local stems and lay out their labels." :after #("read-jay-question")
         :group "jay-plan" :pattern "plan a drawing of both stems with ?thing" :reveal #(#(drawing question-rest)))
        (Beat "finish-stem-drawing" "finish-stem-drawing" bea.id
         "Bea sets Bend beside her bent stem and Straight beside her straight stem. She draws one bent line and one straight line on the sheet and puts Jay's question beside it. 'A bend describes the shape,' she says. 'Jay can still ask who planted the second pot.' Celia writes that question and the stem check on a separate reply. Bea reads it back and hands it to you for Jay."
         "Bea matched both local labels, drew both stems, and sent Jay a separate reply."
         :after #("choose-stem-drawing") :pattern "draw both stems and send the reply with ?thing"
         :reveal #(#(tag-one first) #(tag-two second) #(bend-mark drawing) #(straight-mark drawing)
                   #(borrowed-question drawing) #(reply-key "pack")))
        (Beat "choose-stem-wait" "choose-stem-wait" bea.id
         "Bea looks at the short light left on Northmere Lane. 'Let's leave Jay's question here for another look, and put my two pots away,' she says. Pavel agrees to return her tray. Bea sets her label box on the ground by the rest. Both labels are still in her hands."
         "Bea chose to keep Jay's question outside and put her own plants away." :after #("read-jay-question")
         :group "jay-plan" :pattern "save jays question for another look with ?thing" :reveal #(#(box road.id)))
        (Beat "finish-stem-wait" "finish-stem-wait" bea.id
         "Bea puts both loose labels in her box. Pavel carries her plant tray back to the staff greenhouse. Jay's question stays on the outside rest where Bea can read it again. Celia writes the pot, stem and planting questions on a separate reply. Bea reads it back and hands it to you for Jay."
         "Bea saved Jay's question at the outside rest, put her plants away and sent a separate reply."
         :after #("choose-stem-wait") :pattern "put the plants away and send the reply with ?thing"
         :reveal #(#(tag-one box) #(tag-two box) #(box bea.id) #(outside greenhouse.id) #(reply-key "pack"))))))
 (defn take [self item]
  (when (and (= item borrowed-question) (in (.get self.positions item) #(question-rest drawing)))
   (raise (RuleError "Bea is keeping Jay's question here. She is sending a separate reply.")))
  (.take (super) item)))
(setv story-type BeaWithJayQuestion)

(setv walkthroughs {"label-both" #("Ask Bea Cruz about the labels." "Ask Pavel Cruz about the plants." "Ask Celia Cruz about the note." "Bring the plants out with Pavel Cruz." "Check the stems first with Bea Cruz." "Read after the stems with Bea Cruz." "Compare the stems and note with Bea Cruz." "Inspect beas labels with Bea Cruz." "Ask Pavel Cruz about the plant stand." "Practice following the plants with Bea Cruz." "Ask Pavel Cruz about the potting scoop." "Ask Pavel Cruz about the seed brush." "Ask Pavel Cruz about the bench key." "Discuss the label choice with Bea Cruz." "Prepare both labels with Bea Cruz." "Place both labels with Bea Cruz.")
 "label-one" #("Ask Bea Cruz about the labels." "Ask Pavel Cruz about the plants." "Ask Celia Cruz about the note." "Bring the plants out with Pavel Cruz." "Check the stems first with Bea Cruz." "Read after the stems with Bea Cruz." "Compare the stems and note with Bea Cruz." "Inspect beas labels with Bea Cruz." "Ask Pavel Cruz about the plant stand." "Practice following the plants with Bea Cruz." "Ask Pavel Cruz about the potting scoop." "Ask Pavel Cruz about the seed brush." "Ask Pavel Cruz about the bench key." "Discuss the label choice with Bea Cruz." "Prepare one label with Bea Cruz." "Place the bend label with Bea Cruz.")
 "wait-labels" #("Ask Bea Cruz about the labels." "Ask Pavel Cruz about the plants." "Ask Celia Cruz about the note." "Bring the plants out with Pavel Cruz." "Check the stems first with Bea Cruz." "Read after the stems with Bea Cruz." "Compare the stems and note with Bea Cruz." "Inspect beas labels with Bea Cruz." "Ask Pavel Cruz about the plant stand." "Practice following the plants with Bea Cruz." "Ask Pavel Cruz about the potting scoop." "Ask Pavel Cruz about the seed brush." "Ask Pavel Cruz about the bench key." "Discuss the label choice with Bea Cruz." "Prepare the label box with Bea Cruz." "Save the labels for later with Bea Cruz.")})
(when (and (= __name__ "__main__") (in "--play" sys.argv)) (play-connected story-type))
