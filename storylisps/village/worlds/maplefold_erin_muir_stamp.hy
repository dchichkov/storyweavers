"Ron takes a turn after a bell on Maple Drive turns out to be a leaf."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      stamp (v.fact "erin-muir-stamp")
      erin (v.fact "erin-muir")
      ron (v.fact "ron-ford")
      sami (v.fact "sami-park")
      home (v.fact "maplefold-29-maple-drive")
      street (v.fact "maple-drive")
      road (v.fact "red-sill"))

(assert (and (= (get erin.fields "pronouns") "she")
             (= (get ron.fields "pronouns") "he")
             (= (get sami.fields "pronouns") "he")))
(assert (and (= (stamp.one "owner") erin.id)
             (stamp.allowed? "shift" erin.id)
             (stamp.allowed? "lend" erin.id)))
(assert (and (= (stamp.attribute "base") "wood")
             (= (stamp.attribute "face") "plain")
             (= (stamp.attribute "shape") "oval")))
(assert (and (= (get home.fields "access") "family")
             (= (street.attribute "access") "open")))
(assert (in road.id (street.targets "joins")))

(setv entry-room street.id
      anchor-facts #("erin-muir-stamp" "erin-muir" "ron-ford" "sami-park"
                     "maplefold-29-maple-drive" "maple-drive" "red-sill")
      board "leaf-joke-writing-board"
      rail "leaf-joke-display-rail"
      ground "leaf-joke-pavement"
      leaf "leaf-joke-dry-leaf"
      notice "leaf-joke-bell-notice"
      pad "leaf-joke-ink-pad"
      card "leaf-joke-return-card")

(defn stamp-place [w]
  (at-item w stamp.id))

(defn leaf-place [w]
  (at-item w leaf))

(defn card-place [w]
  (at-item w card))

(defn card-content [w]
  (cond
    (in "press-oval" w.story)
      "Ron wrote ‘A great picture inside.’ Erin pressed a plain oval inside. The card can be opened to show it."
    (in "write-card" w.story)
      "Ron wrote ‘A great picture inside.’ Erin has not pressed the oval yet."
    True
      "Ron has not made the return card yet."))

(defn ron-plan [w]
  (cond
    (in "rail-end" w.story)
      "Ron left the opened picture on the display rail."
    (in "hand-end" w.story)
      "Ron gave Sami the opened picture to hold."
    (in "rail-show" w.story)
      "Ron has shown Sami the oval on the rail."
    (in "hand-show" w.story)
      "Sami has opened the card in his hands and seen the oval."
    (in "rail-choice" w.story)
      "Ron chose the rail. He wants Sami to open the card there."
    (in "hand-choice" w.story)
      "Ron chose to give Sami the card. He wants Sami to open it himself."
    (in "make-plan" w.story)
      "Ron wants Sami to expect a great picture and find a plain oval instead. He has not chosen how to offer it."
    (in "invite-ron" w.story)
      "Ron wants a turn at a small joke, with Sami as the willing audience."
    True
      "Ron has not yet designed a return joke."))

(defn bell-story [w]
  (if (in "slide-leaf" w.story)
    "Ron heard a crackle when he pressed the notice. The leaf has since been slid off the board; there was no bell under it."
    "Ron heard a crackle when he pressed the notice. A dry leaf is still under its edge; there is no bell there."))

(defn sami-sight [w]
  (cond
    (in "rail-show" w.story)
      "Sami saw the plain oval when Ron opened the card on the rail. Earlier, Sami saw Ron press the bell notice."
    (in "hand-show" w.story)
      "Sami saw the plain oval when he opened the card. Earlier, he saw Ron press the bell notice."
    (in "sami-admits" w.story)
      "Sami saw Ron press the bell notice and heard the leaf crackle. He has not yet seen the return picture opened."
    True
      "Sami saw Ron reach for the notice. He has not yet explained whom it was meant for."))

