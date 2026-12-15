"Lake and Hal and the Flat Corner."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      notebook (v.fact "lake-flint-notebook")
      lake (v.fact "lake-flint")
      sam (v.fact "sam-flint")
      hal (v.fact "hal-amin")
      home (v.fact "fernwick-23-cress-lane")
      lane (v.fact "cress-lane")
      library (v.fact "cress-steps-library")
      patch "flat-corner-patch"
      crate "flat-corner-crate"
      satchel "flat-corner-satchel"
      card "flat-corner-card"
      dash "flat-corner-dash")

(assert (= (notebook.one "owner") lake.id))
(assert (and (notebook.allowed? "shift" lake.id)
             (= (notebook.attribute "mark") "none")
             (= (notebook.attribute "base") "paper")))
(assert (and (= (get lake.fields "pronouns") "they")
             (= (get sam.fields "pronouns") "they")
             (= (get hal.fields "pronouns") "he")))
(assert (= (get home.fields "access") "family"))
(assert (and (= (lane.attribute "access") "open")
             (= (hal.one "works-at") library.id)
             (= (home.one "street") lane.id)))

(setv entry-room lane.id
      anchor-facts #("lake-flint-notebook" "lake-flint" "sam-flint"
                     "hal-amin" "fernwick-23-cress-lane" "cress-lane"
                     "cress-steps-library"))

(defn notebook-place [w]
  (at-item w notebook.id))

(defn prediction-state [w]
  (cond
    (in "turn-page" w.story)
      "You predicted a folded corner. The corner Lake showed you was flat."
    (in "predict-fold" w.story)
      "You predicted that the corner Lake remembered would be folded. It has not been checked yet."
    (in "lake-claim" w.story)
      "Lake remembers a folded corner, but you have not made a prediction."
    True
      "You have not heard Lake's account or made a prediction."))

(defn test-state [w]
  (cond
    (in "turn-page" w.story)
      "Lake opened the notebook to the page they meant. Its corner was flat. Lake's memory did not settle who owns it."
    (in "predict-fold" w.story)
      "The page has not been opened yet; the folded corner is a prediction."
    True
      "No page has been tested."))

(defn claim-state [w]
  (cond
    (in "turn-page" w.story)
      "Hal first thought the plain cover was his. Lake remembered a folded corner, but the page was flat. Neither treats the cover alone as proof."
    (in "lake-claim" w.story)
      "Hal thought the cover was his. Lake also thinks the notebook may be theirs and remembers a folded corner."
    (in "cover-claim" w.story)
      "Hal thought the notebook was his, but he saw only the cover."
    True
      "Hal has just called the notebook his; you have not asked what he saw."))

(defn plan-state [w]
  (cond
    (in "satchel-end" w.story)
      "Lake has the notebook in their satchel. Hal and Lake can compare their memories again later."
    (in "tuck-book" w.story)
      "Lake has tucked the notebook into their satchel; it is not on the patch."
    (in "lift-book" w.story)
      "Lake is holding the notebook for the satchel plan; they have not tucked it away yet."
    (in "choose-satchel" w.story)
      "You preferred Lake's satchel, but the notebook has not moved for that plan."
    (in "crate-end" w.story)
      "The notebook remains visible on Sam's crate with a card beside it."
    (in "set-card" w.story)
      "The notebook and the card are on Sam's crate."
    (in "place-book" w.story)
      "The notebook is on Sam's crate; the card has not been placed beside it yet."
    (in "choose-crate" w.story)
      "You preferred Sam's crate, but the notebook has not moved for that plan."
    (in "weigh-plans" w.story)
      "Lake and Hal have offered two places for the notebook. You have not preferred either."
    True
      "No place has been chosen."))

(defn mark-state [w]
  (if (in "mark-flat" w.story)
    "A short white chalk dash on the lane records that the tested corner was flat."
    "There is no chalk dash from the test on the lane."))

(defn hal-memory [w]
  (if (in "cover-claim" w.story)
    "Hal saw the plain tan cover on the patch and thought it might be his. He had not seen the page when he made that claim."
    "Hal has called the notebook his, but you have not yet asked him what he saw."))

