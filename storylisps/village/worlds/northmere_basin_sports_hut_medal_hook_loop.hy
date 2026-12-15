"A round with a sound and a silent blue loop."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      loop-fact (v.fact "basin-sports-hut-medal-hook-loop")
      hook (v.fact "basin-sports-hut-medal-hook")
      hut (v.fact "basin-sports-hut")
      street (v.fact "mirror-turn")
      lane (v.fact "northmere-lane")
      celia (v.fact "celia-cruz")
      bea (v.fact "bea-cruz")
      bryn (v.fact "bryn-lake"))

(assert (and (= (loop-fact.attribute "base") "cotton")
             (= (loop-fact.attribute "sound") "none")))
(assert (and (= (loop-fact.one "owner") hut.id)
             (= (loop-fact.one "kept-at") hook.id)
             (= (get (get hook.slots "shelf") "access") "keeper")))
(assert (and (loop-fact.allowed? "shift" celia.id)
             (loop-fact.allowed? "lend" celia.id)))
(assert (and (= (get celia.fields "pronouns") "she")
             (= (get bea.fields "pronouns") "she")
             (= (get bryn.fields "pronouns") "they")))
(assert (and (in lane.id (street.targets "joins"))
             (in street.id (lane.targets "joins"))
             (= (get hut.fields "access") "public")))

(setv entry-room street.id
      anchor-facts #("basin-sports-hut-medal-hook-loop"
                     "basin-sports-hut-medal-hook"
                     "basin-sports-hut"
                     "mirror-turn"
                     "northmere-lane"
                     "celia-cruz"
                     "bea-cruz"
                     "bryn-lake")
      patch "round-sound-patch"
      tray "round-sound-tray"
      post "round-sound-post"
      mat "round-sound-mat"
      counter "round-sound-counter")

(defn loop-place [w]
  (at-item w loop-fact.id))

(defn counter-place [w]
  (at-item w counter))

(defn bea-role [w]
  (cond
    (in "word-end" w.story)
      "Bea has finished as the caller of the word round."
    (in "beat-end" w.story)
      "Bea has finished as the caller of the beat round."
    (in "choose-words" w.story)
      "Bea is the caller; she chose directions in words."
    (in "choose-beats" w.story)
      "Bea is the caller; she chose a pattern of beats."
    (in "change-caller" w.story)
      "Bea is the caller now, but she hasn't chosen words or beats."
    True
      "Bea is listening with her back to the game. She can hear the action but cannot see it."))

(defn heard-state [w]
  (cond
    (in "replay-taps" w.story)
      "Earlier Bea heard two sounds and guessed two taps. Bryn saw one tap and a jump; the second sound was not another tap."
    (in "hear-bea" w.story)
      "Bea heard two sounds, but she hasn't said how many taps she thinks there were."
    True
      "Bea heard a knock and a little click. She hasn't described them yet."))

(defn loan-state [w]
  (cond
    (in "borrow-loop" w.story)
      "Celia agreed to use the hut's loop in this round. She is handling it herself."
    True
      "Celia has the hut's loop. Nobody has asked to use it in the round yet."))

(defn round-state [w]
  (cond
    (in "word-end" w.story)
      "The word round is finished."
    (in "beat-end" w.story)
      "The beat round is finished."
    (in "word-loop" w.story)
      "Celia has moved the loop for the word round."
    (in "beat-loop" w.story)
      "Celia has moved the loop for the beat round."
    (in "word-second" w.story)
      "The counter has followed both of Bea's directions; the loop has not moved for this part yet."
    (in "beat-second" w.story)
      "The counter has followed both of Bea's beat patterns; the loop has not moved for this part yet."
    (in "choose-words" w.story)
      "Bea chose words for the second half."
    (in "choose-beats" w.story)
      "Bea chose beats for the second half."
    (in "change-caller" w.story)
      "The first half is over. Bea is ready to call the second half."
    (in "quiet-test" w.story)
      "The group has tried listening to the counter and the loop."
    True
      "The first half is still in progress."))

