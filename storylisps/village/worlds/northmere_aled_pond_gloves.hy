"An open seam beside Basin Edge."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      gloves (v.fact "aled-pond-gloves")
      aled (v.fact "aled-pond")
      irma (v.fact "irma-pond")
      luka (v.fact "luka-pond")
      home (v.fact "northmere-27-basin-edge")
      street (v.fact "basin-edge")
      lane (v.fact "northmere-lane")
      tray "glove-snag-tray"
      board "glove-snag-board"
      box "glove-snag-box"
      catch "glove-snag-catch"
      card "glove-snag-card")

(assert (= (gloves.one "owner") aled.id))
(assert (and (= (gloves.attribute "base") "wool")
             (gloves.allowed? "lend" aled.id)
             (gloves.allowed? "shift" aled.id)))
(assert (and (= (get home.fields "access") "family")
             (= (home.one "street") street.id)))
(assert (and (= (get aled.fields "pronouns") "he")
             (= (get irma.fields "pronouns") "she")
             (= (get luka.fields "pronouns") "he")))
(assert (and (= (street.attribute "access") "open")
             (in lane.id (street.targets "joins"))))

(setv entry-room street.id
      anchor-facts #("aled-pond-gloves" "aled-pond" "irma-pond"
                     "luka-pond" "northmere-27-basin-edge"
                     "basin-edge" "northmere-lane"))

(defn glove-place [w]
  (at-item w gloves.id))

(defn seam-state [w]
  (cond
    (in "sew-seam" w.story)
      "Irma has sewn the open seam. The new stitches cover the loose place."
    (in "try-press" w.story)
      "The seam is still open. Luka pressed the edges together, but they came apart again."
    True
      "The seam is open where the wool caught. Luka has not yet tried to press it closed."))

(defn plan-state [w]
  (cond
    (in "give-luka" w.story)
      "Aled lent the gloves to Luka, with the open seam left for him to show."
    (in "give-aled" w.story)
      "You handed the mended gloves back to Aled."
    (in "choose-mend" w.story)
      "Aled chose to have Irma mend the seam now."
    (in "choose-evidence" w.story)
      "Aled chose to leave the seam open so Luka can show how it caught."
    (in "lend" w.story)
      "Aled has agreed that you may handle the gloves for either plan. He has not chosen one yet."
    True
      "Aled has not chosen whether to mend the seam or leave it open."))

(defn mistake-state [w]
  (if (in "try-press" w.story)
    "Luka pulled at the caught wool, and the seam opened. He then tried pressing the edges together; they came apart again."
    "Luka pulled at the caught wool, and the seam opened. He has not yet tried pressing the edges together."))

(defn card-state [w]
  (if (in "sketch" w.story)
    "Your sketch of the catch and the loose loop is on the card. The card is in the clear box."
    "The card is blank on the mending board."))

(defn catch-state [w]
  (if (in "test-catch" w.story)
    "You tested the rough catch with a loose end of thread. The thread caught at the same edge Luka pointed out."
    "Luka pointed to the wooden catch, but you have not tested its rough edge."))

