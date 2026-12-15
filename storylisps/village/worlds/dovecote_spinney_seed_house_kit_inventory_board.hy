"An afternoon seen through a window, and a board lent in the street."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      board (v.fact "spinney-seed-house-kit-inventory-board")
      house (v.fact "spinney-seed-house")
      street (v.fact "church-spinney")
      tari (v.fact "tari-okoro")
      billy (v.fact "billy-dean")
      emmett (v.fact "emmett-reed")
      kiln (v.fact "pear-tree-kiln")
      paper "seed-window-paper"
      crate "seed-window-crate")

(assert (= (board.attribute "base") "wood"))
(assert (= (board.one "owner") house.id))
(assert (and (board.allowed? "take" tari.id)
             (board.allowed? "shift" tari.id)
             (board.allowed? "lend" tari.id)))
(assert (and (= (get house.fields "access") "staff")
             (= (street.attribute "access") "open")
             (= (kiln.one "street") street.id)
             (in "dove-street" (street.targets "joins"))))
(assert (= #((get tari.fields "pronouns")
             (get billy.fields "pronouns")
             (get emmett.fields "pronouns"))
           #("she" "he" "he")))

(setv entry-room street.id
      anchor-facts #("spinney-seed-house-kit-inventory-board"
                     "spinney-seed-house"
                     "church-spinney"
                     "tari-okoro"
                     "billy-dean"
                     "emmett-reed"
                     "pear-tree-kiln"))

(defn board-place [w]
  (at-item w board.id))

(defn paper-place [w]
  (at-item w paper))

(defn billy-reading [w]
  (cond
    (in "read-note" w.story)
      "The open note says the board was on the hook when the first drops fell. Billy says he wrote it that afternoon."
    (in "try-fold" w.story)
      "Billy guessed that a word on the fold said outside. He couldn't read the whole note."
    True
      "Billy hasn't tried to read the folded note yet."))

(defn tari-memory [w]
  (cond
    (in "compare-afternoon" w.story)
      "Tari remembers the board on its hook when the rain began. Billy remembered seeing it outside then."
    True
      "Tari hasn't yet told you where she remembers the board when the rain began."))

(defn board-evidence [w]
  (cond
    (in "test-window" w.story)
      "The gray edge was hard to place against the window. The test suggests how Billy might have been mistaken; it doesn't settle everything that happened that afternoon."
    (in "bring-board" w.story)
      "Tari brought the board outside. Its gray edge can be compared with the window, but its plain face doesn't record where it was in the rain."
    True
      "The board is still inside. Nobody has compared its edge with the window."))

(defn emmett-story [w]
  (cond
    (in "choose-window" w.story)
      "You chose to tell Emmett first about Billy's view through the window."
    (in "choose-note" w.story)
      "You chose to tell Emmett first how Tari asked Billy to make a note."
    (in "invite-emmett" w.story)
      "Emmett is ready to hear one part first; you haven't chosen which."
    True
      "Emmett hasn't been invited to hear the account yet."))

(defn loan-state [w]
  (cond
    (in "lend-billy" w.story)
      "Tari lent the board to Billy; he has it."
    (in "lend-emmett" w.story)
      "Tari lent the board to Emmett; he has it."
    (in "request-billy" w.story)
      "Tari agreed to lend the board to Billy, but hasn't handed it to him."
    (in "request-emmett" w.story)
      "Tari agreed to lend the board to Emmett, but hasn't handed it to him."
    True
      "Tari hasn't agreed to either loan."))

