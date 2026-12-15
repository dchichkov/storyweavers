"Ruth finds a new way to begin a verse on Clock Lane."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      gloves (v.fact "ruth-lang-gloves")
      ruth (v.fact "ruth-lang")
      huw (v.fact "huw-lang")
      inez (v.fact "inez-vega")
      home (v.fact "hazelcross-23-clock-lane")
      road (v.fact "clock-lane")
      crescent (v.fact "hazel-crescent"))

(assert (and (= (gloves.one "owner") ruth.id)
             (gloves.allowed? "shift" ruth.id)
             (= (gloves.attribute "base") "wool")))
(assert (and (= (get ruth.fields "pronouns") "she")
             (= (get huw.fields "pronouns") "he")
             (= (get inez.fields "pronouns") "she")))
(assert (and (= (get home.fields "access") "family")
             (= (home.one "street") road.id)))
(assert (in inez.id (huw.targets "neighbor")))
(assert (and (= (road.attribute "access") "open")
             (in crescent.id (road.targets "joins"))))

(setv entry-room road.id
      anchor-facts #("ruth-lang-gloves" "ruth-lang" "huw-lang" "inez-vega"
                     "hazelcross-23-clock-lane" "clock-lane" "hazel-crescent")
      board "lang-cue-board"
      tray "lang-cue-tray"
      cloth "lang-cue-cloth"
      card "lang-cue-card"
      bell "lang-cue-bell")

(defn cloth-place [w] (at-item w cloth))
(defn card-place [w] (at-item w card))
(defn bell-place [w] (at-item w bell))
(defn glove-place [w] (at-item w gloves.id))

(defn knock-state [w]
  (cond
    (in "bare-knock" w.story)
      "Ruth tried the uncovered board. Her wool gloves still made a soft sound, though the board sounded clearer than before."
    (in "louder-knock" w.story)
      "Ruth tried a harder knock, but Inez missed it too."
    (in "first-knock" w.story)
      "Ruth's first gloved knock was too soft for Inez to hear."
    True "Ruth has not tried the knock yet."))

(defn huw-state [w]
  (cond
    (in "bare-knock" w.story)
      "Huw heard the uncovered board and changed his mind: a harder knock alone may not be enough."
    (in "lift-cloth" w.story)
      "Huw has seen the cloth come off the board. He has not heard Ruth try the uncovered board yet."
    (in "louder-knock" w.story)
      "Huw suggested a harder knock, but Inez missed that one too."
    True "Huw thinks a harder knock may be enough."))

(defn cue-state [w]
  (cond
    (in "card-signal" w.story)
      "The visitor tipped the card, and Inez saw the movement."
    (in "bell-signal" w.story)
      "The visitor sounded the bell, and Inez heard it."
    (in "place-card" w.story)
      "The card has been stood on the board, but the visitor has not given the cue yet."
    (in "place-bell" w.story)
      "The bell has been set on the board, but the visitor has not given the cue yet."
    (in "choose-card" w.story)
      "The card is the chosen cue; it has not been moved for the cue yet."
    (in "choose-bell" w.story)
      "The bell is the chosen cue; it has not been moved for the cue yet."
    True "No cue has been chosen."))

(defn inez-state [w]
  (cond
    (in "card-signal" w.story)
      "Inez saw the card move when the visitor gave the cue."
    (in "bell-signal" w.story)
      "Inez heard the bell when the visitor gave the cue."
    (in "compare-cues" w.story)
      "Inez noticed both the card and the bell in the trials. She is willing to use either."
    (in "test-bell" w.story)
      "Inez heard the bell in its trial."
    (in "show-card" w.story)
      "Inez saw the yellow card in its trial."
    (in "first-knock" w.story)
      "Inez missed Ruth's first knock."
    True "Inez is waiting for Ruth's knock."))

