"A final round on Milk Row changes its count."
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      ring (v.fact "lia-kent-key-ring")
      lia (v.fact "lia-kent")
      mel (v.fact "mel-kent")
      enzo (v.fact "enzo-lane")
      home (v.fact "eastgate-25-milk-row")
      street (v.fact "milk-row"))

(assert (and (= (ring.one "owner") lia.id)
             (= (ring.attribute "base") "steel")
             (ring.allowed? "shift" lia.id)))
(assert (and (= (get lia.fields "pronouns") "she")
             (= (get mel.fields "pronouns") "they")
             (= (get enzo.fields "pronouns") "he")))
(assert (and (= (get home.fields "access") "family")
             (= (home.one "street") street.id)))
(assert (and (= (street.attribute "access") "open")
             (in home.id (street.targets "buildings"))))
(assert (and (in lia.id (mel.targets "parent"))
             (in lia.id (enzo.targets "neighbor"))))

(setv entry-room street.id
      anchor-facts #("lia-kent-key-ring" "lia-kent" "mel-kent" "enzo-lane"
                     "eastgate-25-milk-row" "milk-row")
      mat "milk-round-mat"
      circle "milk-round-circle"
      edge "milk-round-edge"
      board "milk-round-board"
      tray "milk-round-tray"
      spare "milk-round-spare"
      red "milk-round-red"
      blue "milk-round-blue"
      tab "milk-round-tab"
      ribbon "milk-round-ribbon")

(defn ring-place [w] (at-item w ring.id))
(defn red-place [w] (at-item w red))
(defn blue-place [w] (at-item w blue))
(defn tab-place [w] (at-item w tab))
(defn ribbon-place [w] (at-item w ribbon))

(defn count-state [w]
  (cond
    (in "land-blue" w.story) "In the final round, Mel and Enzo each had one landing in the circle."
    (in "stay-blue" w.story) "In the final round, Enzo has one counter in the circle and Mel has none."
    (in "land-red" w.story) "Mel has one landing in the final round. Enzo has not played yet."
    (in "stay-red" w.story) "Mel's counter did not stay in the circle. Enzo has not played yet."
    (in "erase-extra" w.story) "The earlier round has one landing for each player. The final round has not been played."
    True "The board gives Mel two and Enzo one for the earlier round. The extra mark is in doubt."))

(defn rule-state [w]
  (cond
    (in "choose-land" w.story) "The final round counts a counter that lands in the circle, even if it rolls out."
    (in "choose-stay" w.story) "The final round counts a counter only if it stays in the circle."
    (in "terms" w.story) "The players have two rules to choose between: landing in the circle or staying in it."
    (in "first-idea" w.story) "You suggested counting landings. Enzo wants the counter to stay in the circle."
    True "The players have not agreed on a rule for the final round."))

(defn sound-state [w]
  (cond
    (in "test-sound" w.story) "Lia showed that her ring can make a click against the tray. Mel accepted that the extra sound did not prove a second landing."
    (in "show-ring" w.story) "Lia has put her ring on the tray. She thinks its click may have been counted."
    (in "challenge" w.story) "Mel remembers an extra click, but the players have not found its source."
    True "There was an extra click during the earlier round. Its source has not been checked."))

