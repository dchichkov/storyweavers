"An unfinished call on Bracken Hill."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      bowl (v.fact "fernwick-wool-hay-bowl")
      beth (v.fact "beth-knox")
      ewan (v.fact "ewan-knox")
      mara (v.fact "mara-gill")
      wool (v.fact "fernwick-wool")
      home (v.fact "fernwick-27-bracken-hill")
      road (v.fact "bracken-hill")
      brae (v.fact "school-brae")
      beth-pronouns (get beth.fields "pronouns")
      ewan-pronouns (get ewan.fields "pronouns")
      mara-pronouns (get mara.fields "pronouns")
      wool-pronouns (get wool.fields "pronouns")
      board "hay-call-board"
      tray "hay-call-tray"
      notice "hay-call-notice"
      slip "hay-call-slip"
      paper "hay-call-paper")

(assert (= (bowl.one "owner") beth.id))
(assert (= (bowl.one "used-with") wool.id))
(assert (bowl.allowed? "shift" beth.id))
(assert (and (= (get home.fields "access") "family")
             (= (road.attribute "access") "open")))
(assert (in brae.id (road.targets "joins")))

(setv entry-room road.id
      anchor-facts #("fernwick-wool-hay-bowl" "beth-knox" "ewan-knox"
                     "mara-gill" "fernwick-wool" "fernwick-27-bracken-hill"
                     "bracken-hill" "school-brae"))

(defn bowl-place [w]
  (at-item w bowl.id))

(defn board-state [w]
  (if (in "write-notice" w.story)
    "The board carries a request for brown paper for Beth. It says nothing about the surprise."
    "The board is blank. Ewan's first idea for a call has not been written on it."))

(defn call-state [w]
  (cond
    (in "hear-drawing" w.story)
      "Ewan stopped before calling out his surprise. He explained it quietly instead."
    (in "catch-call" w.story)
      "Ewan stopped before the private part of his call. He has not explained it yet."
    True
      "Ewan is about to call out a message. You have not stopped him yet."))

(defn request-state [w]
  (cond
    (in "deliver-slip" w.story)
      "Mara has the folded request. She has read it; it asks for brown paper, not for the reason."
    (in "fold-slip" w.story)
      "Ewan's folded request is with you, ready to take to Mara."
    (in "write-notice" w.story)
      "The request for brown paper is on the board."
    (in "choose-note" w.story)
      "Ewan has chosen a folded request, but he has not written or handed it over yet."
    (in "choose-board" w.story)
      "Ewan has chosen the board, but it is still blank."
    True
      "There is no finished request yet."))

(defn paper-state [w]
  (cond
    (in "give-paper" w.story)
      "Ewan has the brown paper Mara gave you."
    (in "receive-paper" w.story)
      "You have Mara's brown paper."
    True
      "Mara has not given you any brown paper."))

(defn plan-state [w]
  (cond
    (in "choose-board" w.story)
      "Ewan chose a public request without the private reason."
    (in "choose-note" w.story)
      "Ewan chose a folded request for Mara alone."
    (in "test-words" w.story)
      "The short request has been tested, but Ewan has not chosen how to send it."
    True
      "Ewan has not yet chosen how to ask for the paper."))

