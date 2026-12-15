"An awkward gift finds two possible homes."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      rope (v.fact "hana-kish-jump-rope")
      hana (v.fact "hana-kish")
      pio (v.fact "pio-kish")
      ruth (v.fact "ruth-lang")
      home (v.fact "hazelcross-25-long-paddock")
      street (v.fact "long-paddock")
      clock (v.fact "clock-lane")
      board "kish-gift-board"
      trestle "kish-gift-trestle"
      long-ledge "kish-gift-long-ledge"
      clock-ledge "kish-gift-clock-ledge")

(assert (= (rope.one "owner") hana.id))
(assert (and (= (rope.attribute "base") "cotton")
             (rope.allowed? "shift" hana.id)
             (rope.allowed? "lend" hana.id)))
(assert (and (= (get hana.fields "pronouns") "she")
             (= (get pio.fields "pronouns") "he")
             (= (get ruth.fields "pronouns") "she")
             (< (get ruth.fields "age") (get hana.fields "age"))))
(assert (and (= (get home.fields "access") "family")
             (= (home.one "street") street.id)))
(assert (and (= (street.attribute "access") "open")
             (in clock.id (street.targets "joins"))))

(setv entry-room street.id
      anchor-facts #("hana-kish-jump-rope" "hana-kish" "pio-kish"
                     "ruth-lang" "hazelcross-25-long-paddock"
                     "long-paddock" "clock-lane"))

(defn rope-place [w]
  (at-item w rope.id))

(defn gift-place [w]
  (at-item w board))

(defn ruth-place [w]
  (at-item w ruth.id))

(defn trial-state [w]
  (cond
    (in "free-rope" w.story)
      "Hana tried her rope around the board and has taken it back into her hand. It didn't make a handle for the wide board."
    (in "try-rope" w.story)
      "Hana has laid her rope around the board. Its ends don't meet, and it isn't a handle."
    True
      "Hana hasn't tried her rope around the board."))

(defn ruth-notice [w]
  (if (in "ruth-corrects" w.story)
    "Ruth saw the painted line across the middle. She told Pio that folding the board would break the picture."
    "Ruth hasn't yet told Pio what she noticed about folding the board."))

(defn travel-plan [w]
  (cond
    (in "carry-gift" w.story)
      "Pio has carried the board to the ledge on Clock Lane."
    (in "choose-gift" w.story)
      "Pio plans to carry the board to Clock Lane. He hasn't moved it yet."
    (in "set-board" w.story)
      "Ruth came back to Long Paddock, and she and Hana moved the board to the ledge there."
    (in "return-ruth" w.story)
      "Ruth and Hana have come back to Long Paddock. The board is still on the trestle."
    (in "choose-ruth" w.story)
      "Hana plans to find Ruth and ask her to come back. The board is still on the trestle."
    True
      "Nobody has chosen whether the board will travel or Ruth will come back to it."))

