"Sam, Hal, and the Brush in the Breeze."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      brush (v.fact "fernwick-cress-brush")
      sam (v.fact "sam-flint")
      hal (v.fact "hal-amin")
      cress (v.fact "fernwick-cress")
      home (v.fact "fernwick-23-cress-lane")
      lane (v.fact "cress-lane")
      library (v.fact "cress-steps-library"))

(assert (and (= (get sam.fields "pronouns") "they")
             (= (get hal.fields "pronouns") "he")
             (= (get cress.fields "pronouns") "it")))
(assert (and (= (brush.one "owner") sam.id)
             (= (brush.one "used-with") cress.id)
             (= (cress.one "home") home.id)))
(assert (and (= (brush.attribute "base") "wood")
             (= (brush.attribute "loan") "ask")
             (brush.allowed? "shift" sam.id)
             (brush.allowed? "lend" sam.id)))
(assert (and (= (get home.fields "access") "family")
             (= (home.one "street") lane.id)))
(assert (and (= (lane.attribute "access") "open")
             (in hal.id (sam.targets "neighbor"))
             (= (hal.one "works-at") library.id)))

(setv entry-room lane.id
      anchor-facts #("fernwick-cress-brush" "sam-flint" "hal-amin"
                     "fernwick-cress" "fernwick-23-cress-lane"
                     "cress-lane" "cress-steps-library")
      patch "brush-breeze-patch"
      tray "brush-breeze-tray"
      stone "brush-breeze-stone"
      sheet "brush-breeze-sheet"
      card "brush-breeze-card"
      bike "brush-breeze-bike")

(defn brush-place [w] (at-item w brush.id))
(defn sheet-place [w] (at-item w sheet))

(defn card-words [w]
  (if (in "make-card" w.story)
    "The card says TRAY on one side and HAND on the other."
    "There is no card with a choice on it yet."))

(defn hal-words [w]
  (cond
    (in "hear-close" w.story)
      "Close by, Hal said he could hold the brush until Sam finished. Earlier, he had said wait, not take."
    (in "read-signal" w.story)
      "Hal saw the tray choice and held his hand flat to show he understood. Earlier, he had said wait, not take."
    (in "offer" w.story)
      "Hal offered either the tray or his hand. Earlier, he had said wait, not take."
    (in "notice-mistake" w.story)
      "Hal said wait. Sam had heard take through the noise."
    (in "try-handoff" w.story)
      "Hal raised both hands when there was an attempt at the handoff. Sam is not sure what he said."
    True "Hal's first words were lost in the noise."))

(defn brush-plan [w]
  (cond
    (in "lend-brush" w.story)
      "Sam lent the brush to Hal for the bicycle work; Hal has it."
    (in "settle-brush" w.story)
      "Sam set the brush on the tray for the bicycle work."
    (in "choose-hand" w.story)
      "You chose to go close and ask Hal about holding it. Sam still has the brush."
    (in "choose-tray" w.story)
      "You chose the tray by pointing. Sam still has the brush."
    (in "offer" w.story)
      "Hal offered to hold the brush or leave it on the tray. No choice has been made."
    True "Sam has not settled where to leave the brush."))

(defn bike-state [w]
  (cond
    (or (in "tray-end" w.story) (in "hand-end" w.story))
      "Sam adjusted the rubbing brake and turned the wheel again."
    (or (in "steady-tray" w.story) (in "tend-bike" w.story))
      "Sam has turned the wheel and found where the brake rubs, but has not adjusted it yet."
    True "The bicycle brake is rubbing; Sam has not adjusted it yet."))

