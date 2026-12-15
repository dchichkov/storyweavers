"A pencil turns twice on Well Steps."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      pencil (v.fact "meera-patel-pencil")
      meera (v.fact "meera-patel")
      kiran (v.fact "kiran-patel")
      home (v.fact "gorsewell-23-well-steps")
      street (v.fact "well-steps"))

(assert (and (= (pencil.one "owner") meera.id)
             (pencil.allowed? "lend" meera.id)))
(assert (= (pencil.attribute "base") "wood"))
(assert (and (= (get meera.fields "pronouns") "she")
             (= (get kiran.fields "pronouns") "they")))
(assert (= (get home.fields "access") "family"))
(assert (and (= (street.attribute "access") "open")
             (= (home.one "street") street.id)))

(setv entry-room street.id
      anchor-facts #("meera-patel-pencil" "meera-patel" "kiran-patel"
                     "gorsewell-23-well-steps" "well-steps")
      board "pencil-turn-board"
      card "pencil-turn-card"
      note "pencil-turn-note"
      wrong-arrow "pencil-turn-wrong-arrow"
      right-arrow "pencil-turn-right-arrow"
      written-time "pencil-turn-written-time"
      fold "pencil-turn-fold")

(defn pencil-place [w]
  (at-item w pencil.id))

(defn arrow-state [w]
  (cond
    (= (.get w.positions right-arrow) card)
      "The card has Kiran's new arrow, pointing toward the sun."
    (= (.get w.positions wrong-arrow) card)
      "The card still has the arrow Kiran drew pointing away from the sun."
    True "The arrow isn't on the card."))

(defn time-state [w]
  (if (= (.get w.positions written-time) note)
    "Meera has written four on her note."
    "Meera hasn't written the time on her note yet."))

(defn promise-state [w]
  (cond
    (and (in "kiran-write" w.story) (in "meera-write-second" w.story))
      "Kiran has corrected the arrow and Meera has written her time."
    (and (in "meera-write" w.story) (in "kiran-write-second" w.story))
      "Meera has written her time and Kiran has corrected the arrow."
    (in "kiran-write" w.story)
      "Kiran has corrected the arrow. Meera is still waiting to write."
    (in "meera-write" w.story)
      "Meera has written her time. Kiran is still waiting to correct the arrow."
    (in "promise" w.story)
      "You promised to see that each gets a turn with Meera's pencil."
    True "You haven't promised the two turns yet."))

(defn first-turn [w]
  (cond
    (in "choose-kiran" w.story) "Kiran was chosen for the first turn."
    (in "choose-meera" w.story) "Meera was chosen for the first turn."
    True "Nobody has been chosen for the first turn yet."))

(defn fold-state [w]
  (if (= (.get w.positions fold) card)
    "One corner of Kiran's card is still folded."
    "Kiran has smoothed the folded corner."))

