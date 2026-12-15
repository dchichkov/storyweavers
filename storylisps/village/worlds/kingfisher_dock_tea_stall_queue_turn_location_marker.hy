"Zora's Green Signal at Dock End."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      marker (v.fact "dock-tea-stall-queue-turn-location-marker")
      stall (v.fact "dock-tea-stall")
      turn (v.fact "dock-tea-stall-queue-turn")
      road (v.fact "dock-end")
      vik (v.fact "vik-crow")
      salma (v.fact "salma-saab")
      zora (v.fact "zora-fay")
      shelf "green-signal-keeper-shelf"
      card "green-signal-route-card"
      patch "green-signal-curb-patch"
      board "green-signal-low-board"
      tray "green-signal-small-tray")

(assert (and (= (marker.attribute "base") "wood")
             (= (marker.one "owner") stall.id)
             (= (marker.one "kept-at") turn.id)))
(assert (and (marker.allowed? "shift" vik.id)
             (marker.allowed? "lend" vik.id)))
(assert (and (= (get (get turn.slots "shelf") "access") "keeper")
             (= (get turn.fields "access") "public")))
(assert (and (= (road.attribute "access") "open")
             (= (get vik.fields "pronouns") "he")
             (= (get salma.fields "pronouns") "she")
             (= (get zora.fields "pronouns") "she")))
(assert (and (in zora.id (vik.targets "neighbor"))
             (in stall.id (salma.targets "works-at"))
             (= (stall.one "street") road.id)))

(setv entry-room road.id
      anchor-facts #("dock-tea-stall-queue-turn-location-marker"
                     "dock-tea-stall" "dock-tea-stall-queue-turn"
                     "dock-end" "vik-crow" "salma-saab" "zora-fay"))

(defn marker-place [w]
  (if (= (.get w.positions marker.id) shelf)
    "The green marker is on the keeper's high shelf at Queue Turn."
    (at-item w marker.id)))

(defn card-place [w]
  (at-item w card))

(defn signal-plan [w]
  (cond
    (in "finish-vik" w.story)
      "Vik has the marker. He will wait with Zora and pass on Salma's call."
    (in "finish-zora" w.story)
      "Zora has the marker. Salma will look for it when she comes outside."
    (in "choose-vik" w.story)
      "They chose Vik as the go-between. The marker has not been handed to him yet."
    (in "choose-zora" w.story)
      "They chose Zora to hold the marker. It has not been handed to her yet."
    (in "agree-signal" w.story)
      "Salma knows what the green marker can mean, but nobody has chosen who will hold it."
    (in "suggest-marker" w.story)
      "Vik has suggested the marker. Salma has not yet agreed on its meaning."
    True
      "There is no agreed green signal yet."))

(defn card-mistake [w]
  (cond
    (in "see-mistake" w.story)
      "Salma saw the blank side of the card and thought it meant the wait was over. Zora had meant the opposite."
    (in "test-card" w.story)
      "Zora has set the card out as a test. Salma has not said what she thinks it means."
    True
      "The card has not yet been tried as a signal."))

(defn call-state [w]
  (cond
    (in "finish-vik" w.story)
      "Salma will call to Vik, who will pass her words to Zora. The cup is not ready yet."
    (in "finish-zora" w.story)
      "Salma will come outside and look for Zora's green marker. The cup is not ready yet."
    (in "agree-signal" w.story)
      "Salma agreed to give word outside when the cup is ready. They have not finished arranging who holds the marker."
    True
      "Salma has not yet agreed to a signal for the call."))

(defn loan-state [w]
  (cond
    (in "finish-vik" w.story)
      "The marker is back in Vik's hand for this wait."
    (in "finish-zora" w.story)
      "Vik lent the marker for the wait, and Zora now has it."
    (in "lend-marker" w.story)
      "Vik lent you the marker for this wait. The agreed handoff is still to come."
    (in "fetch-marker" w.story)
      "Vik brought the marker out, but has not lent it yet."
    True
      "The marker belongs to the stall. Vik has not brought it out for this wait."))