(setv story-type
 (connected-story
  "Bea and the Silent Blue Loop"
  street.id
  "Clack, click. A wooden counter skips against the curb on Mirror Turn, and Bea calls, ‘Two!’ Bryn has one hand in the air. Celia holds a small blue loop beside the sports hut. Bea has turned her back to the game for this round: she can hear the action, but cannot see it. Bryn looks at the counter, then at Bea. ‘I think we heard something extra.’"
  "Help the players understand the sounds, then give Bea a different job for the second half of the round."
  {"beat-end" #("beat-round" "The blue loop hangs on the low post while Bea's last beat is still in the air.")
   "word-end" #("word-round" "The blue loop rests on the small mat where Bea's directions led the round.")}
  #(
   (Beat "hear-bea" "hear-bea" bea.id
    "Bea keeps her back to the tray. ‘I heard a knock and then a little click. Was that two taps?’ She wants a turn in which she can play by listening, not by looking over her shoulder. Bryn says they will tell her what they did, but first they want to work out where that little click came from."
    "Bea described the two sounds she heard."
    :pattern "ask ?thing what she heard")

   (Beat "replay-taps" "replay-taps" bryn.id
    "Bryn crouches by the counter. ‘I tapped it once. Then it jumped against the curb.’ They make the two sounds with their voice: ‘Clack, click.’ Bea laughs. ‘I counted the click as another tap.’ Bryn had nearly said she was right; they had not expected the counter to jump. They ask you to help make the next tap easier to hear."
    "Bryn saw one tap and a jump; Bea had counted two taps."
    :after #("hear-bea")
    :pattern "ask ?thing to replay the taps")

   (Beat "slide-counter" "slide-counter" bea.id
    "At Bea's suggestion, you slide the wooden counter off the patch and onto the low tray. It makes a soft scrape. You tap it once with a finger; the tray holds it clear of the curb, and there is just one knock. ‘That is much better,’ Bea says. Bryn watches the counter settle and admits that their first tap had been too close to the edge."
    "The visitor moved the counter from the patch onto the tray."
    :after #("replay-taps")
    :reveal #(#(counter tray))
    :pattern "slide the counter with ?thing")

   (Beat "borrow-loop" "borrow-loop" celia.id
    "Celia opens her hand. The small blue cotton loop has a gray trim and a plain face. ‘I brought this from the hut's high shelf. We can use it for the round, and I'll handle it.’ She lays the loop on the tray beside the counter. Bea hears the tray move, but no sound from the loop itself. ‘A quiet one,’ she says."
    "Celia agreed to use the loop and placed it on the tray."
    :after #("slide-counter")
    :reveal #(#(loop-fact.id tray))
    :pattern "ask ?thing about the loop")

   (Beat "quiet-test" "quiet-test" bryn.id
    "Bryn taps the counter once, then lifts a finger. Celia shifts the loop a little on the tray. Bea hears the knock but not the loop. ‘I know about the loop because Celia told me, not because I heard it,’ she says. Bryn nods. They want the sounds in the game to mean something, rather than leave Bea to guess at a silent move."
    "The group found that the loop made no sound Bea could hear."
    :after #("borrow-loop")
    :pattern "test the quiet loop with ?thing")

   (Beat "change-caller" "change-caller" bea.id
    "‘Halfway,’ Bea says. She turns to face the tray and takes over as caller. Bryn turns away in her place; they can hear but will not look at the moves. Bea wants to give them a fair chance to follow. She can call a pattern of beats for you to tap, or give directions in words. She has not chosen either yet."
    "Bea became the caller and Bryn became the listener."
    :after #("quiet-test")
    :pattern "change the caller with ?thing")

   (Beat "choose-beats" "choose-beats" bea.id
    "Bea curls a finger against her palm. ‘Let's use beats. I'll tell you what to tap, and Bryn can answer what they hear.’ Bryn asks for a little space between the patterns. Celia waits beside the tray with the loop still where she laid it. Bea's choice has not moved the counter or the loop."
    "Bea chose beats; neither object moved."
    :after #("change-caller")
    :group "round-choice"
    :pattern "choose the beat round with ?thing")

   (Beat "beat-first" "beat-first" bea.id
    "‘One,’ says Bea. You tap the counter once, then slide it from the tray onto the low post. Bryn, facing away, holds up one finger. ‘One knock. I heard the scrape after it, too.’ Bea says the scrape was the counter moving, not a second beat. She waits until Bryn puts their hand down before calling again."
    "The visitor tapped once and moved the counter onto the post."
    :after #("choose-beats")
    :reveal #(#(counter post))
    :pattern "follow the first beat with ?thing")

   (Beat "beat-second" "beat-second" bea.id
    "‘Two, with a pause,’ Bea says. You tap the counter, wait, and tap it again. Then you slide it back onto the tray. Bryn says, ‘Two knocks, and a scrape after them.’ Bea grins. The pause made the two knocks easier to pick out. Bryn asks whether the quiet loop is still on the tray; Celia tells them it is."
    "The visitor tapped twice and returned the counter to the tray."
    :after #("beat-first")
    :reveal #(#(counter tray))
    :pattern "follow the second beat with ?thing")

   (Beat "beat-loop" "beat-loop" celia.id
    "Celia lifts the blue loop from the tray and hangs it on the low post. ‘The loop has moved to the post,’ she says aloud. Bryn turns only after she has said it and sees the blue oval there. Bea taps one last time on the counter. ‘A sound for the beat, and words for the quiet move,’ she says."
    "Celia moved the loop from the tray onto the post."
    :after #("beat-second")
    :reveal #(#(loop-fact.id post))
    :pattern "hang the loop for the beats with ?thing")

   (Beat "beat-end" "beat-end" bryn.id
    "Bryn taps a finger once against their knee, pauses, and taps twice. ‘That's the bit I want to remember,’ they say. Bea answers with a little bow. Celia leaves the loop hanging on the post for the moment, its gray trim showing against the wood. The counter rests on the tray, ready for another round whenever the players want one."
    "The beat round ended with the loop on the post."
    :after #("beat-loop")
    :pattern "finish the beat round with ?thing")

   (Beat "choose-words" "choose-words" bea.id
    "Bea points at the patch, then the mat. ‘I'll give directions in words. You move the counter, and Bryn can tell us what they understood.’ Bryn keeps facing away and says they are ready to listen. Celia waits beside the tray; the loop is still there. Bea's choice has not moved either object."
    "Bea chose spoken directions; neither object moved."
    :after #("change-caller")
    :group "round-choice"
    :pattern "choose the word round with ?thing")

   (Beat "word-first" "word-first" bea.id
    "‘From the tray to the clear patch by the curb,’ Bea says. You slide the counter onto the patch. Bryn repeats, ‘From the tray to the patch.’ Bea notices that she did not say which side of the patch. ‘I can do better than that,’ she says, and waits while Bryn asks for the next direction."
    "The visitor moved the counter from the tray onto the patch."
    :after #("choose-words")
    :reveal #(#(counter patch))
    :pattern "follow the first direction from ?thing")

   (Beat "word-second" "word-second" bea.id
    "Bea takes a breath. ‘From the patch to the middle of the small mat, beside the post.’ You move the counter there. Bryn repeats the whole direction, including the middle of the mat. ‘I know more about that move,’ they say. Bea looks pleased. Celia points out the loop still lying on the tray, ready for a direction of its own."
    "The visitor moved the counter from the patch onto the mat."
    :after #("word-first")
    :reveal #(#(counter mat))
    :pattern "follow the second direction from ?thing")

   (Beat "word-loop" "word-loop" celia.id
    "Bea says, ‘Celia, please move the loop from the tray onto the mat, beside the counter.’ Celia does so and tells Bryn when she has finished. Bryn turns and finds the blue loop just where the words said it would be. ‘Beside is useful,’ they say. Bea points to the small space she left between loop and counter."
    "Celia moved the loop from the tray onto the mat."
    :after #("word-second")
    :reveal #(#(loop-fact.id mat))
    :pattern "place the loop for the words with ?thing")

   (Beat "word-end" "word-end" bryn.id
    "Bryn points from the patch to the mat. ‘The second direction gave me a place to find, not just a way to go.’ Bea asks them to make up the next direction another day. Celia leaves the blue loop beside the counter on the mat for the moment. A breeze moves Bea's hair, but neither object shifts."
    "The word round ended with the loop on the mat."
    :after #("word-loop")
    :pattern "finish the word round with ?thing")

   (Beat "bea-wish" "bea-wish" bea.id
    "‘I like hearing the game from this side,’ Bea says, keeping her back to it for now. ‘But I don't want the only thing I do to be guessing.’ She asks you to tell her if there is a chance to give a call as well. Her voice is low, so Bryn stops speaking to hear the end of her sentence."
    "Bea wanted a chance to call as well as listen."
    :after #("hear-bea")
    :pattern "ask ?thing what she wants")

   (Beat "bryn-bounce" "bryn-bounce" bryn.id
    "Bryn describes the earlier jump with a quick movement of their hand. ‘I saw the counter hit the curb after my finger had left it. I nearly counted the second sound myself.’ They smile at Bea. ‘You couldn't see my finger, so you had less to go on than I did.’ Their account is about the first tap, not a later move."
    "Bryn described what they saw at the first tap."
    :after #("replay-taps")
    :pattern "ask ?thing about the bounce")

   (Beat "celia-shelf" "celia-shelf" celia.id
    "Celia describes bringing the loop out from the hut. ‘It was on the high shelf by the Medal Hook. I wanted to try a quiet object as well as a noisy one.’ She rubs her thumb against her finger as if feeling the cotton again. ‘It is light, and it doesn't have a bell or anything to tell you where it went.’"
    "Celia described where she found the quiet loop."
    :after #("borrow-loop")
    :pattern "ask ?thing where the loop was")

   (Beat "bea-quiet" "bea-quiet" bea.id
    "Bea remembers the quiet test. ‘I heard Bryn's knock. I didn't hear Celia shift the loop, though she told me what she was doing.’ She makes a small circle in the air. ‘A sound can tell me one thing, and a person's words can tell me another. I like having both when there is something quiet in the game.’"
    "Bea separated what she heard from what Celia told her."
    :after #("quiet-test")
    :pattern "ask ?thing about the quiet test")

   (Beat "bryn-listen" "bryn-listen" bryn.id
    "Bryn talks about taking the listening part. ‘When Bea turned around, I turned away. I wanted to look, but I wanted to find out what her calls could tell me.’ They laugh at their own raised hand. ‘I can ask if I miss a word. I don't have to pretend I heard more than I did.’"
    "Bryn described taking the listening part."
    :after #("change-caller")
    :pattern "ask ?thing about listening")

   (Beat "celia-pause" "celia-pause" celia.id
    "Celia says she likes the little pause before an answer. ‘When I speak too soon, I can cover up the end of a sound. I'd rather let Bryn listen and then tell them about a quiet move.’ She smiles at Bea. ‘And a caller needs time to think of the next thing to say. A round doesn't have to be a race.’"
    "Celia explained why she leaves a pause for the listener."
    :after #("change-caller")
    :pattern "ask ?thing about the pause")
  )
  :rooms [street.id lane.id]
  :cast {celia.id street.id bea.id street.id bryn.id street.id}
  :props {loop-fact.id celia.id
          patch street.id
          tray street.id
          post street.id
          mat street.id
          counter patch}
  :local {patch (Entity "feature" "the clear patch" #("patch")
                  "A clear patch beside the curb.")
          tray (Entity "feature" "the low tray" #("tray")
                 "A low tray with room for the counter and the loop.")
          post (Entity "feature" "the low post" #("post")
                 "A wooden post with a low place to hang a loop.")
          mat (Entity "feature" "the small mat" #("mat")
                "A small mat beside the post.")
          counter (Entity "feature" "the wooden counter" #("counter")
                    "A small wooden counter with a flat face.")}
  :details {street.id "The paved street bends beside the Basin Sports Hut. A low tray, a post and a small mat stand near a clear patch by the curb."
            lane.id "The paved lane joins Mirror Turn."
            loop-fact.id "A small blue cotton loop with gray trim and a plain face."}
  :aliases {celia.id #("celia")
            bea.id #("bea")
            bryn.id #("bryn")
            loop-fact.id #("loop" "blue loop")}
  :fixtures [loop-fact.id patch tray post mat counter]
  :open-holders {patch "on" tray "on" post "on" mat "on"}
  :answers {"where is the loop" loop-place
            "where is the counter" counter-place
            "what is bea doing" bea-role
            "what did bea hear" heard-state
            "who handles the loop" loan-state
            "how is the round going" round-state}
  :village v))

(setv loop-question "where is the loop"
      counter-question "where is the counter"
      common #("ask bea what she heard"
               "ask bryn to replay the taps"
               "where is the counter"
               "slide the counter with bea"
               "where is the counter"
               "where is the loop"
               "ask celia about the loop"
               "where is the loop"
               "test the quiet loop with bryn"
               "change the caller with bea"))

