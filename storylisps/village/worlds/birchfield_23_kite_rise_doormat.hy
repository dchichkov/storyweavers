"Erin's answer has to travel farther than a shout."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      mat (v.fact "birchfield-23-kite-rise-doormat")
      home (v.fact "birchfield-23-kite-rise")
      road (v.fact "kite-rise")
      mae (v.fact "mae-cole")
      erin (v.fact "erin-cole")
      iona (v.fact "iona-bell")
      near-curb "kite-reply-near-curb"
      far-curb "kite-reply-far-curb"
      edge "kite-reply-edge"
      board "kite-reply-board"
      card "kite-reply-card")

(assert (and (= (mat.attribute "base") "coir")
             (= (mat.one "kept-at") home.id)))
(assert (and (= (get home.fields "access") "family")
             (= (home.one "street") road.id)))
(assert (= (road.attribute "access") "open"))
(assert (and (= (get mae.fields "pronouns") "she")
             (= (get erin.fields "pronouns") "she")
             (in mae.id (erin.targets "parent"))))
(assert (and (= (get iona.fields "pronouns") "she")
             (in iona.id (mae.targets "neighbor"))))

(setv entry-room road.id
      anchor-facts #("birchfield-23-kite-rise-doormat"
                     "birchfield-23-kite-rise"
                     "kite-rise"
                     "mae-cole"
                     "erin-cole"
                     "iona-bell"))

(defn card-place [w]
  (at-item w card))

(defn erin-place [w]
  (at-item w erin.id))

(defn card-words [w]
  (cond
    (in "fix-arrow" w.story)
      "The card says YES, with an arrow curved around the end of the road."
    (in "write-reply" w.story)
      "The card says YES. Its first arrow points across the road, not around the end."
    True
      "The card has room for a large reply, but the visitor has not written one yet."))

(defn chosen-way [w]
  (cond
    (in "choose-show" w.story)
      "You chose to show Erin the card from this side. That choice alone did not move the card."
    (in "choose-carry" w.story)
      "You chose to carry the card across to Erin. That choice alone did not move the card."
    True
      "Neither way of getting the reply to Erin has been chosen."))

(defn first-hearing [w]
  (if (in "catch-erin" w.story)
    "Erin first heard what she thought was no and started toward the road edge. She then answered your signal and stepped back."
    "Erin thinks she heard no. She is at the road edge, and Mae has not yet got the reply across."))

(defn mat-answer [w]
  "The ready gray coir mat is on the floor at 23 Kite Rise. It belongs there; it is not out on the street.")

(defn reply-answer [w]
  (cond
    (in "read-hand" w.story)
      "Erin read the card in her hands: yes, she may take the pavement around the end."
    (in "show-reply" w.story)
      "Erin read the large reply from across the road: yes, she may take the pavement around the end."
    True
      "Mae means yes: Erin may follow the pavement around the end. Erin has not yet read that reply."))

