"A borrowed straightedge and a strip of cloth on Leat Road."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      home (v.fact "kingfisher-31-leat-road")
      road (v.fact "leat-road")
      sue (v.fact "sue-hale")
      beni (v.fact "beni-saab"))

(assert (= (get home.fields "access") "family"))
(assert (= (road.attribute "access") "open"))
(assert (= (get sue.fields "pronouns") "she"))
(assert (= (get beni.fields "pronouns") "he"))
(assert (in sue.id (beni.targets "neighbor")))

(setv entry-room road.id
      anchor-facts #("kingfisher-31-leat-road" "leat-road" "sue-hale" "beni-saab")
      cloth "leat-cloth-strip"
      straightedge "leat-cloth-straightedge"
      tray "leat-cloth-tray"
      trestle "leat-cloth-trestle"
      scrap "leat-cloth-test-scrap"
      paper "leat-cloth-paper-gauge")

(defn straightedge-place [w]
  (at-item w straightedge))

(defn cloth-place [w]
  (at-item w cloth))

(defn paper-place [w]
  (at-item w paper))

(defn loan-state [w]
  (cond
    (in "give-back" w.story)
      "Beni agreed to wait for one line. Sue made it and returned the straightedge to him."
    (in "hand-back" w.story)
      "Sue returned the straightedge to Beni before making the line."
    (in "agree-time" w.story)
      "Beni agreed that Sue could keep the straightedge until she made one line."
    (in "extend-choice" w.story)
      "You suggested asking Beni for more time. He has not agreed yet."
    (in "return-choice" w.story)
      "You chose to return the straightedge now. Sue has not handed it back yet."
    True
      "Sue borrowed Beni's straightedge. He wants it back now for his own work."))

(defn line-state [w]
  (cond
    (in "line-paper" w.story)
      "Sue has made the line using the folded paper as a guide."
    (in "line-ruler" w.story)
      "Sue has made the line using Beni's straightedge."
    (in "fold-paper" w.story)
      "The paper is folded as a guide, but Sue has not made the line yet."
    True
      "The cloth still needs its line."))

(defn test-state [w]
  (if (in "test" w.story)
    "Sue cut a test scrap by eye. When she compared its ends, they did not meet."
    "Sue has not yet cut a test scrap."))

(defn plan-state [w]
  (cond
    (in "return-choice" w.story)
      "You chose to return the straightedge and find another guide."
    (in "extend-choice" w.story)
      "You chose to ask Beni for enough time to make one line."
    (in "compare" w.story)
      "The test showed that cutting by eye would not give Sue the line she wants. The choice is still open."
    True
      "There is no agreed plan for the unfinished line yet."))

