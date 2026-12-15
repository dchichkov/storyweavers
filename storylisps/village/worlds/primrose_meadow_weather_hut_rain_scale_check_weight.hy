"One Weight, Two Ends."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      weight (v.fact "meadow-weather-hut-rain-scale-check-weight")
      hut (v.fact "meadow-weather-hut")
      scale (v.fact "meadow-weather-hut-rain-scale")
      road (v.fact "primrose-road")
      bend (v.fact "rose-bend")
      will (v.fact "will-day")
      tari (v.fact "tari-day"))

(assert (and (= (get will.fields "pronouns") "he")
             (= (get tari.fields "pronouns") "he")
             (= (get tari.fields "role") "baker")))
(assert (and (= (weight.attribute "base") "steel")
             (= (weight.attribute "part") "whole")
             (= (weight.attribute "mark") "none")))
(assert (and (= (weight.one "owner") hut.id)
             (= (weight.one "kept-at") scale.id)))
(assert (and (weight.allowed? "take" will.id)
             (weight.allowed? "shift" will.id)))
(assert (and (= (get hut.fields "access") "staff")
             (= (get scale.fields "access") "staff")
             (in bend.id (road.targets "joins"))))

(setv entry-room road.id
      anchor-facts #("meadow-weather-hut-rain-scale-check-weight"
                     "meadow-weather-hut" "meadow-weather-hut-rain-scale"
                     "primrose-road" "rose-bend" "will-day" "tari-day")
      tray "round-tray"
      tile "round-score-tile"
      will-side "round-will-side"
      tari-side "round-tari-side")

(defn weight-place [w]
  (at-item w weight.id))

(defn tile-place [w]
  (at-item w tile))

(defn clue-state [w]
  (cond
    (.get w.story "study-weight")
    "When Will turned the weight, you saw two plain ends and a seam around one whole piece."
    (.get w.story "bring-weight")
    "The weight is on the tray. Will can turn it so you can study both ends."
    True
    "You haven't seen the weight for this round yet."))

(defn rule-state [w]
  (cond
    (.get w.story "choose-whole")
    "The final round counts whole objects. The weight counts as one."
    (.get w.story "choose-ends")
    "The final round counts ends of the weight. It has two."
    (.get w.story "offer-rules")
    "Will and Tari offered a choice: count whole objects or count the ends of the weight."
    True
    "The players haven't settled the rule for the final round."))

(defn score-state [w]
  (cond
    (.get w.story "award-will")
    "Will's answer of one wins under the whole-object rule."
    (.get w.story "award-tari")
    "Tari's answer of two wins under the ends rule."
    (.get w.story "offer-rules")
    "The final round hasn't been given a score yet."
    True
    "The players haven't settled how to score the final round."))

(defn mistake-state [w]
  (cond
    (.get w.story "admit-mistake")
    "Tari first took the seam for a join between two pieces. He saw that the weight was one whole piece."
    (.get w.story "study-weight")
    "Tari has seen both ends and the seam. He hasn't said what he makes of them yet."
    True
    "Tari guessed two pieces from the seam; the players haven't checked his guess."))

