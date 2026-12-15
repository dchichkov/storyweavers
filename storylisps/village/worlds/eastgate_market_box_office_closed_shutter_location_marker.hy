"An oval, a bell, and a folded slip."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      marker (v.fact "market-box-office-closed-shutter-location-marker")
      office (v.fact "market-box-office")
      shutter (v.fact "market-box-office-closed-shutter")
      street (v.fact "market-walk")
      jem (v.fact "jem-nash")
      bina (v.fact "bina-gray")
      ned (v.fact "ned-lloyd")
      table "oval-bell-table"
      rail "oval-bell-rail"
      sleeve "oval-bell-sleeve"
      slip "oval-bell-slip"
      card "oval-bell-card")

(assert (and (= (marker.attribute "base") "wood")
             (= (marker.attribute "face") "plain")
             (= (marker.attribute "shape") "oval")))
(assert (and (= (marker.one "owner") office.id)
             (= (marker.one "kept-at") shutter.id)
             (marker.allowed? "shift" jem.id)))
(assert (and (= (get office.fields "access") "staff")
             (= (get shutter.fields "access") "staff")
             (= (street.attribute "access") "open")))
(assert (and (= (office.one "street") street.id)
             (= (shutter.one "building") office.id)
             (= (shutter.one "street") street.id)))
(assert (and (= (get jem.fields "pronouns") "they")
             (= (get bina.fields "pronouns") "she")
             (= (get ned.fields "pronouns") "he")
             (in bina.id (jem.targets "neighbor"))
             (in ned.id (jem.targets "neighbor"))))

(setv entry-room street.id
      anchor-facts #("market-box-office-closed-shutter-location-marker"
                     "market-box-office"
                     "market-box-office-closed-shutter"
                     "market-walk"
                     "jem-nash"
                     "bina-gray"
                     "ned-lloyd"))

(defn marker-place [w]
  (at-item w marker.id))

(defn slip-place [w]
  (at-item w slip))

(defn card-place [w]
  (at-item w card))

(defn slip-words [w]
  (cond
    (in "read-slip" w.story)
      "The old slip says bell and oval, in that order, beside a little oval. Bina isn't sure she meant the words as a record of time."
    (in "open-sleeve" w.story)
      "The slip is out, but you haven't read its writing yet."
    (in "try-sleeve" w.story)
      "The sleeve's flap caught. You haven't seen the writing inside."
    True
      "You haven't seen the writing inside Bina's sleeve."))

(defn card-words [w]
  (cond
    (in "write-bell" w.story)
      "The card says that Jem remembers the bell first, and that the slip doesn't prove the order."
    (in "write-oval" w.story)
      "The card says that the marker is plain now, and that Bina may have seen red beside it."
    (in "choose-bell" w.story)
      "You chose Jem's memory of the bell, but the card is still blank."
    (in "choose-oval" w.story)
      "You chose Bina's memory of the oval, but the card is still blank."
    True
      "The story card is blank."))

(defn afternoon-memory [w]
  (cond
    (in "read-slip" w.story)
      "Jem remembers the bell before the marker moved. Bina remembers the marker first. Her old words put bell before oval, but she can't say why she wrote them in that order."
    (in "bina-memory" w.story)
      "Jem remembers the bell first; Bina remembers the marker moving first. Neither has read the old slip today."
    (in "jem-memory" w.story)
      "Jem remembers the bell before the marker moved. You haven't heard Bina's account yet."
    True
      "You haven't heard the two accounts yet."))