(setv walkthroughs
 {"beat-end"
   (+ common
      #("choose the beat round with bea"
        "where is the counter"
        "follow the first beat with bea"
        "where is the counter"
        "follow the second beat with bea"
        "where is the counter"
        "where is the loop"
        "hang the loop for the beats with celia"
        "where is the loop"
        "finish the beat round with bryn"))
  "word-end"
   (+ common
      #("choose the word round with bea"
        "where is the counter"
        "follow the first direction from bea"
        "where is the counter"
        "follow the second direction from bea"
        "where is the counter"
        "where is the loop"
        "place the loop for the words with celia"
        "where is the loop"
        "finish the word round with bryn"))})

(setv optional-walkthroughs
 {"beat-end"
   #("ask bea what she heard"
     "ask bea what she wants"
     "ask bryn to replay the taps"
     "ask bryn about the bounce"
     "where is the counter"
     "slide the counter with bea"
     "where is the counter"
     "where is the loop"
     "ask celia about the loop"
     "where is the loop"
     "ask celia where the loop was"
     "test the quiet loop with bryn"
     "ask bea about the quiet test"
     "change the caller with bea"
     "ask bryn about listening"
     "ask celia about the pause"
     "choose the beat round with bea"
     "where is the counter"
     "follow the first beat with bea"
     "where is the counter"
     "follow the second beat with bea"
     "where is the counter"
     "where is the loop"
     "hang the loop for the beats with celia"
     "where is the loop"
     "finish the beat round with bryn")})
