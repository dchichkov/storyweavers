"An afternoon cue for Irma and Luka on Basin Edge."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      bottle (v.fact "irma-pond-water-bottle")
      irma (v.fact "irma-pond")
      aled (v.fact "aled-pond")
      luka (v.fact "luka-pond")
      home (v.fact "northmere-27-basin-edge")
      street (v.fact "basin-edge")
      road (v.fact "northmere-lane")
      card "pond-cue-white-card"
      block "pond-cue-wooden-block"
      patch "pond-cue-paved-patch"
      tray "pond-cue-street-tray"
      rest "pond-cue-sloping-rest")

(assert (and (= (bottle.one "owner") irma.id)
             (= (bottle.attribute "base") "steel")))
(assert (bottle.allowed? "shift" irma.id))
(assert (= (get home.fields "access") "family"))
(assert (in road.id (street.targets "joins")))
(assert (and (= (get irma.fields "pronouns") "she")
             (= (get aled.fields "pronouns") "he")
             (= (get luka.fields "pronouns") "he")))

(setv entry-room street.id
      anchor-facts #("irma-pond-water-bottle" "irma-pond" "aled-pond"
                     "luka-pond" "northmere-27-basin-edge" "basin-edge"
                     "northmere-lane"))

(defn bottle-place [w] (at-item w bottle.id))
(defn card-place [w] (at-item w card))
(defn block-place [w] (at-item w block))

(defn chosen-cue [w]
  (cond
    (in "choose-sight" w.story)
      "Irma and Luka chose a sight cue. The choice itself did not move the bottle."
    (in "choose-sound" w.story)
      "Irma and Luka chose a sound cue. The choice itself did not move the block."
    True
      "No new cue has been chosen."))

(defn card-history [w]
  (cond
    (in "prop-card" w.story)
      "Aled let the card fall. You recovered it, then propped it on the sloping rest."
    (in "recover-card" w.story)
      "Aled let the card fall. You recovered it to the tray."
    (in "notice-noise" w.story)
      "Aled let the card fall onto the paved patch."
    True
      "Aled has the card; it has not fallen."))

(defn luka-notice [w]
  (cond
    (in "sound-test" w.story)
      "Luka heard the two taps in the sound test and answered them."
    (in "sight-test" w.story)
      "Luka saw the red bottle against the white card in the sight test."
    (in "tap-block" w.story)
      "You have tapped the block twice; Luka has not yet answered the test."
    (in "listen-tap" w.story)
      "Luka missed Irma's bottle tap when the cart went past."
    True
      "The cart is passing. Luka has not yet answered Irma's tap."))

(defn game-state [w]
  (cond
    (in "sight-end" w.story)
      "The sight cue is ready: the bottle is on the tray and the card is propped behind it."
    (in "sound-end" w.story)
      "The sound cue is ready: the block is on the tray, and Irma has her bottle."
    (in "compare-cues" w.story)
      "Irma and Luka have compared a sight cue and a sound cue."
    (in "listen-tap" w.story)
      "A missed tap has interrupted Irma and Luka's card game."
    True
      "Irma and Luka are waiting for the next turn in their card game."))

