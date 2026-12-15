"Rafi makes a journey beside the Boat Porch."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      marker (v.fact "alder-boat-store-boat-porch-location-marker")
      store (v.fact "alder-boat-store")
      porch (v.fact "alder-boat-store-boat-porch")
      lane (v.fact "wren-lane")
      jules (v.fact "jules-penn")
      rafi (v.fact "rafi-penn")
      patch "porch-voyage-patch"
      shelf "porch-voyage-shelf"
      counter "porch-voyage-counter"
      stone "porch-voyage-stone"
      boat "porch-voyage-boat"
      ramp "porch-voyage-ramp"
      arrow "porch-voyage-arrow")

(assert (= (marker.one "owner") store.id))
(assert (marker.allowed? "shift" jules.id))
(assert (= (get porch.fields "access") "public"))
(assert (and (= (get jules.fields "pronouns") "he")
             (= (get rafi.fields "pronouns") "he")))
(assert (in lane.id (porch.targets "street")))

(setv entry-room lane.id
      anchor-facts #("alder-boat-store-boat-porch-location-marker"
                     "alder-boat-store"
                     "alder-boat-store-boat-porch"
                     "wren-lane"
                     "jules-penn"
                     "rafi-penn"))

(defn marker-place [w]
  (at-item w marker.id))

(defn boat-place [w]
  (at-item w boat))

(defn arrow-place [w]
  (if (is (.get w.positions arrow) None)
    "The paper arrow has not been made."
    (at-item w arrow)))

(defn prediction [w]
  (cond
    (in "predict-counter" w.story)
      "You predicted that the boat would reach the counter."
    (in "predict-stone" w.story)
      "You predicted that the boat would reach the stone below the counter."
    (in "invite-prediction" w.story)
      "Rafi is waiting for your prediction. The boat is still on the paper ramp."
    True
      "You have not yet made a prediction about the boat."))

(defn rafi-idea [w]
  (cond
    (in "read-marker" w.story)
      "Rafi thought the gray marker had an arrow. Jules turned it, and both sides were plain."
    (in "show-marker" w.story)
      "Rafi has seen the marker on the counter, but has not yet checked both sides."
    True
      "Rafi wants a sign for his journey. He has not yet seen both sides of the marker."))

(defn voyage-result [w]
  (cond
    (in "sail-stone" w.story)
      "The boat slid down the long paper ramp to the stone."
    (in "sail-counter" w.story)
      "The boat slid down the short paper ramp onto the counter."
    (in "aim-stone" w.story)
      "The long ramp is aimed at the stone. The boat has not sailed yet."
    (in "aim-counter" w.story)
      "The short ramp is aimed at the counter. The boat has not sailed yet."
    (in "rig-ramp" w.story)
      "The boat is on the folded paper, waiting for a route."
    True
      "The paper ramp is not ready yet."))

