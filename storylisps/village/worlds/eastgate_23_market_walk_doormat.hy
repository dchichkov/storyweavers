"A return for the wrong boots."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      mat (v.fact "eastgate-23-market-walk-doormat")
      home (v.fact "eastgate-23-market-walk")
      street (v.fact "market-walk")
      enzo (v.fact "enzo-lane")
      ciro (v.fact "ciro-lane")
      reem (v.fact "reem-moss")
      shed (v.fact "market-repair-shed")
      card "boot-return-card"
      stand "boot-return-stand"
      rest "boot-return-rest"
      square "boot-return-square"
      arrow "boot-return-arrow")

(assert (and (= (mat.attribute "base") "coir")
             (= (mat.one "owner") home.id)
             (not (mat.allowed? "shift" enzo.id))))
(assert (and (= (get home.fields "access") "family")
             (= (home.one "street") street.id)))
(assert (= (street.attribute "access") "open"))
(assert (and (= (get enzo.fields "pronouns") "he")
             (= (get ciro.fields "pronouns") "he")
             (= (get reem.fields "pronouns") "she")
             (in enzo.id (ciro.targets "parent"))))
(assert (and (= (get shed.fields "access") "staff")
             (in enzo.id (shed.targets "workers"))))

(setv entry-room street.id
      anchor-facts #("eastgate-23-market-walk-doormat"
                     "eastgate-23-market-walk"
                     "market-walk"
                     "enzo-lane"
                     "ciro-lane"
                     "reem-moss"
                     "market-repair-shed"))

(defn card-place [w]
  (at-item w card))

(defn card-face [w]
  (cond
    (in "open-fold" w.story)
    "The fold is open on the stand. The two sides still carry Reem's words."
    (in "fold-card" w.story)
    "The card is folded on the rest, with a plain border outside."
    (in "draw-arrow" w.story)
    "The card lies on the chalk square with COME BACK showing."
    (in "turn-card" w.story)
    "The card is on the stand with YOUR BOOTS CAN TALK showing."
    (in "lend-card" w.story)
    "The card is on the stand with COME BACK showing."
    True
    "Enzo has the card. He saw COME BACK on it earlier."))

(defn return-plan [w]
  (cond
    (in "arrow-end" w.story)
    "The arrow gave the return away early. The card is on the chalk square."
    (in "see-arrow" w.story)
    "Reem has seen the arrow and card before Ciro could call her over."
    (in "draw-arrow" w.story)
    "The arrow points to the card on the square; Reem has not turned yet."
    (in "choose-arrow" w.story)
    "Ciro chose a chalk arrow, but the card has not moved for it yet."
    (in "fold-end" w.story)
    "Reem opened the return with the visitor; the card is open on the stand."
    (in "open-fold" w.story)
    "The visitor opened the card on the stand, and Reem saw both sides."
    (in "see-fold" w.story)
    "Reem has seen the folded card but not its words again yet."
    (in "fold-card" w.story)
    "The card is folded on the rest, ready for Reem to turn around."
    (in "choose-fold" w.story)
    "Ciro chose a folded return, but the card has not been folded yet."
    (in "compare-returns" w.story)
    "Ciro has two ideas: a fold to open, or an arrow to follow."
    (in "invite-ciro" w.story)
    "Ciro wants to make a return for Reem, but has not settled on one."
    True
    "Ciro has not yet planned a return."))

(defn reem-saw [w]
  (cond
    (in "open-fold" w.story)
    "Reem saw the folded card, then its words when the visitor opened it."
    (in "see-fold" w.story)
    "Reem saw a plain border on the folded card. She has not seen it opened again."
    (in "see-arrow" w.story)
    "Reem saw the arrow and its card before Ciro called her over."
    (in "draw-arrow" w.story)
    "Reem turned away for the setup. She has not yet turned back to see the arrow."
    (in "compare-returns" w.story)
    "Reem knows Ciro is making a return, but turned away before the setup."
    (in "explain-card" w.story)
    "Reem saw Enzo take the card for an important message. She knows what she wrote."
    True
    "Reem saw Enzo hurry over with the card. She has not explained it yet."))

(defn enzo-story [w]
  (if (in "hear-enzo" w.story)
    "Enzo says he saw COME BACK, thought Reem needed him, and hurried from the shed. He now knows it was not an urgent message."
    "Enzo has hurried from the shed with a card. He has not yet told you what he thought it meant."))

(defn arrow-place [w]
  (if (in "draw-arrow" w.story)
    (at-item w arrow)
    "There is no chalk arrow yet."))

