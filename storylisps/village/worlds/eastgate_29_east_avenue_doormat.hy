"Two claims for a button at 29 East Avenue."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      mat (v.fact "eastgate-29-east-avenue-doormat")
      home (v.fact "eastgate-29-east-avenue")
      street (v.fact "east-avenue")
      jem (v.fact "jem-nash")
      bina (v.fact "bina-gray")
      ned (v.fact "ned-lloyd")
      button "button-claim-button"
      tray "button-claim-tray"
      board "button-claim-board"
      card "button-claim-card"
      envelope "button-claim-envelope")

(assert (= (mat.attribute "base") "coir"))
(assert (and (= (mat.one "owner") home.id)
             (= (mat.one "kept-at") home.id)
             (= (get home.fields "access") "family")))
(assert (= (street.attribute "access") "open"))
(assert (= #((get jem.fields "pronouns") (get bina.fields "pronouns")
             (get ned.fields "pronouns")) #("they" "she" "he")))
(assert (and (in bina.id (jem.targets "neighbor"))
             (in ned.id (jem.targets "neighbor"))
             (= (home.one "street") street.id)))

(setv entry-room street.id
      anchor-facts #("eastgate-29-east-avenue-doormat"
                     "eastgate-29-east-avenue"
                     "east-avenue"
                     "jem-nash"
                     "bina-gray"
                     "ned-lloyd"))

(defn button-place [w]
  (at-item w button))

(defn bina-memory [w]
  (cond
    (in "turn-button" w.story)
      "Bina remembered a smooth back. The button has a notch, so she no longer trusts that part of her memory."
    (in "bina-claim" w.story)
      "Bina remembers blue thread and thinks her button had a smooth back. She has not seen this button's back yet."
    True
      "Bina says the little brass edge may be her lost button. She has not described it yet."))

(defn ned-memory [w]
  (if (in "ned-claim" w.story)
    "Ned lost a brass button with blue thread too. He cannot say whether this one is his."
    "Ned has not yet explained why he is interested in the button."))

(defn reach-memory [w]
  (cond
    (in "fetch-button" w.story)
      "The visitor could not reach the button from the pavement. Jem went to the mat and brought it back."
    (in "reach-attempt" w.story)
      "The visitor tried from the pavement, but the button was too far away. It has not been brought back yet."
    True
      "The button is at Jem's mat, beyond the visitor's reach from the pavement."))

(defn plan-state [w]
  (cond
    (in "board-place" w.story)
      "The button is on the public board beside the card. The card does not name an owner."
    (in "write-card" w.story)
      "The card is on the board. The button has not yet been moved beside it."
    (in "choose-board" w.story)
      "Jem has agreed to the public card. The button has not yet been moved to the board."
    (in "seal-button" w.story)
      "Bina holds the folded envelope with the button inside. She is keeping it for now, not claiming it."
    (in "fold-envelope" w.story)
      "The envelope is on the tray. The button has not yet been put inside it."
    (in "choose-envelope" w.story)
      "Bina has agreed to keep the button in an envelope for now. It has not been moved yet."
    (in "discuss-ways" w.story)
      "A public card and Bina's folded envelope are both possible. No one has chosen either yet."
    True
      "No plan has been chosen for the button."))

(defn visible-state [w]
  (cond
    (in "seal-button" w.story)
      "The button is inside the envelope Bina holds; it is not visible. Bina can open the envelope when the time comes."
    (in "board-place" w.story)
      "The button and the card can be seen on the public board."
    (in "fetch-button" w.story)
      "The button can be seen on the tray. Its notch was on the back when it was turned over."
    True
      "A little brass edge can be seen at the blue mat from the pavement. The rest is too far away to make out."))

