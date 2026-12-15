"An unexpected sound changes a rehearsal on Hazel Crescent."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      tin (v.fact "inez-vega-pocket-tin")
      inez (v.fact "inez-vega")
      santi (v.fact "santi-vega")
      huw (v.fact "huw-lang")
      home (v.fact "hazelcross-21-hazel-crescent")
      street (v.fact "hazel-crescent")
      inez-pronouns (get inez.fields "pronouns")
      santi-pronouns (get santi.fields "pronouns")
      huw-pronouns (get huw.fields "pronouns")
      street-access (street.attribute "access")
      home-access (get home.fields "access")
      patch "tin-rehearsal-patch"
      table "tin-rehearsal-table"
      cloth "tin-rehearsal-cloth"
      mark "tin-rehearsal-mark"
      bead "tin-rehearsal-bead")

(assert (= (tin.attribute "base") "tin"))
(assert (and (= (tin.one "owner") inez.id)
             (= (tin.one "kept-at") home.id)
             (in huw.id (inez.targets "neighbor"))))
(assert (tin.allowed? "shift" inez.id))
(assert (and (= street-access "open") (= home-access "family")))
(assert (and (= inez-pronouns "she") (= santi-pronouns "he") (= huw-pronouns "he")))

(setv entry-room street.id
      anchor-facts #("inez-vega-pocket-tin" "inez-vega" "santi-vega"
                     "huw-lang" "hazelcross-21-hazel-crescent" "hazel-crescent"))

(defn tin-place [w]
  (at-item w tin.id))

(defn bead-place [w]
  (if (in "find-bead" w.story)
    (at-item w bead)
    "You haven't found the cause of the sound yet."))

(defn sound-state [w]
  (cond
    (in "find-bead" w.story)
      "Inez found a little wooden bead in her tin. It was the bead moving inside that made the clatter."
    (in "listen" w.story)
      "The sound came from Inez's fallen tin, but nobody has found what made it clatter yet."
    True
      "A clatter interrupted Inez's line when her tin fell. Its cause isn't known yet."))

(defn choice-state [w]
  (cond
    (in "choose-quiet" w.story)
      "Inez chose a quiet start. She wants Santi's first word to come without a tin sound."
    (in "choose-cue" w.story)
      "Inez chose to keep the clatter as a sound for Santi to start after."
    (in "compare" w.story)
      "Inez has heard both ideas but hasn't chosen one."
    True
      "Inez hasn't chosen how to use the interruption."))

(defn listening-state [w]
  (cond
    (in "cue-listen" w.story)
      "Huw heard the clatter, waited, and then heard Santi's line. He found the wait useful."
    (in "quiet-listen" w.story)
      "Huw heard Santi's line without the clatter. He could hear the small first word."
    (in "cue-practice" w.story)
      "Santi tried his line after the clatter. Huw hasn't yet said what he heard."
    (in "quiet-practice" w.story)
      "Santi tried his line without the bead in the tin. Huw hasn't yet said what he heard."
    (in "whisper" w.story)
      "Huw missed a word when Inez spoke while he was still listening for the sound."
    True
      "Huw heard the interruption, but he hasn't yet tried the new listening exercise."))

(defn change-state [w]
  (cond
    (in "move-cue" w.story)
      "The visitor helped Inez place the tin by the chalk mark. The bead remains in the tin."
    (in "move-quiet" w.story)
      "The visitor moved the bead onto the cloth. The tin remains on the table."
    (in "set-tin" w.story)
      "Inez placed the tin on the table. The bead hasn't been moved out of it."
    (in "lift-tin" w.story)
      "Inez lifted her tin from the paving and holds it."
    True
      "Inez's tin is on the clear patch where it fell."))