(setv story-type
  (connected-story
    "The Boots That Called Enzo Back"
    street.id
    "Enzo comes quickly along Market Walk from the repair shed, holding a small card. ‘Reem, what is it? I'm here!’ Reem opens her mouth, then looks at Ciro, who has just arrived beside her. Enzo reads the card again. Ciro begins to smile, and Enzo stops short. The card was not meant to bring him running."
    "Find out what happened, then help Ciro make a return for Reem."
    {"fold-end" #("folded-return" "The opened card rests on the stand, and Reem keeps turning it over to read both sides.")
     "arrow-end" #("arrow-return" "The card stays on the chalk square, with the arrow pointing straight to it.")}
    #((Beat
        "hear-enzo" "hear-enzo" enzo.id
        "Enzo holds the card out, then pulls it back to read it once more. ‘COME BACK. That's all I saw from the shed. I thought Reem needed me at once.’ His bright voice goes a little quiet. Reem shakes her head, and Ciro looks from the card to her face. Enzo gives a short laugh. ‘I've been had, haven't I?’"
        "Enzo explained why he hurried back."
        :pattern "ask ?thing why he came back")
      (Beat
        "lend-card" "lend-card" enzo.id
        "‘Here, you can see it properly,’ Enzo says. He lays the card on a little paper stand at the edge of the walk, with COME BACK facing up. His finger rests by two much smaller letters under the message. ‘I didn't stop to read those.’ Ciro leans closer without touching it. Reem presses her lips together, trying not to laugh."
        "Enzo set the card on the stand."
        :after #("hear-enzo")
        :reveal #(#(card stand))
        :pattern "ask ?thing to show the card")
      (Beat
        "turn-card" "turn-card" card
        "You turn the card over on the stand. On the other side, in Reem's big writing, are the words YOUR BOOTS CAN TALK. Beneath them is a small picture of two boots facing each other. Ciro laughs aloud. ‘The letters on the first side are my initials. That's me.’ Enzo looks at his boots. ‘And here I was, ready to help.’"
        "The other side showed the boot joke."
        :after #("lend-card")
        :pattern "turn ?thing to the other side")
      (Beat
        "explain-card" "explain-card" reem.id
        "Reem says, ‘I meant Ciro to find it when he came home. I was going to ask what his boots said to the mat after a long walk.’ She had put the card on the stand outside. Enzo saw the large words first and came over before she could call to him. ‘I'm sorry I made you hurry, Enzo. It wasn't urgent.’"
        "Reem explained whom she meant to surprise."
        :after #("turn-card")
        :pattern "ask ?thing about the boot message")
      (Beat
        "invite-ciro" "invite-ciro" ciro.id
        "Ciro gives the card a careful look. ‘Reem knows the words already. We could still give them back to her in a different way.’ He wants her to notice the joke, not to think she must run anywhere. Enzo offers a bright ‘I can shout COME BACK!’ Ciro grins. ‘That's just what we're trying not to do, Dad.’"
        "Ciro offered to plan a return for Reem."
        :after #("explain-card")
        :pattern "invite ?thing to make a return")
      (Beat
        "compare-returns" "compare-returns" ciro.id
        "Ciro points to a low paper rest beside the stand. ‘Fold it so she has to open it,’ he says. Then he points to a chalk square on the paving. ‘Or draw an arrow to it. She can follow the arrow instead.’ Reem agrees to turn away while you set up whichever he chooses. ‘I won't promise not to guess,’ she says softly."
        "Ciro offered a fold or a chalk arrow."
        :after #("invite-ciro")
        :pattern "compare the return ideas with ?thing")
      (Beat
        "choose-fold" "choose-fold" ciro.id
        "‘The fold,’ Ciro says. ‘Let her have a little puzzle before she sees her own words.’ He shows you where to make the crease, using his finger in the air, and points to the paper rest. Reem faces the other way. The card is still on the stand, exactly where you left it; choosing the fold has not moved it."
        "Ciro chose the folded return."
        :after #("compare-returns") :group "return-choice"
        :pattern "choose the folded return with ?thing")
      (Beat
        "fold-card" "fold-card" card
        "You fold the card along Ciro's suggested line, leaving its plain border outside, and set it on the low rest. It makes a crisp little sound. Enzo peers at the fold from the side. ‘That looks like a very small letter.’ Ciro nods. The writing is inside for the moment, and the stand beside it is empty."
        "The visitor folded the card and placed it on the rest."
        :after #("choose-fold")
        :reveal #(#(card rest))
        :pattern "fold ?thing onto the rest")
      (Beat
        "see-fold" "see-fold" reem.id
        "Reem turns when you call her. She studies the plain fold and says, ‘You've sent me a letter with no name on it. Is it from the boots?’ Ciro's quick smile gives her a clue, but not the whole arrangement. Enzo points at his own boots and makes them face each other. Reem laughs. ‘All right. Open the letter for me.’"
        "Reem saw the fold and guessed at its sender."
        :after #("fold-card")
        :pattern "show the fold to ?thing")
      (Beat
        "open-fold" "open-fold" card
        "You open the card and set it back on the stand, first showing COME BACK, then turning it so Reem can read YOUR BOOTS CAN TALK. ‘My own words!’ she says. Ciro gives a bow toward her boots. ‘They came back to you.’ Enzo laughs this time without looking toward the shed. The crease stays in the paper, but both sets of words can still be read."
        "The visitor opened the card for Reem on the stand."
        :after #("see-fold")
        :reveal #(#(card stand))
        :pattern "unfold ?thing on the stand")
      (Beat
        "fold-end" "fold-end" ciro.id
        "Ciro presses the card's crease gently, leaving the open card on the stand. ‘I thought the plain outside might make her look twice,’ he says. Reem says she nearly called the little letter a request to pay. Enzo offers to carry a message from one boot to the other, and Ciro asks him to wait until the boots have something worth saying."
        "The open card remained on the stand after the folded return."
        :after #("open-fold")
        :pattern "finish the folded return with ?thing")
      (Beat
        "choose-arrow" "choose-arrow" ciro.id
        "‘The arrow,’ Ciro says. ‘It can point to her own words, and she can find them herself.’ He indicates the chalk square and asks you to put the card there when you draw. Reem faces away, and Enzo tries to stand where he will not give the game away. The card remains on the stand until you move it."
        "Ciro chose the arrow return."
        :after #("compare-returns") :group "return-choice"
        :pattern "choose the arrow return with ?thing")
      (Beat
        "draw-arrow" "draw-arrow" card
        "You carry the card from the stand to the chalk square, leave COME BACK facing up, and draw a long white arrow beside it. The chalk makes a rasp on the paving. Its point stops just short of the card. Ciro crouches to see the line from Reem's height. ‘That's very clear,’ he says, perhaps with a little too much hope. The stand is empty."
        "The visitor moved the card to the square and drew an arrow."
        :after #("choose-arrow")
        :reveal #(#(card square) #(arrow street.id))
        :pattern "draw beside ?thing in chalk")
      (Beat
        "see-arrow" "see-arrow" reem.id
        "Before Ciro calls her, Reem turns at the sound of the chalk. She spots the white arrow at once and follows it with her eyes to the card. ‘That's my COME BACK,’ she says with a smile. Ciro's face falls. ‘You saw it too soon.’ Reem nods. ‘I did. But now I know where to come, and I don't have to hurry.’"
        "Reem saw the arrow and card before Ciro called her."
        :after #("draw-arrow")
        :pattern "invite ?thing to follow the arrow")
      (Beat
        "arrow-advantage" "arrow-advantage" ciro.id
        "Ciro looks from the arrow to Enzo. ‘It gave the game away,’ he admits. Enzo points out that Reem could see where the message was without guessing that anyone needed help. Ciro considers that, then asks Reem to follow the line at her own pace. She takes two slow steps beside it and gives him a small, careful bow."
        "Ciro found a benefit in the easy arrow."
        :after #("see-arrow")
        :pattern "consider the early answer with ?thing")
      (Beat
        "arrow-end" "arrow-end" reem.id
        "Reem stops beside the square and reads the card without picking it up. ‘Next time I'll put the name where it can be seen,’ she says. Ciro points at the long white arrow. ‘And I'll make mine a bit less easy.’ Enzo laughs. ‘Not too much less. I liked knowing where I was going.’ The card stays by the arrow."
        "The card remained on the square beside the arrow."
        :after #("arrow-advantage")
        :pattern "finish the arrow return with ?thing")
      (Beat
        "shed-story" "shed-story" enzo.id
        "Enzo tells you he had been at the repair shed when he saw the card. ‘I could make out the big words, not the little name. I thought Reem was calling me back, so I came along the walk.’ He rubs the back of his neck. ‘I'm an engineer. You'd think I'd have checked which way up the message went.’"
        "Enzo described what he saw from the shed."
        :after #("hear-enzo")
        :pattern "ask ?thing what he saw from the shed")
      (Beat
        "mat-story" "mat-story" reem.id
        "‘The mat at number twenty three is plain tan coir,’ Reem says. ‘I thought that made it a good listener. All those boots wiping their feet, and not a word from the mat.’ She gives Ciro a sideways look. ‘I wanted him to tell me what it might say.’ The mat itself is at the house, not out on the walk."
        "Reem explained why the plain mat gave her an idea."
        :after #("explain-card")
        :pattern "ask ?thing about the quiet mat")
      (Beat
        "boot-voices" "boot-voices" ciro.id
        "Ciro looks down at his boots. ‘The left one would say, “You're standing on my foot.” The right one would say, “It's my foot too.”’ Enzo tries to answer in a deep voice, but loses it halfway through and laughs. Ciro's own voice is quieter. ‘I would have liked the card. I just didn't expect Dad to find it first.’"
        "Ciro imagined what his boots might say."
        :after #("invite-ciro")
        :pattern "ask ?thing for the boot voices")
      (Beat
        "small-name" "small-name" enzo.id
        "‘Those little letters were there all along,’ Enzo says. ‘I saw them when I looked closely, but not when I first read the card.’ He holds his thumb and finger a short way apart to show their size. ‘I filled in the rest myself.’ He smiles at Reem. ‘You didn't say there was trouble. I just thought there was.’"
        "Enzo separated the written message from his guess."
        :after #("turn-card")
        :pattern "ask ?thing about the small name")
      (Beat
        "first-idea" "first-idea" reem.id
        "Reem says she had imagined Ciro coming along the walk, reading the card, and looking toward the house for a pair of talking boots. ‘I was going to be there to ask him what they said.’ She laughs at her own plan. ‘Instead, Enzo came so quickly that I didn't get a word out until he was beside me.’"
        "Reem described the surprise she had intended."
        :after #("explain-card")
        :pattern "ask ?thing about her first idea"))
    :rooms [street.id home.id shed.id]
    :closed [home.id shed.id]
    :cast {enzo.id street.id ciro.id street.id reem.id street.id}
    :props {mat.id home.id
            card enzo.id
            stand street.id
            rest street.id
            square street.id
            arrow None}
    :local {card (Entity "feature" "return card" #("card")
                   "A small card with writing on both sides and a plain border.")
            stand (Entity "feature" "paper stand" #("stand")
                    "A little stand beside the public walk, with room for a card.")
            rest (Entity "feature" "paper rest" #("rest")
                   "A low, flat rest beside the paper stand.")
            square (Entity "feature" "chalk square" #("square")
                     "A small square marked in chalk on the paving.")
            arrow (Entity "feature" "chalk arrow" #("arrow")
                    "A white chalk arrow on the paving.")}
    :fixtures [mat.id card stand rest square arrow]
    :open-holders {stand "on" rest "on" square "on"}
    :aliases {enzo.id #("enzo")
              ciro.id #("ciro")
              reem.id #("reem")
              mat.id #("doormat" "mat")}
    :answers {"where is the card" card-place
              "what is showing on the card" card-face
              "what is the return" return-plan
              "what has reem seen" reem-saw
              "what happened to enzo" enzo-story
              "where is the arrow" arrow-place
              "where is the mat" (fn [w] (at-item w mat.id))}
    :village v))

