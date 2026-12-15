"An oval notebook and a star that seems to disappear."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      notebook (v.fact "ott-piper-notebook")
      ott (v.fact "ott-piper")
      eva (v.fact "eva-piper")
      osman (v.fact "osman-yildiz")
      home (v.fact "gorsewell-27-whitepath")
      street (v.fact "whitepath"))

(assert (= (notebook.one "owner") ott.id))
(assert (and (notebook.allowed? "shift" ott.id)
             (notebook.allowed? "take" ott.id)))
(assert (= (notebook.attribute "base") "paper"))
(assert (and (= (get ott.fields "pronouns") "he")
             (= (get eva.fields "pronouns") "she")
             (= (get osman.fields "pronouns") "he")))
(assert (and (= (street.attribute "access") "open")
             (= (get home.fields "access") "family")))

(setv entry-room street.id
      anchor-facts #("ott-piper-notebook" "ott-piper" "eva-piper"
                     "osman-yildiz" "gorsewell-27-whitepath" "whitepath")
      board "ott-show-board"
      rest "ott-show-rest"
      strip "ott-show-strip"
      ribbon "ott-show-ribbon"
      stand "ott-show-stand"
      frame "ott-show-frame")

(defn notebook-place [w]
  (at-item w notebook.id))

(defn strip-place [w]
  (at-item w strip))

(defn star-state [w]
  (cond
    (in "turn-star" w.story)
      "The star faces out on the stand."
    (in "turn-blank" w.story)
      "The blank face is toward the audience; the star faces away."
    (in "stand-strip" w.story)
      "The star faces out on the stand."
    (in "unfold-strip" w.story)
      "The star is visible on the open strip."
    (in "fold-mistake" w.story)
      "The star is inside the fold; the outside of the folded strip is blank."
    True
      "The star is visible on the strip."))

(defn choice-state [w]
  (cond
    (in "choose-weave" w.story)
      "Ott chose a woven show, with the paper and ribbon crossing."
    (in "choose-turn" w.story)
      "Ott chose a turning show, with the star coming into view and disappearing."
    True
      "Ott has not chosen a show yet."))

(defn ribbon-place [w]
  (at-item w ribbon))

(defn notebook-state [w]
  (cond
    (or (in "turn-end" w.story) (in "weave-end" w.story))
      "Ott has his notebook again. He made his star drawing before the show."
    (in "record-star" w.story)
      "Ott opened his notebook on the board and drew the star there."
    True
      "Ott has his notebook. He has not drawn this star in it yet."))

(defn show-state [w]
  (cond
    (in "turn-end" w.story)
      "The turning show is finished. The star faces out on the stand."
    (in "weave-end" w.story)
      "The woven show is finished. The paper and ribbon cross on the frame."
    (in "thread-ribbon" w.story)
      "The paper and ribbon cross on the frame; the show is not finished yet."
    (in "stand-strip" w.story)
      "The paper is on the stand; the show is not finished yet."
    True
      "The show has not been set up yet."))

