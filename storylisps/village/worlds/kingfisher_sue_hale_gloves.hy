"An early invitation takes the shape of a boat."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      gloves (v.fact "sue-hale-gloves")
      sue (v.fact "sue-hale")
      niall (v.fact "niall-price")
      beni (v.fact "beni-saab")
      road (v.fact "leat-road")
      home (v.fact "kingfisher-31-leat-road")
      ground "early-boat-paving"
      table "early-boat-table"
      board "early-boat-board"
      tray "early-boat-tray"
      card "early-boat-invitation"
      pencil "early-boat-pencil")

(assert (and (= (gloves.one "owner") sue.id)
             (= (gloves.attribute "base") "wool")
             (gloves.allowed? "shift" sue.id)))
(assert (and (= (get sue.fields "pronouns") "she")
             (= (get niall.fields "pronouns") "he")
             (= (get beni.fields "pronouns") "he")))
(assert (and (in niall.id (sue.targets "neighbor"))
             (in beni.id (sue.targets "neighbor"))))
(assert (and (= (road.attribute "access") "open")
             (in "kingfisher-way" (road.targets "joins"))))
(assert (and (= (get home.fields "access") "family")
             (= (home.one "street") road.id)))

(setv entry-room road.id
      anchor-facts #("sue-hale-gloves" "sue-hale" "niall-price"
                     "beni-saab" "leat-road" "kingfisher-31-leat-road"))

(defn invitation-place [w]
  (at-item w card))

(defn glove-place [w]
  (at-item w gloves.id))

(defn niall-understanding [w]
  (cond
    (in "niall-reads" w.story)
      "Niall has read the invitation. He knows Sue was invited to help early, not just to watch."
    (in "notice" w.story)
      "Niall told Sue to wait. He has not yet read the invitation again."
    True
      "Niall has told Sue to wait; he thinks she came early to watch."))

(defn sue-choice [w]
  (cond
    (in "choose-drawing" w.story)
      "Sue chose to draw a boat on the back of the invitation."
    (in "choose-folding" w.story)
      "Sue chose to fold the invitation into a paper boat."
    (in "compare" w.story)
      "Sue has heard both ideas and has not chosen one."
    True
      "Sue has not yet been offered the two ideas."))

(defn paper-state [w]
  (cond
    (in "mount-drawing" w.story)
      "The boat drawing faces out on the board. The invitation is on the other side."
    (in "draw-boat" w.story)
      "There is a boat drawing on the back of the invitation."
    (in "sail-boat" w.story)
      "The folded paper boat has moved back and forth in the tray. It remains in the tray."
    (in "launch-boat" w.story)
      "The folded paper boat is in the dry tray."
    (in "fold-boat" w.story)
      "The invitation is folded into a boat; some words are inside the folds."
    True
      "The invitation is still a flat sheet."))

(defn sue-purpose [w]
  (if (in "sue-words" w.story)
    "Sue said she came early to help make the boat, not to stand and watch."
    "Sue is here early. She has not yet explained what she wanted to do."))

