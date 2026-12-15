"Selma's Return Cake."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      ravi (v.fact "ravi-kaur")
      selma (v.fact "selma-kaur")
      mira (v.fact "mira-kaur")
      home (v.fact "coppermead-21-copper-way")
      street (v.fact "copper-way"))

(assert (and (= (get ravi.fields "pronouns") "he")
             (= (get ravi.fields "role") "teacher")))
(assert (and (= (get selma.fields "pronouns") "she")
             (in ravi.id (selma.targets "child"))))
(assert (and (= (get mira.fields "pronouns") "she")
             (in ravi.id (mira.targets "parent"))))
(assert (and (= (get home.fields "access") "family")
             (= (home.one "street") street.id)))
(assert (= (street.attribute "access") "open"))

(setv entry-room street.id
      anchor-facts #("ravi-kaur" "selma-kaur" "mira-kaur"
                     "coppermead-21-copper-way" "copper-way")
      board "return-cake-board"
      card "return-cake-card"
      plate "return-cake-plate"
      crate "return-cake-crate"
      mat "return-cake-mat"
      chalk "return-cake-chalk"
      corner "return-cake-corner")

(defn card-place [w]
  (at-item w card))

(defn plate-place [w]
  (at-item w plate))

(defn selma-saw [w]
  (if (in "hear-selma" w.story)
    "Selma read the arrow and walked to the corner with a plate. She found no cake there. Mira meant Ravi to follow the sign instead."
    "Selma has come back from the corner with an empty plate. She has not yet told you what she expected to find."))

(defn card-state [w]
  (cond
    (in "draw-cake" w.story)
      "The card lies on the mat with a chalk cake over Mira's star. The other side still has the cake arrow."
    (in "fold-cake" w.story)
      "The card is folded on the crate. A corner was torn off through Mira's star and lies beside it."
    (in "move-to-mat" w.story)
      "The card lies star side up on the mat. The cake arrow is underneath."
    (in "move-to-crate" w.story)
      "The card lies star side up on the crate. It has not been folded yet."
    True
      "The card is on the board with its cake arrow showing. Mira's star is on the other side."))

(defn return-plan [w]
  (cond
    (in "choose-fold" w.story)
      "Selma chose a folded paper cake for Ravi. She wants him to discover what it is for himself."
    (in "choose-draw" w.story)
      "Selma chose a chalk picture of a cake for Ravi. She wants him to discover what it is for himself."
    (in "make-plan" w.story)
      "Selma wants Ravi to be offered a cake that turns out not to be food. She has two ways to make one, but has not chosen between them."
    True
      "Selma has not yet made a return trick."))

(defn star-state [w]
  (cond
    (in "fold-cake" w.story)
      "The corner was torn through the star when the card was folded. The little torn piece is on the crate."
    (in "draw-cake" w.story)
      "The chalk cake covers the star. Mira can draw another star later, but this one is covered."
    True
      "Mira drew a star on the back of the card. It has not been torn or covered."))

(defn ravi-found [w]
  (cond
    (in "show-fold" w.story)
      "Ravi opened his eyes to a folded paper cake. He saw the torn corner as well."
    (in "show-draw" w.story)
      "Ravi opened his eyes to a chalk picture of a cake on the card."
    True
      "Ravi has not yet been shown Selma's return cake."))

