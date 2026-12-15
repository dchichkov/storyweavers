"Three shapes and a bag on Willow Run."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      bag (v.fact "tara-crow-cloth-bag")
      tara (v.fact "tara-crow")
      vik (v.fact "vik-crow")
      liv (v.fact "liv-aster")
      home (v.fact "kingfisher-25-willow-run")
      street (v.fact "willow-run")
      road (v.fact "leat-road")
      tray "crow-round-tray"
      red "crow-round-red-square"
      blue "crow-round-blue-triangles"
      cup "crow-round-cup"
      mat "crow-round-mat")

(assert (and (= (bag.one "owner") tara.id)
             (bag.allowed? "shift" tara.id)))
(assert (and (= (bag.attribute "base") "cloth")
             (= (bag.attribute "trim") "gray")))
(assert (and (= (get tara.fields "pronouns") "she")
             (= (get vik.fields "pronouns") "he")
             (= (get liv.fields "pronouns") "she")))
(assert (and (= (get home.fields "access") "family")
             (= (bag.one "kept-at") home.id)
             (= (tara.one "home") home.id)))
(assert (and (= (street.attribute "access") "open")
             (in road.id (street.targets "joins"))))

(setv entry-room street.id
      anchor-facts #("tara-crow-cloth-bag" "tara-crow" "vik-crow"
                     "liv-aster" "kingfisher-25-willow-run"
                     "willow-run" "leat-road"))

(defn bag-place [w]
  (at-item w bag.id))

(defn red-place [w]
  (at-item w red))

(defn blue-place [w]
  (at-item w blue True))

(defn count-state [w]
  (cond
    (in "count-shapes" w.story)
      "Vik's four included the bag. Liv counted three paper shapes; the four is no longer the score."
    (in "question-four" w.story)
      "Vik counted three paper shapes and the bag as four. Nobody has settled whether the bag belongs in the count."
    (in "hear-score" w.story)
      "Vik called four, and Tara said he had counted her bag. They have not checked his count yet."
    True
      "Vik has called four. Tara says he has counted her bag, but they have not explained the count yet."))

(defn rule-state [w]
  (cond
    (in "choose-balance" w.story)
      "The players chose balance: the red square must stay on the cup for three breaths."
    (in "choose-sort" w.story)
      "The players chose sorting: the two blue triangles must go on the mat while the red square stays in the bag."
    (in "agree-rules" w.story)
      "The players agreed on one final round. The visitor can choose balance or sorting; neither choice has been made yet."
    (in "suggest-round" w.story)
      "Tara has suggested a balance round or a sorting round. The players have not agreed on the rules yet."
    True
      "The players have not agreed on a final round yet."))

(defn round-state [w]
  (cond
    (in "balance-end" w.story)
      "The balance round is finished. The red square is on the cup."
    (in "test-balance" w.story)
      "The red square stayed on the cup for three breaths. The players have not finished the round yet."
    (in "balance-square" w.story)
      "The red square is on the cup. The three-breath test is still to come."
    (in "stand-cup" w.story)
      "The cup is on the tray; the red square is still in the bag."
    (in "sort-end" w.story)
      "The sorting round is finished. The blue triangles are on the mat and the red square is in the bag."
    (in "read-pattern" w.story)
      "Vik has counted the sorted triangles. The players have not finished the round yet."
    (in "sort-blue" w.story)
      "The blue triangles are on the mat. The red square remains in the bag."
    (in "spread-mat" w.story)
      "The mat is on the tray; all three shapes are still in the bag."
    (in "choose-balance" w.story)
      "Balance has been chosen, but the cup has not been set out."
    (in "choose-sort" w.story)
      "Sorting has been chosen, but the mat has not been set out."
    True
      "The final round has not begun."))

