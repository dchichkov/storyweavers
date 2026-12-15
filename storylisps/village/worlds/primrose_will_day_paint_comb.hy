"A sound game with Will's paint comb."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      comb (v.fact "will-day-paint-comb")
      will (v.fact "will-day")
      tari (v.fact "tari-day")
      dian (v.fact "dian-webb")
      home (v.fact "primrose-27-rose-bend")
      street (v.fact "rose-bend")
      road (v.fact "primrose-road"))

(assert (and (= (comb.one "owner") will.id)
             (= (comb.attribute "base") "steel")))
(assert (and (comb.allowed? "shift" will.id)
             (comb.allowed? "lend" will.id)))
(assert (and (= (get will.fields "pronouns") "he")
             (= (get tari.fields "pronouns") "he")
             (= (get dian.fields "pronouns") "she")))
(assert (= (get home.fields "access") "family"))
(assert (in road.id (street.targets "joins")))

(setv entry-room street.id
      anchor-facts #("will-day-paint-comb" "will-day" "tari-day"
                     "dian-webb" "primrose-27-rose-bend"
                     "rose-bend" "primrose-road")
      card "paint-sound-card"
      board "paint-sound-board"
      brush "paint-sound-brush"
      rail "paint-sound-rail"
      tray "paint-sound-tray")

(defn card-place [w]
  (at-item w card))

(defn comb-place [w]
  (at-item w comb.id))

(defn listener [w]
  (cond
    (in "switch" w.story)
      "Dian is listening with her face turned away. Tari has changed from listener to caller."
    (in "turn-away" w.story)
      "Tari is listening with his face turned away. Dian can see the brush."
    True
      "Nobody has turned away yet. Tari wants to try listening first."))

(defn tari-heard [w]
  (cond
    (in "retry" w.story)
      "Tari first heard two catches in one stroke and called two. On the slower try he heard one stroke."
    (in "guess" w.story)
      "Tari called two after hearing two catches. Will made one stroke, not two."
    (in "stroke" w.story)
      "Will has made one stroke. Tari has not called his answer yet."
    True
      "Tari has not yet heard the first stroke of the round."))

(defn dian-heard [w]
  (cond
    (in "gap-test" w.story)
      "Dian missed the second close tap, then heard both taps when Tari left a gap."
    (in "dot-heard" w.story)
      "Dian heard only one of the two close taps. They have not tried a gap yet."
    (in "dot-sound" w.story)
      "Will has made two close taps. Dian has not yet said what she heard."
    (in "line-heard" w.story)
      "Dian heard one long sound. She also noticed that there was no gap in which to speak."
    (in "line-sound" w.story)
      "Will has made the long sound. Dian has not yet said what she heard."
    True
      "Dian has not yet listened to the new cue."))

(defn card-face [w]
  (cond
    (in "place-dots" w.story)
      "The two dots face up on the tray."
    (in "place-line" w.story)
      "The long line faces out on the rail."
    (in "choose-dots" w.story)
      "Tari has chosen the dots. The card has not been moved for that choice yet."
    (in "choose-line" w.story)
      "Tari has chosen the line. The card has not been moved for that choice yet."
    (in "rescue" w.story)
      "The card is on the board with its long line showing. Two dots are on its other side."
    True
      "The card is on the pavement. It has a long line on one side and two dots on the other."))

(defn round-plan [w]
  (cond
    (in "gap-test" w.story)
      "Tari's two-dot cue now has a gap between taps, after Dian missed the second close tap."
    (in "dot-sound" w.story)
      "Tari has called for two close taps. The dots are on the tray."
    (in "place-dots" w.story)
      "The dots are up on the tray, ready for Tari to call two taps."
    (in "choose-dots" w.story)
      "Tari chose the dots, but the card is still on the board."
    (in "line-sound" w.story)
      "Tari has called for one long sound. The line is on the rail."
    (in "place-line" w.story)
      "The line is on the rail, ready for Tari to call one long sound."
    (in "choose-line" w.story)
      "Tari chose the line, but the card is still on the board."
    (in "plans" w.story)
      "Tari has offered a long sound or two short taps. Neither has been chosen."
    True
      "Tari wants a sound round, but the next cue has not been chosen."))

