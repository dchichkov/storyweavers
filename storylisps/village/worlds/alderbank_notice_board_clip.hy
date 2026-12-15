"Mei's folded draft catches the wind at the Alderbank board."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      clip (v.fact "alderbank-notice-board-clip")
      hall (v.fact "alderbank-hall")
      board (v.fact "alderbank-notice-board")
      road (v.fact "wren-lane")
      ida (v.fact "ida-vale")
      mei (v.fact "mei-vale")
      morgan (v.fact "morgan-dill"))

(assert (= (clip.attribute "base") "wood"))
(assert (and (= (clip.one "owner") hall.id)
             (= (clip.one "kept-at") board.id)))
(assert (hall.allowed? "post-notice" ida.id))
(assert (and (= (get board.fields "access") "public")
             (= (get board.fields "setting") "outside")
             (= (road.attribute "access") "open")
             (= (board.one "street") road.id)))
(assert (and (= (get ida.fields "pronouns") "she")
             (= (get mei.fields "pronouns") "she")
             (= (get morgan.fields "pronouns") "they")))

(setv entry-room road.id
      anchor-facts #("alderbank-notice-board-clip" "alderbank-hall"
                     "alderbank-notice-board" "wren-lane"
                     "ida-vale" "mei-vale" "morgan-dill")
      edge "folded-song-board-edge"
      ledge "folded-song-test-ledge"
      draft "folded-song-private-draft"
      practice "folded-song-practice-paper"
      notice "folded-song-new-sheet")

(defn draft-place [w] (at-item w draft))
(defn clip-place [w] (at-item w clip.id))
(defn practice-place [w] (at-item w practice))
(defn sheet-place [w] (at-item w notice))

(defn fold-result [w]
  (cond
    (in "test-fold" w.story)
      "The practice fold lifted. Morgan could read the words beneath it, which could not cause trouble."
    (in "predict-fold" w.story)
      "You guessed that the fold would hide the words. Morgan has not tested it yet."
    True
      "No one has made a prediction about the practice fold yet."))

(defn public-state [w]
  (cond
    (in "post-sheet" w.story)
      "The new sheet is on the board. Its public line says to meet by the hall at three and bring a chair."
    (in "pass-sheet" w.story)
      "Morgan has the new sheet. There is no new public notice on the board."
    (in "write-public" w.story)
      "Mei has written a public line, but the new sheet is not on the board."
    (in "write-private" w.story)
      "Mei has written a line for Morgan, but has not passed the sheet over."
    (in "choose-public" w.story)
      "Mei has chosen a public line. She has not written it yet."
    (in "choose-private" w.story)
      "Mei has chosen to send a line to Morgan. She has not written it yet."
    (in "catch-draft" w.story)
      "The draft is off the board. No new notice has been posted."
    True
      "The folded draft is under the board clip. No new public line has been posted."))

(defn surprise-state [w]
  (cond
    (in "tell-morgan" w.story)
      "Mei told you and Morgan about her song for Ida. Ida has not been told."
    (in "confidence" w.story)
      "Mei told you about her song for Ida. She has not told Ida or Morgan."
    True
      "Mei has not told you what she wants to keep private."))

(defn choice-state [w]
  (cond
    (in "choose-public" w.story)
      "Mei chose a short public notice, without the private line."
    (in "choose-private" w.story)
      "Mei chose to send the meeting line to Morgan instead of posting it."
    (in "make-plan" w.story)
      "Mei has two ways to tell people about the meeting and has not chosen one."
    True
      "Mei has not yet compared the two ways to send the meeting line."))

