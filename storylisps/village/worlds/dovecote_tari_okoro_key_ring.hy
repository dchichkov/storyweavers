"An early arrival and a folded invitation on Dove Street."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      ring (v.fact "tari-okoro-key-ring")
      tari (v.fact "tari-okoro")
      billy (v.fact "billy-dean")
      emmett (v.fact "emmett-reed")
      home (v.fact "dovecote-29-dove-street")
      street (v.fact "dove-street")
      patch "early-welcome-patch"
      board "early-welcome-board"
      sheet "early-welcome-invitation"
      stone "early-welcome-stone")

(assert (and (= (ring.attribute "base") "steel")
             (= (ring.one "owner") tari.id)
             (ring.allowed? "shift" tari.id)))
(assert (and (= (get tari.fields "pronouns") "she")
             (= (get billy.fields "pronouns") "he")
             (= (get emmett.fields "pronouns") "he")))
(assert (and (= (get home.fields "access") "family")
             (= (home.one "street") street.id)))
(assert (and (= (street.attribute "access") "open")
             (in "church-spinney" (street.targets "joins"))))
(assert (and (in billy.id (tari.targets "neighbor"))
             (in emmett.id (tari.targets "neighbor"))))

(setv entry-room street.id
      anchor-facts #("tari-okoro-key-ring" "tari-okoro" "billy-dean"
                     "emmett-reed" "dovecote-29-dove-street" "dove-street"))

(defn invitation-place [w]
  (at-item w sheet))

(defn ring-place [w]
  (at-item w ring.id))

(defn stone-place [w]
  (at-item w stone))

(defn choice-state [w]
  (cond
    (in "choose-board" w.story)
      "Emmett chose the board. He can help welcome people beside the written invitation."
    (in "choose-voice" w.story)
      "Emmett chose to keep the invitation with him and give the welcome in his own words."
    (in "offer" w.story)
      "Emmett can choose the board or keep the invitation and speak. He has not chosen yet."
    True
      "Emmett has not been offered the two ways to join in yet."))

(defn early-state [w]
  (cond
    (in "hear-emmett" w.story)
      "Emmett came early because he thought the invitation was for two people, not for two o'clock."
    (in "greet" w.story)
      "Emmett has arrived early. He has not yet explained what he thought the invitation meant."
    True
      "Emmett is here before the welcome. He has not yet explained why."))

(defn billy-state [w]
  (cond
    (in "gust" w.story)
      "Billy folded the invitation because he thought Emmett should wait. A gust caught it and it fell."
    True
      "Billy is holding the invitation. He thinks Emmett may have come before he was wanted."))

(defn welcome-state [w]
  (cond
    (in "board-end" w.story)
      "The invitation is held on the board, and Emmett is ready to welcome people beside it."
    (in "voice-end" w.story)
      "Emmett has the folded invitation and is ready to welcome people in his own words."
    (in "board-rehearsal" w.story)
      "Emmett has tried a spoken welcome beside the board; the welcome has not begun."
    (in "voice-rehearsal" w.story)
      "Emmett has tried his own words; the welcome has not begun."
    (in "offer" w.story)
      "Tari wants Emmett to take part. The welcome has not begun."
    True
      "The welcome has not begun."))

