(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      bottle (v.fact "mira-kaur-water-bottle")
      mira (v.fact "mira-kaur")
      nila (v.fact "nila-kaur")
      selma (v.fact "selma-kaur")
      home (v.fact "coppermead-21-copper-way")
      street (v.fact "copper-way")
      mira-pronoun (get mira.fields "pronouns")
      nila-pronoun (get nila.fields "pronouns")
      selma-pronoun (get selma.fields "pronouns")
      street-access (street.attribute "access")
      cloth "mira-cue-cloth"
      table "mira-cue-table"
      stand "mira-cue-stand"
      ribbon "mira-cue-ribbon"
      tin "mira-cue-tin")

(assert (and (= (bottle.one "owner") mira.id)
             (bottle.allowed? "shift" mira.id)))
(assert (and (= (bottle.attribute "base") "steel")
             (= (bottle.attribute "sound") "none")))
(assert (and (= mira-pronoun "she") (= nila-pronoun "she")
             (= selma-pronoun "she") (in nila.id (mira.targets "sibling"))))
(assert (and (= (get home.fields "access") "family")
             (= (bottle.one "kept-at") home.id)))
(assert (and (= street-access "open") (= (home.one "street") street.id)))

(setv entry-room street.id
      anchor-facts #("mira-kaur-water-bottle" "mira-kaur" "nila-kaur"
                     "selma-kaur" "coppermead-21-copper-way" "copper-way"))

(defn bottle-place [w] (at-item w bottle.id))
(defn ribbon-place [w] (at-item w ribbon))
(defn tin-place [w] (at-item w tin))

(defn cue-plan [w]
  (cond
    (in "sight-end" w.story) "The ribbon cue is ready, with Mira's bottle beside it."
    (in "sound-end" w.story) "The tin cue is ready; Mira has her bottle in her hand."
    (in "sight-predict" w.story)
      (if (in "ribbon-set" w.story)
        "You predicted that Mira would notice the ribbon. It is on the stand."
        "You predicted that Mira would notice the ribbon. It has not been moved yet.")
    (in "sound-predict" w.story)
      (if (in "tin-set" w.story)
        "You predicted that Mira would hear the tin. It is on the stand."
        "You predicted that Mira would hear the tin. It has not been moved yet.")
    (in "compare-cues" w.story) "The ribbon and the tin are possibilities; you have not predicted either one."
    True "Nila has not yet offered the two new cues."))

(defn mira-notice [w]
  (cond
    (in "sight-test" w.story) "Mira saw Nila move the ribbon in their test."
    (in "sound-test" w.story) "Mira heard Nila tap the tin in their test."
    (in "repeat-taps" w.story) "Mira missed the soft taps on the cloth, even when Nila tried them again."
    (in "missed-taps" w.story) "Mira says she missed Nila's first two taps."
    True "Mira says she missed two taps; she has not tried a new cue yet."))

(defn tap-story [w]
  (cond
    (in "repeat-taps" w.story) "Nila tried the taps again with her shoe on the cloth. Mira still did not hear them."
    (in "missed-taps" w.story) "Nila found that her shoe was on the cloth when she made the missed taps."
    True "Nila says she tapped twice, but Mira did not hear the signal."))

