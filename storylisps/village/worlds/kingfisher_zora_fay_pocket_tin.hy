"Zora and Eli find another way to fold a strip for her pocket tin."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      tin (v.fact "zora-fay-pocket-tin")
      zora (v.fact "zora-fay")
      eli (v.fact "eli-fay")
      home (v.fact "kingfisher-27-dock-end")
      road (v.fact "dock-end")
      paper "tin-lesson-paper"
      patch "tin-lesson-patch"
      board "tin-lesson-board"
      rail "tin-lesson-rail"
      mat "tin-lesson-mat"
      sample "tin-lesson-sample")

(assert (and (= (tin.one "owner") zora.id)
             (tin.allowed? "shift" zora.id)
             (tin.allowed? "lend" zora.id)))
(assert (and (= (tin.attribute "base") "tin")
             (= (tin.attribute "shape") "oval")
             (= (tin.attribute "loan") "ask")))
(assert (and (= (get zora.fields "pronouns") "she")
             (= (get eli.fields "pronouns") "he")
             (in zora.id (eli.targets "parent"))))
(assert (and (= (get home.fields "access") "family")
             (= (home.one "street") road.id)
             (= (tin.one "kept-at") home.id)))
(assert (= (road.attribute "access") "open"))

(setv entry-room road.id
      anchor-facts #("zora-fay-pocket-tin" "zora-fay" "eli-fay"
                     "kingfisher-27-dock-end" "dock-end"))

(defn paper-place [w] (at-item w paper))
(defn tin-place [w] (at-item w tin.id))
(defn sample-place [w] (at-item w sample))

(defn paper-shape [w]
  (cond
    (in "crease-paper" w.story)
      "The strip has a fold across it, made along Eli's line."
    (in "smooth-paper" w.story)
      "The strip is flat again, though a little mark remains at one corner."
    (in "first-try" w.story)
      "One corner of the strip is bent from Zora's first try."
    True "The strip is flat."))

(defn teacher-state [w]
  (cond
    (in "invite-teacher" w.story)
      "Eli is teaching. Zora is trying his way, and you can help them."
    (in "hear-eli" w.story)
      "Eli has an idea, but Zora hasn't asked him to teach it yet."
    True "Zora is trying to fit the strip into her tin. Eli is watching."))

(defn first-try-state [w]
  (if (in "first-try" w.story)
    "Zora tried to press the strip into the tin with its lid. The corner bent and the strip fell. That was what happened then; ask where the paper is to find it now."
    "Zora is about to try pressing the strip into the tin with its lid."))

(defn choice-state [w]
  (cond
    (in "tuck-paper" w.story)
      "The folded strip is in Zora's open tin."
    (in "smooth-paper" w.story)
      "The strip has been smoothed on the rail."
    (in "choose-fold" w.story)
      "Zora chose Eli's fold. The choice itself did not move the strip."
    (in "choose-flat" w.story)
      "Zora chose to keep the strip flat. The choice itself did not move it."
    (in "weigh-lesson" w.story)
      "Eli has offered a fold for the tin or a flat place on the rail."
    True "Eli has not offered the two ways yet."))

