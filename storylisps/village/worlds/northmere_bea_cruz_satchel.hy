"A listening game on Northmere Lane."
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      satchel (v.fact "bea-cruz-satchel")
      bea (v.fact "bea-cruz")
      pavel (v.fact "pavel-cruz")
      lane (v.fact "northmere-lane")
      home (v.fact "northmere-21-northmere-lane")
      greenhouse (v.fact "northmere-greenhouse")
      mat "beas-sound-game-mat"
      tray "beas-sound-game-tray"
      tin "beas-sound-game-tin")

(assert (and (= (satchel.one "owner") bea.id)
             (satchel.allowed? "shift" bea.id)
             (satchel.allowed? "lend" bea.id)))
(assert (= (satchel.attribute "base") "cloth"))
(assert (and (= (get bea.fields "pronouns") "she")
             (= (get pavel.fields "pronouns") "he")))
(assert (and (= (get home.fields "access") "family")
             (= (get greenhouse.fields "access") "staff")))
(assert (= (lane.attribute "access") "open"))

(setv entry-room lane.id
      anchor-facts #("bea-cruz-satchel" "bea-cruz" "pavel-cruz"
                     "northmere-lane" "northmere-21-northmere-lane"
                     "northmere-greenhouse"))

(defn satchel-place [w]
  (at-item w satchel.id))

(defn first-sound [w]
  (cond
    (in "repeat-sound" w.story)
      "Bea repeated the sound. The soft scrape came from her cloth satchel on the mat."
    (in "set-sound" w.story)
      "You heard a soft scrape, but the first sound has not yet been repeated."
    (in "turn-away" w.story)
      "You are waiting with your back turned. The first sound has not been made."
    True
      "The listening round has not started."))

(defn listener-state [w]
  (cond
    (in "switch-roles" w.story)
      "You are the caller now. Pavel is the listener, with his eyes turned away; Bea can watch and help."
    (in "turn-away" w.story)
      "You are the listener for the first half. Bea and Pavel can see the sound."
    True
      "Bea has invited you to listen first, but you have not turned away."))

(defn pavel-view [w]
  (cond
    (in "change-mind" w.story)
      "Pavel no longer wants to depend on a loud thump from the cloth satchel. He is willing to try either its soft sound or the tin."
    (in "guess-sound" w.story)
      "Pavel thinks the satchel can make a clear thump if it is set down again."
    (in "set-sound" w.story)
      "Pavel expected a thump from the satchel, but you heard only a soft sound."
    True
      "Pavel wants a sound that the listener can name."))

(defn choice-state [w]
  (cond
    (in "hand-end" w.story)
      "You made a soft sound with Bea's satchel. Bea has it in her hand."
    (in "tray-end" w.story)
      "You tapped the tin. Bea's satchel remains on the tray."
    (in "brush-bag" w.story)
      "You brushed the satchel while Bea held it. Pavel has heard the sound."
    (in "lift-bag" w.story)
      "Bea is holding the satchel out for your soft sound."
    (in "tap-tin" w.story)
      "You tapped the tin; the satchel is on the tray."
    (in "slide-bag" w.story)
      "The satchel is on the tray. The tin has not yet been tapped for Pavel."
    (in "choose-hand" w.story)
      "You chose the soft satchel sound. The satchel is still on the mat."
    (in "choose-tray" w.story)
      "You chose the tin sound. The satchel is still on the mat."
    (in "permission" w.story)
      "Both sounds are ready to be chosen; the satchel is still on the mat."
    True
      "The second sound has not been chosen."))

(defn guess-state [w]
  (cond
    (in "repeat-sound" w.story)
      "Your first guess was a tap. Bea's repeat showed that the sound was her satchel moving on the mat."
    (in "guess-sound" w.story)
      "You guessed a tap. Bea has not repeated the sound yet."
    (in "set-sound" w.story)
      "You have heard the first sound but have not guessed what made it."
    True
      "There has not been a first guess."))

