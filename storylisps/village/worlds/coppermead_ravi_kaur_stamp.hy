"An oval weight and a torn paper sleeve."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      stamp (v.fact "ravi-kaur-stamp")
      ravi (v.fact "ravi-kaur")
      mira (v.fact "mira-kaur")
      selma (v.fact "selma-kaur")
      home (v.fact "coppermead-21-copper-way")
      street (v.fact "copper-way")
      road (v.fact "bell-green")
      board "sleeve-scene-board"
      sleeve "sleeve-scene-sleeve"
      strip "sleeve-scene-strip"
      tape "sleeve-scene-tape"
      tray "sleeve-scene-tray"
      cloth "sleeve-scene-cloth"
      sample "sleeve-scene-sample"
      drawing "sleeve-scene-drawing"
      note "sleeve-scene-note")

(assert (and (= (stamp.one "owner") ravi.id)
             (stamp.allowed? "shift" ravi.id)
             (= (stamp.attribute "base") "wood")))
(assert (= #((get ravi.fields "pronouns") (get mira.fields "pronouns")
             (get selma.fields "pronouns"))
           #("he" "she" "she")))
(assert (in ravi.id (selma.targets "child")))
(assert (and (= (home.one "street") street.id)
             (= (get home.fields "access") "family")))
(assert (and (= (street.attribute "access") "open")
             (in road.id (street.targets "joins"))))

(setv entry-room street.id
      anchor-facts #("ravi-kaur-stamp" "ravi-kaur" "mira-kaur"
                     "selma-kaur" "coppermead-21-copper-way"
                     "copper-way" "bell-green"))

(defn stamp-place [w] (at-item w stamp.id))
(defn sleeve-place [w] (at-item w sleeve))
(defn strip-place [w] (at-item w strip))
(defn tape-place [w] (at-item w tape))
(defn drawing-place [w] (at-item w drawing))

(defn promise-state [w]
  (if (in "remember" w.story)
    "Ravi promised to ask Mira before using his stamp to hold her paper. He decides where his stamp goes; he has not lent it."
    "You have not heard the promise yet."))

(defn sleeve-state [w]
  (cond
    (in "weigh-repair" w.story)
      "The strip and tape are on the sleeve. Ravi's stamp rests on the taped corner, leaving the torn line visible."
    (in "align-strip" w.story)
      "The strip is on the sleeve, against its torn edge. The stamp has not been set on it."
    (in "tape-sleeve" w.story)
      "Tape is on the sleeve, ready for the strip; the strip is still separate."
    (in "separate-strip" w.story)
      "The sleeve is on the board and the torn strip is separate on the tray."
    (in "catch-sleeve" w.story)
      "The sleeve was torn at the board's corner. The sleeve and its narrow strip are separate on the board."
    True "The paper sleeve has not torn."))

(defn choice-state [w]
  (cond
    (in "choose-repair" w.story)
      "The choice is to mend the sleeve now. The separate actions afterward do the work."
    (in "choose-evidence" w.story)
      "The choice is to keep the torn edges separate so their shapes can be seen."
    (in "agree" w.story)
      "Mira has agreed to either plan. You have not chosen one."
    True "The two plans have not yet been agreed."))

(defn fall-state [w]
  (if (in "catch-sleeve" w.story)
    "The wind lifted the sleeve. You caught it against the board's corner, and a narrow strip was torn away."
    "The wind has lifted the sleeve, but it has not torn."))

