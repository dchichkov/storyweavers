"A card at the end of a tray."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      hut (v.fact "basin-sports-hut")
      road (v.fact "mirror-turn")
      lane (v.fact "northmere-lane")
      celia (v.fact "celia-cruz")
      bea (v.fact "bea-cruz")
      board (v.fact "basin-sports-hut-score-board")
      mat (v.fact "basin-sports-hut-short-mat"))

(assert (= (get hut.fields "access") "public"))
(assert (= (hut.one "stewards") celia.id))
(assert (and (= (get celia.fields "pronouns") "she")
             (= (get bea.fields "pronouns") "she")))
(assert (and (= (get board.fields "setting") "inside")
             (= (get mat.fields "use") "wait")))
(assert (and (= (road.attribute "access") "open")
             (in lane.id (road.targets "joins"))))

(setv entry-room road.id
      anchor-facts #("basin-sports-hut" "mirror-turn" "celia-cruz"
                     "bea-cruz" "basin-sports-hut-score-board"
                     "basin-sports-hut-short-mat" "northmere-lane")
      card "basin-call-card"
      middle "basin-call-middle"
      near-end "basin-call-near-end"
      far-end "basin-call-far-end"
      stand "basin-call-raised-stand"
      screen "basin-call-screen"
      spot "basin-call-waiting-spot")

(defn card-place [w]
  (at-item w card))

(defn bea-view [w]
  (setv place (.get w.positions card))
  (cond
    (= place far-end)
      "From her waiting spot, Bea can't see the card behind the screen."
    (= place near-end)
      "From her waiting spot, Bea can see and read the card at the near end."
    (= place stand)
      "From her waiting spot, Bea can see and read the card on the raised stand."
    (= place middle)
      "From her waiting spot, Bea can see an edge of the card on the middle of the tray, but not the words."
    True "Bea's view depends on where the card is now."))

(defn call-meaning [w]
  (if (in "two-ends" w.story)
    "Celia meant the end nearest Bea's waiting spot, but she didn't say which end."
    "Celia has said to put the card at the end. She hasn't yet said which end she meant."))

(defn trials [w]
  (cond
    (in "try-near" w.story)
      "The far end was tried first; the screen hid the card from Bea. The near end was tried next, and Bea read it."
    (in "try-far" w.story)
      "The card has been moved to the far end. Bea hasn't yet reported what she can see from her spot."
    True "Neither end has been tried yet."))

(defn choice-state [w]
  (cond
    (in "choose-near" w.story)
      (if (in "set-near" w.story)
        "Bea chose the near end, and the card has been placed there."
        "Bea chose the near end; the card hasn't been moved there for the final time yet.")
    (in "choose-stand" w.story)
      (if (in "set-stand" w.story)
        "Celia chose the raised stand, and the card has been placed there."
        "Celia chose the raised stand; the card hasn't been moved there yet.")
    True "No final place has been chosen."))

