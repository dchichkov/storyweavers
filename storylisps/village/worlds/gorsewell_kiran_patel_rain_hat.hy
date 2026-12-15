"One gray seam and a choice on Well Steps."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      hat (v.fact "kiran-patel-rain-hat")
      kiran (v.fact "kiran-patel")
      meera (v.fact "meera-patel")
      usha (v.fact "usha-patel")
      home (v.fact "gorsewell-23-well-steps")
      street (v.fact "well-steps")
      tray "gray-seam-tray"
      board "gray-seam-board"
      strip "gray-seam-label-strip"
      pencil "gray-seam-pencil"
      envelope "gray-seam-envelope"
      sketch "gray-seam-sketch")

(assert (and (= (hat.attribute "base") "nylon")
             (= (hat.one "owner") kiran.id)))
(assert (and (hat.allowed? "shift" kiran.id)
             (hat.allowed? "take" kiran.id)))
(assert (and (= (get kiran.fields "pronouns") "they")
             (= (get meera.fields "pronouns") "she")
             (= (get usha.fields "pronouns") "she")))
(assert (and (= (get home.fields "access") "family")
             (= (hat.one "kept-at") home.id)))
(assert (in street.id (home.targets "street")))

(setv entry-room street.id
      anchor-facts #("kiran-patel-rain-hat" "kiran-patel" "meera-patel"
                     "usha-patel" "gorsewell-23-well-steps" "well-steps"))

(defn hat-place [w]
  (at-item w hat.id))

(defn strip-place [w]
  (at-item w strip))

(defn seam-state [w]
  (cond
    (in "fix-end" w.story)
      "The strip covers the split. Kiran has the hat, so the seam isn't available for ordinary inspection."
    (in "press-strip" w.story)
      "The strip covers the split while the hat rests on the tray. The original edges aren't visible."
    (in "board-hat" w.story)
      "The split is uncovered on the board. The small crossing threads can still be seen."
    (in "set-hat" w.story)
      "The split is uncovered on the tray. The little crossing threads are still there."
    True
      "Kiran has the hat. They noticed a split at its seam, but haven't set it out for a closer look."))

(defn choice-state [w]
  (cond
    (in "choose-fix" w.story)
      "Kiran chose the strip repair rather than keeping the seam uncovered."
    (in "choose-keep" w.story)
      "Kiran chose to keep the seam uncovered rather than press the strip over it."
    True
      "Kiran hasn't chosen between the strip repair and keeping the seam uncovered."))

(defn label-state [w]
  (cond
    (in "label-sketch" w.story)
      "Meera used the strip to label the sketch; it is on the board."
    (in "press-strip" w.story)
      "The strip is on the hat. It is no longer available to label Meera's sketch."
    True
      "The strip is on the tray. It hasn't been used on the hat or the sketch."))

(defn sketch-state [w]
  (cond
    (in "label-sketch" w.story)
      "The sketch and its label are on the board beside the uncovered hat."
    (in "draw-seam" w.story)
      "The sketch is on the board, but it doesn't have a label yet."
    True
      "No sketch has been made."))

(defn first-try [w]
  (if (in "try-seam" w.story)
    "Kiran tried holding the edges together with their fingers. The edges opened again when they let go."
    "Kiran hasn't yet tried holding the split edges together."))