(setv story-type
  (connected-story
    "Rafi and the Gray Island"
    lane.id
    "A little paper boat slides out of Rafi's hands and lands on the pavement of Wren Lane. He stops a step away, his eyes wide behind his glasses. ‘My boat has gone without its captain!’ Jules bends to see it. The stone of the Boat Porch is nearby, and Rafi has a very large journey in mind for a very small boat."
    "Help Rafi make a journey and predict where his paper boat will land."
    {"counter-end" #("counter-voyage" "The boat rests on the counter beside Rafi's paper arrow and the gray marker.")
     "stone-end" #("stone-voyage" "The boat and the gray marker rest together on the stone below the counter.")}
    #(
      (Beat "propose-voyage" "propose-voyage" rafi.id
        "Rafi crouches beside the fallen boat without touching it. ‘It's a boat shop and a journey at the same time,’ he says. ‘You can be the person who knows where we land.’ He points toward the Boat Porch. Jules smiles. ‘I'd like to see that journey. First, let us get the boat off the lane.’ Rafi holds out both hands for your help."
        "Rafi invited the visitor to choose a landing."
        :pattern "plan a voyage with ?thing")

      (Beat "rescue-boat" "rescue-boat" rafi.id
        "You lift the paper boat from the dry pavement and pass it to Rafi. One side has a soft crease, but the folded bottom still holds its shape. He checks it with a finger and gives a small nod. ‘The captain is aboard again.’ Jules steps aside to give you room, and Rafi holds the boat carefully between his hands."
        "The visitor recovered the boat and gave it to Rafi."
        :after #("propose-voyage")
        :reveal #(#(boat rafi.id))
        :pattern "rescue the boat with ?thing")

      (Beat "invite-porch" "invite-porch" jules.id
        "Jules looks toward the wide stone place beside the store. ‘The Boat Porch is a good place to wait, and there is a counter outside.’ Rafi carries his boat there with him, calling back, ‘The shop is open when you arrive!’ Jules follows at an easy pace. You can follow them from Wren Lane to the public Boat Porch."
        "Jules and Rafi went to the Boat Porch."
        :after #("rescue-boat")
        :reveal #(#(jules.id porch.id) #(rafi.id porch.id))
        :pattern "invite ?thing to the porch")

      (Beat "show-marker" "show-marker" jules.id
        "Rafi asks for an island sign. Jules opens the covered high shelf and brings down a small gray oval. He sets it on the public counter himself. ‘This is the Boat Porch location marker,’ he says softly. ‘It belongs to the store. I can move it for you to see.’ The wood has a dry smell, and its rounded edge catches the light."
        "Jules moved the store marker from its shelf to the counter."
        :after #("invite-porch")
        :reveal #(#(marker.id counter))
        :pattern "ask ?thing to show the marker")

      (Beat "read-marker" "read-marker" rafi.id
        "‘There's the arrow!’ Rafi says, pointing at the gray oval. He leans close, then stops. Jules turns the marker over for him: both faces are plain. Rafi blinks. ‘I thought the round end was pointing somewhere.’ He tries the other end with his finger in the air and laughs. The island has a name, he decides, but it needs another way to show a landing."
        "Rafi discovered that neither face of the marker has an arrow."
        :after #("show-marker")
        :pattern "read the island sign with ?thing")

      (Beat "rig-ramp" "rig-ramp" rafi.id
        "Rafi takes a long folded strip of paper from his satchel. With your help he rests it on the counter, making a little ramp, and sets the boat at the top. The paper gives a soft crackle. ‘It can be a short trip onto the counter,’ he says, ‘or we can open the fold and make a long trip down to the stone.’ He keeps one finger behind the boat."
        "Rafi set the boat on a folded paper ramp."
        :after #("read-marker")
        :reveal #(#(ramp counter) #(boat ramp))
        :pattern "rig the paper ramp with ?thing")

      (Beat "invite-prediction" "invite-prediction" rafi.id
        "Rafi peers along the fold. ‘I think it might stop before it gets anywhere,’ he says. ‘The bottom is a bit bent.’ Jules does not answer for you. Rafi wants you to say where you think the boat will land, then help him set the paper for that trip. The boat is still at the top; saying what you expect will not send it off."
        "Rafi invited a prediction before the boat moved."
        :after #("rig-ramp")
        :pattern "consider the landing with ?thing")

      (Beat "predict-counter" "predict-counter" rafi.id
        "You predict that the boat will reach the counter on a short trip. Rafi presses his lips together and studies the crease in its bottom. ‘I still think it might stop on the paper,’ he says. ‘Let's find out.’ He keeps his finger behind the boat. The folded ramp has not been aimed yet, and neither the boat nor the marker has moved."
        "The visitor predicted a landing on the counter."
        :after #("invite-prediction")
        :group "landing-choice"
        :pattern "predict the counter with ?thing")

      (Beat "aim-counter" "aim-counter" rafi.id
        "You turn the short end of the folded paper toward a clear part of the counter. Rafi keeps the boat at the top while you make the fold firm with a thumb. The far end rests flat against the wood. ‘That's a little hill,’ he says, lowering his head to see along it. Jules watches the boat rather than touching the paper."
        "The visitor aimed the short ramp at the counter."
        :after #("predict-counter")
        :pattern "aim the short ramp with ?thing")

      (Beat "sail-counter" "sail-counter" rafi.id
        "‘Ready, captain?’ Rafi lifts his finger. The boat slips down the paper, bumps over the end and comes to rest on the counter. For a moment he looks closely at the clear stretch behind it. ‘It did get there!’ He taps the bent bottom and grins at you. Your prediction was right for this short trip, though he had expected the boat to stop."
        "The boat slid from the ramp onto the counter."
        :after #("aim-counter")
        :reveal #(#(boat counter))
        :pattern "launch the short voyage with ?thing")

      (Beat "make-arrow" "make-arrow" rafi.id
        "Rafi tears a small arrow from the spare end of his paper. You help him lay it on the counter, pointing toward the boat. It sits beside the gray marker, not on it. ‘Now the island can tell the captain which way,’ he says. Jules looks from the plain oval to the paper arrow. ‘And the marker is still just as we found it.’"
        "Rafi and the visitor made a separate paper arrow."
        :after #("sail-counter")
        :reveal #(#(arrow counter))
        :pattern "make a paper arrow with ?thing")

      (Beat "counter-end" "counter-end" jules.id
        "Jules bends until his eyes are level with the counter. ‘I can see the little boat from here, and I can see which way Rafi's arrow points.’ Rafi names the counter the Gray Island shop and offers you an imaginary ticket home. Jules accepts one too, holding it between two empty fingers. The boat, arrow and marker remain where the journey ended."
        "The short journey ended on the counter."
        :after #("make-arrow")
        :pattern "visit the counter island with ?thing")

      (Beat "predict-stone" "predict-stone" rafi.id
        "You predict that the boat will reach the stone on a long trip. Rafi looks from the paper to the floor. ‘That is a long way for a bent boat,’ he says. He thinks it may stop on the paper, but he wants to try your idea. His finger stays behind the boat. The long ramp is not open yet, and nothing has sailed."
        "The visitor predicted a landing on the stone."
        :after #("invite-prediction")
        :group "landing-choice"
        :pattern "predict the stone with ?thing")

      (Beat "aim-stone" "aim-stone" rafi.id
        "You and Rafi open the long fold and stretch it from the counter down to a clear patch of stone. Jules steadies the upper end while you smooth the lower end flat. Rafi places his finger behind the boat again. ‘A very long river,’ he says. The gray marker remains on the counter, above the place you have chosen for the landing."
        "The visitor aimed the long ramp at the stone."
        :after #("predict-stone")
        :pattern "aim the long ramp with ?thing")

      (Beat "sail-stone" "sail-stone" rafi.id
        "Rafi lets go. The boat slides down the long paper fold, slows at a crease, then slips off onto the stone. He drops to his knees beside it. ‘It didn't stop!’ He looks up at you with a smile. Your prediction was right for this trip; his guess about the bent bottom was not. The paper ramp still reaches down from the counter."
        "The boat slid from the ramp onto the stone."
        :after #("aim-stone")
        :reveal #(#(boat stone))
        :pattern "launch the long voyage with ?thing")

      (Beat "mark-stone" "mark-stone" jules.id
        "Rafi points to the boat. ‘Can the island come down here too?’ Jules lifts the gray marker from the counter and places it on the stone beside the boat. He turns its plain face up. Rafi looks at the two shapes together. ‘Now I know where the boat is, even without an arrow.’ Jules leaves a little space between the paper and the wood."
        "Jules moved the marker from the counter to the stone."
        :after #("sail-stone")
        :reveal #(#(marker.id stone))
        :pattern "ask ?thing to mark the stone")

      (Beat "stone-end" "stone-end" rafi.id
        "Rafi crouches beside the boat and the gray oval. ‘This is the island after a very long river,’ he says. He offers you an imaginary ticket to walk all the way around it. You take three small steps; he takes five and counts them aloud. Jules watches with a quick smile. The boat and the marker remain on the stone together."
        "The long journey ended on the stone."
        :after #("mark-stone")
        :pattern "visit the stone island with ?thing")

      (Beat "boat-story" "boat-story" rafi.id
        "Rafi tells you how he made the boat from one sheet of paper. ‘The first one had a hole, and the second one had no point. This one has two points.’ He holds up two fingers. ‘I didn't make the captain yet. The captain can be very small, or just pretend.’ He seems pleased by the idea that a captain need not take up any room."
        "Rafi described making his paper boat."
        :after #("rescue-boat")
        :pattern "hear the boat story from ?thing")

      (Beat "shelf-story" "shelf-story" jules.id
        "Jules describes the high shelf where the marker was kept. Its cover hid the little oval until he brought it down. ‘I nearly missed it myself when I first looked,’ he says. He holds his fingers an inch apart to show how small it is, then widens the space a little. ‘No, more like that.’ Rafi tries the same measure with his own hands."
        "Jules described finding the marker on its covered shelf."
        :after #("show-marker")
        :pattern "hear the shelf story from ?thing")

      (Beat "captain-story" "captain-story" rafi.id
        "‘A captain has to know where to stop,’ Rafi says. He makes a tiny voice: ‘Hello, is this the island?’ In a deeper voice he answers himself, ‘Not yet. That's a paper hill.’ He invites you to be the person on the island rather than the captain. ‘You don't have to be gray,’ he adds, after a careful look at your sleeve."
        "Rafi gave the visitor a part in his pretend journey."
        :after #("rig-ramp")
        :pattern "meet the captain with ?thing")

      (Beat "plain-story" "plain-story" jules.id
        "Jules remembers Rafi pointing at the oval. ‘I could see why he thought an end might show a way,’ he says. ‘But when I turned it over, there was no arrow on either face.’ He draws an oval in the air with one finger and then an arrow beside it. ‘Those are two different shapes, even if you want them to do the same job.’"
        "Jules remembered Rafi's mistake about the plain marker."
        :after #("read-marker")
        :pattern "recall the plain sides with ?thing")
      )
    :rooms [lane.id porch.id]
    :cast {jules.id lane.id rafi.id lane.id}
    :props {marker.id shelf
            patch lane.id
            shelf porch.id
            counter porch.id
            stone porch.id
            boat patch
            ramp None
            arrow None}
    :local {patch (Entity "feature" "the pavement patch" #("patch")
                    "A dry patch of pavement on Wren Lane.")
            shelf (Entity "feature" "the high shelf" #("shelf")
                    "A high shelf with a cover over its contents.")
            counter (Entity "feature" "the porch counter" #("counter")
                      "A public counter at the Boat Porch.")
            stone (Entity "feature" "the landing stone" #("stone")
                    "A clear patch of stone below the porch counter.")
            boat (Entity "feature" "the paper boat" #("boat")
                   "A small folded paper boat with a crease in its bottom.")
            ramp (Entity "feature" "the paper ramp" #("ramp")
                   "A long folded strip of paper for the boat's journey.")
            arrow (Entity "feature" "the paper arrow" #("arrow")
                    "A small arrow torn from paper.")}
    :details {lane.id "Wren Lane has a paved walk and a low curb. The Boat Porch is close by."
              porch.id "The Boat Porch is a wide, open place with a stone floor and a public counter."
              marker.id "A small, light, gray wooden oval with rounded edges and plain faces."}
    :aliases {jules.id #("jules")
              rafi.id #("rafi")
              marker.id #("marker" "location marker")
              porch.id #("porch")}
    :fixtures [marker.id patch shelf counter stone boat ramp arrow]
    :open-holders {patch "on" counter "on" stone "on" ramp "on"}
    :answers {"where is the marker" marker-place
              "where is the boat" boat-place
              "where is the arrow" arrow-place
              "what did rafi think" rafi-idea
              "what did i predict" prediction
              "what happened to the boat" voyage-result}
    :village v))

(setv common
  #("plan a voyage with rafi"
    "where is the boat"
    "rescue the boat with rafi"
    "where is the boat"
    "invite jules to the porch"
    "go to boat porch"
    "where is the marker"
    "ask jules to show the marker"
    "where is the marker"
    "read the island sign with rafi"
    "where is the boat"
    "rig the paper ramp with rafi"
    "where is the boat"
    "consider the landing with rafi"))