(setv story-type
  (connected-story
    "The Brass Edge at Jem's Mat"
    street.id
    "A little brass edge gleams at the blue mat outside 29 East Avenue. ‘My button!’ Bina says. Jem starts toward her with a smile, then stops: the button is still some way down their front path. Ned, beside the curb, says he lost a button too. A tray and a small public board stand nearby. The three of them look at you."
    "Find out what can be known about the button, then help Jem, Bina and Ned decide where it should wait."
    {"board-end" #("button-on-board"
                    "The button waits beside a card on the public board. No owner has been named.")
     "envelope-end" #("button-in-envelope"
                       "Bina keeps the folded envelope for now. The button inside has not been given an owner.")}
    #(
      (Beat "reach-attempt" "reach-toward-button" jem.id
        "You stretch from the pavement, but your fingers stop well short of the mat. The brass edge stays where it is. Jem had already said, ‘There you are, Bina,’ as if finding the button settled who lost it. Ned gives a small cough. Jem looks from him to the path. ‘I went too fast,’ they say. ‘Let's find out a little more.’"
        "The reach failed, and Jem noticed they had been too quick to assume who lost the button."
        :pattern "try to reach the button with ?thing")

      (Beat "bina-claim" "hear-bina-claim" bina.id
        "Bina crouches at the curb, her gray curls falling forward. ‘I lost a brass button with blue thread,’ she says. ‘I think the back was smooth.’ She holds up a finger when Jem starts to speak. ‘I said I think. I'd like it back if it's mine, but I can't see the back from here.’ The edge at the mat catches the light again."
        "Bina described the button she remembers."
        :after #("reach-attempt") :pattern "hear the first claim from ?thing")

      (Beat "ned-claim" "hear-ned-claim" ned.id
        "Ned adjusts his wire glasses. ‘Mine had blue thread as well,’ he says, so quietly that Bina leans closer. He pats his coat. ‘I found a space where a button ought to be, and I've been looking since. I don't know where it came off.’ Bina glances down the path. ‘Then blue thread won't settle it,’ she says. Ned nods."
        "Ned described a second plausible claim."
        :after #("bina-claim") :pattern "hear the other claim from ?thing")

      (Beat "fetch-button" "fetch-from-mat" jem.id
        "Jem walks down their front path and bends by the blue coir mat. They lift the button from its edge, then return to the pavement and set it on the tray. It makes a small, bright tap. The mat stays where it was. ‘There,’ Jem says. ‘We can all see it now, without anyone having to guess from the curb.’"
        "Jem brought the button from the mat to the tray."
        :after #("ned-claim")
        :reveal #(#(button tray))
        :pattern "ask ?thing to fetch the button")

      (Beat "turn-button" "turn-brass-button" tray
        "You turn the button over on the tray. Two holes hold a little blue thread, and a small notch cuts across the back. Bina bends close. ‘I was sure mine was smooth,’ she says, then shakes her head. ‘No, I only thought so. I can't call this mine on that.’ Ned sees the notch too, but he cannot remember the back of his button."
        "The notch changed how sure Bina was but did not identify an owner."
        :after #("fetch-button") :pattern "turn the button on ?thing")

      (Beat "discuss-ways" "weigh-button-plans" jem.id
        "Jem rests a hand beside the tray. ‘We could put it on the public board with a card that says where it was found,’ they say. Bina offers another way: she can keep it in a folded envelope while they ask around. Ned likes the card because people can see the button. Bina likes the envelope because it won't roll away. Neither plan gives it an owner."
        "Jem and Bina offered two different places for the button."
        :after #("turn-button") :pattern "weigh the two plans with ?thing")

      (Beat "choose-board" "choose-public-card" jem.id
        "‘Let's use the public card,’ you say. Ned smiles at the board; he wants anyone who has lost a button to have a chance to see it. Jem agrees to write where it was found, without putting Bina's or Ned's name on it. The button remains on the tray. Bina asks for a clear space on the board so the little brass thing won't be missed."
        "The public card was chosen; the button is still on the tray."
        :after #("discuss-ways") :group "button-plan"
        :pattern "choose the public card with ?thing")

      (Beat "write-card" "write-found-card" jem.id
        "You hold a card against the board while Jem writes: ‘Brass button found at 29 East Avenue. Ask Jem.’ Their writing is broad and dark enough to read from the pavement. They fasten the card to the board, leaving room beside it for the button. ‘No names,’ Ned says, pleased. The button is still on the tray, with its blue thread showing."
        "A card without an owner's name was placed on the board."
        :after #("choose-board") :reveal #(#(card board))
        :pattern "write the found card with ?thing")

      (Beat "board-place" "set-button-on-board" jem.id
        "You lift the button from the tray and set it on the board beside the card. Jem shows you the shallow edge that keeps it from rolling straight off. Ned steps back until he can read the writing and see the blue thread together. Bina points out that the notch is underneath now. Jem says anyone who asks can turn it over and look."
        "The button moved from the tray to the public board."
        :after #("write-card") :reveal #(#(button board))
        :pattern "set the button beside the card with ?thing")

      (Beat "board-end" "finish-public-display" ned.id
        "Ned reads the card once more, slowly. ‘That's a good place to begin,’ he says. He doesn't reach for the button. Bina gives him a quick smile and points to the words about asking Jem. A breeze moves the edge of the card, but it stays fastened. Jem stands beside the board while the brass button catches the soft light."
        "The button and its card remain visible on the board."
        :after #("board-place") :pattern "leave the public display with ?thing")

      (Beat "choose-envelope" "choose-folded-envelope" bina.id
        "‘Let's use the envelope,’ you say. Bina offers to keep it while they ask around, and Ned agrees, though he would have liked people to see the button. ‘I'll keep the question with it,’ Bina says. She does not ask anyone to call it hers. The button remains on the tray while she finds a piece of paper to fold."
        "Bina agreed to keep the button; it is still on the tray."
        :after #("discuss-ways") :group "button-plan"
        :pattern "choose the folded envelope with ?thing")

      (Beat "fold-envelope" "fold-button-envelope" bina.id
        "Bina folds a piece of paper over her finger, presses the edges, and makes a little envelope. You hold one corner while she tucks the other in. She sets it open on the tray beside the button. ‘It'll fit,’ she says. Ned asks her to leave room for a note as well. She writes ‘found at 29 East Avenue’ on the outside."
        "Bina made an envelope and placed it on the tray."
        :after #("choose-envelope") :reveal #(#(envelope tray))
        :pattern "fold the button envelope with ?thing")

      (Beat "seal-button" "seal-button-away" bina.id
        "You slide the button into the envelope. Bina folds the flap down and takes the envelope in her hand. The blue thread disappears inside; the tray is empty. ‘I'll keep it, not claim it,’ she tells Ned. He asks whether he can see the back again if he remembers something. ‘Of course,’ she says, touching the folded edge with her thumb."
        "The button went into the envelope, which Bina now holds."
        :after #("fold-envelope")
        :reveal #(#(button envelope) #(envelope bina.id))
        :pattern "seal the button with ?thing")

      (Beat "envelope-end" "finish-envelope-plan" bina.id
        "Bina slips the folded envelope into her hand and looks at Ned. ‘If I hear whose it is, I'll tell you and Jem,’ she says. Ned smiles, a little shy, and says he'll look at his coat again. Jem turns the empty tray so it won't catch the breeze. Bina keeps the envelope closed; nobody has to pretend the notch settled the question."
        "Bina keeps the envelope while the owner remains unknown."
        :after #("seal-button") :pattern "leave the folded envelope with ?thing")

      (Beat "mat-detail" "hear-about-mat" jem.id
        "‘It's a plain blue mat,’ Jem says, looking toward their front path. ‘The gray edge is easy to see against it. I wipe my boots there before I go in.’ They smile at the small stretch of pavement where you tried to reach. ‘From here that bit of brass looked much bigger than it is. The light was doing half the work.’"
        "Jem described their mat and the distant glint."
        :after #("reach-attempt") :pattern "ask ?thing about the blue mat")

      (Beat "bina-thread" "hear-bina-thread" bina.id
        "Bina holds up the cuff of her light coat. ‘I had blue thread in a button like that,’ she says. ‘I remember the color because I noticed it against the brass. That doesn't mean I can tell two bits of blue thread apart.’ Her voice is quiet, but she looks straight at you. ‘I do want my button back. I don't want someone else's by mistake.’"
        "Bina explained why the blue thread matters to her."
        :after #("bina-claim") :pattern "ask ?thing about the blue thread")

      (Beat "ned-coat" "hear-ned-coat" ned.id
        "Ned touches the empty place on his coat. ‘There was a loose button here,’ he says. ‘I meant to deal with it, and then I found it gone.’ He lifts his shoulders a little. ‘I can still wear the coat. I'd like the old button, if this is it, but a matching color isn't the same as a name.’ He lets the coat fall straight again."
        "Ned explained the missing button on his coat."
        :after #("ned-claim") :pattern "ask ?thing about his coat")

      (Beat "jem-assumption" "hear-jem-assumption" jem.id
        "Jem's quick smile returns, though they shake their head at themselves. ‘Bina said “my button” and I nearly passed it straight to her. I hadn't even heard Ned yet.’ They rub a thumb over their palm. ‘The brass edge was all we could see from here. I filled in the rest because her answer sounded so certain.’ Bina says she understands."
        "Jem recalled accepting Bina's first claim too quickly."
        :after #("ned-claim") :pattern "ask ?thing about the first answer")

      (Beat "bina-back" "hear-bina-back" bina.id
        "‘A smooth back was what came into my head,’ Bina says. ‘When I saw the notch, I knew I couldn't be sure I'd ever looked at my button from that side.’ She rubs her fingertip against the other hand. ‘It may still be mine. It may be Ned's. It may be neither. I wish I could give you a better answer.’"
        "Bina separated her memory from what she actually knew."
        :after #("turn-button") :pattern "ask ?thing about the back")

      (Beat "ned-holes" "hear-ned-holes" ned.id
        "Ned holds up two fingers. ‘Two holes sounds right for my button,’ he says. ‘But I have buttons with two holes on other things too. I can't tell you about that notch.’ He gives Bina a sideways look. ‘You were strong enough to say you weren't sure. I should say it as well.’ She answers, ‘It's easier when there are two of us.’"
        "Ned could not use the holes or notch to prove ownership."
        :after #("turn-button") :pattern "ask ?thing about the holes")

      (Beat "jem-path" "hear-jem-path" jem.id
        "Jem points from the curb toward the front path. ‘You could see the edge, but you couldn't reach it from where you stood. I could go down my path and bring it back.’ They hold their hands a little apart to show how small the button is. ‘I'm glad we had the tray ready. A thing that size could disappear again on the pavement.’"
        "Jem recalled the distance and the use of the tray."
        :after #("fetch-button") :pattern "ask ?thing about the long reach")
      )
    :rooms [street.id home.id]
    :closed [home.id]
    :cast {jem.id street.id bina.id street.id ned.id street.id}
    :props {mat.id home.id button mat.id tray street.id board street.id
            card None envelope None}
    :local {button (Entity "feature" "the brass button" #("button")
                     "A small brass button with blue thread through two holes and a notch on the back.")
            tray (Entity "feature" "the small tray" #("tray")
                   "A shallow tray with room for a small thing.")
            board (Entity "feature" "the public board" #("board")
                    "A small public board with a shallow edge and room for a card.")
            card (Entity "feature" "the found card" #("card")
                   "A card saying that a brass button was found at 29 East Avenue and to ask Jem.")
            envelope (Entity "feature" "the folded envelope" #("envelope")
                       "A small folded paper envelope marked with the place where the button was found.")}
    :fixtures [mat.id button tray board card envelope]
    :open-holders {mat.id "on" tray "on" board "on" envelope "in"}
    :aliases {jem.id #("jem") bina.id #("bina") ned.id #("ned")
              mat.id #("mat" "doormat")}
    :details {mat.id "A plain blue coir mat with a gray trim and a round edge. It belongs at 29 East Avenue."}
    :answers {"where is the button" button-place
              "what does bina remember" bina-memory
              "what does ned remember" ned-memory
              "what happened at the path" reach-memory
              "what is the plan" plan-state
              "what can be seen" visible-state}
    :village v))

(setv common
  #("try to reach the button with jem"
    "where is the button"
    "hear the first claim from bina"
    "hear the other claim from ned"
    "where is the button"
    "ask jem to fetch the button"
    "where is the button"
    "turn the button on tray"
    "weigh the two plans with jem"))

(setv board-route
  #("choose the public card with jem"
    "where is the button"
    "write the found card with jem"
    "where is the button"
    "set the button beside the card with jem"
    "where is the button"
    "leave the public display with ned"))

(setv envelope-route
  #("choose the folded envelope with bina"
    "where is the button"
    "fold the button envelope with bina"
    "where is the button"
    "seal the button with bina"
    "where is the button"
    "leave the folded envelope with bina"))

(setv walkthroughs
  {"board-end" (+ common board-route)
   "envelope-end" (+ common envelope-route)})

(setv optional-walkthroughs
  {"board-end"
    (+ #("try to reach the button with jem"
         "where is the button"
         "ask jem about the blue mat"
         "hear the first claim from bina"
         "ask bina about the blue thread"
         "hear the other claim from ned"
         "ask ned about his coat"
         "ask jem about the first answer"
         "where is the button"
         "ask jem to fetch the button"
         "where is the button"
         "ask jem about the long reach"
         "turn the button on tray"
         "ask bina about the back"
         "ask ned about the holes"
         "weigh the two plans with jem")
       board-route)
   "envelope-end"
    (+ #("try to reach the button with jem"
         "where is the button"
         "hear the first claim from bina"
         "hear the other claim from ned"
         "where is the button"
         "ask jem to fetch the button"
         "where is the button"
         "turn the button on tray"
         "weigh the two plans with jem"
         "ask jem about the blue mat"
         "ask bina about the blue thread"
         "ask ned about his coat"
         "ask jem about the first answer"
         "ask bina about the back"
         "ask ned about the holes"
         "ask jem about the long reach")
       envelope-route)})