(setv story-type
 (connected-story
  "One Weight, Two Ends" road.id
  "‘Two!’ says Tari. ‘I can see the line between them.’ Will holds up an empty hand. ‘That line isn't two weights.’ Beside the Meadow Weather Hut, a little score tile waits on a tray. Their last round needs an answer, and both want you to judge it."
  "See the weight, help the players settle what to count, and score the final round."
  {"whole-end" #("one-whole" "Will keeps the score tile on his side while he holds the weight.")
   "ends-end" #("two-ends" "Tari keeps the score tile on his side while Will holds the weight.")}
  #((Beat "ask-will" "ask-will" will.id
     "Will points toward the hut. ‘It's the Rain Scale check weight. I can bring it out, then put it back. I say it's one whole piece.’ Tari folds his arms. ‘And I say that line makes two. If I'm wrong, I want to see why.’ Will smiles. ‘Good. No guessing with your eyes shut.’"
     "Will offered to show the check weight." :pattern "ask ?thing to show the weight")
    (Beat "bring-weight" "bring-weight" will.id
     "Will goes into the hut and comes back with the check weight. He sets it on the tray beside the score tile. Its green surface is dull, and a seam runs around it. Tari leans close. ‘There! Two pieces.’ Will keeps one hand near the tray. ‘Look at the whole thing before you decide.’"
     "Will brought the check weight to the tray."
     :after #("ask-will") :reveal #(#(weight.id tray))
     :pattern "ask ?thing to bring the weight")
    (Beat "study-weight" "study-weight" weight.id
     "At your request, Will turns the weight on the tray. You see a plain oval end, then the other plain end. The seam goes around the green weight, but the weight is one whole piece. ‘Two ends,’ says Tari, more slowly. ‘I was counting pieces.’ Will stops turning it and lets you have one last look."
     "The two plain ends and the seam were visible."
     :after #("bring-weight") :pattern "study ?thing closely")
    (Beat "hold-weight" "hold-weight" will.id
     "Will lifts the weight from the tray and holds it in his hand. ‘I'll keep it with me until the round is over,’ he says. The little green weight is no longer on the tray. Tari looks at the empty space beside the score tile, then at Will. ‘I was so sure about that line.’"
     "Will took the weight from the tray and holds it."
     :after #("study-weight") :reveal #(#(weight.id will.id))
     :pattern "ask ?thing to hold the weight")
    (Beat "admit-mistake" "admit-mistake" tari.id
     "Tari rubs a thumb along the edge of the tray. ‘I thought the seam meant two pieces. It doesn't. I saw both ends when Will turned it, and it's one whole weight.’ He laughs at his own quick answer. ‘But if we count ends, two is right. Which question were we trying to answer?’"
     "Tari corrected his count of pieces."
     :after #("hold-weight") :pattern "ask ?thing what the seam meant")
    (Beat "offer-rules" "offer-rules" tari.id
     "Tari wants the last round to count ends; he chose two, after all. Will wants to count whole objects, and chose one. ‘Both answers fit something,’ Will says. ‘Let's ask our visitor to pick the question before we move the score tile.’ Tari nods. ‘Then the tile goes to the answer that fits.’"
     "The players offered two different counting rules."
     :after #("admit-mistake") :pattern "discuss the final round with ?thing")
    (Beat "choose-whole" "choose-whole" will.id
     "You choose to count whole objects. Will taps the tray with one finger. ‘One weight, then. That's the answer I gave.’ Tari gives him a sideways smile. ‘You win this round, but don't count my two ends as two more objects.’ The score tile is still on the tray; neither man has moved it yet."
     "The visitor chose to count whole objects."
     :after #("offer-rules") :group "round-rule"
     :pattern "choose whole objects with ?thing")
    (Beat "award-will" "award-will" tile
     "You slide the score tile off the tray and onto Will's side. It makes a small click against the wood. Will's one is the answer that wins when the whole weight counts as one object. Tari follows the tile with his eyes. ‘I nearly gave myself a point for a line,’ he says. ‘That's quick work, even for me.’"
     "The visitor moved the score tile to Will's side."
     :after #("choose-whole") :reveal #(#(tile will-side))
     :pattern "award ?thing to will")
    (Beat "will-answer" "will-answer" will.id
     "Will looks at the tile on his side but doesn't pick it up. ‘I like a round where we can look again,’ he says. ‘I might have called that seam a join too, if I hadn't known the weight.’ Tari reaches for the tray, then stops. ‘Next time I'll ask what we're counting first.’"
     "Will accepted the point for one whole object."
     :after #("award-will") :pattern "hear the winning answer from ?thing")
    (Beat "whole-end" "whole-end" tari.id
     "Tari gives Will a little bow. ‘One whole weight. You get the tile.’ Will keeps the weight in his hand and says he'll return it to the Rain Scale. The tile stays on his side, where the point can be seen. Tari grins. ‘Next round, I'm bringing something with no seam at all.’"
     "Will won the whole-object round."
     :after #("will-answer") :pattern "close the whole round with ?thing")
    (Beat "choose-ends" "choose-ends" tari.id
     "You choose to count the ends of the weight. Tari holds up two fingers. ‘That's the answer I gave, even if I gave it for the wrong reason.’ Will nods. ‘Two ends it is. One piece can have both.’ The score tile is still on the tray. Tari looks at you rather than reaching for it."
     "The visitor chose to count the ends of the weight."
     :after #("offer-rules") :group "round-rule"
     :pattern "choose the ends with ?thing")
    (Beat "award-tari" "award-tari" tile
     "You slide the score tile off the tray and onto Tari's side. It makes a small click against the wood. Tari's two is the answer that wins when the round counts the ends of the weight. He looks pleased, then points at Will. ‘You showed us the second end. I couldn't see it while the weight stood there.’"
     "The visitor moved the score tile to Tari's side."
     :after #("choose-ends") :reveal #(#(tile tari-side))
     :pattern "award ?thing to tari")
    (Beat "tari-answer" "tari-answer" tari.id
     "Tari leaves the tile on his side and spreads his hands. ‘I got the number right and the pieces wrong. That may be my best win all week.’ Will laughs. ‘You had to change the question to get it.’ Tari answers, ‘We did that before the point, and you agreed.’ Will gives him a nod."
     "Tari accepted the point for two ends."
     :after #("award-tari") :pattern "hear the winning count from ?thing")
    (Beat "ends-end" "ends-end" will.id
     "Will gives Tari a little bow. ‘Two ends. The tile is yours.’ He keeps the check weight in his hand and says he'll return it to the Rain Scale. The tile stays on Tari's side, where the point can be seen. Tari grins. ‘Next round, you can pick the question before I pick a number.’"
     "Tari won the ends round."
     :after #("tari-answer") :pattern "close the ends round with ?thing")
    (Beat "tari-haste" "tari-haste" tari.id
     "‘At the cake shop I count things in a hurry,’ Tari says. ‘A line can be useful when you're cutting dough. Here I saw one and jumped straight to two.’ He makes a short cutting motion in the air, then stops himself. ‘A seam isn't a cut. I know that now, even if I still like my answer.’"
     "Tari explained why the seam caught his eye."
     :after #("admit-mistake") :pattern "ask ?thing about his quick count")
    (Beat "will-weight" "will-weight" will.id
     "‘It's a check weight for the Rain Scale,’ Will says. ‘I brought it from its shelf for our look. It belongs at the hut, so I'll take it back when we've finished.’ He glances toward the hut door. ‘I don't need anyone to carry it for me. I just needed another pair of eyes on that seam.’"
     "Will explained where the check weight belongs."
     :after #("bring-weight") :pattern "ask ?thing about the check weight")
    (Beat "tari-ends" "tari-ends" tari.id
     "Tari draws an oval in the air with his finger. ‘One end looked much like the other when Will turned the weight. No number on either of them.’ He pauses. ‘I could see the seam before that, but I couldn't see both ends at once. That's why I wanted Will to turn it instead of just telling me.’"
     "Tari recalled seeing the two plain ends."
     :after #("study-weight") :pattern "ask ?thing what he saw"))
  :rooms [road.id bend.id hut.id scale.id]
  :closed [hut.id scale.id]
  :cast {will.id road.id tari.id road.id}
  :props {weight.id scale.id tray road.id tile tray
          will-side road.id tari-side road.id}
  :local {tray (Entity "feature" "the round tray" #("tray")
                      "A small tray for the round.")
          tile (Entity "feature" "the score tile" #("tile")
                      "A small wooden tile for the answer that wins.")
          will-side (Entity "feature" "Will's side" #("will side")
                           "A wooden place for Will's point.")
          tari-side (Entity "feature" "Tari's side" #("tari side")
                           "A wooden place for Tari's point.")}
  :details {weight.id "A small green check weight with a seam and plain ends."
            road.id "The paved road runs past the Meadow Weather Hut."
            bend.id "Rose Bend joins Primrose Road."}
  :aliases {will.id #("will") tari.id #("tari")
            weight.id #("check weight" "weight")}
  :fixtures [weight.id tray tile will-side tari-side]
  :open-holders {tray "on" will-side "on" tari-side "on"}
  :answers {"where is the check weight" weight-place
            "where is the score tile" tile-place
            "what is the clue" clue-state
            "what is the rule" rule-state
            "who won the round" score-state
            "what did tari count" mistake-state}
  :village v))

(setv common
  #("ask will to show the weight"
    "where is the check weight"
    "ask will to bring the weight"
    "where is the check weight"
    "study check weight closely"
    "where is the check weight"
    "ask will to hold the weight"
    "where is the check weight"
    "ask tari what the seam meant"
    "discuss the final round with tari"
    "where is the score tile"))

(setv walkthroughs
  {"whole-end" (+ common
    #("choose whole objects with will"
      "where is the score tile"
      "award score tile to will"
      "where is the score tile"
      "hear the winning answer from will"
      "close the whole round with tari"))
   "ends-end" (+ common
    #("choose the ends with tari"
      "where is the score tile"
      "award score tile to tari"
      "where is the score tile"
      "hear the winning count from tari"
      "close the ends round with will"))})

(setv optional-walkthroughs
  {"whole-end" (+ common
    #("ask will about the check weight"
      "ask tari about his quick count"
      "ask tari what he saw"
      "choose whole objects with will"
      "where is the score tile"
      "award score tile to will"
      "where is the score tile"
      "hear the winning answer from will"
      "close the whole round with tari"))
   "ends-end" (+ common
    #("ask will about the check weight"
      "ask tari about his quick count"
      "ask tari what he saw"
      "choose the ends with tari"
      "where is the score tile"
      "award score tile to tari"
      "where is the score tile"
      "hear the winning count from tari"
      "close the ends round with will"))})