(setv walkthroughs
  {"counter-end"
   (+ common
      #("predict the counter with rafi"
        "what did i predict"
        "aim the short ramp with rafi"
        "where is the boat"
        "launch the short voyage with rafi"
        "where is the boat"
        "make a paper arrow with rafi"
        "where is the arrow"
        "visit the counter island with jules"))
   "stone-end"
   (+ common
      #("predict the stone with rafi"
        "what did i predict"
        "aim the long ramp with rafi"
        "where is the boat"
        "launch the long voyage with rafi"
        "where is the boat"
        "where is the marker"
        "ask jules to mark the stone"
        "where is the marker"
        "visit the stone island with rafi"))})

(setv optional-walkthroughs
  {"counter-end"
   (+ common
      #("hear the boat story from rafi"
        "hear the shelf story from jules"
        "meet the captain with rafi"
        "recall the plain sides with jules"
        "predict the counter with rafi"
        "aim the short ramp with rafi"
        "where is the boat"
        "launch the short voyage with rafi"
        "where is the boat"
        "make a paper arrow with rafi"
        "visit the counter island with jules"))
   "stone-end"
   (+ common
      #("hear the boat story from rafi"
        "hear the shelf story from jules"
        "meet the captain with rafi"
        "recall the plain sides with jules"
        "predict the stone with rafi"
        "aim the long ramp with rafi"
        "where is the boat"
        "launch the long voyage with rafi"
        "where is the boat"
        "where is the marker"
        "ask jules to mark the stone"
        "where is the marker"
        "visit the stone island with rafi"))})