(setv story-type
  (connected-story
    "Erin and the Backward Arrow"
    road.id
    "A van clatters along Kite Rise just as Erin calls across the road. Mae calls back, but the sound takes her words. Erin says, ‘No? All right!’ and steps toward the edge. Mae reaches out too late to stop her with a word. Iona, beside Mae, has a small folding board and a blank card."
    "Get Mae's reply to Erin, then let Erin take the way she asked for."
    {"show-end" #("reply-on-board" "The reply card remains on Iona's board while Erin stands beside Mae.")
     "hand-end" #("reply-in-hand" "Erin keeps the reply card in her hand beside Mae.")}
    #((Beat "hear-mae" "hear-mae" mae.id
        "‘I said yes,’ Mae tells you, her warm voice almost lost under the last clatter. ‘Erin asked if she could follow the pavement around the end to meet me. I don't think she heard the yes at all.’ Mae looks across at her girl. ‘She may be about to take the direct way instead. Can you get her attention?’"
        "Mae told you the reply Erin missed."
        :pattern "ask ?thing what she called")

      (Beat "catch-erin" "catch-erin" erin.id
        "You lift an open hand and call Erin's name when the van has passed. She stops at the edge, looks up, and steps back to the far curb. ‘I thought Mum said no,’ she calls. Mae nods at your hand, then waits rather than adding another shout. Erin is looking toward you now, but she still doesn't know what Mae said."
        "Erin stopped and stepped back from the edge."
        :after #("hear-mae")
        :reveal #(#(erin.id far-curb))
        :pattern "signal ?thing to pause")

      (Beat "erin-wish" "erin-wish" erin.id
        "‘The pavement goes around the end,’ Erin calls, pointing along it. ‘There's a green sign there. I wanted to come that way and see it close up.’ She rubs one boot against the other. ‘I thought no meant I had to come straight across instead.’ Mae shakes her head, but Erin cannot tell from that what the answer was."
        "Erin explained the way she wanted to take."
        :after #("catch-erin")
        :pattern "ask ?thing about the long way")

      (Beat "find-ways" "find-ways" iona.id
        "Iona holds up her folding board. ‘A big reply might do what a small voice can't,’ she says softly. ‘You could show it from here, or carry it over so Erin can read it close up.’ She turns the board toward Mae. ‘Either way, make the arrow say which way. A yes on its own won't tell her where to go.’"
        "Iona suggested two ways to get a readable reply to Erin."
        :after #("erin-wish")
        :pattern "ask ?thing for an idea")

      (Beat "borrow-card" "borrow-card" mae.id
        "Mae takes Iona's blank card and a pencil from the little board. She gives you the card and keeps the pencil ready for you. ‘Make the yes large, please. Erin likes to know exactly what I mean, and so do I.’ Iona holds the board steady at Mae's side. Across the road, Erin waits with her boots together."
        "Mae handed the blank card to you."
        :after #("find-ways")
        :reveal #(#(card "pack"))
        :pattern "ask ?thing for the card")

      (Beat "write-reply" "write-reply" card
        "With Mae's pencil, you write YES in large dark letters. You add an arrow beneath it and hold the card up for Iona. ‘I can read the word,’ she says, and squints at the lower half. The pencil leaves a dark mark on your finger. Mae leans closer to see the arrow; Erin is still too far away to read it."
        "You wrote a large yes and an arrow on the card."
        :after #("borrow-card") :carry #(card)
        :pattern "write the reply on ?thing")

      (Beat "test-arrow" "test-arrow" iona.id
        "Iona follows the arrow with her finger. ‘That points straight across,’ she says. ‘I nearly said it was fine because the yes is so clear.’ Mae looks again. ‘I made the same mistake. Erin asked for the way around the end, not the short way.’ The word is useful, but the arrow could send Erin where she didn't mean to go."
        "Iona noticed that the first arrow pointed the wrong way."
        :after #("write-reply") :carry #(card)
        :pattern "test the arrow with ?thing")

      (Beat "fix-arrow" "fix-arrow" card
        "You cross out the straight arrow and draw a broad curve around the end of a line for the road. Mae traces the curve without touching the pencil marks. ‘Yes. That is the way she asked about.’ Iona holds the board behind the card for a moment; the dark word and the new arrow stand out against it."
        "You replaced the misleading arrow with a curved one."
        :after #("test-arrow") :carry #(card)
        :pattern "correct the arrow on ?thing")

      (Beat "choose-show" "choose-show" mae.id
        "You suggest showing the card from this side. Mae looks at the clear stretch between you and Erin, then nods. ‘Let's see whether she can read it before she starts.’ Iona turns her board toward the road, ready to hold it behind the card. You still have the card; choosing this way has not put it on the board."
        "You chose to show the reply from Mae's side."
        :after #("fix-arrow") :group "reply-way"
        :pattern "choose the distant reply with ?thing")

      (Beat "show-reply" "show-reply" erin.id
        "You hold the card against Iona's board, high enough for Erin to see. Erin shades her eyes. ‘Yes! And around the end?’ she calls. Mae gives a quick nod, and Erin draws a curve in the air with one finger. ‘That's the way I meant.’ You lower the card again, still holding it, while Erin looks along the pavement."
        "Erin read the reply from across the road."
        :after #("choose-show") :carry #(card)
        :pattern "show the reply to ?thing")

      (Beat "show-bend" "show-bend" erin.id
        "Erin follows the pavement around the end of Kite Rise. For a moment the green sign hides her; then she comes back into view on Mae's side, walking quickly. Mae waits at the near curb and smiles when Erin reaches her. ‘It was bigger close up,’ Erin says of the sign. She points back along the curve she has just followed."
        "Erin came around the end to the near curb."
        :after #("show-reply")
        :reveal #(#(erin.id near-curb))
        :pattern "watch the bend with ?thing")

      (Beat "compare-view" "compare-view" iona.id
        "Iona turns her board so Erin can see it from the near curb. Erin holds her hands apart. ‘The yes looked about this big from over there. I could see the arrow once I knew where to look.’ Iona smiles. ‘The board gave it a plain back.’ Erin asks whether the card can stay there for a little while."
        "Erin described what she could read from the far side."
        :after #("show-bend") :carry #(card)
        :pattern "compare the distant view with ?thing")

      (Beat "show-end" "finish-show" board
        "You set the card on Iona's board, with the yes and the curved arrow facing out. Erin steps back to see it once more. ‘That's the way I came,’ she says, following the line in the air. Mae stands beside her, and Iona steadies the board until the card rests flat. The dark pencil mark is still on your finger."
        "You left the reply card visible on the board."
        :after #("compare-view") :carry #(card)
        :reveal #(#(card board))
        :pattern "leave the reply on ?thing")

      (Beat "choose-carry" "choose-carry" mae.id
        "You suggest carrying the card across so Erin can read it close up. Mae agrees. ‘She can ask you if the arrow isn't clear,’ she says. Iona lowers the board, and Mae points out the flat crossing. You still have the card in your hand. Erin watches from the far curb, waiting to see what you will bring her."
        "You chose to carry the reply across."
        :after #("fix-arrow") :group "reply-way"
        :pattern "choose the close reply with ?thing")

      (Beat "deliver-reply" "deliver-reply" erin.id
        "You carry the card across the flat crossing and hand it to Erin. She takes it by two corners and holds it close, with the pencil marks toward her. ‘Is this for me?’ she asks. You tell her Mae wanted her to have the answer. From the other side, Mae watches Erin unfold her fingers from the edge of the card."
        "You handed the reply card to Erin."
        :after #("choose-carry") :carry #(card)
        :reveal #(#(card erin.id))
        :pattern "deliver the card to ?thing")

      (Beat "read-hand" "read-hand" erin.id
        "Erin reads the large yes, then follows the curved arrow with a fingertip. ‘Around the end! I thought she said no.’ Up close, she can also see the crossed-out straight arrow. You explain how Iona noticed it. Erin grins. ‘That one would have sent me across again. I like the bend better.’ She keeps the card in her hand."
        "Erin read the reply and noticed the corrected arrow."
        :after #("deliver-reply")
        :pattern "read the reply with ?thing")

      (Beat "hand-bend" "hand-bend" erin.id
        "You walk with Erin along the pavement and around the end of Kite Rise. She stops by the green sign long enough to point out a small mark near its edge, then comes on with you. Mae is waiting at the near curb with Iona. Erin arrives holding the card by its corners, careful not to rub the pencil line."
        "Erin came around the end with you, holding the card."
        :after #("read-hand")
        :reveal #(#(erin.id near-curb))
        :pattern "follow the bend with ?thing")

      (Beat "hand-end" "finish-hand" mae.id
        "Erin shows Mae the corrected arrow close up. ‘This one nearly told me the other way,’ she says, tapping the crossed-out line. Mae bends to see it and laughs. ‘I'm glad Iona looked twice.’ Erin folds her fingers around the card again. Iona closes her empty board, and the three of them stand together at the curb."
        "Erin kept the reply card after showing Mae the correction."
        :after #("hand-bend")
        :pattern "finish the close reply with ?thing")

      (Beat "mat-talk" "mat-talk" mae.id
        "Mae glances toward home. ‘Erin noticed her boots were damp. I told her we have the mat inside for wiping them when we go in.’ She smiles at the thought of the plain gray coir. ‘It stays on the floor. I don't need it brought out here; I just want her to know we have time to use it.’"
        "Mae recalled the mat waiting inside their home."
        :pattern "ask ?thing about the mat")

      (Beat "noise-talk" "noise-talk" iona.id
        "‘I have a soft voice,’ Iona says, ‘and I don't like guessing what someone heard.’ She taps the edge of her board. ‘A word can be clear at this end and lost at the other. I like it when the person who gets the message can answer back.’ She looks toward Erin, then lets the board rest against her leg."
        "Iona explained why she wanted a reply Erin could answer."
        :pattern "ask ?thing about the noise")

      (Beat "mistake-talk" "mistake-talk" erin.id
        "‘I heard something that sounded like no,’ Erin says of the first call. ‘I didn't hear the rest, so I thought I should take the short way.’ She draws a small straight line in the air, then lets her hand fall. ‘When you held up your hand, I knew to stop and ask.’ She doesn't pretend she heard Mae's words."
        "Erin described what she thought she heard at first."
        :after #("catch-erin")
        :pattern "ask ?thing about the first word"))
    :rooms [road.id home.id]
    :closed [home.id]
    :cast {mae.id near-curb erin.id edge iona.id near-curb}
    :props {mat.id home.id
            near-curb road.id far-curb road.id edge road.id
            board near-curb card mae.id}
    :local {near-curb (Entity "feature" "near curb" #("near side")
                        "The curb on Mae's side of Kite Rise.")
            far-curb (Entity "feature" "far curb" #("far side")
                       "The curb on Erin's side of Kite Rise.")
            edge (Entity "feature" "road edge" #("edge")
                   "The edge of the paved road beside the far curb.")
            board (Entity "feature" "reply board" #("board")
                    "Iona's small folding board has a plain face.")
            card (Entity "item" "reply card" #("card")
                   "A card with room for a large word and an arrow.")}
    :fixtures [mat.id near-curb far-curb edge board]
    :open-holders {near-curb "on" far-curb "on" edge "on" board "on"}
    :aliases {mae.id #("mae") erin.id #("erin") iona.id #("iona")
              mat.id #("doormat" "mat")}
    :answers {"where is the card" card-place
              "where is erin" erin-place
              "what is on the card" card-words
              "which way was chosen" chosen-way
              "what did erin hear" first-hearing
              "where is the mat" mat-answer
              "what reply did erin get" reply-answer}
    :village v))