(setv story-type
  (connected-story
    "The Picture Too Wide"
    street.id
    "A painted board tips on a trestle, and Pio catches its edge with both hands. It is a gift for Ruth, but it is too wide for him to carry comfortably as it stands. Hana has her red jump rope in her hand. Ruth looks at the board, then at the road to Clock Lane."
    "Help the three find out what the board needs, then decide who will travel."
    {"gift-end" #("board-at-clock-lane"
                  "The board rests on Clock Lane, where Ruth can look at it.")
     "set-board" #("ruth-at-long-paddock"
                   "The board rests on Long Paddock, where Ruth has come back to see it.")}
    #(
      (Beat "ask-pio" "hear-pio" pio.id
        "Pio steadies the board as you catch the other edge. A painted tree runs almost from top to bottom, with a little red bird on a branch. ‘I made it for Ruth,’ he says. ‘I thought I could carry it to her street, but I can't get a good hold without covering half the picture.’"
        "Pio wants Ruth to have the painted board."
        :pattern "hear the gift plan from ?thing")

      (Beat "ask-hana" "hear-hana" hana.id
        "Hana turns the red cotton rope in her hands. ‘It's mine,’ she says in a low voice. ‘I'll lay it around the board to see if it could make a handle. Please let me do that myself.’ She wants the picture to arrive without a mark, but she isn't sure the small rope can reach around it."
        "Hana offers to try her own rope around the board."
        :after #("ask-pio")
        :pattern "hear the rope idea from ?thing")

      (Beat "ask-ruth" "hear-ruth" ruth.id
        "Ruth stands on tiptoe to see the red bird. ‘I like that bit,’ she says, pointing without touching the paint. She wants to show the picture to her dad on Clock Lane. Then she looks at the broad board and adds, ‘I don't want the bird bent in half just to get it there.’"
        "Ruth wants to show the picture to her dad."
        :after #("ask-hana")
        :pattern "hear the picture wish from ?thing")

      (Beat "try-rope" "test-rope" hana.id
        "At your suggestion Hana lays her rope around the board while Pio holds it steady on the trestle. The gray ends stop well short of each other. She tries a different angle, but the cotton still won't go around. ‘Too small for a handle,’ she says. The red rope rests across the painted tree."
        "Hana's rope does not reach around the board."
        :after #("ask-ruth")
        :reveal #(#(rope.id board))
        :pattern "test the rope with ?thing")

      (Beat "ruth-corrects" "heed-ruth" ruth.id
        "Pio puts a hand near the middle. ‘Perhaps I could fold it just once,’ he says. Ruth shakes her head. ‘The branch goes right across there. Look!’ You follow her finger: the painted line crosses the place he means. Pio takes his hand away. ‘You're right. I was looking at the size, not the picture.’"
        "Ruth showed Pio where a fold would break the picture."
        :after #("try-rope")
        :pattern "follow the pointing of ?thing")

      (Beat "free-rope" "free-rope" hana.id
        "Hana lifts her rope off the board and gathers it in her hand. The painted branch is clear again. ‘I can still use this for skipping,’ she says, with a quick smile. Pio keeps the board steady. He admits that a rope which won't meet at the back can't be the handle he hoped for."
        "Hana took her rope back after the trial."
        :after #("ruth-corrects")
        :reveal #(#(rope.id hana.id))
        :pattern "ask ?thing to free her rope")

      (Beat "ruth-leaves" "send-ruth" ruth.id
        "Ruth wants to tell her dad about the picture before anyone moves it. ‘I'll be on Clock Lane,’ she says. ‘If the board stays here, I can come back and see it with you.’ She waves to Hana and walks toward the joining street. Pio watches her go, then looks again at the wide board."
        "Ruth went to Clock Lane to tell her dad."
        :after #("free-rope")
        :reveal #(#(ruth.id clock.id))
        :pattern "wave goodbye to ?thing")

      (Beat "choose-gift" "choose-gift" pio.id
        "Pio looks along the road to Clock Lane. ‘I can carry it flat against me if you help me get a hold first,’ he says. He wants Ruth to have the picture near her own street. Hana points out a clear ledge there. Pio agrees to take it there; for now the board remains on the trestle."
        "Pio chose to carry the board to Clock Lane."
        :after #("ruth-leaves")
        :group "gift-route"
        :pattern "choose the board journey with ?thing")

      (Beat "carry-gift" "carry-gift" pio.id
        "You help Pio lift the board from the trestle and turn it so he can hold its edges. He carries it along to Clock Lane, taking slow steps with the painted side facing him. At the clear ledge he lowers it carefully. The bird faces out again, and Pio rubs his tired hands."
        "Pio carried the board to the Clock Lane ledge."
        :after #("choose-gift")
        :reveal #(#(pio.id clock.id) #(board clock-ledge))
        :pattern "help ?thing carry the board")

      (Beat "clock-pio" "talk-clock" pio.id
        "On Clock Lane, Pio steps back from the ledge. ‘I thought the rope would give me a quick way to carry it,’ he says. ‘Holding the edges took longer, but I could see where my hands were.’ He points to a little space beside the board, where Ruth can stand to see the whole tree."
        "Pio made room for Ruth beside the board."
        :after #("carry-gift")
        :pattern "discuss the arrival with ?thing")

      (Beat "clock-ruth" "show-ruth" ruth.id
        "Ruth comes to the ledge and follows the painted branch with one finger in the air. ‘The bird got here whole!’ she says. Pio tells her that he carried the board by its edges. She spots a tiny blue line under the bird which she hadn't seen before, and bends closer to look."
        "Ruth saw the board on the Clock Lane ledge."
        :after #("clock-pio")
        :pattern "show the blue line to ?thing")

      (Beat "gift-end" "finish-gift" ruth.id
        "Ruth calls toward her dad, asking him to come and see the blue line as well as the bird. She stays by the ledge, looking at the picture. Pio lets his hands rest at his sides. The board stands on the Clock Lane ledge, its painted face out where Ruth can see it."
        "Ruth remains with the board on Clock Lane."
        :after #("clock-ruth")
        :pattern "leave the picture with ?thing")

      (Beat "choose-ruth" "choose-ruth" hana.id
        "Hana looks at the board on the trestle. ‘We could leave it here and ask Ruth to come back,’ she says. ‘She can bring her dad to see it later, if he wants.’ She offers to find Ruth on Clock Lane. You choose that plan with her; the board hasn't moved from the trestle."
        "Hana chose to ask Ruth to return to the board."
        :after #("ruth-leaves")
        :group "gift-route"
        :pattern "choose the return journey with ?thing")

      (Beat "find-ruth" "find-ruth" hana.id
        "Hana gathers her rope and heads for Clock Lane to find Ruth. ‘Come along,’ she says. ‘Ruth can decide whether she wants to walk back.’ Pio stays beside the board on Long Paddock, with one hand ready near its edge. Hana's boots sound on the paving as she reaches the joining street."
        "Hana went to Clock Lane to find Ruth."
        :after #("choose-ruth")
        :reveal #(#(hana.id clock.id))
        :pattern "accompany ?thing toward ruth")

      (Beat "invite-ruth" "invite-ruth" ruth.id
        "You find Ruth on Clock Lane with Hana. Ruth has told her dad about the painted bird. When you ask if she'd like to return to the picture, she grins. ‘Yes. I want another look at that branch, and I can ask Dad to come later.’ She is ready to walk back with Hana."
        "Ruth agreed to return to the picture."
        :after #("find-ruth")
        :pattern "invite ?thing back to the picture")

      (Beat "return-ruth" "return-ruth" hana.id
        "Hana walks back to Long Paddock with Ruth, keeping her rope in her hand. You follow them to the trestle, where Pio has stayed with the board. Ruth points out the branch again, this time from the other side. ‘It looks longer from here,’ she says. Pio smiles and makes space for her."
        "Hana and Ruth returned to Long Paddock."
        :after #("invite-ruth")
        :reveal #(#(hana.id street.id) #(ruth.id street.id))
        :pattern "walk back beside ?thing")

      (Beat "set-board" "set-board" ruth.id
        "Ruth wants the picture where she can stand back from it. She and Hana lift its edges just enough to turn it from the trestle onto the nearby ledge. Pio steadies the top. The red bird faces the street, and Ruth steps back until she can see the whole tree without lifting her chin."
        "Ruth and Hana moved the board to the Long Paddock ledge."
        :after #("return-ruth")
        :reveal #(#(board long-ledge))
        :pattern "settle the picture with ?thing")

      (Beat "remember-trial" "remember-trial" hana.id
        "Hana laughs softly at the thought of the rope ends stopping short. ‘I knew it was small, but I wanted to see how small next to that board. Now I know.’ She remembers Pio holding the board while she tried it; she doesn't claim the rope ever joined behind the picture."
        "Hana remembers what the rope trial showed."
        :after #("try-rope")
        :pattern "remember the trial with ?thing")
      )
    :rooms [street.id clock.id home.id]
    :closed [home.id]
    :cast {hana.id street.id pio.id street.id ruth.id street.id}
    :props {rope.id hana.id
            board trestle
            trestle street.id
            long-ledge street.id
            clock-ledge clock.id}
    :local {board (Entity "feature" "the painted board" #("board" "picture" "gift")
                         "A broad board painted with a tree and a little red bird.")
            trestle (Entity "feature" "the trestle" #("trestle")
                           "A wooden support on Long Paddock.")
            long-ledge (Entity "feature" "the Long Paddock ledge" #("long ledge")
                              "A clear ledge beside the path on Long Paddock.")
            clock-ledge (Entity "feature" "the Clock Lane ledge" #("clock ledge")
                               "A clear ledge beside the path on Clock Lane.")}
    :fixtures [rope.id board trestle long-ledge clock-ledge]
    :open-holders {board "on" trestle "on" long-ledge "on" clock-ledge "on"}
    :aliases {hana.id #("hana") pio.id #("pio") ruth.id #("ruth")
              rope.id #("rope" "jump rope")}
    :answers {"where is hanas rope" rope-place
              "where is the gift" gift-place
              "where is ruth" ruth-place
              "what happened at the trial" trial-state
              "what did ruth notice" ruth-notice
              "who will travel" travel-plan}
    :village v))

