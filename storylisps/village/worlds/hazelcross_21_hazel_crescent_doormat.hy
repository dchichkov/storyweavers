"A paper for Rosa, and the afternoon underneath it."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      mat (v.fact "hazelcross-21-hazel-crescent-doormat")
      home (v.fact "hazelcross-21-hazel-crescent")
      street (v.fact "hazel-crescent")
      inez (v.fact "inez-vega")
      huw (v.fact "huw-lang")
      rosa (v.fact "rosa-dale"))

(assert (and (= (mat.attribute "base") "coir")
             (= (mat.attribute "shape") "oval")
             (= (mat.attribute "hue") "red")))
(assert (= (mat.one "owner") home.id))
(assert (= (get home.fields "access") "family"))
(assert (= (street.attribute "access") "open"))
(assert (and (= (get inez.fields "pronouns") "she")
             (= (get huw.fields "pronouns") "he")
             (= (get rosa.fields "pronouns") "she")
             (in huw.id (inez.targets "neighbor"))
             (in rosa.id (inez.targets "neighbor"))))

(setv entry-room street.id
      anchor-facts #("hazelcross-21-hazel-crescent-doormat"
                     "hazelcross-21-hazel-crescent"
                     "hazel-crescent" "inez-vega" "huw-lang" "rosa-dale")
      envelope "rosa-paper-envelope"
      box "rosa-paper-box"
      board "rosa-paper-board"
      paper "rosa-paper-sheet"
      note "rosa-paper-note")

(defn paper-place [w]
  (cond
    (is (.get w.positions paper) None)
      "You haven't seen the paper yet. The envelope is still closed."
    (and (= (.get w.positions paper) envelope)
         (= (.get w.positions envelope) huw.id))
      "Huw has the envelope, with the paper inside it."
    True (at-item w paper)))

(defn note-place [w]
  (if (is (.get w.positions note) None)
    "You haven't found a note."
    (at-item w note)))

(defn memory-state [w]
  (cond
    (in "huw-changes" w.story)
      "Huw first remembered the paper going onto the mat after the wind. His note has made him think it was there before the wind."
    (in "huw-version" w.story)
      "Huw remembers the paper going onto the mat after the wind. He hasn't changed his mind."
    True "Huw hasn't told you what he remembers."))

(defn note-state [w]
  (cond
    (in "read-note" w.story)
      "The note says, ‘Paper on mat; wind coming.’ Huw recognizes the writing as his."
    (in "lift-corner" w.story)
      "A folded note is out, but you haven't read it."
    True "You haven't found a note."))

(defn rosa-state [w]
  (cond
    (in "tell-mat" w.story)
      "You told Rosa about the paper on the mat before the wind. She heard about the note too."
    (in "tell-wind" w.story)
      "You told Rosa about the wind and how Inez caught the paper. She heard about the note too."
    True "You haven't chosen which part of the afternoon to tell Rosa."))

(defn board-state [w]
  (if (= (.get w.positions paper) board)
    "The paper is on the folding board, with its drawing and rubbing visible."
    "The paper isn't on the folding board."))