(setv story-type
  (connected-story
    "Ewan's Unfinished Call"
    road.id
    "Ewan is drawing breath beside a blank board on Bracken Hill. ‘Mara, can you bring the paper for Dad's—’ Beth catches his eye, but his voice is already rising. She has brought Wool's small hay bowl outside. A low tray stands beside the board; the bowl is in her hands. Mara is on School Brae, and Miles may come along later."
    "Help Ewan get a request to Mara without giving away his surprise."
    {"board-end" #("board-request" "The short request remains on the board, with the bowl on the tray.")
     "note-end" #("private-request" "Mara has received the folded request, and Ewan has the paper.")}

    #((Beat "catch-call" "catch-call" ewan.id
       "You lift a hand before Ewan reaches the last word. His mouth stays open for a moment; then he lets out a little breath. ‘Oh. Dad might hear me from the end of the street.’ Beth smiles, though she keeps her voice low. The board is still blank, and the message has not gone anywhere. Ewan looks at you rather than calling again."
       "Ewan stopped before calling out the private detail."
       :pattern "intercept ?thing before the call")

      (Beat "try-lift" "try-lift" ewan.id
       "Ewan reaches toward the bowl to show you the shape he has in mind. Beth draws it a little closer before he can lift it. ‘I'll hold this, please. It's clay, and the edge of the board is hard.’ His fingers stop in the air. ‘Right. I thought I could show you more quickly.’ The bowl stays with Beth; nothing has been set down."
       "Ewan tried to lift the bowl; Beth kept hold of it."
       :after #("catch-call") :pattern "try lifting the bowl with ?thing")

      (Beat "hear-drawing" "hear-drawing" ewan.id
       "Ewan bends close enough to speak softly. He is making a large paper cake as a surprise for Miles, his dad, and wants to draw its top from the oval bowl. He needs brown paper from Mara. ‘I was going to ask for paper for Dad's surprise cake,’ he says. ‘That would have told Dad rather a lot if he'd been passing.’"
       "Ewan privately explained his paper cake and the paper he needs."
       :after #("try-lift") :pattern "hear the drawing plan from ?thing")

      (Beat "find-words" "find-words" beth.id
       "Beth tilts her head toward the empty board. ‘Mara only needs to know who wants paper and where to bring it. She doesn't need the surprise to find us.’ Ewan starts to say ‘cake’ again and presses his lips together. Beth's quick smile returns. You suggest asking for brown paper for Beth; Ewan can use it when she brings it home."
       "Beth separated the request for paper from Ewan's private reason."
       :after #("hear-drawing") :pattern "shape the request with ?thing")

      (Beat "test-words" "test-words" ewan.id
       "You say the short request aloud: ‘Mara, please bring brown paper to Beth.’ Ewan listens from the other side of the board. ‘I can hear who and what. I can't hear cake.’ He tries the words himself without adding anything. Now he can leave them on the board for Mara to see, or write a folded note for you to carry to her."
       "Ewan tested a request that leaves out the surprise."
       :after #("find-words") :pattern "test the short words with ?thing")

      (Beat "choose-board" "choose-board" ewan.id
       "Ewan points to the blank board. ‘Let's use that. Mara can see it when she comes this way, and I won't have to shout.’ Beth agrees to stay by it for a little while. Ewan has chosen the board, not written on it; the bowl is still with Beth. You have time to make the words small enough to fit."
       "Ewan chose a public request; the board is still blank."
       :after #("test-words") :group "request-choice"
       :pattern "choose the board with ?thing")

      (Beat "set-bowl" "set-bowl" beth.id
       "Beth places Wool's bowl on the low tray beside the board. Its brown clay is dull, with a gray trim and a round edge. ‘There,’ she says. ‘Ewan can see the oval while he works, and I can keep an eye on it.’ The tray is clear around the bowl. Beth has moved her own bowl; you have not had to take it."
       "Beth placed Wool's bowl on the tray."
       :after #("choose-board") :reveal #(#(bowl.id tray))
       :pattern "settle the bowl with ?thing")

      (Beat "write-notice" "write-notice" ewan.id
       "You hold the board steady while Ewan writes a short notice and fixes it in place. He spells out ‘Mara, please bring brown paper to Beth’ and stops. A breeze lifts one corner; he presses it flat. ‘I nearly added the rest,’ he says. From the path, the request is easy to read, but the paper cake remains his secret."
       "Ewan fixed the short paper request to the board."
       :after #("set-bowl") :reveal #(#(notice board))
       :pattern "make the board request with ?thing")

      (Beat "read-notice" "read-notice" beth.id
       "Beth steps back with you to read the board from the street. She says the words as written, without adding a reason. Ewan watches her face. ‘Would you know where to take it?’ he asks. ‘To me,’ she says. ‘And I'd still have to ask you what you wanted it for.’ He laughs, then looks down the road for Mara."
       "Beth read the notice and found the request clear."
       :after #("write-notice") :pattern "read the board with ?thing")

      (Beat "board-end" "board-end" ewan.id
       "Ewan leaves the notice where Mara can see it when she comes along. She has not read it yet, and no paper has arrived. Beth stays beside the tray, with Wool's bowl visible on it. Ewan studies the oval and traces the shape in the air. ‘Good,’ he says quietly. ‘The bowl has a much better face for keeping things secret than I do.’"
       "The request remains public without disclosing the surprise."
       :after #("read-notice") :pattern "leave the request with ?thing")

      (Beat "choose-note" "choose-note" ewan.id
       "Ewan looks from the board toward School Brae. ‘I'd rather Mara had a note. Then nobody needs to stand here waiting for her to read it.’ He asks if you will carry it, and you agree. Beth keeps the bowl in her hands while he finds a small piece of paper. The board stays blank; he has not handed you the note yet."
       "Ewan chose a private note; it has not been handed over."
       :after #("test-words") :group "request-choice"
       :pattern "choose the folded request with ?thing")

      (Beat "fold-slip" "fold-slip" ewan.id
       "Ewan writes the short request on a slip and folds it twice. He puts it in your hand. ‘Just Mara, please. She doesn't need the part about Dad.’ Beth watches him press the last fold with his thumb. The blank board can stay blank, and you can take the actual slip along the adjoining street rather than call after Mara."
       "Ewan handed the folded request to the visitor."
       :after #("choose-note") :reveal #(#(slip "pack"))
       :pattern "accept the folded request from ?thing")

      (Beat "deliver-slip" "deliver-slip" mara.id
       "You give Mara Ewan's folded slip. She opens it in the shelter of her hand and reads the few words. ‘Brown paper for Beth? Yes, I have some.’ She looks back toward Bracken Hill but does not ask you to explain the request. The slip stays with her. She has heard nothing from you about the paper cake or who it is for."
       "Mara received and read the folded request."
       :after #("fold-slip") :carry #(slip) :reveal #(#(slip mara.id))
       :pattern "deliver the folded request to ?thing")

      (Beat "receive-paper" "receive-paper" mara.id
       "Mara brings out a sheet of brown paper and hands it to you. It makes a dry, soft sound as she folds one edge so you can carry it without dragging it on the path. ‘Tell Beth that's all I have with me just now,’ she says. She keeps Ewan's little slip. You take the sheet back toward Bracken Hill."
       "Mara gave the visitor a sheet of brown paper."
       :after #("deliver-slip") :reveal #(#(paper "pack"))
       :pattern "receive the brown paper from ?thing")

      (Beat "give-paper" "give-paper" ewan.id
       "You hand the brown paper to Ewan. He takes it by both corners, opens the fold and holds it up to the light. ‘That's big enough for the top,’ he says, then lowers his voice at once. Beth tells him Mara had the request, not the surprise. Ewan keeps the sheet against his side; the board is still blank."
       "Ewan received Mara's brown paper."
       :after #("receive-paper") :carry #(paper) :reveal #(#(paper ewan.id))
       :pattern "bring the brown paper to ?thing")

      (Beat "return-bowl" "return-bowl" beth.id
       "Beth carries Wool's bowl back through her own door, then comes out to Ewan again. She has left it inside, rather than on the tray. ‘You saw the oval. Can you draw it now?’ Ewan makes the shape in the air with one finger, stops, and tries again a little wider. This time Beth nods. The tray beside the board is empty."
       "Beth returned Wool's bowl inside her home."
       :after #("give-paper") :reveal #(#(bowl.id home.id))
       :pattern "return the bowl with ?thing")

      (Beat "note-end" "note-end" ewan.id
       "Ewan folds the brown paper loosely against his side. He will draw the cake somewhere Miles cannot see it. The board remains blank, and Mara has the small request rather than an account of the surprise. Beth opens the door for him. ‘If Dad asks,’ Ewan says softly, ‘I'm carrying a very flat loaf.’ Beth has to turn away to hide her smile."
       "Ewan has the paper and his surprise remains private."
       :after #("return-bowl") :pattern "finish the quiet errand with ?thing")

      (Beat "call-detail" "call-detail" ewan.id
       "Ewan says he had meant to call all the way to Mara because he saw her turn toward School Brae. ‘I thought if I was loud enough she'd hear. I didn't think who else might.’ He tries a small silent shout, mouth wide and hands at his sides. It makes Beth laugh. He closes his mouth before any sound comes out."
       "Ewan explained why he nearly made the public call."
       :after #("catch-call") :pattern "ask ?thing about the unfinished call")

      (Beat "clay-detail" "clay-detail" beth.id
       "Beth describes the bowl by drawing an oval in the air. ‘It's light, but the base is clay. I brought it out to show Ewan the shape, not for a game of catch.’ She taps her own palm with one finger. ‘A hard edge could leave it chipped.’ Her voice is warm, and Ewan gives the board a rather careful look."
       "Beth explained why she handles the clay bowl carefully."
       :pattern "ask ?thing about the clay")

      (Beat "wool-detail" "wool-detail" beth.id
       "‘The bowl is for Wool's hay,’ Beth says. ‘It's a small bowl for a small animal, and it belongs with Wool's things.’ She makes a little round shape with her hands. Ewan says the shape is just what he wanted for his drawing. Beth smiles. ‘For the drawing, yes. The paper cake isn't going in Wool's bowl.’"
       "Beth explained how the bowl was used for Wool's hay."
       :pattern "ask ?thing about wool and the bowl")

      (Beat "dad-detail" "dad-detail" ewan.id
       "Ewan describes the paper cake in a voice meant for you and Beth, not the whole street. He wants a broad brown top and tall paper sides. ‘Dad can have a real cake another time. This one's for him to keep.’ Ewan holds his hands apart to show the size, then brings them together again. ‘I still have to make it look round enough.’"
       "Ewan described the paper cake he wants to make for Miles."
       :after #("hear-drawing") :pattern "ask ?thing about the paper cake")

      (Beat "mara-detail" "mara-detail" mara.id
       "Mara has a sheet of brown paper with her. ‘It's plain on both sides,’ she says, rubbing a corner between finger and thumb. ‘I was going to take it home, but I can spare it if someone needs it.’ She glances toward Bracken Hill. She does not know Ewan's private plan, and you do not tell her while discussing the paper."
       "Mara described the paper she can spare."
       :pattern "ask ?thing about brown paper"))

    :rooms [road.id brae.id home.id]
    :closed [home.id]
    :cast {beth.id road.id ewan.id road.id mara.id brae.id}
    :props {bowl.id beth.id board road.id tray road.id
            notice None slip None paper None}
    :local {board (Entity "feature" "the chalk board" #("board")
                          "A small board beside the public path.")
            tray (Entity "feature" "the low tray" #("tray")
                         "A low, flat tray beside the board.")
            notice (Entity "feature" "the paper request" #("notice" "request")
                           "It asks Mara to bring brown paper to Beth.")
            slip (Entity "feature" "the folded slip" #("slip")
                         "A small folded request for Mara.")
            paper (Entity "feature" "the brown paper" #("paper")
                          "A sheet of plain brown paper.")}
    :fixtures [bowl.id board tray notice slip paper]
    :open-holders {board "on" tray "on"}
    :aliases {beth.id #("beth") ewan.id #("ewan") mara.id #("mara")
              bowl.id #("bowl" "hay bowl")}
    :answers {"where is wools bowl" bowl-place
              "what is on the board" board-state
              "what happened to the call" call-state
              "where is the request" request-state
              "who has the brown paper" paper-state
              "what has ewan chosen" plan-state}
    :village v))

(setv common
  #("intercept ewan before the call"
    "where is wools bowl?"
    "try lifting the bowl with ewan"
    "where is wools bowl?"
    "hear the drawing plan from ewan"
    "shape the request with beth"
    "test the short words with ewan"))

(setv board-route
  #("choose the board with ewan"
    "where is wools bowl?"
    "settle the bowl with beth"
    "where is wools bowl?"
    "what is on the board?"
    "make the board request with ewan"
    "what is on the board?"
    "read the board with beth"
    "leave the request with ewan"))

(setv note-out
  #("choose the folded request with ewan"
    "where is the request?"
    "accept the folded request from ewan"
    "where is the request?"
    "go to school brae"))

(setv note-in
  #("where is the request?"
    "deliver the folded request to mara"
    "where is the request?"
    "who has the brown paper?"
    "receive the brown paper from mara"
    "who has the brown paper?"
    "go to bracken hill"
    "who has the brown paper?"
    "bring the brown paper to ewan"
    "who has the brown paper?"
    "where is wools bowl?"
    "return the bowl with beth"
    "where is wools bowl?"
    "finish the quiet errand with ewan"))

(setv walkthroughs
  {"board-end" (+ common board-route)
   "note-end" (+ common note-out note-in)})

(setv optional-walkthroughs
  {"board-end"
    (+ common
       #("ask ewan about the unfinished call"
         "ask beth about the clay"
         "ask beth about wool and the bowl"
         "ask ewan about the paper cake"
         "go to school brae"
         "ask mara about brown paper"
         "go to bracken hill")
       board-route)
   "note-end"
    (+ common
       #("ask ewan about the unfinished call"
         "ask beth about the clay"
         "ask beth about wool and the bowl"
         "ask ewan about the paper cake")
       note-out
       #("ask mara about brown paper")
       note-in)})