(setv story-type
  (connected-story
    "Selma's Return Cake"
    street.id
    "Selma comes back along Copper Way carrying an empty plate. ‘There isn't any cake,’ she says. A card on a little board points toward the corner: CAKE THIS WAY. Mira puts a hand over her mouth. Ravi looks from the card to Selma, then at Mira. The plate is empty enough to make a sharp little sound when Selma taps it."
    "Help Selma make a return trick for Ravi, and see what becomes of Mira's card."
    {"fold-end" #("paper-cake" "The folded card and its torn corner remain on the crate.")
     "draw-end" #("picture-cake" "The card remains on the mat, with a chalk cake over the star.")}

    #((Beat "hear-selma" "hear-selma" selma.id
       "‘I took the plate because the arrow said cake,’ Selma says. ‘I went as far as the corner and found only a cat looking at me.’ She holds up the plate. Mira's shoulders shake, but she stops when Selma looks at her. Selma's voice stays warm. ‘Was that meant for me, or have I found someone else's joke?’"
       "Selma described following the sign to the corner."
       :pattern "hear the story from ?thing")

      (Beat "mira-intent" "mira-intent" mira.id
       "‘It was for Dad,’ Mira says. She had planned to point Ravi toward the corner and then show him the empty plate. ‘I thought he'd see the plate first and know I was playing.’ Ravi lifts his eyebrows. ‘I might have gone all the way round.’ Mira looks at Selma. ‘I didn't see you take it. I'm sorry.’"
       "Mira explained that Ravi was meant to find the sign."
       :after #("hear-selma")
       :pattern "ask ?thing who the sign was for")

      (Beat "set-plate" "set-plate" selma.id
       "Selma offers you the plate. ‘Would you set it on that crate? My hands are cold, and I keep making it ring.’ You take it from her and set it on the flat top. The plate gives one last clink. Mira leans over it. ‘It does look ready for cake,’ she says. Selma gives her a sideways smile."
       "You set Selma's empty plate on the crate."
       :after #("mira-intent")
       :reveal #(#(plate crate))
       :pattern "set the plate beside ?thing")

      (Beat "ravi-turns" "ravi-turns" ravi.id
       "Ravi takes off his wire glasses for a moment and rubs his eyes. ‘I teach people to read what is there,’ he says quietly. ‘I might have read that arrow very well and still got no cake.’ Selma asks him to close his eyes while she thinks. He does, with a smile. Mira puts a finger to her lips and watches Selma."
       "Ravi agreed to close his eyes while Selma thinks."
       :after #("set-plate")
       :pattern "invite ?thing to close his eyes")

      (Beat "make-plan" "make-plan" selma.id
       "Selma studies the empty plate. ‘Let's give him a cake too. Not food, though. He can find that out when he opens his eyes.’ She points at Mira's card. ‘We could fold it into a little cake, or draw one on the back.’ Mira says the back has her star on it. Selma asks you to help them decide what to make."
       "Selma proposed a paper cake or a picture cake."
       :after #("ravi-turns")
       :pattern "make a return plan with ?thing")

      (Beat "try-shape" "try-shape" mira.id
       "Mira holds her hands above the plate and makes a triangle with her fingers. ‘A piece this big,’ she whispers. Selma makes a round shape with hers instead. Ravi keeps his eyes closed but hears them. ‘I can hear a very large cake being made,’ he says. Both shapes fall apart as Mira laughs. The card stays on the board."
       "Mira and Selma tried cake shapes with their hands."
       :after #("make-plan")
       :pattern "try a cake shape with ?thing")

      (Beat "choose-fold" "choose-fold" selma.id
       "‘The folded one,’ Selma says when you suggest it. ‘Let him reach for a piece and find paper.’ Mira nods, though she asks to see her star once more before the folding starts. Selma points to the crate beside the plate as a place to work. Nobody has moved the card from the board yet."
       "Selma chose a folded cake; the card has not moved."
       :after #("try-shape") :group "cake-choice"
       :pattern "choose paper cake with ?thing")

      (Beat "move-to-crate" "move-to-crate" mira.id
       "Mira lifts the card from the board and hands it to you. Together you turn it star side up and set it on the crate, beside the empty plate. Her chalk star has five uneven points and a small dot at its middle. ‘That point took a long time,’ she says, touching the air above the longest one. Ravi keeps his eyes shut."
       "You and Mira moved the card to the crate."
       :after #("choose-fold")
       :reveal #(#(card crate))
       :pattern "bring the card to the crate with ?thing")

      (Beat "fold-cake" "fold-cake" mira.id
       "You fold one edge toward the middle while Mira holds the card steady. It makes a rather good triangle. Then the corner catches under the plate and tears off through her star. Mira's smile goes. ‘I wanted that bit.’ You lift the small torn corner free and set it beside the folded card. Selma hadn't expected the paper to catch."
       "The folded card lost a corner through the star."
       :after #("move-to-crate")
       :reveal #(#(corner crate))
       :pattern "fold the card with ?thing")

      (Beat "show-fold" "show-fold" ravi.id
       "Selma asks Ravi to open his eyes. He reaches toward the triangle, stops, and gives a quick laugh. ‘A very small piece. May I?’ Mira says yes, then points to the torn corner before he touches it. Ravi bends close. ‘Oh. We can keep that piece beside it.’ He leaves both pieces on the crate and looks to Mira."
       "Ravi saw the paper cake and the torn corner."
       :after #("fold-cake")
       :pattern "show the paper cake to ?thing")

      (Beat "fold-end" "fold-end" mira.id
       "Mira sets the plate a little farther from the paper without touching either piece. ‘I still like the cake,’ she says, ‘but I liked the star too.’ Selma asks whether Mira wants the corner kept. ‘Yes, right there.’ Ravi makes a small bow to the paper cake. Mira returns the bow, then points out that he still hasn't had any to eat."
       "Mira chose to keep the torn corner beside the folded card."
       :after #("show-fold")
       :pattern "finish the paper cake with ?thing")

      (Beat "choose-draw" "choose-draw" selma.id
       "‘The picture,’ Selma says when you suggest it. ‘He'll see a cake, but he can't eat it.’ Mira turns the chalk between her fingers and remembers the star on the back. ‘We can draw over it,’ she says after a moment. ‘I'll make another star another day.’ The card is still on the board; no one has drawn on it yet."
       "Selma chose a picture cake; the card has not moved."
       :after #("try-shape") :group "cake-choice"
       :pattern "choose picture cake with ?thing")

      (Beat "move-to-mat" "move-to-mat" mira.id
       "Mira lifts the card from the board and hands it to you. You turn it star side up and set it on the little mat on the pavement. The mat keeps it from sliding on the smooth ground. ‘There it is,’ Mira says, pointing to her five uneven points. Selma crouches beside you, thinking about where the cake should go."
       "You and Mira moved the card to the mat."
       :after #("choose-draw")
       :reveal #(#(card mat))
       :pattern "bring the card to the mat with ?thing")

      (Beat "draw-cake" "draw-cake" mira.id
       "Mira gives you the chalk and holds the card while you draw a round cake across the star. Selma adds three short lines for candles. The star is covered by the broad chalk marks, just as Mira expected. ‘A tall cake,’ she says, looking at the candles. You return the chalk to the board. Ravi waits with his eyes closed."
       "You drew a cake over Mira's star."
       :after #("move-to-mat")
       :pattern "draw the cake with ?thing")

      (Beat "show-draw" "show-draw" ravi.id
       "Selma asks Ravi to open his eyes and points down. He looks at the card on the mat. ‘That's a good cake,’ he says. ‘I was hoping for a piece.’ Mira offers him an empty hand. He pretends to take a bite, then looks at Selma. ‘You got me.’ She gives a little bow, and he gives one back."
       "Ravi saw Selma's chalk cake."
       :after #("draw-cake")
       :pattern "show the picture cake to ?thing")

      (Beat "draw-end" "draw-end" selma.id
       "Selma holds her hands around the picture as if it were a real cake on a dish. Mira adds a silent drumbeat on her knees, and Ravi makes a wish without saying it aloud. When he opens his eyes again, the cake is still on the card, and the card is still on the mat. ‘This one won't go bad, anyway,’ Selma says."
       "Selma left the picture cake on the mat."
       :after #("show-draw")
       :pattern "finish the picture cake with ?thing")

      (Beat "ask-corner" "ask-corner" selma.id
       "‘The cat didn't move,’ Selma says of her walk to the corner. ‘It sat there while I looked both ways. I even looked behind myself, in case the arrow meant the cake was back where I'd started.’ She laughs softly. ‘I came back with the plate because I didn't want to leave it there for the cat to inspect.’"
       "Selma remembered looking for cake at the corner."
       :after #("hear-selma")
       :pattern "ask ?thing about the corner")

      (Beat "ask-star" "ask-star" mira.id
       "Mira tells you about drawing the star on the back of the card. ‘I started with a big point and then I couldn't make the others match. So I put a dot in the middle, and that made it look as if I meant them to be different.’ She grins. ‘I did mean it, once I'd made the dot.’"
       "Mira described how she drew her star."
       :after #("mira-intent")
       :pattern "ask ?thing about the star")

      (Beat "ask-reading" "ask-reading" ravi.id
       "‘A sign can say one thing and make you expect another,’ Ravi says. ‘This one said cake, and I would have thought of something to eat too.’ He taps his glasses. ‘At school I ask people what they can see before I ask what they think it means. I don't always remember to do it myself.’"
       "Ravi considered what the sign made him expect."
       :after #("mira-intent")
       :pattern "ask ?thing about reading signs")

      (Beat "ask-plate" "ask-plate" selma.id
       "Selma says she brought the plate from home before she went to the corner. ‘I thought someone had put out cake and might need another plate. I was going to share it with Ravi and Mira.’ She smiles at Mira. ‘I had a good plan for a cake that wasn't there. I don't mind having a better plan now.’"
       "Selma explained why she brought the plate."
       :after #("set-plate")
       :pattern "ask ?thing about the plate")

      (Beat "ask-wish" "ask-wish" mira.id
       "‘I wanted Dad to laugh,’ Mira says. ‘When Gran came back instead, I wanted to laugh too, but then I saw her face.’ She looks toward Selma. ‘I'm glad she told me what happened. I didn't know she'd gone to the corner.’ Selma says, ‘I can be caught by a sign just as well as anyone.’"
       "Mira described what she had hoped the sign would do."
       :after #("mira-intent")
       :pattern "ask ?thing what she wanted"))

    :rooms [street.id home.id]
    :closed [home.id]
    :cast {ravi.id street.id selma.id street.id mira.id street.id}
    :props {board street.id
            card board
            plate selma.id
            crate street.id
            mat street.id
            chalk board
            corner None}
    :local {board (Entity "feature" "the little board" #("board")
                    "A little board standing beside the pavement.")
            card (Entity "item" "the cake card" #("card")
                   "A small card. One side has words; Mira marked the other with a star.")
            plate (Entity "item" "the empty plate" #("plate")
                    "A small plate with a pale rim.")
            crate (Entity "feature" "the low crate" #("crate")
                    "A low wooden crate with a flat top.")
            mat (Entity "feature" "the little mat" #("mat")
                  "A small mat spread on the pavement.")
            chalk (Entity "item" "the chalk" #("chalk")
                    "A short piece of white chalk.")
            corner (Entity "item" "the torn corner" #("corner piece")
                     "A small torn piece of the card, marked with chalk.")}
    :fixtures [board card plate crate mat chalk corner]
    :open-holders {board "on" crate "on" mat "on"}
    :aliases {ravi.id #("ravi") selma.id #("selma") mira.id #("mira")}
    :answers {"where is the card" card-place
              "where is the plate" plate-place
              "what did selma see" selma-saw
              "what is on the card" card-state
              "what is selmas plan" return-plan
              "what happened to the star" star-state
              "what did ravi find" ravi-found}
    :village v))

