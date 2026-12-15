"An early visitor finds a way to show others where to meet."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      marker (v.fact "leat-boat-workshop-oar-stand-location-marker")
      workshop (v.fact "leat-boat-workshop")
      stand (v.fact "leat-boat-workshop-oar-stand")
      street (v.fact "kingfisher-way")
      beni (v.fact "beni-saab")
      sue (v.fact "sue-hale")
      window "early-oar-window"
      tray "early-oar-tray"
      board "early-oar-board"
      label "early-oar-label"
      card "early-oar-card")

(assert (= (marker.one "owner") workshop.id))
(assert (and (= (marker.one "kept-at") stand.id)
             (= (get marker.fields "slot") "shelf")))
(assert (and (marker.allowed? "shift" beni.id)
             (marker.allowed? "lend" beni.id)))
(assert (and (= (get workshop.fields "access") "staff")
             (= (get stand.fields "access") "staff")
             (= (street.attribute "access") "open")))
(assert (and (= (get beni.fields "pronouns") "he")
             (= (get sue.fields "pronouns") "she")
             (= (marker.attribute "base") "wood")))

(setv entry-room street.id
      anchor-facts #("leat-boat-workshop-oar-stand-location-marker"
                     "leat-boat-workshop" "leat-boat-workshop-oar-stand"
                     "kingfisher-way" "beni-saab" "sue-hale"))

(defn marker-place [w]
  (at-item w marker.id))

(defn card-place [w]
  (at-item w card))

(defn label-place [w]
  (at-item w label))

(defn invitation-state [w]
  (cond
    (in "window-test" w.story)
      "Beni invited Sue to see where people wait, but she understood that she could come inside now. At the window they found the view blocked."
    (in "arrival" w.story)
      "Sue understood Beni's invitation as a chance to come inside now. Beni has not yet tried the view with her."
    True
      "Sue has arrived early after an invitation to see where people wait. She and Beni have not yet explained what each understood."))

(defn plan-state [w]
  (cond
    (in "marker-choice" w.story)
      "Sue chose to show the marker outside. Beni will handle it."
    (in "card-choice" w.story)
      "Sue chose a written meeting card outside. The marker can stay at the stand."
    (in "compare" w.story)
      "Sue can choose the marker outside or a written card. Neither has been moved for the plan yet."
    True
      "Sue has not chosen a way to show the meeting place."))

(defn sue-view [w]
  (cond
    (and (= (.get w.positions marker.id) tray)
         (= (.get w.positions label) tray))
      "Sue can see the green marker and the Oar Stand label on the tray."
    (= (.get w.positions marker.id) tray)
      "Sue can see the green marker on the tray. The label is not beside it."
    (= (.get w.positions card) board)
      "Sue can see the meeting card on the board. The marker itself is still out of sight at the stand."
    (= (.get w.positions marker.id) beni.id)
      "Beni has the marker in his closed hand; Sue cannot see its face."
    True
      "The boards behind the window block Sue's view of the stand and its marker."))

(defn obstacle-state [w]
  "Boards behind the workshop window block the view of the Oar Stand. The small board outside is for a message; it is not what blocks the view.")

