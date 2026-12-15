"Two counters and a pair of blue gloves on Red Sill."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      gloves (v.fact "moss-dan-gloves")
      moss (v.fact "moss-dan")
      rin (v.fact "rin-dan")
      ray (v.fact "ray-soto")
      home (v.fact "maplefold-23-red-sill")
      street (v.fact "red-sill")
      bench "counter-game-bench"
      line "counter-game-line"
      track "counter-game-track"
      edge "counter-game-edge"
      middle "counter-game-middle"
      rin-place "counter-game-rin-place"
      ray-place "counter-game-ray-place"
      red "counter-game-red"
      blue "counter-game-blue"
      star "counter-game-star")

(assert (= (gloves.one "owner") moss.id))
(assert (gloves.allowed? "shift" moss.id))
(assert (and (= (get moss.fields "pronouns") "they")
             (= (get rin.fields "pronouns") "they")
             (= (get ray.fields "pronouns") "he")))
(assert (and (= (get home.fields "access") "family")
             (in rin.id (moss.targets "child"))))
(assert (= (street.attribute "access") "open"))

(setv entry-room street.id
      anchor-facts #("moss-dan-gloves" "moss-dan" "rin-dan" "ray-soto"
                     "maplefold-23-red-sill" "red-sill"))

(defn glove-place [w] (at-item w gloves.id))
(defn red-place [w] (at-item w red))
(defn blue-place [w] (at-item w blue))
(defn star-place [w] (at-item w star))

(defn rule-state [w]
  (cond
    (in "choose-middle" w.story)
      "The new rule is closest to the middle after both counters stop."
    (in "choose-first" w.story)
      "The new rule is first counter to stop."
    (in "compare-rules" w.story)
      "Rin and Ray have two new rules to choose from. Neither is in use yet."
    True
      "The old rule was first to touch the ring. The new rule has not been chosen."))

(defn old-turn [w]
  (cond
    (in "settle-old" w.story)
      "Rin and Ray could not tell who touched the ring first on the turn in question."
    True
      "Rin says their counter touched first. Ray says his did."))

(defn prediction-state [w]
  (cond
    (and (in "predict-rin" w.story) (in "middle-red" w.story))
      "You predicted Rin would win. Their counter stopped closest to the middle, so your prediction was right under the chosen rule."
    (and (in "predict-rin" w.story) (in "first-red" w.story))
      "You predicted Rin would win. Ray's counter stopped first, so your prediction was wrong under the chosen rule."
    (in "predict-rin" w.story)
      "You predicted Rin would win. The new round has not been decided."
    True
      "You have not made a prediction for the new round."))

(defn winner-state [w]
  (cond
    (in "middle-red" w.story)
      "Rin wins by the new middle rule. Their red counter is closest to the middle."
    (in "first-red" w.story)
      "Ray wins by the new first stop rule. His blue counter stopped before Rin's red one."
    True
      "There is no winner for the new round yet."))

