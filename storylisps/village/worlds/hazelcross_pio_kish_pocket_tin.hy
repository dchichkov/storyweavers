"A tin, a strip, and two memories on Long Paddock."
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      tin (v.fact "pio-kish-pocket-tin")
      pio (v.fact "pio-kish")
      huw (v.fact "huw-lang")
      aki (v.fact "aki-kish")
      home (v.fact "hazelcross-25-long-paddock")
      street (v.fact "long-paddock")
      board "pio-memory-board"
      tray "pio-memory-tray"
      strip "pio-memory-test-strip"
      note "pio-memory-afternoon-note")

(assert (and (= (tin.one "owner") pio.id)
             (= (tin.one "kept-at") home.id)))
(assert (tin.allowed? "shift" pio.id))
(assert (and (= (tin.attribute "base") "tin")
             (= (tin.attribute "hue") "red")))
(assert (and (= (get pio.fields "pronouns") "he")
             (= (get huw.fields "pronouns") "he")
             (= (get aki.fields "pronouns") "they")))
(assert (and (= (street.attribute "access") "open")
             (= (home.one "street") street.id)))

(setv entry-room street.id
      anchor-facts #("pio-kish-pocket-tin" "pio-kish" "huw-lang"
                     "aki-kish" "hazelcross-25-long-paddock" "long-paddock"))

(defn tin-place [w]
  (at-item w tin.id))

(defn strip-place [w]
  (at-item w strip))

(defn note-place [w]
  (at-item w note))

(defn prediction [w]
  (cond
    (in "test-slide" w.story)
      "You predicted the strip would stop at the line. In this test it went past the line and landed on the tray."
    (in "predict-stop" w.story)
      "You predicted that the strip would stop at the line. The test has not happened yet."
    True
      "You have not made a prediction yet."))

(defn huw-memory [w]
  (cond
    (in "read-note" w.story)
      "Huw first remembered the tin going past the line. The note says the tin stopped there and the strip went farther. He accepts what the note says, though he cannot see that afternoon again."
    (in "admit-mistake" w.story)
      "Huw first remembered the tin going past the line. Today's strip has made him uncertain; he has not yet read the old note."
    (in "huw-memory" w.story)
      "Huw remembers the tin going past the line. Pio remembers something different."
    True
      "Huw has not yet told you what he remembers."))

(defn test-result [w]
  (cond
    (in "test-slide" w.story)
      "Today the strip slipped past the tin and the line, onto the tray. The tin stayed on the board during that test."
    (in "set-test" w.story)
      "Pio has set the tin and Huw has placed the strip. The board has not yet been tipped."
    True
      "The test has not been set up yet."))

(defn aki-story [w]
  (cond
    (in "tin-end" w.story)
      "You told Aki that the old note says the tin stopped at the line. You also said the note records the strip going farther."
    (in "strip-end" w.story)
      "You told Aki that the old note says the strip went farther than the tin. You also said the note records the tin stopping at the line."
    (in "choose-tin" w.story)
      "You chose to begin with the tin, but you have not told Aki the account yet."
    (in "choose-strip" w.story)
      "You chose to begin with the strip, but you have not told Aki the account yet."
    (in "ask-aki" w.story)
      "Aki wants one part of the old account first. You have not chosen which part."
    True
      "Aki has not yet asked for an account of the afternoon."))