(setv story-type
  (connected-story
    "Luka's Catch on Basin Edge"
    street.id
    "A blue glove catches on a rough wooden edge, and Luka gives it a quick pull. Aled hears a small tearing sound. The seam is open when Luka lets go. Aled sets his pair of gloves on a little tray on Basin Edge; Irma has a mending board and a clear box beside it. Luka wants to show what caught. Aled wants warm hands, but he also wants to know what happened."
    "Help Aled decide what to do with his gloves, then carry out his choice."
    {"give-aled" #("mended-for-aled"
                    "Aled closes his hand around the mended pair. The card is still blank on the board.")
     "give-luka" #("evidence-for-luka"
                    "Luka holds the open seam for Aled to see. Your sketch remains in the clear box.")}
    #(
      (Beat "try-press" "press-seam" luka.id
        "Luka puts a fingertip on each side of the opening and presses. For a moment the blue edges meet. Then he lifts his fingers, and the gap opens again. ‘Oh. I thought it would stay,’ he says. Irma bends closer but doesn't touch the gloves. Aled watches Luka's hands. The pair remains on the tray, with the loose loop beside the gap."
        "Luka tried to press the seam shut; the edges came apart."
        :pattern "press the seam with ?thing")

      (Beat "trace-wool" "trace-wool" aled.id
        "Aled points from the loose loop to the little wooden catch at the edge of the tray. ‘I heard the tearing sound just after Luka pulled,’ he says quietly. ‘I didn't see where the wool was caught until he showed me.’ The loop is still open; he doesn't tug it. You can see a pale rough patch on the catch where the wood has lifted."
        "Aled distinguished what he heard from what Luka showed him."
        :after #("try-press")
        :pattern "trace the loose wool with ?thing")

      (Beat "test-catch" "test-snag" catch
        "You draw a spare end of thread across the wooden catch. It slides over the smooth side, then sticks at the pale rough patch. Luka leans in. ‘There! That's where it held my hand up.’ The thread comes free when you ease it back. The test doesn't prove every part of the tear, but it shows where a loop can catch without touching the gloves again."
        "A thread caught on the rough patch and came free when gently pulled back."
        :after #("trace-wool")
        :pattern "test the snag on ?thing")

      (Beat "weigh-plans" "weigh-plans" irma.id
        "Irma opens her pouch just enough to show a needle and blue thread. ‘I can sew the seam now,’ she says. ‘Or we can leave the loop as it is, so Luka can show Aled what he saw.’ Luka points at the clear box. Aled rubs his bare hands together. He looks from the thread to the open loop and takes his time."
        "Irma offered a mend now or a chance to keep the open seam visible."
        :after #("test-catch")
        :pattern "weigh the two plans with ?thing")

      (Beat "lend" "lend-gloves" aled.id
        "Aled nods when you ask whether you may handle the pair. ‘Yes. Once I've chosen, you can move them to Irma's board or into the box. And you can hand them to the person I ask for.’ He leaves them on the tray for now. Luka keeps his hands in his pockets, looking at the rough catch instead of reaching for the wool."
        "Aled agreed to let the visitor move and hand over his gloves for the chosen plan."
        :after #("weigh-plans")
        :pattern "ask ?thing to lend the gloves")

      (Beat "choose-mend" "choose-mend" aled.id
        "Aled holds his hands out to the cool air. ‘I'd like the seam sewn now,’ he says. ‘I'll need the warmth, and I heard enough to know there was a tear.’ Luka looks disappointed, then asks if he can watch the sewing. Irma says he can. The gloves haven't moved; they are still on the tray, with the open loop showing."
        "Aled chose an immediate mend; the gloves remain on the tray."
        :after #("lend")
        :group "glove-plan"
        :pattern "choose the mend with ?thing")

      (Beat "move-board" "slide-to-board" aled.id
        "At Aled's nod, you lift the pair from the tray and slide them onto Irma's mending board. The blue wool settles beside the blank card. You leave the open seam facing up, so Irma can reach it without turning the pair over. Aled steadies the board with one hand. Luka watches the loop move away from the rough catch."
        "The visitor moved Aled's gloves from the tray onto the mending board."
        :after #("choose-mend")
        :reveal #(#(gloves.id board))
        :pattern "slide the gloves onto the board with ?thing")

      (Beat "sew-seam" "sew-seam" irma.id
        "Irma threads her needle and brings the two blue edges together. Her small stitches cross the opening one by one. Luka counts under his breath, loses his place, and starts again. When Irma draws the thread through for the last time, the loose loop is held beneath the new stitches. The gloves stay on the board; she hasn't handed them to Aled yet."
        "Irma sewed the open seam on the board."
        :after #("move-board")
        :pattern "sew the open seam with ?thing")

      (Beat "test-join" "test-join" luka.id
        "You and Luka look closely at Irma's new line of stitches. He presses beside it with one finger, then lets go. This time the edges stay together. ‘That's different from my press,’ he says, with a quick smile. Irma clips the end of her thread. Aled waits beside the board, bending and straightening his fingers, while the pair stays where you placed it."
        "Luka saw the sewn edges stay together after a light press."
        :after #("sew-seam")
        :pattern "test the new join with ?thing")

      (Beat "give-aled" "hand-to-aled" aled.id
        "You lift the pair from the board and hand it to Aled. He takes the gloves, turns the new line of blue stitches toward the light, and smiles at Irma. ‘That will do very well.’ Luka asks whether he may still show the rough catch. ‘Please do,’ Aled says. He holds his gloves while Luka points out the pale patch on the wood."
        "The visitor handed the mended gloves to their owner."
        :after #("test-join")
        :reveal #(#(gloves.id aled.id))
        :pattern "hand the gloves to ?thing")

      (Beat "choose-evidence" "choose-evidence" aled.id
        "Aled looks at Luka's face, then at the loop. ‘Let's leave it open for now,’ he says. ‘I want you to show me just where it caught.’ Irma closes her pouch without taking out the needle. Luka points to the clear box again. The gloves remain on the tray; choosing the box hasn't moved them or closed the seam."
        "Aled chose to leave the seam open; the gloves remain on the tray."
        :after #("lend")
        :group "glove-plan"
        :pattern "choose the evidence with ?thing")

      (Beat "move-box" "settle-in-box" luka.id
        "With Aled's permission, you lift the gloves from the tray and settle them in the clear box. Luka holds the box steady by its sides. The open seam faces up, and the loose loop rests clear of the rim. ‘I can see it without pulling it,’ he says. The tray is empty now. Irma leaves the box open beside the board."
        "The visitor moved Aled's gloves from the tray into the clear box."
        :after #("choose-evidence")
        :reveal #(#(gloves.id box))
        :pattern "settle the gloves in the box with ?thing")

      (Beat "sketch" "sketch-catch" irma.id
        "Irma lends you a pencil. On the card from the board, you draw the edge of the wooden catch, its rough patch, and the loop as Luka described it. He points out that the loop was on the other side of the rough patch, so you add an arrow. You set the card in the box beside the gloves, where it doesn't cover them."
        "The visitor drew the catch and placed the card beside the gloves."
        :after #("move-box")
        :reveal #(#(card box))
        :pattern "sketch the catch with ?thing")

      (Beat "read-sketch" "read-sketch" luka.id
        "Luka follows your arrow with a finger above the card. ‘It went this way, then I pulled the other way,’ he says. Aled leans beside him and follows the line from the loop to the rough patch. ‘Now I can see what you meant.’ Neither of them needs to pull on the wool to show the movement. The open pair remains in the box."
        "Luka used the sketch to show Aled the direction of his pull."
        :after #("sketch")
        :pattern "read the sketch with ?thing")

      (Beat "give-luka" "give-to-luka" luka.id
        "Aled asks you to pass the gloves to Luka. You lift the pair from the box and give it to him, leaving the sketch behind. Luka supports the open seam in both hands and shows Aled the loose loop without pulling it. ‘I'll keep them for you until you're ready to mend them,’ he says. Aled agrees; the gloves are on loan to Luka."
        "The visitor handed Aled's still-open gloves to Luka on loan."
        :after #("read-sketch")
        :reveal #(#(gloves.id luka.id))
        :pattern "give the gloves to ?thing")

      (Beat "luka-witness" "hear-luka" luka.id
        "Luka holds up one finger and points along the edge of the tray. ‘I saw the loop catch there. I pulled because I thought it would come straight off.’ His voice gets quieter. ‘Then I heard it tear.’ He doesn't claim that he saw the whole seam open. Aled thanks him for saying which part he actually saw."
        "Luka described seeing the loop catch and hearing the tearing sound."
        :after #("try-press")
        :pattern "hear what ?thing saw")

      (Beat "aled-warmth" "hear-warmth" aled.id
        "Aled rubs his palms together. ‘I brought the gloves out because my hands were cold,’ he says. ‘They're wool, and I like the way they fit.’ He gives Luka a quick smile. ‘I wasn't planning to spend my time looking at a seam, but here we are.’ A breeze lifts the edge of the blank card before Irma steadies it."
        "Aled explained why he brought his wool gloves outside."
        :after #("try-press")
        :pattern "hear why ?thing brought gloves")

      (Beat "irma-stitches" "hear-stitches" irma.id
        "Irma holds her hands a little way apart to show how she would bring two edges together. ‘Small stitches, not a great tight pull,’ she says. ‘The wool needs room to sit as it did before.’ She glances at Luka. ‘A stitch can close a gap, but it won't leave the loose loop looking quite the same.’ He nods at that."
        "Irma explained how a mend would change the loose loop."
        :after #("weigh-plans")
        :pattern "hear how ?thing would stitch")

      (Beat "luka-catch" "hear-catch" luka.id
        "Luka points at the pale place on the wood. ‘The smooth part made me think it was all smooth,’ he says. ‘My finger went past it, and I thought the whole edge was smooth.’ He traces the air above the rough patch rather than rubbing it. ‘The thread you tried caught there too. I didn't know a little bit of wood could hold it so well.’"
        "Luka explained why the rough patch surprised him."
        :after #("test-catch")
        :pattern "hear what surprised ?thing")

      (Beat "aled-sound" "hear-rip" aled.id
        "‘It was a little sound,’ Aled says, ‘not a great tear all at once.’ He makes a short tearing noise, and Luka tries to make it too. Irma laughs at the second attempt. Aled says he had been looking at Luka's face when he heard it, not at the catch. He depends on Luka for the part he missed."
        "Aled recalled hearing the tearing sound while looking away from the catch."
        :after #("trace-wool")
        :pattern "hear the sound from ?thing")

      (Beat "irma-card" "hear-card" irma.id
        "Irma taps the edge of the mending board. ‘A little drawing can help someone show a direction,’ she says. ‘It can't tell us more than the person who makes it knows.’ Luka offers to show you which way his hand moved. Irma takes a pencil from her pouch and holds it ready, though she doesn't make a mark herself."
        "Irma suggested a drawing while allowing for what Luka actually saw."
        :after #("weigh-plans")
        :pattern "hear about drawing from ?thing")
      )
    :rooms [street.id lane.id home.id]
    :closed [home.id]
    :cast {aled.id street.id irma.id street.id luka.id street.id}
    :props {gloves.id tray
            tray street.id
            board street.id
            box street.id
            catch street.id
            card board}
    :local {tray (Entity "feature" "the small tray" #("tray")
                   "A small tray with a wooden catch at one edge.")
            board (Entity "feature" "the mending board" #("board")
                    "A flat board with room for a pair of gloves and a card.")
            box (Entity "feature" "the clear box" #("box")
                  "An open clear box with a shallow bottom.")
            catch (Entity "feature" "the wooden catch" #("catch")
                    "A small wooden catch with a pale rough patch.")
            card (Entity "feature" "the card" #("card")
                   "A small piece of card.")
            }
    :fixtures [gloves.id tray board box catch card]
    :open-holders {tray "on" board "on" box "in"}
    :aliases {aled.id #("aled") irma.id #("irma") luka.id #("luka")
              gloves.id #("gloves" "pair")}
    :details {gloves.id "A pair of blue wool gloves with gray trim."
              street.id "The paved way runs past the front of 27 Basin Edge. A tray, a board and a clear box stand outside."
              lane.id "Northmere Lane joins Basin Edge."
              home.id "The Pond home stands behind its front path."}
    :answers {"where are aleds gloves" glove-place
              "how is the seam" seam-state
              "what is aleds plan" plan-state
              "what did luka do" mistake-state
              "what is on the card" card-state
              "what happened at the catch" catch-state}
    :village v))

