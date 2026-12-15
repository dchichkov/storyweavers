"Two Views of Tess's Arrow."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      home (v.fact "birchfield-29-birch-walk")
      street (v.fact "birch-walk")
      tess (v.fact "tess-lark")
      noel (v.fact "noel-kim")
      near-mark "lark-sight-near-mark"
      side-mark "lark-sight-side-mark"
      stand "lark-sight-first-stand"
      side-stand "lark-sight-side-stand"
      tray "lark-sight-tray"
      frame "lark-sight-frame"
      card "lark-sight-card"
      strip "lark-sight-strip"
      corner "lark-sight-corner"
      chalk "lark-sight-chalk-arrow")

(assert (and (= (get home.fields "access") "family")
             (in tess.id (home.targets "residents"))))
(assert (and (= (get tess.fields "pronouns") "she")
             (= (get noel.fields "pronouns") "he")))
(assert (= (street.attribute "access") "open"))
(assert (in noel.id (tess.targets "neighbor")))
(assert (in "kite-rise" (street.targets "joins")))

(setv entry-room street.id
      anchor-facts #("birchfield-29-birch-walk" "birch-walk"
                     "tess-lark" "noel-kim" "kite-rise"))

(defn frame-place [w]
  (at-item w frame))

(defn card-place [w]
  (at-item w card))

(defn strip-place [w]
  (at-item w strip))

(defn noel-view [w]
  (cond
    (in "side-view" w.story)
    "At the first mark Noel thought the white strip met the house trim and that the arrow led to the door. From the side he saw a gap between strip and trim; he could not yet read the covered tip."
    (in "first-guess" w.story)
    "From the first mark Noel thought the white strip met the house trim and that the arrow led to the door. He has not checked from the side yet."
    True
    "Noel has not yet made his guess through the frame."))

(defn plan-state [w]
  (cond
    (in "peel-choice" w.story)
    "Tess chose to lift the white strip. Her choice alone did not move it."
    (in "slide-choice" w.story)
    "Tess chose to move the card to the side stand. Her choice alone did not move it."
    (in "options" w.story)
    "Tess has offered two ways to make the arrow readable; she has not chosen one."
    True
    "Tess has not yet offered a choice about the card."))

(defn tip-state [w]
  (cond
    (in "peel-strip" w.story)
    "A red corner was torn off the card with the strip. The corner is still stuck to the strip."
    True
    "The red corner is still part of the card. The strip has not been lifted."))

