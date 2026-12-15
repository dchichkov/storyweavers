"A paper fold surprises Danny and Lee on Birch Walk."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      notebook (v.fact "danny-bell-notebook")
      danny (v.fact "danny-bell")
      lee (v.fact "lee-bell")
      home (v.fact "birchfield-21-birch-walk")
      street (v.fact "birch-walk")
      road (v.fact "kite-rise"))

(assert (= (notebook.one "owner") danny.id))
(assert (and (notebook.allowed? "shift" danny.id)
             (= (notebook.attribute "base") "paper")))
(assert (and (= (get danny.fields "pronouns") "he")
             (= (get lee.fields "pronouns") "they")))
(assert (and (= (get home.fields "access") "family")
             (= (home.one "street") street.id)))
(assert (and (= (street.attribute "access") "open")
             (in road.id (street.targets "joins"))))

(setv entry-room street.id
      anchor-facts #("danny-bell-notebook" "danny-bell" "lee-bell"
                     "birchfield-21-birch-walk" "birch-walk" "kite-rise")
      tray "bell-fold-tray"
      board "bell-fold-board"
      near-mark "bell-fold-near-mark"
      far-mark "bell-fold-far-mark"
      tent "bell-fold-tent"
      tip "bell-fold-paper-end"
      fleck "bell-fold-fleck"
      flat "bell-fold-flat-strip")

(defn notebook-place [w]
  (at-item w notebook.id))

(defn end-place [w]
  (at-item w tip))

(defn fleck-place [w]
  (cond
    (in "choose-release" w.story) "The breeze took the bit of paper away when the release test was chosen."
    (in "choose-flat" w.story) "The breeze took the bit of paper away when the flat test was chosen."
    (in "load-fold" w.story) (at-item w fleck)
    True "The little bit of paper has not come into sight yet."))

(defn prediction [w]
  (cond
    (in "lee-guess" w.story)
      "You and Danny expected the end to stay at the near mark. Lee expected it to move out."
    (in "predict-still" w.story)
      "You and Danny expect the end to stay at the near mark. Lee has not given their guess yet."
    True "Nobody has made a prediction yet."))

(defn result [w]
  (cond
    (in "flat-compare" w.story)
      "The folded strip's end moved out under the book. The flat strip did not show that movement."
    (in "release-move" w.story)
      "The end moved out under the book, then came back when Danny lifted it."
    (in "load-fold" w.story)
      "The end moved from the near mark to the far mark when Danny lowered the book."
    True "The book has not yet been lowered onto the fold."))

(defn test-choice [w]
  (cond
    (in "choose-release" w.story)
      "You chose to lift the book and watch the fold."
    (in "choose-flat" w.story)
      "You chose to compare the fold with a flat strip."
    (in "discuss-tests" w.story)
      "Both tests are ready to choose; neither has been chosen."
    True "The two tests have not yet been compared."))

