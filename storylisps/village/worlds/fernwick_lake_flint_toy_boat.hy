"Lake's boat meets a turning basin."
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      boat (v.fact "lake-flint-toy-boat")
      lake (v.fact "lake-flint")
      sam (v.fact "sam-flint")
      home (v.fact "fernwick-23-cress-lane")
      lane (v.fact "cress-lane")
      basin "boat-trial-basin"
      mat "boat-trial-mat"
      paddle "boat-trial-paddle")

(assert (and (= (boat.attribute "base") "wood")
             (= (boat.attribute "use") "float")
             (= (boat.one "owner") lake.id)))
(assert (and (boat.allowed? "shift" lake.id)
             (boat.allowed? "lend" lake.id)))
(assert (and (= (get lake.fields "pronouns") "they")
             (= (get sam.fields "pronouns") "they")
             (in lake.id (sam.targets "child"))))
(assert (and (= (get home.fields "access") "family")
             (= (home.one "street") lane.id)))
(assert (in "school-brae" (lane.targets "joins")))

(setv entry-room lane.id
      anchor-facts #("lake-flint-toy-boat" "lake-flint" "sam-flint"
                     "fernwick-23-cress-lane" "cress-lane"))

(defn boat-place [w]
  (at-item w boat.id))

(defn prediction [w]
  (cond
    (in "predict" w.story)
      (if (in "sam-guess" w.story)
        "You and Lake predicted a straight course. Sam thought the turning water would stop before the boat was released. Those were guesses made before the first launch."
        "You and Lake have predicted a straight course. Sam has not yet said what they expect the water to do.")
    True
      "Nobody has made a prediction for this trial yet. Lake wants a guess before the boat touches the water."))

(defn first-result [w]
  (if (in "first-float" w.story)
    "On the first launch, the boat turned with the water instead of traveling straight. Lake saw the gray trim come round past the same side of the basin. Sam saw the water was still moving; their guess that it would have stopped was wrong."
    "The first launch has not happened. A turning surface is visible in the basin, but nobody has yet seen what it will do to the boat."))

(defn water-state [w]
  (cond
    (in "swirl-water" w.story)
      "You set the water turning with the paddle for the second trial. The boat's path in that turning water is a separate observation from the first launch."
    (in "settle-water" w.story)
      "You steadied the basin and waited until the little marks on the surface stopped traveling. The second trial uses that still water."
    (or (in "lift-calm" w.story) (in "lift-turn" w.story))
      "Lake has lifted the boat clear. No one has yet prepared the water for the chosen second trial."
    (in "first-float" w.story)
      "The water was still turning at the first launch. No one has yet prepared a second trial."
    True
      "Sam has just filled the basin. A small turning motion remains from their hand; whether it will still matter at launch is a question to test."))

(defn test-state [w]
  (cond
    (in "calm-end" w.story)
      "The still-water trial is complete. Lake lifted the boat out afterward and left it on the mat."
    (in "turn-end" w.story)
      "The turning-water trial is complete. Lake left the boat afloat in the basin."
    (in "calm-test" w.story)
      "In the still-water trial, Lake released the boat gently and it traveled only a short way without turning all the way around. It is still in the basin."
    (in "turn-test" w.story)
      "In the turning-water trial, Lake released the boat gently and it turned with the moving water. It is still in the basin."
    (in "settle-water" w.story)
      "You chose still water and have prepared it. Lake has not yet released the boat for that trial."
    (in "swirl-water" w.story)
      "You chose turning water and have set it turning. Lake has not yet released the boat for that trial."
    (in "choose-calm" w.story)
      "You chose to try still water. That choice did not move the boat; the second trial is not ready yet."
    (in "choose-turn" w.story)
      "You chose to set the water turning again. That choice did not move the boat; the second trial is not ready yet."
    (in "discuss" w.story)
      "The two proposed tests are still water and water deliberately set turning again. You have not chosen between them."
    True
      "There is no chosen second test yet. First, Lake wants everyone to see what happens at the initial launch."))

(defn witness [w]
  (+ (first-result w) " " (boat-place w) " " (test-state w)))

