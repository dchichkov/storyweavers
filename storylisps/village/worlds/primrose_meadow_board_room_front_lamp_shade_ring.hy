"An unexpected alarm and a small return trick on Low Meadow."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      ring (v.fact "meadow-board-room-front-lamp-shade-ring")
      hall (v.fact "meadow-board-room")
      lamp (v.fact "meadow-board-room-front-lamp")
      road (v.fact "low-meadow")
      farah (v.fact "farah-bakr")
      tariq (v.fact "tariq-bakr")
      sacha (v.fact "sacha-noel")
      tray "oval-trick-tray"
      note "oval-trick-note"
      slip "oval-trick-slip"
      loop "oval-trick-paper-loop")

(assert (= (ring.attribute "base") "steel"))
(assert (and (= (ring.one "owner") hall.id)
             (= (ring.one "kept-at") lamp.id)))
(assert (ring.allowed? "shift" farah.id))
(assert (and (= (get farah.fields "pronouns") "she")
             (= (get tariq.fields "pronouns") "he")
             (= (get sacha.fields "pronouns") "they")))
(assert (and (= (road.attribute "access") "open")
             (in "primrose-road" (road.targets "joins"))))

(setv entry-room road.id
      anchor-facts #("meadow-board-room-front-lamp-shade-ring"
                     "meadow-board-room" "meadow-board-room-front-lamp"
                     "low-meadow" "primrose-road"
                     "farah-bakr" "tariq-bakr" "sacha-noel"))

(defn ring-place [w]
  (at-item w ring.id))

(defn slip-place [w]
  (at-item w slip))

(defn loop-place [w]
  (at-item w loop))

(defn first-trick [w]
  (cond
    (in "tuck-slip" w.story)
      "Tariq meant the folded note for Farah. Sacha saw it first and thought the lamp ring was lost."
    (in "hear-tariq" w.story)
      "Tariq says he meant the note for Farah, but Sacha saw it first."
    (in "hear-sacha" w.story)
      "Sacha saw a note about a ring and thought the lamp ring was lost."
    True
      "Sacha has called out that the lamp ring has rolled away."))

(defn return-plan [w]
  (cond
    (in "choose-paper" w.story)
      "Sacha chose the paper loop for the tray."
    (in "choose-steel" w.story)
      "Sacha chose the lamp ring for the tray."
    (in "invite-tariq" w.story)
      "Tariq agreed to guess which ring goes on the tray while he faces away."
    (in "design-return" w.story)
      "Sacha wants Tariq to guess which ring goes on the tray."
    True
      "Sacha has not yet designed a return trick."))

(defn guess-state [w]
  (cond
    (in "guess-steel" w.story)
      "Tariq guessed paper. The lamp ring was on the tray."
    (in "guess-paper" w.story)
      "Tariq guessed the lamp ring. The paper loop was on the tray."
    (in "invite-tariq" w.story)
      "Tariq agreed to guess, but he has not guessed yet."
    True
      "Tariq has not agreed to a guessing game yet."))

(defn display-state [w]
  (cond
    (in "recover-ring" w.story)
      "Farah showed the lamp ring on the tray and then picked it up."
    (in "show-ring" w.story)
      "Farah has shown the lamp ring on the tray."
    True
      "Farah has not yet shown the lamp ring on the tray."))