(setv story-type
  (connected-story
    "Emmett and the Folded Two"
    street.id
    "A folded invitation flicks in Billy's hand on Dove Street. Emmett has arrived early for Tari's little street welcome, but Billy thinks he may have come before he was wanted. Tari calls from outside her door, her fair hair, woven in three strands, moving in the breeze. ‘Wait, I didn't mean that!’ Emmett looks ready to walk away."
    "Find out what the invitation meant and help Emmett take part in a way he chooses."
    {"board-end" #("welcome-by-board"
                   "The board stays on the street, with the invitation held open. Emmett takes his place beside it.")
     "voice-end" #("welcome-by-voice"
                   "Emmett keeps the folded invitation. His welcome can travel with him along the street.")}

    #((Beat "greet" "greet-early" emmett.id
       "‘Hello,’ you say. Emmett turns back, one hand on his satchel. ‘I'm early,’ he says, with a quick, uncertain smile. ‘I thought that might be better than arriving when there was no room for me.’ Tari calls that there is room. Billy glances down at the folded paper, then at Emmett, as though the two answers don't quite fit."
       "Emmett stayed long enough to talk."
       :pattern "greet ?thing before the welcome")

      (Beat "gust" "catch-gust" billy.id
       "Billy folds the invitation smaller. ‘I thought you could wait until the two were ready,’ he tells Emmett. The breeze catches a corner before Billy can close his hand. The sheet glides down onto a clear patch of paving. Billy reaches too late. ‘Oh. I meant to keep it tidy, not send it off.’ Tari steps toward the patch."
       "Billy's folded invitation fell onto the paving."
       :after #("greet") :reveal #(#(sheet patch))
       :pattern "watch the breeze with ?thing")

      (Beat "read-sheet" "read-invitation" sheet
       "You crouch beside the sheet and open the fold enough to read: ‘Come at two for the welcome.’ Below that, Tari has drawn three small cups. Billy reads over your shoulder. ‘At two,’ he says slowly. ‘I heard two and thought there were only two places.’ The paper lifts at one edge, then settles back on the paving."
       "The invitation gives a time, not a number of places."
       :after #("gust") :pattern "read the words on ?thing")

      (Beat "hear-emmett" "hear-early" emmett.id
       "Emmett gives a small laugh, though his face is warm. ‘I heard “two” too. I thought two people were doing the welcome, so I came early to see if I could help before they began.’ He looks at Tari. ‘I didn't want to stand in somebody else's place.’ Tari shakes her head. ‘I wanted you there with us.’"
       "Emmett explained why he arrived early."
       :after #("read-sheet") :pattern "hear why ?thing came early")

      (Beat "bring-ring" "bring-ring" tari.id
       "Tari pats her pocket and stops. ‘My key ring is still at home. Would you watch the invitation while I fetch it? I need it with me later.’ She goes to her own door and returns with the small, dull blue ring in her hand. ‘There. I nearly went without it.’ She keeps it; she hasn't offered it to anyone else."
       "Tari brought her own key ring from home."
       :after #("hear-emmett") :reveal #(#(ring.id tari.id))
       :pattern "wait while ?thing fetches her ring")

      (Beat "test-fold" "test-fold" billy.id
       "Billy points at the little board beside the patch. ‘I thought a tight fold would keep the invitation still,’ he says. He holds a finger near the lifted corner without moving the sheet. The breeze raises it again. ‘That didn't work, did it?’ Emmett suggests the stone beside the board. Billy nods, but waits for Emmett to say how he wants to join in."
       "Billy noticed that his fold did not hold the invitation still."
       :after #("bring-ring") :pattern "consider the fold with ?thing")

      (Beat "offer" "offer-welcome" emmett.id
       "You point out two ways Emmett could help. The invitation could lie open on the board, held by the stone, while he welcomes people beside it. Or he could keep the paper folded and carry the welcome in his own words. Tari likes both ideas. ‘You don't need to read from it,’ she says. Emmett looks from the board to the street."
       "Emmett was offered two ways to join the welcome."
       :after #("test-fold") :pattern "offer two ways to ?thing")

      (Beat "choose-board" "choose-board" emmett.id
       "‘The board, please,’ Emmett says. ‘I like having the words there, even if I don't read them aloud.’ He points to a clear part of the board. Billy offers the stone to hold the paper against the breeze. Nobody moves either thing yet. Tari waits beside Emmett while you get ready to lift the invitation from the paving."
       "Emmett chose the board; the invitation has not moved."
       :after #("offer") :group "welcome-choice"
       :pattern "choose the board with ?thing")

      (Beat "spread-board" "spread-board" billy.id
       "With Billy holding the board steady, you lift the invitation from the patch and spread it across the wood. The crease still runs through the word ‘two’, but the time can be read. Emmett leans closer, then steps back to give you room. A corner begins to rise. ‘The stone next,’ Billy says, keeping his hand on the board."
       "The invitation moved from the paving onto the board."
       :after #("choose-board") :reveal #(#(sheet board))
       :pattern "spread the invitation with ?thing")

      (Beat "weight-sheet" "weight-sheet" billy.id
       "You set the small stone on the edge of the invitation while Billy steadies the board. It covers one drawn cup but leaves the words clear. The raised corner drops. Emmett tries blowing across the board; the paper flutters but stays in place. ‘That is a better use for a stone than my pocket,’ Billy says, and lets go of the board."
       "The stone holds the invitation on the board."
       :after #("spread-board") :reveal #(#(stone sheet))
       :pattern "weight the paper with ?thing")

      (Beat "board-rehearsal" "try-board-welcome" emmett.id
       "Emmett stands beside the board and tries a welcome. ‘Come and have a cup with us. There's room.’ His first words are quiet. Tari moves a little farther away and says she can hear the second sentence. Emmett tries the first one again, louder this time. He smiles at the board, then at Tari, without needing to read from the paper."
       "Emmett tried a spoken welcome beside the board."
       :after #("weight-sheet") :pattern "try the board welcome with ?thing")

      (Beat "board-end" "begin-board-welcome" tari.id
       "Tari takes her place beside Emmett as the first people approach. Billy points out the open invitation, and Emmett calls, ‘Come and have a cup with us!’ This time his voice carries. Tari's key ring stays in her hand; she slips it into her pocket for later. The stone holds the invitation on the board, with its time visible."
       "Emmett welcomed people beside the open invitation."
       :after #("board-rehearsal") :pattern "begin beside the board with ?thing")

      (Beat "choose-voice" "choose-voice" emmett.id
       "‘I'll carry the words,’ Emmett says. ‘If the paper stays folded, I can go to someone who can't see the board.’ He wants to keep the invitation with him, not leave it on display. Tari likes the thought of a welcome that can move. The sheet is still on the paving, and the stone is still beside the board."
       "Emmett chose to keep the invitation; it has not moved."
       :after #("offer") :group "welcome-choice"
       :pattern "choose the spoken welcome with ?thing")

      (Beat "fold-for-emmett" "fold-for-emmett" emmett.id
       "You lift the invitation from the paving, fold it along Billy's crease, and hand it to Emmett. He tucks the folded sheet into his satchel. ‘Now I won't have to stand at the board,’ he says. The written time is hidden, which Billy had hoped to avoid. Emmett points along the street: he can carry the message to someone farther away."
       "Emmett received and kept the folded invitation."
       :after #("choose-voice") :reveal #(#(sheet emmett.id))
       :pattern "hand the folded invitation to ?thing")

      (Beat "voice-rehearsal" "try-spoken-welcome" emmett.id
       "Emmett takes a few steps along the paving and turns toward you. ‘Tari is giving a welcome at two. Come and have a cup with us.’ He returns with a broad smile. ‘I can say it without looking.’ Billy admits that a board would not have reached that far. Tari asks Emmett to use his own words rather than copy hers."
       "Emmett tried carrying the welcome in his own words."
       :after #("fold-for-emmett") :pattern "try the spoken welcome with ?thing")

      (Beat "voice-arrange" "arrange-spoken-welcome" billy.id
       "Billy offers to stay near the board while Emmett moves along the street. ‘I'll tell anyone who comes this way where to find you,’ he says. Emmett likes that he won't have to hurry back after every greeting. Tari points out a person approaching from the bend. Emmett takes a breath and waits until they are close enough to hear him."
       "Billy agreed to stay near the board while Emmett speaks."
       :after #("voice-rehearsal") :pattern "arrange the spoken welcome with ?thing")

      (Beat "voice-end" "begin-spoken-welcome" emmett.id
       "Emmett walks toward the approaching person and offers a cup and a welcome in his own warm voice. The invitation stays folded in his satchel, so its written time cannot be seen from the board. But he can go farther than the board could, and he does. Behind him Tari smiles, her key ring in her pocket, while Billy greets another arrival."
       "Emmett carried the spoken welcome along the street."
       :after #("voice-arrange") :pattern "begin the moving welcome with ?thing")

      (Beat "billy-memory" "ask-billy-fold" billy.id
       "‘I was trying to make the invitation smaller while Emmett waited,’ Billy says. ‘Then the wind took it. I thought “two” meant two people, and I took action before I asked Tari.’ He rubs a thumb over his empty palm and laughs at himself. ‘A builder ought to notice when a fold doesn't hold against a breeze.’"
       "Billy described his mistake with the invitation."
       :after #("gust") :pattern "ask ?thing about his fold")

      (Beat "emmett-wish" "ask-emmett-wish" emmett.id
       "‘I like knowing what the words say,’ Emmett tells you, ‘but I don't want to spend the whole welcome reading them.’ He would rather look at the people arriving. ‘A person can say hello before they know quite what to say next. That's still a welcome, isn't it?’ His smile makes the question sound a little less uncertain."
       "Emmett described the kind of welcome he likes."
       :after #("hear-emmett") :pattern "ask ?thing about greeting people")

      (Beat "tari-ring" "ask-tari-ring" tari.id
       "Tari opens her hand just long enough for you to see the small steel ring. Its blue finish is dull, and the edge looks round. ‘I keep it at home when I don't need it,’ she says. ‘I nearly left without it today.’ She closes her hand again. The ring is hers, and she hasn't lent it to anyone."
       "Tari showed her key ring without lending it."
       :after #("bring-ring") :pattern "ask ?thing about her ring")

      (Beat "billy-board" "ask-billy-board" billy.id
       "Billy taps the edge of the board. ‘It's broad enough for the invitation, but the wind gets under a loose corner.’ He points to the little stone. ‘That would hold an edge, though it would hide a bit of the drawing.’ He looks toward Emmett. ‘Or we don't need the board at all. I was too quick to settle things before.’"
       "Billy explained what the board and stone could do."
       :after #("offer") :pattern "ask ?thing about the board"))

    :rooms [street.id home.id]
    :closed [home.id]
    :cast {tari.id street.id billy.id street.id emmett.id street.id}
    :props {ring.id home.id patch street.id board patch sheet billy.id stone patch}
    :local
      {patch (Entity "feature" "the clear patch" #("patch")
               "A clear patch of paving beside the board.")
       board (Entity "feature" "the small board" #("board")
               "A small wooden board with room for an open sheet.")
       sheet (Entity "feature" "the invitation" #("invitation" "sheet")
               "A sheet with a fold through its middle and three small cups drawn on it.")
       stone (Entity "feature" "the small stone" #("stone")
               "A small, flat stone that can hold an edge of paper.")}
    :fixtures [ring.id patch board sheet stone]
    :open-holders {patch "on" board "on" sheet "on"}
    :aliases {tari.id #("tari") billy.id #("billy") emmett.id #("emmett")
              ring.id #("key ring" "ring")}
    :answers {"where is the invitation" invitation-place
              "where is taris key ring" ring-place
              "where is the stone" stone-place
              "what did emmett choose" choice-state
              "why did emmett come early" early-state
              "what did billy do" billy-state
              "what is happening to the welcome" welcome-state}
    :village v))

(setv common
  #("greet emmett before the welcome"
    "where is the invitation"
    "watch the breeze with billy"
    "where is the invitation"
    "read the words on invitation"
    "hear why emmett came early"
    "where is taris key ring"
    "wait while tari fetches her ring"
    "where is taris key ring"
    "consider the fold with billy"
    "offer two ways to emmett"))

(setv board-route
  #("what did emmett choose"
    "choose the board with emmett"
    "what did emmett choose"
    "where is the invitation"
    "spread the invitation with billy"
    "where is the invitation"
    "where is the stone"
    "weight the paper with billy"
    "where is the stone"
    "try the board welcome with emmett"
    "begin beside the board with tari"))

(setv voice-route
  #("what did emmett choose"
    "choose the spoken welcome with emmett"
    "what did emmett choose"
    "where is the invitation"
    "hand the folded invitation to emmett"
    "where is the invitation"
    "try the spoken welcome with emmett"
    "arrange the spoken welcome with billy"
    "begin the moving welcome with emmett"))

(setv walkthroughs
  {"board-end" (+ common board-route)
   "voice-end" (+ common voice-route)})

(setv optional-commands
  #("ask billy about his fold"
    "ask emmett about greeting people"
    "ask tari about her ring"
    "ask billy about the board"
    "why did emmett come early"
    "what did billy do"))

(setv optional-walkthroughs
  {"board-end" (+ common optional-commands board-route)
   "voice-end" (+ common optional-commands voice-route)})