(setv story-type
  (connected-story
    "Rin, Ray and the Blue Glove Pause"
    street.id
    "‘Mine touched first!’ Rin's red counter knocks against Ray's blue one. Ray catches both before they roll into the grass. ‘No, mine did!’ Moss holds their blue wool gloves and watches the two children on the paved side of Red Sill. A chalk ring and a little paper star lie nearby. The turn in question has stopped the game."
    "Help Rin and Ray make a new rule, predict a winner and play a new round."
    {"middle-end" #("middle-winner" "Rin has the star by the middle rule.")
     "first-end" #("first-winner" "Ray has the star by the first stop rule.")}
    #(
      (Beat "hear-dispute" "hear-dispute" rin.id
        "Rin points at the chalk ring. ‘Red touched it first. I saw it!’ Ray shakes his head. ‘Blue got there while you were looking at me.’ Each child has a counter in hand now; the counters were picked up before Moss could see where they had stopped. The paper star is meant for the winner. Neither child wants to hand it over."
        "Rin and Ray disagree about the earlier touch."
        :pattern "hear the dispute from ?thing")

      (Beat "settle-old" "settle-old" ray.id
        "You ask Ray to settle the old turn by showing where blue touched. He puts a finger near the chalk, then stops. ‘It could have been here. I don't know.’ Rin points somewhere else and then lowers their hand too. Moss saw the counters after they knocked together, not the first touch. Your attempt fails: there is no agreed winner for that turn."
        "The attempt to decide failed because nobody can establish the first touch."
        :after #("hear-dispute")
        :pattern "settle the old turn with ?thing")

      (Beat "rest-gloves" "rest-gloves" moss.id
        "A breeze lifts one corner of the paper star. Moss catches it, then sets their blue wool gloves on the little bench beside it. ‘My hands are warm enough for a minute,’ they say. ‘Let's give the star a place to wait.’ The gloves are Moss's own pair, brought from home; they don't become a prize or a counter."
        "Moss set their gloves beside the waiting star."
        :after #("settle-old")
        :reveal #(#(gloves.id bench))
        :pattern "give the gloves a rest with ?thing")

      (Beat "reset-counters" "reset-counters" rin.id
        "Rin sets red on the chalk start line. Ray puts blue beside it, with a small space between them. They leave the old scuff in the ring alone: it cannot show whose counter made it. ‘A new turn,’ Rin says, but keeps a finger over red. Moss points out that they still need to agree what will count as a win."
        "Both children set their counters on the start line."
        :after #("rest-gloves")
        :reveal #(#(red line) #(blue line))
        :pattern "reset the counters with ?thing")

      (Beat "compare-rules" "compare-rules" ray.id
        "Ray taps the line, not the counters. ‘We could both roll at once. The first one to stop wins.’ Rin looks at the ring. ‘Or the one nearest the middle, after both stop.’ Moss repeats the two ideas slowly. This time the children can watch for a stop or compare the resting places. They have not chosen either rule yet."
        "The children proposed first stop and closest to the middle."
        :after #("reset-counters")
        :pattern "compare the rules with ?thing")

      (Beat "predict-rin" "predict-rin" moss.id
        "You predict that Rin will win the new round. Rin gives a quick smile. Ray folds his arms, then says, ‘Blue might stop first, even if red goes farther.’ Moss asks you to keep your prediction while the children choose a rule. The counters are still side by side; nobody has rolled one or moved the waiting star."
        "The visitor predicted that Rin would win."
        :after #("compare-rules")
        :pattern "predict rin with ?thing")

      (Beat "choose-middle" "choose-middle" rin.id
        "You point to the middle and suggest Rin's rule. Rin says, ‘Nearest the middle after both stop.’ Ray considers the chalk and nods. Moss asks both children to wait for the two resting places before deciding. The choice is made, but red and blue remain at the start. The paper star stays on the bench beside the gloves."
        "Rin and Ray chose the closest to the middle rule."
        :after #("predict-rin") :group "new-rule"
        :pattern "choose the middle rule with ?thing")

      (Beat "middle-blue" "middle-blue" ray.id
        "Rin and Ray roll together at your signal. Blue runs into the ring, turns once and stops just inside its edge. Red is still rolling along the chalk track. ‘Blue stopped!’ Ray calls, pleased. Then he remembers the rule they chose and keeps his hand back. A first stop is interesting, but it is not the middle result."
        "Blue stopped at the edge while red was still rolling."
        :after #("choose-middle")
        :reveal #(#(blue edge) #(red track))
        :pattern "watch the middle roll with ?thing")

      (Beat "middle-red" "middle-red" rin.id
        "Red rolls past the edge and slows near the chalk dot in the middle. It stops much closer to that dot than blue. Rin bends down, leaving both counters where they are. ‘Red!’ they say. Ray looks from the dot to each counter and nods. Your prediction was right under this rule; the star has not moved yet."
        "Red stopped closest to the middle, making Rin the winner."
        :after #("middle-blue")
        :reveal #(#(red middle))
        :pattern "watch red finish with ?thing")

      (Beat "middle-star" "middle-star" rin.id
        "Moss lifts the paper star from the bench and offers it to you. You carry it to the chalk place beside Rin and set it down. Rin crouches beside it without covering the star. ‘It nearly went past the dot,’ they say. Ray points out that his blue counter stopped first. Both can still see the two resting places."
        "The visitor placed the star at Rin's place."
        :after #("middle-red")
        :reveal #(#(star rin-place))
        :pattern "award the middle star with ?thing")

      (Beat "middle-end" "middle-end" moss.id
        "Moss picks up their gloves and slips them on. The blue wool covers their hands as they wave to Rin and Ray. Rin leaves the star at their chalk place for now. Ray gives blue a last look and says, ‘Next time I want to try first stop.’ Rin answers, ‘All right. Say it before we roll.’"
        "Moss put on their gloves; the star remains at Rin's place."
        :after #("middle-star")
        :reveal #(#(gloves.id moss.id))
        :pattern "close the middle round with ?thing")

      (Beat "choose-first" "choose-first" ray.id
        "You suggest Ray's rule: the first counter to stop wins. Ray says, ‘Both roll together, and we watch for the first stop.’ Rin agrees, though they glance once at the middle dot. Moss asks the children to keep their hands clear until both counters have finished. Nothing has rolled yet, and the star remains beside the gloves."
        "Rin and Ray chose the first stop rule."
        :after #("predict-rin") :group "new-rule"
        :pattern "choose the first stop rule with ?thing")

      (Beat "first-blue" "first-blue" ray.id
        "At your signal both children roll. Blue runs into the ring, turns once and stops just inside the chalk edge. Red is still rolling along the track. ‘Blue stopped first!’ Ray calls. Moss and Rin saw it too. Rin watches red rather than picking either counter up; they can still find out where their own counter will stop."
        "Blue stopped first while red was still rolling."
        :after #("choose-first")
        :reveal #(#(blue edge) #(red track))
        :pattern "watch the first stop with ?thing")

      (Beat "first-red" "first-red" rin.id
        "Red passes blue and slows near the dot in the middle. It stops closer to the dot than blue, but blue had already stopped. Rin puts a finger beside red. ‘Middle would have been mine.’ Ray answers, ‘We picked first stop.’ Rin nods. Your prediction that Rin would win was wrong under the rule the children chose."
        "Red stopped closest to the middle, but Ray won by stopping first."
        :after #("first-blue")
        :reveal #(#(red middle))
        :pattern "watch the last counter with ?thing")

      (Beat "first-star" "first-star" ray.id
        "Moss lifts the paper star from the bench and offers it to you. You carry it to the chalk place beside Ray and set it down. Ray smiles, then points to Rin's red counter near the dot. ‘That was a good roll too.’ Rin leans close to the ring. Neither child moves a counter from its resting place."
        "The visitor placed the star at Ray's place."
        :after #("first-red")
        :reveal #(#(star ray-place))
        :pattern "award the first stop star with ?thing")

      (Beat "first-end" "first-end" moss.id
        "Moss picks up their gloves and slips them on. The blue wool covers their hands as they wave to Rin and Ray. Ray leaves the star at his chalk place for now. Rin looks at the dot and says, ‘Next time I want the middle rule.’ Ray answers, ‘All right. Say it before we roll.’"
        "Moss put on their gloves; the star remains at Ray's place."
        :after #("first-star")
        :reveal #(#(gloves.id moss.id))
        :pattern "close the first stop round with ?thing")

      (Beat "glove-talk" "glove-talk" moss.id
        "Moss rubs a thumb against a fingertip. ‘They're my wool gloves. I brought them because the air felt cold on my hands.’ They smile at the small chalk ring. ‘A blue glove isn't blue's counter, and a glove on the bench doesn't tell us who won.’ Rin laughs at the idea of rolling a whole glove toward the dot."
        "Moss explained why they brought their gloves."
        :after #("rest-gloves")
        :pattern "ask ?thing about the blue wool")

      (Beat "rin-memory" "rin-memory" rin.id
        "Rin looks at the old scuff. ‘I saw red by the chalk, and I thought it got there first.’ They move a finger through the air above the mark, without touching either counter. ‘Then the counters knocked. I don't know which bit made that line.’ Ray listens without interrupting. The old mark is still there to see."
        "Rin distinguished their earlier sight from the old scuff."
        :after #("settle-old")
        :pattern "ask ?thing about the old scuff")

      (Beat "ray-chalk" "ray-chalk" ray.id
        "Ray shows you the dot in the ring and the chalk edge around it. ‘Near the dot and first to stop aren't the same thing,’ he says. He holds a finger above the edge, then above the dot. ‘A counter could stop here first and another could end up here.’ He leaves the chalk and counters where they are."
        "Ray showed how the edge and middle can give different results."
        :after #("reset-counters")
        :pattern "ask ?thing about the chalk dot")

      (Beat "moss-words" "moss-words" moss.id
        "Moss repeats Ray's suggestion and Rin's in their low voice. ‘First to stop asks what happened first. Nearest the middle asks where each counter stopped.’ They hold up two fingers, then fold one down. ‘The children only need one of those for a round. They can choose again before another round, if they both want to.’"
        "Moss put the two proposed rules into different words."
        :after #("compare-rules")
        :pattern "ask ?thing to explain the rules")

      (Beat "rin-wish" "rin-wish" rin.id
        "‘I like the middle,’ Rin says. ‘I want red to get right by the dot.’ They make a tiny circle with one finger. ‘But Ray likes watching for the first stop.’ Ray smiles. ‘It's quick.’ Rin gives him a look over their glasses and laughs. The two children have different hopes for the same little ring."
        "Rin likes the middle while Ray likes the first stop."
        :after #("compare-rules")
        :pattern "ask ?thing what they like")
      )
    :rooms [street.id home.id]
    :closed [home.id]
    :cast {moss.id street.id rin.id street.id ray.id street.id}
    :props {gloves.id moss.id
            bench street.id line street.id track street.id
            edge street.id middle street.id
            rin-place street.id ray-place street.id
            red rin.id blue ray.id star bench}
    :local {
      bench (Entity "feature" "the little bench" #("bench")
              "A low bench beside the paved play area.")
      line (Entity "feature" "the start line" #("start line")
             "A short chalk line with room for two counters.")
      track (Entity "feature" "the chalk track" #("track")
              "The chalk track runs from the start line to the ring.")
      edge (Entity "feature" "the ring edge" #("edge")
             "The chalk edge is a little way from the middle dot.")
      middle (Entity "feature" "the middle dot" #("dot" "middle")
               "A small chalk dot marks the middle of the ring.")
      rin-place (Entity "feature" "Rin's chalk place" #("rin place")
                  "A chalk place beside Rin's side of the game.")
      ray-place (Entity "feature" "Ray's chalk place" #("ray place")
                  "A chalk place beside Ray's side of the game.")
      red (Entity "feature" "the red counter" #("red counter")
            "A small red counter for rolling.")
      blue (Entity "feature" "the blue counter" #("blue counter")
             "A small blue counter for rolling.")
      star (Entity "feature" "the paper star" #("star")
             "A little paper star for the winner of a round.")}
    :details {gloves.id "Moss's pair of blue wool gloves, with gray trim."}
    :fixtures [gloves.id bench line track edge middle rin-place ray-place
               red blue star]
    :open-holders {bench "on" line "on" track "on" edge "on"
                   middle "on" rin-place "on" ray-place "on"}
    :aliases {moss.id #("moss") rin.id #("rin") ray.id #("ray")}
    :answers {
      "where are the gloves" glove-place
      "where is the red counter" red-place
      "where is the blue counter" blue-place
      "where is the star" star-place
      "what is the rule" rule-state
      "what happened on the old turn" old-turn
      "what was my prediction" prediction-state
      "who won the new round" winner-state}
    :village v))

(setv common
  #("hear the dispute from rin"
    "settle the old turn with ray"
    "give the gloves a rest with moss"
    "reset the counters with rin"
    "compare the rules with ray"
    "predict rin with moss"))