(setv common
  #("ask mae what she called"
    "where is erin"
    "signal erin to pause"
    "where is erin"
    "ask erin about the long way"
    "ask iona for an idea"
    "where is the card"
    "ask mae for the card"
    "where is the card"
    "what is on the card"
    "write the reply on reply card"
    "what is on the card"
    "test the arrow with iona"
    "what is on the card"
    "correct the arrow on reply card"
    "what is on the card"))

(setv show-route
  #("which way was chosen"
    "choose the distant reply with mae"
    "which way was chosen"
    "show the reply to erin"
    "what reply did erin get"
    "where is erin"
    "watch the bend with erin"
    "where is erin"
    "compare the distant view with iona"
    "where is the card"
    "leave the reply on reply board"
    "where is the card"))

(setv hand-route
  #("which way was chosen"
    "choose the close reply with mae"
    "which way was chosen"
    "where is the card"
    "deliver the card to erin"
    "where is the card"
    "read the reply with erin"
    "what reply did erin get"
    "where is erin"
    "follow the bend with erin"
    "where is erin"
    "finish the close reply with mae"
    "where is the card"))

(setv walkthroughs
  {"show-end" (+ common show-route)
   "hand-end" (+ common hand-route)})

(setv optional-walkthroughs
  {"show-end"
    (+ common
       #("ask mae about the mat"
         "where is the mat"
         "ask iona about the noise"
         "ask erin about the first word"
         "what did erin hear")
       show-route)})
