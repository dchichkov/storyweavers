"A note held back on Dove Street."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      tari (v.fact "tari-okoro")
      billy (v.fact "billy-dean")
      emmett (v.fact "emmett-reed")
      seed-house (v.fact "spinney-seed-house")
      kiln (v.fact "pear-tree-kiln")
      dove (v.fact "dove-street")
      spinney (v.fact "church-spinney"))

(assert (= (get tari.fields "pronouns") "she"))
(assert (and (= (get billy.fields "pronouns") "he")
             (= (get emmett.fields "pronouns") "he")))
(assert (and (= (get tari.fields "role") "potter")
             (in kiln.id (tari.targets "works-at"))))
(assert (and (in billy.id (tari.targets "neighbor"))
             (in emmett.id (tari.targets "neighbor"))))
(assert (and (seed-house.allowed? "manage" tari.id)
             (= (get seed-house.fields "access") "staff")
             (= (dove.attribute "access") "open")
             (in spinney.id (dove.targets "joins"))))

(setv entry-room dove.id
      anchor-facts #("tari-okoro" "billy-dean" "emmett-reed"
                     "spinney-seed-house" "pear-tree-kiln"
                     "dove-street" "church-spinney")
      draft "tari-note-draft"
      tray "tari-note-tray"
      board "tari-note-board"
      sample "tari-note-sample"
      notice "tari-note-notice"
      ledge "tari-note-ledge"
      answer-slip "tari-note-answer")

(defn draft-place [w] (at-item w draft))
(defn notice-place [w] (at-item w notice))
(defn sample-place [w] (at-item w sample))
(defn answer-place [w] (at-item w answer-slip))

(defn chosen-route [w]
  (cond
    (.get w.story "public-choice")
      "Tari chose a short public notice. It doesn't include the private request."
    (.get w.story "private-choice")
      "Tari chose to send the folded request directly to Emmett."
    True
      "Tari hasn't chosen between a public notice and a private request."))

(defn private-knowledge [w]
  (if (.get w.story "deliver-draft")
    "Tari and Billy knew about the letter. Emmett has now read the request too."
    "Tari and Billy know about the letter. Emmett hasn't received the request."))

(defn board-state [w]
  (cond
    (.get w.story "swap-display")
      "The short public notice is on the board. Billy's frame sample is on the tray."
    (.get w.story "test-spring")
      "The spring won't hold both pieces. Billy's frame sample is still on the board."
    True
      "Billy's frame sample is on the board. There is no public notice on it."))

(defn billy-plan [w]
  (cond
    (.get w.story "public-end")
      "Billy is staying by the board for a while instead of starting his frame work."
    (.get w.story "swap-display")
      "Billy has made room for the notice. He still needs to decide how long to stay."
    (.get w.story "private-choice")
      "Billy can leave the sample on the board while the request goes to Emmett."
    True
      "Billy wants to start his frame work, but first he wants to help Tari."))

