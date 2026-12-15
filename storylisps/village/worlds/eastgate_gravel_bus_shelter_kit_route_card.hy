"An oval guide has two appointments at Gravel Bus Shelter."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      card (v.fact "gravel-bus-shelter-kit-route-card")
      shelter (v.fact "gravel-bus-shelter")
      street (v.fact "gravel-cross")
      bina (v.fact "bina-gray")
      lia (v.fact "lia-kent")
      jem (v.fact "jem-nash")
      hook "route-promise-hook"
      counter "route-promise-counter"
      scrap "route-promise-scrap"
      sheet "route-promise-sheet"
      tag "route-promise-tag")

(assert (= (card.one "owner") shelter.id))
(assert (= (card.attribute "base") "card"))
(assert (card.allowed? "shift" bina.id))
(assert (card.allowed? "lend" bina.id))
(assert (= (get jem.fields "pronouns") "they"))

(setv entry-room street.id
      anchor-facts #("gravel-bus-shelter-kit-route-card"
                     "gravel-bus-shelter" "gravel-cross"
                     "bina-gray" "lia-kent" "jem-nash"))

(defn card-place [w]
  (+ (at-item w card.id)
     " The shelter's card is a small, plain, blue oval. Bina handles its loans; it is not a timetable to read."))

(defn promise-state [w]
  (if (in "make-promise" w.story)
    "You promised to help Lia use the card first and see that Jem gets a turn afterward. Bina agreed to handle the card itself."
    "No promise has been made yet. Lia wants an oval guide soon; Jem needs the same guide afterward."))

(defn lia-state [w]
  (cond
    (or (in "lia-traces-hook" w.story) (in "lia-traces-counter" w.story))
      (+ "Lia has drawn an oval on her sheet. She plans to cut the opening later; she has not cut it here. "
         (at-item w sheet))
    (or (in "lend-lia-hook" w.story) (in "lend-lia-counter" w.story))
      (+ "Bina has lent the card to Lia, but Lia has not drawn around it yet. " (at-item w sheet))
    True
      (+ "Lia has not drawn on her sheet yet. She wants an opening that will frame a small part of the route board. "
         (at-item w sheet))))

(defn jem-state [w]
  (cond
    (or (in "hook-end" w.story) (in "counter-end" w.story))
      (+ "Jem has drawn the card's oval on the tag for their parcel. "
         (at-item w tag))
    (or (in "lend-jem-hook" w.story) (in "lend-jem-counter" w.story))
      (+ "Jem has the card for their turn, but has not drawn on the tag yet. "
         (at-item w tag))
    True
      (+ "Jem has not drawn on the tag. They want its oval edge as a guide for a parcel label. "
         (at-item w tag))))

(defn route-plan [w]
  (cond
    (in "hook-end" w.story)
      "Both turns are complete. Bina returned the card to the hook; the two papers with drawn outlines remain on the counter."
    (in "counter-end" w.story)
      "Both turns are complete. Bina left the card on the public counter beside the two papers with drawn outlines."
    (in "park-hook" w.story)
      "Lia's turn is complete. Bina put the card back on the hook between turns; the plan is to return it there after Jem's turn."
    (in "park-counter" w.story)
      "Lia's turn is complete. Bina put the card on the public counter between turns; the plan is to leave it there after Jem's turn."
    (in "choose-hook" w.story)
      "You chose the hook as the resting place between turns. The choice itself did not move the card."
    (in "choose-counter" w.story)
      "You chose the public counter as the resting place between turns. The choice itself did not move the card."
    (in "make-promise" w.story)
      "Lia goes first and Jem afterward. You have not yet chosen where Bina should rest the card between their turns."
    True
      "Lia and Jem have different times in mind. They have not yet agreed on a shared plan with you."))

(defn mistake-state [w]
  "Bina took a folded scrap to be the route card and drew around it. When the scrap opened, the outline had corners rather than the card's oval edge. The wrong outline remains on the scrap outside; it is not a route or a new card.")

