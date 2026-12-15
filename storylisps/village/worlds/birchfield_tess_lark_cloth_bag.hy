"Glint and the Paper Loaf."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      bag (v.fact "tess-lark-cloth-bag")
      tess (v.fact "tess-lark")
      noel (v.fact "noel-kim")
      home (v.fact "birchfield-29-birch-walk")
      street (v.fact "birch-walk")
      road (v.fact "kite-rise")
      glint "lark-loaf-glint"
      mat "lark-loaf-mat"
      patch "lark-loaf-patch"
      board "lark-loaf-board"
      tray "lark-loaf-tray"
      paper "lark-loaf-paper")

(assert (and (= (bag.one "owner") tess.id)
             (= (bag.attribute "base") "cloth")))
(assert (bag.allowed? "shift" tess.id))
(assert (and (= (get tess.fields "pronouns") "she")
             (= (get noel.fields "pronouns") "he")))
(assert (and (= (get home.fields "access") "family")
             (= (street.attribute "access") "open")))
(assert (and (in street.id (road.targets "joins"))
             (in "birchfield-glint" (tess.targets "pets"))))

(setv entry-room street.id
      anchor-facts #("tess-lark-cloth-bag" "tess-lark" "noel-kim"
                     "birchfield-29-birch-walk" "birch-walk" "kite-rise"))

(defn bag-place [w]
  (at-item w bag.id))

(defn paper-place [w]
  (at-item w paper))

(defn glint-place [w]
  (at-item w glint))

(defn tray-place [w]
  (at-item w tray))

(defn glint-choice [w]
  (cond
    (in "glint-chooses" w.story)
      (+ "Glint went beside the bag when the paper was on the board. "
         (glint-place w))
    (in "bag-on-mat" w.story)
      "The bag is on the mat and the paper is on the board. Glint hasn't made that choice yet."
    (in "unfold-joke" w.story)
      "Glint hasn't chosen between the bag and the paper yet."
    True "Glint hasn't been offered the paper yet."))

(defn noel-call [w]
  (if (in "call-glint" w.story)
    "Noel called Glint toward the supposed loaf. Glint stayed where Glint was; the call did not bring Glint to him."
    "Noel hasn't called Glint toward the supposed loaf yet."))

(defn next-try [w]
  (cond
    (in "bag-finish" w.story)
      "The bag is on the tray and the paper is on the mat. Glint went to the patch beside the tray."
    (in "paper-finish" w.story)
      "Tess has the bag and the paper is on the tray. Glint went off the mat toward Tess."
    (in "follow-held-bag" w.story)
      "Glint has gone off the mat toward Tess. The next try hasn't ended yet."
    (in "hold-bag" w.story)
      "Tess has lifted the bag. Glint hasn't yet gone off the mat after it."
    (in "slide-paper" w.story)
      "The paper is on the tray. Tess hasn't lifted the bag yet."
    (in "follow-tray" w.story)
      "Glint has gone to the patch beside the tray. The paper is still on the board."
    (in "move-bag" w.story)
      "Tess has put the bag on the tray. Glint hasn't yet followed it."
    (in "choose-paper" w.story)
      "The paper plan is chosen, but the paper hasn't been moved to the tray."
    (in "choose-bag" w.story)
      "The bag plan is chosen, but the bag hasn't been moved to the tray."
    (in "compare" w.story)
      "Tess has offered two ways to prepare the next try. Neither has been chosen."
    True "The next try hasn't been planned yet."))