(setv story-type
 (connected-story
  "Bina's Bell and Jem's Oval"
  street.id
  "A paper sleeve catches at the flap just as Bina tries to show Ned an old slip. ‘Don't pull!’ she says. Jem stops with a hand in the air. Ned has asked for a story about an afternoon at the Box Office, but Bina and Jem remember its bell and its little wooden marker in different orders. A blank card waits on the table between them."
  "Find what the old slip can tell you, then choose one part of the afternoon for Ned."
  {"bell-end" #("bell-on-the-rail" "The card stays on the rail, where Ned can read Jem's memory and its limit.")
   "oval-end" #("oval-in-neds-hand" "Ned keeps the card in his hand, with Bina's account of the oval on it.")}
  #(
    (Beat "try-sleeve" "ease-sleeve" bina.id
      "You hold the sleeve steady while Bina tries the flap. It catches on a fold, and the paper gives a small, dry crack. She stops before the slip comes out. ‘That's my own fault. I shut it in a hurry,’ she says. Ned leans closer, but there is nothing to read yet. Bina keeps the sleeve on the table."
      "The first attempt failed; the slip remains inside the sleeve."
      :pattern "ease the sleeve with ?thing")

    (Beat "ned-wish" "hear-ned" ned.id
      "Ned taps the blank card with one finger. ‘I wasn't there. I wanted something small enough to remember, not a whole book.’ He has been waiting for the two, who are close, to agree, and his pencil has made a faint dot on the table. ‘One part will do,’ he says. ‘Tell me whose part it is, though.’"
      "Ned wants one identified part of the afternoon."
      :after #("try-sleeve")
      :pattern "hear what ?thing wants")

    (Beat "jem-memory" "hear-jem" jem.id
      "Jem's voice is low and certain at first. ‘The bell rang, and then I shifted the marker. I remember the sound just as I reached for it.’ They hold a hand out, as if the little oval were still there. Then their fingers close. ‘I remember the reaching. I can't show you the sound now.’"
      "Jem remembers the bell before shifting the marker."
      :after #("ned-wish")
      :pattern "hear the bell from ?thing")

    (Beat "bina-memory" "hear-bina" bina.id
      "Bina shakes her head. ‘I saw the marker move first. There was a red line on it, and then the bell rang.’ Her voice is quiet, but she draws the order in the air with a finger. Jem watches the movement. ‘I don't remember red,’ they say. Bina rests her finger on the sleeve rather than opening it again."
      "Bina remembers the marker first and a red line."
      :after #("jem-memory")
      :pattern "hear the oval from ?thing")

    (Beat "bring-marker" "bring-marker" jem.id
      "Jem goes into the Box Office and returns with the small marker from the Closed Shutter shelf. They set it on the table, beside the sleeve. The wood is tan, its edge round, and its face plain in the soft light. ‘It's the one I shifted,’ Jem says. They leave it where everyone outside can see it."
      "Jem brought the actual marker from its shelf to the table."
      :after #("bina-memory")
      :reveal #(#(marker.id table))
      :pattern "invite ?thing to bring the marker")

    (Beat "compare-marker" "compare-oval" bina.id
      "You turn your head to catch the light on the oval. Bina bends beside you. There is no red line on the face now. ‘I was so sure,’ she says, then points at the sleeve. Its red edge lies close to the wood. ‘Perhaps I saw red beside it, not on it. That doesn't settle when the bell rang.’"
      "Bina noticed that the marker is plain now and reconsidered the red line."
      :after #("bring-marker")
      :pattern "compare the oval with ?thing")

    (Beat "open-sleeve" "free-slip" bina.id
      "Bina holds the sleeve while you ease the caught fold away from the flap. This time it opens without another crack. She draws out a small slip and lays it flat on the table, holding one corner against the breeze. A few pencil words face up. ‘Read it now,’ she says. ‘I want to fold it again before the edge tears.’"
      "The old slip is briefly visible on the table."
      :after #("compare-marker")
      :reveal #(#(slip table))
      :pattern "free the slip with ?thing")

    (Beat "read-slip" "read-slip" slip
      "Beside a small pencil oval are two words: ‘bell / oval’. The slanted line is dark, as if Bina went over it twice. There is no arrow and no time. Bina looks at the writing. ‘That's mine. I might have written the sounds I wanted to remember, not the order they came in.’ Jem reads it twice without speaking."
      "The slip has the words bell and oval but no stated sequence."
      :after #("open-sleeve")
      :pattern "read ?thing closely")

    (Beat "fold-slip" "fold-slip" bina.id
      "Bina lifts the slip, folds it along its old crease, and holds it between finger and thumb. The writing disappears inside the fold. ‘I can mend the sleeve later,’ she says. Ned lets out a breath. ‘So the words don't answer everything.’ The marker and the blank card remain on the table; the slip is no longer there to read."
      "Bina folded and now holds the slip."
      :after #("read-slip")
      :reveal #(#(slip bina.id))
      :pattern "fold the slip with ?thing")

    (Beat "choose-bell" "choose-bell" ned.id
      "You tell Ned you want to give him Jem's memory of the bell. Jem's hand opens again. ‘You can say I remember it first,’ they tell him. ‘Please don't say the slip proves it.’ Ned nods and waits, pencil ready. The card is still blank on the table; choosing the words has not moved it."
      "The visitor chose Jem's memory; the card is still blank."
      :after #("fold-slip")
      :group "afternoon-choice"
      :pattern "choose the bell for ?thing")

    (Beat "write-bell" "write-bell" card
      "You write on the card: ‘Jem remembers the bell first. The old slip doesn't prove the order.’ Ned reads over your shoulder and asks for a darker word where the pencil is faint. You go over ‘remembers’, leaving the rest alone. Jem gives a small nod. The card stays on the table beside the plain oval."
      "The card now carries Jem's memory and the limit of the slip."
      :after #("choose-bell")
      :pattern "write the bell on ?thing")

    (Beat "rail-card" "hang-bell" card
      "You lift the card from the table and set it against the rail, with its written side facing the walk. Ned steps back to see it. ‘I can read that from here,’ he says. The breeze lifts a corner, so you tuck that corner under the edge of the rail. The little oval remains on the table, separate from the card."
      "The bell card moved from the table to the rail."
      :after #("write-bell")
      :reveal #(#(card rail))
      :pattern "hang the bell card on ?thing")

    (Beat "bell-end" "finish-bell" ned.id
      "Ned reads the card aloud, giving Jem's name its proper place. He stops at ‘remembers’ and smiles. ‘That's a good word for it.’ Jem listens to the sound of the sentence and does not add anything. Bina stands by the table with her folded slip; Ned can still see the card on the rail."
      "Ned has the bell account on the visible card."
      :after #("rail-card")
      :pattern "leave the bell story with ?thing")

    (Beat "choose-oval" "choose-oval" ned.id
      "You tell Ned you want to give him Bina's account of the oval. Bina looks at the plain wood and then at her folded slip. ‘Please say what we can see now, and what I only think I saw then,’ she says. Ned holds out his pencil. The card is still blank on the table."
      "The visitor chose Bina's account; the card is still blank."
      :after #("fold-slip")
      :group "afternoon-choice"
      :pattern "choose the oval for ?thing")

    (Beat "write-oval" "write-oval" card
      "You write: ‘The marker is plain now. Bina may have seen red beside it that afternoon.’ Bina asks you to leave in ‘may’. She traces the word in the air without touching the fresh pencil. Ned looks from the card to the oval and back. For the moment the card stays beside the marker on the table."
      "The card now carries Bina's account of the oval."
      :after #("choose-oval")
      :pattern "write the oval on ?thing")

    (Beat "hand-card" "give-oval" ned.id
      "You lift the card and give it to Ned. He takes it carefully by the edges, then turns it toward himself to read. Its writing is hidden from the walk while he holds it. ‘I can carry this,’ he says. Bina moves the sleeve away from the marker, leaving a small space between the red edge and the plain wood."
      "The oval card moved from the table into Ned's hand."
      :after #("write-oval")
      :reveal #(#(card ned.id))
      :pattern "hand the oval card to ?thing")

    (Beat "oval-end" "finish-oval" ned.id
      "Ned reads the card once more and keeps it in his hand. ‘I like the space between those two things,’ he says, looking at the sleeve and the marker. Bina laughs softly. ‘I didn't leave much space in my first story.’ Jem glances at the oval, then at Ned, and asks him to read the line again."
      "Ned holds the card with Bina's account of the oval."
      :after #("hand-card")
      :pattern "leave the oval story with ?thing")

    (Beat "jem-reach" "recall-reach" jem.id
      "Jem shows you the reach they remember: hand out, fingers apart, then a short turn of the wrist. ‘I can see that much in my head. The bell seems to come just before it.’ They lower their hand. ‘Seems is the word I should have used at first. I didn't make a note of the time.’"
      "Jem described the remembered reach without claiming a timed record."
      :after #("jem-memory")
      :pattern "recall the reach with ?thing")

    (Beat "bina-red" "recall-red" bina.id
      "Bina runs a finger along the red edge of the sleeve. ‘I use this for little bits of paper. I could have had it near the marker that afternoon, but I don't remember putting it there.’ She looks at you. ‘The plain face surprised me today. That's why I stopped saying I was sure about the line.’"
      "Bina distinguished the red sleeve from the present face of the marker."
      :after #("compare-marker")
      :pattern "recall the red with ?thing")

    (Beat "ned-pencil" "discuss-pencil" ned.id
      "Ned rolls his pencil between his hands. ‘A short line can still leave room for a doubt,’ he says. He points to the blank space at the end of the table rather than at either friend. ‘I don't want to make one of them sound like a fool. I just want a line I can read again and know who said it.’"
      "Ned wants a short line that identifies its source."
      :after #("ned-wish")
      :pattern "discuss the pencil with ?thing")

    (Beat "slip-question" "question-slash" bina.id
      "‘Why the slanted line?’ you ask. Bina lifts and lowers her shoulders a little. ‘I used to put one between things I wanted to draw. Sometimes I put one between things I heard. I don't remember which I meant that day.’ She does remember writing the two words herself. Jem thanks her for saying what she knows and what she doesn't."
      "Bina cannot now explain what the slanted line was meant to show."
      :after #("read-slip")
      :pattern "question the slash with ?thing")
   )
  :rooms [street.id office.id shutter.id]
  :closed [office.id shutter.id]
  :cast {jem.id street.id bina.id street.id ned.id street.id}
  :props {marker.id shutter.id
          table street.id
          rail street.id
          sleeve table
          slip None
          card table}
  :local {table (Entity "feature" "the folding table" #("table")
                  "A small folding table stands on the walk.")
          rail (Entity "feature" "the card rail" #("rail")
                 "A low rail has an edge that can hold a card.")
          sleeve (Entity "feature" "the paper sleeve" #("sleeve")
                   "A paper sleeve has a red edge and a folded flap.")
          slip (Entity "feature" "the old slip" #("slip")
                 "A small slip of paper has pencil writing.")
          card (Entity "feature" "the story card" #("card")
                 "A small card has room for a short line.")}
  :fixtures [marker.id table rail sleeve slip card]
  :open-holders {table "on" rail "on"}
  :aliases {jem.id #("jem")
            bina.id #("bina")
            ned.id #("ned")
            marker.id #("marker" "oval")}
  :details {street.id "Market Walk is paved. The Box Office stands by the walk, and a small table has been set outside."
            office.id "The Market Box Office stands at 50 Market Walk."
            shutter.id "The Closed Shutter is inside the Box Office."
            marker.id "A small tan wooden oval with a plain face and a round edge."}
  :answers {"where is the marker" marker-place
            "where is the slip" slip-place
            "where is the card" card-place
            "what did the slip say" slip-words
            "what is on the card" card-words
            "what do they remember" afternoon-memory}
  :village v))

(setv places-q #("where is the marker" "where is the slip" "where is the card")
      common
      (+ #("ease the sleeve with bina")
         places-q
         #("hear what ned wants"
           "hear the bell from jem"
           "hear the oval from bina"
           "invite jem to bring the marker")
         places-q
         #("compare the oval with bina"
           "free the slip with bina")
         places-q
         #("read old slip closely"
           "fold the slip with bina")
         places-q)
      bell-path
      (+ #("choose the bell for ned"
           "what is on the card"
           "write the bell on story card"
           "what is on the card"
           "hang the bell card on story card")
         places-q
         #("leave the bell story with ned"))
      oval-path
      (+ #("choose the oval for ned"
           "what is on the card"
           "write the oval on story card"
           "what is on the card"
           "hand the oval card to ned")
         places-q
         #("leave the oval story with ned"))
      longer
      #("recall the reach with jem"
        "recall the red with bina"
        "discuss the pencil with ned"
        "question the slash with bina"
        "what did the slip say"
        "what do they remember"))

(setv walkthroughs
      {"bell-end" (+ common bell-path)
       "oval-end" (+ common oval-path)}
      optional-walkthroughs
      {"bell-end" (+ common longer bell-path)
       "oval-end" (+ common longer oval-path)})
