"An interruption gives Ott a new way to lead his rehearsal."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      ott (v.fact "ott-piper")
      eva (v.fact "eva-piper")
      osman (v.fact "osman-yildiz")
      road (v.fact "whitepath")
      home (v.fact "gorsewell-27-whitepath")
      shed (v.fact "whitepath-parcel-shed")
      ott-pronouns (get ott.fields "pronouns")
      eva-pronouns (get eva.fields "pronouns")
      home-access (get home.fields "access")
      road-access (road.attribute "access")
      tin "ott-rehearsal-tin"
      patch "ott-rehearsal-patch"
      edge "ott-rehearsal-edge"
      board "ott-rehearsal-board"
      tray "ott-rehearsal-tray"
      card "ott-rehearsal-card")

(assert (and (= ott-pronouns "he") (= eva-pronouns "she")))
(assert (= (get ott.fields "age") 5))
(assert (= (ott.one "parent") eva.id))
(assert (and (= road-access "open") (= home-access "family")))
(assert (shed.allowed? "manage" osman.id))

(setv entry-room road.id
      anchor-facts #("ott-piper" "eva-piper" "osman-yildiz" "whitepath"
                     "gorsewell-27-whitepath" "whitepath-parcel-shed"))

(defn things-place [w]
  (+ (at-item w tin) " " (at-item w board) " " (at-item w card)))

(defn ott-plan [w]
  (cond
    (in "edge-end" w.story)
      "Ott finished the verse with the board moved aside. He chose to keep the card in the tray."
    (in "card-end" w.story)
      "Ott finished the verse with a card signal. The board stayed between him and Osman."
    (in "choose-edge" w.story)
      "Ott chose to try moving the board. The choice itself did not move it."
    (in "choose-card" w.story)
      "Ott chose to try a card signal over the board. The choice itself did not move the card."
    (in "invite-ott" w.story)
      "Ott wants Osman to hear the small words without making him shout. He has not chosen a way yet."
    True
      "Ott is practising a verse, but he has not yet explained what he wants to try."))

(defn sound-state [w]
  (cond
    (in "tap-gap" w.story)
      "Osman tapped the tin in a gap after Ott's words. Earlier, his boot made it rattle over the verse."
    (in "trace-sound" w.story)
      "The tin rattled when Osman pushed it gently. Ott noticed that the sound covered a word."
    (in "nudge-tin" w.story)
      "Osman's boot sent the tin against the board and onto the patch. Its rattle interrupted Ott."
    True
      "A tin has fallen during the rehearsal. No one has pushed it gently with a boot yet."))

(defn view-state [w]
  (cond
    (in "shift-board" w.story)
      "The board was shifted to the edge patch, opening the view across the paving."
    (in "raise-card" w.story)
      "The board stayed in place. The visitor set the card on its top for Osman to see."
    (in "choose-card" w.story)
      "The board is still between Ott and Osman; the card signal has not been set up."
    (in "choose-edge" w.story)
      "The board is still between Ott and Osman; it has not been shifted yet."
    True
      "The broad board stands between Ott and Osman. Osman can hear some words but cannot see Ott clearly."))

(defn card-history [w]
  (cond
    (in "card-end" w.story)
      "The card was set on the board at the end of the card rehearsal."
    (in "edge-end" w.story)
      "The card was set in the tray at the end of the open-view rehearsal."
    (in "raise-card" w.story)
      "The visitor set the card on the board for the signal."
    (in "rest-card" w.story)
      "The visitor set the card in the tray after trying the open view."
    (in "offer-card" w.story)
      "Eva offered the card from the tray. It has a blue side and a white side."
    True
      "Eva has not offered a card yet."))

