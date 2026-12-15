"Erin and Lee make a return trick on Kite Rise."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      bag (v.fact "erin-cole-cloth-bag")
      erin (v.fact "erin-cole")
      mae (v.fact "mae-cole")
      lee (v.fact "lee-bell")
      home (v.fact "birchfield-23-kite-rise")
      street (v.fact "kite-rise")
      road (v.fact "lime-fold")
      patch "cake-trick-patch"
      board "cake-trick-board"
      stool "cake-trick-stool"
      arrow "cake-trick-arrow"
      boat "cake-trick-boat")

(assert (= (bag.attribute "base") "cloth"))
(assert (= (bag.one "owner") erin.id))
(assert (and (bag.allowed? "shift" erin.id) (bag.allowed? "lend" erin.id)))
(assert (and (= (get erin.fields "pronouns") "she")
             (= (get lee.fields "pronouns") "they")))
(assert (and (= (get home.fields "access") "family")
             (= (home.one "street") street.id)
             (in road.id (street.targets "joins"))))

(setv entry-room street.id
      anchor-facts #("erin-cole-cloth-bag" "erin-cole" "mae-cole" "lee-bell"
                     "birchfield-23-kite-rise" "kite-rise" "lime-fold"))

(defn bag-place [w]
  (at-item w bag.id))

(defn arrow-place [w]
  (at-item w arrow))

(defn boat-place [w]
  (at-item w boat))

(defn choice-state [w]
  (cond
    (in "choose-stool" w.story)
      (if (in "seat-bag" w.story)
        "Erin chose the stool and has set her bag there."
        "Erin chose the stool; she has not set her bag there yet.")
    (in "choose-mae" w.story)
      (if (in "pass-bag" w.story)
        "Erin chose Mae as the holder and has passed her the bag."
        "Erin chose Mae as the holder; she has not passed her the bag yet.")
    (in "make-plan" w.story)
      "Erin has two ideas, but has not chosen either one."
    True
      "Erin has not yet made a return trick."))

(defn promise-state [w]
  (if (in "remember-promise" w.story)
    "Lee remembered promising Erin not to move her bag, or ask someone else to move it, without her say."
    "Lee has not yet told you about a promise about Erin's bag."))

(defn trick-state [w]
  (cond
    (in "see-stool" w.story)
      "Lee saw the bag sitting on the stool with the paper boat beside it."
    (in "see-patch" w.story)
      "Lee saw the paper boat on the patch. Mae had the bag behind her coat."
    (in "make-plan" w.story)
      "Lee agreed to close their eyes for Erin's return trick; they have not seen its result."
    (in "learn-trick" w.story)
      "Lee meant Mae to find the arrow, but Erin read it first."
    (in "read-arrow" w.story)
      "Erin read the arrow and thought she should bring her shopping bag home."
    True
      "Erin has noticed a paper arrow, but has not yet told you what she thought it meant."))

