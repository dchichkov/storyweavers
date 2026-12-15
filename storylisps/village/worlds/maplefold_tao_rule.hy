"Tao and Sid change a game rule after a missed guess."
(import sys)
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item play-connected])
(setv village (Village) tao (village.fact "tao-park") sid (village.fact "sid-clay") sami (village.fact "sami-park") labels (village.fact "tao-park-plant-labels") home (village.one tao.id "home") street (village.one home.id "street") table "rule-card-table" left "rule-left-card" middle "rule-middle-card" right "rule-right-card" hint "rule-hint-card" peek "rule-peek-card")
(assert (in tao.id (sami.targets "child")))
(assert (= (labels.one "owner") tao.id))
(assert (labels.allowed? "lend" tao.id))
(assert (not (labels.allowed? "take" sid.id)))
(assert (= (get tao.fields "role") "student"))
(setv entry-room street.id anchor-facts #("tao-park" "tao-park-plant-labels" "sid-clay" "sami-park" "maplefold-27-elm-turn" "elm-turn"))
(defn rule-answer [w] (cond (in "peek-choice" w.story) "The new rule allows Sid one look under a remaining card before his next guess." (in "hint-choice" w.story) "The new rule allows Sid to ask Tao one true clue before his next guess." (in "miss" w.story) "The first rule ended a round after one guess; the players are choosing a change." True "The first rule allows one guess, then the round ends."))
(defn result [w] (cond (in "peek-end" w.story) (if (in "peek-right" w.story) "Sid looked under the right card and saw the sun, then found the bird under the middle card by using the visible leaf." "Sid looked under the middle card, returned it, and found the bird on his next guess.") (in "hint-end" w.story) "Tao said the bird was not under the right card; Sid used that clue and found it under the middle card." True "The new-rule round has not yet finished."))
(setv story-type
 (connected-story "One More Way to Play" street.id
  "Tao has made a three-card picture game on Elm Turn. Sid gets one guess at the hidden bird. In their first round he misses, and the old rule ends his turn immediately. Sid wants a chance to learn; Tao wants the game to remain interesting. With Sami watching, they can add one look under a remaining card or allow one true clue before the next guess."
  "Play the first round, choose a new rule, and try it in a second round."
  {"peek-end" #("one-look-rule" "Sid used one look and found the bird.") "hint-end" #("one-clue-rule" "Sid used one clue and found the bird.")}
  #((Beat "heard" "ask-game" tao.id
      "Tao lays three picture cards face down on a small table. ‘There is a leaf, a bird, and a sun. The first rule is one guess for the bird, then the round ends.’ Sid says that sounds quick. Sami asks them to try the rule before deciding whether it gives Sid enough to do."
      "The first game rule allows one guess." :reveal #(#(table street.id) #(left table) #(middle table) #(right table)) :pattern "ask ?thing about the game")
    (Beat "miss" "guess-first" sid.id
      "Sid points to the left card. Tao turns it over: a leaf, not the bird. Under the first rule the round ends. ‘I wanted to use what I learned and try again,’ Sid says. Tao does not change the result of that round, but agrees they can change the rule for a new round."
      "Sid found the leaf and the first round ended." :after #("heard") :pattern "guess the left card with ?thing")
    (Beat "discuss" "ask-change" sami.id
      "Sami asks what the players want from a new rule. Sid wants one chance to learn after a miss. Tao wants to keep a choice for Sid rather than announce the answer. They agree the leaf stays visible on the left and the bird is under one of the two remaining cards. They can allow one look under either remaining card, or one true clue from Tao."
      "The players offered one look or one clue for the next round." :after #("miss") :pattern "ask ?thing about changing the rule")
    (Beat "detail-first" "detail-first" sid.id
      "Sid chose the left card and found the leaf. The old rule ended that round after one guess, so he did not then lift another card. Tao says they should not call that first guess a win. They can make a new rule for a new round without changing what happened."
      "The players discussed first." :after #("discuss") :pattern "ask ?thing about the first guess")
    (Beat "detail-cards" "detail-cards" tao.id
      "Tao made three separate picture cards: leaf, bird, and sun. Each picture is on one card, and the first round showed the leaf on the left. The other two remain face down where they were. Tao says he will not move them while Sid uses the new rule."
      "The players discussed cards." :after #("discuss") :pattern "ask ?thing about the picture cards")
    (Beat "detail-leaf" "detail-leaf" sid.id
      "Sid points to the face-up leaf. He knows the bird is not under that card in this setup. Sami asks whether the leaf tells him which of the remaining cards holds the bird. Sid says no; it removes one possibility but leaves two places to consider."
      "The players discussed leaf." :after #("discuss") :pattern "ask ?thing about the leaf")
    (Beat "detail-bird" "detail-bird" tao.id
      "Tao says exactly one of the two face-down remaining cards shows the bird. The other shows the sun. Sid can use a look or a true clue to learn more before one new guess. Tao does not need to show both hidden pictures before the choice."
      "The players discussed bird." :after #("discuss") :pattern "ask ?thing about the hidden bird")
    (Beat "detail-look" "detail-look" sid.id
      "Sid could lift one remaining card to see its picture, put it back, then choose one place for his guess. If he sees the bird he can choose that place. If he sees the sun, the bird must be under the other remaining card. The look is one action, not permission to turn both cards."
      "The players discussed look." :after #("discuss") :pattern "ask ?thing about one look")
    (Beat "detail-clue" "detail-clue" tao.id
      "Tao could give one true clue about the remaining places. Sid would use the visible leaf and the clue to make a guess. Tao must choose words that are true in this setup; a vague clue that does not help would not meet the plan they are offering."
      "The players discussed clue." :after #("discuss") :pattern "ask ?thing about one clue")
    (Beat "detail-fair" "detail-fair" sami.id
      "Sami says players can agree to a new rule between rounds. They should not change the first result after Sid already guessed. Tao and Sid both like that distinction. They can name the new rule before Sid takes the look or asks for a clue."
      "The players discussed fair." :after #("discuss") :pattern "ask ?thing about changing rules")
    (Beat "detail-choice" "detail-choice" sid.id
      "Sid says one look lets him inspect a card directly, while one clue needs him to listen to Tao and use the words. Both leave him one final guess. Tao says he can give a true clue if Sid chooses that rule. Sid asks for a moment to decide."
      "The players discussed choice." :after #("discuss") :pattern "ask ?thing what each rule needs")
    (Beat "detail-positions" "detail-positions" tao.id
      "Tao keeps the leaf on the left and does not swap the middle and right cards after the first guess. Sid asks him to say so before the new round. Tao agrees. A later game may move the cards, but the rule they are choosing applies to these places as they now stand."
      "The players discussed positions." :after #("discuss") :pattern "ask ?thing about keeping the places")
    (Beat "detail-wrong" "detail-wrong" sid.id
      "Sid says a wrong guess can still show him something, as the leaf did. He did not like the turn ending before he could use that information. Tao says a new rule can add one way to learn without calling the first guess correct."
      "The players discussed wrong." :after #("discuss") :pattern "ask ?thing about a wrong guess")
    (Beat "detail-labels" "detail-labels" tao.id
      "Tao has his own plant labels, but this game uses separate picture and rule cards. He may lend his labels, yet Sid does not need to take them or write on them. Sami asks Tao to keep the labels apart so a game card is not mistaken for a plant label."
      "The players discussed labels." :after #("discuss") :pattern "ask ?thing about his plant labels")
    (Beat "detail-turns" "detail-turns" sami.id
      "Sami asks Tao to let Sid finish choosing before giving a clue or turning another card. Tao agrees. Sid asks to say when he is ready for the final guess. A shared rule only works if both players know when its extra action has been used."
      "The players discussed turns." :after #("discuss") :pattern "ask ?thing about taking turns")
    (Beat "detail-note" "detail-note" tao.id
      "Tao can write the chosen rule on a separate card. The look card will say one look and one guess; the clue card will say one true clue and one guess. A card will record the rule they actually choose, not both as if Sid could use both extra actions."
      "The players discussed note." :after #("discuss") :pattern "ask ?thing about the rule card")
    (Beat "detail-interest" "detail-interest" tao.id
      "Tao wants Sid to have something to work out rather than being told the bird’s place at once. A direct look gives Sid a choice of which card to inspect. A clue asks him to use true words with what he already sees. Tao is willing to play either."
      "The players discussed interest." :after #("discuss") :pattern "ask ?thing what keeps the game interesting")
    (Beat "detail-true" "detail-true" sami.id
      "Sami says a clue must fit the actual card places. Tao must check where the bird is before offering a clue. He agrees not to move the cards after giving it. The clue applies to this round only."
      "The players discussed true clues." :after #("discuss") :pattern "ask ?thing about a true clue")
    (Beat "detail-later" "detail-later" sid.id
      "Sid asks whether the group could try the other rule later. Tao says yes, if everyone agrees on the card positions and rule before guessing. Today they will finish one new-rule round. The first round remains the missed left-card guess, even if the new round ends well."
      "The players discussed later." :after #("discuss") :pattern "ask ?thing about another round")
    (Beat "peek-choice" "choose-peek" sid.id
      "Sid chooses the one-look rule. Tao writes ‘one look, then one guess’ on a separate card and gives it to Sid. The two remaining picture cards stay face down. Sami asks Sid to choose which one to look under; the new rule opens a look, not a free claim that he already found the bird."
      "Sid chose a single look before the next guess." :after #("discuss") :group "rule" :reveal #(#(peek sid.id)) :pattern "choose the one look rule with ?thing")
    (Beat "peek-test" "peek-middle" sid.id
      "Sid lifts the middle card just enough to see the bird, then puts it face down again. He tells Tao he used his one look. Tao checks that the right card has not moved. The rule gives Sid an observation of that card; it does not tell him what is under every other card."
      "Sid used the one look under the middle card." :after #("peek-choice") :group "one-look" :pattern "use the look on the middle card with ?thing")
    (Beat "peek-right" "peek-right" sid.id
      "Sid lifts the right card just enough to see the sun, then puts it face down again. He has used his one look. The visible leaf is on the left, so the bird must be under the remaining middle card. Tao leaves both face-down cards in place while Sid prepares his one guess."
      "Sid used the one look under the right card and saw the sun." :after #("peek-choice") :group "one-look" :pattern "use the look on the right card with ?thing")
    (Beat "peek-end" "finish-peek" tao.id
      "Sid chooses the middle card for his one guess. Tao turns it face up and shows the bird. Sid says the look helped him work out which place to choose. Tao says the second round had a different rule from the first; Sami keeps the rule card with Sid so the change is clear."
      "Sid found the bird after using the one-look rule." :after #("peek-choice") :reveal #(#(middle table) #(peek sid.id)) :pattern "finish the look round with ?thing")
    (Beat "hint-choice" "choose-hint" sid.id
      "Sid chooses the one-clue rule. Tao writes ‘one true clue, then one guess’ on a separate card. The two remaining picture cards stay face down. Sid asks Tao for a clue rather than lifting a card; Tao still has to choose words that are true and useful."
      "Sid chose one clue before the next guess." :after #("discuss") :group "rule" :reveal #(#(hint tao.id)) :pattern "choose the one clue rule with ?thing")
    (Beat "hint-test" "give-hint" tao.id
      "Tao says, ‘The bird is not under the right card.’ Sid points to the visible leaf on the left, then to the two face-down places. ‘If it isn't right, it must be in the middle,’ he says. Tao confirms that is a fair use of the clue, without turning the middle card yet."
      "Tao gave a true clue and Sid worked out the middle place." :after #("hint-choice") :pattern "ask for the true clue from ?thing")
    (Beat "hint-end" "finish-hint" tao.id
      "Sid chooses the middle card for his one guess. Tao turns it face up and shows the bird. Sid says the clue helped him use both the visible leaf and the remaining places. Tao keeps the clue rule card; Sami notes that the group changed the rule between rounds, not after Sid had already guessed."
      "Sid found the bird after using the one-clue rule." :after #("hint-test") :reveal #(#(middle table) #(hint tao.id)) :pattern "finish the clue round with ?thing"))
  :rooms [street.id] :cast {tao.id street.id sid.id street.id sami.id street.id}
  :props {labels.id tao.id table None left None middle None right None hint None peek None}
  :local {table (Entity "feature" "the card game table" #("table") "A small table with three places for the picture cards.") left (Entity "item" "the left picture card" #("left card") "The left card lies face down.") middle (Entity "item" "the middle picture card" #("middle card") "The middle card lies face down.") right (Entity "item" "the right picture card" #("right card") "The right card lies face down.") hint (Entity "item" "the one-clue rule card" #("clue card") "A card recording one true clue before the next guess.") peek (Entity "item" "the one-look rule card" #("look card") "A card recording one look before the next guess.")}
  :fixtures [labels.id table left middle right hint peek] :open-holders {table "on"} :aliases {tao.id #("tao") sid.id #("sid") sami.id #("sami")}
  :answers {"what rule are they using" rule-answer "what happened in the new round" result "where is the clue rule card" (fn [w] (at-item w hint)) "where is the look rule card" (fn [w] (at-item w peek))} :village village))
(defclass ChangedRule [story-type]
 (setv sample-alternatives #(#("peek-test" "peek-right")))
 (defn beat-blocker [self beat]
  (or (.beat-blocker (super) beat)
   (when (and (= beat.id "peek-end") (not (or (in "peek-test" self.story) (in "peek-right" self.story))))
    "Use the one look on the middle or right card first.")))
 (defn toward-beat [self id]
  (if (and (= id "peek-end") (in "peek-choice" self.story) (not (or (in "peek-test" self.story) (in "peek-right" self.story))))
   (self.toward-beat "peek-test")
   (.toward-beat (super) id)))
 (defn description [self item]
  (cond (and (= item left) (in "miss" self.story)) "The left card is face up and shows the leaf from the first guess."
        (and (= item middle) (or (in "peek-end" self.story) (in "hint-end" self.story))) "The middle card is face up and shows the bird after Sid's new-rule guess."
        True (.description (super) item))))
(setv story-type ChangedRule)
(setv walkthroughs {"peek-end" #("ask tao about the game" "guess the left card with sid" "ask sami about changing the rule" "choose the one look rule with sid" "use the look on the middle card with sid" "finish the look round with tao") "hint-end" #("ask tao about the game" "guess the left card with sid" "ask sami about changing the rule" "choose the one clue rule with sid" "ask for the true clue from tao" "finish the clue round with tao")})
(setv optional-walkthroughs {"peek-end" #("ask tao about the game" "guess the left card with sid" "ask sami about changing the rule" "choose the one look rule with sid" "use the look on the right card with sid" "finish the look round with tao") "hint-end" #("ask tao about the game" "guess the left card with sid" "ask sami about changing the rule" "ask sid about the first guess" "ask tao about the picture cards" "ask sid about the leaf" "ask tao about the hidden bird" "ask sid about one look" "ask tao about one clue" "ask sami about changing rules" "ask sid what each rule needs" "ask tao about keeping the places" "ask sid about a wrong guess" "ask tao about his plant labels" "ask sami about taking turns" "ask tao about the rule card" "ask tao what keeps the game interesting" "ask sami about a true clue" "ask sid about another round" "choose the one clue rule with sid" "ask for the true clue from tao" "finish the clue round with tao")})
(when (and (= __name__ "__main__") (in "--play" sys.argv)) (play-connected story-type))