(setv story-type
  (connected-story
    "The Bell That Was a Leaf"
    street.id
    "‘Press for a bell,’ says the notice. Ron presses it. CRACKLE. On Maple Drive, he lifts his hand from the little board and listens for a ring that never comes. A dry leaf sticks out beneath the paper. Sami has a hand over his mouth; Erin is looking from him to Ron. Ron looks at you and raises the silver hair above one eye."
    "Give Ron the next turn at the joke, and help him offer Sami a picture worth opening."
    {"rail-end" #("picture-on-rail" "The opened card stays on the rail, its plain oval in view.")
     "hand-end" #("picture-in-hand" "Sami keeps the opened card in his hand, with Ron's plain picture inside.")}
    #(
      (Beat "hear-ron" "hear-ron" ron.id
        "Ron keeps one finger above the notice. ‘I thought there was a real bell under there,’ he says. ‘I was going to hear it, not take it.’ He waits, and the only sound is a boot on the pavement. Then his mouth begins to turn up. ‘A very quiet bell. Or a very loud leaf.’ He asks you to see what made the crackle."
        "Ron thought the notice was an invitation to ring a bell."
        :pattern "listen to ?thing about the bell")

      (Beat "slide-leaf" "slide-leaf" ron.id
        "You lift the edge of the notice and slide the dry leaf onto the pavement. It makes another small crackle. Nothing rings; there is only the board beneath the paper. Ron bends to see, then straightens with a careful laugh. ‘There it is. I was waiting for a bell, and the leaf was waiting for me.’ Sami's shoulders shake."
        "The visitor slid the leaf from the board onto the pavement."
        :after #("hear-ron")
        :reveal #(#(leaf ground))
        :pattern "slide the leaf with ?thing")

      (Beat "sami-admits" "sami-admits" sami.id
        "‘It was for Erin,’ Sami says. ‘She likes to know how a thing works. I thought she'd press before she looked.’ He had set the notice over the leaf while Erin was coming along the street. Ron reached it first. Sami laughs, then stops long enough to say, ‘Sorry, Ron. I should have thought who else might come by.’"
        "Sami admitted that Erin, not Ron, was his intended audience."
        :after #("slide-leaf")
        :pattern "ask ?thing who the bell was for")

      (Beat "invite-ron" "invite-ron" ron.id
        "Ron rubs his thumb against his chin. ‘I did want to hear a bell,’ he says. ‘But I wouldn't mind being the one who makes the next surprise.’ Sami grins and agrees to be the audience. Erin offers to help. Ron asks you to stay: he wants another pair of hands, and someone to keep him from giving the picture away too soon."
        "Ron accepted a turn at making a surprise for Sami."
        :after #("sami-admits")
        :pattern "offer the next turn to ?thing")

      (Beat "fetch-stamp" "fetch-stamp" erin.id
        "Erin says she has a stamp at home, a light wooden block with a plain face. ‘It's mine. I'll bring it out and use it,’ she says. She goes to her door and returns to the street with the stamp in her hand. Ron watches the round edge catch the light. ‘Plain might be just what I need,’ he says."
        "Erin brought her own stamp out and kept it in her hand."
        :after #("invite-ron")
        :reveal #(#(stamp.id erin.id))
        :pattern "ask ?thing to bring her stamp")

      (Beat "write-card" "write-card" ron.id
        "Ron takes a card from his pocket and folds it at the board. On the outside he writes, ‘A great picture inside.’ He leaves the inside clear for Erin. ‘Great is a good word,’ he says quietly to you. ‘Sami will make a picture in his head before he sees ours.’ The folded card rests on the board, writing side up."
        "Ron wrote the invitation and left his folded card on the board."
        :after #("fetch-stamp")
        :reveal #(#(card board))
        :pattern "write the invitation with ?thing")

      (Beat "press-oval" "press-oval" erin.id
        "Erin opens the card, presses her stamp on the ink pad, and makes one tan oval inside. There is no bird, tree or face in it, only the plain shape. She folds the card again and keeps the stamp in her own hand. Ron looks at the outside words and smiles. ‘That's great enough for me,’ he says, almost too loudly."
        "Erin marked the inside of the card with a plain oval."
        :after #("write-card")
        :pattern "make the oval with ?thing")

      (Beat "make-plan" "make-plan" ron.id
        "Ron points first to the little display rail and then to Sami. ‘We could leave the card on the rail and invite him to open it there. Or you could carry it over and give it to him to open in his hands.’ Sami has agreed to a surprise, but he hasn't seen the inside. Ron asks you which invitation he should make."
        "Ron offered a rail reveal or a hand delivery."
        :after #("press-oval")
        :pattern "plan the picture with ?thing")

      (Beat "rail-choice" "rail-choice" ron.id
        "‘The rail,’ Ron decides, following your suggestion. ‘He'll see the words first, and then he can open it where everyone can see.’ He points to an empty part of the rail. The folded card is still on the writing board; no one has moved it yet. Erin holds her stamp and waits for you to take the next step."
        "Ron chose the rail; the card remained on the writing board."
        :after #("make-plan") :group "return-choice"
        :pattern "choose the rail with ?thing")

      (Beat "rail-place" "rail-place" ron.id
        "You lift the folded card from the writing board and set it on the little display rail. Ron turns it so the words face outward, without opening it. A breeze lifts one corner and lets it fall again. ‘A great picture inside,’ he reads in his quiet voice. Sami can see the writing, but not the oval inside."
        "The visitor moved the folded card onto the display rail."
        :after #("rail-choice")
        :reveal #(#(card rail))
        :pattern "set the picture on the rail with ?thing")

      (Beat "rail-invite" "rail-invite" sami.id
        "Sami comes close enough to read the card on the rail. ‘A great picture? Is there a bell in it?’ Ron puts a hand over his own mouth, and Erin looks away for a moment. Sami keeps his hands at his sides. He has agreed to the joke, but he waits for Ron to tell him when to open the card."
        "Sami read the invitation and waited at the rail."
        :after #("rail-place")
        :pattern "invite ?thing to read the rail")

      (Beat "rail-show" "rail-show" ron.id
        "At your nod, Ron opens the card on the rail. The plain oval sits in the middle like a very small empty stage. Sami leans in. ‘That's it?’ he asks. Ron nods once. Sami looks again, then laughs so hard he has to hold the rail. Erin's warm laugh joins his. The open card remains on the rail, with the oval showing."
        "Ron opened the card on the rail and Sami saw the oval."
        :after #("rail-invite")
        :pattern "open the rail picture with ?thing")

      (Beat "rail-end" "rail-end" erin.id
        "Erin steps back to give the others a view. ‘It is a picture of an oval,’ she says, as if she were giving a proper answer in class. Ron gives a little bow. Sami points at the card but doesn't take it. ‘I brought this on myself.’ The open card stays on the rail, and Erin keeps her stamp."
        "The open picture remained on the rail."
        :after #("rail-show")
        :pattern "leave the rail picture with ?thing")

      (Beat "hand-choice" "hand-choice" ron.id
        "‘In his hands,’ Ron decides, following your suggestion. ‘Let him open it himself. He'll have to wait just one moment longer.’ He looks at you rather than at Sami, so he won't laugh before the card is ready. The folded card remains on the writing board. Ron asks you to carry it when you are ready."
        "Ron chose a hand delivery; the card remained on the writing board."
        :after #("make-plan") :group "return-choice"
        :pattern "choose the hand delivery with ?thing")

      (Beat "hand-lift" "hand-lift" ron.id
        "You lift the folded card from the writing board. Ron holds a finger to his lips, then notices that this makes Sami even more curious. ‘Don't say anything about the picture,’ Ron tells you, ‘except what it says on the card.’ The writing faces outward as you carry it. Erin watches with her stamp still in her hand."
        "The visitor lifted and carried the folded card."
        :after #("hand-choice")
        :reveal #(#(card "pack"))
        :pattern "carry the picture for ?thing")

      (Beat "hand-offer" "hand-offer" sami.id
        "You give Sami the folded card. He reads the words on the outside and turns it over in his hands. ‘A great picture inside. Is it a picture of a bell?’ Ron has to look at his boots. Sami hasn't opened the card yet; he holds it carefully by the edges and waits for Ron's nod."
        "The visitor gave the folded card to Sami."
        :after #("hand-lift") :carry #(card)
        :reveal #(#(card sami.id))
        :pattern "offer the folded picture to ?thing")

      (Beat "hand-show" "hand-show" sami.id
        "Sami opens the card in his hands. He looks at the oval, turns the card around, and looks again. ‘Perhaps I have it upside down.’ Ron says, ‘Try it the other way.’ Sami does, and the oval is just as plain. He laughs, then holds the card up for Erin and you to see. He keeps it in his hand."
        "Sami opened the card and saw the plain oval."
        :after #("hand-offer")
        :pattern "ask ?thing to open the picture")

      (Beat "hand-end" "hand-end" ron.id
        "Ron waits while Sami looks once more. ‘Do you want it?’ he asks. Sami folds the card only halfway, so the oval can still be seen, and keeps it. ‘I'll remember what a great picture can be.’ Erin laughs and keeps her stamp in her own hand. Ron gives you a small, pleased nod; his audience is still looking."
        "Sami kept the picture in his hand."
        :after #("hand-show")
        :pattern "finish the hand delivery with ?thing")

      (Beat "ron-sound" "ron-sound" ron.id
        "‘The first sound was sharp,’ Ron tells you. He taps one finger against the board, then shakes his head. ‘No, not like that. More like a leaf being folded in a dry hand.’ He had been listening for a ring, so the crackle took him by surprise. ‘For a moment I thought I'd broken the bell,’ he says."
        "Ron described what he heard when he pressed the notice."
        :after #("hear-ron")
        :pattern "ask ?thing about the first sound")

      (Beat "sami-fold" "sami-fold" sami.id
        "Sami shows you with his hands how he had tucked the edge of the leaf beneath the notice. ‘I wanted the paper to move when Erin pressed it. I didn't think about Ron coming along first.’ He spreads his fingers and gives a quick, bright smile. ‘Now I know how a bell can sound like a leaf.’"
        "Sami explained how he arranged the leaf and notice."
        :after #("sami-admits")
        :pattern "ask ?thing about the paper edge")

      (Beat "road-sound" "road-sound" road.id
        "On Red Sill, steps sound against the paved street. The road rises a little from Maple Drive, and the two streets meet within sight. You stop to listen: there is no bell here either, only the sound of someone walking and a faint voice from the other street. Ron's little picture can wait while you find your way back."
        "The visitor listened to the street beyond the junction."
        :after #("hear-ron")
        :pattern "listen on ?thing for steps")
     )
    :rooms [street.id road.id home.id]
    :closed [home.id]
    :cast {erin.id street.id ron.id street.id sami.id street.id}
    :props {stamp.id home.id
            board street.id
            rail street.id
            ground street.id
            leaf board
            notice board
            pad board
            card None}
    :local {
      board (Entity "feature" "the writing board" #("board")
        "A small board set out beside the public path.")
      rail (Entity "feature" "the display rail" #("rail")
        "A little rail beside the board, with a flat place for a card.")
      ground (Entity "feature" "the pavement" #("pavement")
        "The paved edge of Maple Drive beside the board.")
      leaf (Entity "feature" "the dry leaf" #("leaf")
        "A dry leaf with a curled edge.")
      notice (Entity "feature" "the bell notice" #("notice")
        "The paper says, ‘Press for a bell.’")
      pad (Entity "feature" "the ink pad" #("ink pad")
        "A small pad of tan ink.")
      card (Entity "feature" "the return card" #("card")
        "Ron's small card, folded for a surprise.")}
    :fixtures [stamp.id board rail ground leaf notice pad card]
    :open-holders {board "on" rail "on" ground "on"}
    :aliases {erin.id #("erin")
              ron.id #("ron")
              sami.id #("sami")
              stamp.id #("stamp")}
    :answers {
      "where is erins stamp" stamp-place
      "where is the leaf" leaf-place
      "where is the return card" card-place
      "what is on the return card" card-content
      "what is ron planning" ron-plan
      "what happened to the bell" bell-story
      "what did sami see" sami-sight}
    :village v))

(setv leaf-question "where is the leaf"
      stamp-question "where is erins stamp"
      card-question "where is the return card"
      content-question "what is on the return card"
      plan-question "what is ron planning"
      sight-question "what did sami see"
      common #("listen to ron about the bell"
               "where is the leaf"
               "slide the leaf with ron"
               "where is the leaf"
               "ask sami who the bell was for"
               "offer the next turn to ron"
               "where is erins stamp"
               "ask erin to bring her stamp"
               "where is erins stamp"
               "where is the return card"
               "write the invitation with ron"
               "where is the return card"
               "what is on the return card"
               "make the oval with erin"
               "what is on the return card"
               "plan the picture with ron"
               "what is ron planning"))

