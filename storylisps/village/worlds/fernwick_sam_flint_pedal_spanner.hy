"A small sound finds a place in a reading."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      spanner (v.fact "sam-flint-pedal-spanner")
      sam (v.fact "sam-flint")
      lake (v.fact "lake-flint")
      hal (v.fact "hal-amin")
      home (v.fact "fernwick-23-cress-lane")
      library (v.fact "cress-steps-library")
      street (v.fact "cress-lane")
      table "flint-sound-table"
      tray "flint-sound-tray"
      cloth "flint-sound-cloth"
      stand "flint-sound-stand"
      card "flint-sound-card")

(assert (= (spanner.attribute "base") "steel"))
(assert (and (= (spanner.one "owner") sam.id)
             (spanner.allowed? "shift" sam.id)
             (spanner.allowed? "lend" sam.id)))
(assert (and (= (get sam.fields "pronouns") "they")
             (= (get lake.fields "pronouns") "they")
             (= (get hal.fields "pronouns") "he")))
(assert (and (= (lake.one "parent") sam.id)
             (< (get lake.fields "age") (get sam.fields "age"))
             (< (get lake.fields "age") (get hal.fields "age"))))
(assert (and (= (get home.fields "access") "family")
             (= (library.one "street") street.id)
             (in hal.id (library.targets "workers"))))

(setv entry-room street.id
      anchor-facts #("sam-flint-pedal-spanner" "sam-flint" "lake-flint"
                     "hal-amin" "fernwick-23-cress-lane"
                     "cress-steps-library" "cress-lane"))

(defn spanner-place [w]
  (at-item w spanner.id))

(defn card-place [w]
  (at-item w card))

(defn sound-state [w]
  (cond
    (in "try-bright" w.story)
      "You heard a small tap at the pause in Hal's reading. Earlier, the spanner fell onto the tray with a clang."
    (in "try-soft" w.story)
      "At the pause in Hal's reading, you heard his breath rather than a clang. Earlier, the spanner fell onto the tray."
    (in "test-sound" w.story)
      "Sam tried the tray and then rested the spanner on the cloth. The cloth made the landing quiet."
    True
      "The spanner fell onto the tray with a clang. Nobody has tried another landing yet."))

(defn lake-observation [w]
  (if (in "lake-corrects" w.story)
    "Lake saw the spanner fall onto the tray. They corrected Hal, who had thought a bicycle made the sound."
    "Lake was looking toward Sam's table when the sound came. Hal has not yet asked what they saw."))

(defn listening-plan [w]
  (cond
    (in "bright-end" w.story)
      "You chose a tap at the pause. Hal has read with it, and Lake has given the next line room."
    (in "soft-end" w.story)
      "You chose a quiet pause. Hal has read with it, and Lake has given the next line room."
    (in "choose-bright" w.story)
      "You chose a tap at the pause. The choice itself didn't move the spanner or the card."
    (in "choose-soft" w.story)
      "You chose a quiet pause. The choice itself didn't move the spanner or the card."
    (in "compare" w.story)
      "Lake has offered a tap or a quiet pause. You haven't chosen between them."
    True
      "Hal wants to read two lines. The group hasn't settled how to mark the pause."))

(defn loan-state [w]
  (cond
    (in "lend-tool" w.story)
      "Sam agreed to lend you their spanner for this rehearsal. They asked you to leave it where they can collect it afterward."
    True
      "The spanner belongs to Sam. They can lend it; you haven't asked them to yet."))

