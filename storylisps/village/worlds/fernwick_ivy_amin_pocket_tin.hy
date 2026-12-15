"An unexpected clink gives Ivy's rehearsal a new beginning."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      tin (v.fact "ivy-amin-pocket-tin")
      ivy (v.fact "ivy-amin")
      lena (v.fact "lena-amin")
      hal (v.fact "hal-amin")
      home (v.fact "fernwick-21-fern-road")
      road (v.fact "fern-road")
      patch "tin-rehearsal-patch"
      board "tin-rehearsal-board"
      cloth "tin-rehearsal-cloth")

(assert (and (= (tin.one "owner") ivy.id)
             (= (tin.one "kept-at") home.id)
             (tin.allowed? "shift" ivy.id)
             (tin.allowed? "lend" ivy.id)))
(assert (and (= (tin.attribute "base") "tin")
             (= (tin.attribute "shape") "oval")
             (= (tin.attribute "sound") "none")))
(assert (and (= (get ivy.fields "pronouns") "she")
             (= (get lena.fields "pronouns") "she")
             (= (get hal.fields "pronouns") "he")))
(assert (and (in ivy.id (hal.targets "child"))
             (in lena.id (ivy.targets "sibling"))))
(assert (and (= (get home.fields "access") "family")
             (= (road.attribute "access") "open")
             (in road.id (home.targets "street"))))

(setv entry-room road.id
      anchor-facts #("ivy-amin-pocket-tin" "ivy-amin" "lena-amin"
                     "hal-amin" "fernwick-21-fern-road" "fern-road"))

(defn tin-place [w]
  (at-item w tin.id))

(defn prediction-state [w]
  (cond
    (in "listen-again" w.story)
      "You predicted another sound from the still tin. Everyone waited, and no second clink came."
    (in "predict" w.story)
      "You predicted that the tin would make another sound while it stayed still. Nobody has tested that yet."
    True
      "You haven't made a prediction about the sound yet."))

(defn plan-state [w]
  (cond
    (in "board-place" w.story)
      "Ivy chose the board and set her tin on it."
    (in "cloth-place" w.story)
      "Ivy chose the cloth and set her tin on it."
    (in "board-choice" w.story)
      "Ivy chose the board, but her tin is still on the patch."
    (in "cloth-choice" w.story)
      "Ivy chose the cloth, but her tin is still on the patch."
    (in "compare" w.story)
      "Ivy has heard both ideas and hasn't chosen one."
    True
      "Ivy hasn't chosen what to do with the tin."))

(defn sound-state [w]
  (cond
    (in "board-tap" w.story)
      "Ivy tapped the tin once on the board. That was a later sound; the first clink came when the tin fell."
    (in "listen-again" w.story)
      "The tin clinked when it fell. The group then listened while it stayed still and heard no second clink."
    True
      "The tin clinked when it fell. The group hasn't yet listened for another sound."))

(defn listening-state [w]
  (cond
    (in "board-practice" w.story)
      "Hal listened for Ivy's tap and then for Lena's first words."
    (in "cloth-practice" w.story)
      "Hal watched Ivy's hand and listened for Lena's first words after it rose."
    (in "board-choice" w.story)
      "Ivy wants a tap to begin the line, but the group hasn't tried that beginning yet."
    (in "cloth-choice" w.story)
      "Ivy wants a hand signal to begin the line, but the group hasn't tried that beginning yet."
    (in "signal" w.story)
      "You gave a hand signal for a start. The group hasn't chosen its final beginning."
    True
      "Hal is listening, but the group hasn't settled on a new beginning."))

(defn lena-state [w]
  (cond
    (in "listen-again" w.story)
      "Lena thought there might be another clink. Waiting showed her that the still tin did not make one then."
    (in "predict" w.story)
      "Lena is ready to test the prediction by waiting."
    True
      "Lena wants her first line to be heard. She hasn't tested the sound yet."))

