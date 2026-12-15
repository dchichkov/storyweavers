(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      scoop (v.fact "copper-key-box-number-tray-sorting-scoop")
      box (v.fact "copper-key-box")
      number-tray (v.fact "copper-key-box-number-tray")
      street (v.fact "pond-walk")
      zaki (v.fact "zaki-ames")
      mika (v.fact "mika-north"))

(assert (= (scoop.one "owner") box.id))
(assert (= (scoop.one "kept-at") number-tray.id))
(assert (and (= (scoop.attribute "base") "wood")
             (scoop.allowed? "lend" zaki.id)
             (scoop.allowed? "shift" zaki.id)))
(assert (and (= (get zaki.fields "pronouns") "he")
             (= (get mika.fields "pronouns") "they")))
(assert (and (= (street.attribute "access") "open")
             (= (get box.fields "access") "staff")
             (= (get number-tray.fields "access") "staff")))

(setv entry-room street.id
      anchor-facts #("copper-key-box-number-tray-sorting-scoop"
                     "copper-key-box" "copper-key-box-number-tray"
                     "pond-walk" "zaki-ames" "mika-north")
      mat "pond-sort-mat"
      tray "pond-sort-tray"
      card "pond-sort-card"
      sleeve "pond-sort-sleeve"
      strip "pond-sort-strip"
      blue "pond-sort-blue"
      red "pond-sort-red")

(defn scoop-place [w]
  (at-item w scoop.id))

(defn pieces-place [w]
  (+ (at-item w blue) " " (at-item w red)))

(defn strip-state [w]
  (cond
    (in "read-strip" w.story)
      "The strip said blue before red. Mika folded it and has it now."
    (in "tap-tray" w.story)
      "The number strip is on the tray. Its writing is visible."
    True
      "The number strip is inside the paper sleeve; its writing isn't visible."))

(defn deadline-state [w]
  (cond
    (in "choose-time" w.story)
      "Zaki agreed that Mika could use the scoop until this small sort is done."
    (in "return-scoop" w.story)
      "Zaki took the scoop back to the Number Tray."
    (in "choose-return" w.story)
      "Zaki and Mika chose to return the scoop now, before the sort is done."
    (in "hear-deadline" w.story)
      "Zaki asked for the scoop back now, but he is willing to hear a different plan."
    True
      "Mika borrowed the scoop from Zaki. He is coming to ask for it back."))

(defn plan-state [w]
  (cond
    (in "choose-return" w.story)
      "The plan is to return the scoop and sort with the card."
    (in "choose-time" w.story)
      "The plan is to keep the scoop for this sort, with Zaki's agreement."
    True
      "No plan has been chosen."))

