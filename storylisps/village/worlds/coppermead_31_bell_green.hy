"Ula Dunn tests a listening game on Bell Green."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      home (v.fact "coppermead-31-bell-green")
      street (v.fact "bell-green")
      ula (v.fact "ula-dunn")
      ren (v.fact "ren-tan")
      selma (v.fact "selma-kaur")
      notice (v.fact "copper-notice-room")
      disk "bell-round-disk"
      patch "bell-round-patch"
      ring "bell-round-ring"
      tray "bell-round-tray")

(assert (and (= (get home.fields "access") "family")
             (in ula.id (home.targets "residents"))))
(assert (and (= (get ula.fields "pronouns") "she")
             (= (get ren.fields "pronouns") "he")
             (= (get selma.fields "pronouns") "she")))
(assert (in ula.id (ren.targets "neighbor")))
(assert (and (= (street.attribute "access") "open")
             (in "copper-way" (street.targets "joins"))))
(assert (and (notice.allowed? "manage" ula.id)
             (in notice.id (ula.targets "visits"))))

(setv entry-room street.id
      anchor-facts #("coppermead-31-bell-green" "bell-green" "ula-dunn"
                     "ren-tan" "selma-kaur" "copper-notice-room"))

(defn disk-place [w]
  (at-item w disk))

(defn listener [w]
  (if (in "turn-round" w.story)
    "Ren is the listener for the second half. Selma is the caller and you move the piece."
    "Selma is the listener for the first half. Ren calls and you move the piece."))

(defn first-guess [w]
  (cond
    (in "first-guess" w.story)
      "Selma guessed the patch. Earlier, you had moved the piece to the ring, so her guess was wrong."
    (in "first-slide" w.story)
      "Selma has heard the tap but has not guessed yet."
    True
      "Selma has not heard the first move or made a guess yet."))

(defn ren-view [w]
  (cond
    (in "change-mind" w.story)
      "Ren no longer thinks a tap by itself tells the listener where the piece went. He wants a place named aloud."
    (in "sound-test" w.story)
      "The two taps sounded alike. Ren has not yet said what he makes of that."
    True
      "Ren thinks the tap will give Selma enough to guess the place."))

(defn next-plan [w]
  (cond
    (in "choose-patch" w.story)
      (if (in "slide-patch" w.story)
        "Selma chose the patch, and you moved the piece there."
        "Selma chose the patch. The piece has not moved for that choice yet.")
    (in "choose-tray" w.story)
      (if (in "slide-tray" w.story)
        "Selma chose the tray, and you moved the piece there."
        "Selma chose the tray. The piece has not moved for that choice yet.")
    (in "offer-places" w.story)
      "The patch and the tray are the choices for the second half. Selma has not chosen."
    True
      "No place has been chosen for the second half."))

(defn test-result [w]
  (if (in "sound-test" w.story)
    "You tapped once beside each place. Selma heard two taps but could not tell which place made either one."
    "The two places have not been tested for sound yet."))