(setv story-type
  (connected-story
    "Mira's Torn Sleeve"
    street.id
    "A paper sleeve snaps in the wind on Copper Way. Mira catches one end; the other lifts toward the corner of a low board. Ravi holds his tan wooden stamp in his hand. Selma reaches for the board, but Mira says, ‘Wait! I made that sleeve for Dad's stamp.’ There is just time to decide what to do."
    "Help Mira and Ravi deal with the sleeve, either mending it now or keeping the torn edges apart."
    {"repair-end" #("sleeve-mended" "The mended sleeve rests under Ravi's stamp.")
     "evidence-end" #("tear-kept" "The torn strip and sleeve remain apart, with a drawing of their edges.")}
    #(
      (Beat "try-stamp" "try-stamp" mira.id
        "‘Could you hold it with the stamp?’ you ask Mira. She reaches toward Ravi, then stops short. ‘It's Dad's. I'd have to ask him, and he promised he'd ask me before using it on my paper.’ Ravi keeps the stamp in his hand. The wind lifts the free end again, and Selma puts her palm on the board instead."
        "Mira did not use Ravi's stamp without asking him."
        :pattern "try the stamp with ?thing")
      (Beat "remember" "remember" ravi.id
        "Ravi nods. ‘I promised after I used a cup to hold one of your pictures. The cup left a ring, and I hadn't asked.’ Mira gives him a quick look. ‘This is my paper too.’ Ravi turns the stamp over in his hand. ‘You get a say about the paper. I still decide where my stamp goes.’"
        "Ravi remembered his promise to ask Mira about using the stamp on her paper."
        :after #("try-stamp") :pattern "remember the promise with ?thing")
      (Beat "catch-sleeve" "catch-sleeve" mira.id
        "Mira calls, ‘Catch that end!’ You reach across the board as the paper lifts. Your fingers stop it, but the edge catches on a corner with a sharp little tear. A narrow strip comes away. Mira's mouth falls open. You lay both pieces on the board, where the wind cannot lift them under Selma's hand."
        "The sleeve was torn when you caught it against the board."
        :after #("remember") :reveal #(#(sleeve board) #(strip board))
        :pattern "catch the sleeve with ?thing")
      (Beat "trace-edge" "trace-edge" mira.id
        "Mira bends close without touching either piece. ‘That little point fits the gap,’ she says. You follow the pale edge with a finger just beside it. The strip is thin at one end and broad at the other. ‘I thought the board was smooth,’ you say. Mira looks at its corner, then at you. ‘I did too.’"
        "Mira and the visitor found a point that matches the gap."
        :after #("catch-sleeve") :pattern "trace the torn edge with ?thing")
      (Beat "compare-plans" "compare-plans" selma.id
        "Selma sets a small tray beside the board. ‘We could join the strip to the sleeve with tape,’ she says. ‘Or keep it apart so we can see just how it came away.’ Mira wants her sleeve back in one piece. Selma wants to remember the shape of the tear. Ravi listens, his stamp resting in his palm."
        "Selma offered two different ways to deal with the torn paper."
        :after #("trace-edge") :pattern "compare the plans with ?thing")
      (Beat "offer-help" "offer-help" ravi.id
        "‘You caught it trying to help,’ Ravi says. ‘Would you help with the paper now?’ He offers you the work, not the stamp. He can place his own stamp if it is wanted. Mira touches the board beside the gap. ‘I'd rather do it together than have everyone stand looking at it,’ she says, and makes room for your hand."
        "Ravi invited the visitor to help with the paper while he handles his stamp."
        :after #("compare-plans") :pattern "offer paper help to ?thing")
      (Beat "agree" "agree" mira.id
        "Mira looks from the tape to the empty tray. ‘You can choose,’ she tells you. ‘If we mend it, Dad may use his stamp to hold the taped corner. If we keep the tear, please leave the two edges where we can see them.’ Ravi agrees to either. No one moves the paper while you consider it."
        "Mira agreed to either plan and to the use of the stamp for the repair."
        :after #("offer-help") :pattern "settle the options with ?thing")

      (Beat "choose-repair" "choose-repair" mira.id
        "‘Let's mend it now,’ you say. Mira's face lights up, though she keeps her hands beside the board. ‘I want to use it again,’ she says. Selma asks to see the edge before it is covered, and Mira points out the little matching tip. Ravi waits with his stamp. The sleeve, strip and tape have not moved yet."
        "The visitor chose to mend the sleeve."
        :after #("agree") :group "sleeve-plan"
        :pattern "choose the repair with ?thing")
      (Beat "tape-sleeve" "tape-sleeve" selma.id
        "Selma holds one end of the tape while you lay it along the sleeve, leaving a little sticky edge for the strip. The paper makes a dry sound against the board. ‘Not across the gap,’ she says, and you turn the tape a little. Mira watches the narrow tip of the strip, ready to show you where it belongs."
        "The visitor laid tape on the sleeve, ready for the strip."
        :after #("choose-repair") :reveal #(#(tape sleeve))
        :pattern "lay the tape with ?thing")
      (Beat "align-strip" "align-strip" mira.id
        "Mira points to the gap. You bring the strip to it and match the little point, then press the strip onto the waiting edge of tape. It sits a shade crooked at the broad end. ‘That was me,’ you say. ‘I can see that,’ Mira says with a smile. She asks you not to pull it apart again."
        "The visitor joined the strip to the sleeve with tape."
        :after #("tape-sleeve") :reveal #(#(strip sleeve))
        :pattern "join the strip with ?thing")
      (Beat "weigh-repair" "weigh-repair" ravi.id
        "Ravi asks Mira, ‘Here, on the taped corner?’ She nods. He lowers his stamp onto that corner himself, its round wooden edge resting clear of the torn line. The sleeve stays flat under its weight. Mira leans in to see the join. ‘It isn't quite straight,’ she says. ‘But the point is in the right place.’"
        "Ravi placed his stamp on the taped corner with Mira's agreement."
        :after #("align-strip") :reveal #(#(stamp.id sleeve))
        :pattern "weight the repair with ?thing")
      (Beat "repair-end" "repair-end" mira.id
        "Mira runs a finger beside the join, not under it. ‘I'll leave it flat a little longer,’ she says. Ravi leaves his stamp on the corner for her. Selma turns the board so Mira can see the crooked broad end in the light. Mira gives you a small smile. ‘Next time, let's look for the corner first.’"
        "The joined sleeve remains flat under Ravi's stamp."
        :after #("weigh-repair") :pattern "finish the repair with ?thing")

      (Beat "choose-evidence" "choose-evidence" mira.id
        "‘Let's keep the tear as it is,’ you say. Mira presses her lips together. ‘I wanted the sleeve today.’ Selma points to the little tip. ‘If we join it now, that edge will be harder to see.’ Mira looks again and nods. ‘All right. I want to know where it caught.’ Neither piece has moved yet."
        "The visitor chose to keep the torn edges separate."
        :after #("agree") :group "sleeve-plan"
        :pattern "choose the torn edges with ?thing")
      (Beat "separate-strip" "separate-strip" selma.id
        "At Selma's suggestion, you lift the narrow strip by its broad end and lay it on the tray. The little point faces the sleeve across the space between them. Mira bends to see both edges. ‘There,’ she says. ‘It wasn't a straight tear after all.’ The sleeve remains on the board, and the tape is unused."
        "The visitor moved the torn strip to the tray."
        :after #("choose-evidence") :reveal #(#(strip tray))
        :pattern "separate the strip with ?thing")
      (Beat "rest-stamp" "rest-stamp" ravi.id
        "Ravi sets his stamp on the folded cloth beside the sleeve, not on the paper. ‘The cloth will keep it from rolling off the board,’ he says. Mira can still see the gap without the stamp hiding it. She places her finger on the board's corner, then holds it beside the point on the tray without touching the strip."
        "Ravi placed his stamp on the cloth beside the sleeve."
        :after #("separate-strip") :reveal #(#(stamp.id cloth))
        :pattern "rest the stamp with ?thing")
      (Beat "draw-edges" "draw-edges" mira.id
        "Mira brings out a small card. You draw the board corner and the two torn edges while she points out the narrow tip. ‘Make that bit longer,’ she says. You do, and she sets the drawing on the board. It is only a drawing, not the tear itself; the strip and sleeve remain where they can be compared."
        "The visitor drew the edges and Mira placed the drawing on the board."
        :after #("rest-stamp") :reveal #(#(drawing board))
        :pattern "draw the edges with ?thing")
      (Beat "evidence-end" "evidence-end" selma.id
        "Selma looks from the drawing to the actual strip. ‘The card helps, but that little point is clearer on the paper,’ she says. Mira agrees, and leaves the pieces apart. Ravi's stamp stays on the cloth. ‘I can make another sleeve,’ Mira says. ‘I want to show this corner to Dad again before I mend this one.’"
        "The sleeve and strip remain separate, with the drawing beside them."
        :after #("draw-edges") :pattern "finish with the torn edges with ?thing")

      (Beat "test-fold" "test-fold" selma.id
        "Selma offers a spare piece of paper, not the torn strip. You fold its edge over and then open it. A pale line remains where the paper bent. ‘That would make another line to look at,’ she says. You set the folded sample on the tray. Mira studies the line and says she is glad you tried it on something else."
        "The visitor tested a fold on spare paper and placed it on the tray."
        :after #("compare-plans") :reveal #(#(sample tray))
        :pattern "test a fold with ?thing")
      (Beat "fall-memory" "fall-memory" mira.id
        "‘I saw your hand stop the sleeve,’ Mira says. ‘Then I heard the tear. I didn't see the corner catch it at the time.’ She points to the corner now. ‘I thought you had pulled too hard, but the point in the paper shows where it caught.’ Her voice is warm again. ‘I'm glad we looked.’"
        "Mira distinguished what she saw at the fall from what she learned afterward."
        :after #("trace-edge") :pattern "ask ?thing about the fall")
      (Beat "stamp-detail" "stamp-detail" ravi.id
        "‘It's a plain stamp,’ Ravi says. ‘The wood feels good in my hand, and the edge is round.’ He smiles at Mira. ‘I brought it out because she wanted to see whether her sleeve would fit. I didn't ask her to make one.’ Mira says she liked making the little fold at its closed end."
        "Ravi explained why he brought his stamp outside."
        :after #("remember") :pattern "ask ?thing about the stamp")
      (Beat "write-promise" "write-promise" selma.id
        "Selma finds a small piece of paper and asks you to write down Ravi's promise in a few words. You write that he will ask Mira before using his stamp to hold her paper. Selma sets the note on the board. ‘There,’ she says. ‘Now I won't mix it up with the promise about my cup.’ Mira laughs."
        "The visitor wrote the remembered promise; Selma placed the note on the board."
        :after #("remember") :reveal #(#(note board))
        :pattern "write the promise with ?thing")
     )
    :rooms [street.id road.id home.id]
    :closed [home.id]
    :cast {ravi.id street.id mira.id street.id selma.id street.id}
    :props {stamp.id ravi.id
            board street.id sleeve mira.id strip None tape board
            tray street.id cloth board sample board drawing None note None}
    :local {
      board (Entity "feature" "the low board" #("board")
                    "A low board with a corner beside the public path.")
      sleeve (Entity "feature" "the paper sleeve" #("sleeve")
                     "Mira made this paper sleeve for Ravi's stamp.")
      strip (Entity "feature" "the torn strip" #("strip")
                    "A narrow piece of the sleeve, with a small point at one end.")
      tape (Entity "feature" "the tape" #("tape")
                   "A short piece of tape for joining paper.")
      tray (Entity "feature" "the shallow tray" #("tray")
                   "A shallow tray beside the board.")
      cloth (Entity "feature" "the folded cloth" #("cloth")
                    "A folded cloth on the board.")
      sample (Entity "feature" "the spare paper" #("spare paper" "sample")
                     "A spare piece of paper, separate from Mira's sleeve.")
      drawing (Entity "feature" "the edge drawing" #("drawing")
                      "A small card showing the board corner and the torn edges.")
      note (Entity "feature" "the promise note" #("note")
                   "A note of Ravi's promise to Mira.")}
    :fixtures [stamp.id board sleeve strip tape tray cloth sample drawing note]
    :open-holders {board "on" sleeve "on" tray "on" cloth "on"}
    :aliases {ravi.id #("ravi") mira.id #("mira") selma.id #("selma")
              stamp.id #("stamp")}
    :answers {
      "where is ravis stamp" stamp-place
      "where is the sleeve" sleeve-place
      "where is the torn strip" strip-place
      "where is the tape" tape-place
      "where is the edge drawing" drawing-place
      "what did ravi promise" promise-state
      "what happened to the sleeve" sleeve-state
      "what was chosen" choice-state
      "what happened at the fall" fall-state}
    :village v))

(setv q-stamp "where is ravis stamp"
      q-sleeve "where is the sleeve"
      q-strip "where is the torn strip"
      q-tape "where is the tape"
      q-drawing "where is the edge drawing"
      common #("try the stamp with mira"
               "remember the promise with ravi"
               q-sleeve q-strip
               "catch the sleeve with mira"
               q-sleeve q-strip
               "trace the torn edge with mira"
               "compare the plans with selma"
               "offer paper help to ravi"
               "settle the options with mira")
      repair-path #("choose the repair with mira"
                    q-tape
                    "lay the tape with selma"
                    q-tape q-strip
                    "join the strip with mira"
                    q-strip q-stamp
                    "weight the repair with ravi"
                    q-stamp
                    "finish the repair with mira")
      evidence-path #("choose the torn edges with mira"
                      q-strip
                      "separate the strip with selma"
                      q-strip q-stamp
                      "rest the stamp with ravi"
                      q-stamp q-drawing
                      "draw the edges with mira"
                      q-drawing
                      "finish with the torn edges with selma")
      optional-route #("test a fold with selma"
                       "ask mira about the fall"
                       "ask ravi about the stamp"
                       "write the promise with selma"
                       "go to bell green"
                       "go to copper way"))

(setv walkthroughs
  {"repair-end" (+ common repair-path)
   "evidence-end" (+ common evidence-path)})

(setv optional-walkthroughs
  {"repair-end" (+ common optional-route repair-path)
   "evidence-end" (+ common optional-route evidence-path)})
