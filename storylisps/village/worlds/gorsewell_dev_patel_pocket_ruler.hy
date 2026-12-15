"A small sound changes a rehearsal on Well Steps."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      ruler (v.fact "dev-patel-pocket-ruler")
      dev (v.fact "dev-patel")
      meera (v.fact "meera-patel")
      kiran (v.fact "kiran-patel")
      home (v.fact "gorsewell-23-well-steps")
      street (v.fact "well-steps")
      lane (v.fact "haw-lane"))

(assert (and (= (ruler.attribute "base") "wood")
             (= (ruler.one "owner") dev.id)
             (ruler.allowed? "shift" dev.id)))
(assert (and (= (get dev.fields "pronouns") "he")
             (= (get meera.fields "pronouns") "she")
             (= (get kiran.fields "pronouns") "they")))
(assert (and (= (get home.fields "access") "family")
             (= (home.one "street") street.id)))
(assert (and (= (street.attribute "access") "open")
             (in lane.id (street.targets "joins"))))
(assert (and (in dev.id (meera.targets "parent"))
             (in meera.id (kiran.targets "sibling"))))

(setv entry-room street.id
      anchor-facts #("dev-patel-pocket-ruler" "dev-patel" "meera-patel"
                     "kiran-patel" "gorsewell-23-well-steps" "well-steps"
                     "haw-lane")
      patch "rehearsal-patch"
      crate "rehearsal-crate"
      cloth "rehearsal-cloth"
      rail "rehearsal-rail"
      tin "rehearsal-tin"
      card "rehearsal-card")

(defn tin-place [w]
  (at-item w tin))

(defn ruler-place [w]
  (at-item w ruler.id))

(defn card-place [w]
  (at-item w card))

(defn sound-memory [w]
  (cond
    (in "trace-sound" w.story)
      "Kiran heard the tin strike the crate after their foot gently pushed it. They had thought its lid was tight."
    True
      "Kiran has heard the sudden clatter, but has not yet explained how it began."))

(defn measure-state [w]
  (if (in "measure-gap" w.story)
    "Dev used the length of his ruler to compare the gap beside the crate with the space at the rail. He did not give the gap a number."
    "Dev has not yet compared the spaces with his ruler."))

(defn rehearsal-state [w]
  (cond
    (in "sound-end" w.story)
      "Meera has tried the line with the tin as a sound to listen for."
    (in "quiet-end" w.story)
      "Meera has tried the line with the tin resting quietly in the cloth."
    (in "choose-sound" w.story)
      "Meera has chosen to use the sound. The choice itself did not move the tin."
    (in "choose-quiet" w.story)
      "Meera has chosen a quiet place for the tin. The choice itself did not move it."
    (in "compare-sounds" w.story)
      "Meera has two ways to try the line and has not chosen one yet."
    True
      "Meera wants her line to be heard; she has not yet compared the two ways of practising it."))

