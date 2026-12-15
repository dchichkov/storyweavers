"A paper bird changes hands on Primrose Road."
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      sacha (v.fact "sacha-noel")
      arno (v.fact "arno-noel")
      farah (v.fact "farah-bakr")
      road (v.fact "primrose-road")
      meadow (v.fact "low-meadow")
      home (v.fact "primrose-21-primrose-road")
      bird "noel-fold-bird"
      tray "noel-fold-tray"
      stone "noel-fold-stone")

(assert (and (= (get sacha.fields "pronouns") "they")
             (= (get arno.fields "pronouns") "he")
             (= (get farah.fields "pronouns") "she")))
(assert (in arno.id (sacha.targets "child")))
(assert (in farah.id (sacha.targets "neighbor")))
(assert (and (= (road.attribute "access") "open")
             (= (get home.fields "access") "family")))
(assert (in meadow.id (road.targets "joins")))

(setv entry-room road.id
      anchor-facts #("sacha-noel" "arno-noel" "farah-bakr"
                     "primrose-road" "low-meadow" "primrose-21-primrose-road"))

(defn bird-place [w]
  (at-item w bird))

(defn farah-place [w]
  (at-item w farah.id))

(defn carrier-plan [w]
  (cond
    (in "arno-finish" w.story) "Arno has the bird. He plans to give it to Suri later."
    (in "farah-finish" w.story) "Farah has the bird. She plans to give it to Suri later."
    (in "arno-choice" w.story) "Arno is to carry the bird, but the handoff to him has not happened yet."
    (in "farah-choice" w.story) "Farah is to carry the bird, but the handoff to her has not happened yet."
    (in "compare-carriers" w.story) "Arno and Farah are both willing to carry the bird. No carrier has been chosen."
    True "No carrier has been chosen."))

(defn wing-state [w]
  (cond
    (in "steady-wing" w.story) "Farah helped press the open wing back into shape. Arno's earlier fold was the one that came open."
    (in "arno-mistake" w.story) "Arno pressed the wing the wrong way. It came open when the bird fell."
    True "One wing came open when the bird fell. Sacha and Arno have not yet explained the fold."))

(defn farah-knowledge [w]
  (cond
    (in "share-plan" w.story) "Sacha told Farah that the paper bird is a surprise for Suri. Farah knows what she is helping to protect."
    (in "farah-help" w.story) "Farah knows that the bird needs a fold, but Sacha has not told her who it is for."
    (in "invite-farah" w.story) "Farah knows that Sacha wants help with a paper bird. Sacha has not yet told her who it is for."
    True "Farah has not yet been asked to help with the bird."))