(setv story-type
  (connected-story
    "The Ring That Ran Away"
    road.id
    "‘The lamp ring has rolled away!’ Sacha calls across Low Meadow. A folded note lies on a small tray by the path. Tariq goes very still; Farah closes one hand and looks from him to Sacha. The air smells of warm paving. Sacha points at the note. ‘It says to find a ring before Farah does.’"
    "Find out what happened, then help Sacha make a return trick for Tariq."
    {"steel-end" #("steel-on-tray"
                    "The dull steel ring rests on the tray. Tariq leans close for another look, while Sacha tries not to laugh.")
     "paper-end" #("paper-on-tray"
                    "The paper loop rests on the tray. Tariq holds it up with one finger, then sets it back beside the folded note.")}

    #((Beat "hear-sacha" "hear-sacha" sacha.id
       "Sacha taps the folded note. ‘I saw the words about a ring and thought of the one at the Front Lamp. I didn't see anything roll, though.’ Their voice is soft now. They had called to Farah before reading any more. Tariq's quick smile has gone; he keeps his hands in his pockets."
       "Sacha explains what they saw and what they assumed."
       :pattern "ask ?thing what happened")

      (Beat "hear-tariq" "hear-tariq" tariq.id
       "‘It was for Farah,’ Tariq says. ‘I wanted her to look for a ring that wasn't there. Then I'd show her the rest of the note.’ He glances at Sacha. ‘I thought she'd get here first. I didn't mean you to go looking.’ Sacha gives a short laugh. ‘I was ready to search the whole street.’"
       "Tariq admits that Sacha found his note first."
       :after #("hear-sacha")
       :pattern "ask ?thing who the note was for")

      (Beat "unfold-note" "unfold-note" note
       "You open the folded sheet. A small slip slides from between its folds onto the tray, with a few words turned toward you. Tariq reaches out, then stops. ‘You can read that bit,’ he says, ‘but I want to keep it afterward.’ Sacha bends close without touching it. Farah waits, her hand still closed."
       "A small slip is briefly visible on the tray."
       :after #("hear-tariq")
       :reveal #(#(slip tray))
       :pattern "unfold the ?thing")

      (Beat "tuck-slip" "tuck-slip" tariq.id
       "Tariq picks up the little slip and tucks it into his pocket. ‘That was the part I was going to show Farah after she'd looked,’ he says. He folds the larger sheet again and leaves it on the tray. Sacha looks at him. ‘You nearly had me on my knees by the curb.’"
       "Tariq puts the small slip in his pocket."
       :after #("unfold-note")
       :reveal #(#(slip tariq.id))
       :pattern "ask ?thing to keep the slip")

      (Beat "show-ring" "show-ring" farah.id
       "Farah opens her hand and sets the lamp ring on the tray. The small steel oval is gray and dull, with a round edge. ‘I shifted it from the high shelf to have a look in the daylight,’ she says. Sacha lets out a breath. ‘I thought it was somewhere under my feet.’"
       "Farah shows the actual lamp ring on the tray."
       :after #("tuck-slip")
       :reveal #(#(ring.id tray))
       :pattern "ask ?thing to show the lamp ring")

      (Beat "recover-ring" "recover-ring" farah.id
       "Farah lifts the ring from the tray and holds it again. ‘There. Nobody had to chase it down the street.’ She smiles at Sacha, who smiles back, though their face is warm. Tariq looks at the clear space beside his note. ‘I could have put my name on the outside,’ he says."
       "Farah picks up the lamp ring from the tray."
       :after #("show-ring")
       :reveal #(#(ring.id farah.id))
       :pattern "ask ?thing to lift the ring")

      (Beat "design-return" "design-return" sacha.id
       "Sacha takes a strip of gray paper, joins its ends, and holds up a small oval loop. ‘My turn,’ they say. ‘Tariq can face away while we put one ring on the tray. Then he can guess which one it is.’ Farah turns her hand over. ‘Mine is steel. Yours won't make a sound.’"
       "Sacha makes a paper loop and proposes a guessing game."
       :after #("recover-ring")
       :reveal #(#(loop sacha.id))
       :pattern "ask ?thing to design a return trick")

      (Beat "invite-tariq" "invite-tariq" tariq.id
       "You invite Tariq to play. He looks at Sacha's paper loop and then at Farah's hand. ‘One guess, before I turn around?’ Sacha nods. ‘You know both choices, and nothing is lost this time.’ Tariq turns his back to the tray. ‘All right. Don't tell me which one you choose.’"
       "Tariq agrees to guess while facing away."
       :after #("design-return")
       :pattern "invite ?thing to guess")

      (Beat "choose-steel" "choose-steel" sacha.id
       "You point to Farah's closed hand. Sacha nods: the lamp ring will go on the tray. ‘I'll keep my paper one,’ they whisper. Farah waits for a clear word before moving anything. Tariq faces the other way, looking at the paving. ‘I can hear you whispering,’ he says, ‘but I can't hear what.’"
       "The lamp ring is chosen; it has not moved."
       :after #("invite-tariq")
       :group "ring-choice"
       :pattern "choose the steel ring with ?thing")

      (Beat "place-steel" "place-steel" farah.id
       "You ask Farah to set down the chosen ring. She lays the steel oval beside the folded note, and it makes a small sound against the tray. Sacha holds the paper loop out of Tariq's sight. He raises a hand but keeps facing away. ‘Was that the ring, or did someone tap the tray?’"
       "Farah places the lamp ring on the tray."
       :after #("choose-steel")
       :reveal #(#(ring.id tray))
       :pattern "ask ?thing to place the steel ring")

      (Beat "guess-steel" "guess-steel" tariq.id
       "‘Paper,’ Tariq says. ‘That sound was too easy. Sacha tapped the tray to make me think it was steel.’ Sacha presses their lips together. Farah looks at the ring but says nothing. Tariq keeps his back turned for one more breath. ‘I'm not changing my answer just because you're quiet.’"
       "Tariq guesses paper while the steel ring is on the tray."
       :after #("place-steel")
       :pattern "ask ?thing for the steel game guess")

      (Beat "steel-end" "finish-steel" tariq.id
       "You tell Tariq he can turn around. He sees the steel ring and puts both hands over his face. ‘You didn't tap the tray at all!’ Sacha laughs. ‘You gave me a much better idea than I had.’ Farah touches the edge of the tray. ‘And this time the ring really is here.’"
       "Tariq sees the steel ring after guessing paper."
       :after #("guess-steel")
       :pattern "show ?thing the steel answer")

      (Beat "choose-paper" "choose-paper" sacha.id
       "You point to Sacha's paper loop. They nod: that will be the ring on the tray. Farah keeps the steel ring in her hand, and Sacha has not set down the loop yet. Tariq faces away, with his hands behind his back. ‘You can stop whispering,’ he says. ‘I still can't see.’"
       "The paper loop is chosen; it has not moved."
       :after #("invite-tariq")
       :group "ring-choice"
       :pattern "choose the paper loop with ?thing")

      (Beat "place-paper" "place-paper" sacha.id
       "You ask Sacha to place the loop. They lower it beside the folded note, so lightly that Tariq hears nothing. Farah closes her hand around the steel ring. A breeze lifts one corner of the note, then lets it fall. ‘That's not fair,’ Tariq says. ‘Even the paper is making sounds now.’"
       "Sacha places the paper loop on the tray."
       :after #("choose-paper")
       :reveal #(#(loop tray))
       :pattern "ask ?thing to place the paper loop")

      (Beat "guess-paper" "guess-paper" tariq.id
       "‘The lamp ring,’ Tariq says. ‘You're all being quiet because you think I'll expect the paper.’ Sacha looks at Farah, who looks surprised. Tariq stays where he is, facing the street. ‘I know you can hear me thinking,’ he says. ‘That doesn't mean you can make me guess again.’"
       "Tariq guesses the lamp ring while the paper loop is on the tray."
       :after #("place-paper")
       :pattern "ask ?thing for the paper game guess")

      (Beat "paper-end" "finish-paper" tariq.id
       "You tell Tariq to turn around. He sees the paper loop and bends close. ‘I thought you'd want me to say paper,’ he says. Sacha grins. ‘I did want you to say something.’ Farah opens her hand just enough for him to see the steel ring, then closes it again."
       "Tariq sees the paper loop after guessing steel."
       :after #("guess-paper")
       :pattern "show ?thing the paper answer")

      (Beat "ask-about-slip" "ask-about-slip" tariq.id
       "‘I folded the small slip inside so Farah wouldn't see it at once,’ Tariq says. ‘I should have thought about who else might read the outside.’ He rubs a thumb along the fold in the larger note. ‘Sacha was very quick. I was still waiting for Farah when I heard them call.’"
       "Tariq explains why he hid the small slip."
       :after #("tuck-slip")
       :pattern "ask ?thing about the small slip")

      (Beat "ask-about-lamp" "ask-about-lamp" farah.id
       "Farah points toward the Board Room. ‘The ring is kept at the Front Lamp, on a high shelf. I wanted a good look at it, so I shifted it into the daylight.’ She smiles. ‘I didn't expect a search to start while it was in my hand. Sacha's face when I opened it!’"
       "Farah explains why she shifted the ring outside."
       :after #("recover-ring")
       :pattern "ask ?thing about the front lamp"))

    :rooms [road.id "primrose-road"]
    :cast {farah.id road.id tariq.id road.id sacha.id road.id}
    :props {ring.id farah.id
            tray road.id
            note tray
            slip None
            loop None}
    :local {tray (Entity "feature" "the small tray" #("tray")
                    "A small tray stands beside the public path.")
            note (Entity "feature" "the folded note" #("note")
                    "A sheet of paper has a fold across its middle.")
            slip (Entity "feature" "the small slip" #("slip")
                    "The small slip says, ‘For Farah, from Tariq,’ in careful writing.")
            loop (Entity "feature" "the paper loop" #("paper loop")
                    "A strip of gray paper has been joined into a small oval loop.")}
    :details {ring.id "A small, dull gray steel ring, oval and plain on both sides."}
    :aliases {farah.id #("farah")
              tariq.id #("tariq")
              sacha.id #("sacha")
              ring.id #("lamp ring" "steel ring")}
    :fixtures [ring.id tray note slip loop]
    :open-holders {tray "on"}
    :answers {"where is the lamp ring" ring-place
              "where is the small slip" slip-place
              "where is the paper loop" loop-place
              "what was the first trick" first-trick
              "what is the return trick" return-plan
              "what did tariq guess" guess-state
              "what did farah show" display-state}
    :village v))