(setv story-type
  (connected-story
    "The Comb with Two Catches"
    street.id
    "A card skips across Rose Bend and lands at your feet. Will holds a small steel paint comb above a brush; Tari has just called ‘Two!’ before anyone has made a sound. Dian laughs, then puts a hand over her mouth. ‘That was only the card,’ she says. Tari wants to play a round by sound, and Will wants to finish cleaning his brush."
    "Help the three make a sound cue that a listener can answer."
    {"line-end" #("long-cue" "The line stays on the rail for a long, clear sound.")
     "dots-end" #("two-tap-cue" "The dots stay on the tray for two taps with a gap.")}

    #((Beat "rescue" "rescue-card" tari.id
       "Tari reaches for the card, but a little air sends it against your shoe. You lift it from the pavement and set it on the sound board, with the long line showing. ‘Thank you,’ he says. ‘There are two dots on the other side. I want a game where the listener can't see which side we use.’ Will keeps his comb above the brush."
       "You moved the card from the pavement to the board."
       :reveal #(#(card board))
       :pattern "rescue the card with ?thing")

      (Beat "explain" "explain-round" will.id
       "Will holds up the steel comb. ‘I use this to clean my brush. Listen to what happens when it goes through the bristles.’ He draws it through once, before the round begins. A dry rasp catches twice. ‘One pull, two little catches,’ he says. Dian leans closer. Tari asks not to be told the answer once he turns away."
       "Will showed how one pull can make two catches."
       :after #("rescue")
       :pattern "hear the comb with ?thing")

      (Beat "turn-away" "begin-listening" tari.id
       "Tari turns his back to the board and folds his arms. ‘I can hear you. I can't see your hands,’ he says. He wants to count the movements, not the little catches in the sound. Dian watches the brush from beside him. Will holds the comb ready, with the brush resting on the board, and waits for your signal."
       "Tari became the first listener."
       :after #("explain")
       :pattern "start the round with ?thing")

      (Beat "stroke" "signal-stroke" will.id
       "At your signal, Will draws the comb through the brush in one pull. Rasp, tick: the bristles catch twice before the sound stops. He keeps the comb in his own hand and leaves the brush on the board. Tari's head tilts. Dian opens her mouth, then catches herself; she wants Tari to make his own call before she says what she saw."
       "Will made one pull with two audible catches."
       :after #("turn-away")
       :pattern "signal the first pull to ?thing")

      (Beat "guess" "invite-guess" tari.id
       "‘Two pulls,’ Tari says. Dian shakes her head before remembering that he cannot see her. ‘One,’ she says aloud. Tari turns just enough to look at Will. ‘I heard two catches and made them into two hands moving. That's not the same thing, is it?’ Will smiles. ‘I nearly called it two myself when I first heard that brush.’"
       "Tari thought two catches were two pulls."
       :after #("stroke")
       :pattern "invite a count from ?thing")

      (Beat "retry" "slow-retry" will.id
       "You ask Will to make the pull more slowly. He draws the comb through the bristles again; this time the catches run into a longer, rough sound. Tari listens without turning. ‘One pull,’ he says. ‘I can hear it going on between the catches.’ Dian nods, then says ‘Yes’ so Tari can hear her answer too."
       "Tari counted one slower pull correctly."
       :after #("guess")
       :pattern "slow the pull with ?thing")

      (Beat "switch" "switch-listener" dian.id
       "Dian turns away from the board. ‘My turn to listen. Give me a moment before you tell me what I missed,’ she says in her quiet voice. Tari turns back to face the card and takes the place of the caller. Will still holds the comb. Tari points at the card, then remembers Dian cannot see his hand and says, ‘I'm ready.’"
       "Dian became the listener and Tari became the caller."
       :after #("retry")
       :pattern "change places with ?thing")

      (Beat "plans" "compare-cues" tari.id
       "Tari studies the two sides of the card. ‘The line could mean one long pull. The dots could mean two taps on the brush handle.’ Will likes the long sound: it carries well. Dian, facing away, asks for a chance to speak between sounds if she needs one. Tari asks you which cue to try; the card remains on the board."
       "Tari offered a long pull or two taps."
       :after #("switch")
       :pattern "compare the cues with ?thing")

      (Beat "choose-line" "choose-line-cue" tari.id
       "‘Let's try the line,’ you say. Tari agrees to call for one long pull through the bristles. ‘It should be easy to hear from here,’ Will says. Dian asks him not to say when it is coming; she wants to find its beginning for herself. The card is still on the board. Tari points out the rail where the line could be shown."
       "Tari chose the long cue; the card has not moved."
       :after #("plans") :group "cue-choice"
       :pattern "choose the long cue with ?thing")

      (Beat "place-line" "raise-line" tari.id
       "You lift the card from the board and set it against the rail, its long line facing out. Tari steadies one corner until it stays. Dian keeps her face turned away and hears the small scrape of card on wood. ‘That isn't the cue, is it?’ she asks. ‘Not yet,’ Tari says. Will waits with the comb above the brush."
       "You moved the card to the rail with its line showing."
       :after #("choose-line") :reveal #(#(card rail))
       :pattern "raise the line with ?thing")

      (Beat "line-sound" "sound-line" will.id
       "Tari says, ‘Line.’ Will pulls the comb slowly through the brush. The rasp starts low, rises as the bristles catch, and runs on for a long breath. Dian lifts one hand but says nothing until it stops. Will holds the comb still. Tari watches Dian rather than the card, waiting for her to give the answer in her own time."
       "Will made the long sound for Tari's line cue."
       :after #("place-line")
       :pattern "sound the line with ?thing")

      (Beat "line-heard" "hear-line-answer" dian.id
       "‘One long sound,’ Dian says. ‘I heard the start at once. I wanted to say so, but it kept going, and I didn't want to talk over it.’ Will says he can stop sooner next time if she asks. Tari likes how clearly the sound carried, though he sees why a place to speak would help during a longer round."
       "Dian heard the long cue but found no gap in it."
       :after #("line-sound")
       :pattern "hear the long answer from ?thing")

      (Beat "line-end" "finish-line-round" tari.id
       "Tari leaves the line showing on the rail. ‘A long pull when we need a sound that carries,’ he says. Dian turns back and sees the card where you set it. She raises a hand to show how she might ask Will to stop. He makes a small bow with the comb, then holds it clear of the brush."
       "The line remains on the rail for the long cue."
       :after #("line-heard")
       :pattern "finish the line round with ?thing")

      (Beat "choose-dots" "choose-dot-cue" tari.id
       "‘Let's try the dots,’ you say. Tari agrees to call for two taps on the brush handle. Will isn't sure that the little taps will carry as well as the long pull, but he is willing to try. Dian asks to listen before anyone tells her how many there were. The card is still on the board, with its line showing."
       "Tari chose two taps; the card has not moved."
       :after #("plans") :group "cue-choice"
       :pattern "choose the dot cue with ?thing")

      (Beat "place-dots" "lay-out-dots" tari.id
       "You lift the card from the board, turn it over, and lay it on the tray. Its two dots face up. Tari touches each dot in turn, then takes his hand away. Dian hears the card land but cannot see it. ‘I'm listening,’ she says. Will moves the comb toward the wooden handle of the brush, not yet making the taps."
       "You moved the card to the tray with its dots showing."
       :after #("choose-dots") :reveal #(#(card tray))
       :pattern "lay out the dots with ?thing")

      (Beat "dot-sound" "sound-dots" will.id
       "Tari says, ‘Dots.’ Will taps the brush handle twice with the side of his comb: tick, tick. The second tap comes close behind the first and is much softer. Dian holds up one finger, then puts her hand down. Will looks at Tari, who keeps quiet. The card stays on the tray, and the brush stays on the board."
       "Will made two close taps, the second softer than the first."
       :after #("place-dots")
       :pattern "sound the dots with ?thing")

      (Beat "dot-heard" "hear-dot-answer" dian.id
       "‘One tap,’ Dian says. Will's face falls. ‘There were two. I made the second too soft.’ Tari looks from one dot to the other. ‘The line was clearer,’ he says, ‘but I can leave a space between these.’ Dian asks to try that before they give up on the dots. She wants a moment to answer while the cue is still happening."
       "Dian heard only the first of the close taps."
       :after #("dot-sound")
       :pattern "hear the dot answer from ?thing")

      (Beat "gap-test" "space-the-taps" tari.id
       "You point to the first dot, wait, then point to the second. Tari calls each one as you point. Will taps once, leaves a breath of quiet, and taps again. ‘One; two,’ Dian says, fitting a word into each space. The taps are still softer than the long pull, but the gap lets her answer as she listens."
       "The gap let Dian hear and answer both taps."
       :after #("dot-heard")
       :pattern "space the taps with ?thing")

      (Beat "dots-end" "finish-dot-round" dian.id
       "Dian turns back to the tray and touches the air above each dot. ‘The first try sounded worse,’ she says, ‘but this way I don't have to wait for the whole sound to end.’ Tari leaves the card on the tray, dots up. Will rests the brush on the board and keeps the comb in his hand."
       "The dots remain on the tray for a cue with a gap."
       :after #("gap-test")
       :pattern "finish the dot round with ?thing")

      (Beat "comb-care" "wipe-the-comb" will.id
       "Will wipes the comb with a cloth from his pocket. A little dry paint comes away. ‘I was going to clean the brush, not make a game of it,’ he says with a laugh. ‘We can do both, but I want to keep hold of my comb.’ He folds the cloth away and holds the steel comb ready again."
       "Will wiped his comb and kept it in his hand."
       :after #("guess")
       :pattern "wipe the comb with ?thing")

      (Beat "tari-memory" "recall-the-catches" tari.id
       "‘I was sure there were two pulls,’ Tari says. ‘What I heard was real; what I made of it was wrong.’ He taps two fingers against his sleeve, then slides one finger along it. ‘Those feel different to me, too. A little space can make a difference.’ He grins at Will. ‘Don't make the next one too easy.’"
       "Tari recalled mistaking two catches for two pulls."
       :after #("guess")
       :pattern "recall the catches with ?thing"))

    :rooms [street.id road.id home.id]
    :closed [home.id]
    :cast {will.id street.id tari.id street.id dian.id street.id}
    :props {comb.id will.id
            card street.id
            board street.id
            brush board
            rail street.id
            tray street.id}
    :local {card (Entity "feature" "the sound card" #("card")
                   "A card with a long line on one side and two dots on the other.")
            board (Entity "feature" "the sound board" #("board")
                    "A small wooden board with room for a brush and a card.")
            brush (Entity "feature" "the paint brush" #("brush")
                    "A paint brush with a wooden handle and dry bristles.")
            rail (Entity "feature" "the sound rail" #("rail")
                   "A low rail where the card can stand with one side showing.")
            tray (Entity "feature" "the sound tray" #("tray")
                   "A shallow tray with room for the card to lie flat.")}
    :fixtures [comb.id card board brush rail tray]
    :open-holders {board "on" rail "on" tray "on"}
    :aliases {will.id #("will") tari.id #("tari") dian.id #("dian")
              comb.id #("paint comb" "comb")}
    :answers {"where is the card" card-place
              "where is the paint comb" comb-place
              "who is listening" listener
              "what did tari hear" tari-heard
              "what did dian hear" dian-heard
              "what is showing on the card" card-face
              "what is the plan" round-plan}
    :village v))

(setv common
  #("rescue the card with tari"
    "where is the card"
    "hear the comb with will"
    "start the round with tari"
    "who is listening"
    "signal the first pull to will"
    "invite a count from tari"
    "slow the pull with will"
    "change places with dian"
    "who is listening"
    "compare the cues with tari"))

(setv line-route
  #("choose the long cue with tari"
    "where is the card"
    "what is showing on the card"
    "raise the line with tari"
    "where is the card"
    "what is showing on the card"
    "sound the line with will"
    "hear the long answer from dian"
    "finish the line round with tari"))

(setv dot-route
  #("choose the dot cue with tari"
    "where is the card"
    "what is showing on the card"
    "lay out the dots with tari"
    "where is the card"
    "what is showing on the card"
    "sound the dots with will"
    "hear the dot answer from dian"
    "space the taps with tari"
    "finish the dot round with dian"))

(setv walkthroughs
  {"line-end" (+ common line-route)
   "dots-end" (+ common dot-route)})

(setv optional-walkthroughs
  {"dots-end" (+ common
                 #("wipe the comb with will"
                   "recall the catches with tari"
                   "what did tari hear"
                   "where is the paint comb")
                 dot-route)})