(setv story-type
 (connected-story
  "The Line Beside Pio's Tin"
  street.id
  "Clack! A red tin knocks against Pio's hand on Long Paddock. Huw has just said that the tin went past a chalk line one afternoon; Pio says it stopped at the line. Aki waits a few steps away, making a small chalk mark on a board. Pio brought his tin out from home, and Huw has a folded note in his pocket. Neither man is ready to give up his memory."
  "Test a prediction, find the old note, and decide which part of the afternoon to tell Aki first."
  {"tin-end" #("tin-first" "Aki has heard about the tin first. Pio's tin rests on the tray.")
   "strip-end" #("strip-first" "Aki has heard about the strip first. The test strip rests on the board.")}

  #((Beat "hear-rattle" "hear-rattle" pio.id
     "Pio opens his hand just enough for Huw to see the red tin. ‘That sound! You said it went right past the line,’ he says with a smile, but holds on to his own account. Huw shakes his head. Aki pauses over the board, then goes on drawing. Pio asks you to listen to both of them before anyone tells Aki what happened."
     "Pio asked the visitor to hear both memories."
     :pattern "hear the rattle with ?thing")

    (Beat "huw-memory" "recall-huw" huw.id
     "Huw points along the board with one finger. ‘I saw the red tin go past the chalk. I remember the little clack at the end.’ His voice is low, but he speaks quickly now. Pio opens his mouth and closes it again. Huw adds that he wrote a note that afternoon, though he hasn't looked at it today."
     "Huw recalled the tin passing the line."
     :after #("hear-rattle")
     :pattern "hear the first memory from ?thing")

    (Beat "pio-memory" "recall-pio" pio.id
     "‘I remember the tin stopping at the line,’ Pio says. ‘Something did go farther, but I thought it was the paper.’ He turns the tin in his hand. Its red surface is plain and dull in the soft light. Huw smiles at him. ‘We can't both be right about the tin.’ Pio wants to try the board again before reading the note."
     "Pio recalled the tin stopping at the line."
     :after #("huw-memory")
     :pattern "hear the other memory from ?thing")

    (Beat "predict-stop" "predict-stop" pio.id
     "You predict that a strip of paper will stop at the chalk line when the board is tipped, with the tin set across its path. Pio thinks it might stop there too. Huw holds up a fresh strip and says, ‘I'm not so sure.’ Aki draws the line a little darker and steps back. Nothing has been set on the board yet."
     "The visitor predicted that the strip would stop at the line."
     :after #("pio-memory")
     :pattern "predict a stop at the line with ?thing")

    (Beat "set-test" "set-test" pio.id
     "Pio places his tin across the board just before the chalk line. Huw lays the fresh strip beside it, with one end pointing toward the line. A low tray waits at the far end of the board. ‘We'll tip it just a little,’ Huw says. Pio checks the position with his fingertip, then takes his hand away. The strip and tin are both visible."
     "Pio set his tin on the board and Huw set the test strip beside it."
     :after #("predict-stop")
     :reveal #(#(tin.id board) #(strip board))
     :pattern "set the little test with ?thing")

    (Beat "test-slide" "test-slide" huw.id
     "You help Huw lift one end of the board. The strip slides beside the tin, passes the chalk line and lands on the tray with a soft tap. The tin stays on the board. Pio catches his breath. ‘I thought the paper would stop!’ Huw lowers the board again. Today's result surprises you and Pio, but it doesn't by itself show what happened that afternoon."
     "The test strip passed the line and landed on the tray; the tin stayed on the board."
     :after #("set-test")
     :reveal #(#(strip tray))
     :pattern "tip the board with ?thing")

    (Beat "admit-mistake" "admit-mistake" huw.id
     "Huw looks from the tray to the tin. ‘I heard a tap that afternoon. I thought it was the tin, but paper can make a sound there too.’ He rubs his chin. ‘That doesn't prove I was wrong about the old test. I did write something down, though.’ He reaches into his pocket for the folded note, without taking it out yet."
     "Today's test made Huw uncertain which object made the earlier sound."
     :after #("test-slide")
     :pattern "question the old sound with ?thing")

    (Beat "read-note" "read-note" huw.id
     "Huw unfolds his old note on the board, clear of the tin. In his own writing are two short lines: ‘Tin stopped at chalk. Paper went to edge.’ He had remembered the sound but put the wrong object with it. ‘There it is,’ he says, a little red in the face. Pio reads the lines too. The note records the afternoon; today's test is a separate event."
     "Huw's note records the tin stopping at the line and paper reaching the edge."
     :after #("admit-mistake")
     :reveal #(#(note board))
     :pattern "read the afternoon note with ?thing")

    (Beat "ask-aki" "ask-aki" aki.id
     "Aki comes over when you call. ‘I heard a clack, then I heard you both laugh,’ they say. ‘What happened that afternoon?’ They want a short account they can picture, not a contest over who knows more. Pio points to Huw's note. You can begin with the tin stopping at the line or with the paper going farther; either way, the other part belongs in the account too."
     "Aki asked for a short account of the earlier afternoon."
     :after #("read-note")
     :pattern "invite the question from ?thing")

    (Beat "choose-tin" "choose-tin" pio.id
     "You choose to begin with the tin stopping at the chalk line. ‘That was the part I could see in my head,’ Pio says. He offers to set his tin by the tray so Aki can see both the stopping place and the far end. He has not moved it yet. Huw holds the note open and waits for you to make the picture."
     "The visitor chose to begin with the tin; no object moved."
     :after #("ask-aki") :group "account-choice"
     :pattern "choose the tin account with ?thing")

    (Beat "move-tin" "move-tin" pio.id
     "At your request, Pio lifts his own tin from the board and sets it on the tray. The board's chalk line is clear now, and the test strip lies beside the tin on the tray. ‘Here is the far end,’ he says. ‘The note says the tin didn't get this far that afternoon.’ Aki bends to see the line and the tray together."
     "Pio moved his tin from the board to the tray."
     :after #("choose-tin")
     :reveal #(#(tin.id tray))
     :pattern "show the far end with ?thing")

    (Beat "compare-tin" "compare-tin" aki.id
     "Aki points to the chalk and then to the tray. ‘So the line is here, and the edge is there?’ You nod. Huw points at the first line of his note, not at the place where the tin is now. ‘That is what I wrote then,’ he says. Aki reads it slowly. They don't mistake the tin on the tray now for where it stopped that afternoon."
     "Aki compared the line and tray with Huw's written note."
     :after #("move-tin")
     :pattern "compare the stopping place with ?thing")

    (Beat "tin-end" "tell-tin" aki.id
     "You tell Aki that Huw's note says the tin stopped at the chalk line that afternoon. The paper went farther, to the edge. Aki taps the board beside the line. ‘I can picture that,’ they say. Pio leaves the tin on the tray for the moment. Huw laughs at himself: ‘Next time I'll read my note before I have an argument about the clack.’"
     "The visitor told Aki the part about the tin first."
     :after #("compare-tin")
     :pattern "tell the tin part to ?thing")

    (Beat "choose-strip" "choose-strip" huw.id
     "You choose to begin with the paper going farther than the tin. Huw folds a corner of his note back so Aki can read the second line. ‘I like that part,’ he says. ‘It explains why I heard something at the end.’ You suggest bringing today's strip back to the board to show its path. The strip is still on the tray."
     "The visitor chose to begin with the paper; no object moved."
     :after #("ask-aki") :group "account-choice"
     :pattern "choose the paper account with ?thing")

    (Beat "move-strip" "move-strip" strip
     "You lift the fresh test strip from the tray and lay it on the board, with its far end beyond the chalk line. Pio's tin is still just before the line. Aki can see the two ends at once. ‘That makes a long path for a bit of paper that small,’ they say. The old note remains open nearby, in Huw's writing."
     "The visitor moved the test strip from the tray to the board."
     :after #("choose-strip")
     :reveal #(#(strip board))
     :pattern "lay out the path of ?thing")

    (Beat "compare-strip" "compare-strip" huw.id
     "Huw points to the second line of the note. ‘The old paper went to the edge. This strip is here because you placed it here after today's test, not because it is the old paper.’ Aki follows the path with a finger, stopping short of the edge. Pio holds the board steady while they compare the note with the picture you made."
     "Huw distinguished the old paper from today's test strip."
     :after #("move-strip")
     :pattern "compare the paper paths with ?thing")

    (Beat "strip-end" "tell-strip" aki.id
     "You tell Aki that the note says the paper went to the edge that afternoon, farther than the tin. The tin stopped at the chalk line. ‘So the sound could have been the paper,’ Aki says. Huw nods. The fresh strip stays stretched across the board beside Pio's tin, and Huw leaves his note open where Aki can read the two lines."
     "The visitor told Aki the paper's part first."
     :after #("compare-strip")
     :pattern "tell the paper part to ?thing")

    (Beat "detail-tin" "detail-tin" pio.id
     "Pio tells you he keeps the tin on a shelf at home. ‘It's light, and the edge is round. I brought it out in my pocket because Huw wanted to show me what he remembered.’ He smiles at the thought of their argument. He owns the tin and prefers to move it himself; the two of you can still use it to make a picture."
     "Pio explained where he keeps his tin and why he brought it."
     :after #("hear-rattle")
     :pattern "ask ?thing about the red tin")

    (Beat "detail-note" "detail-note" huw.id
     "Huw says he wrote the two lines soon after the old test, while the chalk was still on the board. ‘I put the note in my pocket and forgot about it until Pio and I started talking today.’ He doesn't claim that a note can show every movement. He is glad it names both the tin and the paper, instead of only recording a sound."
     "Huw explained when he wrote the old note."
     :after #("read-note")
     :pattern "ask ?thing when he wrote")

    (Beat "detail-chalk" "detail-chalk" aki.id
     "Aki shows you the chalk on their fingertip. ‘I made the line darker because it was hard to see. I didn't move it.’ They draw a tiny dot well to one side, away from the path of the strip. ‘The line is for the test. The dot is just mine.’ Pio thanks them for making the line easy to see."
     "Aki explained the chalk line and their separate dot."
     :after #("predict-stop")
     :pattern "ask ?thing about the chalk")

    (Beat "detail-sound" "detail-sound" huw.id
     "Huw taps one finger lightly against his palm. ‘I remember a little sound. Today I heard the paper land, and that made me wonder what I'd heard before.’ He cannot say that the two sounds were identical. Pio agrees that the old note is better evidence for which object reached the edge than either person's memory of a tap."
     "Huw separated his memory of a sound from what the note records."
     :after #("read-note")
     :pattern "ask ?thing about the tap"))

  :rooms [street.id home.id]
  :closed [home.id]
  :cast {pio.id street.id huw.id street.id aki.id street.id}
  :props {tin.id pio.id board street.id tray street.id
          strip huw.id note huw.id}
  :local {board (Entity "feature" "the chalk board" #("board")
                  "A small board with a chalk line across it and a dot to one side.")
          tray (Entity "feature" "the low tray" #("tray")
                 "A low tray at the far end of the board.")
          strip (Entity "feature" "the test strip" #("strip")
                  "A fresh strip of paper for today's test.")
          note (Entity "feature" "the afternoon note" #("note")
                 "Huw's folded note has two short lines in his writing.")}
  :details {street.id "The paved street runs past Pio's home. There is room beside the path for a small board and a tray."
            home.id "Pio's home stands beside Long Paddock."}
  :aliases {pio.id #("pio") huw.id #("huw") aki.id #("aki")
            tin.id #("tin" "pocket tin")}
  :fixtures [tin.id board tray strip note]
  :open-holders {board "on" tray "on"}
  :answers {"where is pios tin" tin-place
            "where is the test strip" strip-place
            "where is the afternoon note" note-place
            "what did you predict" prediction
            "what does huw remember" huw-memory
            "what happened in the test" test-result
            "what will aki hear" aki-story}
  :village v))

(setv common
  #("hear the rattle with pio"
    "hear the first memory from huw"
    "hear the other memory from pio"
    "predict a stop at the line with pio"
    "set the little test with pio"
    "tip the board with huw"
    "question the old sound with huw"
    "read the afternoon note with huw"
    "invite the question from aki")
  tin-path
  #("choose the tin account with pio"
    "show the far end with pio"
    "compare the stopping place with aki"
    "tell the tin part to aki")
  strip-path
  #("choose the paper account with huw"
    "lay out the path of test strip"
    "compare the paper paths with huw"
    "tell the paper part to aki")
  optional
  #("ask pio about the red tin"
    "ask huw when he wrote"
    "ask aki about the chalk"
    "ask huw about the tap"))

(setv walkthroughs
  {"tin-end" (+ common tin-path)
   "strip-end" (+ common strip-path)})

(setv optional-walkthroughs
  {"tin-end" (+ common optional tin-path)
   "strip-end" (+ common optional strip-path)})
