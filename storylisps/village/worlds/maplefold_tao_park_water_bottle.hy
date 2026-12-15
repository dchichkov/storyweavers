"A small surprise takes two hands and a little less information."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      bottle (v.fact "tao-park-water-bottle")
      tao (v.fact "tao-park")
      sami (v.fact "sami-park")
      lise (v.fact "lise-clay")
      home (v.fact "maplefold-27-elm-turn")
      road (v.fact "elm-turn")
      board "tao-surprise-board"
      patch "tao-surprise-patch"
      picture "tao-surprise-picture"
      envelope "tao-surprise-envelope"
      flap "tao-surprise-flap")

(assert (= (bottle.one "owner") tao.id))
(assert (and (= (bottle.attribute "base") "steel")
             (= (bottle.attribute "loan") "ask")
             (bottle.allowed? "shift" tao.id)))
(assert (and (= (get tao.fields "pronouns") "he")
             (= (get lise.fields "pronouns") "she")
             (= (get sami.fields "pronouns") "he")))
(assert (and (= (home.one "street") road.id)
             (= (get home.fields "access") "family")))
(assert (and (= (road.attribute "access") "open")
             (in sami.id (tao.targets "parent"))))

(setv entry-room road.id
      anchor-facts #("tao-park-water-bottle" "tao-park" "sami-park"
                     "lise-clay" "maplefold-27-elm-turn" "elm-turn"))

(defn bottle-place [w]
  (at-item w bottle.id))

(defn picture-place [w]
  (setv place (.get w.positions picture))
  (cond
    (and (= place board) (= (.get w.positions bottle.id) board))
      "The picture is on the board, under Tao's bottle. Its face is covered."
    (and (= place envelope) (= (.get w.positions flap) envelope))
      "The picture is in the envelope, under its folded flap."
    True (at-item w picture)))

(defn lise-knowledge [w]
  (if (in "tell-size" w.story)
    "Lise knows it is a picture for Sami, and how much paper needs covering. Tao hasn't told her what is drawn."
    "Lise has seen the face-down paper, but hasn't been told what it is or whom it is for."))

(defn picture-history [w]
  (cond
    (in "tuck-picture" w.story)
      "The paper blew off the board. Lise stopped it, folded it, and tucked it into the envelope."
    (in "fold-picture" w.story)
      "The paper blew off the board. Lise stopped it and folded it."
    (in "slide-picture" w.story)
      "The paper blew off the board. Lise stopped it and slid it back onto the board."
    (in "slip" w.story)
      "The paper blew off the board. Tao's bottle stayed on the board."
    True "Tao has laid the paper face down on the board. It hasn't blown away."))

(defn tao-plan [w]
  (cond
    (in "choose-envelope" w.story)
      "Tao chose the envelope. He wants Sami to see the picture later."
    (in "choose-bottle" w.story)
      "Tao chose to cover the picture with his bottle. He wants Sami to see it later."
    (in "compare" w.story)
      "Tao is deciding between his bottle and the envelope. He wants Sami to see the picture later."
    True "Tao wants to keep a picture for Sami as a surprise."))

(defn picture-cover [w]
  (setv place (.get w.positions picture))
  (cond
    (and (= place board) (= (.get w.positions bottle.id) board))
      "Tao's bottle covers the picture on the board."
    (and (= place envelope) (= (.get w.positions flap) envelope))
      "The folded flap covers the picture in the envelope."
    (= place lise.id)
      "Lise is holding the folded picture."
    True "Neither the bottle nor the envelope flap is covering the picture."))

