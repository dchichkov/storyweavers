"An interrupted listening round on Miller Row."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      mat (v.fact "alderbank-21-miller-row-doormat")
      home (v.fact "alderbank-21-miller-row")
      road (v.fact "miller-row")
      mara (v.fact "mara-venn")
      elin (v.fact "elin-venn")
      token "miller-listen-token"
      paving "miller-listen-paving")

(assert (and (= (mat.attribute "base") "coir")
             (= (mat.one "owner") home.id)))
(assert (and (= (get home.fields "access") "family")
             (= (home.one "street") road.id)))
(assert (and (= (road.attribute "access") "open")
             (in home.id (road.targets "buildings"))))
(assert (and (= (get mara.fields "pronouns") "she")
             (= (get elin.fields "pronouns") "she")
             (= (elin.one "parent") mara.id)))
(assert (not (mat.allowed? "shift" mara.id)))

(setv entry-room road.id
      anchor-facts #("alderbank-21-miller-row-doormat"
                     "alderbank-21-miller-row"
                     "miller-row"
                     "mara-venn"
                     "elin-venn"))

(defn token-place [w]
  (at-item w token))

(defn listener-state [w]
  (cond
    (or (.get w.story "mat-end") (.get w.story "paving-end"))
      "Mara listened to the second half and has turned around. The round is finished."
    (.get w.story "switch")
      "Mara is the listener now. Elin is calling the second half, and you are making the taps."
    (.get w.story "show")
      "Elin has turned around to hear where the first two taps were made. The next listener has not turned away yet."
    True
      "Elin is the listener for the first half. She is turned away and can only hear the taps."))

(defn guess-state [w]
  (cond
    (.get w.story "show")
      "Elin first guessed that both taps were on the paving. You told her that the first was on the mat and the second on the paving."
    (.get w.story "guess")
      "Elin guessed that both taps were on the paving. She has not yet been told where they were made."
    True
      "Elin has not yet given her guess for the first two taps."))

(defn tap-state [w]
  (cond
    (.get w.story "mat-fourth")
      "The first tap was on the mat, the second on the paving, and both taps in the second half were on the mat."
    (.get w.story "paving-fourth")
      "The first tap was on the mat, the second on the paving, and both taps in the second half were on the paving."
    (.get w.story "mat-third")
      "The first tap was on the mat, the second on the paving, and the first tap of the second half was on the mat."
    (.get w.story "paving-third")
      "The first tap was on the mat, the second on the paving, and the first tap of the second half was on the paving."
    (.get w.story "stone-tap")
      "The first tap was on the mat and the second was on the paving."
    (.get w.story "mat-tap")
      "The first tap was on the mat. The second tap has not yet been made."
    True
      "No tap has been made in this round yet."))

(defn choice-state [w]
  (cond
    (.get w.story "mat-end")
      "You chose the mat for the second half. Elin has the token now."
    (.get w.story "paving-end")
      "You chose the paving for the second half. Mara has the token now."
    (.get w.story "choose-mat")
      "You chose the mat for the second half. That choice did not move the token."
    (.get w.story "choose-paving")
      "You chose the paving for the second half. That choice did not move the token."
    True
      "The place for the second half has not been chosen."))