(setv story-type
 (connected-story
  "Ruth and the Missing Knock"
  road.id
  "Ruth knocks, but Inez keeps waiting. On the paved edge of Clock Lane, Ruth has her tan wool gloves on and a little board in front of her. She wanted the knock to tell Inez when to start their verse. Huw waits beside a tray with a yellow card and a small bell. Ruth tries to catch Inez's eye: ‘Did you hear me?’"
  "Find out why the familiar knock was missed, then give Inez a cue she can use."
  {"card-end" #("card-cue" "The yellow card remains standing on the board as the verse begins.")
   "bell-end" #("bell-cue" "The small bell remains on the board as the verse begins.")}
  #(
   (Beat "first-knock" "hear-first-knock" ruth.id
    "Ruth gives the board another little knock with her gloved knuckles. A soft thump comes back, almost lost among the steps on the lane. Inez is looking along the pavement and doesn't begin. ‘That's the knock I use,’ Ruth says, her voice small. Inez turns at last. ‘I was waiting for it. I didn't hear it at all.’"
    "Inez missed Ruth's gloved knock."
    :pattern "listen for the knock with ?thing")

   (Beat "louder-knock" "request-louder-knock" huw.id
    "‘A harder knock will do it,’ Huw says. He asks Ruth to try once more. She puts her shoulder into it, but the sound is still a dull thump. Inez shakes her head: she heard steps, not the knock. Ruth rubs one glove with the other. ‘I don't want to hit my hand any harder,’ she says."
    "A harder knock also failed to reach Inez."
    :after #("first-knock") :pattern "ask ?thing for a louder knock")

   (Beat "lift-cloth" "uncover-board" cloth
    "You lift the folded cloth away from the board and lay it on the tray. It had been spread over the wood, with one edge folded back so closely that Huw hadn't noticed it. The bare board feels firm under your fingers. ‘Oh,’ he says. ‘I put that there earlier. Try the wood itself, Ruth, not your hand any harder.’"
    "The visitor moved the cloth from the board to the tray."
    :after #("louder-knock") :reveal #(#(cloth tray))
    :pattern "lift ?thing away")

   (Beat "bare-knock" "test-bare-board" ruth.id
    "Ruth knocks on the bare wood. The sound is clearer now, but her wool gloves still make it soft. Inez catches it only because she is watching Ruth's hand. Huw listens, then nods. ‘I was wrong to count on a harder knock. Taking the cloth away helped, but we need another cue.’ Ruth bends her warm fingers."
    "Huw changed his mind after hearing the uncovered board."
    :after #("lift-cloth") :pattern "try the bare board with ?thing")

   (Beat "show-card" "show-yellow-card" inez.id
    "You tip the yellow card by one edge while it rests on the tray. Inez sees the bright face move. ‘That caught my eye,’ she says. Ruth leans to see it too. The card settles back on the tray; it has not been set up as the cue. Huw suggests trying the bell before anyone decides."
    "Inez saw the card move in a trial."
    :after #("bare-knock") :pattern "show the card to ?thing")

   (Beat "test-bell" "sound-trial-bell" inez.id
    "You tap the little bell where it rests on the tray. Its clear note carries over the footsteps. Inez smiles before Ruth can ask. ‘I heard that one.’ Ruth likes the sound, though she puts a finger near her ear and says one light tap is plenty. The bell stays on the tray while everyone considers it."
    "Inez heard the bell in a trial."
    :after #("show-card") :pattern "ring the bell for ?thing")

   (Beat "compare-cues" "compare-cue-options" inez.id
    "Inez looks from the yellow card to the bell. ‘I saw one and heard the other. Either would tell me when to begin if I know which to wait for.’ Ruth wants to keep her gloves on. Huw wants a cue that doesn't need a hard knock. Inez asks you to choose one and set it where all three can find it."
    "Inez agreed to either tested cue and invited the visitor to choose."
    :after #("test-bell") :pattern "compare the cues with ?thing")

   (Beat "choose-card" "choose-card-cue" inez.id
    "‘The card, then,’ Inez says. She turns toward the board so that she can watch for it. Ruth likes the yellow face and asks you to make the movement easy to see. Huw clears a little space with his hand but leaves both the card and the bell on the tray. The choice itself has moved neither one."
    "The visitor chose the card; both cues remain on the tray."
    :after #("compare-cues") :group "cue-choice"
    :pattern "choose the card with ?thing")

   (Beat "place-card" "stand-cue-card" card
    "You stand the yellow card on the bare board, with its broad face toward Inez. The folded edge keeps it upright. Ruth crouches for a moment and finds she can see it from her side too. The bell stays on the tray. Inez watches the card, but you haven't given the signal to begin yet."
    "The visitor moved the card from the tray to the board."
    :after #("choose-card") :reveal #(#(card board))
    :pattern "stand ?thing on the board")

   (Beat "card-signal" "give-card-signal" ruth.id
    "You tip the top of the card and let it settle upright again. Inez lifts her hand at once. ‘There! I saw it move.’ Ruth grins and takes a breath for the first line, her gloved hands resting together. The card remains on the board. Huw stays quiet, giving the two of them the moment they asked for."
    "Inez saw the visitor's card signal."
    :after #("place-card") :pattern "signal with the card for ?thing")

   (Beat "card-end" "begin-card-verse" inez.id
    "Inez begins the verse, and Ruth joins her on the next word. Their voices come together, then part when Ruth laughs at a line she nearly forgot. Inez waits for her and they find it again. The yellow card stands on the board, ready to be tipped another time; the little bell remains on the tray."
    "Ruth and Inez began their verse with the card cue."
    :after #("card-signal") :pattern "start the verse with ?thing")

   (Beat "choose-bell" "choose-bell-cue" inez.id
    "‘The bell, then,’ Inez says. She turns her ear toward the board. Ruth asks for the same light sound as before, not a long ring. Huw nods and points to a clear place on the wood, but he doesn't move the bell. The card and bell are still on the tray while you get ready."
    "The visitor chose the bell; both cues remain on the tray."
    :after #("compare-cues") :group "cue-choice"
    :pattern "choose the bell with ?thing")

   (Beat "place-bell" "set-cue-bell" bell
    "You set the little bell on the bare board. Its base gives a small click against the wood, not the clear note from the trial. The yellow card stays on the tray beside the folded cloth. Ruth holds up a gloved finger: she wants to know when you are ready to give the single tap."
    "The visitor moved the bell from the tray to the board."
    :after #("choose-bell") :reveal #(#(bell board))
    :pattern "set ?thing on the board")

   (Beat "bell-signal" "give-bell-signal" ruth.id
    "You touch the bell once. A clear note rings out above the steps, and Inez raises her hand. ‘That was it,’ she says. Ruth takes a breath and smiles at her. The bell is still on the board; your hand is clear of it. Huw waits without adding another sound, so the single note can be the cue."
    "Inez heard the visitor's bell signal."
    :after #("place-bell") :pattern "signal with the bell for ?thing")

   (Beat "bell-end" "begin-bell-verse" ruth.id
    "Ruth begins the verse, and Inez comes in on the next word. Ruth nearly loses her place and laughs; Inez waits, then gives her the word in a low voice. The bell rests on the board after its single note. On the tray, the yellow card lies beside the folded cloth, bright but unused for the cue."
    "Ruth and Inez began their verse with the bell cue."
    :after #("bell-signal") :pattern "begin the verse beside ?thing")

   (Beat "glove-talk" "discuss-ruth-gloves" ruth.id
    "Ruth turns her hands so you can see the plain tan wool and gray trim. ‘They're mine. I brought them out because my hands were cold.’ She presses her palms together and makes a soft sound. ‘I like being warm more than making a big knock.’ She keeps the gloves on her own hands; she hasn't offered to lend them."
    "Ruth explained why she wants her gloves."
    :after #("first-knock") :pattern "ask ?thing about her gloves")

   (Beat "cloth-talk" "ask-about-folded-cloth" huw.id
    "Huw points to the folded cloth. ‘I put it over the board earlier so the wood wouldn't move about while I carried the tray and board outside. Then I forgot it was there.’ He gives a quick, rather shy smile. ‘I heard Ruth trying and thought about her hand, not about what was over the wood.’"
    "Huw explained why he had covered the board."
    :after #("lift-cloth") :pattern "ask ?thing about the cloth")

   (Beat "miss-talk" "recall-missed-knock" inez.id
    "‘I was listening for the little knock Ruth usually makes,’ Inez says. ‘I heard feet on the pavement instead, and I kept waiting.’ She taps a finger against her other hand. ‘I didn't see her first try either. I was looking along the lane.’ She smiles at Ruth. ‘You were ready before I knew it.’"
    "Inez described what she missed at the first knock."
    :after #("first-knock") :pattern "ask ?thing about the missed knock")

   (Beat "verse-talk" "discuss-shared-verse" ruth.id
    "‘We take turns,’ Ruth says. ‘Inez knows the first line, and I know the one after it. Sometimes we both know a line and say it together.’ She presses the tip of one wool glove against the other. ‘I want her to have time to start. If I just begin, she might miss her own line.’"
    "Ruth explained why she wants Inez to begin with her."
    :after #("first-knock") :pattern "ask ?thing about the verse")

   (Beat "board-talk" "recall-board-test" huw.id
    "Huw touches the edge of the board. ‘The bare wood sounded different from the covered wood. I could hear the change when Ruth tried it.’ He holds up a hand, then lets it fall. ‘I thought more force was the answer. The test gave me a better reason to look for something else.’"
    "Huw described what changed his mind."
    :after #("bare-knock") :pattern "ask ?thing about the board test")

   (Beat "wait-talk" "discuss-waiting-time" inez.id
    "Inez folds her hands and speaks softly. ‘A cue is useful when I know what I'm waiting for. I don't mind taking a moment before the verse.’ She gives Ruth a quick smile. ‘And if I miss a word, you can give it to me again. I can do the same for you.’ Ruth nods, already mouthing a line."
    "Inez explained what helps her join the verse."
    :after #("compare-cues") :pattern "ask ?thing about waiting")
   )
  :rooms [road.id crescent.id home.id]
  :closed [home.id]
  :cast {ruth.id road.id huw.id road.id inez.id road.id}
  :props {gloves.id ruth.id board road.id tray road.id cloth board card tray bell tray}
  :local {board (Entity "feature" "the wooden board" #("board")
            "A small wooden board rests beside the tray.")
          tray (Entity "feature" "the low tray" #("tray")
            "A low tray has space for the card, bell and folded cloth.")
          cloth (Entity "feature" "the folded cloth" #("cloth")
            "A soft cloth with one neatly folded edge.")
          card (Entity "feature" "the yellow card" #("card")
            "A yellow card has a folded edge that can keep it standing.")
          bell (Entity "feature" "the small bell" #("bell")
            "A small bell makes a clear note when tapped.")}
  :fixtures [gloves.id board tray cloth card bell]
  :open-holders {board "on" tray "on"}
  :aliases {ruth.id #("ruth") huw.id #("huw") inez.id #("inez")
            gloves.id #("gloves")}
  :answers {"where is the cloth" cloth-place
            "where is the card" card-place
            "where is the bell" bell-place
            "where are ruths gloves" glove-place
            "what happened to the knock" knock-state
            "what did huw learn" huw-state
            "what cue was chosen" cue-state
            "what did inez notice" inez-state}
  :village v))

(setv common
 #("listen for the knock with ruth"
   "what happened to the knock"
   "ask huw for a louder knock"
   "where is the cloth"
   "lift the cloth away"
   "where is the cloth"
   "try the bare board with ruth"
   "what did huw learn"
   "show the card to inez"
   "ring the bell for inez"
   "compare the cues with inez"))

(setv card-route
 #("choose the card with inez"
   "where is the card"
   "stand the card on the board"
   "where is the card"
   "signal with the card for ruth"
   "what cue was chosen"
   "start the verse with inez"))

(setv bell-route
 #("choose the bell with inez"
   "where is the bell"
   "set the bell on the board"
   "where is the bell"
   "signal with the bell for ruth"
   "what cue was chosen"
   "begin the verse beside ruth"))

(setv walkthroughs
 {"card-end" (+ common card-route)
  "bell-end" (+ common bell-route)})

(setv optional-walkthroughs
 {"card-end" (+ common
   #("ask ruth about her gloves"
     "where are ruths gloves"
     "ask huw about the cloth"
     "ask inez about the missed knock"
     "ask ruth about the verse"
     "ask huw about the board test"
     "ask inez about waiting"
     "what did inez notice")
   card-route)
  "bell-end" (+ common
   #("ask inez about waiting"
     "ask huw about the board test"
     "ask ruth about the verse"
     "ask inez about the missed knock"
     "ask huw about the cloth"
     "ask ruth about her gloves"
     "what happened to the knock")
   bell-route)})
