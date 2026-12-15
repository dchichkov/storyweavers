"An unexpected clack changes Luka's rehearsal on Basin Edge."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      gloves (v.fact "luka-pond-gloves")
      luka (v.fact "luka-pond")
      aled (v.fact "aled-pond")
      kim (v.fact "kim-ross")
      home (v.fact "northmere-27-basin-edge")
      street (v.fact "basin-edge")
      patch "pond-clack-patch"
      box "pond-clack-box"
      lid "pond-clack-lid")

(assert (= (gloves.attribute "base") "wool"))
(assert (= (gloves.one "owner") luka.id))
(assert (gloves.allowed? "shift" luka.id))
(assert (and (= (get home.fields "access") "family")
             (= (street.attribute "access") "open")))
(assert (= (get kim.fields "pronouns") "they"))

(setv entry-room street.id
      anchor-facts #("luka-pond-gloves" "luka-pond" "aled-pond" "kim-ross"
                     "northmere-27-basin-edge" "basin-edge"))

(defn gloves-place [w]
  (at-item w gloves.id))

(defn lid-place [w]
  (at-item w lid))

(defn sound-plan [w]
  (cond
    (in "soft-lid" w.story)
      "The lid rests on Luka's gloves. A tap makes a softer sound."
    (in "soft-wool" w.story)
      "Luka has spread his gloves on the box, but the lid is still on the paving."
    (in "soft-choice" w.story)
      "Luka chose the softer sound. The gloves and lid have not been moved for it yet."
    (in "clear-lid" w.story)
      "The lid rests directly on the box. A tap makes a clear clack."
    (in "clear-choice" w.story)
      "Luka chose the clear clack. The lid has not been moved for it yet."
    (in "compare" w.story)
      "Luka has heard the two ideas and has not chosen one."
    True
      "Luka has not chosen what to do with the clack."))

(defn line-state [w]
  (cond
    (in "soft-run" w.story)
      "Luka spoke his line over the soft tap. Aled heard the words; Kim missed the cue at first."
    (in "clear-run" w.story)
      "Luka waited for the clear clack to end, then spoke his line. Aled heard all the words."
    (in "clear-break" w.story)
      "Luka has marked a pause after the clack, but has not tried the full line again."
    (in "mistake" w.story)
      "Earlier, the clack covered the word water. Luka has not yet tried his new arrangement."
    (in "line" w.story)
      "Luka's line is a light on the water. He wants the last word to be heard."
    True
      "Luka was beginning a line when the lid made a clack. He has not told you the line yet."))

(defn hands-state [w]
  (cond
    (in "soft-run" w.story)
      "Luka's hands became cold while his gloves were under the lid. Aled offered his warm hands."
    (in "soft-lid" w.story)
      "Luka's gloves are under the lid, so he cannot wear them while they make the sound softer."
    (in "soft-wool" w.story)
      "Luka has put his gloves on the box. His hands are bare."
    (in "show-gloves" w.story)
      "Luka has brought out his gloves; they are not on his hands."
    True
      "Luka has his gloves with him, but he has not brought them out."))

