"An early guest helps make room for Juniper's basket."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      basket (v.fact "alderbank-juniper-hay-basket")
      nora (v.fact "nora-vale")
      kit (v.fact "kit-vale")
      mina (v.fact "mina-dari")
      juniper (v.fact "alderbank-juniper")
      home (v.fact "four-wren-lane")
      street (v.fact "wren-lane")
      invitation "juniper-mat-invitation"
      patch "juniper-mat-patch"
      table "juniper-mat-table"
      strip "juniper-mat-strip"
      fold "juniper-mat-fold"
      sheet "juniper-mat-sheet"
      outline "juniper-mat-outline"
      drawing "juniper-mat-drawing"
      drawing-line "juniper-mat-drawing-line")

(assert (and (= (basket.one "owner") nora.id)
             (= (basket.one "used-with") juniper.id)))
(assert (and (= (basket.attribute "base") "reed")
             (basket.allowed? "shift" nora.id)))
(assert (and (= (get nora.fields "pronouns") "she")
             (= (get kit.fields "pronouns") "he")
             (= (get mina.fields "pronouns") "she")))
(assert (and (= (get home.fields "access") "family")
             (= (basket.one "kept-at") home.id)))
(assert (and (= (street.attribute "access") "open")
             (in "alder-close" (street.targets "joins"))))

(setv entry-room street.id
      anchor-facts #("alderbank-juniper-hay-basket" "nora-vale" "kit-vale"
                     "mina-dari" "alderbank-juniper" "four-wren-lane" "wren-lane"))

(defn invitation-place [w] (at-item w invitation))
(defn basket-place [w] (at-item w basket.id))
(defn sheet-place [w] (at-item w sheet))
(defn drawing-place [w] (at-item w drawing))

(defn invitation-meaning [w]
  (if (in "read-fold" w.story)
    "The invitation says Mina can come early and make the mat with Kit. Kit had thought she should wait until everything was ready."
    "The writing is still folded inside the invitation. Kit has said Mina may have come too early."))

(defn strip-result [w]
  (cond
    (in "spot-gap" w.story)
      "The strip was too short to go across the basket. Kit's first guess would have made a narrow mat."
    (in "test-edge" w.story)
      "Kit has set out a strip for his first guess, but its length has not been checked against the basket."
    True "Kit has not yet set out his strip."))

(defn mina-plan [w]
  (cond
    (in "fit-sheet" w.story)
      "Mina helped make a full-size outline. The basket is on the sheet."
    (in "trace-rim" w.story)
      "Mina chose a full-size outline and has helped trace it. The basket has not yet been set on the sheet."
    (in "choose-sheet" w.story)
      "Mina chose a full-size outline. The choice did not move the basket."
    (in "draw-edge" w.story)
      "Mina chose a small drawing, and the basket's outline is now on her card."
    (in "set-patch" w.story)
      "Mina chose a small drawing. Nora moved the basket to the patch for Mina to see."
    (in "choose-picture" w.story)
      "Mina chose a small drawing. The choice did not move the basket."
    (in "compare-ideas" w.story)
      "Mina can help with a full-size outline or make a small drawing first. She has not chosen."
    (in "hear-mina" w.story)
      "Mina wants to make something with Kit, not just watch him work."
    True "Mina has arrived early; she has not yet explained what she hoped to do."))