(setv story-type
 (connected-story
  "The Arrow and the Four"
  street.id
  "A card slides across the paving on Well Steps. Kiran makes a grab for it, misses, and nearly steps on its folded corner. Meera has a blue pencil in her hand and a blank note on a small board. ‘Catch that, please!’ Kiran calls. Meera says, ‘And don't let my note fly too!’"
  "Help Kiran and Meera each get a turn with Meera's pencil."
  {"end-meera" #("pencil-with-meera"
                 "Meera holds her pencil beside the finished note.")
   "end-board" #("pencil-on-board"
                 "The pencil rests on the board beside the finished note.")}
  #(
    (Beat "catch-card" "catch-card" kiran.id
      "You catch the card against the paving before it can slide under Kiran's boot. They laugh once, then see the bent corner. ‘Oh, I thought I'd lost it!’ You set the card on the small board beside Meera's note. Meera holds the board steady with her free hand. The blue pencil stays in her other hand."
      "You caught Kiran's card and set it on the board."
      :reveal #(#(card board))
      :pattern "catch the card with ?thing")

    (Beat "notice-arrow" "notice-arrow" kiran.id
      "Kiran turns their head to read the card, and their smile disappears. A sun is drawn at one edge, but their arrow points away from it. ‘I had the folded corner at the top when I drew it,’ they say. ‘I thought that was the other side.’ Meera follows the line with a finger. ‘It's pointing the wrong way now,’ she says."
      "Kiran discovered why their arrow points away from the sun."
      :after #("catch-card")
      :pattern "follow the arrow with ?thing")

    (Beat "hear-plans" "hear-plans" meera.id
      "Meera taps her blank note. ‘I'm meeting a friend at four. I want to write the time before I forget it.’ Kiran wants to rub out the wrong arrow and draw one toward the sun. Meera looks at her pencil, then at Kiran. ‘You can use mine too. But I need it for my note.’ Kiran nods quickly."
      "Meera and Kiran each want a turn with her pencil."
      :after #("notice-arrow")
      :pattern "hear the two plans from ?thing")

    (Beat "promise" "promise-turns" kiran.id
      "You promise Kiran a turn to fix the arrow and promise Meera a turn to write the time. ‘Not both at once,’ Kiran says, holding two fingers apart. Meera grins. She says she is willing to lend you her pencil to pass between them, and that you can help them decide whose turn comes first."
      "You promised both people a turn, with Meera's agreement."
      :after #("hear-plans")
      :pattern "promise two turns to ?thing")

    (Beat "lend" "lend-pencil" meera.id
      "Meera lays the blue wooden pencil in your hand. Its round edge feels smooth, and the gray trim is cool against your finger. ‘Please pass it to the person whose turn we choose,’ she says. Kiran keeps their hands by the board and waits. The card and note have not been written on or moved by the loan."
      "Meera lent you her pencil to pass between the two people writing."
      :after #("promise")
      :reveal #(#(pencil.id "pack"))
      :pattern "receive the pencil from ?thing")

    (Beat "choose-kiran" "choose-kiran-first" meera.id
      "You suggest that Kiran correct the arrow first. Meera looks at the blank note, then says, ‘All right. I can keep four in my head for a little longer.’ Kiran points at the sun and nods. The pencil is still in your hand; choosing a first turn has not passed it to either of them."
      "Kiran will have the first turn."
      :after #("lend") :group "first-turn"
      :pattern "choose kiran first with ?thing")

    (Beat "give-kiran" "give-kiran-pencil" kiran.id
      "You pass Meera's pencil to Kiran. They take it carefully and lean over the board, with the card turned so that the sun is on the right. ‘This time I'll look before I draw,’ they say. Meera keeps a finger on her note so that it doesn't slide. Kiran has not changed the arrow yet."
      "Kiran holds the pencil for the first turn."
      :after #("choose-kiran") :carry #(pencil.id)
      :reveal #(#(pencil.id kiran.id))
      :pattern "send the first pencil to ?thing")

    (Beat "kiran-write" "correct-first-arrow" kiran.id
      "Kiran rubs out the wrong arrow, leaving a faint gray patch, then draws a new line toward the sun. They add a point at the end and turn the card for you to see. ‘There. The sun didn't move. I did the turning wrong.’ Meera traces the new direction in the air without touching the card."
      "Kiran replaced the wrong arrow with one toward the sun."
      :after #("give-kiran")
      :reveal #(#(wrong-arrow None) #(right-arrow card))
      :pattern "invite the first arrow from ?thing")

    (Beat "back-from-kiran" "receive-after-arrow" kiran.id
      "Kiran lifts the pencil from the card and gives it back to you. ‘Meera's turn,’ they say, still looking at the new arrow. A bit of gray is on their thumb; they rub it against a finger and laugh. Meera moves her note into reach, leaving Kiran's card on the board where everyone can see it."
      "Kiran returned the pencil to you for Meera's turn."
      :after #("kiran-write")
      :reveal #(#(pencil.id "pack"))
      :pattern "receive the pencil after the arrow from ?thing")

    (Beat "give-meera-second" "give-second-to-meera" meera.id
      "You hand the pencil to Meera. She rolls it once between her fingers and points to the blank part of the note. ‘I nearly wrote the day instead of the time,’ she says. ‘Good thing I looked.’ Kiran holds the board at the other edge while Meera gets ready to write."
      "Meera holds her pencil for the second turn."
      :after #("back-from-kiran") :carry #(pencil.id)
      :reveal #(#(pencil.id meera.id))
      :pattern "send the second pencil to ?thing")

    (Beat "meera-write-second" "write-second-time" meera.id
      "Meera writes a clear four on her note. She lifts the pencil and reads the number aloud. ‘Four. Now I don't have to keep saying it in my head.’ Kiran lets go of the board and looks from the note to the arrow. Both marks stay in view, with a little space between the two pieces of paper."
      "Meera wrote four on her note."
      :after #("give-meera-second")
      :reveal #(#(written-time note))
      :pattern "invite the second number from ?thing")

    (Beat "end-meera" "finish-pencil-in-hand" meera.id
      "Meera keeps the pencil in her hand and gives the four one last glance. Kiran lifts a finger toward the sun on the card, then stops short of the fresh arrow. ‘I can tell which way it goes now,’ they say. ‘And I know when to meet my friend,’ Meera says. She thanks you for seeing both turns through."
      "Both turns are complete; Meera holds her pencil."
      :after #("meera-write-second")
      :pattern "finish with the pencil in hand with ?thing")

    (Beat "choose-meera" "choose-meera-first" kiran.id
      "You suggest that Meera write the time first. Kiran looks at the wrong arrow and presses their lips together. ‘All right. I'll keep the card here so I don't turn it again.’ Meera smiles at them. The pencil is still in your hand; saying who goes first has not put it into Meera's hand."
      "Meera will have the first turn."
      :after #("lend") :group "first-turn"
      :pattern "choose meera first with ?thing")

    (Beat "give-meera" "give-meera-pencil" meera.id
      "You pass the pencil back to Meera for her first turn. She holds the note flat and tests the space with the end of her finger. ‘Just a number will do,’ she says. Kiran keeps the card beside it, with the sun in sight. Meera has the pencil, but the note is still blank."
      "Meera holds her pencil for the first turn."
      :after #("choose-meera") :carry #(pencil.id)
      :reveal #(#(pencil.id meera.id))
      :pattern "return the first pencil to ?thing")

    (Beat "meera-write" "write-first-time" meera.id
      "Meera writes a clear four on her note and reads it softly. ‘Four. That's the time.’ She lifts the pencil before the end of her sleeve can brush the fresh mark. Kiran looks at the number, then at their own card. The arrow still points away from the sun, but Kiran can see just where it needs to change."
      "Meera wrote four on her note."
      :after #("give-meera")
      :reveal #(#(written-time note))
      :pattern "invite the first number from ?thing")

    (Beat "back-from-meera" "receive-after-number" meera.id
      "Meera gives the pencil back to you. ‘I won't need it again for this note,’ she says. Kiran takes a breath and turns the card a little, then stops. ‘No, that's how I got mixed up. I'll leave the sun where I can see it.’ Meera rests her hand beside the written four."
      "Meera returned the pencil to you for Kiran's turn."
      :after #("meera-write")
      :reveal #(#(pencil.id "pack"))
      :pattern "receive the pencil after the number from ?thing")

    (Beat "give-kiran-second" "give-second-to-kiran" kiran.id
      "You hand Meera's pencil to Kiran. They hold it above the card and point with their other hand from the wrong arrow to the sun. ‘That way, not this way,’ they say. Meera watches without taking the pencil back. Kiran has not rubbed out the old mark yet, and the new arrow is still to come."
      "Kiran holds the pencil for the second turn."
      :after #("back-from-meera") :carry #(pencil.id)
      :reveal #(#(pencil.id kiran.id))
      :pattern "deliver the second pencil to ?thing")

    (Beat "kiran-write-second" "correct-second-arrow" kiran.id
      "Kiran rubs out the wrong arrow and draws a new one toward the sun. There is a faint gray patch where the first line was. They turn the card just enough for Meera to see the point. ‘I did look this time,’ they say. Meera follows the new line with her eyes and gives them a quick smile."
      "Kiran replaced the wrong arrow with one toward the sun."
      :after #("give-kiran-second")
      :reveal #(#(wrong-arrow None) #(right-arrow card))
      :pattern "invite the second arrow from ?thing")

    (Beat "end-board" "finish-pencil-on-board" kiran.id
      "Kiran offers the pencil back. Meera points to the clear edge of the board. ‘Leave it there for me, please. I want to look at both marks.’ Kiran sets it down beside her note. The blue pencil is visible on the board, not in either person's hand. Kiran looks pleased with the arrow; Meera reads her four again."
      "Both turns are complete; Kiran set the pencil on the board for Meera."
      :after #("kiran-write-second")
      :reveal #(#(pencil.id board))
      :pattern "finish with the pencil on the board with ?thing")

    (Beat "smooth-corner" "smooth-card-corner" kiran.id
      "You hold the edge of the card while Kiran presses its folded corner flat. They work from the crease toward the tip with a thumb. ‘It keeps trying to come up,’ they say, and press it once more. At last it lies flat enough to read the card without lifting the corner. Kiran takes their hand away."
      "Kiran smoothed the folded corner."
      :after #("notice-arrow")
      :reveal #(#(fold None))
      :pattern "smooth the corner with ?thing")

    (Beat "pencil-story" "hear-pencil-story" meera.id
      "Meera points out the blue wood and gray trim of her pencil. ‘It's mine. I keep it at home, and I brought it out with my note,’ she says. Kiran remembers seeing her carry it in her hand. Meera smiles at the plain side of the pencil. ‘It doesn't need a picture on it. It just needs to write.’"
      "Meera described her pencil and how she brought it outside."
      :after #("hear-plans")
      :pattern "hear the pencil story from ?thing")
   )
  :rooms [street.id home.id]
  :closed [home.id]
  :cast {meera.id street.id kiran.id street.id}
  :props {pencil.id meera.id
          board street.id
          card street.id
          note board
          wrong-arrow card
          right-arrow None
          written-time None
          fold card}
  :local {board (Entity "feature" "the small board" #("board")
                  "A small flat board rests beside the paved path.")
          card (Entity "feature" "Kiran's card" #("card")
                 "A small card has a sun drawn near one edge.")
          note (Entity "feature" "Meera's note" #("note")
                 "A small piece of paper has room for a number.")
          wrong-arrow (Entity "feature" "the wrong arrow" #("wrong arrow")
                        "A pencil arrow points away from the sun.")
          right-arrow (Entity "feature" "the new arrow" #("new arrow")
                        "A pencil arrow points toward the sun.")
          written-time (Entity "feature" "the written four" #("four")
                         "A clear pencil four marks the time.")
          fold (Entity "feature" "the folded corner" #("folded corner")
                 "A corner of Kiran's card is folded over.")}
  :fixtures [board card note wrong-arrow right-arrow written-time fold]
  :open-holders {board "on" card "on" note "on"}
  :aliases {meera.id #("meera") kiran.id #("kiran") pencil.id #("pencil")}
  :answers {"where is the pencil" pencil-place
            "what is on the card" arrow-state
            "what is on the note" time-state
            "what has been promised" promise-state
            "who has the first turn" first-turn
            "what happened to the corner" fold-state}
  :village v))