(setv story-type
 (connected-story
  "Two Views of Tess's Arrow"
  street.id
  "A gust lifts a white strip into an arch, and Noel points straight at Tess's front door. ‘That way?’ he asks. Tess looks up from a card on a stand beside the public walk. ‘I meant the other way.’ Through Noel's little viewing frame the strip seems to run into the white trim of 29 Birch Walk, and the red arrow on the card is hard to read. Tess wants a clear arrow outside; Noel wants to know where to point a visitor without sending anyone up the wrong path."
  "Change the view, find why the arrow is hard to read, and help Tess make it useful."
  {"peel-end" #("arrow-with-chalk" "The torn red corner stays on the strip in the tray. A chalk arrow on the stand gives the direction instead.")
   "slide-end" #("arrow-in-place" "The card and its white strip stay together on the side stand, where the red tip can be read from the first mark.")}

  #((Beat "first-guess" "guess-arrow" noel.id
     "Noel bends to the frame at the near chalk mark. ‘The white line goes right to the house, doesn't it? Then the red arrow must point at the door.’ He points, but Tess catches his sleeve before he takes a step. ‘That isn't what I drew.’ He looks again and shakes his head. From here he cannot make out the red tip, so his first attempt fails."
     "Noel guessed the wrong direction from the first view."
     :pattern "guess the arrow with ?thing")

    (Beat "test-first" "test-first" tess.id
     "Tess taps the stand, and the card gives a small rattle. The white strip lifts in the air and settles back into its little arch. ‘I put that strip on to hold the card while I worked,’ she says. ‘I didn't mean it to be part of the arrow.’ Noel watches from the mark. The tap has not made the red tip any easier for him to read."
     "Tess showed that tapping the stand did not settle the view."
     :after #("first-guess") :pattern "test the stand with ?thing")

    (Beat "shift-frame" "shift-frame" tess.id
     "You lift Noel's light frame from the near chalk mark and set it on the side mark, a few steps along the paved walk. Tess holds the stand steady while you move. ‘Keep the card where it is for now,’ she says. Through the frame, the white strip is no longer in line with the white trim. There is a clear gap between the card and the house."
     "The viewing frame moved from the near mark to the side mark."
     :after #("test-first") :reveal #(#(frame side-mark))
     :pattern "shift the frame with ?thing")

    (Beat "side-view" "check-side" noel.id
     "Noel crouches at the side mark. ‘Oh. I joined two things that aren't joined at all.’ He can see the arch of white paper in front of the house, with air between it and the trim. He still cannot see the red tip under the arch from this angle. Tess smiles. ‘Your finger got to my door before your eyes got to the end of the arrow.’"
     "Noel saw the gap and took back his first guess."
     :after #("shift-frame") :pattern "check the side view with ?thing")

    (Beat "options" "weigh-options" tess.id
     "Tess holds one finger near the strip without touching it. ‘We could lift the strip and reveal the tip. I used a little glue at the far end, though, and it may hold fast.’ She points to a second low stand. ‘Or we could move the whole card there and look from the first mark again. The strip would stay on.’ She waits for you to help her decide."
     "Tess offered lifting the strip or moving the whole card."
     :after #("side-view") :pattern "weigh the two ways with ?thing")

    (Beat "peel-choice" "choose-peel" tess.id
     "‘Let's lift it,’ Tess says when you point to the strip. ‘I want the arrow clear without asking everyone to find a particular place to stand.’ Noel puts the shallow tray close by for the loose paper. Tess studies the edge of the strip and offers you the dry end. The card, strip and frame are all still where they were; choosing has not lifted anything."
     "Tess chose to lift the strip; nothing moved at the choice."
     :after #("options") :group "arrow-choice"
     :pattern "choose the strip with ?thing")

    (Beat "peel-strip" "peel-strip" tess.id
     "You lift the dry end slowly while Tess holds the card. For a moment the strip comes free. Then the glue catches: a red corner tears away with a sharp little tearing sound. You lay the strip in the tray, the red piece still stuck to it. The arrow on the card has lost its tip. ‘Oh,’ Tess says. ‘I thought that glue would let go first.’"
     "The strip came off in the tray, taking the red corner with it."
     :after #("peel-choice") :reveal #(#(strip tray) #(corner strip))
     :pattern "lift the white strip with ?thing")

    (Beat "tear-view" "study-tear" noel.id
     "Noel leans over the tray, then looks back at the card. ‘That little red bit is the point I was trying to find.’ He does not pull it from the glue. On the card, the red line ends in a ragged white edge; it no longer gives a clear direction by itself. Tess turns the stand a little toward him and agrees that they need another way to show the point."
     "Noel saw the red corner on the strip and the torn edge on the card."
     :after #("peel-strip") :pattern "study the torn edge with ?thing")

    (Beat "chalk-arrow" "chalk-arrow" tess.id
     "Tess offers you a piece of chalk. You draw an arrow to show the new direction on the top of the first stand, beside the torn card, with its point along the public walk. The chalk makes a dry scrape against the wood. Noel follows the new point with his finger. ‘Along the walk, not up the path.’ Tess leaves the card where it is and puts the chalk back in her pocket."
     "A chalk arrow now points along the walk beside the torn card."
     :after #("tear-view") :reveal #(#(chalk stand))
     :pattern "draw the new arrow with ?thing")

    (Beat "peel-end" "finish-chalk" noel.id
     "Noel stands at the near mark and follows the chalk point with his eyes. This time he points along the walk. ‘I'd have sent someone to your door,’ he says. ‘Now I'd send them past it.’ Tess looks at the red corner in the tray. ‘I'll mend the card later. For now, that arrow does the work.’ She gives your chalk line a quick nod."
     "The chalk arrow gives the direction while the card remains torn."
     :after #("chalk-arrow") :pattern "finish the chalk view with ?thing")

    (Beat "slide-choice" "choose-slide" tess.id
     "‘Let's keep the strip on and move the card,’ Tess says when you point to the second stand. ‘I would rather not pull at that glue.’ Noel looks between the two stands and offers to keep the frame steady when it is needed. Tess clears her hands for the card. Nothing has moved yet: the frame remains at the side mark and the card remains on the first stand."
     "Tess chose to move the card; nothing moved at the choice."
     :after #("options") :group "arrow-choice"
     :pattern "choose the other stand with ?thing")

    (Beat "slide-card" "slide-card" tess.id
     "You lift the card by its bare edges and set it on the side stand, turning it as Tess shows you. The white strip travels with it, still curved over the red point. From the side mark you can see the arch, but the card is turned away from you. Tess lets go only when it rests flat. The first stand is left clear; no paper has been pulled off."
     "The card and its attached strip moved to the side stand."
     :after #("slide-choice") :reveal #(#(card side-stand))
     :pattern "move the card with ?thing")

    (Beat "return-frame" "return-frame" noel.id
     "You carry the frame back to the near chalk mark. Noel steadies its bottom edge on the mark while you set it down. The side stand is farther along the walk than the first one, and the card faces the frame at a new angle. ‘Don't tell me yet,’ he says, closing one eye. Tess keeps her hands away from the strip and waits for his answer."
     "The viewing frame returned to the near mark."
     :after #("slide-card") :reveal #(#(frame near-mark))
     :pattern "return the frame with ?thing")

    (Beat "read-new-view" "read-new-view" noel.id
     "Noel looks through the frame. From here he can see under the raised side of the strip: the red point runs along the walk, away from Tess's front path. He points that way, then steps aside so you can look too. ‘There it is. I was so sure about the door.’ Tess laughs softly. The strip still holds, and the red point is whole."
     "Noel read the intact red point from the near mark."
     :after #("return-frame") :pattern "read the new view with ?thing")

    (Beat "slide-end" "finish-side" tess.id
     "Tess checks that the card rests flat on the side stand. She leaves the white strip attached rather than testing the glue. Noel points along the walk once more, without looking toward the door first. ‘That's the way I meant,’ she says. The near frame, the card and its red point remain in their new arrangement, with the first stand empty beside them."
     "The intact card remains on the side stand with its strip attached."
     :after #("read-new-view") :pattern "finish the side stand with ?thing")

    (Beat "why-card" "ask-card" tess.id
     "‘I made the arrow for a visitor meeting me out here,’ Tess says. ‘The walk is long enough for us to miss each other, and I wanted the point to be easy to see.’ She runs a finger along the edge of her sleeve. ‘A line can look straight while I'm working close to it. I should have stood back before asking Noel what he saw.’"
     "Tess explained why she made the arrow."
     :pattern "ask ?thing why she made the card")

    (Beat "noel-wish" "ask-direction" noel.id
     "Noel raises and lowers his shoulders a little. ‘I like knowing which way to point before somebody asks. A quick answer is useful only if it sends them to the right place.’ He looks down the paved walk, then back toward Tess. ‘She asked me what the arrow said, not whether I could guess what she wanted it to say. I ought to have noticed the difference.’"
     "Noel explained why he wants a readable direction."
     :after #("first-guess") :pattern "ask ?thing about the direction")

    (Beat "trim-memory" "recall-trim" noel.id
     "‘At the first mark, the white parts looked like one long line to me,’ Noel says. He holds two fingers apart. ‘I didn't see the space between the paper and the house until we changed the view.’ He is careful to call that his earlier view, not a claim about what the card looks like from wherever the frame happens to be now."
     "Noel described his earlier mistake without claiming a current view."
     :after #("side-view") :pattern "recall the white line with ?thing")

    (Beat "gum-story" "ask-gum" tess.id
     "Tess pinches her finger and thumb together. ‘Only a little glue, at the far end. I wanted the strip to hold while I worked, but I didn't test how tightly it had caught.’ She looks at you rather than reaching for the card. ‘A small bit can hold more than you expect. If you need to know what happened to it, look at the strip rather than taking my guess for it.’"
     "Tess described how she used the glue."
     :after #("options") :pattern "ask ?thing about the gum")

    (Beat "house-detail" "ask-house" tess.id
     "Tess glances toward the wide window of her brick home. Its white trim is bright against the wall, though the light on the walk is soft. ‘I see that trim every day,’ she says. ‘I still didn't think about it joining the paper from a distance.’ She stays on the public walk with you; there is no need to go up her front path to compare the views."
     "Tess noticed how the trim on her home contributed to the first view."
     :after #("side-view") :pattern "ask ?thing about the trim")

    (Beat "frame-detail" "ask-frame" noel.id
     "Noel lifts his hands to show the size of the frame without touching it. ‘I use it to keep my eye in one place. If I just turn my head, I can forget how much I moved.’ He smiles at Tess. ‘It didn't stop me guessing, though.’ The two chalk marks give him places to set the frame down; neither mark changes the arrow by itself."
     "Noel explained what the frame and chalk marks are for."
     :after #("first-guess") :pattern "ask ?thing about the frame"))

  :rooms [street.id "kite-rise" home.id]
  :closed [home.id]
  :cast {tess.id street.id noel.id street.id}
  :props {near-mark street.id side-mark street.id
          stand street.id side-stand street.id tray street.id
          frame near-mark card stand strip card corner None chalk None}
  :local
  {near-mark (Entity "feature" "near chalk mark" #("near mark")
               "A small chalk mark on the paved walk, near the first stand.")
   side-mark (Entity "feature" "side chalk mark" #("side mark")
               "A small chalk mark a few steps along the paved walk.")
   stand (Entity "feature" "first stand" #("first stand")
           "A low wooden stand beside the public walk.")
   side-stand (Entity "feature" "side stand" #("side stand")
                "A second low stand, a little farther along the walk.")
   tray (Entity "feature" "paper tray" #("tray")
          "A shallow tray for loose paper.")
   frame (Entity "item" "viewing frame" #("frame")
           "A light frame with an open center, used to hold a view in one place.")
   card (Entity "item" "arrow card" #("card")
          "Tess's card has a red arrow and a white paper strip.")
   strip (Entity "item" "white strip" #("strip")
           "A narrow white paper strip with glue at one end.")
   corner (Entity "item" "red corner" #("corner")
            "A small red piece torn from the arrow card.")
   chalk (Entity "feature" "chalk arrow" #("chalk arrow")
           "A chalk arrow points along the public walk.")}
  :fixtures [near-mark side-mark stand side-stand tray frame card strip corner chalk]
  :open-holders {near-mark "on" side-mark "on" stand "on" side-stand "on"
                 tray "in" card "on" strip "on"}
  :aliases {tess.id #("tess") noel.id #("noel")}
  :details {street.id "The paved walk passes Tess's brick home. Two chalk marks and two low stands are set out beside the path."}
  :answers {"where is the viewing frame" frame-place
            "where is the arrow card" card-place
            "where is the white strip" strip-place
            "what did noel see" noel-view
            "what is the plan" plan-state
            "what happened to the red tip" tip-state}
  :village v))

(setv common
 #("guess the arrow with noel"
   "what did noel see"
   "test the stand with tess"
   "where is the viewing frame"
   "shift the frame with tess"
   "where is the viewing frame"
   "check the side view with noel"
   "what did noel see"
   "weigh the two ways with tess"
   "what is the plan"))

(setv walkthroughs
 {"peel-end"
  (+ common
   #("choose the strip with tess"
     "what is the plan"
     "where is the white strip"
     "what happened to the red tip"
     "lift the white strip with tess"
     "where is the white strip"
     "what happened to the red tip"
     "study the torn edge with noel"
     "draw the new arrow with tess"
     "finish the chalk view with noel"))
  "slide-end"
  (+ common
   #("choose the other stand with tess"
     "what is the plan"
     "where is the arrow card"
     "move the card with tess"
     "where is the arrow card"
     "where is the viewing frame"
     "return the frame with noel"
     "where is the viewing frame"
     "read the new view with noel"
     "finish the side stand with tess"))})

(setv optional-walkthroughs
 {"peel-end"
  (+ common
   #("ask tess why she made the card"
     "ask noel about the direction"
     "recall the white line with noel"
     "ask tess about the gum"
     "ask tess about the trim"
     "ask noel about the frame"
     "choose the strip with tess"
     "what is the plan"
     "where is the white strip"
     "what happened to the red tip"
     "lift the white strip with tess"
     "where is the white strip"
     "what happened to the red tip"
     "study the torn edge with noel"
     "draw the new arrow with tess"
     "finish the chalk view with noel"))
  "slide-end"
  (+ common
   #("choose the other stand with tess"
     "what is the plan"
     "where is the arrow card"
     "move the card with tess"
     "where is the arrow card"
     "where is the viewing frame"
     "return the frame with noel"
     "where is the viewing frame"
     "read the new view with noel"
     "ask tess why she made the card"
     "ask noel about the direction"
     "recall the white line with noel"
     "ask tess about the gum"
     "ask tess about the trim"
     "ask noel about the frame"
     "finish the side stand with tess"))})
