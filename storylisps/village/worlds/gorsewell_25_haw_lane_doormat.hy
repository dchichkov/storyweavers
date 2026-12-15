"Two endings for a slip from the mat."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      mat (v.fact "gorsewell-25-haw-lane-doormat")
      home (v.fact "gorsewell-25-haw-lane")
      street (v.fact "haw-lane")
      osman (v.fact "osman-yildiz")
      sena (v.fact "sena-yildiz")
      slip "mat-story-slip"
      tray "mat-story-tray"
      board "mat-story-board"
      blue "mat-story-blue-card"
      yellow "mat-story-yellow-card")

(assert (= (mat.attribute "base") "coir"))
(assert (= (mat.one "owner") home.id))
(assert (and (= (get home.fields "access") "family")
             (= (get mat.fields "portable") False)))
(assert (and (= (get osman.fields "pronouns") "he")
             (= (get sena.fields "pronouns") "she")))
(assert (and (= (street.attribute "access") "open")
             (in street.id (home.targets "street"))))

(setv entry-room street.id
      anchor-facts #("gorsewell-25-haw-lane-doormat"
                     "gorsewell-25-haw-lane"
                     "haw-lane"
                     "osman-yildiz"
                     "sena-yildiz"))

(defn slip-place [w]
  (at-item w slip))

(defn slip-words [w]
  (if (in "read-slip" w.story)
    "The slip said 'wait for me'. You read it before Sena caught it."
    "You haven't read the small writing on the slip yet."))

(defn first-guess [w]
  (cond
    (in "admit-mistake" w.story)
      "Osman first read 'wait here'. After you read the slip, he admitted that he'd missed the small word 'me'."
    (in "guess" w.story)
      "Osman said he thought the slip read 'wait here'."
    True
      "Osman hasn't given his first reading yet."))

(defn chosen-ending [w]
  (cond
    (in "choose-osman" w.story)
      "You chose Osman's ending: the parcel goes back to its sender."
    (in "choose-sena" w.story)
      "You chose Sena's ending: the person who wrote the slip comes back."
    True
      "Neither ending has been chosen."))

(defn cards [w]
  (+ (at-item w blue) " " (at-item w yellow)))

(defn clue-window [w]
  (cond
    (in "catch-slip" w.story)
      "Sena caught the slip and has it now. What you read earlier is still in your memory."
    (in "show-slip" w.story)
      "The slip is on the tray, where you can read it."
    True
      "Sena has the folded slip. She hasn't shown its writing yet."))