(setv story-type
 (connected-story
  "Inez and the Clatter Between Words"
  street.id
  "Clack! Inez's pocket tin slips from her pocket onto the paving, right in the middle of a line. Santi opens his mouth to answer, then stops. Huw has been listening from the other side of a little table. ‘I missed the word,’ he says. Inez looks from the tin to Santi. ‘So did he. Shall we find out why it made that sound?’"
  "Help Inez discover the sound and try a different way for Santi and Huw to listen."
  {"quiet-end" #("quiet-start" "The bead rests on the cloth, and Santi has a quiet start for his line.")
   "cue-end" #("clatter-start" "The tin rests by the chalk mark, and Santi has a sound to wait for before his line.")}
  #(
   (Beat "listen" "listen-clatter" inez.id
    "Inez holds up a hand. The last little clack has stopped, and the paving is quiet again. ‘I brought my tin out with me,’ she says. ‘I didn't mean to drop it.’ Santi points at the brown oval. ‘It said something before I did!’ Huw smiles, but he still wants to know the word he missed."
    "Inez noticed the fallen tin and the missed word."
    :pattern "listen for the clatter with ?thing")

   (Beat "lift-tin" "lift-tin-together" inez.id
    "You point out the clear patch around the tin. Inez bends carefully, picks up her own tin and holds it in her hand. Something gives a small tick as she lifts it. ‘There it is again,’ says Santi. Inez turns the tin over without opening it. Huw leans closer, but the little sound doesn't tell him what's inside."
    "Inez lifted her tin from the paving."
    :after #("listen") :reveal #(#(tin.id inez.id))
    :pattern "lift the tin with ?thing")

   (Beat "set-tin" "settle-tin" inez.id
    "Inez sets the tin on the small table in the open air. Its round edge catches the light beside a square of soft cloth. ‘There,’ she says. ‘I can open it without holding it over the paving.’ Santi puts his hands behind his back and watches. Huw waits on the far side of the table, where he can see."
    "Inez placed her tin on the table."
    :after #("lift-tin") :reveal #(#(tin.id table))
    :pattern "settle the tin with ?thing")

   (Beat "find-bead" "find-tin-sound" inez.id
    "Inez opens the tin. A small wooden bead rolls against the inside with a dry tick. ‘Oh! I put that there to keep it,’ she says. She tips the tin a little, and the bead taps the other side. Santi tries the sound with his tongue: ‘Tick, clack!’ Huw laughs. The sound came from the bead moving, not from a voice."
    "Inez opened the tin and found the bead."
    :after #("set-tin") :reveal #(#(bead tin.id))
    :pattern "find the sound with ?thing")

   (Beat "tell-huw" "tell-huw-cause" huw.id
    "You tell Huw what Inez found. He bends to see the bead, then steps back to his place. ‘I thought someone had knocked,’ he says. ‘I turned my head, and the next word was gone.’ Inez tries to say the word again, but Santi is still making a little clack with his tongue. She waits for him to finish."
    "Huw learned the cause and described the word he missed."
    :after #("find-bead") :pattern "tell ?thing about the bead")

   (Beat "whisper" "try-whisper" huw.id
    "You ask Huw to listen for a soft word while Inez makes a little tick with the tin. She says ‘home’ just as it sounds. ‘I heard the tick, not the word,’ Huw admits. He had expected to catch both. Santi repeats ‘home’ in a bright voice, and this time Huw hears it. Inez looks as if she is thinking, not cross."
    "Huw found that listening for the tick made him miss a soft word."
    :after #("tell-huw") :pattern "try a soft word with ?thing")

   (Beat "compare" "compare-starts" inez.id
    "Inez looks at the bead and then at Santi. ‘We could move it onto the cloth, and start in quiet. Or we could keep it in the tin and let the sound come first.’ Huw likes the quiet idea; he wants to hear every word. Santi likes the clack. Inez asks you to help her choose which start to try."
    "Inez offered a quiet start or a start after the clatter."
    :after #("whisper") :pattern "compare the starts with ?thing")

   (Beat "choose-quiet" "choose-quiet-start" inez.id
    "‘Let's have the first word in quiet,’ you suggest. Inez nods. Huw lets out a breath and brings his chair of thought back to the line; he stands where he is, ready to listen. Santi looks at the bead. ‘Can it have the cloth?’ he asks. Inez agrees, but the bead is still inside the tin."
    "Inez chose a quiet start; the bead has not moved."
    :after #("compare") :group "start-choice"
    :pattern "choose quiet with ?thing")

   (Beat "move-quiet" "move-bead-cloth" inez.id
    "With Inez's agreement, you lift the little bead from her open tin and set it on the cloth. It makes no clack there. Inez keeps the tin on the table and watches the bead settle in a fold. ‘It looks like it has a bed,’ Santi says. He brings his lips together, ready to try the line again."
    "The visitor moved the bead from the tin onto the cloth."
    :after #("choose-quiet") :reveal #(#(bead cloth))
    :pattern "move the bead to cloth with ?thing")

   (Beat "quiet-practice" "practice-quiet-line" santi.id
    "You give Santi a nod. He says, ‘Home is just around the bend,’ slowly at first, then adds a small bow. His first word is soft, but no clatter comes from the tin. Inez smiles at his bow. Santi looks at Huw rather than saying the line again; he wants to know if it reached him."
    "Santi tried his line with the bead on the cloth."
    :after #("move-quiet") :pattern "practice the quiet line with ?thing")

   (Beat "quiet-listen" "hear-quiet-word" huw.id
    "Huw repeats the first word. ‘Home. I heard it that time.’ He liked not having to turn toward the sound, though he admits he was waiting for a clack that never came. Santi gives him a pleased little bow too. Inez asks for one more breath before they finish, and Huw waits without filling it with words."
    "Huw heard Santi's first word during the quiet start."
    :after #("quiet-practice") :pattern "hear the quiet word with ?thing")

   (Beat "quiet-end" "finish-quiet-start" inez.id
    "Inez lets the silence stay for a moment. Then Santi says his line once more, with a little more room between the words. Huw hears the start and smiles across the table. The bead remains on the cloth beside Inez's tin. ‘That's the one I wanted you to hear,’ she says, and Santi gives his bow to both of them."
    "The quiet start ends with the bead on the cloth."
    :after #("quiet-listen") :pattern "finish the quiet start with ?thing")

   (Beat "choose-cue" "choose-clatter-start" inez.id
    "‘What if the clack comes first?’ you ask. Santi grins. Huw looks doubtful: he has already missed one word while listening for it. Inez suggests that he wait until the sound has stopped before Santi speaks. She agrees to try it. For now the bead is still in the tin, and the tin is still on the table."
    "Inez chose to try the clatter before the line; nothing has moved."
    :after #("compare") :group "start-choice"
    :pattern "choose clatter with ?thing")

   (Beat "move-cue" "move-tin-mark" inez.id
    "You point to a small chalk mark on the paving, and Inez carries her tin there. She sets it beside the mark with the bead still inside. Santi crouches to see, then stands back. ‘Now the sound has a place,’ he says. Inez can reach the tin from her place without putting it back on the table."
    "Inez moved her tin, with the bead inside, to the chalk mark."
    :after #("choose-cue") :reveal #(#(tin.id mark))
    :pattern "place the tin by the mark with ?thing")

   (Beat "cue-practice" "practice-clatter-line" santi.id
    "Inez tips the tin, and the bead gives a crisp clack. Santi starts at once: ‘Home is—’ Then he stops. Huw's head is still turned toward the tin. ‘Too soon,’ Santi says. Inez tips it again. This time Santi waits for the sound to stop before saying, ‘Home is just around the bend.’ Huw looks up at him."
    "Santi first spoke too soon, then waited for the clatter to stop."
    :after #("move-cue") :pattern "practice after clatter with ?thing")

   (Beat "cue-listen" "hear-clatter-wait" huw.id
    "‘I heard it,’ Huw says. ‘The clack gave me time to turn, and the wait gave me time to listen.’ He had wanted no sound at all, but now he asks Santi for another turn. Santi makes the waiting into a small bow. Inez keeps her hand near the tin, ready to make the sound when he asks."
    "Huw found the pause after the clatter useful."
    :after #("cue-practice") :pattern "hear the waiting with ?thing")

   (Beat "cue-end" "finish-clatter-start" inez.id
    "Inez tips the tin once more. Clack. Santi waits, gives a bow, and says his line. Huw hears the small word at the start and answers with a bow of his own. The tin remains by the chalk mark with the bead inside. ‘I thought the noise had made it useless,’ Inez says. ‘Now it tells us when to begin listening.’"
    "The clatter start ends with the tin and bead by the mark."
    :after #("cue-listen") :pattern "finish the clatter start with ?thing")

   (Beat "santi-line" "ask-santi-line" santi.id
    "‘Home is just around the bend,’ Santi says, stretching his arms into a curve. ‘I was going to say that after Inez.’ He shows you his small bow, then tries a very deep one and nearly loses his balance. Huw holds out a hand, but Santi stands up again by himself and gives a quick smile."
    "Santi showed the line and bow he wants to use."
    :after #("listen") :pattern "ask ?thing about his line")

   (Beat "inez-tin" "ask-inez-tin" inez.id
    "Inez describes her pocket tin with one finger making an oval in the air. ‘It's light, and I use it to keep little things. I brought it from home.’ She gives you a quick smile. ‘I know it's mine, but I didn't know a small thing in it could make so big an interruption.’ Santi makes a very small clack."
    "Inez described her own small tin."
    :after #("listen") :pattern "ask ?thing about her tin")

   (Beat "santi-sound" "ask-santi-sound" santi.id
    "Santi makes the sound again, first a tiny tick, then a great ‘CLACK!’ He puts a hand over his mouth and looks at Inez. ‘That one was me,’ he says. He remembers the first sound from the paving because it came just as he was getting ready to speak. ‘I thought the tin wanted a turn,’ he adds."
    "Santi described hearing the first clatter and copied its sound."
    :after #("find-bead") :pattern "ask ?thing about the clatter")

   (Beat "huw-listening" "ask-huw-listening" huw.id
    "Huw says his attention went to the sound before it went back to the words. ‘I thought I could do both at once. I was wrong about that soft word.’ He taps one finger against his palm, then leaves a space. ‘A space can help me turn back.’ He doesn't claim that everyone will hear it as he did."
    "Huw described what he learned from missing the soft word."
    :after #("whisper") :pattern "ask ?thing about listening")
   )
  :rooms [street.id home.id]
  :closed [home.id]
  :cast {inez.id street.id santi.id street.id huw.id street.id}
  :props {tin.id patch patch street.id table street.id cloth table mark street.id bead None}
  :local {patch (Entity "feature" "the clear patch" #("patch")
                 "A clear patch of paving beside the little table.")
          table (Entity "feature" "the little table" #("table")
                 "A little table set outside for the rehearsal.")
          cloth (Entity "feature" "the soft cloth" #("cloth")
                 "A square of soft cloth on the little table.")
          mark (Entity "feature" "the chalk mark" #("mark")
                "A small chalk mark on the paving beside the table.")
          bead (Entity "item" "the wooden bead" #("bead")
                "A small wooden bead, round enough to roll.")}
  :details {street.id "The paved bend of Hazel Crescent is open to the air. A little table stands beside a clear patch."
            home.id "Inez's family home stands on Hazel Crescent."
            tin.id "A small, light, brown oval tin with a plain face and round edge."
            inez.id "Inez has brown curls and a quick smile. Her voice is soft."
            santi.id "Santi is small and has a bright voice and waves of yellow hair."
            huw.id "Huw has a low voice and a quick smile."}
  :aliases {inez.id #("inez") santi.id #("santi") huw.id #("huw")
            tin.id #("tin" "pocket tin")}
  :fixtures [tin.id patch table cloth mark bead]
  :open-holders {patch "on" table "on" cloth "on" mark "on" tin.id "in"}
  :answers {"where is the tin" tin-place
            "where is the bead" bead-place
            "what made the sound" sound-state
            "what did inez choose" choice-state
            "what did huw hear" listening-state
            "what has moved" change-state}
  :village v))

(setv common #("listen for the clatter with inez"
               "lift the tin with inez"
               "settle the tin with inez"
               "find the sound with inez"
               "tell huw about the bead"
               "try a soft word with huw"
               "compare the starts with inez"))

(setv walkthroughs
 {"quiet-end" (+ common #("choose quiet with inez"
                           "move the bead to cloth with inez"
                           "practice the quiet line with santi"
                           "hear the quiet word with huw"
                           "finish the quiet start with inez"))
  "cue-end" (+ common #("choose clatter with inez"
                         "place the tin by the mark with inez"
                         "practice after clatter with santi"
                         "hear the waiting with huw"
                         "finish the clatter start with inez"))})

(setv optional-walkthroughs
 {"quiet-end" (+ common #("ask santi about his line"
                           "ask inez about her tin"
                           "ask santi about the clatter"
                           "ask huw about listening"
                           "choose quiet with inez"
                           "move the bead to cloth with inez"
                           "practice the quiet line with santi"
                           "hear the quiet word with huw"
                           "finish the quiet start with inez"))
  "cue-end" (+ common #("ask santi about his line"
                         "ask inez about her tin"
                         "choose clatter with inez"
                         "place the tin by the mark with inez"
                         "practice after clatter with santi"
                         "ask santi about the clatter"
                         "ask huw about listening"
                         "hear the waiting with huw"
                         "finish the clatter start with inez"))})