(setv story-type
  (connected-story
    "Irma's Tap Under the Cart"

    street.id
    "A cart rattles past on Basin Edge. Irma taps her red water bottle for Luka's next turn, but Luka doesn't answer. Aled is holding a white card and a little wooden block beside their street tray. Irma and Luka have been making shapes with the card; the tap means Irma is ready to see the next one. Luka looks up, surprised. ‘Was that my turn?’"

    "Help Irma and Luka find a cue for the next turn."

    {"sight-end" #("sight-cue"
                    "The red bottle stands against the white card. Luka has a cue he can see.")
     "sound-end" #("sound-cue"
                    "The wooden block rests on the tray. Luka has a pair of taps he can hear.")}

    #((Beat "listen-tap" "listen-tap" luka.id
       "You ask Luka to listen for another bottle tap. Irma taps its steel base with a fingernail, just as she did before. A wheel clatters over the paving at the same moment. Luka waits, then shakes his head. ‘I heard the cart, not the tap.’ Irma smiles at him. ‘Then you weren't keeping me waiting on purpose.’"
       "The cart muffled Irma's familiar tap."
       :pattern "listen for the tap with ?thing")

      (Beat "notice-noise" "notice-noise" aled.id
       "Aled starts to say that Luka must have lost interest. You point to the cart, still making a racket as it rolls away. ‘Oh. I didn't hear the tap either,’ he admits. He opens his hand to show you how loud the wheel was, and the white card slips from his fingers onto the paved patch. Luka reaches after it too late."
       "Aled took the missed tap for lost interest and dropped the card."
       :after #("listen-tap")
       :reveal #(#(card patch))
       :pattern "point out the noise to ?thing")

      (Beat "recover-card" "recover-card" patch
       "You lift the white card from the paving and lay it on the street tray. A little grit falls from one corner. Luka brushes the corner with his sleeve, then holds his hand above the card without taking it. ‘I still want to make the next shape,’ he says. Aled gives him a quick smile and keeps hold of the wooden block."
       "You recovered the fallen card to the tray."
       :after #("notice-noise")
       :reveal #(#(card tray))
       :pattern "lift the card from ?thing")

      (Beat "ask-irma" "ask-irma" irma.id
       "Irma turns the small red bottle in her hand. ‘It's mine, and I brought it out for a drink,’ she says. ‘I can set it on the tray for a little while if we want to try looking instead of listening. Please ask me before moving it.’ She offers to keep hold of it while everyone thinks. Luka nods, his hand still near the card."
       "Irma offered to set her bottle down for a sight test."
       :after #("recover-card")
       :pattern "ask ?thing about trying a cue")

      (Beat "compare-cues" "compare-cues" luka.id
       "Luka looks from the bottle to Aled's block. ‘I could watch for red against the white card. Or I could listen for two taps on the block. One tap might be a wheel again.’ Irma likes the idea of a cue they can try without rushing. Aled holds up the block so Luka can see it, then waits for their choice."
       "Luka suggested a visible bottle or a pair of block taps."
       :after #("ask-irma")
       :pattern "compare the cues with ?thing")

      (Beat "choose-sight" "choose-sight" irma.id
       "You suggest the red bottle and the white card. Irma asks Luka if he wants to look up between shapes. ‘Yes,’ he says. ‘I can turn the card, then look for red before I start again.’ Irma agrees to set down her bottle when the tray is ready. For now she keeps it in her hand; the card stays on the tray."
       "Irma and Luka chose to try a sight cue."
       :after #("compare-cues") :group "cue-choice"
       :pattern "choose the sight cue with ?thing")

      (Beat "place-bottle" "place-bottle" irma.id
       "At your request, Irma sets her own bottle upright on the street tray. Its dull red side shows in the soft light, although the white card is still lying flat beside it. Luka bends to look from his place. ‘I can see red when I lean,’ he says, ‘but not so well when I'm holding the card.’ Irma leaves the bottle standing."
       "Irma moved her bottle from her hand to the tray."
       :after #("choose-sight")
       :reveal #(#(bottle.id tray))
       :pattern "set the bottle with ?thing")

      (Beat "prop-card" "prop-card" card
       "You lift the white card from the tray and prop it on the sloping rest behind the bottle. The red oval stands out against the white. Aled moves his head to Luka's side and smiles. ‘That is easier to see from here.’ The card stays on the rest, with its lower edge supported; Irma's bottle remains on the tray in front."
       "You moved the card onto the rest behind the bottle."
       :after #("place-bottle")
       :reveal #(#(card rest))
       :pattern "prop ?thing on the rest")

      (Beat "sight-test" "sight-test" luka.id
       "Luka turns away while Irma covers the bottle with her hand. When she takes her hand away, he looks up and points to the red shape. ‘There! Now it's my turn.’ He takes his time before looking, rather than trying to watch the tray and his hands at once. Irma laughs softly. ‘I can wait for that look.’"
       "Luka saw the bottle against the card in a sight test."
       :after #("prop-card")
       :pattern "test the view with ?thing")

      (Beat "sight-end" "sight-end" irma.id
       "Irma leaves the bottle upright on the tray for their next turn. The white card stays propped behind it. ‘When I want my drink, I'll pick it up,’ she says. Luka practices looking up once more, then holds out his hands for the next shape. Aled keeps the wooden block in his hand and gives them room at the tray."
       "The bottle and card remain set for the sight cue."
       :after #("sight-test")
       :pattern "keep the sight cue with ?thing")

      (Beat "choose-sound" "choose-sound" luka.id
       "You suggest trying the wooden block. Luka taps two fingers on his knee: tap, tap. ‘Two, not one. Then I won't have to keep looking up while I'm making a shape.’ Irma says she can wait for him to answer before starting another turn. Aled still holds the block; nobody has moved it to the tray yet."
       "Irma and Luka chose to try two taps on the block."
       :after #("compare-cues") :group "cue-choice"
       :pattern "choose the sound cue with ?thing")

      (Beat "place-block" "place-block" aled.id
       "Aled sets the little wooden block on the street tray, beside the flat white card. He gives it a gentle push until it rests clear of the card's edge. ‘There. You can reach it without reaching across Luka's hands.’ Irma keeps her bottle. Luka leans close to the tray, ready to hear what sound the block will make."
       "Aled moved the block from his hand to the tray."
       :after #("choose-sound")
       :reveal #(#(block tray))
       :pattern "settle the block with ?thing")

      (Beat "tap-block" "tap-block" block
       "You tap the wooden block twice with a fingernail. The two dry clicks are sharper than the bottle tap was under the cart. Luka starts to answer after the first one, catches himself, and waits for the second. Aled tries the same rhythm on his knee. Irma listens with her bottle in hand, then asks Luka to test it without watching."
       "You made two distinct taps on the block."
       :after #("place-block")
       :pattern "tap ?thing twice")

      (Beat "sound-test" "sound-test" luka.id
       "Luka turns his back to the tray. Irma waits until he is still, then taps the block twice. He lifts one hand after the second click. ‘That's it. I heard both.’ Aled grins, but Luka asks for a moment before he turns back; he is counting the taps again to himself. Irma gives him the time, keeping her bottle in her other hand."
       "Luka heard and answered two taps without watching."
       :after #("tap-block")
       :pattern "listen for the answer with ?thing")

      (Beat "sound-end" "sound-end" irma.id
       "Irma leaves the wooden block on the tray where she can reach it. She keeps her bottle in her hand, and the white card remains flat beside the block. ‘Two clicks when I'm ready,’ she says. Luka answers with two small taps on his knee and looks at his hands, already thinking about the next shape. Aled settles beside them."
       "The block remains on the tray for the sound cue."
       :after #("sound-test")
       :pattern "keep the sound cue with ?thing")

      (Beat "bottle-detail" "bottle-detail" irma.id
       "‘It's a good size for my hand,’ Irma says when you ask about the bottle. ‘The red is easy for me to find, and the steel base makes a little sound when I tap it.’ She curls her fingers as though holding it. ‘I brought it for a drink, though. If we use it in our game, I'll want it back afterward.’"
       "Irma described her bottle and why she brought it."
       :pattern "ask ?thing about her bottle")

      (Beat "game-detail" "game-detail" luka.id
       "Luka makes a square in the air with his fingers. ‘We take turns thinking of a shape. Then I try to show it with the card or with my hands.’ He makes the square into a long thin shape and laughs. ‘Sometimes Irma has a better one. I like having a little time to work mine out before she shows me hers.’"
       "Luka explained their shape game."
       :pattern "ask ?thing about the shapes")

      (Beat "aled-detail" "aled-detail" aled.id
       "Aled points down the street, where the cart went by. ‘I was listening to its wheels, too. They're louder over the paving than they are on the smooth part.’ He makes a quiet clatter with his tongue, then stops and looks at Luka. ‘I should have asked what he heard before I decided what he meant.’"
       "Aled thought about his mistaken guess."
       :after #("notice-noise")
       :pattern "ask ?thing about his guess")

      (Beat "irma-detail" "irma-detail" irma.id
       "Irma makes two small shapes with her hands, one round and one long. ‘Luka gives me ideas I wouldn't have thought of,’ she says. ‘I don't mind waiting while he works. I do want him to know when I'm ready, so he isn't waiting for me at the same time.’ Her soft voice is almost lost beneath a passing set of steps."
       "Irma explained why the turn cue matters to her."
       :pattern "ask ?thing about waiting")

      (Beat "luka-detail" "luka-detail" luka.id
       "‘When I'm making a shape, I look at my hands,’ Luka says. He spreads his fingers, then brings them close together. ‘If I need to look somewhere else, I can stop first. If I listen, I can keep my eyes here.’ He tries both, deliberately pausing to look up and then looking down again. ‘I just need to know which we're trying.’"
       "Luka described looking up and listening as two different things he could do."
       :after #("compare-cues")
       :pattern "ask ?thing about looking")

      (Beat "aled-idea" "aled-idea" aled.id
       "Aled holds two fingers apart. ‘A single click could be nearly anything on this street. Two with a little space between them are easier for me to pick out.’ He taps his knee twice to show the space. ‘But a sound I can hear might not be clear to Luka. I'd rather he tells us what he notices.’"
       "Aled suggested letting Luka judge a sound himself."
       :after #("compare-cues")
       :pattern "ask ?thing about two taps"))

    :rooms [street.id road.id home.id]
    :closed [home.id]
    :cast {irma.id street.id aled.id street.id luka.id street.id}
    :props {bottle.id irma.id
            card aled.id
            block aled.id
            patch street.id
            tray street.id
            rest street.id}
    :local
      {card (Entity "feature" "white card" #("card")
              "A white card, large enough to show a shape.")
       block (Entity "feature" "wooden block" #("block")
               "A little wooden block with a flat base.")
       patch (Entity "feature" "paved patch" #("patch")
               "A patch of paving beside the street tray.")
       tray (Entity "feature" "street tray" #("tray")
              "A low tray with room for the card and a small object.")
       rest (Entity "feature" "sloping rest" #("rest")
              "A sloping support beside the tray, with a lower edge for a card.")}
    :fixtures [bottle.id card block patch tray rest]
    :open-holders {patch "on" tray "on" rest "on"}
    :aliases {irma.id #("irma")
              aled.id #("aled")
              luka.id #("luka")
              bottle.id #("bottle" "water bottle")}
    :answers {"where is irmas water bottle" bottle-place
              "where is the white card" card-place
              "where is the wooden block" block-place
              "which cue is chosen" chosen-cue
              "what happened to the card" card-history
              "what did luka notice" luka-notice
              "how is the game going" game-state}
    :village v))