(setv story-type
  (connected-story
    "Tao's Bottle and the Face Down Picture"
    road.id
    "A sheet lifts at one corner on Elm Turn. Tao is trying to hold it face down on a low board while he reaches for his cream water bottle. ‘Not yet!’ he says. Lise, his neighbour, is close enough to help, but she can't tell what he wants her to do. Tao has said in a whisper that the sheet is a surprise for Sami. Sami isn't here."
    "Help Tao and Lise keep the picture for Sami without letting it blow away."
    {"board-end" #("picture-under-bottle"
                   "The picture stays under Tao's bottle until he is ready to show Sami.")
     "envelope-end" #("picture-in-envelope"
                      "The picture stays in its envelope until Tao is ready to show Sami.")}
    #(
      (Beat "warn" "warn-edge" tao.id
        "You point to the corner lifting beside Tao's hand. ‘That side,’ you say. Tao catches it with his little finger and gives you a quick smile. ‘I thought I had all of it.’ Lise steps closer, then stops when Tao turns the paper face down again. ‘Tell me where you need a hand,’ she says in her low voice."
        "You warned Tao about the lifting edge."
        :pattern "warn ?thing about the edge")

      (Beat "slip" "steady-paper" tao.id
        "Tao sets his bottle across the end of the board, thinking it will hold the paper. The bottle lands just beyond the sheet. A puff of air lifts the paper, and it slides onto a clear patch of pavement. The bottle stays on the board. ‘Oh, I missed it,’ Tao says. Lise puts out a foot before the sheet can travel farther."
        "Tao missed the paper; it slid to the pavement."
        :after #("warn")
        :reveal #(#(bottle.id board) #(picture patch))
        :pattern "steady the paper with ?thing")

      (Beat "stop" "stop-paper" lise.id
        "You ask Lise to keep the paper from moving while Tao thinks. She rests the edge of her boot against a blank corner, not on the drawing. The paper stays face down on the pavement. ‘I can hold this much,’ she says. ‘But if you want me to move it, I need to know which way it can go.’ Tao takes a breath."
        "Lise stopped the paper at the patch."
        :after #("slip")
        :pattern "stop the paper with ?thing")

      (Beat "need" "learn-need" lise.id
        "Lise points from the paper to the board. ‘Is it one sheet? Can it be folded? Does the top need to stay hidden?’ Her boot remains beside the corner. ‘I don't need to see what's on it. I do need enough to keep it from opening in my hands.’ Tao looks relieved, then looks at you. He is still thinking about what to say."
        "Lise asked for the size and handling information."
        :after #("stop")
        :pattern "ask ?thing what she needs")

      (Beat "clue" "offer-clue" tao.id
        "You suggest telling Lise about the paper without showing her the picture. Tao nods. ‘Yes. It's for Sami, but she doesn't have to see it before he does.’ He holds one hand over his eyes for a moment and laughs at himself. ‘That won't help the paper, will it?’ He agrees that you can tell Lise what kind of thing she is helping with."
        "Tao agreed to share a limited clue."
        :after #("need")
        :pattern "offer a clue to ?thing")

      (Beat "tell-size" "tell-size" lise.id
        "You tell Lise that the sheet is a picture for Sami, and show her its size with your hands. It can be folded once, Tao adds, but he wants the drawing kept out of sight. Lise nods. ‘That's enough for me.’ She looks at the board and at the empty envelope beside it, not at the face of the paper."
        "Lise learned the size and purpose without seeing the drawing."
        :after #("clue")
        :pattern "tell ?thing the size")

      (Beat "test" "test-board" lise.id
        "Lise asks Tao to lift his bottle so she can see the board's edge. He picks it up himself. She runs a finger along the board and finds the narrow place where he set the bottle before. ‘There was wood under it, but no paper,’ she says. Tao tries the position with an empty hand and sees the difference. The picture remains by Lise's boot."
        "Tao lifted his bottle; Lise found why the first attempt failed."
        :after #("tell-size")
        :reveal #(#(bottle.id tao.id))
        :pattern "test the board with ?thing")

      (Beat "compare" "weigh-choices" tao.id
        "Tao holds the bottle while Lise points out two ways. She can slide the sheet back onto the board for him to cover, or fold it once and tuck it into the envelope. ‘The board keeps it flat,’ Tao says. ‘The envelope keeps it together if I have to move it.’ He looks at you. Neither has touched the paper yet."
        "Tao considered a flat picture or a folded one."
        :after #("test")
        :pattern "weigh the choices with ?thing")

      (Beat "choose-bottle" "choose-bottle" tao.id
        "‘Let's keep it flat,’ Tao says. He holds his bottle ready, but doesn't set it down. Lise shifts her boot a little and waits for a signal before moving the sheet. You point to the broad part of the board rather than the narrow end. Tao follows your finger. ‘There. This time I'll make sure the paper is underneath first.’"
        "Tao chose the board; the picture has not moved yet."
        :after #("compare")
        :group "picture-choice"
        :pattern "choose the bottle with ?thing")

      (Beat "slide-picture" "slide-picture" lise.id
        "At your signal, Lise slides the sheet from the pavement onto the broad part of the board. She keeps the drawing face down. Tao watches the near edge rather than the bottle in his hand. ‘A little farther,’ he says, and she nudges the paper until he can reach its middle. The bottle is still in his hand."
        "Lise returned the picture to the board."
        :after #("choose-bottle")
        :reveal #(#(picture board))
        :pattern "slide the picture with ?thing")

      (Beat "set-bottle" "set-bottle" tao.id
        "Tao lowers his bottle onto the middle of the face-down sheet. This time the cream steel rests on paper, not just wood. He lets go slowly. The corners of the sheet lift a little, but its middle stays under the bottle. ‘That looks better,’ Lise says. Tao points out the difference between the first place and this one, then steps back."
        "Tao set his bottle on the picture."
        :after #("slide-picture")
        :reveal #(#(bottle.id board))
        :pattern "set the bottle with ?thing")

      (Beat "check-edge" "check-edge" lise.id
        "Lise looks along the board without lifting the bottle. The paper is held at its middle, and none of the drawing shows. She touches the board beside one corner and lets the air move her sleeve. ‘It stayed that time,’ she says. Tao smiles, though he keeps watching the corners. The picture is still flat beneath his bottle."
        "Lise checked the covered picture without moving it."
        :after #("set-bottle")
        :pattern "check the covered edge with ?thing")

      (Beat "board-end" "leave-board" tao.id
        "Tao leaves the bottle where he placed it. ‘I'll show Sami when he comes back,’ he says. He moves beside the board, where he can watch the corners, and gives Lise a quick smile. ‘You helped without seeing it.’ Lise smiles back. ‘I know how big the surprise is. That's all I need for now.’"
        "Tao kept the flat picture under his bottle."
        :after #("check-edge")
        :pattern "leave the flat surprise with ?thing")

      (Beat "choose-envelope" "choose-envelope" tao.id
        "Tao looks at the envelope and then at the sheet. ‘I'd rather fold it once. I might need to move it before Sami gets here.’ Lise waits with her boot by the corner. Tao has chosen the envelope, but the paper is still on the pavement. He shows her where the fold can go without showing her the drawing."
        "Tao chose the envelope; the picture has not moved yet."
        :after #("compare")
        :group "picture-choice"
        :pattern "choose the envelope with ?thing")

      (Beat "fold-picture" "fold-picture" lise.id
        "You point to the line Tao showed Lise. She lifts the sheet by its blank edges and folds it once, keeping the drawing inside. The paper gives a soft crackle. She holds it between both hands, away from the moving air. ‘Like that?’ she asks. Tao checks the outside of the fold and nods. The envelope is still empty."
        "Lise folded and now holds the picture."
        :after #("choose-envelope")
        :reveal #(#(picture lise.id))
        :pattern "fold the picture with ?thing")

      (Beat "open-envelope" "open-envelope" tao.id
        "Tao bends beside the envelope and holds its mouth open against the pavement. He keeps his bottle in his other hand. ‘I thought the fold would be too big,’ he says. Lise holds the folded paper next to the opening, without putting it in yet. There is room. You point to the corner that should go in first."
        "Tao held the envelope open for the folded picture."
        :after #("fold-picture")
        :pattern "open the envelope with ?thing")

      (Beat "tuck-picture" "tuck-picture" lise.id
        "Lise eases the folded paper into the envelope, corner first. Tao lets the mouth close, and she folds the flap over it. The drawing is covered; only the outside of the envelope shows. ‘Now I can carry it later without the fold opening,’ Tao says. He leaves the envelope on the pavement for the moment and keeps hold of his bottle."
        "Lise tucked the picture into the covered envelope."
        :after #("open-envelope")
        :reveal #(#(picture envelope) #(flap envelope))
        :pattern "tuck the picture with ?thing")

      (Beat "return-bottle" "return-bottle" tao.id
        "Tao places his bottle on the board, this time without trying to use it as a weight for the picture. He taps its gray trim with one finger. ‘You nearly had a different job,’ he tells it. Lise laughs. The covered envelope remains on the pavement beside the board, and the folded picture stays inside it."
        "Tao returned his bottle to the board."
        :after #("tuck-picture")
        :reveal #(#(bottle.id board))
        :pattern "return the bottle with ?thing")

      (Beat "envelope-end" "leave-envelope" tao.id
        "Tao crouches beside the envelope, ready to pick it up when he goes to meet Sami. ‘I thought I had to hide everything to keep the surprise,’ he says. ‘The size was all right to tell.’ Lise points to the folded flap. ‘And I still haven't seen the drawing.’ Tao gives her a quick smile and leaves it closed."
        "Tao kept the folded picture inside its envelope."
        :after #("return-bottle")
        :pattern "leave the folded surprise with ?thing")

      (Beat "why-surprise" "ask-surprise" tao.id
        "Tao says he made the picture for Sami and wants to give it to him himself. ‘I want to see his face when he opens it,’ he says. He doesn't say what he drew. Lise turns her head away from the paper and makes a great show of looking up the street. Tao laughs. ‘You don't have to close your eyes.’"
        "Tao explained why he wants to give Sami the picture himself."
        :after #("clue")
        :pattern "ask ?thing about the surprise")

      (Beat "earlier-slip" "ask-slip" lise.id
        "‘I saw the bottle land on the wood,’ Lise says. ‘Then the sheet went the other way. For a moment I thought Tao had caught it.’ She shows you the width of the bare end of the board between her fingers. ‘It was an easy place to miss.’ She doesn't say that the paper is there now; she is describing what she saw earlier."
        "Lise described the earlier miss."
        :after #("slip")
        :pattern "ask ?thing about the miss")

      (Beat "bottle-story" "ask-bottle" tao.id
        "Tao says he brought his water bottle from its shelf at home. It is light enough for him to lift with one hand, and the cream side is plain. ‘I was thinking about keeping the paper down, not about having a drink,’ he says. He turns his empty hand over to show how he reached for it during his first attempt."
        "Tao explained why he reached for his bottle."
        :after #("slip")
        :pattern "ask ?thing about his bottle")
      )
    :rooms [road.id home.id]
    :closed [home.id]
    :cast {tao.id road.id lise.id road.id}
    :props {bottle.id tao.id
            board road.id
            patch road.id
            picture board
            envelope road.id
            flap None}
    :local {board (Entity "feature" "the low board" #("board")
                    "A low wooden board with a broad middle and a narrow end.")
            patch (Entity "feature" "the clear patch" #("patch")
                    "A clear patch of pavement beside the board.")
            picture (Entity "feature" "the picture" #("paper" "sheet")
                      "A sheet of paper with a drawing on one side.")
            envelope (Entity "feature" "the envelope" #("envelope")
                       "A paper envelope beside the board.")
            flap (Entity "feature" "the folded flap" #("flap")
                   "The flap of the envelope, folded over its opening.")}
    :fixtures [bottle.id board patch picture envelope flap]
    :open-holders {board "on" patch "on" envelope "in"}
    :holder-covers {board bottle.id envelope flap}
    :aliases {tao.id #("tao") lise.id #("lise") bottle.id #("bottle")}
    :answers {"where is taos bottle" bottle-place
              "where is the picture" picture-place
              "what does lise know" lise-knowledge
              "what happened to the picture" picture-history
              "what is tao planning" tao-plan
              "what covers the picture" picture-cover}
    :village v))