(setv story-type
  (connected-story
    "Tari's Folded Request"
    dove.id
    "Billy raises a folded sheet toward a little board on Dove Street. Tari catches sight of the writing and says, very softly, ‘Wait. Not that side.’ Billy's hand stops just short of the spring. A wooden frame sample hangs on the board; a shallow tray stands below it. Across the bend, Church Spinney rises toward the Seed House and the kiln."
    "Help Tari decide what should be public and what should reach Emmett."
    {"public-end" #("notice-on-board"
                    "The short notice stays on the board while Billy waits beside it.")
     "private-end" #("request-with-emmett"
                     "Emmett keeps the request and leaves his answer on the ledge.")}
    #(
      (Beat "stop-billy" "stop-billy" billy.id
        "You call to Billy before his hand reaches the spring. He lowers the sheet at once. ‘I thought a notice would be quicker,’ he says, his low voice almost lost under the sound of boots on the paving. Tari holds out her hand, then waits for him to hear her. The folded sheet is still in Billy's hand; nothing has gone onto the board."
        "Billy stopped before putting up the sheet."
        :pattern "call ?thing back from the board")

      (Beat "hear-tari" "hear-tari" tari.id
        "Tari draws Billy a little aside. ‘I want to ask Emmett if he'll help mend a letter,’ she says. ‘It's a letter I don't want everyone to read about.’ She speaks softly, but her quick look at the board is clear. She would also like anyone looking for her to know she may be away for a little while. Those are two different things to say."
        "Tari separated her private request from a public message."
        :after #("stop-billy")
        :pattern "hear what ?thing wants kept private")

      (Beat "billy-mistake" "billy-mistake" billy.id
        "Billy looks at the sheet and gives a short sigh. ‘I wrote that you needed help with a letter. I thought I was saving you a walk.’ He hadn't asked which words could go up. He turns the writing toward himself instead of the street. Tari says, ‘You were trying to help. Let's make sure the help reaches the right person.’"
        "Billy recognized that his draft gives away Tari's private detail."
        :after #("hear-tari")
        :pattern "ask ?thing about his draft")

      (Beat "fold-draft" "fold-draft" billy.id
        "You ask Billy to fold the writing inward. He creases the sheet with his broad thumb and sets it on the tray, where the blank outside faces up. The spring on the board gives a little click in the breeze. Tari watches the sheet settle. ‘Thank you,’ she says. ‘Now we can decide before anyone puts anything up.’"
        "Billy folded the draft and placed it on the tray."
        :after #("billy-mistake")
        :reveal #(#(draft tray))
        :pattern "fold the draft with ?thing")

      (Beat "test-words" "test-words" tari.id
        "Tari tries a few words aloud: ‘Back a little later.’ She shakes her head. ‘That tells people where not to wait, but it doesn't ask Emmett anything.’ Then she smiles. ‘It also doesn't tell the street about my letter. That's useful.’ She wants Emmett to have a real choice, not a message that makes his answer for him."
        "Tari tested a public message and saw what it could not say."
        :after #("fold-draft")
        :pattern "test the short words with ?thing")

      (Beat "check-board" "check-board" billy.id
        "Billy points out the frame sample hanging under the board's single spring. The wood is smooth at one corner and rough at another, so someone can see the difference a little work makes. ‘I was going to start another frame today,’ he says. ‘The sample can stay here while I work.’ He gives the spring a tap; it clicks but holds."
        "Billy showed you his frame sample and the board's spring."
        :after #("fold-draft")
        :pattern "check the spring with ?thing")

      (Beat "weigh-routes" "weigh-routes" tari.id
        "Tari looks from the folded sheet to the board. ‘We could put up only the short message. Billy could stay here and tell anyone who asks that I'm away.’ She looks up the rising street. ‘Or you could take this request straight to Emmett. I'd like him to know why I'm asking, but I don't need the whole street to know.’ She leaves the sheet where it is."
        "Tari offered a public message or a direct private request."
        :after #("test-words" "check-board")
        :pattern "weigh the two routes with ?thing")

      (Beat "public-choice" "public-choice" tari.id
        "You suggest the short public message. Tari agrees. ‘Just that I'm away for a little while,’ she says. ‘Not why, and not Emmett's name.’ She wants a chance to find Emmett herself later rather than have the board speak for him. Billy nods and reaches for a clean piece of card, but the folded draft remains on the tray."
        "Tari chose the public message without moving the draft."
        :after #("weigh-routes")
        :group "message-choice"
        :pattern "choose the public words with ?thing")

      (Beat "return-draft" "return-draft" billy.id
        "Billy lifts the folded draft from the tray and gives it to Tari. She slips it into her deep pocket. ‘I'll ask Emmett myself when I see him,’ she says. Billy picks up his pencil, then pauses over the clean card. ‘Away for a little while,’ he repeats, checking the words with her. Tari nods. The board still holds only the frame sample."
        "Billy returned the private draft to Tari."
        :after #("public-choice")
        :reveal #(#(draft tari.id))
        :pattern "return the folded draft with ?thing")

      (Beat "test-spring" "test-spring" billy.id
        "Billy writes the short message on the clean card. When he tries the card beside his sample, the spring lifts at one end and the sample slips. He catches it before it falls. ‘Oh. I thought it would hold both,’ he says. He puts the sample back under the spring and keeps the new card in his hand. The little click had not told him enough."
        "Billy discovered that the spring cannot hold both pieces."
        :after #("return-draft")
        :reveal #(#(notice billy.id))
        :pattern "try the new card with ?thing")

      (Beat "swap-display" "swap-display" billy.id
        "You steady the sample while Billy takes it from the spring. He sets it on the tray, then slides the short notice onto the board. The card stays in place when he lets go. ‘There goes my display,’ he says, looking at the sample's carefully smoothed corner. ‘I didn't expect the notice to cost me that space.’ Tari thanks him; he gives a small, disappointed smile."
        "Billy replaced his frame sample with the public notice."
        :after #("test-spring")
        :reveal #(#(sample tray) #(notice board))
        :pattern "make room on the board with ?thing")

      (Beat "public-end" "public-end" billy.id
        "Billy looks toward his work, then settles beside the board instead. ‘I'll stay here a while. If anyone comes for you, I can point to the card.’ Starting his frame will have to wait; without the sample on show, he wants to be there to speak to people himself. Tari touches the pocket holding the draft and says, ‘I'll come back for you both.’"
        "Billy stayed by the notice and postponed his frame work."
        :after #("swap-display")
        :pattern "leave the board in the care of ?thing")

      (Beat "private-choice" "private-choice" tari.id
        "You suggest taking the folded request to Emmett. Tari agrees, but asks you not to read it aloud on the way. ‘He can say no,’ she adds. ‘I want him to know what the letter needs before he decides.’ Billy lets out a breath. His sample can keep its place on the board. Tari's choice has not moved the sheet from the tray."
        "Tari chose a direct request without moving the draft."
        :after #("weigh-routes")
        :group "message-choice"
        :pattern "choose the private request with ?thing")

      (Beat "seal-draft" "seal-draft" tari.id
        "Tari takes the folded draft, adds a small line for Emmett, and tucks the end of the paper under its fold. She gives it to you with the writing inside. ‘Please put it in his hand,’ she says. Billy points up the bend toward Church Spinney. The sheet rests in your pack; the frame sample remains on the board."
        "Tari folded the request shut and gave it to you."
        :after #("private-choice")
        :reveal #(#(draft "pack"))
        :pattern "receive the folded request from ?thing")

      (Beat "deliver-draft" "deliver-draft" emmett.id
        "Emmett is standing on Church Spinney near a low ledge. You give him Tari's folded sheet. He turns away from the open street to read it, his silver hair moving in the breeze. ‘A letter,’ he says quietly. ‘She wants to know if I can mend it.’ He folds the sheet again and keeps it in his hand while he thinks."
        "Emmett received and read Tari's private request."
        :after #("seal-draft")
        :carry #(draft)
        :reveal #(#(draft emmett.id))
        :pattern "deliver the folded request to ?thing")

      (Beat "emmett-answer" "emmett-answer" emmett.id
        "Emmett runs a finger along the fold, careful not to open it again. ‘I can look at the tear with her,’ he says. ‘I won't promise a perfect mend before I've seen it.’ His warm voice grows a little firmer. He finds a small slip of paper and writes a simple yes, then holds it for a moment while the ink dries."
        "Emmett agreed to look at the letter without promising a result."
        :after #("deliver-draft")
        :pattern "hear the answer from ?thing")

      (Beat "private-end" "private-end" emmett.id
        "Emmett sets his little answer slip on the low ledge for you to see. It says only ‘Yes.’ He keeps Tari's folded request in his hand. ‘Please tell her I'll come and look,’ he says. From here the bend hides Billy's board, but Emmett knows he has answered Tari rather than a notice for everyone."
        "Emmett kept the request and placed his answer on the ledge."
        :after #("emmett-answer")
        :reveal #(#(answer-slip ledge))
        :pattern "leave the answer ready with ?thing")

      (Beat "tari-letter" "tari-letter" tari.id
        "Tari rubs a little dry clay from one cuff. ‘The letter matters to me,’ she says, ‘and the tear runs close to some writing. I don't know how to mend it without covering a word.’ She doesn't show you the letter. She says that asking Emmett to look is not the same as asking him to tell anyone what he sees."
        "Tari explained why she wanted help with the letter."
        :after #("weigh-routes")
        :pattern "ask ?thing about the tear")

      (Beat "tari-work" "tari-work" tari.id
        "Tari looks toward Church Spinney. ‘I work at the kiln, and I help manage the Seed House too,’ she says. ‘Today I only need to ask my neighbor a question.’ She smiles at the thought of making a pot to hold a torn letter. ‘That would keep it in one place, but it wouldn't mend the paper, would it?’"
        "Tari spoke about her work and the paper she wants mended."
        :after #("weigh-routes")
        :pattern "ask ?thing about her work")

      (Beat "billy-words" "billy-words" billy.id
        "Billy taps his pencil against his palm. ‘I heard “help” and started making a notice before I'd heard the rest,’ he says. ‘At the frame shop I like a clear plan before I cut. I could have done with that here.’ He gives the pencil a look as if it had gone ahead without him, and Tari laughs."
        "Billy described how he came to write the draft."
        :after #("weigh-routes")
        :pattern "ask ?thing why he wrote it")

      (Beat "billy-sample" "billy-sample" billy.id
        "Billy describes the little frame sample rather than asking you to judge it. ‘That rough corner is how the wood came to me. The smooth corner took a good deal longer than it looks.’ He turns his hands as though holding a frame. ‘I wanted people to see both. A finished corner on its own doesn't show the work between them.’"
        "Billy explained what he wanted his frame sample to show."
        :after #("check-board")
        :pattern "ask ?thing about the frame sample")
      )
    :rooms [dove.id spinney.id seed-house.id kiln.id]
    :closed [seed-house.id kiln.id]
    :cast {tari.id dove.id billy.id dove.id emmett.id spinney.id}
    :props {draft billy.id
            tray dove.id
            board dove.id
            sample board
            notice None
            ledge spinney.id
            answer-slip None}
    :local {draft (Entity "feature" "the folded draft" #("draft" "folded request")
                    "A sheet folded with its writing on the inside.")
            tray (Entity "feature" "the shallow tray" #("tray")
                   "A shallow tray below the little board.")
            board (Entity "feature" "the little board" #("board")
                    "A small public board with a single spring.")
            sample (Entity "feature" "the frame sample" #("sample")
                     "A wooden frame sample with one rough corner and one smooth corner.")
            notice (Entity "feature" "the short notice" #("notice" "card")
                     "A card saying that Tari is away for a little while.")
            ledge (Entity "feature" "the low ledge" #("ledge")
                    "A low ledge beside the public street.")
            answer-slip (Entity "feature" "the answer slip" #("answer" "slip")
                          "A small slip of paper with a simple yes on it.")}
    :fixtures [draft tray board sample notice ledge answer-slip]
    :open-holders {tray "on" board "on" ledge "on"}
    :aliases {tari.id #("tari")
              billy.id #("billy")
              emmett.id #("emmett")}
    :answers {"where is the draft" draft-place
              "where is the notice" notice-place
              "where is the frame sample" sample-place
              "where is the answer" answer-place
              "what has tari chosen" chosen-route
              "who knows about the letter" private-knowledge
              "what is on the board" board-state
              "what will billy do" billy-plan}
    :village v))