(setv common
  #("ask sacha what happened"
    "ask tariq who the note was for"
    "unfold the note"
    "ask tariq to keep the slip"
    "ask farah to show the lamp ring"
    "ask farah to lift the ring"
    "ask sacha to design a return trick"
    "invite tariq to guess"))

(setv walkthroughs
  {"steel-end"
    (+ common
       #("choose the steel ring with sacha"
         "ask farah to place the steel ring"
         "ask tariq for the steel game guess"
         "show tariq the steel answer"))
   "paper-end"
    (+ common
       #("choose the paper loop with sacha"
         "ask sacha to place the paper loop"
         "ask tariq for the paper game guess"
         "show tariq the paper answer"))})

(setv longer-common
  #("ask sacha what happened"
    "ask tariq who the note was for"
    "unfold the note"
    "examine the small slip"
    "ask tariq to keep the slip"
    "ask tariq about the small slip"
    "go to primrose road"
    "go to low meadow"
    "ask farah to show the lamp ring"
    "ask farah to lift the ring"
    "ask farah about the front lamp"
    "ask sacha to design a return trick"
    "invite tariq to guess"))

(setv optional-walkthroughs
  {"steel-end"
    (+ longer-common
       #("choose the steel ring with sacha"
         "ask farah to place the steel ring"
         "ask tariq for the steel game guess"
         "show tariq the steel answer"))
   "paper-end"
    (+ longer-common
       #("choose the paper loop with sacha"
         "ask sacha to place the paper loop"
         "ask tariq for the paper game guess"
         "show tariq the paper answer"))})