(setv common
  #("ask enzo why he came back"
    "where is the card"
    "ask enzo to show the card"
    "where is the card"
    "turn card to the other side"
    "where is the card"
    "ask reem about the boot message"
    "invite ciro to make a return"
    "compare the return ideas with ciro"))

(setv fold-route
  #("where is the card"
    "choose the folded return with ciro"
    "where is the card"
    "fold card onto the rest"
    "where is the card"
    "show the fold to reem"
    "where is the card"
    "unfold card on the stand"
    "where is the card"
    "finish the folded return with ciro"))

(setv arrow-route
  #("where is the card"
    "choose the arrow return with ciro"
    "where is the card"
    "draw beside card in chalk"
    "where is the card"
    "invite reem to follow the arrow"
    "consider the early answer with ciro"
    "finish the arrow return with reem"))

(setv walkthroughs
  {"fold-end" (+ common fold-route)
   "arrow-end" (+ common arrow-route)})

(setv optional-walkthroughs
  {"fold-end"
   (+ common
      #("ask enzo what he saw from the shed"
        "ask reem about the quiet mat"
        "ask ciro for the boot voices"
        "ask enzo about the small name"
        "ask reem about her first idea")
      fold-route)
   "arrow-end"
   (+ common
      #("ask reem about her first idea"
        "ask enzo about the small name"
        "ask ciro for the boot voices"
        "ask reem about the quiet mat"
        "ask enzo what he saw from the shed")
      arrow-route)})