(setv story-type
  (connected-story
    "Bea's Satchel Makes a Small Sound"
    lane.id
    "A soft scrape stops Bea in the middle of a step on Northmere Lane. She has her blue cloth satchel, and Pavel has brought a mat, a tray and a little tin for a sound game. ‘That was almost nothing,’ Bea says. ‘Can we make almost nothing into a turn?’ She wants you to listen without looking first. Pavel wants a sound you can name. The three of you stay outside on the paved lane."
    "Listen to the first sound, then become the caller for Pavel."
    {"tray-end" #("tin-on-tray"
                  "The tin rests on the tray beside Bea's satchel. Pavel turns back with a smile.")
     "hand-end" #("satchel-in-hand"
                  "Bea holds her satchel again. Pavel turns back with the soft sound still in mind.")}
    #(
      (Beat "turn-away" "turn-away" bea.id
        "Bea points out a clear place on the lane and asks you to turn your back for the first half of a round. ‘No looking until we change places,’ she says. You turn. The paving is firm under your shoes, and you can hear Pavel take a step. Bea says she will make one sound; you can ask for it again before guessing a second time."
        "You agreed to listen without looking for the first half."
        :pattern "turn away with ?thing")

      (Beat "set-sound" "set-sound" bea.id
        "Pavel says, ‘Set it down, Bea. It should make a good thump.’ Behind you there is only a small scrape, then silence. Bea has set her satchel on the mat, but she does not name it yet. Pavel asks whether you heard the thump he expected. You heard something, though it was so soft that you cannot tell him what made it."
        "Bea set the satchel on the mat; the expected thump did not come."
        :after #("turn-away")
        :reveal #(#(satchel.id mat))
        :pattern "invite ?thing to set the sound")

      (Beat "guess-sound" "guess-sound" pavel.id
        "‘A tap?’ you ask. Pavel gives a short laugh. ‘Not a tap, though I thought it would sound more like one.’ He can see what Bea used; you still have your back turned. Bea does not tell you the answer yet. Pavel suggests setting the same thing down again, harder this time, but she asks to try it her own way first."
        "The first guess was a tap, and Pavel said it was wrong."
        :after #("set-sound")
        :pattern "guess the sound with ?thing")

      (Beat "repeat-sound" "repeat-sound" bea.id
        "Bea moves the satchel a little across the mat. You hear a soft, dry scrape, followed by a tiny rustle. ‘My satchel,’ she says at last. ‘It is cloth, not a tin.’ You turn your head only when she says the first sound is finished. The small blue bag is on the mat. Pavel looks at it, then at the tin on the tray."
        "Bea repeated the scrape and named her satchel."
        :after #("guess-sound")
        :pattern "invite ?thing to repeat the sound")

      (Beat "test-mat" "test-mat" pavel.id
        "Pavel taps the bare edge of the mat with one finger, and you tap it too. The sound is dull and short. Bea brushes the cloth of her satchel; that makes a different, softer rustle. ‘I heard two things that time,’ you say. Pavel bends close to the mat, listening instead of watching your hands. He tries one more gentle tap and nods."
        "You compared the dull mat tap with the satchel's rustle."
        :after #("repeat-sound")
        :pattern "test the mat with ?thing")

      (Beat "change-mind" "change-mind" pavel.id
        "‘I was wrong about the thump,’ Pavel says. ‘The cloth and the mat made a much smaller sound than I thought.’ He had wanted Bea to set the bag down harder, but now he shakes his head. ‘We can use the small sound as it is, or use the tin if we want a tap.’ Bea grins. ‘A small sound still gets a turn.’"
        "Pavel changed his mind after hearing the mat and cloth."
        :after #("test-mat")
        :pattern "compare the sounds with ?thing")

      (Beat "switch-roles" "switch-roles" pavel.id
        "Half the round is done. Pavel turns away and closes his eyes, taking your place as listener. You become the caller: you will choose and make the next sound. Bea stays where she can see both the mat and Pavel. ‘Don't tell me which one,’ he says. ‘Give me time to listen.’ A breeze passes along the lane and the tin gives a faint click."
        "Pavel became the listener and you became the caller."
        :after #("change-mind")
        :pattern "change places with ?thing")

      (Beat "permission" "permission" bea.id
        "Bea says you may shift her satchel for this turn. She would like it off the mat before the game ends, but she is happy either to hold it or to have it rest on the tray. ‘Tell me which sound you want,’ she says. The bag stays where it is while you decide. Pavel waits facing away, his hands at his sides."
        "Bea allowed you to shift her satchel for the turn."
        :after #("switch-roles")
        :pattern "ask ?thing about shifting the satchel")

      (Beat "choose-tray" "choose-tray" bea.id
        "You tell Bea you want Pavel to hear the tin. She points to a clear part of the tray beside it. ‘My satchel can rest there while you tap,’ she says quietly, so Pavel cannot hear the choice. You have not moved the bag yet. The mat and the tray are close enough for you to reach without stepping into the lane."
        "You chose the tin; the satchel remains on the mat."
        :after #("permission") :group "sound-choice"
        :pattern "choose the tin with ?thing")

      (Beat "slide-bag" "slide-bag" bea.id
        "With Bea's permission, you lift her satchel from the mat and set it on the clear part of the tray. Its cloth side settles beside the little tin. Bea keeps a hand near the tray while you move it, then takes her hand away. Pavel hears the faint scrape but does not turn. ‘That was not the sound yet,’ you tell him."
        "You moved Bea's satchel from the mat to the tray."
        :after #("choose-tray")
        :reveal #(#(satchel.id tray))
        :pattern "slide the satchel onto the tray with ?thing")

      (Beat "tap-tin" "tap-tin" bea.id
        "You tap the little tin once with a finger. A bright, short click cuts through the quiet on the lane. Bea holds up one finger to you, asking for a pause, and you wait rather than giving Pavel another sound at once. The tin stays on the tray beside the satchel. Pavel tilts his head, still facing away from both of you."
        "You tapped the tin once for Pavel."
        :after #("slide-bag")
        :pattern "tap the tin for ?thing")

      (Beat "tin-guess" "tin-guess" pavel.id
        "‘The tin,’ Pavel says. ‘I heard the click after the scrape. I nearly guessed at the scrape, but you told me that was not the sound.’ Bea laughs softly and asks whether he wants to hear the tap again. He says he does, so you tap the tin once more. This time he names it before the sound has quite gone."
        "Pavel named the tin after hearing the chosen tap."
        :after #("tap-tin")
        :pattern "hear the tin guess from ?thing")

      (Beat "tray-end" "tray-end" bea.id
        "Pavel turns around. Bea touches the side of her satchel where it rests on the tray, then leaves it there beside the tin. ‘That click was easy to find,’ she says. Pavel answers, ‘And I had to wait for it. The first scrape was not the turn.’ You lift your hand away from the tin and give Bea room at the tray."
        "Bea's satchel remains visible on the tray after the tin turn."
        :after #("tin-guess")
        :pattern "end the tin turn with ?thing")

      (Beat "choose-hand" "choose-hand" bea.id
        "You tell Bea you want to make the soft satchel sound. She offers to hold the bag out so you can brush its cloth while Pavel listens. ‘I'll keep my fingers on the handle,’ she says quietly. You agree, but the satchel is still on the mat for now. Pavel cannot see your choice and does not ask to be told."
        "You chose the soft satchel sound; the bag remains on the mat."
        :after #("permission") :group "sound-choice"
        :pattern "choose the soft sound with ?thing")

      (Beat "lift-bag" "lift-bag" bea.id
        "At your request, Bea lifts her satchel from the mat by its handle. She holds it out between you, away from the tray and tin. The cloth moves with a little rustle; you tell Pavel that the chosen sound is still to come. He keeps his eyes closed. Bea steadies the handle, leaving a broad plain side of the bag free for your hand."
        "Bea lifted her satchel and holds it out for you."
        :after #("choose-hand")
        :reveal #(#(satchel.id bea.id))
        :pattern "lift the satchel with ?thing")

      (Beat "brush-bag" "brush-bag" bea.id
        "You brush your fingertips once across the blue cloth while Bea holds the satchel steady. The sound is much quieter than a tin tap, a dry whisper of cloth against your hand. You wait. Pavel leans his head a little toward the sound, but keeps his eyes closed. Bea watches him and makes no sign that could give the answer away."
        "You brushed the held satchel once for Pavel."
        :after #("lift-bag")
        :pattern "brush the satchel for ?thing")

      (Beat "soft-guess" "soft-guess" pavel.id
        "‘Cloth?’ Pavel says. He asks for another sound before he names the thing. You brush the satchel again, and this time he says, ‘Bea's bag.’ Bea gives a pleased little laugh. Pavel keeps his eyes shut until you say the guessing is over. ‘I nearly called it a sleeve,’ he admits. ‘The second sound gave me a little more time.’"
        "Pavel asked for a repeat and named the satchel."
        :after #("brush-bag")
        :pattern "hear the soft guess from ?thing")

      (Beat "hand-end" "hand-end" bea.id
        "Pavel turns around as Bea brings her satchel back to her side. She keeps its handle in her hand. ‘You listened for the little sound,’ she tells him. He smiles. ‘And I didn't need a thump after all.’ You take your hand away from the cloth. The mat is clear, and the tin still rests on the tray beside it."
        "Bea keeps the satchel in her hand after the soft turn."
        :after #("soft-guess")
        :pattern "end the soft turn with ?thing")

      (Beat "bea-earlier" "bea-earlier" bea.id
        "Bea tells you why she repeated the first sound rather than setting the satchel down harder. ‘I wanted you to hear what it really did,’ she says. ‘If I made a different sound, you might guess that one instead.’ She rubs a finger and thumb together to show the small movement she used. Her low voice is easy to hear on the quiet lane."
        "Bea explained why she repeated the first soft sound."
        :after #("repeat-sound")
        :pattern "ask ?thing about the first repeat")

      (Beat "pavel-wish" "pavel-wish" pavel.id
        "Pavel says he likes a game where a listener has enough time to answer. ‘A quick sound can be gone before I have a word for it,’ he says. He taps one finger against his other hand, then lets the silence last. ‘A repeat gives me another chance, not another answer.’ Bea says she likes making the sounds as much as naming them."
        "Pavel explained why he values time and a repeat."
        :after #("turn-away")
        :pattern "ask ?thing about listening time")

      (Beat "bea-bag" "bea-bag" bea.id
        "‘It's my satchel,’ Bea says. ‘I brought it out from home for the game.’ She describes its blue cloth and plain sides, and the handle that fits in her hand. ‘It can carry things, but today I wanted to hear what the cloth does.’ She says a bag need not make a big noise to give a listener something to work out."
        "Bea described her own cloth satchel."
        :after #("repeat-sound")
        :pattern "ask ?thing about her satchel")

      (Beat "pavel-guess" "pavel-guess" pavel.id
        "Pavel remembers your first guess. ‘You said a tap. I knew what Bea had used, so it was easy for me to say no.’ He gives a small shrug. ‘You had only the sound, and I had a view of her hands. Those weren't the same things to start from.’ Bea says she enjoyed hearing you ask for the sound again."
        "Pavel distinguished what he saw from what you heard."
        :after #("repeat-sound")
        :pattern "ask ?thing about the first guess")
      )
    :rooms [lane.id home.id greenhouse.id]
    :closed [home.id greenhouse.id]
    :cast {bea.id lane.id pavel.id lane.id}
    :props {satchel.id bea.id mat lane.id tray lane.id tin tray}
    :local {mat (Entity "feature" "the game mat" #("mat")
                        "A small mat on the paving.")
            tray (Entity "feature" "the game tray" #("tray")
                         "A tray with room beside the little tin.")
            tin (Entity "feature" "the little tin" #("tin")
                        "A little tin that makes a short click when tapped.")}
    :fixtures [satchel.id mat tray tin]
    :open-holders {mat "on" tray "on"}
    :aliases {bea.id #("bea") pavel.id #("pavel") satchel.id #("satchel")}
    :answers {"where is beas satchel" satchel-place
              "what was the first sound" first-sound
              "who is listening" listener-state
              "what does pavel think" pavel-view
              "which sound was chosen" choice-state
              "what happened to the first guess" guess-state}
    :village v))

