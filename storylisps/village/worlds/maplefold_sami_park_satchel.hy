"A folded sheet at Elm Turn threatens to say more than Tao wants heard."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      satchel (v.fact "sami-park-satchel")
      sami (v.fact "sami-park")
      tao (v.fact "tao-park")
      lise (v.fact "lise-clay")
      home (v.fact "maplefold-27-elm-turn")
      street (v.fact "elm-turn")
      peg "elm-call-peg"
      hook "elm-call-hook"
      tray "elm-call-tray"
      curb "elm-call-curb"
      sheet "elm-call-folded-sheet"
      notice "elm-call-notice"
      message "elm-call-message")

(assert (and (= (satchel.one "owner") sami.id)
             (satchel.allowed? "shift" sami.id)))
(assert (= (satchel.attribute "base") "cloth"))
(assert (and (= (get sami.fields "pronouns") "he")
             (= (get tao.fields "pronouns") "he")
             (= (get lise.fields "pronouns") "she")))
(assert (and (= (get home.fields "access") "family")
             (in street.id (home.targets "street"))))
(assert (= (street.attribute "access") "open"))

(setv entry-room street.id
      anchor-facts #("sami-park-satchel" "sami-park" "tao-park"
                     "lise-clay" "maplefold-27-elm-turn" "elm-turn"))

(defn satchel-place [w]
  (at-item w satchel.id))

(defn sheet-place [w]
  (cond
    (.get w.story "return-sheet")
      "Tao has the folded sheet. It is no longer on the tray."
    (.get w.story "turn-sheet")
      "The folded sheet is face down on the tray."
    True
      "The folded sheet is on the peg, with its writing folded inside."))

(defn notice-place [w]
  (cond
    (.get w.story "weight-notice")
      "The new notice is on the tray, held by Sami's satchel. Its words can be read."
    (.get w.story "recover-notice")
      "The new notice is on the tray. Nothing holds it down yet."
    (.get w.story "gust")
      "The new notice is on the curb, where the wind blew it."
    (.get w.story "post-notice")
      "The new notice is on the peg."
    (.get w.story "write-notice")
      "You have the new notice. It has not been posted."
    True
      "There is no new notice yet."))

(defn reading-plan [w]
  (cond
    (.get w.story "public-end")
      "The change of reader is written on a notice at the turn."
    (.get w.story "quiet-end")
      "Lise will tell people about the change as they arrive."
    (.get w.story "choose-public")
      "Tao chose a public notice that says only that someone else will read."
    (.get w.story "choose-quiet")
      "Tao chose to send Lise a short message instead of posting a notice."
    (.get w.story "make-plan")
      "Tao can choose a short public notice or a message to Lise."
    True
      "No new plan for the reading has been chosen."))

(defn private-detail [w]
  (cond
    (.get w.story "hear-tao")
      "Tao told you that his voice shakes when he reads aloud. Sami already knew. Lise was too far away to hear when Tao told you."
    (.get w.story "turn-sheet")
      "The writing is folded inside the sheet. Tao has not told you what he wanted kept private."
    True
      "You have not heard what is written inside the sheet."))

(defn lise-knowledge [w]
  (cond
    (.get w.story "deliver-message")
      "Lise received Tao's message that he will not read. It does not give his reason."
    (.get w.story "make-plan")
      "Lise knows that the reader needs to change. Tao has not given her his reason."
    (.get w.story "hear-sami")
      "Lise knows that Sami wants to change what he was going to say."
    True
      "Lise has not read the folded sheet."))

(defn cost-state [w]
  (cond
    (.get w.story "wait-with-lise")
      "Without a public notice, Lise has chosen to stay at the turn and tell people as they arrive."
    (.get w.story "gust")
      "The wind blew the new notice off the peg. Two people passed before it was ready to read again."
    True
      "Neither plan has yet met that difficulty."))

