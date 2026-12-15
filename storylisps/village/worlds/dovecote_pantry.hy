"An early visitor and a card on Stone Arch."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      pantry (v.fact "dovecote-pantry")
      anna (v.fact "anna-yu")
      cora (v.fact "cora-yu")
      em (v.fact "em-daw")
      street (v.fact "stone-arch")
      pear (v.fact "pear-tree-row")
      board "early-card-board"
      tray "early-card-tray"
      patch "early-card-patch"
      card "early-card-card"
      arrow "early-card-arrow")

(assert (= (pantry.attribute "access") "staff"))
(assert (pantry.allowed? "manage" anna.id))
(assert (and (= (get anna.fields "pronouns") "she")
             (= (get cora.fields "pronouns") "she")
             (= (get em.fields "pronouns") "they")))
(assert (in anna.id (cora.targets "parent")))
(assert (in pear.id (street.targets "joins")))

(setv entry-room street.id
      anchor-facts #("dovecote-pantry" "anna-yu" "cora-yu" "em-daw"
                     "stone-arch" "pear-tree-row"))

(defn card-place [w] (at-item w card))
(defn arrow-place [w] (at-item w arrow))

(defn card-words [w]
  (cond
    (in "write-welcome" w.story)
      "Cora wrote welcome on the card herself."
    (in "choose-spoken" w.story)
      "Cora chose a spoken welcome. The card is still blank."
    (in "choose-written" w.story)
      "Cora chose a written welcome, but has not written it yet."
    True "The card is blank. Cora has not chosen what to write."))

(defn promise-state [w]
  (if (in "remember-promise" w.story)
    "Anna remembered her promise: Cora gets to choose her own words, and only Cora writes them on the card."
    "Anna has not yet told you about her promise to Cora."))

(defn invitation-state [w]
  (cond
    (in "speak-welcome" w.story)
      "Em has spoken the welcome aloud, and Cora has answered."
    (in "write-welcome" w.story)
      "Cora has written welcome; Em can read it."
    (in "choose-spoken" w.story)
      "Cora chose to have Em speak, but Em has not tried the welcome yet."
    (in "choose-written" w.story)
      "Cora chose to write, but the welcome is not written yet."
    (in "weigh-welcome" w.story)
      "Cora can write a welcome or ask Em to say one. She has not chosen."
    (in "cora-meaning" w.story)
      "Cora meant Em to come early and help make a welcome."
    True "You have not yet heard what Cora meant by her invitation."))

(defn mistake-state [w]
  (if (in "hear-em" w.story)
    "Em first thought leaving a word meant leaving the word and going away. Their hand knocked the card off the board."
    "Em has said they might have to go, but has not explained why."))

