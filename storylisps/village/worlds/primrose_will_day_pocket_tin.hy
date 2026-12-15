"Two Ways Across Will's Line"

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      tin (v.fact "will-day-pocket-tin")
      will (v.fact "will-day")
      tari (v.fact "tari-day")
      dian (v.fact "dian-webb")
      home (v.fact "primrose-27-rose-bend")
      street (v.fact "rose-bend")
      road (v.fact "primrose-road"))

(assert (and (= (tin.one "owner") will.id)
             (tin.allowed? "shift" will.id)
             (tin.allowed? "lend" will.id)))
(assert (and (= (tin.attribute "base") "tin")
             (= (tin.attribute "hue") "red")
             (= (tin.attribute "shape") "oval")))
(assert (and (= (get will.fields "pronouns") "he")
             (= (get tari.fields "pronouns") "he")
             (= (get dian.fields "pronouns") "she")))
(assert (= (get home.fields "access") "family"))
(assert (and (in road.id (street.targets "joins"))
             (= (street.attribute "access") "open")))

(setv entry-room street.id
      anchor-facts #("will-day-pocket-tin" "will-day" "tari-day"
                     "dian-webb" "primrose-27-rose-bend"
                     "rose-bend" "primrose-road")
      edge "day-line-edge"
      circle "day-line-circle"
      rest "day-line-rest"
      board "day-line-board"
      pebble "day-line-pebble"
      chalk "day-line-chalk"
      trace "day-line-trace"
      will-slip "day-line-will-slip"
      tari-slip "day-line-tari-slip")

(defn tin-place [w]
  (at-item w tin.id))

(defn pebble-place [w]
  (at-item w pebble))

(defn chalk-place [w]
  (at-item w chalk))

(defn rule-state [w]
  (cond
    (in "choose-inside" w.story)
      "The new rule counts a throw only when the whole pebble is inside the circle. A pebble touching the line is out."
    (in "choose-repeat" w.story)
      "The new rule gives a line throw one throw again. The new throw decides whether that turn counts."
    (in "hear-dispute" w.story)
      "The old playground rule counted a pebble that touched the circle line. Will wants to change it for this game."
    True
      "The old playground rule counts a pebble that touches the circle line. The last throw that counts breaks a tie."))

(defn winner-state [w]
  (cond
    (in "write-inside" w.story)
      "Will has two points and Tari has one. Will wins under the whole pebble rule."
    (in "write-repeat" w.story)
      "Will and Tari have two points each. Tari wins the tie with the last throw that counts."
    (in "repeat-throw" w.story)
      "Tari's new throw is inside. The score has not yet been written."
    (in "choose-inside" w.story)
      "The line throw will not count under the new rule. The score has not yet been written."
    (in "choose-repeat" w.story)
      "Tari's line throw is to be made again. The score has not yet been written."
    (in "hear-dispute" w.story)
      "Under the old rule Tari's line throw would count. At two each, his last throw that counts would give him the game."
    True
      "Will and Tari are waiting over the last throw. The old rule would give the tied game to the last throw that counts."))

(defn sight-state [w]
  (if (in "hear-dian" w.story)
      "Dian saw the pebble come to rest across the line. She did not see it roll after it stopped."
      "Dian has not yet described what she saw."))

(defn slip-state [w]
  (cond
    (in "write-inside" w.story) (at-item w will-slip)
    (in "write-repeat" w.story) (at-item w tari-slip)
    True "No result slip has been written for this game yet."))