(setv story-type
  (connected-story
    "Billy's Window and Tari's Board"
    street.id
    "A folded paper jumps from the pocket of Billy Dean on Church Spinney. He catches it against his sleeve just before it reaches the curb. ‘That's the afternoon,’ he says, peering at the fold. Tari Okoro stops beside him; Emmett Reed comes nearer to hear. Billy and Tari remember the rain differently. An empty crate stands by the seed house, under its wide window."
    "Find out what the paper and the board can show, then choose what to tell Emmett first."
    {"lend-billy" #("board-with-billy" "Billy has the board Tari lent him, and Emmett has heard about the view through the window.")
     "lend-emmett" #("board-with-emmett" "Emmett has the board Tari lent him, and has heard why Billy made the note.")}
    #(
      (Beat "try-fold" "try-fold" billy.id
        "Billy holds the fold close to his eyes. ‘There! Outside,’ he says. But the rest of the word is tucked under the paper, and when he tries to turn it, the wind catches the edge. He closes his hand before he can read it. ‘Perhaps that was only a round letter. I was so sure a moment ago.’ Tari looks doubtful. Emmett waits without offering a guess."
        "Billy's attempt to read the folded note failed." 
        :pattern "try the fold with ?thing")

      (Beat "flatten-note" "flatten-note" billy.id
        "Billy offers you the paper. You press it flat on the empty crate, and he puts a hand near one corner until the breeze passes. The paper has a sharp fold and a line of small writing inside. ‘It was in my pocket all this time,’ he says. ‘I'd rather see the whole thing than go on with an argument over half a word.’ Tari leans closer."
        "The visitor laid Billy's paper on the crate."
        :after #("try-fold")
        :reveal #(#(paper crate))
        :pattern "flatten the note with ?thing")

      (Beat "compare-afternoon" "compare-afternoon" tari.id
        "Tari points toward the seed house window. ‘I remember the board on its hook when the first rain came. I was inside.’ Billy shakes his head. ‘I saw its gray edge out here. I was at that window, wasn't I?’ Tari speaks softly but doesn't give way. ‘You were outside. That doesn't tell us which side of the glass the board was on.’ Emmett looks from one to the other."
        "Tari and Billy gave different memories of the start of the rain."
        :after #("flatten-note")
        :pattern "compare the afternoon with ?thing")

      (Beat "read-note" "read-note" billy.id
        "You follow the line with Billy. It says, ‘Board on hook when first drops fell.’ The word under the fold was ‘on,’ not ‘outside.’ Billy gives a short laugh, then rubs his chin. ‘That's my writing. I made the note while Tari was inside.’ He had been so keen to find his memory in it that he guessed at the hidden word. The paper stays flat on the crate."
        "Billy read his old note and discovered his mistake about the fold."
        :after #("compare-afternoon")
        :pattern "read the note with ?thing")

      (Beat "bring-board" "bring-board" tari.id
        "‘The note is useful,’ Tari says, ‘and so is the board. Wait here.’ She goes into the seed house and returns carrying its light, red wooden inventory board. She sets it on the crate beside the paper. Its face is plain, its edge round, its trim gray. ‘I can shift it,’ she says. ‘The face won't tell us where it was, but we can try the view.’"
        "Tari brought the inventory board outside and set it on the crate."
        :after #("read-note")
        :reveal #(#(board.id crate))
        :pattern "bring the board with ?thing")

      (Beat "test-window" "test-window" tari.id
        "Tari asks you to stand where Billy remembers standing. From there, the board's gray edge and the gray reflection in the window are close in color. Billy moves beside you and blinks. ‘I could have seen it through the glass. I thought the edge was outside.’ Tari nods. The test doesn't prove every movement that day, but his note and her memory now give his first claim some trouble."
        "The window test suggested a way Billy's view could have given him the wrong idea."
        :after #("bring-board")
        :pattern "test the window view with ?thing")

      (Beat "invite-emmett" "invite-emmett" emmett.id
        "Emmett steps up to the crate. ‘I heard you disagree, but I missed the start. What should I hear first?’ He smiles at Billy. ‘I don't need a winner. Give me something I can picture.’ Billy wants the window brought into it; Tari wants Emmett to know why the note was made. You can begin with either. Neither choice needs the board to move yet."
        "Emmett asked the visitor to choose where to begin."
        :after #("test-window")
        :pattern "invite ?thing to listen")

      (Beat "choose-window" "choose-window" emmett.id
        "You tell Emmett first about Billy's place outside the window and the gray edge he thought was on the street side. Emmett turns toward the glass. ‘Oh. I can see how a person might say outside and mean what they saw, not where it stood.’ Billy lets out a breath. Tari listens. The board and the note remain on the crate while Emmett considers the view."
        "The visitor began with Billy's view through the window."
        :after #("invite-emmett")
        :group "first-account"
        :pattern "tell ?thing about the window")

      (Beat "recreate-window" "recreate-window" billy.id
        "Billy stands by you and points without touching the window. ‘My eye went straight to that gray line. I didn't stop to ask which side.’ He shifts a step, and the reflection changes. ‘There, it goes again.’ Emmett tries the same place and sees the edge for himself. The board stays on the crate; this is a test of the view now, not another sighting from the afternoon in the rain."
        "Billy showed Emmett the changing view at the window."
        :after #("choose-window")
        :pattern "recreate the view with ?thing")

      (Beat "qualify-window" "qualify-window" emmett.id
        "Emmett looks back at the note. ‘So Billy wrote that the board was on the hook when the rain began. The window may explain why he remembered it outside. But neither the glass nor this note tells me every place it went later.’ Billy grins. ‘That's a better version than the one I gave you.’ Tari says she can agree to that much."
        "Emmett separated the note from the present window test."
        :after #("recreate-window")
        :pattern "weigh the window account with ?thing")

      (Beat "request-billy" "request-billy" tari.id
        "Billy asks if he may borrow the board for a short while, so he can show Emmett its edge from the other side of the street. Tari is able to lend it, and she agrees. ‘I'll hand it to you when you're ready,’ she says. Billy checks that his hands are free. The board remains on the crate; agreeing to the loan hasn't moved it."
        "Tari agreed to lend the board to Billy."
        :after #("qualify-window")
        :pattern "request the loan for billy with ?thing")

      (Beat "lend-billy" "lend-billy" tari.id
        "Tari lifts the board from the crate and puts it into Billy's hands. He holds the round edge carefully and turns the gray trim toward Emmett. ‘This was the bit I was so sure about,’ he says. Emmett laughs. ‘You can show me, and I'll try not to be so sure myself.’ Billy has the board now; the folded paper remains on the crate."
        "Tari lent the actual board to Billy."
        :after #("request-billy")
        :reveal #(#(board.id billy.id))
        :pattern "lend the board to billy with ?thing")

      (Beat "choose-note" "choose-note" emmett.id
        "You tell Emmett first that Tari asked Billy to make a note when the rain began. Billy taps the writing with one finger. ‘I could see the hook from the window, and she wanted the time remembered,’ he says. Emmett bends to read. ‘A small note for a small moment. I like that.’ The board stays on the crate, beside the paper."
        "The visitor began with Tari's request for the note."
        :after #("invite-emmett")
        :group "first-account"
        :pattern "tell ?thing about the note")

      (Beat "recover-request" "recover-request" billy.id
        "Billy remembers Tari calling through the doorway as the first drops came. ‘She said, “Please write where the board is. I may want to know later.” I had this paper and a pencil, so I did.’ Tari smiles. ‘I didn't know we'd want it for an argument.’ Emmett reads the line again. Billy's note records that moment; it doesn't list every move made afterward."
        "Billy described Tari's request and the moment he wrote the note."
        :after #("choose-note")
        :pattern "recover the request with ?thing")

      (Beat "weigh-note" "weigh-note" emmett.id
        "Emmett puts his finger beside the line, not over it. ‘It says on the hook when the rain began. That's more exact than “the board was always inside.”’ Tari says, ‘Exactly. I remember the start; I won't claim this paper tells us the rest.’ Billy nods. He is still surprised by his own mistake, but glad his old writing gives them something to work with."
        "Emmett identified what the note does and does not establish."
        :after #("recover-request")
        :pattern "weigh the written line with ?thing")

      (Beat "request-emmett" "request-emmett" tari.id
        "Emmett asks whether he may hold the board to see its round edge and plain face. ‘I can picture the note better if I know the thing it names.’ Tari says she can lend it to him for a short while. She hasn't handed it over yet. Emmett waits with his hands clear, and Billy keeps the paper from lifting in the breeze."
        "Tari agreed to lend the board to Emmett."
        :after #("weigh-note")
        :pattern "request the loan for emmett with ?thing")

      (Beat "lend-emmett" "lend-emmett" tari.id
        "Tari lifts the board from the crate and puts it into Emmett's hands. He turns it gently, looking at the gray trim and the plain red face. ‘No writing on it to answer for you,’ he says. ‘Good thing Billy had his paper.’ Billy laughs at that. Emmett has the board now, while the note remains on the crate where all three can read it."
        "Tari lent the actual board to Emmett."
        :after #("request-emmett")
        :reveal #(#(board.id emmett.id))
        :pattern "lend the board to emmett with ?thing")

      (Beat "fold-detail" "fold-detail" billy.id
        "Billy traces the old fold in the air. ‘I saw the top of one letter and made a whole word out of it. I wanted it to say outside, because that's what I remembered.’ He gives you a sideways look. ‘You don't have to repeat my first guess to make the note useful.’ He is talking about his earlier attempt, not trying to read the fold again."
        "Billy explained why he guessed at the folded word."
        :after #("read-note")
        :pattern "ask ?thing about the fold")

      (Beat "hook-detail" "hook-detail" tari.id
        "‘The board is kept on a hook in the seed house,’ Tari says. ‘It's for a list. Its face was plain when I brought it out, and the wood is light enough for me to hold in one hand.’ She touches her own palm. ‘A plain face doesn't keep a memory for us. Billy's line on the paper is the part we can actually read.’"
        "Tari described the board's usual place and its plain face."
        :after #("bring-board")
        :pattern "ask ?thing about the hook")

      (Beat "emmett-detail" "emmett-detail" emmett.id
        "Emmett says he likes a story with a place he can imagine. ‘A window helps. So does a line somebody wrote at the time. But please tell me which is a memory and which is on the paper.’ He smiles at Billy. ‘I remember plenty of things and feel very sure about them. Some of them get less certain when I meet the person who was there with me.’"
        "Emmett explained what would help him understand the account."
        :after #("invite-emmett")
        :pattern "ask ?thing what helps")

      (Beat "rain-detail" "rain-detail" billy.id
        "‘The first drops made little dark spots outside,’ Billy says. ‘I remember being pleased I had a pencil, though I didn't expect to need that line again.’ He points to the words without covering them. ‘The note says when the rain began. If I told you it proves where the board was all afternoon, I'd be adding something I didn't write.’"
        "Billy distinguished his note from a claim about the whole afternoon."
        :after #("read-note")
        :pattern "ask ?thing about the rain")
    )
    :rooms [street.id house.id]
    :closed [house.id]
    :cast {tari.id street.id billy.id street.id emmett.id street.id}
    :props {board.id house.id paper billy.id crate street.id}
    :local {paper (Entity "feature" "the folded note" #("note" "paper")
                         "A small paper with a sharp fold and a line of writing.")
            crate (Entity "feature" "the empty crate" #("crate")
                         "A low wooden crate beside the seed house window.")}
    :fixtures [board.id paper crate]
    :open-holders {crate "on"}
    :aliases {tari.id #("tari") billy.id #("billy") emmett.id #("emmett")
              board.id #("board" "inventory board")}
    :answers {"where is the board" board-place
              "where is the paper" paper-place
              "what did billy read" billy-reading
              "what does tari remember" tari-memory
              "what can the board show" board-evidence
              "what will emmett hear" emmett-story
              "what did tari lend" loan-state}
    :village v))

(setv common
  #("try the fold with billy"
    "what did billy read"
    "where is the paper"
    "flatten the note with billy"
    "where is the paper"
    "compare the afternoon with tari"
    "what does tari remember"
    "read the note with billy"
    "what did billy read"
    "where is the board"
    "bring the board with tari"
    "where is the board"
    "what can the board show"
    "test the window view with tari"
    "what can the board show"
    "invite emmett to listen"))