(setv story-type
  (connected-story
    "Sue and the Early Paper Boat"
    road.id
    "A sheet of paper glides across Leat Road and stops against the curb. Sue Hale is already here, with tan gloves on her hands. Niall Price has just told her to wait until ten. Beni Saab reaches for the sheet, but Sue calls, ‘That was the invitation!’ A small table, a board and a dry tray stand beside the public path."
    "Find out why Sue came early, then help her make something of the invitation."
    {"drawing-end" #("boat-drawing" "The drawing faces the street, with Sue's boat on the board.")
     "folding-end" #("paper-boat" "The paper boat rests in the tray, its folds holding together.")}

    #((Beat "notice" "notice-sue" sue.id
       "Sue catches the edge of the table before the wind can move it. ‘I didn't come to stand about,’ she says softly. Niall looks at the sheet by the curb, then at Sue. Beni holds up both hands. ‘I nearly stepped on it. Shall we get it off the paving before it goes any farther?’ Sue nods and points to a clear patch of table."
       "Sue wants to do more than wait."
       :pattern "greet ?thing by the table")

      (Beat "rescue" "rescue-invitation" sue.id
       "You lift the invitation from the paving and slide it onto the table. It is dry, though one corner has a gray mark. Sue holds the table steady while you smooth the sheet with your palm. The writing faces up. Niall reaches for the pencil, then stops; Sue is looking at the first line as if she wants him to read it."
       "The visitor moved the invitation from the paving to the table."
       :after #("notice")
       :reveal #(#(card table))
       :pattern "slide the invitation with ?thing")

      (Beat "gloves" "settle-gloves" sue.id
       "Sue pulls off her tan wool gloves, one finger at a time, and lays the pair on the table. Their gray trim catches the light. ‘My hands are warm now. I want to feel the paper,’ she says. She keeps the gloves close to her side of the table; neither Niall nor Beni reaches for them. The invitation stays where you slid it."
       "Sue placed her own gloves on the table."
       :after #("rescue")
       :reveal #(#(gloves.id table))
       :pattern "make room for the gloves with ?thing")

      (Beat "sue-words" "hear-sue" sue.id
       "Sue taps the first line with a bare finger. ‘It says come early and help make a boat. That's why I came early.’ She looks up at Niall. ‘When you said wait, I thought perhaps you'd changed your mind.’ Her voice is soft, but she leaves him time to answer. Beni stops turning the empty tray and listens."
       "Sue explained that she came early to help."
       :after #("gloves")
       :pattern "hear what brought ?thing early")

      (Beat "niall-reads" "read-with-niall" niall.id
       "Niall bends over the invitation and reads the line aloud. ‘Come early and help make a boat.’ He gives a short, surprised laugh. ‘I thought you were here early to watch, Sue. I told you to wait while we got things ready. I'm sorry.’ Sue's quick smile returns. ‘Well, the paper is here. So am I.’"
       "Niall discovered that he had not understood the invitation."
       :after #("sue-words")
       :pattern "read the first line with ?thing")

      (Beat "compare" "compare-boats" beni.id
       "Beni turns the pencil beside the paper. ‘We could draw a boat on the back and show it on the board. Or we could fold the sheet into a little boat for this tray.’ Niall looks at the writing. ‘Either way, my invitation won't be the first thing people see.’ Sue says, ‘Then let's choose what we want to make.’"
       "Beni offered drawing and folding as different ways to make a boat."
       :after #("niall-reads")
       :pattern "compare boat ideas with ?thing")

      (Beat "choose-drawing" "choose-drawing" sue.id
       "Sue runs a finger through the air above the blank back of the sheet. ‘I'd like a drawing. A long boat, with room for people in it.’ Niall offers the pencil but leaves it on the table for now. Beni sets a hand beside the board. The invitation is still flat on the table; nobody has drawn or moved it yet."
       "Sue chose a drawing; the invitation has not moved."
       :after #("compare") :group "boat-choice"
       :pattern "choose a drawing with ?thing")

      (Beat "draw-boat" "draw-boat" sue.id
       "You turn the invitation over and draw a long curve as Sue guides you. ‘Not so high at that end,’ she says, and you lower the line. Beni adds a little square for a seat. Sue draws three small people, then gives the pencil back. Niall smiles at the space between them. ‘There's room for someone else, too.’"
       "The visitor and Sue drew a boat on the invitation."
       :after #("choose-drawing")
       :pattern "draw the boat with ?thing")

      (Beat "mount-drawing" "mount-drawing" sue.id
       "Sue holds the board steady while you lift the invitation from the table and tuck its corners under the two clips. The drawing faces the street. The written invitation is against the board, out of sight for now. Beni steps back and squints. ‘That long side makes it look as if it could carry all of us,’ he says."
       "The visitor attached the drawing to the board."
       :after #("draw-boat")
       :reveal #(#(card board))
       :pattern "mount the drawing with ?thing")

      (Beat "drawing-read" "read-drawing" niall.id
       "Niall studies the three figures. ‘You left a space between these two,’ he says. Sue points to it. ‘For the next person who comes, if they want it.’ Niall reaches toward the board, then leaves the sheet where it is. He remembers the words on its other side; from here he can see the drawing, not the invitation."
       "Niall noticed the space in Sue's drawing."
       :after #("mount-drawing")
       :pattern "read the drawing with ?thing")

      (Beat "drawing-end" "finish-drawing" sue.id
       "Sue stands beside the board and gives the edge a little tap. The paper stays under the clips. ‘I like that we can see the empty seat,’ she says. Beni offers to draw another boat with her another day. Niall looks down the road for the next arrival, leaving Sue's drawing facing outward in the soft light."
       "Sue's drawing remains visible on the board."
       :after #("drawing-read")
       :pattern "finish the drawing with ?thing")

      (Beat "choose-folding" "choose-folding" sue.id
       "Sue picks the folding idea. ‘I want to make the sides stand up, not just draw them,’ she says. Beni holds his hands apart to show the shape he has in mind. Niall looks once more at the writing and nods. The invitation is still flat on the table; choosing the boat has not folded or moved it."
       "Sue chose folding; the invitation has not moved."
       :after #("compare") :group "boat-choice"
       :pattern "choose a folded boat with ?thing")

      (Beat "fold-boat" "fold-boat" sue.id
       "Sue folds the sheet across while you hold the corners level. Beni shows you how to bring the two sides together, and you press the creases with your fingertips. Sue opens the middle gently. The paper stands as a little boat. Some of the invitation is inside the folds, but the word ‘help’ shows near one edge."
       "Sue and the visitor folded the invitation into a boat."
       :after #("choose-folding")
       :pattern "fold the paper with ?thing")

      (Beat "launch-boat" "launch-paper-boat" sue.id
       "You lift the paper boat by its broad sides and set it in the dry tray. Sue steadies the tray while you let go. The boat leans, then settles with both ends clear of the tray. Beni brings his face close to the rim. ‘That's a better shape than I got on my first try,’ he says."
       "The visitor moved the folded invitation into the tray."
       :after #("fold-boat")
       :reveal #(#(card tray))
       :pattern "settle the boat with ?thing")

      (Beat "sail-boat" "test-paper-boat" beni.id
       "Beni blows gently across the tray. The boat rocks on its folded bottom but does not turn over. Sue tries a shorter breath, and one end lifts and settles again. ‘It doesn't need water for a first trip,’ she says. Niall bends down to see the word at the edge. The boat stays in the tray."
       "Sue and Beni tested the paper boat in the dry tray."
       :after #("launch-boat")
       :pattern "test the little boat with ?thing")

      (Beat "folding-end" "finish-folding" sue.id
       "Sue points to the word showing at the edge of the boat. ‘There's the part I came for,’ she says. Niall laughs and asks her to show him the first fold another time. Beni leaves the tray level on the table. The little boat rests inside it, with its two ends raised and its sides still open."
       "Sue's folded boat remains in the tray."
       :after #("sail-boat")
       :pattern "finish the paper boat with ?thing")

      (Beat "ask-gloves" "ask-gloves" sue.id
       "Sue brushes a fingertip over the gray trim. ‘The wool keeps my hands warm on the way here. For small folds or pencil lines, I like to feel what I'm doing.’ She smiles at Beni. ‘That doesn't mean you have to do it my way.’ Her gloves are hers; she says she can decide when to use them."
       "Sue explained why she took off her own gloves."
       :after #("gloves")
       :pattern "ask ?thing about warm hands")

      (Beat "ask-wording" "ask-wording" niall.id
       "‘I wrote the invitation because I wanted company while we made a boat,’ Niall says. ‘I thought the early part meant I could get everything ready first. When Sue arrived, I didn't read what I'd actually written.’ He rubs his forehead. ‘She heard the words I gave her. I was the one who added the waiting.’"
       "Niall explained how he added a wait that was not in the invitation."
       :after #("niall-reads")
       :pattern "ask ?thing about the wording")

      (Beat "ask-shape" "ask-shape" beni.id
       "Beni holds his hands like the sides of a boat. ‘A drawing can show a boat with people in it. A folded boat can stand up on its own. I like finding out whether a shape will hold.’ He lowers his hands. ‘Sue may like a different part best. She should be the one to choose what we try.’"
       "Beni described what he finds interesting about the two shapes."
       :after #("compare")
       :pattern "ask ?thing about boat shapes")

      (Beat "ask-early" "ask-early" sue.id
       "Sue looks along the road. ‘I like having a little time before everyone else comes. There's room to hear an idea and change it.’ She touches the table with one finger. ‘I didn't want to arrive early just to be quiet until the others were ready. I wanted to have a hand in making something.’"
       "Sue described what she likes about arriving early."
       :after #("sue-words")
       :pattern "ask ?thing about being early")

      (Beat "ask-space" "ask-space" niall.id
       "Niall moves a little to one side of the table so you can stand beside Sue. ‘I can see from here,’ he says. ‘I don't have to be in the middle just because I brought the invitation.’ Beni gives him a quick smile. A breeze moves Niall's sleeve, and he keeps his hands clear of the paper."
       "Niall made room beside Sue at the table."
       :after #("niall-reads")
       :pattern "make space beside ?thing"))

    :rooms [road.id home.id]
    :closed [home.id]
    :cast {sue.id road.id niall.id road.id beni.id road.id}
    :props {gloves.id sue.id
            ground road.id table road.id board road.id
            tray table card ground pencil table}
    :local {ground (Entity "feature" "the paving" #("paving")
                     "A clear patch of paving beside the curb.")
            table (Entity "feature" "the small table" #("table")
                    "A small table beside the public path.")
            board (Entity "feature" "the display board" #("board")
                    "A board with two clips, standing beside the path.")
            tray (Entity "feature" "the dry tray" #("tray")
                   "A shallow tray on the table.")
            card (Entity "feature" "the invitation" #("invitation" "sheet")
                   "A single sheet, with an invitation on one side.")
            pencil (Entity "feature" "the pencil" #("pencil")
                     "A pencil for drawing on the paper.")}
    :details {gloves.id "Sue's tan wool gloves have gray trim."}
    :aliases {sue.id #("sue") niall.id #("niall") beni.id #("beni")
              gloves.id #("gloves")}
    :fixtures [gloves.id ground table board tray card pencil]
    :open-holders {ground "on" table "on" board "on" tray "in"}
    :answers {"where is the invitation" invitation-place
              "where are sues gloves" glove-place
              "what did niall understand" niall-understanding
              "what did sue choose" sue-choice
              "what happened to the paper" paper-state
              "why did sue come early" sue-purpose}
    :village v))