(setv story-type
  (connected-story
    "The Quiet Tap at Twenty One"
    road.id
    "A sharp tap cuts across Miller Row, then a much softer one almost disappears under a passing step. Elin stands turned away from her home, listening. ‘Both on the paving,’ she says. Mara holds up a little wooden token. ‘Not quite. Want another round?’ Elin grins and asks you to make the taps this time. The blue mat rests at the front door; you can see it from the public way."
    "Make two taps for Elin, change the listener halfway through, and finish the round with a handover."
    {"mat-end" #("token-with-elin" "Elin holds the wooden token, ready to make a round of her own.")
     "paving-end" #("token-with-mara" "Mara has the wooden token back, and the last clear tap is still in Elin's ear.")}

    #((Beat "invite" "invite-listener" elin.id
       "‘All right,’ Elin says, keeping her back to the mat. ‘Don't tell me where your hand is. I get two sounds, then I have to say where they came from.’ Her voice is bright, but she presses her lips together to listen. Mara rolls the wooden token across her palm. The first round was only a try; this one will be yours to make."
       "Elin is ready to listen to the first half."
       :pattern "invite ?thing to listen")

      (Beat "lend" "offer-token" mara.id
       "Mara sets the wooden token on a clear patch of paving beside you. ‘It's light,’ she says. ‘Try the flat side, not the edge. I want to hear whether Elin can tell the places apart without looking.’ The token gives a little click as it lands. Elin keeps facing away; she knows Mara has offered it, but not where you will tap."
       "Mara offered the token on the paving."
       :after #("invite")
       :reveal #(#(token paving))
       :pattern "ask ?thing for the token")

      (Beat "mat-tap" "tap-first-mat" token
       "You lower the flat side of the token onto the blue coir mat. There is a soft, short sound, more a dull tick than a click. The mat stays where it is at the front door. Elin tilts her head but does not turn. Mara raises one finger for the first tap, then remembers that Elin can't see her and says, ‘One.’"
       "You made the first tap on the mat."
       :after #("lend") :carry #(token)
       :pattern "tap the mat with ?thing")

      (Beat "stone-tap" "tap-first-stone" token
       "You bring the token down on the clear paving. This time it makes a crisp click. ‘Two,’ Mara says softly. Elin gives a quick nod, still facing away. The token remains in your hand; neither tap has shifted the mat. A boot passes on the street, and Elin waits for its steps to fade before she offers her answer."
       "You made the second tap on the paving."
       :after #("mat-tap") :carry #(token)
       :pattern "tap the paving with ?thing")

      (Beat "guess" "hear-first-guess" elin.id
       "‘Both on the paving,’ Elin says. ‘The first was just farther away, wasn't it?’ Mara starts to say yes, then stops. She had heard two sounds too, and the first was so faint that she almost took Elin's answer for her own. Elin laughs at the pause. ‘That's not a yes. Tell me what I missed before I turn around.’"
       "Elin guessed that both taps were on the paving."
       :after #("stone-tap")
       :pattern "hear the guess from ?thing")

      (Beat "show" "show-first-place" elin.id
       "You tell Elin that the first tap was on the coir mat and the second was on the paving. She turns and looks from the blue oval to the clear patch. ‘I heard it, but I gave it the wrong place,’ she says. Mara admits she nearly agreed without checking. Elin points to the mat: ‘It swallowed most of that click.’"
       "Elin learned where the first two taps were made."
       :after #("guess")
       :pattern "show the first place to ?thing")

      (Beat "switch" "switch-listener" mara.id
       "‘My turn not to look,’ Mara says. She turns toward the street, away from your hand and the two tapping places. Elin takes over calling the round, her bright voice replacing Mara's soft count. You will still make the taps. Mara asks for two more, and Elin says you may choose the same place twice. Neither of them reaches for the token."
       "Mara became the listener and Elin became the caller."
       :after #("show")
       :pattern "switch roles with ?thing")

      (Beat "choose-mat" "choose-soft-place" elin.id
       "You tell Elin quietly that you will use the mat for both remaining taps. She looks at the blue oval, then holds up two fingers where Mara cannot see them. ‘I'll call the count, not the place,’ she whispers. The token is still in your hand. Mara waits facing the street, trying not to turn at the sound of your voices."
       "You chose the mat for the second half."
       :after #("switch") :group "second-place"
       :pattern "choose the mat with ?thing")

      (Beat "mat-third" "tap-soft-third" token
       "Elin says, ‘Ready, Mara?’ At the answer, you tap the token flat against the coir. The small dull tick is almost lost beneath a step on the paving. Mara holds up a hand, asking for a moment to separate the sounds. Elin waits until the step has passed. ‘That was the first of yours,’ she says, without naming the place."
       "You made Mara's first tap on the mat."
       :after #("choose-mat") :carry #(token)
       :pattern "make the soft tap with ?thing")

      (Beat "mat-cue" "call-soft-count" elin.id
       "Elin draws a breath and calls, ‘One done. Another coming.’ She makes the words a little louder than the tap, then grins at you. Mara keeps her back turned. ‘You sound pleased with yourself,’ she says. ‘I am,’ Elin answers, ‘but that doesn't tell you where it was.’ She points to the mat and waits for your hand."
       "Elin called the count without naming the place."
       :after #("mat-third")
       :pattern "hear the soft count from ?thing")

      (Beat "mat-fourth" "tap-soft-fourth" token
       "You tap the mat a second time. Again the coir makes the wooden sound short and soft. ‘Two,’ Elin calls. Mara is quiet for a moment, with the street at her feet and the mat behind her. She has heard both taps but has not answered yet. Elin opens her hand toward you, ready to receive the token after Mara's guess."
       "You made Mara's second tap on the mat."
       :after #("mat-cue") :carry #(token)
       :pattern "repeat the soft tap with ?thing")

      (Beat "mat-end" "give-soft-token" elin.id
       "‘Both on the mat,’ Mara says, and turns to see Elin's open hand. You pass Elin the wooden token. She closes her fingers around it, then laughs. ‘I thought the quiet one was paving. You got two quiet ones and didn't make my mistake.’ Mara smiles. ‘I nearly did before. Now you get to make a round for me.’"
       "Elin received the token after Mara's guess."
       :after #("mat-fourth") :carry #(token)
       :reveal #(#(token elin.id))
       :pattern "give the token to ?thing")

      (Beat "choose-paving" "choose-clear-place" elin.id
       "You tell Elin quietly that you will use the paving for both remaining taps. She looks toward the clear patch and nods. ‘I'll call the count, not the place,’ she whispers. The token is still in your hand; choosing has not made a sound. Mara keeps facing the street, waiting with her hands at her sides and her head slightly tilted."
       "You chose the paving for the second half."
       :after #("switch") :group "second-place"
       :pattern "choose the paving with ?thing")

      (Beat "paving-third" "tap-clear-third" token
       "Elin calls, ‘Ready, Mara?’ You tap the token flat on the paving. A clean click answers her voice. Mara starts to speak, then shuts her mouth and listens instead. ‘That's only one,’ Elin tells her. A passing boot makes a heavier sound on the street, and Mara waits for it to fade before she puts her hand down again."
       "You made Mara's first tap on the paving."
       :after #("choose-paving") :carry #(token)
       :pattern "make the clear tap with ?thing")

      (Beat "paving-cue" "call-clear-count" elin.id
       "‘One done. Another coming,’ Elin calls. She keeps her voice level, though her smile is wide. Mara says, ‘I nearly answered already.’ Elin shakes her head, then remembers Mara cannot see it. ‘Wait for the second,’ she says. She points to the paving for you and steps back so there is room for your hand beside the clear patch."
       "Elin called the count without naming the place."
       :after #("paving-third")
       :pattern "hear the clear count from ?thing")

      (Beat "paving-fourth" "tap-clear-fourth" token
       "You bring the token down on the paving again. The second click is as clear as the first. ‘Two,’ Elin calls. Mara stands still, listening to the last sound fade. She has not answered yet. Elin looks at the token in your hand, then at Mara, and says that Mara can have it back after she makes her guess."
       "You made Mara's second tap on the paving."
       :after #("paving-cue") :carry #(token)
       :pattern "repeat the clear tap with ?thing")

      (Beat "paving-end" "return-clear-token" mara.id
       "‘Both on the paving,’ Mara says. She turns and holds out her hand. You return the wooden token to her, and she closes her fingers over it. Elin gives a little clap. ‘You waited for both!’ Mara smiles. ‘I wanted to answer after one. The second made me sure what I had heard.’ She rolls the token once across her palm."
       "Mara received the token after her guess."
       :after #("paving-fourth") :carry #(token)
       :reveal #(#(token mara.id))
       :pattern "return the token to ?thing")

      (Beat "optional-mat" "feel-coir-edge" mat.id
       "At the front door, you touch the round edge of the blue mat without moving it. The coir feels firm under your fingers, with a little give between the fibers. Mara says, ‘A wooden click doesn't come back from that the way it does from the paving.’ Elin adds, ‘It's a good place to make a sound that makes you listen harder.’"
       "You felt the firm coir at the edge of the mat."
       :after #("invite")
       :pattern "feel the edge of ?thing")

      (Beat "optional-elin" "ask-listening-game" elin.id
       "‘I like being the caller as much as guessing,’ Elin says. ‘When I call, I have to wait for the other person. I can't just shout the answer because I know it.’ She taps a finger against her thumb and listens to the small sound. ‘We can make up a new round afterward. It doesn't have to be the same places.’"
       "Elin explained why she likes calling a round."
       :after #("invite")
       :pattern "ask ?thing about calling")

      (Beat "optional-mara" "ask-quiet-sound" mara.id
       "Mara rubs a thumb across her palm. ‘At the bakehouse I listen for a change as well as looking,’ she says. ‘A sound can tell me to pay attention, though I still need to find out what made it.’ She gives Elin a quick smile. ‘And sometimes a very sure answer makes me want to agree before I've thought.’"
       "Mara described listening for a change."
       :after #("invite")
       :pattern "ask ?thing about quiet sounds")

      (Beat "optional-round" "ask-round-shape" elin.id
       "‘Four taps make a round,’ Elin explains. ‘Two for one listener and two for the next. The caller says when each has happened, and the listener waits until both are done before guessing.’ She makes two small beats against her sleeve. ‘A soft sound counts just as much as a loud one. You don't get an extra tap because you aren't sure.’"
       "Elin explained the shape of the round."
       :after #("invite")
       :pattern "ask ?thing about the round"))

    :rooms [road.id home.id]
    :closed [home.id]
    :cast {mara.id road.id elin.id road.id}
    :props {mat.id road.id token mara.id paving road.id}
    :local {token (Entity "item" "wooden token" #("token")
                    "A small, flat wooden token, light enough to hold between two fingers.")
            paving (Entity "feature" "clear patch" #("patch" "paving")
                     "A clear patch of paving beside the public way.")}
    :details {road.id "Miller Row is paved. The front of 21 Miller Row faces the public way."
              home.id "The home has a low front step and a deep porch."
              mat.id "A plain blue oval coir mat rests at the front door, visible from the public way."
              mara.id "Mara has a soft voice and a quick smile."
              elin.id "Elin has a bright voice and a quick smile."}
    :aliases {mara.id #("mara")
              elin.id #("elin")
              mat.id #("mat" "doormat")}
    :fixtures [mat.id paving]
    :open-holders {paving "on"}
    :answers {"where is the token" token-place
              "who is listening" listener-state
              "what did elin guess" guess-state
              "where were the taps" tap-state
              "what was chosen" choice-state}
    :village v))

