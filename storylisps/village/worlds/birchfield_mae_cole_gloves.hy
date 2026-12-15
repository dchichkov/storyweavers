"A rehearsal finds a use for an unexpected rattle from a tin."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      gloves (v.fact "mae-cole-gloves")
      mae (v.fact "mae-cole")
      erin (v.fact "erin-cole")
      lee (v.fact "lee-bell")
      home (v.fact "birchfield-23-kite-rise")
      road (v.fact "kite-rise"))

(assert (and (= (gloves.one "owner") mae.id)
             (gloves.allowed? "shift" mae.id)
             (gloves.allowed? "lend" mae.id)))
(assert (and (= (gloves.attribute "base") "wool")
             (= (gloves.attribute "hue") "tan")
             (= (gloves.attribute "trim") "gray")))
(assert (and (= (get mae.fields "pronouns") "she")
             (= (get erin.fields "pronouns") "she")
             (= (get lee.fields "pronouns") "they")))
(assert (and (= (get home.fields "access") "family")
             (= (home.one "street") road.id)))
(assert (and (= (road.attribute "access") "open")
             (= (erin.one "parent") mae.id)))

(setv entry-room road.id
      anchor-facts #("mae-cole-gloves" "mae-cole" "erin-cole" "lee-bell"
                     "birchfield-23-kite-rise" "kite-rise")
      tin "rattle-rehearsal-tin"
      tray "rattle-rehearsal-tray"
      crate "rattle-rehearsal-crate"
      strip "rattle-rehearsal-strip")

(defn glove-place [w]
  (at-item w gloves.id))

(defn tin-place [w]
  (at-item w tin))

(defn strip-place [w]
  (at-item w strip))

(defn sound-state [w]
  (cond
    (.get w.story "soft-test")
      "Erin's last test made a soft, dull tap with the gloves against the tin."
    (.get w.story "clear-test")
      "Erin's last test made a clear tap with the tin on the crate."
    (.get w.story "find-rhythm")
      "Erin tried two taps, a pause, and one more tap on the tin."
    (.get w.story "wrong-sound")
      "Lee tried a sharp tap on the tray; it didn't sound like the rattle."
    True
      "The tin rattled during the rehearsal. The group hasn't tried a new cue yet."))

(defn lee-memory [w]
  (cond
    (.get w.story "wrong-sound")
      "Lee first thought the sound came from a tap on the tray. They tried it and heard a sharper sound than the rattle of the tin."
    (.get w.story "fold-strip")
      "Lee has folded the paper strip. They haven't tried their idea about the sound yet."
    True
      "Lee hasn't tested an idea about the sound yet."))

(defn rehearsal-plan [w]
  (cond
    (.get w.story "soft-test")
      "The soft cue has been tried, with Mae's gloves resting against the tin."
    (.get w.story "press-gloves")
      "The gloves are against the tin. Erin hasn't tried the soft cue yet."
    (.get w.story "set-gloves")
      "Mae has placed her gloves on the tray; they aren't against the tin yet."
    (.get w.story "choose-soft")
      "Mae chose a soft cue. The choice itself didn't move her gloves."
    (.get w.story "clear-test")
      "The clear cue has been tried with the tin on the crate."
    (.get w.story "lift-tin")
      "The tin is on the crate. Erin hasn't tried the clear cue yet."
    (.get w.story "choose-clear")
      "Lee chose a clear cue. The choice itself didn't move the tin."
    (.get w.story "compare-cues")
      "The group has two ideas: soften the tin with Mae's gloves, or lift it onto the crate."
    True
      "The group hasn't chosen a new cue."))