(setv story-type
 (connected-story
  "Lia's Click and the Final Round"
  street.id
  "‘Two to one!’ Mel calls. A small red tab is on the score board, and Enzo stares at it. ‘I heard that click too,’ he says, ‘but I don't think it was Mel's counter.’ Lia holds her key ring close. On the paving, two counters wait beside a chalk circle. The last round is still to come."
  "Find out what made the extra sound, then help the players agree on and play a final round."
  {"land-end" #("shared-landing" "The ribbon rests on the board for both players. Lia's key ring is in her hand.")
   "stay-end" #("staying-counter" "Enzo has the ribbon. His blue counter remains in the circle, and Lia has her key ring.")}
  #(
   (Beat "challenge" "challenge-count" mel.id
    "You point at the extra red tab. Mel puts a hand over it, then takes their hand away. ‘My counter landed once, but I heard another click. I thought it had bounced in again.’ Enzo shakes his head. He saw only one landing for each player. Lia looks down at her closed hand. ‘I made a sound just then too,’ she says."
    "Mel's extra point depends on a sound, not a second seen landing."
    :pattern "challenge the score with ?thing")

   (Beat "show-ring" "show-ring-source" lia.id
    "Lia opens her hand. Her small, matte green steel key ring lies against her palm. ‘I had this when I came out. I may have touched the tray while I was watching.’ She sets her own ring on the little metal tray; it makes a sharp click. Mel's eyebrows rise. Lia keeps the tray close and does not offer to lend the ring."
    "Lia moved her key ring from her hand onto the tray."
    :after #("challenge") :reveal #(#(ring.id tray))
    :pattern "ask ?thing to show the sound")

   (Beat "test-sound" "test-ring-sound" lia.id
    "You ask for the sound again. Lia lifts her ring, touches it to the tray, and takes it back into her hand. Click. Mel taps a counter against the mat: a softer knock. ‘I can't tell the first sounds apart just by remembering them,’ they admit. Enzo smiles. ‘Then let's count what we saw, not every noise we heard.’"
    "Lia tested the click and took her ring back into her hand."
    :after #("show-ring") :reveal #(#(ring.id lia.id))
    :pattern "test the click with ?thing")

   (Beat "erase-extra" "clear-extra-tab" mel.id
    "Mel lifts their hand from the board. You slide the extra red tab off the score and onto the spare patch. Under it is the single mark for Mel's landing; Enzo has one mark too. Mel watches the tab come to rest. ‘A tie, then. I wanted to be ahead, but I don't want a point for Lia's keys.’"
    "The visitor moved the extra tab from the board to the spare patch."
    :after #("test-sound") :reveal #(#(tab spare))
    :pattern "clear the extra mark with ?thing")

   (Beat "first-idea" "suggest-landings" enzo.id
    "You suggest that the final round should count every counter that lands inside the chalk circle. Enzo bends to study its edge. ‘Even one that rolls straight out?’ he asks. ‘I want it to stay there.’ Mel likes the landing idea: a good throw should count, they say, even if the paving sends the counter away. Nobody moves a counter yet."
    "The visitor suggested counting landings; Enzo proposed counting counters that stay."
    :after #("erase-extra") :pattern "suggest counting landings to ?thing")

   (Beat "show-roll" "roll-test-counter" mel.id
    "Mel asks you to try the red counter. You slide it from the mat into the chalk circle. It touches the paving inside, tips on its edge, and rolls out onto the bare patch. Mel points to the place it landed. Enzo points to where it stopped. ‘That's exactly the difference,’ Lia says. The red counter remains outside the circle."
    "The visitor's test sent the red counter through the circle to the bare patch."
    :after #("first-idea") :reveal #(#(red edge))
    :pattern "roll a test counter with ?thing")

   (Beat "consider" "weigh-the-test" enzo.id
    "Enzo crouches beside the chalk without touching the counter. ‘I was only looking at where it stopped,’ he says. ‘It did land inside first.’ Mel nods but does not claim a point for the test. Lia asks whether both players can see either result clearly. ‘Yes,’ says Mel. ‘We just need to pick which result matters before we start.’"
    "Enzo recognized the landing as distinct from the final position."
    :after #("show-roll") :pattern "weigh the test with ?thing")

   (Beat "reset" "reset-red-counter" mel.id
    "At Mel's invitation, you bring the red counter back from the bare patch and set it on the mat beside the blue one. The chalk circle is clear for the final round. Mel brushes a grain of grit from the mat. ‘That was a test, not my turn,’ they say. Enzo agrees, and holds his hands behind his back."
    "The visitor returned the red counter to the mat for the final round."
    :after #("consider") :reveal #(#(red mat))
    :pattern "reset the red counter with ?thing")

   (Beat "terms" "settle-the-terms" lia.id
    "Lia holds up two fingers. ‘One: count a landing inside, even if it rolls away. Two: count only what stays inside after both turns.’ Mel says they can play either way if the rule is settled first. Enzo agrees. Each player gets one slide. You can choose the rule, and the two counters will start from the same mat."
    "Both players accepted either proposed rule for one slide each."
    :after #("reset") :pattern "settle the terms with ?thing")

   (Beat "choose-land" "choose-landing-rule" mel.id
    "You choose to count a landing inside the circle. Mel gives a quick grin; Enzo looks at the circle once more and nods. ‘All right. The landing is what matters, not where it ends up.’ Lia says she will watch the chalk edge. The red and blue counters are still side by side on the mat; nobody has played a turn."
    "The final round will count landings inside the circle."
    :after #("terms") :group "final-rule"
    :pattern "choose the landing rule with ?thing")

   (Beat "land-red" "slide-red-landing" mel.id
    "Mel gives you the first slide. You send the red counter across the paving. It lands just inside the circle, tips, and rolls out onto the bare patch, much as it did in the test. ‘Inside first,’ Lia says. Enzo saw it too. Under the chosen rule, Mel has one landing. The red counter stays where it stopped."
    "The red counter landed inside and rolled to the bare patch."
    :after #("choose-land") :reveal #(#(red edge))
    :pattern "slide red for landing with ?thing")

   (Beat "land-blue" "slide-blue-landing" enzo.id
    "Enzo takes the blue counter and slides it from the mat. It lands inside the circle and stays there, a little off center. He looks first at Lia, then at Mel. Both saw the landing. ‘One each,’ Mel says, and reaches toward the little ribbon before stopping. Lia asks the visitor to decide how to leave it for a shared result."
    "The blue counter landed and stayed inside; both players have one landing."
    :after #("land-red") :reveal #(#(blue circle))
    :pattern "watch blue land with ?thing")

   (Beat "land-end" "award-shared-ribbon" lia.id
    "You lift the ribbon from the tray and lay it across the score board for both players. Mel smooths one end; Enzo turns the other toward them. ‘I still like seeing a counter stay put,’ he says, ‘but that was a good landing.’ Lia curls her fingers around her ring. The red counter is outside the circle, and the blue one is inside."
    "The visitor placed the ribbon on the board for the tied players."
    :after #("land-blue") :reveal #(#(ribbon board))
    :pattern "share the ribbon with ?thing")

   (Beat "choose-stay" "choose-staying-rule" enzo.id
    "You choose to count only counters that stay inside the circle after both turns. Enzo lets out a pleased breath. Mel presses their lips together, then nods. ‘All right. I can aim for a soft slide.’ Lia says she will wait until both counters have stopped before counting. Neither counter has moved from the mat, and neither player has a point yet."
    "The final round will count counters that stay inside the circle."
    :after #("terms") :group "final-rule"
    :pattern "choose the staying rule with ?thing")

   (Beat "stay-red" "slide-red-staying" mel.id
    "Mel gives you the first slide. You send the red counter across the paving. It lands just inside the circle, tips, and rolls out onto the bare patch. Mel follows it with their eyes. ‘It landed in,’ they say, then give a little shrug. Under the chosen rule it must stay there to count, and it has stopped outside."
    "The red counter rolled out and does not count under the staying rule."
    :after #("choose-stay") :reveal #(#(red edge))
    :pattern "slide red for staying with ?thing")

   (Beat "stay-blue" "slide-blue-staying" enzo.id
    "Enzo slides the blue counter from the mat. It lands inside the circle, rocks once, and stays there. Mel waits through the last little movement before pointing. ‘That one stayed.’ Lia looks from the blue counter to the red one on the bare patch. Enzo has one counter inside and Mel has none. He holds out a hand for the ribbon."
    "The blue counter stayed inside; Enzo has the only counter that counts."
    :after #("stay-red") :reveal #(#(blue circle))
    :pattern "watch blue settle with ?thing")

   (Beat "stay-end" "award-enzo-ribbon" enzo.id
    "You lift the ribbon from the tray and give it to Enzo. He loops it over one finger, smiling at Mel. ‘Next time you choose the paving,’ he says. Mel laughs and points at the sloping patch that sent the red counter away. Lia keeps her key ring in her hand. The blue counter remains inside the chalk circle."
    "The visitor gave the ribbon to Enzo for the staying result."
    :after #("stay-blue") :reveal #(#(ribbon enzo.id))
    :pattern "give the ribbon to ?thing")

   (Beat "ask-ring" "ask-about-ring" lia.id
    "Lia says the ring is hers, and she brought it out when she left home. She turns her hand so you can see the small oval. ‘I use it to unlock things. Today I nearly made it part of a game without knowing.’ She laughs softly. ‘A steel ring can sound quite loud against a metal tray, even when nobody means to play it.’"
    "Lia described her own key ring and its unexpected sound."
    :pattern "ask ?thing about her ring")

   (Beat "ask-memory" "ask-about-memory" mel.id
    "Mel thinks back to the earlier round. ‘I saw my counter land once. I heard another click and thought it was a second bounce inside.’ They draw a short arc in the air. ‘I didn't actually see that second bounce.’ They sound disappointed, but their hand opens again. They would rather win a point they can explain to Enzo."
    "Mel distinguished the landing they saw from the extra sound they heard."
    :after #("challenge") :pattern "ask ?thing about the earlier click")

   (Beat "ask-sound" "ask-about-sound" lia.id
    "Lia remembers the two sounds they just tried. The ring against the tray gave a sharp click; the counter against the mat gave a softer knock. ‘That doesn't tell us every sound we heard before,’ she says. ‘It does tell us my ring could have made one of them.’ Mel says they will watch the chalk as well as listen."
    "Lia explained what the sound test did and did not show."
    :after #("test-sound") :pattern "ask ?thing about the sound test")

   (Beat "ask-paving" "ask-about-paving" enzo.id
    "Enzo points to the paving beside the circle. ‘The red counter went over that little change in the surface during the test. I thought it missed the circle entirely, but it touched inside before it rolled out.’ He holds his finger above the chalk. ‘A landing and a resting place can be two different places. We saw that one do both.’"
    "Enzo described the earlier test without claiming where the counter is now."
    :after #("show-roll") :pattern "ask ?thing about the paving")

   (Beat "ask-prize" "ask-about-ribbon" mel.id
    "Mel says the ribbon was set out for the final round, not for the earlier sound. ‘If we both count the same, I'd like us both to have it. If only one of us counts, that person gets it.’ Enzo says he can accept that. The ribbon is only a small strip, but Mel has folded its ends into neat points."
    "Mel explained how the players can use the ribbon for the final result."
    :after #("terms") :pattern "ask ?thing about the ribbon")
   )
  :rooms [street.id home.id]
  :closed [home.id]
  :cast {lia.id street.id mel.id street.id enzo.id street.id}
  :props {ring.id lia.id
          mat street.id circle street.id edge street.id board street.id
          tray street.id spare street.id red mat blue mat tab board ribbon tray}
  :local {
    mat (Entity "feature" "the starting mat" #("mat" "starting mat")
                "A small mat marks the place from which the counters are slid.")
    circle (Entity "feature" "the chalk circle" #("circle" "chalk circle")
                   "A chalk circle on the paving is wide enough for both counters.")
    edge (Entity "feature" "the bare patch" #("bare patch" "patch")
                 "A bare patch of paving lies just outside the circle.")
    board (Entity "feature" "the score board" #("board" "score board")
                  "A small board has room for marks and a ribbon.")
    tray (Entity "feature" "the metal tray" #("tray" "metal tray")
                 "A little metal tray gives a clear click when steel touches it.")
    spare (Entity "feature" "the spare patch" #("spare patch")
                  "A clear patch beside the board can hold an unwanted tab.")
    red (Entity "feature" "the red counter" #("red counter" "red")
                "A small red counter has a rounded edge.")
    blue (Entity "feature" "the blue counter" #("blue counter" "blue")
                 "A small blue counter has a rounded edge.")
    tab (Entity "feature" "the red tab" #("red tab" "tab")
                "A small red tab can cover an extra mark on the board.")
    ribbon (Entity "feature" "the ribbon" #("ribbon")
                   "A short ribbon has neatly folded ends.")}
  :fixtures [ring.id mat circle edge board tray spare red blue tab ribbon]
  :open-holders {mat "on" circle "on" edge "on" board "on" tray "on" spare "on"}
  :aliases {lia.id #("lia") mel.id #("mel") enzo.id #("enzo") ring.id #("key ring")}
  :answers {"where is lias key ring" ring-place
            "where is the red counter" red-place
            "where is the blue counter" blue-place
            "where is the red tab" tab-place
            "where is the ribbon" ribbon-place
            "what is the score" count-state
            "what is the final rule" rule-state
            "what made the extra click" sound-state}
  :village v))

(setv common
 #("challenge the score with mel"
   "where is lias key ring"
   "ask lia to show the sound"
   "where is lias key ring"
   "test the click with lia"
   "where is lias key ring"
   "where is the red tab"
   "clear the extra mark with mel"
   "where is the red tab"
   "suggest counting landings to enzo"
   "where is the red counter"
   "roll a test counter with mel"
   "where is the red counter"
   "weigh the test with enzo"
   "where is the red counter"
   "reset the red counter with mel"
   "where is the red counter"
   "settle the terms with lia"))

(setv walkthroughs
 {"land-end"
  (+ common
     #("choose the landing rule with mel"
       "where is the red counter"
       "slide red for landing with mel"
       "where is the red counter"
       "where is the blue counter"
       "watch blue land with enzo"
       "where is the blue counter"
       "where is the ribbon"
       "share the ribbon with lia"
       "where is the ribbon"))
  "stay-end"
  (+ common
     #("choose the staying rule with enzo"
       "where is the red counter"
       "slide red for staying with mel"
       "where is the red counter"
       "where is the blue counter"
       "watch blue settle with enzo"
       "where is the blue counter"
       "where is the ribbon"
       "give the ribbon to enzo"
       "where is the ribbon"))})

(setv optional-walkthroughs
 {"land-end"
  (+ common
     #("ask lia about her ring"
       "ask mel about the earlier click"
       "ask lia about the sound test"
       "ask enzo about the paving"
       "ask mel about the ribbon"
       "what is the final rule"
       "choose the landing rule with mel"
       "what is the final rule"
       "where is the red counter"
       "slide red for landing with mel"
       "where is the red counter"
       "where is the blue counter"
       "watch blue land with enzo"
       "where is the blue counter"
       "what is the score"
       "where is the ribbon"
       "share the ribbon with lia"
       "where is the ribbon"))
  "stay-end"
  (+ common
     #("ask lia about her ring"
       "ask mel about the earlier click"
       "ask lia about the sound test"
       "ask enzo about the paving"
       "ask mel about the ribbon"
       "what is the final rule"
       "choose the staying rule with enzo"
       "what is the final rule"
       "where is the red counter"
       "slide red for staying with mel"
       "where is the red counter"
       "where is the blue counter"
       "watch blue settle with enzo"
       "where is the blue counter"
       "what is the score"
       "where is the ribbon"
       "give the ribbon to enzo"
       "where is the ribbon"))})