(setv story-type
  (connected-story
    "Ivy's Clink Before the First Line"
    road.id
    "Clink! Ivy's small gray pocket tin slips from her hand onto the paving of Fern Road. Lena stops halfway through the first line of a story. Hal, their audience, lifts his head. Ivy brought her tin out from its shelf at home; now it rests beside a board and a folded cloth. ‘Did it do that again?’ she asks. Lena wants to begin without losing her words, but Ivy likes the sound."
    "Test the sound, then help Ivy and Lena make a beginning Hal can follow."
    {"board-end" #("a-tin-start" "The tin stays on the board, ready for Ivy's chosen tap.")
     "cloth-end" #("a-hand-start" "The tin stays on the cloth while Ivy's hand gives the start.")}
    #(
      (Beat "predict" "predict-sound" lena.id
        "Lena keeps one finger up where her first word stopped. You predict that the tin will make another clink even if it stays where it is. ‘I thought so too,’ she says, looking at the gray oval. Ivy crouches beside it without touching it. Hal says softly, ‘Let's give your idea a little time.’ Nobody moves the tin."
        "You predicted another sound from the still tin."
        :pattern "predict the next sound with ?thing")

      (Beat "listen-again" "listen-again" ivy.id
        "You and Ivy listen. A boot goes past on the paving, and Hal's coat gives a soft rustle. The tin stays on the patch and makes no second clink. Ivy waits a little longer, then grins. ‘It needs a bump!’ Lena lowers her finger. ‘I was waiting for it to go on,’ she says. Now she knows what happened during this wait."
        "The still tin made no second clink during the wait."
        :after #("predict")
        :pattern "listen for another sound with ?thing")

      (Beat "try-line" "try-first-line" lena.id
        "Lena tries her first line again: ‘A little boat came home.’ Her low voice nearly disappears under a passing set of steps. Hal asks her to say it once more, and she does, a little more clearly. ‘I know the words,’ she says, ‘but I don't know when to begin.’ Ivy raises a hand. She has an idea, but waits to hear yours."
        "Lena tried her first line and wanted a clear beginning."
        :after #("listen-again")
        :pattern "try the first line with ?thing")

      (Beat "signal" "signal-start" ivy.id
        "You raise your hand, then lower it to give Ivy a start. She catches the movement and says, ‘Now!’ Lena says her line while Hal watches the two of you. It works as a signal, but Ivy looks back at the tin. ‘Could the clink be the start instead?’ she asks. Lena likes knowing when to speak; she isn't sure which start she wants."
        "You gave Ivy a visible signal for a start."
        :after #("try-line")
        :pattern "signal the start to ?thing")

      (Beat "compare" "compare-plans" ivy.id
        "Ivy points to the board. She could set her tin there and tap it once to begin. Then she points to the folded cloth. She could leave it there and use her hand instead. ‘I want to choose,’ she says. Lena wants time after any signal to take a breath. Hal says he can listen for either. The tin remains on the paving."
        "Ivy compared a tin start with a hand start."
        :after #("signal")
        :pattern "compare the two plans with ?thing")

      (Beat "board-choice" "choose-board" ivy.id
        "You suggest the board, and Ivy gives it a quick nod. ‘One clink for the boat,’ she says. Lena asks for a little space between the tap and her first word; Ivy holds up a finger to show she heard. Hal sits back on his heels, ready to listen. Ivy hasn't touched the tin yet. It is still on the patch."
        "Ivy chose a tap from the board; the tin has not moved."
        :after #("compare") :group "tin-start-choice"
        :pattern "choose the board start with ?thing")

      (Beat "board-place" "place-on-board" ivy.id
        "At your signal, Ivy picks up her tin from the patch and sets it on the board. The oval turns a little under her hand before she steadies it. ‘Not the start yet,’ she tells Hal. Lena takes a breath without speaking. The tin is visible on the board, and the patch where it fell is clear. Ivy keeps her hand close."
        "Ivy moved her tin from the patch onto the board."
        :after #("board-choice")
        :reveal #(#(tin.id board))
        :pattern "set the tin on the board with ?thing")

      (Beat "board-tap" "tap-on-board" ivy.id
        "Ivy taps the tin with one finger while it rests on the board. A small, bright clink cuts through the sound of steps. Lena starts at once, catches herself, and laughs. ‘I missed my breath.’ Ivy tries holding her finger up after the tap. Hal says he heard the tap clearly; he is ready for Lena to take her time after it."
        "Ivy tapped the tin once while it rested on the board."
        :after #("board-place")
        :pattern "test the board tap with ?thing")

      (Beat "board-practice" "practice-board-start" lena.id
        "Ivy taps once and holds up her finger. Lena breathes, then says, ‘A little boat came home.’ This time Hal hears the whole line. ‘That little wait helped me,’ Lena says. Ivy likes keeping the tap, but she likes making Lena laugh too; she gives the tin a careful look instead of tapping again. The tin stays on the board."
        "Lena used the pause after Ivy's tap to begin her line."
        :after #("board-tap")
        :pattern "practice the clink start with ?thing")

      (Beat "board-end" "finish-board-start" hal.id
        "Hal leans forward as Ivy lifts her finger from beside the tin. Lena is ready with her boat story, and Ivy is ready to tap once when Lena nods. ‘I know what to listen for now,’ Hal says. Lena nods; Ivy taps, and the first words follow. The tin remains on the board, where Ivy can reach it herself."
        "The rehearsal begins with Ivy's tap and Lena's line."
        :after #("board-practice")
        :pattern "begin the clink story for ?thing")

      (Beat "cloth-choice" "choose-cloth" ivy.id
        "You suggest the cloth, and Ivy presses its edge with a boot. ‘All right. My hand can be the start.’ She holds it up high enough for Lena to see. Lena smiles at the quiet idea and asks Ivy to wait until she is looking. Hal turns so that he can see both sisters. Ivy hasn't moved the tin; it remains on the patch."
        "Ivy chose a hand signal; the tin has not moved."
        :after #("compare") :group "tin-start-choice"
        :pattern "choose the hand start with ?thing")

      (Beat "cloth-place" "place-on-cloth" ivy.id
        "Ivy picks her tin up from the patch and settles it in the middle of the folded cloth. The soft material gives a little beneath it. She takes her hand away and looks at Lena. ‘There. It can watch too.’ The tin is visible on the cloth, and the patch where it fell is clear. Hal waits for the sisters to be ready."
        "Ivy moved her tin from the patch onto the cloth."
        :after #("cloth-choice")
        :reveal #(#(tin.id cloth))
        :pattern "set the tin on the cloth with ?thing")

      (Beat "cloth-test" "test-hand-start" ivy.id
        "Ivy lifts her hand while Lena is still looking down. Lena misses it. ‘I went too soon,’ Ivy says, and lowers her hand again. You ask her to wait for Lena's eyes. This time Lena looks up, Ivy raises her hand, and Lena catches the signal. The tin stays on its cloth. Hal sees the difference between the two tries."
        "Ivy found that Lena needed to look up before the signal."
        :after #("cloth-place")
        :pattern "test the waiting hand with ?thing")

      (Beat "cloth-practice" "practice-hand-start" lena.id
        "Lena looks at Ivy, who raises her hand. Lena takes a breath and says, ‘A little boat came home.’ Hal hears each word and gives a small nod. ‘I didn't have to hurry,’ Lena says. Ivy lets her hand fall and looks pleased. The folded cloth holds the tin where she left it; neither sister needs to touch it for this start."
        "Lena began after Ivy's visible hand signal."
        :after #("cloth-test")
        :pattern "practice the quiet start with ?thing")

      (Beat "cloth-end" "finish-hand-start" hal.id
        "Hal turns his face toward Lena and waits. Ivy watches her sister rather than the cloth. When Lena looks up, Ivy raises her hand, and the boat story begins. Hal hears the first line without another clink. Ivy's tin remains on the folded cloth, in view beside the board. ‘I saw that start,’ Hal says, and waits for the next line."
        "The rehearsal begins with Ivy's hand signal and Lena's line."
        :after #("cloth-practice")
        :pattern "begin the quiet story for ?thing")

      (Beat "first-fall" "recall-first-fall" ivy.id
        "Ivy shows you how she held the tin before it slipped: both hands close, then one hand open. ‘I thought my boot would catch it,’ she says. It didn't; the tin hit the paving and made the first clink. She gives her boot a surprised look. What she remembers is the fall, not a new sound from the tin now."
        "Ivy described the fall and her missed catch."
        :after #("listen-again")
        :pattern "recall the falling tin with ?thing")

      (Beat "lena-words" "hear-boat-words" lena.id
        "Lena tells you the next bit of her story in a low voice. The little boat has come home with one wet leaf aboard. ‘I haven't decided whose leaf it is,’ she says. Ivy offers, ‘The boat's!’ Lena considers that and smiles. Hal has not heard this part from her yet; he is waiting to hear the story when she begins."
        "Lena shared a little more of her boat story."
        :after #("try-line")
        :pattern "hear the boat words from ?thing")

      (Beat "hal-listens" "ask-listener" hal.id
        "Hal says he likes listening to the sisters find their way into a story. ‘I can hear the line better when I know it's coming,’ he says. He doesn't ask Lena to change her words or Ivy to give up her idea. He touches one ear and smiles at you. ‘A start can help the listener as well as the one telling the story.’"
        "Hal described what helps him listen."
        :after #("try-line")
        :pattern "ask about listening with ?thing")

      (Beat "ivy-tin" "hear-tin-story" ivy.id
        "Ivy tells you the small gray tin is hers. She brought it outside from its shelf at home because she wanted it nearby during the story. She traces an oval in the air with one finger. ‘It fits my hand,’ she says. She can decide where to set it; she hasn't asked you to take it away or look inside."
        "Ivy explained why she brought her tin outside."
        :pattern "hear about the tin from ?thing")

      (Beat "breath-space" "discuss-breath" lena.id
        "Lena puts a hand on her chest and takes a slow breath. ‘I don't need a long wait,’ she says. ‘Just enough to be ready for the first word.’ She shows you with a nod and then says ‘boat’ clearly. Ivy tries the same word in a bright voice. Hal smiles at the two very different boats arriving together."
        "Lena showed how much time she wants before speaking."
        :after #("signal")
        :pattern "discuss the breathing space with ?thing")

      (Beat "sound-memory" "recall-sound" hal.id
        "Hal remembers the first clink as short and bright. He heard it when the tin struck the paving, then listened with everyone else during the wait. ‘The steps went on, but the tin didn't,’ he says. He rubs his chin. ‘I nearly filled the quiet with a word. I'm glad we waited long enough to hear what happened.’"
        "Hal recalled the first clink and the quiet wait."
        :after #("listen-again")
        :pattern "recall the listening wait with ?thing")
    )
    :rooms [road.id home.id]
    :closed [home.id]
    :cast {ivy.id road.id lena.id road.id hal.id road.id}
    :props {tin.id patch patch road.id board road.id cloth road.id}
    :local {
      patch (Entity "feature" "the paving patch" #("patch")
        "A clear patch of paving beside the board and folded cloth.")
      board (Entity "feature" "the small board" #("board")
        "A small flat board set on the paving.")
      cloth (Entity "feature" "the folded cloth" #("cloth")
        "A soft folded cloth set on the paving.")}
    :details {
      tin.id "Ivy's small gray tin has no shine. It is oval, with a plain face and round edges."
      ivy.id "Ivy has gold curls, wire glasses and a bright voice."
      lena.id "Lena has brown waves and a low voice."
      hal.id "Hal speaks softly and listens closely."
      road.id "Paving runs along Fern Road. The family is outside, near the front path of their home."}
    :aliases {ivy.id #("ivy") lena.id #("lena") hal.id #("hal")
              tin.id #("tin" "pocket tin")}
    :fixtures [tin.id patch board cloth]
    :open-holders {patch "on" board "on" cloth "on"}
    :answers {
      "where is ivys pocket tin" tin-place
      "what did i predict" prediction-state
      "what did ivy choose" plan-state
      "what sound did they hear" sound-state
      "how is hal listening" listening-state
      "what did lena discover" lena-state}
    :village v))

(setv common
  #("predict the next sound with lena"
    "where is ivys pocket tin?"
    "listen for another sound with ivy"
    "try the first line with lena"
    "signal the start to ivy"
    "compare the two plans with ivy"))