(setv story-type
  (connected-story
    "The Corner That Wouldn't Fold"
    road.id
    "Zora Fay is halfway through closing her small green pocket tin on a strip of paper. The paper sticks out under the lid. Eli watches her hands, his own left hand open as if he wants to show her something. A little board, a low rail and a mat are beside them on the paving of Dock End. Zora brought her tin from its shelf at home. She wants to keep the strip where she can find it."
    "Give Eli a turn at teaching and help Zora find a place for her strip."
    {"fold-end" #("strip-in-tin" "The folded strip rests inside Zora's open tin on the board.")
     "flat-end" #("strip-on-rail" "The strip rests flat on the rail, and Zora's tin is on the mat.")}
    #(
      (Beat "hear-eli" "hear-eli" zora.id
        "‘Just a little push,’ Zora says. Her thumb is on the lid, and the end of the strip is still outside. Eli draws a short line in the air with his finger. ‘I know a way,’ he says, so quietly that Zora doesn't hear him. You catch his eye. He looks at the paper, then at you, waiting to see what she will try."
        "Eli has an idea while Zora prepares to press the lid."
        :pattern "hear eli with ?thing")

      (Beat "first-try" "first-try" zora.id
        "Zora presses the lid down on the strip. It won't close. The paper slips from her hand, catches on the rounded edge and falls to the paving with one corner bent. ‘Oh! I thought the lid would make the fold for me.’ Eli crouches beside the strip, but doesn't pick it up. Zora keeps hold of her tin and looks at the little bent corner."
        "Zora's first try failed; the strip fell with a bent corner."
        :after #("hear-eli")
        :reveal #(#(paper patch))
        :pattern "watch the try with ?thing")

      (Beat "invite-teacher" "invite-teacher" eli.id
        "You ask Eli to show Zora his idea. He looks up at her before he speaks. ‘Can I be the teacher this time?’ Zora smiles. ‘Please. I was going to make the tin do all the work.’ Eli points at the bent corner. ‘That bit went the wrong way. We need a line first.’ He waits for Zora to come close enough to see."
        "Eli takes a turn as teacher after seeing Zora's mistake."
        :after #("first-try")
        :pattern "invite ?thing to teach")

      (Beat "hear-crease" "hear-crease" eli.id
        "Eli holds his left hand flat and draws a line across it with one finger. ‘Not at the very end. Across here, then bring the ends together.’ Zora copies him in the air. ‘Like closing a book?’ she asks. ‘A little book,’ Eli says. ‘But we can leave it flat too, if you want to read the whole thing at once.’"
        "Eli shows Zora where a fold could go."
        :after #("invite-teacher")
        :pattern "hear the crease from ?thing")

      (Beat "lift-paper" "lift-paper" eli.id
        "At Eli's direction, you lift the strip from the clear patch and lay it on the little board. The paper gives a dry rustle. Zora leans over without putting the tin on top of it. Eli points to the bent corner again. ‘We can work around that. It doesn't have to be perfect.’ The strip is on the board, within reach of all three of you."
        "The visitor moved the strip from the paving to the board."
        :after #("hear-crease")
        :reveal #(#(paper board))
        :pattern "lift the paper with ?thing")

      (Beat "weigh-lesson" "weigh-lesson" eli.id
        "Eli points first to the tin, then to the low rail. ‘Fold it across and it can go in the tin. Or smooth it and leave it on the rail while we read it.’ Zora rubs her thumb along the round edge of the tin. ‘I want to see both ways in my head before I choose.’ Eli lets her look. Neither he nor Zora moves the strip."
        "Eli offered a fold for the tin and a flat place on the rail."
        :after #("lift-paper")
        :pattern "weigh the lesson with ?thing")

      (Beat "choose-fold" "choose-fold" zora.id
        "‘The fold, please,’ Zora says. ‘I want the strip inside my tin.’ Eli nods and holds his finger above the board, not quite touching the paper. ‘Then I'll show you the line again.’ Zora keeps the tin in her hand. The strip stays where you laid it; choosing the fold has not folded it or moved it into the tin."
        "Zora chose the fold; the paper and tin have not moved."
        :after #("weigh-lesson")
        :group "paper-choice"
        :pattern "choose the fold with ?thing")

      (Beat "crease-paper" "crease-paper" eli.id
        "Eli shows the line once more. You hold one end of the strip while Zora brings the other end across. ‘A little less,’ Eli says, and she draws it back until the ends meet. She presses the fold with a finger. This time the paper stays on the board. Zora lifts her hand and grins at the neat edge. ‘You saw what I missed.’"
        "Zora folded the strip along Eli's line."
        :after #("choose-fold")
        :pattern "make the crease with ?thing")

      (Beat "set-tin-board" "set-tin-board" zora.id
        "Zora opens her hand and sets her own tin on the board beside the folded strip. Its green surface is dull in the soft light. She lifts the lid so the inside is open to view. ‘I kept trying to do everything at once,’ she says. Eli points to the open tin, then to the strip. The strip has not gone inside yet."
        "Zora placed her open tin on the board."
        :after #("crease-paper")
        :reveal #(#(tin.id board))
        :pattern "set the tin beside the fold with ?thing")

      (Beat "tuck-paper" "tuck-paper" eli.id
        "Eli asks you to lift the folded strip by its ends. You lower it into Zora's open tin, and it fits without the lid pressing on it. A little of the paper is visible over the edge. Zora watches rather than reaching across your hands. ‘There,’ Eli says, almost in a whisper. Zora answers just as softly, ‘I can see it.’"
        "The visitor placed the folded strip inside Zora's tin."
        :after #("set-tin-board")
        :reveal #(#(paper tin.id))
        :pattern "tuck the fold inside with ?thing")

      (Beat "fold-end" "fold-end" zora.id
        "Zora bends to look into the open tin. ‘I can find it, and I can lift it out when I want the whole thing,’ she says. She leaves the tin on the board for now. Eli shows her the little book shape with his hands again, and this time she answers by making the shape herself. His quick smile is wider than his voice."
        "Zora can find the folded strip in her open tin."
        :after #("tuck-paper")
        :pattern "finish the folded lesson with ?thing")

      (Beat "choose-flat" "choose-flat" zora.id
        "‘Flat, please,’ Zora says. ‘I want to read all of it without opening a fold.’ Eli nods toward the rail. ‘Then I'll show you how to smooth that corner.’ Zora keeps her tin in her hand, and the strip remains on the board. Eli doesn't move it merely because she has chosen; he waits for you both to be ready."
        "Zora chose the flat strip; the paper and tin have not moved."
        :after #("weigh-lesson")
        :group "paper-choice"
        :pattern "choose the flat strip with ?thing")

      (Beat "smooth-paper" "smooth-paper" eli.id
        "Eli shows you how to ease the bent corner back with a fingertip. You carry the strip to the low rail and smooth it there while Zora holds the other end. The corner lies flat, although a little mark remains. ‘Don't rub it too hard,’ Eli says. Zora lifts her finger and looks down the length of the strip. Nothing is hidden by a fold."
        "The visitor moved and smoothed the strip on the rail."
        :after #("choose-flat")
        :reveal #(#(paper rail))
        :pattern "smooth the strip on the rail with ?thing")

      (Beat "set-tin-mat" "set-tin-mat" zora.id
        "Zora sets her tin on the mat beside the board, leaving the rail for the strip. ‘It doesn't have to hold the paper today,’ she says. She opens the lid and looks at the space inside, then lets Eli see it too. The tin stays on the mat. The strip stays flat on the rail, where the three of you can read it."
        "Zora placed her open tin on the mat."
        :after #("smooth-paper")
        :reveal #(#(tin.id mat))
        :pattern "rest the tin on the mat with ?thing")

      (Beat "read-flat" "read-flat" eli.id
        "Eli runs a finger beside the strip, not over the words. Zora reads it from end to end, then goes back to the little mark at the corner. ‘I can see the whole thing,’ she says. Eli shows her the light touch he used to smooth it. She tries the same touch on the rail beside the paper, and he gives a small nod."
        "Eli showed a light touch and Zora read the flat strip."
        :after #("set-tin-mat")
        :pattern "read the flat strip with ?thing")

      (Beat "flat-end" "flat-end" eli.id
        "‘That worked too,’ Zora says. Eli looks pleased. He points out the corner once more, and she follows his finger without pressing it down. The strip remains on the rail, its whole length visible. Her open tin is on the mat. ‘You can show me the little book another time,’ she tells him. ‘I want to learn that one as well.’"
        "The flat strip remains visible on the rail."
        :after #("read-flat")
        :pattern "finish the flat lesson with ?thing")

      (Beat "ask-wish" "ask-wish" zora.id
        "‘I wrote a few words I want to keep close,’ Zora says. ‘Sometimes I can find a thing better if it has one place of its own.’ She taps her pocket, then smiles at Eli. ‘I thought I knew how to make the paper fit. I'm glad he had another idea.’ She doesn't say that choosing a place will keep the paper there forever."
        "Zora explained why she wants a place for her strip."
        :after #("invite-teacher")
        :pattern "ask ?thing why the strip matters")

      (Beat "ask-pressure" "ask-pressure" eli.id
        "Eli puts his hands together and presses his fingertips lightly. ‘If you push the corner, it goes wherever it wants,’ he says. ‘If you make a line across first, you can see where it will go.’ He looks at Zora. ‘Or you can smooth it instead.’ His voice is low, but he keeps his hands where both of you can see."
        "Eli explained the difference between a pushed corner and a line."
        :after #("invite-teacher")
        :pattern "ask ?thing about the corner")

      (Beat "show-sample" "show-sample" eli.id
        "Eli takes a small square of spare paper from his pocket and sets it on the mat. ‘This one can be the learner too,’ he says. Zora laughs. He shows you a faint line across the square, made before he came outside. The square is separate from Zora's strip; Eli leaves it on the mat so you can look at it."
        "Eli placed his spare paper square on the mat."
        :after #("invite-teacher")
        :reveal #(#(sample mat))
        :pattern "invite ?thing to show a sample")

      (Beat "turn-sample" "turn-sample" eli.id
        "Eli asks you to turn his spare square over on the mat. The line can still be felt on the other side. Zora touches it with one finger. ‘I was watching the lid, not the paper,’ she says. Eli folds his hands rather than folding the square again. He lets you have time to feel the line before he speaks."
        "The visitor turned Eli's square and felt its line."
        :after #("show-sample")
        :pattern "turn the sample with ?thing")

      (Beat "ask-tin" "ask-tin" zora.id
        "Zora tells you the small oval tin is hers. She likes its plain green face and the way its rounded edge sits in her hand. ‘Ask me if you want to borrow it,’ she says. Eli points out the seam, and Zora lets him look closely. She says the tin usually has a place on a shelf at home; it came outside with her today."
        "Zora described her tin and its usual shelf."
        :after #("first-try")
        :pattern "ask ?thing about her tin")
    )
    :rooms [road.id home.id]
    :closed [home.id]
    :cast {zora.id road.id eli.id road.id}
    :props {tin.id zora.id
            paper zora.id
            patch road.id
            board road.id
            rail road.id
            mat road.id
            sample None}
    :local {paper (Entity "feature" "the paper strip" #("paper" "strip")
                   "A narrow strip of paper with words on it.")
            patch (Entity "feature" "the clear patch" #("patch")
                   "A clear patch of paving beside the board.")
            board (Entity "feature" "the little board" #("board")
                   "A little board with a flat surface.")
            rail (Entity "feature" "the low rail" #("rail")
                  "A low rail with a flat top.")
            mat (Entity "feature" "the small mat" #("mat")
                 "A small mat beside the board.")
            sample (Entity "feature" "Eli's paper square" #("square" "sample")
                    "A small square of spare paper with a line across it.")}
    :fixtures [tin.id paper patch board rail mat sample]
    :open-holders {patch "on" board "on" rail "on" mat "on" tin.id "in"}
    :aliases {zora.id #("zora") eli.id #("eli") tin.id #("tin" "pocket tin")}
    :answers {"where is the paper" paper-place
              "where is the tin" tin-place
              "where is the sample" sample-place
              "what shape is the paper" paper-shape
              "who is teaching" teacher-state
              "what happened on the first try" first-try-state
              "what did zora choose" choice-state}
    :village v))

(setv common
  #("hear eli with zora"
    "where is the paper"
    "what shape is the paper"
    "watch the try with zora"
    "where is the paper"
    "what shape is the paper"
    "invite eli to teach"
    "hear the crease from eli"
    "where is the paper"
    "lift the paper with eli"
    "where is the paper"
    "weigh the lesson with eli"))