(setv story-type
 (connected-story
  "Mika's Blue Before Red"
  street.id
  "A small green scoop jumps in Mika's hand as Zaki calls, ‘I need that back!’ On a mat beside Pond Walk, two colored pieces rattle in a tray. Mika reaches to steady it, but the tray rocks toward a paper sleeve. Zaki is already at the edge of the mat, one hand out. Mika says, ‘Wait. I haven't finished.’"
  "Help Mika deal with the falling pieces and decide what to do about the borrowed scoop."
  {"card-end" #("card-sort" "The blue piece is in the tray and the red one rests on the card. Zaki has returned the scoop.")
   "scoop-end" #("scoop-sort" "The blue piece is in the tray and the red one rests on the mat. The scoop is still outside for the agreed sort.")}
  #(
   (Beat "tap-tray" "tap-tray" mika.id
    "You tap the tray to stop it rocking. That only tips it the other way: the blue and red pieces slide onto the mat, and a thin number strip slips out of the paper sleeve onto the tray. ‘Oh, that was worse,’ Mika says. They catch the scoop before it falls. Zaki closes his hand and waits while you look at the strip."
    "The attempt tipped the pieces out and exposed the strip."
    :reveal #(#(blue mat) #(red mat) #(strip tray))
    :pattern "tap the tray with ?thing")

   (Beat "read-strip" "read-strip" strip
    "The strip says ‘blue before red’ in small, clear writing. Before the breeze can lift it, Mika folds it and holds it in their hand. ‘I was going to keep that tucked away,’ they say. ‘Now we know which piece goes first.’ The writing is no longer on show; the two pieces are still on the mat."
    "The visitor read the strip before Mika folded it."
    :after #("tap-tray")
    :reveal #(#(strip mika.id))
    :pattern "read ?thing before it folds")

   (Beat "hear-deadline" "hear-deadline" zaki.id
    "Zaki points toward the Copper Key Box. ‘I said I'd have the scoop back by now. It belongs there, and I don't want to leave it out all afternoon.’ His voice is warm, but his hand stays open. Mika looks at the pieces. ‘I thought I'd be done already.’ Zaki says he can listen if they have another idea."
    "Zaki asked for the borrowed scoop back."
    :after #("read-strip")
    :pattern "ask ?thing when the scoop is due")

   (Beat "consider-sort" "consider-sort" mika.id
    "Mika crouches beside the mat. ‘I wanted the scoop because its round edge gets under the pieces without pushing them far. But the card is stiff enough to try.’ They touch neither piece. ‘We could return the scoop and use the card, or ask Zaki for a little more time. I'd rather finish than leave these in a pile.’"
    "Mika offered a card sort or a request for more time."
    :after #("hear-deadline")
    :pattern "discuss the pieces with ?thing")

   (Beat "set-card" "set-card" card
    "You slide the card across the mat until one edge is beside the red piece. It makes a dry, soft scrape. Mika bends closer. ‘That edge is lower than I thought. It could get under a piece, though it won't hold one the way the scoop does.’ Zaki watches the card rather than reaching for the scoop. Neither piece has moved."
    "The visitor placed the card beside the red piece."
    :after #("consider-sort")
    :pattern "slide ?thing beside the red piece")

   (Beat "choose-return" "choose-return" zaki.id
    "‘Let's get it back first,’ you say. Zaki nods, and Mika gives the green scoop a last look. ‘All right. We'll try the card.’ Zaki says he can take the scoop to the Number Tray himself and come straight back outside. Mika still holds it while he waits. The choice has not moved either piece or the scoop."
    "They chose to return the scoop before finishing."
    :after #("set-card")
    :group "scoop-plan"
    :pattern "choose the card plan with ?thing")

   (Beat "return-scoop" "return-scoop" zaki.id
    "Mika passes the scoop to Zaki. He carries it into the Copper Key Box and returns it to the Number Tray, then comes back out to the mat. ‘There. Now show me that card.’ Mika holds the folded strip close and points to the blue piece. The visitor stayed outside; the scoop is no longer on the street."
    "Zaki returned the scoop to the Number Tray."
    :after #("choose-return")
    :reveal #(#(scoop.id number-tray.id))
    :pattern "return the scoop with ?thing")

   (Beat "lift-red" "lift-red" card
    "You ease the card's edge under the red piece and lift it just enough to settle it on the card. The piece makes a little click. ‘That's one way to keep it apart,’ Mika says. They point to the blue piece, still on the mat. Zaki holds the card steady at one corner while you take your hand away."
    "The red piece moved from the mat onto the card."
    :after #("return-scoop")
    :reveal #(#(red card))
    :pattern "lift the red piece onto ?thing")

   (Beat "place-blue" "place-blue" mika.id
    "You guide the blue piece along the mat and into the tray. It catches for a moment on the tray's edge, then drops in with a small tap. Mika smiles. ‘Blue first in the tray, just as the strip said.’ The red piece remains on the card. Zaki lets go of the card, and it stays flat."
    "The blue piece moved from the mat into the tray."
    :after #("lift-red")
    :reveal #(#(blue tray))
    :pattern "guide the blue piece with ?thing")

   (Beat "card-end" "card-end" mika.id
    "Mika looks from the tray to the card. ‘I can keep them apart without the scoop after all. I'll leave the red one there until I need it.’ Zaki taps the edge of the mat, pleased that the card held. Mika tucks their hand close around the folded strip. A breeze lifts one corner of the card, but the piece stays on it."
    "Mika accepted the card as a place for the red piece."
    :after #("place-blue")
    :pattern "finish the card sort with ?thing")

   (Beat "choose-time" "choose-time" zaki.id
    "‘Could Mika have it until these two are sorted?’ you ask. Zaki looks at the mat, then at Mika. ‘Just this sort. I'll wait here and take it back afterward.’ Mika nods. ‘That's enough time.’ They keep holding the scoop; agreeing to a little more time has not put it down or moved either piece."
    "Zaki agreed to lend the scoop until this sort is done."
    :after #("set-card")
    :group "scoop-plan"
    :pattern "request a little more time from ?thing")

   (Beat "rest-scoop" "rest-scoop" mika.id
    "Mika lays the scoop in the tray, its green bowl up. Its wooden edge makes a quiet knock against the tray. ‘I was trying to hold it and read at the same time,’ they say. ‘That wasn't helping.’ Zaki leans down to see the pieces. The red and blue pieces remain on the mat beside the tray."
    "Mika placed the borrowed scoop in the tray."
    :after #("choose-time")
    :reveal #(#(scoop.id tray))
    :pattern "rest the scoop with ?thing")

   (Beat "sweep-blue" "sweep-blue" mika.id
    "Mika picks up the scoop from the tray and slides its round edge under the blue piece. At your signal they lift it into the tray, then set the scoop on the mat beside the red piece. The blue piece lands with a tap. ‘That was much easier,’ Mika says. Zaki watches the scoop and smiles at the sound."
    "Mika moved the blue piece into the tray and set the scoop on the mat."
    :after #("rest-scoop")
    :reveal #(#(blue tray) #(scoop.id mat))
    :pattern "sweep the blue piece with ?thing")

   (Beat "rest-again" "rest-again" zaki.id
    "Zaki lifts the scoop from the mat and lays it back in the tray beside the blue piece. ‘It's still yours to use for this sort,’ he tells Mika. They leave the red piece on the mat, apart from the blue. The card is close by, unused for lifting. Zaki keeps his hand near the tray but doesn't pick the scoop up again."
    "Zaki put the scoop back in the tray; the red piece stayed on the mat."
    :after #("sweep-blue")
    :reveal #(#(scoop.id tray))
    :pattern "settle the scoop with ?thing")

   (Beat "scoop-end" "scoop-end" mika.id
    "Mika points to the blue piece in the tray and the red one on the mat. ‘There. I can see both, and I didn't have to rush the blue one.’ Zaki says he'll wait while Mika finishes with the red piece. The scoop rests in the tray within reach. Mika gives him a quick smile and opens their free hand."
    "Mika finished separating the pieces with the borrowed scoop nearby."
    :after #("rest-again")
    :pattern "finish the scoop sort with ?thing")

   (Beat "ask-witness" "ask-witness" mika.id
    "‘I saw the sleeve open when the tray tipped,’ Mika says. ‘The strip came out, but I didn't see the writing until you read it.’ They hold their folded strip up without opening it. ‘I thought the tap would stop the tray too. I was wrong about that.’ Their voice is quiet, with a small laugh at the end."
    "Mika described what they saw when the tray tipped."
    :after #("read-strip")
    :pattern "ask ?thing what they saw")

   (Beat "ask-scoop" "ask-scoop" zaki.id
    "Zaki holds his hands a short distance apart. ‘It's a small wooden scoop, green with gray trim. The edge is round, and it's light in the hand.’ He smiles. ‘That shape is why Mika asked for it. It belongs to the Copper Key Box, though, so I don't want the loan to be forgotten.’"
    "Zaki described the scoop and its owner."
    :after #("hear-deadline")
    :pattern "ask ?thing about the green scoop")

   (Beat "ask-order" "ask-order" mika.id
    "Mika touches the folded strip through their fingers. ‘Blue before red is the order I wrote down. I wanted to be able to see the two pieces apart, not have them mixed together again.’ They glance toward you. ‘Thank you for reading it. I can remember the words now without opening the strip for every move.’"
    "Mika explained the order on their strip."
    :after #("read-strip")
    :pattern "ask ?thing about the order")

   (Beat "ask-return" "ask-return" zaki.id
    "‘The Number Tray has a high shelf for it,’ Zaki says. He points toward the Copper Key Box. ‘I can take it back myself. You don't need to come inside with me.’ He rubs a thumb over his palm. ‘I lent it because Mika had a use for it, not because I wanted them to lose their work.’"
    "Zaki explained where he can return the scoop."
    :after #("hear-deadline")
    :pattern "ask ?thing where the scoop belongs")

   (Beat "ask-card" "ask-card" mika.id
    "Mika runs a finger along the card's edge. ‘It isn't a scoop. If we lift too fast, a piece could slide right off. But it can hold the red piece apart from the blue one if we keep it flat.’ They tilt their head. ‘A slow card might be better than no plan at all.’"
    "Mika considered how the card could hold a piece."
    :after #("set-card")
    :pattern "ask ?thing about the card")

   (Beat "ask-wish" "ask-wish" zaki.id
    "Zaki looks at Mika and then at you. ‘I want the scoop back where it belongs, and I want to know when that's going to happen. Mika wants to finish their sort. Those aren't quite the same thing.’ He lifts his shoulders a little. ‘A few clear words between us might help more than both of us reaching at once.’"
    "Zaki explained what he wants from the loan."
    :after #("consider-sort")
    :pattern "ask ?thing what matters to him")
   )
  :rooms [street.id box.id number-tray.id]
  :closed [box.id number-tray.id]
  :cast {zaki.id street.id mika.id street.id}
  :props {scoop.id mika.id
          mat street.id
          tray mat
          card mat
          sleeve mat
          strip sleeve
          blue tray
          red tray}
  :local {
    mat (Entity "feature" "the sorting mat" #("mat")
          "A small mat spread beside the public path.")
    tray (Entity "feature" "the sorting tray" #("tray")
           "A shallow tray on the mat, with room for the colored pieces.")
    card (Entity "feature" "the stiff card" #("card")
           "A plain, stiff card with a thin edge.")
    sleeve (Entity "feature" "the paper sleeve" #("sleeve")
             "A paper sleeve for a small strip.")
    strip (Entity "feature" "the number strip" #("strip")
            "A thin strip of paper. It says blue before red.")
    blue (Entity "feature" "the blue piece" #("blue piece")
           "A small blue piece for Mika's sort.")
    red (Entity "feature" "the red piece" #("red piece")
          "A small red piece for Mika's sort.")}
  :fixtures [scoop.id mat tray card sleeve strip blue red]
  :open-holders {mat "on" tray "in" card "on"}
  :aliases {zaki.id #("zaki") mika.id #("mika") scoop.id #("scoop")}
  :answers {"where is the scoop" scoop-place
            "where are the pieces" pieces-place
            "what did the strip show" strip-state
            "when is the scoop due" deadline-state
            "which plan is chosen" plan-state}
  :village v))

(setv common #("tap the tray with mika"
               "read number strip before it folds"
               "ask zaki when the scoop is due"
               "discuss the pieces with mika"
               "slide card beside the red piece")
      card-route #("choose the card plan with zaki"
                   "return the scoop with zaki"
                   "lift the red piece onto card"
                   "guide the blue piece with mika"
                   "finish the card sort with mika")
      scoop-route #("request a little more time from zaki"
                    "rest the scoop with mika"
                    "sweep the blue piece with mika"
                    "settle the scoop with zaki"
                    "finish the scoop sort with mika")
      questions #("where is the scoop"
                  "where are the pieces"
                  "what did the strip show"
                  "when is the scoop due"
                  "which plan is chosen")
      extra #("ask mika what they saw"
              "ask zaki about the green scoop"
              "ask mika about the order"
              "ask zaki where the scoop belongs"
              "ask mika about the card"
              "ask zaki what matters to him"))

(setv walkthroughs
 {"card-end" (+ common card-route)
  "scoop-end" (+ common scoop-route)})

(setv optional-walkthroughs
 {"card-end" (+ common extra questions
                #("choose the card plan with zaki"
                  "return the scoop with zaki")
                questions
                #("lift the red piece onto card"
                  "guide the blue piece with mika")
                questions
                #("finish the card sort with mika"))
  "scoop-end" (+ common questions
                 #("request a little more time from zaki"
                   "rest the scoop with mika"
                   "sweep the blue piece with mika"
                   "settle the scoop with zaki")
                 extra questions
                 #("finish the scoop sort with mika"))})