(setv story-type
  (connected-story
    "Ott and the Tin Between Words"
    road.id
    "Clatter! A little tin has fallen onto the paving on Whitepath, right in the middle of Ott's verse. Ott stops with one hand in the air. Eva is beside him; Osman is listening from the other side of a broad board propped on its edge. The board makes Ott hard to see, and his soft voice does not always carry across it. Osman puts out a boot toward the tin."
    "Help Ott find a way to finish his verse without losing its small words."
    {"edge-end" #("open-view" "The board is at the edge and Ott has an open view of his listener.")
     "card-end" #("card-signal" "The board remains in place and Ott has tried a signal above it.")}
    #(
      (Beat "hear-ott" "hear-ott" ott.id
        "Ott waits for the tin to stop moving. Then he says, very softly, ‘A bird on a wall, a bell in the air.’ His next word is lost as Osman shifts his boot. Ott's quick smile goes away. ‘I like that bit,’ he says. ‘It isn't the loud bit. Can you hear it from there?’ Eva leans toward him, listening."
        "Ott wants his listener to hear the quiet part."
        :pattern "hear the rehearsal with ?thing")

      (Beat "nudge-tin" "nudge-tin" osman.id
        "‘I'll get that out of your way,’ Osman says. He nudges the tin with his boot, thinking it will slide quietly. Instead it hits the board, rattles twice and rolls onto a clear patch. Ott starts his line again, but the rattle covers the last word. Osman lifts his foot. ‘Oh. That was a bad guess.’"
        "Osman pushed the tin gently onto the patch and heard it rattle."
        :after #("hear-ott")
        :reveal #(#(tin patch))
        :pattern "ask ?thing to nudge the tin")

      (Beat "trace-sound" "trace-sound" tin
        "You crouch beside the tin. Its loose lid rocks against the rim when you touch the edge, making a small bright click. Ott says, ‘That was the sound. Only it was bigger when it rolled.’ Osman had thought the tin would be quiet if he moved it with his boot. Now he keeps his foot still and listens to the lid settle."
        "The loose lid made the sound that covered Ott's word."
        :after #("nudge-tin")
        :pattern "trace the rattle at ?thing")

      (Beat "invite-ott" "invite-ott" ott.id
        "‘I don't want to shout the bird,’ Ott says. He tries the line once more, facing Eva, and lets the last word come out like a breath. Eva hears it. Across the board Osman catches only the first part. Ott looks at you through his wire glasses. ‘Could he know when the little word is coming?’"
        "Ott wants a listener to catch his quiet word."
        :after #("trace-sound")
        :pattern "invite ?thing to try the line")

      (Beat "offer-card" "offer-card" eva.id
        "Eva brings out a card, blue on one side and white on the other. She lays it in the low tray beside you. ‘You can use this,’ she says. ‘I brought it for Ott to point at, but it might do another job.’ Ott peers around the board at the blue corner. Osman stays where he is, ready to say what he can see."
        "Eva offered the two-sided card in the tray."
        :after #("invite-ott")
        :reveal #(#(card tray))
        :pattern "ask ?thing for the card")

      (Beat "test-card" "test-card" eva.id
        "You hold the card up. Eva turns it so the blue side faces Osman. ‘I can see the top,’ he calls, ‘but not your hand down there.’ You lower it and he loses sight of the blue. Ott stands on his toes, interested. The board is wide enough to hide a small movement, but its top is not very high."
        "The card can be seen above the board, not low behind it."
        :after #("offer-card")
        :carry #(card)
        :pattern "test the card with ?thing")

      (Beat "compare" "compare" osman.id
        "Osman puts his hands on his knees. ‘We could shift that board aside. Then I could watch Ott's face.’ Eva has another thought: the card could stand on top, where a pointing hand would be visible. Ott looks from the board to the card. ‘I want to choose,’ he says. Nothing has been moved for either plan yet."
        "Ott has two ways to make the quiet part easier to follow."
        :after #("test-card")
        :pattern "weigh the two ideas with ?thing")

      (Beat "choose-edge" "choose-edge" ott.id
        "Ott points toward the clear edge of the paving. ‘Let's move the board. I want to see Osman too.’ Eva checks that the edge patch leaves room for people to pass. Osman offers to watch the far end while you shift it. The board is still upright between them; Ott's pointing has not moved it."
        "Ott chose an open view; the board has not moved."
        :after #("compare")
        :group "rehearsal-choice"
        :pattern "choose the open view with ?thing")

      (Beat "shift-board" "shift-board" board
        "You take the near end of the board while Osman steadies the far end. Together you turn it and rest it on its edge at the clear patch, out of the way across the paving. Ott's whole face appears. He lifts both hands in surprise. ‘I can see your head with no hat!’ Osman laughs and rubs his fair hair."
        "The board was shifted to the edge patch."
        :after #("choose-edge")
        :reveal #(#(board edge))
        :pattern "shift ?thing toward the edge")

      (Beat "open-test" "open-test" osman.id
        "Osman stays where he was and watches Ott begin. This time he sees Ott draw breath before the little word. He hears it too, though it is still soft. ‘Air,’ he says, and Ott nods so hard that his curls move up and down. Eva asks for the line again, not louder. Ott gives it to her with a long pause after the bird."
        "Osman heard the word while watching Ott in the open view."
        :after #("shift-board")
        :pattern "listen across the paving with ?thing")

      (Beat "rest-card" "rest-card" card
        "You return the card to the low tray, blue side up. Ott can see it if he wants it, but he does not need to hold it for this try. He turns his hands into a little bird and lets it land on the rim of the tray. Eva follows the bird with her eyes. Osman waits for Ott to begin again."
        "The card was returned to the tray."
        :after #("open-test")
        :carry #(card)
        :reveal #(#(card tray))
        :pattern "rest ?thing in the tray")

      (Beat "edge-end" "edge-end" card
        "You set the card in the tray for Ott's last line. He makes his hand bird land beside it and says the words at his own pace. Osman catches ‘air’ and leaves a space before he answers. ‘I heard that one.’ Ott grins at him across the paving. Eva lets the small silence last before she claps."
        "Ott finished with the board aside and the card in the tray."
        :after #("rest-card")
        :reveal #(#(card tray))
        :pattern "finish the open view with ?thing")

      (Beat "choose-card" "choose-card" eva.id
        "Ott points to the top of the board. ‘Can the blue be up there?’ Eva agrees to try his idea. ‘A hand can point when the little word is coming,’ she says. Osman likes having something to watch from his side. The board has not moved, and you are still holding the card while they talk."
        "Ott chose to try a signal; the card has not been placed."
        :after #("compare")
        :group "rehearsal-choice"
        :pattern "choose the high signal with ?thing")

      (Beat "raise-card" "raise-card" card
        "You balance the card on the broad top of the board, with the blue side toward Osman. Ott reaches up and points beside it. From across the board Osman sees the tip of his finger appear next to the blue. ‘There you are,’ he says. Ott lowers his hand and the finger disappears. He tries it again, with a smile."
        "The card was placed on top of the board."
        :after #("choose-card")
        :carry #(card)
        :reveal #(#(card board))
        :pattern "raise ?thing onto the board")

      (Beat "tap-gap" "tap-gap" osman.id
        "Osman taps the lid of the tin once after Ott finishes a line. Click. This time the sound comes in the gap instead of over a word. Ott tries pointing at the card as he begins the next line; Osman waits through the quiet part before tapping again. ‘A space for the bird and a space for the bell,’ Eva says."
        "Osman tapped the tin in the gap after Ott's line."
        :after #("raise-card")
        :pattern "tap the gap with ?thing")

      (Beat "signal-test" "signal-test" ott.id
        "Ott begins behind the board. His finger appears above it as he reaches the small word. Osman leans forward, listens and says, ‘Air.’ Ott drops his hand with a laugh. ‘You got it!’ Eva asks him to try once more without hurrying. He takes a breath, gives the signal and lets the word come out as softly as before."
        "Ott used a raised finger to lead Osman to the quiet word."
        :after #("tap-gap")
        :pattern "follow the pointing hand with ?thing")

      (Beat "card-end" "card-end" card
        "You set the card on top of the board for the last line, blue toward Osman. Ott points beside it and says his verse. Osman waits for the small word; then his finger taps the tin, once, in the gap. Ott gives a little bow from his side of the board. Eva's clap comes after the click."
        "Ott finished with the card on the board and the tin used in a gap."
        :after #("signal-test")
        :reveal #(#(card board))
        :pattern "finish the high signal with ?thing")

      (Beat "words-detail" "words-detail" ott.id
        "Ott tells you why he likes the small word. ‘The bell is up there, but air is all around it. I want the air to sound small anyway.’ He tries making a circle with his hands and then makes it smaller. ‘Not a big bell,’ he says. ‘Just enough room for it to ring.’"
        "Ott explained how he imagines the quiet word."
        :after #("invite-ott")
        :pattern "ask ?thing about the small word")

      (Beat "card-detail" "card-detail" eva.id
        "Eva turns one palm upward. ‘Blue is easy for me to pick out against the board. White might be better against something dark.’ She does not claim that either side makes a sound. Ott likes having two sides to choose from, she says, because he can change his mind without needing a new card."
        "Eva explained the two sides of the card."
        :after #("offer-card")
        :pattern "ask ?thing about the colours")

      (Beat "distance-detail" "distance-detail" osman.id
        "‘I thought I was listening hard,’ Osman says. ‘But I was guessing the end of the line from the first words.’ He gives you a smile and looks sorry. ‘When the tin rattled, I found out I hadn't heard it at all.’ He likes driving a route he knows, he adds, but a verse can turn where he doesn't expect."
        "Osman admitted that he had guessed the end of the line."
        :after #("trace-sound")
        :pattern "ask ?thing about his guess")

      (Beat "rattle-detail" "rattle-detail" ott.id
        "Ott makes a quiet click with his tongue, then waits. ‘That can be the bell after the words,’ he says. He tries the click again too soon and puts a hand over his mouth. ‘No, the bird hasn't landed yet!’ Eva waits while he makes the little bird with his other hand and lets it settle."
        "Ott tried placing a click after his words."
        :after #("trace-sound")
        :pattern "ask ?thing about the click")
    )
    :rooms [road.id home.id shed.id]
    :closed [home.id shed.id]
    :cast {ott.id road.id eva.id road.id osman.id road.id}
    :props {tin road.id patch road.id edge road.id board road.id tray road.id card None}
    :local {
      tin (Entity "feature" "little tin" #("tin")
        "A little metal tin with a loose lid that clicks against its rim.")
      patch (Entity "feature" "clear patch" #("patch")
        "A clear patch of paving beside the rehearsal.")
      edge (Entity "feature" "edge patch" #("edge")
        "A clear patch at the edge of the paving, leaving room to pass.")
      board (Entity "feature" "broad board" #("board")
        "A broad board with a flat top, propped on its edge.")
      tray (Entity "feature" "low tray" #("tray")
        "A low tray with room for a card.")
      card (Entity "item" "listening card" #("card")
        "A card with one blue side and one white side.")}
    :fixtures [tin patch edge board tray]
    :open-holders {patch "on" edge "on" board "on" tray "in"}
    :aliases {ott.id #("ott") eva.id #("eva") osman.id #("osman")}
    :details {road.id "Whitepath has flat paving and a low curb. The rehearsal is outside."
              home.id "The Piper home stands beside Whitepath."
              shed.id "The parcel shed stands on Whitepath."}
    :answers {
      "where are the rehearsal things" things-place
      "where is the tin" (fn [w] (at-item w tin))
      "where is the board" (fn [w] (at-item w board))
      "where is the card" (fn [w] (at-item w card))
      "what does ott want" ott-plan
      "what happened to the sound" sound-state
      "what can osman see" view-state
      "what happened to the card" card-history}
    :village v))

(setv common
  #("hear the rehearsal with ott"
    "where are the rehearsal things?"
    "ask osman to nudge the tin"
    "where are the rehearsal things?"
    "trace the rattle at tin"
    "invite ott to try the line"
    "where are the rehearsal things?"
    "ask eva for the card"
    "where are the rehearsal things?"
    "where are the rehearsal things?"
    "take card"
    "where are the rehearsal things?"
    "test the card with eva"
    "weigh the two ideas with osman"))