(setv story-type
  (connected-story
    "Zora's Green Signal at Dock End"
    road.id
    "A card slips from Zora's hand and catches for a moment against her sleeve. A breeze comes up Dock End. Vik reaches too late, and Zora gives a short laugh that sounds more worried than happy. Salma stands near the tea stall door, with the smell of hot tea behind her. Zora needs to wait outside for a call, but she also wants word when her cup is ready."
    "Help Zora and Salma make a signal they both understand, then pass the marker to the person chosen to hold it."
    {"finish-zora" #("zora-holds-the-signal"
                       "Zora waits with the green marker in her hand.")
     "finish-vik" #("vik-carries-the-call"
                     "Vik holds the green marker and waits to pass Salma's call to Zora.")}
    #(
      (Beat "catch-card" "catch-card" zora.id
        "You reach for the card as Zora lets go, but the breeze gets there first. Your fingers brush its corner and send it sliding across the paving. It stops against the low curb. ‘Well caught,’ Zora says, then grins at your face. ‘I mean the curb, not you.’ The card lies flat, with its blank side up."
        "The first catch missed and the card reached the curb."
        :reveal #(#(card patch))
        :pattern "catch the card with ?thing")

      (Beat "lift-card" "lift-card" card
        "You kneel beside the curb and lift the card before the breeze can turn it over. The written side is dry. Zora keeps a hand on her sleeve and watches the road rather than reaching across you. ‘That's my route card,’ she says. ‘I need it where I can find it, not flying off to the next street.’"
        "You recovered Zora's route card from the curb."
        :after #("catch-card") :reveal #(#(card "pack"))
        :pattern "rescue the route card from ?thing")

      (Beat "return-card" "return-card" zora.id
        "You hand the card to Zora. She takes it by two corners and turns the writing toward herself. ‘Thank you. I have to hear a call from the road, so I can't stay at the counter. But I'd like my tea while it's still hot.’ Salma leans out from the stall door and hears the last part."
        "Zora has her route card again."
        :after #("lift-card") :carry #(card) :reveal #(#(card zora.id))
        :pattern "return the route card to ?thing")

      (Beat "hear-difficulty" "hear-difficulty" salma.id
        "‘I can come to the door,’ Salma says quietly, ‘but I can't see past the end of the porch from inside.’ Zora points to the part of Dock End where she needs to listen. Vik stands between them and tries to see both places at once. ‘We need something to say you're still waiting,’ he says, ‘without making Salma guess.’"
        "Salma explained why Zora needs a signal outside."
        :after #("return-card") :pattern "hear the door problem from ?thing")

      (Beat "test-card" "test-card" zora.id
        "Zora sets her card blank side up on the low board beside the stall. ‘What if this means I'm waiting outside?’ she asks. The card sits in a patch of light, held by the board's raised edge. Salma has turned back toward the door. Vik calls her attention to the card, but gives her no explanation yet."
        "Zora set the card on the board for a test."
        :after #("hear-difficulty") :reveal #(#(card board))
        :pattern "try the blank card with ?thing")

      (Beat "see-mistake" "see-mistake" salma.id
        "Salma sees the blank card and smiles. ‘You're finished waiting, then?’ Zora's smile drops. She had meant the card to say exactly the other thing. Salma touches the board, not the card. ‘I thought a blank meant there was nothing left to do.’ Vik admits he had nearly made the same guess. Zora asks for a signal they can agree on aloud."
        "The blank card led Salma to the wrong conclusion."
        :after #("test-card") :pattern "hear what the card meant to ?thing")

      (Beat "suggest-marker" "suggest-marker" vik.id
        "Vik rubs his chin. ‘The stall has a small green marker at Queue Turn. It's plain, so it can't explain anything by itself. But if we tell Salma what it means, she can look for it outside.’ Zora likes the green better than a blank card. ‘And I can keep my writing for the road,’ she says."
        "Vik suggested agreeing on a use for the stall marker."
        :after #("see-mistake") :pattern "work out a signal with ?thing")

      (Beat "fetch-marker" "fetch-marker" vik.id
        "Vik goes to the high keeper's shelf at Queue Turn and brings out the marker. Back on Dock End, he opens his hand just long enough for you to see the little oval: green, with gray trim and a smooth wooden edge. ‘It belongs to the stall,’ he says. ‘I can lend it for this wait.’ He keeps it in his hand."
        "Vik brought the marker from its shelf."
        :after #("suggest-marker") :reveal #(#(marker.id vik.id))
        :pattern "ask ?thing to fetch the marker")

      (Beat "lend-marker" "lend-marker" vik.id
        "Vik places the marker in your palm. It is light, and the round edge rests easily against your fingers. ‘Please pass it to the person we choose for the wait,’ he says. Zora holds out a hand in interest, then draws it back. Salma is still listening; no one has decided yet who should keep the marker."
        "Vik lent you the actual stall marker."
        :after #("fetch-marker") :reveal #(#(marker.id "pack"))
        :pattern "accept the marker from ?thing")

      (Beat "agree-signal" "agree-signal" salma.id
        "You show Salma the green marker without giving it to her. ‘When the cup is ready, I'll come outside and look for it,’ she says. ‘If Zora has it, I'll call to her. If Vik has it, I'll give him the word for her.’ Zora repeats both meanings back. This time Salma nods at each one."
        "Salma agreed on the two possible ways to use the marker."
        :after #("lend-marker") :carry #(marker.id)
        :pattern "agree the green signal with ?thing")

      (Beat "choose-zora" "choose-zora" zora.id
        "‘I'll hold it,’ Zora says. ‘I can stay where I hear the road and still raise my hand when Salma comes out.’ She points to the small tray beside the board. She would like her card there, writing up, so she can read it while she waits. You still have the marker; choosing has not passed it to her."
        "Zora chose to hold the marker herself."
        :after #("agree-signal") :group "signal-choice"
        :pattern "choose the waiting hand with ?thing")

      (Beat "card-on-tray" "card-on-tray" zora.id
        "Zora lifts her route card from the board and sets it writing side up on the small tray. She turns the tray so she can read the card from where she plans to stand. The board is clear again. ‘That gives my hands a rest,’ she says. The tray's edge keeps the card from sliding onto the paving."
        "Zora moved her route card onto the tray."
        :after #("choose-zora") :reveal #(#(card tray))
        :pattern "arrange the reading tray with ?thing")

      (Beat "show-zora" "show-zora" zora.id
        "You hold the marker at arm's length. Zora steps toward her waiting place and raises an empty hand beside it. Salma looks from the door and says she can see the green clearly there. ‘Good,’ Zora says. ‘I'll listen for the road call, and I'll watch for you too.’ You keep the marker until the handoff."
        "Zora and Salma found a visible place for the hand signal."
        :after #("card-on-tray") :carry #(marker.id)
        :pattern "show the waiting place to ?thing")

      (Beat "finish-zora" "finish-zora" zora.id
        "You put the marker into Zora's hand. She closes her fingers around its smooth edge, then lifts it once toward the stall door. Salma sees the green and gives a small wave. Zora settles beside the tray, with her route card where she can read it. ‘Now I can listen for both calls,’ she says."
        "You handed the marker to Zora."
        :after #("show-zora") :carry #(marker.id)
        :reveal #(#(marker.id zora.id))
        :pattern "hand the green marker to ?thing")

      (Beat "choose-vik" "choose-vik" vik.id
        "Zora looks along the road, then shakes her head. ‘I might need both hands for the card when the call comes.’ Vik offers to wait beside her and pass on Salma's words. Salma agrees to look for him with the green marker. You still hold it. Vik asks Zora where she wants the card while they wait."
        "Vik was chosen as the go-between."
        :after #("agree-signal") :group "signal-choice"
        :pattern "choose the waiting helper with ?thing")

      (Beat "card-at-curb" "card-at-curb" vik.id
        "At Zora's request, Vik lifts the card from the board and sets it writing side up on the clear curb patch. Zora stands close enough to reach it when the road call comes. Vik holds his boot beside the card's corner until she is ready. ‘Not on it,’ she says. ‘I still need to read that bit.’"
        "Vik moved the route card to Zora's curb patch."
        :after #("choose-vik") :reveal #(#(card patch))
        :pattern "settle the card at the curb with ?thing")

      (Beat "practice-call" "practice-call" salma.id
        "Salma tries the call from the door. ‘Vik, the cup is ready!’ Vik turns toward Zora and passes on the words. ‘That's the practice one,’ Zora says quickly, and all three laugh. You hold up the green marker while Salma looks. She can see Vik beside it from the door; he will take it only when you hand it over."
        "Salma and Vik tried passing a call to Zora."
        :after #("card-at-curb") :carry #(marker.id)
        :pattern "practice the outside call with ?thing")

      (Beat "finish-vik" "finish-vik" vik.id
        "You give the marker back to Vik. He holds the green oval where Salma can see it from the door, then stands beside Zora at the curb. Zora has both hands free to pick up her card when the road call comes. ‘I'll pass on her words just as she says them,’ Vik tells you. Salma raises a hand from the door."
        "You handed the marker to Vik for the wait."
        :after #("practice-call") :carry #(marker.id)
        :reveal #(#(marker.id vik.id))
        :pattern "hand the green marker back to ?thing")

      (Beat "ask-zora-road" "ask-zora-road" zora.id
        "‘The road call could come while I'm inside,’ Zora says. ‘I don't want someone to have to come looking for me at the counter.’ She taps her sleeve where the card caught. ‘I know the card is only paper. I just didn't expect it to move faster than I did.’ Her quick smile returns at that."
        "Zora explained why she wants to wait outside."
        :after #("return-card") :pattern "ask ?thing about the road call")

      (Beat "ask-salma-work" "ask-salma-work" salma.id
        "Salma points through the stall door. ‘I have a cup to finish, and I can't watch the road from there at the same time. I can come out when it's ready.’ She speaks softly, but Zora catches every word. ‘I'd rather know what a signal means than be quick and get it wrong,’ Salma adds."
        "Salma described the work behind her call."
        :after #("hear-difficulty") :pattern "ask ?thing about the cup")

      (Beat "ask-vik-marker" "ask-vik-marker" vik.id
        "‘That marker is for a place, not a message written on it,’ Vik says. He draws an oval in the air with one finger. ‘Today we can agree to use it to find the right person outside. The green helps Salma see it; the words we agree on do the rest.’ He smiles. ‘A plain face can be useful.’"
        "Vik explained the new use for the plain marker."
        :after #("suggest-marker") :pattern "ask ?thing about the plain marker")
     )
    :rooms [road.id turn.id]
    :cast {vik.id road.id salma.id road.id zora.id road.id}
    :props {marker.id shelf
            shelf turn.id
            card zora.id
            patch road.id
            board road.id
            tray road.id}
    :local {shelf (Entity "feature" "keeper shelf" #("shelf")
                    "A high shelf at Queue Turn, kept for the stall keeper.")
            card (Entity "feature" "route card" #("card")
                   "Zora's card has writing on one side and a blank side on the other.")
            patch (Entity "feature" "curb patch" #("patch")
                    "A clear patch of paving beside the low curb.")
            board (Entity "feature" "low board" #("board")
                    "A low board with a raised edge beside the stall.")
            tray (Entity "feature" "small tray" #("tray")
                   "A small tray with an edge that can hold a card.")}
    :fixtures [shelf card patch board tray]
    :open-holders {patch "on" board "on" tray "on"}
    :aliases {vik.id #("vik") salma.id #("salma") zora.id #("zora")
              marker.id #("marker" "green marker")}
    :answers {"where is the marker" marker-place
              "where is the route card" card-place
              "what is the signal" signal-plan
              "what did salma think the card meant" card-mistake
              "how will salma give word" call-state
              "who has permission to lend the marker" loan-state}
    :village v))

(setv common
  #("where is the route card"
    "catch the card with zora"
    "where is the route card"
    "where is the route card"
    "rescue the route card from card"
    "where is the route card"
    "where is the route card"
    "return the route card to zora"
    "where is the route card"
    "hear the door problem from salma"
    "where is the route card"
    "try the blank card with zora"
    "where is the route card"
    "hear what the card meant to salma"
    "work out a signal with vik"
    "where is the marker"
    "ask vik to fetch the marker"
    "where is the marker"
    "where is the marker"
    "accept the marker from vik"
    "where is the marker"
    "agree the green signal with salma"))

(setv walkthroughs
  {"finish-zora"
    (+ common
      #("choose the waiting hand with zora"
        "where is the route card"
        "arrange the reading tray with zora"
        "where is the route card"
        "show the waiting place to zora"
        "where is the marker"
        "hand the green marker to zora"
        "where is the marker"))
   "finish-vik"
    (+ common
      #("choose the waiting helper with vik"
        "where is the route card"
        "settle the card at the curb with vik"
        "where is the route card"
        "practice the outside call with salma"
        "where is the marker"
        "hand the green marker back to vik"
        "where is the marker"))})

(setv optional-walkthroughs
  {"finish-zora"
    (+ common
      #("ask zora about the road call"
        "ask salma about the cup"
        "ask vik about the plain marker"
        "what did salma think the card meant"
        "choose the waiting hand with zora"
        "where is the route card"
        "arrange the reading tray with zora"
        "where is the route card"
        "show the waiting place to zora"
        "where is the marker"
        "hand the green marker to zora"
        "where is the marker"))
   "finish-vik"
    (+ common
      #("choose the waiting helper with vik"
        "where is the route card"
        "settle the card at the curb with vik"
        "where is the route card"
        "ask zora about the road call"
        "ask salma about the cup"
        "ask vik about the plain marker"
        "practice the outside call with salma"
        "what is the signal"
        "where is the marker"
        "hand the green marker back to vik"
        "where is the marker"))})