(setv story-type
  (connected-story
    "The Cake Arrow and the Sitting Bag"
    street.id
    "A paper arrow lies on Kite Rise, its point aimed toward home. It says HOME FOR CAKE. Erin stands beside it with her small blue cloth shopping bag, looking from the words to Mae. Lee is by a board with a paper boat on it, trying not to laugh. ‘Wait,’ Erin says. ‘Is the shopping off?’ Mae stops. Lee's smile goes away."
    "Find out who the arrow was for, then help Erin make a return trick for Lee."
    {"stool-end" #("bag-on-stool" "The paper boat and Erin's bag remain together on the stool.")
     "mae-end" #("bag-with-mae" "Mae still holds Erin's bag; the paper boat rests on the patch.")}
    #(
      (Beat "early-try" "try-bag" erin.id
        "‘Shall I set your bag on that stool?’ you ask. Erin draws it close. ‘Not yet. I don't even know if we're going to the shop.’ She looks at the arrow again, then at Mae. Lee opens their mouth, but Erin has a question first: why would a cake at home mean they should stop here? The bag stays in her hand."
        "Erin declined to move her bag until she understood the arrow."
        :pattern "ask ?thing to move the bag")

      (Beat "read-arrow" "read-message" erin.id
        "Erin reads the words aloud: ‘Home for cake.’ The arrow points back along the street. ‘I thought Mum had made a change,’ she says. ‘I was going to take my bag home instead of to the shop.’ Mae's eyes go wide. She hasn't sent Erin home and doesn't know about any cake. Erin looks at Lee, who is now studying one boot."
        "Erin explained why she thought the arrow meant a change of plan."
        :after #("early-try") :pattern "read the arrow with ?thing")

      (Beat "learn-trick" "hear-trick" lee.id
        "Lee gives a small cough. ‘It was for Mae. I was going to say there was cake at home, and then show her a cake made of paper.’ They hold their hands apart to show its size. ‘I didn't think Erin would see the arrow first.’ Mae laughs once, then stops when she sees Erin's face. Lee says, ‘Sorry. I got the wrong person.’"
        "Lee admitted that the arrow for Mae had taken Erin in."
        :after #("read-arrow") :pattern "ask ?thing about the paper")

      (Beat "remember-promise" "recall-promise" lee.id
        "Lee reaches toward Erin's bag, then pulls their hand back. ‘I promised not to move it, didn't I? Or ask someone else to move it without you saying yes.’ Erin nods. Mae remembers Lee making that promise after an earlier game. ‘I can decide about my own bag,’ Erin says. Lee puts both hands behind their back and waits for her answer."
        "Lee remembered a promise to leave the bag's movement to Erin's say."
        :after #("learn-trick") :pattern "remind ?thing of the promise")

      (Beat "clear-arrow" "turn-arrow" mae.id
        "Mae points to the arrow. ‘That could still send someone the wrong way. Will you turn it over?’ You lift the paper from the patch and lay it blank side up on the little board. The writing is underneath now. Lee catches one corner before a breeze can fold it, then lets go. Erin can see the path again without seeing HOME FOR CAKE."
        "The visitor moved the arrow from the patch to the board, blank side up."
        :after #("remember-promise") :reveal #(#(arrow board))
        :pattern "turn the arrow over with ?thing")

      (Beat "make-plan" "plan-return" erin.id
        "Erin's quick smile returns. ‘Lee, will you close your eyes? I want a turn.’ Lee agrees and turns toward the street, eyes shut. Erin offers you two ideas: her bag could sit on the stool beside Lee's paper boat, or Mae could hold it behind her coat while the boat draws Lee's eye. ‘Which would surprise them more?’ she whispers. Nothing has moved yet."
        "Erin offered two return surprises; Lee agreed to close their eyes."
        :after #("clear-arrow") :pattern "plan a return trick with ?thing")

      (Beat "choose-stool" "choose-seat" erin.id
        "‘The stool,’ you whisper. Erin considers it, then nods. ‘A bag can go shopping, but this one can sit down first.’ She wants Lee to open their eyes and find the bag waiting beside the paper boat. Mae presses her lips together to keep quiet. Erin still holds the bag; choosing the stool has not put it there. Lee keeps their eyes shut."
        "Erin chose to seat the bag but has not moved it."
        :after #("make-plan") :group "return-choice"
        :pattern "choose the sitting trick with ?thing")

      (Beat "seat-bag" "seat-bag" erin.id
        "Erin carries her blue bag the short distance to the stool and sets it down. Its gray trim shows against the seat. She lets go, steps back and tries the joke in a whisper: ‘This shopper has sat down.’ Mae gives her a silent smile. Lee is still turned away. The bag is on the stool, and the paper boat is still on the board."
        "Erin placed her bag on the stool."
        :after #("choose-stool") :reveal #(#(bag.id stool))
        :pattern "seat the bag with ?thing")

      (Beat "sail-to-stool" "sail-stool" mae.id
        "At Erin's nod, you lift the little paper boat from the board and set it on the stool beside the bag. Its folded point faces the bag's round edge. ‘Now it looks as if they came together,’ Mae whispers. Erin bends to see, careful not to touch either one. Lee's shoulders rise with a held-in laugh, though they have not turned around yet."
        "The visitor moved the paper boat from the board to the stool."
        :after #("seat-bag") :reveal #(#(boat stool))
        :pattern "sail the boat to the stool with ?thing")

      (Beat "see-stool" "show-seat" lee.id
        "‘You can look,’ Erin says. Lee turns and sees the bag on the stool with the paper boat beside it. For a moment they only blink. ‘Did the boat bring a shopper?’ they ask. Erin puts on a straight face. ‘No. The shopper brought a boat, and now they're both tired.’ Lee laughs so loudly that Mae has to stop pretending not to hear."
        "Lee saw the seated bag and the boat together."
        :after #("sail-to-stool") :pattern "show the sitting trick to ?thing")

      (Beat "stool-end" "finish-seat" erin.id
        "Erin gives the bag a little wave without picking it up. ‘It can rest for one minute,’ she says. Lee offers to make it a paper bun, and she asks for one with a very large crumb. Mae says she will wait with them before the shopping. The blue bag remains on the stool, the boat beside it, while Lee starts folding another piece of paper."
        "Erin left her bag on the stool beside the paper boat."
        :after #("see-stool") :pattern "finish the sitting trick with ?thing")

      (Beat "choose-mae" "choose-holder" erin.id
        "‘Let Mae hold it,’ you whisper. Erin likes that idea. ‘Lee will look at the boat first. Then they can guess where the bag went.’ Mae opens her coat a little to show where she can hold the bag out of sight. Erin nods to her but keeps the bag in her own hand for now. Lee waits with their eyes shut."
        "Erin chose to lend the bag to Mae for the trick but has not passed it yet."
        :after #("make-plan") :group "return-choice"
        :pattern "choose the hidden trick with ?thing")

      (Beat "pass-bag" "pass-bag" erin.id
        "Erin hands the bag to Mae herself. ‘Just for the trick,’ she says, and Mae agrees. Mae holds the blue cloth behind her coat, keeping one hand on the handles. Erin checks from Lee's side and gives a small nod: the bag is hidden from that view. Lee is still facing away. The paper boat has not moved from the board."
        "Erin lent her bag to Mae, who holds it behind her coat."
        :after #("choose-mae") :reveal #(#(bag.id mae.id))
        :pattern "pass the bag with ?thing")

      (Beat "sail-to-patch" "sail-patch" mae.id
        "You lift the paper boat off the board and set it on the clear patch where the arrow was. Its point faces Lee. Mae steps beside it, still holding the bag behind her coat. ‘They'll see the boat first,’ Erin whispers. She stands on the other side of the patch, leaving a little space for Lee to come closer without stepping on the paper."
        "The visitor moved the paper boat from the board to the patch."
        :after #("pass-bag") :reveal #(#(boat patch))
        :pattern "sail the boat to the patch with ?thing")

      (Beat "see-patch" "show-boat" lee.id
        "Lee opens their eyes and spots the boat on the patch. ‘My boat! But where's the bag?’ They turn slowly, looking at Erin, then at the board. Mae stands quite still with the bag behind her coat. Erin makes a tiny boat shape with her hands. ‘Maybe the boat knows,’ she says. Lee crouches beside it and asks the paper point for an answer."
        "Lee saw the boat and began looking for the hidden bag."
        :after #("sail-to-patch") :pattern "show the paper boat to ?thing")

      (Beat "mae-end" "finish-hidden" lee.id
        "Lee looks up at Mae and grins. ‘Your coat has a secret.’ Erin laughs. ‘The boat told you!’ Mae tells Lee she has the bag behind her coat; she keeps holding it while Erin asks for one more guess about how the boat told. Lee puts an ear close to the paper. The boat stays on the patch and Mae still has Erin's bag."
        "Lee guessed Mae had the bag; Mae still holds it."
        :after #("see-patch") :pattern "finish the hidden trick with ?thing")

      (Beat "paper-cake" "ask-cake" lee.id
        "‘The paper cake was going to have seven sheets,’ Lee says. ‘All very thin, so Mae could eat the whole thing in one bite.’ They show you the size again, no bigger than a hand. ‘I meant her to laugh when she saw it. I didn't mean Erin to think the shopping was off.’ Mae says a paper cake might need paper tea as well."
        "Lee described the cake they had planned for Mae."
        :after #("learn-trick") :pattern "ask ?thing about the cake")

      (Beat "promise-story" "hear-promise" mae.id
        "Mae remembers the earlier game. ‘Lee wanted to use Erin's bag for a shop. Erin wanted to use it too, and they both reached for it.’ Lee had stopped and promised to ask her before moving it or having anyone else move it. ‘We found another way to play,’ Mae says. ‘Today Erin gets to say what happens to her bag, too.’"
        "Mae recalled how Lee made the promise in an earlier game."
        :after #("remember-promise") :pattern "ask ?thing about the promise")

      (Beat "erin-wish" "hear-wish" erin.id
        "Erin says she likes a surprise when she knows she is playing. ‘I didn't know that arrow was a game. I thought I'd missed something Mum said.’ She rubs a thumb against her sleeve. ‘I still want to go to the shop. First I want Lee to have a surprise too, and then I want them to know it was me.’"
        "Erin explained why she wanted a return trick before shopping."
        :after #("make-plan") :pattern "ask ?thing about surprises")

      (Beat "boat-story" "hear-boat" mae.id
        "‘Lee folded that boat while we were talking,’ Mae says. ‘They said it could carry the paper cake, though I don't know how a boat that size could manage seven sheets.’ She holds up a finger for each sheet, then loses count and starts again. Erin says the boat would need a very small cake or a very large plate."
        "Mae described Lee's paper boat and their cake idea."
        :after #("make-plan") :pattern "ask ?thing about the boat")

      (Beat "lee-apology" "hear-apology" lee.id
        "Lee tells Erin, ‘I should have said it was for Mae as soon as you read it.’ Erin says she was cross for a moment because she thought she'd got the plan wrong. Lee listens without making another joke. Then they ask whether the paper cake can still have seven sheets. ‘Yes,’ Erin says, ‘but I get to count them.’"
        "Lee said sorry to Erin for letting the mistake last."
        :after #("learn-trick") :pattern "talk about the mistake with ?thing")
    )
    :rooms [street.id road.id home.id]
    :closed [home.id]
    :cast {erin.id street.id mae.id street.id lee.id street.id}
    :props {bag.id erin.id patch street.id board street.id stool street.id
            arrow patch boat board}
    :local {
      patch (Entity "feature" "the clear patch" #("patch")
                    "A clear patch beside the paved path.")
      board (Entity "feature" "the little board" #("board")
                    "A little board beside the path, with room for paper.")
      stool (Entity "feature" "the small stool" #("stool")
                    "A small stool with a flat seat.")
      arrow (Entity "feature" "the paper arrow" #("arrow")
                    "A paper arrow with words on one side and a blank other side.")
      boat (Entity "feature" "the paper boat" #("boat")
                   "A small boat folded from paper.")
    }
    :fixtures [bag.id patch board stool arrow boat]
    :open-holders {patch "on" board "on" stool "on"}
    :aliases {erin.id #("erin") mae.id #("mae") lee.id #("lee")
              bag.id #("bag" "cloth bag")}
    :answers {
      "where is erins bag" bag-place
      "where is the paper arrow" arrow-place
      "where is the paper boat" boat-place
      "what did erin choose" choice-state
      "what did lee promise" promise-state
      "what did lee see" trick-state
    }
    :village v))

(setv common #(
  "ask erin to move the bag"
  "where is erins bag"
  "read the arrow with erin"
  "ask lee about the paper"
  "remind lee of the promise"
  "where is the paper arrow"
  "turn the arrow over with mae"
  "where is the paper arrow"
  "plan a return trick with erin"))

(setv stool-route #(
  "choose the sitting trick with erin"
  "where is erins bag"
  "seat the bag with erin"
  "where is erins bag"
  "where is the paper boat"
  "sail the boat to the stool with mae"
  "where is the paper boat"
  "show the sitting trick to lee"
  "finish the sitting trick with erin"))

(setv mae-route #(
  "choose the hidden trick with erin"
  "where is erins bag"
  "pass the bag with erin"
  "where is erins bag"
  "where is the paper boat"
  "sail the boat to the patch with mae"
  "where is the paper boat"
  "show the paper boat to lee"
  "finish the hidden trick with lee"))

(setv walkthroughs {
  "stool-end" (+ common stool-route)
  "mae-end" (+ common mae-route)
})

(setv extra #(
  "ask lee about the cake"
  "ask mae about the promise"
  "ask erin about surprises"
  "ask mae about the boat"
  "talk about the mistake with lee"
  "go to lime fold"
  "go to kite rise"))

(setv optional-walkthroughs {
  "stool-end" (+ common extra stool-route)
  "mae-end" (+ common extra mae-route)
})