(setv story-type
 (connected-story
  "Lake and Hal and the Flat Corner"
  lane.id
  "A small tan notebook lies on a dry patch of Cress Lane. Hal bends toward it. ‘That's mine,’ he says. Lake stops beside him. ‘I thought it was mine.’ Sam has set a small crate down nearby and comes over. The cover is plain; it gives neither person a name to read. The three wait for you to help them test a memory before anyone decides where the notebook should go."
  "Test a remembered corner, then help Lake and Hal decide where to leave the notebook."
  {"satchel-end" #("notebook-with-lake"
                    "Lake keeps the notebook in their satchel for now.")
   "crate-end" #("notebook-on-crate"
                  "The notebook stays in view on Sam's crate for now.")}
  #(
    (Beat "cover-claim" "question-cover" hal.id
      "‘What did you see?’ you ask. Hal straightens, his hand still above the notebook. ‘A small tan cover. I have a notebook too, and for a moment I was sure.’ He gives a little laugh. ‘That was quick, wasn't it?’ He has not opened this one. Lake looks at the plain cover, then at Hal, and does not reach for it yet."
      "Hal admitted that his first claim came from the cover."
      :pattern "question ?thing about the cover")

    (Beat "lake-claim" "hear-corner" lake.id
      "Lake crouches beside the patch. ‘Mine has a corner I folded,’ they say. ‘I did it when I wanted to find a page again.’ Their finger stops short of the book. ‘I think it's near the middle.’ Hal says that sounds worth checking, though a folded corner might not be a name. Lake nods. ‘Still, I want to see if I remember it right.’"
      "Lake remembered a folded corner near the middle."
      :after #("cover-claim")
      :pattern "hear the corner from ?thing")

    (Beat "sam-memory" "recall-desk" sam.id
      "Sam watches Lake's hand. ‘I saw Lake's notebook on the desk at home earlier,’ they say. ‘It was small and tan. I didn't see who brought this one out, and I can't tell you what is on that page.’ Lake makes a face at the ground. Sam smiles. ‘That's all I saw, not an answer I can give you.’"
      "Sam recalled a notebook on the desk but did not see this one arrive."
      :after #("lake-claim")
      :pattern "recall the desk with ?thing")

    (Beat "predict-fold" "predict-corner" lake.id
      "You point toward the middle of the closed notebook. ‘I think we'll find the folded corner there,’ you say. Lake looks pleased for a moment. Hal leans closer but keeps his hands to himself. ‘I'll be interested if we do,’ he says. ‘I thought I remembered a flat page in mine.’ Neither of them has opened the book yet."
      "The visitor predicted that Lake's corner would be folded."
      :after #("sam-memory")
      :pattern "predict the fold with ?thing")

    (Beat "turn-page" "test-corner" lake.id
      "Lake lifts the notebook and opens it near the middle. They turn one leaf, then another. ‘This is the page I meant.’ The corner is flat. Lake rubs it gently and looks at it closely. ‘Oh. I was so sure.’ Hal starts to say something, then waits. Your prediction has failed too. Lake closes the notebook without showing the rest of the page."
      "Lake lifted the notebook and found the remembered corner flat."
      :after #("predict-fold")
      :reveal #(#(notebook.id lake.id))
      :pattern "test the corner with ?thing")

    (Beat "return-patch" "return-notebook" lake.id
      "Lake lowers the closed notebook onto the dry patch again. ‘I might have folded a loose bit of paper, not the page,’ they say. ‘I don't know where that bit went.’ Hal looks at the cover rather than picking it up. Sam turns the crate so its broad top faces them. The notebook is still on the patch, not on the crate."
      "Lake returned the closed notebook to the patch."
      :after #("turn-page")
      :reveal #(#(notebook.id patch))
      :pattern "return the notebook with ?thing")

    (Beat "weigh-plans" "weigh-places" sam.id
      "Sam taps the top of the crate. ‘It could stay here in sight while we think,’ they say. Lake holds their satchel open. ‘Or I could keep it with me and ask Hal again later.’ Hal is willing to wait for either. ‘The flat corner surprised me too,’ he says. Sam asks which place you would favor. The notebook has not moved."
      "Sam set out two possible places without moving the notebook."
      :after #("return-patch")
      :pattern "weigh the places with ?thing")

    (Beat "choose-satchel" "favor-satchel" lake.id
      "You favor Lake's satchel. ‘All right,’ Lake says, taking a breath. ‘I'll keep it with me, but I won't say the corner proved it.’ Hal agrees to ask about it again when they have had time to remember. Sam holds the satchel open for Lake. The notebook remains on the patch while Lake moves their hand toward it."
      "The visitor preferred the satchel; the notebook stayed on the patch."
      :after #("weigh-plans")
      :group "notebook-place"
      :pattern "favor the satchel with ?thing")

    (Beat "lift-book" "lift-for-satchel" lake.id
      "Lake picks up the notebook by its round edge and holds it against their coat. The patch is clear. Hal watches the movement. ‘I can't see the cover from here now,’ he says, stepping back to give Lake room. ‘That's fine. I know what I saw earlier.’ Lake checks that their satchel is open before trying to fit the notebook inside."
      "Lake picked up the notebook for the satchel."
      :after #("choose-satchel")
      :reveal #(#(notebook.id lake.id))
      :pattern "lift for the satchel with ?thing")

    (Beat "tuck-book" "tuck-notebook" lake.id
      "Lake slides the notebook into their satchel and brings the top together. The little book disappears from view. ‘There,’ they say, patting the side once. ‘I can carry it without holding it open.’ Sam lets go of the satchel and Lake takes its strap. Hal looks at the empty patch, then at Lake. He does not ask to see another page."
      "Lake tucked the notebook into their satchel."
      :after #("lift-book")
      :reveal #(#(notebook.id satchel))
      :pattern "tuck the notebook with ?thing")

    (Beat "satchel-end" "leave-with-lake" hal.id
      "‘I'll ask you about it another day,’ Hal tells Lake. Lake gives him a quick smile. ‘And I'll try to remember what I folded.’ Sam picks up nothing yet; the crate can wait while the three stand in the soft air. Lake shifts the satchel strap onto their shoulder. The notebook stays inside, out of sight, as Hal steps aside."
      "Lake kept the notebook in their satchel."
      :after #("tuck-book")
      :pattern "leave it with lake and ?thing")

    (Beat "choose-crate" "favor-crate" sam.id
      "You favor the crate. Sam puts a hand on its edge. ‘There's room on top, and we can see it from here.’ Lake closes their satchel again without putting anything inside. Hal likes being able to look at the cover while he thinks, though he still cannot tell whose it is from that. The notebook remains on the patch for the moment."
      "The visitor preferred the crate; the notebook stayed on the patch."
      :after #("weigh-plans")
      :group "notebook-place"
      :pattern "favor the crate with ?thing")

    (Beat "place-book" "place-on-crate" lake.id
      "Lake lifts the notebook from the patch and sets it on Sam's crate, plain cover up. Sam steadies the crate until Lake's hand is clear. ‘I can see it now,’ Hal says. He squints at the tan cover, then shakes his head. ‘I still can't tell.’ Lake does not open it again. The notebook rests on the broad top, away from the ground."
      "Lake placed the notebook on Sam's crate."
      :after #("choose-crate")
      :reveal #(#(notebook.id crate))
      :pattern "place it on the crate with ?thing")

    (Beat "set-card" "set-card-beside" sam.id
      "Sam takes a blank card from their coat and offers it to you. You set it beside the notebook, not over the cover. ‘We can write down what we remember when we are ready,’ Sam says. Hal turns the card so it will not hang over the edge. Lake likes that the notebook can still be seen. The card and book stay side by side."
      "The visitor placed Sam's card beside the notebook."
      :after #("place-book")
      :reveal #(#(card crate))
      :pattern "set the card beside it with ?thing")

    (Beat "crate-end" "leave-on-crate" lake.id
      "Lake stands back from the crate. ‘We don't have to fill the card yet,’ they say. Hal gives the plain cover one more look, then smiles at Lake. ‘I may remember something better than a color.’ Sam stays beside the crate with them. The notebook and blank card remain in view, with space between them and the edge."
      "The notebook stayed visible on the crate beside the card."
      :after #("set-card")
      :pattern "leave it on the crate with ?thing")

    (Beat "hal-detail" "hear-hal-memory" hal.id
      "Hal folds his arms and considers his first words. ‘I called it mine before I had even touched it. I saw the tan cover, and my mind supplied the rest.’ He gives you a sideways smile. ‘A useful thing to notice about my mind, though it hasn't helped with the notebook.’ He says nothing about seeing inside before Lake opened it."
      "Hal explained how quickly he made his first claim."
      :after #("cover-claim")
      :pattern "hear the first thought from ?thing")

    (Beat "sam-detail" "hear-desk-memory" sam.id
      "‘The desk is at home,’ Sam says. ‘I saw Lake's notebook there earlier, but I wasn't watching the door all day.’ They hold up both hands. ‘I could tell you what I saw then. I couldn't tell you how this notebook came to be on the lane.’ Lake listens without trying to turn Sam's memory into something larger."
      "Sam separated their earlier sight of the desk from this find."
      :after #("sam-memory")
      :pattern "hear the desk memory from ?thing")

    (Beat "lake-detail" "hear-fold-memory" lake.id
      "‘I remember pressing a corner down with my thumb,’ Lake says. They show you the small movement in the air. ‘I remember I wanted to find something again, too. But I can't see the whole page in my head.’ They laugh at their own moving thumb. ‘That's a very small picture to be so sure about, isn't it?’"
      "Lake described the small part of the fold they remembered."
      :after #("lake-claim")
      :pattern "hear the fold memory from ?thing")

    (Beat "mark-flat" "chalk-the-result" sam.id
      "Sam offers you a piece of chalk. You draw one short white dash on the lane, clear of the patch. ‘Flat,’ you say. Lake looks down at it. ‘That's what we saw on that page,’ they agree. Hal notices that the dash does not say whose notebook it is. Sam takes the chalk back, leaving your small mark where everyone can see it."
      "The visitor made a chalk dash for the flat corner."
      :after #("turn-page")
      :reveal #(#(dash lane.id))
      :pattern "chalk the result with ?thing")

    (Beat "crate-detail" "hear-crate-plan" sam.id
      "Sam taps the crate with a knuckle. It gives a hollow sound. ‘I brought it out with me,’ they say. ‘The top is broad enough for the book and a little card beside it.’ They do not promise to leave the crate here all day. ‘For now I can stay with it. If we use it, we can decide what comes next together.’"
      "Sam described the crate and offered to stay beside it."
      :after #("weigh-plans")
      :pattern "hear the crate plan from ?thing")

    (Beat "page-detail" "hear-page-boundary" lake.id
      "‘I showed you the corner, not everything on the page,’ Lake says. ‘I didn't want a whole page read aloud while we were only checking the fold.’ Hal nods. He remembers seeing the corner and its flat edge; he does not claim to have read the rest. Lake draws a small square in the air and lets their hand fall."
      "Lake explained what they chose to show during the test."
      :after #("turn-page")
      :pattern "hear the page boundary from ?thing")
   )
  :rooms [lane.id home.id]
  :closed [home.id]
  :cast {lake.id lane.id sam.id lane.id hal.id lane.id}
  :props {notebook.id patch
          patch lane.id
          crate lane.id
          satchel lake.id
          card None
          dash None}
  :local {patch (Entity "feature" "dry patch" #("patch")
                        "A dry patch beside the paved lane.")
          crate (Entity "feature" "small crate" #("crate")
                        "Sam's small crate has a broad, level top.")
          satchel (Entity "feature" "Lake's satchel" #("satchel")
                          "Lake's satchel has room for a small book.")
          card (Entity "feature" "blank card" #("card")
                       "A small blank card from Sam's coat.")
          dash (Entity "feature" "chalk dash" #("dash")
                       "A short white dash on the lane.")}
  :fixtures [notebook.id patch crate satchel card dash]
  :open-holders {patch "on" crate "on" satchel "in"}
  :aliases {lake.id #("lake") sam.id #("sam") hal.id #("hal")
            notebook.id #("notebook")}
  :details {notebook.id "A small tan notebook with a plain cover and round edges."
            lane.id "The paved lane rises gently. A dry patch and Sam's small crate are beside the way."
            lake.id "Lake watches the little notebook with quick, interested eyes."
            sam.id "Sam stands nearby, ready to listen."
            hal.id "Hal has a soft voice and a quick smile."}
  :answers {"where is the notebook" notebook-place
            "what did we predict" prediction-state
            "what did the test show" test-state
            "who claims the notebook" claim-state
            "what is the plan" plan-state
            "where is the chalk dash" mark-state
            "what did hal see" hal-memory}
  :village v))