(setv story-type
  (connected-story
    "Danny and the Walking Paper"
    street.id
    "A paper end walks across a tray before anyone touches it. Lee laughs, then stops: a puff from their sleeve moved it, and now they want to know what Danny's notebook will do. Danny holds the small tan book above a folded strip. On the pavement of Birch Walk, the three of you have room to make a guess before he lowers it."
    "Predict what the notebook will do, then choose a way to test the moving paper."
    {"release-end" #("fold-released" "The notebook rests on the side board, and the folded strip is free on the tray.")
     "flat-end" #("flat-compared" "The notebook rests on the flat strip on the tray; the folded strip remains on the side board.")}
    #(
      (Beat "predict-still" "predict-still" danny.id
        "You tell Danny that you think the paper end will stay where it is when the book comes down. He gives a quick smile. ‘That's my guess too. The book is light, and I'm only going to lower it.’ Lee bends close to the tray, their glasses catching the soft light. ‘Can I have a different guess?’ they ask."
        "You and Danny predicted that the end would stay still."
        :pattern "predict a still end with ?thing")

      (Beat "lee-guess" "lee-guess" lee.id
        "‘I think it'll go out,’ Lee says in a bright voice. They point at the little ridge in the paper, then spread two fingers. ‘The top has to go somewhere.’ Danny tilts his head. ‘The top can go down. I'm not sure the end has to go out.’ Neither of them touches the strip. You can see the near mark beside its end."
        "Lee predicted that the end would move outward."
        :after #("predict-still") :pattern "hear the other guess from ?thing")

      (Beat "set-fold" "set-fold" lee.id
        "You ask Lee to set the folded strip for a fair start. They lift and settle its end at the near mark, with the ridge standing up across the tray. The far mark is a little farther out. Danny holds his notebook clear while Lee takes their hand away. The end stays at the near mark without a sleeve brushing it."
        "Lee set the folded strip at the near mark."
        :after #("lee-guess") :pattern "set the folded strip with ?thing")

      (Beat "load-fold" "load-fold" danny.id
        "Danny lowers his closed notebook onto the ridge. The fold goes down, and the paper end slides to the far mark with a dry little scrape. ‘Oh!’ Danny says. Lee points, but stops short of touching it. A tiny bit of paper has come to rest beside the end. The notebook lies on the fold; Danny has let go of it."
        "The book flattened the ridge and the end moved outward."
        :after #("set-fold")
        :reveal #(#(notebook.id tray) #(tip far-mark) #(fleck tray))
        :pattern "lower the notebook with ?thing")

      (Beat "study-fleck" "study-fleck" fleck
        "You lean over the tiny bit of paper. It has a folded edge and a pale line of dust. Lee says they saw it ride out with the paper end, not fall from Danny's hand. ‘That doesn't tell us what will happen if we lift the book,’ Danny says, ‘but it helps me see which bit moved.’ The bit of paper is loose on the tray."
        "You looked closely at the loose bit of paper beside the moved end."
        :after #("load-fold") :pattern "study ?thing closely")

      (Beat "discuss-tests" "discuss-tests" danny.id
        "Danny points to the fold without lifting his book. ‘We could lift it and watch the end. If the ridge rises again, does the end come back?’ Lee holds up a separate flat strip. ‘Or put this under the book and see if its end walks too.’ Danny likes both ideas. He asks you to choose which one to try."
        "Danny and Lee offered a release test and a flat-strip comparison."
        :after #("load-fold") :pattern "weigh the two tests with ?thing")

      (Beat "choose-release" "choose-release" danny.id
        "You choose to lift the book and watch the fold. Danny puts a finger beside the side board, ready to set his notebook there, but leaves it on the paper for now. A breeze takes the loose bit of paper off the tray and out of sight. Lee watches the paper end instead. ‘Tell me when you're ready,’ Danny says."
        "You chose the release test; the breeze carried the bit of paper away."
        :after #("discuss-tests") :group "test-choice"
        :reveal #(#(fleck None))
        :pattern "choose the rising fold with ?thing")

      (Beat "release-move" "release-move" danny.id
        "At your signal Danny lifts his notebook straight up and lays it on the side board. The ridge rises, and the paper end slides back to the near mark. Lee lets out a short laugh. ‘It came home!’ Danny crouches to see the mark. He leaves the notebook on the board rather than pressing the fold again."
        "Danny moved the notebook to the board; the paper end returned."
        :after #("choose-release")
        :reveal #(#(notebook.id board) #(tip near-mark))
        :pattern "lift the book clear with ?thing")

      (Beat "release-tap" "release-tap" lee.id
        "Lee gives the free ridge a light tap and takes their finger away. The fold dips and rises; its end moves a little and settles by the near mark again. ‘It isn't the book pulling the end back,’ they say. Danny nods. ‘The folded paper can lift itself when the weight is gone.’ The notebook stays on the side board."
        "Lee tested the free fold with a light tap."
        :after #("release-move") :pattern "tap the free ridge with ?thing")

      (Beat "release-end" "release-end" danny.id
        "Danny opens his notebook on the side board and makes a small note. ‘I thought the end would stay,’ he says quietly. ‘Now I want to remember what I saw, not what I guessed.’ Lee points to the raised fold and asks if they can make another one later. Danny smiles. For now the strip stays free on the tray."
        "Danny recorded the release test beside the free fold."
        :after #("release-tap") :pattern "record the rising fold with ?thing")

      (Beat "choose-flat" "choose-flat" lee.id
        "You choose Lee's flat-strip comparison. They hold the new strip up by one end; Danny keeps his hand near the notebook, but neither has moved the first strip yet. A breeze lifts the little bit of paper off the tray and carries it out of sight. ‘We'll put the flat one in the same place,’ Lee says, ‘not on top of the fold.’"
        "You chose the flat comparison; the breeze carried the bit of paper away."
        :after #("discuss-tests") :group "test-choice"
        :reveal #(#(fleck None))
        :pattern "choose the flat strip with ?thing")

      (Beat "flat-clear" "flat-clear" danny.id
        "Danny lifts his notebook and holds it while you help Lee move the folded strip onto the side board. Its ridge rises as it comes free. The end goes with the strip; it is no longer beside either mark on the tray. ‘Keep that fold,’ Lee says. ‘I want to see it next to the flat one afterward.’"
        "Danny lifted his book, and the folded strip went to the board."
        :after #("choose-flat")
        :reveal #(#(notebook.id danny.id) #(tent board) #(tip board))
        :pattern "clear the tray with ?thing")

      (Beat "flat-load" "flat-load" lee.id
        "You guide Lee's flat strip to the near mark. Danny lowers the same notebook onto its middle, then takes his hand away. The end does not walk out to the far mark. Lee bends low, watching the edge against the tray. ‘That one stayed,’ they say. The folded strip is still on the side board, its ridge raised."
        "Lee set the flat strip on the tray, and Danny weighted it."
        :after #("flat-clear")
        :reveal #(#(flat tray) #(notebook.id tray))
        :pattern "weight the flat strip with ?thing")

      (Beat "flat-compare" "flat-compare" lee.id
        "Lee points from the flat strip under the book to the folded strip on the board. ‘The first one had a ridge to push down. This one didn't.’ Danny looks at the near mark again. ‘I was right about this strip, but not the folded one.’ He leaves the notebook where it is so you can see the comparison."
        "Lee compared the flat strip with the raised fold."
        :after #("flat-load") :pattern "compare the paper shapes with ?thing")

      (Beat "flat-end" "flat-end" danny.id
        "Danny opens the notebook where it rests on the flat strip and writes a short note. Lee holds the side board steady while he looks across at the raised fold. ‘Two strips, one book,’ he says. ‘I didn't expect the fold to make that much difference.’ Lee grins. The flat strip remains under the notebook on the tray."
        "Danny recorded the flat-strip comparison."
        :after #("flat-compare") :pattern "record the flat comparison with ?thing")

      (Beat "ask-notebook" "ask-notebook" danny.id
        "Danny says the notebook is his, and that he brought it out for the little test. Its plain tan cover fits in his hand. ‘I use it to keep a record,’ he says. ‘I like writing down a guess before I see what happens. Otherwise I can make my old guess sound much better than it was.’"
        "Danny explained why he brought his notebook."
        :after #("predict-still") :pattern "ask ?thing about his notebook")

      (Beat "ask-ridge" "ask-ridge" lee.id
        "Lee describes how they made the first strip: one fold across the middle, with an end on each side of the ridge. ‘I didn't stick it to the tray,’ they say. ‘I wanted the ends to be free to move.’ They draw the shape in the air with a finger, up and down like a small roof."
        "Lee described the loose folded strip."
        :after #("set-fold") :pattern "ask ?thing about the ridge")

      (Beat "ask-marks" "ask-marks" danny.id
        "Danny explains that the two marks give them something still to compare with the paper. The near one was the starting place; the far one is farther out along the tray. ‘I can miss a little slide if I only look at the book,’ he says. ‘The marks help me look at the end instead.’"
        "Danny explained the two fixed marks."
        :after #("set-fold") :pattern "ask ?thing about the marks")

      (Beat "ask-guess" "ask-guess" lee.id
        "Lee remembers their guess and spreads their fingers again. ‘I thought the end would go out because the ridge would go down. I wasn't sure how far.’ They look pleased, then add, ‘A good guess isn't the same as seeing it. I wanted Danny to lower the book so we could find out.’"
        "Lee explained the thought behind their prediction."
        :after #("lee-guess") :pattern "ask ?thing about their guess")

      (Beat "ask-scrape" "ask-scrape" danny.id
        "‘I heard a little scrape when I lowered the book,’ Danny says. ‘I saw the end move too, though I was watching my hand at first.’ He rubs a finger and thumb together, remembering the dry sound. ‘Lee was looking straight at the paper. It's useful to have more than one pair of eyes.’"
        "Danny recalled the sound and movement during the first test."
        :after #("load-fold") :pattern "ask ?thing about the scrape")

      (Beat "ask-flat" "ask-flat" lee.id
        "Lee says the second strip was cut from paper too, but they left it flat rather than folding a ridge in it. ‘I wanted to change one thing we could see,’ they say. ‘If both ends walked, I would want to look for something else. If only the folded one did, the fold might matter.’"
        "Lee explained why they offered a flat strip."
        :after #("discuss-tests") :pattern "ask ?thing about the flat paper")
      )
    :rooms [street.id road.id home.id]
    :closed [home.id]
    :cast {danny.id street.id lee.id street.id}
    :props {notebook.id danny.id
            tray street.id board street.id
            near-mark tray far-mark tray
            tent tray tip near-mark fleck None flat lee.id}
    :local {
      tray (Entity "feature" "the paper tray" #("tray")
             "A smooth tray with room for a strip of paper and a small book.")
      board (Entity "feature" "the side board" #("board")
              "A small flat board beside the tray.")
      near-mark (Entity "feature" "the near mark" #("near mark")
                  "A fixed mark near the middle of the tray.")
      far-mark (Entity "feature" "the far mark" #("far mark")
                 "A fixed mark farther out along the tray.")
      tent (Entity "feature" "the folded strip" #("folded strip" "fold")
             "A strip of paper with one fold across its middle.")
      tip (Entity "feature" "the paper end" #("paper end" "end")
            "One end of the folded strip, free to slide.")
      fleck (Entity "feature" "the paper fleck" #("fleck")
              "A tiny loose bit of paper with a folded edge and a pale line of dust.")
      flat (Entity "feature" "the flat strip" #("flat strip")
             "A separate strip of paper without a ridge.")}
    :fixtures [notebook.id tray board near-mark far-mark tent tip fleck flat]
    :open-holders {tray "on" board "on" near-mark "on" far-mark "on"}
    :aliases {danny.id #("danny") lee.id #("lee") notebook.id #("notebook")}
    :answers {"where is the notebook" notebook-place
              "where is the paper end" end-place
              "where is the paper fleck" fleck-place
              "what did we predict" prediction
              "what happened to the paper" result
              "which test did we choose" test-choice}
    :village v))

(setv common
  #("predict a still end with danny"
    "what did we predict"
    "hear the other guess from lee"
    "set the folded strip with lee"
    "where is the notebook"
    "where is the paper end"
    "lower the notebook with danny"
    "where is the notebook"
    "where is the paper end"))

(setv release-route
  #("weigh the two tests with danny"
    "choose the rising fold with danny"
    "where is the notebook"
    "where is the paper end"
    "lift the book clear with danny"
    "where is the notebook"
    "where is the paper end"
    "tap the free ridge with lee"
    "record the rising fold with danny"))

(setv flat-route
  #("weigh the two tests with danny"
    "choose the flat strip with lee"
    "where is the notebook"
    "where is the paper end"
    "clear the tray with danny"
    "where is the notebook"
    "where is the paper end"
    "weight the flat strip with lee"
    "where is the notebook"
    "where is the paper end"
    "compare the paper shapes with lee"
    "record the flat comparison with danny"))

(setv walkthroughs
  {"release-end" (+ common release-route)
   "flat-end" (+ common flat-route)})

(setv optional-walkthroughs
  {"release-end"
    (+ common
       #("where is the paper fleck"
         "study paper fleck closely"
         "ask danny about his notebook"
         "ask lee about the ridge"
         "ask danny about the marks"
         "ask lee about their guess"
         "ask danny about the scrape"
         "weigh the two tests with danny"
         "ask lee about the flat paper"
         "choose the rising fold with danny"
         "where is the paper fleck"
         "where is the notebook"
         "where is the paper end"
         "lift the book clear with danny"
         "where is the notebook"
         "where is the paper end"
         "tap the free ridge with lee"
         "record the rising fold with danny"))
   "flat-end"
    (+ common
       #("study paper fleck closely"
         "ask danny about the scrape"
         "weigh the two tests with danny"
         "ask lee about the flat paper"
         "choose the flat strip with lee"
         "where is the paper fleck"
         "where is the notebook"
         "where is the paper end"
         "clear the tray with danny"
         "where is the notebook"
         "where is the paper end"
         "weight the flat strip with lee"
         "where is the notebook"
         "where is the paper end"
         "compare the paper shapes with lee"
         "ask danny about his notebook"
         "ask lee about the ridge"
         "ask danny about the marks"
         "ask lee about their guess"
         "record the flat comparison with danny"))})