(setv walkthroughs
  {"lend-billy"
    (+ common #("what will emmett hear"
                "tell emmett about the window"
                "what will emmett hear"
                "recreate the view with billy"
                "weigh the window account with emmett"
                "what did tari lend"
                "request the loan for billy with tari"
                "what did tari lend"
                "where is the board"
                "lend the board to billy with tari"
                "where is the board"
                "what did tari lend"))
   "lend-emmett"
    (+ common #("what will emmett hear"
                "tell emmett about the note"
                "what will emmett hear"
                "recover the request with billy"
                "weigh the written line with emmett"
                "what did tari lend"
                "request the loan for emmett with tari"
                "what did tari lend"
                "where is the board"
                "lend the board to emmett with tari"
                "where is the board"
                "what did tari lend"))})

(setv optional-walkthroughs
  {"lend-billy"
    (+ common #("ask billy dean about the fold"
                "ask tari okoro about the hook"
                "ask emmett reed what helps"
                "ask billy dean about the rain"
                "tell emmett reed about the window"
                "recreate the view with billy dean"
                "weigh the window account with emmett reed"
                "request the loan for billy with tari okoro"
                "lend the board to billy with tari okoro"))
   "lend-emmett"
    (+ common #("tell emmett reed about the note"
                "recover the request with billy dean"
                "ask billy dean about the fold"
                "ask tari okoro about the hook"
                "ask emmett reed what helps"
                "ask billy dean about the rain"
                "weigh the written line with emmett reed"
                "request the loan for emmett with tari okoro"
                "lend the board to emmett with tari okoro"))})