(setv story-type
 (connected-story
  "The Word Under the Mat"
  street.id
  "Sena comes out to Haw Lane with a folded slip in her hand. 'I found it under our mat,' she says. Osman follows, carrying a tray with two cards and a small board. The slip is part of a story Sena has been writing, but its ending isn't settled. A breeze lifts one corner of the paper as she holds it tight."
  "Read the brief clue, then choose which ending gets the board."
  {"osman-end" #("parcel-returned"
                  "The blue card stays on the board for Osman's ending.")
   "sena-end" #("writer-returns"
                 "The yellow card stays on the board for Sena's ending.")}
  #(
   (Beat "show-slip" "show-slip" sena.id
    "Sena opens her hand. 'I put the slip under the mat for my story, then forgot it was there.' She lays it on the tray, holding one edge until the paper lies flat. The green coir mat itself stays at home. Osman bends close, but the last word is tiny. 'I can make it out,' he says, before anyone else has read."
    "Sena put the slip on the tray."
    :reveal #(#(slip tray))
    :pattern "show the slip with ?thing")

   (Beat "guess" "guess-slip" osman.id
    "Osman squints at the slip. 'Wait here,' he reads. 'That's easy. The parcel stays on the mat until the sender comes back.' Sena tilts her head. 'Is that really what it says?' He gives a quick smile and moves aside so you can see. The breeze has gone quiet for a moment, and the little paper is still flat."
    "Osman guessed that the slip said wait here."
    :after #("show-slip")
    :pattern "hear the first guess from ?thing")

   (Beat "read-slip" "read-slip" slip
    "The writing says 'wait for me'. The last word is squeezed into the corner, much smaller than the others. It isn't 'here'. Sena leans over your shoulder and sees it too. Osman lets out a short breath. A breeze moves the edge of the slip; Sena reaches toward it but hasn't caught it yet. For a moment the words are clear."
    "You read wait for me on the slip."
    :after #("guess")
    :pattern "read the words on ?thing")

   (Beat "catch-slip" "catch-slip" sena.id
    "The breeze lifts the slip off the tray. Sena catches it against her coat before it can reach the road, then folds it into her hand. 'That was close!' she says. The writing is hidden now. Osman steadies the tray, and the two cards rattle against the board. Sena keeps hold of the paper rather than opening it again."
    "Sena caught and holds the slip."
    :after #("read-slip")
    :reveal #(#(slip sena.id))
    :pattern "catch the flying slip with ?thing")

   (Beat "admit-mistake" "admit-mistake" osman.id
    "'I missed the little word,' Osman says. 'I was so sure it said here that I started telling the ending at once.' He taps his own forehead, not the slip in Sena's hand. 'Wait for me could be a person asking someone to wait. It doesn't tell us what happens to the parcel.' Sena smiles. 'Now we have room for two endings.'"
    "Osman admitted his reading mistake."
    :after #("catch-slip")
    :pattern "tell ?thing the last word")

   (Beat "plans" "compare-endings" sena.id
    "Sena sets the board beside the cards. 'The parcel is only in the story,' she says. 'Nobody needs to find a real one.' Osman wants it sent back; he likes the thought of it reaching the sender. Sena wants the person who wrote the slip to return and find a friend waiting. They offer you the cards: blue for him, yellow for her."
    "Osman and Sena offered different endings."
    :after #("admit-mistake")
    :pattern "hear both endings from ?thing")

   (Beat "choose-osman" "choose-osman" sena.id
    "'Osman's ending,' you say. Sena nods, though she had hoped for her own. 'Then the blue card can go on the board. I'll listen to his last lines.' Both cards are still on the tray. Osman looks surprised to have been chosen and asks for a moment to think of the sender, rather than beginning with the parcel again."
    "You chose Osman's ending; neither card moved."
    :after #("plans")
    :group "ending-choice"
    :pattern "choose osmans ending with ?thing")

   (Beat "blue-board" "slide-blue" sena.id
    "You slide the blue card from the tray onto the board. Its edge catches for a moment, then lies flat. The yellow card remains on the tray. Sena gives the board a little room and watches your hand. 'Now I can tell which ending we're hearing,' she says. Osman takes a breath, looking at the blue card rather than the hidden slip."
    "You moved the blue card onto the board."
    :after #("choose-osman")
    :reveal #(#(blue board))
    :pattern "slide the blue card with ?thing")

   (Beat "osman-tells" "hear-osman" osman.id
    "Osman speaks slowly. 'The parcel goes back along the road. At the other end, the sender opens the door and sees it isn't lost after all.' He pauses. 'The person with the slip is still waiting, but now the sender can write again.' Sena asks what is inside. 'I don't know,' he says, smiling. 'Perhaps the sender will tell us next time.'"
    "Osman told his ending about the parcel going back."
    :after #("blue-board")
    :pattern "hear the return from ?thing")

   (Beat "osman-end" "finish-osman" sena.id
    "Sena looks at the blue card. 'I wanted someone to come back, but I like that the sender gets another chance to write.' Osman holds the board steady while she speaks. The blue card remains on it and the yellow card stays on the tray. Sena slips her closed hand into her coat pocket, keeping the little paper for another story."
    "The blue card remains on the board for Osman's ending."
    :after #("osman-tells")
    :pattern "finish the return with ?thing")

   (Beat "choose-sena" "choose-sena" sena.id
    "'Sena's ending,' you say. She gives a quick smile. 'The yellow card can go on the board, then.' Osman looks at the two cards and nods. 'I'll listen for the person who comes back.' Neither card has moved yet. Sena looks down the lane for a moment, as if she can already see someone coming around the bend."
    "You chose Sena's ending; neither card moved."
    :after #("plans")
    :group "ending-choice"
    :pattern "choose senas ending with ?thing")

   (Beat "yellow-board" "slide-yellow" sena.id
    "You slide the yellow card from the tray onto the board. It turns a little as it moves, and you straighten it with a fingertip. The blue card remains on the tray. 'That looks like a bit of sun,' Sena says. Osman gives the board room on the tray and waits for her to begin, his hands resting at his sides."
    "You moved the yellow card onto the board."
    :after #("choose-sena")
    :reveal #(#(yellow board))
    :pattern "slide the yellow card with ?thing")

   (Beat "sena-tells" "hear-sena" sena.id
    "Sena begins in a quiet voice. 'A person comes back down the lane and finds a friend waiting by the door. The parcel is still there, but the friend is more pleased to see the person than the parcel.' Osman asks if they open it. 'Not yet,' she says. 'First they sit and talk about how long the road felt.'"
    "Sena told her ending about the person who wrote the slip coming back."
    :after #("yellow-board")
    :pattern "hear the homecoming from ?thing")

   (Beat "sena-end" "finish-sena" osman.id
    "Osman looks at the yellow card. 'I wanted the parcel to travel,' he says, 'but I can see why the friend stayed.' Sena laughs. 'It can travel another day.' The yellow card remains on the board and the blue one stays on the tray. Osman gives the board a careful turn so both of them can see the yellow edge."
    "The yellow card remains on the board for Sena's ending."
    :after #("sena-tells")
    :pattern "finish the homecoming with ?thing")

   (Beat "mat-detail" "hear-mat" sena.id
    "Sena describes finding the slip when she went to wipe her boots. 'The mat is green, with a gray edge. The paper was tucked under it, not written on it.' She had used the mat as a place for a clue in her story and then forgotten the clue. 'I nearly stepped over it again,' she says, looking down at her boots."
    "Sena explained where she found the slip."
    :after #("show-slip")
    :pattern "ask ?thing about the mat")

   (Beat "writing-detail" "hear-writing" sena.id
    "'I made that last word too small,' Sena says. 'I was trying to fit it into the corner. Next time I'll leave more room.' She holds up her closed hand, then lowers it again. 'I know what I meant when I wrote it, but someone reading it for the first time doesn't have my head to help them.'"
    "Sena explained why the last word was small."
    :after #("read-slip")
    :pattern "ask ?thing about the writing")

   (Beat "guess-detail" "hear-guess" osman.id
    "Osman rubs his chin. 'I saw the first word and thought I knew the rest. I wanted to start telling the story before the chance went away.' He smiles at Sena. 'You didn't say I was right. You just asked me to look again.' She says she wanted you to have a chance to read it for yourself."
    "Osman explained why he guessed too soon."
    :after #("admit-mistake")
    :pattern "ask ?thing about his guess")

   (Beat "parcel-detail" "hear-parcel" sena.id
    "Sena holds her hands apart to show the size of the parcel she imagined. 'About this big. Brown paper, with a string that won't stay tied.' She hasn't decided what's inside. Osman suggests a book, and she considers it. 'Maybe. Or something that makes a noise when you turn it over.' She tips her hands and listens to the imaginary parcel."
    "Sena described the parcel in her story."
    :after #("plans")
    :pattern "ask ?thing about the parcel")

   (Beat "sender-detail" "hear-sender" osman.id
    "'I keep thinking about the sender,' Osman says. 'If I'd sent something and it came back, I'd be disappointed. But at least I'd know where it was, and I could try again.' He makes a small square with his fingers. 'I haven't decided what the sender would write next. It might be a better letter than the first.'"
    "Osman explained why he likes the part with the sender."
    :after #("plans")
    :pattern "ask ?thing about the sender")

   (Beat "friend-detail" "hear-friend" sena.id
    "'The friend doesn't have to stand still the whole time,' Sena says. 'Perhaps they go inside for tea, then come out again when they hear steps.' She makes a little sound with her boots on the paving. 'I want the person coming back to see that someone was pleased to wait, not that someone had to stand there all day.'"
    "Sena described the friend in her ending."
    :after #("plans")
    :pattern "ask ?thing about the friend")

   (Beat "cards-detail" "hear-cards" osman.id
    "Osman points to the board. 'We used the cards because a spoken choice can get lost when we both start talking. The card on the board can stay where we can see it.' He glances at Sena. 'Blue was my idea, yellow was hers. The colors don't tell the story by themselves; one of us still has to speak.'"
    "Osman explained the cards and the board."
    :after #("plans")
    :pattern "ask ?thing about the cards")
  )
  :rooms [street.id home.id]
  :closed [home.id]
  :cast {osman.id street.id sena.id street.id}
  :props {mat.id home.id
          slip sena.id
          tray street.id
          board street.id
          blue tray
          yellow tray}
  :local {slip (Entity "feature" "the small slip" #("slip")
                 "A little paper slip. Its writing says 'wait for me', with the last word squeezed into one corner.")
          tray (Entity "feature" "the tray" #("tray")
                 "A flat tray with room for cards and a small slip.")
          board (Entity "feature" "the small board" #("board")
                  "A small board with room for one card.")
          blue (Entity "feature" "the blue card" #("blue card")
                 "A blue card for Osman's ending.")
          yellow (Entity "feature" "the yellow card" #("yellow card")
                   "A yellow card for Sena's ending.")}
  :fixtures [mat.id slip tray board blue yellow]
  :open-holders {tray "on" board "on"}
  :aliases {osman.id #("osman") sena.id #("sena")}
  :answers {"where is the slip" slip-place
            "what does the slip say" slip-words
            "what did osman guess" first-guess
            "which ending was chosen" chosen-ending
            "where are the cards" cards
            "can i see the clue" clue-window}
  :village v))