(setv story-type
  (connected-story
    "Mae's Gloves and the Rattling Cue"
    road.id
    "Clatter! A small tin rolls across Kite Rise in the middle of Erin and Lee's rehearsal. Its lid rattles against its side. Erin stops with her mouth open; Lee reaches for the tin and misses. Mae catches her breath, her tan gloves in one hand. The three are outside on the paved street, trying a short spoken piece for an audience. The surprise may give them a better way to begin."
    "Find out what the interruption offers the rehearsal, then help the group make a cue an audience can hear."
    {"soft-end" #("soft-cue" "The gloves stay against the tin for the soft cue.")
     "clear-end" #("clear-cue" "The tin stays on the crate for the clear cue.")}

    #((Beat "listen-erin" "listen-erin" erin.id
        "Erin points at the tin, still turning slowly on the paving. ‘I was just about to say the first word!’ She wants the audience to hear a pause before she speaks, not a rush of words. Lee wants a sound that tells everyone when to listen. Mae smiles. ‘We could start by finding out what made that noise.’"
        "Erin wants a pause before her first word."
        :pattern "listen to ?thing about the start")

      (Beat "steady-tin" "steady-tin" mae.id
        "You catch the tin before it rolls any farther and set it on the shallow tray beside Mae. The lid gives one last thin rattle. Mae holds her gloves clear and watches your hands. ‘That was louder than I expected,’ she says. Lee crouches beside the tray, while Erin tries saying her first word after the sound has stopped."
        "The visitor stopped the tin and set it on the tray."
        :after #("listen-erin")
        :reveal #(#(tin tray))
        :pattern "steady the tin with ?thing")

      (Beat "open-tin" "open-tin" erin.id
        "Erin lifts the loose lid. A narrow paper strip lies inside the tin, marked with three short pencil lines. There is a wider space before the last line. ‘That was in there all the time,’ she says. The lid had been knocking against the side as the tin rolled. Lee leans close to the marks, careful not to cover them."
        "Erin opened the tin and uncovered a marked strip."
        :after #("steady-tin")
        :reveal #(#(strip tin))
        :pattern "open the tin with ?thing")

      (Beat "read-strip" "read-strip" strip
        "The first two pencil lines stand close together; the third waits across a wider gap. The paper has a soft fold at one end, and the marks are dark enough to read in the daylight. Lee points without touching. ‘Two close, then one later. I can remember that.’ Erin tries the spaces with her finger in the air."
        "The visitor saw the three marks and their spacing."
        :after #("open-tin")
        :pattern "read ?thing closely")

      (Beat "fold-strip" "fold-strip" lee.id
        "Lee reads the marks aloud as ‘two close, then one after a gap.’ They fold the strip and slip it into their pocket so it won't blow away. It is no longer in the open tin. ‘We can try that space between sounds,’ Erin says. She holds the lid still while Lee looks at the tray and makes a guess."
        "Lee read and folded the strip, then put it in their pocket."
        :after #("open-tin")
        :reveal #(#(strip lee.id))
        :pattern "save the strip with ?thing")

      (Beat "wrong-sound" "wrong-sound" lee.id
        "‘I think the tray made that noise,’ Lee says. They tap its edge with a fingertip. The sound is sharp and short, nothing like the rattle of the loose lid. Lee blinks, then taps once more. ‘No, I was wrong. It was the lid against the tin.’ Erin laughs, not at Lee, but at the tiny sound."
        "Lee tested the tray and found that it sounded different."
        :after #("fold-strip")
        :pattern "test the tray with ?thing")

      (Beat "find-rhythm" "find-rhythm" erin.id
        "Erin taps the tin twice, waits, and taps once more. The last sound hangs in the air before she says her first word. Lee holds up a hand during the gap, then lets it fall. ‘I can see when you're ready,’ they say. Mae tries listening with her eyes closed and opens them at the word."
        "Erin tried the spacing from the strip as a cue."
        :after #("wrong-sound")
        :pattern "try the rhythm with ?thing")

      (Beat "compare-cues" "compare-cues" mae.id
        "Mae considers the tin and the small crate beside the tray. ‘My gloves could make that tap softer,’ she says. ‘Or we could lift the tin onto the crate and let it sound clear.’ Erin wants the space after the taps to be heard. Lee wants a cue an audience can follow. Mae asks you to help them settle on one way."
        "Mae offered a soft cue or a clear cue."
        :after #("find-rhythm")
        :pattern "weigh the two sounds with ?thing")

      (Beat "glove-story" "glove-story" mae.id
        "‘I brought them from home because my hands get cold,’ Mae says. Her gloves are tan wool with gray trim, plain on both sides. She smiles at the thought of using them in a rehearsal. ‘They're for warmth, usually. I can decide where they go today, and I don't mind trying something new with them.’"
        "Mae described her own wool gloves."
        :after #("listen-erin")
        :pattern "ask ?thing about her gloves")

      (Beat "erin-words" "erin-words" erin.id
        "Erin says her first word very quietly, then makes a face. ‘I don't want to shout it just because I'm afraid no one is ready.’ She tries again, with a clear voice and room after it. ‘That's the bit I like.’ Mae gives her a quick smile, and Lee listens without filling the small silence with another word."
        "Erin wants to speak clearly without shouting."
        :after #("listen-erin")
        :pattern "hear ?thing try her first word")

      (Beat "lee-audience" "lee-audience" lee.id
        "Lee looks along the paving as if an audience were sitting there. ‘I'd like them to have time to turn toward Erin,’ they say. ‘Not a great long wait. Just enough to notice that the sound has stopped.’ They raise a finger and lower it again. Erin watches the gesture and nods, trying the wait for herself."
        "Lee described the time they want to give listeners."
        :after #("find-rhythm")
        :pattern "ask ?thing about the listeners")

      (Beat "mae-memory" "mae-memory" mae.id
        "Mae remembers the test on the tray. ‘Lee had a good guess, but that little tap was much sharper than the rattle we heard when the tin rolled.’ She taps her own knee once. ‘I was ready to agree before we listened.’ Lee grins at her. Neither of them has to make that first guess fit the sound."
        "Mae recalled how the tray test changed her mind."
        :after #("wrong-sound")
        :pattern "ask ?thing about the first guess")

      (Beat "choose-soft" "choose-soft" mae.id
        "‘Let's try the soft one,’ Mae says when you point toward her gloves. Erin likes the idea of a sound that makes people lean in. Lee agrees to listen for the gap rather than count only the taps. Mae keeps the gloves in her hand for now; choosing the sound has not placed them against the tin."
        "Mae chose the soft cue without moving her gloves."
        :after #("compare-cues")
        :group "cue-choice"
        :pattern "choose the soft cue with ?thing")

      (Beat "set-gloves" "set-gloves" mae.id
        "Mae lays her gloves on the tray beside the tin. ‘You can shift them against it for this,’ she tells you. The gray trim rests against the shallow edge, and the tan wool catches the light. Erin holds her hands back from the tin, waiting. Lee watches the little space between the gloves and the metal."
        "Mae placed her gloves on the tray and invited the visitor to shift them."
        :after #("choose-soft")
        :reveal #(#(gloves.id tray))
        :pattern "set the gloves out with ?thing")

      (Beat "press-gloves" "press-gloves" gloves.id
        "You lift Mae's gloves from the tray and settle them against the side of the tin. The wool rests over the rim without covering the open top. A touch on the metal now makes a dull little sound. ‘Oh,’ says Erin, leaning closer. Mae watches the gloves stay where you placed them and gives you a pleased nod."
        "The visitor moved Mae's gloves from the tray against the tin."
        :after #("set-gloves")
        :reveal #(#(gloves.id tin))
        :pattern "press ?thing against the tin")

      (Beat "soft-test" "soft-test" erin.id
        "Erin taps twice, waits, and taps once more. With Mae's gloves against the tin, the sounds are soft and dull. Lee leans in, then lifts their head when Erin begins to speak. ‘I nearly missed the first tap,’ they say, ‘but the quiet made me listen for the next one.’ Erin repeats her first word, clear and unhurried."
        "Erin tried the soft cue and Lee listened for the gap."
        :after #("press-gloves")
        :pattern "hear the soft cue with ?thing")

      (Beat "soft-end" "soft-end" mae.id
        "Mae leaves her gloves against the tin for the next try. ‘I like the little sound,’ she says. ‘It doesn't tell everyone to be loud with us.’ Erin takes a breath, and Lee holds up a finger for the pause. This time the first word follows the soft taps without a clatter rolling away beneath it."
        "The gloves remain against the tin for the soft cue."
        :after #("soft-test")
        :pattern "begin the soft rehearsal with ?thing")

      (Beat "choose-clear" "choose-clear" lee.id
        "Lee points to the crate. ‘Let's make the taps clear, then let the quiet do its work.’ Erin likes having a sound she can hear before she starts. Mae agrees to keep her gloves with her. The tin remains on the tray while Lee makes room beside the crate; the choice has not lifted it."
        "Lee chose the clear cue without moving the tin."
        :after #("compare-cues")
        :group "cue-choice"
        :pattern "choose the clear cue with ?thing")

      (Beat "lift-tin" "lift-tin" lee.id
        "You lift the tin from the tray and set it on the flat top of the crate. Lee steadies the crate with both hands until you have finished. The lid clicks once against the tin, then rests. ‘There,’ they say. ‘Now Erin can reach it, and we can hear the sound from over here.’ Mae keeps hold of her gloves."
        "The visitor moved the tin from the tray onto the crate."
        :after #("choose-clear")
        :reveal #(#(tin crate))
        :pattern "lift the tin with ?thing")

      (Beat "clear-test" "clear-test" erin.id
        "Erin taps the tin on the crate twice, waits, and taps once more. The clear sounds carry across the paving. Lee takes a step back and turns toward her on the last tap. ‘I heard the space as well as the sound,’ they say. Erin speaks her first word, then smiles because she hasn't had to hurry."
        "Erin tried the clear cue with the tin on the crate."
        :after #("lift-tin")
        :pattern "hear the clear cue with ?thing")

      (Beat "clear-end" "clear-end" lee.id
        "Lee leaves the tin on the crate and steps back to listen again. Mae holds her gloves while Erin raises a hand over the tin. Two clear taps, a gap, one more: Lee turns at the last sound. Erin begins, and the words have a place to land. The loose lid stays still for this try."
        "The tin remains on the crate for the clear cue."
        :after #("clear-test")
        :pattern "begin the clear rehearsal with ?thing"))

    :rooms [road.id home.id]
    :closed [home.id]
    :cast {mae.id road.id erin.id road.id lee.id road.id}
    :props {gloves.id mae.id
            tin road.id
            tray road.id
            crate road.id
            strip None}
    :local {tin (Entity "feature" "the small tin" #("tin")
                  "A small tin with a loose lid. Its metal side makes a sound when tapped.")
            tray (Entity "feature" "the shallow tray" #("tray")
                   "A shallow tray on the paving, with room for the tin and a pair of gloves.")
            crate (Entity "feature" "the low crate" #("crate")
                    "A low crate with a flat top, beside the tray.")
            strip (Entity "feature" "the paper strip" #("strip")
                    "Three short pencil lines mark the strip. The last stands apart from the first two.")}
    :fixtures [gloves.id tin tray crate strip]
    :open-holders {tin "in" tray "on" crate "on"}
    :aliases {mae.id #("mae") erin.id #("erin") lee.id #("lee")
              gloves.id #("gloves")}
    :answers {"where are maes gloves" glove-place
              "where is the tin" tin-place
              "where is the strip" strip-place
              "what happened to the sound" sound-state
              "what did lee try" lee-memory
              "what is the plan" rehearsal-plan}
    :village v))

