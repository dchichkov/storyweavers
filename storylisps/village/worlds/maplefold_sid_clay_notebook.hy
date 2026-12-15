"The Red Word on Acorn Row."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      notebook (v.fact "sid-clay-notebook")
      sid (v.fact "sid-clay")
      lise (v.fact "lise-clay")
      home (v.fact "maplefold-25-acorn-row")
      street (v.fact "acorn-row")
      shelter (v.fact "elm-turn-shelter")
      stand "sid-road-low-stand"
      card "sid-road-reply-card")

(assert (and (= (notebook.one "owner") sid.id)
             (= (notebook.attribute "base") "paper")))
(assert (and (notebook.allowed? "shift" sid.id)
             (notebook.allowed? "lend" sid.id)))
(assert (and (= (get sid.fields "pronouns") "he")
             (= (get lise.fields "pronouns") "she")))
(assert (and (= (get home.fields "access") "family")
             (= (street.attribute "access") "open")))
(assert (and (in "elm-turn" (street.targets "joins"))
             (= (shelter.one "street") "elm-turn")
             (shelter.allowed? "manage" lise.id)))

(setv entry-room street.id
      anchor-facts #("sid-clay-notebook" "sid-clay" "lise-clay"
                     "maplefold-25-acorn-row" "acorn-row"
                     "elm-turn-shelter"))

(defn notebook-place [w]
  (at-item w notebook.id))

(defn card-place [w]
  (at-item w card))

(defn written-word [w]
  (cond
    (in "book-arrival" w.story)
      "Sid wrote Red first. Lise has since written Elm Turn Shelter beside it in his notebook."
    (in "wrong-word" w.story)
      "Sid wrote Red in his notebook. That is what he thought he heard; it has not been corrected in the notebook."
    True
      "Sid has not yet written the turn he thought he heard."))

(defn heard-word [w]
  (cond
    (in "card-arrival" w.story)
      "Lise wrote Elm Turn Shelter on the card, and you gave it to Sid."
    (in "book-arrival" w.story)
      "Lise came over and wrote Elm Turn Shelter in Sid's notebook."
    (in "card-reply" w.story)
      "Lise has written Elm Turn Shelter on the card; Sid has not received it yet."
    (in "listen-lise" w.story)
      "Lise said Elm Turn Shelter. Sid was across the road when she called, and you do not yet know whether he heard it."
    True
      "Lise has not yet told you which turn she called."))

(defn route-plan [w]
  (cond
    (in "card-arrival" w.story)
      "Sid has the reply card. His notebook still has the word he wrote earlier."
    (in "book-arrival" w.story)
      "The notebook is on the stand with Lise's correction beside Sid's first word."
    (in "choose-card" w.story)
      "Sid chose to send a question on a card. The choice itself did not move the card."
    (in "choose-book" w.story)
      "Sid chose to show Lise the notebook. The choice itself did not move the notebook."
    (in "make-plan" w.story)
      "Sid can send a card or put his notebook where Lise can see the page."
    True
      "Sid has not yet made a plan for checking the turn."))

(defn sound-state [w]
  (cond
    (in "test-voice" w.story)
      "The van has passed. Lise does not want to call the turn across the road again; she offered to read a card or come to the notebook."
    (in "wrong-word" w.story)
      "The van passed while Lise called. Sid heard a turn, but his word was Red."
    (in "listen-lise" w.story)
      "The van was rattling when Lise called across the road."
    True
      "A rattling van has made Lise's call hard to hear."))