(setv walkthroughs
  {"rail-end"
    (+ common
      #("choose the rail with ron"
        "what is ron planning"
        "where is the return card"
        "set the picture on the rail with ron"
        "where is the return card"
        "invite sami to read the rail"
        "what did sami see"
        "open the rail picture with ron"
        "what did sami see"
        "leave the rail picture with erin"))
   "hand-end"
    (+ common
      #("choose the hand delivery with ron"
        "what is ron planning"
        "where is the return card"
        "carry the picture for ron"
        "where is the return card"
        "offer the folded picture to sami"
        "where is the return card"
        "what did sami see"
        "ask sami to open the picture"
        "what did sami see"
        "finish the hand delivery with ron"))})

(setv optional-walkthroughs
  {"rail-end"
    (+ common
      #("ask ron about the first sound"
        "ask sami about the paper edge"
        "go to red sill"
        "listen on red sill for steps"
        "go to maple drive"
        "choose the rail with ron"
        "where is the return card"
        "set the picture on the rail with ron"
        "where is the return card"
        "invite sami to read the rail"
        "open the rail picture with ron"
        "leave the rail picture with erin"))
   "hand-end"
    (+ common
      #("ask ron about the first sound"
        "ask sami about the paper edge"
        "go to red sill"
        "listen on red sill for steps"
        "go to maple drive"
        "choose the hand delivery with ron"
        "where is the return card"
        "carry the picture for ron"
        "where is the return card"
        "offer the folded picture to sami"
        "where is the return card"
        "ask sami to open the picture"
        "finish the hand delivery with ron"))})
