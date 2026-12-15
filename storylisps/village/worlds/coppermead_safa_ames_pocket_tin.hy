"An old sound and a new one on Pond Walk."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      tin (v.fact "safa-ames-pocket-tin")
      safa (v.fact "safa-ames")
      zaki (v.fact "zaki-ames")
      june (v.fact "june-cope")
      home (v.fact "coppermead-25-pond-walk")
      street (v.fact "pond-walk")
      mat "pocket-game-mat"
      pebble "pocket-game-pebble"
      tray "pocket-game-tray")

(assert (and (= (tin.one "owner") safa.id)
             (tin.allowed? "shift" safa.id)))
(assert (and (= (tin.attribute "base") "tin")
             (= (tin.attribute "hue") "cream")
             (= (get tin.fields "slot") "shelf")))
(assert (and (= (get home.fields "access") "family")
             (= (home.one "street") street.id)))
(assert (= (street.attribute "access") "open"))
(assert (and (= (get safa.fields "pronouns") "she")
             (= (get june.fields "pronouns") "she")
             (= (get zaki.fields "pronouns") "he")
             (in june.id (zaki.targets "neighbor"))))

(setv entry-room street.id
      anchor-facts #("safa-ames-pocket-tin" "safa-ames" "june-cope"
                     "zaki-ames" "coppermead-25-pond-walk" "pond-walk"))

(defn tin-place [w]
  (at-item w tin.id))

(defn pebble-place [w]
  (at-item w pebble))

(defn promise-state [w]
  (if (in "remember-promise" w.story)
    "Zaki remembered the promise: Safa moves her own tin. The others can play with the pebble and make sounds."
    "The promise about the tin has not yet come up."))

(defn middle-state [w]
  (cond
    (in "answer-old" w.story)
      "June and Safa remember the old middle: the pebble rests on the tin, then they tap twice."
    (in "hear-old" w.story)
      "The two taps have brought the old middle back to June; Safa has not yet answered her."
    (in "place-old" w.story)
      "The pebble is on the tin. June has not yet tried the two taps."
    (in "choose-old" w.story)
      "June wants to try the old middle, but the pebble has not yet been placed on the tin."
    (in "play-new" w.story)
      "The new middle has a pebble on the tray and three sounds: tap, tap, pause, tap."
    (in "slide-new" w.story)
      "The pebble is on the tray, but the new sounds have not yet been played."
    (in "lift-new" w.story)
      "Safa has lifted the tin. The pebble has not yet been moved to the tray."
    (in "choose-new" w.story)
      "Safa wants a new middle. Nothing has been moved for it yet."
    (in "trace-game" w.story)
      "June remembers the beginning and the end, but not the middle."
    True "June has lost the middle of the game."))

(defn choice-state [w]
  (cond
    (in "choose-old" w.story) "You chose to try the old middle with June."
    (in "choose-new" w.story) "You chose to make a new middle with Safa."
    (in "consider-middle" w.story) "June and Safa have offered two ways to continue; you have not chosen."
    True "The two ways to continue have not yet been offered."))

(defn roll-state [w]
  (cond
    (in "stop-pebble" w.story)
      "Earlier, June guessed that the pebble should roll first. It ran away from the mat; you stopped it and set it on the mat."
    (in "catch-roll" w.story)
      "June's guess sent the pebble away from the mat. It has not yet been set back."
    True "June's first guess has sent the pebble rolling away from the mat."))