(setv common
  #("warn tao about the edge"
    "where is the picture"
    "where is taos bottle"
    "steady the paper with tao"
    "where is the picture"
    "where is taos bottle"
    "stop the paper with lise"
    "ask lise what she needs"
    "offer a clue to tao"
    "what does lise know"
    "tell lise the size"
    "what does lise know"
    "test the board with lise"
    "where is taos bottle"
    "weigh the choices with tao"))

(setv board-route
  #("choose the bottle with tao"
    "what is tao planning"
    "where is the picture"
    "slide the picture with lise"
    "where is the picture"
    "set the bottle with tao"
    "where is the picture"
    "what covers the picture"
    "check the covered edge with lise"
    "leave the flat surprise with tao"))

(setv envelope-route
  #("choose the envelope with tao"
    "what is tao planning"
    "where is the picture"
    "fold the picture with lise"
    "where is the picture"
    "open the envelope with tao"
    "tuck the picture with lise"
    "where is the picture"
    "what covers the picture"
    "return the bottle with tao"
    "where is taos bottle"
    "leave the folded surprise with tao"))

(setv walkthroughs
  {"board-end" (+ common board-route)
   "envelope-end" (+ common envelope-route)})

(setv optional-talk
  #("ask tao about the surprise"
    "ask lise about the miss"
    "ask tao about his bottle"
    "what happened to the picture"))

(setv optional-walkthroughs
  {"board-end" (+ common optional-talk board-route)
   "envelope-end" (+ common optional-talk envelope-route)})