(setv story-type
  (connected-story
    "Luka and the Runaway Clack"
    street.id
    "Clack! A round lid jumps off a small wooden box and spins across the paving. Luka stops in the middle of a line; Kim reaches too late, and Aled lifts a foot out of its way. The three are trying a little spoken piece outside on Basin Edge. The lid is still rolling toward you."
    "Catch the lid, discover what its sound does to Luka's words, and help him make a version he wants to try."
    {"soft-end" #("soft-clack" "The lid remains on Luka's gloves, with their green edges showing. The next tap will have that soft sound.")
     "clear-end" #("clear-clack" "The lid remains on the bare box. Luka has made a place for its clear clack before his line.")}
    #(
      (Beat "catch" "catch-lid" kim.id
        "You stop the rolling lid with your boot before it reaches the curb. Kim crouches beside you, and together you lay it flat on a clear patch of paving. It gives one last small tick. ‘Well caught,’ they say. Luka lets out a breath. Aled holds the wooden box steady; it is empty, with a flat bottom turned up."
        "You stopped the lid and placed it on the paving."
        :reveal #(#(lid patch))
        :pattern "catch the lid with ?thing")

      (Beat "line" "hear-line" luka.id
        "Luka rubs his bare hands together and tries the words again without the lid. ‘A light on the water.’ His voice starts small, then rises on the last word. ‘That bit has to reach Aled,’ he says. Aled stands a few steps away, where a listener might stand. He nods, but asks Luka not to shout for his sake."
        "Luka shared the line he wants Aled to hear."
        :after #("catch")
        :pattern "hear the line from ?thing")

      (Beat "mistake" "test-origin" kim.id
        "Kim squints at the lid. ‘I think it only fell because the wind caught it.’ They tap its edge to show you. The lid jumps, makes a clack against the paving and slides away from the patch. At the same instant Luka says ‘water,’ and Aled misses it. Kim blinks. ‘Oh. My tap did that, not the wind.’"
        "Kim's tap sent the lid away and covered Luka's last word."
        :after #("line")
        :reveal #(#(lid street.id))
        :pattern "test the sound with ?thing")

      (Beat "recover" "recover-lid" kim.id
        "You catch the lid again and bring it back to the patch. This time Kim keeps their hands behind their back until you have laid it down. ‘I was trying to show the wind,’ they say, ‘and I made a sound right over him.’ Luka is not cross. He tries saying ‘water’ quietly, and Aled hears it this time."
        "You returned the lid to the patch after Kim's mistake."
        :after #("mistake")
        :reveal #(#(lid patch))
        :pattern "recover the lid with ?thing")

      (Beat "listen" "listen-tap" aled.id
        "Aled asks for a small tap before Luka speaks. Kim taps the lid on the paving; Aled waits through the bright little clack and then listens. Luka says the whole line. ‘There,’ Aled says, ‘I can hear it when I know when to listen.’ Kim likes the sound itself and wonders whether it can have a place in the piece."
        "Aled heard the line after a separate tap."
        :after #("recover")
        :pattern "listen after the tap with ?thing")

      (Beat "show-gloves" "show-wool" luka.id
        "Luka pulls his small green gloves from his coat pocket and lays the pair beside the lid on the patch. ‘They're wool,’ he says. ‘I brought them because my hands get cold.’ He presses one palm against the soft fabric. Aled suggests it might soften a knock, but waits for Luka to decide whether to use his own gloves."
        "Luka placed his gloves beside the lid."
        :after #("listen")
        :reveal #(#(gloves.id patch))
        :pattern "show the wool with ?thing")

      (Beat "compare" "compare-sounds" luka.id
        "Luka looks from his gloves to the box turned upside down. ‘We could put the wool under the lid and make a softer tap,’ he says. ‘Or put the lid straight on the box and let it clack, then leave room for my words.’ Kim likes the clack; Aled likes hearing the line. Luka asks you which version they should try."
        "Luka offered a soft tap or a clear clack with a pause."
        :after #("show-gloves")
        :pattern "compare the sounds with ?thing")

      (Beat "soft-choice" "choose-soft" luka.id
        "You suggest the soft tap. Luka smiles at the gloves, then at Kim. ‘Let's see if it can sound like a little step instead of a lid falling.’ Kim agrees to listen for it rather than striking hard. Aled stays where he can hear Luka's voice. For now the gloves and lid are still side by side on the paving."
        "Luka chose the soft tap without moving the props."
        :after #("compare")
        :group "sound-choice"
        :pattern "choose the soft sound with ?thing")

      (Beat "soft-wool" "spread-wool" luka.id
        "Luka picks up his gloves and spreads the pair across the flat bottom of the box. Their green wool makes a small soft patch, with the cuffs hanging over the edge. He pats them into place himself. ‘My hands will be free for the words,’ he says, holding them up as though that were a joke. The lid remains on the paving."
        "Luka spread his gloves on the box."
        :after #("soft-choice")
        :reveal #(#(gloves.id box))
        :pattern "spread the wool with ?thing")

      (Beat "soft-lid" "settle-soft-lid" kim.id
        "At Luka's nod, you lift the lid from the patch and settle it on the wool. Green edges show all around the metal. Kim taps the lid with a fingertip: the sharp clack becomes a low, short knock. ‘That's much smaller,’ they say, bending close to hear it. Luka asks them to try it without bending next time."
        "You placed the lid on Luka's gloves."
        :after #("soft-wool")
        :reveal #(#(lid gloves.id))
        :pattern "settle the lid with ?thing")

      (Beat "soft-run" "try-soft-line" aled.id
        "Kim taps the lid. Aled hears a little knock and Luka's line follows, clear to the last word. Kim misses their own cue at first because the sound is so soft; on a second try they watch Luka's hand. Then Luka blows on his fingers. ‘I forgot the gloves would be busy,’ he says. Aled offers his warm hands for Luka to hold."
        "The soft rehearsal worked, but Luka's bare hands got cold."
        :after #("soft-lid")
        :pattern "try the soft line with ?thing")

      (Beat "soft-end" "finish-soft" luka.id
        "Luka takes Aled's hands for a moment, then lets go and gives Kim a small signal. The knock comes softly; he says, ‘A light on the water.’ Aled hears every word. ‘I want that version,’ Luka says. His gloves stay beneath the lid for another turn, and he keeps his hands in his pockets between lines."
        "Luka kept the soft version and left his gloves beneath the lid."
        :after #("soft-run")
        :pattern "finish the soft version with ?thing")

      (Beat "clear-choice" "choose-clear" luka.id
        "You suggest keeping the clear clack and giving it a space of its own. Luka considers, then grins at Kim. ‘All right. It can interrupt, but it has to stop before I speak.’ Aled says he will listen for the end of the sound. Nobody moves the lid or the gloves yet; both are still on the patch."
        "Luka chose the clear clack without moving the props."
        :after #("compare")
        :group "sound-choice"
        :pattern "choose the clear sound with ?thing")

      (Beat "clear-lid" "settle-clear-lid" kim.id
        "You lift the lid from the patch and lay it directly on the wooden box. Luka leaves his gloves where they are. Kim taps the lid once, and the clack carries across the little space between them and Aled. Luka starts to speak too soon and laughs at himself. ‘It's still going when I open my mouth!’"
        "You placed the lid directly on the box."
        :after #("clear-choice")
        :reveal #(#(lid box))
        :pattern "set the clear lid with ?thing")

      (Beat "clear-break" "mark-word-break" luka.id
        "Luka raises one finger for the clack and lowers it when the sound is gone. ‘Then the light,’ he says. You try the signal with him: finger up, wait, finger down. Kim watches instead of guessing, and Aled listens from his place. The little wait feels longer than Luka expected, but he asks for one full try."
        "Luka made a visible pause between the clack and his line."
        :after #("clear-lid")
        :pattern "mark the word break with ?thing")

      (Beat "clear-run" "try-clear-line" aled.id
        "Kim taps. The clack rings out, Luka's finger stays up, and Aled waits. When Luka lowers it, he says, ‘A light on the water.’ Aled repeats the last word with a smile. Kim taps again too quickly and stops before Luka begins. ‘I have to wait as well,’ they say. Luka gives them the signal once more."
        "The clear clack ended before Luka spoke, and Aled heard the line."
        :after #("clear-break")
        :pattern "try the clear line with ?thing")

      (Beat "clear-end" "finish-clear" luka.id
        "Luka gives the signal again. Kim's tap is bright, the pause is plain, and this time the words arrive without a sound over them. ‘Keep the clack,’ Luka says. He picks up neither the lid nor his gloves; he wants one more turn just like this. Aled waits for the sound to end before leaning forward to listen."
        "Luka kept the clear clack and its pause."
        :after #("clear-run")
        :pattern "finish the clear version with ?thing")

      (Beat "kim-ear" "ask-kim-ear" kim.id
        "Kim cups an ear and listens to the ordinary sounds of Basin Edge: a step, a voice, then a little scrape from their own boot. ‘A sound can tell you when to listen,’ they say. ‘It can also get in the way.’ They like finding a rhythm in things, but they want Luka's words to be part of it, not something to beat."
        "Kim described listening for both sounds and words."
        :after #("catch")
        :pattern "ask ?thing about listening")

      (Beat "luka-missed" "ask-luka-missed" luka.id
        "‘Water,’ Luka says, making the last word round and long. ‘That's the one Aled missed when Kim tapped.’ He points out that Aled heard it when he said it alone afterward. ‘I don't want to make the word louder just to win against a lid. I want a way for both of them to fit.’"
        "Luka named the word covered by Kim's earlier tap."
        :after #("recover")
        :pattern "ask ?thing about the missed word")

      (Beat "luka-wool" "ask-luka-wool" luka.id
        "Luka holds out his hands to show you their size. ‘The gloves are mine. They're small, and they're warm when I wear them.’ He likes their green color and the soft wool. He is willing to use them for this rehearsal if the group chooses that sound, though he knows he cannot wear them at the same time."
        "Luka described his gloves and their use."
        :after #("show-gloves")
        :pattern "ask ?thing about the wool")

      (Beat "aled-pause" "ask-aled-pause" aled.id
        "Aled speaks in his quiet voice. ‘A pause isn't an empty thing to me. It tells me that one sound has ended and I can give the next one my attention.’ He taps a finger against his own coat, waits, and says Luka's last word. ‘Even a small wait can make a difference. It doesn't have to be a long one.’"
        "Aled explained why a pause helps him listen."
        :after #("compare")
        :pattern "ask ?thing about a pause")
    )
    :rooms [street.id home.id]
    :closed [home.id]
    :cast {luka.id street.id aled.id street.id kim.id street.id}
    :props {gloves.id luka.id patch street.id box street.id lid street.id}
    :local {
      patch (Entity "feature" "the clear patch" #("patch")
               "A clear patch of paving beside the box turned upside down.")
      box (Entity "feature" "the wooden box" #("box")
             "A small wooden box stands upside down on the paving.")
      lid (Entity "feature" "the round lid" #("lid")
             "A light round metal lid can make a bright clack.")
    }
    :details {
      gloves.id "Luka's small green wool gloves have plain faces and gray trim."
      luka.id "Luka has a bright voice and a quick smile."
      aled.id "Aled listens with a quiet, careful attention."
      kim.id "Kim has a warm voice and watches the things that make sounds."
      street.id "The paved street has a low curb and an open view."
    }
    :aliases {luka.id #("luka") aled.id #("aled") kim.id #("kim")
              gloves.id #("gloves")}
    :fixtures [gloves.id patch box lid]
    :open-holders {patch "on" box "on" gloves.id "on"}
    :answers {
      "where are lukas gloves" gloves-place
      "where is the lid" lid-place
      "what sound has luka chosen" sound-plan
      "what happened to the line" line-state
      "how are lukas hands" hands-state
    }
    :village v))

(setv common
  #("catch the lid with kim"
    "where is the lid"
    "hear the line from luka"
    "test the sound with kim"
    "what happened to the line"
    "recover the lid with kim"
    "listen after the tap with aled"
    "show the wool with luka"
    "where are lukas gloves"
    "compare the sounds with luka"))

(setv soft-route
  #("choose the soft sound with luka"
    "what sound has luka chosen"
    "spread the wool with luka"
    "where are lukas gloves"
    "settle the lid with kim"
    "where is the lid"
    "how are lukas hands"
    "try the soft line with aled"
    "what happened to the line"
    "finish the soft version with luka"))

(setv clear-route
  #("choose the clear sound with luka"
    "what sound has luka chosen"
    "set the clear lid with kim"
    "where is the lid"
    "where are lukas gloves"
    "mark the word break with luka"
    "try the clear line with aled"
    "what happened to the line"
    "finish the clear version with luka"))

(setv walkthroughs
  {"soft-end" (+ common soft-route)
   "clear-end" (+ common clear-route)})

(setv optional-common
  #("catch the lid with kim"
    "ask kim about listening"
    "hear the line from luka"
    "test the sound with kim"
    "recover the lid with kim"
    "ask luka about the missed word"
    "listen after the tap with aled"
    "show the wool with luka"
    "ask luka about the wool"
    "compare the sounds with luka"
    "ask aled about a pause"))

(setv optional-walkthroughs
  {"soft-end" (+ optional-common soft-route)
   "clear-end" (+ optional-common clear-route)})