(setv common
  #("turn away with bea"
    "where is beas satchel"
    "invite bea to set the sound"
    "where is beas satchel"
    "guess the sound with pavel"
    "invite bea to repeat the sound"
    "test the mat with pavel"
    "compare the sounds with pavel"
    "change places with pavel"
    "ask bea about shifting the satchel"))

(setv walkthroughs
  {"tray-end"
   (+ common
      #("where is beas satchel"
        "choose the tin with bea"
        "where is beas satchel"
        "slide the satchel onto the tray with bea"
        "where is beas satchel"
        "tap the tin for bea"
        "hear the tin guess from pavel"
        "end the tin turn with bea"))
   "hand-end"
   (+ common
      #("where is beas satchel"
        "choose the soft sound with bea"
        "where is beas satchel"
        "lift the satchel with bea"
        "where is beas satchel"
        "brush the satchel for bea"
        "hear the soft guess from pavel"
        "end the soft turn with bea"))})

(setv optional-walkthroughs
  {"tray-end"
   (+ common
      #("ask bea about the first repeat"
        "ask pavel about listening time"
        "ask bea about her satchel"
        "ask pavel about the first guess"
        "what does pavel think"
        "where is beas satchel"
        "choose the tin with bea"
        "where is beas satchel"
        "slide the satchel onto the tray with bea"
        "where is beas satchel"
        "tap the tin for bea"
        "hear the tin guess from pavel"
        "end the tin turn with bea"))
   "hand-end"
   (+ common
      #("ask bea about the first repeat"
        "ask pavel about listening time"
        "ask bea about her satchel"
        "ask pavel about the first guess"
        "who is listening"
        "where is beas satchel"
        "choose the soft sound with bea"
        "where is beas satchel"
        "lift the satchel with bea"
        "where is beas satchel"
        "brush the satchel for bea"
        "hear the soft guess from pavel"
        "end the soft turn with bea"))})
