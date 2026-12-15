"A blue ribbon beside the Reading Step."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      mat (v.fact "meadow-weather-hut-reading-step-grip-mat")
      hut (v.fact "meadow-weather-hut")
      step (v.fact "meadow-weather-hut-reading-step")
      road (v.fact "primrose-road")
      bend (v.fact "rose-bend")
      will (v.fact "will-day")
      tari (v.fact "tari-day")
      shelf "ribbon-step-high-shelf"
      counter "ribbon-step-counter"
      patch "ribbon-step-patch"
      ribbon "ribbon-step-blue-ribbon")

(assert (and (= (mat.one "owner") hut.id)
             (= (mat.one "kept-at") step.id)))
(assert (and (= (mat.attribute "base") "rubber")
             (= (mat.attribute "shape") "oval")
             (= (mat.attribute "mark") "none")))
(assert (and (mat.allowed? "shift" will.id)
             (mat.allowed? "lend" will.id)))
(assert (and (= (get will.fields "pronouns") "he")
             (= (get tari.fields "pronouns") "he")))
(assert (and (= (get step.fields "setting") "outside")
             (= (get hut.fields "access") "staff")
             (in bend.id (road.targets "joins"))))

(setv entry-room road.id
      anchor-facts #("meadow-weather-hut-reading-step-grip-mat"
                     "meadow-weather-hut" "meadow-weather-hut-reading-step"
                     "primrose-road" "rose-bend" "will-day" "tari-day"))

(defn ribbon-place [w]
  (at-item w ribbon))

(defn mat-place [w]
  (at-item w mat.id))

(defn claim-state [w]
  (cond
    (in "give-will" w.story)
      "Will has the ribbon to keep for now. Neither claim has been proved."
    (in "give-tari" w.story)
      "Tari has the ribbon to keep for now. Neither claim has been proved."
    (in "choose-will" w.story)
      "Will has agreed to keep the ribbon for now, but it has not been handed to him."
    (in "choose-tari" w.story)
      "Tari has agreed to keep the ribbon for now, but it has not been handed to him."
    (in "compare" w.story)
      "Each man remembers a blue ribbon. The ribbon has no mark that settles the claim."
    (in "hear-tari" w.story)
      "Both Will and Tari think the ribbon could be theirs. They have not tested the claims yet."
    (in "hear-will" w.story)
      "Will thinks the ribbon could be his. Tari has not yet described his own."
    True "A blue ribbon lies beside the Reading Step. Its owner is not known."))

(defn knot-state [w]
  (cond
    (in "test-knot" w.story)
      "Will remembered a knot, but the ribbon had none when you checked. He may have remembered another ribbon."
    (in "hear-will" w.story)
      "Will has not yet checked his memory against the ribbon."
    True "No one has yet offered a memory of a knot."))

(defn mat-use [w]
  (cond
    (in "test-grip" w.story)
      "Will used the mat as a firm surface for the ribbon. Its grip did not establish who owns the ribbon."
    (in "bring-mat" w.story)
      "Will moved the hut's grip mat from its shelf to the public counter. It has not yet been used for the ribbon."
    True "The hut's grip mat is kept at the Reading Step. Will has not moved it today."))