(setv story-type
  (connected-story
    "Two Ways Across Will's Line"
    street.id
    "‘That wins!’ Tari calls. Will answers, ‘It touches the line!’ A pebble rests across a chalk circle on Rose Bend, and Dian has stopped with one foot in the air. The three have been playing an old playground game. Will has a red tin in his hand. Tari points at the pebble; nobody is quite ready to move it."
    "Hear the questioned turn, help choose a new rule, and play that rule through."
    {"inside-end" #("whole-pebble-win" "The pebble stays on the rest beside the circle, with Will's result on the board.")
     "repeat-end" #("second-throw-win" "The pebble stays inside the circle, with Tari's result on the board.")}

    #(
      (Beat "hear-dispute" "hear-dispute" tari.id
        "Tari lowers his pointing hand. ‘It looked inside from where I made the throw,’ he says. Will crouches and shows him the thin white line under one edge. The old rule counts a touch, so Tari would win the tied game. ‘I want a rule we can see before we shout,’ Will says. Tari gives the pebble another long look."
        "Tari and Will did not agree about the last throw and the old touch rule."
        :pattern "hear ?thing call a halt")

      (Beat "open-tin" "open-tin" will.id
        "Will turns his oval red tin in his hand. ‘It's mine. I've got chalk in it, and you can use that with me for the game.’ He sets the tin on the pavement and opens it. The chalk is visible inside. ‘I brought it from our shelf,’ he says. ‘I didn't expect my pocket to be the home of a great question.’"
        "Will set down and opened his own tin for the game."
        :after #("hear-dispute")
        :reveal #(#(tin.id street.id))
        :pattern "ask ?thing to open the tin")

      (Beat "hear-throw" "hear-throw" tari.id
        "Tari stands at the throwing place and shows you the movement of his hand without throwing anything. ‘I aimed for the middle. I saw white at the edge and thought it was the chalk showing beside the pebble, not under it.’ He smiles at Will. ‘I was rather quick to call myself the winner. I still want a chance, though.’"
        "Tari described his aim and his mistaken first view."
        :after #("hear-dispute")
        :pattern "ask ?thing about his throw")

      (Beat "hear-dian" "hear-dian" dian.id
        "Dian points from the side, keeping her hands away. ‘I saw it stop across the line. It hasn't rolled since then.’ She speaks quietly, but Tari leans in to hear. ‘I can't tell you where he meant it to land. I can tell you where it stopped.’ Will asks her to stay and watch the rest of the game."
        "Dian described the stopped pebble without guessing Tari's aim."
        :after #("hear-dispute")
        :pattern "invite ?thing to describe the stop")

      (Beat "trace-edge" "trace-edge" chalk
        "You take the chalk from the open tin and trace a short white line beside the circle, leaving the pebble from the questioned throw where it is. The fresh mark makes a bright comparison with the older, rubbed edge. You set the chalk on the pavement. ‘That helps,’ Tari says. Dian bends down: now all three can see the line on either side of the pebble."
        "The visitor drew a comparison line and set the chalk on the pavement."
        :after #("open-tin" "hear-throw" "hear-dian")
        :reveal #(#(chalk street.id) #(trace street.id))
        :pattern "trace a comparison with ?thing")

      (Beat "test-edge" "test-edge" pebble
        "You crouch beside the pebble and follow the circle with your finger, stopping short of touching it. A narrow strip of white disappears under the gray edge and comes out again on the other side. ‘Oh,’ says Tari. ‘I saw the white beside it and thought that was all.’ Will nods. The pebble has not moved during the check."
        "The visitor showed that the stopped pebble crosses the line."
        :after #("trace-edge")
        :pattern "follow the line beside ?thing")

      (Beat "count-old" "count-old" will.id
        "Will counts on his fingers. ‘I had two points before that throw. Tari had one. Under our old rule, touching counts, so he'd have two as well.’ Dian adds, ‘And the last throw that counts wins a tie.’ Tari gives a small bow. Will laughs. ‘A good win by the old rule. But I don't like how hard that edge was to see.’"
        "Will counted the old result: two each, with Tari taking the tie."
        :after #("test-edge")
        :pattern "count the old result with ?thing")

      (Beat "invite-rules" "invite-rules" tari.id
        "Tari rubs his hands together. ‘We can change it for this game if we all agree. Either the whole pebble must be inside, or a line throw gets one more throw.’ Will is willing to try either. Dian asks you to choose between them; both players say they will keep to your choice. The pebble remains across the line."
        "Both players accepted the visitor's choice of a new rule."
        :after #("count-old")
        :pattern "compare the new rules with ?thing")

      (Beat "choose-inside" "choose-inside" tari.id
        "You choose the whole pebble rule. Tari studies the gray edge once more, then nods. ‘All inside to count. This one isn't.’ Will agrees, and Dian repeats the words so nobody needs to guess. Tari says you may move his pebble to the little rest beside the circle after the decision. For now it is still on the line."
        "The players agreed that only a whole pebble inside counts."
        :after #("invite-rules")
        :group "day-line-rule"
        :pattern "choose the whole pebble rule with ?thing")

      (Beat "clear-edge" "clear-edge" pebble
        "With Tari's agreement, you lift the pebble from the line where the questioned throw stopped and set it on the small rest beside the circle. The white line is clear where the pebble lay. Tari watches the empty space. ‘That was my last throw, then. Not a point under this rule.’ Will does not touch the pebble or move it back into the circle."
        "The visitor moved Tari's pebble from the line to the rest."
        :after #("choose-inside")
        :reveal #(#(pebble rest))
        :pattern "set aside the disputed ?thing")

      (Beat "write-inside" "write-inside" chalk
        "You use the chalk to write the result on a small slip from the tin: Will two, Tari one. You set the slip on the score board. Tari checks the numbers and taps the edge of the board. ‘I was ready to start dancing a moment ago.’ Will grins. ‘You still may. It was a very good look at a line.’"
        "The visitor wrote Will's two to one result and placed it on the board."
        :after #("clear-edge")
        :reveal #(#(will-slip board))
        :pattern "write the whole pebble score with ?thing")

      (Beat "inside-end" "finish-inside" dian.id
        "Dian reads the slip and looks at the pebble on its rest. ‘Will wins by one under the new rule,’ she says. Tari offers Will a hand, and Will shakes it. The chalk is still beside the open tin. Dian watches the two of them looking for another pebble, then says quietly, ‘The line may need a rest too.’"
        "Will won under the whole pebble rule."
        :after #("write-inside")
        :pattern "hear the whole pebble result from ?thing")

      (Beat "choose-repeat" "choose-repeat" tari.id
        "You choose one more throw for a pebble on the line. ‘One more, not as many as I want?’ Tari asks. ‘One,’ says Will, holding up a finger. Dian repeats the new rule, and both players agree. Tari offers his hand for the pebble, but waits for you to move it. It is still across the chalk line."
        "The players agreed that a line throw gets one more throw."
        :after #("invite-rules")
        :group "day-line-rule"
        :pattern "choose the repeat throw rule with ?thing")

      (Beat "return-pebble" "return-pebble" pebble
        "You lift the pebble from the chalk and hand it to Tari. His fingers close around it. The circle is empty now, and the rubbed white line runs across the place where the pebble stopped. ‘No practice throws,’ he says, walking back to his place. Will folds his arms and tries not to look at Tari's hand."
        "The visitor returned the pebble from the questioned throw to Tari for his one new throw."
        :after #("choose-repeat")
        :reveal #(#(pebble tari.id))
        :pattern "return the line ?thing")

      (Beat "repeat-throw" "repeat-throw" tari.id
        "Tari takes a breath and throws. The pebble taps the pavement, turns once, and stops well inside the circle. Dian walks around it; there is white space between the gray edge and the chalk all the way round. ‘That one counts,’ Will says before Tari can speak. Tari lifts his hands, then lowers them and waits for the score."
        "Tari's one new throw landed entirely inside the circle."
        :after #("return-pebble")
        :reveal #(#(pebble circle))
        :pattern "watch the repeat throw from ?thing")

      (Beat "write-repeat" "write-repeat" chalk
        "You write Will two and Tari two on a small slip from the tin, then set it on the score board. Dian points out that Tari made the last throw that counts, so he takes the tied game. Will checks the pebble from his side of the circle. ‘No argument about that edge,’ he says. Tari lets his smile come back."
        "The visitor wrote the tied score, with Tari taking the tie on the last throw that counts."
        :after #("repeat-throw")
        :reveal #(#(tari-slip board))
        :pattern "write the repeat throw score with ?thing")

      (Beat "repeat-end" "finish-repeat" dian.id
        "Dian reads the slip and looks at the pebble inside the circle. ‘Tari wins the tie with that last throw,’ she says. Will offers Tari a hand, and Tari shakes it. The chalk lies beside Will's open tin. Dian watches Tari try to bow without stepping into the circle, then says quietly, ‘Your feet want a turn too.’"
        "Tari won the tied game after his new throw."
        :after #("write-repeat")
        :pattern "hear the repeat throw result from ?thing")

      (Beat "tin-story" "tell-tin-story" will.id
        "Will runs a finger along the round edge of his tin. ‘It's light enough for my pocket and big enough for a piece of chalk. I usually keep it on our shelf.’ He looks at the white on his finger. ‘The outside was plain when I brought it out. I may have to wipe that off before it goes home.’"
        "Will described his pocket tin and the chalk on his finger."
        :after #("open-tin")
        :pattern "ask ?thing why he brought the tin")

      (Beat "old-play" "tell-old-play" tari.id
        "Tari shows you the space between his thumb and finger. ‘At the playground we used a pebble about this size. Touching the line counted, and the last throw that counted took a tie.’ He looks at Will. ‘We remembered the words. We didn't think about how much of the line one little pebble could hide.’ Will gives him a sideways smile."
        "Tari recalled the playground rule and its tie break."
        :after #("hear-throw")
        :pattern "ask ?thing about the playground game")

      (Beat "dian-view" "tell-dian-view" dian.id
        "Dian points to the place from which she watched the questioned throw. ‘I was over here when it stopped. From there I could see white on both sides, but I had to come closer to see it under the pebble.’ She pauses. ‘I nearly said it was inside too. A good view is not always the first one.’"
        "Dian explained how she checked her earlier view."
        :after #("hear-dian" "test-edge")
        :pattern "ask ?thing about her view")

      (Beat "rule-wish" "tell-rule-wish" will.id
        "Will looks at the chalk circle. ‘I want a game where we know what to do when the edge is hard to read. Tari wants his chance to count, and I want mine too.’ He smiles at the board. ‘Dian wants us to stop talking long enough to play.’ Dian says, ‘I want both. In that order would be nice.’"
        "Will explained what he wants from the game."
        :after #("invite-rules")
        :pattern "ask ?thing what he wants from the game")
    )

    :rooms [street.id road.id home.id]
    :closed [home.id]
    :cast {will.id street.id tari.id street.id dian.id street.id}
    :props {tin.id will.id
            edge street.id circle street.id rest street.id board street.id
            pebble edge chalk tin.id trace None will-slip None tari-slip None}
    :local {edge (Entity "feature" "the circle edge" #("edge")
                   "A rubbed chalk line runs around the circle.")
            circle (Entity "feature" "the chalk circle" #("circle")
                     "A small chalk circle on the pavement.")
            rest (Entity "feature" "the pebble rest" #("rest")
                   "A clear patch beside the chalk circle.")
            board (Entity "feature" "the score board" #("board")
                    "A small board with room for a result slip.")
            pebble (Entity "feature" "the gray pebble" #("pebble")
                     "Tari's small gray playing pebble.")
            chalk (Entity "feature" "the white chalk" #("chalk")
                    "A short piece of white chalk from Will's tin.")
            trace (Entity "feature" "the comparison line" #("comparison line")
                    "A fresh white chalk mark beside the circle.")
            will-slip (Entity "feature" "the Will result slip" #("will slip")
                        "The slip reads Will two, Tari one.")
            tari-slip (Entity "feature" "the Tari result slip" #("tari slip")
                        "The slip reads Will two, Tari two. Tari made the last throw that counts.")}
    :fixtures [tin.id edge circle rest board pebble chalk trace will-slip tari-slip]
    :open-holders {tin.id "in" edge "on" circle "on" rest "on" board "on"}
    :aliases {will.id #("will") tari.id #("tari") dian.id #("dian")
              tin.id #("tin" "pocket tin")}
    :details {street.id "Rose Bend curves past the house. A chalk circle and a small score board are on the public pavement."
              road.id "Primrose Road joins Rose Bend. The paved street runs past the cake shop and the weather hut."
              home.id "The Days' home stands beside Rose Bend."
              tin.id "Will's oval pocket tin is dull red, with a plain face and a round edge."
              will.id "Will's bright voice carries across the chalk circle."
              tari.id "Tari watches the game with a quick smile."
              dian.id "Dian speaks quietly and watches from the side."}
    :answers {"where is wills pocket tin" tin-place
              "where is the pebble" pebble-place
              "where is the chalk" chalk-place
              "what is the rule" rule-state
              "who is winning" winner-state
              "what did dian see" sight-state
              "where is the result slip" slip-state}
    :village v))

(setv common
  #("hear tari call a halt"
    "where is wills pocket tin"
    "ask will to open the tin"
    "where is wills pocket tin"
    "ask tari about his throw"
    "invite dian to describe the stop"
    "where is the chalk"
    "trace a comparison with chalk"
    "where is the chalk"
    "follow the line beside pebble"
    "count the old result with will"
    "compare the new rules with tari"
    "what is the rule"
    "who is winning"
    "where is the pebble"))