(setv common
 #("catch the card with kiran"
   "follow the arrow with kiran"
   "hear the two plans from meera"
   "promise two turns to kiran"
   "receive the pencil from meera"))

(setv walkthroughs
 {"end-meera"
  (+ common
     #("choose kiran first with meera"
       "send the first pencil to kiran"
       "invite the first arrow from kiran"
       "receive the pencil after the arrow from kiran"
       "send the second pencil to meera"
       "invite the second number from meera"
       "finish with the pencil in hand with meera"))
  "end-board"
  (+ common
     #("choose meera first with kiran"
       "return the first pencil to meera"
       "invite the first number from meera"
       "receive the pencil after the number from meera"
       "deliver the second pencil to kiran"
       "invite the second arrow from kiran"
       "finish with the pencil on the board with kiran"))})

(setv optional-walkthroughs
 {"end-meera"
  (+ common
     #("smooth the corner with kiran"
       "hear the pencil story from meera"
       "choose kiran first with meera"
       "send the first pencil to kiran"
       "invite the first arrow from kiran"
       "receive the pencil after the arrow from kiran"
       "send the second pencil to meera"
       "invite the second number from meera"
       "finish with the pencil in hand with meera"))
  "end-board"
  (+ common
     #("choose meera first with kiran"
       "return the first pencil to meera"
       "invite the first number from meera"
       "receive the pencil after the number from meera"
       "deliver the second pencil to kiran"
       "invite the second arrow from kiran"
       "smooth the corner with kiran"
       "hear the pencil story from meera"
       "finish with the pencil on the board with kiran"))})