(setv walkthroughs
  {"middle-end"
    (+ common
      #("choose the middle rule with rin"
        "watch the middle roll with ray"
        "watch red finish with rin"
        "award the middle star with rin"
        "close the middle round with moss"))
   "first-end"
    (+ common
      #("choose the first stop rule with ray"
        "watch the first stop with ray"
        "watch the last counter with rin"
        "award the first stop star with ray"
        "close the first stop round with moss"))})

(setv optional-walkthroughs
  {"middle-end"
    (+ common
      #("ask moss about the blue wool"
        "ask rin about the old scuff"
        "ask ray about the chalk dot"
        "ask moss to explain the rules"
        "ask rin what they like"
        "what is the rule"
        "where is the blue counter"
        "where is the red counter"
        "where is the star"
        "choose the middle rule with rin"
        "what is the rule"
        "watch the middle roll with ray"
        "where is the blue counter"
        "where is the red counter"
        "watch red finish with rin"
        "where is the red counter"
        "what was my prediction"
        "who won the new round"
        "where is the star"
        "award the middle star with rin"
        "where is the star"
        "where are the gloves"
        "close the middle round with moss"
        "where are the gloves"))
   "first-end"
    (+ common
      #("ask ray about the chalk dot"
        "ask moss to explain the rules"
        "what is the rule"
        "where is the blue counter"
        "where is the red counter"
        "where is the star"
        "choose the first stop rule with ray"
        "what is the rule"
        "watch the first stop with ray"
        "where is the blue counter"
        "where is the red counter"
        "watch the last counter with rin"
        "where is the red counter"
        "what was my prediction"
        "who won the new round"
        "where is the star"
        "award the first stop star with ray"
        "where is the star"
        "ask rin about the old scuff"
        "ask moss about the blue wool"
        "where are the gloves"
        "close the first stop round with moss"
        "where are the gloves"))})