(setv story-type
  (connected-story
    "Mira and the Missing Two Taps"
    street.id
    "‘I tapped twice!’ Nila says. Mira looks up from the paving, surprised. ‘I didn't hear you.’ Nila's shoe is on a folded cloth, not the hard ground. Their usual signal for a break has gone quiet.

Mira has brought her cream water bottle out from its shelf at home and holds it against her side. Selma has set a small table, a wooden stand, a ribbon and a tin on the public path. She watches the sisters with a small smile."
    "Find out why the signal was missed, predict a new cue, and help the sisters try it."
    {"sight-end" #("ribbon-cue" "The ribbon remains on the stand, with Mira's bottle beside it.")
     "sound-end" #("tin-cue" "The tin remains on the stand, and Mira holds her bottle.")}
    #(
      (Beat "missed-taps" "notice-missed" nila.id
        "Nila lifts her foot and finds the folded cloth under the toe of her boot. ‘Oh. I thought I was tapping the paving.’ She tries one small tap on the cloth. It makes a soft thump. Mira bends to listen, then smiles at her sister. ‘I was counting the stones, not watching your foot. I didn't know it was break time.’"
        "Nila found the cloth under her boot." :pattern "ask ?thing about the missed taps")

      (Beat "set-bottle" "set-mira-bottle" mira.id
        "Mira sets her bottle upright on the small table. Its cream side is plain and does not shine, and the steel base makes a little sound as it meets the wood. ‘There. When I get the signal, I can find it without stopping our game for long.’ Selma moves her hand clear of the table, leaving the bottle where Mira placed it."
        "Mira placed her own bottle on the table." :after #("missed-taps")
        :reveal #(#(bottle.id table)) :pattern "ask ?thing to set the bottle")

      (Beat "repeat-taps" "repeat-soft-taps" nila.id
        "Nila keeps her toe on the cloth and taps twice while Mira counts paving stones again. Nila waits. Mira keeps counting. ‘Still nothing?’ Nila asks. Mira shakes her head. Nila had expected two harder taps to be enough, but they were too soft for Mira to notice while counting. She steps back and looks at the cloth, confused, and frowns."
        "The repeated taps on cloth did not reach Mira's attention." :after #("set-bottle")
        :pattern "listen for the taps with ?thing")

      (Beat "compare-cues" "compare-new-cues" nila.id
        "Nila points to the ribbon, then to the little tin. ‘I could move something bright where you can see it, or tap the tin so you can hear it. Which do you think would work here?’ Selma offers the wooden stand as a place for either one. Mira says she will try the cue you predict, rather than guessing the result for you."
        "Nila offered a sight cue and a sound cue." :after #("repeat-taps")
        :pattern "compare new cues with ?thing")

      (Beat "sight-predict" "predict-ribbon" nila.id
        "‘The ribbon,’ you say. ‘I think Mira will notice it move.’ Nila holds her hands apart as if she is already making it wave, then stops herself. ‘Let's give it a place first.’ Mira turns toward the stand to see where the signal will be. The ribbon is still on the table; the prediction has not moved it."
        "You predicted that Mira would see the ribbon." :after #("compare-cues")
        :group "cue-prediction" :pattern "predict the ribbon with ?thing")

      (Beat "ribbon-set" "tie-cue-ribbon" ribbon
        "You lift the ribbon from the table and tie it around the wooden stand. One bright end hangs free where Nila can reach it. Selma steadies the stand while you make the knot, then lets go. ‘That end can move without the whole stand falling over,’ she says. Mira leans sideways to see the strip against the wood."
        "You tied the ribbon to the stand." :after #("sight-predict")
        :reveal #(#(ribbon stand)) :pattern "tie the cue with ?thing")

      (Beat "sight-test" "test-ribbon-cue" mira.id
        "Mira counts three paving stones, keeping the stand in the edge of her view. Nila gives the free end of the ribbon a quick pull and lets it fall. ‘Break!’ Mira says at once. Nila laughs. ‘You saw it before I said anything.’ Mira nods; this time the movement caught her eye. Your prediction worked in this little test."
        "Mira noticed the moving ribbon during the test." :after #("ribbon-set")
        :pattern "test the ribbon with ?thing")

      (Beat "sight-bottle" "align-mira-bottle" mira.id
        "Mira picks up her bottle from the table and sets it on the stand beside the tied ribbon. She makes sure the loose end can still move. ‘Now the thing I look for is beside the thing I want,’ she says. Nila gives the ribbon a little space, and Selma watches the bottle settle upright on its round steel base."
        "Mira moved her bottle beside the ribbon." :after #("sight-test")
        :reveal #(#(bottle.id stand)) :pattern "ask ?thing to align the bottle")

      (Beat "sight-end" "finish-ribbon-game" nila.id
        "Nila takes her place by the stand. ‘I'll move the ribbon when it's time for a break,’ she says. Mira starts counting again, with the bright end and her bottle in view. Selma settles beside the little table and folds her hands. Nila waits until Mira is ready, then puts one finger on the free end of the ribbon."
        "The sisters are ready to use the ribbon cue." :after #("sight-bottle")
        :pattern "finish the ribbon game with ?thing")

      (Beat "sound-predict" "predict-tin" nila.id
        "‘The tin,’ you say. ‘I think Mira will hear it, even while she's counting.’ Nila curls a finger as if to tap, then opens her hand. ‘It needs a good place first.’ Mira turns her back to the stand for the coming test. The tin is still on the table; your prediction has not moved it."
        "You predicted that Mira would hear the tin." :after #("compare-cues")
        :group "cue-prediction" :pattern "predict the tin with ?thing")

      (Beat "tin-set" "place-cue-tin" tin
        "You lift the little tin from the table and set it on the wooden stand. Its bottom gives a dry click against the wood. Nila steadies the stand with one hand and taps the side very lightly with the other. ‘I can reach it here,’ she says. Mira is facing away and waits for the actual test to begin."
        "You placed the tin on the stand." :after #("sound-predict")
        :reveal #(#(tin stand)) :pattern "place the cue with ?thing")

      (Beat "sound-test" "test-tin-cue" nila.id
        "Mira counts paving stones with her back to the stand. Nila taps the tin twice with a knuckle: clink, clink. ‘Break!’ Mira says, turning around. ‘That was much clearer than the cloth.’ Nila grins and rests her hand on the stand. Your prediction worked in this little test; Mira heard those two taps while she was counting."
        "Mira heard the tin during the test." :after #("tin-set")
        :pattern "test the tin with ?thing")

      (Beat "sound-bottle" "recover-mira-bottle" mira.id
        "Mira picks up her bottle from the table and holds it by its firm middle. ‘If I hear the tin, I don't have to keep looking toward the stand,’ she says. ‘I'll carry this for the next turn.’ Nila leaves the tin where you placed it. Selma shifts her weight from one foot to the other and smiles."
        "Mira picked up and now holds her bottle." :after #("sound-test")
        :reveal #(#(bottle.id mira.id)) :pattern "ask ?thing to recover the bottle")

      (Beat "sound-end" "finish-tin-game" nila.id
        "Nila stands beside the tin with one knuckle ready. ‘Two taps for a break,’ she says. Mira holds her bottle and turns back to the paving stones. Selma puts a finger to her lips with a smile, and Nila waits until the counting begins. Then she raises her hand above the tin, ready for their next turn."
        "The sisters are ready to use the tin cue." :after #("sound-bottle")
        :pattern "finish the tin game with ?thing")

      (Beat "bottle-story" "ask-bottle-story" mira.id
        "‘It's mine,’ Mira says. ‘I keep it on the shelf at home, and I brought it out myself.’ She describes the plain cream side with a sweep of her hand. ‘I like that it fits my hand. I want to have it near me when we stop.’ Selma says nothing for a moment, then nods in approval."
        "Mira described her bottle and why she brought it." :pattern "ask ?thing about her bottle")

      (Beat "game-story" "ask-counting-game" nila.id
        "Nila draws a line in the air with her finger. ‘We count the paving stones in a row. When I give two taps, we stop for a break and see if we got the same number.’ Mira says she likes to count quickly; Nila likes to check each edge. ‘That's why we don't always agree,’ Nila says with a laugh."
        "Nila explained the counting game." :pattern "ask ?thing about the counting game")

      (Beat "cloth-story" "inspect-soft-cloth" cloth
        "You touch the folded cloth with a fingertip. It is soft, with several folds under the place where Nila's boot rested. Selma bends to see what you found. ‘That would make a different sound from the paving,’ she says. Nila tries pressing the cloth with her hand and watches it give. She looks a little less confused now."
        "The folded cloth has several soft folds." :after #("missed-taps")
        :pattern "feel the layers of ?thing")

      (Beat "selma-story" "ask-selma-taps" selma.id
        "Selma says, ‘I saw Nila's foot come down the first time, but I didn't hear the usual two taps either.’ She makes two small movements with her fingers. ‘I thought she was still getting ready.’ Nila looks a little uncomfortable. Selma smiles back. ‘I didn't ask. We can all miss a thing when we're expecting something else.’"
        "Selma described what she noticed during the first attempt." :after #("missed-taps")
        :pattern "ask ?thing what she noticed")

      (Beat "try-voice" "try-spoken-break" mira.id
        "You say, ‘Break,’ in an ordinary voice. Mira answers, ‘I heard that.’ Nila says a voice would work too, but she wants to try something she can use while she is counting aloud. Selma points out that a word and a pair of taps are different signals. Mira asks you to keep the word in mind if they change their game."
        "Mira heard a spoken word; Nila wants to try another cue." :after #("repeat-taps")
        :pattern "try a spoken break with ?thing")

      (Beat "light-story" "ask-selma-light" selma.id
        "Selma holds her palm near the stand and watches the soft daylight on the wood. ‘The ribbon is bright against that,’ she says. ‘But Mira has to be looking this way to see it move.’ She turns her head toward the paving stones and then back. ‘A sound could reach her from behind. We won't know which you prefer until you try one.’"
        "Selma compared seeing the ribbon with hearing a sound." :after #("compare-cues")
        :pattern "ask ?thing about the light")

      (Beat "wish-story" "ask-mira-wish" mira.id
        "‘I don't want to stop counting just to see if it's time to stop,’ Mira says, with a quick smile. ‘But I do want a break when Nila does.’ She points from the paving to the stand. Nila says she wants the signal to be something she can make herself. Selma tells them both that there is time for a proper try."
        "Mira and Nila described what they want from a cue." :after #("compare-cues")
        :pattern "ask ?thing what she wants")
      )
    :rooms [street.id home.id]
    :closed [home.id]
    :cast {mira.id street.id nila.id street.id selma.id street.id}
    :props {bottle.id mira.id cloth street.id table street.id stand street.id
            ribbon table tin table}
    :local {cloth (Entity "feature" "folded cloth" #("cloth")
                    "A soft cloth with several folds.")
            table (Entity "feature" "small table" #("table")
                    "A small table on the public path.")
            stand (Entity "feature" "wooden stand" #("stand")
                    "A low wooden stand with a flat top and an upright side.")
            ribbon (Entity "feature" "bright ribbon" #("ribbon")
                     "A bright strip of ribbon with two loose ends.")
            tin (Entity "feature" "little tin" #("tin")
                  "A little metal tin, light enough to lift in one hand.")}
    :fixtures [bottle.id cloth table stand ribbon tin]
    :open-holders {table "on" stand "on"}
    :aliases {mira.id #("mira") nila.id #("nila") selma.id #("selma")
              bottle.id #("bottle")}
    :answers {"where is the bottle" bottle-place
              "where is the ribbon" ribbon-place
              "where is the tin" tin-place
              "what cue did we choose" cue-plan
              "what did mira notice" mira-notice
              "what happened to the taps" tap-story}
    :village v))

(setv common
  #("ask nila about the missed taps"
    "where is the bottle"
    "ask mira to set the bottle"
    "where is the bottle"
    "listen for the taps with nila"
    "what happened to the taps"
    "compare new cues with nila"))

(setv sight-route
  #("predict the ribbon with nila"
    "what cue did we choose"
    "where is the ribbon"
    "tie the cue with ribbon"
    "where is the ribbon"
    "test the ribbon with mira"
    "what did mira notice"
    "where is the bottle"
    "ask mira to align the bottle"
    "where is the bottle"
    "finish the ribbon game with nila"))

(setv sound-route
  #("predict the tin with nila"
    "what cue did we choose"
    "where is the tin"
    "place the cue with tin"
    "where is the tin"
    "test the tin with nila"
    "what did mira notice"
    "where is the bottle"
    "ask mira to recover the bottle"
    "where is the bottle"
    "finish the tin game with nila"))

(setv walkthroughs
  {"sight-end" (+ common sight-route)
   "sound-end" (+ common sound-route)})

(setv optional-common
  #("ask mira about her bottle"
    "ask nila about the counting game"
    "feel the layers of cloth"
    "ask selma what she noticed"
    "try a spoken break with mira"
    "ask selma about the light"
    "ask mira what she wants"))

(setv optional-walkthroughs
  {"sight-end" (+ common optional-common sight-route)
   "sound-end" (+ common optional-common sound-route)})