(setv story-type
  (connected-story
    "Sue and the Borrowed Straightedge"
    road.id
    "A strip of pale cloth slips off a trestle beside the front path of 31 Leat Road. Sue reaches for it, but her other hand holds a wooden straightedge. Beni, her neighbor, has come for the straightedge he lent her. He needs it for his boat work, and Sue has not finished marking the cloth."
    "Catch the cloth, test an idea, and help Sue and Beni settle what to do with the borrowed straightedge."
    {"return-end" #("paper-guide" "Beni has his straightedge. The paper guide rests on the trestle, and Sue's marked cloth is on the tray.")
     "extend-end" #("one-more-line" "Beni has his straightedge. Sue's marked cloth is on the trestle, ready for her next task.")}
    #(
      (Beat "catch" "catch-strip" sue.id
        "You catch the sliding cloth before it reaches the curb. Sue sets a shallow tray on the paving, and you spread the cloth inside it. ‘Thank you,’ she says. ‘I thought that end was staying put.’ Beni keeps his hands in his pockets while she lays the straightedge across her arm. A corner of the cloth still lifts in the air."
        "You caught the cloth and placed it on the tray."
        :reveal #(#(cloth tray))
        :pattern "catch the strip with ?thing")

      (Beat "eye" "suggest-eye" beni.id
        "You suggest that Sue could cut the line by eye and give the straightedge back at once. Beni shakes his head. ‘I know what happens when I guess a long line. The ends can look right until they meet.’ Sue smiles at him. ‘Mine might meet,’ she says. She picks up a small spare piece to try before cutting her cloth."
        "Beni didn't agree with cutting the long line by eye."
        :after #("catch")
        :pattern "suggest cutting by eye to ?thing")

      (Beat "test" "try-scrap" sue.id
        "Sue cuts a narrow test scrap by eye and lays it on the tray beside the cloth. ‘There,’ she says, pleased with the first edge. She bends the scrap so its ends meet. One end sticks out beyond the other. Her smile disappears; she frowns, turns the scrap around and tries again, but the ends still do not match."
        "Sue's test scrap has uneven ends."
        :after #("eye")
        :reveal #(#(scrap tray))
        :pattern "try a scrap with ?thing")

      (Beat "compare" "compare-ends" beni.id
        "Beni points to the two ends without moving them. ‘You were watching this edge,’ he says, ‘and the other one went away from it.’ Sue runs a finger along the difference. ‘I did that myself, didn't I?’ She wants a straight guide before she marks the good cloth. Beni still wants his tool, but he listens when you ask about other ways."
        "The test made Sue want a guide for the cloth."
        :after #("test")
        :pattern "compare the ends with ?thing")

      (Beat "return-choice" "choose-return" sue.id
        "You suggest returning the straightedge now and making a guide from folded paper. Sue looks at the cloth, then nods. ‘The paper won't be as stiff, but I can hold it down.’ Beni says he can take his tool and leave her the clear tray. Sue still has the straightedge in her hand; she has not returned it yet."
        "You chose to return the straightedge and use paper."
        :after #("compare")
        :group "guide-choice"
        :pattern "choose the paper guide with ?thing")

      (Beat "hand-back" "return-edge" sue.id
        "Sue passes the wooden straightedge to Beni. He takes it by the middle and holds it against his coat. ‘I can use this for the boat now,’ he says. Sue rubs her hands together and looks at the tray. ‘All right. Let's see what paper can do.’ The cloth and the uneven test scrap remain where she left them."
        "Sue returned the straightedge to Beni."
        :after #("return-choice")
        :reveal #(#(straightedge beni.id))
        :pattern "return the straightedge with ?thing")

      (Beat "fold-paper" "fold-guide" sue.id
        "Sue brings a clean sheet of paper to the tray. You hold one end while she folds it into a long strip, pressing the crease with her thumb. She opens it once, then folds it again along the same line. ‘That edge is easier to see,’ she says. The folded paper lies beside the cloth, not yet in use."
        "You and Sue folded a paper guide."
        :after #("hand-back")
        :reveal #(#(paper tray))
        :pattern "fold the paper with ?thing")

      (Beat "line-paper" "mark-paper" sue.id
        "You hold the paper guide against the cloth while Sue draws along its folded edge. The paper shifts under her pencil, and she stops. You press the far end as well; she starts again from the place where the line ended. When she lifts the pencil, the line runs along the cloth. She has not cut the good cloth."
        "Sue marked the cloth using the folded paper."
        :after #("fold-paper")
        :pattern "mark the cloth using paper with ?thing")

      (Beat "lay-paper" "rest-guide" sue.id
        "Sue lifts the paper guide and sets it on the trestle, away from the pencil line. It has a little dark mark where her pencil ran off the edge. ‘I'll keep that fold until I've cut the cloth,’ she says. You leave the marked cloth flat on the tray. Beni can see the paper from where he stands with his straightedge."
        "Sue placed the paper guide on the trestle."
        :after #("line-paper")
        :reveal #(#(paper trestle))
        :pattern "rest the paper guide with ?thing")

      (Beat "return-end" "finish-paper" sue.id
        "Sue bends close to the tray and follows the line with her finger, stopping before she touches the pencil. ‘That will do for the next cut,’ she says. Beni lifts his straightedge in a small greeting. ‘I didn't think of folding the paper twice.’ Sue laughs. ‘Neither did I, until I had to give your tool back.’"
        "Sue has a paper guide and a line for her next cut."
        :after #("lay-paper")
        :pattern "finish the paper plan with ?thing")

      (Beat "extend-choice" "choose-extension" beni.id
        "You ask whether Sue might keep the straightedge just long enough to make one line. Beni looks toward his own work, then at the tray. ‘That depends how long one line takes,’ he says. Sue holds the straightedge still and waits for his answer. Asking for more time has not given her permission to keep it longer."
        "You chose to ask Beni for more time."
        :after #("compare")
        :group "guide-choice"
        :pattern "request a little more time from ?thing")

      (Beat "agree-time" "settle-time" beni.id
        "Beni crouches beside the tray. ‘One line, then I take it,’ he says. Sue agrees and shows him where the line must go. He sees that she has the pencil and cloth ready; there is no need to go inside for anything. ‘I can wait for that,’ he says. Sue keeps the straightedge, and you take hold of the far edge of the cloth."
        "Beni agreed to lend the straightedge until one line is made."
        :after #("extend-choice")
        :pattern "settle the time with ?thing")

      (Beat "line-ruler" "mark-edge" sue.id
        "You hold the cloth flat while Sue places Beni's straightedge across it. Her pencil makes a soft sound against the cloth. She draws to the end of the wood, checks the line, and lifts the pencil. ‘One line,’ she says to Beni. The straightedge is still in her hand. The good cloth is marked, but she has not cut it."
        "Sue marked the cloth with Beni's straightedge."
        :after #("agree-time")
        :pattern "mark the cloth using the straightedge with ?thing")

      (Beat "give-back" "give-edge" sue.id
        "Sue lifts the straightedge clear of the pencil line and hands it to Beni. He grips it by the middle and looks along its edge. ‘Just in time for my work,’ he says. Sue tells him the line is done, as they agreed. The cloth stays flat on the tray while Beni holds his tool against his coat."
        "Sue returned the straightedge after making one line."
        :after #("line-ruler")
        :reveal #(#(straightedge beni.id))
        :pattern "give the straightedge back with ?thing")

      (Beat "hang-cloth" "lift-cloth" sue.id
        "Sue asks you to lift one end of the marked cloth while she takes the other. Together you lay it across the trestle, pencil line facing up. The cloth hangs a little over each side, but the line stays clear. ‘Now I can get at the tray again,’ Sue says. The small uneven scrap remains on the tray."
        "You and Sue moved the marked cloth to the trestle."
        :after #("give-back")
        :reveal #(#(cloth trestle))
        :pattern "lift the cloth onto the trestle with ?thing")

      (Beat "extend-end" "finish-extension" beni.id
        "Beni looks at the line from the end of the trestle. ‘That was one line,’ he says, and Sue gives him a quick smile. He holds his straightedge while she smooths a corner of the cloth. ‘I can cut it after you've gone,’ she says. Beni turns toward the road, ready to take his tool to his boat work."
        "Sue has her line, and Beni has his straightedge."
        :after #("hang-cloth")
        :pattern "finish the short loan with ?thing")

      (Beat "purpose" "ask-purpose" sue.id
        "‘I'm making a little cover for a basket,’ Sue says. ‘I want the sides to meet without one end hanging down.’ She spreads her fingers to show the width she has in mind. ‘It doesn't have to be special. It does have to fit the basket.’ She smiles at the thought of a cover with one long, loose corner."
        "Sue described the basket cover she wants."
        :after #("catch")
        :pattern "ask ?thing about the basket cover")

      (Beat "boat" "ask-boat" beni.id
        "‘I need a straight line for a piece of wood at the boat,’ Beni says. He holds out his hands as if the piece were between them. ‘I don't want to cut that by eye either. Wood is less easy to fold back if I get it wrong.’ He grins at Sue. ‘I should know. I've tried.’"
        "Beni described the line he needs for his boat work."
        :after #("catch")
        :pattern "ask ?thing about the boat work")

      (Beat "gust" "recall-slip" sue.id
        "Sue glances toward the curb. ‘I saw the cloth start to slide, and I reached with the wrong hand,’ she says. ‘That was the hand with Beni's straightedge in it.’ She laughs softly. ‘You were quicker than I was.’ The paving makes a pale edge against the road, just where the cloth was heading."
        "Sue recalled how the cloth started to slide."
        :after #("catch")
        :pattern "ask ?thing about the slipping cloth")

      (Beat "scrap-talk" "discuss-scrap" beni.id
        "Beni says he noticed the difference when Sue brought the test scrap's ends together, not while she was cutting it. ‘From one side it looked quite straight to me too,’ he admits. ‘The ends told us more.’ Sue says she is glad she tried the small piece first. The test gave them something to compare without cutting the good cloth."
        "Beni recalled what the scrap test showed."
        :after #("test")
        :pattern "discuss the test scrap with ?thing")

      (Beat "paper-talk" "discuss-fold" sue.id
        "‘A folded edge gives the pencil something to follow,’ Sue says. ‘But paper moves much more easily than Beni's wood.’ She remembers your hands holding both ends while she worked. ‘That second hand made a difference. Next time I'll ask for it before I start drawing.’ She taps her thumb against her finger, as if pressing the fold again."
        "Sue described the folded paper as a guide."
        :after #("line-paper")
        :pattern "discuss the folded edge with ?thing")

      (Beat "edge-talk" "discuss-edge" beni.id
        "Beni remembers Sue setting the straightedge across the cloth. ‘She had the pencil ready, so I could see what one line meant,’ he says. ‘If she'd needed more time after that, I would have wanted her to ask again.’ He glances at the uneven scrap. ‘I was glad we tried that first, even if it made us stop and think.’"
        "Beni described the agreed limit of the loan."
        :after #("line-ruler")
        :pattern "discuss the short loan with ?thing")
    )
    :rooms [road.id home.id]
    :closed [home.id]
    :cast {sue.id road.id beni.id road.id}
    :props {cloth trestle
            straightedge sue.id
            tray road.id
            trestle road.id
            scrap None
            paper None}
    :local {cloth (Entity "feature" "the cloth strip" #("cloth" "strip")
                    "A pale strip of cloth for Sue's basket cover.")
            straightedge (Entity "feature" "the wooden straightedge" #("straightedge" "wooden guide")
                           "A long wooden guide that Beni lent to Sue.")
            tray (Entity "feature" "the shallow tray" #("tray")
                   "A shallow tray with a flat bottom.")
            trestle (Entity "feature" "the small trestle" #("trestle")
                      "A small trestle beside the front path.")
            scrap (Entity "feature" "the test scrap" #("scrap")
                   "A narrow spare piece with uneven ends.")
            paper (Entity "feature" "the paper guide" #("paper" "folded paper")
                   "A sheet of paper folded into a long guide.")}
    :fixtures [cloth straightedge tray trestle scrap paper]
    :open-holders {tray "on" trestle "on"}
    :aliases {sue.id #("sue") beni.id #("beni")}
    :answers {"where is the straightedge" straightedge-place
              "where is the cloth" cloth-place
              "where is the paper guide" paper-place
              "what is the loan agreement" loan-state
              "has sue marked the cloth" line-state
              "what happened to the test scrap" test-state
              "what is the plan" plan-state}
    :village v))

(setv common
  #("catch the strip with sue"
    "suggest cutting by eye to beni"
    "try a scrap with sue"
    "compare the ends with beni"))