(setv story-type
  (connected-story
    "Cora's Early Word"
    entry-room
    "A card slips under the hand of Em Daw on a little board outside Dovecote Pantry. ‘I came early,’ they say. ‘Do I leave my word and go now?’ Cora Yu opens her mouth, then stops. Anna Yu looks from Cora to Em. A blue arrow rests beside the card; a shallow tray waits on the pavement. The blue trim of the pantry catches the light."
    "Find out what Cora meant, then help her and Em make a welcome together."
    {"written-end" #("written-welcome" "The written welcome stays on the board.")
     "spoken-end" #("spoken-welcome" "The blank card and arrow stay on the tray while Em gives the welcome.")}
    #(
      (Beat "hear-em" "hear-em" em.id
        "Em presses a corner of the card, trying to keep it from sliding. Their sleeve catches the other edge, and the card drops onto a dry patch of pavement. ‘Oh! I thought Cora wanted me to leave a word and go,’ they say. ‘I came before opening so I wouldn't be in the way.’ Cora bends to look, but leaves the card where it fell."
        "Em explained their first guess and knocked the card onto the pavement."
        :reveal #(#(card patch))
        :pattern "hear ?thing explain the card")

      (Beat "cora-meaning" "cora-meaning" cora.id
        "Cora speaks softly, then tries again when a pair of steps passes. ‘I meant leave a word for people to see, not leave me!’ She had wanted Em to come early and help make a welcome outside. Em looks surprised. ‘I can stay? I thought early meant I should be finished before anyone else arrived.’ Cora nods so hard her hair moves."
        "Cora explained that Em was invited to help make a welcome."
        :after #("hear-em") :pattern "ask ?thing what she meant")

      (Beat "remember-promise" "remember-promise" anna.id
        "Anna puts her hand against the board to stop it rocking. ‘I promised Cora that the words on her card would be hers,’ she says. ‘She can choose them, and she's the one who writes them. I nearly forgot when I saw the card fall.’ Cora gives her a quick smile. Em says they can help without taking the pencil from Cora."
        "Anna remembered that Cora chooses and writes her own words."
        :after #("cora-meaning") :pattern "ask ?thing about her promise")

      (Beat "dry-edge" "dry-edge" em.id
        "You point out the dry edge of the patch. Em crouches and looks rather than reaching for the card. ‘Good eye. I was watching my feet and missed that.’ The blue edge is clear of a dark mark on the paving. Cora can see the whole card from beside them. Anna keeps the little board steady with one hand."
        "The visitor showed Em where the card fell."
        :after #("hear-em") :pattern "show ?thing the dry edge")

      (Beat "read-blank" "read-blank" cora.id
        "You and Cora lean down to read the card where it lies. Its pale face has a blue edge but no words. ‘I hadn't started,’ she says. ‘I wanted Em here first.’ Em gives a small laugh. ‘And I thought I was meant to be gone first. That is quite a different sort of help.’ Cora laughs too."
        "The visitor and Cora saw that the fallen card was blank."
        :after #("dry-edge" "remember-promise")
        :pattern "read the fallen card with ?thing")

      (Beat "weigh-welcome" "weigh-welcome" anna.id
        "Anna points to the board and then to the tray. Cora could write a word on the card and leave it on the board for Em to read. Or she could leave it blank on the tray and ask Em to speak a welcome instead. ‘Either way, Em stays,’ Cora says. Anna lets go of the board; it stands without rocking."
        "Cora has two ways to include Em in the welcome."
        :after #("read-blank") :pattern "weigh the welcome with ?thing")

      (Beat "choose-written" "choose-written" cora.id
        "Cora looks at Em. ‘I'd like to write welcome. Will you read it with me when I'm done?’ Em says yes, with a bright little bow. Cora points to the board for the card, but does not move it yet. Anna gives her space beside the board. The card is still on the dry patch, with its blue edge showing."
        "Cora chose a written welcome, with Em to read it."
        :after #("weigh-welcome") :group "welcome-choice"
        :pattern "choose the written welcome with ?thing")

      (Beat "board-card" "board-card" cora.id
        "At Cora's direction, you slide the card off the dry patch and onto the little board. Its blue edge lies just below the blue arrow. Cora tests the board with her fingertips; it stays level. ‘That's better than my sleeve,’ Em says. They keep their hands at their sides while Cora gets ready to make her own mark."
        "The visitor moved the card from the patch to the board."
        :after #("choose-written") :reveal #(#(card board))
        :pattern "slide the card to the board with ?thing")

      (Beat "write-welcome" "write-welcome" cora.id
        "Cora takes her time over the letters. She writes WELCOME across the card, stopping once to make room for the last two. ‘There,’ she says, and lifts her hand. Em leans closer but does not add anything. Anna reads the word silently, then looks at Cora rather than straightening a letter. The card remains on the board beneath the arrow."
        "Cora wrote welcome on the card."
        :after #("board-card") :pattern "invite ?thing to write the welcome")

      (Beat "read-welcome" "read-welcome" em.id
        "Em reads the word aloud, giving each part plenty of time. Cora joins in at the end, a little louder than before. ‘Now I know what to say when someone comes,’ Em says. They stand beside the board, not in front of the writing. Cora looks at the space they have left and moves alongside them to see it too."
        "Em read Cora's word aloud with her."
        :after #("write-welcome") :pattern "hear ?thing read the welcome")

      (Beat "written-end" "written-end" anna.id
        "Anna steps back with you to look from the pavement. The arrow and Cora's card are both on the board, and Em and Cora stand beside them. ‘We can see it from here,’ Anna says. Cora asks Em to read it once more, this time as if someone were just arriving. Em takes a breath and gives the word a happy lift."
        "Cora's written welcome remains visible on the board."
        :after #("read-welcome") :pattern "view the written welcome with ?thing")

      (Beat "choose-spoken" "choose-spoken" cora.id
        "Cora considers the card, then shakes her head. ‘I don't want to write yet. Em, could you say welcome instead?’ Em smiles. ‘I have a very good voice for that.’ Cora points to the tray as a place for the blank card. It is still on the pavement; nobody has moved it merely by choosing the spoken welcome."
        "Cora chose a spoken welcome and a place for the blank card."
        :after #("weigh-welcome") :group "welcome-choice"
        :pattern "choose the spoken welcome with ?thing")

      (Beat "tray-card" "tray-card" cora.id
        "You slide the card from the patch onto the shallow tray, as Cora asked. She turns the tray a little so she can see the blank face without bending. ‘I can still write another time,’ she says. Em nods and gives a cough with great care. The card stays on the tray, and the arrow is still on the board."
        "The visitor moved the blank card from the patch to the tray."
        :after #("choose-spoken") :reveal #(#(card tray))
        :pattern "slide the card to the tray with ?thing")

      (Beat "speak-welcome" "speak-welcome" em.id
        "Em faces Cora and says, ‘Welcome! Come and stand with us.’ The words come out so loud that Em puts a hand over their mouth. Cora laughs. ‘Again, but not for the whole street!’ This time Em speaks gently. Cora answers, ‘I'm glad you came early.’ Anna's smile is quick, and Em's shoulders settle."
        "Em tried the spoken welcome and Cora answered."
        :after #("tray-card") :pattern "hear ?thing try the welcome")

      (Beat "move-arrow" "move-arrow" cora.id
        "Cora points to the arrow on the board. ‘Could we have that by the card? It can point toward Em while they speak.’ You move the arrow onto the tray beside the blank card, with its point toward Em. Em turns to follow it and gives an even smaller bow. Cora tries the bow too, nearly losing her balance."
        "The visitor moved the arrow from the board to the tray."
        :after #("speak-welcome") :reveal #(#(arrow tray))
        :pattern "set the arrow by the card with ?thing")

      (Beat "spoken-end" "spoken-end" anna.id
        "Anna steps back with you. The card and arrow are together on the tray, and Em stands where the arrow points. Cora asks for the gentle voice again. ‘Welcome,’ Em says, and Cora answers, ‘Come and stand with us.’ This time she starts the next word before Em does. The board stands empty beside the tray."
        "Em and Cora give a spoken welcome beside the tray."
        :after #("move-arrow") :pattern "hear the spoken welcome with ?thing")

      (Beat "early-detail" "early-detail" em.id
        "Em folds their arms and thinks back. ‘Cora said come early and leave a word. I heard the first part and thought I knew the second. I was ready to go without asking her.’ They shake their head at the memory. ‘I wanted to help, not make her wait by herself. Next time I can ask what she means.’"
        "Em described why they first expected to leave."
        :after #("hear-em") :pattern "ask ?thing about coming early")

      (Beat "name-detail" "name-detail" cora.id
        "Cora traces the shape of a letter in the air with one finger. ‘Sometimes a word looks different from how it sounds,’ she says. ‘I like having time to choose it.’ She glances at Anna. ‘That's why I asked for the promise.’ Her finger stops in the air, and she curls it back into her hand."
        "Cora explained why choosing her own words matters to her."
        :after #("remember-promise") :pattern "ask ?thing about choosing words")

      (Beat "pantry-detail" "pantry-detail" anna.id
        "Anna looks toward the wide window and blue trim of the pantry. ‘I help look after the pantry,’ she says. ‘Today Cora wanted to make her welcome out here, where Em could meet her.’ Through the clear glass, the light is soft. Anna turns back to the pavement and asks Cora whether the board is easy enough to see."
        "Anna described why the welcome is outside the pantry."
        :after #("hear-em") :pattern "ask ?thing about the pantry")

      (Beat "arch-detail" "arch-detail" cora.id
        "Cora holds a finger up and draws an arch in the air, from one side to the other. You copy her, and your arch comes out much wider. ‘Yours has room for three,’ she says. Em steps under the space between your hands with a very straight face. Cora drops her arm and grins; the air drawing leaves no mark."
        "The visitor and Cora drew an arch in the air."
        :after #("cora-meaning") :pattern "trace an arch with ?thing")

      (Beat "guess-detail" "guess-detail" em.id
        "Em looks at their sleeve and pulls it back from their hand. ‘That was the bit that caught the card,’ they say. ‘I thought pressing one corner would keep the whole thing still.’ They show you the small movement they made, this time well away from the board. ‘A corner can go down while the other one goes up.’"
        "Em showed how their sleeve caught the card earlier."
        :after #("hear-em") :pattern "ask ?thing about the sleeve")
      )
    :rooms [street.id pear.id pantry.id]
    :closed [pantry.id]
    :cast {anna.id street.id cora.id street.id em.id street.id}
    :props {board street.id tray street.id patch street.id card board arrow board}
    :local {
      board (Entity "feature" "the little board" #("board")
              "A small board standing on the pavement outside the pantry.")
      tray (Entity "feature" "the shallow tray" #("tray")
             "A shallow tray on the pavement, with space for a card.")
      patch (Entity "feature" "the dry patch" #("patch")
              "A dry patch of paving beside the little board.")
      card (Entity "feature" "the welcome card" #("card")
             "A pale card with a blue edge.")
      arrow (Entity "feature" "the blue arrow" #("arrow")
              "A small blue arrow with a clear point.")}
    :fixtures [board tray patch card arrow]
    :open-holders {board "on" tray "on" patch "on"}
    :aliases {anna.id #("anna") cora.id #("cora") em.id #("em")}
    :answers {
      "where is the card" card-place
      "where is the arrow" arrow-place
      "what is on the card" card-words
      "what did anna promise" promise-state
      "what is the welcome" invitation-state
      "what did em misunderstand" mistake-state}
    :village v))

(setv common
  #("hear em explain the card"
    "ask cora what she meant"
    "ask anna about her promise"
    "show em the dry edge"
    "read the fallen card with cora"
    "weigh the welcome with anna"))

(setv written-route
  #("choose the written welcome with cora"
    "slide the card to the board with cora"
    "invite cora to write the welcome"
    "hear em read the welcome"
    "view the written welcome with anna"))

(setv spoken-route
  #("choose the spoken welcome with cora"
    "slide the card to the tray with cora"
    "hear em try the welcome"
    "set the arrow by the card with cora"
    "hear the spoken welcome with anna"))

(setv walkthroughs {
  "written-end" (+ common written-route)
  "spoken-end" (+ common spoken-route)})

(setv optional-walkthroughs {
  "written-end"
    (+ common
       #("ask em about coming early"
         "ask cora about choosing words"
         "ask anna about the pantry"
         "trace an arch with cora"
         "ask em about the sleeve")
       written-route)
  "spoken-end"
    (+ common
       #("ask em about coming early"
         "ask cora about choosing words"
         "ask anna about the pantry"
         "trace an arch with cora"
         "ask em about the sleeve")
       spoken-route)})