(setv common
  #("greet sue by the table"
    "slide the invitation with sue"
    "make room for the gloves with sue"
    "hear what brought sue early"
    "read the first line with niall"
    "compare boat ideas with beni"))

(setv walkthroughs
  {"drawing-end"
    (+ common #("choose a drawing with sue"
                "draw the boat with sue"
                "mount the drawing with sue"
                "read the drawing with niall"
                "finish the drawing with sue"))
   "folding-end"
    (+ common #("choose a folded boat with sue"
                "fold the paper with sue"
                "settle the boat with sue"
                "test the little boat with beni"
                "finish the paper boat with sue"))})

(setv optional-walkthroughs
  {"drawing-end"
    (+ common #("ask sue about warm hands"
                "ask niall about the wording"
                "ask beni about boat shapes"
                "ask sue about being early"
                "make space beside niall"
                "choose a drawing with sue"
                "draw the boat with sue"
                "mount the drawing with sue"
                "read the drawing with niall"
                "finish the drawing with sue"))
   "folding-end"
    (+ common #("ask sue about warm hands"
                "ask niall about the wording"
                "ask beni about boat shapes"
                "ask sue about being early"
                "make space beside niall"
                "choose a folded boat with sue"
                "fold the paper with sue"
                "settle the boat with sue"
                "test the little boat with beni"
                "finish the paper boat with sue"))})