(setv story-type
  (connected-story
    "The End of the Tray"
    road.id
    "A card slides against a wooden screen outside Basin Sports Hut. ‘Put it at the end,’ Celia calls, but Bea points to the end on the other side. A long tray has an end near Bea's waiting spot and another beyond the screen. The card is still in the middle. Celia wants it to be read; Bea wants to know which end was meant."
    "Try both readings of Celia's call, then choose a useful place for the card."
    {"near-end-finish" #("near-end-card" "The card stays at the near end, where Bea can read it from her waiting spot.")
     "stand-finish" #("raised-card" "The card stays on the raised stand, where it can be read from both sides of the screen.")}
    #(
      (Beat "hear-call" "hear-call" celia.id
        "Celia catches the tray before it can slide farther. ‘I said the end, didn't I? There are two.’ Her soft voice nearly goes under the sound of a passing step. She wants the card where people waiting outside can read it. The card stays in the middle while she holds the tray steady."
        "Celia wants the card to be readable."
        :pattern "ask ?thing about the call")

      (Beat "ask-bea" "ask-bea" bea.id
        "Bea stands at a marked waiting spot a little way down the pavement. ‘I thought she meant the end past the screen,’ she says. ‘It is the end I see first when I come along this way.’ She wants to read the card without leaving her spot. Celia looks along the tray and frowns."
        "Bea heard a different end and wants to read from her spot."
        :after #("hear-call")
        :pattern "ask ?thing what she wants")

      (Beat "two-ends" "two-ends" celia.id
        "‘I meant the end nearest Bea,’ Celia says. ‘I left out the word nearest.’ Bea taps the screen. ‘Then let's try what I heard as well as what you meant.’ Celia lets go of the tray once it is steady. She asks you to slide the card, keeping it on the supports for their test."
        "Celia named the end she meant and agreed to test both readings."
        :after #("ask-bea")
        :pattern "compare the ends with ?thing")

      (Beat "try-far" "try-far" card
        "You slide the card along the tray to the far end, just as Bea first understood the call. It makes a small dry sound against the wood. From beside the tray the writing is clear, and Celia smiles. Then Bea bends at her waiting spot and says, ‘Oh. I can't see it at all.’"
        "The card was moved to the far end for the first test."
        :after #("two-ends")
        :reveal #(#(card far-end))
        :pattern "slide ?thing to the far end")

      (Beat "far-view" "far-view" bea.id
        "Bea points along her line of sight. The wooden screen stands between her spot and the far end of the tray. ‘I knew the screen was there,’ she says, ‘but I thought the card would show above it.’ Celia steps back to see for herself. From Bea's spot, even the top edge is hidden."
        "Bea found that the screen hid the far end."
        :after #("try-far")
        :pattern "check the far view with ?thing")

      (Beat "try-near" "try-near" card
        "You slide the same card back along the tray and set it at the end nearest Bea. The screen still stands across the middle, but the card is now on Bea's side of it. Celia holds the tray as you move it. Bea stays at her marked spot instead of walking over to help."
        "The card was moved to the near end for the second test."
        :after #("far-view")
        :reveal #(#(card near-end))
        :pattern "slide ?thing to the near end")

      (Beat "near-view" "near-view" bea.id
        "‘I can read it now,’ Bea says, and reads the first line aloud. Celia laughs softly. ‘That's the end I meant. I didn't know the other end was hidden from you.’ Bea looks at the screen again. ‘I was sure the far end would work. I should have looked before I said so.’"
        "Bea read the card at the near end and noticed her mistake."
        :after #("try-near")
        :pattern "check the near view with ?thing")

      (Beat "reset-card" "reset-card" celia.id
        "Celia slides the card back to the middle while they decide where to leave it. She points to a little raised stand beside the screen. ‘The near end works for Bea. The stand might also let someone approaching from the other side read it.’ Bea wants to try a final place, not leave the card half hidden."
        "Celia returned the card to the middle and offered another place."
        :after #("near-view")
        :reveal #(#(card middle))
        :pattern "ask ?thing to reset the card")

      (Beat "heard-words" "heard-words" bea.id
        "‘I heard the words all right,’ Bea says. ‘I didn't know which way Celia was looking when she said them.’ She points first toward her waiting spot, then along the tray toward its far end. ‘Now I'd ask which end. I don't have to guess what she can see from there.’"
        "Bea explained why the call had two possible meanings."
        :after #("two-ends")
        :pattern "ask ?thing about the words")

      (Beat "hut-talk" "hut-talk" celia.id
        "Celia glances at the hut's cream trim. ‘I look after the place. There's a score board inside for reading, and a short mat where people can wait. Today I want this card outside as well.’ She rubs a thumb over the wooden tray. ‘A card isn't much use if the person waiting can't read it.’"
        "Celia explained why she brought a card outside."
        :after #("hear-call")
        :pattern "ask ?thing about the hut")

      (Beat "choose-near" "choose-near" bea.id
        "Bea points to the near end. ‘I'd leave it there. I can read it from my spot, and it won't be up above the tray where an arm might catch it.’ Celia nods. The card remains in the middle for now; Bea looks to you to make the move when you are ready."
        "Bea chose the near end without moving the card."
        :after #("reset-card")
        :group "final-place"
        :pattern "choose the near end with ?thing")

      (Beat "set-near" "set-near" card
        "You slide the card from the middle to the near end once more. It rests flat against the wood, on Bea's side of the screen. Celia keeps a hand on the tray until the card stops moving. Bea holds up one finger from her waiting spot, ready to read the first line again."
        "The card was placed at the near end."
        :after #("choose-near")
        :reveal #(#(card near-end))
        :pattern "settle ?thing at the near end")

      (Beat "near-check" "near-check" celia.id
        "Celia walks to Bea's waiting spot and reads beside her. Then she goes to the other side of the screen and finds that she can't see the card from there. ‘All right,’ she says. ‘This place is for the people waiting here. I'll tell anyone on the other side where to look.’"
        "Celia checked both sides of the screen."
        :after #("set-near")
        :pattern "check both sides with ?thing")

      (Beat "near-end-finish" "near-end-finish" bea.id
        "Bea reads the line again, without leaning or leaving her mark. ‘Near end,’ she says, giving the words a little extra time. Celia repeats them and grins. A step sounds on the pavement beyond the screen; Celia turns toward it, ready to point out the card on Bea's side."
        "The card remains at the near end for waiting readers."
        :after #("near-check")
        :pattern "finish the near test with ?thing")

      (Beat "choose-stand" "choose-stand" celia.id
        "Celia points above the screen to the raised stand. ‘I'd like to see if both sides can use it. Bea, will you stay at your spot and read from there?’ Bea agrees, though she keeps an eye on the card. It is still in the middle of the tray; choosing hasn't moved it."
        "Celia chose the raised stand without moving the card."
        :after #("reset-card")
        :group "final-place"
        :pattern "choose the raised stand with ?thing")

      (Beat "set-stand" "set-stand" card
        "You lift the card from the middle of the tray and set it on the raised stand. Its writing faces across the screen toward Bea, and its top rises above the wood. Celia walks to the other side and bends to look around the stand. The middle of the tray is clear."
        "The card was placed on the raised stand."
        :after #("choose-stand")
        :reveal #(#(card stand))
        :pattern "raise ?thing onto the stand")

      (Beat "stand-check" "stand-check" bea.id
        "Bea reads the first line from her waiting spot. Celia, on the other side, can see the card above the screen; she steps around the stand to read the writing on its face. ‘It shows me where to go,’ she calls. Bea smiles. ‘And I don't have to move to read it.’"
        "Bea read from her spot and Celia found the card from the other side."
        :after #("set-stand")
        :pattern "check the raised view with ?thing")

      (Beat "stand-finish" "stand-finish" celia.id
        "Celia leaves the card on the raised stand. She walks back around the screen and looks at it beside Bea. ‘Next time I'll say which end, or I'll name the stand,’ she says. Bea points toward the far end of the tray. ‘And I'll look from my spot before I say I can see it.’"
        "The card remains raised where it can be found from both sides."
        :after #("stand-check")
        :pattern "finish the raised test with ?thing")
    )
    :rooms [road.id lane.id]
    :cast {celia.id road.id bea.id road.id}
    :props {card middle
            middle road.id
            near-end road.id
            far-end road.id
            stand road.id
            screen road.id
            spot road.id}
    :local {
      card (Entity "item" "the card" #("card")
        "A card with a line of writing for people waiting outside the hut.")
      middle (Entity "feature" "the middle of the tray" #("middle" "tray")
        "The middle of a long wooden tray, partly hidden from the waiting spot by a screen.")
      near-end (Entity "feature" "the near end" #("near end")
        "The end of the tray nearest the waiting spot.")
      far-end (Entity "feature" "the far end" #("far end")
        "The end of the tray beyond the wooden screen.")
      stand (Entity "feature" "the raised stand" #("stand" "raised stand")
        "A small stand beside the screen, high enough for the card to show above it.")
      screen (Entity "feature" "the wooden screen" #("screen")
        "A wooden screen between the waiting spot and the far end of the tray.")
      spot (Entity "feature" "the waiting spot" #("spot" "waiting spot")
        "A marked spot on the pavement, a little way from the tray.")}
    :fixtures [card middle near-end far-end stand screen spot]
    :open-holders {middle "on" near-end "on" far-end "on" stand "on"}
    :aliases {celia.id #("celia") bea.id #("bea")}
    :answers {"where is the card" card-place
              "what can bea see" bea-view
              "what did celia mean" call-meaning
              "what has been tried" trials
              "what has been chosen" choice-state}
    :village v))

(setv question "where is the card"
      common #("ask celia about the call"
               "ask bea what she wants"
               "compare the ends with celia"
               question
               "slide card to the far end"
               question
               "check the far view with bea"
               question
               "slide card to the near end"
               question
               "check the near view with bea"
               question
               "ask celia to reset the card"
               question))

(setv walkthroughs
  {"near-end-finish"
    (+ common #("choose the near end with bea"
                question
                "settle card at the near end"
                question
                "check both sides with celia"
                "finish the near test with bea"))
   "stand-finish"
    (+ common #("choose the raised stand with celia"
                question
                "raise card onto the stand"
                question
                "check the raised view with bea"
                "finish the raised test with celia"))})

(setv optional-walkthroughs
  {"stand-finish"
    (+ common #("ask bea about the words"
                "ask celia about the hut"
                "what can bea see"
                "choose the raised stand with celia"
                "what has been chosen"
                question
                "raise card onto the stand"
                question
                "what can bea see"
                "check the raised view with bea"
                "finish the raised test with celia"))})