(setv story-type
 (connected-story
  "The Fold That Rose for Mei"
  road.id
  "A folded sheet jumps under the spare clip on the notice board. Mei reaches for it; Ida has just brought it to the board, and another breath of air lifts a corner. Morgan stands by the low rail with a scrap of paper. ‘That wasn't meant for everyone,’ Mei says. The sheet is still caught at one edge, with its writing folded inward."
  "Help Mei decide who should hear the meeting line, without putting her private words on the board."
  {"public-end" #("public-line" "The short meeting line stays on the board; Mei keeps her private draft.")
   "private-end" #("message-in-hand" "Morgan has the meeting line; Mei keeps her private draft off the board.")}

  #((Beat "catch-draft" "catch-draft" mei.id
     "The next breath of air pulls the folded sheet free. You catch it before it turns over and pass it to Mei. She holds it against her coat, the writing against her palm. Ida's hand stops beside the clip. ‘I thought the fold would keep the inside out of sight,’ she says. Morgan looks at the moving corner and does not ask to see it."
     "The visitor caught the draft and gave it to Mei."
     :reveal #(#(draft mei.id))
     :pattern "catch the draft with ?thing")

    (Beat "confidence" "hear-confidence" mei.id
     "Mei draws you a little way along the path. ‘It's a song for Ida,’ she says quietly. ‘I want her to hear it when I sing, not read about it first.’ She points back toward the board. The meeting time can be public, but the song is a surprise. She folds the draft again and keeps it in her own hand."
     "Mei told the visitor about her surprise song."
     :after #("catch-draft")
     :pattern "hear the secret from ?thing")

    (Beat "predict-fold" "predict-fold" morgan.id
     "Morgan holds up a scrap with a fold like Mei's. ‘Let's use words that don't matter,’ they say. You predict that the fold will hide the words beneath it, even when the air moves. Morgan writes ‘blue ribbon’ inside the scrap. Ida watches from beside the board. Mei keeps her own draft close and does not offer it for the test."
     "The visitor predicted that the fold would hide the words."
     :after #("confidence")
     :pattern "predict the fold with ?thing")

    (Beat "test-fold" "test-fold" morgan.id
     "Morgan sets the practice paper on the low ledge and lets a little air pass across it. The fold rises. From the path you can read ‘blue ribbon’ before the paper settles again. ‘Oh,’ says Ida. ‘I was wrong about the fold.’ Mei lets out a breath. The real draft is still in her hand; the words on the ledge are only for the test."
     "The practice fold lifted and exposed its words, which could not cause trouble."
     :after #("predict-fold")
     :reveal #(#(practice ledge))
     :pattern "test the fold with ?thing")

    (Beat "consider-edge" "consider-edge" morgan.id
     "Morgan presses the practice fold flat with one finger, then takes their hand away. Its edge rises again. ‘The clip holds one place,’ they say, ‘not every edge.’ Ida looks from the scrap to the small wooden clip on the board. She had expected the fold to do the rest. Now she asks Mei what she would like people to know."
     "Morgan showed why holding one place did not hold the fold shut."
     :after #("test-fold")
     :pattern "consider the edge with ?thing")

    (Beat "hear-ida" "hear-ida" ida.id
     "‘I want people to know when to come,’ Ida says. Her voice is quiet, but her finger taps the board to make her point. ‘I don't need every word from Mei's draft.’ She tends the notices here and can post one for the hall. She leaves the spare clip where it is and asks you to help Mei find a line she is happy to share."
     "Ida wants a useful meeting line without the private words."
     :after #("consider-edge")
     :pattern "hear the notice plan from ?thing")

    (Beat "make-plan" "make-plan" mei.id
     "Mei finds a clean sheet and holds it ready. ‘Meet by the hall at three. Bring a chair,’ she says. That line could go on the board for anyone passing. Or she could give it just to Morgan, who can come and bring a chair without a public notice. ‘The song stays with me either way,’ she adds. She has not written the line yet."
     "Mei compared a public line with a message for Morgan."
     :after #("hear-ida")
     :pattern "make a plan with ?thing")

    (Beat "choose-public" "choose-public" mei.id
     "You suggest the short public line, and Mei nods. ‘People can see the time without seeing my song.’ Ida smiles at the empty space beside the clip, while Morgan moves back to give Mei room to write. The clean sheet is still in Mei's hand and nothing has been posted. Mei asks you to listen to the line once more as she writes it."
     "Mei chose the public line; the sheet has not moved to the board."
     :after #("make-plan") :group "meeting-choice"
     :pattern "choose a public line with ?thing")

    (Beat "write-public" "write-public" mei.id
     "Mei writes on the clean sheet: ‘Meet by the hall at three. Bring a chair.’ The pencil makes a soft sound against the paper. She keeps the new sheet separate from her folded draft and holds both close. ‘No song in that one,’ she says. Ida waits by the board, ready to post only when Mei has checked the words."
     "Mei wrote the public line on a new sheet."
     :after #("choose-public")
     :reveal #(#(notice mei.id))
     :pattern "write the public line with ?thing")

    (Beat "check-public" "check-public" mei.id
     "You read the new line with Mei. It gives a place, a time and a reason to bring a chair; it says nothing about the song. Mei turns the sheet over to show that the back is blank. ‘That's the one,’ she says. She keeps the folded draft in her other hand. Ida offers to put the new sheet under the spare clip."
     "Mei checked the new public sheet and agreed to have it posted."
     :after #("write-public")
     :pattern "check the public line with ?thing")

    (Beat "post-sheet" "post-sheet" ida.id
     "Ida takes the new sheet from Mei and eases its top edge beneath the spare clip, leaving the clip at the board. The line faces the path. A corner moves in the air, but the words remain easy to read. Mei holds her folded draft away from the board. ‘That's all I wanted it to say,’ she tells Ida."
     "Ida posted the new public sheet under the spare clip."
     :after #("check-public")
     :reveal #(#(notice edge))
     :pattern "clip the notice with ?thing")

    (Beat "read-public" "read-public" morgan.id
     "Morgan steps back onto the path and reads the line aloud: ‘Meet by the hall at three. Bring a chair.’ They stop there. ‘I can read that from here,’ they say. Mei checks the board from beside them; only the new sheet is displayed. Ida listens to the words as a passer might hear them and gives a small nod."
     "Morgan read the public line from the path."
     :after #("post-sheet")
     :pattern "read the posted line with ?thing")

    (Beat "public-end" "finish-public" ida.id
     "Ida smooths the lower corner of the new sheet without taking it off the board. ‘I'll bring a chair too,’ she says. Mei smiles into her folded draft, then tucks it close against her coat. Morgan heads a few steps down the path, reading the line once more over their shoulder. The small wooden clip remains at its place on the board."
     "The public meeting line remains on the board."
     :after #("read-public")
     :pattern "finish the public notice with ?thing")

    (Beat "choose-private" "choose-private" mei.id
     "You suggest telling Morgan rather than posting a notice, and Mei agrees. ‘Just Morgan for now,’ she says. Ida accepts that fewer people will hear the time and lets the board space stay empty. The clean sheet is still in Mei's hand; choosing has not sent it anywhere. Morgan waits by the rail while Mei decides exactly what to write."
     "Mei chose a message for Morgan; no sheet has been passed."
     :after #("make-plan") :group "meeting-choice"
     :pattern "choose a private message with ?thing")

    (Beat "write-private" "write-private" mei.id
     "Mei writes ‘Meet by the hall at three. Bring a chair’ on the clean sheet. She folds it once and holds it apart from her older draft. ‘This tells Morgan where and when,’ she says. ‘I can tell them the rest myself.’ Ida turns to look down the lane while Mei considers whether Morgan needs to know about the song."
     "Mei wrote the meeting line for Morgan."
     :after #("choose-private")
     :reveal #(#(notice mei.id))
     :pattern "write the private line with ?thing")

    (Beat "tell-morgan" "tell-morgan" mei.id
     "Mei brings Morgan a little way along the path, and you stay with them. ‘I'm going to sing for Ida,’ she says softly. ‘Please don't tell her before I do.’ Morgan's face lights up. ‘I can keep that,’ they say. Ida is looking down the lane and does not hear them. Mei still holds both the folded message and her own draft."
     "Mei told Morgan about the surprise, away from Ida."
     :after #("write-private")
     :pattern "share the song with ?thing")

    (Beat "pass-sheet" "pass-sheet" morgan.id
     "At your suggestion, Mei hands Morgan the folded meeting line. Morgan takes it and opens it just enough to read. The older draft stays with Mei, and the board is clear of both sheets. ‘Three, and a chair,’ Morgan says quietly. They fold the message again and keep it in hand rather than placing it under the clip."
     "Mei passed the meeting sheet to Morgan."
     :after #("tell-morgan")
     :reveal #(#(notice morgan.id))
     :pattern "pass the card to ?thing")

    (Beat "confirm-private" "confirm-private" morgan.id
     "Morgan looks at Mei, then taps the folded message against their palm. ‘I know where to come. I'll bring a chair, and I won't put your words on the board.’ Mei asks them to keep the song to themselves as well. They nod. Ida is still nearby, but Morgan does not say what the surprise will be."
     "Morgan confirmed the meeting line and kept the song private from Ida."
     :after #("pass-sheet")
     :pattern "confirm the message with ?thing")

    (Beat "private-end" "finish-private" morgan.id
     "Morgan slips the folded message into their hand and starts down the path. ‘Three,’ they say to Mei, raising one finger. Mei raises three fingers back and laughs. Ida asks whether there will be room for her chair; Mei says yes, without telling her about the song. The board holds neither the draft nor the message."
     "Morgan keeps the meeting message; neither sheet is on the board."
     :after #("confirm-private")
     :pattern "finish the private message with ?thing")

    (Beat "ask-test" "ask-test" morgan.id
     "‘I thought the fold might lift, but I wanted to see it,’ Morgan says. They remember the little line of writing showing when the practice paper rose. ‘It was only blue ribbon. We didn't need Mei's real words to find out.’ They glance at Mei and leave her to decide who should hear anything more about her draft."
     "Morgan described what the practice test showed."
     :after #("test-fold")
     :pattern "ask ?thing about the test")

    (Beat "ask-clip" "ask-clip" ida.id
     "Ida points to the small brown clip at the board. ‘It belongs to the hall. I use the board for notices, and this one stays here.’ Its plain wooden face catches the soft light. She presses a finger beside it, not over its grip. ‘A firm hold at the top doesn't tell us what a folded edge will do.’"
     "Ida identified the hall's spare clip and its place."
     :after #("catch-draft")
     :pattern "ask ?thing about the clip")

    (Beat "ask-draft" "ask-draft" mei.id
     "‘When Ida brought my draft to the board, the writing was folded inward,’ Mei says. ‘I saw the corner start to lift and thought someone might read it.’ She looks at the practice ledge, then at you. ‘I'm glad we used different words for a test. I want to choose when I tell people what's in the real draft.’"
     "Mei described what she saw before the draft came free."
     :after #("test-fold")
     :pattern "ask ?thing about the draft"))

  :rooms [road.id hall.id]
  :closed [hall.id]
  :cast {ida.id road.id mei.id road.id morgan.id road.id}
  :props {clip.id edge edge road.id ledge road.id draft edge
          practice morgan.id notice None}
  :local {edge (Entity "feature" "the board edge" #("board edge")
                 "The low edge of the outside notice board, beside the path.")
          ledge (Entity "feature" "the test ledge" #("test ledge" "ledge")
                  "A low ledge beside the board, with room for a scrap of paper.")
          draft (Entity "feature" "Mei's folded draft" #("draft" "folded draft")
                  "Mei's folded draft has writing on the inside.")
          practice (Entity "feature" "the practice paper" #("practice paper" "scrap")
                     "A folded scrap used to test whether a line stays covered.")
          notice (Entity "feature" "the new sheet" #("new sheet" "sheet")
                   "A clean sheet for the meeting line.")}
  :fixtures [clip.id edge ledge draft practice notice]
  :open-holders {edge "on" ledge "on"}
  :aliases {ida.id #("ida") mei.id #("mei") morgan.id #("morgan")
            clip.id #("spare clip" "clip")}
  :answers {"where is the draft" draft-place
            "where is the clip" clip-place
            "where is the practice paper" practice-place
            "where is the new sheet" sheet-place
            "what happened to the fold" fold-result
            "what is on the board" public-state
            "who knows the surprise" surprise-state
            "what did mei choose" choice-state}
  :village v))

