(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      mat (v.fact "primrose-27-rose-bend-doormat")
      home (v.fact "primrose-27-rose-bend")
      road (v.fact "rose-bend")
      tari (v.fact "tari-day")
      will (v.fact "will-day")
      dian (v.fact "dian-webb")
      patch "bend-sound-patch"
      ledge "bend-sound-ledge"
      board "bend-sound-board"
      tin "bend-sound-tin"
      scrap "bend-sound-scrap")

(assert (and (= (mat.one "owner") home.id)
             (= (mat.attribute "base") "coir")
             (not (mat.allowed? "shift" will.id))))
(assert (and (= (get home.fields "access") "family")
             (= (home.one "street") road.id)))
(assert (and (= (road.attribute "access") "open")
             (in "violet-row" (road.targets "joins"))))
(assert (and (= (get tari.fields "pronouns") "he")
             (= (get will.fields "pronouns") "he")
             (= (get dian.fields "pronouns") "she")))
(assert (and (in dian.id (tari.targets "neighbor"))
             (= (get tari.fields "role") "baker")
             (= (get will.fields "role") "painter")))

(setv entry-room road.id
      anchor-facts #("primrose-27-rose-bend-doormat"
                     "primrose-27-rose-bend"
                     "rose-bend"
                     "tari-day"
                     "will-day"
                     "dian-webb"))

(defn tin-place [w]
  (at-item w tin))

(defn scrap-place [w]
  (at-item w scrap))

(defn sound-source [w]
  (cond
    (in "lift-tin" w.story)
      "The tin was lifted from the patch. The sound came when it struck the paving, not from the mat inside the house."
    (in "offer-test" w.story)
      "Will thinks the tin struck the paving. Tari's first guess was the mat inside the house; they have not lifted the tin yet."
    (in "tari-guess" w.story)
      "Tari guessed that the sound came from the mat inside. Will has not yet suggested a way to check."
    True
      "A clack stopped the rehearsal. No one has checked what made it."))

(defn listening-plan [w]
  (cond
    (in "tap-finish" w.story)
      "Dian heard the short tap and then Tari's last word. The tin remains on the board."
    (in "quiet-finish" w.story)
      "Dian heard Tari's last word after a pause. The tin remains on the patch."
    (in "tap-rehearsal" w.story)
      "The tap has led into Tari's last line; Dian has heard the line."
    (in "pause-rehearsal" w.story)
      "Tari has tried the line after a pause; Dian has heard it."
    (in "tap-tin" w.story)
      "The tin has sounded on the board. Tari has not yet tried his last line with it."
    (in "set-board" w.story)
      "The tin is on the board, ready for a short tap."
    (in "set-patch" w.story)
      "The tin is on the patch, away from the board. Tari has not yet tried his pause."
    (in "choose-tap" w.story)
      "Will has chosen a short tap, but the tin has not been moved to the board yet."
    (in "choose-pause" w.story)
      "Tari has chosen a pause, but the tin has not been moved back to the patch yet."
    (in "try-line" w.story)
      "Dian has asked for a way to make the last word easier to hear. No plan has been chosen."
    True
      "The rehearsal stopped before Dian could hear the last word."))

(defn clue-state [w]
  (cond
    (in "read-scrap" w.story)
      "You saw three blue strokes on the scrap: short, long, short."
    (in "fold-scrap" w.story)
      "Will folded the scrap before you read its marks. You cannot see them while he holds it."
    (in "lift-tin" w.story)
      "The scrap is exposed on the patch. Its marks can be read before Will folds it."
    True
      "No scrap has been found yet."))

(defn mat-answer [w]
  (if (in "mat-memory" w.story)
    "Tari said the green coir mat is inside 27 Rose Bend. It stays where it is."
    "The mat is inside 27 Rose Bend. It has not been brought into the rehearsal."))

(defn audience-answer [w]
  (cond
    (in "tap-rehearsal" w.story)
      "Dian heard the last word after the tap. She says the short sound gave her a place to listen."
    (in "pause-rehearsal" w.story)
      "Dian heard the last word after the pause. She says the quiet gave her room to listen."
    (in "try-line" w.story)
      "Dian heard the beginning of the line, but the last word was lost when Tari hurried."
    True
      "Dian is listening, but the interrupted line has not yet been tried again."))