(setv common
  #("invite elin to listen"
    "who is listening"
    "ask mara for the token"
    "where is the token"
    "take wooden token"
    "where is the token"
    "tap the mat with wooden token"
    "where were the taps"
    "tap the paving with wooden token"
    "where were the taps"
    "hear the guess from elin"
    "what did elin guess"
    "show the first place to elin"
    "what did elin guess"
    "switch roles with mara"
    "who is listening"))

(setv walkthroughs
  {"mat-end"
   (+ common
      #("what was chosen"
        "choose the mat with elin"
        "what was chosen"
        "make the soft tap with wooden token"
        "where were the taps"
        "hear the soft count from elin"
        "repeat the soft tap with wooden token"
        "where were the taps"
        "where is the token"
        "give the token to elin"
        "where is the token"
        "who is listening"))
   "paving-end"
   (+ common
      #("what was chosen"
        "choose the paving with Elin Venn"
        "what was chosen"
        "make the clear tap with wooden token"
        "where were the taps"
        "hear the clear count from elin"
        "repeat the clear tap with wooden token"
        "where were the taps"
        "where is the token"
        "return the token to Mara Venn"
        "where is the token"
        "who is listening"))})

(setv optional-walkthroughs
  {"mat-end"
   (+ common
      #("feel the edge of mat"
        "ask elin about calling"
        "ask mara about quiet sounds"
        "ask elin about the round"
        "choose the mat with elin"
        "make the soft tap with wooden token"
        "hear the soft count from elin"
        "repeat the soft tap with wooden token"
        "give the token to elin"))})
