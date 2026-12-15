"Farah and Tariq make a different place for Holly's next try."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      cup (v.fact "primrose-holly-seed-cup")
      farah (v.fact "farah-bakr")
      tariq (v.fact "tariq-bakr")
      holly (v.fact "primrose-holly")
      home (v.fact "primrose-23-low-meadow")
      road (v.fact "low-meadow")
      cage "holly-cup-cage"
      perch "holly-cup-perch"
      floor "holly-cup-floor"
      ledge "holly-cup-ledge"
      top "holly-cup-top"
      strip "holly-cup-strip"
      shade "holly-cup-shade"
      stand "holly-cup-stand"
      card "holly-cup-card")

(assert (and (= (cup.one "owner") farah.id)
             (= (cup.one "used-with") holly.id)))
(assert (and (cup.allowed? "shift" farah.id)
             (= (cup.attribute "base") "clay")))
(assert (and (= (get holly.fields "species") "canary")
             (= (get holly.fields "pronouns") "it")))
(assert (and (= (get farah.fields "pronouns") "she")
             (= (get tariq.fields "pronouns") "he")
             (in farah.id (tariq.targets "parent"))))
(assert (and (= (get home.fields "access") "family")
             (= (road.attribute "access") "open")
             (= (home.one "street") road.id)))

(setv entry-room road.id
      anchor-facts #("primrose-holly-seed-cup" "farah-bakr" "tariq-bakr"
                     "primrose-holly" "primrose-23-low-meadow" "low-meadow"))

(defn cup-place [w]
  (at-item w cup.id))

(defn strip-place [w]
  (at-item w strip))

(defn holly-place [w]
  (at-item w holly.id))

(defn shade-place [w]
  (at-item w shade))

(defn card-place [w]
  (at-item w card))

(defn next-try [w]
  (cond
    (in "ledge-end" w.story)
      "The cup is on the ledge beside Holly. The strip remains on the cage floor."
    (in "ledge-hop" w.story)
      "The cup is on the ledge, and Holly has made a hop beside it."
    (in "raise-cup" w.story)
      "Farah has moved the cup to the ledge. Holly has not yet made the next hop."
    (in "choose-ledge" w.story)
      "Farah has agreed to try the ledge. The cup is still on the cage floor."
    (in "strip-end" w.story)
      "The cup is on the cage floor. Farah holds the strip, and the card is on top."
    (in "floor-hop" w.story)
      "Holly has made a hop down to the cage floor. Farah has the strip, and the card is on top."
    (in "place-card" w.story)
      "Farah has the strip, and the card is on top of the cage. Holly has not yet made the next hop."
    (in "remove-strip" w.story)
      "Farah has the strip. The cup remains on the cage floor, and the card is not on top yet."
    (in "choose-strip" w.story)
      "Farah has agreed to remove the strip. It is still in the cage."
    (in "compare-tries" w.story)
      "The ledge and the clear floor are both possible. Farah has not chosen between them."
    True "There is no agreed next try yet."))

(defn earlier-choice [w]
  (cond
    (in "watch-drop" w.story)
      "Holly gave the strip a peck after the shade was raised. The strip fell from the perch to the cage floor."
    (in "raise-shade" w.story)
      "Holly chose the strip rather than the seed at first. The shade is raised, but the next peck has not happened yet."
    True
      "Holly chose the paper strip on the perch rather than the seed cup. It has not yet dropped the strip."))

(defn shade-thought [w]
  (cond
    (in "watch-drop" w.story)
      "Tariq thought the light might make the strip interesting. Holly gave it a peck even after the shade went up, so he is less sure."
    (in "predict-shade" w.story)
      "Tariq thinks the light might make the strip interesting. He has not seen the result of the shade yet."
    True
      "Tariq has not yet offered his thought about the light."))

