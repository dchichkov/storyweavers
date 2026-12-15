"A tin, a bark, and a line worth hearing."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      snap (v.fact "coppermead-snap")
      mika (v.fact "mika-north")
      jay (v.fact "jay-north")
      zaki (v.fact "zaki-ames")
      home (v.fact "coppermead-27-nettle-end")
      road (v.fact "nettle-end")
      pond (v.fact "pond-walk")
      stand "snap-stage-stand"
      patch "snap-stage-patch"
      tray "snap-stage-tray"
      cloth "snap-stage-cloth"
      tin "snap-stage-tin"
      sheet "snap-stage-sheet")

(assert (= (snap.one "owner") mika.id))
(assert (= (snap.attribute "hearing") "keen"))
(assert (and (= (get mika.fields "pronouns") "they")
             (= (get jay.fields "pronouns") "they")
             (= (get zaki.fields "pronouns") "he")))
(assert (= (get home.fields "access") "family"))
(assert (and (= (road.attribute "access") "open")
             (in pond.id (road.targets "joins"))))

(setv entry-room road.id
      anchor-facts #("coppermead-snap" "mika-north" "jay-north"
                     "zaki-ames" "coppermead-27-nettle-end"
                     "nettle-end" "pond-walk"))

(defn sheet-place [w]
  (at-item w sheet))

(defn tin-place [w]
  (at-item w tin))

(defn promise-state [w]
  (if (in "promise" w.story)
    "Mika promised that Jay would choose what went into the line. Mika handles Snap."
    "Jay says Mika promised them the choice of what goes into the line. Mika handles Snap."))

(defn snap-state [w]
  (cond
    (in "test-tin" w.story)
      "Snap gave a bark when Zaki struck the tin. At the later soft test, it watched without a bark."
    (in "start-sound" w.story)
      "Snap gave a bark when Zaki struck the tin. Nobody has tested the softer sound yet."
    True
      "Snap gave a bark across Jay's first line. Zaki has not yet tried his tin cue."))

(defn line-state [w]
  (cond
    (in "keep-rehearsal" w.story)
      "Jay has tried the line with a place for the sound. The sheet is on the stand."
    (in "quiet-rehearsal" w.story)
      "Jay has tried the line from memory, leaving a pause for any sound. The sheet is on the tray."
    (in "stand-sheet" w.story)
      "The sheet is on the stand, ready for Jay to try the sound in the line."
    (in "tray-sheet" w.story)
      "The sheet is on the tray, ready for Jay to try the line from memory."
    (in "choose-sound" w.story)
      "Jay chose to make a place for the sound; the sheet has not been moved for that choice."
    (in "choose-pause" w.story)
      "Jay chose to leave a pause; the sheet has not been moved for that choice."
    True
      "Jay has not yet chosen how to try the line again."))

(defn zaki-state [w]
  (cond
    (in "test-tin" w.story)
      "Zaki heard the tin on the cloth and called its softer sound a better cue for this try."
    (in "ask-sound" w.story)
      "Zaki admitted that his tin cue was louder than he meant it to be."
    (in "start-sound" w.story)
      "Zaki struck the tin, and Snap gave a bark. He has not yet spoken about his cue."
    True
      "Zaki wants to hear Jay's last word and is ready to give a cue."))