(setv fold-route
  #("choose the fold with zora"
    "what did zora choose"
    "what shape is the paper"
    "make the crease with eli"
    "what shape is the paper"
    "where is the tin"
    "set the tin beside the fold with zora"
    "where is the tin"
    "where is the paper"
    "tuck the fold inside with eli"
    "where is the paper"))

(setv flat-route
  #("choose the flat strip with zora"
    "what did zora choose"
    "where is the paper"
    "what shape is the paper"
    "smooth the strip on the rail with eli"
    "where is the paper"
    "what shape is the paper"
    "where is the tin"
    "rest the tin on the mat with zora"
    "where is the tin"
    "read the flat strip with eli"))

(setv extra
  #("ask zora why the strip matters"
    "ask eli about the corner"
    "where is the sample"
    "invite eli to show a sample"
    "where is the sample"
    "turn the sample with eli"
    "ask zora about her tin"))

(setv walkthroughs
  {"fold-end" (+ common fold-route #("finish the folded lesson with zora"))
   "flat-end" (+ common flat-route #("finish the flat lesson with eli"))})

(setv optional-walkthroughs
  {"fold-end" (+ common fold-route extra #("finish the folded lesson with zora"))
   "flat-end" (+ common flat-route extra #("finish the flat lesson with eli"))})