(setv story-type
  (connected-story
    "Holly Chooses the Strip"
    road.id
    "Holly has seed in its little clay cup, but the canary is giving a paper strip a tug instead. Farah and Tariq have brought Holly outside in its closed cage on Low Meadow. Tariq meant the strip as a small game. Now he watches its beak rather than the food. Farah wants to give Holly a quiet next try, and asks you to help them work out what to change."
    "Help Farah and Tariq notice Holly's choice, then prepare a different next try."
    {"ledge-end" #("cup-on-ledge" "The cup stays on the ledge beside Holly.")
     "strip-end" #("clear-cage-floor" "The cup stays on the cage floor; Farah holds the paper strip.")}
    #((Beat "point-strip" "point-strip" tariq.id
       "You point through the bars. Holly grips the perch and gives the paper another sharp tug. Tariq bends close, then pulls his face back. ‘I thought it would take one look and go straight to the seed,’ he says. Farah's quick smile gives way to interest. ‘It has made its own choice. Let's watch before we change everything.’"
       "Tariq noticed Holly choosing the paper."
       :pattern "point out the strip to ?thing")

      (Beat "more-seed" "more-seed" farah.id
       "You suggest adding more seed. Farah shakes her head. ‘The cup already has seed, and Holly can reach it. More might only make a bigger pile.’ She wants to know what the bird does with what is already there. Tariq looks at the cup, then at the strip. ‘All right,’ he says. ‘I won't fill it again just yet.’"
       "Farah did not agree with adding seed immediately."
       :after #("point-strip")
       :pattern "suggest more seed to ?thing")

      (Beat "predict-shade" "predict-shade" tariq.id
       "Tariq watches a bright edge move across the paper. ‘Maybe it's the light,’ he says. ‘If we shade that side, perhaps Holly will leave the strip alone.’ Farah glances at the loose shade and its stand beside the cage. She is willing to see what happens, though she does not think one try can tell them everything."
       "Tariq suggested testing the light."
       :after #("more-seed")
       :pattern "discuss the light with ?thing")

      (Beat "raise-shade" "raise-shade" shade
       "You lift the shade from the paving and lean it against the stand. Its edge throws a soft shadow across the perch without touching the cage. The paper loses its bright edge. Tariq crouches to see past the bars. ‘There,’ he says, very quietly. Farah keeps her hands away from the hatch while all three of you watch."
       "The shade now rests against its stand."
       :after #("predict-shade")
       :reveal #(#(shade stand))
       :pattern "raise ?thing against the stand")

      (Beat "watch-drop" "watch-drop" tariq.id
       "Holly pecks the strip again. It pulls harder; the paper slips from the perch and flutters down beside the cup. Tariq lets out a surprised breath. ‘It still wanted that, even in the shade. I was too sure.’ Farah watches Holly stay on the perch. The strip is on the cage floor now, not in the visitor's hand."
       "Holly pulled the strip down despite the shade."
       :after #("raise-shade")
       :reveal #(#(strip floor))
       :pattern "watch the shaded perch with ?thing")

      (Beat "compare-tries" "compare-tries" farah.id
       "Farah points out two ways to prepare the next try. She could move the cup onto the low ledge near Holly's perch, leaving the strip where it fell. Or she could remove the strip and leave the cup on the floor. Tariq likes the ledge; he wants to see a hop. Farah asks which change you want her to make first."
       "Farah offered a raised cup or a clear cage floor."
       :after #("watch-drop")
       :pattern "compare the next tries with ?thing")

      (Beat "choose-ledge" "choose-ledge" farah.id
       "You choose the low ledge. Tariq grins and measures the short gap with a finger outside the bars. Farah nods, but does not open the hatch yet. ‘I'll move the cup,’ she says. ‘The strip can stay where it landed for this try.’ The cup remains beside the strip on the cage floor while she gets ready."
       "The ledge was chosen; the cup has not moved."
       :after #("compare-tries") :group "next-try"
       :pattern "choose the ledge with ?thing")

      (Beat "raise-cup" "raise-cup" farah.id
       "Farah opens the small hatch, lifts her tan clay cup and sets it on the low ledge. Its round edge catches a little light. She closes the hatch again. The paper remains below on the cage floor. Holly turns its head from the perch; Tariq draws his finger away from the bars so he can see the gap."
       "Farah moved the seed cup onto the ledge."
       :after #("choose-ledge")
       :reveal #(#(cup.id ledge))
       :pattern "invite ?thing to raise the cup")

      (Beat "ledge-hop" "ledge-hop" tariq.id
       "Tariq holds his breath, then remembers to let it out. Holly hops from the perch onto the ledge beside the cup. It looks down at the paper, then dips its beak toward the seed. ‘That's a good hop,’ he says, almost too loudly. Farah touches his sleeve, and he smiles without trying to call Holly any closer."
       "Holly made a hop to the ledge beside the cup."
       :after #("raise-cup")
       :reveal #(#(holly.id ledge))
       :pattern "watch the ledge with ?thing")

      (Beat "ledge-end" "ledge-end" farah.id
       "Farah leaves the cup on the ledge. Holly stands beside it, and the fallen strip is still below. ‘I like being able to see both,’ she says. Tariq is pleased about the hop, though he admits the paper may still interest Holly later. He sits on his heels to watch without pressing his face to the bars."
       "Farah left the cup on the ledge for this try."
       :after #("ledge-hop")
       :pattern "finish the ledge try with ?thing")

      (Beat "choose-strip" "choose-strip" farah.id
       "You choose to clear the strip away. Tariq opens his mouth to make an argument for the ledge, then looks at the paper lying next to the cup. ‘I do want to know what it does without my game,’ he says. Farah agrees to remove the strip herself. She has not opened the hatch or moved anything yet."
       "The clear floor was chosen; the strip has not moved."
       :after #("compare-tries") :group "next-try"
       :pattern "choose the clear floor with ?thing")

      (Beat "remove-strip" "remove-strip" farah.id
       "Farah opens the hatch and reaches past the cup. She picks up the strip by one end, brings it outside, and closes the hatch. Holly stays on the perch while she holds the paper in her hand. The cup remains on the cage floor. Tariq studies the empty space beside it. ‘That looks quite different,’ he says."
       "Farah removed the paper strip and holds it."
       :after #("choose-strip")
       :reveal #(#(strip farah.id))
       :pattern "invite ?thing to remove the strip")

      (Beat "place-card" "place-card" card
       "Tariq asks you to set his card on top of the cage, outside the bars, so he can keep it for another game. You slide it onto the flat top. It does not cover the cage or go inside. Farah still holds the strip; the cup has not moved. Tariq taps the card once and then leaves it alone."
       "The visitor placed Tariq's card on top of the cage."
       :after #("remove-strip")
       :reveal #(#(card top))
       :pattern "set ?thing on the cage top")

      (Beat "floor-hop" "floor-hop" tariq.id
       "Holly hops down from the perch onto the cage floor. It pauses where the strip had fallen, turns, and pecks at a seed in the cup. Tariq leans forward, then laughs softly. ‘I thought it would miss my paper more than that.’ Farah keeps holding the strip rather than returning it to the cage."
       "Holly made a hop down and gave a seed a peck."
       :after #("place-card")
       :reveal #(#(holly.id floor))
       :pattern "watch the cage floor with ?thing")

      (Beat "strip-end" "strip-end" farah.id
       "Farah leaves the cup on the cage floor and keeps the strip in her hand. Tariq lifts his eyes to the card on top of the cage. ‘I can make another game another time,’ he says. Holly takes another look around the floor. The paper is outside, and there is space beside the cup where it had fallen."
       "Farah kept the strip outside for this try."
       :after #("floor-hop")
       :pattern "finish the clear floor try with ?thing")

      (Beat "witness" "witness" tariq.id
       "Tariq shows you how Holly held the strip with its beak, using his fingers to make a little pinch in the air. ‘It pulled after the shade went up, and the paper came down.’ He laughs at his own finger bird. ‘I thought the shadow would settle that question much faster than it did.’"
       "Tariq described the earlier pull."
       :after #("watch-drop")
       :pattern "ask ?thing about the pull")

      (Beat "cup-detail" "cup-detail" farah.id
       "Farah describes the cup she brought out from home: small, light and made of clay, with a plain tan face and a round edge. ‘It fits my hand,’ she says. ‘I use it for Holly's seed.’ She rubs a thumb against her palm as if feeling the edge again, without reaching into the cage now."
       "Farah described Holly's seed cup."
       :after #("point-strip")
       :pattern "ask ?thing about the clay cup")

      (Beat "paper-detail" "paper-detail" tariq.id
       "Tariq says he put the strip on the perch as a little game before you arrived. He had expected Holly to notice the seed first, not work at the paper. ‘I didn't ask it which one it wanted,’ he says. He gives a short laugh, then watches the bird rather than adding another piece of paper."
       "Tariq explained why he put the strip on the perch."
       :after #("point-strip")
       :pattern "ask ?thing about the paper game")

      (Beat "shade-detail" "shade-detail" tariq.id
       "Tariq points to the stand, then to the place on the perch where the strip had been. ‘The shade changed the light, but it didn't stop that pull,’ he says. He does not know why Holly wanted the paper. He is happy to have found out that his first guess was not enough to predict the bird."
       "Tariq reconsidered his guess about the light."
       :after #("watch-drop")
       :pattern "ask ?thing about his guess")

      (Beat "bird-detail" "bird-detail" farah.id
       "Farah remembers Holly's little sounds as they came outside: a brief song, then a quiet flutter in the cage. ‘I like listening before I decide what it wants,’ she says. She smiles at Tariq. ‘You can listen too, even when you have a very good idea ready.’ He gives her a very big, silent nod."
       "Farah recalled Holly's sounds on the way outside."
       :after #("point-strip")
       :pattern "ask ?thing about hollys song")

      (Beat "preference" "preference" tariq.id
       "Tariq says he liked the idea of a hop to the ledge because he could see it happen. ‘But the clear floor might show us something too,’ he adds. He draws a small square in the air for the cage and leaves the middle empty. ‘I don't want to keep changing things before Holly has a chance to choose.’"
       "Tariq explained why he liked the ledge."
       :after #("compare-tries")
       :pattern "ask ?thing about his preference"))
    :rooms [road.id home.id]
    :closed [home.id]
    :cast {farah.id road.id tariq.id road.id holly.id perch}
    :props {cup.id floor
            cage road.id perch cage floor cage ledge cage top cage
            strip perch shade road.id stand road.id card road.id}
    :local {cage (Entity "feature" "the cage" #("cage")
                   "Holly's cage has bars and a small hatch.")
            perch (Entity "feature" "the perch" #("perch")
                    "A narrow perch inside the cage.")
            floor (Entity "feature" "the cage floor" #("cage floor")
                    "The flat floor inside Holly's cage.")
            ledge (Entity "feature" "the low ledge" #("ledge" "low ledge")
                    "A low ledge inside the cage, near the perch.")
            top (Entity "feature" "the cage top" #("cage top")
                  "The flat outside top of the cage.")
            strip (Entity "feature" "the paper strip" #("strip" "paper strip")
                    "A small strip of paper from Tariq's game.")
            shade (Entity "feature" "the shade" #("shade")
                    "A light shade for the side of the cage.")
            stand (Entity "feature" "the shade stand" #("stand" "shade stand")
                    "A stand beside the cage, made to support the shade.")
            card (Entity "feature" "Tariq's card" #("card")
                   "A small card Tariq can keep for another game.")}
    :fixtures [cup.id cage perch floor ledge top strip shade stand card]
    :open-holders {cage "in" perch "on" floor "on" ledge "on"
                   top "on" stand "on"}
    :aliases {farah.id #("farah") tariq.id #("tariq")
              holly.id #("holly") cup.id #("seed cup" "cup")}
    :answers {"where is the seed cup" cup-place
              "where is the paper strip" strip-place
              "where is holly" holly-place
              "where is the shade" shade-place
              "where is the card" card-place
              "what is the next try" next-try
              "what did holly choose" earlier-choice
              "what did tariq think about the light" shade-thought}
    :village v))