(setv story-type
  (connected-story
    "The Wind and the Coir"
    street.id
    "An envelope skips across the paving toward the curb. Inez makes a quick grab and misses; Huw catches his breath, and Rosa calls, ‘My picture!’ The envelope stops for a moment beside a flat box. A small folding board stands nearby. The three neighbors are on Hazel Crescent, outside the houses and the bookbindery."
    "Save the envelope, find out what happened that afternoon, and choose what to tell Rosa."
    {"board-end" #("paper-on-board" "Rosa stays by the board to see her picture in the soft light.")
     "envelope-end" #("paper-in-envelope" "Huw holds the envelope for Rosa until she is ready for it.")}

    #((Beat "catch-envelope" "catch-envelope" envelope
       "You stop the envelope with your hand before it can slide over the curb. It is light, and one corner has come loose. You set it on the flat box, where Inez can reach it. ‘That was meant for Rosa,’ she says, with a quick smile that doesn't quite hide her surprise. Huw moves the folding board out of the way of your feet."
       "The envelope is on the box."
       :reveal #(#(envelope box))
       :pattern "catch ?thing before it slides")

      (Beat "open-envelope" "open-envelope" inez.id
       "Inez opens the envelope and draws out a yellow sheet. A pencil drawing of a seed and its first two leaves fills one side; a patch of red rubbing lies behind it. She sets the sheet on the box. ‘We made this for you,’ she tells Rosa. ‘Huw and I had quite an afternoon with it.’ Huw gives a short, doubtful laugh."
       "Inez placed the drawing on the box."
       :after #("catch-envelope")
       :reveal #(#(paper box))
       :pattern "ask ?thing to open the envelope")

      (Beat "huw-version" "huw-version" huw.id
       "‘The wind came first,’ Huw says. His voice is low, but he points firmly at the red patch. ‘Inez caught the sheet, then set it on her mat to make that rubbing. I remember because I thought the wind would take it again.’ He smiles at Inez. ‘You were quicker than I was.’ She lifts one hand, ready to answer."
       "Huw remembers the wind before the rubbing."
       :after #("open-envelope")
       :pattern "ask ?thing when the wind came")

      (Beat "inez-version" "inez-version" inez.id
       "‘I remember the rubbing first,’ Inez says softly. ‘The paper was on the mat, and then the wind got under it. I caught it against the door.’ She makes the motion with both hands. ‘I wouldn't have put a loose sheet there after that gust.’ Huw shakes his head, though he waits for her to finish. Rosa leans toward the drawing."
       "Inez remembers the rubbing before the wind."
       :after #("huw-version")
       :pattern "ask ?thing when she made the rubbing")

      (Beat "trace-rubbing" "trace-rubbing" paper
       "You follow the red lines with a finger without pressing on the drawing. They cross and meet in a rough pattern, with the pale paper showing between them. Inez says she rubbed a red crayon over the sheet while it lay on the coir mat. Huw agrees that the pattern came from the mat. He still thinks the wind came first."
       "The rubbing shows contact with the coir, not its time."
       :after #("inez-version")
       :pattern "trace the rubbing on ?thing")

      (Beat "lift-corner" "lift-corner" paper
       "The corner of the sheet is folded back. You lift it gently and find a smaller folded note tucked inside. It has stayed there even as the envelope slid across the paving. You set the note beside the sheet on the box. Rosa bends close. ‘Is that part of my picture?’ she asks. Inez can't remember putting it there."
       "A folded note is beside the drawing."
       :after #("trace-rubbing")
       :reveal #(#(note box))
       :pattern "lift the corner of ?thing")

      (Beat "read-note" "read-note" note
       "You unfold the note. In a small hand it says, ‘Paper on mat; wind coming.’ There is a short line under ‘wind’, as if the person who wrote it had been in a hurry. Huw brings his face closer. ‘That's mine,’ he says. ‘I wrote down what I could see while Inez was making the rubbing. I meant to tell Rosa about it.’"
       "Huw recognized his note about the mat and the coming wind."
       :after #("lift-corner")
       :pattern "read the words on ?thing")

      (Beat "huw-changes" "huw-changes" huw.id
       "Huw reads the words again. ‘If I could see the paper on the mat and the wind was still coming, I had the order wrong.’ He presses his lips together, then smiles at Inez. ‘You caught it after the rubbing. I remember the catching so clearly that I put it first.’ Inez nods. Rosa asks which part she should hear."
       "Huw changed his mind because of his note."
       :after #("read-note")
       :pattern "show the writing to ?thing")

      (Beat "tell-mat" "tell-mat" rosa.id
       "You tell Rosa about the paper on the mat before the wind: Inez making the rubbing, and Huw writing down what he could see. You show her the note as the reason Huw changed his mind. ‘I'd like to see those little lines close up,’ Rosa says. The sheet remains on the box. The telling hasn't moved it."
       "Rosa heard about the mat before the wind."
       :after #("huw-changes") :group "rosa-story"
       :pattern "tell ?thing about the mat")

      (Beat "board-paper" "board-paper" paper
       "You lift the sheet by its edges and place it on the folding board. The board holds it above the paving, with the drawing facing Rosa. Inez steadies the board while you let go. The red lines are easier to see against the yellow paper now. The note and envelope remain on the box; neither has gone onto the board."
       "The drawing is on the board."
       :after #("tell-mat")
       :reveal #(#(paper board))
       :pattern "set ?thing on the board")

      (Beat "point-pattern" "point-pattern" inez.id
       "Inez points beside the red patch, not on it. ‘See how the little lines cross? I had to hold the paper still while I rubbed.’ She remembers the mat under her hands that afternoon: oval, red and made of coir. The mat itself is at home, not here on the street. Rosa bends to see the marks on the paper."
       "Inez showed Rosa the coir pattern on the paper."
       :after #("board-paper")
       :pattern "trace the mat pattern with ?thing")

      (Beat "board-view" "board-view" rosa.id
       "Rosa steps to the side of the board. ‘The seed looks as if it's coming up through all those lines,’ she says. She wants to leave the picture where she can see it for a little while. Huw steadies the other side of the board, and Inez moves the box clear of Rosa's feet without taking the drawing down."
       "Rosa asked to see the drawing on the board."
       :after #("point-pattern")
       :pattern "invite ?thing to view the drawing")

      (Beat "board-end" "finish-board" rosa.id
       "Rosa follows the pencil line from the seed to the first leaf. ‘I thought you might have drawn a flower,’ she says. ‘This is better. I can see it beginning.’ Inez laughs, and Huw holds the board steady for another look. The drawing stays on the board; the note and envelope stay on the box."
       "The drawing remains visible on the board."
       :after #("board-view")
       :pattern "leave the drawing on the board for ?thing")

      (Beat "tell-wind" "tell-wind" rosa.id
       "You tell Rosa about the gust and Inez catching the sheet against the door. You also tell her that Huw's note puts the rubbing before the gust. Rosa laughs at Inez's quick hands. ‘I'd rather the picture didn't go for another walk just yet,’ she says. The sheet is still on the box; telling the story hasn't moved it."
       "Rosa heard about the wind and the catch."
       :after #("huw-changes") :group "rosa-story"
       :pattern "tell ?thing about the wind")

      (Beat "offer-note" "offer-note" note
       "You offer the unfolded note to Huw. He takes it by a corner and reads his little line once more. ‘I can keep this with me,’ he says. ‘Rosa can have the picture without my words in the way.’ He folds the note and holds it in his hand. The yellow sheet and the open envelope remain on the box."
       "Huw holds the note."
       :after #("tell-wind")
       :reveal #(#(note huw.id))
       :pattern "offer ?thing to huw")

      (Beat "shelter-paper" "shelter-paper" paper
       "You slide the yellow sheet back into the open envelope, drawing end first. It fits without another fold. Rosa watches the red patch disappear inside. ‘I do want to see it again,’ she says. ‘Just not in the middle of the paving.’ Inez keeps the box steady until you have finished. The envelope is still open on the box."
       "The drawing is inside the envelope on the box."
       :after #("offer-note")
       :reveal #(#(paper envelope))
       :pattern "slide ?thing into the envelope")

      (Beat "huw-wait" "huw-wait" huw.id
       "‘I'll hold it until Rosa has both hands free,’ Huw says. He keeps the small note in his hand and leaves the envelope on the box for now. Rosa has been holding the folding board steady; she says she wants to close it before taking the picture. Inez puts one hand on the board so Rosa can move around it."
       "Huw offered to hold the envelope for Rosa."
       :after #("shelter-paper")
       :pattern "ask ?thing to wait with the picture")

      (Beat "envelope-end" "finish-envelope" huw.id
       "You hand the envelope to Huw. He holds it level, with the drawing inside, while Rosa and Inez close the folding board together. His note stays in his other hand. ‘I won't mix up the order this time,’ he says. Rosa grins. ‘You can tell me again when I take the picture.’ The box is clear of the envelope."
       "Huw holds the envelope and the note."
       :after #("huw-wait")
       :reveal #(#(envelope huw.id))
       :pattern "hand the envelope to ?thing")

      (Beat "inez-mat" "remember-mat" inez.id
       "‘It's the mat by our door,’ Inez says. ‘Red coir, a plain oval, and quite firm under a foot.’ She remembers laying the paper across it that afternoon, not bringing the mat out to the street. ‘I liked the pattern for Rosa's picture. It made me think of earth around a seed.’ She holds up her fingers to show the small patch she rubbed."
       "Inez described the mat and why she used its pattern."
       :after #("huw-changes")
       :pattern "ask ?thing about the coir")

      (Beat "huw-writing" "remember-writing" huw.id
       "Huw says he wrote the note while he watched Inez work. ‘I thought I might forget the little things before we gave Rosa the picture. Then I tucked the note into the sheet and forgot that instead.’ He gives Inez a sideways look. ‘You can laugh.’ She does, and he joins her. He doesn't claim the rubbing alone showed when the gust came."
       "Huw explained why he wrote the note."
       :after #("huw-changes")
       :pattern "ask ?thing why he wrote")

      (Beat "rosa-seed" "remember-seed" rosa.id
       "Rosa describes a seed pushing its first leaves above the earth. ‘For a while there is nothing to see. Then one morning there it is, and I want everyone to come and look.’ She smiles at the two neighbors. ‘A picture of that is a good present. I don't mind hearing how it was made, even if you remember it differently at first.’"
       "Rosa explained why she likes the seed picture."
       :after #("huw-changes")
       :pattern "ask ?thing about the seed"))

    :rooms [street.id home.id]
    :closed [home.id]
    :cast {inez.id street.id huw.id street.id rosa.id street.id}
    :props {mat.id home.id
            envelope street.id
            box street.id
            board street.id
            paper None
            note None}
    :local {envelope (Entity "feature" "the envelope" #("envelope")
                       "A light envelope with a loose corner.")
            box (Entity "feature" "the flat box" #("box")
                  "A flat box resting on the paving.")
            board (Entity "feature" "the folding board" #("board")
                    "A small folding board standing on the paving.")
            paper (Entity "feature" "the yellow sheet" #("sheet" "paper" "drawing")
                    "A yellow sheet with a pencil seed and a red rubbing.")
            note (Entity "feature" "the folded note" #("note")
                   "A small piece of paper with Huw's writing on it.")}
    :fixtures [mat.id envelope box board paper note]
    :open-holders {box "on" board "on" envelope "in"}
    :aliases {inez.id #("inez") huw.id #("huw") rosa.id #("rosa")
              mat.id #("doormat" "mat")}
    :answers {"where is the paper" paper-place
              "where is the note" note-place
              "where is the envelope" (fn [w] (at-item w envelope))
              "where is the mat" (fn [w] (at-item w mat.id))
              "what did huw remember" memory-state
              "what does the note say" note-state
              "what did rosa hear" rosa-state
              "what is on the board" board-state}
    :village v))

(setv q #("where is the paper")
      common
      (+ #("catch envelope before it slides") q
         #("ask inez to open the envelope") q
         #("ask huw when the wind came") q
         #("ask inez when she made the rubbing") q
         #("trace the rubbing on paper") q
         #("lift the corner of paper") q
         #("read the words on note") q
         #("show the writing to huw") q)
      board-route
      (+ #("tell rosa about the mat") q
         #("set paper on the board") q
         #("trace the mat pattern with inez") q
         #("invite rosa to view the drawing") q
         #("leave the drawing on the board for rosa") q)
      envelope-route
      (+ #("tell rosa about the wind") q
         #("offer note to huw") q
         #("slide paper into the envelope") q
         #("ask huw to wait with the picture") q
         #("hand the envelope to huw") q)
      extras
      #("ask inez vega about the coir"
        "ask huw lang why he wrote"
        "ask rosa dale about the seed"
        "what did huw remember"
        "what does the note say"
        "where is the mat"))

(setv walkthroughs
      {"board-end" (+ common board-route)
       "envelope-end" (+ common envelope-route)}
      optional-walkthroughs
      {"board-end" (+ common extras board-route)
       "envelope-end" (+ common extras envelope-route)})
