"An interrupted call on Birch Walk."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      peg (v.fact "littlefield-store-empty-rack-rack-peg")
      store (v.fact "littlefield-store")
      rack (v.fact "littlefield-store-empty-rack")
      street (v.fact "birch-walk")
      noel (v.fact "noel-kim")
      anwar (v.fact "anwar-hess")
      tray "quiet-call-tray"
      frame "quiet-call-frame"
      card "quiet-call-card"
      parcel "quiet-call-parcel")

(assert (= (peg.one "owner") store.id))
(assert (and (= (peg.attribute "base") "wood")
             (= (peg.attribute "reach") "high")
             (= (get peg.fields "use") "hang")))
(assert (and (peg.allowed? "shift" noel.id)
             (not (peg.allowed? "take" noel.id))))
(assert (and (= (get noel.fields "pronouns") "he")
             (= (get anwar.fields "pronouns") "he")
             (= (anwar.one "works-at") store.id)))
(assert (and (= (street.attribute "access") "open")
             (= (store.one "street") street.id)
             (= (peg.one "kept-at") rack.id)))

(setv entry-room street.id
      anchor-facts #("littlefield-store-empty-rack-rack-peg"
                     "littlefield-store" "littlefield-store-empty-rack"
                     "birch-walk" "noel-kim" "anwar-hess"))

(defn peg-place [w] (at-item w peg.id))
(defn card-place [w] (at-item w card))
(defn parcel-place [w] (at-item w parcel))

(defn promise-state [w]
  (if (in "recall-promise" w.story)
    "Anwar remembered his promise to Noel not to call out what the surprise is or who it is for."
    "Anwar has started to call out, but has not yet said what he promised Noel."))

(defn writing-state [w]
  (cond
    (in "hang-sign" w.story) "The card on the frame says ASK QUIETLY. It names nobody and gives away no surprise."
    (in "write-sign" w.story) "The card says ASK QUIETLY. It has not been hung on the frame."
    (in "hand-note" w.story) "Anwar has the folded note. It names the cloth bird and Ari, but the writing is inside."
    (in "fold-note" w.story) "The folded card names the cloth bird and Ari inside. It has not been handed to Anwar."
    True "The card has no message on it yet."))

(defn plan-state [w]
  (cond
    (in "choose-sign" w.story) "Noel chose a public request for quiet. The choice itself did not move the peg."
    (in "choose-note" w.story) "Noel chose a folded private note. The choice itself did not move the peg."
    (in "private-word" w.story) "Noel wants Ari to hear about the surprise from him. He has not chosen a way to pass the message."
    True "Noel has not yet explained the surprise to you."))