(setv story-type
  (connected-story
    "Sam, Hal, and the Brush in the Breeze"
    lane.id
    "A sheet of paper slides across Cress Lane as a noisy bicycle rattles past. Sam catches at it with one hand, but misses. Their other hand holds Cress's small brush. Hal calls something from farther along the lane; the rattle eats the words. A bicycle beside Sam has a brake that rubs, and Sam wants both hands free to mend it."
    "Help Sam find a place for Cress's brush while they work on the bicycle."
    {"tray-end" #("brush-on-tray" "The brush remains visible on the tray beside Sam.")
     "hand-end" #("brush-with-hal" "Hal holds the brush for Sam while they finish with the bicycle.")}
    #(
      (Beat "catch-sheet" "catch-sheet" sam.id
        "You catch the sheet before the breeze can carry it farther. Sam tips a small stone up from the tray, and you slide the paper under it. The stone settles with a dry click. ‘Thank you,’ Sam says. ‘That's the bit of paper I was using to keep the brake parts off the ground.’ The brush stays in their other hand."
        "You secured the sheet on the tray."
        :reveal #(#(sheet tray))
        :pattern "catch the sheet with ?thing")

      (Beat "try-handoff" "try-handoff" sam.id
        "You suggest passing the brush to Hal. Sam starts toward him, but he raises both hands and calls again. Another bicycle rattles between you. Sam stops, still holding the brush. ‘I thought he said take it,’ they say, their forehead creased. The handoff hasn't happened, and the paper is safe under the stone. Hal is watching from farther along the lane."
        "The handoff attempt failed; Sam still holds the brush."
        :after #("catch-sheet")
        :pattern "try the handoff with ?thing")

      (Beat "hear-mistake" "hear-mistake" sam.id
        "Sam cups a hand by their ear. ‘Was it take, Hal?’ they call. Hal shakes his head so hard that his curls bob. The last of the bicycle noise carries on up the lane, and Sam gives you a quick, awkward smile. ‘That could have been awkward. I was ready to give him something he hadn't asked for.’"
        "Sam tested the word they thought they heard."
        :after #("try-handoff")
        :pattern "repeat the word with ?thing")

      (Beat "notice-mistake" "notice-mistake" hal.id
        "You ask Hal to say the word again. This time you hear his soft voice: ‘Wait.’ He had seen the paper moving and wanted Sam to wait for it to be caught. Sam laughs, then looks at the brush in their hand. ‘Wait and take sound rather alike with a wheel clattering past,’ they say. Hal nods and points to the tray."
        "Hal said wait; Sam had mistaken it for take."
        :after #("hear-mistake")
        :pattern "hear the word from ?thing")

      (Beat "signal-hal" "signal-hal" hal.id
        "You wave to Hal, and he walks a little nearer, still on the public lane. ‘I can stay a short while,’ he says. ‘I was on my way to the library.’ Sam turns the bicycle wheel; the brake gives a thin scrape. Hal points at the brush, then at Sam's busy hands. ‘Where do you want that while you work?’"
        "Hal came nearer and asked where Sam wanted the brush."
        :after #("notice-mistake")
        :pattern "wave for a reply from ?thing")

      (Beat "brush-story" "brush-story" sam.id
        "Sam opens their hand enough for you to see the small cream comb. Its wooden back is plain, its edge round. ‘It's Cress's brush,’ they say. ‘I brought it out from its hook at home, then noticed this brake. Cress is indoors. I'll take the brush back when I've finished.’ They close their fingers around the firm grip again."
        "Sam explained the brush and kept hold of it."
        :after #("signal-hal")
        :pattern "ask ?thing about the brush")

      (Beat "make-card" "make-card" sam.id
        "Sam finds a small card and writes TRAY on one side and HAND on the other. They set it on the tray beside the stone, with enough of each word showing when it is turned. ‘We could point instead of calling over another wheel,’ they say. Hal leans forward to see it. The brush is still in Sam's hand."
        "Sam made a two-sided choice card and placed it on the tray."
        :after #("brush-story")
        :reveal #(#(card tray))
        :pattern "make a choice card with ?thing")

      (Beat "offer" "offer-place" hal.id
        "Hal reads the card and gives Sam a little wave. ‘The tray is fine, or I can hold it until you're done. I don't want to carry it away to the library.’ Sam looks at you. Another bicycle is coming, though it is still some way off. You could point out the tray to Hal, or go close enough to hear his offer."
        "Hal offered the tray or his hand for the brush."
        :after #("make-card")
        :pattern "ask ?thing for the two choices")

      (Beat "choose-tray" "choose-tray" sam.id
        "You turn the card so TRAY faces Hal and point at the word. Sam follows your finger and holds the card up for him to see. Hal looks from the card to the tray. You haven't moved the brush, and neither has Sam. The approaching bicycle begins to click, so Sam waits for a sign that Hal understood."
        "You chose the tray by showing Hal the card."
        :after #("offer") :group "brush-place-choice"
        :pattern "point out the tray with ?thing")

      (Beat "read-signal" "read-signal" hal.id
        "Hal holds one hand flat, palm up, and points at the tray with the other. Sam copies the flat hand and points back. Hal nods. The bicycle goes by with a loud click from its wheel, but the two can see each other throughout. ‘Tray,’ Sam says when it has passed. Hal smiles and gives the same flat signal once more."
        "Hal and Sam confirmed the tray with visible signals."
        :after #("choose-tray")
        :pattern "read the signal from ?thing")

      (Beat "settle-brush" "settle-brush" sam.id
        "Sam sets Cress's brush on the tray, beside the stone and clear of the bicycle. The cream wood shows against the paper. Hal can see it there too. Sam opens and closes their free hand, then reaches toward the brake. ‘That works,’ they say. ‘I can see it when I pick it up again.’ The card stays on the tray."
        "Sam moved the brush from their hand to the tray."
        :after #("read-signal")
        :reveal #(#(brush.id tray))
        :pattern "settle the brush with ?thing")

      (Beat "steady-tray" "steady-tray" sam.id
        "You hold the edge of the tray while Sam turns the bicycle wheel slowly. The brush stays where Sam set it. At one point the brake gives the same thin scrape as before, and Sam stops the wheel with a boot. ‘There,’ they say, pointing to the place that rubs. Hal watches their hand rather than trying to hear over the street."
        "Sam found the rubbing brake while the brush stayed on the tray."
        :after #("settle-brush")
        :pattern "steady the tray for ?thing")

      (Beat "tray-end" "finish-tray" sam.id
        "Sam adjusts the brake with both hands and turns the wheel again. This time it runs without the little scrape. Hal gives them the flat hand signal once more, and Sam laughs. ‘I heard that one.’ The brush remains on the tray, ready for Sam to collect. The sheet is still held by the stone, and Hal can continue to the library."
        "Sam adjusted the brake; the brush remains on the tray."
        :after #("steady-tray")
        :pattern "finish beside the tray with ?thing")

      (Beat "choose-hand" "choose-hand" hal.id
        "You walk close to Hal and point to the HAND side of the card. He comes to meet you, away from the passing wheels, and waits for your question. Sam watches from beside the bicycle, still holding the brush. No one has passed it over. Hal's soft voice is much easier to hear here than it was across the noisy stretch."
        "You chose to hear Hal's offer from close by."
        :after #("offer") :group "brush-place-choice"
        :pattern "walk closer to ?thing")

      (Beat "hear-close" "hear-close" hal.id
        "‘I can hold it right here until Sam's finished,’ Hal says. ‘Then I'll give it straight back.’ You repeat the offer to Sam, who comes close enough to hear Hal say yes as well. Sam nods. The bicycle wheel clicks in the breeze, but the three of you no longer need to call across the lane to understand one another."
        "Hal agreed, close by, to hold the brush for Sam."
        :after #("choose-hand")
        :pattern "listen close to ?thing")

      (Beat "lend-brush" "lend-brush" sam.id
        "Sam puts the brush into Hal's open hand. ‘Just while I mend this,’ they say. Hal closes his fingers around the wooden grip and keeps his hand by his side. From where you stand you can no longer see the brush, but you saw it pass to him. Sam returns to the bicycle with both hands free."
        "Sam lent the brush to Hal, who holds it."
        :after #("hear-close")
        :reveal #(#(brush.id hal.id))
        :pattern "lend the brush with ?thing")

      (Beat "tend-bike" "tend-bike" sam.id
        "You turn the bicycle wheel slowly while Sam watches the brake. It gives a thin scrape at one point, and you stop as Sam raises a hand. ‘That's the bit,’ they say. Hal stays close with the brush in his hand, looking at the wheel. Sam points to the rubbing brake and gets a grip on the adjuster."
        "Sam found the rubbing brake while Hal held the brush."
        :after #("lend-brush")
        :pattern "turn the wheel for ?thing")

      (Beat "hand-end" "finish-hand" hal.id
        "Sam adjusts the brake and asks you to turn the wheel once more. It runs without the scrape. Hal lifts his closed hand. ‘Still here,’ he says, and Sam smiles. ‘I'll take it back in a moment.’ Hal keeps holding the brush while Sam checks the wheel. The card and the weighted sheet remain on the tray."
        "Sam adjusted the brake; Hal still holds the lent brush."
        :after #("tend-bike")
        :pattern "finish with the brush held by ?thing")

      (Beat "ask-cress" "ask-cress" sam.id
        "‘Cress likes a quiet brush when it wants one,’ Sam says. ‘It can walk away if it has had enough.’ They smile at the thought. ‘I brought the comb out for a moment, not Cress. The bicycle caught my eye before I put it back.’ Sam describes the cat's white front and black back with a small gesture."
        "Sam described Cress and the brush."
        :after #("brush-story")
        :pattern "ask ?thing about cress")

      (Beat "ask-noise" "ask-noise" hal.id
        "Hal smiles at the memory of the first call. ‘I could see the paper moving, but I couldn't make the word reach Sam clearly. I said wait. They heard take.’ He taps one ear. ‘I didn't know what they'd heard until they asked me.’ He speaks softly, but you are near enough to hear the whole sentence."
        "Hal described the earlier missed word."
        :after #("notice-mistake")
        :pattern "ask ?thing about the first call")

      (Beat "trace-rim" "trace-rim" sam.id
        "You run a finger along the raised rim of the tray. It is shallow, but it gives a small object an edge to meet instead of letting it slide straight off. Sam taps the rim. ‘I use it for bicycle parts when I'm working outside,’ they say. ‘The paper keeps the small bits from rolling about quite so much.’"
        "You and Sam looked at the tray's raised edge."
        :after #("catch-sheet")
        :pattern "trace the rim with ?thing")

      (Beat "ask-library" "ask-library" hal.id
        "Hal says he works at Cress Steps Library and was on his way there when he saw Sam. ‘I have a little time,’ he says. ‘Not the whole afternoon, though.’ He glances toward the library, then back at you. ‘If I hold something for Sam, I'll give it back here before I go. I don't want it mixed up with library things.’"
        "Hal explained how much time he could offer."
        :after #("signal-hal")
        :pattern "ask ?thing about the library")
    )
    :rooms [lane.id]
    :cast {sam.id lane.id hal.id lane.id}
    :props {brush.id sam.id patch lane.id tray lane.id stone tray
            sheet patch card None bike lane.id}
    :local {
      patch (Entity "feature" "the clear patch" #("patch")
                    "A clear patch of paving beside the bicycle.")
      tray (Entity "feature" "the small tray" #("tray")
                   "A shallow tray with a raised rim.")
      stone (Entity "feature" "the smooth stone" #("stone")
                    "A small stone heavy enough to hold a sheet of paper.")
      sheet (Entity "feature" "the paper sheet" #("sheet" "paper")
                    "A sheet of paper for small bicycle parts.")
      card (Entity "feature" "the choice card" #("card")
                   "A small card with TRAY on one side and HAND on the other.")
      bike (Entity "feature" "the bicycle" #("bike" "bicycle")
                   "A bicycle with a brake beside its wheel.")}
    :details {brush.id "A small cream wooden comb with a firm grip and a round edge."}
    :aliases {sam.id #("sam") hal.id #("hal") brush.id #("brush")}
    :fixtures [brush.id patch tray stone sheet card bike]
    :open-holders {patch "on" tray "on"}
    :answers {"where is the brush" brush-place
              "where is the sheet" sheet-place
              "what is on the card" card-words
              "what did hal say" hal-words
              "what is the brush plan" brush-plan
              "what happened to the bicycle" bike-state}
    :village v))

(setv common
  #("where is the brush"
    "where is the sheet"
    "catch the sheet with sam"
    "where is the sheet"
    "try the handoff with sam"
    "repeat the word with sam flint"
    "hear the word from hal"
    "wave for a reply from hal amin"
    "ask sam about the brush"
    "make a choice card with sam"
    "ask hal for the two choices"
    "what did hal say"))

(setv tray-route
  #("point out the tray with sam"
    "what is the brush plan"
    "where is the brush"
    "read the signal from hal"
    "settle the brush with sam"
    "where is the brush"
    "steady the tray for sam"
    "finish beside the tray with sam"))

(setv hand-route
  #("walk closer to hal"
    "what is the brush plan"
    "where is the brush"
    "listen close to hal"
    "lend the brush with sam"
    "where is the brush"
    "turn the wheel for sam"
    "finish with the brush held by hal"))

(setv walkthroughs
  {"tray-end" (+ common tray-route)
   "hand-end" (+ common hand-route)})

(setv optional-walkthroughs
  {"tray-end"
   (+ common #("ask sam about cress"
               "ask hal about the first call"
               "trace the rim with sam"
               "ask hal about the library")
      tray-route)
   "hand-end"
   (+ common #("trace the rim with sam"
               "ask hal about the first call"
               "ask sam about cress"
               "ask hal about the library")
      hand-route)})
