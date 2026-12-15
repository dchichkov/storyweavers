"Two taps beside the satchel."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      satchel (v.fact "moss-dan-satchel")
      moss (v.fact "moss-dan")
      tom (v.fact "tom-soto")
      home (v.fact "maplefold-23-red-sill")
      street (v.fact "red-sill")
      road (v.fact "maple-drive")
      moss-pronouns (get moss.fields "pronouns")
      tom-pronouns (get tom.fields "pronouns")
      street-access (street.attribute "access")
      tray "moss-round-tray"
      hook "moss-round-hook"
      tin "moss-round-tin"
      card "moss-round-card")

(assert (= (satchel.one "owner") moss.id))
(assert (satchel.allowed? "shift" moss.id))
(assert (= (satchel.attribute "base") "cloth"))
(assert (and (= moss-pronouns "they") (= tom-pronouns "he")
             (in tom.id (moss.targets "neighbor"))))
(assert (and (= street-access "open") (= (get home.fields "access") "family")
             (in road.id (street.targets "joins"))))

(setv entry-room street.id
      anchor-facts #("moss-dan-satchel" "moss-dan" "tom-soto"
                     "maplefold-23-red-sill" "red-sill" "maple-drive"))

(defn satchel-place [w] (at-item w satchel.id))
(defn card-place [w] (at-item w card))

(defn clue-state [w]
  (cond
    (in "fold-card" w.story)
      "Moss holds the folded card. Earlier, its face showed two short lines."
    (in "read-card" w.story)
      "The card is face up on the tray. You read two short lines on it."
    (in "show-card" w.story)
      "The card is face up on the tray. Its two short lines are visible."
    True "Moss has not shown the card yet."))

(defn listener-state [w]
  (if (in "switch-roles" w.story)
    "Tom is the caller now. Moss turned away to listen."
    "Tom is listening with his back turned. Moss is making the sounds."))

(defn sound-state [w]
  (cond
    (in "signal-count" w.story)
      "You told Tom about the two lines. He made two short taps for Moss."
    (in "guess-sound" w.story)
      "Tom guessed one tap after the clatter. The card showed two lines."
    (in "hear-tom" w.story)
      "Tom heard a clatter and a tap, but was not sure what came after it."
    True "Tom has not yet said what he heard."))

(defn choice-state [w]
  (cond
    (in "hang-satchel" w.story) "You hung the satchel on the small hook."
    (in "return-satchel" w.story) "You returned the satchel to Moss's hand."
    (in "choose-hook" w.story) "Moss chose the hook. The satchel is still on the tray."
    (in "choose-hand" w.story) "Moss chose to hold the satchel. It is still on the tray."
    (in "offer-move" w.story) "Moss has offered the hook or their hand."
    True "Moss has not yet chosen where the satchel should go."))