(setv story-type
 (connected-story
  "Glint and the Paper Loaf"
  street.id
  "On Birch Walk, Noel points at Tess's cloth bag. ‘There's a loaf in there,’ he says. Tess lifts an eyebrow. The bag gives a crisp rustle, and Glint comes close enough to hear it. Noel is trying not to smile. A blue mat and a little board lie on the pavement; Noel holds a shallow tray."
  "Find out what Glint chooses, then help Tess and Noel prepare another try."
  {"bag-finish" #("bag-on-tray" "The bag stays on the tray while Glint stands beside it.")
   "paper-finish" #("paper-on-tray" "The paper stays on the tray while Tess holds her bag.")}
  #(
   (Beat "call-glint" "call-glint" noel.id
    "Noel bends and calls, ‘Glint, come and see the loaf!’ He expects Glint to come straight to him. Glint stays where Glint is, looking toward Tess and the rustling bag instead. Noel's smile slips. ‘Well, that didn't work,’ he says. Tess pats the bag and gives you a quick look. ‘Perhaps we'd better see this loaf first.’"
    "Noel called; Glint did not come to him."
    :pattern "call glint with ?thing")

   (Beat "unfold-joke" "unfold-joke" tess.id
    "Tess opens her bag and takes out a folded strip of brown paper. A loaf has been drawn on it, with a thick black crust and a very small price. She unfolds the strip on the board. ‘Noel, that's a fine breakfast for a tiny animal,’ she says. Noel laughs. ‘I wanted you to think I'd brought bread.’ The bag stays in Tess's hand."
    "Tess put Noel's paper loaf on the board."
    :after #("call-glint") :reveal #(#(paper board))
    :pattern "unfold the joke with ?thing")

   (Beat "bag-on-mat" "bag-on-mat" tess.id
    "Tess sets her brown cloth bag on the blue mat, a little way from the board. Its gray trim catches the light. ‘Glint will want Noel's paper, I think,’ she says. She leaves the bag there so she can watch without holding it. Noel crouches by the board, ready to point out his drawing, but he doesn't touch the paper."
    "Tess set her bag on the mat."
    :after #("unfold-joke") :reveal #(#(bag.id mat))
    :pattern "set the bag with ?thing")

   (Beat "glint-chooses" "glint-chooses" glint
    "Noel points at the paper loaf. Glint goes past the board and settles on the mat beside Tess's bag instead. Tess watches in surprise; she had expected Glint to go to the paper. Noel lowers his hand. ‘Not my best drawing, then.’ Tess laughs, but leaves both things where they are. They can see which place Glint chose this time."
    "Glint chose the place beside the bag."
    :after #("bag-on-mat") :reveal #(#(glint mat))
    :pattern "watch ?thing choose")

   (Beat "set-tray" "set-tray" noel.id
    "Noel offers you the shallow tray he has been holding. You carry it a short way and set it on the dry patch beside the mat. It makes a small clack against the pavement. ‘There,’ he says. ‘We can give one thing a different place without covering the other.’ Tess watches Glint beside the bag and doesn't move either the bag or the paper."
    "The visitor set Noel's tray on the dry patch."
    :after #("glint-chooses") :reveal #(#(tray patch))
    :pattern "set the tray with ?thing")

   (Beat "compare" "compare" tess.id
    "Tess points first to the tray, then to the paper. ‘We could move my bag to the tray and leave the drawing here. Or you could slide the drawing to the tray, and I could hold my bag.’ Noel likes the first idea: he wants to see whether Glint follows the bag. Tess wants to give Glint room to choose either way."
    "Tess offered a bag plan and a paper plan."
    :after #("set-tray") :pattern "weigh the next try with ?thing")

   (Beat "choose-bag" "choose-bag" noel.id
    "You point to the bag, then to the tray. Noel nods. ‘Let's move the bag and keep my loaf here.’ Tess agrees to move her own bag when you are ready. For now it remains on the mat, with Glint beside it. The paper remains on the board. Choosing the plan has not changed where any of them are."
    "The visitor chose to move the bag."
    :after #("compare") :group "next-try"
    :pattern "choose the bag plan with ?thing")

   (Beat "move-bag" "move-bag" tess.id
    "Tess lifts her bag by its handles and sets it on the shallow tray. The tray gives a little clack. Glint remains on the mat for the moment, and Noel keeps his hands away from the paper. Tess steps back beside you. ‘Now we wait,’ she says, watching Glint rather than calling. The paper loaf is still on its board."
    "Tess moved her bag from the mat to the tray."
    :after #("choose-bag") :reveal #(#(bag.id tray))
    :pattern "move the bag with ?thing")

   (Beat "follow-tray" "follow-tray" glint
    "Glint leaves the mat and goes to the dry patch beside the tray. The bag is close by; the paper is still over on the board. Noel grins, then catches himself. ‘That was the bag this time. I won't say what Glint will do tomorrow.’ Tess bends to see that the bag sits flat, but leaves it on the tray."
    "Glint went to the patch beside the bag on the tray."
    :after #("move-bag") :reveal #(#(glint patch))
    :pattern "watch ?thing follow the bag")

   (Beat "free-board" "free-board" noel.id
    "Noel asks you to slide his paper loaf off the board. You move it onto the blue mat, leaving the board clear. The paper makes a soft scrape. ‘I can draw a bigger loaf next time,’ he says. Tess looks from the paper to Glint beside the tray. Neither she nor Noel moves the bag while you clear the board."
    "The visitor slid the paper from the board to the mat."
    :after #("follow-tray") :reveal #(#(paper mat))
    :pattern "clear the board with ?thing")

   (Beat "bag-finish" "bag-finish" tess.id
    "Tess leaves her bag on the tray for another moment. Glint is beside it, and Noel's paper loaf lies on the mat. Noel holds his hands out as if measuring an enormous loaf. ‘This big next time.’ Tess smiles. ‘You can draw it. I'll bring the bag, and we'll see what Glint wants to do.’"
    "The bag remains on the tray for the next try."
    :after #("free-board") :pattern "finish the bag try with ?thing")

   (Beat "choose-paper" "choose-paper" tess.id
    "You point to the paper and then to the tray. Tess nods. ‘Move Noel's loaf there, and I'll hold my bag.’ Noel agrees, although he glances at his drawing as if it might blow away. The paper is still on the board and the bag is still on the mat. Glint remains beside the bag while the three of you make the plan."
    "The visitor chose to move the paper."
    :after #("compare") :group "next-try"
    :pattern "choose the paper plan with ?thing")

   (Beat "slide-paper" "slide-paper" noel.id
    "Noel steadies the tray while you slide his paper loaf from the board onto it. The strip opens a little wider, showing the tiny price at the edge. ‘A good price,’ he says. Tess doesn't lift her bag yet. Glint stays on the mat beside it, with the tray and its paper loaf a little way off on the dry patch."
    "The visitor moved the paper from the board to the tray."
    :after #("choose-paper") :reveal #(#(paper tray))
    :pattern "slide the loaf with ?thing")

   (Beat "hold-bag" "hold-bag" tess.id
    "Tess lifts her bag off the mat and holds it by its firm handles. The mat snaps flat where it rested. ‘I'll stand here,’ she says, taking a step back onto the pavement. Glint stays on the mat for the moment. Noel lets go of the tray and watches without pointing at the paper. The drawing remains open on the tray."
    "Tess lifted her bag and holds it."
    :after #("slide-paper") :reveal #(#(bag.id tess.id))
    :pattern "lift the bag with ?thing")

   (Beat "follow-held-bag" "follow-held-bag" glint
    "Glint leaves the mat and goes onto the pavement toward Tess and the bag she holds. Noel looks at the paper on the tray. ‘The loaf lost again,’ he says quietly. Tess doesn't call Glint closer. She keeps her bag in her hand and waits; the open drawing remains on the tray, where you can still see its black crust."
    "Glint went off the mat toward Tess and the bag."
    :after #("hold-bag") :reveal #(#(glint street.id))
    :pattern "watch ?thing follow tess")

   (Beat "paper-finish" "paper-finish" noel.id
    "Noel leaves his paper loaf on the tray. Tess holds her bag, and Glint is off the mat near her. ‘All right,’ Noel says, ‘next time I'll bring a real loaf for us and keep my drawing for Glint to choose or leave.’ Tess laughs. ‘A real loaf is a better joke if we get to eat it.’"
    "The paper remains on the tray for the next try."
    :after #("follow-held-bag") :pattern "finish the paper try with ?thing")

   (Beat "joke-detail" "joke-detail" noel.id
    "Noel points out the thick black line he drew for the crust. ‘I folded it small enough for Tess's bag. I thought she'd feel the paper and believe me for a moment.’ Tess says she did wonder about the rustle. Noel's pleased smile returns. ‘Then it was nearly a proper loaf, anyway, until she opened the bag.’"
    "Noel explained his paper loaf."
    :after #("unfold-joke") :pattern "ask ?thing about the drawing")

   (Beat "bag-detail" "bag-detail" tess.id
    "Tess describes her bag: brown cloth, gray trim, small enough to hold in one hand. She uses it for the shop and keeps it on a hook at home. ‘It's mine,’ she says. ‘If you'd like to borrow it, ask me first.’ She rubs a finger and thumb together as if feeling the cloth, then looks toward Noel's drawing."
    "Tess described her own shopping bag."
    :after #("unfold-joke") :pattern "ask ?thing about her bag")

   (Beat "call-detail" "call-detail" noel.id
    "‘I thought the word loaf would bring Glint over,’ Noel says. ‘I called, and Glint stayed where Glint was. I was so pleased with my joke that I didn't notice the bag had caught Glint's attention.’ He gives Tess a small bow. ‘You may tell me my drawing needs work.’ Tess says the price is the best part."
    "Noel described his earlier call and mistake."
    :after #("call-glint") :pattern "ask ?thing about his call")

   (Beat "choice-detail" "choice-detail" tess.id
    "‘I was wrong too,’ Tess says. ‘When I set the bag down, I thought Glint would go to the paper. Instead Glint went beside my bag.’ She looks pleased rather than put out. ‘That was worth waiting to see.’ Noel says he would still like someone to appreciate the loaf. Tess appreciates its very small price."
    "Tess described what she saw when Glint chose."
    :after #("glint-chooses") :pattern "ask ?thing about that choice")

   (Beat "plan-detail" "plan-detail" noel.id
    "Noel makes two small shapes in the air with his hands. ‘When Tess offered the plans, I wanted to move the bag. She also thought of moving my paper and holding the bag herself.’ He smiles at Tess. ‘The plan wasn't the move, though. We still had to do the work and give Glint time to choose.’"
    "Noel recalled the two plans."
    :after #("compare") :pattern "ask ?thing about the plans")
  )
  :rooms [street.id road.id home.id]
  :closed [home.id]
  :cast {tess.id street.id noel.id street.id glint street.id}
  :props {bag.id tess.id mat street.id patch street.id board mat tray noel.id paper bag.id}
  :local {
   glint (Entity "person" "Glint" #("glint") "Glint is Tess's pet.")
   mat (Entity "feature" "the blue mat" #("mat" "blue mat")
        "A blue mat lies on the pavement.")
   patch (Entity "feature" "the dry patch" #("patch" "dry patch")
          "A dry patch of pavement lies beside the mat.")
   board (Entity "feature" "the little board" #("board" "little board")
          "A little board rests on the mat.")
   tray (Entity "feature" "the shallow tray" #("tray" "shallow tray")
         "A shallow tray, big enough for Tess's small bag.")
   paper (Entity "feature" "the paper loaf" #("paper" "paper loaf" "drawing")
          "A strip of brown paper with a loaf drawn on it.")}
  :fixtures [bag.id mat patch board tray paper]
  :open-holders {mat "on" patch "on" board "on" tray "on"}
  :aliases {tess.id #("tess") noel.id #("noel") bag.id #("bag" "cloth bag")}
  :answers {"where is tess bag" bag-place
            "where is the paper" paper-place
            "where is glint" glint-place
            "where is the tray" tray-place
            "what did glint choose" glint-choice
            "what happened to noels call" noel-call
            "what is the next try" next-try}
  :village v))

(setv question "where is tess bag"
      common #("call glint with noel"
               "where is tess bag"
               "unfold the joke with tess"
               "where is tess bag"
               "set the bag with tess"
               "where is tess bag"
               "watch glint choose"
               "where is tess bag"
               "set the tray with noel"
               "where is tess bag"
               "weigh the next try with tess"
               "where is tess bag")
      bag-route #("choose the bag plan with noel"
                  "where is tess bag"
                  "move the bag with tess"
                  "where is tess bag"
                  "watch glint follow the bag"
                  "where is tess bag"
                  "clear the board with noel"
                  "where is tess bag")
      paper-route #("choose the paper plan with tess"
                    "where is tess bag"
                    "slide the loaf with noel"
                    "where is tess bag"
                    "lift the bag with tess"
                    "where is tess bag"
                    "watch glint follow tess"
                    "where is tess bag")
      talk #("ask noel about the drawing"
             "ask tess about her bag"
             "ask noel about his call"
             "ask tess about that choice"
             "ask noel about the plans"))

(setv walkthroughs
 {"bag-finish" (+ common bag-route #("finish the bag try with tess"))
  "paper-finish" (+ common paper-route #("finish the paper try with noel"))})

(setv optional-walkthroughs
 {"bag-finish" (+ common bag-route talk
                  #("go to kite rise" "go to birch walk"
                    "where is the paper" "where is glint"
                    "finish the bag try with tess"))
  "paper-finish" (+ common paper-route talk
                    #("go to kite rise" "go to birch walk"
                      "where is the tray" "what is the next try"
                      "finish the paper try with noel"))})