(setv common
  #("point out the strip to tariq"
    "suggest more seed to farah"
    "discuss the light with tariq"
    "where is the shade"
    "raise shade against the stand"
    "where is the shade"
    "where is the paper strip"
    "watch the shaded perch with tariq"
    "where is the paper strip"
    "compare the next tries with farah"))

(setv walkthroughs
  {"ledge-end"
   (+ common
      #("choose the ledge with farah"
        "where is the seed cup"
        "invite farah to raise the cup"
        "where is the seed cup"
        "where is holly"
        "watch the ledge with tariq"
        "where is holly"
        "finish the ledge try with farah"))
   "strip-end"
   (+ common
      #("choose the clear floor with farah"
        "where is the paper strip"
        "invite farah to remove the strip"
        "where is the paper strip"
        "where is the card"
        "set card on the cage top"
        "where is the card"
        "where is holly"
        "watch the cage floor with tariq"
        "where is holly"
        "finish the clear floor try with farah"))})

(setv optional-walkthroughs
  {"ledge-end"
   (+ common
      #("ask tariq about the pull"
        "ask farah about the clay cup"
        "ask tariq about the paper game"
        "ask tariq about his guess"
        "ask farah about hollys song"
        "ask tariq about his preference"
        "choose the ledge with farah"
        "what is the next try"
        "invite farah to raise the cup"
        "what is the next try"
        "watch the ledge with tariq"
        "what did holly choose"
        "finish the ledge try with farah"))
   "strip-end"
   (+ common
      #("ask farah about the clay cup"
        "ask tariq about the paper game"
        "ask tariq about his preference"
        "choose the clear floor with farah"
        "what is the next try"
        "invite farah to remove the strip"
        "what is the next try"
        "set card on the cage top"
        "ask tariq about the pull"
        "ask tariq about his guess"
        "ask farah about hollys song"
        "watch the cage floor with tariq"
        "what did holly choose"
        "finish the clear floor try with farah"))})