(setv story-type
  (connected-story
    "The Tin Has a Softer Voice"
    road.id
    "A bark cuts across Jay's first line on Nettle End. Their sheet shakes on a small stand, and Zaki, the audience for today, misses the last word. Snap looks up at Mika. Zaki holds a finger above a tin on the stand. ‘I'll give you a clear start,’ he says. Jay looks at you instead."
    "Help Jay find a way to try the line again, with the choice in their hands."
    {"keep-end" #("sound-in-the-line"
                  "Jay's sheet stays on the stand, with a place in the line for the sound they heard.")
     "quiet-end" #("room-for-a-pause"
                   "Jay's sheet stays on the tray while they try the line from memory.")}

    #((Beat "meet-jay" "hear-opening" jay.id
       "Jay presses the edge of the sheet flat. ‘The line is “The wind is here; listen.” I want the last word to be small, so people have to listen for it.’ Zaki cups a hand behind his ear. ‘Small is fine,’ he says, ‘but I missed it altogether.’ Jay asks you to stay for the next try."
       "Jay wants the audience to hear a quiet last word."
       :pattern "hear the line from ?thing")

      (Beat "promise" "recall-promise" mika.id
       "Mika smiles at Jay. ‘I promised you could choose what goes into your line. I won't choose it for you.’ They rest a hand near Snap, who stands beside them. ‘I'll handle Snap. You and Zaki can help Jay with the sound and the sheet.’ Jay nods, though they are still looking at the tin."
       "Mika confirms Jay's choice and their own care of Snap."
       :after #("meet-jay")
       :pattern "recall the promise with ?thing")

      (Beat "start-sound" "signal-start" zaki.id
       "You signal Zaki to give the start. He taps the tin harder than he meant to. The sharp clack makes Snap bark; Jay jumps, and their hand knocks the sheet off the stand onto a clear patch of paving. ‘Oh!’ Zaki says. The tin rings for a moment after everyone has stopped speaking."
       "Zaki's loud cue is followed by a bark and the sheet falls."
       :after #("promise")
       :reveal #(#(sheet patch))
       :pattern "signal ?thing for the start")

      (Beat "ask-sound" "question-cue" zaki.id
       "Zaki bends to listen to the last thin ring. ‘I thought a clear cue had to be loud. I didn't mean to make Jay jump.’ He points to the folded cloth on the stand. ‘Maybe the tin will sound different on that. Please try it; I want to hear from here instead of being the one making the noise.’"
       "Zaki wants to hear a softer cue."
       :after #("start-sound")
       :pattern "question ?thing about the cue")

      (Beat "cushion-tin" "cushion-tin" tin
       "You lift the tin from the bare stand and set it on the folded cloth. The cloth gives a little under its round bottom. Zaki leans close, but keeps his hands at his sides. Jay watches the tin rather than reaching for their sheet. ‘It still looks like a tin,’ they say, and Zaki laughs."
       "The tin is on the cloth."
       :after #("ask-sound")
       :reveal #(#(tin cloth))
       :pattern "cushion ?thing on the cloth")

      (Beat "test-tin" "test-softness" tin
       "You tap the tin gently. This time the sound is short and soft, with no long ring. Snap watches your hand without a bark. Zaki shakes his head at his own first idea. ‘I can hear that perfectly well,’ he says. Jay tries their last word under their breath, then looks up at you."
       "The cloth and a gentle tap produce a softer cue."
       :after #("cushion-tin")
       :pattern "test ?thing gently")

      (Beat "discuss-plans" "consider-line" jay.id
       "Jay looks from the sheet on the paving to the stand. ‘I could make a place in the line for that bark, and keep the words in front of me. Or I could leave a pause for any sound and try the words from memory.’ Mika waits. Zaki says he will listen to whichever try Jay wants."
       "Jay offers two ways to try the line."
       :after #("test-tin")
       :pattern "consider the line with ?thing")

      (Beat "choose-sound" "choose-sound" jay.id
       "‘Let's make a place for the bark,’ Jay says. ‘Not another bark on purpose. I mean the one we heard.’ They want the sheet back on the stand so they can see their words while they try. Mika gives them a quick smile. The sheet remains on the paving until someone moves it."
       "Jay chooses to make a place for the remembered bark."
       :after #("discuss-plans") :group "line-choice"
       :pattern "choose the sound with ?thing")

      (Beat "stand-sheet" "restore-sheet" sheet
       "You lift the sheet from the paving and lay it on the stand, beside the cloth and tin. A little grit falls from one corner. Jay smooths that corner with a fingertip and reads the line once without speaking. Zaki moves his head nearer, then stops himself. ‘I'll listen from here,’ he says."
       "The sheet is on the stand."
       :after #("choose-sound")
       :reveal #(#(sheet stand))
       :pattern "restore ?thing to the stand")

      (Beat "keep-rehearsal" "rehearse-sound" jay.id
       "Jay reads, ‘The wind is here,’ then stops. They give the audience a moment to remember the bark before adding, very softly, ‘Listen.’ Zaki's hand rises to his ear again, but he catches the word. Snap stands beside Mika, looking along the street. Jay leaves the sheet open on the stand."
       "Jay tries a place for the remembered sound."
       :after #("stand-sheet")
       :pattern "rehearse the sound with ?thing")

      (Beat "keep-end" "hear-response" zaki.id
       "‘I heard it that time,’ Zaki says, keeping his own voice low. ‘The space made me wait for the word.’ Jay asks him to say which word he heard, and he answers, ‘Listen.’ Jay grins. Mika watches Snap while Jay touches the edge of the sheet, still lying beside the softly cushioned tin."
       "Zaki heard Jay's quiet last word."
       :after #("keep-rehearsal")
       :pattern "hear the response from ?thing")

      (Beat "choose-pause" "choose-pause" jay.id
       "‘Let's leave a pause,’ Jay says. ‘If a sound comes, people can hear it. If it doesn't, they can hear the quiet.’ They want the sheet set on the tray while they try the words from memory. Mika lets Jay finish without adding a word. The sheet is still on the paving."
       "Jay chooses a pause and a try from memory."
       :after #("discuss-plans") :group "line-choice"
       :pattern "choose the pause with ?thing")

      (Beat "tray-sheet" "shelve-sheet" sheet
       "You lift the sheet from the paving and lay it flat on the small tray. Jay brushes a little grit from its corner, then turns away from the words. ‘Don't tell me if I stop,’ they say. Zaki folds his arms and gives a very firm nod. The tin stays on its cloth."
       "The sheet is on the tray."
       :after #("choose-pause")
       :reveal #(#(sheet tray))
       :pattern "shelve ?thing on the tray")

      (Beat "quiet-rehearsal" "rehearse-pause" jay.id
       "Jay says, ‘The wind is here,’ and waits. A step sounds on the paving. Jay lets it pass before saying, ‘Listen,’ so softly that Zaki bends forward. They have remembered every word without looking at the sheet. Snap watches Mika; the tin makes no sound. Jay keeps their eyes on the audience."
       "Jay tries the line from memory with a pause."
       :after #("tray-sheet")
       :pattern "rehearse the pause with ?thing")

      (Beat "quiet-end" "invite-response" mika.id
       "Mika waits until Jay has finished. ‘I heard the step as well as your word,’ they say. Jay smiles at Zaki. ‘Did you hear it too?’ He nods and repeats the last word correctly. The sheet remains flat on the tray. Jay does not reach for it yet; they are happy looking at their audience."
       "Mika and Zaki respond to Jay's try."
       :after #("quiet-rehearsal")
       :pattern "invite a response from ?thing")

      (Beat "ask-mika" "ask-about-snap" mika.id
       "‘Snap hears things I sometimes miss,’ Mika says. ‘It has keen hearing. I saw it look up before the first bark, and I heard the bark after Zaki's tap. I can't tell you exactly what it was thinking.’ They rub a thumb against their sleeve. ‘I'd rather watch than guess for it.’"
       "Mika separates what they noticed from a guess."
       :after #("start-sound")
       :pattern "ask ?thing about snap")

      (Beat "ask-jay" "ask-about-word" jay.id
       "Jay says the last word matters because it is an invitation, not an order to be silent. ‘I want people to notice what they hear. Even a step can be part of that.’ They glance at Zaki. ‘And I want him to hear the word, not just see my mouth move.’ Zaki gives them a small nod."
       "Jay explains why the last word matters."
       :after #("discuss-plans")
       :pattern "ask ?thing about the word")

      (Beat "ask-zaki" "ask-about-listening" zaki.id
       "Zaki says that making the first cue himself kept him from hearing it as the audience did. ‘When you tapped the tin on the cloth, I could stand back and listen. It was softer, but I knew when it came.’ He smiles at Jay. ‘I don't need to make every sound in order to hear one.’"
       "Zaki describes listening to the softer cue."
       :after #("test-tin")
       :pattern "ask ?thing about listening"))

    :rooms [road.id pond.id]
    :cast {mika.id road.id jay.id road.id zaki.id road.id snap.id road.id}
    :props {stand road.id patch road.id tray road.id cloth stand tin stand sheet stand}
    :local
      {stand (Entity "feature" "the small stand" #("stand")
               "A small stand with a flat top.")
       patch (Entity "feature" "the clear patch" #("patch")
               "A clear patch of paving beside the stand.")
       tray (Entity "feature" "the small tray" #("tray")
              "A flat tray beside the stand.")
       cloth (Entity "feature" "the folded cloth" #("cloth")
               "A soft cloth folded into a square.")
       tin (Entity "feature" "the rehearsal tin" #("tin")
             "A small round tin used for a cue.")
       sheet (Entity "feature" "the rehearsal sheet" #("sheet")
               "A sheet with Jay's line written in large letters.")}
    :fixtures [snap.id stand patch tray cloth tin sheet]
    :open-holders {stand "on" patch "on" tray "on" cloth "on"}
    :aliases {mika.id #("mika") jay.id #("jay") zaki.id #("zaki") snap.id #("snap")}
    :answers {"where is the sheet" sheet-place
              "where is the tin" tin-place
              "what did mika promise" promise-state
              "what did snap do" snap-state
              "what is jay trying" line-state
              "what did zaki learn" zaki-state}
    :village v))

(setv common
  #("hear the line from jay"
    "recall the promise with mika"
    "signal zaki for the start"
    "question zaki about the cue"
    "cushion tin on the cloth"
    "test tin gently"
    "consider the line with jay"))

(setv walkthroughs
  {"keep-end"
   (+ common
      #("choose the sound with jay"
        "restore sheet to the stand"
        "rehearse the sound with jay"
        "hear the response from zaki"))
   "quiet-end"
   (+ common
      #("choose the pause with jay"
        "shelve sheet on the tray"
        "rehearse the pause with jay"
        "invite a response from mika"))})

(setv optional-walkthroughs
  {"keep-end"
   (+ common
      #("ask mika about snap"
        "ask jay about the word"
        "ask zaki about listening"
        "go to pond walk"
        "go back to nettle end"
        "choose the sound with jay"
        "restore sheet to the stand"
        "rehearse the sound with jay"
        "hear the response from zaki"))
   "quiet-end"
   (+ common
      #("ask mika about snap"
        "ask zaki about listening"
        "choose the pause with jay"
        "shelve sheet on the tray"
        "ask jay about the word"
        "rehearse the pause with jay"
        "invite a response from mika"))})