(setv story-type
 (connected-story
  "The Red Word on Acorn Row"
  street.id
  "A van rattles past on Acorn Row just as Lise calls to Sid from the other side. Sid's pencil stops over his little red notebook. ‘Was that Red?’ he asks. Lise is already shaking her head, but the last of her words is lost in the noise. A low wooden stand sits by Sid on the public path."
  "Help Sid get a reply he can use before he takes the wrong turn."
  {"card-arrival" #("card-reply" "Sid has Lise's reply card in his hand.")
   "book-end" #("notebook-reply" "Lise's correction is in Sid's notebook on the stand.")}
  #((Beat "listen-sid" "listen-sid" sid.id
     "Sid looks up from the small red notebook in his hand. ‘I heard a turn, and I think she said Red. I was going to write it down before I forgot.’ He holds the page with his thumb. The van is still rattling between the two voices, and Lise's mouth is moving again. Sid waits, pencil ready."
     "Sid is unsure which turn he heard."
     :pattern "listen to ?thing about the turn")

    (Beat "listen-lise" "listen-lise" lise.id
     "You get close enough to Lise to hear her. ‘Elm Turn Shelter,’ she says. ‘Wait outside it, by the turn. I need a little time before I join him.’ She glances across at Sid. Another rattle from the van covers her call to him. ‘Did he get that? I can't tell from here.’"
     "Lise named Elm Turn Shelter as the meeting place."
     :after #("listen-sid")
     :pattern "hear the place from ?thing")

    (Beat "wrong-word" "wrong-word" sid.id
     "Before you can reach him, Sid writes RED in his notebook. ‘There,’ he says, pleased to have caught something. Then he sees your face. ‘Oh. You heard it too, didn't you?’ He keeps the notebook open in his hand. His quick pencil has made a clear word, but a clear word is not necessarily the right one."
     "Sid wrote the turn he thought he heard."
     :after #("listen-lise")
     :pattern "watch the pencil with ?thing")

    (Beat "compare-words" "compare-words" sid.id
     "You tell Sid that his word does not sound like what you heard. He looks at the page, then across the road. ‘I was so sure for a moment,’ he says. ‘I don't want to rub it out and write another guess.’ He asks you to help him get an answer from Lise that he can check."
     "Sid discovered that his word may be wrong."
     :after #("wrong-word")
     :pattern "compare the words with ?thing")

    (Beat "test-voice" "test-voice" lise.id
     "The van has gone, but Lise lowers her voice instead of calling again. ‘My turn to make sure,’ she says. ‘I can write an answer if Sid sends a question. Or I can come over and write in his notebook, if he wants me to see it.’ She brushes a little wood dust from her sleeve and waits for his choice."
     "Lise offered a written reply or a visit to the notebook."
     :after #("compare-words")
     :pattern "test another way with ?thing")

    (Beat "make-plan" "make-plan" sid.id
     "Sid considers the stand beside him. ‘A card could go over there and come back,’ he says. ‘Then Lise wouldn't need to see the rest of my page. Or I could leave the notebook open here and ask her to come over.’ He taps its cover. ‘That would take longer, but she could see exactly what I got wrong.’"
     "Sid can choose a card or show Lise his notebook."
     :after #("test-voice")
     :pattern "weigh the two ways with ?thing")

    (Beat "choose-card" "choose-card" sid.id
     "‘Let's send a card,’ Sid says. ‘I want to keep the rest of this page to myself.’ He points to a small card in his bag but does not take it out yet. He keeps his notebook in his hand. Lise waits on the other side, watching for a sign that Sid has decided."
     "Sid chose a card without moving it."
     :after #("make-plan") :group "reply-choice"
     :pattern "choose the card with ?thing")

    (Beat "prepare-card" "prepare-card" sid.id
     "Sid takes the card from his bag and writes, ‘Elm or Red? Where should I wait?’ He lays it on the low stand with the question facing up. ‘Please carry that over to Lise,’ he says. ‘She can write on the other side.’ His notebook stays in his hand, away from the card."
     "Sid placed his question card on the stand."
     :after #("choose-card")
     :reveal #(#(card stand))
     :pattern "prepare the question with ?thing")

    (Beat "give-card" "give-card" lise.id
     "You bring the card to Lise and give it to her. She reads Sid's question, turns the card over and smiles. ‘Two good choices to put on the same card,’ she says. ‘Now I can answer the one he actually needs to know.’ She holds the card while she finds room to write on its back."
     "Lise received Sid's question card."
     :after #("prepare-card") :carry #(card)
     :reveal #(#(card lise.id))
     :pattern "deliver the question to ?thing")

    (Beat "card-reply" "card-reply" lise.id
     "Lise writes, ‘Elm Turn Shelter. Wait outside by the turn.’ She walks to the stand and lays the card there, reply side up. ‘Would you take it to him? I need to turn back in a moment.’ The pencil marks are dark enough to read, and the question remains on the other side."
     "Lise wrote her reply and placed the card on the stand."
     :after #("give-card")
     :reveal #(#(card stand))
     :pattern "request the written reply from ?thing")

    (Beat "read-card" "read-card" card
     "You read the reply: ‘Elm Turn Shelter. Wait outside by the turn.’ On the other side Sid's question still gives both names. Lise points to Elm with one finger. ‘That's the one. Please let him see the whole answer, not just the first word.’ Sid is looking toward you, his notebook still in his hand."
     "You read Lise's complete reply on the card."
     :after #("card-reply")
     :pattern "read the reply on ?thing")

    (Beat "card-arrival" "card-arrival" sid.id
     "You give Sid the card. He reads both sides and lets out a breath. ‘Elm. I was about to walk to Red Sill!’ He keeps the card in his hand beside the notebook, so he can take the full reply with him. He does not open the notebook for Lise. Across the road, she raises a hand to him."
     "Sid received the card and read the meeting place."
     :after #("read-card") :carry #(card)
     :reveal #(#(card sid.id))
     :pattern "bring the reply to ?thing")

    (Beat "choose-book" "choose-book" sid.id
     "Sid looks at the word he wrote. ‘I'd rather show her. She can see why I was confused, and we can fix it right beside the mistake.’ He points to the low stand. ‘I'll open it there if she comes over.’ For now the notebook remains in his hand; Lise has not seen the page."
     "Sid chose to show the notebook without moving it."
     :after #("make-plan") :group "reply-choice"
     :pattern "choose the notebook with ?thing")

    (Beat "place-book" "place-book" sid.id
     "Sid lays his open notebook on the low stand, with RED visible on the page. He holds the page flat for a moment, then steps back. ‘You can point it out to her,’ he says. ‘I don't mind her writing the right place next to it.’ The little red book is no longer hidden in his hand."
     "Sid placed his open notebook on the stand."
     :after #("choose-book")
     :reveal #(#(notebook.id stand))
     :pattern "open the page with ?thing")

    (Beat "read-book" "read-book" notebook.id
     "The open page has Sid's clear RED on it. There's room beside the word for the place Lise named. You can show her exactly what Sid heard instead of asking her to guess why he is uncertain. Sid watches your finger stop short of the writing. ‘Yes,’ he says. ‘That's the word I want her to see.’"
     "You found the mistaken word on the open page."
     :after #("place-book")
     :pattern "find the mistaken word in ?thing")

    (Beat "book-arrival" "book-arrival" lise.id
     "You wave Lise over and point out the page. ‘Oh, Red and Elm,’ she says. ‘I can see how that happened with the van there.’ With Sid's pencil and his agreement, she writes ELM TURN SHELTER beside RED, then adds ‘wait outside by the turn.’ The notebook stays open on the stand for Sid to read."
     "Lise came over and wrote the full place beside Sid's word."
     :after #("read-book")
     :pattern "show the open page to ?thing")

    (Beat "book-end" "book-end" sid.id
     "Sid reads the two words side by side. ‘I won't rub mine out yet,’ he says. ‘Now I can see what I heard and what she meant.’ Lise points to the rest of her line: wait outside by the turn. Sid reads that too. The notebook remains open on the stand while he gives her back the pencil."
     "Sid read the correction beside his first word."
     :after #("book-arrival")
     :pattern "finish beside the page with ?thing")

    (Beat "sid-writing" "sid-writing" sid.id
     "‘I write things down when I want to keep them,’ Sid says. ‘But I can write the wrong thing very neatly.’ He grins at his own quick hand. ‘If I can see both words, I'll know why I stopped to ask. If I have an answer on a card, I'll keep that with me instead.’"
     "Sid explained why a written reply would help him."
     :after #("compare-words")
     :pattern "ask ?thing about writing")

    (Beat "lise-work" "lise-work" lise.id
     "Lise turns her hands over; a little wood dust remains in the lines of her palms. ‘I work at the woodshop,’ she says. ‘I was thinking about what I need to do next when I called. That doesn't make my voice any louder.’ She smiles. ‘I'd rather stop for a clear answer than send him off on a guess.’"
     "Lise spoke about leaving her work and making the answer clear."
     :after #("test-voice")
     :pattern "ask ?thing about her work")

    (Beat "sid-sound" "sid-sound" sid.id
     "Sid holds a hand by his ear. ‘First I heard the van, then a bit of Lise's voice, then the van again. Red was the word I thought was in the middle.’ He shakes his head. ‘I know what I heard then. That's not the same as knowing what she said.’ He looks toward her rather than adding another guess."
     "Sid described what he heard during the rattle of the van."
     :after #("compare-words")
     :pattern "ask ?thing about the sound")

    (Beat "lise-shelter" "lise-shelter" lise.id
     "‘I look after the shelter,’ Lise says. ‘I asked Sid to wait outside, by the turn. I need a little time before I join him there.’ She points along Acorn Row toward Elm Turn. ‘The name matters. Red Sill is another way from here, and I don't want him waiting there for me.’"
     "Lise explained where she wants Sid to wait."
     :after #("listen-lise")
     :pattern "ask ?thing about the shelter"))
  :rooms [street.id home.id]
  :closed [home.id]
  :cast {sid.id street.id lise.id street.id}
  :props {notebook.id sid.id stand street.id card None}
  :local {stand (Entity "feature" "the low stand" #("stand")
                  "A low wooden stand beside the public path.")
          card (Entity "item" "the reply card" #("card" "reply card")
                 "A small card with room to write on both sides.")}
  :details {notebook.id "Sid's small red notebook has a plain cover and paper pages."
            sid.id "Sid has brown curls and a quiet voice."
            lise.id "Lise wears glasses and has a low voice."
            street.id "Acorn Row bends between the public paths. A low stand is beside one path."}
  :aliases {sid.id #("sid") lise.id #("lise") notebook.id #("notebook")}
  :fixtures [notebook.id stand]
  :open-holders {stand "on"}
  :answers {"where is sids notebook" notebook-place
            "where is the reply card" card-place
            "what did sid write" written-word
            "what did lise say" heard-word
            "what is the plan" route-plan
            "what happened to the sound" sound-state}
  :village v))

(setv common
 #("listen to sid about the turn"
   "hear the place from lise"
   "watch the pencil with sid"
   "compare the words with sid"
   "test another way with lise"
   "weigh the two ways with sid"))

(setv card-route
 #("choose the card with sid"
   "prepare the question with sid"
   "take reply card"
   "deliver the question to lise"
   "request the written reply from lise"
   "read the reply on reply card"
   "take reply card"
   "bring the reply to sid"))

(setv book-route
 #("choose the notebook with sid"
   "open the page with sid"
   "find the mistaken word in notebook"
   "show the open page to lise"
   "finish beside the page with sid"))

(setv walkthroughs
 {"card-arrival" (+ common card-route)
  "book-end" (+ common book-route)})

(setv optional-walkthroughs
 {"card-arrival" (+ common
                    #("ask sid about writing"
                      "ask lise about her work"
                      "ask sid about the sound"
                      "ask lise about the shelter")
                    card-route)
  "book-end" (+ common
                #("ask lise about the shelter"
                  "ask sid about the sound"
                  "ask lise about her work"
                  "ask sid about writing")
                book-route)})