(setv story-type
 (connected-story
  "The Boat That Turned" lane.id
  "The water in a basin on Cress Lane is turning, though Sam's hand is already out of it. Lake holds a small tan boat and says, ‘Quick, make a guess before it goes in!’ Sam is not as sure as they sound. The home beside the lane is private; the whole experiment can happen outside."
  "Predict the boat's first course, then choose and carry out one of two tests of the surprising result."
  {"calm-end" #("still-water" "Lake's boat rests on the mat after the still-water test.")
   "turn-end" #("turning-water" "Lake's boat remains afloat after the turning-water test.")}
  #(
   (Beat "ask-lake" "ask-lake" lake.id
    "Lake holds the little boat level in both hands, its gray trim catching the light. ‘I wanted it to cross the basin, not just sit on a shelf,’ they say. Sam has brought the basin outside, and the water is still curling from being filled. Lake grins at you. ‘Don't tell me afterward that you knew. Say it first.’"
    "Lake invited a prediction before the launch of their boat."
    :pattern "ask ?thing about the boat")

   (Beat "predict" "predict" lake.id
    "You predict that the boat will travel straight across the basin. Lake points from one rim to the other. ‘That's my guess too. The boat has a round edge, but I'll put it in straight.’ They hold it above the mat rather than over the water, so nobody can mistake the prediction for a result. Sam watches the small ripples."
    "You and Lake predicted a straight course."
    :after #("ask-lake")
    :pattern "predict a straight course with ?thing")

   (Beat "sam-guess" "sam-guess" sam.id
    "Sam bends to the basin and follows a bright mark on the surface. ‘I think the water will stop before Lake lets go,’ they say. ‘Then we can see the boat's own course.’ Lake points out that the mark is still moving. Sam smiles. ‘It is now. I'm guessing about the moment it goes in, not this moment.’"
    "Sam predicted that the water would stop before release."
    :after #("predict")
    :pattern "ask ?thing for a water prediction")

   (Beat "launch-agreement" "launch-agreement" lake.id
    "Lake turns the boat so you can see its smooth wooden base. ‘It's mine, and I'll put it in,’ they say. ‘You can watch the gray trim. Tell me when it points toward Sam again.’ Sam moves back from the basin. Lake has not lent the boat or put it in the water yet; the prediction is still only a prediction."
    "Lake agreed to launch their own boat while you watch."
    :after #("sam-guess")
    :pattern "agree on the launch with ?thing")

   (Beat "first-float" "first-float" lake.id
    "Lake lowers the boat gently and lets go. Instead of crossing straight, it turns; the gray trim comes round toward Sam, then past them. ‘There!’ you call. The water carries a bright curl alongside the hull. Sam leans close. ‘I was wrong. It hadn't stopped.’ Lake laughs, but keeps watching until the boat has made its slow turn."
    "The first launch turned with the still-moving water."
    :after #("launch-agreement")
    :reveal #(#(boat.id basin))
    :pattern "launch the boat with ?thing")

   (Beat "discuss" "discuss" lake.id
    "‘Was it the boat or the water?’ Lake asks. Sam suggests lifting the boat and waiting for the basin to become still, then releasing it in the same way. Lake offers another idea: set the water turning again and see whether the turn comes back. They point to the little paddle on the mat. Both want you to choose the next test."
    "Lake and Sam proposed still-water and turning-water tests."
    :after #("first-float")
    :pattern "discuss the next test with ?thing")

   (Beat "choose-calm" "choose-calm" lake.id
    "You choose to wait for still water. Lake nods. ‘If it goes straight then, the turning water might have helped it turn before.’ Sam adds that one short trial will not settle every question about the boat. Lake reaches toward the basin but waits for your signal. The boat remains afloat; choosing a test has not lifted it out."
    "You chose a still-water test; the boat remained in the basin."
    :after #("discuss") :group "water-choice"
    :pattern "choose still water with ?thing")

   (Beat "lift-calm" "lift-calm" lake.id
    "At your signal, Lake reaches into the basin and lifts their boat by its sides. A drop runs from the rounded wooden base back into the water. ‘I'll hold it while you make the water still,’ they say. Sam points to the moving reflection rather than touching the basin. Lake keeps the boat clear, and the basin no longer holds it."
    "Lake lifted the boat and holds it for the still-water test."
    :after #("choose-calm")
    :reveal #(#(boat.id lake.id))
    :pattern "lift for still water with ?thing")

   (Beat "settle-water" "settle-water" basin
    "You steady the basin with both hands and wait. A ring from Lake's last drop widens, touches the rim and disappears; the bright mark no longer travels around the surface. ‘Now,’ Sam says softly, then lets you check for yourself. Lake holds the boat ready nearby. You have changed the water for the test without putting the boat back yet."
    "You steadied the basin and waited for still water."
    :after #("lift-calm")
    :pattern "settle the water in ?thing")

   (Beat "calm-test" "calm-test" lake.id
    "Lake lowers the boat gently, pointing it as before, and lets go. It moves a short way, but the gray trim does not come all the way round. You and Sam watch the same side of the hull. ‘That looks different,’ Lake says. Sam agrees: the water was still this time. The boat remains in the basin after the release."
    "In still water the boat did not make the earlier full turn."
    :after #("settle-water")
    :reveal #(#(boat.id basin))
    :pattern "release into still water with ?thing")

   (Beat "calm-end" "calm-end" lake.id
    "Lake lifts the boat from the still basin and sets it on the mat, gray trim on top. They wipe a drop from the wooden base with the edge of the mat. ‘I want to try a longer crossing another day,’ they say. Sam looks at the quiet water. ‘And I'll look before I say it has stopped.’ The boat stays visible on the mat."
    "Lake left the boat on the mat after the still-water test."
    :after #("calm-test")
    :reveal #(#(boat.id mat))
    :pattern "finish the still test with ?thing")

   (Beat "choose-turn" "choose-turn" lake.id
    "You choose to set the water turning again. Lake smiles. ‘Let's see if we can get that turn back.’ Sam points to the paddle on the mat and asks you to make the water move before Lake releases the boat. Lake is ready to lift it, but has not done so. The choice leaves the boat floating exactly where it was."
    "You chose a turning-water test; the boat remained in the basin."
    :after #("discuss") :group "water-choice"
    :pattern "choose turning water with ?thing")

   (Beat "lift-turn" "lift-turn" lake.id
    "At your signal, Lake lifts their boat by its sides and holds it above the mat. A bead of water falls from the gray trim. ‘Give me a moment after you set the water turning,’ they say, ‘so I can point it the same way as before.’ Sam watches the empty basin while Lake keeps hold of the boat. The water has not been set turning again yet."
    "Lake lifted the boat and holds it for the turning-water test."
    :after #("choose-turn")
    :reveal #(#(boat.id lake.id))
    :pattern "lift for turning water with ?thing")

   (Beat "swirl-water" "swirl-water" basin
    "You draw the paddle through the water in a circle, then lift it clear. The reflection of Sam's sleeve bends and travels around the basin. Sam follows it with a finger held above the rim. ‘That's moving properly now.’ Lake holds the boat ready, but waits until your paddle is out of the way. The water, not the boat, has been set turning."
    "You set the water turning for the second test."
    :after #("lift-turn") :carry #(paddle)
    :pattern "stir the water in ?thing")

   (Beat "turn-test" "turn-test" lake.id
    "Lake lowers the boat gently and points it toward the far rim before letting go. The gray trim travels around with the water. ‘There it goes again!’ they say. You follow the trim until it faces Sam, just as you did on the first launch. Sam watches the moving reflection beside it. The boat remains afloat in the turning basin."
    "In turning water the boat turned again with the surface."
    :after #("swirl-water")
    :reveal #(#(boat.id basin))
    :pattern "release into turning water with ?thing")

   (Beat "turn-end" "turn-end" lake.id
    "Lake leaves the boat floating while the turn slows. ‘I thought it would cross,’ they say, ‘but I like watching it come round.’ Sam smiles at the gray trim. ‘We made the water move, and this time we knew it was moving when you let go.’ The little boat stays in the basin, where all three of you can see it."
    "Lake left the boat afloat after the turning-water test."
    :after #("turn-test")
    :pattern "finish the turning test with ?thing")

   (Beat "ask-witness" "ask-witness" sam.id
    "Sam describes the first launch and considers what can be seen now. They keep the earlier observation separate from the second test, if there has been one. Lake listens, looking from Sam to the basin. ‘That's why I wanted someone watching the trim,’ they say. ‘It is easy to remember where it started and miss where it went.’"
    "Sam described the first launch and the current test."
    :after #("first-float")
    :pattern "ask ?thing what they saw")
   )
  :rooms [lane.id home.id]
  :closed [home.id]
  :cast {lake.id lane.id sam.id lane.id}
  :props {boat.id lake.id basin lane.id mat lane.id paddle mat}
  :local {basin (Entity "feature" "the water basin" #("basin")
                  "A broad basin of water stands on the public side of Cress Lane.")
          mat (Entity "feature" "the cloth mat" #("mat")
                "A cloth mat beside the basin has room for the little paddle and the boat.")
          paddle (Entity "item" "the little paddle" #("paddle")
                   "A small paddle for stirring the basin water.")}
  :fixtures [boat.id basin mat]
  :open-holders {basin "in" mat "on"}
  :aliases {lake.id #("lake") sam.id #("sam") boat.id #("boat" "toy boat")}
  :answers {"where is the boat" boat-place
            "what was predicted" prediction
            "what happened on the first launch" first-result
            "what is the water doing" water-state
            "what is the second test" test-state
            "what did sam see" witness}
  :village v))

(defclass BoatTrial [story-type]
  (defn play-beat [self beat]
    (if (= beat.id "ask-witness")
      (.play-beat (super) (beat._replace :reply
        (+ "Sam points toward the basin. " (witness self)
           " Lake says, ‘That's why I wanted someone watching the trim.’")))
      (.play-beat (super) beat))))

(setv story-type BoatTrial)

(setv common #("ask lake about the boat"
               "predict a straight course with lake"
               "ask sam for a water prediction"
               "agree on the launch with lake"
               "launch the boat with lake"
               "discuss the next test with lake")
      calm-route #("choose still water with lake"
                   "lift for still water with lake"
                   "settle the water in basin"
                   "release into still water with lake")
      turn-route #("choose turning water with lake"
                   "lift for turning water with lake"
                   "take paddle"
                   "stir the water in basin"
                   "release into turning water with lake")
      walkthroughs
        {"calm-end" (+ common calm-route #("finish the still test with lake"))
         "turn-end" (+ common turn-route #("finish the turning test with lake"))}
      optional-walkthroughs
        {"calm-end" (+ common calm-route
                       #("ask sam what they saw" "finish the still test with lake"))
         "turn-end" (+ common turn-route
                       #("ask sam what they saw" "finish the turning test with lake"))})