(setv story-type
  (connected-story
    "Tari's Last Word at Rose Bend"
    road.id
    "Clack! Tari stops with one hand in the air and the last word of his story not yet spoken. A small tin lies beside his boot on Rose Bend. Will, who was keeping time, has stopped too. Dian waits for the ending, but Tari is already looking toward the house. ‘Was that our mat?’ he asks. The visitor is close enough to help them find out."
    "Find what interrupted the rehearsal and help Tari, Will and Dian make the last word heard."
    {"quiet-finish" #("word-after-pause" "The tin is still on the patch, and Tari has a quiet place before his last word.")
     "tap-finish" #("word-after-tap" "The tin is still on the board, and Will has a short sound to lead into Tari's last word.")}
    #((Beat "hear-clack" "catch-clack" tari.id
       "‘I was just getting to the good bit,’ Tari says, with a quick smile that does not quite hide his disappointment. He wants the ending of his little story to land without being swallowed by another noise. Dian, his neighbour, lifts a finger. ‘I heard the clack, not your word.’ Will looks down at the tin beside Tari's boot."
       "Tari wants his last word to be heard."
       :pattern "catch the sound with ?thing")

      (Beat "tari-guess" "guess-mat" tari.id
       "Tari looks toward 27 Rose Bend. ‘Perhaps the mat made that sound when the door moved,’ he says. He remembers its firm edge and imagines it striking the floor. Will turns to him with a questioning look. The mat is inside their home, not out on the street. Tari has made a guess, not seen the mat move."
       "Tari guessed that the mat made the clack."
       :after #("hear-clack")
       :pattern "weigh the guess with ?thing")

      (Beat "offer-test" "trace-clack" will.id
       "‘Our mat is coir, Tari. Think of that hard little clack,’ Will says. ‘I saw this tin roll against the paving just as you spoke.’ Tari gives the tin a doubtful look. Will points to the small wooden ledge beside the patch. ‘Lift it there and see what it was resting on. We can leave the mat alone.’"
       "Will saw the tin strike the paving."
       :after #("tari-guess")
       :pattern "trace the clack with ?thing")

      (Beat "lift-tin" "lift-clack" tin
       "You lift the tin from the patch and set it on the wooden ledge. A small paper scrap lies where the tin was, with three blue strokes showing. The edge of the tin has a little dent. Tari taps his own boot on the paving and listens to the hard sound. ‘Oh. I sent us looking in the wrong place,’ he says."
       "The tin is on the ledge and the scrap is exposed."
       :after #("offer-test")
       :reveal #(#(tin ledge) #(scrap patch))
       :pattern "lift the rehearsal ?thing")

      (Beat "read-scrap" "read-strokes" scrap
       "You bend over the scrap while it lies open. Three blue strokes run across it: short, long, short. Will leans down beside you. ‘That was my first idea for a rhythm,’ he says. ‘I couldn't decide where the last word should go.’ Dian repeats the lengths softly, with a finger against her sleeve. The marks remain visible for the moment."
       "The scrap showed short, long, short strokes."
       :after #("lift-tin")
       :pattern "read the strokes on ?thing")

      (Beat "fold-scrap" "fold-strokes" will.id
       "A little breeze lifts one corner of the paper. Will folds the scrap and slips it into his hand before it can blow away. The blue strokes are inside the fold and no longer visible. ‘That was my note,’ he says. Tari watches the paper disappear. ‘A good thing you caught it. I was about to start the story again.’"
       "Will holds the folded scrap."
       :after #("lift-tin")
       :reveal #(#(scrap will.id))
       :pattern "ask ?thing to save the scrap")

      (Beat "try-line" "try-ending" tari.id
       "Tari begins the last line again. He speaks in a bright voice, then says the final word quickly. Dian tilts her head. ‘The beginning was clear. I lost the end when you went fast.’ Will wants a sound to point toward it; Tari wants to keep the word itself in charge. Dian asks for a little room to listen before either of them starts."
       "Dian heard the beginning but missed the hurried last word."
       :after #("fold-scrap")
       :pattern "try the last line with ?thing")

      (Beat "mat-memory" "recall-mat" tari.id
       "Tari describes the mat he had in mind: green, plain, and made of coir, with a gray edge. It belongs at 27 Rose Bend, inside their home. ‘I know what it looks like,’ he says, ‘but I didn't see it make that noise.’ He rubs his chin. ‘I was so ready to get back to the story that I made a guess sound like an answer.’"
       "Tari described the mat and his mistaken guess."
       :after #("tari-guess")
       :pattern "ask ?thing about the mat")

      (Beat "fall-memory" "recall-roll" will.id
       "‘I saw the tin roll and strike the paving,’ Will says. He holds one hand level and curls the fingers of the other toward it, showing the little movement he remembers. ‘I didn't see the paper under it then.’ He is glad someone was looking down, although he admits he was listening for his own rhythm at the same time."
       "Will described what he saw when the tin rolled."
       :after #("offer-test")
       :pattern "ask ?thing about the roll")

      (Beat "dian-wish" "hear-dian" dian.id
       "Dian speaks quietly, so Tari and Will both lean nearer. ‘I like being surprised by a story,’ she says. ‘I don't want to know the last word before you say it. I just want a chance to hear it when it comes.’ She smiles at Tari. ‘You don't need to make the whole thing louder for me. The beginning was fine.’"
       "Dian wants to hear the final word without losing the surprise."
       :after #("hear-clack")
       :pattern "hear what ?thing wants")

      (Beat "will-wish" "hear-will" will.id
       "Will holds up one finger, then another. ‘A sound can give the ear a place to wait,’ he says. His bright voice makes a small beat of the words. ‘It doesn't have to be big. One tap might be enough.’ Tari smiles. ‘And if it isn't?’ Will spreads his hands. ‘Then you get to tell me I was wrong.’"
       "Will wants to try a small sound before the last word."
       :after #("hear-clack")
       :pattern "hear what ?thing suggests")

      (Beat "count-space" "count-space" dian.id
       "Dian counts a little space under her breath: ‘One, two.’ She stops rather than adding a third count. ‘I can wait that long without wondering if you've forgotten the line,’ she tells Tari. Will tries the count with a finger in the air, making no sound. They both find the same stopping place and laugh at their stern faces."
       "Dian found a short space in which she can listen."
       :after #("try-line")
       :pattern "count a space with ?thing")

      (Beat "choose-pause" "choose-quiet" tari.id
       "‘Let's use a pause,’ Tari says. He wants Dian to hear the word in his own voice, without a sound beside it. Will nods, though he still likes the idea of a beat. Tari points to the patch where the tin first lay. The tin is still on the ledge; nobody has moved it as part of the choice."
       "Tari chose a pause; the tin remains on the ledge."
       :after #("try-line")
       :group "ending-choice"
       :pattern "choose a pause with ?thing")

      (Beat "set-patch" "settle-quiet" tin
       "You carry the tin the short distance from the ledge and settle it on the clear patch. It rests on the paving, away from the board. Will watches your hand and keeps his own still. ‘No beat from me this time,’ he says. Dian faces Tari, and Tari takes a breath without beginning the line yet."
       "The tin is on the patch for the quiet rehearsal."
       :after #("choose-pause")
       :reveal #(#(tin patch))
       :pattern "settle the quiet ?thing")

      (Beat "pause-rehearsal" "speak-after-pause" tari.id
       "Tari begins the line, stops for a short breath, and lets the last word come after it. Dian's face changes before he can ask. ‘There it is. I heard it.’ Will nods once. ‘The quiet made me wait for it too.’ Tari tries the last word again, not louder than before, and finds he has time to say it clearly."
       "Dian heard the last word after Tari's pause."
       :after #("set-patch")
       :pattern "speak after the pause with ?thing")

      (Beat "quiet-finish" "finish-quiet" dian.id
       "‘Keep that little space,’ Dian says. ‘I didn't know what was coming, but I was ready for it.’ Tari gives a small bow from the waist. Will answers with a silent bow of his own, and all three laugh. The tin stays on the patch. Tari asks Dian if she would like to hear the whole story another day."
       "The pause made room for the last word."
       :after #("pause-rehearsal")
       :pattern "finish the quiet ending with ?thing")

      (Beat "choose-tap" "choose-beat" will.id
       "‘Let's try one tap,’ Will says, looking to Tari and Dian. Tari agrees to leave a breath after it, so the sound will not cover the word. Dian wants to hear whether it helps her find the end. Will points to the board, but the tin is still on the ledge. The choice has not moved it."
       "Will chose a tap; the tin remains on the ledge."
       :after #("try-line")
       :group "ending-choice"
       :pattern "choose a tap with ?thing")

      (Beat "set-board" "place-beat" tin
       "You lift the tin from the ledge and set it on the small wooden board. The board gives it a level place to rest. Will brings a finger close to the tin, then waits for Dian to face Tari. ‘Just once,’ he says. Tari has not spoken the last line yet, and the tin has not been tapped."
       "The tin is on the board for the sound rehearsal."
       :after #("choose-tap")
       :reveal #(#(tin board))
       :pattern "place the sounding ?thing")

      (Beat "tap-tin" "tap-beat" will.id
       "Will taps the tin once with a finger. A small clear click comes from the board, much shorter than the clack that stopped the rehearsal. Dian lifts her head at the sound. ‘I was listening for that,’ she says. Tari waits a breath instead of speaking over it. Will draws his hand back and lets the little sound end."
       "Will tapped the tin once and let the sound end."
       :after #("set-board")
       :pattern "sound the tin with ?thing")

      (Beat "tap-rehearsal" "speak-after-tap" tari.id
       "Tari gives the last line after the tap. He leaves the promised breath before the final word, and Dian repeats that word back to him with a smile. ‘The click brought me in,’ she says. ‘Then I could hear you.’ Will looks pleased but does not tap again. Tari points at him. ‘Once was enough, you know.’"
       "Dian heard the last word after Will's tap."
       :after #("tap-tin")
       :pattern "speak after the tap with ?thing")

      (Beat "tap-finish" "finish-beat" dian.id
       "Dian asks for the whole story another day, with the little click near the end. ‘I still want the word to surprise me,’ she says. Tari gives a bow, and Will answers with a single finger raised instead of another sound. The tin stays on the board. Tari laughs. ‘You'll have to wait for the rest, both of you.’"
       "The tap led Dian into the last word."
       :after #("tap-rehearsal")
       :pattern "finish the sounding ending with ?thing"))
    :rooms [road.id home.id]
    :closed [home.id]
    :cast {tari.id road.id will.id road.id dian.id road.id}
    :props {mat.id home.id
            patch road.id
            ledge road.id
            board road.id
            tin patch
            scrap None}
    :local {patch (Entity "feature" "the clear patch" #("patch")
                    "A clear patch of paving beside the rehearsal.")
            ledge (Entity "feature" "the wooden ledge" #("ledge")
                    "A small wooden ledge beside the patch.")
            board (Entity "feature" "the small board" #("board")
                    "A small wooden board beside the ledge.")
            tin (Entity "feature" "the rehearsal tin" #("tin")
                  "A small tin with a dent at its edge.")
            scrap (Entity "feature" "the paper scrap" #("scrap")
                    "Three blue strokes cross the paper: short, long, short.")}
    :fixtures [mat.id patch ledge board tin scrap]
    :open-holders {patch "on" ledge "on" board "on"}
    :aliases {tari.id #("tari")
              will.id #("will")
              dian.id #("dian")
              mat.id #("mat")}
    :details {mat.id "A plain green coir mat with a gray edge. It belongs inside 27 Rose Bend."}
    :answers {"where is the rehearsal tin" tin-place
              "where is the paper scrap" scrap-place
              "what made the clack" sound-source
              "what is the listening plan" listening-plan
              "what was on the scrap" clue-state
              "where is the mat" mat-answer
              "what did dian hear" audience-answer}
    :village v))