(setv story-type
  (connected-story
    "Tara and the Fourth Thing"
    street.id
    "‘Four!’ Vik calls on Willow Run. Tara holds up her cream cloth bag. ‘You counted the bag!’ she says. Liv looks from one to the other, then laughs. A tray stands between them on the paved walk. Two rounds of their little game are tied, but their count for the last round is already in trouble."
    "Find out what Vik counted, then help the players agree on and play a different final round."
    {"balance-end" #("balance-finish" "The red square rests on the cup after the balance round.")
     "sort-end" #("sorting-finish" "The blue triangles rest on the mat after the sorting round.")}
    #((Beat "hear-score" "hear-score" tara.id
        "Tara opens her mouth to disagree, then stops. ‘I said count the paper shapes, not everything holding them.’ She tips the bag toward Vik without handing it over. ‘We both won a round, so this was meant to settle it.’ Liv says a last round will not settle much if they cannot agree what a point is."
        "Tara questioned the count for the tied game."
        :pattern "hear ?thing call the score")
      (Beat "question-four" "question-four" vik.id
        "Vik raises four fingers. ‘Three paper shapes, and one bag. That makes four things.’ Tara gives him a long look over her glasses. ‘I know it makes four things. That wasn't what I asked you to count.’ Vik lowers one finger, then raises it again. ‘All right. Show me where I went wrong.’"
        "Vik explained that he included the bag with the three shapes."
        :after #("hear-score")
        :pattern "question ?thing about four")
      (Beat "set-bag" "set-bag" tara.id
        "You clear a space on the tray, and Tara sets her bag there herself. Its mouth falls open: one red paper square and two blue paper triangles lie inside. The cream cloth has a gray trim, and the bag smells a little of wood. Tara keeps a hand near the handle while Vik bends down for a better look."
        "Tara set her open bag on the tray."
        :after #("question-four")
        :reveal #(#(bag.id tray))
        :pattern "set the bag with ?thing")
      (Beat "count-shapes" "count-shapes" liv.id
        "Liv points without taking anything. ‘One square, two triangles. Three paper shapes. And this,’ she says, touching the edge of the bag, ‘is cloth.’ Vik opens his mouth, then grins. ‘I counted a thing that wasn't in the question.’ Tara taps the tray. ‘Then four can't be the score that wins, can it?’ Vik shakes his head."
        "Liv separated the three paper shapes from Vik's count of four."
        :after #("set-bag")
        :pattern "count the shapes with ?thing")
      (Beat "suggest-round" "suggest-round" tara.id
        "Tara watches a breeze lift one corner of the square inside the bag. ‘We could balance it on a cup,’ she says. ‘Or sort the blue shapes onto a mat and leave the red one behind.’ Liv likes the sorting idea; Vik likes watching something balance. Tara asks you to help them make either one a proper last round."
        "Tara proposed balance or sorting for the last round."
        :after #("count-shapes")
        :pattern "suggest a final round to ?thing")
      (Beat "agree-rules" "agree-rules" vik.id
        "Vik listens as you ask what would count as success. For balance, the square must stay on a cup for three breaths. For sorting, both blue triangles must be on a mat and the red square must remain in the bag. ‘One round, not both,’ Tara says. Liv agrees, and asks you to choose which skill they will try."
        "The players agreed on the two possible tests."
        :after #("suggest-round")
        :pattern "agree the tests with ?thing")

      (Beat "choose-balance" "choose-balance" tara.id
        "‘Balance,’ you say. Tara smiles and holds a finger still in the air as if the square were already there. Liv offers to count the breaths; Vik wants to see whether the cup's rim is level. The bag and its three shapes remain where Tara set them. First they will need to bring the cup to the tray."
        "The players chose balance without moving a shape."
        :after #("agree-rules") :group "final-choice"
        :pattern "choose balance with ?thing")
      (Beat "stand-cup" "stand-cup" tara.id
        "Tara brings a small cup to the tray and stands it with the open end up. You turn it a little until it sits steadily. Vik peers across the rim. ‘That looks better than my counting,’ he says. Tara laughs, but does not take the square out yet. Liv holds up three fingers, ready for the test."
        "Tara set the cup upright on the tray."
        :after #("choose-balance")
        :reveal #(#(cup tray))
        :pattern "stand the cup with ?thing")
      (Beat "balance-square" "balance-square" tara.id
        "Tara asks you to lift the red square from her bag. You ease it across the cup's rim, one corner pointing toward Tara. It tips, and she catches the edge with a fingertip before it falls. You shift it back to the middle. She takes her finger away. The square stays there, though one corner moves in the air."
        "The red square moved from the bag to the cup."
        :after #("stand-cup")
        :reveal #(#(red cup))
        :pattern "balance the square with ?thing")
      (Beat "test-balance" "test-balance" liv.id
        "Liv counts softly. ‘One breath. Two. Three.’ The red corner rises and falls, but the square stays across the rim. Tara lets out the breath she was holding and gives a quick smile. Vik leans in, then thinks better of it. ‘It stayed,’ he says. ‘I saw the whole square, not just the corner.’"
        "Liv counted three breaths while the square stayed on the cup."
        :after #("balance-square")
        :pattern "count the breaths with ?thing")
      (Beat "balance-end" "balance-end" tara.id
        "Tara holds her hands above the tray, not quite touching it. ‘We did that together,’ she says. Liv agrees: Tara caught the square, you found its middle, and Liv counted. Vik offers Tara a careful bow. The square remains on the cup, with the two blue triangles still inside the bag. Tara asks Vik whether he wants another game later."
        "The balance round ended with the red square on the cup."
        :after #("test-balance")
        :pattern "finish the balance round with ?thing")

      (Beat "choose-sort" "choose-sort" liv.id
        "‘Sorting,’ you say. Liv nods. ‘Blue together, red stays behind. I like a rule I can see.’ Tara points toward the tray, offering room for the mat. Vik says he will count only the shapes the rule asks for this time. Nobody moves the bag or the paper yet; the mat must come out first."
        "The players chose sorting without moving a shape."
        :after #("agree-rules") :group "final-choice"
        :pattern "choose sorting with ?thing")
      (Beat "spread-mat" "spread-mat" liv.id
        "Liv brings a small mat and spreads it on the tray beside Tara's bag. One edge curls up; you press it flat while she turns the other edge away from the bag. ‘Now there's room for both,’ she says. The three paper shapes remain inside. Tara leans close, trying to see whether the blue pieces are the same size."
        "Liv spread the mat beside the bag."
        :after #("choose-sort")
        :reveal #(#(mat tray))
        :pattern "spread the mat with ?thing")
      (Beat "sort-blue" "sort-blue" liv.id
        "At Liv's invitation, you lift the two blue triangles out together and lay them on the mat. One points toward the street and the other toward Tara. ‘Turn one,’ Tara suggests, and you set them side by side with their points together. The red square remains in the bag. Liv keeps her hands clear so you can make the arrangement."
        "The two blue triangles moved from the bag to the mat."
        :after #("spread-mat")
        :reveal #(#(blue mat))
        :pattern "sort the blue shapes with ?thing")
      (Beat "read-pattern" "read-pattern" vik.id
        "Vik points to each blue triangle in turn. ‘One, two.’ He looks into the bag. ‘And the red square stayed there.’ Tara asks about the mat. Vik holds up a hand. ‘The mat isn't a blue triangle. I'm not counting it.’ Liv laughs so hard that she has to start her own count again."
        "Vik counted the blue triangles and checked that the red square remained."
        :after #("sort-blue")
        :pattern "read the pattern with ?thing")
      (Beat "sort-end" "sort-end" tara.id
        "Tara studies the two blue points on the mat. ‘They look like a pair of roofs,’ she says. Liv suggests a third roof next time, and Vik says he will wait to hear exactly what he is counting. The blue triangles stay on the mat, the red square in the bag. Tara gives you a small bow across the tray."
        "The sorting round ended with the blue triangles on the mat."
        :after #("read-pattern")
        :pattern "finish the sorting round with ?thing")

      (Beat "bag-story" "bag-story" tara.id
        "Tara runs a finger along the gray trim. ‘It's my shopping bag. I brought it out because the paper shapes would fit without being folded.’ She smiles at the thought of a folded triangle. ‘That might make a different game. Today I wanted flat shapes, though, so I kept them together in the bag before we started.’"
        "Tara explained why she brought her shopping bag."
        :after #("hear-score")
        :pattern "ask ?thing about her bag")
      (Beat "shape-story" "shape-story" liv.id
        "Liv draws a square in the air with one finger, then makes a triangle with three quick strokes. ‘Different shapes are useful here,’ she says. ‘We can give each one a job rather than pretend they're all the same.’ Tara tries the triangle in the air too, but makes one side much longer and laughs at it."
        "Liv described the shapes as different pieces for the game."
        :after #("count-shapes")
        :pattern "ask ?thing about the shapes")
      (Beat "vik-mistake" "vik-mistake" vik.id
        "‘I heard count and started counting everything I could name,’ Vik says. ‘I didn't stop at paper shapes.’ He folds his hands, then opens them again. ‘Tara was right to ask what I meant by four. If she had just accepted it, we might have finished the game with a point nobody had agreed to give.’"
        "Vik explained how he made the earlier count."
        :after #("count-shapes")
        :pattern "ask ?thing about his mistake")
      (Beat "tara-game" "tara-game" tara.id
        "‘I like the part where we make up the game,’ Tara says. ‘But I want to know what we're trying before we start a round.’ She holds her hands apart, showing the width of a paper square. ‘A balance needs a steady hand. A sorting game needs a good eye. We can have fun with either one.’"
        "Tara described the different things she enjoys and is able to do."
        :after #("suggest-round")
        :pattern "ask ?thing about the game")
      (Beat "liv-judge" "liv-judge" liv.id
        "Liv rubs her thumb against a fingertip. ‘A count should be something the others can follow,’ she says. ‘If I count breaths, I'll say them aloud. If I count triangles, I'll point to them.’ Vik asks whether he may still joke. ‘Please do,’ Liv says. ‘Just don't make the joke the only way to know the score.’"
        "Liv offered ways for everyone to follow the final test."
        :after #("agree-rules")
        :pattern "ask ?thing about judging"))
    :rooms [street.id road.id home.id]
    :closed [home.id]
    :cast {tara.id street.id vik.id street.id liv.id street.id}
    :props {bag.id tara.id tray street.id red bag.id blue bag.id cup None mat None}
    :local {tray (Entity "feature" "the game tray" #("tray")
                   "A flat tray with room for the bag and one small game.")
            red (Entity "feature" "the red square" #("red square" "square")
                  "A red paper square with four corners.")
            blue (Entity "feature" "the blue triangles" #("blue triangles" "triangles")
                   "Two blue paper triangles.")
            cup (Entity "feature" "the small cup" #("cup")
                  "A small cup with a round rim.")
            mat (Entity "feature" "the small mat" #("mat")
                  "A small mat with room for two paper shapes.")}
    :details {bag.id "A small cream cloth bag with gray trim and a firm grip."}
    :aliases {tara.id #("tara") vik.id #("vik") liv.id #("liv")
              bag.id #("bag" "cloth bag")}
    :fixtures [bag.id tray red blue cup mat]
    :open-holders {tray "on" bag.id "in" cup "on" mat "on"}
    :answers {"where is taras bag" bag-place
              "where is the red square" red-place
              "where are the blue triangles" blue-place
              "what did vik count" count-state
              "what are the rules" rule-state
              "what happened in the final round" round-state}
    :village v))