(setv story-type
  (connected-story
    "The Ribbon Without a Knot" road.id
    "A blue ribbon lies on the paving beside the Reading Step. Will reaches for it, then stops. ‘That could be mine.’ Tari looks down and says, ‘It could be mine too.’ The ribbon is flat and unmarked. A clock sounds inside the Meadow Weather Hut; outside, the air smells of grass."
    "Test what Will and Tari remember, then decide who will hold the ribbon while its owner is uncertain."
    {"will-end" #("will-holds-ribbon"
                   "Will holds the ribbon for now. Tari knows where to ask for it.")
     "tari-end" #("tari-holds-ribbon"
                   "Tari holds the ribbon for now. Will knows where to ask for it.")}
    #((Beat "hear-will" "hear-will" will.id
       "Will crouches beside the blue ribbon. ‘I had one like that in my pocket. I used it to tie a little bundle, and I meant to bring it back.’ He keeps his hands on his knees. ‘I don't want to pick it up just because I saw it first. Ask Tari what he remembers.’"
       "Will thinks the ribbon could be his."
       :pattern "ask ?thing about the ribbon")

      (Beat "hear-tari" "hear-tari" tari.id
       "Tari bends to see the ribbon without moving it. ‘I had a blue one too. I used it around a paper packet, though I can't say when I last saw it.’ He rubs a finger across his palm. ‘I'd like it back if it's mine. I don't want Will to lose his either.’"
       "Tari also thinks the ribbon could be his."
       :after #("hear-will") :pattern "hear ?thing describe his ribbon")

      (Beat "test-knot" "test-knot" will.id
       "‘Mine had a knot at one end,’ Will says, his face growing bright. You point to both ends on the paving. They are flat, with no knot at all. Will leans close, then sits back on his heels. ‘Oh. I was so sure. Perhaps that was another ribbon.’ Tari waits; the blue ribbon has not moved."
       "Will's memory of a knot did not match."
       :after #("hear-tari") :pattern "check the knot with ?thing")

      (Beat "compare" "compare" tari.id
       "Tari studies the plain blue length. ‘Mine was about that long, but I can't tell you the length in numbers.’ Will remembers a blue length too. You ask whether either man made a mark on his. Both shake their heads. The color fits both accounts; neither can point to a mark that makes this ribbon his."
       "Color and length do not settle the claims."
       :after #("test-knot") :pattern "compare the claims with ?thing")

      (Beat "bring-mat" "bring-mat" will.id
       "Will goes to the high shelf at the Reading Step and brings out the hut's brown grip mat. He sets the oval rubber mat on the public counter. ‘It's plain too,’ he says, showing its gray trim. ‘The firm surface will keep the ribbon from sliding while we look. I'll put it where we can see it.’"
       "Will shifted the hut's mat to the counter."
       :after #("compare") :reveal #(#(mat.id counter))
       :pattern "ask ?thing for a firm surface")

      (Beat "test-grip" "test-grip" will.id
       "Will lifts the ribbon from the paving and lays it across the mat. The rubber holds it flat while you and Tari look at the ends. There is no writing or mark underneath. ‘Good grip,’ Will says. Tari smiles. ‘But it won't tell us whose ribbon it is.’ Will leaves the ribbon on the mat."
       "Will placed the ribbon on the mat for a closer look."
       :after #("bring-mat") :reveal #(#(ribbon mat.id))
       :pattern "study the ribbon with ?thing")

      (Beat "discuss" "discuss" tari.id
       "‘One of us could keep it until we know more,’ Tari says. Will nods, but wants Tari to be able to find it without a search. Tari wants the same of Will. They ask you to choose which of them should hold it for now. Neither man asks you to decide that the ribbon is his."
       "Will and Tari offer to hold the ribbon without claiming proof."
       :after #("test-grip") :pattern "discuss keeping it with ?thing")

      (Beat "choose-will" "choose-will" will.id
       "You ask Will to hold the ribbon for now. ‘All right,’ he says. ‘I'll keep it with me, and Tari can ask me for it if he remembers something more.’ Tari agrees. The ribbon is still lying across the mat; Will has not picked it up, and your choice has not moved it."
       "Will agreed to hold the ribbon later."
       :after #("discuss") :group "ribbon-choice"
       :pattern "choose ?thing to keep the ribbon")

      (Beat "lift-will" "lift-will" will.id
       "You lift the blue ribbon from the mat and hold it in your own hand. It is light and smooth; one end rests across your fingers. Will opens his hand but waits for you to pass it over. Tari watches from the other side of the counter. The brown mat stays where Will placed it."
       "The visitor lifted the ribbon for Will."
       :after #("choose-will") :reveal #(#(ribbon "pack"))
       :pattern "lift the ribbon for ?thing")

      (Beat "give-will" "give-will" will.id
       "You pass the ribbon into Will's open hand. He folds it once, carefully, and holds it rather than putting it back on the mat. ‘I'll keep it with me,’ he tells Tari. ‘If you find out it's yours, come and tell me.’ Tari nods. The mat is clear of the ribbon."
       "The visitor passed the ribbon to Will."
       :after #("lift-will") :carry #(ribbon) :reveal #(#(ribbon will.id))
       :pattern "pass the ribbon to ?thing")

      (Beat "will-end" "will-end" tari.id
       "Tari taps the edge of the counter. ‘I know who has it, then. I'll think about that paper packet instead of guessing from the color.’ Will closes his hand around the folded ribbon. The brown mat remains on the counter, and the patch of paving where the ribbon lay is clear."
       "Tari knows Will is keeping the ribbon for now."
       :after #("give-will") :pattern "finish the waiting plan with ?thing")

      (Beat "choose-tari" "choose-tari" tari.id
       "You ask Tari to hold the ribbon for now. ‘Yes,’ he says. ‘I'll keep it with me, and Will can ask me for it if he remembers something more.’ Will agrees. The ribbon is still lying across the mat; Tari has not picked it up, and your choice has not moved it."
       "Tari agreed to hold the ribbon later."
       :after #("discuss") :group "ribbon-choice"
       :pattern "select ?thing to keep the ribbon")

      (Beat "lift-tari" "lift-tari" tari.id
       "You lift the blue ribbon from the mat and hold it in your own hand. It is light and smooth; one end rests across your fingers. Tari opens his hand but waits for you to pass it over. Will watches from the other side of the counter. The brown mat stays where he placed it."
       "The visitor lifted the ribbon for Tari."
       :after #("choose-tari") :reveal #(#(ribbon "pack"))
       :pattern "raise the ribbon for ?thing")

      (Beat "give-tari" "give-tari" tari.id
       "You pass the ribbon into Tari's open hand. He folds it once, carefully, and holds it rather than putting it back on the mat. ‘I'll keep it with me,’ he tells Will. ‘If you find out it's yours, come and tell me.’ Will nods. The mat is clear of the ribbon."
       "The visitor passed the ribbon to Tari."
       :after #("lift-tari") :carry #(ribbon) :reveal #(#(ribbon tari.id))
       :pattern "hand the ribbon to ?thing")

      (Beat "tari-end" "tari-end" will.id
       "Will taps the edge of the counter. ‘I know who has it, then. I'll think about that bundle instead of guessing from the color.’ Tari closes his hand around the folded ribbon. The brown mat remains on the counter, and the patch of paving where the ribbon lay is clear."
       "Will knows Tari is keeping the ribbon for now."
       :after #("give-tari") :pattern "settle the waiting plan with ?thing")

      (Beat "memory-detail" "memory-detail" will.id
       "Will turns his hands over. ‘I could see a knot in my mind. When we looked at the ends, there wasn't one. I might have mixed two days together.’ He gives a short laugh. ‘I still remember a blue ribbon, but now I don't trust that knot to tell me whose this is.’"
       "Will thought about his mistaken memory."
       :after #("compare") :pattern "ask ?thing about his mistake")

      (Beat "packet-detail" "packet-detail" tari.id
       "Tari says the packet he remembers was paper, folded over at the top. ‘I used a ribbon to keep it shut, but I didn't write on the ribbon. I can't say that this is the one.’ He smiles at Will. ‘Next time I might remember the packet better than the color.’"
       "Tari described the packet without claiming proof."
       :after #("compare") :pattern "ask ?thing about the packet"))
    :rooms [road.id bend.id hut.id]
    :closed [hut.id]
    :cast {will.id road.id tari.id road.id}
    :props {mat.id shelf shelf road.id counter road.id patch road.id ribbon patch}
    :local {shelf (Entity "feature" "the high shelf" #("high shelf")
                         "The keeper's high shelf at the Reading Step.")
            counter (Entity "feature" "the public counter" #("counter")
                           "A clear counter outside at the Reading Step.")
            patch (Entity "feature" "the paving patch" #("patch")
                         "A patch of paving beside the Reading Step.")
            ribbon (Entity "feature" "the blue ribbon" #("ribbon" "blue ribbon")
                          "A light blue ribbon, flat at both ends and without a mark.")}
    :details {mat.id "A brown oval rubber mat with gray trim and plain faces."
              road.id "The paved road passes the outside Reading Step and the Meadow Weather Hut."}
    :aliases {will.id #("will") tari.id #("tari") mat.id #("grip mat" "mat")}
    :fixtures [mat.id shelf counter patch ribbon]
    :open-holders {patch "on" counter "on" mat.id "on"}
    :answers {"where is the ribbon" ribbon-place
              "where is the mat" mat-place
              "whose ribbon is it" claim-state
              "what happened to the knot" knot-state
              "what is the mat for" mat-use}
    :village v))

(setv common
  #("ask will about the ribbon"
    "where is the ribbon?"
    "where is the mat?"
    "hear tari describe his ribbon"
    "check the knot with will"
    "compare the claims with tari"
    "where is the mat?"
    "ask will for a firm surface"
    "where is the mat?"
    "where is the ribbon?"
    "study the ribbon with will"
    "where is the ribbon?"
    "discuss keeping it with tari"))

(setv will-route
  #("choose will to keep the ribbon"
    "where is the ribbon?"
    "lift the ribbon for will"
    "where is the ribbon?"
    "pass the ribbon to will"
    "where is the ribbon?"
    "finish the waiting plan with tari"))

(setv tari-route
  #("select tari to keep the ribbon"
    "where is the ribbon?"
    "raise the ribbon for tari"
    "where is the ribbon?"
    "hand the ribbon to tari"
    "where is the ribbon?"
    "settle the waiting plan with will"))

(setv walkthroughs
  {"will-end" (+ common will-route)
   "tari-end" (+ common tari-route)})

(setv optional-walkthroughs
  {"will-end" (+ common
                 #("ask will about his mistake" "ask tari about the packet"
                   "whose ribbon is it?" "what happened to the knot?")
                 will-route)
   "tari-end" (+ common
                 #("ask tari about the packet" "ask will about his mistake"
                   "what is the mat for?" "whose ribbon is it?")
                 tari-route)})
