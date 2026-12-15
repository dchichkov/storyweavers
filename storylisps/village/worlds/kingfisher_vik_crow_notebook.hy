"A notice, a joke, and a detail Tara did not mean to share."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      notebook (v.fact "vik-crow-notebook")
      vik (v.fact "vik-crow")
      tara (v.fact "tara-crow")
      liv (v.fact "liv-aster")
      home (v.fact "kingfisher-25-willow-run")
      street (v.fact "willow-run")
      dock "dock-end"
      joke "crow-call-joke-card"
      first-tray "crow-call-first-tray"
      dock-tray "crow-call-dock-tray"
      slip "crow-call-quiet-slip"
      notice "crow-call-public-notice"
      stone "crow-call-stone")

(assert (and (= (notebook.one "owner") vik.id)
             (= (notebook.attribute "base") "paper")
             (notebook.allowed? "shift" vik.id)))
(assert (= (get home.fields "access") "family"))
(assert (and (= (get vik.fields "pronouns") "he")
             (= (get tara.fields "pronouns") "she")
             (= (get liv.fields "pronouns") "she")))
(assert (and (in dock (street.targets "joins"))
             (= (street.attribute "access") "open")))
(assert (in vik.id (tara.targets "parent")))

(setv entry-room street.id
      anchor-facts #("vik-crow-notebook" "vik-crow" "tara-crow"
                     "liv-aster" "kingfisher-25-willow-run"
                     "willow-run" "dock-end"))

(defn notebook-place [w] (at-item w notebook.id))
(defn joke-place [w] (at-item w joke))
(defn slip-place [w] (at-item w slip))
(defn notice-place [w] (at-item w notice))
(defn stone-place [w] (at-item w stone))

(defn message-state [w]
  (cond
    (in "public-call" w.story)
      "Liv called out that she and Vik will meet at the green sign. The notice has the same short message."
    (in "hand-slip" w.story)
      "Liv has the slip with the meeting place. The private detail was not part of that message."
    (in "write-notice" w.story)
      "The notice says to meet at the green sign. Liv has not called out its message yet."
    (in "write-slip" w.story)
      "The slip says to meet at the green sign. Liv has not received it yet."
    (in "choose-public" w.story)
      "You chose a public notice, but it has not been written yet."
    (in "choose-private" w.story)
      "You chose a quiet message for Liv, but it has not been written yet."
    (in "weigh-plans" w.story)
      "Liv needs the meeting place. You have not chosen how to give it to her."
    True "No message about the meeting has been given to Liv yet."))

(defn detail-state [w]
  (cond
    (in "stop-call" w.story)
      "Vik saw Tara's words on the back of the card earlier. Tara stopped him before he called them out."
    (in "call-vik" w.story)
      "Vik has seen words on the back of the card and is about to call them out."
    True
      "The joke is on the card. Vik has not turned it over yet."))

