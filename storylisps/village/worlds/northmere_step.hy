"An ending for Step, chosen on a public board."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      step (v.fact "northmere-step")
      orla (v.fact "orla-finn")
      asha (v.fact "asha-finn")
      home (v.fact "northmere-25-dock-leaf")
      dock (v.fact "dock-leaf")
      board "step-ending-board"
      tray "step-ending-tray"
      flap "step-ending-flap"
      slip "step-ending-slip"
      page "step-ending-page"
      token "step-ending-token"
      blue "step-ending-blue"
      green "step-ending-green")

(assert (and (= (step.one "owner") orla.id)
             (= (step.attribute "species") "rabbit")))
(assert (and (= (get orla.fields "pronouns") "she")
             (= (get asha.fields "pronouns") "she")))
(assert (in orla.id (asha.targets "parent")))
(assert (= (get home.fields "access") "family"))
(assert (and (= (dock.attribute "access") "open")
             (in "basin-edge" (dock.targets "joins"))))

(setv entry-room dock.id
      anchor-facts #("northmere-step" "orla-finn" "asha-finn"
                     "northmere-25-dock-leaf" "dock-leaf"))

(defn token-place [w]
  (at-item w token))

(defn page-place [w]
  (at-item w page))

(defn step-place [w]
  (at-item w step.id))

(defn slip-view [w]
  (cond
    (= (.get w.positions flap) tray)
      (if (in "trace-slip" w.story)
        "The flap covers the slip now. Earlier you saw a gray line curl away from a white patch and end at a dark circle."
        "The flap covers the slip. You can't see its marks now.")
    True
      "The slip is visible: a gray line curls away from a white patch and ends at a dark circle."))

(defn ending-voice [w]
  (cond
    (in "blue-end" w.story)
      "Orla told the quiet ending. The token chose her voice."
    (in "green-end" w.story)
      "Asha told the quick ending. The token chose her voice."
    (in "blue-vote" w.story)
      "The token is for Orla's quiet ending; she has not finished telling it."
    (in "green-vote" w.story)
      "The token is for Asha's quick ending; she has not finished telling it."
    True
      "No one has chosen the ending yet. Orla and Asha each want a turn."))

(defn flap-state [w]
  (cond
    (in "close-flap" w.story)
      "Asha's hand slipped and the flap fell over the drawing. It is closed now."
    (in "lift-flap" w.story)
      "The flap is lifted and the drawing is visible."
    True
      "The flap covers the drawing."))

(defn earlier-sight [w]
  (cond
    (in "trace-slip" w.story)
      "You saw the line on the slip while the flap was lifted. It is a drawing, not a view into Step's home."
    (in "close-flap" w.story)
      "Asha saw the drawing before the flap fell. You did not trace the line while it was visible."
    (in "lift-flap" w.story)
      "Asha has lifted the flap. You can see the drawing now."
    True
      "Asha says she drew a small clue. It is covered for now."))