(setv common
  #("show the slip with sena"
    "where is the slip"
    "can i see the clue"
    "hear the first guess from osman"
    "read the words on slip"
    "what does the slip say"
    "catch the flying slip with sena"
    "where is the slip"
    "can i see the clue"
    "tell osman the last word"
    "hear both endings from sena"
    "which ending was chosen"
    "where are the cards"))

(setv osman-route
  #("choose osmans ending with sena"
    "which ending was chosen"
    "where are the cards"
    "slide the blue card with sena"
    "where are the cards"
    "hear the return from osman"
    "finish the return with sena"))

(setv sena-route
  #("choose senas ending with sena"
    "which ending was chosen"
    "where are the cards"
    "slide the yellow card with sena"
    "where are the cards"
    "hear the homecoming from sena"
    "finish the homecoming with osman"))

(setv walkthroughs
  {"osman-end" (+ common osman-route)
   "sena-end" (+ common sena-route)})

(setv optional-common
  (+ common
     #("ask sena about the mat"
       "ask sena about the writing"
       "ask osman about his guess"
       "ask sena about the parcel"
       "ask osman about the sender"
       "ask sena about the friend"
       "ask osman about the cards")))

(setv optional-walkthroughs
  {"osman-end" (+ optional-common osman-route)
   "sena-end" (+ optional-common sena-route)})