(setv common
  #("call billy back from the board"
    "hear what tari wants kept private"
    "ask billy about his draft"
    "where is the draft"
    "fold the draft with billy"
    "where is the draft"
    "test the short words with tari"
    "check the spring with billy"
    "weigh the two routes with tari"))

(setv public-route
  #("choose the public words with tari"
    "what has tari chosen"
    "where is the draft"
    "return the folded draft with billy"
    "where is the draft"
    "where is the notice"
    "try the new card with billy"
    "where is the notice"
    "where is the frame sample"
    "make room on the board with billy"
    "where is the frame sample"
    "where is the notice"
    "leave the board in the care of billy"))

(setv private-route
  #("choose the private request with tari"
    "what has tari chosen"
    "where is the draft"
    "receive the folded request from tari"
    "where is the draft"
    "go to church spinney"
    "where is the draft"
    "deliver the folded request to emmett"
    "where is the draft"
    "who knows about the letter"
    "hear the answer from emmett"
    "where is the answer"
    "leave the answer ready with emmett"))

(setv walkthroughs
  {"public-end" (+ common public-route)
   "private-end" (+ common private-route)})

(setv optional-walkthroughs
  {"public-end"
   (+ common
      #("ask tari about the tear"
        "ask tari about her work"
        "ask billy why he wrote it"
        "ask billy about the frame sample"
        "what is on the board")
      public-route)
   "private-end"
   (+ common
      #("ask tari about the tear"
        "ask tari about her work"
        "ask billy why he wrote it"
        "ask billy about the frame sample"
        "who knows about the letter")
      private-route)})