(setv walkthroughs
  {"board-end"
    (+ common #("choose the board start with ivy"
                "where is ivys pocket tin?"
                "set the tin on the board with ivy"
                "where is ivys pocket tin?"
                "test the board tap with ivy"
                "practice the clink start with lena"
                "begin the clink story for hal"))
   "cloth-end"
    (+ common #("choose the hand start with ivy"
                "where is ivys pocket tin?"
                "set the tin on the cloth with ivy"
                "where is ivys pocket tin?"
                "test the waiting hand with ivy"
                "practice the quiet start with lena"
                "begin the quiet story for hal"))})

(setv optional-walkthroughs
  {"board-end"
    (+ common #("recall the falling tin with ivy"
                "hear the boat words from lena"
                "ask about listening with hal"
                "hear about the tin from ivy"
                "discuss the breathing space with lena"
                "recall the listening wait with hal"
                "choose the board start with ivy"
                "where is ivys pocket tin?"
                "set the tin on the board with ivy"
                "where is ivys pocket tin?"
                "test the board tap with ivy"
                "practice the clink start with lena"
                "begin the clink story for hal"))
   "cloth-end"
    (+ common #("hear about the tin from ivy"
                "recall the listening wait with hal"
                "choose the hand start with ivy"
                "where is ivys pocket tin?"
                "set the tin on the cloth with ivy"
                "where is ivys pocket tin?"
                "test the waiting hand with ivy"
                "discuss the breathing space with lena"
                "practice the quiet start with lena"
                "begin the quiet story for hal"))})