(setv story-type
  (connected-story
    "The Sheet Sami Nearly Read"
    street.id
    "At the bend in Elm Turn, Lise has a folded sheet on a little peg. Sami draws breath to call the words across the street. Tao's hand darts up. ‘Wait! Not that part!’ His face has gone red. Sami's brown satchel hangs from his hand, and a breeze lifts one corner of the sheet. Lise looks from father to his boy, waiting for a word from you."
    "Help Tao decide how to change the reader without giving away his private reason."
    {"public-end" #("notice-at-the-turn"
                    "The new notice stays on the tray beneath Sami's satchel.")
     "quiet-end" #("message-for-lise"
                   "Lise has Tao's message, and Sami's satchel hangs on the hook.")}
    #((Beat "stop-call" "stop-call" lise.id
        "You lift a hand to Lise. ‘Please wait with that sheet.’ She holds the peg still before Sami can call out. Tao lets his breath go in a rush. ‘Thank you,’ he says, though he still watches the folded paper. Sami's mouth is open for another word. He closes it and moves nearer, his satchel brushing his leg."
        "Lise stopped the call before Sami spoke."
        :pattern "stop the call with ?thing")

      (Beat "turn-sheet" "turn-sheet" lise.id
        "Lise takes the folded sheet off the peg and passes it to you without opening it. You lay it face down on the small tray beside her. The folded edge keeps the writing inside. ‘I was going to read whatever Sami gave me,’ she says. ‘I didn't look.’ Tao's shoulders drop a little, but he keeps one hand near the tray."
        "The folded sheet moved from the peg to the tray."
        :after #("stop-call")
        :reveal #(#(sheet tray))
        :pattern "turn the sheet with ?thing")

      (Beat "hear-tao" "hear-tao" tao.id
        "Tao draws you a few steps aside. His voice is low now. ‘When I read aloud, my voice shakes. I told Dad, but I don't want the whole street to know.’ He rubs a thumb along his sleeve. ‘I still want to come and listen. I just want someone else to read.’ Lise stays by the peg, too far away to hear."
        "Tao privately explained why he does not want to read."
        :after #("turn-sheet")
        :pattern "hear the reason from ?thing")

      (Beat "hear-sami" "hear-sami" sami.id
        "Sami looks at the tray, not at the writing. ‘I made a mistake. Tao told me in confidence, and I wrote it down for a public call. I thought explaining would help people understand the change.’ He gives a short, unhappy laugh. ‘He needs a different reader, not a street full of people hearing his reason. I'll leave the next choice to him.’"
        "Sami recognized that his explanation would reveal what Tao had told him privately."
        :after #("hear-tao")
        :pattern "hear the mistake from ?thing")

      (Beat "make-plan" "make-plan" lise.id
        "You ask Lise what she needs to know. ‘Only whether Tao is reading,’ she says. ‘I can ask another reader.’ She points to the empty peg. A short notice there could tell everyone about the change. Or Tao could send her a message and she could speak to people as they arrive. ‘Either way,’ she adds, ‘I don't need his reason.’"
        "Lise offered a public notice or a message to her."
        :after #("hear-sami")
        :pattern "weigh the two ways with ?thing")

      (Beat "choose-public" "choose-public" tao.id
        "Tao looks at the peg and then at you. ‘A notice, please. Just say there'll be another reader.’ He wants people to know before they reach the turn, so that Lise does not have to answer the same question again and again. He has not written or moved anything yet. Sami nods and lets Tao choose the words."
        "Tao chose a brief public notice."
        :after #("make-plan")
        :group "reading-choice"
        :pattern "choose the notice with ?thing")

      (Beat "write-notice" "write-notice" tao.id
        "Tao writes on a fresh card, presses hard on the last word, and hands it to you. It says, ‘Another reader today.’ He reads it once more under his breath. ‘That tells them enough,’ he says. The card is light between your fingers. Behind you, Sami keeps his satchel in his own hand and watches the bend."
        "Tao wrote the short notice and gave it to the visitor."
        :after #("choose-public")
        :reveal #(#(notice "pack"))
        :pattern "write the notice with ?thing")

      (Beat "post-notice" "post-notice" lise.id
        "You slide the card onto the peg, words facing the street. Lise steps back to read it from the path. ‘I can see that,’ she says. Tao stands beside her, not quite wearing a smile yet. Sami reaches for his satchel strap and misses it on the first try. The card taps against the peg as a little air comes around the bend."
        "The visitor posted the new notice on the peg."
        :after #("write-notice")
        :carry #(notice)
        :reveal #(#(notice peg))
        :pattern "post the notice with ?thing")

      (Beat "gust" "gust" lise.id
        "A harder gust catches the card and flips it off the peg. It skips across the path and lands at the curb, writing down. Two people pass the turn while Lise is reaching for it; neither sees the message. ‘I thought that peg would hold,’ she says. Tao watches the card lift at one corner and runs after it with you."
        "The wind blew the notice to the curb; two people passed."
        :after #("post-notice")
        :reveal #(#(notice curb))
        :pattern "follow the blown notice with ?thing")

      (Beat "recover-notice" "recover-notice" tao.id
        "Tao catches the card against the curb with his boot. You pick it up and smooth it on the tray, words up. One corner is bent, but the writing is still clear. ‘That was quicker than I was,’ he says. The card lifts again when you take your hand away. Tao holds one finger on it and looks toward Sami."
        "The visitor moved the blown notice from the curb to the tray."
        :after #("gust")
        :reveal #(#(notice tray))
        :pattern "rescue the notice with ?thing")

      (Beat "weight-notice" "weight-notice" sami.id
        "Sami sets his satchel across the edge of the card. The brown cloth is heavy enough to hold it; the short line of writing remains visible. Tao takes his finger away. The card stays still. ‘My bag can miss a little of the reading,’ Sami says. ‘I won't need it in my hand while we wait here.’"
        "Sami used his satchel to hold the notice on the tray."
        :after #("recover-notice")
        :reveal #(#(satchel.id notice))
        :pattern "hold the notice with ?thing")

      (Beat "public-end" "public-end" lise.id
        "Lise bends to read the card at its new height. ‘Another reader today. Yes, I can see it from here.’ She turns it a little toward the path without lifting the satchel. Tao gives the bent corner one last look. ‘It isn't as high as I wanted,’ he says, ‘but it's there.’ Lise sets off to find another reader."
        "The public notice remains visible beneath Sami's satchel."
        :after #("weight-notice")
        :pattern "settle the notice with ?thing")

      (Beat "choose-quiet" "choose-quiet" tao.id
        "Tao shakes his head at the peg. ‘I'd rather tell Lise and let her tell people. No notice.’ He wants the change to reach the person who can arrange it, without a sheet for everyone to stop and read. Lise is still waiting by the tray. Tao has not written a message or moved the old sheet."
        "Tao chose a message to Lise rather than a public notice."
        :after #("make-plan")
        :group "reading-choice"
        :pattern "choose the message with ?thing")

      (Beat "write-message" "write-message" tao.id
        "Tao writes a short message and folds it once. ‘Please ask someone else to read today. Thank you, Tao.’ He hands it to you. ‘You can give that to Lise. I don't mind her knowing I won't read; I just don't want my reason called out.’ His fingers leave a small crease in the fold."
        "Tao gave the visitor a message for Lise."
        :after #("choose-quiet")
        :reveal #(#(message "pack"))
        :pattern "write the message with ?thing")

      (Beat "deliver-message" "deliver-message" lise.id
        "You give Lise the folded message. She opens it, reads, and folds it again. ‘I can ask someone else,’ she says. Her thumb rests over Tao's name as she holds the paper. ‘Would he like me to tell people at the turn?’ You point toward Tao, who gives her a quick nod. She does not ask why he changed his mind."
        "Lise received Tao's message and agreed to find another reader."
        :after #("write-message")
        :carry #(message)
        :reveal #(#(message lise.id))
        :pattern "deliver the message to ?thing")

      (Beat "wait-with-lise" "wait-with-lise" lise.id
        "Lise watches two people come around the bend. Without a notice, they pass before she can tell them about the change. She starts after them, then stops. ‘I'll stay here and tell the next ones,’ she says. ‘I was going to sit down early and listen to the reading from the front. I'll miss that seat now.’ Tao looks sorry."
        "Lise chose to wait at the turn, giving up her early seat."
        :after #("deliver-message")
        :pattern "wait at the turn with ?thing")

      (Beat "hang-satchel" "hang-satchel" sami.id
        "Sami slips his satchel onto the little hook beside the tray. It hangs there by its strap, clear of the folded sheet. ‘My hands are free now,’ he says. ‘I'll stand with Lise and tell people too. Perhaps we can both get a seat, even if it isn't the front one.’ The brown bag swings once and comes to rest."
        "Sami hung his satchel on the hook."
        :after #("wait-with-lise")
        :reveal #(#(satchel.id hook))
        :pattern "hang the satchel with ?thing")

      (Beat "agree-wait" "agree-wait" tao.id
        "Tao comes back to Lise and Sami. ‘I can wait with you for a bit,’ he says. Lise smiles. ‘You can, but you don't have to explain anything.’ Tao asks if she can still find another reader. ‘Yes,’ she says. ‘I'll ask the next person I see who offered to read.’ He takes a place beside the tray."
        "Tao joined the others at the turn."
        :after #("hang-satchel")
        :pattern "offer to wait with ?thing")

      (Beat "quiet-end" "quiet-end" lise.id
        "A voice calls to Lise from farther up the path. She raises a hand and asks the caller to come over. ‘I think that's our other reader,’ she says. Tao gives her room beside the tray. Sami's satchel stays on the hook while he watches for people coming around the bend. The peg has no public notice on it."
        "Lise kept the message and began to arrange another reader."
        :after #("agree-wait")
        :pattern "settle the message with ?thing")

      (Beat "return-sheet" "return-sheet" tao.id
        "You offer Tao the folded sheet from the tray. He takes it by the corner and keeps the writing folded inside. ‘I'll deal with this one,’ he says. Sami watches his boy tuck the sheet against his side. The tray is clear of that sheet now; nothing has been read from it. Tao gives you a small, quick smile."
        "Tao took back the folded sheet."
        :after #("hear-tao")
        :reveal #(#(sheet tao.id))
        :pattern "return the folded sheet to ?thing")

      (Beat "satchel-story" "satchel-story" sami.id
        "Sami touches the strap at his shoulder, then lets his hand fall. ‘I brought my satchel out with me. It's small, but the firm grip is useful when I have other things to carry.’ He glances at Tao. ‘I was so busy thinking about the call that I nearly forgot to listen to the person I was making it for.’"
        "Sami described bringing his satchel and missing Tao's call to stop."
        :after #("hear-sami")
        :pattern "ask ?thing about bringing the satchel")

      (Beat "lise-words" "lise-words" lise.id
        "Lise rubs a little dust from the peg with her sleeve. ‘I like words I can use,’ she says. ‘If someone tells me there has to be another reader, I can find one. I don't have to make up a reason for them.’ She looks at Tao and adds, ‘You can tell me more if you want, but I won't ask for it.’"
        "Lise explained what she needs in order to help."
        :after #("make-plan")
        :pattern "ask ?thing about useful words"))
    :rooms [street.id home.id]
    :closed [home.id]
    :cast {sami.id street.id tao.id street.id lise.id street.id}
    :props {satchel.id sami.id
            peg street.id hook street.id tray street.id curb street.id
            sheet peg notice None message None}
    :local {peg (Entity "feature" "the notice peg" #("peg")
                  "A little peg beside the path, for a sheet or card.")
            hook (Entity "feature" "the bag hook" #("hook")
                   "A little hook beside the tray.")
            tray (Entity "feature" "the small tray" #("tray")
                   "A flat tray beside the path.")
            curb (Entity "feature" "the curb" #("curb")
                   "The low curb at the bend.")
            sheet (Entity "feature" "the folded sheet" #("sheet")
                    "A sheet folded with its writing inside.")
            notice (Entity "feature" "the new notice" #("notice")
                     "A card saying another reader will read today.")
            message (Entity "feature" "Tao's message" #("message")
                      "A folded message for Lise.")}
    :fixtures [satchel.id peg hook tray curb sheet notice message]
    :open-holders {peg "on" hook "on" tray "on" curb "on" notice "on"}
    :aliases {sami.id #("sami") tao.id #("tao") lise.id #("lise")
              satchel.id #("satchel")}
    :answers {"where is samis satchel" satchel-place
              "where is the folded sheet" sheet-place
              "where is the new notice" notice-place
              "what is the plan for the reading" reading-plan
              "what did tao say in private" private-detail
              "what does lise know" lise-knowledge
              "what did the choice cost" cost-state}
    :village v))