(setv story-type
 (connected-story
  "Sue Arrives Before the Oars"
  street.id
  "Sue is peering through the wide workshop window when Beni comes around the corner. ‘You said come and see where we wait,’ she says. ‘I came early!’ He stops short. Behind the glass, a stack of boards fills the view. Sue has brought her good eyes and her early arrival, but the place she expected to see is out of sight."
  "Find a way for Sue to help people meet outside the workshop."
  {"marker-end" #("marker-outside" "The green marker and its label remain visible on the tray.")
   "card-end" #("card-outside" "The meeting card remains on the outside board; the marker remains at the Oar Stand.")}
  #(
   (Beat "arrival" "hear-arrival" sue.id
    "Sue steps back from the glass, her silver curls bright in the light. ‘I thought Beni meant I could come in now. I wanted to see the waiting place before the others arrive.’ She gives the window another glance. ‘I don't mind being early. I do mind standing here with nothing useful to tell anyone.’ Her voice is soft, but her last word is firm."
    "Sue explained why she came early."
    :pattern "hear the arrival with ?thing")

   (Beat "window-test" "test-window" beni.id
    "Beni bends toward the glass beside Sue. ‘I thought you could see the stand from here,’ he says. He points, then stops pointing. A stack of boards behind the window covers the part of the room he meant to show her. Sue follows his finger and sees only wood. ‘Oh,’ he says. ‘That was a bad invitation. I should have checked the view.’"
    "Beni discovered that the view he expected was blocked."
    :after #("arrival") :pattern "test the window with ?thing")

   (Beat "sue-needs" "hear-sue-needs" sue.id
    "‘I don't need to go inside,’ Sue says. ‘I want to know where to meet people, and I want them to know I'm expecting them.’ She taps a boot on the paving. ‘If I simply say “here”, someone farther along the street may not know which here I mean.’ Beni listens without finishing her sentence. She smiles. ‘Give me something I can point to.’"
    "Sue wants a clear meeting place she can show others."
    :after #("window-test") :pattern "ask ?thing what she needs")

   (Beat "trace-view" "trace-view" window
    "You follow the edge of the glass with a finger. The boards behind it reach across the view; moving your head to either side doesn't reveal the stand. Beni watches you try. ‘I was sure there was a gap,’ he says. Sue leans in once more, then shakes her head. The attempt tells all three of you what the window cannot show."
    "The visitor tested the view from both sides."
    :after #("window-test") :pattern "trace the blocked view on ?thing")

   (Beat "compare" "compare-ways" beni.id
    "Beni points to a clear tray outside, then to a small board set beside it. ‘I can bring the marker for the stand out and set it here. It's plain, so we could give it a label.’ Sue considers the board. ‘Or we could write a meeting card and leave the marker where it is.’ Beni nods. ‘Your early eyes can test either one.’"
    "Beni and Sue offered two different ways to make the meeting place visible."
    :after #("sue-needs" "trace-view") :pattern "weigh the ways with ?thing")

   (Beat "marker-choice" "choose-marker" sue.id
    "Sue points to the tray. ‘Let's bring out the real marker. I like being able to show people the thing Beni meant.’ She wants a label beside it as well: the green face alone won't tell a new arrival what it marks. Beni says he can fetch it. For now the marker is still inside, and the tray is empty."
    "Sue chose the marker and label; nothing has moved yet."
    :after #("compare") :group "outside-choice"
    :pattern "choose the marker with ?thing")

   (Beat "fetch-marker" "fetch-marker" beni.id
    "Beni goes inside alone and returns with his hand closed around the wooden marker. ‘It's light,’ he says, ‘but the shelf is high. I have it.’ He gives you a small blank label and a pencil for the words Sue suggested. The marker stays in his hand for now. Sue waits beside the tray, ready to see its face when he sets it down."
    "Beni fetched the marker and handed the visitor a blank label."
    :after #("marker-choice")
    :reveal #(#(marker.id beni.id) #(label "pack"))
    :pattern "bring the marker outside with ?thing")

   (Beat "show-marker" "show-marker" beni.id
    "Beni opens his hand over the tray and sets down the oval marker, green face up. Its gray trim has a soft shine against the wood; the face itself is plain. Sue bends to see it. ‘That's a pleasant thing to point to,’ she says, ‘but it doesn't say Oar Stand.’ Beni leaves room beside it for your label."
    "Beni placed the actual marker on the outside tray."
    :after #("fetch-marker") :reveal #(#(marker.id tray))
    :pattern "set out the marker with ?thing")

   (Beat "label-marker" "label-marker" tray
    "You write OAR STAND on the label and place it on the tray beside the marker, not over its plain face. The pencil makes a dry sound on the paper. Sue reads the words, then looks at the green oval. ‘Now I can point to both,’ she says. Beni moves his hand away so that neither the label nor the marker is covered."
    "The visitor placed the written label beside the marker."
    :after #("show-marker") :carry #(label)
    :reveal #(#(label tray)) :pattern "label the marker at ?thing")

   (Beat "marker-test" "test-marker" sue.id
    "Sue walks a few steps away, turns, and comes back toward the tray as if she has just arrived. ‘Oar Stand,’ she reads. She points to the marker without touching it. ‘Meet me by this green oval.’ Beni tries the same approach from the other side and finds the label too. Sue laughs. ‘Early enough to try it twice!’"
    "Sue tested the marker and label from the street."
    :after #("label-marker") :pattern "try the marker view with ?thing")

   (Beat "marker-end" "finish-marker" beni.id
    "Beni stands with Sue by the tray. He had expected a window to do the work; now the marker he brought out gives her something to show. ‘I'll look after it while it's here,’ he says. Sue points to the label again. ‘And I'll meet them here, not tell them to search through the glass.’ The green oval stays beside her."
    "Sue can meet people beside the displayed marker."
    :after #("marker-test") :pattern "settle by the marker with ?thing")

   (Beat "card-choice" "choose-card" sue.id
    "Sue points to the little outside board. ‘Let's write it down. Then someone can read it even if I'm greeting a person farther along the street.’ She likes the marker, but she doesn't need Beni to move it. He offers to write a card. Nothing has been set on the board yet, and the marker remains inside at the stand."
    "Sue chose a written card; neither card nor marker has moved."
    :after #("compare") :group "outside-choice"
    :pattern "choose the card with ?thing")

   (Beat "write-card" "write-card" beni.id
    "Beni takes a card and pencil from his pocket. Sue watches as he writes MEET HERE FOR OAR STAND in large letters. ‘Not just “here”,’ she says. ‘Good.’ He holds the card while she checks the words. The pencil has left a dark line where he pressed too hard on the last letter, but the message is easy to read."
    "Beni wrote the meeting card and holds it."
    :after #("card-choice") :reveal #(#(card beni.id))
    :pattern "write the meeting card with ?thing")

   (Beat "hand-card" "hand-card" beni.id
    "Beni gives you the card, keeping his pencil. ‘Would you set it on the board? Sue can tell us if the words face the right way.’ The card is light in your hand, and the letters fill most of its face. Sue moves to one side to give you room. Nothing is on the board yet."
    "Beni handed the written card to the visitor."
    :after #("write-card") :reveal #(#(card "pack"))
    :pattern "receive the card from ?thing")

   (Beat "post-card" "post-card" board
    "You set the card on the outside board with its words facing the street. A small clip on the board holds its upper edge. Sue reads from beside the window, then asks you to let go. The card stays where you put it. Beni stands back, pencil in hand, and looks along the pavement toward the message."
    "The visitor placed the meeting card on the board."
    :after #("hand-card") :carry #(card)
    :reveal #(#(card board)) :pattern "display the card on ?thing")

   (Beat "card-test" "test-card" sue.id
    "Sue walks a few steps down the pavement and turns back. ‘Meet here for Oar Stand,’ she reads. She comes closer and points to the words. ‘That gives me a place to bring people, even though I can't show them the stand through the glass.’ Beni looks from the card to the blocked window. ‘That's much clearer than what I said.’"
    "Sue tested the meeting card from the street."
    :after #("post-card") :pattern "try the card view with ?thing")

   (Beat "card-end" "finish-card" beni.id
    "Beni puts his pencil away. Sue stays by the board for a moment, reading the card once more as if she were a new arrival. ‘I can greet them here,’ she says, ‘and tell them what we're waiting for.’ Beni smiles. The card stays clipped outside; the green marker has not been taken from its place inside."
    "Sue can meet people beside the written card."
    :after #("card-test") :pattern "settle by the card with ?thing")

   (Beat "early-detail" "ask-early" sue.id
    "‘I often like to arrive with time to spare,’ Sue says. ‘It gives me a chance to notice things before everybody starts talking.’ She rubs a thumb over the edge of her sleeve. ‘Today I noticed I had not understood Beni. That's not the same as having nothing to offer.’ Her quick smile returns. ‘I can still help the next person find us.’"
    "Sue explained what she values about arriving early."
    :after #("arrival") :pattern "ask ?thing about arriving early")

   (Beat "marker-detail" "ask-marker" beni.id
    "‘The marker belongs to the workshop,’ Beni says. ‘It's a wooden tag, green with gray trim, and its face is plain.’ He holds a hand out flat to show its size. ‘It marks the Oar Stand, but the words aren't written on it. If we want someone outside to know its name, we have to give them the words too.’"
    "Beni described the marker and its plain face."
    :after #("window-test") :pattern "ask ?thing about the green tag")

   (Beat "board-detail" "ask-board" sue.id
    "Sue studies the little board outside. ‘A message there could face someone coming along the street,’ she says. ‘I wouldn't need to stand in front of the words to make them useful.’ She steps aside to show what she means, then returns. ‘The letters would have to be large enough to read, and the message would have to say more than just here.’"
    "Sue explained how an outside message could be useful."
    :after #("sue-needs") :pattern "ask ?thing about the outside board")

   (Beat "mistake-detail" "ask-mistake" beni.id
    "Beni looks at the window. ‘I said come and see where we wait. I meant I could show Sue from outside, but I didn't say that, and I hadn't checked what she could see.’ He gives a small shake of his head. ‘She came ready to help. I should have asked what she expected before pointing at a pile of boards.’"
    "Beni explained his part in the confusion."
    :after #("window-test") :pattern "ask ?thing about his invitation")
   )
  :rooms [street.id workshop.id stand.id]
  :closed [workshop.id stand.id]
  :cast {beni.id street.id sue.id street.id}
  :props {marker.id stand.id
          window street.id tray street.id board street.id
          label None card None}
  :local {window (Entity "feature" "workshop window" #("window")
                   "The wide window faces the public street. Boards stand behind the glass.")
          tray (Entity "feature" "outside tray" #("tray")
                 "A clear tray with room for a small marker and a label.")
          board (Entity "feature" "outside board" #("board")
                  "A small board beside the tray has a clip for a card.")
          label (Entity "item" "paper label" #("label")
                  "A small piece of paper with room for a few words.")
          card (Entity "item" "meeting card" #("card")
                 "A card large enough for a short message.")}
  :fixtures [marker.id window tray board]
  :open-holders {tray "on" board "on"}
  :aliases {beni.id #("beni") sue.id #("sue") marker.id #("marker" "green tag")}
  :answers {"where is the marker" marker-place
            "where is the card" card-place
            "where is the label" label-place
            "what happened to the invitation" invitation-state
            "what is the plan" plan-state
            "what can sue see" sue-view
            "what blocks the window" obstacle-state}
  :village v))

(setv common
 #("hear the arrival with sue"
   "what happened to the invitation"
   "test the window with beni"
   "what happened to the invitation"
   "trace the blocked view on window"
   "ask sue what she needs"
   "weigh the ways with beni"
   "where is the marker"
   "where is the card"
   "what can sue see"))

(setv walkthroughs
 {"marker-end"
  (+ common
   #("choose the marker with sue"
     "what is the plan"
     "where is the marker"
     "where is the label"
     "bring the marker outside with beni"
     "where is the marker"
     "where is the label"
     "what can sue see"
     "set out the marker with beni"
     "where is the marker"
     "what can sue see"
     "where is the label"
     "label the marker at tray"
     "where is the label"
     "where is the marker"
     "what can sue see"
     "try the marker view with sue"
     "settle by the marker with beni"))
  "card-end"
  (+ common
   #("choose the card with sue"
     "what is the plan"
     "where is the card"
     "write the meeting card with beni"
     "where is the card"
     "receive the card from beni"
     "where is the card"
     "display the card on board"
     "where is the card"
     "where is the marker"
     "what can sue see"
     "try the card view with sue"
     "settle by the card with beni"))})

(setv optional-common
 #("hear the arrival with sue"
   "ask sue about arriving early"
   "test the window with beni"
   "ask beni about the green tag"
   "ask beni about his invitation"
   "trace the blocked view on window"
   "ask sue what she needs"
   "ask sue about the outside board"
   "what blocks the window"
   "weigh the ways with beni"))

(setv optional-walkthroughs
 {"marker-end"
  (+ optional-common
   #("choose the marker with sue"
     "where is the marker"
     "bring the marker outside with beni"
     "where is the marker"
     "set out the marker with beni"
     "where is the marker"
     "label the marker at tray"
     "where is the label"
     "what can sue see"
     "try the marker view with sue"
     "settle by the marker with beni"))
  "card-end"
  (+ optional-common
   #("choose the card with sue"
     "where is the card"
     "write the meeting card with beni"
     "where is the card"
     "receive the card from beni"
     "where is the card"
     "display the card on board"
     "where is the card"
     "what can sue see"
     "try the card view with sue"
     "settle by the card with beni"))})
