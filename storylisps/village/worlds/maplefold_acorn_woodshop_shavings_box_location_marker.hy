"Two views of an afternoon on Red Sill."
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      marker (v.fact "acorn-woodshop-shavings-box-location-marker")
      shop (v.fact "acorn-woodshop")
      box (v.fact "acorn-woodshop-shavings-box")
      street (v.fact "red-sill")
      mina (v.fact "mina-soto")
      lise (v.fact "lise-clay")
      moss (v.fact "moss-dan")
      tray "acorn-memory-tray"
      card "acorn-memory-card"
      stand "acorn-memory-stand"
      sheet "acorn-memory-sheet"
      strip "acorn-memory-strip"
      pencil "acorn-memory-pencil")

(assert (and (= (marker.one "owner") shop.id)
             (= (marker.one "kept-at") box.id)))
(assert (and (= (marker.attribute "base") "wood")
             (= (get marker.fields "slot") "shelf")
             (marker.allowed? "shift" mina.id)
             (marker.allowed? "lend" mina.id)))
(assert (and (= (get shop.fields "access") "staff")
             (= (get box.fields "access") "staff")))
(assert (and (= (street.attribute "access") "open")
             (= (shop.one "street") street.id)
             (in lise.id (shop.targets "workers"))))
(assert (and (= (get mina.fields "pronouns") "she")
             (= (get lise.fields "pronouns") "she")
             (= (get moss.fields "pronouns") "they")))

(setv entry-room street.id
      anchor-facts #("acorn-woodshop-shavings-box-location-marker"
                     "acorn-woodshop" "acorn-woodshop-shavings-box"
                     "red-sill" "mina-soto" "lise-clay" "moss-dan"))

(defn things-place [w]
  (+ (at-item w card) " " (at-item w marker.id) " "
     (at-item w sheet) " " (at-item w strip)))

(defn lise-memory [w]
  (cond
    (in "compare-tag" w.story)
    "Lise remembers seeing the marker by the box before the rain. The card suggests a later view too; she now thinks she was too quick to say it never reached the window."
    (in "read-card" w.story)
    "Lise remembers the marker by the box before the rain. Her card also notes a later view at the window, but she has not compared its drawing with the marker yet."
    (in "lise-account" w.story)
    "Lise remembers the marker by the box before the rain. She thinks it stayed there that afternoon."
    True "Lise has not yet told you what she remembers."))

(defn moss-memory [w]
  (cond
    (in "compare-tag" w.story)
    "Moss remembers an oval at the window after the rain. The drawing and the marker fit that memory, though the shape alone cannot prove which object they saw."
    (in "moss-account" w.story)
    "Moss remembers seeing an oval at the window after the rain. They have not said that they saw it being moved."
    True "Moss has not yet told you what they remember."))

(defn evidence-state [w]
  (cond
    (in "compare-tag" w.story)
    "Lise's card has an earlier note by the box and a later note at the window. The real marker is a plain oval; its shape fits the drawing but does not prove the whole afternoon."
    (in "read-card" w.story)
    "Lise's card has two notes, one before the rain and one after it. You have not yet compared the oval with the real marker."
    (in "rescue-card" w.story)
    "The card is out of the wind, but its fold has not yet been read."
    True "The card has blown onto the street; its fold has not yet been read."))

(defn mina-knowledge [w]
  (cond
    (in "fold-end" w.story)
    "Mina has heard the later window view, with the folded card standing where she can see it."
    (in "measure-end" w.story)
    "Mina has heard the earlier box view, with the measured drawing on the tray."
    (in "invite-report" w.story)
    "Mina has heard both memories and wants you to show her one part clearly."
    (in "request-tag" w.story)
    "Mina knows the friends disagree. She agreed to bring the marker out for a comparison."
    True "Mina has not yet been asked to bring out the marker."))

(defn work-state [w]
  (cond
    (in "fold-tell" w.story)
    "The card stands open, with its later panel facing Mina; you have tried the window account aloud."
    (in "turn-card" w.story)
    "The card stands open with its later panel facing Mina; the window account has not yet been tried aloud."
    (in "fold-card" w.story)
    "The card stands open, but its earlier panel faces Mina."
    (in "draw-oval" w.story)
    "The sheet has an oval drawn from the measured width. The strip rests on the sheet."
    (in "span-oval" w.story)
    "The strip has ticks for the width of the marker and rests on the sheet; the oval has not yet been drawn."
    (in "offer-sheet" w.story)
    "Mina has placed a sheet on the tray. The strip has not yet been used to measure the marker."
    (in "choose-fold" w.story)
    "You chose the folded account; the card has not been moved to the stand."
    (in "choose-measure" w.story)
    "You chose the measured account; Mina has not yet put out a sheet."
    True "Neither account has been chosen."))