(setv common-a
  #("listen to erin about the start"
    "where is the tin"
    "steady the tin with mae"
    "where is the tin"
    "where is the strip"
    "open the tin with erin"
    "where is the strip"))

(setv common-b
  #("where is the strip"
    "save the strip with lee"
    "where is the strip"
    "test the tray with lee"
    "try the rhythm with erin"
    "weigh the two sounds with mae"))

(setv common (+ common-a common-b))

(setv soft-route
  #("choose the soft cue with mae"
    "where are maes gloves"
    "set the gloves out with mae"
    "where are maes gloves"
    "where are maes gloves"
    "press gloves against the tin"
    "where are maes gloves"
    "hear the soft cue with erin"
    "begin the soft rehearsal with mae"))

(setv clear-route
  #("choose the clear cue with lee"
    "where is the tin"
    "lift the tin with lee"
    "where is the tin"
    "hear the clear cue with erin"
    "begin the clear rehearsal with lee"))

(setv walkthroughs
  {"soft-end" (+ common soft-route)
   "clear-end" (+ common clear-route)})

(setv optional-walkthroughs
  {"soft-end"
    (+ common-a
       #("read strip closely")
       common-b
       #("ask mae about her gloves"
         "hear erin try her first word"
         "ask lee about the listeners"
         "ask mae about the first guess")
       soft-route)
   "clear-end"
    (+ common-a
       #("read strip closely")
       common-b
       #("ask mae about her gloves"
         "hear erin try her first word"
         "ask lee about the listeners"
         "ask mae about the first guess")
       clear-route)})