(setv common
  #("question hal about the cover"
    "hear the corner from lake"
    "recall the desk with sam"
    "what did we predict"
    "predict the fold with lake"
    "what did we predict"
    "what did the test show"
    "where is the notebook"
    "test the corner with lake"
    "where is the notebook"
    "what did the test show"
    "return the notebook with lake"
    "where is the notebook"
    "weigh the places with sam"))

(setv walkthroughs
  {"satchel-end"
    (+ common
       #("what is the plan"
         "favor the satchel with lake"
         "what is the plan"
         "where is the notebook"
         "lift for the satchel with lake"
         "where is the notebook"
         "tuck the notebook with lake"
         "where is the notebook"
         "leave it with lake and hal"))
   "crate-end"
    (+ common
       #("what is the plan"
         "favor the crate with sam"
         "what is the plan"
         "where is the notebook"
         "place it on the crate with lake"
         "where is the notebook"
         "set the card beside it with sam"
         "where is the notebook"
         "leave it on the crate with lake"))})

(setv optional-walkthroughs
  {"satchel-end"
    (+ common
       #("hear the first thought from hal"
         "hear the desk memory from sam"
         "hear the fold memory from lake"
         "where is the chalk dash"
         "chalk the result with sam"
         "where is the chalk dash"
         "hear the crate plan from sam"
         "hear the page boundary from lake"
         "favor the satchel with lake"
         "where is the notebook"
         "lift for the satchel with lake"
         "where is the notebook"
         "tuck the notebook with lake"
         "where is the notebook"
         "leave it with lake and hal"))
   "crate-end"
    (+ common
       #("favor the crate with sam"
         "where is the notebook"
         "place it on the crate with lake"
         "where is the notebook"
         "hear the first thought from hal"
         "hear the desk memory from sam"
         "hear the fold memory from lake"
         "chalk the result with sam"
         "hear the crate plan from sam"
         "hear the page boundary from lake"
         "set the card beside it with sam"
         "where is the notebook"
         "leave it on the crate with lake"))})
