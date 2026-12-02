"The Score on the Mat. Bea and Nell decide what a score should remember."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [at-item connected-story])
(import storylisps.village.checks.replay [run-story-check])

(setv village (Village)
      brush (village.fact "northmere-greenhouse-seed-bench-bench-brush")
      key (village.fact "northmere-greenhouse-kit-bench-key")
      hut (village.fact "basin-sports-hut")
      board (village.fact "basin-sports-hut-score-board")
      notice (village.fact "basin-sports-hut-score-board-notice-card")
      mat (village.fact "basin-sports-hut-short-mat")
      marker (village.fact "basin-sports-hut-short-mat-location-marker")
      medal (village.fact "basin-sports-hut-medal-hook")
      loop (village.fact "basin-sports-hut-medal-hook-loop")
      deck (village.fact "basin-sports-hut-gate-deck")
      greenhouse (village.one key.id "owner")
      seeds (village.one brush.id "kept-at")
      pavel (village.one greenhouse.id "stewards")
      celia (village.one hut.id "stewards")
      bea (village.one celia.id "child")
      nell (village.fact "nell-lake")
      lane (village.one greenhouse.id "street")
      mirror (village.one hut.id "street")
      brush-shelf "seed-brush-shelf"
      key-hook "greenhouse-key-hook"
      board-ledge "score-card-ledge"
      mat-line "mat-start-line"
      loop-post "low-medal-post"
      ramp "cork-ramp"
      bea-disc "bea-cork"
      nell-disc "nell-cork"
      bea-mark "bea-distance-mark"
      nell-mark "nell-distance-mark"
      catch-pocket "return-pocket"
      passage-list "pass-completion-card"
      distance-sheet "distance-score-sheet"
      distance-rule "same-release-rule"
      pass-rule "alternating-passes-rule"
      passes 4
      tokens (tuple (gfor n (range passes) f"pass-tally-{n}")))