(setv common
  #("press the seam with luka"
    "where are aleds gloves"
    "trace the loose wool with aled pond"
    "test the snag on wooden catch"
    "weigh the two plans with irma"
    "ask aled to lend the gloves"
    "where are aleds gloves"))

(setv walkthroughs
  {"give-aled"
    (+ common
       #("choose the mend with aled"
         "where are aleds gloves"
         "slide the gloves onto the board with aled"
         "where are aleds gloves"
         "sew the open seam with irma"
         "test the new join with luka"
         "where are aleds gloves"
         "hand the gloves to aled"
         "where are aleds gloves"))
   "give-luka"
    (+ common
       #("choose the evidence with aled"
         "where are aleds gloves"
         "settle the gloves in the box with luka"
         "where are aleds gloves"
         "sketch the catch with irma"
         "read the sketch with luka"
         "where are aleds gloves"
         "give the gloves to luka"
         "where are aleds gloves"))})

(setv optional-walkthroughs
  {"give-aled"
    (+ #("press the seam with luka"
         "hear what luka pond saw"
         "hear why aled brought gloves"
         "trace the loose wool with aled"
         "hear the sound from aled"
         "test the snag on wooden catch"
         "hear what surprised luka"
         "go to northmere lane"
         "go to basin edge"
         "weigh the two plans with irma"
         "hear how irma would stitch"
         "hear about drawing from irma"
         "ask aled to lend the gloves")
       #("choose the mend with aled"
         "slide the gloves onto the board with aled"
         "sew the open seam with irma"
         "test the new join with luka"
         "hand the gloves to aled"))
   "give-luka"
    (+ #("press the seam with luka"
         "hear what luka saw"
         "trace the loose wool with aled"
         "test the snag on wooden catch"
         "weigh the two plans with irma"
         "ask aled to lend the gloves"
         "choose the evidence with aled"
         "settle the gloves in the box with luka")
       #("hear why aled brought gloves"
         "hear the sound from aled"
         "hear what surprised luka"
         "hear how irma would stitch"
         "hear about drawing from irma"
         "sketch the catch with irma"
         "read the sketch with luka"
         "give the gloves to luka"))})