(setv story-type
  (connected-story
    "The Oval Between Turns"
    street.id
    "A piece of paper opens beneath Bina's boot on Gravel Cross. The shape she has just drawn around it has four corners. ‘Oh,’ she says. ‘That was not the card.’ Lia needs the shelter's small oval guide soon; Jem needs it later for something quite different. The actual card is on its hook in the public shelter, and neither paper is ready."
    "Keep a promise to Lia and Jem by arranging two turns with the shelter's one route card."
    {"hook-end"
      #("card-on-hook" "The oval guide hangs on its hook again. Lia's sheet and Jem's tag rest on the public counter.")
     "counter-end"
      #("card-on-counter" "The oval guide lies on the public counter beside Lia's sheet and Jem's tag.")}
    #(
      (Beat "ask-bina" "hear-bina" bina.id
        "Bina lifts her boot. The paper stays where it is. A square outline shows on the scrap where she drew round its folded edge. ‘I thought that was the shelter card,’ she says quietly. ‘It isn't. I told Lia she could start, and now she has to wait.’ The real card is on the shelter hook. Bina can lend and shift it."
        "Bina's mistaken outline delayed Lia; the real card is on its hook."
        :pattern "ask ?thing about the wrong outline")

      (Beat "ask-lia" "hear-lia" lia.id
        "Lia holds a sheet against her coat while the breeze lifts a corner. ‘I want an oval opening for looking at one part of the route board,’ she says. ‘First I need to trace the guide. I can cut the opening later.’ She smiles at Bina. ‘I was ready to start with that scrap, until it opened.’"
        "Lia wants to trace an oval before cutting her sheet later."
        :after #("ask-bina")
        :pattern "ask ?thing about the sheet")

      (Beat "ask-jem" "hear-jem" jem.id
        "Jem pats a small tag in their pocket. ‘My parcel needs a label with a good round edge. The same card would do well, but Lia can use it first.’ They glance at the scrap and smile. ‘Four corners would be a very different label.’ They want the guide afterward, not a second card or Lia's sheet."
        "Jem wants the same card after Lia, to trace a parcel tag."
        :after #("ask-lia")
        :pattern "ask ?thing about the tag")

      (Beat "make-promise" "make-promise" bina.id
        "You promise Lia the first turn and Jem the next, and offer to keep the two turns in order. Bina nods. ‘I'll handle the shelter card. You can help decide where it rests between them.’ She leads Lia and Jem into the public shelter; you can follow. The card has not moved from its hook."
        "The visitor promised Lia the first turn and Jem the next."
        :after #("ask-jem")
        :reveal #(#(bina.id shelter.id) #(lia.id shelter.id) #(jem.id shelter.id))
        :pattern "promise the two turns to ?thing")

      (Beat "choose-hook" "choose-hook" bina.id
        "You suggest using the hook between the two turns, and again when Jem has finished. Bina looks from the low hook to Lia. ‘That will leave the counter clear for the papers.’ Jem agrees to wait while Bina fetches the card for their turn. The blue oval still hangs where it started; a choice has not moved it."
        "The hook was chosen as the resting place between and after turns."
        :after #("make-promise") :group "resting-place"
        :pattern "choose the hook with ?thing")

      (Beat "lend-lia-hook" "lend-lia-hook" bina.id
        "Bina lifts the card off the hook and lends it to Lia. The hook is bare. Lia turns the small blue oval in her hand; both faces are plain, and its edge is what she needs. ‘No corners this time,’ she says. Jem stays by the counter with their tag in their pocket, waiting for the later turn."
        "Bina lent the actual route card to Lia."
        :after #("choose-hook")
        :reveal #(#(card.id lia.id))
        :pattern "request lias turn from ?thing")

      (Beat "lia-traces-hook" "lia-traces-hook" lia.id
        "You steady one corner of Lia's sheet on the public counter while she holds the card flat and draws around its edge. The pencil makes a soft scratch. When she lifts the card, an oval remains on the sheet. ‘That's the opening I want,’ she says. She has drawn it, not cut it; the sheet stays on the counter."
        "Lia drew around the oval and left her sheet on the counter."
        :after #("lend-lia-hook")
        :reveal #(#(sheet counter))
        :pattern "steady the sheet for ?thing")

      (Beat "park-hook" "park-hook" bina.id
        "Lia gives the card back to Bina, who hangs it on the hook. You can see the blue edge there, and Lia's pencil oval remains visible on the counter. Jem reaches for their tag rather than for the card. ‘My turn next,’ they say. Bina agrees; putting the card back has not given Jem a turn by itself."
        "Bina returned the card to the hook between turns."
        :after #("lia-traces-hook")
        :reveal #(#(card.id hook))
        :pattern "rest the guide on the hook with ?thing")

      (Beat "lend-jem-hook" "lend-jem-hook" bina.id
        "At your reminder, Bina takes the card from the hook and lends it to Jem. They hold the small oval against their palm and bring out their tag. ‘I only need its edge,’ they say. Lia keeps her sheet with the drawn outline on the counter and watches without taking the card back. The hook is bare again during Jem's turn."
        "Bina lent Jem the card after Lia's completed turn."
        :after #("park-hook")
        :reveal #(#(card.id jem.id))
        :pattern "request jems turn from ?thing")

      (Beat "hook-end" "finish-hook" jem.id
        "You steady Jem's tag on the counter. They lay the card over it, trace the oval edge, and lift the card to show a clean pencil line. Then they return the guide to Bina, who hangs it on the hook. Lia's sheet and Jem's tag remain on the counter. ‘Two turns,’ Jem says. ‘And one card.’"
        "Jem drew the oval on the tag. Bina returned the card to the hook."
        :after #("lend-jem-hook")
        :reveal #(#(tag counter) #(card.id hook))
        :pattern "finish the hook plan with ?thing")

      (Beat "choose-counter" "choose-counter" bina.id
        "You suggest resting the card on the public counter between turns, then leaving it there beside the finished papers. Bina checks that there is space for all three. ‘I can still be the one to pass it on,’ she says. Lia and Jem agree. The card remains on its hook for now; the decision alone has not shifted it."
        "The counter was chosen as the resting place between and after turns."
        :after #("make-promise") :group "resting-place"
        :pattern "choose the counter with ?thing")

      (Beat "lend-lia-counter" "lend-lia-counter" bina.id
        "Bina lifts the card from its hook and lends it to Lia. The hook is empty. Lia feels the round edge with a fingertip and smiles at the plain blue face. ‘This is the one I meant,’ she says. Jem keeps their tag in their pocket, leaving Lia room at the counter for the first turn."
        "Bina lent the actual route card to Lia."
        :after #("choose-counter")
        :reveal #(#(card.id lia.id))
        :pattern "begin lias turn with ?thing")

      (Beat "lia-traces-counter" "lia-traces-counter" lia.id
        "Lia spreads her sheet on the counter, and you hold its corner against the little movement of air. She draws round the card with a pencil. Its oval edge makes a smooth line, different from the outline on Bina's scrap outside. Lia lifts the card and leaves the sheet in place. She will cut the opening later, not now."
        "Lia drew around the oval and left her sheet on the counter."
        :after #("lend-lia-counter")
        :reveal #(#(sheet counter))
        :pattern "hold the sheet for ?thing")

      (Beat "park-counter" "park-counter" bina.id
        "Lia hands the card back to Bina, who lays it on the public counter beside the sheet with the drawn outline. Its blue surface is visible, and the hook remains empty. Jem brings out their tag but waits for Bina to pass the guide over. ‘I can see it from here,’ they say. ‘That's not quite the same as my turn.’"
        "Bina placed the card on the counter between turns."
        :after #("lia-traces-counter")
        :reveal #(#(card.id counter))
        :pattern "rest the guide on the counter with ?thing")

      (Beat "lend-jem-counter" "lend-jem-counter" bina.id
        "You remind Bina that Lia has finished tracing. Bina picks up the card from the counter and lends it to Jem, leaving Lia's sheet where it is. Jem holds the oval against their tag to see how much space it needs. ‘Just right,’ they say. The counter has room for the tag without covering Lia's pencil line."
        "Bina lent Jem the card after Lia's completed turn."
        :after #("park-counter")
        :reveal #(#(card.id jem.id))
        :pattern "begin jems turn with ?thing")

      (Beat "counter-end" "finish-counter" jem.id
        "You hold Jem's tag steady as they trace around the card. The pencil line meets neatly where it began. Jem returns the guide to Bina, who lays it on the public counter beside the tag and Lia's sheet. The hook stays empty. ‘Now I can finish my label,’ Jem says, and Lia points out her own uncut oval."
        "Jem drew the oval on the tag. Bina left the card on the counter."
        :after #("lend-jem-counter")
        :reveal #(#(tag counter) #(card.id counter))
        :pattern "finish the counter plan with ?thing")

      (Beat "ask-mistake" "discuss-mistake" bina.id
        "Bina laughs softly at herself. ‘The scrap was folded, and I looked at the folded edge instead of looking for the blue card. I drew round it and told Lia she could start.’ When the paper opened, the four corners showed the mistake. ‘I had made her wait for a guide that wasn't there,’ she says."
        "Bina explained how the folded scrap led to the wrong outline."
        :after #("ask-bina")
        :pattern "discuss the folded scrap with ?thing")

      (Beat "ask-label" "discuss-label" jem.id
        "Jem describes the parcel label with a small sweep of their hand. ‘A round edge will make it easy to pick out from the other tags. I don't need the card to say anything; I need its shape.’ They tap their pocket. ‘A pencil line first, and I can finish the label afterward. Lia's sheet is for something else.’"
        "Jem explained why the card's shape suits their parcel tag."
        :after #("ask-jem")
        :pattern "discuss the parcel label with ?thing")
    )
    :rooms [street.id shelter.id]
    :cast {bina.id street.id lia.id street.id jem.id street.id}
    :props {card.id hook
            hook shelter.id
            counter shelter.id
            scrap street.id
            sheet lia.id
            tag jem.id}
    :local
      {hook (Entity "feature" "the shelter hook" #("hook")
              "A low public hook belonging to the shelter.")
       counter (Entity "feature" "the public counter" #("counter")
                 "A public counter with room for the small card and two papers.")
       scrap (Entity "feature" "the folded scrap" #("scrap" "paper scrap")
               "An opened scrap with Bina's pencil outline with four corners.")
       sheet (Entity "feature" "Lia's sheet" #("sheet")
               "Lia's sheet of paper; she wants to make an oval opening in it.")
       tag (Entity "feature" "Jem's tag" #("tag")
             "Jem's small paper tag for a parcel label.")}
    :fixtures [card.id hook counter scrap sheet tag]
    :open-holders {hook "on" counter "on"}
    :aliases {bina.id #("bina")
              lia.id #("lia")
              jem.id #("jem")
              card.id #("route card" "card" "oval guide" "guide")
              shelter.id #("shelter")}
    :details
      {street.id "Gravel Cross has a paved walk, a gravel edge and a view of the public bus shelter."
       shelter.id "The public shelter has a low hook and a counter. The route board is here for people to read."
       bina.id "Bina Gray speaks quietly. She manages loans of the shelter's route card."
       lia.id "Lia Kent wants an oval opening to help her look at part of the route board."
       jem.id "Jem Nash wants an oval guide for a parcel label."}
    :answers
      {"where is the route card" card-place
       "what did i promise" promise-state
       "what has lia done" lia-state
       "what has jem done" jem-state
       "what is the plan for the card" route-plan
       "what was the mistake" mistake-state
       "where is lias sheet" (fn [w] (at-item w sheet))
       "where is jems tag" (fn [w] (at-item w tag))}
    :village v))

(setv common
  #("ask bina about the wrong outline"
    "ask lia about the sheet"
    "ask jem about the tag"
    "promise the two turns to bina"
    "go gravel bus shelter"))

(setv hook-route
  #("choose the hook with bina"
    "request lias turn from bina"
    "steady the sheet for lia"
    "rest the guide on the hook with bina"
    "request jems turn from bina"
    "finish the hook plan with jem"))

(setv counter-route
  #("choose the counter with bina"
    "begin lias turn with bina"
    "hold the sheet for lia"
    "rest the guide on the counter with bina"
    "begin jems turn with bina"
    "finish the counter plan with jem"))

(setv walkthroughs
  {"hook-end" (+ common hook-route)
   "counter-end" (+ common counter-route)})

(setv optional-walkthroughs
  {"hook-end"
    (+ common
       #("discuss the folded scrap with bina"
         "discuss the parcel label with jem")
       hook-route)
   "counter-end"
    (+ common
       #("discuss the folded scrap with bina"
         "discuss the parcel label with jem")
       counter-route)})