(setv story-type
  (connected-story
    "Step and the Two Last Lines"
    dock.id
    "A paper flap snaps shut on a little board on Dock Leaf. Asha catches the board before it tips, but a round token rolls across the page. ‘That was the ending!’ she says. Orla catches the token with one finger. ‘Not yet,’ she says. They have made a story about Step, their rabbit, and both want to tell its last line."
    "Help Orla and Asha show their clue, then choose who tells the ending."
    {"blue-end" #("orla-ending" "Orla's ending rests beside the blue token.")
     "green-end" #("asha-ending" "Asha's ending rests beside the green token.")}

    #((Beat "call-asha" "call-asha" asha.id
       "Asha steadies the little board against the curb. ‘I made a story for Step,’ she says. ‘It is not a report of everything Step did. There is a rabbit, a tunnel, and a last line we haven't settled.’ Her bright voice runs ahead of her hands. Orla keeps a finger on the token so it cannot roll again."
       "Asha presented the story and the loose token."
       :pattern "hear the story from ?thing")

      (Beat "hear-orla" "hear-orla" orla.id
       "‘Asha wants the rabbit to dash out,’ Orla says softly. ‘I want it to stay a moment and listen.’ She smiles at Asha. ‘Both are stories. I don't know what Step would choose in a story.’ Asha taps the board. ‘Then let someone listening choose which of us gets the last line.’ Orla takes her finger off the token."
       "Orla offered a quiet ending and agreed to a choice."
       :after #("call-asha") :pattern "hear the other ending from ?thing")

      (Beat "lift-flap" "lift-flap" asha.id
       "Asha lifts the paper flap and rests it on the board. Under it is a small slip with a drawing. ‘This is the clue I made for the middle,’ she says. ‘Look before I fold the board. It won't tell you the ending, but it might give you an idea.’ Orla leans in, keeping her hands at her sides."
       "Asha lifted the flap and exposed the slip."
       :after #("hear-orla") :reveal #(#(flap board))
       :pattern "ask ?thing to lift the flap")

      (Beat "close-flap" "close-flap" asha.id
       "Asha tries to turn the board toward Orla. Her sleeve catches the flap, and it falls over the slip. She presses the paper flat before she notices. ‘Oh! I thought I had hold of the board, not the flap.’ Orla looks down at the covered drawing. Asha holds the board still, with her sleeve clear of the paper."
       "Asha accidentally closed the flap over the slip."
       :after #("lift-flap") :reveal #(#(flap tray))
       :pattern "turn the board with ?thing")

      (Beat "right-mistake" "right-mistake" orla.id
       "Orla looks at the fold. ‘The edge has caught under the board. If we pull it now, we could tear it.’ Asha lets go of the corner. ‘I wanted you to have a better look, not a torn drawing.’ Orla suggests leaving the flap where it is for this telling. Asha takes a breath and agrees."
       "Orla found the caught edge; the slip stays covered."
       :after #("close-flap") :pattern "check the caught edge with ?thing")

      (Beat "ready-board" "ready-board" asha.id
       "Asha sets a round token on the board between a blue square and a green square. The story page lies just above them. ‘Blue for Orla, green for me,’ she says. ‘You can slide the token to one square. Then the person whose square has it gets the last line.’ Orla nods and makes room for your hand."
       "Asha set the token between the two squares."
       :after #("right-mistake") :reveal #(#(token board))
       :pattern "set up the choice with ?thing")

      (Beat "compare-lines" "compare-lines" orla.id
       "Orla points to blue. ‘Mine is quiet: the rabbit waits at the tunnel and hears a familiar voice.’ Asha points to green. ‘Mine is quick: the rabbit comes out and finds a friend.’ The page stays in the middle. ‘Neither ending has happened yet,’ Orla says. ‘You get to move the token, and the chosen voice gets to finish.’"
       "The two voices offered different last lines."
       :after #("ready-board") :pattern "compare the last lines with ?thing")

      (Beat "blue-vote" "blue-vote" orla.id
       "You slide the token onto the blue square for Orla. It makes a small dry scrape against the paper and stays there. Asha watches your hand, then pulls her own hand back. ‘All right,’ she says. ‘I wanted the dash, but I want to hear yours too.’ The story page is still above the two squares."
       "The visitor moved the token to blue, choosing Orla."
       :after #("compare-lines") :group "last-line-choice"
       :reveal #(#(token blue)) :pattern "slide blue for ?thing")

      (Beat "blue-line" "blue-line" orla.id
       "Orla rests her fingertips beside the page without moving it. ‘The rabbit came to the mouth of the tunnel,’ she begins, ‘and heard a voice it knew. It stayed there long enough to listen.’ Asha opens her mouth, then shuts it with a smile. Orla glances at her. ‘You may still make your own ending another day.’"
       "Orla began her quiet ending."
       :after #("blue-vote") :pattern "invite the quiet line from ?thing")

      (Beat "blue-page" "blue-page" asha.id
       "Asha points to the blue square. ‘The page can sit with the token while she finishes.’ You slide the story page across the board and set it beside the token on blue. Asha follows its edge with one finger, stopping short of the flap. ‘There. I can see which voice has the last line without covering the drawing again.’"
       "The visitor moved the story page onto blue."
       :after #("blue-line") :reveal #(#(page blue))
       :pattern "place the page beside blue with ?thing")

      (Beat "blue-end" "blue-end" orla.id
       "Orla looks at the page and finishes. ‘The voice called once more, and the rabbit came when it was ready.’ Asha gives a little thump with her boot. ‘That is slow,’ she says, ‘but I like the voice.’ Orla laughs. The blue token and the page stay together on the board, and the flap stays closed."
       "Orla finished the quiet ending."
       :after #("blue-page") :pattern "hear the quiet finish from ?thing")

      (Beat "green-vote" "green-vote" asha.id
       "You slide the token onto the green square for Asha. It catches for a moment on the edge of the paper, then lies flat. Orla lifts her hand from the board. ‘Your quick rabbit has an audience,’ she says. Asha's smile comes back at once. The story page remains above the squares, ready for the last line."
       "The visitor moved the token to green, choosing Asha."
       :after #("compare-lines") :group "last-line-choice"
       :reveal #(#(token green)) :pattern "slide green for ?thing")

      (Beat "green-line" "green-line" asha.id
       "Asha bends close to the page. ‘The rabbit dashed out of the tunnel,’ she says, ‘and there was a friend waiting on the other side!’ She spreads her hands to show how suddenly it happened. Orla looks surprised. ‘That is quicker than mine.’ ‘Much quicker,’ Asha says, and waits for you to see the page."
       "Asha began her quick ending."
       :after #("green-vote") :pattern "invite the quick line from ?thing")

      (Beat "green-page" "green-page" orla.id
       "Orla points to the green square. ‘Let the page sit beside the token while Asha finishes.’ You slide the story page across the board and set it next to the token on green. Orla keeps the board steady for you. Asha watches the page come to rest and gives its corner a small, pleased tap."
       "The visitor moved the story page onto green."
       :after #("green-line") :reveal #(#(page green))
       :pattern "place the page beside green with ?thing")

      (Beat "green-end" "green-end" asha.id
       "‘The friend jumped once, and the rabbit jumped after it,’ Asha says. ‘They were gone before the voice could call again.’ Orla gives a soft laugh. ‘I had a whole pause ready for that voice.’ Asha makes a bow over the board. The green token and the page stay together, and the flap stays closed over the little slip."
       "Asha finished the quick ending."
       :after #("green-page") :pattern "hear the quick finish from ?thing")

      (Beat "trace-slip" "trace-slip" slip
       "You follow the drawing with your eye, not your finger. A gray line curls away from a white patch and ends at a dark circle. There are no words on the slip. Asha says, ‘I meant that to be the way into the tunnel.’ Orla tilts her head. ‘I thought it was the way out.’ Asha laughs."
       "The visitor saw Asha's line while the slip was exposed."
       :after #("lift-flap") :pattern "trace the line on ?thing")

      (Beat "asha-sight" "asha-sight" asha.id
       "‘I drew the line from the white patch to the circle,’ Asha says. ‘I was thinking of a way into the tunnel. Orla thought it went the other way.’ She holds up two fingers, one for each end of the line. ‘I didn't put an arrow on it. I rather like that we saw different things in it.’"
       "Asha described what she meant by her earlier drawing."
       :after #("close-flap") :pattern "ask ?thing about the line she drew")

      (Beat "orla-voice" "orla-voice" orla.id
       "‘I like a little space before the last word,’ Orla says. She speaks so softly that Asha leans toward her. ‘If the rabbit stops to listen, the person hearing the story can wait with it.’ Asha makes a small sound like a racing rabbit. Orla smiles. ‘And if it doesn't stop, nobody has to wait at all.’"
       "Orla explained why she likes a pause in a story."
       :after #("hear-orla") :pattern "ask ?thing about a pause")

      (Beat "asha-rabbit" "asha-rabbit" asha.id
       "‘Step is small, with a white front and a gray back,’ Asha says. ‘I used those colors when I made my drawing.’ She points toward home, not at the board. ‘Step is inside. This is only a paper story out here.’ Orla says she will see to Step at home; Asha returns her attention to the page."
       "Asha described Step and distinguished the rabbit from the story."
       :after #("call-asha") :pattern "ask ?thing about step")

      (Beat "board-talk" "board-talk" orla.id
       "Orla runs a finger along the bare edge of the board. ‘A square for each voice is Asha's idea,’ she says. ‘The token is small enough to slide without lifting the board.’ Asha adds, ‘And the page can come over to the same square.’ They leave the paper where it is while they talk."
       "Orla and Asha explained the board."
       :after #("ready-board") :pattern "ask ?thing about the squares")

      (Beat "asha-paper" "asha-paper" asha.id
       "Asha holds her sleeve away from the folded edge and studies it. ‘I was too quick with that turn,’ she says. ‘Next time I'll move my arm first.’ Orla gives her room to shift her elbow. Asha tries the movement in the air, well clear of the paper, then lowers her hand without touching the flap."
       "Asha noticed how her sleeve caught the paper."
       :after #("close-flap") :pattern "ask ?thing about her sleeve"))

    :rooms [dock.id home.id]
    :closed [home.id]
    :cast {orla.id dock.id asha.id dock.id step.id home.id}
    :props {board dock.id tray board flap tray slip tray page board
            token None blue board green board}
    :local
      {board (Entity "feature" "the story board" #("board")
               "A small board with a story page and two colored squares.")
       tray (Entity "feature" "the clue tray" #("tray")
              "A shallow paper tray on the board.")
       flap (Entity "feature" "the paper flap" #("flap")
              "A paper flap with a folded edge.")
       slip (Entity "feature" "the clue slip" #("slip")
              "A gray line curls away from a white patch and ends at a dark circle.")
       page (Entity "feature" "the story page" #("page")
              "A page for the story about a rabbit and a tunnel.")
       token (Entity "item" "the round token" #("token")
               "A small round token for choosing a voice.")
       blue (Entity "feature" "the blue square" #("blue square")
              "A blue square on the story board, for Orla's voice.")
       green (Entity "feature" "the green square" #("green square")
               "A green square on the story board, for Asha's voice.")}
    :fixtures [board tray flap slip page token blue green]
    :open-holders {board "on" tray "in" blue "on" green "on"}
    :holder-covers {tray flap}
    :aliases {orla.id #("orla") asha.id #("asha") step.id #("step")}
    :answers {"where is the token" token-place
              "where is the story page" page-place
              "where is step" step-place
              "what is on the slip" slip-view
              "who tells the ending" ending-voice
              "what happened to the flap" flap-state
              "what did i see earlier" earlier-sight}
    :village v))

(setv opening-commands
  #("hear the story from asha"
    "hear the other ending from orla"
    "ask asha to lift the flap"))

(setv middle-commands
  #("turn the board with asha"
    "check the caught edge with orla"
    "set up the choice with asha"
    "compare the last lines with orla"))

(setv common (+ opening-commands middle-commands))

(setv blue-commands
  #("slide blue for orla"
    "invite the quiet line from orla"
    "place the page beside blue with asha"
    "hear the quiet finish from orla"))

(setv green-commands
  #("slide green for asha"
    "invite the quick line from asha"
    "place the page beside green with orla"
    "hear the quick finish from asha"))

(setv walkthroughs
  {"blue-end" (+ common blue-commands)
   "green-end" (+ common green-commands)})

(setv optional-opening
  (+ opening-commands
     #("what is on the slip"
       "trace the line on slip"
       "turn the board with asha"
       "ask asha about the line she drew"
       "ask asha about her sleeve"
       "check the caught edge with orla"
       "ask orla about a pause"
       "ask asha about step"
       "set up the choice with asha"
       "ask orla about the squares"
       "compare the last lines with orla"
       "what is on the slip")))

(setv optional-walkthroughs
  {"blue-end" (+ optional-opening blue-commands)
   "green-end" (+ optional-opening green-commands)})