(setv story-type
 (connected-story
  "The Oval After Rain" street.id
  "A card slides across the paving toward the curb. Lise reaches for it and misses. Moss catches its shadow with a foot, but the card keeps moving. Beside a small tray outside Acorn Woodshop, Mina looks up from a narrow paper strip. ‘That has the afternoon on it,’ Lise says. ‘And I was just telling Moss they remembered it wrong.’"
  "Save the card, test the two memories, and show Mina one part of the afternoon."
  {"measure-end" #("box-view" "Mina has the measured drawing and Lise's earlier view.")
   "fold-end" #("window-view" "Mina has the folded card and Moss's later view.")}
  #(
   (Beat "rescue-card" "steady-card" lise.id
    "You catch the card at the curb and slide it onto the tray. Its folded edge lifts once in the breeze, then settles against the pencil. Lise lets out a breath. ‘I thought that was gone.’ Moss steps back, looking at the card rather than Lise. Mina holds the tray steady with one hand and asks what the argument between the two of them has been about."
    "You saved Lise's card on the tray."
    :reveal #(#(card tray)) :pattern "steady the card with ?thing")

   (Beat "lise-account" "hear-lise" lise.id
    "Lise taps the tray. ‘Before the rain, I saw the Shavings Box marker by the box. I remember the little brown oval against all that wood.’ She is sure of the first view, and she has been saying it stayed there through the afternoon. ‘I work there. I ought to know.’ Moss raises a finger, but lets her finish."
    "Lise gave her memory of the earlier view."
    :after #("rescue-card") :pattern "hear the box view from ?thing")

   (Beat "moss-account" "hear-moss" moss.id
    "Moss speaks in a low voice. ‘After the rain I passed the wide window. There was an oval there, brown against the light.’ They remember stopping to look, not seeing anyone carry it. ‘I don't want Lise to say I made it up.’ Mina asks whether both views could have happened. Moss looks at the folded card. ‘Perhaps that knows more than we do.’"
    "Moss gave their memory of the later window view."
    :after #("rescue-card") :pattern "hear the window view from ?thing")

   (Beat "read-card" "read-card" card
    "You ease open the fold. On one panel Lise has drawn the box and written ‘before rain: by the box’. On the other is the window, an oval, and ‘after rain: at the window’. Lise recognizes her own writing and goes quiet. ‘I drew that later part too. I was so sure about the first bit that I forgot it.’"
    "Lise's card records views before and after the rain."
    :after #("lise-account" "moss-account") :pattern "read the fold on ?thing")

   (Beat "request-tag" "request-marker" mina.id
    "Mina studies the two small drawings. ‘A brown oval is a start, but I'd like to see what you are comparing it with.’ She can shift the marker at the woodshop and offers to bring it from its high shelf. Lise says the drawing was made quickly, not measured. Moss asks to wait for the real thing before claiming the window view is settled."
    "Mina agreed to bring the marker out for comparison."
    :after #("read-card") :pattern "request the marker from ?thing")

   (Beat "bring-tag" "bring-marker" mina.id
    "Mina goes into the woodshop and returns with the small wooden marker. She places it on the tray beside the card. Its brown face is plain, its edge round, and its gray trim catches the soft light. ‘There,’ she says. ‘No name on the face to tell us what the drawing means.’ You have stayed outside with Lise and Moss."
    "Mina brought the actual marker from its shelf to the tray."
    :after #("request-tag") :reveal #(#(marker.id tray))
    :pattern "ask ?thing to bring the marker")

   (Beat "compare-tag" "compare-marker" lise.id
    "You compare the oval on the card with the marker. The shape is close, although the quick drawing has no gray edge. Lise points to her written note. ‘I meant the marker when I wrote that. Moss, I'm sorry I said you were wrong.’ Moss smiles. ‘You saw it earlier. I saw something later. We didn't see it move.’"
    "The drawing fits the marker, and Lise recognized her later note."
    :after #("read-card" "bring-tag") :pattern "compare the tag with ?thing")

   (Beat "invite-report" "invite-account" mina.id
    "Mina looks from the real marker to the card. ‘I'd like one part I can picture well. Don't try to make the shape prove more than it does.’ Lise offers a pencil and a way to measure the earlier box view. Moss offers to stand the folded card up and tell the later window view. Mina waits for you to choose which part to show her."
    "Mina invited a clear account of either view."
    :after #("compare-tag") :pattern "ask ?thing what she wants to see")

   (Beat "choose-measure" "choose-measure" lise.id
    "You choose Lise's earlier view. She turns the pencil in her fingers. ‘Let's get the width first. A drawing can show Mina what I noticed without pretending to be a photo.’ Moss agrees to hold the tray still if the breeze rises. The card and marker stay where they are; Mina has not yet put out a sheet for the drawing."
    "You chose to show the earlier view by measuring."
    :after #("invite-report") :group "view-choice"
    :pattern "choose the measured view with ?thing")

   (Beat "offer-sheet" "offer-sheet" mina.id
    "Mina takes a clean sheet from her pocket and places it on the tray. Lise points to the narrow strip already there. ‘You can mark a width on that, then use it on the sheet. The marker doesn't need a mark.’ Mina moves the pencil clear of the paper and lets you find a comfortable place beside the tray."
    "Mina placed a clean sheet on the tray."
    :after #("choose-measure") :reveal #(#(sheet tray))
    :pattern "ask ?thing for a drawing sheet")

   (Beat "span-oval" "span-oval" lise.id
    "You set the strip beside the marker and make a small pencil tick at each end of its widest part. Then you lay the strip on the clean sheet. Lise leans close. ‘I made the oval on my card too narrow. I was drawing the box more carefully than the marker.’ She smiles at the strip. ‘That's useful to know.’"
    "You marked the width of the marker and laid the strip on the sheet."
    :after #("offer-sheet") :reveal #(#(strip sheet))
    :pattern "measure the oval beside ?thing")

   (Beat "draw-oval" "draw-oval" sheet
    "Using the two ticks, you draw an oval in pencil on the sheet, leaving room around it for Lise's box. Lise adds a few straight lines to show where she remembers the marker. ‘That was my first view,’ she says. ‘I didn't watch it all afternoon.’ The real marker remains beside the drawing, so Mina can compare them."
    "You drew the measured oval and Lise added her remembered box."
    :after #("span-oval") :pattern "draw the oval on ?thing")

   (Beat "measure-end" "show-measure" mina.id
    "You show Mina the sheet and explain Lise's earlier view. Mina checks the width against the strip, then looks at the little box Lise has drawn around the oval. ‘Now I can picture where she saw it,’ she says. The sheet and strip remain visible on the tray beside the real marker. Moss keeps the later window view for another telling."
    "Mina received the measured earlier view."
    :after #("draw-oval") :pattern "show the measured view to ?thing")

   (Beat "choose-fold" "choose-fold" moss.id
    "You choose Moss's later view. They touch the fold without moving the card. ‘The window was bright after the rain. Let me show Mina which way I was looking, and you can tell her what I saw.’ Lise offers the small stand beside the tray. The card is still on the tray; no panel has been set up yet."
    "You chose to show the later view with the folded card."
    :after #("invite-report") :group "view-choice"
    :pattern "choose the window view with ?thing")

   (Beat "fold-card" "fold-card" moss.id
    "You lift the card from the tray and set its fold over the little stand. It stays open, but the box panel faces Mina and the window faces away from her. Moss peers around the side and laughs. ‘I can see the window, but she can't.’ Lise holds the stand while you decide how to turn the card."
    "You moved the folded card from the tray onto the stand."
    :after #("choose-fold") :reveal #(#(card stand))
    :pattern "stand the folded card with ?thing")

   (Beat "turn-card" "turn-card" moss.id
    "You turn the card on its stand until Mina can see the window panel. The oval sits against the pencilled square of light. Moss moves to Mina's side and checks the view. ‘That's the side I meant. I was outside, looking in, not standing by the box.’ Lise can still see the earlier panel from the other side."
    "You turned the card so Mina can see the window panel."
    :after #("fold-card") :pattern "turn the window panel with ?thing")

   (Beat "fold-tell" "try-window" moss.id
    "You tell Moss the short version: after the rain, they saw a brown oval at the window. Moss stops you when you add that they saw Lise carry it there. ‘I didn't see that. I only saw the oval.’ You try again, leaving the movement out. Moss nods. ‘Yes. I can stand beside that account.’"
    "You corrected the window account with Moss."
    :after #("turn-card") :pattern "try the window account with ?thing")

   (Beat "fold-end" "show-window" mina.id
    "You invite Mina to look at the standing card and tell her the later view as Moss helped you shape it. She bends to the window panel. ‘I can see where they were looking now.’ Moss points through the pencilled square, careful not to touch the marker on the tray. The card remains open on its stand, showing Mina the window."
    "Mina received the later window view beside the standing card."
    :after #("fold-tell") :pattern "show the window view to ?thing")

   (Beat "lise-detail" "ask-lise-light" lise.id
    "Lise remembers the earlier light falling across the box. ‘It was soft, not bright like the window drawing. I noticed the oval because it was so plain against the shavings.’ She pauses. ‘That's what I saw then. I shouldn't have used that one moment to answer for the rest of the day.’ Her voice is low, but Moss hears her."
    "Lise described the light in her earlier memory."
    :after #("lise-account") :pattern "ask ?thing about the earlier light")

   (Beat "moss-detail" "ask-moss-rain" moss.id
    "Moss remembers water on the paving and the bright window beyond it. ‘I stopped because the oval showed up so clearly. I didn't go inside, and I didn't see who was near the box.’ They hold their hands apart to show the width of the window, then bring them together for the little oval. ‘Those are two different sizes, not two different objects.’"
    "Moss described their outside view after the rain."
    :after #("moss-account") :pattern "ask ?thing about the rain")

   (Beat "mina-detail" "ask-mina-shelf" mina.id
    "Mina explains that the marker belongs to the woodshop and is kept at the Shavings Box. Its shelf is high, and she is allowed to shift the marker. ‘The shelf tells us where it is kept, not everything that happened that afternoon,’ she says. She looks at Lise's card. ‘I like that the two notes have times as well as places.’"
    "Mina explained the usual shelf for the marker."
    :after #("request-tag") :pattern "ask ?thing about the shelf")
  )
  :rooms [street.id shop.id box.id]
  :closed [shop.id box.id]
  :cast {mina.id street.id lise.id street.id moss.id street.id}
  :props {marker.id box.id tray street.id card street.id stand street.id
          sheet None strip tray pencil tray}
  :local {
   tray (Entity "feature" "the small tray" #("tray")
                "A small tray set outside the woodshop for the afternoon.")
   card (Entity "feature" "Lise's folded card" #("card" "folded card")
                "A folded card with two small drawings and Lise's writing.")
   stand (Entity "feature" "the little stand" #("stand")
                 "A little stand that can support a folded card.")
   sheet (Entity "feature" "the drawing sheet" #("sheet" "drawing sheet")
                 "A sheet of paper for a drawing.")
   strip (Entity "feature" "the paper strip" #("strip" "paper strip")
                 "A narrow strip of paper.")
   pencil (Entity "feature" "the pencil" #("pencil")
                  "A pencil for making small marks on paper.")}
  :fixtures [marker.id tray card stand sheet strip pencil]
  :open-holders {tray "on" stand "on" sheet "on"}
  :aliases {mina.id #("mina") lise.id #("lise") moss.id #("moss")
            marker.id #("marker" "tag")}
  :answers {"where are the things" things-place
            "what did lise remember" lise-memory
            "what did moss remember" moss-memory
            "what does the evidence show" evidence-state
            "what does mina know" mina-knowledge
            "what is on the work" work-state
            "where is the marker" (fn [w] (at-item w marker.id))
            "where is the card" (fn [w] (at-item w card))}
  :village v))

(setv common
 #("steady the card with lise"
   "where are the things"
   "hear the box view from lise"
   "hear the window view from moss"
   "read the fold on card"
   "request the marker from mina"
   "where are the things"
   "ask mina to bring the marker"
   "where are the things"
   "compare the tag with lise"
   "ask mina what she wants to see"))

(setv walkthroughs
 {"measure-end"
  (+ common #("choose the measured view with lise"
              "where are the things"
              "ask mina for a drawing sheet"
              "where are the things"
              "measure the oval beside lise"
              "where are the things"
              "draw the oval on sheet"
              "show the measured view to mina"))
  "fold-end"
  (+ common #("choose the window view with moss"
              "where are the things"
              "stand the folded card with moss"
              "where are the things"
              "turn the window panel with moss"
              "try the window account with moss"
              "show the window view to mina"))})

(setv optional-walkthroughs
 {"measure-end"
  (+ common #("ask lise about the earlier light"
              "ask moss about the rain"
              "ask mina about the shelf"
              "what does the evidence show"
              "choose the measured view with lise"
              "where are the things"
              "ask mina for a drawing sheet"
              "where are the things"
              "measure the oval beside lise"
              "where are the things"
              "draw the oval on sheet"
              "what is on the work"
              "show the measured view to mina"))
  "fold-end"
  (+ common #("choose the window view with moss"
              "where are the things"
              "stand the folded card with moss"
              "where are the things"
              "turn the window panel with moss"
              "try the window account with moss"
              "ask lise about the earlier light"
              "ask moss about the rain"
              "ask mina about the shelf"
              "what did moss remember"
              "show the window view to mina"))})