(setv story-type
 (connected-story
  "Noel's Half Heard Call"
  street.id
  "‘Noel's—’ Anwar's call cuts across Birch Walk. Noel turns so quickly that the blue wooden peg in his hand catches the light. Anwar has a small parcel in his pocket and a word still on his tongue. A card and a little shop frame wait beside them. If the rest of the call comes out, someone may hear more than Noel intended."
  "Stop the call and help Noel pass a message without giving away his surprise."
  {"sign-end" #("quiet-sign" "The quiet request hangs outside the shop. Anwar keeps the parcel with him.")
   "note-end" #("folded-message" "Anwar has the folded note, and the parcel rests on the tray.")}
  #(
    (Beat "interrupt" "interrupt-call" anwar.id
     "You raise a hand. ‘Wait, Anwar!’ He stops with his mouth open, then lets out a breath. A pair of footsteps passes along the far side of Birch Walk. Noel keeps the peg in his closed hand and watches the passerby go. ‘I nearly said the whole thing,’ Anwar says. ‘I thought a call would be quicker than coming over.’"
     "The visitor stopped Anwar before he gave away the surprise."
     :pattern "stop ?thing before he calls")

    (Beat "reach-peg" "reach-peg" noel.id
     "You reach toward the blue peg, thinking you can set up the frame at once. Noel draws his hand back. ‘Not yet, please. I can shift this one, but first I want to know what we're hanging and who will read it.’ Your hand comes away empty. The peg stays with Noel; the card is still on the tray."
     "The visitor's early attempt to move the peg failed."
     :after #("interrupt") :pattern "reach for the peg with ?thing")

    (Beat "recall-promise" "recall-promise" anwar.id
     "Anwar rubs his forehead. ‘I promised Noel I wouldn't call out what the parcel is, or who it's for. I heard the steps and thought they were going away. I was wrong about how close they were.’ He gives a small, disappointed laugh. ‘The first word was bad enough. I'm not trying that again.’"
     "Anwar remembered his promise and his mistake."
     :after #("reach-peg") :pattern "remind ?thing of the promise")

    (Beat "private-word" "private-word" noel.id
     "Noel waits until the steps have passed, then speaks close enough that you and Anwar can hear him without a call. ‘It's a cloth bird for Ari. I want it to be a surprise until I give it to them.’ He smiles at the thought, then looks at the street. ‘Anwar knows already. The whole walk doesn't need to know.’"
     "Noel privately explained the surprise and who may hear it."
     :after #("recall-promise") :pattern "hear a quiet word from ?thing")

    (Beat "lift-card" "lift-card" tray
     "You lift the small card from the tray. It is thick enough to stand up, but it bends when you press its middle. Anwar offers you a pencil and keeps his voice low. Noel looks from the card to the little frame. ‘We could make a general request,’ he says, ‘or give Anwar a note only he needs to read.’"
     "The visitor lifted the card and heard the two possible uses."
     :after #("private-word") :reveal #(#(card "pack"))
     :pattern "lift the card from ?thing")

    (Beat "paper-test" "test-paper" anwar.id
     "Anwar takes the pencil between finger and thumb and shows how lightly it writes. ‘Big letters will be easy to see on the frame. Small ones can fit inside a fold.’ He offers the pencil back. ‘The paper is the same either way. It's the words, and who can see them, that will make the difference.’"
     "Anwar showed how the card could carry either kind of message."
     :after #("lift-card") :pattern "test the pencil with ?thing")

    (Beat "promise-detail" "hear-promise" noel.id
     "Noel says, ‘I asked Anwar not to call out about the bird. He agreed before he took it to the shop.’ His voice is quiet, but there is a quick smile in it. ‘He can tell me things about it. He can read a note from me. He can't keep that promise and call the details down the street.’"
     "Noel explained what Anwar's promise permits."
     :after #("private-word") :pattern "ask ?thing about the promise")

    (Beat "earlier-call" "recall-call" anwar.id
     "‘I only got as far as Noel's name,’ Anwar says. He repeats that first word softly, then stops himself with a finger at his lips. ‘I thought the steps were farther away than they were. You stopped me before I said anything about the parcel.’ He glances along the pavement rather than trying another call."
     "Anwar described the part of his earlier call that was heard."
     :after #("interrupt") :pattern "ask ?thing about his first word")

    (Beat "peg-detail" "hear-peg" noel.id
     "Noel describes the peg as blue, wooden and smooth at the edge. He had brought it from the Empty Rack's high shelf for the little shop frame. ‘The store owns it, and I can shift it,’ he says. ‘I'll handle that part. You can help with the card and tell me what you want it to do.’"
     "Noel explained the peg and who can shift it."
     :after #("reach-peg") :pattern "ask ?thing about the blue peg")

    (Beat "frame-test" "test-frame" frame
     "You press the side of the little frame. Its feet stay on the paved walk, and the top bar gives a soft wooden tap. Noel points to the place where the peg can hold a card for anyone facing the shop to read. ‘A name written there would be easy to see,’ he says. He leaves the choice of words to you."
     "The visitor tested the frame and its public sightline."
     :after #("private-word") :pattern "test the feet of ?thing")

    (Beat "ari-detail" "hear-ari" noel.id
     "Noel folds his arms and smiles. ‘I made the bird small enough for Ari to hold. I want to give it to them myself, when we're together.’ He does not ask you to fetch Ari or to repeat the message. ‘Anwar helped me keep it until then. I'd rather Ari heard the surprise from me than from a voice in the street.’"
     "Noel explained how he wants Ari to hear about the bird."
     :after #("private-word") :pattern "ask ?thing about the bird")

    (Beat "choose-sign" "choose-sign" noel.id
     "You suggest a sign that asks people to speak quietly, without saying whose parcel it is. Noel thinks about the frame and nods. ‘That could help with the next person as well as this moment.’ Anwar agrees to keep the parcel in his pocket. Noel still holds the peg, and you still hold the card; choosing has moved neither."
     "Noel chose a general public sign."
     :after #("lift-card") :group "message-choice"
     :pattern "choose a street sign with ?thing")

    (Beat "write-sign" "write-sign" card
     "You write ASK QUIETLY in large letters across the card. The pencil makes a dry sound on the thick paper. Anwar leans close to read, then steps back. ‘No name, no bird,’ he says. Noel tries the words aloud in his quiet voice and smiles. The card remains in your hand; the frame is not carrying it yet."
     "The visitor wrote a general request on the card."
     :after #("choose-sign") :carry #(card)
     :pattern "write the quiet words on ?thing")

    (Beat "hang-sign" "hang-sign" noel.id
     "You hold the card against the frame while Noel shifts the blue peg into place and hangs the card with it. He lets go only when the paper stays up. From the pavement the large words are clear: ASK QUIETLY. Anwar keeps the parcel in his pocket. The peg and the card are now visible on the frame."
     "Noel shifted the peg to hang the visitor's sign."
     :after #("write-sign") :carry #(card)
     :reveal #(#(peg.id frame) #(card frame))
     :pattern "hang the quiet sign with ?thing")

    (Beat "read-sign" "read-sign" anwar.id
     "Anwar walks a few steps away, turns, and reads the card without raising his voice. ‘I can see that from here. I can't see who wants a parcel, or what might be in it.’ He comes back with a smile. ‘Good. If someone asks me, I can come close to answer instead of calling across the walk.’"
     "Anwar tested what a passerby could read on the sign."
     :after #("hang-sign") :pattern "read the street sign with ?thing")

    (Beat "sign-end" "finish-sign" noel.id
     "Noel looks at the card from beside the tray. A breeze lifts one corner, but the peg holds it. ‘That will do,’ he says. Anwar pats his pocket and promises to wait for Noel to ask for the parcel. Noel gives you the pencil back with a quick smile, then leaves the quiet request facing the walk."
     "The public sign remains hung while Anwar keeps the parcel."
     :after #("read-sign") :pattern "leave the quiet sign with ?thing")

    (Beat "choose-note" "choose-note" noel.id
     "You suggest putting the details inside a folded note for Anwar rather than on a sign. Noel nods. ‘Then he can read exactly what I mean, and nobody needs to hear a call.’ Anwar holds out a hand but does not take the card yet. Noel keeps the peg, and you keep the card while you decide what to write."
     "Noel chose a private folded note."
     :after #("lift-card") :group "message-choice"
     :pattern "choose a folded note with ?thing")

    (Beat "fold-note" "fold-note" card
     "You write, ‘Anwar, please bring out the cloth bird for Ari. Noel,’ and fold the card with the words inside. The thick paper makes a crisp crease. Noel presses the edge once, then gives it back to you. ‘That's what I want him to know,’ he says. The folded note is still in your hand."
     "The visitor wrote and folded the private message."
     :after #("choose-note") :carry #(card)
     :pattern "fold the private message in ?thing")

    (Beat "hand-note" "hand-note" anwar.id
     "You hand the folded note to Anwar. He turns slightly toward the shop, opens it close to his chest and reads without speaking the words. He folds it again and slips it into his pocket. At the same time, Noel sets the blue peg on the tray rather than using the frame. ‘I understand,’ Anwar says. ‘You want it out here.’"
     "Anwar received the note; Noel set the peg on the tray."
     :after #("fold-note") :carry #(card)
     :reveal #(#(card anwar.id) #(peg.id tray))
     :pattern "hand the folded message to ?thing")

    (Beat "show-parcel" "show-parcel" anwar.id
     "Anwar takes the small cloth-wrapped parcel from his pocket and places it on the tray beside the blue peg. He keeps the wrapping closed. ‘I nearly gave it away with my voice,’ he says, ‘but this tells me what to do without a call.’ Noel touches the edge of the wrapping and leaves it in place."
     "Anwar put the wrapped parcel on the tray."
     :after #("hand-note") :reveal #(#(parcel tray))
     :pattern "bring out the parcel with ?thing")

    (Beat "note-end" "finish-note" noel.id
     "Noel looks at the closed parcel on the tray, then along the walk. ‘I'll pick it up when I'm ready to give it to Ari,’ he says. Anwar keeps the folded note in his pocket. The blue peg rests beside the parcel, and the frame carries no message. Anwar's next words are just for the people beside him."
     "The wrapped parcel and peg remain on the tray."
     :after #("show-parcel") :pattern "leave the wrapped parcel with ?thing")
   )
  :rooms [street.id]
  :cast {noel.id street.id anwar.id street.id}
  :props {peg.id noel.id tray street.id frame street.id card tray parcel anwar.id}
  :local {tray (Entity "feature" "message tray" #("tray")
                "A small tray beside the shop frame.")
          frame (Entity "feature" "shop frame" #("frame")
                 "A little wooden frame facing the paved walk.")
          card (Entity "feature" "message card" #("card")
                "A thick card of paper with room for a message.")
          parcel (Entity "feature" "wrapped parcel" #("parcel")
                  "A small parcel with cloth wrapped around it.")}
  :details {peg.id "A blue wooden peg with a round edge and a firm grip."}
  :aliases {noel.id #("noel") anwar.id #("anwar") peg.id #("peg" "blue peg")}
  :fixtures [peg.id tray frame card parcel]
  :open-holders {tray "on" frame "on"}
  :answers {"where is the peg" peg-place
            "where is the card" card-place
            "where is the parcel" parcel-place
            "what did anwar promise" promise-state
            "what can people read" writing-state
            "what is noels plan" plan-state}
  :village v))

(setv common
  #("stop anwar before he calls"
    "reach for the peg with noel"
    "remind anwar of the promise"
    "hear a quiet word from noel"
    "where is the card"
    "lift the card from tray"
    "where is the card"))

(setv walkthroughs
 {"sign-end"
  (+ common
     #("choose a street sign with noel"
       "what is noels plan"
       "write the quiet words on card"
       "what can people read"
       "where is the peg"
       "where is the card"
       "hang the quiet sign with noel"
       "where is the peg"
       "where is the card"
       "read the street sign with anwar"
       "leave the quiet sign with noel"))
  "note-end"
  (+ common
     #("choose a folded note with noel"
       "what is noels plan"
       "fold the private message in card"
       "what can people read"
       "where is the peg"
       "where is the card"
       "hand the folded message to anwar"
       "where is the peg"
       "where is the card"
       "where is the parcel"
       "bring out the parcel with anwar"
       "where is the parcel"
       "leave the wrapped parcel with noel"))})

(setv optional-walkthroughs
 {"sign-end"
  (+ common
     #("test the pencil with anwar"
       "ask noel about the promise"
       "test the feet of frame"
       "choose a street sign with noel"
       "write the quiet words on card"
       "hang the quiet sign with noel"
       "ask anwar about his first word"
       "ask noel about the blue peg"
       "ask noel about the bird"
       "read the street sign with anwar"
       "leave the quiet sign with noel"))
  "note-end"
  (+ common
     #("test the pencil with anwar"
       "test the feet of frame"
       "choose a folded note with noel"
       "fold the private message in card"
       "hand the folded message to anwar"
       "bring out the parcel with anwar"
       "ask anwar about his first word"
       "ask noel about the promise"
       "ask noel about the blue peg"
       "ask noel about the bird"
       "leave the wrapped parcel with noel"))})