(setv walkthroughs
  {"return-end"
    (+ common
      #("choose the paper guide with sue"
        "return the straightedge with sue"
        "fold the paper with sue"
        "mark the cloth using paper with sue"
        "rest the paper guide with sue"
        "finish the paper plan with sue"))
   "extend-end"
    (+ common
      #("request a little more time from beni"
        "settle the time with beni"
        "mark the cloth using the straightedge with sue"
        "give the straightedge back with sue"
        "lift the cloth onto the trestle with sue"
        "finish the short loan with beni"))})

(setv optional-walkthroughs
  {"return-end"
    (+ common
      #("ask sue about the basket cover"
        "ask beni about the boat work"
        "ask sue about the slipping cloth"
        "discuss the test scrap with beni"
        "choose the paper guide with sue"
        "return the straightedge with sue"
        "fold the paper with sue"
        "mark the cloth using paper with sue"
        "rest the paper guide with sue"
        "discuss the folded edge with sue"
        "finish the paper plan with sue"))
   "extend-end"
    (+ common
      #("ask sue about the basket cover"
        "ask beni about the boat work"
        "ask sue about the slipping cloth"
        "discuss the test scrap with beni"
        "request a little more time from beni"
        "settle the time with beni"
        "mark the cloth using the straightedge with sue"
        "give the straightedge back with sue"
        "lift the cloth onto the trestle with sue"
        "discuss the short loan with beni"
        "finish the short loan with beni"))})