(setv questions #("where is the gift" "where is hanas rope" "where is ruth")
      opening #("hear the gift plan from pio"
                "hear the rope idea from hana"
                "hear the picture wish from ruth")
      common (+ opening questions
                #("test the rope with hana") questions
                #("follow the pointing of ruth"
                  "ask hana to free her rope") questions
                #("wave goodbye to ruth") questions)
      gift-route (+ #("choose the board journey with pio")
                    questions
                    #("help pio carry the board")
                    questions
                    #("go to clock lane"
                      "discuss the arrival with pio"
                      "show the blue line to ruth"
                      "leave the picture with ruth"))
      ruth-route (+ #("choose the return journey with hana")
                    questions
                    #("accompany hana toward ruth")
                    questions
                    #("go to clock lane"
                      "invite ruth back to the picture")
                    questions
                    #("walk back beside hana")
                    questions
                    #("go to long paddock")
                    questions
                    #("settle the picture with ruth")))

(setv walkthroughs
  {"gift-end" (+ common gift-route)
   "set-board" (+ common ruth-route)})

(setv optional-walkthroughs
  {"gift-end" (+ opening questions
                 #("test the rope with hana"
                   "remember the trial with hana")
                 questions
                 #("follow the pointing of ruth"
                   "ask hana to free her rope")
                 questions
                 #("wave goodbye to ruth")
                 questions gift-route)})