(setv story-type
  (connected-story
    "Ott and the Star That Turned"
    street.id
    "A paper star vanishes under Eva's hand. ‘Oh!’ says Ott, but the strip is still on the board. Eva has only just started to fold it, and already nobody can see the star. On Whitepath, Osman stops beside them with a curious smile. Ott holds his small red notebook; he had wanted to make a little show of the star."
    "Find out where the star went, then help Ott make a turning show or a woven show."
    {"turn-end" #("turning-star" "The star faces the street from its little stand.")
     "weave-end" #("woven-star" "The crossed paper and ribbon rest on the frame.")}
    #(
      (Beat "notice-star" "notice-star" ott.id
        "Ott points at the paper strip on the board. A blue star is on the face nearest you, with a blue line on either side. ‘I drew it for a show,’ he says softly. ‘I want people to see it, then wonder where it went.’ His fingers close around his red notebook. Osman bends a little to look without touching the paper."
        "Ott wants to make a show with his star."
        :pattern "notice the star with ?thing")

      (Beat "fold-mistake" "fold-mistake" eva.id
        "‘I can make it stand,’ Eva says. She folds one end of the strip over and slides it onto the little paper rest. The star disappears inside the fold. Eva blinks. ‘I meant to leave it on the outside.’ Ott leans close to the blank paper, then looks at her. The strip has moved; the star has not been cut off."
        "Eva folded the star inside and moved the strip to the rest."
        :after #("notice-star")
        :reveal #(#(strip rest))
        :pattern "watch the fold with ?thing")

      (Beat "peek-fold" "peek-fold" osman.id
        "Osman peers at the edge. ‘I thought it had fallen off,’ he says, ‘but there's blue between those two folds.’ He holds his hands behind his back while you look too. Through the small gap you can see a point of the star. Ott lets out a breath. Eva smiles at her mistake; she had folded the marked face inward."
        "Osman found blue inside the fold."
        :after #("fold-mistake")
        :pattern "peer at the fold with ?thing")

      (Beat "record-star" "record-star" ott.id
        "Ott places his notebook open on the board and draws a small blue star on a page. ‘Now I can remember which way I made the lines,’ he says. He turns the book so Eva can see, keeping his hand beside it. The notebook is his; he is showing the page, not lending the book. Osman says the drawing looks like a bright little window."
        "Ott opened his notebook on the board and drew the star."
        :after #("peek-fold")
        :reveal #(#(notebook.id board))
        :pattern "draw the star with ?thing")

      (Beat "unfold-strip" "unfold-strip" ott.id
        "‘You can open it,’ Ott tells you, pointing to the folded strip. You lift the folded end and lay the paper flat on the board. The whole blue star appears again, with its lines running out to either side. Ott touches the edge of his drawing, then points at the paper. ‘There! Same star, different place to look.’ Eva laughs."
        "The visitor opened the strip and moved it to the board."
        :after #("record-star")
        :reveal #(#(strip board))
        :pattern "open the folded paper with ?thing")

      (Beat "compare-faces" "compare-faces" osman.id
        "You and Osman compare the two faces of the strip. The back is plain; the star and lines are on the front. ‘A turn could hide it without a fold,’ he says. Ott tries looking from the other side of the board and sees only the back. Eva holds up a loose ribbon. ‘Or we could cross this with the paper and make another pattern.’"
        "Osman noticed that turning the strip hides its marked face."
        :after #("unfold-strip")
        :pattern "compare the faces with ?thing")

      (Beat "plan-show" "plan-show" eva.id
        "Eva sets out a little stand and a flat frame beside the board. ‘The stand can hold the paper up for a turn. On the frame, the paper and ribbon can cross,’ she says. Ott looks from one to the other. Osman wants to see the star come and go; Eva likes the crossed lines. Ott may choose. Neither plan has moved the strip yet."
        "Eva offered two ways to make the show."
        :after #("compare-faces")
        :pattern "plan the little show with ?thing")

      (Beat "choose-turn" "choose-turn" ott.id
        "‘Let's make it disappear and come back,’ Ott says. He points to the stand, then to Osman. ‘You can tell me when you see it.’ Eva puts down the ribbon and watches Ott practise a slow turn with his hand. The paper is still flat on the board. Ott wants the audience to have time to notice the blank side before the star returns."
        "Ott chose a turning show."
        :after #("plan-show") :group "show-choice"
        :pattern "choose the turning show with ?thing")

      (Beat "stand-strip" "stand-strip" ott.id
        "At Ott's invitation, you lift the strip and set it on the little stand, with the star toward the street. Its lower edge rests in a narrow slot. Ott crouches until his eyes are level with the paper. ‘I can see all five points,’ he says. Osman takes a place on the street side. Eva stands near Ott, ready to watch rather than fold."
        "The visitor moved the strip onto the stand with the star facing out."
        :after #("choose-turn")
        :reveal #(#(strip stand))
        :pattern "set the star upright with ?thing")

      (Beat "turn-blank" "turn-blank" osman.id
        "You turn the strip on the stand. The blank face comes toward Osman and the star faces away from him. ‘Gone!’ he says, then steps aside and finds it on the other face. Ott grins. ‘Don't tell the audience too soon.’ Eva notices that the paper stays upright through the turn. The strip remains on the stand, blank side toward the street."
        "The visitor turned the blank face toward the street."
        :after #("stand-strip")
        :pattern "turn the blank face to ?thing")

      (Beat "turn-star" "turn-star" ott.id
        "Ott counts softly, ‘One, two, three.’ On three, you turn the strip back. The star faces the street again. Osman gives a little clap, and Ott's quick smile grows. ‘That was just long enough,’ he says. He asks you to leave the star facing out for the start of the show, so the audience can see what they are about to lose."
        "The visitor turned the star back toward the street."
        :after #("turn-blank")
        :pattern "bring the star back for ?thing")

      (Beat "turn-end" "turn-end" ott.id
        "Ott takes up his notebook from the board and holds it against his side. ‘Ready, Osman? Look at the star.’ You turn the strip and turn it back at Ott's count. Osman watches the blank face, then claps when the blue returns. Eva gives Ott a bow. The paper stays on its stand, star facing out, while Ott holds his notebook."
        "Ott showed the turning star and took up his notebook."
        :after #("turn-star")
        :reveal #(#(notebook.id ott.id))
        :pattern "perform the turning star with ?thing")

      (Beat "choose-weave" "choose-weave" ott.id
        "Ott looks at the ribbon, then at the blue lines beside his star. ‘I'd like the lines to cross,’ he says. Eva's face lights up. Osman says he will be the audience for that too. Ott points to the flat frame, but leaves the paper on the board for now. He wants the star to remain visible among the crossed shapes."
        "Ott chose a woven show."
        :after #("plan-show") :group "show-choice"
        :pattern "choose the woven show with ?thing")

      (Beat "frame-strip" "frame-strip" ott.id
        "You carry the paper from the board to the flat frame and lay it across the opening. Ott watches the star as you settle the ends on the frame. ‘There, in the middle,’ he says. Eva puts the ribbon near one end of the paper but does not cross it yet. From his place opposite, Osman can see the blue lines on both sides."
        "The visitor moved the strip to the frame."
        :after #("choose-weave")
        :reveal #(#(strip frame))
        :pattern "lay the paper across with ?thing")

      (Beat "thread-ribbon" "thread-ribbon" eva.id
        "Eva shows you how to pass the ribbon over one end of the paper and under the other. You draw it through, and a red crossing appears beside each blue line. The middle stays open around the star. ‘Over, under,’ Eva says in her low voice. Ott follows the ribbon with one finger, not pulling it. Osman leans forward for a closer look."
        "The visitor threaded the ribbon across the paper on the frame."
        :after #("frame-strip")
        :reveal #(#(ribbon frame))
        :pattern "thread the ribbon with ?thing")

      (Beat "space-crossings" "space-crossings" eva.id
        "The first crossing is close to the star and the second is near the edge. Eva asks you to slide the ribbon a little. You do, and the two red spaces look more even. Ott points from one side to the other. ‘Now the star has room,’ he says. Eva nods. The ribbon and paper remain crossed on the flat frame."
        "The visitor spaced the crossed ribbon around the star."
        :after #("thread-ribbon")
        :pattern "space the crossings with ?thing")

      (Beat "weave-end" "weave-end" ott.id
        "Ott takes his notebook from the board and holds it open beside the frame. ‘Here's the star I drew, and here's the star in the crossing.’ Osman looks from the page to the paper. Eva points out the ribbon passing over and under. Ott closes the book against his side. The paper and ribbon stay together on the frame for the little show."
        "Ott showed the woven star and took up his notebook."
        :after #("space-crossings")
        :reveal #(#(notebook.id ott.id))
        :pattern "present the woven star with ?thing")

      (Beat "ask-star" "ask-star" ott.id
        "‘I made the points first,’ Ott says, drawing a star in the air with his finger. ‘Then I put the lines beside it. I thought a show needed something people could look for.’ He glances at Osman. ‘You looked very hard at the fold.’ Osman says he was glad to find even one blue point. Ott smiles at that."
        "Ott described how he drew the star."
        :after #("peek-fold")
        :pattern "ask ?thing how he drew the star")

      (Beat "ask-weave" "ask-weave" eva.id
        "Eva holds one finger above another, then changes their places. ‘Over and under can make a pattern even with only two strips,’ she says. ‘The crossing changes what you see at each edge.’ Ott copies the movement with his fingers. Eva laughs when his hands get tangled, and he tries again more slowly. She lets him find the movement himself."
        "Eva described making a pattern by crossing strips."
        :after #("plan-show")
        :pattern "ask ?thing about crossing lines")

      (Beat "ask-sight" "ask-sight" osman.id
        "‘When Eva folded it, I thought the star had fallen away,’ Osman says. ‘Then I saw the blue point between the folds. I had to change where I looked.’ He puts one hand beside his eye and turns his head. ‘A person on the other side may see something quite different.’ Ott tries the same movement and gives him a nod."
        "Osman described what he saw at the fold."
        :after #("peek-fold")
        :pattern "ask ?thing about his first look")

      (Beat "ask-book" "ask-book" ott.id
        "Ott describes his notebook with a small sweep of his hand. ‘It's red, and I can draw things in it so I can look at them again.’ He says the star drawing will remind him of the blue points and lines. Eva tells him she likes the little round edge of the book. Ott says he likes that it fits his hand."
        "Ott described his notebook and its star drawing."
        :after #("record-star")
        :pattern "ask ?thing about his notebook")
    )
    :rooms [street.id home.id]
    :closed [home.id]
    :cast {ott.id street.id eva.id street.id osman.id street.id}
    :props {notebook.id ott.id
            board street.id rest street.id strip board ribbon board
            stand street.id frame street.id}
    :local {
      board (Entity "feature" "the show board" #("board")
        "A small board with room for paper and a book.")
      rest (Entity "feature" "the paper rest" #("rest")
        "A low rest beside the show board.")
      strip (Entity "feature" "the star strip" #("strip" "paper")
        "A paper strip with a blue star and lines on one face and a plain back.")
      ribbon (Entity "feature" "the red ribbon" #("ribbon")
        "A loose red ribbon, narrow enough to cross the paper.")
      stand (Entity "feature" "the little stand" #("stand")
        "A small stand with a narrow slot for a strip of paper.")
      frame (Entity "feature" "the flat frame" #("frame")
        "A flat frame with an opening across its middle.")}
    :fixtures [notebook.id board rest strip ribbon stand frame]
    :open-holders {board "on" rest "on" stand "on" frame "on"}
    :aliases {ott.id #("ott") eva.id #("eva") osman.id #("osman")
              notebook.id #("notebook")}
    :answers {
      "where is otts notebook" notebook-place
      "where is the star strip" strip-place
      "where is the ribbon" ribbon-place
      "can i see the star" star-state
      "which show did ott choose" choice-state
      "what is in the notebook" notebook-state
      "what is on show" show-state}
    :village v))

(setv common
  #("notice the star with ott"
    "watch the fold with eva"
    "peer at the fold with osman"
    "draw the star with ott"
    "open the folded paper with ott"
    "compare the faces with osman"
    "plan the little show with eva"))

(setv walkthroughs
  {"turn-end"
    (+ common #("choose the turning show with ott"
                "set the star upright with ott"
                "turn the blank face to osman"
                "bring the star back for ott"
                "perform the turning star with ott"))
   "weave-end"
    (+ common #("choose the woven show with ott"
                "lay the paper across with ott"
                "thread the ribbon with eva"
                "space the crossings with eva"
                "present the woven star with ott"))})

(setv optional-walkthroughs
  {"turn-end"
    (+ common #("ask ott how he drew the star"
                "ask eva about crossing lines"
                "ask osman about his first look"
                "ask ott about his notebook"
                "choose the turning show with ott"
                "set the star upright with ott"
                "turn the blank face to osman"
                "bring the star back for ott"
                "perform the turning star with ott"))
   "weave-end"
    (+ common #("ask ott how he drew the star"
                "ask eva about crossing lines"
                "ask osman about his first look"
                "ask ott about his notebook"
                "choose the woven show with ott"
                "lay the paper across with ott"
                "thread the ribbon with eva"
                "space the crossings with eva"
                "present the woven star with ott"))})