(setv story-type
  (connected-story
    "The Clang Between Lines"
    street.id
    "Clang! A steel spanner slips from a cloth onto a tray as Hal starts to read outside Cress Steps Library. He stops in the middle of a word. Sam reaches for the table, while Lake points at the tray. The visitor is the audience for this small rehearsal, and all three are looking to see what the sound did to the reading."
    "Help the group hear the interruption, then choose and try a different way to leave space between Hal's lines."
    {"bright-end" #("tap-between-lines" "The spanner rests on the tray, and the cue card stands where Lake can see it.")
     "soft-end" #("quiet-between-lines" "The spanner rests on the cloth, and the cue card lies on the tray.")}
    #(
      (Beat "hear-hal" "hear-hal" hal.id
        "Hal holds up one hand and still smiles at the word he lost. ‘I thought that was a bicycle,’ he says. ‘I want these two lines to have a little space between them, but that made me stop altogether.’ He looks at Lake. ‘You were facing the table. Did you see it happen?’"
        "Hal stopped reading and asked what Lake saw."
        :pattern "hear ?thing start again")

      (Beat "lake-corrects" "lake-corrects" lake.id
        "‘Not the bicycle,’ Lake says. ‘Sam's spanner fell off the cloth and hit the tray. I saw it.’ Hal looks from the tray to Sam and gives a short laugh. ‘I guessed before I looked. Thank you, Lake.’ Lake points to the edge of the cloth, where the spanner had been resting."
        "Lake corrected Hal's guess about the clang."
        :after #("hear-hal")
        :pattern "ask ?thing what fell")

      (Beat "test-sound" "test-sound" sam.id
        "Sam lifts their spanner and lets its rounded end touch the tray: a clear little clink. Then they lay it on the cloth beside the tray. This time it lands softly. ‘Same tool, different place,’ they say. Hal tries his lost word again, and Lake grins at the much quieter ending."
        "Sam tested the tray and moved the spanner onto the cloth."
        :after #("lake-corrects")
        :reveal #(#(spanner.id cloth))
        :pattern "ask ?thing to test the sound")

      (Beat "compare" "compare-listening" lake.id
        "Lake holds up two fingers. ‘We could make a little tap where Hal stops. Or we could keep it quiet and let him breathe.’ Hal reads the first line under his breath, trying each idea without a sound. Sam says the cue card could show Lake where the pause comes. Neither plan has been chosen."
        "Lake offered a tap or a quiet pause."
        :after #("test-sound")
        :pattern "compare the pauses with ?thing")

      (Beat "lend-tool" "lend-tool" sam.id
        "You ask Sam to lend you the spanner for the rehearsal. ‘All right,’ they say. They lift it from the cloth and place it in your hand. ‘Leave it on the table when we're done, please. I'll collect it.’ The steel feels cool and light, with a firm grip at one end."
        "Sam lent the spanner for the rehearsal."
        :after #("compare")
        :reveal #(#(spanner.id "pack"))
        :pattern "ask ?thing to lend the spanner")

      (Beat "choose-bright" "choose-bright" lake.id
        "You choose the small tap. Lake says, ‘Then I'll watch the card and make the tap when Hal stops.’ Hal wants to hear whether the sound gives his next line a start instead of taking the word away. The choice hasn't moved anything; you still have the spanner in your hand."
        "You chose a tap between the lines."
        :after #("lend-tool")
        :group "pause-choice"
        :pattern "choose a tap with ?thing")

      (Beat "bright-tool" "rest-bright-tool" spanner.id
        "You rest the spanner on the tray. It gives a short clink, much smaller than the first fall. Sam listens with their head to one side. ‘That will do for the tool,’ they say. Lake holds a finger above the edge of the tray, ready to try a tap without shifting the spanner."
        "You placed Sam's spanner on the tray."
        :after #("choose-bright")
        :carry #(spanner.id)
        :reveal #(#(spanner.id tray))
        :pattern "rest ?thing on the tray")

      (Beat "bright-card" "stand-bright-card" card
        "You lift the cue card from the table and set it on the little stand, with the dark dot facing Lake. From there they can see it without looking down at the tray. Hal takes his place opposite them. ‘I'll stop after the first line,’ he says, ‘and watch for your finger.’"
        "You placed the cue card on the stand."
        :after #("bright-tool")
        :reveal #(#(card stand))
        :pattern "stand ?thing by the tray")

      (Beat "try-bright" "try-bright" hal.id
        "Hal reads, ‘Here is a place to stop.’ Lake sees the card and taps the tray with one finger. A light sound answers him. He waits for it to end, then reads, ‘Here is a place to hear.’ Sam smiles. ‘I heard the second line arrive,’ they say, ‘instead of guessing it was coming.’"
        "Hal read with Lake's tap between the lines."
        :after #("bright-card")
        :pattern "hear the tap with ?thing")

      (Beat "bright-end" "finish-bright" lake.id
        "Lake tries the pause once more without asking Hal to read. Their finger hovers, taps, and lifts. ‘It can be small,’ they say. Hal nods and holds his place for the next rehearsal. The spanner remains on the tray and the card on its stand, ready for Sam to collect the tool afterward."
        "Lake kept the tap small; the spanner remains on the tray."
        :after #("try-bright")
        :pattern "finish the tapping pause with ?thing")

      (Beat "choose-soft" "choose-soft" lake.id
        "You choose the quiet pause. Lake lowers their finger. ‘I can watch Hal breathe instead,’ they say. Hal wants to find out whether a pause with no tap will feel long enough to the person listening. The choice hasn't moved anything; you still have the spanner in your hand."
        "You chose a quiet pause between the lines."
        :after #("lend-tool")
        :group "pause-choice"
        :pattern "choose quiet with ?thing")

      (Beat "soft-tool" "rest-soft-tool" spanner.id
        "You set the spanner back on the folded cloth. Its steel end makes almost no sound. Sam presses the cloth flat beside it, leaving the tool where it rests. ‘That's the landing I wanted the first time,’ they say. Lake listens, then holds up one finger to show they heard the difference."
        "You placed Sam's spanner on the cloth."
        :after #("choose-soft")
        :carry #(spanner.id)
        :reveal #(#(spanner.id cloth))
        :pattern "settle ?thing on the cloth")

      (Beat "soft-card" "lay-soft-card" card
        "You lift the cue card from the table and lay it on the empty tray, dark dot up. Lake can see it from beside Hal without needing to make a sound. Hal looks at the dot, then at Lake. ‘I'll take one breath there,’ he says, ‘and you can tell me if you hear enough space.’"
        "You placed the cue card on the tray."
        :after #("soft-tool")
        :reveal #(#(card tray))
        :pattern "lay ?thing on the tray")

      (Beat "try-soft" "try-soft" hal.id
        "Hal reads, ‘Here is a place to stop.’ He draws one breath. Lake watches the dot on the tray and keeps their hands still. ‘Here is a place to hear,’ Hal continues. Sam had been ready for a tap and smiles when none comes. ‘I heard you take the breath,’ they say."
        "Hal read with a quiet breath between the lines."
        :after #("soft-card")
        :pattern "hear the quiet with ?thing")

      (Beat "soft-end" "finish-soft" lake.id
        "Lake watches Hal take another breath and gives a small nod. ‘That's long enough for me,’ they say. Hal keeps his finger at the start of the next line. The spanner remains on the cloth and the card lies on the tray. Sam can collect their tool when they are ready."
        "Lake accepted the quiet pause; the spanner remains on the cloth."
        :after #("try-soft")
        :pattern "finish the quiet pause with ?thing")

      (Beat "sam-tool-talk" "talk-tool" sam.id
        "Sam turns their empty palm upward. ‘It's my pedal spanner. I brought it from home because I had a turn to do later. The steel can make a fine sound, but I use it to turn things, not as a bell.’ Lake tries saying ‘not a bell’ in a very deep voice, and Sam laughs."
        "Sam described their steel pedal spanner."
        :after #("test-sound")
        :pattern "ask ?thing about the tool")

      (Beat "hal-word-talk" "talk-word" hal.id
        "Hal points to the word where he stopped. ‘I was sure I knew what made that noise,’ he says. ‘Lake saw it, and I hadn't even looked.’ He reads the word once, slowly, then smiles at Lake. ‘I don't mind starting again. I do want someone to tell me when I've guessed wrong.’"
        "Hal remembered his mistaken guess."
        :after #("lake-corrects")
        :pattern "ask ?thing about the lost word")

      (Beat "lake-listening-talk" "talk-listening" lake.id
        "Lake cups one hand behind an ear. ‘A pause isn't a lost word,’ they say. ‘I can wait for the next one.’ Hal asks whether a pause can be too long. Lake thinks, then says, ‘Maybe. You can ask me after I hear it.’ Sam gives Lake time to lower their hand."
        "Lake explained how they listen for the next line."
        :after #("compare")
        :pattern "ask ?thing about listening")
    )
    :rooms [street.id home.id]
    :closed [home.id]
    :cast {sam.id street.id lake.id street.id hal.id street.id}
    :props {spanner.id tray
            table street.id
            tray table
            cloth table
            stand table
            card table}
    :local {table (Entity "feature" "the small table" #("table")
                    "A small table outside the library holds the things for the rehearsal.")
            tray (Entity "feature" "the metal tray" #("tray")
                   "A shallow metal tray with an edge a finger can tap.")
            cloth (Entity "feature" "the folded cloth" #("cloth")
                    "A folded cloth with room for Sam's spanner.")
            stand (Entity "feature" "the card stand" #("stand")
                    "A small stand that can hold the cue card facing Lake.")
            card (Entity "feature" "the cue card" #("card")
                   "A card with a dark dot on one side.")}
    :details {street.id "The paved lane passes the library and Sam's home. The small rehearsal table stands outside the library."
              spanner.id "Sam's light steel pedal spanner has a firm grip and a rounded end."}
    :aliases {sam.id #("sam")
              lake.id #("lake")
              hal.id #("hal")
              spanner.id #("spanner" "pedal spanner")}
    :fixtures [spanner.id table tray cloth stand card]
    :open-holders {table "on" tray "on" cloth "on" stand "on"}
    :answers {"where is the spanner" spanner-place
              "where is the cue card" card-place
              "what happened to the sound" sound-state
              "what did lake see" lake-observation
              "what is the listening plan" listening-plan
              "who can lend the spanner" loan-state}
    :village v))

(setv common
  #("hear hal start again"
    "what did lake see"
    "where is the spanner"
    "ask lake what fell"
    "ask sam to test the sound"
    "where is the spanner"
    "what happened to the sound"
    "compare the pauses with lake"
    "what is the listening plan"
    "ask sam to lend the spanner"
    "where is the spanner"))

(setv bright-route
  #("choose a tap with lake"
    "what is the listening plan"
    "rest spanner on the tray"
    "where is the spanner"
    "where is the cue card"
    "stand cue card by the tray"
    "where is the cue card"
    "hear the tap with hal"
    "what happened to the sound"
    "finish the tapping pause with lake"))

(setv soft-route
  #("choose quiet with lake"
    "what is the listening plan"
    "settle spanner on the cloth"
    "where is the spanner"
    "where is the cue card"
    "lay cue card on the tray"
    "where is the cue card"
    "hear the quiet with hal"
    "what happened to the sound"
    "finish the quiet pause with lake"))

(setv walkthroughs
  {"bright-end" (+ common bright-route)
   "soft-end" (+ common soft-route)})

(setv optional-walkthroughs
  {"bright-end" (+ common
                   #("ask sam about the tool"
                     "ask hal about the lost word"
                     "ask lake about listening"
                     "who can lend the spanner")
                   bright-route)
   "soft-end" (+ common
                 #("ask lake about listening"
                   "ask hal about the lost word"
                   "ask sam about the tool"
                   "who can lend the spanner")
                 soft-route)})