(setv common
  #("hear tara call the score"
    "question vik about four"
    "where is taras bag"
    "set the bag with tara"
    "where is taras bag"
    "count the shapes with liv"
    "suggest a final round to tara"
    "agree the tests with vik"))

(setv balance-route
  #("choose balance with tara"
    "what are the rules"
    "stand the cup with tara"
    "where is the red square"
    "balance the square with tara"
    "where is the red square"
    "count the breaths with liv"
    "finish the balance round with tara"))

(setv sort-route
  #("choose sorting with liv"
    "what are the rules"
    "spread the mat with liv"
    "where are the blue triangles"
    "sort the blue shapes with liv"
    "where are the blue triangles"
    "read the pattern with vik"
    "finish the sorting round with tara"))

(setv walkthroughs
  {"balance-end" (+ common balance-route)
   "sort-end" (+ common sort-route)})

(setv optional-walkthroughs
  {"balance-end"
    (+ common
       #("ask tara about her bag"
         "ask liv about the shapes"
         "ask vik about his mistake"
         "ask tara about the game"
         "ask liv about judging"
         "go to leat road"
         "go to willow run")
       balance-route)
   "sort-end"
    (+ common
       #("ask tara about her bag"
         "ask liv about the shapes"
         "ask vik about his mistake"
         "ask tara about the game"
         "ask liv about judging")
       sort-route)})