(setv common
  #("stop the call with lise"
    "where is the folded sheet"
    "turn the sheet with lise"
    "where is the folded sheet"
    "hear the reason from tao"
    "hear the mistake from sami"
    "weigh the two ways with lise"))

(setv walkthroughs
  {"public-end"
    (+ common
      #("choose the notice with tao"
        "where is the new notice"
        "write the notice with tao"
        "where is the new notice"
        "post the notice with lise"
        "where is the new notice"
        "follow the blown notice with lise"
        "where is the new notice"
        "rescue the notice with tao"
        "where is the new notice"
        "where is samis satchel"
        "hold the notice with sami"
        "where is samis satchel"
        "settle the notice with lise"))
   "quiet-end"
    (+ common
      #("choose the message with tao"
        "what does lise know"
        "write the message with tao"
        "deliver the message to lise"
        "what does lise know"
        "wait at the turn with lise"
        "where is samis satchel"
        "hang the satchel with sami"
        "where is samis satchel"
        "offer to wait with tao"
        "settle the message with lise"))})

(setv optional-walkthroughs
  {"public-end"
    (+ common
      #("where is the folded sheet"
        "return the folded sheet to tao"
        "where is the folded sheet"
        "ask sami about bringing the satchel"
        "ask lise about useful words"
        "choose the notice with tao"
        "write the notice with tao"
        "post the notice with lise"
        "follow the blown notice with lise"
        "what did the choice cost"
        "rescue the notice with tao"
        "hold the notice with sami"
        "settle the notice with lise"))
   "quiet-end"
    (+ common
      #("ask lise about useful words"
        "choose the message with tao"
        "write the message with tao"
        "deliver the message to lise"
        "return the folded sheet to tao"
        "where is the folded sheet"
        "ask sami about bringing the satchel"
        "wait at the turn with lise"
        "what did the choice cost"
        "hang the satchel with sami"
        "offer to wait with tao"
        "settle the message with lise"))})