(assert (= (get bea.fields "age") 11))
(assert (= (get nell.fields "age") 4))
(assert (= (set (bea.targets "parent")) #{pavel.id celia.id}))
(assert (= (pavel.one "works-at") greenhouse.id))
(assert (= (get greenhouse.fields "access") "staff"))
(assert (= (get hut.fields "access") "public"))
(assert (in mirror.id (lane.targets "joins")))
(for [place [board mat medal deck]]
  (assert (= (place.one "building") hut.id))
  (assert (= (get place.fields "access") "public")))
(for [[item owner place slot use keeper] [[brush greenhouse seeds "shelf" "sweep" pavel]
                                         [key greenhouse greenhouse "hook" "adjust" pavel]
                                         [notice hut board "shelf" "read" celia]
                                         [marker hut mat "shelf" "mark" celia]
                                         [loop hut medal "shelf" "hang" celia]]]
  (assert (= (item.one "owner") owner.id))
  (assert (= (village.initial-placement item.id) #(place.id slot)))
  (assert (= (get item.fields "use") use))
  (assert (in keeper.id (get item.permissions "shift"))))

(defn score-answer [world]
  (cond
    (and (= (.get world.positions distance-sheet) notice.id)
         (= (.get world.positions bea-disc) bea-mark)
         (= (.get world.positions nell-disc) nell-mark))
      "Nell's best roll from the common line was 40 centimetres. Bea's was 55. Each has a mark to compare with their own next try."
    (and (= (.get world.positions passage-list) notice.id)
         (= (.get world.positions bea-disc) catch-pocket)
         (all (gfor token tokens (= (.get world.positions token) passage-list))))
      f"Bea and Nell completed {passes} alternating passes. They kept one tally for the pair so the next pair has a run to try."
    True "Celia hasn't filed a completed score yet."))

(defn start-answer [world]
  (if (and (= (.get world.positions marker.id) mat-line)
           (= (.get world.positions loop.id) loop-post))
    "The Short Mat marker is on the shared release line. Read the rule from the loop before you start."
    "Celia hasn't finished setting up the game yet."))

(setv ScoreOnTheMat
  (connected-story
    "The Score on the Mat" seeds.id
    "You're Bea Cruz. You can reach so far over the little ramp that your cork lands past Nell's first mark before it even starts to roll. Nell puts her hands in her pockets. “I want one that starts where yours starts.” Celia asked you to bring a game that both of you can play at the hut."
    "Make a fair starting point, play a round with Nell, and record a score worth keeping."
    {"record-the-distance" #("a-mark-to-try-again" "Nell asks you to put her number where she can reach it with a finger. She presses once on forty. “I'll see if I can get to here tomorrow.”")
     "record-the-passes" #("one-score-between-you" "Nell writes a crooked line next to yours. You ask if it's her name. “It's where I caught it,” she says. You put the two names above it together.")}
    #((Beat "level-the-practice-ramp" "ask-pavel-to-test-the-release" pavel.id
        "At the Seed Bench Pavel sweeps the last grit away with the bench brush and puts it back. He takes the bench key and levels the little holding block, so you can set the ramp against it without it wobbling. He draws a line with one finger across the foot. “Start the roll when it touches here. Your arm can stop wherever it needs to.” He returns the key to its hook."
        "Pavel cleared the Seed Bench and gave Bea a level practice ramp with a common release."
        :reveal #(#(brush.id brush-shelf) #(key.id key-hook) #(ramp "pack"))
        :pattern "test the ramp with ?thing")
      (Beat "read-the-notice" "ask-about-the-score-card" celia.id
        "At the hut on Mirror Turn, Celia moves the Score Board notice card onto its ledge and points out the blank space below the names. “It can say how far each of you got, or how many catches you made together. People will take it the wrong way if you only write a big number.”"
        "Celia set up the notice card and asked Bea to record what the number measures."
        :after #("level-the-practice-ramp") :carry #(ramp)
        :reveal #(#(notice.id board-ledge) #(celia.id deck.id))
        :pattern "ask ?thing what the number should tell")
      (Beat "test-on-the-deck" "try-the-open-deck" celia.id
        "Nell is waiting with her grown-up at the Gate Deck. You set the ramp flat long enough to put a cork on it. The cork rolls sideways as the wind comes under the back. Nell cups both hands around it. “This one's gone before I let go.” Celia takes you inside to mark a sheltered start."
        "The Gate Deck trial showed the wind made the release inconsistent."
        :after #("read-the-notice") :carry #(ramp)
        :reveal #(#(celia.id mat.id) #(nell.id mat.id)) :pattern "try the gate deck with ?thing")
      (Beat "mark-the-mat-start" "compare-the-release-lines" celia.id
        "Celia moves the Short Mat marker down to the same start line for both players. You set the ramp at its edge. Nell rests one cork there with a finger and you set the other beside it. The fronts touch the same line. She can reach hers without leaning any farther."
        "Celia set an equal release line and both children tried reaching it."
        :after #("test-on-the-deck") :carry #(ramp)
        :reveal #(#(marker.id mat-line) #(ramp mat-line) #(bea-disc mat-line) #(nell-disc mat-line)
                   #(celia.id medal.id)) :pattern "ask ?thing to mark the shared start")
      (Beat "set-out-the-rule-loop" "ask-where-to-read-the-rule" celia.id
        "Celia puts the Medal Hook loop down on a post low enough for Nell to reach. “Hang the rule here first. People will see it before they put a cork on the mat.” Nell points to the empty space in the loop. “Put what I do first.”"
        "Celia prepared a low public place for the chosen rule."
        :after #("mark-the-mat-start")
        :reveal #(#(loop.id loop-post)) :pattern "ask ?thing to hang the rule at hand height")
      (Beat "play-for-distance" "make-one-measured-roll" nell.id
        "You hang the card that says ROLL FROM THIS LINE, THEN TRY AGAIN. On the second try Nell's cork stops at forty centimetres. Yours rolls to fifty-five. You leave both corks at their marks so Nell can see exactly what gets written down. Last time yours started farther out. This time the space between the lines really was in the roll."
        "Bea and Nell rolled twice each from one release, then recorded the two best distances."
        :after #("set-out-the-rule-loop") :group "score-plan"
        :reveal #(#(distance-rule loop.id) #(distance-sheet "pack") #(nell-disc nell-mark)
                   #(bea-disc bea-mark) #(celia.id board.id))
        :pattern "roll from the same line with ?thing")
      (Beat "record-the-distance" "put-the-two-distances-up" celia.id
        "At the Score Board you copy the two best distances beside your names, with the same-start mark above both. Celia leaves space under each for a new turn. You don't have to move Nell's number down to fit yours."
        "Bea filed separate distances with the shared release available for later comparison."
        :after #("play-for-distance") :carry #(distance-sheet)
        :reveal #(#(distance-sheet notice.id)) :pattern "record both distances with ?thing")
      (Beat "play-for-passes" "take-turns-catching" nell.id
        "You hang up PASS IT BACK. You roll the same cork to Nell. She catches it and sends it back. On the third pass it slips out of your hand. You begin a fresh row of marks. This time you get four passes in a row, two each, and leave the cork in the catching pocket."
        "Bea and Nell completed four alternating passes on their second run."
        :after #("set-out-the-rule-loop") :group "score-plan"
        :reveal (+ #(#(pass-rule loop.id) #(passage-list "pack") #(bea-disc catch-pocket) #(celia.id board.id))
                   (tuple (gfor token tokens #(token passage-list))))
        :pattern "count catches with ?thing")
      (Beat "record-the-passes" "put-up-a-shared-score" celia.id
        "You pin the four marks under one heading. Celia asks whose name goes first. Nell puts her end of the page against yours and says, “We went this way and that way.” You write both across the top. The next two players will know to send it back before they add a mark."
        "Bea filed one score for the pair and recorded how the passes had to alternate."
        :after #("play-for-passes") :carry #(passage-list)
        :reveal #(#(passage-list notice.id)) :pattern "record the shared passes with ?thing"))
    :rooms [greenhouse.id seeds.id lane.id mirror.id hut.id board.id mat.id medal.id deck.id]
    :cast {pavel.id seeds.id celia.id board.id nell.id deck.id}
    :props (| {brush.id brush-shelf key.id key-hook notice.id None marker.id None loop.id None
               brush-shelf seeds.id key-hook greenhouse.id board-ledge board.id mat-line mat.id loop-post medal.id
               ramp seeds.id bea-disc None nell-disc None bea-mark mat.id nell-mark mat.id catch-pocket mat.id
               passage-list None distance-sheet None distance-rule None pass-rule None}
              (dfor token tokens token None))
    :local (| {brush-shelf (Entity "feature" "the dry brush shelf" #("shelf") "The brush stays clear of the ramp test.")
               key-hook (Entity "feature" "the bench key hook" #("hook") "Pavel keeps the adjustment key here.")
               board-ledge (Entity "feature" "the score ledge" #("ledge") "A notice card here can hold either score.")
               mat-line (Entity "feature" "the common release line" #("line") "Both corks can start at this mark.")
               loop-post (Entity "feature" "the low rule post" #("post") "Nell has enough room to point to a rule here.")
               ramp (Entity "item" "the cork ramp" #("ramp") "A short slope will start the cork moving.")
               bea-disc (Entity "item" "Bea's cork" #("cork") "It is light enough to roll softly.")
               nell-disc (Entity "item" "Nell's cork" #("cork") "It is the same size as Bea's.")
               bea-mark (Entity "feature" "the fifty-five mark" #("mark") "Fifty-five centimetres from the line.")
               nell-mark (Entity "feature" "the forty mark" #("mark") "Forty centimetres from the line.")
               catch-pocket (Entity "feature" "the catching pocket" #("pocket") "A rolled cork can stop in here.")
               passage-list (Entity "item" "the completed pass tally" #("tally") "One mark for every caught pass in order.")
               distance-sheet (Entity "item" "the two-distance sheet" #("sheet") "One line for each person's best roll.")
               distance-rule (Entity "item" "the same-release rule" #("rule") "Two rolls each from the common line.")
               pass-rule (Entity "item" "the alternating-pass rule" #("rule") "Catch the cork and send it back before the next count.")}
              (dfor token tokens token (Entity "feature" "a completed pass mark" #() "The cork was caught and returned.")))
    :open-holders {brush-shelf "on" key-hook "on" board-ledge "on" mat-line "on" loop-post "on"
                   bea-mark "on" nell-mark "on" catch-pocket "in" notice.id "on" loop.id "in" passage-list "on"}
    :fixtures [brush.id key.id notice.id marker.id loop.id ramp bea-disc nell-disc passage-list distance-sheet
               distance-rule pass-rule]
    :details {greenhouse.id "Pavel is supervising your visit inside the staff greenhouse."
              hut.id "The Basin Sports Hut is open to the public at 42 Mirror Turn."}
    :answers {"what score did you record" score-answer
              "where do both players start" start-answer
              "where is the bench key" (fn [world] (at-item world key.id))}
    :village village))

(when (= __name__ "__main__")
  (run-story-check ScoreOnTheMat
    {"record-the-distance" [["What score did you record?" "was 40 centimetres. Bea's was 55"]
                            ["Where do both players start?" "on the shared release line"]
                            ["Where is the bench key?" "on the bench key hook"]]
     "record-the-passes" [["What score did you record?" "completed 4 alternating passes"]
                          ["Where do both players start?" "Read the rule from the loop"]
                          ["Where is the bench key?" "on the bench key hook"]]}))