(setv common
 #("catch the draft with mei"
   "where is the draft"
   "hear the secret from mei"
   "predict the fold with morgan"
   "where is the practice paper"
   "test the fold with morgan"
   "where is the practice paper"
   "consider the edge with morgan"
   "hear the notice plan from ida"
   "make a plan with mei"))

(setv walkthroughs
 {"public-end"
    (+ common
       #("choose a public line with mei"
         "where is the new sheet"
         "write the public line with mei"
         "where is the new sheet"
         "check the public line with mei"
         "clip the notice with ida"
         "where is the new sheet"
         "read the posted line with morgan"
         "finish the public notice with ida"))
  "private-end"
    (+ common
       #("choose a private message with mei"
         "where is the new sheet"
         "write the private line with mei"
         "where is the new sheet"
         "share the song with mei"
         "pass the card to morgan"
         "where is the new sheet"
         "confirm the message with morgan"
         "finish the private message with morgan"))})

(setv optional-walkthroughs
 {"public-end"
    (+ common
       #("ask morgan about the test"
         "ask ida about the clip"
         "ask mei about the draft"
         "choose a public line with mei"
         "write the public line with mei"
         "check the public line with mei"
         "clip the notice with ida"
         "read the posted line with morgan"
         "finish the public notice with ida"))
  "private-end"
    (+ common
       #("choose a private message with mei"
         "write the private line with mei"
         "share the song with mei"
         "pass the card to morgan"
         "ask morgan about the test"
         "ask ida about the clip"
         "ask mei about the draft"
         "confirm the message with morgan"
         "finish the private message with morgan"))})