(setv common
  #("listen for the tap with luka"
    "what did luka notice"
    "where is the white card"
    "point out the noise to aled"
    "where is the white card"
    "what happened to the card"
    "where is the white card"
    "lift the card from patch"
    "where is the white card"
    "ask irma about trying a cue"
    "compare the cues with luka"
    "which cue is chosen"))

(setv sight-route
  #("where is irmas water bottle"
    "choose the sight cue with irma"
    "which cue is chosen"
    "where is irmas water bottle"
    "where is irmas water bottle"
    "set the bottle with irma"
    "where is irmas water bottle"
    "where is the white card"
    "prop white card on the rest"
    "where is the white card"
    "test the view with luka"
    "what did luka notice"
    "keep the sight cue with irma"))

(setv sound-route
  #("where is the wooden block"
    "choose the sound cue with luka"
    "which cue is chosen"
    "where is the wooden block"
    "where is the wooden block"
    "settle the block with aled"
    "where is the wooden block"
    "tap wooden block twice"
    "listen for the answer with luka"
    "what did luka notice"
    "keep the sound cue with irma"))

(setv walkthroughs
  {"sight-end" (+ common sight-route)
   "sound-end" (+ common sound-route)})

(setv optional-walkthroughs
  {"sight-end"
    (+ common
       #("ask irma about her bottle"
         "ask luka about the shapes"
         "ask aled about his guess"
         "ask irma about waiting"
         "ask luka about looking"
         "ask aled about two taps")
       sight-route)
   "sound-end"
    (+ common
       #("ask irma about her bottle"
         "ask luka about the shapes"
         "ask aled about his guess"
         "ask irma about waiting"
         "ask luka about looking"
         "ask aled about two taps")
       sound-route)})