(setv story-type
  (connected-story
    "Safa's Two Taps"
    street.id
    "A pebble darts across Pond Walk and stops beside your shoe. June Cope has just sent it there with one finger. ‘That wasn't the middle,’ she says, looking at Safa Ames. Safa sits beside a small mat, with a wooden tray nearby; Zaki stands behind her. June remembers how their game begins and ends, but the middle has gone. Safa's cream pocket tin is still at home."
    "Help June and Safa find a middle for their game."
    {"old-end" #("old-middle" "The old middle has a place on the mat and a sound June can remember.")
     "new-end" #("new-middle" "The new middle has a place on the tray and a sound Safa can call her own.")}
    #(
      (Beat "catch-roll" "catch-roll" june.id
        "June holds out an empty hand, then lets it fall. ‘I thought the pebble rolled at the start. I gave it a push and it went right past the mat.’ She gives a small laugh, but she watches the pebble rather than reaching for it again. Safa says, ‘It wasn't meant to go so far.’ Zaki points to the dry paving beside your shoe."
        "June's first guess sent the pebble away from the mat."
        :pattern "catch the roll with ?thing")

      (Beat "stop-pebble" "stop-pebble" safa.id
        "At Safa's nod, you pick up the pebble and set it on the mat. Its gray side is warm from the paving. ‘There,’ Safa says, putting a finger beside it without pushing. June bends to see. She had been so sure about the roll that she nearly sent it farther; now she wants to hear the start again before she tries anything else."
        "You set the pebble on the mat."
        :after #("catch-roll") :reveal #(#(pebble mat))
        :pattern "settle the pebble with ?thing")

      (Beat "trace-game" "trace-game" june.id
        "June draws a short line in the air. ‘We start with the pebble beside the tin. At the end, Safa says, “Home,” and the game stops. But between those bits there's a sound, and I can't get it right.’ Safa tries a single tap on her knee. June shakes her head. ‘Not that. I remember waiting for one more thing.’"
        "June remembers the beginning and end, but not the middle."
        :after #("stop-pebble")
        :pattern "trace the game with ?thing")

      (Beat "remember-promise" "remember-promise" zaki.id
        "Zaki's face lights up. ‘Before the last game, I promised Safa we'd let her move her own tin. We can move the pebble and make sounds, but the tin is hers to handle.’ Safa nods hard. ‘Even if you think you know where it goes.’ June gives her a quick smile. ‘Then I'll ask, not reach.’ The tin is still on its shelf at home."
        "Zaki remembered the promise that Safa moves her own tin."
        :after #("trace-game")
        :pattern "remember the promise with ?thing")

      (Beat "bring-tin" "bring-tin" safa.id
        "Safa decides she wants the tin for the game. She goes home with Zaki, takes it from the shelf herself and comes back to June on Pond Walk. The cream tin fits in her hand; its round edge catches the soft light. She keeps it for a moment. ‘You can ask me where to put it,’ she says, ‘but let me do it.’"
        "Safa brought her own tin outside and holds it."
        :after #("remember-promise") :reveal #(#(tin.id safa.id))
        :pattern "invite ?thing to bring the tin")

      (Beat "set-tin" "set-tin" safa.id
        "You ask Safa to set out the tin. She chooses a clear place on the mat beside the pebble and lowers it there, plain face up. June watches the space between the two things. ‘That's the beginning,’ she says. Safa keeps her hand close for a moment, then draws it back. The pebble has not been moved since you settled it."
        "Safa set her tin on the mat beside the pebble."
        :after #("bring-tin") :reveal #(#(tin.id mat))
        :pattern "ask ?thing to set out the tin")

      (Beat "consider-middle" "consider-middle" june.id
        "June leans close, listening as if the mat might tell her. ‘I think the pebble went on the tin before the sound. We could try that and see what comes back.’ Safa points at the wooden tray. ‘Or we could make a new sound, with the pebble over there.’ Both look to you. Neither has moved anything for either idea."
        "June offered to try the old middle; Safa offered to make a new one."
        :after #("set-tin")
        :pattern "weigh the middle with ?thing")

      (Beat "choose-old" "choose-old" june.id
        "You choose June's idea: try the old middle. Her quiet voice lifts. ‘I may still have it wrong, but the pebble on the tin feels near.’ Safa agrees to give it a try and keeps her hands in her lap. The tin and pebble remain where they were. June waits for you rather than making another quick guess with her finger."
        "You chose to try June's old middle."
        :after #("consider-middle") :group "middle-choice"
        :pattern "choose the old sound with ?thing")

      (Beat "place-old" "place-old" june.id
        "You lift the pebble from the mat and set it on the tin. It makes a small, clear click against the plain face. June's eyes open wider. ‘I know that sound! Not the whole game yet, just that click.’ Safa leans close enough to see the pebble, but she doesn't touch the tin. June holds up two fingers and waits."
        "You set the pebble on Safa's tin."
        :after #("choose-old") :reveal #(#(pebble tin.id))
        :pattern "place the pebble for ?thing")

      (Beat "hear-old" "hear-old" june.id
        "June taps her knee twice: tap, tap. After the second tap she holds still. ‘That's it. The click, then two taps, then we wait for Safa to say “Home.” I thought the pebble had to roll, but it was the sound of it landing that I remembered.’ Safa gives the pebble a long look and starts to smile."
        "The click and two taps brought the old middle back to June."
        :after #("place-old")
        :pattern "hear the two taps from ?thing")

      (Beat "answer-old" "answer-old" safa.id
        "Safa taps her own knee twice and says, ‘Home.’ She laughs at the way June says it a moment later, very softly. ‘Yes, that was our game. You always waited for me to say it.’ June says she remembers the waiting now, too. The pebble stays on the tin; Safa doesn't need to move it to make the answer."
        "Safa recognized the old middle and gave its ending."
        :after #("hear-old")
        :pattern "answer the old sound with ?thing")

      (Beat "old-end" "old-end" june.id
        "June tries the sounds once more, this time without pushing anything: a quiet click of her tongue, two taps, and a pause. Safa calls, ‘Home!’ Zaki joins in a beat late and makes them both laugh. The real pebble remains on the tin, and the tin remains on the mat. June can see the place that helped her remember."
        "The old game ends with the pebble on the tin."
        :after #("answer-old")
        :pattern "finish the old game with ?thing")

      (Beat "choose-new" "choose-new" safa.id
        "You choose Safa's idea: make a new middle. ‘Good,’ she says. ‘It can have a waiting bit too, but not the same waiting bit.’ June is curious, though she would still like to remember the old one another day. Safa points from the mat to the tray. The pebble and tin are still beside each other; choosing hasn't moved them."
        "You chose to make Safa's new middle."
        :after #("consider-middle") :group "middle-choice"
        :pattern "choose a new sound with ?thing")

      (Beat "lift-new" "lift-new" safa.id
        "Safa lifts her tin from the mat and holds it against her side. ‘I'll keep this while we play the new one,’ she says. The mat is left with only the pebble on it. June starts to reach for the tin, catches herself and folds her hands instead. ‘Right. Your tin.’ Safa gives her a quick, pleased nod."
        "Safa lifted her tin and holds it."
        :after #("choose-new") :reveal #(#(tin.id safa.id))
        :pattern "ask ?thing to lift her tin")

      (Beat "slide-new" "slide-new" safa.id
        "Safa asks you to send the pebble to the tray, but not with a big push. You slide it across the mat, lift it over the edge and set it on the wood. It lands with a low, dull sound, quite different from the click June expected from the tin. Safa listens, then says, ‘That can be the start of our new middle.’"
        "You moved the pebble from the mat to the wooden tray."
        :after #("lift-new") :reveal #(#(pebble tray))
        :pattern "send the pebble for ?thing")

      (Beat "play-new" "play-new" safa.id
        "Safa taps her boot twice, waits, and taps once more. ‘The gap goes here,’ she says. June tries it too quickly and puts all three taps together. Safa stops her with a raised hand, then gives her the gap again. This time June waits and gets the last tap in the right place. The pebble rests on the tray while they listen."
        "Safa made a new middle with a pause before the last tap."
        :after #("slide-new")
        :pattern "play the new rhythm with ?thing")

      (Beat "new-end" "new-end" june.id
        "June makes the new rhythm slowly: tap, tap, pause, tap. Safa says, ‘Home,’ and Zaki joins in with a tap on his boot. ‘I still want the old one back,’ June says, ‘but I like having this one today.’ Safa holds her tin at her side. The pebble stays on the tray, ready for another round of the new game."
        "The new game ends with the pebble on the tray."
        :after #("play-new")
        :pattern "finish the new game with ?thing")

      (Beat "first-guess" "first-guess" june.id
        "‘I heard a sound in my head and gave the pebble a push before I thought,’ June says. ‘When it ran across the paving, I knew I'd made a guess, not found a memory.’ She rubs her finger against her thumb. ‘It was a good thing you were there to stop it. I wouldn't have liked it to go into the road.’"
        "June described her earlier mistake."
        :after #("trace-game")
        :pattern "ask ?thing about her first guess")

      (Beat "promise-detail" "promise-detail" safa.id
        "Safa folds her hands together. ‘I like playing with other people. I don't like it when someone moves my tin before I know what they're doing.’ She opens her hands again. ‘You can ask me. And you can move the pebble.’ Zaki says the promise was his idea after Safa told him what she wanted; Safa says she remembers telling him twice."
        "Safa explained why the promise matters to her."
        :after #("remember-promise")
        :pattern "ask ?thing why the promise matters")

      (Beat "tin-detail" "tin-detail" zaki.id
        "Zaki describes the tin Safa chose for the game: cream and plain, with a round edge and a firm grip. ‘It's light enough for her to carry,’ he says. ‘She keeps it on a shelf at home when she isn't using it.’ June says the soft color makes the gray pebble easy to see. Safa says she likes the shape best."
        "Zaki described Safa's tin and its usual shelf."
        :after #("bring-tin")
        :pattern "ask ?thing about the cream tin")

      (Beat "waiting-detail" "waiting-detail" safa.id
        "‘The end word has to wait for me,’ Safa says. ‘If everyone says it at once, I can't make them wait.’ She tries holding her breath, then lets it out in a rush. June smiles. ‘You don't have to hold your breath for the whole game.’ Safa takes another breath and says, ‘I know. I was making a funny sound.’"
        "Safa explained why she likes to give the end word."
        :after #("consider-middle")
        :pattern "ask ?thing about the end word")
    )
    :rooms [street.id home.id]
    :closed [home.id]
    :cast {safa.id street.id june.id street.id zaki.id street.id}
    :props {tin.id home.id mat street.id pebble street.id tray street.id}
    :local {mat (Entity "feature" "the small mat" #("mat")
                  "A small, flat mat for the game.")
            pebble (Entity "feature" "the gray pebble" #("pebble")
                     "A smooth gray pebble, small enough to lift with two fingers.")
            tray (Entity "feature" "the wooden tray" #("tray")
                   "A shallow wooden tray with room for the pebble.")}
    :details {tin.id "Safa's light cream tin has a plain face and a round edge."
              street.id "Pond Walk is paved, with a low curb and a wide view of the sky."
              home.id "The Ames home stands by Pond Walk."}
    :aliases {safa.id #("safa") june.id #("june") zaki.id #("zaki")
              tin.id #("tin" "pocket tin")}
    :fixtures [tin.id mat pebble tray]
    :open-holders {mat "on" tin.id "on" tray "on"}
    :answers {"where is the tin" tin-place
              "where is the pebble" pebble-place
              "what was the promise" promise-state
              "what is the middle" middle-state
              "which way did we choose" choice-state
              "what happened to the pebble" roll-state}
    :village v))

(setv common
  #("catch the roll with june"
    "where is the pebble"
    "settle the pebble with safa"
    "where is the pebble"
    "trace the game with june"
    "remember the promise with zaki"
    "where is the tin"
    "invite safa to bring the tin"
    "where is the tin"
    "ask safa to set out the tin"
    "where is the tin"
    "weigh the middle with june"))

(setv old-route
  #("choose the old sound with june"
    "where is the pebble"
    "place the pebble for june"
    "where is the pebble"
    "hear the two taps from june"
    "answer the old sound with safa"
    "finish the old game with june"))

(setv new-route
  #("choose a new sound with safa"
    "where is the tin"
    "ask safa to lift her tin"
    "where is the tin"
    "where is the pebble"
    "send the pebble for safa"
    "where is the pebble"
    "play the new rhythm with safa"
    "finish the new game with june"))

(setv walkthroughs
  {"old-end" (+ common old-route)
   "new-end" (+ common new-route)})

(setv optional-walkthroughs
  {"old-end" (+ common
                 #("ask june about her first guess"
                   "ask safa why the promise matters"
                   "ask zaki about the cream tin"
                   "ask safa about the end word")
                 old-route)
   "new-end" (+ common
                 #("ask june about her first guess"
                   "ask safa why the promise matters"
                   "ask zaki about the cream tin"
                   "ask safa about the end word")
                 new-route)})