(setv common #("hear the story from selma"
               "ask mira who the sign was for"
               "set the plate beside selma"
               "invite ravi to close his eyes"
               "make a return plan with selma"
               "try a cake shape with mira"))

(setv walkthroughs
  {"fold-end" (+ common #("choose paper cake with selma"
                          "bring the card to the crate with mira"
                          "fold the card with mira"
                          "show the paper cake to ravi"
                          "finish the paper cake with mira"))
   "draw-end" (+ common #("choose picture cake with selma"
                          "bring the card to the mat with mira"
                          "draw the cake with mira"
                          "show the picture cake to ravi"
                          "finish the picture cake with selma"))})

(setv optional-walkthroughs
  {"fold-end" (+ common #("ask selma about the corner"
                          "ask mira about the star"
                          "ask ravi about reading signs"
                          "choose paper cake with selma"
                          "bring the card to the crate with mira"
                          "fold the card with mira"
                          "ask selma about the plate"
                          "ask mira what she wanted"
                          "show the paper cake to ravi"
                          "finish the paper cake with mira"))
   "draw-end" (+ common #("ask selma about the corner"
                          "ask mira about the star"
                          "ask ravi about reading signs"
                          "choose picture cake with selma"
                          "bring the card to the mat with mira"
                          "draw the cake with mira"
                          "ask selma about the plate"
                          "ask mira what she wanted"
                          "show the picture cake to ravi"
                          "finish the picture cake with selma"))})