(setv story-type
 (connected-story
  "Mina and the Basket Outline"
  street.id
  "A paper invitation slides across Wren Lane and lands beside Mina's shoe. Kit calls, ‘Wait! I didn't mean you to come yet.’ Mina has arrived early, just as the folded card seems to say she may. Nora is outside 4 Wren Lane with a small table. She wants to make a paper mat for Juniper's hay basket, and there is room for Mina to help."
  "Find out what the invitation meant, then help Mina and Kit make a start together."
  {"sheet-end" #("full-size-outline"
                  "The basket rests on the full-size paper, and Mina and Kit can see the line they made together.")
   "picture-end" #("basket-picture"
                    "The basket rests on the patch, and Mina's small drawing is on the table.")}
  #(
   (Beat "greet-mina" "greet-mina" mina.id
    "Mina keeps one foot beside the paper, but does not step on it. ‘I thought early meant early,’ she says. Her face is warm. Kit looks from her to the card and back again. Nora pulls out a chair, then stops. ‘Let's hear what Mina came to do before we decide where she should sit.’ A light breeze moves the edge of the card."
    "Mina arrived early and wants to be heard."
    :pattern "greet ?thing by the fallen card")
   (Beat "catch-card" "catch-card" kit.id
    "You pick up the invitation by its dry corner and lay it on Nora's table. It stops moving at once. Kit reaches after it, then lets you smooth the folded edge. ‘I wrote the time on the other side,’ he says. ‘I thought Mina would come after I'd got things ready.’ Mina comes closer, keeping her hands in her pockets."
    "The visitor moved the invitation from the patch to the table."
    :after #("greet-mina") :reveal #(#(invitation table))
    :pattern "save the invitation with ?thing")
   (Beat "read-fold" "read-fold" kit.id
    "Kit opens the fold. Under his big number is Nora's smaller writing: ‘Come early if you like. Make the mat with us.’ He reads it twice, more quietly the second time. ‘Oh. I thought early was for getting ready, and Mina would come for the finished part.’ Mina points to the word ‘with’. Kit's ears turn red. ‘I folded that bit inside.’"
    "Kit discovered that his fold hid the invitation to work together."
    :after #("catch-card") :pattern "read the hidden words with ?thing")
   (Beat "hear-mina" "hear-mina" mina.id
    "‘I came to make it, not to see it when it's done,’ Mina says. ‘I can draw, or I can hold the paper still. I don't mind which.’ Kit looks at his hands. He had been ready to ask her to wait, and now there is no need. Nora says, ‘Good. We can find a job that takes more than one pair of hands.’"
    "Mina said she wants to take part in making the mat."
    :after #("read-fold") :pattern "hear what ?thing hoped to do")
   (Beat "offer-mat" "offer-mat" nora.id
    "Nora explains that Juniper's hay basket is kept on a shelf at home. She wants a paper mat under it to catch loose bits, and she wants to see how wide the mat should be. ‘I'll bring the basket out for a moment,’ she says. ‘Juniper can stay inside.’ Kit offers his first guess at the width, spreading his hands apart."
    "Nora offered to bring her basket out so they can plan its mat."
    :after #("hear-mina") :pattern "discuss the mat with ?thing")
   (Beat "bring-basket" "bring-basket" nora.id
    "Nora goes inside and returns with Juniper's basket. The green reed is smooth under her hand, and its gray trim catches the soft light. She sets it on the table beside the invitation. ‘There,’ she says. ‘It looks wider than Kit's hands from here.’ Kit brings his hands closer together, then farther apart. Mina smiles without saying which she thinks is right."
    "Nora moved Juniper's basket from home to the table."
    :after #("offer-mat") :reveal #(#(basket.id table))
    :pattern "invite ?thing to bring the basket")
   (Beat "test-edge" "test-edge" kit.id
    "Kit lays a paper strip on the table. ‘This much will do,’ he says, lining one end up with the basket. The other end stops well short, though he is looking at his own end and does not notice. Mina leans sideways for a better view. ‘Can we match both ends?’ she asks you. Kit keeps one finger on the strip and waits."
    "Kit put down a strip based on his first guess."
    :after #("bring-basket") :reveal #(#(strip table))
    :pattern "try the first width with ?thing")
   (Beat "spot-gap" "spot-gap" strip
    "You match one end of the strip to the basket and point to the gap at the other end. Kit shifts his head until he can see it. ‘I'd have cut the mat too small,’ he says. Mina places two fingers on the table where the far edge reaches. ‘My hands aren't a ruler either,’ she says, ‘but I can see that bit.’"
    "The visitor showed Kit that his strip was too short."
    :after #("test-edge") :pattern "match the ends of ?thing")
   (Beat "compare-ideas" "compare-ideas" mina.id
    "Mina has two ideas. They can trace the basket on a big sheet and set it on the paper to see how the mat will fit. Or they can move the basket to the clear patch and make a small drawing first, so Kit has a picture to work from later. ‘I'd like either,’ she says. ‘Can I choose?’ Nora nods."
    "Mina offered two different ways to begin."
    :after #("spot-gap") :pattern "compare the ideas with ?thing")

   (Beat "choose-sheet" "choose-sheet" mina.id
    "‘The big sheet,’ Mina says. ‘I want to see the whole shape at once.’ Kit likes that he can hold one side while she helps guide the pencil. Nora agrees to set the basket on the paper after they have made a line. For now it stays where it is, beside the invitation. Mina points to the clear end of the table."
    "Mina chose a full-size outline; the basket has not moved."
    :after #("compare-ideas") :group "mat-choice"
    :pattern "choose the full outline with ?thing")
   (Beat "spread-sheet" "spread-sheet" kit.id
    "Kit brings out a broad sheet of paper and spreads it over the clear end of the table. Mina holds down one corner while he smooths the other. The sheet gives a little crackle. ‘My strip can stay over there,’ Kit says. ‘I don't want to use its length by mistake.’ Nora keeps her basket in place while they make room."
    "Kit spread the full-size sheet on the table."
    :after #("choose-sheet") :reveal #(#(sheet table))
    :pattern "spread the large sheet with ?thing")
   (Beat "trace-rim" "trace-rim" sheet
    "You guide a pencil around the basket while Mina holds the sheet and Kit watches the line meet its own end. Nora steadies the basket without lifting it. The oval is a little uneven on one side. ‘That's my side,’ Kit says. Mina studies it. ‘It's also the side where the paper tried to fly.’ The line is visible on the sheet."
    "The visitor drew an outline with Mina and Kit."
    :after #("spread-sheet") :reveal #(#(outline sheet))
    :pattern "trace the basket on ?thing")
   (Beat "fit-sheet" "fit-sheet" nora.id
    "Nora lifts the basket and sets it on the sheet, just inside the line. A narrow part of the pencil mark shows beyond the reed. Kit bends to see the uneven side. ‘There's still paper under that edge,’ he says. Mina holds the sheet flat for him. Nora leaves the basket there so they can see the fit rather than relying on a guess."
    "Nora moved the basket onto the sheet with the outline."
    :after #("trace-rim") :reveal #(#(basket.id sheet))
    :pattern "settle the basket on the sheet with ?thing")
   (Beat "sheet-end" "sheet-end" mina.id
    "Mina runs a finger beside the visible line, not over it. ‘We could leave a little more paper outside this when we cut,’ she says. Kit offers to hold the sheet again; this time he asks where she wants his hands. Nora smiles at them over the basket. Kit says quietly, ‘Juniper has a tablecloth before I do.’"
    "Mina and Kit made a full-size outline together."
    :after #("fit-sheet") :pattern "finish the full outline with ?thing")

   (Beat "choose-picture" "choose-picture" mina.id
    "‘A little drawing first,’ Mina says. ‘Then Kit can keep it beside him while he works.’ Kit asks for a picture of the whole basket, not only the bit that was too wide for his strip. Nora offers to move it to the patch, where Mina can see its side as well as its rim. The basket stays on the table for now."
    "Mina chose a small drawing; the basket has not moved."
    :after #("compare-ideas") :group "mat-choice"
    :pattern "choose the small drawing with ?thing")
   (Beat "set-patch" "set-patch" nora.id
    "Nora lifts the basket from the table and sets it on the clear patch beside them. Its oval side shows against the pale ground. Mina moves a little to one side and crouches, finding a view she likes. ‘I can see the gray edge now,’ she says. Kit moves the short strip away from her elbow without using it to measure anything."
    "Nora moved the basket from the table to the patch."
    :after #("choose-picture") :reveal #(#(basket.id patch))
    :pattern "set the basket on the patch with ?thing")
   (Beat "lay-drawing" "lay-drawing" mina.id
    "Mina puts a small blank card on the table and takes the pencil Kit offers. ‘I'll draw it from here,’ she says. Kit stands beside her, looking from the basket to the card. He starts to say the oval should be round, then looks again and stops. Nora turns the invitation over so its writing will not be covered by Mina's card."
    "Mina placed a blank drawing card on the table."
    :after #("set-patch") :reveal #(#(drawing table))
    :pattern "lay out the drawing card with ?thing")
   (Beat "draw-edge" "draw-edge" drawing
    "Mina asks you to hold the card steady while she draws. The pencil makes a soft scratch as an oval appears, followed by a short line for the gray trim. Kit points out the curved side, and she adds that too. ‘Now it looks as if it could hold something,’ he says. The drawing stays on the table for him to see."
    "Mina drew the basket while the visitor held her card."
    :after #("lay-drawing") :reveal #(#(drawing-line drawing))
    :pattern "hold ?thing steady for mina")
   (Beat "picture-end" "picture-end" kit.id
    "Kit puts his finger beside the drawing and then looks at the basket on the patch. ‘I can use the picture when we make the big mat,’ he says. Mina adds a tiny line for the edge she can see from her side. Nora lets them keep looking. Kit says quietly, ‘My strip has had a very short day.’"
    "Mina made a drawing for Kit, with the basket on the patch."
    :after #("draw-edge") :pattern "finish the basket picture with ?thing")

   (Beat "recall-arrival" "recall-arrival" mina.id
    "Mina tells you what she saw when she first came along the lane. Kit was holding the folded invitation and looking at the table. ‘He looked busy, so I nearly went back,’ she says. ‘Then the card blew over to me.’ She smiles at Kit. ‘It was quicker than knocking.’ Kit says he is glad she stayed long enough to read it."
    "Mina described her arrival and why she nearly left."
    :after #("hear-mina") :pattern "ask ?thing about arriving")
   (Beat "fold-strip" "fold-strip" kit.id
    "Kit folds the short strip in half and leaves it on the table. ‘I can use it to mark a corner instead,’ he says. Mina presses the fold with a fingertip and finds it stays shut. Nora glances at the little piece of paper. ‘It doesn't have to be the right width to be useful,’ she says. Kit turns it over in the light."
    "Kit folded the short strip for another use."
    :after #("spot-gap") :reveal #(#(fold strip))
    :pattern "fold the short strip with ?thing")
   )
  :rooms [street.id "alder-close" home.id]
  :closed [home.id]
  :cast {nora.id street.id kit.id street.id mina.id street.id}
  :props {basket.id home.id invitation patch patch street.id table street.id
          strip None fold None sheet None outline None drawing None drawing-line None}
  :local
   {invitation (Entity "feature" "the invitation" #("invitation" "card")
                 "A small paper invitation with writing on it.")
    patch (Entity "feature" "the clear patch" #("patch")
            "A dry, clear patch beside the table.")
    table (Entity "feature" "the small table" #("table")
            "Nora's small table has a clear surface for paper.")
    strip (Entity "feature" "the paper strip" #("strip")
            "A narrow strip of paper.")
    fold (Entity "feature" "the strip fold" #("fold")
           "A crease across the paper strip.")
    sheet (Entity "feature" "the large sheet" #("sheet")
            "A broad sheet of paper for a full-size mat.")
    outline (Entity "feature" "the pencil outline" #("outline")
              "A pencil line showing the basket's oval shape.")
    drawing (Entity "feature" "the drawing card" #("drawing card")
              "A small card for Mina's drawing.")
    drawing-line (Entity "feature" "the basket drawing" #("basket drawing" "drawing")
                   "Pencil lines show the basket's rim and side.")}
  :details {basket.id "Juniper's hay basket is oval, with green reed and gray trim."}
  :aliases {nora.id #("nora") kit.id #("kit") mina.id #("mina")
            basket.id #("basket" "hay basket")}
  :fixtures [basket.id invitation patch table strip fold sheet outline drawing drawing-line]
  :open-holders {patch "on" table "on" strip "on" sheet "on" drawing "on"}
  :answers {"where is the invitation" invitation-place
            "where is junipers basket" basket-place
            "where is the large sheet" sheet-place
            "where is the drawing card" drawing-place
            "what did the invitation mean" invitation-meaning
            "what happened to the strip" strip-result
            "what is mina doing" mina-plan}
  :village v))

(setv common
 #("greet mina by the fallen card"
   "where is the invitation"
   "save the invitation with kit"
   "where is the invitation"
   "what did the invitation mean"
   "read the hidden words with kit"
   "what did the invitation mean"
   "hear what mina hoped to do"
   "discuss the mat with nora"
   "where is junipers basket"
   "invite nora to bring the basket"
   "where is junipers basket"
   "what happened to the strip"
   "try the first width with kit"
   "what happened to the strip"
   "match the ends of strip"
   "what happened to the strip"
   "compare the ideas with mina"))

(setv sheet-route
 #("what is mina doing"
   "choose the full outline with mina"
   "what is mina doing"
   "where is the large sheet"
   "spread the large sheet with kit"
   "where is the large sheet"
   "trace the basket on sheet"
   "where is junipers basket"
   "settle the basket on the sheet with nora"
   "where is junipers basket"
   "what is mina doing"
   "finish the full outline with mina"))

(setv picture-route
 #("what is mina doing"
   "choose the small drawing with mina"
   "what is mina doing"
   "where is junipers basket"
   "set the basket on the patch with nora"
   "where is junipers basket"
   "where is the drawing card"
   "lay out the drawing card with mina"
   "where is the drawing card"
   "hold drawing card steady for mina"
   "what is mina doing"
   "finish the basket picture with kit"))

(setv walkthroughs
 {"sheet-end" (+ common sheet-route)
  "picture-end" (+ common picture-route)})

(setv optional-walkthroughs
 {"sheet-end" (+ common #("ask mina about arriving"
                          "fold the short strip with kit") sheet-route)
  "picture-end" (+ common #("ask mina about arriving"
                            "fold the short strip with kit") picture-route)})