(setv story-type
  (connected-story
    "Tara's Blackbird Notice"
    street.id
    "A card on a tray says, ‘Vik Crow will sing like a blackbird.’ Tara is trying not to laugh. Vik reaches for the card, the hair above his eyes raised, while a breeze lifts one corner. There is writing on the other side too. Farther along, Liv is waiting on Dock End for word of where to meet Vik."
    "Keep Tara's private words out of a notice, and get the meeting place to Liv."
    {"private-end" #("quiet-message" "Liv has the meeting place in her hand; there is no public meeting notice.")
     "public-end" #("public-message" "The short meeting notice stays on the tray, held by the stone.")}

    #((Beat "catch-joke" "catch-joke" tara.id
       "Tara puts a finger over her mouth, but her shoulders shake. ‘I wanted Dad to see it before anyone else,’ she says. ‘He once said a blackbird could announce better than he could.’ The card rustles on the tray. Vik is coming closer, and Tara gives a very small blackbird sound that makes her laugh again."
       "Tara made a joke for Vik." :pattern "catch the joke with ?thing")

      (Beat "call-vik" "call-vik" vik.id
       "You call Vik over. He lifts the card from the tray and reads the joke with a quick smile. Then he turns it over. ‘There's more,’ he says, and draws a breath to call the words to Tara. His eyes have already passed over the writing. Tara's smile disappears; she reaches toward him but does not take the card."
       "Vik lifted and turned the card, seeing words on its back."
       :after #("catch-joke") :reveal #(#(joke vik.id))
       :pattern "call ?thing over")

      (Beat "stop-call" "stop-call" tara.id
       "You catch Tara's eye, and she says, ‘Dad, please don't read that out.’ Vik closes his mouth. Tara explains that the back says she has been practising a song alone. She wrote it there for herself and forgot the card had two sides. ‘I thought you'd only see the joke,’ she says. Vik looks at the card, then at her."
       "Tara stopped Vik before he called out her private words."
       :after #("call-vik") :pattern "stop the call with ?thing")

      (Beat "check-book" "check-book" vik.id
       "‘I should have asked,’ Vik says. He keeps the card in one hand. With the other he points home. ‘Liv needs our meeting place, though. I wrote it in my notebook.’ He goes inside and returns with the small tan notebook, which he opens himself. ‘The green sign on Willow Run. Just that will do.’"
       "Vik brought out his notebook and checked the meeting place."
       :after #("stop-call") :reveal #(#(notebook.id vik.id))
       :pattern "ask ?thing to check the meeting place")

      (Beat "return-joke" "return-joke" vik.id
       "Vik folds the card with its writing inside and gives it back to Tara. She puts it in her hand, not on the tray. ‘You can still laugh at the front,’ she tells him. ‘Good,’ he says, and gives a low, very bad blackbird call. Tara laughs despite herself. The notebook stays with Vik, closed now."
       "Vik returned the folded card to Tara."
       :after #("check-book") :reveal #(#(joke tara.id))
       :pattern "return the joke with ?thing")

      (Beat "hear-liv" "hear-liv" liv.id
       "Liv is waiting on Dock End beside a small tray and a round stone. ‘Vik and I are meeting for tea,’ she says. ‘He said he'd send the place along.’ She glances toward Willow Run. ‘I don't need a long account. I do need to know where to go, or we'll each be waiting at a different corner.’"
       "Liv is waiting for the meeting place."
       :after #("return-joke") :pattern "hear the meeting plan from ?thing")

      (Beat "weigh-plans" "weigh-plans" liv.id
       "You tell Liv there is a short message to send, and something on a card that is not hers to announce. She nods. ‘You could write the place for me alone. Or leave a short notice here and I can call it out. Either way, leave the other words out.’ The tray has room for a small piece of paper."
       "Liv offered a quiet slip or a short public notice."
       :after #("hear-liv") :pattern "weigh the message with ?thing")

      (Beat "choose-private" "choose-private" liv.id
       "‘A slip for you,’ you say. Liv holds out her hand, then notices that you have not written one yet and lets it fall. ‘All right. I'll wait.’ She turns slightly away from the street so you have room at the tray. Nothing has been handed over; the tray is still clear and the stone is beside it."
       "You chose a quiet slip for Liv."
       :after #("weigh-plans") :group "message-choice"
       :pattern "choose a quiet slip for ?thing")

      (Beat "write-slip" "write-slip" liv.id
       "You take a small blank slip from your pocket and write, ‘Meet Vik at the green sign on Willow Run.’ You set it on the tray while the ink dries. Liv watches the street rather than reading over your shoulder. The slip says where to meet; it says nothing about Tara's song or the writing on her card."
       "You wrote the meeting place on a slip."
       :after #("choose-private") :reveal #(#(slip dock-tray))
       :pattern "write the quiet slip with ?thing")

      (Beat "hand-slip" "hand-slip" liv.id
       "You lift the dry slip from the tray and give it to Liv. She reads it close to her hand, then folds it once. ‘The green sign. I know it,’ she says softly. A passerby goes along the other side of the street, and Liv waits until the footsteps have passed before she speaks again."
       "Liv received the slip with the meeting place."
       :after #("write-slip") :reveal #(#(slip liv.id))
       :pattern "pass the quiet slip to ?thing")

      (Beat "quiet-reply" "quiet-reply" liv.id
       "Liv points toward Willow Run. ‘I'll go to the sign for tea. You can tell Vik I got the place.’ She keeps the folded slip in her hand. ‘And tell Tara I liked the blackbird sound, if that was her.’ She smiles, but does not ask what was on the other side of the joke."
       "Liv understood the meeting place and kept the slip."
       :after #("hand-slip") :pattern "hear the quiet reply from ?thing")

      (Beat "private-end" "private-end" liv.id
       "Liv starts toward the corner, then gives you a small wave. The slip goes with her; the tray has no meeting notice on it. From Willow Run comes another low, uneven blackbird call. Liv laughs and answers it with a much better one. Somewhere beyond the bend, Tara laughs too, and Vik's call stops in the middle."
       "Liv leaves with the meeting place on her slip."
       :after #("quiet-reply") :pattern "finish the quiet message with ?thing")

      (Beat "choose-public" "choose-public" liv.id
       "‘A short notice,’ you say. Liv looks at the clear tray. ‘Then make the meeting place big enough to read. I'll call those words, and only those words.’ She moves the stone a little closer with her foot, ready to use it if the breeze rises. There is no notice on the tray yet."
       "You chose a short public notice."
       :after #("weigh-plans") :group "message-choice"
       :pattern "choose a public notice with ?thing")

      (Beat "write-notice" "write-notice" liv.id
       "You take a small blank sheet from your pocket and write, ‘Vik and Liv: meet at the green sign on Willow Run.’ You set it on the tray for anyone passing to see. Liv reads the words silently. ‘That's the place, and that's all,’ she says. One corner of the sheet lifts in the breeze."
       "You wrote a public notice with the meeting place."
       :after #("choose-public") :reveal #(#(notice dock-tray))
       :pattern "write the public notice with ?thing")

      (Beat "weight-notice" "weight-notice" liv.id
       "You pick up the round stone from beside the tray and set it on the edge of the notice. The lifted corner falls flat. Liv bends to read around the stone. ‘Still clear,’ she says. She taps the tray once, pleased that the words will stay where a passerby can see them instead of blowing along Dock End."
       "You moved the stone onto the tray to hold the notice."
       :after #("write-notice") :reveal #(#(stone dock-tray))
       :pattern "weight the notice with ?thing")

      (Beat "public-call" "public-call" liv.id
       "Liv takes a breath and calls, ‘Vik and Liv will meet at the green sign on Willow Run!’ Her warm voice carries to the corner. She stops there, without adding anything about Tara. A passerby glances at the notice and walks on. Liv looks back at you. ‘That was a good deal shorter than a song.’"
       "Liv publicly called the short meeting message."
       :after #("weight-notice") :pattern "call the short notice with ?thing")

      (Beat "public-end" "public-end" liv.id
       "A low blackbird call comes from the direction of Willow Run. Liv answers with two bright notes, then shakes her head at her own noise. The notice stays on the tray under the stone, its meeting place visible. ‘I'll see Vik at the sign,’ she says. She gives the tray a last glance before turning toward the bend."
       "The public notice remains on the tray under the stone."
       :after #("public-call") :pattern "finish the public message with ?thing")

      (Beat "joke-detail" "joke-detail" tara.id
       "‘He said the blackbird had a better voice than his,’ Tara explains. ‘I thought he ought to have a chance to try.’ Her own blackbird call is small and clear. She tips her head as if listening for an answer, then grins. ‘Don't tell him mine is better. I want him to find that out himself.’"
       "Tara explained the blackbird joke."
       :after #("catch-joke") :pattern "ask ?thing why the blackbird")

      (Beat "back-detail" "back-detail" tara.id
       "Tara rubs her thumb along her sleeve. ‘I wrote the song note for myself. I wasn't ready to sing for anyone.’ She looks toward the bend, where a bird calls once. ‘Maybe another day. I just don't want people waiting for it because they heard Dad call it out.’ She lifts and lowers her shoulders a little."
       "Tara explained why the song note was private."
       :after #("stop-call") :pattern "ask ?thing about the song")

      (Beat "book-detail" "book-detail" vik.id
       "Vik shows you the outside of his notebook without opening it again. The paper cover is tan and plain, with a rounded edge. ‘I keep it on my desk,’ he says. ‘Today I needed the place I'd written down, not every word on every page.’ He turns the little book in his hand and closes his fingers around it."
       "Vik described his notebook and its use."
       :after #("check-book") :pattern "ask ?thing about the notebook")

      (Beat "sign-detail" "sign-detail" liv.id
       "‘The green sign is on Willow Run,’ Liv says. ‘Vik and I can both find it from here.’ She points toward the street rather than naming anything written on Tara's card. ‘I only need the place. If I want to hear a song, I can wait until someone wants to sing one.’ Her smile is quick and warm."
       "Liv knows where to find the green sign."
       :after #("hear-liv") :pattern "ask ?thing about the green sign"))

    :rooms [street.id dock home.id]
    :closed [home.id]
    :cast {vik.id street.id tara.id street.id liv.id dock}
    :props {notebook.id home.id
            joke first-tray
            first-tray street.id
            dock-tray dock
            slip None
            notice None
            stone dock}
    :local {joke (Entity "feature" "the joke card" #("joke card" "card")
                   "A small card of paper with writing on both sides.")
            first-tray (Entity "feature" "the Willow Run tray" #("willow tray")
                         "A small tray beside the public path.")
            dock-tray (Entity "feature" "the Dock End tray" #("dock tray" "tray")
                        "A small tray beside the street.")
            slip (Entity "feature" "the quiet slip" #("quiet slip" "slip")
                   "A small slip of paper.")
            notice (Entity "feature" "the public notice" #("public notice" "notice")
                     "A sheet of paper for a short message.")
            stone (Entity "feature" "the round stone" #("round stone" "stone")
                    "A small, round stone.")}
    :fixtures [notebook.id joke first-tray dock-tray slip notice stone]
    :open-holders {first-tray "on" dock-tray "on"}
    :aliases {vik.id #("vik") tara.id #("tara") liv.id #("liv")
              notebook.id #("notebook")}
    :answers {"where is viks notebook" notebook-place
              "where is the joke card" joke-place
              "where is the quiet slip" slip-place
              "where is the public notice" notice-place
              "where is the stone" stone-place
              "what message has liv received" message-state
              "what did vik see" detail-state}
    :village v))

(setv common
  #("catch the joke with tara"
    "where is the joke card"
    "call vik over"
    "where is the joke card"
    "what did vik see"
    "stop the call with tara"
    "where is viks notebook"
    "ask vik to check the meeting place"
    "where is viks notebook"
    "where is the joke card"
    "return the joke with vik"
    "where is the joke card"
    "go to dock end"
    "hear the meeting plan from liv"
    "weigh the message with liv"))

(setv private-route
  #("choose a quiet slip for liv"
    "where is the quiet slip"
    "write the quiet slip with liv"
    "where is the quiet slip"
    "what message has liv received"
    "pass the quiet slip to liv"
    "where is the quiet slip"
    "what message has liv received"
    "hear the quiet reply from liv"
    "finish the quiet message with liv"))

(setv public-route
  #("choose a public notice with liv"
    "where is the public notice"
    "write the public notice with liv"
    "where is the public notice"
    "where is the stone"
    "weight the notice with liv"
    "where is the stone"
    "call the short notice with liv"
    "what message has liv received"
    "finish the public message with liv"))

(setv walkthroughs
  {"private-end" (+ common private-route)
   "public-end" (+ common public-route)})

(setv optional-common
  #("catch the joke with tara"
    "ask tara why the blackbird"
    "where is the joke card"
    "call vik over"
    "where is the joke card"
    "stop the call with tara"
    "ask tara about the song"
    "ask vik to check the meeting place"
    "ask vik about the notebook"
    "return the joke with vik"
    "go to dock end"
    "hear the meeting plan from liv"
    "ask liv about the green sign"
    "weigh the message with liv"))

(setv optional-walkthroughs
  {"private-end" (+ optional-common private-route)
   "public-end" (+ optional-common public-route)})