(setv story-type
 (connected-story
  "The Bird with the Open Wing"
  road.id
  "A yellow paper bird skips out of Sacha's hands and lands on Primrose Road. One wing flips open. Arno makes a small sound and stops himself from running after it. Sacha looks down the road, then at you. ‘It's for Suri,’ they say softly. ‘She can't see it yet.’ A breeze lifts the bird's tail."
  "Help Sacha and Arno save the surprise, and decide who will carry the bird for Suri."
  {"arno-finish" #("bird-with-arno" "Arno carries the paper bird, with its wings clear of his coat.")
   "farah-finish" #("bird-with-farah" "Farah carries the paper bird, with room for its wings in her open hand.")}
  #(
    (Beat "notice-bird" "notice-bird" sacha.id
     "Sacha bends toward the yellow bird, then pauses as another breeze catches its tail. ‘I was going to give it to Suri later,’ they say. ‘Please don't call her out to see it.’ Arno watches the open wing, his hands tucked behind his back. A wooden tray stands nearby, but the bird is still on the road."
     "Sacha wants to keep the bird a surprise for Suri."
     :pattern "notice the bird with ?thing")

    (Beat "arno-mistake" "hear-mistake" arno.id
     "Arno points to the open wing. ‘I thought the fold went the other way, so I pressed it hard,’ he says. ‘It looked fine until Sacha lifted it.’ He rubs his thumb along his own palm. Sacha doesn't blame him. The wing has opened rather than torn, but the bird won't stay in shape as it is."
     "Arno explained the fold he pressed the wrong way."
     :after #("notice-bird") :pattern "hear about the fold from ?thing")

    (Beat "lift-bird" "lift-bird" sacha.id
     "You crouch beside Sacha and lift the bird by its body, not by the open wing. The paper is cool and light in your hands. Sacha holds a hand near it until the breeze passes, then lets you keep it. ‘Thank you,’ they say. Arno leans close enough to see the loose fold without touching it."
     "The visitor lifted the bird from the road."
     :after #("arno-mistake") :reveal #(#(bird "pack"))
     :pattern "lift the bird with ?thing")

    (Beat "seek-help" "seek-help" sacha.id
     "Sacha looks toward Low Meadow. ‘Farah may be there. She's our neighbor, and she has a good eye for a fold. Would you ask her to come?’ Arno offers to follow, but Sacha asks him to stay with them. ‘We can keep the tray from blowing over while you go.’ Arno plants a hand on its edge."
     "Sacha asked the visitor to invite Farah."
     :after #("lift-bird") :pattern "ask ?thing where to find help")

    (Beat "invite-farah" "invite-farah" farah.id
     "Farah listens on Low Meadow, then smiles at the yellow paper in your hands. ‘A bird in trouble? I can come and have a look.’ She picks up a small smooth stone from beside the path. ‘This might hold a tray steady.’ Farah walks ahead to Primrose Road, leaving you free to follow her there."
     "Farah went to Primrose Road with a small stone."
     :after #("seek-help") :reveal #(#(farah.id road.id))
     :pattern "invite ?thing to see the bird")

    (Beat "farah-help" "farah-help" farah.id
     "Farah bends to study the open wing while you hold the bird. ‘I can press this, but tell me what matters first,’ she says. ‘Does it need to open again? Who is it for?’ Sacha's hand rises toward the paper and stops. Arno looks from Sacha to Farah. He wants the fold fixed; Sacha still wants a surprise."
     "Farah asked for enough information to help."
     :after #("invite-farah") :pattern "show the loose wing to ?thing")

    (Beat "share-plan" "share-plan" sacha.id
     "Sacha takes a breath. ‘It's for Suri. I'd like both wings to stay open so she can see the bird at once.’ Farah nods. ‘I won't tell her. Now I know which way to press.’ Arno gives Sacha a quick smile. They have shared the plan with Farah, not called Suri out or shown her the bird."
     "Sacha told Farah the bird is a surprise for Suri."
     :after #("farah-help") :pattern "ask ?thing to share the plan")

    (Beat "steady-wing" "steady-wing" farah.id
     "Farah sets her smooth stone on the tray and asks you to hold the bird by its body. She eases the open wing along the first crease, then presses it with one finger. Arno watches the direction of her hand. When she lets go, the wing stays open beside the other. The bird remains in your hands."
     "Farah pressed the wing; the visitor still holds the bird."
     :after #("share-plan") :reveal #(#(stone tray))
     :pattern "steady the wing with ?thing")

    (Beat "compare-carriers" "compare-carriers" arno.id
     "Arno lifts his chin. ‘I can carry it to Suri. I'll keep it away from my coat.’ Farah offers her open hand instead. ‘Or I can hold it for her, if you'd rather have both your hands free.’ Sacha looks at the two of them. ‘You helped us get this far,’ they tell you. ‘Which way shall we try?’"
     "Arno and Farah offered different ways to carry the bird."
     :after #("steady-wing") :pattern "compare the carriers with ?thing")

    (Beat "arno-choice" "choose-arno" arno.id
     "You choose Arno. He opens his hands and then closes them again, waiting rather than reaching for the paper. ‘I'll carry it by the body,’ he says. Farah suggests resting it on the tray first so he can see where to put his fingers. Sacha agrees. The bird is still in your hands; Arno hasn't taken it yet."
     "Arno was chosen as carrier; the bird has not moved."
     :after #("compare-carriers") :group "carrier-choice"
     :pattern "choose ?thing as the carrier")

    (Beat "tray-bird" "settle-bird" arno.id
     "You lower the bird onto the wooden tray. Its feet are only folds in the paper, but the body rests between them, and both wings stand clear. Farah's stone keeps the tray from shifting. Arno holds a finger beside the bird without touching it. ‘Here?’ he asks. Sacha points to the middle of the body."
     "The visitor placed the bird on the tray."
     :after #("arno-choice") :carry #(bird) :reveal #(#(bird tray))
     :pattern "settle the bird on the tray with ?thing")

    (Beat "arno-practice" "practice-arno" arno.id
     "Arno makes a small space between his thumb and finger beside the bird. ‘Not the wing,’ he says, and moves his hand toward the middle instead. He stops before touching it. Sacha grins. ‘That looks better than my first try.’ Farah lifts her hand from the tray; the stone keeps it in place."
     "Arno found a way to hold the bird by its body."
     :after #("tray-bird") :pattern "practice the grip with ?thing")

    (Beat "arno-finish" "give-arno" arno.id
     "You lift the bird from the tray and offer its body to Arno. He takes it between thumb and finger, leaving the wings clear. For a moment he holds it very still, then takes one careful step. The wings stay open. ‘I'll wait until Suri can see it properly,’ he says. Sacha's quick smile returns."
     "The bird changed hands to Arno."
     :after #("arno-practice") :reveal #(#(bird arno.id))
     :pattern "give the bird to ?thing")

    (Beat "farah-choice" "choose-farah" farah.id
     "You choose Farah. ‘I'll hold it until Suri is ready,’ she says, and keeps her hand open. Sacha asks to hold the bird for a moment first: they want to show Farah the fold that came loose. Farah waits. Nothing has changed hands yet, and the yellow wings are still beside your fingers."
     "Farah was chosen as carrier; the bird has not moved."
     :after #("compare-carriers") :group "carrier-choice"
     :pattern "choose to leave the bird with ?thing")

    (Beat "sacha-holds" "entrust-sacha" sacha.id
     "You pass the bird to Sacha, who takes it gently by the middle. Arno watches the wing that gave him trouble. Sacha turns the bird so Farah can see the crease without having to pull at it. The yellow paper makes a small sound against their finger. Farah keeps her hand ready, but doesn't take it yet."
     "The visitor passed the bird to Sacha."
     :after #("farah-choice") :carry #(bird) :reveal #(#(bird sacha.id))
     :pattern "entrust the bird to ?thing")

    (Beat "show-farah" "show-farah" farah.id
     "Sacha holds the bird out for Farah to see. ‘This was the fold that opened,’ they say, pointing without pressing it. Farah follows the crease with her eyes. ‘I see it. I'll keep my fingers under the body and leave the wings alone.’ Arno tries the same shape with his empty hand and nods."
     "Sacha showed Farah which fold needs room."
     :after #("sacha-holds") :pattern "show the crease to ?thing")

    (Beat "farah-finish" "pass-farah" farah.id
     "At your word, Sacha passes the bird into Farah's open hand. She supports the body from below, with the wings standing free. ‘There,’ she says. ‘I can keep it like this until Suri is ready.’ Arno takes a step beside her to see; the wing stays in place. Sacha lets their empty hand fall to their side."
     "Sacha passed the bird to Farah."
     :after #("show-farah") :reveal #(#(bird farah.id))
     :pattern "pass the bird to ?thing")

    (Beat "arno-memory" "hear-arno" arno.id
     "Arno shows you the movement he made earlier, pressing one palm across the other. ‘I thought a hard press would make it stay,’ he says. ‘It did, for a little while.’ He turns his hands over and tries a softer press. ‘Next time I'll ask which way first.’ He keeps his hands away from the bird."
     "Arno described how he made the mistaken fold."
     :after #("arno-mistake") :pattern "hear the earlier press from ?thing")

    (Beat "sacha-surprise" "hear-sacha" sacha.id
     "‘Suri likes to see things open,’ Sacha says. They hold two fingers apart like wings, then smile at the little shape they have made. ‘I wanted her to find a bird, not a flat bit of paper. She can decide what to do with it after that.’ They lower their hand before anyone comes along the road."
     "Sacha explained the surprise they want for Suri."
     :after #("share-plan") :pattern "hear about the surprise from ?thing")

    (Beat "farah-stone" "hear-farah" farah.id
     "Farah turns her palm upward. ‘A light thing can be harder to keep still than a heavy one,’ she says. ‘At the kiosk I notice how a small draft can move paper across a counter.’ She gives a warm laugh. ‘That doesn't make me a bird maker, but I can watch where the paper wants to go.’"
     "Farah described why she watches light paper."
     :after #("farah-help") :pattern "hear about light paper from ?thing")

    (Beat "arno-wait" "ask-arno-wait" arno.id
     "Arno looks toward the house, then back at you. ‘I can wait,’ he says. ‘I nearly ran after it before, and that wouldn't have helped the wing.’ He presses his elbows against his sides to show how still he can be, then laughs when he begins to wobble. Sacha laughs too, quietly enough not to call anyone over."
     "Arno said he can wait for Suri."
     :after #("compare-carriers") :pattern "ask ?thing about waiting")
   )
  :rooms [road.id meadow.id home.id]
  :closed [home.id]
  :cast {sacha.id road.id arno.id road.id farah.id meadow.id}
  :props {bird road.id tray road.id stone None}
  :local {bird (Entity "item" "the paper bird" #("bird" "paper bird")
                       "A small bird folded from yellow paper, with two pointed wings.")
          tray (Entity "feature" "the wooden tray" #("tray" "wooden tray")
                       "A flat wooden tray with room for a small paper bird.")
          stone (Entity "feature" "the smooth stone" #("stone" "smooth stone")
                        "A small smooth stone, heavy enough to hold the tray steady.")}
  :fixtures [bird tray stone]
  :open-holders {tray "on"}
  :aliases {sacha.id #("sacha") arno.id #("arno") farah.id #("farah")}
  :answers {"where is the paper bird" bird-place
            "where is farah" farah-place
            "who will carry the bird" carrier-plan
            "what happened to the wing" wing-state
            "what does farah know" farah-knowledge}
  :village v))

(setv common
 #("notice the bird with sacha"
   "hear about the fold from arno"
   "lift the bird with sacha"
   "ask sacha where to find help"
   "go to low meadow"
   "invite farah to see the bird"
   "go to primrose road"
   "show the loose wing to farah"
   "ask sacha to share the plan"
   "steady the wing with farah"
   "compare the carriers with arno"))

(setv walkthroughs
 {"arno-finish"
  (+ common #("choose arno as the carrier"
              "settle the bird on the tray with arno"
              "practice the grip with arno"
              "give the bird to arno"))
  "farah-finish"
  (+ common #("choose to leave the bird with farah"
              "entrust the bird to sacha"
              "show the crease to farah"
              "pass the bird to farah"))})

(setv optional-walkthroughs
 {"arno-finish"
  #("notice the bird with sacha"
    "hear about the fold from arno"
    "hear the earlier press from arno"
    "lift the bird with sacha"
    "ask sacha where to find help"
    "go to low meadow"
    "invite farah to see the bird"
    "go to primrose road"
    "show the loose wing to farah"
    "hear about light paper from farah"
    "ask sacha to share the plan"
    "hear about the surprise from sacha"
    "steady the wing with farah"
    "compare the carriers with arno"
    "ask arno about waiting"
    "choose arno as the carrier"
    "settle the bird on the tray with arno"
    "practice the grip with arno"
    "give the bird to arno")
  "farah-finish"
  (+ common #("ask arno about waiting"
              "choose to leave the bird with farah"
              "entrust the bird to sacha"
              "hear about the surprise from sacha"
              "show the crease to farah"
              "pass the bird to farah"))})