(setv story-type
  (connected-story
    "The Tap Outside Ula's Door"
    street.id
    "A round wooden piece slides across Bell Green and stops against Ula's boot. ‘That was nearly the first move,’ she says with a laugh. Ren catches the small tray before it follows. Selma has turned her back to the game: she wants to play by listening, not by watching. Ula sets the piece on a chalk patch outside her home and asks you to help save the round."
    "Help the three neighbors finish one round, changing the listener's role halfway through."
    {"patch-end" #("disk-on-patch" "The piece stays on the chalk patch as the neighbors make room for another round.")
     "tray-end" #("disk-in-tray" "The piece stays in the wooden tray, where it gives a small rattle when Ula lifts the edge.")}
    #(
      (Beat "catch-round" "catch-round" ula.id
        "Ula puts a hand over her mouth as she laughs. ‘I'm trying this for a game at the notice room. I look after the room, but that doesn't mean I know whether the game works.’ She points to the piece on the patch and asks you to move it. Selma stays turned away. Ren says he will call the first half."
        "Ula invited you to move the piece for the round."
        :pattern "catch the round with ?thing")

      (Beat "set-places" "set-places" ren.id
        "Ren points out the chalk patch and a chalk ring a short step away. ‘One move, then one guess,’ he says in his soft voice. ‘I'll give a tap when the piece gets there. Selma will know what happened.’ Selma lifts a hand without turning. ‘I can hear you. I can't see either place from here.’"
        "Ren set the first places and offered a tap as a cue."
        :after #("catch-round")
        :pattern "agree on the places with ?thing")

      (Beat "first-slide" "first-slide" ren.id
        "At Ren's nod, you slide the wooden piece off the patch and into the chalk ring. It makes a dry scrape on the paving. Ren taps beside it with one finger. Selma keeps her back to the game, listening to the scrape and the little tap. Ula presses her lips together rather than giving the place away."
        "You moved the piece from the patch to the ring."
        :after #("set-places")
        :reveal #(#(disk ring))
        :pattern "slide the disk with ?thing")

      (Beat "first-guess" "first-guess" selma.id
        "‘The patch?’ Selma asks. Ren gives a surprised laugh, then stops when Ula points to the ring. ‘Oh. I thought the tap would tell you.’ Selma turns only after making her guess and sees the piece in the ring. ‘I heard the tap just fine,’ she says. ‘I didn't hear a name in it.’"
        "Selma guessed the patch; the piece was in the ring."
        :after #("first-slide")
        :pattern "hear the guess from ?thing")

      (Beat "sound-test" "sound-test" ula.id
        "Ula asks Selma to face away again. You tap once beside the patch and once beside the ring, leaving the piece where it is. The two little clicks sound much alike. Selma can count them, but she cannot say which place came first. ‘I was listening for a difference that wasn't there,’ she says, and Ren looks down at his finger."
        "The visitor tested the two taps without moving the piece."
        :after #("first-guess")
        :pattern "test the taps with ?thing")

      (Beat "change-mind" "change-mind" ren.id
        "Ren rubs his finger against his thumb. ‘I could see where I tapped, so I thought the sound carried the place. It doesn't.’ He looks at Selma. ‘I was wrong. Let's say the place as well as making the sound.’ Selma smiles at him. ‘Good. I like a sound, but I'd like a fair chance too.’"
        "Ren changed his mind after hearing the test."
        :after #("sound-test")
        :pattern "ask ?thing about the two taps")

      (Beat "turn-round" "turn-round" selma.id
        "‘My turn to call,’ Selma says, swinging around. She has been the listener for the first half; now she can see the piece and choose its next place. Ren turns his back in her place. You still move the piece. Ula holds up two fingers. ‘Same round, second half. Ren gets one guess after Selma gives the cue.’"
        "Selma became the caller; Ren became the listener."
        :after #("change-mind")
        :pattern "turn the round with ?thing")

      (Beat "offer-places" "offer-places" ula.id
        "Ula points out the chalk patch and the shallow wooden tray for this half. The piece is still in the ring between them. ‘Choose either one,’ she tells Selma. ‘You can name it before the move, or give the sound first and then name it. Ren gets to answer after the whole cue.’ Selma studies the two places."
        "Ula offered the patch and tray for the second move."
        :after #("turn-round")
        :pattern "offer the next places to ?thing")

      (Beat "ready-listener" "ready-listener" ren.id
        "Ren faces the other way, his hands in his pockets. ‘I can't see the patch or the tray now,’ he says. ‘And I won't turn until I've answered.’ A step sounds on the quiet paving beyond him. He waits for it to pass, then nods. Selma can choose her place when she is ready."
        "Ren is ready to listen without watching."
        :after #("offer-places")
        :pattern "ready the listener with ?thing")

      (Beat "choose-patch" "choose-patch" selma.id
        "Selma points to the chalk patch. ‘Let's say the place first this time. Patch,’ she says clearly. Ren stays turned away; he has heard the word but has not answered yet. Selma asks you to make the move and add a tap afterward. The piece remains in the ring while you get ready."
        "Selma chose the patch and named it before the move."
        :after #("ready-listener")
        :group "second-place"
        :pattern "choose the patch with ?thing")

      (Beat "slide-patch" "slide-patch" selma.id
        "You slide the piece from the ring back onto the chalk patch. The wood scrapes over the paving; you tap beside it when it stops. A little chalk dust comes away on your finger. Selma watches the whole move. Ren hears the scrape and tap after her word, but keeps his back turned for his answer."
        "You moved the piece from the ring to the patch."
        :after #("choose-patch")
        :reveal #(#(disk patch))
        :pattern "slide back with ?thing")

      (Beat "answer-patch" "answer-patch" ren.id
        "‘Patch,’ Ren says, and turns. He sees the piece where Selma named it and lets out a breath. ‘The scrape told me it moved. Your word told me where.’ Selma gives him a small bow. Ula tries the tap herself, then stops before touching the piece. She wants to hear what Ren thought of the whole cue."
        "Ren heard the named patch and answered correctly."
        :after #("slide-patch")
        :pattern "answer the patch with ?thing")

      (Beat "patch-end" "patch-end" ula.id
        "‘The word first gave me something to listen for,’ Ren tells Ula. ‘Then the scrape told me the move had happened.’ Ula grins. ‘I can use that at the notice room.’ She leaves the piece on the patch for now. Selma asks whether she can call again next time, and Ren says he would like another turn listening."
        "The piece remains on the patch after the round."
        :after #("answer-patch")
        :pattern "finish the patch round with ?thing")

      (Beat "choose-tray" "choose-tray" selma.id
        "Selma points to the wooden tray, but does not name it yet. ‘This time let's give Ren the sound first. I'll say the place after it, before he answers.’ Ren nods without turning. You wait beside the ring; choosing the tray has not moved the piece. Selma holds one hand out, ready to give you the start."
        "Selma chose the tray and planned to name it after the sound."
        :after #("ready-listener")
        :group "second-place"
        :pattern "choose the tray with ?thing")

      (Beat "slide-tray" "slide-tray" selma.id
        "At Selma's sign, you lift the piece from the ring and set it in the shallow wooden tray. It lands with a hard little clack, different from the scrape on paving. ‘Tray,’ Selma says at once. Ren tilts his head toward the sound. He has heard both the clack and the word, but has not answered yet."
        "You moved the piece from the ring into the tray."
        :after #("choose-tray")
        :reveal #(#(disk tray))
        :pattern "set the tray piece with ?thing")

      (Beat "answer-tray" "answer-tray" ren.id
        "‘Tray,’ Ren says. He turns and finds the piece resting inside it. ‘That clack was new to me. I might have guessed the tray, but your word let me know.’ Selma taps the rim, pleased with the sound. Ula asks Ren whether he liked hearing the sound before the name; he holds up a finger as he thinks."
        "Ren heard the tray cue and answered correctly."
        :after #("slide-tray")
        :pattern "answer the tray with ?thing")

      (Beat "tray-end" "tray-end" ula.id
        "‘I liked the clack first,’ Ren tells Ula. ‘I had time to wonder, then Selma's word gave me the place.’ Ula tips the tray just enough to make the piece rattle, then sets it flat again. Selma laughs. ‘That sound can stay in the game.’ The piece remains in the tray, ready for someone to call another move."
        "The piece remains in the tray after the round."
        :after #("answer-tray")
        :pattern "finish the tray round with ?thing")

      (Beat "ask-game" "ask-game" ula.id
        "‘At the notice room, people like games with a bit of talk in them,’ Ula says. ‘I wanted one we could try without a table full of things.’ She points at the small wooden piece. ‘I brought this out to show Ren, and it got away from me. That was not the start I had planned.’"
        "Ula explained why she brought the game outside."
        :after #("catch-round")
        :pattern "ask ?thing about the game")

      (Beat "ask-hearing" "ask-hearing" selma.id
        "Selma says she chose to face away because she wanted to play the listening part. ‘I could hear the scrape and the tap in that first move. I just didn't know which place they meant.’ She smiles. ‘A guess can be fun. I like it better when I have something to go on.’"
        "Selma described what she heard during the first move."
        :after #("first-guess")
        :pattern "ask ?thing about listening")

      (Beat "ask-finger" "ask-finger" ren.id
        "Ren holds up the finger he used for the first tap. ‘I didn't mean to make Selma guess without a fair cue. I was watching the piece when I tapped, and I thought she would know what I knew.’ He curls the finger back into his hand. ‘It's odd how much a pair of eyes can add.’"
        "Ren described his mistake in the first half."
        :after #("change-mind")
        :pattern "ask ?thing about his finger")

      (Beat "ask-calling" "ask-calling" selma.id
        "‘Calling is different from guessing,’ Selma says. ‘I get to choose where the piece goes, but someone else has to make sense of what I say.’ She gives Ren a quick smile. ‘I don't need a long speech. A place name and a sound are enough for me to try.’"
        "Selma described what she wants from the role of caller."
        :after #("turn-round")
        :pattern "ask ?thing about calling")
      )
    :rooms [street.id home.id]
    :closed [home.id]
    :cast {ula.id street.id ren.id street.id selma.id street.id}
    :props {disk patch patch street.id ring street.id tray street.id}
    :local {
      disk (Entity "feature" "the wooden disk" #("disk" "piece")
             "A small round wooden piece, smooth on top and a little rough underneath.")
      patch (Entity "feature" "the chalk patch" #("patch")
              "A pale chalk patch on the paving.")
      ring (Entity "feature" "the chalk ring" #("ring")
             "A chalk ring a short step from the patch.")
      tray (Entity "feature" "the wooden tray" #("tray")
             "A shallow wooden tray with a rim.")}
    :fixtures [disk patch ring tray]
    :open-holders {patch "on" ring "in" tray "in"}
    :aliases {ula.id #("ula") ren.id #("ren") selma.id #("selma")}
    :details {street.id "Paving runs past Ula's home on Bell Green. A chalk patch, a chalk ring and a small wooden tray make room for a game outside."
              home.id "Ula's stone home has a wood door and cream trim."}
    :answers {
      "where is the disk" disk-place
      "who is listening" listener
      "what did selma guess" first-guess
      "what does ren think" ren-view
      "what is the next plan" next-plan
      "what did the test show" test-result}
    :village v))

(setv common
  #("catch the round with ula"
    "agree on the places with ren"
    "where is the disk"
    "slide the disk with ren"
    "where is the disk"
    "hear the guess from selma"
    "test the taps with ula"
    "ask ren about the two taps"
    "turn the round with selma"
    "offer the next places to ula"
    "ready the listener with ren"))

(setv walkthroughs
  {"patch-end"
   (+ common
      #("choose the patch with selma"
        "what is the next plan"
        "where is the disk"
        "slide back with selma"
        "where is the disk"
        "answer the patch with ren"
        "finish the patch round with ula"))
   "tray-end"
   (+ common
      #("choose the tray with selma"
        "what is the next plan"
        "where is the disk"
        "set the tray piece with selma"
        "where is the disk"
        "answer the tray with ren"
        "finish the tray round with ula"))})

(setv optional-walkthroughs
  {"patch-end"
   #("catch the round with ula"
     "ask ula about the game"
     "agree on the places with ren"
     "where is the disk"
     "slide the disk with ren"
     "where is the disk"
     "hear the guess from selma"
     "ask selma about listening"
     "test the taps with ula"
     "what did the test show"
     "ask ren about the two taps"
     "ask ren about his finger"
     "turn the round with selma"
     "ask selma about calling"
     "offer the next places to ula"
     "ready the listener with ren"
     "choose the patch with selma"
     "what is the next plan"
     "slide back with selma"
     "where is the disk"
     "answer the patch with ren"
     "finish the patch round with ula")})