(setv walkthroughs
  {"edge-end"
    (+ common
      #("choose the open view with ott"
        "where are the rehearsal things?"
        "shift board toward the edge"
        "where are the rehearsal things?"
        "listen across the paving with osman"
        "where are the rehearsal things?"
        "rest card in the tray"
        "where are the rehearsal things?"
        "where are the rehearsal things?"
        "finish the open view with card"
        "where are the rehearsal things?"))
   "card-end"
    (+ common
      #("choose the high signal with eva"
        "where are the rehearsal things?"
        "raise card onto the board"
        "where are the rehearsal things?"
        "tap the gap with osman"
        "follow the pointing hand with ott"
        "where are the rehearsal things?"
        "finish the high signal with card"
        "where are the rehearsal things?"))})

(setv optional-walkthroughs
  {"edge-end"
    (+ common
      #("ask ott about the small word"
        "ask eva about the colours"
        "ask osman about his guess"
        "ask ott about the click"
        "choose the open view with ott"
        "where are the rehearsal things?"
        "shift board toward the edge"
        "where are the rehearsal things?"
        "listen across the paving with osman"
        "where are the rehearsal things?"
        "rest card in the tray"
        "where are the rehearsal things?"
        "finish the open view with card"))
   "card-end"
    (+ common
      #("ask ott about the small word"
        "ask eva about the colours"
        "ask osman about his guess"
        "ask ott about the click"
        "choose the high signal with eva"
        "where are the rehearsal things?"
        "raise card onto the board"
        "where are the rehearsal things?"
        "tap the gap with osman"
        "follow the pointing hand with ott"
        "where are the rehearsal things?"
        "finish the high signal with card"))})