(setv common
  #("catch the sound with tari"
    "what made the clack"
    "weigh the guess with tari"
    "trace the clack with will"
    "where is the rehearsal tin"
    "lift the rehearsal tin"
    "where is the rehearsal tin"
    "where is the paper scrap"
    "ask will to save the scrap"
    "where is the paper scrap"
    "try the last line with tari"))

(setv quiet-route
  #("choose a pause with tari"
    "what is the listening plan"
    "where is the rehearsal tin"
    "settle the quiet tin"
    "where is the rehearsal tin"
    "speak after the pause with tari"
    "what did dian hear"
    "finish the quiet ending with dian"))

(setv tap-route
  #("choose a tap with will"
    "what is the listening plan"
    "where is the rehearsal tin"
    "place the sounding tin"
    "where is the rehearsal tin"
    "sound the tin with will"
    "speak after the tap with tari"
    "what did dian hear"
    "finish the sounding ending with dian"))

(setv walkthroughs
  {"quiet-finish" (+ common quiet-route)
   "tap-finish" (+ common tap-route)})

(setv optional-common
  #("catch the sound with tari"
    "hear what dian wants"
    "hear what will suggests"
    "weigh the guess with tari"
    "ask tari about the mat"
    "trace the clack with will"
    "ask will about the roll"
    "where is the rehearsal tin"
    "lift the rehearsal tin"
    "where is the rehearsal tin"
    "what was on the scrap"
    "read the strokes on scrap"
    "what was on the scrap"
    "where is the paper scrap"
    "ask will to save the scrap"
    "where is the paper scrap"
    "try the last line with tari"
    "count a space with dian"))

(setv optional-walkthroughs
  {"quiet-finish" (+ optional-common quiet-route)
   "tap-finish" (+ optional-common tap-route)})