(setv walkthroughs
  {"inside-end"
     (+ common #("choose the whole pebble rule with tari"
                 "what is the rule"
                 "where is the pebble"
                 "set aside the disputed pebble"
                 "where is the pebble"
                 "where is the result slip"
                 "write the whole pebble score with chalk"
                 "where is the result slip"
                 "who is winning"
                 "hear the whole pebble result from dian"))
   "repeat-end"
     (+ common #("choose the repeat throw rule with tari"
                 "what is the rule"
                 "where is the pebble"
                 "return the line pebble"
                 "where is the pebble"
                 "watch the repeat throw from tari"
                 "where is the pebble"
                 "where is the result slip"
                 "write the repeat throw score with chalk"
                 "where is the result slip"
                 "who is winning"
                 "hear the repeat throw result from dian"))})

(setv optional-walkthroughs
  {"inside-end"
     (+ common #("go to primrose road"
                 "go to rose bend"
                 "ask will why he brought the tin"
                 "ask tari about the playground game"
                 "ask dian about her view"
                 "ask will what he wants from the game"
                 "choose the whole pebble rule with tari"
                 "where is the pebble"
                 "set aside the disputed pebble"
                 "where is the pebble"
                 "write the whole pebble score with chalk"
                 "who is winning"
                 "hear the whole pebble result from dian"))
   "repeat-end"
     (+ common #("ask tari about the playground game"
                 "ask dian about her view"
                 "choose the repeat throw rule with tari"
                 "where is the pebble"
                 "return the line pebble"
                 "where is the pebble"
                 "watch the repeat throw from tari"
                 "where is the pebble"
                 "ask will why he brought the tin"
                 "ask will what he wants from the game"
                 "write the repeat throw score with chalk"
                 "who is winning"
                 "hear the repeat throw result from dian"))})