(setv story-type
 (connected-story
  "Kiran and the Gray Seam" street.id
  "A gray hat gives a small ripping sound in Kiran's hands. A thread has caught on the edge of a tray as they came out onto Well Steps, and a short split now shows at the seam. Kiran wants their rain hat back. Meera wants to see just how it opened. Usha sets a board and a tray down on the paved walk, where all three can work outside."
  "Help Kiran decide what to do with the split, then carry out their choice."
  {"fix-end" #("hat-with-strip" "Kiran has their hat. The strip is on it, and the original seam is covered.")
   "keep-end" #("seam-kept-visible" "The hat and Meera's labelled sketch remain on the board with the split uncovered.")}
  #(
   (Beat "try-seam" "try-seam" kiran.id
    "Kiran pinches the split between a finger and thumb. ‘There. No, wait.’ The edges meet for a moment, then open again as soon as they let go. Their quick smile disappears. Meera leans closer, but Kiran draws the hat back before she can touch it. Usha says, ‘Let's have a good look before we press anything on it.’"
    "Kiran tried to close the seam by hand; the edges opened again."
    :pattern "try to close the seam with ?thing")

   (Beat "set-hat" "set-hat" kiran.id
    "You hold the tray steady while Kiran lays their hat on it, split side up. The gray nylon is light, and the round edge tips against the side of the tray with a soft tap. Meera bends down without taking it. ‘There's a thread across the gap,’ she says. Kiran keeps one hand near the tray and asks her not to pull it."
    "Kiran placed the hat on the tray."
    :after #("try-seam") :reveal #(#(hat.id tray))
    :pattern "steady the tray for ?thing")

   (Beat "shade-seam" "shade-seam" meera.id
    "Meera asks you to hold your hand between the light and the hat. In the shade, two tiny threads show across the opening, one straight and one bent back. ‘I thought there was only one,’ she says. You move your hand, and the threads are harder to see again. Kiran wants to know whether either thread can hold the edges together."
    "The visitor shaded the seam, and Meera saw two crossing threads."
    :after #("set-hat") :pattern "shade the seam for ?thing")

   (Beat "test-edges" "test-edges" kiran.id
    "Kiran presses the nylon beside the gap, taking care not to tug the threads. The edges come together, but the bent thread doesn't pull them shut. When Kiran lifts their finger, the gap opens again. ‘So that's not a stitch I can just push back,’ they say. Meera points out which thread bent back; she doesn't claim to know which broke first."
    "Kiran tested the edges; the bent thread did not close the gap."
    :after #("shade-seam") :pattern "test the edges with ?thing")

   (Beat "weigh-plans" "weigh-plans" usha.id
    "Usha turns a narrow strip of paper on the tray. One side is sticky. ‘We could press this across the gap now,’ she says. ‘Or leave the seam as it is and draw what we can see.’ Kiran likes the sound of a quick repair. Meera wants the open seam for her drawing. Usha lets the strip rest without touching the hat."
    "Usha offered a strip repair or an uncovered seam and drawing."
    :after #("test-edges") :pattern "weigh the plans with ?thing")

   (Beat "notice-strip" "notice-strip" meera.id
    "You point to the strip's plain side. Meera picks up the pencil and holds it above the paper. ‘This would make a good label for a drawing,’ she says, then puts the pencil back. ‘I think there's another strip in my envelope, though.’ Kiran studies the hat. Neither the label strip nor the hat has moved from the tray."
    "Meera noticed the strip could label a drawing and thought she had another."
    :after #("weigh-plans") :pattern "point out the strip to ?thing")

   (Beat "choose-fix" "choose-fix" kiran.id
    "Kiran looks from the gap to the strip. ‘I want to try the repair now,’ they say. ‘I don't want that loose edge catching again.’ Meera asks whether the strip will cover the threads. Usha says it will. Kiran nods, but doesn't touch either thing yet; the hat and strip are still separate on the tray."
    "Kiran chose the strip repair; nothing was moved by the choice."
    :after #("notice-strip") :group "seam-choice"
    :pattern "choose the strip with ?thing")

   (Beat "press-strip" "press-strip" kiran.id
    "You hold the tray steady again. Kiran brings the edges together, then presses the sticky strip across the split. The gray paper lies over both little threads. Kiran rubs it once with a fingertip; the edges stay together when they lift their hand. ‘It holds for now,’ Usha says. The strip is on the hat, and the old crossing is hidden."
    "Kiran pressed the strip over the split."
    :after #("choose-fix") :reveal #(#(strip hat.id))
    :pattern "press the strip with ?thing")

   (Beat "empty-envelope" "empty-envelope" meera.id
    "Meera opens her envelope to find the other label. She turns it over and shakes it; only a little paper dust falls out. ‘Oh. I used the last one on the boat drawing,’ she says. She had been sure another was there. Now she has no strip for this sketch, and the one on the hat covers the very threads she wanted to draw."
    "Meera found no second label in her envelope."
    :after #("press-strip") :pattern "search the envelope with ?thing")

   (Beat "bend-brim" "bend-brim" kiran.id
    "Kiran gently bends the round edge of the hat, watching the strip. It stays in place through that small movement. ‘I can use it for now,’ they say, then glance at Meera. ‘I'm sorry about the label.’ She lifts her shoulders and lets them fall, though she keeps looking at the covered seam. Usha says the little bend is useful to see; it isn't a test in rain."
    "Kiran bent the edge once; the strip stayed in place."
    :after #("empty-envelope") :pattern "bend the brim with ?thing")

   (Beat "fix-end" "hand-back" kiran.id
    "Kiran lifts the hat from the tray and holds it against their coat. The tray gives a little scrape as the weight comes off. Meera closes her empty envelope and asks Kiran to tell her if the strip comes loose. ‘I will,’ they say. They have the quick repair they wanted, but the crossing threads are covered and the label is used."
    "Kiran took their repaired hat from the tray."
    :after #("bend-brim") :reveal #(#(hat.id kiran.id))
    :pattern "return the hat to ?thing")

   (Beat "choose-keep" "choose-keep" kiran.id
    "Kiran looks at the strip, then at the two threads. ‘Let's keep it open,’ they say. ‘I want to know what Meera can see before we cover it.’ She smiles and reaches for the pencil, but waits for a place to draw. The choice hasn't moved the hat or the strip; both remain on the tray."
    "Kiran chose to keep the seam uncovered; nothing was moved by the choice."
    :after #("notice-strip") :group "seam-choice"
    :pattern "choose the open seam with ?thing")

   (Beat "board-hat" "board-hat" kiran.id
    "You hold the board level while Kiran lifts the hat from the tray and sets it on the board, split side up. There is room beside it for a drawing. The hat rocks once on its round edge and settles. Meera leans close enough to see the bent thread without putting her hand on it. The label strip stays on the tray."
    "Kiran moved the uncovered hat onto the board."
    :after #("choose-keep") :reveal #(#(hat.id board))
    :pattern "hold the board for ?thing")

   (Beat "draw-seam" "draw-seam" meera.id
    "Meera gives you the pencil and asks you to draw the two edges as you see them. You make a gap, a straight line and a small bent line on a sheet, then lay the sketch beside the hat on the board. ‘That one crosses farther than mine would have,’ she says. She checks the real seam again before agreeing with your line."
    "The visitor drew the visible seam and placed the sketch on the board."
    :after #("board-hat") :reveal #(#(sketch board))
    :pattern "draw the seam for ?thing")

   (Beat "label-sketch" "label-sketch" meera.id
    "Meera writes ‘hat seam’ on the plain side of the strip. You lift the sketch while she presses the strip onto the board just below it. The label is not on the hat, so the gap and both threads remain visible. ‘Now I won't mix this up with my boat drawing,’ she says. Kiran reads the words over her shoulder."
    "Meera labelled the sketch with the strip on the board."
    :after #("draw-seam") :reveal #(#(strip board))
    :pattern "label the drawing with ?thing")

   (Beat "keep-end" "leave-board" kiran.id
    "Kiran puts a finger beside the drawing, not on the hat. ‘This bent line is the one I couldn't push back,’ they say. Meera follows it with her eyes to the real seam. Usha leaves the board where everyone can see it. Kiran's hat is still open at the seam, but the drawing and label stay beside the evidence they used."
    "Kiran left the uncovered hat and labelled drawing on the board."
    :after #("label-sketch") :pattern "leave the board with ?thing")

   (Beat "kiran-wish" "hear-wish" kiran.id
    "‘I like that hat,’ Kiran says. ‘It sits down over my hair instead of blowing up at the edge.’ They tap their own head to show you, not the hat. ‘When I heard it split, I thought I'd made a great big hole. It was smaller than that, but I still wanted it to stop catching on things.’"
    "Kiran explained why the split worried them."
    :after #("set-hat") :pattern "hear the hat story from ?thing")

   (Beat "meera-lines" "hear-lines" meera.id
    "Meera holds up two fingers. ‘A line in a drawing can mean a thread or a gap. I'd have to say which.’ She brings her fingers together and then separates them. ‘And if I can't see where a thread begins, I shouldn't draw the rest as if I can.’ She grins. ‘My boat drawing has far too many lines like that.’"
    "Meera explained how she would distinguish a thread from a gap."
    :after #("shade-seam") :pattern "hear about lines from ?thing")

   (Beat "usha-touch" "hear-touch" usha.id
    "Usha rubs a thumb against a finger. ‘A sticky strip can hold two edges for a while, but pressing it down also hides what is under it. A small bend is one thing to try; rain would be a different test.’ She says this quietly, without reaching for the hat. ‘Kiran gets to choose what happens to it.’"
    "Usha described what a strip can hide and what a bend can show."
    :after #("weigh-plans") :pattern "hear about the strip from ?thing")

   (Beat "kiran-catching" "hear-catching" kiran.id
    "Kiran points back toward the tray edge. ‘I felt the little pull before I heard it. I kept walking for a step because I thought the hat was only brushing the tray.’ They stop and make a face. ‘That was when it split. I didn't see the thread until after I stopped, so I can't say exactly how it caught.’"
    "Kiran recalled the pull and the split without claiming to have seen the catch."
    :after #("try-seam") :pattern "hear about the catch from ?thing")

   (Beat "meera-light" "hear-light" meera.id
    "Meera makes a little roof with her hand. ‘When you shaded it, the bent thread showed up. In the light I had missed it.’ She lowers her hand again. ‘That doesn't tell us what happened first. It just means there was more there than I saw at first.’ Usha asks her to keep the pencil ready, and Meera smiles at that."
    "Meera distinguished what the shade showed from what she could not know."
    :after #("shade-seam") :pattern "hear about the shade from ?thing")
  )
  :rooms [street.id home.id]
  :closed [home.id]
  :cast {kiran.id street.id meera.id street.id usha.id street.id}
  :props {hat.id kiran.id tray street.id board street.id strip tray
          pencil tray envelope street.id sketch None}
  :local {
    tray (Entity "feature" "the small tray" #("tray")
      "A small tray with a raised edge.")
    board (Entity "feature" "the flat board" #("board")
      "A flat board with room for a hat and a drawing.")
    strip (Entity "feature" "the label strip" #("strip" "label")
      "A narrow paper strip, plain on one side and sticky on the other.")
    pencil (Entity "feature" "the short pencil" #("pencil")
      "A short pencil with a dark point.")
    envelope (Entity "feature" "Meera's envelope" #("envelope")
      "A paper envelope with a folded flap.")
    sketch (Entity "feature" "the seam sketch" #("sketch" "drawing")
      "A drawing of a gap and two small lines.")
  }
  :fixtures [hat.id tray board strip pencil envelope sketch]
  :open-holders {tray "on" board "on" hat.id "on"}
  :aliases {kiran.id #("kiran") meera.id #("meera") usha.id #("usha")
            hat.id #("hat" "rain hat")}
  :answers {
    "where is the hat" hat-place
    "where is the label strip" strip-place
    "what can be seen of the seam" seam-state
    "what has kiran chosen" choice-state
    "what happened to the label" label-state
    "what happened to the drawing" sketch-state
    "what did kiran try" first-try
  }
  :village v))

(setv q-hat "where is the hat"
      q-seam "what can be seen of the seam"
      q-choice "what has kiran chosen"
      q-label "what happened to the label"
      q-drawing "what happened to the drawing"
      common #("try to close the seam with kiran"
               "what did kiran try"
               "where is the hat"
               "what can be seen of the seam"
               "steady the tray for kiran"
               "where is the hat"
               "what can be seen of the seam"
               "shade the seam for meera"
               "test the edges with kiran"
               "weigh the plans with usha"
               "point out the strip to meera"
               "what has kiran chosen"
               "what happened to the label"
               "where is the hat"))

(setv walkthroughs
 {"fix-end"
   (+ common #("choose the strip with kiran"
               "what has kiran chosen"
               "where is the hat"
               "what happened to the label"
               "what can be seen of the seam"
               "press the strip with kiran"
               "where is the hat"
               "what happened to the label"
               "what can be seen of the seam"
               "search the envelope with meera"
               "bend the brim with kiran"
               "where is the hat"
               "return the hat to kiran"))
  "keep-end"
   (+ common #("choose the open seam with kiran"
               "what has kiran chosen"
               "where is the hat"
               "what can be seen of the seam"
               "hold the board for kiran"
               "where is the hat"
               "what can be seen of the seam"
               "what happened to the drawing"
               "draw the seam for meera"
               "what happened to the drawing"
               "what happened to the label"
               "label the drawing with meera"
               "what happened to the drawing"
               "what happened to the label"
               "leave the board with kiran"))})

(setv optional-walkthroughs
 {"keep-end"
   (+ common #("hear the hat story from kiran"
               "hear about lines from meera"
               "hear about the strip from usha"
               "hear about the catch from kiran"
               "choose the open seam with kiran"
               "what has kiran chosen"
               "hold the board for kiran"
               "where is the hat"
               "hear about the shade from meera"
               "draw the seam for meera"
               "what happened to the drawing"
               "label the drawing with meera"
               "what happened to the label"
               "leave the board with kiran"))})