(setv story-type
  (connected-story
    "Two Taps Beside Moss's Satchel"
    street.id
    "A tin clatters on Red Sill. Moss catches it against their gray satchel, and two little taps follow. Tom has his back turned for a sound game; he lifts one finger, then stops. ‘Was that one, or was the tin still moving?’ A small tray and a wooden stand are beside them on the public path."
    "Help Tom and Moss finish their sound round, then move Moss's satchel where they choose."
    {"hook-end" #("satchel-on-hook" "The satchel hangs on the hook while the tin rests on the tray.")
     "hand-end" #("satchel-in-hand" "Moss holds their satchel while the tin rests on the tray.")}
    #((Beat "hear-tom" "hear-tom" tom.id
       "Tom keeps his back to Moss, his head tipped toward the tin. ‘I heard the big clatter. Then I heard a tap, and perhaps another. The first noise was so loud.’ He holds up one finger, then curls it down again. Moss smiles but doesn't tell him the answer. The tin gives one last small rattle against their satchel."
       "Tom heard the clatter but was unsure of the taps."
       :pattern "listen to ?thing describe the sound")
      (Beat "settle-satchel" "settle-satchel" moss.id
       "Moss steadies the tin and sets their satchel on the tray. The gray cloth makes a soft sound against the wood. ‘That was not the start I planned,’ they say. Tom laughs without turning around. The satchel's round edge no longer presses against the tin, and there is room beside it for the little card Moss has been holding."
       "Moss placed their satchel on the tray."
       :after #("hear-tom") :reveal #(#(satchel.id tray))
       :pattern "steady the tray with ?thing")
      (Beat "show-card" "show-card" moss.id
       "Moss lays a small card face up on the tray beside the satchel. Two short lines are drawn on it. ‘That's the sound I meant to make,’ they say quietly to you. Tom is still facing away, so he can hear the words but cannot see the card. Moss keeps a finger at its corner as a breeze lifts the other edge."
       "Moss showed the sound card on the tray."
       :after #("settle-satchel") :reveal #(#(card tray))
       :pattern "ask ?thing to show the clue")
      (Beat "read-card" "read-card" card
       "You lean over the tray. The card has two short black lines, side by side. There is no word under them. Moss points from one line to the other and gives the tin two gentle taps with a finger, too softly for Tom to hear over the passing steps. ‘Keep that in mind,’ they say. Tom waits, looking down the street."
       "You saw two lines on the card."
       :after #("show-card") :pattern "read the lines on ?thing")
      (Beat "fold-card" "fold-card" moss.id
       "Moss folds the card in half and holds it against their palm. Its lines disappear inside the fold. ‘Now tell us what you heard, Tom. Don't turn round yet.’ He rubs his chin. You can remember the lines, but the card is no longer lying open for you to inspect. The tray holds the satchel and the little tin."
       "Moss folded and holds the card."
       :after #("read-card") :reveal #(#(card moss.id))
       :pattern "ask ?thing to fold the clue")
      (Beat "guess-sound" "guess-sound" tom.id
       "‘One tap,’ Tom says at last. Moss raises an eyebrow, and he hears their small laugh. ‘Oh. Was the clatter hiding something?’ He turns his head toward their voices but doesn't look at the folded card. His answer was a guess, not a count he could check. Moss suggests that he make the next sound and let them listen."
       "Tom guessed one tap after the clatter."
       :after #("fold-card") :pattern "invite ?thing to guess")
      (Beat "switch-roles" "switch-roles" moss.id
       "Moss turns to face the other way, still holding the folded card. Tom comes round to the tray. ‘My turn to make the noise?’ he asks. ‘Yes,’ says Moss. ‘I want to hear it without seeing your hand.’ Tom looks at you rather than opening the card. He needs to know what was on it before he can give the sound another try."
       "Moss became the listener and Tom became the caller."
       :after #("guess-sound") :pattern "change the listener with ?thing")
      (Beat "signal-count" "signal-count" tom.id
       "You tell Tom there were two short lines on the card. He taps the tin twice, with a little space between the sounds. Moss holds up two fingers without turning. ‘Two!’ they say. Tom grins. ‘I missed the second one before. The clatter got in the way.’ This time the two clear taps ring out over the soft steps on Red Sill."
       "You gave Tom the count and he made two taps."
       :after #("switch-roles") :pattern "signal the count to ?thing")
      (Beat "offer-move" "offer-move" moss.id
       "Moss turns back to the tray. ‘I'd like my satchel off the tray before the tin rolls again. Could you move it for me?’ They point to the small hook on the stand, then hold out a hand. ‘Either there, or back to me. Let me choose first.’ Tom catches the tin before it reaches the tray's edge."
       "Moss asked you to move their satchel after they choose."
       :after #("signal-count") :pattern "offer to move the satchel for ?thing")
      (Beat "choose-hook" "choose-hook" moss.id
       "Moss studies the hook and smiles. ‘There, please. I want both hands free for the tin.’ They point to the hook again, then draw their hand back. The satchel remains on the tray; pointing has not moved it. Tom holds the tin still and gives you room beside the stand. Moss watches the round edge of the gray bag."
       "Moss chose the hook; the satchel remains on the tray."
       :after #("offer-move") :group "satchel-choice"
       :pattern "choose the hook with ?thing")
      (Beat "hang-satchel" "hang-satchel" satchel.id
       "You lift the light cloth satchel from the tray and hang it on the small hook Moss pointed to. Its gray side settles against the wooden stand. Moss touches the handle to see that it is resting there, then takes their hand away. The space beside the tin is clear. ‘Good,’ they say. ‘Now I can catch that tin with both hands.’"
       "You moved Moss's satchel from the tray to the hook."
       :after #("choose-hook") :reveal #(#(satchel.id hook))
       :pattern "hang ?thing on the hook")
      (Beat "hook-taps" "hook-taps" tom.id
       "Tom sets the tin flat on the cleared tray and taps it twice. Moss catches it with both hands when it starts to turn. ‘That sounds better than the first clatter,’ he says. The satchel stays on the hook, away from the tin. Moss tries the two taps in return, then lets the sound fade before they lift the tin again."
       "Tom tried two taps with the satchel on the hook."
       :after #("hang-satchel") :pattern "try the clear tray with ?thing")
      (Beat "hook-end" "hook-end" moss.id
       "Moss rests the tin back on the tray and looks at the satchel hanging beside them. ‘I'll leave it there while we have another round,’ they say. Tom offers to turn away again, though he asks for a moment to listen to the street first. Moss waits, both hands free, and the tin stays quiet between them."
       "Moss left the satchel on the hook for another round."
       :after #("hook-taps") :pattern "finish the hook round with ?thing")
      (Beat "choose-hand" "choose-hand" moss.id
       "Moss holds out their hand. ‘Back to me, please. I'd rather keep it close while we play.’ They leave the satchel on the tray for you to reach; the choice has not moved it. Tom holds the tin steady, watching the space between it and the bag. Moss keeps the folded card in their other hand."
       "Moss chose to hold the satchel; it remains on the tray."
       :after #("offer-move") :group "satchel-choice"
       :pattern "choose the hand with ?thing")
      (Beat "return-satchel" "return-satchel" satchel.id
       "You lift the satchel from the tray and pass its handle to Moss. They take it in their free hand and hold it close to their side. The tin has the tray to itself. ‘Thank you,’ Moss says. The folded card is still in their other hand; they tuck it against the satchel's handle so it doesn't come open."
       "You returned the satchel to Moss's hand."
       :after #("choose-hand") :reveal #(#(satchel.id moss.id))
       :pattern "return ?thing to moss")
      (Beat "hand-taps" "hand-taps" tom.id
       "Tom taps the tin twice on the clear tray. Moss cannot catch it with a free hand this time, so Tom keeps a finger against its rim. ‘Two, and no clatter,’ Moss says. They lift the satchel a little as they speak, keeping the folded card against its handle. Tom lets the tin settle flat before he takes his finger away."
       "Tom steadied the tin while Moss held the satchel."
       :after #("return-satchel") :pattern "try the held bag round with ?thing")
      (Beat "hand-end" "hand-end" moss.id
       "Moss keeps the satchel in their hand and asks Tom for another sound. He runs a finger around the rim of the tin, making a quiet note, and Moss tilts their head. ‘That's not a tap,’ they say. ‘No,’ Tom answers, ‘but you heard it.’ The folded card stays against the handle while they begin the new round."
       "Moss kept the satchel in hand for another round."
       :after #("hand-taps") :pattern "finish the hand round with ?thing")
      (Beat "crash-detail" "crash-detail" tom.id
       "Tom taps his ear lightly. ‘That first clatter filled my head. I thought I heard the tin again, but I couldn't tell if it was a second tap or the end of the first noise.’ He shakes his head. ‘A quiet sound after a loud one is harder for me to count than I thought.’ Moss waits for him to finish."
       "Tom described why the first sound was hard to count."
       :after #("hear-tom") :pattern "ask ?thing about the clatter")
      (Beat "cloth-detail" "cloth-detail" moss.id
       "‘It came from my hook at home. I brought it out with me,’ Moss says of the satchel. The bag is light, with a plain gray cloth face and a round edge. ‘I like the firm handle. Today it also caught a tin, though that wasn't what I brought it for.’ Their quick smile returns."
       "Moss described their cloth satchel."
       :after #("settle-satchel") :pattern "ask ?thing about the cloth bag")
      (Beat "count-detail" "count-detail" tom.id
       "‘You told me two lines, and I made two taps,’ Tom says. ‘That was different from my first guess. I had only the sound then, and the clatter covered part of it.’ He makes a small space between two fingers to show the pause he used. ‘That little space helped me keep the taps apart, too.’"
       "Tom compared his guess with the two taps he made."
       :after #("signal-count") :pattern "ask ?thing about the two taps")
      (Beat "listener-detail" "listener-detail" moss.id
       "‘When we changed places, I turned away and let Tom make the sound,’ Moss says. ‘I wanted to hear the space between the taps rather than watch his hand.’ They hold up two fingers. ‘I wanted to turn back as soon as he began. Waiting for the second sound was the interesting part for me.’"
       "Moss described listening after the change."
       :after #("signal-count") :pattern "ask ?thing about listening"))
    :rooms [street.id road.id home.id]
    :closed [home.id]
    :cast {moss.id street.id tom.id street.id}
    :props {satchel.id moss.id tray street.id hook street.id tin tray card None}
    :local {tray (Entity "feature" "the small tray" #("tray")
                        "A small wooden tray with room for the tin.")
            hook (Entity "feature" "the small hook" #("hook")
                        "A small hook on a wooden stand beside the tray.")
            tin (Entity "feature" "the little tin" #("tin")
                       "A little tin that makes a clear sound when tapped.")
            card (Entity "feature" "the clue card" #("card")
                        "A small card with two short black lines.")}
    :details {satchel.id "Moss's cloth satchel is a gray between light and dark, with a plain face and a round edge."}
    :aliases {moss.id #("moss") tom.id #("tom") satchel.id #("satchel")}
    :fixtures [satchel.id tray hook tin card]
    :open-holders {tray "on" hook "on"}
    :answers {"where is moss satchel" satchel-place
              "where is the clue card" card-place
              "what is on the clue card" clue-state
              "who is listening" listener-state
              "what did tom hear" sound-state
              "what did moss choose" choice-state}
    :village v))

(setv common
  #("listen to tom describe the sound"
    "where is moss satchel"
    "where is the clue card"
    "steady the tray with moss"
    "where is moss satchel"
    "ask moss to show the clue"
    "where is the clue card"
    "read the lines on card"
    "what is on the clue card"
    "ask moss to fold the clue"
    "where is the clue card"
    "what is on the clue card"
    "invite tom to guess"
    "change the listener with moss"
    "who is listening"
    "signal the count to tom"
    "offer to move the satchel for moss"
    "where is moss satchel"))

(setv walkthroughs
  {"hook-end"
    (+ common #("choose the hook with moss"
                "where is moss satchel"
                "hang satchel on the hook"
                "where is moss satchel"
                "try the clear tray with tom"
                "finish the hook round with moss"))
   "hand-end"
    (+ common #("choose the hand with moss"
                "where is moss satchel"
                "return satchel to moss"
                "where is moss satchel"
                "try the held bag round with tom"
                "finish the hand round with moss"))})

(setv optional-walkthroughs
  {"hook-end"
    (+ common #("ask tom about the clatter"
                "ask moss about the cloth bag"
                "ask tom about the two taps"
                "ask moss about listening"
                "go to maple drive"
                "go to red sill"
                "choose the hook with moss"
                "hang satchel on the hook"
                "where is moss satchel"
                "try the clear tray with tom"
                "finish the hook round with moss"))
   "hand-end"
    (+ common #("ask tom about the clatter"
                "ask moss about the cloth bag"
                "ask tom about the two taps"
                "ask moss about listening"
                "choose the hand with moss"
                "return satchel to moss"
                "where is moss satchel"
                "try the held bag round with tom"
                "finish the hand round with moss"))})