(setv story-type
  (connected-story
    "Meera and the Tin That Answered"
    street.id
    "A tin gives a sharp clatter against a wooden crate on Well Steps. Meera stops in the middle of a line; Kiran's foot is still beside the tin, and Dev turns at the sound. The tin has rolled onto a clear patch by the crate. Meera was practising outside, where a listener can stand back and hear her."
    "Help Meera find a way to rehearse with the unexpected sound."
    {"sound-end" #("tin-on-rail"
                   "Kiran listens to the last little ring. ‘It wants a turn too,’ they say quietly.")
     "quiet-end" #("tin-in-cloth"
                   "Kiran looks at the quiet tin. ‘It knows this part by heart,’ they say quietly.")}
    #(
      (Beat "listen-line" "listen-line" meera.id
        "Meera holds up a hand, then lets it fall. ‘I was trying to say, “The water is coming,” without shouting. I want the people at the back to hear it as something good.’ She looks at the tin, then at you. ‘Did you hear any of the words after that noise? Please be honest with me.’"
        "Meera wants her line to reach a listener without shouting."
        :pattern "listen to ?thing rehearse")

      (Beat "trace-sound" "trace-sound" kiran.id
        "Kiran crouches beside the patch but leaves the tin where it stopped. ‘I pushed it under the crate with my foot. I thought the lid was tight.’ They touch the loose lid with one finger; it clicks. ‘Oh. That was me.’ Meera says she heard the click more clearly than her own last word."
        "Kiran found that their push and the loose lid made the clatter."
        :after #("listen-line") :pattern "trace the sound with ?thing")

      (Beat "measure-gap" "measure-gap" dev.id
        "Dev takes his small wooden ruler from his pocket. He lays its length beside the gap at the crate, then holds it against the broad top of the low rail. ‘There is room there for the tin,’ he says, ‘and room for a card beside it.’ He sets his ruler on the crate, where everyone can see it."
        "Dev compared the spaces and set his ruler on the crate."
        :after #("trace-sound") :reveal #(#(ruler.id crate))
        :pattern "measure the gap with ?thing")

      (Beat "try-line" "try-line" meera.id
        "At your sign, Meera faces you from the other side of the crate. ‘The water is coming,’ she says, softly at first. Kiran gives the lid a little tap where the tin lies. The click takes the end of her sentence. Meera laughs once, then tries again, leaving a breath before the last word."
        "Meera tried her line against a small click."
        :after #("measure-gap") :pattern "try the line with ?thing")

      (Beat "compare-sounds" "compare-sounds" kiran.id
        "Kiran taps the lid once more, then stops it with a fingertip. ‘We could let it answer her,’ they say. ‘Or we could give it a soft bed and hear every word.’ Meera likes the first idea but wants to know whether the second makes the line clearer. She asks you to choose which one they should try."
        "Kiran offered a sound to answer the line or a quiet place for the tin."
        :after #("try-line") :pattern "compare the sounds with ?thing")

      (Beat "choose-sound" "choose-sound" meera.id
        "‘Let it answer,’ you say. Meera smiles and turns toward the low rail. ‘Then I can leave a space for it instead of trying to beat it.’ Kiran points to the broad top Dev measured. The tin is still on the patch; nobody has moved it yet. Meera waits while Kiran makes room for the new sound."
        "Meera chose to make space for the sound; the tin remains on the patch."
        :after #("compare-sounds") :group "rehearsal-choice"
        :pattern "choose the answer with ?thing")

      (Beat "rail-tin" "rail-tin" kiran.id
        "Kiran lifts the tin from the patch and sets it upright on the broad rail. Its lid gives one thin ring, then rests. They keep their hand beside it until it is still. ‘That one was not the answer,’ they say. ‘That was the tin getting ready.’ Meera holds back her line until Kiran steps away."
        "Kiran moved the tin from the patch to the rail."
        :after #("choose-sound") :reveal #(#(tin rail))
        :pattern "settle the tin on the rail with ?thing")

      (Beat "rail-card" "rail-card" meera.id
        "Kiran gives you a small card with Meera's line on it. You set it on the rail beside the tin, clear of the lid. Meera leans near enough to read, then steps back. ‘I don't need to look all the time,’ she says. ‘But I like knowing where the words are if my mind goes quiet.’"
        "The visitor placed Meera's card beside the tin on the rail."
        :after #("rail-tin") :reveal #(#(card rail))
        :pattern "set the card by the tin with ?thing")

      (Beat "hear-answer" "hear-answer" dev.id
        "Dev stands where you stood and listens. Meera says, ‘The water is coming,’ and leaves a breath. Kiran taps the lid once. This time the sound comes after the words rather than across them. Dev raises a finger. ‘I heard the whole line. The little ring made me wait for what might come next.’"
        "Dev heard the whole line before Kiran tapped the tin."
        :after #("rail-card") :pattern "hear the answer with ?thing")

      (Beat "sound-end" "sound-end" meera.id
        "Meera tries once more, looking at you rather than at the card. Her voice is warm and clear. Kiran waits for her breath and taps the lid; the ring is small, but it carries. Meera does not rush to fill the space after it. She gives Kiran a quick smile and lets the sound finish."
        "Meera completed the line with a tap after it."
        :after #("hear-answer") :pattern "finish the sounding line with ?thing")

      (Beat "choose-quiet" "choose-quiet" meera.id
        "‘Let's hear it without the tin,’ you say. Meera nods toward the folded cloth on the crate. ‘I want to know what my voice does on its own.’ Kiran looks at the tin on the patch and holds out both hands, ready to lift it. The choice has not moved the tin; Meera waits for them."
        "Meera chose a quiet trial; the tin remains on the patch."
        :after #("compare-sounds") :group "rehearsal-choice"
        :pattern "choose the quiet line with ?thing")

      (Beat "cloth-tin" "cloth-tin" kiran.id
        "Kiran lifts the tin from the patch and lowers it into the fold of cloth on the crate. The lid gives a short click, then the cloth holds it still. They press the cloth around the base, leaving the lid uncovered. ‘A bed, not a hat,’ they say. Meera can see the tin while she speaks."
        "Kiran moved the tin from the patch into the cloth."
        :after #("choose-quiet") :reveal #(#(tin cloth))
        :pattern "nest the tin in the cloth with ?thing")

      (Beat "crate-card" "crate-card" meera.id
        "Kiran gives you the card with Meera's line on it. You place it on the crate beside the folded cloth, leaving the tin in view. Meera reads the words once, then looks up at you. ‘I keep making the last one too small,’ she says. ‘Tell me if it reaches you this time.’"
        "The visitor placed Meera's card beside the cloth on the crate."
        :after #("cloth-tin") :reveal #(#(card crate))
        :pattern "set the card by the cloth with ?thing")

      (Beat "hear-quiet" "hear-quiet" meera.id
        "Meera takes a breath. ‘The water is coming.’ The final word reaches you without the click over it. Dev, standing a little farther back, cups his hand beside one ear and nods. Meera tries the word again, giving it more time instead of more force. Kiran watches the lid; it does not move."
        "Meera tried the line without a click and gave the last word more time."
        :after #("crate-card") :pattern "hear the quiet line with ?thing")

      (Beat "quiet-end" "quiet-end" kiran.id
        "Kiran takes Dev's place as the listener. Meera speaks the whole line once more, and Kiran repeats the last word back to her. ‘Coming.’ She grins at the answer. The tin remains in the cloth, its lid visible, while the card stays beside it. There is a moment of quiet before Kiran speaks again."
        "Kiran heard and repeated Meera's last word."
        :after #("hear-quiet") :pattern "finish the quiet trial with ?thing")

      (Beat "detail-words" "detail-words" meera.id
        "‘I like that line because it can be happy or a warning,’ Meera says. She tries the first three words in a low voice, then lets the last one rise. ‘Today I want the happy one. Not a shout from a hill; more like telling someone who has been waiting with an empty jug.’"
        "Meera explained the feeling she wants in the line."
        :after #("listen-line") :pattern "ask ?thing about the words")

      (Beat "detail-push" "detail-push" kiran.id
        "Kiran shows you the little movement they made with their foot, well away from the tin. ‘I only meant to get it out of Meera's way. I didn't know the lid would jump.’ They make a face at their boot. ‘It can be very useful without asking me first.’ Meera's smile appears over the crate."
        "Kiran showed the movement that had gently pushed the tin."
        :after #("trace-sound") :pattern "ask ?thing about the push")

      (Beat "detail-ruler" "detail-ruler" dev.id
        "Dev points to his ruler. ‘It is a handy length to compare with a small space. I used the whole piece, not a number on it.’ He turns his hand to show the length again without moving the ruler. ‘The rail has room for the tin and a card. That doesn't tell us how the line will sound.’"
        "Dev explained the comparison he made with his ruler."
        :after #("measure-gap") :pattern "ask ?thing about the comparison")

      (Beat "detail-breath" "detail-breath" meera.id
        "Meera puts a hand lightly against her chest. ‘When I heard the click, I tried to finish faster. That made the last word smaller.’ She gives the word a little more room in her mouth. ‘A breath can be part of a line too. I often forget that when someone is listening.’"
        "Meera noticed that rushing made her last word smaller."
        :after #("try-line") :pattern "ask ?thing about her breath")

      (Beat "detail-lid" "detail-lid" kiran.id
        "‘The lid makes a different sound if I tap the edge,’ Kiran says. They tap a finger against their own palm to show you the movement rather than touching the tin. ‘I heard the sharp one when it hit the crate. I can make a smaller one on purpose, if that is the one we want.’"
        "Kiran described the sharp sound and a smaller possible tap."
        :after #("trace-sound") :pattern "ask ?thing about the lid")

      (Beat "detail-listener" "detail-listener" dev.id
        "Dev moves one step back and then returns. ‘From here I hear the words differently from the person saying them,’ he says. ‘I can tell Meera what reached me, but I can't tell her what she meant to say.’ He gives her a quick smile. ‘That part is hers. I can lend her my ears.’"
        "Dev offered to listen from farther back."
        :after #("try-line") :pattern "ask ?thing about listening")

      (Beat "detail-space" "detail-space" meera.id
        "Meera points along the public path, away from the crate. ‘I want a listener to have a little distance, not to stand right against me.’ She takes a step back herself and sees you more easily. ‘There. You can hear the line as a line, and I can see whether you caught the end.’"
        "Meera showed where a listener can stand back."
        :after #("listen-line") :pattern "ask ?thing about the space")
      )
    :rooms [street.id lane.id home.id]
    :closed [home.id]
    :cast {dev.id street.id meera.id street.id kiran.id street.id}
    :props {ruler.id dev.id patch street.id crate street.id cloth crate
            rail street.id tin patch card kiran.id}
    :local {patch (Entity "feature" "the clear patch" #("patch")
                    "A clear patch beside the crate.")
            crate (Entity "feature" "the wooden crate" #("crate")
                    "A wooden crate with a flat top.")
            cloth (Entity "feature" "the folded cloth" #("cloth")
                    "A soft cloth folded on the crate.")
            rail (Entity "feature" "the low rail" #("rail")
                    "A low rail with a broad, flat top.")
            tin (Entity "feature" "the small tin" #("tin")
                    "A small tin with a loose lid.")
            card (Entity "feature" "the line card" #("card")
                    "A small card with Meera's line written on it.")}
    :fixtures [ruler.id patch crate cloth rail tin card]
    :open-holders {patch "on" crate "on" cloth "in" rail "on"}
    :aliases {dev.id #("dev") meera.id #("meera") kiran.id #("kiran")
              ruler.id #("ruler" "pocket ruler")}
    :answers {"where is the tin" tin-place
              "where is devs ruler" ruler-place
              "where is the card" card-place
              "what did kiran hear" sound-memory
              "what did dev measure" measure-state
              "how will meera rehearse" rehearsal-state}
    :village v))

(setv common #("listen to meera rehearse"
               "trace the sound with kiran"
               "measure the gap with dev"
               "try the line with meera"
               "compare the sounds with kiran")
      sound-route #("choose the answer with meera"
                    "settle the tin on the rail with kiran"
                    "set the card by the tin with meera"
                    "hear the answer with dev"
                    "finish the sounding line with meera")
      quiet-route #("choose the quiet line with meera"
                    "nest the tin in the cloth with kiran"
                    "set the card by the cloth with meera"
                    "hear the quiet line with meera"
                    "finish the quiet trial with kiran")
      walkthroughs {"sound-end" (+ common sound-route)
                    "quiet-end" (+ common quiet-route)}
      optional-walkthroughs
        {"sound-end"
          (+ common
             #("ask meera about the words"
               "ask kiran about the push"
               "ask dev about the comparison"
               "ask meera about her breath"
               "ask kiran about the lid"
               "ask dev about listening"
               "ask meera about the space")
             sound-route)
         "quiet-end"
          (+ common
             #("ask meera about the space"
               "ask dev about listening"
               "ask kiran about the lid"
               "ask meera about her breath"
               "ask dev about the comparison"
               "ask kiran about the push"
               "ask meera about the words")
             quiet-route)})
